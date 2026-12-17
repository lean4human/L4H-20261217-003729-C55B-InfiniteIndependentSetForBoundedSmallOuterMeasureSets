import Mathlib

open MeasureTheory

def wishpool_target_prop : Prop :=
  ∀ (A : ℝ → Set ℝ),
    (∀ x, Bornology.IsBounded (A x)) →
    (∀ x, volume.toOuterMeasure (A x) < 1) →
    ∃ X : Set ℝ, X.Infinite ∧ X.Pairwise (fun x y => x ∉ A y)
