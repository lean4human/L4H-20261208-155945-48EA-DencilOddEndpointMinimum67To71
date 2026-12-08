import Mathlib.Basic.Real.Basic
import Mathlib.RingTheory.Polynomial.Chebyshev
import Mathlib.RingTheory.Polynomial.Pochhammer

open Finset Polynomial
open scoped BigOperators

/-- The coefficient of degree j in the terminating hypergeometric polynomial. -/
noncomputable def Dencil67To71.coeff (α : ℝ) (n j : ℕ) : ℝ :=
  (ascPochhammer ℝ j).eval (-α) * (ascPochhammer ℝ j).eval (-(n : ℝ)) /
    ((ascPochhammer ℝ j).eval (1 - α - n) * (j.factorial : ℝ))

/-- The negative of the lag-k coefficient correlation for the translated polynomial. -/
noncomputable def Dencil67To71.beta (α : ℝ) (n k : ℕ) : ℝ :=
  -(∑ j ∈ range (n - k), Dencil67To71.coeff α n (j + 1) *
    Dencil67To71.coeff α n (j + 1 + k))

/-- Dencil's sign polynomial, with lag k+1 multiplying the Chebyshev polynomial U_k. -/
noncomputable def Dencil67To71.signPolynomial (α : ℝ) (n : ℕ) : ℝ[X] :=
  ∑ k ∈ range (n - 1),
    C (((k : ℝ) + 1) * Dencil67To71.beta α n (k + 1)) * Polynomial.Chebyshev.U ℝ (k : ℤ)

/-- Dencil's Conjecture 24.1 restricted to degrees 67, 69 and 71. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (α x : ℝ), (n = 67 ∨ n = 69 ∨ n = 71) →
    1 < α → α ≤ 2 → -1 ≤ x → x ≤ 1 →
    (Dencil67To71.signPolynomial α n).eval (-1) ≤ (Dencil67To71.signPolynomial α n).eval x
