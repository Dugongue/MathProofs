# Random Pell-type equations on average

Written proof, not independently audited.

## 0. Setting

The Pell-type family is

  P(a, b):  x² − b y² = a,  x, y ∈ Z,

with parameters a ∈ Z \ {0} and b ∈ Z_{≥1}, both given in binary. In the worst case S = {(a, b) : P(a, b) solvable} is NP-hard under Las Vegas reductions, from the announced statement ExtendedRiemannHypothesis.Statement (announced December 2026, full proof not yet public), and it is in NP (Lagarias). This is the companion package PellTypeConicFamiliesAreNPHard.

**Distributions.** Box distribution μ_{A,B}: (a, b) uniform on {1 ≤ |a| ≤ A} × {1 ≤ b ≤ B}. Bit-length distribution μ_n: a uniform among nonzero integers with |a| < 2^n, and b uniform in [1, 2^n). This is μ_{A,B} with A = B = 2^n. We write M = min(A, B). All asymptotics are as M → ∞.

**Notions** (Kapovich–Myasnikov–Schupp–Shpilrain; Jockusch–Schupp):
- *generic algorithm*: never wrong, may answer "don't know", and answers on a set of μ-measure → 1;
- *coarse algorithm*: always answers, and is wrong on a set of measure → 0;
- *strongly generic*: the "don't know" set has measure ≤ e^{−cn};
- *average polynomial time* (Levin): never wrong, always answers, and E_μ[T^ε] = O(n) for some ε > 0.

## 1. Small-prime local obstructions

**Lemma 1.1.** Let p be an odd prime with p ∤ b, v_p(a) = 1 and (b/p) = −1 (Legendre symbol). Then P(a, b) has no integer solution.

*Proof.* Suppose x² − b y² = a. If p | y then p | x² − a, so p | x, and then p² | x² − b y² = a, contradicting v_p(a) = 1. So p ∤ y and b ≡ (x y^{−1})² (mod p), contradicting (b/p) = −1. ∎

Call O_p(a, b) the event of Lemma 1.1. It depends only on a mod p² and b mod p.

**Lemma 1.2.** If a mod p² and b mod p are uniform and independent, then Pr[O_p] = (p − 1)²/(2p³) = 1/(2p) + O(1/p²).

*Proof.* Pr[v_p(a) = 1] = (p − 1)/p²; Pr[p ∤ b and (b/p) = −1] = (p − 1)/(2p). ∎

**Lemma 1.3 (CRT transfer).** Let y ≥ 3 and Q = ∏_{3≤p≤y} p. Under μ_{A,B}, the joint law of (a mod Q², b mod Q) is within total variation O(Q²/A + Q/B) of the uniform law.

*Proof.* Among the 2A nonzero integers with |a| ≤ A, each residue class mod Q² has 2A/Q² + O(1) elements. The same holds for b mod Q. The two coordinates are independent under μ_{A,B}. ∎

**Theorem 1 (PROVED).** Under μ_{A,B},

  Pr[P(a, b) is solvable] ≤ Pr[no O_p holds for 3 ≤ p ≤ y] ≪ (log log M)^{−1/2},

where y = (1/5) log M.

*Proof.* With y = (1/5) log M we have Q² = e^{2θ(y)} ≤ M^{1/2} for M large (prime number theorem, θ(y) ~ y). By Lemma 1.3 and independence over p (CRT),

  Pr[no O_p, 3 ≤ p ≤ y] = ∏_{3≤p≤y} (1 − (p−1)²/(2p³)) + O(M^{−1/2}).

By Mertens, ∏_{p≤y}(1 − 1/(2p) + O(p^{−2})) ≍ (log y)^{−1/2}. By Lemma 1.1, solvability implies that no O_p holds. ∎

So under every box distribution with both sides growing, and in particular under μ_n, almost no Pell-type instance is solvable. The rate is at least (log n)^{−1/2}.

