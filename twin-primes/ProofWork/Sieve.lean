import Mathlib.NumberTheory.ArithmeticFunction.Liouville
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith

/-!
A parity-weighted sieve bound over a dyadic interval. All inequalities below
are finite. Uniform analytic lower bounds for the signed sums are not assumed
unless explicitly supplied as hypotheses.
-/

namespace TwinSieve
open Finset ArithmeticFunction Real

noncomputable section

/-- Richert penalty at log cutoff L, charging prime powers with multiplicity. -/
def cost (L : ℝ) (n : ℕ) : ℝ :=
  n.factorization.sum fun q e => (e : ℝ) * max 0 (L - log q)

theorem cost_ge (L : ℝ) (n : ℕ) :
    (cardFactors n : ℝ) * L - log n ≤ cost L n := by
  rw [cardFactors_eq_sum_factorization, log_nat_eq_sum_factorization,
    cost, Finsupp.sum, Finsupp.sum, Finsupp.sum, Nat.cast_sum, sum_mul,
    ← sum_sub_distrib]
  refine sum_le_sum fun q _ => ?_
  rw [← mul_sub]
  exact mul_le_mul_of_nonneg_left (le_max_right _ _) (Nat.cast_nonneg _)

theorem cost_eq_zero {L : ℝ} {n : ℕ} (h : L ≤ log n.minFac) :
    cost L n = 0 := by
  unfold cost
  rw [Finsupp.sum, Nat.support_factorization]
  apply sum_eq_zero
  intro q hq
  obtain ⟨hq', hdvd, hn⟩ := Nat.mem_primeFactors.mp hq
  have hqmin := Nat.minFac_le_of_dvd hq'.two_le hdvd
  have hpos : 0 < n.minFac := Nat.minFac_pos n
  have hle : L ≤ log q := h.trans (log_le_log (by exact_mod_cast hpos)
    (by exact_mod_cast hqmin))
  rw [max_eq_left (sub_nonpos.mpr hle), mul_zero]

/-- Real coercion of the Liouville function, for signed summation. -/
def signL (n : ℕ) : ℝ := liouville n

theorem parity_nonneg {n : ℕ} (hn : n ≠ 0) : 0 ≤ 1 - signL n := by
  rw [signL, liouville_apply hn]
  rcases neg_one_pow_eq_or ℤ (cardFactors n) with h | h <;> rw [h] <;> norm_num

/-- Composite inputs receive a nonpositive total contribution.
This also covers all nonsquarefree inputs. -/
theorem composite_bound {L : ℝ} {n B : ℕ} (hL : 0 ≤ L)
    (hn : 1 < n) (hB : n ≤ B) (hc : ¬n.Prime) :
    (1 - signL n) * (3 * L - log B - cost L n) ≤ 0 := by
  have h0 : n ≠ 0 := by omega
  by_cases htwo : cardFactors n = 2
  · norm_num [signL, liouville_apply h0, htwo]
  have hone : cardFactors n ≠ 1 := mt cardFactors_eq_one_iff_prime.mp hc
  have hpos : 0 < cardFactors n := cardFactors_pos_iff_one_lt.mpr hn
  have hthree : 3 ≤ cardFactors n := by omega
  have hlog : log n ≤ log B :=
    log_le_log (by exact_mod_cast Nat.pos_of_ne_zero h0) (by exact_mod_cast hB)
  have ha : (3 : ℝ) * L ≤ (cardFactors n : ℝ) * L :=
    mul_le_mul_of_nonneg_right (by exact_mod_cast hthree) hL
  apply mul_nonpos_of_nonneg_of_nonpos (parity_nonneg h0)
  linarith only [ha, hlog, cost_ge L n]

/-- Candidates after preliminary sieving. Here z is the least
permitted prime divisor of p+2. -/
def candidates (X z : ℕ) : Finset ℕ :=
  (Ioc X (2 * X)).filter fun p => p.Prime ∧ z ≤ (p+2).minFac

def twins (X : ℕ) : Finset ℕ :=
  (Ioc X (2 * X)).filter fun p => p.Prime ∧ (p+2).Prime

/-- Untwisted or Liouville-twisted weighted sieve sum. -/
def moment (X z : ℕ) (L : ℝ) (f : ℕ → ℝ) : ℝ :=
  ∑ p ∈ candidates X z, f (p+2) * (3 * L - log (2 * X + 2 : ℕ) - cost L (p+2))

theorem candidates_twins {X z : ℕ} (hz : z ≤ X) :
    (candidates X z).filter (fun p => (p+2).Prime) = twins X := by
  ext p
  simp only [candidates, twins, mem_filter, mem_Ioc]
  constructor
  · rintro ⟨⟨hi,hp,_⟩,ht⟩
    exact ⟨hi,hp,ht⟩
  · rintro ⟨hi,hp,ht⟩
    exact ⟨⟨hi,hp, by rw [ht.minFac_eq]; omega⟩,ht⟩

