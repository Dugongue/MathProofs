# The planted bilinear map: where it is invertible, and a reduction from LWE with binary errors

Written proof, not independently audited.

## 0. Setting

Fix a nonzero bilinear map B: Z^m × Z^n → Z^p, a prime Q and a box Σ ⊂ Z of σ integers distinct modulo Q. For a coefficient tensor a = (a^{(q)}_{ij}) ∈ Z_Q^{s × r × r} and x = (u, v) ∈ Σ^{rm} × Σ^{rn} put

  F_a(x) = ( Σ_{i,j} a^{(q)}_{ij} B(u_i, v_j) mod Q )_{q=1..s} ∈ (Z_Q^p)^s.

The *planted map* is the function family {F_a}, a uniform, inputs x uniform in the box. It is the planted distribution of bounded B-systems of the package FeasibleManinBilinearSystems, written modulo Q. Notation and lemmas from the companion package RandomBoundedBilinearSystemsSharpThreshold (cited as RT): T = σ^{r(m+n)}; z_ij(x) = B(u_i, v_j); "anisotropic modulo Q" (RT Definition 0.1); the realisation Lemma RT 3.1; the rigidity Lemma RT 1.3; the spanning bound RT 1.4; the collision constant K of RT Lemma 1.2.

Security notions (standard). {F_a} is *one-way* if every probabilistic polynomial-time algorithm, given (a, F_a(x)), outputs some x' with F_a(x') = F_a(x) only with negligible probability over a, x and its coins. All hardness statements below are reductions; the hardness of the base problem is an assumption and is named.

## 1. Regimes where the planted map is NOT one-way

**Theorem 1.1 (linearisation; PROVED for every B).** If s ≥ r² + t, then a preimage is found in time poly(r, s, log Q) · r^{m+n} σ^{m²+n²} with probability at least 1 − Q^{−t}/(Q − 1).

*Proof.* RT Theorem 3.2: with that probability the s × r² matrix of a has full column rank, the rows determine z(x), and RT Lemma 3.1 returns a box realisation of z(x), which is a preimage. ∎

**Theorem 1.2 (kernel attack; PROVED for every B).** Let 1 ≤ k ≤ r − n − 1 and s ≥ r(r − k) + t. There is an algorithm running in expected time Q^{nk} · poly(r, s, log Q) · σ^{m²+n²} r^{m+n} that inverts F_a with probability at least 1 − Q^{−t}/(Q−1) − Q^{k+n−r}/(Q−1) − Q^n σ^{−r}.

*Proof.* Let K(x) = {w ∈ Z_Q^r : Σ_j w_j v_j ≡ 0}; for every w ∈ K(x) and every i, Σ_j w_j z_ij(x) = B(u_i, Σ_j w_j v_j) = 0. If v spans Z_Q^n (probability ≥ 1 − Q^n σ^{−r}, RT 1.4), dim K(x) = r − n. One trial: pick w_1..w_k uniform in Z_Q^r and solve the linear system in z ∈ (Z_Q^p)^{r×r}

  Σ_{ij} a^{(q)}_{ij} z_ij = c_q (all q),  Σ_j z_ij w_{l,j} = 0 (all i, l).

If the solution is unique, apply RT Lemma 3.1 and check the output. With probability Q^{−nk} all w_l lie in K(x); given that, they are uniform in K(x) and linearly independent except with probability at most Q^{k−(r−n)}/(Q−1). Then z(x) is a solution, and the solution set is z(x) + {Z : coordinatewise Z ∈ W, ⟨a^{(q)}, Z⟩ = 0}, where W = {Z ∈ Z_Q^{r×r} : Z w_l = 0 for all l} has dimension r(r − k). a is independent of (x, w) (the conditioning event involves only x and w), so the restriction of the linear map Z ↦ (⟨a^{(q)}, Z⟩)_q to W is uniform in Hom(W, Z_Q^s) and injective except with probability at most Q^{r(r−k)−s}/(Q−1). Repeat the trial r·Q^{nk} times. ∎

*Consequences.* With Q polynomial in r and k constant, F_a is inverted in polynomial time once s ≥ r² − O(r). With Q fixed, the same holds once s ≥ r² − O(r log r / (n log Q)). This is the Goubin–Courtois kernel attack on MinRank (the matrices (z_ij) have rank ≤ min(m, n) in each output coordinate), made rigorous here by the uniformity of a. KNOWN technique; its instantiation is PROVED.

## 2. Uniqueness of the planted preimage

**Lemma 2.1 (PROVED; anisotropic B).** Let B be anisotropic modulo Q. For a, x uniform, the probability that some box x' with F_a(x') = F_a(x) is not of the form (Au, Dv) with (A, D) preserving β mod Q is at most

  2 Q^m σ^{−r} + T Q^{−ps} + Q^{p−s} K.

For p = 1 the last term is absent.

