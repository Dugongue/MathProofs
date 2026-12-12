# Proofs

Status: informal, not independently audited.

## 0. Data and cited algorithms

X ⊂ ℙ^N is a smooth projective variety over a field k finitely generated over ℚ, given by homogeneous equations; k ⊂ ℂ is given by a presentation (a transcendence basis and a primitive element), so field arithmetic in k is computable. Line bundles L are given as invertible sheaves by graded modules (equivalently by Cartier divisors). All geometric properties are taken over k̄ ⊂ ℂ; by flat base change h^i(X_ℂ, L) = h^i(X_k, L), and existence statements over ℂ and over k̄ agree, because a finite-type k̄-scheme has a ℂ-point iff it has a k̄-point (Nullstellensatz).

Cited algorithms, by name:
- **[Coh]** Cohomology of coherent sheaves on projective space is computable from a graded presentation (Bayer–Mumford; Eisenbud, *The Geometry of Syzygies*; Decker–Eisenbud, *Sheaf algorithms*).
- **[Fin]** For fixed X, A and a bound d, the scheme Hom_{≤d}(ℙ¹, X) of morphisms with deg f*A ≤ d, and the Chow variety of curves of A-degree ≤ d, are quasi-projective schemes of finite type whose equations are computable (Kollár, *Rational curves on algebraic varieties*, I.1; Gotzmann's regularity bound for Hilbert schemes). The same holds for the Chow variety of effective divisors of A-degree ≤ d.
- **[QE]** The first-order theory of algebraically closed fields of characteristic 0 is decidable, with parameters from k (Tarski–Chevalley). In particular, nonemptiness of a constructible set given by equations and inequations over k is decidable.

## 1. Theorem 1

(a) h^i(X, L_{e,n}) is computable by [Coh], from a presentation of L_0 ⊗ L_1^e ⊗ L_2^n, which is computable from (e, n). Note that negative powers are duals, which are computable too.

(b) L effective iff h^0(X, L) > 0, by (a).

(c) Let V = H^0(X, L) with a computed basis s_0, …, s_r (from [Coh]), so |L| = ℙ(V). The divisor of s = Σ λ_j s_j is non-integral iff it is a sum D_1 + D_2 of two nonzero effective divisors, or it has a multiple component (also of that form). The A-degrees of D_1, D_2 lie between 1 and deg_A(L) − 1. By [Fin] the Chow variety C_{<deg_A L} of effective divisors of smaller A-degree is of finite type, with computable equations, and addition of divisors C × C → C_{deg_A L} is a morphism given by multiplying defining forms. So "some member of |L| is integral" is the sentence: ∃ λ ≠ 0 such that div(Σλ_j s_j) is not in the image of the addition map on the finitely many components of C_{<deg} × C_{<deg}. This is first-order over k̄ in the coordinates, and [QE] decides it.

(d) By [Fin], Hom_{=e}(ℙ¹, X) := {f : deg f*A = e} is a computable finite-type scheme (open and closed in Hom_{≤e}). deg f*L_2 is locally constant on it (it is the intersection number of a flat family of curves with a fixed divisor class), so it is constant on connected components. Compute the components (primary decomposition over k, then the k̄-components, which are defined over a computable finite extension), pick a point on each one (it exists by the Nullstellensatz and is found by [QE]), and compute deg f*L_2 at that point. Then (e, n) is in the answer set iff some component has value n. Nonconstancy is automatic for e ≥ 1. For e ≤ 0 there is no nonconstant f, since A is ample.

(e) Identical, with the Chow variety of integral curves of A-degree e (the integral locus is constructible, EGA IV 9.7.7, and computable by the method of (c)).

Uniformity: every step is an algorithm in all the data. ∎

**Corollary.** For one fixed X and fixed markings, each answer set R = {(e, n) : …} of Theorem 1 is decidable. So, writing R_e = {n : (e, n) ∈ R}, every R_e is decidable uniformly in e. If R_e = W_e held for all e, then n ∈ W_e would be decidable, which is false. So no problem of Theorem 1 is fixed-object universal on a fixed X. (Questions quantifying over all n, such as "R_e = ℕ", are still Π⁰₁ for a uniformly decidable family and need not be decidable; the README's phrase about index sets refers only to the failure of universality.) ∎

## 2. Proposition 2 (nefness on surfaces)

Let X be a smooth projective surface and L a line bundle.

- If L is nef then L² ≥ 0 (Kleiman). So L² < 0 implies "not nef".
- Suppose L² > 0. Then L·A ≠ 0. If L·A < 0, L is not nef. If L·A > 0, then L is big (Riemann–Roch: h^0(mL) + h^2(mL) ≥ m²L²/2 + O(m), and h^2(mL) = h^0(K − mL) = 0 for m large, since (K − mL)·A < 0). So there is m_0 with h^0(m_0 L) > 0, found by computing h^0(mL) for m = 1, 2, … (the search terminates). Fix a nonzero s ∈ H^0(m_0 L) and decompose div(s) into irreducible components C_1, …, C_t (computable). *Claim:* L is nef iff L·C_i ≥ 0 for all i. If L·C < 0 for an irreducible curve C, then every effective divisor D ≡ m_0 L has D·C < 0, so C is a component of D; in particular C is some C_i. Conversely, a C_i with L·C_i < 0 witnesses non-nefness.
- In general, "L not nef" is Σ⁰₁: enumerate integral curves (Chow varieties of increasing degree, [Fin]) and test L·C < 0. "L big" is Σ⁰₁: search for m with h^0(mL − A) > 0 (Kodaira's lemma). "Some multiple of L has base locus of codimension ≥ 2" (movable), and "some multiple is base-point-free" (semiample), are Σ⁰₁ by computing base loci of |mL| for m = 1, 2, …. ∎

The case L² = 0 is not covered: then L may be nef with no curve certificate (for instance the fibre class of an elliptic fibration has L·C ≥ 0 for infinitely many relevant curves). This is the OPEN entry.

## 3. Proposition 3 (Dehn fillings of a fixed 3-manifold)

Let M be compact, orientable, with ∂M a torus, given by a triangulation, and let s = p/q range over slopes. A triangulation of the filling M(s) is computable from (M, s) (attach a solid torus by a layered triangulation realising the slope). If P is decidable uniformly on triangulated closed orientable 3-manifolds, then s ↦ [M(s) ∈ P] is computable. Homeomorphism of closed orientable 3-manifolds is decidable (Kuperberg, *Algorithmic homeomorphism of 3-manifolds as a corollary of geometrization*, Pacific J. Math. 301 (2019); cited). Hyperbolicity, being Seifert fibred, being Haken, and H_1 are decidable (geometrisation-based algorithms, as surveyed there; H_1 by linear algebra).

If int M is hyperbolic, the 6-theorem (Agol, Geom. Topol. 4 (2000); Lackenby, Invent. Math. 140 (2000)) says that every slope of length > 6 on a suitable maximal horospherical cusp torus gives a hyperbolic filling (by geometrisation). The cusp shape is computable to any precision from the hyperbolic structure, which is found by solving Thurston's gluing equations (decidable over ℚ̄). So the finitely many slopes of length ≤ 6 can be listed, and for those hyperbolicity is decided individually. Hence {s : M(s) hyperbolic} is the complement of a computable finite set. ∎

The point is negative: a fixed 3-manifold with slope markings carries no universal problem among decidable topological properties. A Σ⁰₁-complete property of closed 3-manifolds, if one existed, would be needed. Domination (open question 2 of the README) is the natural candidate, and its status is not known to us.
