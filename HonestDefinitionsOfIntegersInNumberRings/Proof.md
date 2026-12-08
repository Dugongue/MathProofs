# Proofs

K is a number field of degree d with ring of integers O_K and a fixed Z-basis ω_1, …, ω_d of O_K. For a finite set S of primes, O_{K,S} is the ring of S-integers. **Length** λ(α): for α ∈ O_K, the total number of bits of its coordinates; for α ∈ K, the least total bit length of (a_1, …, a_d, b) with α = (Σ a_i ω_i)/b, b ≥ 1; for α ∈ O_{K,S}, its length as an element of K. Lengths of products and sums are bounded by polynomials in the lengths of the factors, and the coordinates of an element of K are bounded by a polynomial in its absolute logarithmic height times d, and conversely. So "polynomial in length" and "polynomial in height" are interchangeable below.

**Honest NP = D over Z** (Yu, hexagon 2612.00279; ShortProofNPEqualsD, Theorem 2 with guard (ii), which gives soundness over all of Z): for every NP set L ⊆ Z^m there is an integer polynomial G with: a ∈ L iff G(a, ·) has a zero in Z^k, and then one of poly(λ(a)) bits.

## 0. Two standard lemmas

**Lemma 0.1 (conjunction).** Let R ∈ {O_K, O_{K,S}, K} and c ∈ O_K a non-square in K. Then f = g = 0 in R iff f² − c g² = 0. Finitely many equations become one, with the same solutions.

*Proof.* If g ≠ 0, then c = (f/g)² would be a square in K. ∎

**Lemma 0.2 (non-zero).** Over R = O_K or O_{K,S}, the set R \ {0} is honestly Diophantine.

*Proof.* Choose two primes 𝔯_1, 𝔯_2 of O_K outside S, with different residue characteristics, and elements π_i ∈ 𝔯_i not in 𝔯_j (j ≠ i), not units of R. Claim: z ≠ 0 iff ∃ u, v ∈ R with z·u = (π_1 v − 1)(π_2 v − 1). The right side is never 0, since π_i is not a unit of R; so z ≠ 0 is necessary. Conversely let z ≠ 0. For each prime 𝔩 dividing z in R, at least one π_i is a unit modulo 𝔩 (choose π_1, π_2 generating coprime ideals of O_K, possible by the Chinese remainder theorem; then no prime contains both). So π_i v ≡ 1 mod 𝔩^e is solvable for that i; by the Chinese remainder theorem there is v ∈ O_K with z | (π_1 v − 1)(π_2 v − 1), and v can be taken of size below the norm of z. Then u is the quotient, of polynomial length. ∎

Over K, z ≠ 0 iff z·u = 1. Combining, a quantifier over K can be replaced by two quantifiers over O_K (numerator, non-zero denominator), and a quantifier over O_K inside O_{K,S} by a quantifier over O_{K,S} restricted by an honest definition of O_K, when one is available.

## 1. Theorem 1: NP = D over R ⟺ Z honestly Diophantine in R

*(⇒)* Z ⊆ R is decidable in polynomial time from the coordinates, hence in NP; NP = D over R makes it honestly Diophantine.

*(⇐), R = O_K.* Let L ⊆ O_K be in NP. The set L' = {a ∈ Z^d : Σ a_i ω_i ∈ L} is in NP. By honest NP = D over Z, a ∈ L' iff ∃ w ∈ Z^k: G(a, w) = 0, with short w when a ∈ L'. Let D(x, y) define Z honestly in O_K. Then for α ∈ O_K,

α ∈ L ⟺ ∃ a ∈ O_K^d, w ∈ O_K^k, y's: α = Σ a_i ω_i, G(a, w) = 0, D(a_i, y_i) = 0, D(w_j, y'_j) = 0.

The D-conditions force a, w to be rational integers; then α = Σ a_i ω_i forces a to be the coordinate vector of α, and G(a, w) = 0 says a ∈ L'. Conversely for α ∈ L the coordinates are short, w is short, and each integer has a short D-witness. Lemma 0.1 makes this one polynomial.

*(⇐), R = O_{K,S} or K.* Same, with L' the NP set of pairs (numerator coordinates, denominator) representing elements of L, and the relation α·b = Σ a_i ω_i, b ≠ 0, b a rational integer. ∎

## 2. Theorem 2: descent

Let K ⊆ L, and let F(x, w) over O_L define Z honestly in O_L. Let γ_1, …, γ_m be a Z-basis of O_L and θ_1, …, θ_e a K-basis of L contained in O_L. Substitute w_j = Σ_i c_{ji} γ_i with new unknowns c_{ji} ranging over O_K. Expanding, F(x, Σ c γ) = Σ_ℓ F_ℓ(x, c) θ_ℓ / δ, with F_ℓ ∈ O_K[x, c] and a fixed δ ∈ Z \ {0}. For x ∈ O_K and c ∈ O_K, F = 0 iff every F_ℓ(x, c) = 0, because the θ_ℓ are K-linearly independent. Combine with Lemma 0.1 over K.

