# Proofs

Status: written proofs, not independently audited.

## 0. Setting

**The relation.** For an integer f ≥ 1 let Q_f = x² + f²y² and O_f = ℤ + fℤ[i] = ℤ[fi], the order of conductor f in ℤ[i]. The relation R_f has as elements the tuples

  z = (f, n, F, x, y),  x² + f²y² = n,

where F is the factorisation of n and of f (sorted list of primes with exponents). Two elements are equivalent iff they have the same (f, n, F). So:

- the map z ↦ (f, n, F) is a complete invariant, computable in linear time;
- deciding whether a class is nonempty (given f, n, F) is NP-complete under Las Vegas reductions for f = 3^k (Theorem R★ of the package BinaryQuadraticEquationsNPHardForEveryDiscriminantType and its precursor notes; Adleman–McCurley 1994, problem O33b);
- the relation is polynomially balanced: every member of a class has |x|, |y| ≤ √n.

A **canonical form** for R_f is a map c with c(z) R_f z and c(z) = c(z′) whenever z R_f z′. A **randomized canonical form** is a probabilistic polynomial-time algorithm C together with a map Can from classes to members such that, for every input z, Pr[C(z) = Can([z])] ≥ 2/3. A deterministic polynomial-time canonical form is a special case.

The input carries the factorisations so that the hardness below is not a factoring phenomenon: with F known, x² + y² = n (f = 1) has a polynomial-time canonical form (Proposition D).

**Notation.** For an odd prime ℓ ≡ 1 mod 4 fix s_ℓ ∈ F_ℓ with s_ℓ² = −1 and put r_ℓ(a + bi) = a + b s_ℓ ∈ F_ℓ. This is reduction modulo the prime λ = (ℓ, i − s_ℓ) of ℤ[i], and r_ℓ(conj α) = a − b s_ℓ is reduction modulo conj λ. For α ∈ ℤ[i] coprime to ℓ put

  κ_ℓ(α) = r_ℓ(α) / r_ℓ(conj α) ∈ F_ℓ^×.

For f = ℓ_1 ⋯ ℓ_m squarefree with all ℓ_j ≡ 1 mod 4 put κ(α) = (κ_{ℓ_j}(α))_j ∈ ∏_j F_{ℓ_j}^×. The map κ is multiplicative, κ(conj α) = κ(α)^{−1}, κ(a) = 1 for a ∈ ℤ coprime to f, and κ_ℓ(i) = s/(−s) = −1.

## 1. Membership lemma

**Lemma 1.** Let f = ℓ_1 ⋯ ℓ_m be squarefree with all ℓ_j ≡ 1 mod 4, and let α ∈ ℤ[i] be coprime to f.
(a) α ∈ O_f ⟺ κ(α) = 1.
(b) Some unit multiple of α lies in O_f ⟺ κ(α) ∈ {1, −1}, where ±1 means the constant vectors.

*Proof.* (a) Write α = a + bi. α ∈ O_f ⟺ f | b ⟺ ℓ_j | b for all j. For each j, r(α) = r(conj α) ⟺ 2b s_ℓ ≡ 0 mod ℓ ⟺ ℓ | b, since 2 and s_ℓ are invertible. (b) The unit multiples are ±α and ±iα, with κ(±α) = κ(α) and κ(±iα) = −κ(α). Apply (a). ∎

**Lemma 1′ (prime-power conductor).** Let f = 3^k with k ≥ 2. For α ∈ ℤ[i] prime to 3 put κ(α) = α/conj α ∈ (ℤ[i]/3^k)^×. Then α ∈ O_f ⟺ κ(α) = 1, and some unit multiple of α lies in O_f ⟺ κ(α) = ±1.

*Proof.* α ≡ conj α mod 3^k ⟺ 3^k | 2b ⟺ 3^k | b. The rest is as in Lemma 1, with κ(i) = −1. ∎