theorem moment_sub (X z : ℕ) (L : ℝ) :
    moment X z L (fun _ => 1) - moment X z L signL =
    ∑ p ∈ candidates X z, (1 - signL (p+2)) *
      (3 * L - log (2 * X + 2 : ℕ) - cost L (p+2)) := by
  simp only [moment, sub_mul, sum_sub_distrib]

theorem moment_bound {X z : ℕ} {L : ℝ} (hz : z ≤ X) (hL : 0 ≤ L)
    (hU : L ≤ log X) :
    moment X z L (fun _ => 1) - moment X z L signL ≤
      2 * (3 * L - log (2 * X + 2 : ℕ)) * (twins X).card := by
  rw [moment_sub, ← candidates_twins hz, ← sum_boole, mul_sum]
  refine sum_le_sum fun p hp => ?_
  obtain ⟨hi, _⟩ := mem_filter.mp hp
  obtain ⟨ha, hb⟩ := mem_Ioc.mp hi
  by_cases ht : (p+2).Prime
  · have hpos : 0 < X := by omega
    have hmin : L ≤ log (p+2).minFac := by
      rw [ht.minFac_eq]
      exact hU.trans (log_le_log (by exact_mod_cast hpos)
        (by exact_mod_cast (show X ≤ p + 2 by omega)))
    rw [ite_eq_left ht, cost_eq_zero hmin, signL, liouville_apply (by omega),
      cardFactors_apply_prime ht]
    norm_num
  · rw [ite_eq_right ht, mul_zero]
    exact composite_bound hL (by omega) (by omega) ht


/-- A single strict moment gap supplies a twin pair in the specified interval.
In this implication no upper or lower limit on the initial sieve cutoff is
needed, nor any upper limit on L. -/
theorem twin_in_interval {X z : ℕ} {L : ℝ} (hL : 0 ≤ L)
    (h : moment X z L signL < moment X z L (fun _ => 1)) :
    ∃ p ∈ candidates X z, (p+2).Prime := by
  by_contra! hnot
  have hpos := sub_pos.mpr h
  rw [moment_sub] at hpos
  refine (not_le.mpr hpos) (sum_nonpos fun p hp => ?_)
  have hbound := (mem_Ioc.mp (mem_filter.mp hp).1).2
  exact composite_bound hL (by omega) (by omega) (hnot p hp)

/-- A sufficient moment inequality for the quantified twin prime conjecture.
The required cofinal analytic inequality is an explicit, unproved input. -/
theorem twin_of_moment_gap
    (gap : ∀ N : ℕ, ∃ X z : ℕ, ∃ L : ℝ, N ≤ X ∧ 0 ≤ L ∧
      moment X z L signL < moment X z L (fun _ => 1)) :
    ∀ N : ℕ, ∃ p > N, p.Prime ∧ (p+2).Prime := by
  intro N
  obtain ⟨X, z, L, hx, hl, h⟩ := gap N
  obtain ⟨p, hp, ht⟩ := twin_in_interval hl h
  obtain ⟨hi, hprime, _⟩ := mem_filter.mp hp
  exact ⟨p, lt_of_le_of_lt hx (mem_Ioc.mp hi).1, hprime, ht⟩

/-- Exact unsmoothed parity identity beyond the cube-root threshold. -/
theorem rough_identity {X z : ℕ} (hz : z ≤ X) (hB : 2 * X + 2 < z ^ 3) :
    ((candidates X z).card : ℝ) - (∑ p ∈ candidates X z, signL (p+2)) =
      2 * (twins X).card := by
  have hzpos : 0 < z := Nat.pos_of_ne_zero (by intro h; simp [h] at hB)
  have hl : 0 ≤ log z := log_nonneg (by exact_mod_cast hzpos)
  have hc : log (2 * X + 2 : ℕ) < 3 * log z := by
    have hl' := log_lt_log (show (0 : ℝ) < ↑(2 * X + 2 : ℕ) by positivity)
      (show ((2 * X + 2 : ℕ) : ℝ) < (z : ℝ) ^ 3 by exact_mod_cast hB)
    rw [log_pow] at hl'
    norm_num at hl' ⊢
    exact hl'
  rw [← candidates_twins hz, ← sum_boole, mul_sum]
  rw [show ((candidates X z).card : ℝ) = ∑ _p ∈ candidates X z, (1 : ℝ) by simp]
  rw [← sum_sub_distrib]
  refine sum_congr rfl fun p hp => ?_
  obtain ⟨hi, _, hmin⟩ := mem_filter.mp hp
  have hhi := (mem_Ioc.mp hi).2
  by_cases ht : (p+2).Prime
  · rw [ite_eq_left ht, signL, liouville_apply (by omega), cardFactors_apply_prime ht]
    norm_num
  · rw [ite_eq_right ht, mul_zero]
    have hcomp := composite_bound hl (show 1 < p + 2 by omega)
      (show p + 2 ≤ 2 * X + 2 by omega) ht
    have hLmin : log z ≤ log (p+2).minFac :=
      log_le_log (by exact_mod_cast hzpos) (by exact_mod_cast hmin)
    rw [cost_eq_zero hLmin, sub_zero] at hcomp
    exact le_antisymm (nonpos_of_mul_nonpos_left hcomp (sub_pos.mpr hc))
      (parity_nonneg (by omega))


