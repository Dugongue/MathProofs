# Affine bounded equations are residuosity problems

Status: **informal, not independently audited.** Full proofs in [Proof.md](Proof.md).

## The question

LocallyFiniteCongruenceModularDichotomy (f909488) shows that bounded equation solving over abelian (affine) algebras is polynomial when the slices are given by tables of polynomial size: Smith normal form decides everything. What happens when the slice is an exponentially large finite abelian group given succinctly, by polynomial-size codes and polynomial-time operations (Z_n^*, Z_{n²}^*, F_q^*, elliptic curve groups, class groups)? Cyclic groups of known order are still easy. Where is the dividing line?

## Setting

A **succinct family** 𝒢 = (G_a) of finite abelian groups (written additively), indexed by binary strings a, with elements coded by strings of length polynomial in |a| and polynomial-time addition, negation and zero test. **AFF(𝒢)**: given a, an integer matrix A ∈ Z^{m×n} (entries in binary) and c ∈ G_a^m, is there x ∈ G_a^n with Ax = c? (Systems of equations in the group language with constants are the special case of unary coefficients.) **PM(𝒢)**, power-subgroup membership: given a, d ∈ Z_{≥0} in binary and c ∈ G_a, is c ∈ dG_a?

## Results

| # | Statement | Status |
|---|---|---|
| R1 | **Exact characterisation.** AFF(𝒢) ≡_m PM(𝒢)^∧ for every succinct family: one Smith normal form computation turns any system into a conjunction of power-membership tests | PROVED |
| R2 | **Splitting makes it easy.** If a decomposition G_a = C_1 ⊕ ⋯ ⊕ C_k into cyclic subgroups is available through polynomial-time projections π_j: G_a → G_a and the orders |C_j| are known, then PM, hence AFF, is in P. Covers cyclic families of known order (F_q^*, cyclic elliptic curve groups via point counting), and Z_n^* when the factorisation of n is known (no factorisation of p − 1 needed) | PROVED |
| R3 | **Residuosity is affine.** Quadratic residuosity mod n (Goldwasser–Micali) is PM(Z_n^*) with d = 2; Paillier's decisional composite residuosity is PM(Z_{n²}^*) with d = n; Benaloh's higher residuosity is PM with d = r. So every decisional residuosity assumption is exactly the hardness of one bounded affine existential problem, and conversely AFF over any family is hard only if some power-membership (residuosity) problem is | PROVED (definitions unwound) |
| R4 | **A natural NP ∩ coNP problem.** For 𝒢 = (Z_n^*)_n, QR ≤_m AFF(𝒢) ≤_T FACTORING, and AFF(𝒢) ∈ NP ∩ coNP (the factorisation is a certificate for both answers). So AFF(Z_n^*) is not NP-hard unless NP = coNP, and not in P unless quadratic residuosity is: a *natural* bounded existential problem that is NP-intermediate under standard assumptions | PROVED |
| R5 | **Dividing line.** For a succinct family, AFF ∈ P iff PM ∈ P. If the order |G_a| and its prime factorisation are known, PM reduces in polynomial time to ℓ-divisibility tests "c ∈ ℓ^e G_ℓ" on the Sylow parts, which are polynomial on cyclic Sylow parts (an order computation). So hardness needs either an unknown group order (as in Z_n^*) or a noncyclic Sylow part without a known basis | PROVED |

## What this means

The affine side of the bounded dichotomy (abelian slices are easy) holds for *tabulated* slices and fails for *succinct* slices, and the failure has a precise name: residuosity. This is the first natural candidate for an intermediate degree in this whole family of bounded problems: the earlier non-dichotomy results (NoDichotomyForBoundedExistentialProblems, 4bd2f9a; FunctionalUniversalityForBoundedEquations, ed6925d) used Ladner-type sets; here the group Z_n^* itself does it.

## Corollary table

| Prior result | Relation |
|---|---|
| LocallyFiniteCongruenceModularDichotomy, f909488 (abelian slices of polynomial size: P) | R1 + R2: the uniform Smith normal form algorithm survives succinctness exactly when power membership is decidable |
| Goldwasser–Micali (QR), Paillier (DCR, EUROCRYPT 1999), Benaloh (higher residuosity) | R3: each is PM for a specific d |
| Kannan–Bachem (SIAM J. Comput. 8, 1979): Smith normal form in polynomial time with polynomial-size transforms | the engine of R1 |
| NoDichotomyForBoundedExistentialProblems, 4bd2f9a, question 2 (intermediate degrees without artificial sets) | R4 gives a natural candidate in NP ∩ coNP |
| **New** | AFF ≡ PM^∧ for every succinct abelian family; AFF(Z_n^*) ∈ NP ∩ coNP and QR-hard |

## Open questions

1. Elliptic curve groups E(F_p) ≅ Z/n_1 × Z/n_2 with n_1 > 1: is PM in polynomial time (for instance via the Weil or Tate pairing, which detect n_1-divisibility), making AFF polynomial for all elliptic curves over prime fields?
2. Class groups of imaginary quadratic fields (orders unknown, generic structure): is PM as hard as computing the class number? Gauss genus theory makes d = 2 easy given the discriminant's factorisation; what about odd d?
3. Is there a succinct family with AFF NP-complete? R4-type certificates (a splitting) put AFF in coNP whenever a polynomial-size splitting exists; a family without short splittings would be needed.

## Credits

R. Kannan and A. Bachem (Smith normal form); S. Goldwasser and S. Micali (quadratic residuosity); P. Paillier (composite residuosity); J. Benaloh (higher residuosity); G. L. Miller (factoring from the Carmichael exponent).
