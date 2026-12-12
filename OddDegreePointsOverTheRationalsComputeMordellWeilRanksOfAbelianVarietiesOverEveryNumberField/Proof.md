# Odd-degree points over the rationals compute Mordell–Weil ranks of abelian varieties over every number field

Status: written proof, not independently audited. §1–§3 are unconditional. §2 uses the companion genus-one hub package. §4 quotes the classical Brauer–Manin theorems named there.

## 0. Setting

K is a number field, p a prime, and K_(p) a Sylow p-field. H10_K(K_(p)) is the set of systems over K with a zero in K_(p). For p = 2 this is the problem of points of odd degree. We use:

- **(Desc)** H10_K(K_(p)) ≤_m H10_ℚ(ℚ_(p)), uniformly in K (SylowFieldsAreComputableWithDecidableRootSetsAndTheirHilbertTenthIsABirationalProblemThatDescendsToTheRationals, Theorem 4);
- **(Tor)** for a smooth commutative group G and α ∈ H¹(K, G), the torsor has a K_(p)-point iff α_p = 0. A G-torsor whose class has p-power order therefore has a K-point iff it has a K_(p)-point (OddDegreePointsOnCurvesOfOddGenus…, Lemma 1.1).

RANK_AV(K) is the function sending an abelian variety A/K, given by equations, to rank A(K). RANK(K) is its restriction to elliptic curves.

## 1. One Sylow field computes all ranks

**Theorem 1.1.** For every prime p and every number field K,

  RANK_AV(K) ≤_tt H10_K(K_(p)) ≤_m H10_ℚ(ℚ_(p)),

uniformly in (K, p). In particular, an oracle for odd-degree points over ℚ computes the Mordell–Weil rank of every abelian variety over every number field.

*Proof.* Let A/K be an abelian variety of dimension a. Steps 1–3 are classical effective algebraic number theory; no Selmer local conditions are needed.

1. Compute a finite set S of places containing the archimedean places, the places above p, and the places of bad reduction.
2. Compute L = K(A[p]) and the finite group H := H¹(K, A[p]; S) of classes unramified outside S. This uses S-units and S-class groups of L.
3. Compute A(K)[p]. Torsion is computable: reductions at two good primes bound it, and the remaining candidates are checked.
4. The Kummer map δ: A(K)/pA(K) ↪ H¹(K, A[p]) is injective with image in H. For each s ∈ H let X_s be the twist of the covering [p]: A → A by s, obtained by Galois descent from L with the explicit cocycle. X_s is an A-torsor whose class is the image of s in H¹(K, A)[p], and

  X_s(K) ≠ ∅ ⟺ s ∈ δ(A(K)/pA(K)).

5. The class of X_s is killed by p, so by (Tor), X_s(K) ≠ ∅ ⟺ X_s(K_(p)) ≠ ∅. The finitely many queries "X_s ∈ H10_K(K_(p))?", for s ∈ H, are computed before any is asked. They give |δ(A(K)/p)| = p^{r+t}, where r = rank A(K) and p^t = |A(K)[p]|. So r is computed.

Composing with (Desc) gives the second reduction. ∎

**Corollary 1.2 (generators).** With the same oracle, Mordell–Weil generators are computable. Search for r independent points, which exist and are found, then p-saturate for the finitely many relevant primes, as in the companion hub package.

**Corollary 1.3 (Ш levels).** With the same oracle, for each k the group δ(A(K)/p^k) ⊂ H¹(K, A[p^k]; S) is computable: p^k-coverings have class of p-power order. So Ш(A/K)[p^k] ≅ Sel^{(p^k)}/δ(A(K)/p^k) is computable for every k once p^k-Selmer groups are computed. Whether Ш(A/K)[p^∞] is finite remains a Σ⁰₂ question relative to the oracle.

## 2. The genus-one hub sits below every single Sylow field

TheGenusOneLayerIsOneTuringDegreePerNumberFieldAndGrowsWithTheField (Theorem A) shows

  RANK(K) ≡_T MW(K) ≡_T GO(K) ≡_T CUR(K) ≡_T D₂(K) ≡_T HTP₂(K) ≡_T BLIN₃(K) ≡_T GT₂(K) =: g_K.

Its Theorem C gives g_K ≤_T RANK_AV(ℚ).

**Theorem 2.1.** For every number field K and every prime p: g_K ≤_T H10_ℚ(ℚ_(p)). This covers:
- points on genus-one curves;
- points on all curves;
- two-unknown equations;
- three-left-unknown bilinear systems;
- points on surfaces of general type over K.

All of these are Turing reducible to odd-degree points over ℚ, and equally to points of degree prime to 3, prime to 5, and so on.

*Proof.* Theorem 1.1 with the hub equivalences. ∎

**Corollary 2.2 (barrier).** If H10_ℚ(ℚ_(p)) is decidable for a single prime p, then:
- g_K = 0 for every number field K;
- the Mordell–Weil group of every abelian variety over every number field is computable;
- the least undecidable dimension d(K) is at least 2 for every K.

So deciding odd-degree points over ℚ is at least as hard as the algorithmic Mordell–Weil problem, and that problem is open without the finiteness of Ш. Ш finiteness is not among the confirmed statements.

## 3. Zero-cycles and the genus-one layer prime by prime

Let Z1(K) be the set of varieties over K with a zero-cycle of degree 1. Let GO^{(ℓ)}(K) be the genus-one curves with a point of degree prime to ℓ.

**Theorem 3.1.**
1. Z1(K) ≡_tt ⊕_ℓ H10_K(K_(ℓ)).
2. GO(K) ≡_tt ⊕_ℓ GO^{(ℓ)}(K).
3. For every p: Z1(K) ≥_m H10_K(K_(p)) ≥_tt RANK_AV(K) ≥_T g_K.