Soundness: a zero c over O_K gives the zero w = Σ c γ over O_L, so x ∈ Z. Completeness: for x ∈ Z take the short witness w ∈ O_L; its coordinates in the Z-basis γ are rational integers of polynomial length, and they are a zero c in O_K. The same argument works for fields (K-basis, coefficients in K) and for S-integers (O_{L,S_L} is a finitely generated O_{K,S}-module when S_L is the set of primes above S). ∎

**Corollary 2'.** If NP = D over L for a number field L, then Z is honestly Diophantine in L (Theorem 1), hence in Q (Theorem 2 with K = Q), hence NP = D over Q (Theorem 1, or ShortSolutionsPolynomialRings Theorem 5(a)). Likewise NP = D over O_L implies NP = D over O_K for every subfield K. ∎

## 3. Theorem 3: O_K is honestly Diophantine in O_{K,S}

Fix 𝔭 ∈ S. Choose a non-dyadic prime 𝔮 ∉ S and a quaternion algebra H = (a, b)_K, a, b ∈ O_K, ramified exactly at 𝔭 and 𝔮 (any set of an even number of non-complex places is the ramification set of a quaternion algebra over K, by the Hasse principle for Brauer groups). Write e for the ramification index of 𝔭 over 2 (e = 0 if 𝔭 is odd) and π, ϖ for uniformisers at 𝔭, 𝔮.

**Trace set.** S_0 = {s ∈ K : ∃ X, Y, W ∈ K, s²/4 − aX² − bY² + abW² = 1}. The element h = s/2 + Xi + Yj + Wij of H has reduced norm the left side and reduced trace s, so S_0 is the set of reduced traces of elements of reduced norm 1.

(i) *S_0 ⊆ O_{K,(𝔭)}.* H ⊗ K_𝔭 is a division algebra; its elements of reduced norm a unit lie in its unique maximal order, whose reduced traces are integral.

(ii) *A congruence class in S_0.* Let s ∈ K with s² − 4 a non-square in K_𝔭 and in K_𝔮. Then E = K(√(s² − 4)) is a quadratic field not split at the two ramified places, so E embeds in H (Hasse), and a root of X² − sX + 1 in E is an element of H of reduced norm 1 and trace s. So s ∈ S_0. Take s ≡ 2 + π^t mod 𝔭^{t+1} with t odd and t > 2e: then v_𝔭(s − 2) = t, v_𝔭(s + 2) = v_𝔭(4 + π^t) = 2e (as t > 2e), and s² − 4 has odd valuation t + 2e, so it is not a square. Take also s ≡ 2 + ϖ mod 𝔮²: valuation 1 at 𝔮. Both are conditions modulo 𝔪 = 𝔭^{t+1}𝔮²; by the Chinese remainder theorem choose s_0 ∈ O_K satisfying them. Every s ∈ O_K with s ≡ s_0 mod 𝔪 lies in S_0.

(iii) *The set T_𝔭.* Let J ⊆ O_K be a set of representatives of O_K/𝔪 and T_𝔭 = {j + s : j ∈ J, s ∈ S_0}. Each β ∈ O_K equals j + s with j ≡ β − s_0 mod 𝔪, j ∈ J, and s = β − j ≡ s_0, so O_K ⊆ T_𝔭; and T_𝔭 ⊆ O_{K,(𝔭)} by (i). T_𝔭 is Diophantine over K (a finite union is a product of equations), hence over O_{K,S} by Lemma 0.2.

(iv) *Honesty.* For β ∈ O_K and s = β − j, the witness (X, Y, W) is a representation of s²/4 − 1 by the ternary form aX² + bY² − abW², i.e. a zero with Z ≠ 0 of the quaternary form aX² + bY² − abW² − (s²/4 − 1)Z². Every non-trivial zero has Z ≠ 0, because the ternary part is the norm form on pure quaternions of the division algebra H ⊗ K_𝔭 and is anisotropic there. The form is isotropic (by (ii)), and its coefficients have height O(h(β) + 1). Raghavan's bound for isotropic quadratic forms over a number field (Mathematika 22 (1975) 1–11) gives a zero of height polynomial in the height of the form. So witnesses have polynomial length.

Finally, for x ∈ O_{K,S}: x ∈ O_K iff x is 𝔭-integral for every 𝔭 ∈ S iff x ∈ ∩_{𝔭 ∈ S} T_𝔭 (⊇ because O_K ⊆ T_𝔭; ⊆ because T_𝔭 ⊆ O_{K,(𝔭)}). So O_K is honestly Diophantine in O_{K,S}.

