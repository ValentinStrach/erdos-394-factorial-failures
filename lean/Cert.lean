module
public import Erdos394Gap.Families
public import Mathlib

/-!
# Failure certificates read modulo `M!` (Progresser en maths, 23 December 2026)

Built on the library of N. F. Martini (`Erdos394Gap`, Apache 2.0). A certificate for a residue `a`
is a pair `(j, s)` with `2 ≤ j`, `j + s + 1 ≤ M`, `(j + s + 1)! ∣ Q s a` and `(j + s')! ∤ Q s' a` for
every `s' < s`: then every `n ≡ a [MOD M!]` with `M + 1 ≤ n` fails (`fails_of_cert`).
-/

@[expose] public section

namespace Pem394

open Nat Finset Erdos394Gap

/-- `Q s n`, computed by recursion. -/
def Qc : ℕ → ℕ → ℕ
  | 0, _ => 1
  | s + 1, n => Qc s n * (n + 1 + s)

theorem Qc_eq (s n : ℕ) : Qc s n = Q s n := by
  induction s with
  | zero => simp [Qc, Q]
  | succ s ih => rw [Qc, ih, Q, Q, Finset.prod_range_succ]

/-- The certificate `(j, s)` at the residue `a`. -/
def pairOk (j s a : ℕ) : Bool :=
  Qc s a % (j + s + 1)! == 0 && (List.range s).all (fun s' => Qc s' a % (j + s')! != 0)

theorem pairOk_spec {j s a : ℕ} (h : pairOk j s a = true) :
    (j + s + 1)! ∣ Q s a ∧ ∀ s' < s, ¬ (j + s')! ∣ Q s' a := by
  simp only [pairOk, Bool.and_eq_true, beq_iff_eq, List.all_eq_true, List.mem_range,
    bne_iff_ne, ne_eq] at h
  refine ⟨?_, fun s' hs' hd => ?_⟩
  · rw [← Qc_eq]; exact Nat.dvd_of_mod_eq_zero h.1
  · exact h.2 s' hs' (by rw [Qc_eq]; exact Nat.mod_eq_zero_of_dvd hd)

/-- The pairs `(j, s)` with `2 ≤ j`, `1 ≤ s`, `j + s + 1 ≤ M`. -/
def pairs (M : ℕ) : List (ℕ × ℕ) :=
  (List.range M).flatMap (fun j => (List.range M).filterMap (fun s =>
    if 2 ≤ j ∧ 1 ≤ s ∧ j + s + 1 ≤ M then some (j, s) else none))

theorem mem_pairs {M j s : ℕ} (h : (j, s) ∈ pairs M) : 2 ≤ j ∧ 1 ≤ s ∧ j + s + 1 ≤ M := by
  simp only [pairs, List.mem_flatMap, List.mem_range, List.mem_filterMap, Option.ite_none_right_eq_some,
    Option.some.injEq, Prod.mk.injEq] at h
  obtain ⟨j', -, s', -, ⟨h1, h2, h3⟩, rfl, rfl⟩ := h
  exact ⟨h1, h2, h3⟩

/-- `a` (a residue modulo `M!`) carries a certificate. -/
def cert (M a : ℕ) : Bool :=
  (pairs M).any (fun p => pairOk p.1 p.2 (a % (p.1 + p.2 + 1)!))

/-- **Soundness.** If the residue of `n` modulo `M!` carries a certificate and `M + 1 ≤ n`, then `n` fails. -/
theorem fails_of_cert {M n : ℕ} (hn : M + 1 ≤ n) (h : cert M (n % M !) = true) :
    ¬ (∀ k, 2 ≤ k → k < n → t k (n !) < t (k - 1) (n !) - 1) := by
  simp only [cert, List.any_eq_true] at h
  obtain ⟨⟨j, s⟩, hp, hok⟩ := h
  obtain ⟨hj, hs1, hjs⟩ := mem_pairs hp
  have hdvd : (j + s + 1)! ∣ M ! := Nat.factorial_dvd_factorial hjs
  rw [Nat.mod_mod_of_dvd n hdvd] at hok
  obtain ⟨h2, hmin⟩ := pairOk_spec hok
  exact not_gap_of_cong n (n % (j + s + 1)!) j s hj (by omega) (Nat.mod_modEq n _).symm h2 hmin

/-- The certified residues modulo `M!`. -/
def classes (M : ℕ) : Finset ℕ := (Finset.range M !).filter (fun a => cert M a = true)

/-- **Lower density from a count.** If `C` residues modulo `M!` carry a certificate, then below every `x`
there are at least `C * (x / M! - 1)` failures. -/
theorem many_failures {M C : ℕ} (hM3 : 3 ≤ M) (hC : (classes M).card = C) (x : ℕ) :
    ∃ F : Finset ℕ, F ⊆ Finset.range x ∧ C * (x / (M !) - 1) ≤ F.card ∧
      ∀ n ∈ F, ¬ (∀ k, 2 ≤ k → k < n → t k (n !) < t (k - 1) (n !) - 1) := by
  have hpos : 0 < M ! := Nat.factorial_pos M
  have hM : M < M ! := Nat.lt_factorial_self hM3
  refine ⟨((Finset.Ico 1 (x / (M !))) ×ˢ classes M).image (fun p => M ! * p.1 + p.2), ?_, ?_, ?_⟩
  · intro y hy
    obtain ⟨⟨i, a⟩, hp, rfl⟩ := Finset.mem_image.1 hy
    obtain ⟨hi, ha⟩ := Finset.mem_product.1 hp
    have hi' := (Finset.mem_Ico.1 hi).2
    have ha' : a < M ! := Finset.mem_range.1 (Finset.mem_filter.1 ha).1
    apply Finset.mem_range.2
    have h1 : M ! * (i + 1) ≤ M ! * (x / (M !)) := Nat.mul_le_mul_left _ hi'
    have h2 := Nat.mul_div_le x (M !)
    simp only
    rw [Nat.mul_add, Nat.mul_one] at h1
    omega
  · have hinj : Set.InjOn (fun p : ℕ × ℕ => M ! * p.1 + p.2) ↑((Finset.Ico 1 (x / (M !))) ×ˢ classes M) := by
      intro p hp q hq he
      have hpa : p.2 < M ! := Finset.mem_range.1 (Finset.mem_filter.1 (Finset.mem_product.1 (Finset.mem_coe.1 hp)).2).1
      have hqa : q.2 < M ! := Finset.mem_range.1 (Finset.mem_filter.1 (Finset.mem_product.1 (Finset.mem_coe.1 hq)).2).1
      simp only at he
      have e1 : (M ! * p.1 + p.2) / M ! = p.1 := by
        rw [Nat.mul_add_div hpos, Nat.div_eq_of_lt hpa, add_zero]
      have e4 : (M ! * q.1 + q.2) / M ! = q.1 := by
        rw [Nat.mul_add_div hpos, Nat.div_eq_of_lt hqa, add_zero]
      have e3 : (M ! * p.1 + p.2) % M ! = p.2 := by
        rw [Nat.mul_add_mod, Nat.mod_eq_of_lt hpa]
      have e2 : (M ! * q.1 + q.2) % M ! = q.2 := by
        rw [Nat.mul_add_mod, Nat.mod_eq_of_lt hqa]
      exact Prod.ext (by rw [← e1, ← e4, he]) (by rw [← e3, ← e2, he])
    rw [Finset.card_image_of_injOn hinj, Finset.card_product, hC, Nat.card_Ico, Nat.mul_comm]
  · intro y hy
    obtain ⟨⟨i, a⟩, hp, rfl⟩ := Finset.mem_image.1 hy
    obtain ⟨hi, ha⟩ := Finset.mem_product.1 hp
    have hi1 := (Finset.mem_Ico.1 hi).1
    obtain ⟨ha', hc⟩ := Finset.mem_filter.1 ha
    have ha'' := Finset.mem_range.1 ha'
    refine fails_of_cert (M := M) ?_ ?_
    · have : M ! * 1 ≤ M ! * i := Nat.mul_le_mul_left _ hi1
      simp only; omega
    · simp only
      rw [Nat.mul_add_mod, Nat.mod_eq_of_lt ha'']
      exact hc

/-- Number of certified residues in `[lo, lo + k)`, by recursion (cheap for the kernel). -/
def cnt (M lo : ℕ) : ℕ → ℕ
  | 0 => 0
  | k + 1 => cnt M lo k + (if cert M (lo + k) = true then 1 else 0)

theorem cnt_add (M lo a b : ℕ) : cnt M lo (a + b) = cnt M lo a + cnt M (lo + a) b := by
  induction b with
  | zero => rfl
  | succ b ih => rw [← Nat.add_assoc, cnt, ih, cnt, Nat.add_assoc lo a b, Nat.add_assoc]

theorem card_filter_range_eq_cnt (M N : ℕ) :
    ((Finset.range N).filter (fun a => cert M a = true)).card = cnt M 0 N := by
  induction N with
  | zero => rfl
  | succ N ih =>
    rw [Finset.range_add_one, Finset.filter_insert, cnt, Nat.zero_add, ← ih]
    split_ifs with h
    · rw [Finset.card_insert_of_notMem (fun hm => by simpa using (Finset.mem_filter.1 hm).1)]
    · rfl

theorem card_classes_eq_cnt (M : ℕ) : (classes M).card = cnt M 0 (M !) :=
  card_filter_range_eq_cnt M (M !)

end Pem394