*Remark 1.4 (fixed b, KNOWN).* For a fixed non-square b, the number of 1 ≤ |a| ≤ A represented by x² − b y² is ≍_b A/√(log A) (Bernays 1912, Landau for sums of two squares). The density in the a-direction alone is therefore ≍ (log A)^{−1/2}. Theorem 1 is weaker in the exponent, but it is uniform in b and needs no class-group input. The natural conjecture is Pr ≍ (log M)^{−1/2} uniformly. Proving it needs a lower bound uniform in b, which this package does not have.

## 2. Generic decidability in polynomial time

**Theorem 2 (PROVED).** There is a deterministic algorithm G, running in time polynomial in n = log₂(|a| + b), such that:
(i) whenever G answers, the answer is correct;
(ii) under μ_{A,B}, Pr[G answers "don't know"] ≪ (log log M)^{−1/2}.

So the Pell family, NP-hard in the worst case, is generically decidable in polynomial time under every box distribution. On a set of measure → 1 the only answers given are certified "no".

*Algorithm.* For each odd prime p ≤ (log₂(|a| + b))², test O_p(a, b) by trial division and Euler's criterion. If some O_p holds, answer "no". If a is a perfect square, answer "yes" with (x, y) = (√a, 0). Otherwise answer "don't know".

*Proof.* Correctness is Lemma 1.1. The tests take time polynomial in n. The bound used in Theorem 1 is (1/5) log M ≤ (log₂(|a| + b))² for all but an O(M^{−1/2}) fraction of the box, so the "don't know" set is contained in the event of Theorem 1, up to that fraction. ∎

**Corollary 2.1 (coarse, PROVED).** The constant algorithm "answer no" is a coarse decision procedure under μ_{A,B}, with error ≪ (log log M)^{−1/2}.

*Remark 2.2 (a global test without factoring, PROVED).* If gcd(a, 2b) = 1 and P(a, b) is solvable, then the Jacobi symbol (b / |a|) equals +1. Indeed (b/|a|) = ∏_{v_p(a) odd} (b/p), and each factor is +1 by the descent in Lemma 1.1, applied to the first index at which p ∤ y. This symbol is computable in polynomial time without factoring a, and it certifies "no" on about half of the coprime pairs. It cannot raise the generic rate above that of Theorem 2, because it sees only the product of the local symbols.

*Remark 2.3 (rate versus time).* Trial division up to Y gives a "don't know" measure ≍ (log Y)^{−1/2} on the locally unobstructed part. In polynomial time Y = poly(n), so the rate is (log n)^{−1/2}. A strongly generic algorithm, with a "don't know" set of exponentially small measure, would have to certify "no" on almost all instances whose obstruction sits only at large primes. Whether one exists is OPEN, and so is a Rybalov-type lower bound. Rybalov's technique needs a padding that preserves the answer and spreads the hard instances to non-negligible density. Padding a by p² with p inert works (an ideal of norm a p² is (p) times an ideal of norm a), but no padding of b that preserves the order Z[√b] is available.

## 3. Average polynomial time

**Proposition 3.1 (OPEN for the Pell family; PROVED for the split family).**
(a) Split family (b v + c) w = a: given the factorisation of a, solvability is decided by listing the τ(a) divisors of a and testing the congruence. Under the box distribution, E[τ(a)] = O(log A), so the expected time is polynomial given the factorisation of a. The factorisation can be supplied together with a uniform a by Kalai's sampler (expected polynomial time). The family nevertheless stays NP-hard under Las Vegas reductions even when the factorisation of a is given, since the hardness reductions output a as a product of primes they chose.
(b) Pell family: given the factorisations of a and b, the candidate ideals of norm |a| in Z[√b] number at most 2^{ω(a)}·O(1), and E[2^{ω(a)}] = O(log A). Each candidate must be tested for principality, with a generator of the right sign, in a real quadratic order of discriminant 4b. No polynomial-time principality test is known: it is equivalent in difficulty to computing the regulator. So average polynomial time given factorisations is OPEN. It would follow from a polynomial-time principal-ideal test for real quadratic orders.
(c) Without factorisations, average polynomial time (Levin) is OPEN for both families. The "don't know" set of Theorem 2 has measure only (log n)^{−1/2}, while the best rigorous worst-case algorithms are subexponential, so E[T^ε] is not O(n).

