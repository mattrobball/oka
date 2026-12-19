/-
Copyright (c) 2026 Yuichiro Hoshi, Junnosuke Koizumi, Christian Merten. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Yuichiro Hoshi, Junnosuke Koizumi, Christian Merten
-/
-- Modified for Lean v4.36.0-rc1 / Mathlib 2cabef9 by the Hodge-atoms port.
module

public import Mathlib.Algebra.MvPolynomial.Eval
public import TauCeti.RingTheory.MvPolynomial.OrderAt

/-!
# Shifting the variables of a multivariate polynomial

Material for `Mathlib/Algebra/MvPolynomial/Taylor.lean`; see `README.md` on the mirror tree.

Mathlib has `Polynomial.taylor` and `Polynomial.taylorEquiv` in one variable. This file is the
multivariate analogue: substituting `xᵢ + zᵢ` for `xᵢ` is an `R`-algebra automorphism of
`MvPolynomial σ R`, and the coefficients of the image of `p` are the Taylor coefficients of `p`
at `z`.

## Main definitions

- `MvPolynomial.taylor z`: the substitution `p ↦ p(x + z)`.
- `MvPolynomial.taylorEquiv z`: the same map as an algebra automorphism, its inverse being the
  substitution at `-z`.

## Main results

- `MvPolynomial.eval_taylor`: `p(x + z)` evaluated at `w` is `p` evaluated at `w + z`.
  This is the reason to have the definition: it is what turns a statement at a general point
  into the corresponding statement at the origin.
- `MvPolynomial.constantCoeff_taylor`: the constant term of `p(x + z)` is the value of `p`
  at `z` — the zeroth of the Taylor coefficients the first paragraph promises, and the only one
  expressible in this file.

The Taylor substitution and its evaluation lemmas are provided by TauCeti.
-/

@[expose] public section

noncomputable section

namespace MvPolynomial

variable {σ R : Type*}

section CommSemiring

variable [CommSemiring R]

@[simp]
theorem taylorAlgHom_zero : taylor (0 : σ → R) = AlgHom.id R (MvPolynomial σ R) := by
  refine algHom_ext fun i ↦ ?_
  simp

/-- Shifting by `w` and then by `z` is shifting by `z + w`. -/
theorem taylorAlgHom_comp (z w : σ → R) :
    (taylor z).comp (taylor w) = taylor (z + w) := by
  refine algHom_ext fun i ↦ ?_
  simp [add_assoc]

end CommSemiring

section CommRing

variable [CommRing R]

-- `MvPolynomial.taylorEquiv` (the same algebra automorphism `ofAlgHom (taylor z) (taylor (-z))`)
-- is now TauCeti's (TauCeti.RingTheory.MvPolynomial.OrderAt); the lemmas below are about it.

@[simp]
theorem taylorEquiv_apply (z : σ → R) (p : MvPolynomial σ R) :
    taylorEquiv z p = taylor z p :=
  congrFun (coe_taylorEquiv z) p

@[simp]
theorem taylorEquiv_symm_apply (z : σ → R) (p : MvPolynomial σ R) :
    (taylorEquiv z).symm p = taylor (-z) p := by
  rw [taylorEquiv_symm]
  exact congrFun (coe_taylorEquiv (-z)) p

end CommRing

end MvPolynomial
