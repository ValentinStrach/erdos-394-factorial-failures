module
public import Pem394.Eight

/-! # Lower density at least `103 / 560` (modulo `8!`) -/

@[expose] public section
namespace Pem394

open Nat Erdos394Gap

/-- **Below every `x`, at least `103 x / 560 - 2·103·72` failures**: the failing `n` have lower density at
least `103 / 560 ≈ 0.1839` (Martini: `29 / 240 ≈ 0.1208`). -/
theorem failures_density_103_560 (x : ℕ) :
    ∃ F : Finset ℕ, F ⊆ Finset.range x ∧ 103 * x ≤ 560 * F.card + 103 * 2 * 40320 ∧
      ∀ n ∈ F, ¬ (∀ k, 2 ≤ k → k < n → t k (n !) < t (k - 1) (n !) - 1) := by
  obtain ⟨F, hF, hc, hm⟩ := many_failures (M := 8) (by norm_num) card_classes_eight x
  refine ⟨F, hF, ?_, hm⟩
  rw [show Nat.factorial 8 = 40320 from rfl] at hc
  have h1 := Nat.div_add_mod x 40320
  have h2 := Nat.mod_lt x (by norm_num : 0 < 40320)
  omega

end Pem394
