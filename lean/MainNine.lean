module
public import Pem394.Nine

/-! # Lower density at least `38011 / 181440` (modulo `9!`) -/

@[expose] public section
namespace Pem394

open Nat Erdos394Gap

/-- **Below every `x`, at least `38011 x / 181440 - 2·38011·2` failures**: the failing `n` have lower
density at least `38011 / 181440 ≈ 0.2095`. -/
theorem failures_density_38011_181440 (x : ℕ) :
    ∃ F : Finset ℕ, F ⊆ Finset.range x ∧ 38011 * x ≤ 181440 * F.card + 38011 * 2 * 362880 ∧
      ∀ n ∈ F, ¬ (∀ k, 2 ≤ k → k < n → t k (n !) < t (k - 1) (n !) - 1) := by
  obtain ⟨F, hF, hc, hm⟩ := many_failures (M := 9) (by norm_num) card_classes_nine x
  refine ⟨F, hF, ?_, hm⟩
  rw [show Nat.factorial 9 = 362880 from rfl] at hc
  have h1 := Nat.div_add_mod x 362880
  have h2 := Nat.mod_lt x (by norm_num : 0 < 362880)
  omega

end Pem394