Let g = (1 + 3i)/(1 − 3i) mod 3^k. Then g ≡ 1 mod 3 and g has exact order M := 3^{k−1}, so T¹ := ⟨g⟩ ≅ ℤ/M; moreover −1 ∉ T¹ because −1 ≢ 1 mod 3. This is Lemma S of the R★ write-up (checked there by machine for k ≤ 19).

## 2. The representation set as a solution set

**Lemma 2.** Let H be a subgroup of odd order of the target group of κ (∏ F_{ℓ_j}^× in the squarefree case, (ℤ[i]/3^k)^× in the case f = 3^k), with −1 ∉ H. Let p_1, …, p_s be distinct rational primes, coprime to 2f, with p_t = π_t conj π_t in ℤ[i], and with κ(π_t) = h_t ∈ H. Put n = p_1 ⋯ p_s. For ε ∈ {±1}^s let π_t^{(+1)} = π_t, π_t^{(−1)} = conj π_t and β_ε = ∏_t π_t^{(ε_t)}. Let

  S = {ε ∈ {±1}^s : ∏_t h_t^{ε_t} = 1}.

Then the integer solutions of x² + f²y² = n are exactly the pairs (x, y) with x + fyi = ±β_ε for some ε ∈ S. The map (x, y) ↦ ε is exactly 2-to-1 onto S, it is computable in polynomial time from (x, y) and the π_t, and conjugation (x, y) ↦ (x, −y) corresponds to ε ↦ −ε.

*Proof.* Let x² + f²y² = n and α = x + fyi ∈ O_f, so N(α) = n. No rational prime ℓ divides α, since ℓ² would divide n, which is squarefree. In particular α is coprime to f: a prime ℓ_j dividing both would divide x and then, from n = x² + f²y², divide n, contrary to gcd(n, f) = 1. By unique factorisation in ℤ[i], α = u β_ε for a unit u and a unique ε (for each t exactly one of π_t, conj π_t divides α, because p_t ∤ α). Then 1 = κ(α) = κ(u) ∏ h_t^{ε_t}. The product lies in H and κ(u) = ±1, so the product is ±1; as −1 ∉ H, it is 1. Hence ε ∈ S and κ(u) = 1, so u = ±1. Conversely, for ε ∈ S, κ(β_ε) = 1, so β_ε ∈ O_f by Lemma 1(a) or 1′, and ±β_ε give the solutions (x, y). Two elements ±β_ε share ε, and distinct ε give non-associate β_ε, so the map is 2-to-1. ε is recovered by testing π_t | (x + fyi) in ℤ[i] for each t. Finally β_{−ε} = conj β_ε. ∎

So S is the solution set of a **signed subset sum in H**: writing H additively, ε ∈ S ⟺ Σ_t ε_t h_t = 0.

## 3. Prescribing the classes of primes

**Lemma 3 (residues).** (a) Squarefree case. Given u_j, v_j ∈ F_{ℓ_j}^× for j = 1..m, a ρ ∈ ℤ[i] with r_{ℓ_j}(ρ) = u_j and r_{ℓ_j}(conj ρ) = v_j for all j is found in polynomial time, and then κ(ρ) = (u_j/v_j)_j. Every π ≡ ρ mod f has κ(π) = κ(ρ).
(b) Case f = 3^k. ρ_w := (1 + 3i)^w mod 3^k has κ(ρ_w) = g^w, and every π ≡ ρ_w mod 3^k has κ(π) = g^w.

*Proof.* (a) Modulo ℓ, a + bi has residues (a + bs, a − bs), and (a, b) = ((u + v)/2, (u − v)/(2s)) solves for any prescribed pair. Combine the ℓ_j by the Chinese remainder theorem. Congruence mod f is preserved by conjugation, so κ only depends on ρ mod f. (b) κ((1 + 3i)^w) = g^w, and κ depends only on the residue mod 3^k. ∎

