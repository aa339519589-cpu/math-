import ProofWork.Sieve

/-! A cubic projection on the shifted factor count. All analytic inputs are explicit. -/

namespace TwinSieve
open Finset ArithmeticFunction
noncomputable section

/-- Minus the real part of a cubic character of Ω(n)−1. -/
def cubicTerm (n : ℕ) : ℝ :=
  if cardFactors n % 3 = 1 then -1 else 1 / 2

def cubic (X z : ℕ) : ℝ :=
  ∑ p ∈ candidates X z, cubicTerm (p+2)

def quads (X z : ℕ) : Finset ℕ :=
  (candidates X z).filter fun p => cardFactors (p+2) = 4

theorem cubic_identity {X z : ℕ} (hz : z ≤ X) (hB : 2 * X + 2 < z ^ 6) :
    (candidates X z).card - 2 * cubic X z =
      3 * ((twins X).card : ℝ) + 3 * (quads X z).card := by
  rw [← candidates_twins hz, quads, ← sum_boole, ← sum_boole, mul_sum, mul_sum,
    ← sum_add_distrib, cubic, mul_sum]
  rw [show ((candidates X z).card : ℝ) = ∑ _p ∈ candidates X z, (1 : ℝ) by simp,
    ← sum_sub_distrib]
  refine sum_congr rfl fun p hp => ?_
  obtain ⟨hi, _, hmin⟩ := mem_filter.mp hp
  have hhi := (mem_Ioc.mp hi).2
  have hk := rough_cardFactors_lt hmin (by omega)
    (lt_of_le_of_lt (show p + 2 ≤ 2 * X + 2 by omega) hB)
  have hpos : 0 < cardFactors (p+2) := cardFactors_pos_iff_one_lt.mpr (by omega)
  simp only [← cardFactors_eq_one_iff_prime, cubicTerm]
  have hcases : cardFactors (p+2) = 1 ∨ cardFactors (p+2) = 2 ∨
      cardFactors (p+2) = 3 ∨ cardFactors (p+2) = 4 ∨ cardFactors (p+2) = 5 := by omega
  rcases hcases with h | h | h | h | h <;> norm_num [h]

/-- A cofinal strict upper estimate suffices, with explicit lower and upper
bounds for the unsigned counts. No estimate is asserted here. -/
theorem twin_of_cubic
    (gap : ∀ N : ℕ, ∃ X z : ℕ, ∃ R Q : ℝ, N ≤ X ∧ z ≤ X ∧ 2*X+2 < z^6 ∧
      R ≤ (candidates X z).card ∧ (quads X z).card ≤ Q ∧
      2 * cubic X z < R - 3 * Q) :
    ∀ N : ℕ, ∃ p > N, p.Prime ∧ (p+2).Prime := by
  intro N
  obtain ⟨X, z, R, Q, hx, hz, hB, hr, hq, h⟩ := gap N
  have hpos : 0 < ((twins X).card : ℝ) := by
    linarith only [hr, hq, h, cubic_identity hz hB]
  obtain ⟨p, hp⟩ := card_pos.mp (show 0 < (twins X).card by exact_mod_cast hpos)
  obtain ⟨hi, hp', ht⟩ := mem_filter.mp hp
  exact ⟨p, lt_of_le_of_lt hx (mem_Ioc.mp hi).1, hp', ht⟩

#print axioms TwinSieve.cubic_identity
#print axioms TwinSieve.twin_of_cubic
end
end TwinSieve
