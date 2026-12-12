/-
Copyright (c) 2026 Pau Cantos Coll. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Pau Cantos Coll
-/
module

public import FittingIdeals.Matrix.MinorsIdeal
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Data.Finset.NatAntidiagonal
public import Mathlib.Data.Matrix.Block

/-!
# Ideals of minors of block matrices

## Main statements (proofs to do)

* `Matrix.minorsIdeal_fromBlocks_diagonal`: for a block-diagonal matrix,
  `I_r = ∑_{r₁ + r₂ = r} I_{r₁}(A₁) I_{r₂}(A₂)` (Stacks 07Z7 (4)).
* `Matrix.mul_minorsIdeal_le_fromBlocks`: for a block upper-triangular matrix,
  `I_{r₁}(A₁) I_{r₂}(A₂) ≤ I_{r₁ + r₂}`. This is not in Stacks; it is used for short exact
  sequences.
-/

@[expose] public section

variable {R : Type*} [CommRing R]

namespace Matrix

variable {m₁ m₂ n₁ n₂ : Type*}

/-- Stacks 07Z7 (4): the ideals of minors of a block-diagonal matrix. -/
theorem minorsIdeal_fromBlocks_diagonal (r : ℕ) (A₁ : Matrix m₁ n₁ R) (A₂ : Matrix m₂ n₂ R) :
    minorsIdeal r (fromBlocks A₁ 0 0 A₂) =
      ∑ x ∈ Finset.antidiagonal r, minorsIdeal x.1 A₁ * minorsIdeal x.2 A₂ := by
  sorry

/-- For a block upper-triangular matrix, products of minors of the diagonal blocks are minors
of the whole matrix. -/
theorem mul_minorsIdeal_le_fromBlocks (r₁ r₂ : ℕ) (A₁ : Matrix m₁ n₁ R) (B : Matrix m₁ n₂ R)
    (A₂ : Matrix m₂ n₂ R) :
    minorsIdeal r₁ A₁ * minorsIdeal r₂ A₂ ≤ minorsIdeal (r₁ + r₂) (fromBlocks A₁ B 0 A₂) := by
  sorry

end Matrix
