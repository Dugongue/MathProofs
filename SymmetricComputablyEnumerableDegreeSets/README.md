# SymmetricComputablyEnumerableDegreeSets

**Status: informal written proof, checked by hand once, not independently audited. Conditional on cited classical results (Sullivan's realisation theorem for 3-manifold cup forms, cited from memory; the sources of Theorem A\* in the folder UnconditionalAndChiralDegreeSets; DPRM).**

## Results

| Result | Statement | Status |
|---|---|---|
| Theorem F | Pure-value theorem: for any integer bilinear system M(y)w = g (matrix linear in left unknowns y, arbitrary non-commuting coefficient matrices) and functional a, there is an alternating trilinear form μ with functionals α, γ such that S(μ;α,γ) = {±aᵀw : y with anchor coordinate 1, M(y)w = g and M(y)ᵀξ = a solvable}. | Proved (informal) |
| Theorem G | Problem B\* of the folder PolynomialMappingDegreeSets: for every integer polynomial P, some S(μ;α,γ) equals ±{t : ∃y P(t,y) = 0}. | Proved (informal) |
| Corollary H | Every symmetric computably enumerable set A ⊆ Z with 0 ∈ A is the mapping degree set D(M,N) of a pair of closed oriented connected 8-manifolds. With Löh–Uschold: a symmetric set containing 0 is a mapping degree set iff it is computably enumerable. | Proved (informal), conditional as above |
| Examples | {0} ∪ ±{primes}, {0} ∪ ±{2^k}, {0} ∪ ±(halting set) are mapping degree sets. | Corollaries |
| Open | Asymmetric sets (e.g. {0} ∪ {primes}); lower dimensions. | Open |

## Method

1. The set S(μ;α,γ) = {μ(x,y,z) : μ(x,y,·) = α, μ(y,z,·) = γ} is the degree-set invariant reduced to in PolynomialMappingDegreeSets (Theorem A) and UnconditionalAndChiralDegreeSets (Theorem A\*).
2. Take the alternation μ_1 of a tripartite form T(a,b,c) = bᵀ(Σ c_kA_k)a on A ⊕ B ⊕ C with arbitrary matrices A_k. If y lies in C, the two constraints are exactly the bilinear systems M(y)z_A = g and M(y)ᵀx_B = a, with output aᵀz_A.
3. Components of y in A and B ("cross-talk") turn M(y)w = g into M(y)w − M(y'')w'' = g, which destroys anchors. Two gadgets remove this:
   * a **frame** (two rows and two columns attached to the anchor matrix) forces the anchor coordinate of y to be ±1, by a rank argument modulo every prime;
   * a **D-gadget** μ_2 = Σ_d e_d^* ∧ (c_0^* ∧ c_d^*) on C ⊕ D forces the C-parts of x and z to be parallel to that of y.
   Since the constraints depend only on x∧y and y∧z, x and z can be moved along y until their C-parts vanish, and then every cross-talk term disappears.
4. A monomial-chain bilinear system (anchor, chain rows w_ν = y_iw_{ν−e_i}, one row Σ p_νw_ν = 0) has solvable set {P = 0} and output y_1; its transpose is triangular and always solvable.
5. DPRM puts every symmetric c.e. set containing 0 in the form {0} ∪ ±{y_1 : P(y) = 0} (normal form of UnconditionalAndChiralDegreeSets, §6).

## What it rests on

* Theorem A\* of the folder UnconditionalAndChiralDegreeSets (Mostow rigidity, Gromov's inequality, Belolipetsky–Lubotzky, principal torus bundles).
* Sullivan, Topology 14 (1975): realisation of alternating trilinear forms as 3-manifold cup forms with torsion-free H_1 (cited from memory).
* Davis–Putnam–Robinson–Matiyasevich; Lagrange.
* Löh–Uschold (degree sets are computably enumerable), as quoted in arXiv 2303.11922 and 2301.13719, for the converse direction only.

## Relation to the literature

The degree-set papers checked (arXiv 2303.11922, 2301.13719, 2505.16285, 2607.26926, 2607.27993) quote the Löh–Uschold computable-enumerability bound as an obstruction and realise finite sets, arithmetic-progression classes, norm-form value sets and Z_{≥0}; none of them realises a class of infinite sets containing undecidable ones. No claim of novelty is made beyond these sources. The algebraic encoding of Diophantine conditions by bilinear systems is classical (polynomial-linear normal form; see the folder FewLeftUnknownsPinning, Lemma 1.1, and its prior-art notes).

## Credits

Builds on Theorems A, B of PolynomialMappingDegreeSets and Theorem A\* and Lemma E of UnconditionalAndChiralDegreeSets in this repository; on Sullivan's realisation theorem; on Löh–Uschold; on DPRM.

## Open questions

1. Asymmetric c.e. sets (needs a chiral, even-rank analogue of Theorem A\*).
2. Is dimension 8 optimal for the symmetric statement?
3. Explicit rank of μ for a universal Diophantine polynomial.

See Proof.md.
