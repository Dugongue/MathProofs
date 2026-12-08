# Pell orbits in residue classes have short certificates

Status: **Theorem 1 is unconditional. Corollaries 2–3 are unconditional, but they use the main-case characterisation of the BLIN_2 decision procedure (FewLeftUnknowns, Theorem A), and Corollary 3 also uses the NP-hardness proof of FewLeftUnknownsThreeToFive. We did not re-derive either. Corollary 4 is conditional on two named hypotheses: (H1) uniform effective abc over number fields of degree at most 6, and (H2) the announced effective Mordell bound for plane curves over Q. Informal, not independently audited.**

## Why this question

The integer bilinear problem with two left unknowns, BLIN_2 (given integer matrices A_1, A_2 and a vector c, are there integers x_1, x_2 and an integer vector y with (x_1 A_1 + x_2 A_2) y = c?), is decidable and NP-hard. Its decision procedure (FewLeftUnknowns, Theorem A) ends in a search for a primitive vector (a, b) with D_1(a, b) = d in a residue class modulo Q, split into eight branches by the factorisation of the binary form D_1. FewLeftUnknownsFeasibilityTable gave polynomial-size witnesses on six branches. Two branches were left open there: the cubic Thue branch (vii) and the Pell branch (viii), where D_1 is a power of an indefinite irreducible quadratic form. EffectiveABCPutsHyperbolicThreeTermFamiliesInNP closed the cubic branch under uniform effective abc. It then observed that abc says nothing about the Pell branch, because Pell equations have infinitely many solutions. So BLIN_2 ∈ NP turned on short certificates for Pell orbits in residue classes, a question abc does not touch.

This package shows that the Pell branch needs no hypothesis at all. Points of a Pell orbit in a prescribed residue class, primitive, with prescribed value, have certificates of polynomial size. The witnesses themselves may need exponentially many bits. The certificates are compact representations in the quadratic order, and such a representation can be reduced modulo any given integer in polynomial time.

The mechanism is classical. Shanks' infrastructure; Lagarias proved that solvability of binary quadratic Diophantine equations is in NP; Buchmann–Thiel–Williams gave compact representations. What we add is a self-contained version that also handles the residue class and primitivity, and its consequences for BLIN_2.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | PELLRES ∈ NP: given an indefinite irreducible binary quadratic form P, integers d ≠ 0, Q ≥ 1 and a class (a_0, b_0) mod Q, deciding whether there is a primitive (a, b) ≡ (a_0, b_0) mod Q with P(a, b) = d is in NP | PROVED, unconditional |
| 1a | Compact-representation lemma: every β in Z[√D] has a representation by k = O(log log H(β)) small factors, each of O(log D + log abs(N β)) bits | PROVED (Minkowski), unconditional |
| 1b | A compact representation can be reduced modulo any given integer M in time polynomial in its size and log M, with integrality checked along the way | PROVED, unconditional |
| 2 | Branch (viii) of BLIN_2 (Pell branch) has polynomial certificates. BLIN_2 is in NP on branches (i)–(v) and (viii) unconditionally, and on (vi) from the announced effective Mordell bound | PROVED, unconditional for (viii) |
| 3 | BLIN_2 restricted to instances whose form D_1 has only irreducible factors of degree ≤ 2 is NP-complete | PROVED, unconditional; hardness side cited (FewLeftUnknownsThreeToFive, R6.2) |
| 4 | BLIN_2 is NP-complete | CONDITIONAL on (H1) for branch (vii) (Theorem 6 of EffectiveABCPutsHyperbolicThreeTermFamiliesInNP, a sketch) and on (H2) for branch (vi) |
| 5 | NP-hardness of PELLRES itself (a single residue class) | OPEN; the hardness of BLIN_2 comes from the choice among exponentially many classes |

## 1. Setting

Let P(a, b) = A a² + B ab + C b² with integer coefficients, D = B² − 4AC > 0 not a square (so P is irreducible over Q and A ≠ 0). Put O = Z[√D] and, for (a, b) ∈ Z²,

  β(a, b) = (2A a + B b) + b √D ∈ O,  so N(β) = (2Aa + Bb)² − D b² = 4A · P(a, b).

