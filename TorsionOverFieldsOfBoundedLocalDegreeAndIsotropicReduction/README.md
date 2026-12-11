# Torsion over fields of bounded local degree, and the isotropic reduction

**Status: informal, not independently audited.**

**Label.** Given the announced Alpöge statements (Dec 2026; proofs not public), used jointly: 33 (SerreUniformityQuestion, `LargeImageAbove`) and 23 (UniformMordellCountSharp, `Count`), entering through Theorem 1 of the package UniformCyclicIsogenyDegreesOverFieldsOfBoundedDegree. The derivations are proved. Theorems A, C, D, E and the case K = ℚ of Theorem B are unconditional.

## Setting

K is a number field of degree d, p a prime, ι: ℚ̄ → ℚ̄_p an embedding, v the place of K it induces. For an algebraic extension L ⊂ ℚ̄ of K let L_ι be the compositum of the fields ℚ_p·ι(F), F ⊂ L finite over K. We say L has **local degree ≤ D at ι** if [L_ι : ℚ_p] ≤ D. Then L_ι is a finite extension of ℚ_p and ι(L) ⊂ L_ι. Put

  w(p, D) = 2D(p^D − 1),

an upper bound for the number of roots of unity in any extension of ℚ_p of degree ≤ D.

Examples (all Galois over K): the totally p-adic field K^{tp,v} (largest Galois extension of K in which v splits completely; D = [K_v:ℚ_p]); K·ℚ^{(m)}, where ℚ^{(m)} is the compositum of all number fields of degree ≤ m (D ≤ [K_v:ℚ_p]·[Ω_m:ℚ_p], Ω_m the compositum of all extensions of ℚ_p of degree ≤ m, finite by Krasner); K·ℚ^{(m)}_{ab}; any compositum of these. In general none of them is contained in K·ℚ^{CM}, the field where statement 32 bounds torsion (a cubic field with one real place that is totally split at p lies in ℚ^{tp,p} and in ℚ^{(3)}, but in no totally real or CM field).

## Results

