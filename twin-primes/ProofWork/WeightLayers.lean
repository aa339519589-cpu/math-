import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith

/-!
Finite-layer inequality of notes/weights.md.  Prefix Gram bounds are hypotheses,
including the arithmetic information on which the intended application depends.
-/
namespace ErasedTail
open Finset

/-- Decreasing nonnegative weights preserve dominance of all initial sums. -/
theorem prefix_pricing {n : ℕ} (f g w : ℕ → ℝ)
    (dom : ∀ m ≤ n, ∑ i ∈ range m, f i ≤ ∑ i ∈ range m, g i)
    (hw : ∀ i < n, 0 ≤ w i)
    (dec : ∀ i j, i ≤ j → j < n → w j ≤ w i) :
    ∑ i ∈ range n, w i * f i ≤ ∑ i ∈ range n, w i * g i := by
  induction n generalizing w with
  | zero => simp
  | succ n ih =>
    have h := ih (fun i => w i - w n)
      (fun m hm => dom m (Nat.le_succ_of_le hm))
      (fun i hi => sub_nonneg.mpr (dec i n hi.le (Nat.lt_succ_self n)))
      (fun i j hij hj => sub_le_sub (dec i j hij (Nat.lt_succ_of_lt hj)) le_rfl)
    simp only [sub_mul, sum_sub_distrib, ← mul_sum] at h
    have h' := mul_le_mul_of_nonneg_left (dom (n+1) le_rfl) (hw n (Nat.lt_succ_self n))
    rw [sum_range_succ, sum_range_succ] at h' ⊢
    linarith

/-- Use the unnormalized projection of the tail as the first Gram vector.
    Its squared norm and its inner product with the tail are both E. -/
theorem prefix_gram {E q U z : ℝ} (hz : 0 < z) (hz' : z < 1)
    (prime : ∀ a b : ℝ, 0 ≤ E*a^2 + 2*E*a*b + q*b^2)
    (aux : ∀ a b : ℝ, z*(E*a^2 + 2*E*a*b + q*b^2) ≤ E*a^2 + z*U*b^2) :
    E ≤ (1-z)*U := by
  have hq : E ≤ q := by linarith [prime (-1) 1]
  have hcomp : z*E ≤ (1-z)*(U-q) := by
    apply le_of_mul_le_mul_left _ (mul_pos hz (sub_pos.mpr hz'))
    linarith [aux z (1-z)]
  linarith [mul_le_mul_of_nonneg_left hq (sub_nonneg.mpr hz'.le)]

/-- In each layer s and e are squared norms of projected signal and error,
    c is their inner product.  q gives squared norms of unprojected prefixes. -/
theorem layered_score {n : ℕ} {z : ℝ} (s e c q U δ w : ℕ → ℝ)
    (hz : 0 < z) (hz' : z < 1)
    (prime : ∀ m ≤ n, ∀ a b : ℝ, 0 ≤
      (∑ i ∈ range m, e i)*a^2 + 2*(∑ i ∈ range m, e i)*a*b + q m*b^2)
    (aux : ∀ m ≤ n, ∀ a b : ℝ, z*((∑ i ∈ range m, e i)*a^2 +
      2*(∑ i ∈ range m, e i)*a*b + q m*b^2) ≤
      (∑ i ∈ range m, e i)*a^2 + z*(∑ i ∈ range m, U i)*b^2)
    (localGram : ∀ i < n, ∀ a : ℝ, 0 ≤ a^2*s i + 2*a*c i + e i)
    (hd : ∀ i < n, 0 < δ i)
    (hw : ∀ i < n, 0 ≤ w i)
    (dec : ∀ i j, i ≤ j → j < n → w j ≤ w i)
    (rel : ∀ i < n, δ i * w i = 1 - δ i) :
    ∑ i ∈ range n, ((1-δ i)*s i - w i*((1-z)*U i)) ≤
      ∑ i ∈ range n, (s i + 2*c i + e i) := by
  have hdom : ∀ m ≤ n, ∑ i ∈ range m, e i ≤ ∑ i ∈ range m, (1-z)*U i := by
    intro m hm
    rw [← mul_sum]
    exact prefix_gram hz hz' (prime m hm) (aux m hm)
  have hp := prefix_pricing e (fun i => (1-z)*U i) w hdom hw dec
  rw [sum_sub_distrib]
  refine (sub_le_sub_left hp _).trans ?_
  rw [← sum_sub_distrib]
  refine sum_le_sum fun i hi => ?_
  have hi' := mem_range.mp hi
  apply le_of_mul_le_mul_left _ (hd i hi')
  linarith [localGram i hi' (δ i), congrArg (fun t => t * e i) (rel i hi')]

#print axioms layered_score
end ErasedTail
