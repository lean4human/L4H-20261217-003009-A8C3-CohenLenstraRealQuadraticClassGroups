import Mathlib

/-
The field family, class-group predicate and weight follow Formal Conjectures,
CohenLenstraHeuristics.lean at 9bc65daced6ad17f08f3fada894af359ce75c38b.
Copyright 2026 The Formal Conjectures Authors. Licensed under Apache-2.0.
https://www.apache.org/licenses/LICENSE-2.0
-/

private def quadraticFundamentalDiscriminant (d : ℤ) : ℤ :=
  if d % 4 = 1 then d else 4 * d

open scoped Classical in
private noncomputable def quadraticRadicandsUpTo (lower upper : ℤ) (X : ℕ) : Finset ℤ :=
  (Finset.Icc lower upper).filter
    (fun d => Squarefree d ∧ (quadraticFundamentalDiscriminant d).natAbs ≤ X)

private theorem squarefreeRadicandNotSquare {d : ℤ} (hsf : Squarefree d) (hne : d ≠ 1) :
    ¬ IsSquare (d : ℚ) := by
  intro h
  obtain ⟨r, hr⟩ := Rat.isSquare_intCast_iff.mp h
  exact hne (hr.trans (Int.isUnit_mul_self (hsf r hr.symm.dvd)))

private def hasClassGroupSylow (p : ℕ) (G : Type) [CommGroup G] (d : ℤ) : Prop :=
  ∃ (hsf : Squarefree d) (hne : d ≠ 1),
    letI : Fact (¬ IsSquare (d : ℚ)) := ⟨squarefreeRadicandNotSquare hsf hne⟩
    let K := QuadraticAlgebra ℚ (d : ℚ) 0
    ∃ P : Sylow p (ClassGroup (NumberField.RingOfIntegers K)), Nonempty (P ≃* G)

open scoped Classical in
def wishpool_target_prop : Prop :=
  ∀ (p : ℕ), p.Prime → p ≠ 2 →
    ∀ (G : Type) [CommGroup G] [Fintype G], IsPGroup p G →
      Filter.Tendsto
        (fun X : ℕ =>
          let fields := quadraticRadicandsUpTo 2 (X : ℤ) X
          ((fields.filter (hasClassGroupSylow p G)).card : ℝ) / (fields.card : ℝ))
        Filter.atTop
        (nhds ((∏' k : ℕ, (1 - (p : ℝ) ^ (-((k + 2 : ℕ) : ℤ)))) /
          ((Nat.card G * Nat.card (G ≃* G) : ℕ) : ℝ)))
