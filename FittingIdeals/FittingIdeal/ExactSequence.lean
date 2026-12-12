/-
Copyright (c) 2026 Pau Cantos Coll. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Pau Cantos Coll
-/
module

public import FittingIdeals.FittingIdeal.Operations
public import Mathlib.Algebra.Exact.Basic
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.DiscreteValuationRing.Basic
public import Mathlib.RingTheory.Length

/-!
# Fitting ideals, exact sequences and Dedekind domains

These results are not in Stacks 07Z6; they are what applications to lattices and congruence
modules need.

## Main statements (proofs to do)

* `Module.fittingIdeal_zero_mul_le_of_exact`: `Fit₀(M') Fit₀(M'') ≤ Fit₀(M)` for an exact
  sequence `M' → M → M'' → 0`.
* `Module.fittingIdeal_zero_pi_quotient`: `Fit₀(⨁ R/(aᵢ)) = (∏ aᵢ)`.
* `Module.fittingIdeal_zero_eq_maximalIdeal_pow_length`: over a DVR, `Fit₀(M) = 𝔪^length(M)`.
* `Module.fittingIdeal_zero_eq_mul_of_exact`: over a Dedekind domain, `Fit₀` is
  multiplicative on short exact sequences.
-/

@[expose] public section

namespace Module

variable {R : Type*} [CommRing R]
  {M' : Type*} [AddCommGroup M'] [Module R M']
  {M : Type*} [AddCommGroup M] [Module R M]
  {M'' : Type*} [AddCommGroup M''] [Module R M'']

/-- For an exact sequence `M' → M → M'' → 0`, `Fit₀(M') Fit₀(M'') ≤ Fit₀(M)`. Equality can
fail, e.g. for `𝔪/𝔪² → R/𝔪² → R/𝔪 → 0` over a local ring. -/
theorem fittingIdeal_zero_mul_le_of_exact (f : M' →ₗ[R] M) (g : M →ₗ[R] M'')
    (hfg : Function.Exact f g) (hg : Function.Surjective g) :
    fittingIdeal R M' 0 * fittingIdeal R M'' 0 ≤ fittingIdeal R M 0 := by
  sorry

variable (R) in
/-- `Fit₀(R/(a₁) ⊕ ⋯ ⊕ R/(aₙ)) = (a₁ ⋯ aₙ)`. -/
theorem fittingIdeal_zero_pi_quotient {n : ℕ} (a : Fin n → R) :
    fittingIdeal R ((i : Fin n) → R ⧸ Ideal.span {a i}) 0 = Ideal.span {∏ i, a i} := by
  sorry

/-- Over a discrete valuation ring, the zeroth Fitting ideal of a finite torsion module is
`𝔪 ^ length(M)`. -/
theorem fittingIdeal_zero_eq_maximalIdeal_pow_length [IsDomain R] [IsDiscreteValuationRing R]
    [Module.Finite R M] (hM : Module.IsTorsion R M) :
    fittingIdeal R M 0 = IsLocalRing.maximalIdeal R ^ (Module.length R M).toNat := by
  sorry

/-- Over a Dedekind domain, `Fit₀` is multiplicative on short exact sequences of finite
modules. (For non-torsion modules both sides are `0`.) -/
theorem fittingIdeal_zero_eq_mul_of_exact [IsDedekindDomain R] [Module.Finite R M]
    (f : M' →ₗ[R] M) (g : M →ₗ[R] M'') (hf : Function.Injective f)
    (hfg : Function.Exact f g) (hg : Function.Surjective g) :
    fittingIdeal R M 0 = fittingIdeal R M' 0 * fittingIdeal R M'' 0 := by
  sorry

end Module