## 4. The negative-Pell slice a = −1

Here μ'_B is b uniform in [1, B], and S⁻ = {b : x² − b y² = −1 solvable}.

**Theorem 4 (densities; PROVED from KNOWN inputs).**
(i) Pr_{μ'_B}[b ∈ S⁻] ≍ (log B)^{−1/2}.
(ii) Among squarefree b in 𝒟 = {squarefree b > 1 : every odd p | b has p ≡ 1 mod 4}, the proportion in S⁻ tends to 1 − α, where α = ∏_{j odd}(1 − 2^{−j}) ≈ 0.4194. This is KNOWN: Stevenhagen's conjecture, proved by Koymans–Pagano (arXiv:2201.13424); see also Fouvry–Klüners (Annals 2010) for the bounds α ≤ liminf ≤ limsup ≤ 2/3.

*Proof of (i).* Upper bound: if b ∈ S⁻ then no prime p ≡ 3 (mod 4) divides b, since −1 would be a square mod p, and 4 ∤ b, since x² ≡ −1 (mod 4) is impossible. By the Landau–Selberg–Delange method, the number of b ≤ B with no prime factor ≡ 3 (mod 4) is ≍ B/√(log B). Lower bound: |𝒟 ∩ [1, B]| ≍ B/√(log B) (same method), and a proportion 1 − α > 0 of it lies in S⁻ by (ii). For squarefree b, x² − b y² = −1 over Z is the same as x² − b y² = −1 in Z[√b], which is the equation of (ii). ∎

**Theorem 5 (generic decidability of the slice, PROVED).** Test whether 4 | b or some prime p ≡ 3 (mod 4) with p ≤ (log₂ b)² divides b; if so, answer "no". This is never wrong, runs in polynomial time, and answers "don't know" with probability ≪ (log log B)^{−1/2}.

*Proof.* The probability that no prime p ≡ 3 (mod 4) up to y divides b is ∏_{p≤y, p≡3(4)}(1 − 1/p) + O(e^{θ(y)}/B) ≍ (log y)^{−1/2} (Mertens in progressions). Take y = (1/2) log B. ∎

**Theorem 6 (a positive proportion of the hard part, decided given the factorisation; PROVED from KNOWN inputs).** Let b ∈ 𝒟 be given with its factorisation. If the 4-rank of the narrow class group Cl⁺(Q(√b)) is 0, then x² − b y² = −1 is solvable. The 4-rank is computable in time polynomial in log b, given the factorisation: it is the corank of Rédei's F₂-matrix of Legendre symbols among the prime divisors of the discriminant. The set of b ∈ 𝒟 with narrow 4-rank 0 has positive lower relative density (Fouvry–Klüners).

*Proof.* Let K = Q(√b) and let c_∞ ∈ Cl⁺ be the class of the principal ideals that have a generator of negative norm. The natural map Cl⁺ → Cl is onto with kernel ⟨c_∞⟩, and c_∞² = 1. A unit of norm −1 exists iff c_∞ = 1. Since b ∈ 𝒟, −1 is a local norm from K at every place (Hasse norm theorem for the cyclic extension K/Q, together with Hilbert symbols (−1, b)_p = 1 for every p, which holds because every odd p | b is ≡ 1 mod 4 and the 2-adic symbol then follows from the product formula). So c_∞ lies in the principal genus, which is (Cl⁺)² by Gauss's principal genus theorem. If the 4-rank is 0, the 2-Sylow subgroup of Cl⁺ is elementary abelian, so every element of (Cl⁺)² of 2-power order is trivial. Hence c_∞ = 1. A unit ε of O_K of norm −1 gives ε³ ∈ Z[√b] (the index of Z[√b]^× in O_K^× divides 3), still of norm −1. ∎

*Remark 6.1.* If the 4-ranks of Cl and Cl⁺ differ, then c_∞ ≠ 1 and the answer is "no". In Stevenhagen's model, the conditional probability of solvability given narrow 4-rank e is 1/(2^{e+1} − 1). For each fixed k, deciding all b whose 2-Sylow structure is determined at the 2^k level would need the 2^k-rank, given by higher Rédei symbols. Whether these are computable in polynomial time for every k, which would make the slice "errorless-heuristically" decidable given the factorisation, is OPEN.

## 5. Self-check (adversarial)

- *Theorem 1 uses only odd p ∤ b.* The event v_p(a) = 1 rather than "v_p(a) odd" is chosen so that it depends on a mod p², which keeps the CRT modulus small. The descent in Lemma 1.1 is complete: with v_p(a) = 1, p cannot divide y.
- *Uniformity.* Lemma 1.3 needs Q² ≤ A^{1/2} and Q ≤ B^{1/2}. Both hold with y = (1/5) log M.
- *b square.* Allowed in the box. Lemma 1.1 never applies when b is a square (then (b/p) ≠ −1), but squares have density B^{−1/2}, and the bound of Theorem 1 already counts them on the "no O_p" side.
- *Theorem 6.* The 2-adic local condition for −1 being a norm uses only that every odd prime factor of b is 1 mod 4. If 2 | b, (−1, b)_2 = (−1, 2)_2·(−1, b/2)_2 = 1·1. The narrow 4-rank formula (Rédei) is classical and is cited.
- *Weakest step.* Theorem 6 relies on two citations: Rédei's 4-rank computation from the factorisation, and Fouvry–Klüners's positive density of narrow 4-rank 0 within 𝒟, which is quoted, not re-derived. Theorems 1, 2 and 5 are elementary.

## 6. Open questions

1. Uniform asymptotic order: is Pr_{μ_{A,B}}[solvable] ≍ (log M)^{−1/2}?
2. Strongly generic decidability, or a Rybalov-type lower bound, for the Pell family.
3. Average polynomial time given factorisations: equivalent, on this family, to an average-case principal-ideal test in real quadratic orders.
4. The negative-Pell slice on density 1, given factorisations: polynomial-time computability of all 2^k-ranks.

## References

E. Landau (1908); P. Bernays, dissertation, Göttingen (1912). J. C. Lagarias, Succinct certificates for the solvability of binary quadratic Diophantine equations (1979); On the computational complexity of determining the solvability or unsolvability of X² − DY² = −1, Trans. AMS 260 (1980). L. Rédei (1934). É. Fouvry, J. Klüners, On the negative Pell equation, Ann. of Math. 172 (2010). P. Koymans, C. Pagano, On Stevenhagen's conjecture, arXiv:2201.13424. P. Stevenhagen, The number of real quadratic fields having units of negative norm, Exp. Math. 2 (1993). I. Kapovich, A. Myasnikov, P. Schupp, V. Shpilrain, Generic-case complexity, decision problems in group theory and random walks, J. Algebra 264 (2003). C. Jockusch, P. Schupp, Generic computability, Turing degrees, and asymptotic density, J. LMS 85 (2012). A. N. Rybalov, On generic complexity of the problem of representation of natural numbers by sum of two squares, Prikl. Diskr. Mat. 48 (2020). A. Kalai, Generating random factored numbers, easily, J. Cryptology 16 (2003). L. Levin, Average case complete problems, SIAM J. Comput. 15 (1986). Announced ExtendedRiemannHypothesis: L. Alpöge, announced December 2026, full proof not yet public.