Conversely, u + b√D ∈ O comes from an integer pair exactly when u ≡ B b mod 2A, and then a = (u − B b)/(2A). The input size n is the total bit length of A, B, C, d, Q, a_0, b_0.

**PELLRES.** Is there (a, b) ∈ Z² with P(a, b) = d, gcd(a, b) = 1 and (a, b) ≡ (a_0, b_0) mod Q?

## 2. Some solution has doubly-logarithmically short height

Let M = 2·abs(A)·Q·abs(d). Let ε > 1 be the fundamental unit of norm 1 in O (the square of the fundamental unit if that has norm −1). The classical bound gives log ε ≤ √(4D)(log 4D + 1) (Hua). Let r be the order of ε in the finite group (O/MO)^×, so r ≤ M², and put η = ε^r. Then η ≡ 1 mod MO and N(η) = 1.

**Lemma 2.1.** Multiplication by η maps solutions to solutions. It preserves P(a, b) = d, the class of (a, b) mod Q, and primitivity.

*Proof.* N(βη) = N(β), so P is preserved. βη ≡ β mod MO, so u and b are unchanged modulo M, hence modulo 2A·Q·d. So u′ ≡ Bb′ mod 2A still holds, a′ ≡ a mod Q·d and b′ ≡ b mod Q·d. Since gcd(a, b)² divides P(a, b) = d, gcd(a, b) divides d, and gcd(a, b) = gcd(a mod d, b mod d, d) is unchanged. ∎

**Lemma 2.2.** If PELLRES has a solution, it has one with log H(β) ≤ ½ log abs(4Ad) + ½ r log ε + 1, where H(β) = max(abs β, abs β′) over the two real embeddings. In particular log log H(β) = O(n).

*Proof.* Multiply by a suitable power η^j, which is allowed by Lemma 2.1, to bring log abs(β) − ½ log abs(Nβ) into [−½ log η, ½ log η]. ∎

## 3. Compact representations

**Lemma 3.1 (approximation, Minkowski).** For every real t there is a nonzero γ ∈ O with e^t/(2√D) ≤ abs(γ) ≤ e^t and e^{−t} ≤ abs(γ′) ≤ 2√D e^{−t}; in particular 1 ≤ abs(N γ) ≤ 2√D.

*Proof.* O embeds in R² as a lattice of covolume 2√D. The box abs(x) ≤ e^t, abs(y) ≤ 2√D e^{−t} has area 8√D = 2²·covolume, so it contains a nonzero lattice point γ. Since abs(γγ′) ≥ 1, we get abs(γ) ≥ 1/abs(γ′) ≥ e^t/(2√D), and likewise for γ′. ∎

**Lemma 3.2 (compact representation).** Let β ∈ O, β ≠ 0, λ = log abs(β), and k = ⌈log₂(abs(λ) + 1)⌉ + 1. There are ξ_0, …, ξ_k ∈ O and positive integers δ_1, …, δ_k such that, with β_0 = ξ_0 and β_j = β_{j−1}² ξ_j / δ_j,

- every β_j lies in O, β_k = β, and abs(N β_j) ≤ 2√D for j < k;
- abs(ξ_j), abs(ξ_j′) ≤ max(4D·e², abs(N β)) and δ_j ≤ 4D.

So the representation has O(log log H(β)) factors, each of O(log D + log abs(Nβ)) bits.

