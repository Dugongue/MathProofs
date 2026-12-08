# Self-degrees of a quartic mapping torus are exactly the norms of a class-number-one quartic field

**Status: written proof, not independently audited; conditional results depend on the cited GRH statements.**
No statement here is conditional: no Riemann hypothesis is used, and none would change the results.

## Question

The 5-dimensional mapping torus X of the T⁴-automorphism with characteristic polynomial x⁴ − x + 1
(Costoya–Muñoz–Valverde-Morales–Viruel) has self-degree set Nm = D(X,X) ⊆ Z_{≥0}. An earlier package
(DegreeSetUnionsOverAsphericalTargets) showed that no element of Nm has valuation exactly 1 at a prime where
x⁴ − x + 1 has no root, choosing such auxiliary primes by Chebotarev, and used this to build the half-cofinite
degree set Z_{≤0} ∪ Nm. Which primes are really needed, and what is Nm exactly?

## Results

| # | statement | status |
|---|---|---|
| Lemma 1.1 | K = Q(α), α⁴ − α + 1 = 0: Z[α] = O_K, d_K = 229 (prime), totally complex, Galois closure S_4, units ±ε^k, class number 1 (Minkowski bound < 2.31, and 2 is inert) | PROVED |
| Thm 2.1 | Nm = N_{K/Q}(O_K): integer matrices commuting with F are multiplications by elements of O_K | PROVED (given the cited description of D(X,X)) |
| **Thm 2.2** | **n ≥ 1 lies in Nm iff v_p(n) is even at every prime p where x⁴ − x + 1 splits into two irreducible quadratics, and divisible by 4 where it is irreducible. A prime p is a self-degree iff x⁴ − x + 1 has a root mod p.** | PROVED |
| Cor 3.1 | Membership in Nm (and in the degree set Z_{≤0} ∪ Nm): polynomial time given the factorisation of n; in NP ∩ coNP; no factorisation-free algorithm known | PROVED / OPEN |
| Cor 3.2 | #{n ≤ X : n ∈ Nm} ~ c X/(log X)^{3/8}; 3/8 is the proportion of derangements in S_4 | KNOWN-IMPLICATION (Odoni) |
| Cor 3.3 | The auxiliary prime of the earlier package: p = 2 for odd d; in general a prime O(log d · log log 3d), unconditionally (fixed field) | PROVED |

Known vs new: the identification of centralisers with an order and of determinants with norms is standard linear
algebra; the explicit membership law for this target and the decidability / complexity statements for the degree
set Z_{≤0} ∪ Nm are not in the cited paper's abstract or in the earlier package (prior-art check limited to those).

## The role of the Riemann hypotheses

None. The auxiliary primes live in one fixed S_4 field, so qualitative Chebotarev suffices, and Theorem 2.2 makes
them unnecessary altogether. The Lean-verified Dirichlet GRH cannot apply (the field is not abelian); the announced
ERH would only make constants in Cor 3.3 explicit.

## Weakest step

The description D(X,X) = {det G : GF = FG} is quoted from arXiv 2607.27993, Prop. 3.1 (not re-read here).

## Open questions

1. Is membership in Nm as hard as factoring (for products of two primes of prescribed decomposition types)?
2. Same law for other targets: for a mapping torus with irreducible characteristic polynomial f, D(X,X) should be
   the norm set of the order Z[F]-lattice Z⁴ (an ideal class); when h > 1 or Z[α] ≠ O_K the description involves
   the ideal class of the lattice. Which monoids arise?

## Credits

C. Costoya, V. Muñoz, B. Valverde-Morales, A. Viruel (arXiv 2607.27993) for X and the description of D(X,X);
R. W. K. Odoni (Mathematika 1975) for counting norms; Dedekind, Minkowski, Chebotarev. The Riemann hypothesis
results discussed elsewhere in this series (L. Alpöge with Claude, Lean proof of RH and GRH for Dirichlet
L-functions, November 2026; L. Alpöge and coauthor, announced statements, December 2026,
alpo.ge/statements_only.tar.gz) are not used.
