# Density hardness via fibrations reduces to soluble-fibre sets and is blocked over rational bases with rationally connected fibres: proofs

Status: written proof, not independently audited. Sections 1–3 are unconditional. Section 4 is conditional on the named conjectures (Colliot-Thélène's conjecture, Schinzel's hypothesis / the Harpaz–Wittenberg fibration conjecture, finiteness of Ш); it is a barrier, not a theorem about hardness. This is a partial and largely negative result.

## 0. Setting

K is a number field. DENSE(X): X(K) Zariski dense in X. HIL(X): X(K) not thin. WA, WA_T, WWA as in WeakApproximationIsDecidableOnCurvesAndDensityHardnessNeedsFibrewiseDenseWitnesses. Absolute hardness of DENSE, WA, WWA and HIL is open over every K; the relative (soluble-fibre) versions are complete (WeakApproximationAndDensityOfSolubleFibresAreCompleteAtLevelsTwoAndThreeOverEveryNumberField). The open conditional route is the fibrewise-dense witness hypothesis (FD).

## 1. Birational invariance: accumulation and confinement are useless here

**Proposition 1.1.** (a) DENSE and HIL depend only on the function field: if X ⇢ X' is birational between integral K-varieties, DENSE(X) ⇔ DENSE(X') and HIL(X) ⇔ HIL(X'). (b) WA_T, WA and WWA depend only on the function field among smooth proper K-varieties.

*Proof.* (a) Let U ⊆ X and U' ⊆ X' be dense opens identified by the map. If X(K) is dense in X then U(K) = X(K) ∩ U is dense in U (U is open), hence U'(K) is dense in X'. Thinness: a subset of X(K) is thin iff its intersection with U(K) is thin, since X ∖ U is a type-1 thin set; and thinness is preserved by isomorphisms. (b) For smooth proper varieties, the implicit function theorem shows U(K_v) is dense in X(K_v) for dense open U, so approximation on X is approximation on U; this is the standard birational invariance (Colliot-Thélène). ∎

**Consequence.** Every operation that modifies a variety along a proper closed subset leaves DENSE, HIL, WA and WWA unchanged. Two such operations do change other questions:
- blowing up ℙ^M along a Hilbert-tenth encoding makes the growth exponent of point counts undecidable, while DENSE, HIL and WA are all true (RationalPointCountsOnSmoothProjectiveRationalVarietiesHaveUndecidableGrowthExponentsOverEveryNumberField);
- local confinement (a hypersurface H with H(K) = X(K)) preserves the K-point set and hence all counting questions (InfinitelyManyRationalPointsOnProjectiveHypersurfacesIsEquivalentToTheAffineProblemOverEveryNumberField), but makes DENSE, HIL and WA false.
So a reduction to DENSE, HIL or WA must change the birational class with the instance, and in a way that is not visible on any proper closed subset. Since all existing Σ⁰₁-hard families put their K-points into a proper closed subset (the witness-coordinate barrier), none of them can be adapted.

## 2. Point-dense fibrations

Call a class 𝒫 of K-varieties *point-dense* if every member Z with Z(K) ≠ ∅ has Z(K) Zariski dense. Unconditional examples:
- (P1) smooth quadrics of dimension ≥ 1 and Severi–Brauer varieties (a point makes them rational);
- (P2) smooth cubic surfaces (a point makes them unirational: Segre, Kollár);
- (P3) smooth proper models of Châtelet surfaces (a point makes them unirational: Colliot-Thélène–Sansuc–Swinnerton-Dyer);
- (P4) torsors under connected linear algebraic groups (a point makes the torsor isomorphic to the group, which is unirational over a field of characteristic 0);
- (P5) torsors under a fixed abelian variety A with A(K) Zariski dense.

**Theorem 2.1 (transfer).** Let p: X → B be a dominant morphism of integral K-varieties and B_0 ⊆ B a dense open over which the fibres are geometrically integral of dimension dim X − dim B and belong to a point-dense class. Let Sol := {b ∈ B_0(K) : X_b(K) ≠ ∅}. Then DENSE(X) ⇔ Sol is Zariski dense in B.

*Proof.* (⇒) If X(K) is dense, so is X(K) ∩ p^{-1}(B_0), and its image p(X(K) ∩ p^{-1}B_0) ⊆ Sol is dense in B because p is dominant. (⇐) Let Z be the Zariski closure of X(K). For b ∈ Sol, X_b(K) is dense in X_b, so X_b ⊆ Z. Some irreducible component Z_1 of Z contains X_b for a Zariski-dense set of b ∈ Sol (finitely many components cover a dense set, so one of them covers a dense subset). Then p(Z_1) is dense in B, and the generic fibre of Z_1 → B has dimension dim X − dim B (fibres over a dense set have that dimension, and fibre dimension is upper semicontinuous on the image). So dim Z_1 ≥ dim X, hence Z_1 = X. ∎

**Corollary 2.2.** (FD) is equivalent, for the purposes of density hardness, to the existence of a computable family of point-dense fibrations whose soluble-fibre sets have undecidable (Π⁰₂-hard, or merely Σ⁰₁- or Π⁰₁-hard) density. If the base is a curve with B(K) infinite, density of Sol is infinitude of Sol.

## 3. For rationally connected point-dense fibres, Sol is decidable

**Theorem 3.1.** For fibres of types (P1), (P3) and for torsors under tori (part of (P4)), the predicate "X_b(K) ≠ ∅" is decidable uniformly in b ∈ B_0(K). Hence Sol is a decidable subset of B(K).

*Proof.* In each case the Brauer–Manin obstruction is the only obstruction to the Hasse principle for the fibre: Hasse–Minkowski for quadrics, Châtelet–Hasse for Severi–Brauer varieties, Colliot-Thélène–Sansuc–Swinnerton-Dyer for Châtelet surfaces, Sansuc for torsors under tori. For each fibre the group Br X_b/Br K is finite and computable with explicit representatives (quaternion algebras for Châtelet surfaces; a Galois-cohomology computation for torus torsors), local solubility is decidable, and the Brauer–Manin set is decided by finitely many local evaluations at the places of bad reduction plus the real places (finitely many, computable from b). ∎

So along these routes, density hardness needs an undecidable density (for a curve base: infinitude) of a *decidable* set of base points. This is not excluded in general (infinitude of decidable sets is Π⁰₂-complete), but the sets that arise are of an arithmetic shape: "the fibre over b satisfies finitely many local and reciprocity conditions at the primes dividing the values at b of fixed polynomials".

## 4. The conditional barrier

**Proposition 4.1 (rational base).** Assume Colliot-Thélène's conjecture (for rationally connected Y, Y(K) is dense in Y(A_K)^{Br}) and that Br Y/Br K is computable for the varieties below (true for the explicit families of §3 by Kresch–Tschinkel). Let B be K-rational and the fibres of p: X → B rationally connected (for example of types (P1)–(P4) with linear groups). Then X is rationally connected (Graber–Harris–Starr), DENSE(X) ⇔ X(A_K)^{Br} ≠ ∅, and DENSE is decidable on any computable family of such fibrations.

So, conditionally, no point-dense fibration over a rational base with rationally connected fibres is density-hard. Over ℙ^1 the conjecture is known in many of these cases under Schinzel's hypothesis (H) (Colliot-Thélène–Swinnerton-Dyer for conic and Severi–Brauer bundles; Harpaz–Wittenberg in the general form of their fibration conjecture), and unconditionally in some (Harpaz–Wittenberg for abelian splitting fields of bounded degree, Browning–Matthiesen for norm forms).

**Proposition 4.2 (genus-one base).** Assume moreover Ш(E) finite and the Harpaz–Wittenberg fibration conjecture over curves of genus one. For p: X → E with E an elliptic curve and rationally connected fibres, X(K) is dense in X(A_K)^{Br} whenever E(K) is infinite (and X(A_K)^{Br} ≠ ∅), and E(K) is computable. So DENSE is decidable on such families.

*Proof sketch.* With Ш(E) finite, E(K) and its rank are computable by descent. The fibration statement over a base curve with finitely generated Mordell–Weil group and finite Ш is the curve case of the Harpaz–Wittenberg conjecture (Wittenberg's results for fibrations over curves of positive genus). Then DENSE(X) ⇔ E(K) infinite and X(A_K)^{Br} ≠ ∅. ∎

**Conclusion (barrier).** Under these conjectures, a density-hard family of nice varieties over K cannot be
- rationally connected (5ed1a4f, Remark 4.1),
- of general type or dominate one (Bombieri–Lang, confirmed),
- a point-dense fibration over a rational base or a genus-one curve with rationally connected fibres (Propositions 4.1–4.2),
- a curve or an abelian variety (decidable modulo rank, 5ed1a4f).
What remains are special varieties of dimension ≥ 2 such as K3 surfaces, elliptic surfaces with varying Mordell–Weil rank, and fibrations over bases of dimension ≥ 2 that are neither rational nor general type. In all of these the soluble or dense-point sets are controlled by ranks and Ш of varying genus-one fibres or by points on K3 surfaces, about which none of the 41 confirmed statements says anything (no Selmer or Ш statement is among them; RationalPointsOnSurfacesOfGeneralTypeAreTuringEquivalentToTheGenusOneLayerOverEveryNumberField).

## 5. Status table (every number field K)

| Item | Status |
|---|---|
| DENSE, HIL (integral varieties), WA, WWA (nice varieties) | birational invariants (Prop 1.1) |
| DENSE on point-dense fibrations | ⇔ density of soluble-fibre set (Thm 2.1) |
| soluble-fibre set for quadric, Severi–Brauer, Châtelet, torus-torsor fibres | decidable set (Thm 3.1) |
| DENSE on RC fibrations over rational bases | decidable under CT (Prop 4.1) |
| DENSE on RC fibrations over elliptic curves | decidable under CT, Ш finite, HW (Prop 4.2) |
| absolute DENSE, WA, WWA, HIL hardness | OPEN; must come from special non-RC varieties of dimension ≥ 2 (conditional barrier) |

## References

J.-L. Colliot-Thélène, J.-J. Sansuc, P. Swinnerton-Dyer, J. reine angew. Math. 373–374 (1987). J.-J. Sansuc, J. reine angew. Math. 327 (1981). J.-L. Colliot-Thélène, P. Swinnerton-Dyer, J. reine angew. Math. 453 (1994). Y. Harpaz, O. Wittenberg, Ann. of Math. 2016 and J. Amer. Math. Soc. 2020 (fibration method). O. Wittenberg, Lecture Notes in Math. 1901 (2007). T. Graber, J. Harris, J. Starr, J. Amer. Math. Soc. 16 (2003). A. Kresch, Y. Tschinkel, Adv. Math. 2008 (effectivity of Brauer–Manin). J. Kollár, Unirationality of cubic hypersurfaces, J. Inst. Math. Jussieu 2002. T. Browning, L. Matthiesen, Ann. Sci. ÉNS 2017. Alpöge et al. (Dec 2026, confirmed), statement 25. Companion packages named in the text.
