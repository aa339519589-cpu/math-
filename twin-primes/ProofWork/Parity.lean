import ProofWork.Sieve
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-! Finite one-sided phase test from notes/parity.md.
The analytic discrepancy estimate is a hypothesis, not a conclusion. -/

namespace TwinSieve.Phase
open Real ArithmeticFunction Finset

noncomputable section

def large (y : ℕ) : List ℕ → ℕ
  | [] => 0
  | q :: qs => if y < q then (large y qs) + 1 else large y qs

theorem large_le (y : ℕ) (l : List ℕ) : large y l ≤ l.length := by
  induction l with
  | nil => simp [large]
  | cons q l ih =>
    simp only [large, List.length_cons]
    split <;> omega

theorem prod_upper {y : ℕ} {l : List ℕ} (h : large y l = 0) :
    l.prod ≤ y ^ l.length := by
  induction l with
  | nil => simp
  | cons q l ih =>
    rw [large] at h
    split at h
    · omega
    · rw [List.prod_cons, List.length_cons, pow_succ']
      exact Nat.mul_le_mul (by omega) (ih h)

theorem prod_lower {y z : ℕ} {l : List ℕ} (h : ∀ q ∈ l, z ≤ q) :
    y ^ large y l * z ^ (l.length - large y l) ≤ l.prod := by
  induction l with
  | nil => simp [large]
  | cons q l ih =>
    have hq := h q (List.mem_cons_self)
    have ht := ih (fun r hr => h r (List.mem_cons_of_mem q hr))
    simp only [List.prod_cons, List.length_cons, large]
    split
    · rw [Nat.add_sub_add_right, pow_succ', mul_assoc]
      exact Nat.mul_le_mul (by omega) ht
    · rw [show l.length + 1 - large y l = l.length - large y l + 1 by
        have := large_le y l
        omega, pow_succ', mul_left_comm]
      exact Nat.mul_le_mul hq ht

theorem lower_by_count {y z n k j i : ℕ} (hzy : z ≤ y) (hij : i ≤ j) (hjk : j ≤ k)
    (hl : y ^ j * z ^ (k-j) ≤ n) : y ^ i * z ^ (k-i) ≤ n := by
  calc
    _ = y ^ i * (z ^ (j-i) * z ^ (k-j)) := by
        rw [← pow_add, show j-i+(k-j) = k-i by omega]
    _ ≤ y ^ i * (y ^ (j-i) * z ^ (k-j)) :=
        Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ (Nat.pow_le_pow_left hzy _))
    _ = y ^ j * z ^ (k-j) := by rw [← mul_assoc, ← pow_add, Nat.add_sub_of_le hij]
    _ ≤ n := hl

def c : ℝ := cos (2 * (π / 5))

theorem c_value : c = (√5 - 1) / 4 := by
  rw [c, cos_two_mul]
  have h : 4 * cos (π / 5) ^ 2 - 2 * cos (π / 5) - 1 = 0 :=
    quadratic_root_cos_pi_div_five
  linarith only [h, cos_pi_div_five]

/-- On the rough set the phase is 3π/5 per factor plus 2π/5 per large factor. -/
def value (k j : ℕ) := cos (((3 * k + 2 * j : ℕ) : ℝ) * (π / 5))

theorem phase_table {k j : ℕ}
    (h : (k = 2 ∧ (j = 1 ∨ j = 2)) ∨ (k = 3 ∧ (j = 0 ∨ j = 1)) ∨
      (k = 4 ∧ j = 0)) : c ≤ value k j := by
  have hd : c ≤ cos (π/5) := by rw [c_value, cos_pi_div_five]; linarith
  rcases h with ⟨rfl, rfl|rfl⟩ | ⟨rfl, rfl|rfl⟩ | ⟨rfl,rfl⟩
  · norm_num [value]
    rw [show (8:ℝ) * (π / 5) = 2 * π - 2 * (π / 5) by ring, cos_two_pi_sub]
    exact le_rfl
  · norm_num [value]
    rw [show (10:ℝ) * (π / 5) = 2 * π by ring, cos_two_pi]
    exact cos_le_one _
  · norm_num [value]
    rw [show (9:ℝ) * (π / 5) = 2 * π - π / 5 by ring, cos_two_pi_sub]
    exact hd
  · norm_num [value]
    rw [show (11:ℝ) * (π / 5) = π / 5 + 2 * π by ring, cos_add_two_pi]
    exact hd
  · norm_num [value]
    rw [show (12:ℝ) * (π / 5) = 2 * (π / 5) + 2 * π by ring, cos_add_two_pi]
    exact le_rfl

def score (y n : ℕ) := value (cardFactors n) (large y n.primeFactorsList)

theorem phase_composite {y z n : ℕ} (hzy : z ≤ y) (hn : 1 < n)
    (hmin : z ≤ n.minFac) (h2 : y^2 < n) (h3 : n < y^2 * z)
    (h4 : n < y * z^3) (h5 : n < z^5) (hc : ¬n.Prime) : c ≤ score y n := by
  have hn0 : n ≠ 0 := by omega
  have hk := rough_cardFactors_lt hmin hn0 h5
  have hk0 := cardFactors_pos_iff_one_lt.mpr hn
  have hk1 := mt cardFactors_eq_one_iff_prime.mp hc
  have hj := large_le y n.primeFactorsList
  have hl := prod_lower (y := y) (l := n.primeFactorsList) (z := z) (by
    intro q hq
    obtain ⟨hp,hd⟩ := (Nat.mem_primeFactorsList hn0).mp hq
    exact hmin.trans (Nat.minFac_le_of_dvd hp.two_le hd))
  rw [Nat.prod_primeFactorsList hn0, ← cardFactors_apply] at hl
  rw [← cardFactors_apply] at hj
  have htwo : cardFactors n = 2 → large y n.primeFactorsList ≠ 0 := by
    intro he hz
    have hu := prod_upper hz
    rw [Nat.prod_primeFactorsList hn0, ← cardFactors_apply, he] at hu
    omega
  have hthree : cardFactors n = 3 → large y n.primeFactorsList < 2 := by
    intro he
    by_contra! ha
    have hb := lower_by_count hzy ha hj hl
    rw [he, show 3 - 2 = 1 by decide, pow_one] at hb
    omega
  have hfour : cardFactors n = 4 → large y n.primeFactorsList < 1 := by
    intro he
    by_contra! ha
    have hb := lower_by_count hzy ha hj hl
    rw [he, show 4 - 1 = 3 by decide, pow_one] at hb
    omega
  exact phase_table (by omega : (cardFactors n = 2 ∧ (large y n.primeFactorsList = 1 ∨
    large y n.primeFactorsList = 2)) ∨ (cardFactors n = 3 ∧
    (large y n.primeFactorsList = 0 ∨ large y n.primeFactorsList = 1)) ∨
    (cardFactors n = 4 ∧ large y n.primeFactorsList = 0))

def phaseSum (X z y : ℕ) : ℝ := ∑ p ∈ candidates X z, score y (p + 2)

/-- Finite analogue of inequality (1), with the interval applied to p. -/
theorem phase_bound {X z y : ℕ} (hz : z ≤ X) (hzy : z ≤ y) (h2 : y ^ 2 ≤ X)
    (h3 : 2*X+2 < y^2*z) (h4 : 2*X+2 < y*z^3) (h5 : 2*X+2 < z^5) :
    c * (candidates X z).card - phaseSum X z y ≤ (1+c) * (twins X).card := by
  rw [← candidates_twins hz, ← sum_boole, mul_sum, phaseSum]
  rw [show ((candidates X z).card : ℝ) = ∑ _p ∈ candidates X z, (1:ℝ) by simp,
    mul_sum, ← sum_sub_distrib]
  refine sum_le_sum fun p hp => ?_
  obtain ⟨hi, _, hmin⟩ := mem_filter.mp hp
  obtain ⟨ha,hb⟩ := mem_Ioc.mp hi
  by_cases ht : (p+2).Prime
  · rw [ite_eq_left ht, mul_one, mul_one]
    have hu : -1 ≤ score y (p+2) := neg_one_le_cos _
    linarith
  · rw [ite_eq_right ht, mul_zero, mul_one]
    exact sub_nonpos.mpr (phase_composite hzy (by omega) hmin (by omega)
      (by omega) (by omega) (by omega) ht)

/-- The missing analytic input is a strict phase-sum gap on cofinally many intervals. -/
theorem twin_of_phase
    (gap : ∀ N : ℕ, ∃ X z y : ℕ, N ≤ X ∧ z ≤ X ∧ z ≤ y ∧ y^2 ≤ X ∧
      2*X+2 < y^2*z ∧ 2*X+2 < y*z^3 ∧ 2*X+2 < z^5 ∧
      phaseSum X z y < c * (candidates X z).card) :
    ∀ N : ℕ, ∃ p > N, p.Prime ∧ (p+2).Prime := by
  intro N
  obtain ⟨X,z,y,hx,hz,hzy,h2,h3,h4,h5,h⟩ := gap N
  have hb := phase_bound hz hzy h2 h3 h4 h5
  have hpos : 0 < (twins X).card := by
    by_contra! hn
    rw [show (twins X).card = 0 by omega, Nat.cast_zero, mul_zero] at hb
    linarith
  obtain ⟨p,hp⟩ := card_pos.mp hpos
  obtain ⟨hi,hp',ht⟩ := mem_filter.mp hp
  exact ⟨p, lt_of_le_of_lt hx (mem_Ioc.mp hi).1, hp', ht⟩

#print axioms c_value
#print axioms phase_bound
#print axioms twin_of_phase

end
end TwinSieve.Phase
