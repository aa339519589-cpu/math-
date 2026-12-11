import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith

/-!
The two Gram inequalities here are hypotheses. Their applications to primes
require independent arithmetic proofs. In particular no gap bound is inferred.
-/
namespace ErasedTail

/-- A test of squared prime norm one paired against a tail.
    The auxiliary norm bounds are 1/z on the test and U on the tail. -/
theorem paired_cost {z c q U : ℝ} (hz : 0 < z) (hz' : z < 1)
    (prime : ∀ a b : ℝ, 0 ≤ a^2 + 2*c*a*b + q*b^2)
    (aux : ∀ a b : ℝ, z * (a^2 + 2*c*a*b + q*b^2) ≤ a^2 + z*U*b^2) :
    c^2 ≤ (1-z)*U := by
  have hq : c^2 ≤ q := by linarith [prime (-c) 1]
  have hcomp : z*c^2 ≤ (1-z)*(U-q) := by
    apply le_of_mul_le_mul_left _ (mul_pos hz (sub_pos.mpr hz'))
    linarith [aux (c*z) (1-z)]
  linarith [mul_le_mul_of_nonneg_left hq (sub_nonneg.mpr hz'.le)]

/-- Use the paired cost in a lower bound for the squared signal. -/
theorem retained_score {z c q U δ S : ℝ} (hz : 0 < z) (hz' : z < 1)
    (prime : ∀ a b : ℝ, 0 ≤ a^2 + 2*c*a*b + q*b^2)
    (aux : ∀ a b : ℝ, z * (a^2 + 2*c*a*b + q*b^2) ≤ a^2 + z*U*b^2)
    (hd : δ ≤ 1) :
    δ*(1-δ)*S^2 - (1-δ)*(1-z)*U ≤ δ*(S+c)^2 := by
  have hc := paired_cost hz hz' prime aux
  linarith [sq_nonneg (δ*S+c), mul_le_mul_of_nonneg_left hc (sub_nonneg.mpr hd)]

#print axioms paired_cost
#print axioms retained_score

end ErasedTail
