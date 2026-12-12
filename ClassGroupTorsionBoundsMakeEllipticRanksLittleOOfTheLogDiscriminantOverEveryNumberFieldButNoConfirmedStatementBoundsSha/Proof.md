# Proof: class-group torsion bounds make elliptic ranks o(log disc) over every number field, but no confirmed statement bounds Ш

K is a number field of degree d, with discriminant D_K, r_1 real and r_2 complex places. E: y² = f(x) with f ∈ O_K[x] monic, separable, of degree 3, and Δ = disc(f) ∈ O_K \ {0}. N(·) is the absolute norm. ω_K(𝔞) is the number of prime ideals dividing 𝔞.

## 0. The confirmed inputs used

- **(CG)** ClassGroupsAndFields, ClassGroupTorsionWith: for all d', ℓ, g ≥ 1 and every number field F of degree d', #Cl(F)[ℓ] ≤ C(d', ℓ, g)·|D_F|^{1/(g+1)}, with C explicit (a tower of five exponentials).
- **(HG)** LangSilvermanConjecture, HeightGap: for every abelian variety A/F of dimension g_A, every embedding c and B = (2[F:ℚ])^{Ack(32, g_A)}: ĥ_c(P) ≥ 1/B for P non-torsion, and #{P ∈ Γ : ĥ_c(P) ≤ T} ≤ B(√(BT) + 1)^r for every subgroup Γ of rank ≤ r.
- **(Sz)** SzpiroConjecture, the field form: log N(Δ_min) ≤ (6 + ε)·log N(f_E) + O_{d,ε}(1 + log|D_K|) (used only in Corollary 1.3).

## 1. The 2-Selmer bound

**Theorem 1.1.** For every g ≥ 1,

dim_{𝔽₂} Sel²(E/K) ≤ 3ω_K(2Δ) + 3(r_1 + r_2) + (3 log|D_K| + log N(Δ)) / ((g+1) log 2) + 3 log₂ C(3d, 2, g).

Hence rank E(K) ≤ dim Sel²(E/K) − dim E(K)[2] is bounded by the same quantity.

*Proof.* Let A = K[x]/(f) = ∏_{i=1}^{s} L_i (s ≤ 3, Σ [L_i:K] = 3), and T the image of x in A. Let S be the set of places of K dividing 2Δ together with the infinite places, so |S| ≤ ω_K(2Δ) + r_1 + r_2. The x − T map is an injective homomorphism E(K)/2E(K) → A^×/A^{×2}, and it extends to an injection of Sel²(E/K) into the kernel of the norm A(S,2) → K^×/K^{×2}, where A(S,2) = ∏ L_i(S_i, 2), S_i is the set of places of L_i above S, and

L(S', 2) = {α ∈ L^×/L^{×2} : v(α) even for all finite v ∉ S'}

(Brumer–Kramer; Schaefer–Stoll, §§2–3; the computation of Sel² over number fields is classical).

