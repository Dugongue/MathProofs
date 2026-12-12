# Rational points on geometrically integral projective hypersurfaces are many-one complete over every number field: proofs

Status: written proof, not independently audited. The smooth case (Poonen, JEMS 2009, §12, question (iii)) remains **open**. §2 explains why the method used here cannot reach it.

## 0. Conventions and inputs

K is a number field, and 𝔭 a fixed finite prime of K with completion K_𝔭, valuation v, ring O_𝔭 and uniformiser π. A projective variety X ⊆ ℙ^N is given by forms over K. n_K is the least number of unknowns for which H10(K) is many-one Σ⁰₁-complete. For ℚ, n_ℚ ≤ 27 unconditionally, and n_ℚ ≤ 22 under the premises of the external 3k+8 selector.

Inputs:
- (★): ℤ is Diophantine in every number field (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971).
- The companion package SmoothProjectiveHassePrincipleIsManyOneCompleteInDimensionTwoAboveTheUnknownCount, cited as (SP2). It gives, computably in f, an everywhere locally soluble SPGI variety Y_f of dimension n + 2 with Y_f(K) ≠ ∅ exactly when f has a zero in K^n.
- Bertini's irreducibility theorem (Jouanolou, *Théorèmes de Bertini et applications*, Thm 6.3). If Z is geometrically irreducible and φ: Z → ℙ^M is a morphism with dim φ(Z) ≥ 2, then φ^{-1}(H) is geometrically irreducible for a general hyperplane H. In characteristic 0 it is also generically reduced.

## 1. Local confinement with a geometrically integral output

**Lemma 1.1 (a 𝔭-unit norm form).** For every r ≥ 1 there is a computable form N_r of degree r in r variables over K such that v(N_r(y)) = 0 for every primitive y ∈ O_𝔭^r.

*Proof.* Choose a monic g ∈ O_K[t] of degree r whose reduction mod 𝔭 is irreducible. Then g is irreducible over K_𝔭, L := K[t]/(g) is a field, L ⊗ K_𝔭 is the unramified extension of degree r, and O_𝔭[α] is its ring of integers. Put N_r(y) := N_{L/K}(Σ y_i α^{i−1}). For primitive y, the element Σ y_i α^{i−1} is not in π·O_𝔭[α], so it is a unit, and its norm is a unit. ∎

**Theorem 1.2.** Let X ⊆ ℙ^N (N ≥ 3) be cut out by forms F_1, …, F_r, with r ≥ 2 and codim X ≥ 2. There is a computable form Φ such that the hypersurface H := V(Φ) ⊂ ℙ^N satisfies:
(a) H is geometrically integral;
(b) H(K_𝔭) = X(K_𝔭), and hence H(K) = X(K);
(c) X ⊆ H, so H(K_v) ⊇ X(K_v) for every place v;
(d) H is singular along X.

*Proof.* Multiply each F_i by suitable powers of the coordinates, so that all F_i have a common degree e and still cut out X set-theoretically. Let H_0 := N′(x_0, …, x_N) be the form of Lemma 1.1 in N + 1 variables, of degree N + 1. For forms c_α of degree N + 1 (one for each multi-index α with |α| = r) whose coefficients all lie in 𝔭, put

  Φ := N_r(F_1, …, F_r)·H_0 + Σ_{|α| = r} c_α·F^α.

*(b) holds for every such choice.* Let x ∈ O_𝔭^{N+1} be primitive. If F(x) = 0, then Φ(x) = 0. Otherwise write F(x) = π^m y with y primitive. Then

  Φ(x) = π^{rm} (N_r(y) H_0(x) + Σ c_α(x) y^α).

The first term in the bracket has valuation 0 (Lemma 1.1, applied twice), and the second has valuation ≥ 1. So Φ(x) ≠ 0.

*(a) holds for a suitable choice.* Let 𝒥 be the K-space of forms Σ c_α F^α with deg c_α = N + 1. It is a linear system with base locus X, and the associated rational map ℙ^N ⇢ ℙ(𝒥^∨) is birational onto its image: the members F_1^r·x^β, for monomials x^β of degree N + 1, already separate points off X. Apply Bertini to this map on ℙ^N ∖ X. A general member of 𝒥 is geometrically irreducible and reduced off X. Since codim X ≥ 2, its closure has no extra component along X. The allowed choices of Φ form the translate N_r(F) H_0 + 𝔭-lattice inside 𝒥, which is Zariski dense in 𝒥 ⊗ K̄. So some allowed Φ is geometrically integral. Absolute irreducibility of a given form is decidable, so a search finds one.

(c) Φ ∈ (F_1, …, F_r). (d) Φ ∈ (F_1, …, F_r)^r with r ≥ 2, so Φ vanishes to order ≥ 2 along X. ∎

## 2. Why local confinement cannot give smooth hypersurfaces