*Proof.* Put t_j = λ/2^{k−j}, so abs(t_0) ≤ ½ and t_j = 2t_{j−1}. For j < k choose γ_j by Lemma 3.1 with t = t_j, and put γ_k = β. Set ξ_0 = γ_0 and, for j ≥ 1, ξ_j = γ_j (γ_{j−1}′)², δ_j = N(γ_{j−1})². Since 1/γ = γ′/N(γ), we have γ_j/γ_{j−1}² = ξ_j/δ_j, so by induction β_j = γ_j ∈ O. Size: for 1 ≤ j < k, abs(ξ_j) ≤ e^{t_j}(2√D e^{−t_{j−1}})² = 4D and abs(ξ_j′) ≤ 2√D e^{−t_j} e^{2t_{j−1}} = 2√D. For j = k, t_{k−1} = λ/2 gives abs(ξ_k) ≤ e^{λ}·4D e^{−λ} = 4D and abs(ξ_k′) = abs(β′)·abs(γ_{k−1})² ≤ abs(β′)e^{λ} = abs(Nβ). For j = 0 the bounds carry a factor e. Coordinates in the basis 1, √D are bounded by the larger embedding. ∎

**Lemma 3.3 (reduction modulo M).** Given ξ_0, …, ξ_k, δ_1, …, δ_k and M ≥ 1, one can decide in polynomial time whether every β_j lies in O, and if so compute β_k mod MO and the integers N(β_j).

*Proof.* Put M_j = M·δ_{j+1}⋯δ_k, so M_{j−1} = δ_j M_j, and M_0 has polynomially many bits. Compute X_0 = ξ_0 mod M_0. Given X_{j−1} ≡ β_{j−1} mod M_{j−1}O, form Y = X_{j−1}² ξ_j mod M_{j−1}O. If β_j ∈ O then β_{j−1}² ξ_j = δ_j β_j ∈ δ_j O, so the coordinates of Y are divisible by δ_j, and X_j := Y/δ_j satisfies X_j ≡ β_j mod M_j O. Conversely, if the coordinates of Y are divisible by δ_j, then β_{j−1}² ξ_j ∈ δ_j O + M_{j−1}O = δ_j O, so β_j ∈ O. Reject at the first failure. Norms: N(β_j) = N(β_{j−1})² N(ξ_j)/δ_j², computed exactly. The verifier rejects unless abs(N(β_j)) ≤ 2√D for j < k, which keeps every number polynomial. ∎

## 4. Theorem 1: PELLRES ∈ NP

*Certificate.* A compact representation (ξ_j, δ_j) of β = β(a, b) for a solution as in Lemma 2.2.

*Verification.* Using Lemma 3.3 with M = 2·abs(A)·Q·abs(d):
1. every β_j ∈ O, abs(N β_j) ≤ 2√D for j < k, and N(β_k) = 4A d;
2. writing β_k ≡ u + b√D mod MO, check u ≡ B b mod 2A, compute a ≡ (u − B b)/(2A) mod Q·d, and check (a, b) ≡ (a_0, b_0) mod Q;
3. check gcd(a mod d, b mod d, d) = 1.

*Soundness.* Step 1 makes β_k = u + b√D an element of O of norm 4Ad. Step 2 makes u ≡ Bb mod 2A, so a is an integer with P(a, b) = d in the required class. Step 3 gives primitivity, because gcd(a, b) divides d.

*Completeness and size.* By Lemma 2.2, some solution has log abs(λ) ≤ log(r log ε + log abs(4Ad)) + O(1) = O(n), since r ≤ M², and log log ε = O(log D). So k = O(n). Each factor has O(n) bits by Lemma 3.2. Lemma 3.3 runs in polynomial time. ∎

PELLRES with Q = 1 contains the solvability of P(a, b) = d, including the negative Pell equation. Its membership in NP without the residue class is due to Lagarias. The residue class and primitivity are what BLIN_2 needs.

## 5. Consequences for BLIN_2

**Corollary 2 (unconditional).** In the framework of Theorem 2.2 of FewLeftUnknownsFeasibilityTable, branch (viii) has polynomial certificates. If D_1 = κP^e with P indefinite irreducible quadratic, then κP(a, b)^e = d, and P(a, b) is determined up to sign as an integer e-th root, which can be computed in polynomial time. The certificate is the branch data (divisor d, admissible class mod Q) together with Theorem 1's certificate for P(a, b) = ±(d/κ)^{1/e}. No witness y is written down. Theorem A's characterisation of the main case says that the instance is solvable exactly when such a primitive (a, b) exists in an admissible class, so the certificate only has to establish that existence. This is the one place where we rely on the decision procedure, and not only on the Hermite-normal-form step that Theorem 2.2 used for the other branches. There, y was written out explicitly; here x and y may both need exponentially many bits.

