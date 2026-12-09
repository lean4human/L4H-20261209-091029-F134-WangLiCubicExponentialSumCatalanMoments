import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Nat.Prime.Basic

open scoped BigOperators

/-- The complete cubic sum S(m, 1, 3; p) on the representatives 0 through p - 1. -/
noncomputable def wangLiCubicSum (p m : ℕ) : ℂ :=
  ∑ a ∈ Finset.range p,
    Complex.exp (2 * (Real.pi : ℂ) * Complex.I *
      ((m : ℂ) * (a : ℂ) ^ 3 + (a : ℂ)) / (p : ℂ))

/-- The unnormalized moment in Wang Li's conjecture. -/
noncomputable def wangLiCubicMoment (p k : ℕ) : ℝ :=
  ∑ m ∈ Finset.range p, ‖wangLiCubicSum p m‖ ^ (2 * k)

/-- Zhang, arXiv:2506.17235v1, §2, p. 5. -/
def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 0 < k →
    ∃ (C : ℝ) (P : ℕ), 0 ≤ C ∧
      ∀ p : ℕ, p.Prime → 2 < p → P ≤ p →
        |wangLiCubicMoment p k -
          ((Nat.choose (2 * k) k : ℝ) / ((k : ℝ) + 1)) * (p : ℝ) ^ (k + 1)| ≤
          C * (p : ℝ) ^ k * Real.sqrt (p : ℝ)
