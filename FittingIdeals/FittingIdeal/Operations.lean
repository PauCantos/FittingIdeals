/-
Copyright (c) 2026 Pau Cantos Coll. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Pau Cantos Coll
-/
module

public import FittingIdeals.FittingIdeal.Basic
public import FittingIdeals.Matrix.MinorsIdeal.Block
public import Mathlib.RingTheory.TensorProduct.Basic

/-!
# Fitting ideals of direct sums and base change

## Main statements (proofs to do)

* `Module.fittingIdeal_prod`: `Fit_l(M × N) = ∑_{k + k' = l} Fit_k(M) Fit_{k'}(N)`
  (Stacks 07ZA (2)).
* `Module.fittingIdeal_baseChange`: `Fit_k(S ⊗ M) = Fit_k(M) S` (Stacks 07ZA (3)).
* `Module.fittingIdeal_zero_prod_quotient`, `Module.fittingIdeal_one_prod_quotient`:
  the example `R/I ⊕ R/J` (Stacks 0H73).
-/

@[expose] public section

open TensorProduct

namespace Module

variable {R : Type*} [CommRing R] {M : Type*} [AddCommGroup M] [Module R M]
  {N : Type*} [AddCommGroup N] [Module R N]

/-- Stacks 07ZA (2): Fitting ideals of a direct sum. -/
theorem fittingIdeal_prod (l : ℕ) :
    fittingIdeal R (M × N) l =
      ∑ x ∈ Finset.antidiagonal l, fittingIdeal R M x.1 * fittingIdeal R N x.2 := by
  sorry

/-- `Fit₀` is multiplicative on direct sums. -/
theorem fittingIdeal_zero_prod :
    fittingIdeal R (M × N) 0 = fittingIdeal R M 0 * fittingIdeal R N 0 := by
  sorry

variable (S : Type*) [CommRing S] [Algebra R S]

/-- Stacks 07ZA (3): Fitting ideals commute with base change. The finiteness assumption is
needed because of the junk value: `ℚ` is not a finite `ℤ`-module, but `ℚ ⊗[ℤ] ℚ` is a
finite `ℚ`-module. -/
theorem fittingIdeal_baseChange [Module.Finite R M] (k : ℕ) :
    fittingIdeal S (S ⊗[R] M) k = (fittingIdeal R M k).map (algebraMap R S) := by
  sorry

variable (R) in
/-- Stacks 0H73: `Fit₀(R/I ⊕ R/J) = IJ`. -/
theorem fittingIdeal_zero_prod_quotient (I J : Ideal R) :
    fittingIdeal R ((R ⧸ I) × (R ⧸ J)) 0 = I * J := by
  sorry

variable (R) in
/-- Stacks 0H73: `Fit₁(R/I ⊕ R/J) = I + J`. -/
theorem fittingIdeal_one_prod_quotient (I J : Ideal R) :
    fittingIdeal R ((R ⧸ I) × (R ⧸ J)) 1 = I ⊔ J := by
  sorry

end Module
