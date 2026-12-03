# Immersing 2c-manifolds into CP^{3c/2}, below the Euclidean cutoff

**Theorem (plausible; two gaps, R and F).** For every even c ≥ 10 there is a closed simply connected 2c-manifold M_0 with the following property. Immersibility in CP^{3c/2} of smooth manifolds homotopy equivalent to M_0 is c.e.-complete. On the same class, immersibility in R^{3c} is decidable, by the base theorem at m = 2c.

If the gaps close, this is the first undecidable case below the Euclidean cutoff. The cutoff would then depend on the target:
- 2c+2 for R^{m+c} and for stably parallelizable targets;
- 2c for CP.

## 1. Set-up (proved)

Let k = 3c/2.
- Since 2c < 2k+1, [M, CP^k] = H²(M). Write x for the class of f.
- By Hirsch, M immerses iff there are x and a rank-c bundle ν with TM ⊕ ν ≅ f_x^*TCP^k.
- Then p(ν) = (1+x²)^{k+1}·p(ν_M).
- The only rational condition is p_{c/2}(ν_x)[M] = ⟨e², [M]⟩, with e a free class in a coset.

**Removing the quadratic form.** Take H^c(M; Z) = 0. Then e = 0, and the condition becomes

P_M(x) := Σ_{0 ≤ j < c/4} C(k+1, j)·⟨x^{2j} ∪ p_{c/2−j}(ν_M), [M]⟩ = 0,

an even polynomial on H²(M) ≅ Z^b, plus finite conditions.

## 2. Lemma D: one even quartic is universal (proved)

For every finite system of integral quadratic equations, every T ≠ 0, every L ≥ 1 and every residue vector r, there is an integral even quartic P(x, s) with these properties:
- P = 0 forces s = ±T;
- the roots with s = T lie in r + LZ and correspond to solutions of the system;
- the roots with s = −T are their negatives.

**Construction.**
1. **Substitute.** Put w = (x − r)/L.
2. **Force integrality.** Add squaring chains v_{t+1} = v_t², so that a denominator of w would have to grow without bound.
3. **Homogenise.** Replace each quadratic E = E_2 + E_1 + E_0 by T²E_2 + TsE_1 + s²E_0.
4. **Combine.** Set P = Σ Ê_i² + (s² − T²)².

Since quadratic systems are Diophantine-universal, solvability of P = 0 is undecidable.

## 3. Realising P_M = N·P on one homotopy type (gap R)

1. **The complex.** Let K = (8-skeleton of (CP^∞)^b) ∨ S⁸.
2. **The thickening.** Thicken K stably to W^{2c}, along a bundle that is trivial on the CP part and has p_2 ≠ 0 on S⁸.
3. **The double.** Let M_0 = ∂(W × I). Then H^c(M_0) = 0 and the odd cohomology vanishes, since 8 < c < 2c−8.
4. **Varying the normal invariant.** Change the normal invariant in the dual part, using Sullivan's [M_0, G/O] ⊗ Q = ⊕ H^{4i}. This moves the coefficients of the degree-2 and degree-4 monomials of P_M freely within a sublattice.
5. **The surgery obstruction.** It fixes the top Pontryagin number. One more dual class, paired with p_2 on S⁸, frees it again.

Scaling P by a large N therefore gives M′_P ≃ M_0 with P_{M′_P} = N·P, computably.

**Gap R:** an explicit Sullivan–Wall realisation, and the exact pairing claims.

## 4. Finite conditions (gap F)

**Periodicity in x (proved).** λ_{x+Ly} = (1+λ_x)(1+λ_y)^L − 1. Since λ is nilpotent, ν_x modulo L′ depends only on x mod L. Together with the base periodicity lemma, the finite obstructions depend only on x mod L.

**Gap F.** The set S̄ of residues where the finite obstructions vanish must be nonempty. Since M_0 is not stably parallelizable, x = 0 is not automatically admissible.

Granting R and F, choose r ∈ S̄ and feed it to Lemma D. Then M′_P immerses in CP^{3c/2} ⟺ the system is solvable.

## Smaller c and other targets
- **c = 6.** P is quadratic, so this case is probably decidable.
- **c = 4 and c = 8.** The form term is unavoidable. For c = 4 (target CP⁶) the condition is one quartic equation:

  Q_M(u) − 21·Q_M(x², x²) − 7⟨x²p_1(ν_M)⟩ = p_2(ν_M)[M].

  Open.
- **HP^k targets.** Bott integrality constrains the variable y = c_2. Open.