*NP = D over O_K ⇒ NP = D over O_{K,S}.* By Theorem 1, Z is honestly Diophantine in O_K, by some D over O_K. Quantify the D-witnesses over O_{K,S} restricted to O_K by the definition just given: this defines Z honestly in O_{K,S}. Apply Theorem 1 over O_{K,S}. ∎

For K = Q this is ShortSolutionsPolynomialRings Theorem 5(b) (there NP = D over Z is a theorem, so NP = D over Z[1/N] is unconditional).

## 4. Theorem 4

(⇒) O_K ⊆ K is in P, so honestly Diophantine if NP = D over K. And NP = D over K gives Z honest in K (Theorem 1); writing the K-witnesses as quotients of O_K-elements with non-zero denominator (Lemma 0.2) gives Z honest in O_K, so NP = D over O_K. (⇐) Compose the honest definitions of O_K in K and of Z in O_K; apply Theorem 1 over K. ∎

## 5. Theorem 5: rounding

Let α ∈ O_K and N ∈ Z with N > 2 max_σ abs(σ(α)) (σ over all complex embeddings). If α ∈ Z + N·O_K then α ∈ Z.

*Proof.* Write α = r + Nβ, r ∈ Z, β ∈ O_K. For embeddings σ, τ, N·abs(σ(β) − τ(β)) = abs(σ(α) − τ(α)) < N, so abs(σ(β) − τ(β)) < 1. If β has degree m ≥ 2 over Q with conjugates β_1, …, β_m, the discriminant Π_{i<j}(β_i − β_j)² of its minimal polynomial is a non-zero rational integer of absolute value < 1, impossible. So β ∈ Z and α ∈ Z. The converse is trivial. ∎

## 6. Theorem 6: the totally real case reduces to orders of conductor N

Let K be totally real.

*Honest positivity.* By Siegel (1921), β ∈ K is totally positive or 0 iff it is a sum of four squares in K. A representation is a zero with last coordinate ≠ 0 of x_1² + ⋯ + x_4² − βx_5², which is isotropic when β ≫ 0; Raghavan gives one of polynomial height. Clearing denominators (Lemma 0.2), "β ≫ 0" is honestly Diophantine over O_K.

*(⇐)* Let P ⊆ Z_{>0} be honestly Diophantine in O_K with an element N_n ∈ [2^n, 2^{cn}] of poly(n)-bit witness for each n, and let M(N, α) honestly define α ∈ Z + N·O_K for N ∈ P. Define

α ∈ Z ⟺ ∃ N: N ∈ P, M(N, α), N² − 4α² ≫ 0.

Soundness: N ∈ P is a positive rational integer; N² − 4α² ≫ 0 says N > 2 abs(σ(α)) for every σ; Theorem 5 gives α ∈ Z. Completeness: for α ∈ Z of n bits take N = N_{n+2}; then N² > 4α², α ∈ Z ⊆ Z + N·O_K, and all witnesses are short.

*(⇒)* If Z is honestly Diophantine, take P = Z_{>0} (honest: integer and positive) and M: ∃ r, β with r ∈ Z, α = r + Nβ. ∎

What remains open is exactly the relation M. The set P is not the issue: Denef's Pell equations over totally real fields (Trans. AMS 257 (1980)) give powers of a fixed integer with index n at a cost of O(n²) bits, because the index is small here. The difficulty is that M must tell α ≡ (rational) mod N for N of exponential size without writing a rational integer of that size, and every known mechanism for rationality in O_K (rank stability of a torus or an elliptic curve) does so through an index, which is exponentially long (companion package IndexCertificatesOfIntegersAreExponentiallyLong).

## 7. What was tried and failed (for the record)

- *Frobenius at inert primes.* For p inert in K, α ∈ Z + p^n O_K iff the integer-valued polynomial C(α, p^n) is p-integral (Mahler-type computation of v_p((α)_{p^n})). True, but (α)_{p^n} has exponentially many factors.
- *Many small inert primes.* For a squarefree product D of inert primes and U ≥ max p, (α)_U ≡ 0 mod D iff α ∈ Z + D·O_K. Here U is small, but the verifier cannot force the prime factors of D to be inert: a split prime factor makes the condition vacuous, and "no split prime factor" is a universal statement.
- *Running the integer proof of NP = D inside O_K.* The congruence and rounding steps transfer to totally real O_K (uniqueness of rounding by Theorem 5), but the binomial step needs the falling factorial (α)_U for α ∈ O_K, whose integer construction goes through (1 + B)^T with T a rational integer.

## Status summary

PROVED: Theorems 2, 3 (first part), 5; Lemmas 0.1, 0.2. PROVED given honest NP = D over Z: Theorems 1, 2', 3 (second part), 4, 6. OPEN: NP = D over O_K for K ≠ Q; NP = D over K for any K, including Q.