For a number field L and a finite set S' of places containing the infinite ones, the exact sequence 1 → O_{L,S'}^×/squares → L(S',2) → Cl_{S'}(L)[2] → 0 gives dim L(S',2) = |S'| + dim Cl_{S'}(L)[2] (the unit group has rank |S'| − 1 and contains −1), and dim Cl_{S'}(L)[2] ≤ dim Cl(L)[2]. Each place of K splits into at most [L_i:K] places of L_i, so Σ_i |S_i| ≤ 3|S|. By (CG) with ℓ = 2 and degree [L_i:ℚ] ≤ 3d,

dim Cl(L_i)[2] = log₂ #Cl(L_i)[2] ≤ log₂ C(3d, 2, g) + log₂|D_{L_i}| / (g+1).

Finally |D_{L_i}| = |D_K|^{[L_i:K]}·N(𝔡_{L_i/K}). The relative discriminant 𝔡_{L_i/K} divides disc(f_i), where f_i ∈ O_K[x] is the monic factor of f with L_i = K[x]/(f_i), and ∏_i disc(f_i) divides Δ (the discriminant of a product is the product of the discriminants times squared resultants, all integral). Summing: Σ_i log|D_{L_i}| ≤ 3 log|D_K| + log N(Δ). Adding the pieces gives the bound. ∎

**Corollary 1.2 (o(log) ranks).** For every η > 0 there is an explicit C(η, d) such that for every E as above,

rank E(K) ≤ η·log N(Δ) + 3 log|D_K| + C(η, d).

*Proof.* Take g with 1/((g+1) log 2) ≤ η/2. Every prime of K lies over a rational prime, at most d over each, so ω_K(2Δ) ≤ d(1 + ω(N(Δ))). For every y ≥ 2, ω(n) ≤ π(y) + log n / log y; choose y with 3d/log y ≤ η/2. The term (3 log |D_K|)/((g+1) log 2) is at most 3 log|D_K|. Collect the constants. ∎

So, for fixed K, rank E(K) = o(log N(Δ)), with an explicit rate. Over ℚ this is EllipticCurvesOfFixedConductorUnderAnnouncedClassGroupBounds, Theorem 4. The statement for every K, with explicit dependence on d and D_K, is the content here.

**Corollary 1.3 (in terms of the conductor).** By (Sz), and since every E/K has an integral short Weierstrass model whose discriminant is Δ_min times 2^a 3^b times the twelfth power of an ideal from a fixed computable set of class representatives (so log N(Δ) ≤ log N(Δ_min) + O_d(1 + log|D_K|)), we get rank E(K) ≤ η log N(f_E) + O_{η,d}(1 + log|D_K|) for every η > 0.

## 2. Counting points of bounded canonical height

**Theorem 2.1.** For every T ≥ 0 and every η > 0,

#{P ∈ E(K) : ĥ_c(P) ≤ T} ≤ B·(√(BT) + 1)^{η log N(Δ) + 3 log|D_K| + C(η, d)},

with B = (2d)^{Ack(32,1)}. For fixed K and T this is N(Δ)^{o(1)}.

*Proof.* (HG), lattice-count clause, with Γ = E(K) and r = rank E(K), bounded by Corollary 1.2. ∎

## 3. The cost of the hub reduction

**Corollary 3.1.** The reduction RANK(K) ≤_T GO(K) of TheGenusOneLayerIsOneTuringDegreePerNumberFieldAndGrowsWithTheField (2-descent, one GO-query per Selmer element) is a truth-table reduction with at most 2^{dim Sel²} ≤ C'(η, d)·|D_K|^{3}·N(Δ)^{η} queries, for every η > 0.

*Proof.* Theorem 1.1, with log 2 absorbed as in Corollary 1.2. ∎

## 4. What the 41 confirmed statements say about ranks, Selmer groups and Ш

The statement files were read clause by clause. The ones that mention points or ranks of elliptic curves or abelian varieties, and what each gives:

| statement | conclusion type | effect on the genus-one hub |
|---|---|---|
| 31 LangSilverman / HeightGap / OverGround | lower bounds for ĥ and for regulators; upper bounds for counts of points of bounded ĥ | explicit saturation index (Hermite), counts (Theorem 2.1); no regulator upper bound |
| 32 uniform torsion | #A(K)_tors ≤ explicit bound | torsion was already computable |
| 33 Serre uniformity | mod-p image ⊇ SL₂ for p > 2^{2^{2^{20}}}d⁴ (non-CM) | H¹(G, E[p]) = 0 for those p, so Sel^p embeds in Kummer theory of K(E[p]); no bound on Ш[p] |
| 34 class groups and fields | ℓ-torsion, field counts, weak Malle | 2-Selmer and rank upper bounds (Theorem 1.1); conductor counts (Brumer–Silverman) |
| 7, 8, 9 Szpiro, height conjecture | discriminant and Faltings-height upper bounds in terms of the conductor | translate Δ into f_E (Corollary 1.3) |
| 18 effective Shafarevich | curves with good reduction outside S are explicit | the finitely many curves of bounded conductor are listable |
| 1–3 ERH, Dedekind, Artin holomorphy | Dedekind and Artin L-functions only | complexity of descent (class groups under GRH); nothing about L(E,s) |

No statement mentions Ш, Selmer groups, L(E,s), BSD, the parity conjecture or rank stability, and none gives an upper bound for regulators or a lower bound for ranks. By AnnouncedHeightLowerBoundsTorsionAndRanks (Theorem 2, proved there for every K), ranks are computable exactly when regulators have a computable upper bound. So the confirmed statements bound the size of the genus-one hub's instances (ranks, Selmer groups, point counts, number of queries) but do not move its degree g_K.

**Families asked about.**
- *CM curves.* Nothing in the 41 is specific to CM, and over K ≠ ℚ no unconditional finiteness of Ш is known for infinitely many CM curves of positive analytic rank. Over ℚ, Rubin's theorem and Kolyvagin decide analytic rank ≤ 1 (quoted in the companion package on Ш).
- *Small conductor.* For each bound X the curves with N(f_E) ≤ X form an explicit finite list (statement 18), so the hub restricted to them is decidable for each fixed X but not uniformly in X unless g_K = 0. The count is ≤ C X^{ε} per conductor (EllipticCurvesOfFixedConductorUnderAnnouncedClassGroupBounds, Theorem 5).
- *Full rational 2-torsion.* Then A = K³, Sel² is computed from S-units and Cl(K)[2] alone, and dim Sel² ≤ 2(|S| + dim Cl(K)[2]). The Cassels–Tate pairing on Sel² is computable, so the second descent is available. The failure set is still the curves with Ш[2^∞] containing ℚ₂/ℤ₂ and every other p-part infinite (the companion package's B_K), which the 41 do not touch.

## References

- A. Brumer and K. Kramer; E. Schaefer and M. Stoll (2-descent over number fields); J. W. S. Cassels.
- A. Brumer and J. H. Silverman (ℓ-torsion and counting curves); C. Hermite.
- L. Alpöge et al. (Dec 2026, confirmed): ClassGroupsAndFields (34), LangSilvermanConjecture (31), TorsionConjecture (32), SerreUniformityQuestion (33), SzpiroConjecture (7–8), HeightConjecture (9), EffectiveShafarevich (18), ExtendedRiemannHypothesis, DedekindConjecture, ArtinHolomorphy (1–3).
- M. Bhargava, A. Burungale, arXiv:2612.08971.
- Repository packages: EllipticCurvesOfFixedConductorUnderAnnouncedClassGroupBounds; AnnouncedHeightLowerBoundsTorsionAndRanks; TheGenusOneLayerIsOneTuringDegreePerNumberFieldAndGrowsWithTheField; TheGenusOneLayerIsDecidableOverANumberFieldUnlessInfinitelyManyCurvesHaveInfiniteShaAtEveryPrime.