*Proof.* (1, ≤) Given X, search for a closed point; its degree N is found if X is nonempty over K̄, and that is decidable. Then ind X | N, and ind X = 1 iff X(K_(ℓ)) ≠ ∅ for each prime ℓ | N, by (TA). These are finitely many queries computed in advance.

(1, ≥) X(K_(p)) ≠ ∅ iff the disjoint union X ⊔ Spec F has index one, where F is a field of degree N_{p′}, the prime-to-p part of N. Indeed gcd(ind X, N_{p′}) = 1 iff p ∤ ind X, because ind X | N. A tt-reduction from the join is assembled from these many-one reductions.

(2) The forward direction is as in (1), using per | ind | per² for genus one, so that index one means a point.

For the reverse, C(K_(ℓ)) ≠ ∅ ⟺ α_ℓ = 0 ⟺ Pic^m_C(K) ≠ ∅, where m = N_{ℓ′}. Here mα = mα_ℓ because per | N, and m is prime to ℓ. A model of Pic^m_C is computable by Galois descent (as in the companion curve package, Corollary 2.2).

(3) is part (1, ≥) together with Theorem 1.1. ∎

So zero-cycles of degree 1 are at least as hard as the genus-one hub over K, and at most ⊕_ℓ H10_ℚ(ℚ_(ℓ)).

## 4. The proposed Springer candidates are decidable (kill)

A Σ⁰₁-hard class inside Spr_p(K) would make H10_ℚ(ℚ_(p)) Σ⁰₁-complete (TorsorsSeveriBrauer…, Theorem 1). We checked the natural candidates. Each is either decidable or not Springer.

| class | Springer at p? | K-point problem |
|---|---|---|
| torsors under tori, class of p-power order (includes norm varieties N_{L/K}(z) = c with [L:K] a p-power) | yes (Tor) | decidable: Sansuc (1981) shows the algebraic Brauer–Manin obstruction is the only one; Br₁X/Br₀ is finite with generators explicit over the splitting field, and evaluation is trivial outside a computable finite set of places |
| torsors under abelian varieties, class of p-power order | yes | ≡ p-primary Ш period problem; ≤_T g_K-type data; decidable if Ш[p^∞] finite (not assumed) |
| Severi–Brauer SB_r(A), ind A a p-power | yes | decidable (Hasse–Brauer–Noether) |
| Châtelet surfaces y² − az² = P(x), deg P ≤ 4 | yes at p = 2: ind ∣ 2, and index one gives a point (Colliot-Thélène–Coray) | decidable (Colliot-Thélène–Sansuc–Swinnerton-Dyer: Brauer–Manin is the only obstruction, Br X/Br₀ explicit) |
| homogeneous spaces of connected linear groups with connected stabilisers | not in general | Borovoi (1996): the algebraic Brauer–Manin obstruction is the only one; decidable as far as Br_a is computable |
| quadrics (p = 2) | yes | decidable (Hasse–Minkowski) |
| intersections of r ≥ 3 quadrics | **no** (SpringerPrincipleFailsForSmoothCompleteIntersectionsOfThreeOrMoreQuadricsOverEveryNumberField) | Σ⁰₁-complete for unbounded r |

**Consequence.** No Σ⁰₁-hard Springer class can be built from these classes. A hard Springer class would need one of two things:
- varieties that are not covered by a Brauer–Manin-sufficiency theorem, which is the rationally connected frontier (Colliot-Thélène's conjecture predicts sufficiency there, so a hard rationally connected Springer class would refute it at the level of zero-cycles);
- torsors under abelian varieties with infinite Ш[p^∞]. By Theorem 1.1 and the companion genus-one packages, such a class would at once make RANK_AV undecidable.

## 5. Status of H10_ℚ(ℚ_(p))

- Upper bound: Σ⁰₁ (c.e.).
- Lower bound (new): ≥_tt RANK_AV(K) for every K, hence ≥_T g_K for every K.
- Neither decidability nor Σ⁰₁-hardness is known. Decidability would solve the algorithmic Mordell–Weil problem over all number fields. Hardness cannot come from a definition of ℤ, by Fehm's theorem on large fields, and cannot come from any class in the table of §4.

## References

J.-J. Sansuc, Groupe de Brauer et arithmétique des groupes algébriques linéaires (1981). M. Borovoi, The Brauer–Manin obstructions for homogeneous spaces (1996). J.-L. Colliot-Thélène, J.-J. Sansuc, P. Swinnerton-Dyer (1987); J.-L. Colliot-Thélène, D. Coray (1979). E. Schaefer, M. Stoll; B. Poonen, E. Schaefer (descent). A. Fehm (subfields of ample fields). Alpöge et al. (Dec 2026, confirmed), through the companion hub package; M. Bhargava, A. Burungale, arXiv 2612.08971. Companion packages: SylowFieldsAreComputableWithDecidableRootSetsAndTheirHilbertTenthIsABirationalProblemThatDescendsToTheRationals; TorsorsSeveriBrauerVarietiesAndPairsOfQuadricsSatisfyASpringerPrincipleOverSylowFieldsButIntersectionsOfFiveQuadricsDoNot; ZeroCyclesOfDegreeOneLieAboveEverySylowFieldProblemAndChernNumbersPrimeToPForcePoints; TheGenusOneLayerIsOneTuringDegreePerNumberFieldAndGrowsWithTheField; OddDegreePointsOnCurvesOfOddGenusAreThePeriodOfThePicardTorsorAndBoundedDegreePointsAreComputableBelowHalfTheGonality; SpringerPrincipleFailsForSmoothCompleteIntersectionsOfThreeOrMoreQuadricsOverEveryNumberField.
