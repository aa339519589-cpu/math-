import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith

/-!
A sufficient packing criterion for the three incidence windows.
All inputs here are real exponents, without any analytic distribution assumption.
Each constructor assigns one entire entry to one bin.
-/
namespace IncidencePacking

inductive Packs : List ℝ → ℝ → ℝ → ℝ → ℝ → Prop where
  | nil : Packs [] 0 0 0 0
  | one {xs a b c d} (v : ℝ) : Packs xs a b c d → Packs (v :: xs) (v+a) b c d
  | two {xs a b c d} (v : ℝ) : Packs xs a b c d → Packs (v :: xs) a (v+b) c d
  | three {xs a b c d} (v : ℝ) : Packs xs a b c d → Packs (v :: xs) a b (v+c) d
  | four {xs a b c d} (v : ℝ) : Packs xs a b c d → Packs (v :: xs) a b c (v+d)

def Ready (A B C D s : ℝ) : List ℝ → Prop
  | [] => True
  | v :: vs => 0 ≤ v ∧ v ≤ A ∧
      min v B + min v C + min v D ≤ vs.sum + s ∧ Ready A B C D s vs

theorem greedy {A B C D s : ℝ} {xs : List ℝ} (h : Ready A B C D s xs)
    {a b c d : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (ha' : a ≤ A) (hb' : b ≤ B) (hc' : c ≤ C) (hd' : d ≤ D)
    (hs : a + b + c + d = xs.sum + s) :
    ∃ i j k l : ℝ, Packs xs i j k l ∧ i ≤ a ∧ j ≤ b ∧ k ≤ c ∧ l ≤ d ∧
      i + j + k + l = xs.sum := by
  induction xs generalizing a b c d with
  | nil => exact ⟨0, 0, 0, 0, .nil, ha, hb, hc, hd, by simp⟩
  | cons v vs ih =>
    rw [List.sum_cons] at hs ⊢
    obtain ⟨hv, _, hcap, htail⟩ := h
    by_cases h1 : v ≤ a
    · obtain ⟨i, j, k, l, hp, hi, hj, hk, hl, hz⟩ :=
        ih htail (sub_nonneg.mpr h1) hb hc hd (by linarith) hb' hc' hd' (by linarith)
      exact ⟨_, _, _, _, .one v hp, by linarith, hj, hk, hl, by linarith⟩
    by_cases h2 : v ≤ b
    · obtain ⟨i, j, k, l, hp, hi, hj, hk, hl, hz⟩ :=
        ih htail ha (sub_nonneg.mpr h2) hc hd ha' (by linarith) hc' hd' (by linarith)
      exact ⟨_, _, _, _, .two v hp, hi, by linarith, hk, hl, by linarith⟩
    by_cases h3 : v ≤ c
    · obtain ⟨i, j, k, l, hp, hi, hj, hk, hl, hz⟩ :=
        ih htail ha hb (sub_nonneg.mpr h3) hd ha' hb' (by linarith) hd' (by linarith)
      exact ⟨_, _, _, _, .three v hp, hi, hj, by linarith, hl, by linarith⟩
    have h4 : v ≤ d := by
      by_contra hn
      have lb : b ≤ min v B := le_min (le_of_not_ge h2) hb'
      have lc : c ≤ min v C := le_min (le_of_not_ge h3) hc'
      have ld : d ≤ min v D := le_min (le_of_not_ge hn) hd'
      linarith
    obtain ⟨i, j, k, l, hp, hi, hj, hk, hl, hz⟩ :=
      ih htail ha hb hc (sub_nonneg.mpr h4) ha' hb' hc' (by linarith) (by linarith)
    exact ⟨_, _, _, _, .four v hp, hi, hj, hk, by linarith, by linarith⟩

/-- The first, second and third target exponents are R, U, and
D + 2 * (actual first exponent − R). The last target depends on the chosen split. -/
theorem incidence_windows {xs : List ℝ} {R U D δ : ℝ}
    (hδ : 0 < δ) (ha : 0 ≤ D - 9*δ/8) (hb : 0 ≤ R - D + δ)
    (hc : 0 ≤ U - δ/8) (hd : 0 ≤ xs.sum - R - U + 5*δ/8)
    (h : Ready (D - 9*δ/8) (R - D + δ) (U - δ/8)
      (xs.sum - R - U + 5*δ/8) (3*δ/8) xs) :
    ∃ i j k l : ℝ, Packs xs i j k l ∧
      R - δ < i+j ∧ i+j < R ∧ U - δ < k ∧ k < U ∧
      D + 2*(i+j-R) - δ < i ∧ i < D + 2*(i+j-R) := by
  obtain ⟨i, j, k, l, hp, hi, hj, hk, hl, hz⟩ :=
    greedy h ha hb hc hd le_rfl le_rfl le_rfl le_rfl (by linarith)
  exact ⟨i, j, k, l, hp, by linarith, by linarith, by linarith, by linarith,
    by linarith, by linarith⟩

/-- A reduction to the left endpoint of a band in the short exponent.
As that exponent increases, the first capacity grows, the third decreases,
and the other two do not change. -/
theorem ready_mono {xs : List ℝ} {a b c d s z : ℝ} (hz : 0 ≤ z)
    (h : Ready a b c d s xs) : Ready (a+z) b (c-z) d s xs := by
  induction xs with
  | nil => exact True.intro
  | cons v vs ih =>
    obtain ⟨hv, hl, hc, ht⟩ := h
    have hmin : min v (c-z) ≤ min v c := min_le_min le_rfl (by linarith)
    exact ⟨hv, by linarith, by linarith, ih ht⟩

end IncidencePacking