**Lemma 4 (prime sampling).** Let f > 1 be odd and ρ ∈ ℤ[i] coprime to f. Put X = f^{10} (squarefree case) or X = (16·f²)^{C₀} (case f = 3^k, C₀ the absolute constant of R★ §1.4). Sample β uniformly among Gaussian integers with N(ρ + fβ) ≤ X and output π = ρ + fβ when N(π) is prime. Then each trial succeeds with probability ≥ c/log X for an absolute c > 0, for f larger than an absolute constant:
- in the case f = 3^k unconditionally;
- in the squarefree case assuming the Riemann hypothesis for the Hecke L-functions of finite order of ℚ(i), equivalently ERH for the Dedekind zeta functions of the ray class fields of ℚ(i). We use the announced `ExtendedRiemannHypothesis` (statement 1 of the December 2026 statements of L. Alpöge and coauthor) for this, exactly as in BinaryQuadraticEquationsNPHardForEveryDiscriminantType, Result 1.

*Proof.* Units act freely on residues mod f: uρ ≡ ρ with u ≠ 1 would give f | (u − 1), but N(u − 1) ∈ {2, 4}. Hence each prime ideal of degree one in the ray class of (ρ) modulo f has exactly one generator ≡ ρ mod f, and its norm is a prime p ≡ 1 mod 4.

*Case f = 3^k.* This is R★ §1.4 verbatim (Thorner–Zaman, Algebra & Number Theory 13 (2019), Thm 1.4 and Thm 3.1): the only real ray class characters mod 3^k are the trivial one and the fixed character of conductor (3), whose L-functions have no exceptional zero for large k. This step was audited as sound in the R★ audit.

*Squarefree case.* Let L be the ray class field of K = ℚ(i) modulo f and G = Gal(L/K) ≅ (ℤ[i]/f)^×/μ₄, of order h_f ≤ f²/4. The conductor-discriminant formula gives log d_L ≤ [L:ℚ]·log(4f²) = 2h_f log(4f²). Under GRH for the Hecke L-functions of K modulo f (all are factors of ζ_L), the effective Chebotarev theorem of Lagarias–Odlyzko (1977, Thm 1.1) gives, for the number π_C(x) of prime ideals of K of norm ≤ x in a fixed ray class C,

  |π_C(x) − Li(x)/h_f| ≤ c₁ ( (1/h_f) x^{1/2} log(d_L x^{[L:ℚ]}) + log d_L ) ≤ c₂ ( x^{1/2} (log f + log x) + f² log f ).

At x = X = f^{10} the main term is ≥ f^{8}/(10 log f) and the error is O(f^{5} log f), so π_C(X) ≥ X/(2h_f log X) for f large. Prime ideals of degree two have norm q² with q ≤ √X, so there are at most √X of them. The number of β with N(ρ + fβ) ≤ X is πX/f² + O(√X/f + 1). Since h_f ≤ f²/4, the success probability per trial is at least (X/(2h_f log X) − √X)/(πX/f² + O(√X/f)) ≥ 1/(π log X) for f large. ∎

The expected number of trials per prime is O(log X), polynomial in log f. Every output is verified (AKS primality, residue checks), so the constructions below are Las Vegas: always correct, expected polynomial time. Only the running-time bound uses ERH.

## 4. Theorem A: canonical forms solve SIS

**SIS.** For integers m, r, a modulus q and a bound β, SIS_{q,m,r,β} asks: given a uniformly random A ∈ (ℤ/q)^{m×r}, find a nonzero x ∈ ℤ^r with Ax ≡ 0 mod q and ‖x‖₂ ≤ β.

**KNOWN (Gentry–Peikert–Vaikuntanathan, STOC 2008, Thm 9.2; earlier Micciancio–Regev, SIAM J. Comput. 2007, with a larger modulus).** For r, β polynomial in m and a prime q ≥ β·ω(√(m log m)), an algorithm solving SIS_{q,m,r,β} with non-negligible probability in polynomial time gives a probabilistic polynomial-time algorithm for SIVP_γ on every m-dimensional lattice, with γ = β·Õ(√m). (Recalled; statement not re-read for this package.)