*Proof.* With probability at least 1 − 2Q^m σ^{−r} both u and v span (RT 1.4). For spanning x, E_a #{x' : F_a(x') = F_a(x), z(x') ≠ z(x)} = Σ_{x'} Q^{−s ρ(x,x')} with ρ ≥ 1 (RT proof of 2.2): the terms with ρ = p sum to at most T Q^{−ps}; the terms with 1 ≤ ρ < p are at most Q^{−s} each and, averaged over x, number at most Q^p K (RT Lemma 1.2 applied to each γ_α). If z(x') = z(x), RT Lemma 1.3 gives the form (Au, Dv). Markov. ∎

So for s ≥ s* + O(1) with s* = r(m+n) log σ / (p log Q) (and Q^{s−p} ≫ K), the planted preimage is unique up to the finite group of box-preserving automorphisms.

## 3. A reduction from LWE with binary errors (p = 1)

Here B(u, v) = uᵀMv with m = n, M ∈ Z^{m×m}, Q ∤ det M, Σ = {0, 1} (σ = 2, T = 2^{2rm}).

**Knapsack family.** For H ∈ Z_Q^{s × rm} uniform and e ∈ {0, 1}^{rm} uniform, g_H(e) = He mod Q.

**Theorem 3.1 (PROVED).** Let 𝒜 be an algorithm that, given (a, F_a(x)), outputs a preimage with probability ε. Then there is an algorithm 𝒜' with one call to 𝒜 and polynomial overhead such that Pr[𝒜'(H, He) = e] ≥ ε − 3Q^m 2^{−r} − 2^{2rm} Q^{−s}.

*Proof.* Write row q of H as (h_{q1}ᵀ, …, h_{qr}ᵀ) with h_{qi} ∈ Z_Q^m and set w_{qi} = M^{−1} h_{qi}, so that h_{qi}ᵀ u = uᵀ M w_{qi}. Sample v ∈ {0, 1}^{r×m} uniformly; abort if v does not span Z_Q^m. For each q, i sample (a^{(q)}_{ij})_j uniformly among the solutions of Σ_j a^{(q)}_{ij} v_j = w_{qi} (nonempty because v spans). Call 𝒜(a, y) with y = He, obtaining (u', v'). If F_a(u', v') = y and v' spans, output e' with e'_i the unique solution of e'_iᵀ M v_j = u'_iᵀ M v'_j (all j).

Distribution. Since H is uniform, so is (w_{qi}); for fixed spanning v the map a ↦ (Σ_j a^{(q)}_{ij} v_j) is linear and onto, so a is uniform and independent of v. And y = Σ_i h_{qi}ᵀ e_i = Σ_i e_iᵀ M Σ_j a^{(q)}_{ij} v_j = F_a(e, v). Hence (a, y) is distributed as the planted map on the input (e, v), conditioned on v spanning, a conditioning of probability at least 1 − Q^m 2^{−r}.

Correctness. By Lemma 2.1 (p = 1), except with probability 2Q^m 2^{−r} + 2^{2rm} Q^{−s}, every preimage has the form (Ae, Dv) with β(Au, Dv) = β(u, v). Then u'_iᵀ M v'_j = (Ae_i)ᵀ M (Dv_j) = e_iᵀ M v_j, so e'_i = e_i (unique because v spans and M is invertible). ∎

**Proposition 3.2 (KNOWN, Micciancio–Mol 2011; restated).** Search-LWE with secret dimension n_L, M samples, modulus Q and errors uniform in {0, 1}^M reduces to inverting g_H with s = M − n_L rows on uniform inputs, with loss at most Q^{n_L − M}/(Q − 1) + Q^{s − M}/(Q − 1) in success probability, provided g_H is injective on {0,1}^M except with probability δ (then add δ).

*Proof sketch.* Given (A_L, b = A_Lᵀ σ_L + e), take H a uniformly randomised basis of the left kernel of A_Lᵀ; then Hb = He, H is uniform among full-rank matrices when A_L has full rank, and the knapsack inverter returns e when the preimage is unique; then σ_L follows by linear algebra. Injectivity: E #{e' ≠ e : H(e − e') = 0} ≤ 2^M Q^{−s}. ∎

**Theorem 3.3 (CONDITIONAL on the worst-case hardness of lattice problems; reduction PROVED, hardness of the base from Micciancio–Peikert 2013).** Let M = rm, s = ⌈κ M / log M⌉ for the constant κ of the hypothesis "M = n_L(1 + Ω(1/log n_L))" of Micciancio–Peikert (CRYPTO 2013) Theorem 1.2, n_L = M − s, and Q a prime polynomial in M, large enough that (i) Q satisfies the hypothesis of that theorem and (ii) s log₂ Q ≥ 2M + ω(log M). Then any polynomial-time algorithm that inverts the planted map F_a (p = 1, M invertible mod Q, box {0, 1}) with non-negligible probability yields a polynomial-time algorithm for approximating lattice problems in the worst case on Θ(n_L / log n_L)-dimensional lattices within a factor Õ(√n_L · Q).