| # | Statement | Status |
|---|---|---|
| A | **Potentially good part, uniform.** If A/K is an abelian variety of dimension g with potentially good reduction at v, and L ⊃ K is any algebraic extension of local degree ≤ D at ι, then #A(L)_tors ≤ c(g, p, D) := (1 + p^{D′/2})^{2g}·p^{gD′²}, D′ = D·4^{4g²}. | proved, unconditional |
| B | **Elliptic curves, uniform.** If [K:ℚ] ≤ d and L/K is Galois of local degree ≤ D at ι, then every elliptic curve E/K satisfies #E(L)_tors ≤ max( w(p,D)²·N_0(d), c(1,p,D) ). Over K = ℚ: #E(L)_tors ≤ max(163·w(p,D)², c(1,p,D)) for every E/ℚ. | proved given 33 + 23 jointly; K = ℚ unconditional (Mazur, Kenku) |
| C | **Isotropic reduction, every dimension.** If L/K is Galois with local degree ≤ D at ι and λ is a polarisation of A defined over K, then w·A(L)_tors is a G_K-stable subgroup, isotropic for every Weil pairing e_n^λ, of index ≤ w^{2g} in A(L)_tors (w = #μ(L) ≤ w(p,D)). So #A(L)_tors ≤ w^{2g}·I_L(A), where I_L(A) is the largest order of a K-rational isotropic subgroup of A all of whose points are L-rational. | proved, unconditional |
| D | **Converse for prime degrees.** Fix K and v. If #E(L)_tors ≤ B for every E/K with split multiplicative reduction at v and every Galois L/K with ι(L) ⊂ K_v, then no E/K with split multiplicative reduction at v has a K-rational ℓ-isogeny for a prime ℓ > B. | proved, unconditional |
| E | **Limit: points stay infinite.** For C/ℚ of ℚ-gonality ≤ m, C(ℚ^{(m)}) is infinite. For a smooth geometrically integral curve C/K with a smooth K_v-point, C(K^{tp,v}) is infinite (Moret-Bailly, cited by name). Every elliptic curve over ℚ has infinite rank over ℚ^{(2)} (UniformDefinitionsOfIntegersAndInfiniteAlgebraicFields, Prop. 2.1). | proved (first); second cited; third from the earlier package |
| F | **Computation.** For L = K^{tp,v}, the group E(L)_tors is computable from E, given 33 + 23 (from E alone when K = ℚ). | proved |

## Why the statements are needed jointly

The field gives two things for free. Local finiteness gives finiteness of A(L)_tors for each fixed A. The Weil pairing confines the part of A(L)_tors that pairs nontrivially to the roots of unity of L_ι, which are bounded by w(p,D). What is left is a K-rational isotropic subgroup (Theorem C), and for elliptic curves isotropic means cyclic: a K-rational cyclic isogeny.

Uniformity in E therefore comes down to a uniform bound for cyclic isogeny degrees over fields of degree ≤ d. That bound needs 33 for the prime support and 23 for the prime-power exponents (UniformCyclicIsogenyDegreesOverFieldsOfBoundedDegree). Neither statement alone gives it. Theorem D shows that some global input of this kind is unavoidable: already the prime-degree part of the conclusion of Theorem B is a uniform isogeny theorem over K, which is open unconditionally for [K:ℚ] ≥ 2.

Statement 32 does not apply. It bounds torsion over K·ℚ^{CM}, which is archimedean in nature: it contains ℚ^{tr} and ℚ^{ab}, but not K^{tp,v} or ℚ^{(3)}. Theorem B is the p-adic counterpart of the CM clause of 32, but only for g = 1.

## Abelian varieties of dimension ≥ 2

Theorem C is exact: uniform torsion over L for g-dimensional abelian varieties with toric reduction at v is equivalent, up to the factor w^{2g}, to a uniform bound on K-rational isotropic subgroups whose points are L-rational. None of the 41 statements bounds isotropic subgroups for g ≥ 2. Statement 32 handles only subgroups with trivial Galois action, and 33 has no analogue for g ≥ 2. So the conjunction gives uniform torsion over bounded-local-degree fields exactly for:

- abelian varieties with potentially good reduction at v (Theorem A, unconditional);
- products of elliptic curves (Theorem B);
- nothing else that we could prove.

## Corollaries

- Uniform torsion over K·ℚ^{(m)} for every E/K, [K:ℚ] ≤ d, with a bound depending only on (d, m), given 33 + 23. Over ℚ it is unconditional; for m = 2, 3 explicit lists are known (prior art), and we did not compare constants.
- Uniform torsion over the totally p-adic field K^{tp,v}, bound depending only on (d, p).
- Fields of this kind give finite torsion but infinitely many curve points (Theorem E). So the finiteness clauses (22, 23, 25, 28) do not descend to them. The only finiteness that descends is torsion, and the 33 + 23 isogeny bound is what makes it uniform.

## Prior art

- Bombieri–Zannier (Northcott and Bogomolov properties for fields with bounded local degrees); Checcoli (fields with uniformly bounded local degrees). Cited by name, not opened. Finiteness of A(L)_tors for a fixed A over such L is probably known in that literature.
- Explicit torsion of elliptic curves over ℚ over ℚ(2^∞) (Fujita; Laska–Lorenz) and over ℚ(3^∞) (Daniels, Lozano-Robledo, Najman, Sutherland). Cited by name.
- Mazur and Kenku (isogenies over ℚ), Serre–Tate (good reduction over K(A[m])), Moret-Bailly (points over totally S-adic fields), Ribet and Zarhin (torsion over ℚ^{ab} and ℚ^{tr}). Cited by name, not opened.
- Sharpens: UniformCyclicIsogenyDegreesOverFieldsOfBoundedDegree, which asked about torsion only over number fields. Answers, for g = 1 and p-adic fields, the gap left by UniformityStatementsFunctionFieldsAndInfiniteExtensions (statement 32 covers only K·ℚ^{CM}).

## Open questions

1. Is #A(K^{tp,v})_tors uniformly bounded for abelian surfaces A/ℚ? By Theorem C this is the question of ℚ-rational isotropic subgroups of toric-reduction surfaces with totally p-adic points.
2. Converse for prime powers in Theorem D.
3. An archimedean-plus-p-adic field: torsion over K·ℚ^{CM}·K^{tp,v}.

## Credits

L. Alpöge and coauthor, announced statements, December 2026. B. Mazur; M. A. Kenku; J.-P. Serre and J. Tate; L. Moret-Bailly; E. Bombieri and U. Zannier; S. Checcoli; Y. Fujita; M. Laska and M. Lorenz; H. Daniels, Á. Lozano-Robledo, F. Najman and A. Sutherland; K. Ribet; Yu. Zarhin; M. Krasner.

Proofs: [Proof.md](Proof.md).
