# Smooth rational curve configurations on K3 surfaces: where the rank law stops

Status: **informal, not independently audited.** Full proofs in [Proof.md](Proof.md). Theorems 2–4 use the K3 cone theorem (Sterk; Looijenga; Namikawa; in the form of Totaro, arXiv 0901.3361, Theorem 4.1). Theorem 4 also uses Diekert–Elder, arXiv 1701.03297, Theorem 14.2.

## The classical problem and its status

**Morrison–Kawamata cone conjecture.** For a Calabi–Yau variety X, Aut(X) acts on the nef effective cone with a rational polyhedral fundamental domain. For K3 surfaces this is a theorem (Sterk 1985, with Looijenga and Namikawa). Totaro proved it for all klt Calabi–Yau pairs of dimension 2 (arXiv 0901.3361, Theorem 4.1). It is open for Calabi–Yau threefolds. Aut(X) is finitely generated, and the map Aut(X) → O(NS(X)) has finite kernel (Sterk; Lieblich–Maulik; as recalled in Shimada, arXiv 1304.7427, §1). Shimada's paper also records that producing generators is "in general a difficult problem". If ρ ≥ 3, then either X has no curve of negative square, or the cone of curves is the closure of the cone spanned by the smooth rational curves (Kovács; char-free form arXiv 1309.5562, Theorem 1.1).

We found no treatment of the following as a decision problem.

**Curve configuration problem CC(L).** Let L be the Néron–Severi lattice of a projective K3 surface X. Input: k and a partial symmetric table (c_ij) for (i, j) ∈ E. Question: are there smooth rational curves C_1, …, C_k on X with C_i · C_j = c_ij for (i, j) ∈ E? Equal curves are allowed; c_ij = −2 forces C_i = C_j.

**The hidden fit tested.** The rank law (RankLawForIntegralBilinearForms, Corollary 4.2) says: realising a partial intersection table by *arbitrary* classes of NS(X) is decidable for Picard number ρ ≤ 2 and universal for ρ ≥ 3, with one fixed table. The hoped-for picture was a finite fundamental domain (Sterk) together with undecidable curve configurations.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | CC(L) depends only on L. The curves are the simple roots of the W(L)-chamber containing an ample class. Membership in the set of curves is decided by a height recursion. Hence CC(L) is c.e., uniformly in L | proved |
| 2 | **Pair finiteness.** For every c ∈ ℤ, Aut(X) has finitely many orbits on ordered pairs of curves (C, C′) with C · C′ = c. It has finitely many orbits on curves (Sterk). For c ≥ 3, C + C′ is nef of square 2c − 4. For c = 2, C and C′ are among the finitely many curves orthogonal to a nef isotropic class. For c ∈ {0, 1}, they lie on a codimension-2 face of the fundamental domain | proved mod Sterk/Totaro |
| 3 | **Forest patterns.** If the pattern graph E is a forest, CC(L) is decidable for every L | proved mod Sterk/Totaro (algorithm uses the finite data of a fundamental domain and generators of Aut(X)) |
| 4 | **Picard number 3.** CC(L) is decidable for every L of rank 3, for all patterns. When there are curves, the image of Aut(X) in O(L) is a finitely generated Fuchsian group of infinite covolume, hence virtually free. Each constraint C_i · C_j = c becomes membership of g_i⁻¹g_j in a finite union of double cosets of virtually cyclic wall stabilisers. Diekert–Elder then decides the system | proved mod Sterk/Totaro and Diekert–Elder Thm 14.2 (non-uniform in L) |
| 5 | **Contrast with the rank law.** At ρ = 3 arbitrary NS classes realise every c.e. set with one fixed table, while curve configurations are decidable. So the threshold moves from 3 to at least 4. The rank-law gadgets need unknowns of unbounded norm, which have infinitely many orbits. Curves have norm −2 and finitely many orbits, and pairs of curves do too (Theorem 2) | proved |
| 6 | **ρ ≥ 4.** CC(L) is equivalent to an existential problem in Γ_X, the image of Aut(X), with finite unions of double cosets of wall stabilisers as constraints. Γ_X is a finitely generated discrete subgroup of O(1, ρ − 1). It need not be virtually free (Mordell–Weil translations give ℤ^r), but it contains no F₂ × F₂, so Mikhailova-type undecidability is unavailable | reduction proved; decidability open; conjectured decidable |

## Verdict on the fit

**Fails, with an exact boundary.** The fundamental domain does not coexist with undecidable configurations at Picard number 3: there, finiteness of orbits extends from curves to pairs of curves, and the symmetry group is virtually free. This is the same mechanism (virtually free group plus rational constraints) that makes the rank law decidable at rank 2, now one dimension higher, because the curves live on the boundary of a hyperbolic plane. From ρ = 4 on, the problem is a clean group-theoretic question about geometrically finite reflection-quotient groups. We conjecture it is decidable, and nothing in the rank law transfers to it.

## Prior art

Sterk (finiteness of Aut-orbits of curves and polarisations; the cone theorem for K3), Looijenga, Namikawa, Totaro (cone conjecture in dimension 2), Kovács (cone of curves), Vinberg (reflection chambers; the height recursion is the standard way to list simple roots), Shimada and Borcherds (algorithms for Aut and curves under hypotheses), Diekert–Elder (equations with rational constraints in virtually free groups). Theorems 2 and 4 are assembled from these. The decision-problem formulation, the pair-orbit finiteness for every value c, Theorem 4 and the comparison with the rank law are the contribution here.

## Open questions

1. Decidability of CC(L) for ρ ≥ 4: equations with double-coset constraints of wall stabilisers in Γ_X. Γ_X is relatively hyperbolic, with virtually abelian cusp groups, when it is geometrically finite.
2. Uniformity in L. Is a Sterk fundamental domain computable from L? This is known under Shimada's assumptions (Borcherds' method).
3. Root patterns (norm −2 classes without irreducibility) in a hyperbolic lattice also have finitely many orbits of pairs. Is that problem decidable at rank 3 when L is anisotropic, where O(L) is cocompact and not virtually free?

## Credits

H. Sterk; E. Looijenga; Y. Namikawa; B. Totaro; S. Kovács; I. Shimada; R. Borcherds; È. Vinberg; V. Diekert and M. Elder; I. Piatetski-Shapiro and I. Shafarevich (Torelli theorem). The rank law is RankLawForIntegralBilinearForms in this repository.