*Proof.* (ii) makes 2^{2rm} Q^{−s} and 2^M Q^{−s} negligible, and Q^m 2^{−r} is negligible for r ≫ m log Q. Compose Theorem 3.1, Proposition 3.2 and Micciancio–Peikert Theorem 1.2, which states that LWE with M = n_L(1 + Ω(1/log n_L)) samples, a sufficiently large polynomially bounded prime modulus and independent uniformly random binary errors is at least as hard as approximating lattice problems in the worst case on Θ(n_L/log n_L)-dimensional lattices within Õ(√n_L · q). (ii) and the choice of s are compatible: s log₂ Q = κ M log₂ Q / log M ≥ 2M once Q ≥ M^{C} with C ≥ 2/κ (logarithms to base 2). ∎

*Remarks.* (1) The hardness window is s ≈ s* (1 + O(1)) with s* = 2rm / log₂ Q, i.e. Θ(r / log r) rows for Q polynomial: just above the satisfiability threshold of RT. (2) The approximation factor is polynomial, a range in which the worst-case problems lie in NP ∩ coNP (Aharonov–Regev); this is the Ajtai-style escape from the barriers of the companion package WorstToAverageBarriersForBoundedBilinearSystems. (3) Which worst-case problems, and whether the worst-case reduction is quantum or classical, is as in Micciancio–Peikert's Theorem 1.2 and the LWE hardness results it builds on (Regev 2005, quantum; Peikert 2009 and Brakerski–Langlois–Peikert–Regev–Stehlé 2013, classical for GapSVP); we did not re-derive these.

**Theorem 3.4 (general anisotropic B; PROVED).** For B anisotropic modulo Q and box Σ, inverting the planted map with probability ε yields inversion of the structured knapsack G_W(u) = (Σ_i B(u_i, w_{qi}))_q, W = (w_{qi}) uniform in (Z_Q^n)^{s×r}, u uniform in Σ^{rm}, with probability ε − 3Q^m σ^{−r} − T Q^{−ps} − Q^{p−s} K.

*Proof.* As in Theorem 3.1 with h replaced by w directly: sample spanning v, sample a with Σ_j a^{(q)}_{ij} v_j = w_{qi}; then G_W(u) = F_a(u, v). Recover u_i from (u', v') as the unique solution of β(u_i, v_j) = β(u'_i, v'_j) for all j (zero left radical, v spans), using Lemma 2.1. ∎

For B = multiplication in an order 𝒪 of a number field with Q inert, G_W is a module knapsack over the finite field 𝒪/Q𝒪, i.e. a structured (ring-SIS-type) knapsack; its hardness from ideal or module lattices is not claimed here.

## 4. Self-check and limits

- Theorem 3.1 needs the uniqueness Lemma 2.1 only for the given instance; when 𝒜 returns a preimage outside the orbit (probability ≤ the stated bound) the reduction fails, which is accounted for.
- The simulated a is exactly uniform given spanning v: for each (q, i) the map (a^{(q)}_{ij})_j ↦ Σ_j a^{(q)}_{ij} v_j is onto Z_Q^m, uniform w_{qi} and uniform choice in the fibre give a uniform vector.
- The direction is right: an inverter for the planted map gives an inverter for the knapsack, so one-wayness of the knapsack (equivalently search-LWE with binary errors, a named assumption, proved hard by Micciancio–Peikert from worst-case lattices in their window) implies one-wayness of the planted map. The converse is not shown: the planted map could be harder than the knapsack.
- Not shown: collision resistance. A collision of F_a with a common right input v is a knapsack collision (an SIS solution with entries in {−1, 0, 1}), but a collision finder may return pairs with different v; OPEN.
- Not shown: anything between the attack regime s ≥ r² − O(r) and the hardness window s = Θ(r/log r) beyond the conjecture that the planted map stays one-way there; and nothing for non-anisotropic B.
- Weakest step: the exact form of Micciancio–Peikert Theorem 1.2 (the constant in Ω(1/log n_L), whether arbitrarily large polynomial moduli are allowed). We read the theorem statement in the paper's introduction, not its proof.

## References

D. Micciancio, P. Mol, Pseudorandom knapsacks and the sample complexity of LWE search-to-decision reductions, CRYPTO 2011. D. Micciancio, C. Peikert, Hardness of SIS and LWE with small parameters, CRYPTO 2013. O. Regev, On lattices, learning with errors, random linear codes, and cryptography, STOC 2005. C. Peikert, Public-key cryptosystems from the worst-case shortest vector problem, STOC 2009. Z. Brakerski, A. Langlois, C. Peikert, O. Regev, D. Stehlé, Classical hardness of learning with errors, STOC 2013. D. Aharonov, O. Regev, Lattice problems in NP ∩ coNP, J. ACM 52 (2005). L. Goubin, N. Courtois, Cryptanalysis of the TTM cryptosystem, ASIACRYPT 2000. A. Kipnis, A. Shamir, relinearisation, CRYPTO 1999. S. Arora, R. Ge, New algorithms for learning in presence of errors, ICALP 2011. Repository packages FeasibleManinBilinearSystems, RandomBoundedBilinearSystemsSharpThreshold.
