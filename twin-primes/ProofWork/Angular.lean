import ProofWork.Cubic

/-! The rotated one-frequency criterion. We use the polynomial values at
cos t, cos(3t), cos(5t), with no trigonometric approximations. -/
namespace TwinSieve
open Finset ArithmeticFunction
noncomputable section

def wThree (c : ℝ) := 4*c^3 - 3*c
def wFive (c : ℝ) := 16*c^5 - 20*c^3 + 5*c

def angularTerm (c : ℝ) (n : ℕ) : ℝ :=
  if cardFactors n = 1 ∨ cardFactors n = 4 then wThree c
  else if cardFactors n = 5 then wFive c else c

def angular (X z : ℕ) (c : ℝ) :=
  ∑ p ∈ candidates X z, angularTerm c (p+2)

def quints (X z : ℕ) : Finset ℕ :=
  (candidates X z).filter fun p => cardFactors (p+2) = 5

/-- No restriction on the cutoff besides retaining all twin starts is needed
for this identity. Its cosine interpretation requires the sixth-power cutoff. -/
theorem angular_identity {X z : ℕ} (hz : z ≤ X) (c : ℝ) :
    angular X z c + (c-wThree c) * (twins X).card =
      c*(candidates X z).card - (c-wThree c)*(quads X z).card -
        (c-wFive c)*(quints X z).card := by
  rw [← candidates_twins hz, quads, quints, ← sum_boole, ← sum_boole, ← sum_boole,
    angular, mul_sum, mul_sum, mul_sum, ← sum_add_distrib]
  rw [show ((candidates X z).card : ℝ) = ∑ _p ∈ candidates X z, (1 : ℝ) by simp,
    mul_sum, ← sum_sub_distrib, ← sum_sub_distrib]
  refine sum_congr rfl fun p _ => ?_
  simp only [← cardFactors_eq_one_iff_prime, angularTerm]
  split_ifs <;> first | omega | ring

/-- An open analytic input for one fixed frequency. The unsigned and signed
estimates must be simultaneous. All constants are rationals. -/
theorem twin_of_angular (c : ℝ)
    (gap : ∀ N : ℕ, ∃ X z : ℕ, ∃ U : ℝ, N ≤ X ∧ z ≤ X ∧ 2*X+2 < z^6 ∧
      0 < U ∧
      1.23234*U ≤ c*(candidates X z).card - (c-wThree c)*(quads X z).card -
        (c-wFive c)*(quints X z).card ∧
      angular X z c < 1.23234*U) :
    ∀ N : ℕ, ∃ p > N, p.Prime ∧ (p+2).Prime := by
  intro N
  obtain ⟨X,z,U,hx,hz,_,_,hlo,hhi⟩ := gap N
  by_cases h : (twins X).card = 0
  · have hid := angular_identity hz c
    rw [h, Nat.cast_zero, mul_zero, add_zero] at hid
    exact False.elim (not_le.mpr hhi (hid.symm ▸ hlo))
  obtain ⟨p,hp⟩ := card_pos.mp (Nat.pos_of_ne_zero h)
  obtain ⟨hi,hp',ht⟩ := mem_filter.mp hp
  exact ⟨p,lt_of_le_of_lt hx (mem_Ioc.mp hi).1,hp',ht⟩

#print axioms angular_identity
#print axioms twin_of_angular
end
end TwinSieve