**Theorem A.** Assume ERH as in Lemma 4. Let λ ≥ 1, let q be an odd prime, and let r ≥ m log₂ q + λ. Suppose R_f has a randomized canonical form, restricted to squarefree f. Then there is a probabilistic polynomial-time algorithm that solves SIS_{q,m,r,2√r} with success probability ≥ 2/3 − 2^{−λ} on uniformly random A. Its output x lies in {0, ±1, ±2}^r.

Consequently (taking q a prime in [m², 2m²], r = ⌈m log₂ q⌉ + m, β = 2√r = O(√(m log m))): if R_f has a randomized canonical form, then SIVP_γ ∈ BPP for some γ = Õ(m).

*Proof.* Fix m, q, r.

*Step 0 (conductor).* Find the m smallest primes ℓ_1 < … < ℓ_m with ℓ_j ≡ 1 mod 4q (by ERH, or unconditionally by Linnik's theorem in its density form, they are ≤ (mq)^{O(1)}), and put f = ℓ_1 ⋯ ℓ_m. Fix ζ_j ∈ F_{ℓ_j}^× of order q. Let H = ∏_j ⟨ζ_j⟩ ≅ (ℤ/q)^m. H has odd order q^m and −1 ∉ H. We identify a ∈ (ℤ/q)^m with (ζ_j^{a_j})_j ∈ H.

*Step 1 (planting).* Given A = (a_1 | … | a_r), choose ε′ ∈ {±1}^r uniformly and put a_{r+1} = −Σ_{t≤r} ε′_t a_t, A′ = (A | a_{r+1}) and ε⁰ = (ε′, +1). Then A′ε⁰ = 0.

*Step 2 (primes).* For t = 1..r+1 choose v_{tj} ∈ F_{ℓ_j}^× at random, build ρ_t by Lemma 3(a) with u_{tj} = ζ_j^{a_{tj}} v_{tj}, so κ(ρ_t) = a_t ∈ H, and sample π_t ≡ ρ_t mod f by Lemma 4, resampling until the primes p_t = N(π_t) are distinct. Put n = ∏ p_t. Then gcd(n, 2f) = 1, n is squarefree, and by Lemma 2 the class of (f, n, F) corresponds to S(A′) = {ε ∈ {±1}^{r+1} : A′ε = 0}.

*Step 3 (query).* By Lemma 2, β_{ε⁰} ∈ O_f; write β_{ε⁰} = x₀ + f y₀ i. Run the canonical form on z₀ = (f, n, F, x₀, y₀), obtaining (x₁, y₁), and decode ε¹ ∈ S(A′) by Lemma 2.

*Step 4 (collision).* If ε¹ ∉ {ε⁰, −ε⁰}, put δ = (ε¹ − ε⁰)/2 ∈ {0, ±1}^{r+1}. Then A′δ = 0, because 2A′δ = 0 and q is odd. Write δ = (δ′, δ_{r+1}) and output x = δ′ − δ_{r+1} ε′ ∈ {0, ±1, ±2}^r. Then

  Ax = Aδ′ − δ_{r+1} Aε′ = Aδ′ + δ_{r+1} a_{r+1} = A′δ = 0.

x ≠ 0: if δ_{r+1} = 0 then x = δ′ ≠ 0 since δ ≠ 0. If δ_{r+1} = ±1 and x = 0 then δ = ±ε⁰, so ε¹ = ε⁰ ± 2ε⁰ ∈ {3ε⁰, −ε⁰}, which is impossible. And ‖x‖₂ ≤ 2√r.

*Success probability.* Fix A′ and the primes; this fixes the class and hence Can := Can([z₀]), and so a fixed ε* ∈ S(A′), the decoding of Can. Let S⁺(A′) = {ε ∈ S(A′) : ε_{r+1} = +1}; then S(A′) = S⁺ ⊔ (−S⁺). The joint law of (A, ε′) is uniform, so the pair (A′, ε⁰) has probability 2^{−r} q^{−mr} for each A′ and each ε⁰ ∈ S⁺(A′), and 0 otherwise. Hence, given A′, ε⁰ is uniform on S⁺(A′). The primes are drawn from A′ and fresh coins only, so ε⁰ is still uniform on S⁺(A′) given A′ and the primes. Therefore

  Pr[ε* ∈ {±ε⁰}] = E[1/|S⁺(A′)|] = Σ_{A′ : S⁺(A′) ≠ ∅} 2^{−r} q^{−mr} ≤ 2^{−r} q^{−mr} · q^{m(r+1)} = q^m/2^r ≤ 2^{−λ}.

The algorithm succeeds whenever the canonical form returns Can, which has probability ≥ 2/3 on every input, and ε* ∉ {±ε⁰}. So it succeeds with probability ≥ 2/3 − 2^{−λ}, over the uniform A and all coins.

*Size.* log f = O(m log(mq)), each p_t has O(log f) bits, so n has O(r m log(mq)) bits. All steps take expected polynomial time.

*Parameters for the corollary.* With q ∈ [m², 2m²] prime and r = ⌈m log₂ q⌉ + m we have β = 2√r = O(√(m log m)), and β·√(m log m)·g(m) ≤ m² ≤ q for some unbounded g, as GPV requires. The KNOWN theorem gives SIVP_γ ∈ BPP with γ = β·Õ(√m) = Õ(m). ∎

**Remarks.**
1. The argument uses only that c is constant on classes. It therefore applies to *every* canonical map, not only to the lexicographic one. It also applies when c is given the factorisations, and a fortiori when it is not.
2. The planted representation is hidden: given (f, n, F), it is uniform among the representations in S⁺. This is what defeats the patching argument that kills naive anchors, namely that a member computable from the invariant alone can always be chosen as the canonical one.
3. The class group here is Cl(O_f) ≅ ∏ F_{ℓ_j}^×/⟨−1⟩ (Cox, Prop. 7.22 and §7), of order ∏(ℓ_j − 1)/2, which is exponential in m. The q-torsion H carries the SIS instance. The proof does not need the class group isomorphism, only Lemmas 1 and 2.

## 5. Theorem B: the unconditional prime-power version

**Signed modular subset-sum collisions.** SSC_{M,r}: given w_1, …, w_r uniform in ℤ/M, find a nonzero x ∈ {0, ±1, ±2}^r with Σ x_t w_t ≡ 0 mod M.

**Theorem B (unconditional).** Let f = 3^k, M = 3^{k−1}, λ ≥ 1 and r ≥ log₂ M + λ. If R_{3^k} (restricted to conductors 3^k) has a randomized canonical form, then SSC_{M,r} is solved in expected probabilistic polynomial time with success probability ≥ 2/3 − 2^{−λ}.

*Proof.* Identical to Theorem A with m = 1 and H = T¹ = ⟨g⟩ ≅ ℤ/M (odd order, −1 ∉ T¹, §1). Use Lemma 1′ in place of Lemma 1, Lemma 3(b) with ρ_t = (1 + 3i)^{w_t} in place of Lemma 3(a), and the unconditional case of Lemma 4. The probability bound is M/2^r ≤ 2^{−λ}. ∎

SSC at density r/log₂ M ∈ (1, C] is the collision problem for the Impagliazzo–Naor subset-sum hash family (J. Cryptology 1996), which is a standard hardness assumption. Two remarks on how hard it is believed to be:
- at density ≥ log₂ M it is easy (Flaxman–Przydatek, STACS 2005; recalled);
- at density ≤ 1 there are few collisions, and lattice reduction attacks low density.
No worst-case reduction for the one-dimensional modulus is known. This is why Theorem A uses squarefree conductors: they make the class group have rank m.

## 6. Proposition D: the easy side

**Proposition D.** There is a deterministic algorithm that, given (f, n, F) with f odd, gcd(n, f) = 1 and one representation, outputs a canonical representation in time polynomial in log n + |T_f|, where T_f = ker(N : (ℤ[i]/f)^× → (ℤ/f)^×) ⊇ κ(ℤ[i] coprime to f), with |T_f| ≤ f ∏_{ℓ | f}(1 + 1/ℓ) = O(f log log f). In particular R_f (f odd, n coprime to f) has a deterministic polynomial-time canonical form on any family with f ≤ (log n)^{O(1)}, for example any fixed f.

*Proof.* (Here κ(α) = α/conj α mod f, which lies in T_f.)
1. **Normalised primes.** For each split prime p | n, compute s with s² ≡ −1 mod p deterministically (Schoof 1985 computes square roots of a fixed integer mod p in deterministic polynomial time). Then compute π = gcd(p, s + i) in ℤ[i], normalised as π = a + bi with a odd and positive and b even and positive. This normalisation is unique for p ≡ 1 mod 4.
2. **Choice vectors.** For n = 2^{e₀} ∏ q_u^{2g_u} ∏ p_t^{e_t} (q_u ≡ 3 mod 4, p_t ≡ 1 mod 4), the ideals of norm n are (1+i)^{e₀} ∏ q_u^{g_u} ∏_t π_t^{j_t} conj π_t^{e_t − j_t} with 0 ≤ j_t ≤ e_t. (If some q_u occurs to an odd power there is no representation, and the input has one.) Their κ-values are κ₀ ∏_t κ(π_t)^{2j_t − e_t}, where κ₀ = κ(1+i)^{e₀} is fixed.
3. **Search.** By Lemma 1(b) and 1′ (in general, for odd f: α ∈ O_f ⟺ f | Im α ⟺ α ≡ conj α mod f ⟺ κ(α) = 1, so uα ∈ O_f for a unit u ⟺ κ(α) = ±1), a choice vector j gives representations iff its κ-value is ±1. Compute the reachable sets B_t ⊆ T_f of the suffix products of positions t..T by dynamic programming. Then pick the lexicographically least j greedily, keeping the target reachable. This takes O(Σ e_t · |T_f|) group operations.
4. **Output.** Let α be the product for the least j. Choose u ∈ {1, i} with κ(uα) = 1 and output ±uα = x + fyi, with the sign fixed by x > 0. If x = 0 then f²y² = n, which forces f = 1; for f = 1 normalise by x > 0, y ≥ 0 over the four unit multiples.

The output depends only on (f, n, F), so it is canonical. ∎

So the hardness in Theorems A and B needs f exponentially large in the bit length of the conductor's parameter m (respectively k), matching the NP-hardness of existence, which also needs a superpolynomial class number (R★ §2.1).

## 7. Why no NP-type collapse is claimed

1. **Ganz's padded anchors need length spread** (Hexagon 2612.00981, Thm 2.1). There the canonizer, run on a short witness record, cannot write the long anchor. R_f is polynomially balanced, so this argument does not apply.
2. **Planted anchors.** Theorems A and B plant a hidden representation and use the canonical form as a second-solution finder on a *samplable* distribution. A reduction of this shape bounds an average-case problem (collision finding on a planted distribution), not a worst-case NP problem. By the Feigenbaum–Fortnow and Bogdanov–Trevisan theorems on non-adaptive worst-case to average-case reductions, such a route cannot give NP-hardness unless the polynomial hierarchy collapses. We state this only as a heuristic barrier for this proof shape; it does not rule out other reductions.
3. **Relativization.** Fortnow–Grochow 2011, Thm 5.5(2) gives an oracle relative to which every polynomially balanced relation in Ker has a canonical form while P ≠ NP. This excludes only *generic* arguments for all balanced relations. It does not exclude a concrete reduction from SAT to the canonization of R_f, which remains OPEN.
