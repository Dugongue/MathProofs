# Proofs

Notation as in the README. For an integer k and c ∈ G, kc is computed by double-and-add in time polynomial in log |k| and the code length. A^∧ denotes finite conjunctions (tuples) of instances.

## R1. AFF ≡_m PM^∧

*PM ≤ AFF:* (a, d, c) ↦ the one-equation system dx = c.

*AFF ≤ PM^∧:* Given A ∈ Z^{m×n} and c ∈ G^m, compute the Smith normal form U A V = D with U ∈ GL_m(Z), V ∈ GL_n(Z), D = diag(d_1, …, d_r, 0, …) (Kannan–Bachem 1979: polynomial time, entries of U, V of polynomial bit-size). Since V is invertible over Z, x ↦ V⁻¹x is a bijection of G^n, and U is invertible, so

 Ax = c has a solution ⇔ D y = Uc has a solution y ∈ G^n.

The second system is diagonal: for i ≤ r it reads d_i y_i = (Uc)_i, solvable iff (Uc)_i ∈ d_i G; for r < i ≤ m it reads 0 = (Uc)_i, i.e. (Uc)_i ∈ 0·G. The vector Uc is computed in polynomial time. Output the tuple of PM instances ((a, d_i, (Uc)_i))_{i ≤ r} and ((a, 0, (Uc)_i))_{i > r}. ∎

## R2. Split families

Suppose polynomial-time endomorphisms π_1, …, π_k of G (k polynomial) with π_1 + ⋯ + π_k = id, π_iπ_j = 0 for i ≠ j, π_j² = π_j, images C_j = π_j(G) cyclic of known orders m_j. Then G = ⊕ C_j and dG = ⊕ dC_j, so c ∈ dG ⇔ π_j(c) ∈ dC_j for all j. In a cyclic group C of order m, dC = gC with g = gcd(d, m), which is the subgroup of order m/g, i.e. the set of elements killed by m/g. So

 c ∈ dG ⇔ (m_j / gcd(d, m_j)) · π_j(c) = 0 for every j,

decided in polynomial time. Examples: k = 1, π_1 = id for a cyclic family of known order (F_q^*; an elliptic curve group known to be cyclic, with order from point counting). For Z_n^* with n = ∏ p_i^{e_i} known: π_i(c) = the residue class congruent to c modulo p_i^{e_i} and to 1 modulo the other prime powers (Chinese remainder theorem), image Z_{p_i^{e_i}}^*, which is cyclic of order φ(p_i^{e_i}) for odd p_i (and for p = 2 split once more into ⟨−1⟩ × ⟨5⟩ with explicit projections). No factorisation of p_i − 1 is needed. ∎

## R3. Residuosity problems

Writing Z_n^* additively, "c is a quadratic residue" is "c ∈ 2G"; Paillier's decisional composite residuosity "c is an n-th residue modulo n²" is "c ∈ nG" for G = Z_{n²}^*; higher residuosity "c is an r-th residue" is "c ∈ rG". These are PM instances with fixed d. Conversely by R1 any hardness of AFF over a family is hardness of PM over the same family. ∎

## R4. AFF(Z_n^*) ∈ NP ∩ coNP, QR-hard, below factoring

QR ≤_m AFF by R3. AFF ≤_T FACTORING by R1 and R2 (factor n, then decide each PM instance). Membership in NP: a solution x is a certificate. Membership in coNP: the prime factorisation of n is a polynomial-size certificate, checked by multiplication and polynomial-time primality testing (Agrawal–Kayal–Saxena), after which R2 decides the instance deterministically; so "no" answers have certificates. If AFF(Z_n^*) were NP-hard (under many-one or even polynomial-time Turing reductions), every NP set would reduce to a problem in NP ∩ coNP, so NP ⊆ coNP. ∎

## R5. Dividing line with known order

AFF ∈ P ⇔ PM ∈ P by R1. Suppose |G| = ∏ ℓ^{f_ℓ} is known with its factorisation. For each ℓ let u_ℓ be the integer with u_ℓ ≡ 1 mod ℓ^{f_ℓ} and u_ℓ ≡ 0 mod |G|/ℓ^{f_ℓ}; then π_ℓ(c) = u_ℓ c is the projection onto the Sylow ℓ-subgroup G_ℓ. Integers prime to ℓ act invertibly on G_ℓ, so dG_ℓ = ℓ^{e}G_ℓ with e = min(v_ℓ(d), f_ℓ), and

 c ∈ dG ⇔ π_ℓ(c) ∈ ℓ^{e_ℓ} G_ℓ for every ℓ | |G|.

If G_ℓ is cyclic (of the known order ℓ^{f_ℓ}), then π_ℓ(c) ∈ ℓ^e G_ℓ ⇔ ℓ^{f_ℓ − e} π_ℓ(c) = 0, a polynomial-time test. Hence PM, and AFF, is polynomial whenever the order is known with its factorisation and all Sylow subgroups are cyclic; any hardness must come from an unknown order (Z_n^*, where knowing φ(n) factors n) or from noncyclic Sylow parts whose basis is not available (where ℓ-divisibility is a descent problem, as for elliptic curves with n_1 > 1). ∎