/-- Triple almost-primes are counted with multiplicity in Ω, not
multiplicity in the outer count. -/
def triples (X z : ℕ) : Finset ℕ :=
  (candidates X z).filter fun p => cardFactors (p+2) = 3

theorem rough_cardFactors_lt {z n k : ℕ} (h : z ≤ n.minFac)
    (hn : n ≠ 0) (hB : n < z ^ k) : cardFactors n < k := by
  have hz : 0 < z := by
    by_contra! h0
    have hx : z = 0 := by omega
    cases k with
    | zero => simp at hB; omega
    | succ k => simp [hx] at hB
  have hpow : z ^ cardFactors n ≤ n := by
    have e := List.pow_length_le_prod n.primeFactorsList z (by
      intro q hq
      obtain ⟨hpr, hdvd⟩ := (Nat.mem_primeFactorsList hn).mp hq
      exact h.trans (Nat.minFac_le_of_dvd hpr.two_le hdvd))
    rw [Nat.prod_primeFactorsList hn] at e
    exact e
  by_contra! hbad
  exact not_le.mpr hB ((Nat.pow_le_pow_right hz hbad).trans hpow)

/-- The terms counted by Ω = 2 or 4 cancel exactly. -/
theorem triple_identity {X z : ℕ} (hz : z ≤ X) (hB : 2 * X + 2 < z ^ 5) :
    ((candidates X z).card : ℝ) - (∑ p ∈ candidates X z, signL (p+2)) =
      2 * (twins X).card + 2 * (triples X z).card := by
  rw [← candidates_twins hz, triples, ← sum_boole, ← sum_boole, mul_sum, mul_sum,
    ← sum_add_distrib]
  rw [show ((candidates X z).card : ℝ) = ∑ _p ∈ candidates X z, (1 : ℝ) by simp,
    ← sum_sub_distrib]
  refine sum_congr rfl fun p hp => ?_
  obtain ⟨hi, _, hmin⟩ := mem_filter.mp hp
  have hhi := (mem_Ioc.mp hi).2
  have hlt := rough_cardFactors_lt hmin (by omega)
    (lt_of_le_of_lt (show p + 2 ≤ 2 * X + 2 by omega) hB)
  have hpos : 0 < cardFactors (p+2) := cardFactors_pos_iff_one_lt.mpr (by omega)
  rw [signL, liouville_apply (by omega)]
  by_cases ht : (p+2).Prime
  · norm_num [ht, cardFactors_apply_prime ht]
  · have hone : cardFactors (p+2) ≠ 1 := mt cardFactors_eq_one_iff_prime.mp ht
    have hcases : cardFactors (p+2) = 2 ∨ cardFactors (p+2) = 3 ∨ cardFactors (p+2) = 4 :=
      by omega
    rcases hcases with h | h | h <;> norm_num [ht, h]

/-- Split the target into an unsigned switching estimate and a one-sided
bound on the Liouville bias at the same sieve cutoff. -/
theorem twin_of_switched_gap
    (gap : ∀ N : ℕ, ∃ X z : ℕ, ∃ b : ℝ, N ≤ X ∧ z ≤ X ∧ 2 * X + 2 < z ^ 5 ∧
      b ≤ ((candidates X z).card : ℝ) - 2 * (triples X z).card ∧
      (∑ p ∈ candidates X z, signL (p+2)) < b) :
    ∀ N : ℕ, ∃ p > N, p.Prime ∧ (p+2).Prime := by
  intro N
  obtain ⟨X, z, b, hx, hz, hB, hb, hs⟩ := gap N
  have hpos : 0 < ((twins X).card : ℝ) := by
    linarith only [hb, hs, triple_identity hz hB]
  obtain ⟨p, hp⟩ := card_pos.mp (show 0 < (twins X).card by exact_mod_cast hpos)
  obtain ⟨hi, hp', ht⟩ := mem_filter.mp hp
  exact ⟨p, lt_of_le_of_lt hx (mem_Ioc.mp hi).1, hp', ht⟩

#print axioms TwinSieve.moment_bound
#print axioms TwinSieve.twin_of_moment_gap
#print axioms TwinSieve.rough_identity
#print axioms TwinSieve.triple_identity
#print axioms TwinSieve.twin_of_switched_gap

end

end TwinSieve