**Proposition 2.1.** Let H ⊂ ℙ^N be a hypersurface and X ⊂ H a closed subvariety with dim X < N − 1. Suppose H(K_w) = X(K_w) for some place w. Then H is singular at every point of X(K_w). In particular every K-point of H is singular.

*Proof.* If H were smooth at x ∈ H(K_w), then near x the set H(K_w) would be a K_w-analytic manifold of dimension N − 1. It would then not be contained in X(K_w), which has local analytic dimension ≤ dim X < N − 1. ∎

So any construction that confines the K-points of a hypersurface to a smaller variety through the points at one place produces hypersurfaces whose rational points are all singular. Poonen's question (iii) needs the K-points at smooth points, and every K-point of a smooth hypersurface is smooth. This turns the "sum of squares and norm encodings" kill recorded in the package HypersurfaceHassePrinciple into a statement.

## 3. Complexity consequences

**Theorem 3.1.** For every number field K, the following are many-one Σ⁰₁-complete:
(a) the existence of a K-point on geometrically integral projective hypersurfaces in ℙ^{2n_K + 5};
(b) the Hasse principle for geometrically integral projective hypersurfaces in ℙ^{2n_K + 5}.

Also, the everywhere locally soluble, pointless, geometrically integral hypersurfaces in ℙ^{2n_K + 5} form a Π⁰₁-complete set. For ℚ the ambient space is ℙ^{59} unconditionally, or ℙ^{49} under the selector premises.

*Proof.* Membership: search for a point; local solubility of a projective variety is decidable.

Hardness: map f to Y_f of (SP2), which is SPGI of dimension d = n_K + 2. Embed Y_f in some ℙ^M and project isomorphically from a K-rational linear subspace that misses the secant variety. Such subspaces form a dense open subset of a Grassmannian, so a K-rational one exists and a search finds it. This gives Y_f ⊂ ℙ^{2d+1} = ℙ^{2n_K + 5}, of codimension d + 1 ≥ 2.

Apply Theorem 1.2 to get H_f. Then H_f(K) = Y_f(K), and H_f(K_v) ⊇ Y_f(K_v) ≠ ∅ for all v. So HP(H_f) ⇔ Y_f(K) ≠ ∅ ⇔ f has a zero. ∎

**Proposition 3.2 (the decidable side, smooth fixed degree).** Fix d ≥ 2. For smooth hypersurfaces of degree d in ℙ^{s−1} over K with s > (d − 1)2^d, the existence of a K-point is decidable.

*Proof.* Skinner (*Forms over number fields and weak approximation*, Compositio Math. 106 (1997)) proves the Hasse principle for such forms over every number field, extending Birch. Local solubility is decidable (package HypersurfaceHassePrinciple, Decidability, Thm 1; the argument there is written over ℚ and extends verbatim to K). ∎

**Remark 3.3.** The hypersurfaces H_f of Theorem 3.1 have degree r e + N + 1, which grows with f, and they are singular along Y_f. Neither feature can be removed without new ideas:
- Fixed degree. No fixed-degree single-equation encoding of H10(K) via projective hypersurfaces is known. Anisotropic forms of a fixed degree exist only in boundedly many variables (Birch), so the norm combination of §1 needs a degree that grows with the number of equations.
- Smoothness. See Proposition 2.1.

Smooth hypersurfaces of dimension ≥ 3 are simply connected with Br = Br K. So any undecidability result for them would produce, as in the package HypersurfaceHassePrinciple, Hasse failures that are not explained by the étale Brauer–Manin or descent obstruction. Over every number field, such failures in the class of all nice varieties are now Π⁰₁-complete (package BrauerManinSufficiencyForTheHassePrincipleIsManyOneCompleteOverEveryNumberField). For hypersurfaces they remain unknown.

## 4. Open questions

1. Poonen (iii): smooth hypersurfaces of unbounded degree.
2. A fixed degree d, and the least d, for which K-points on (possibly singular) geometrically integral projective hypersurfaces of degree d are undecidable.
3. Normal or isolated-singularity hypersurfaces. Proposition 2.1 forbids only the confinement route.

## References

L. Alpöge et al. (Dec 2026, confirmed). M. Bhargava, A. Burungale, arXiv 2611.16130, 2612.08971. B. Poonen, JEMS 11 (2009). J.-P. Jouanolou, *Théorèmes de Bertini et applications*, Birkhäuser (1983). B. J. Birch, Proc. Roy. Soc. A 265 (1962). C. M. Skinner, Compositio Math. 106 (1997). Companion packages: SmoothProjectiveHassePrincipleIsManyOneCompleteInDimensionTwoAboveTheUnknownCount, HypersurfaceHassePrinciple, BrauerManinSufficiencyForTheHassePrincipleIsManyOneCompleteOverEveryNumberField.