So the branch table of BLIN_2 now reads: (i)–(v) and (viii) in NP unconditionally; (vi) in NP from the announced effective Mordell bound; (vii), the cubic Thue branch, open unconditionally.

**Corollary 3 (unconditional).** Let BLIN_2^{≤2} be BLIN_2 restricted to instances in which every irreducible factor of D_1 has degree ≤ 2. Membership is decidable in polynomial time, by factoring binary forms over Q. BLIN_2^{≤2} is NP-complete.

*Proof.* NP: only branches (i)–(v) and (viii) occur. NP-hardness: the Pell-pinned pencils of FewLeftUnknownsThreeToFive (R6.2) use the form Y² − 3U², so their D_1 is a power of an indefinite quadratic. We take this from the cited proof. ∎

So this fragment of the unbounded bilinear problems is NP-complete even though its witnesses can be forced to be exponentially long. Its short certificates exist only in compressed form.

**Corollary 4 (conditional on H1 and H2).** BLIN_2 is NP-complete. Under (H1), branch (vii) is in NP, by Theorem 6 of EffectiveABCPutsHyperbolicThreeTermFamiliesInNP with d = 3, which is a sketch. Under (H2), branch (vi) is in NP. Branch (viii) needs no hypothesis (Corollary 2). Hardness is unconditional. This replaces the earlier statement "BLIN_2 ∈ NP under effective abc if and only if the Pell branch has polynomial certificates": the Pell branch has them unconditionally.

Remark. (H2) can be avoided for bounded degree. Branch (vi) consists of Thue equations of degree n ≥ 4, and the same Siegel-identity argument works under uniform effective abc over fields of degree ≤ n(n − 1)(n − 2). For n unbounded one needs control of the abc constant in terms of the degree, which we do not assume.

## 6. What remains

- **Cubic Thue branch (vii).** Its unconditional status is the only gap left in "BLIN_2 ∈ NP". Unconditional bounds (Baker; Bugeaud–Győry) are exponential in the height of the form, so witnesses can be exponentially long. Unlike the Pell branch, solutions are finite in number, so no group action is available to compress them.
- **Hardness of a single class.** A reduction to PELLRES with one residue class would need primes with prescribed images in (O/Q)^×, that is, primes in prescribed ray classes of exponentially large conductor. We found no polynomial-time construction. The NP-hardness of BLIN_2 instead uses the existential choice among exponentially many admissible classes.
- **coNP.** A non-existence certificate for PELLRES would have to cover all 2^{ω(d)} root classes, and would need non-membership in a cyclic subgroup of (O/MO)^×. We found no short certificate, even under GRH.

## Open questions

1. Is the cubic Thue branch, equivalently THUE_3 with the form part of the input, in NP unconditionally?
2. Is PELLRES NP-hard? Is it in coNP under GRH?
3. Is BLIN_2^{≤2} in NP ∩ coNP on any natural sub-family, for example fixed D?

## Credits

Infrastructure of real quadratic fields: D. Shanks. Succinct certificates for binary quadratic Diophantine equations: J. C. Lagarias. Compact representations of quadratic integers: J. Buchmann, C. Thiel, H. C. Williams; M. J. Jacobson Jr. and H. C. Williams (monograph on the Pell equation). Bound on the fundamental unit: L. K. Hua. Geometry of numbers: H. Minkowski. Thue equations: A. Thue, A. Baker, Y. Bugeaud, K. Győry. BLIN_2, its decision procedure, branch table and NP-hardness: FewLeftUnknowns, FewLeftUnknownsThreeToFive, FewLeftUnknownsFeasibilityTable (this repository). Cubic Thue branch under abc: EffectiveABCPutsHyperbolicThreeTermFamiliesInNP (this repository). The announced effective Mordell bound is due to L. Alpöge (announced, full proof not yet public). The bilinear problem: F. Manin.
