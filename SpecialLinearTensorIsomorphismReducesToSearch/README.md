# Special-linear tensor isomorphism reduces to tensor isomorphism search, on every input

## Headline

Over every finite field F_q, special-linear 3-tensor isomorphism (TI_SL) reduces, by a randomised polynomial-time Turing reduction with one-sided error, to the *search* version of ordinary tensor isomorphism (TI). The reduction makes 1 + O(log q) search queries, all of the input's own format, and needs no rigidity, stabiliser generators, promise or average-case hypothesis. When q is large it needs the factorisation of the part of q − 1 that is prime to n₁n₂n₃; for q polynomially bounded, in particular every fixed field, it needs nothing. Consequences:
- Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang (arXiv 2306.03135, "Is TI_SL contained in TI?") follows from a polynomial-time search-to-decision reduction for TI.
- Within the repository's structure-query model the chain TI ≤ TI_SL ≤ SEARCH-TI is strict at both steps. So OQ 1.9 sits strictly between decision and search, and this is why every route recorded in the repository stops where it does.

Status: informal write-up for review, not independently audited. This does not settle Open Question 1.9. The central randomisation is Babai's classical random-coset trick; new are the determinant-group membership step and the sandwich, whose lower bounds rest on unaudited repository notes.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | TI_SL ≤ SEARCH-TI by a randomised polynomial-time Turing reduction with one-sided error, over every F_q, in every format n₁×n₂×n₃. It makes 1 + O(log q + s) search queries on the input's own format, and its error is ≤ e^{−s}. Unconditional for q ≤ poly(input). For general q it needs the factorisation of the (n₁n₂n₃)-coprime part of q − 1. The same algorithm computes det Aut(T) and the index [Aut T : Aut T ∩ SL] | PROVED |
| 2 | Corollaries: (a) polynomial search-to-decision for TI implies OQ 1.9 (randomised form); (b) on every class of tensors closed under GL³ on which search reduces to TI, TI_SL ≤ TI; (c) unconditionally, TI_SL ≤_R TI in time q^{O(min nᵢ)}·poly | PROVED; (c) uses the cited Grochow–Qiao search-to-decision |
| 3 | Strict sandwich in the structure-query model S. Decision answers: TI_SL needs q^{Θ(n)} queries. Search answers: O(log q) queries suffice. TI_SL answers: search needs q^{Θ(n)} queries | Upper bound PROVED (Item 1). Lower bounds CONDITIONAL on the repository's unaudited Corollaries G1 and C |
| 4 | General law: N-ORB ≤_R G-SEARCH for every efficiently samplable G with normal subgroup N, abelian quotient A = G/N, computable G → A, and efficient membership in A | PROVED (classical method; stated for completeness) |
| 5 | Lemma: (F_q^*)³ modulo the scalar determinant group Z is F_q^* extended by a finite group of order ≤ n₁n₂ whose primes divide n₁n₂n₃ | PROVED |

---

## 1. Setting

Let F = F_q, given with polynomial-time arithmetic. Fix a format (n₁, n₂, n₃) and put V = F^{n₁} ⊗ F^{n₂} ⊗ F^{n₃}. The group G = GL_{n₁}(F) × GL_{n₂}(F) × GL_{n₃}(F) acts by (g₁,g₂,g₃)·T = (g₁⊗g₂⊗g₃)T. Its normal subgroup is S = SL_{n₁} × SL_{n₂} × SL_{n₃}, and det : G → (F^*)³ is the map g ↦ (det g₁, det g₂, det g₃). Put Aut(T) = Stab_G(T) and Tr(T,T′) = {g ∈ G : gT = T′}.

- **TI**: given T, T′, decide Tr(T,T′) ≠ ∅.
- **TI_SL**: given T, T′, decide Tr(T,T′) ∩ S ≠ ∅.
- **SEARCH-TI**: given T, T′ of the same format, return some g ∈ Tr(T,T′) if one exists, and ⊥ otherwise.

The search oracle may be randomised and adaptive. Its answer to a query may depend on the query, on all earlier queries and answers, and on internal coins. It never sees the reduction's private coins.

Let N = q − 1 and Z = {(a^{n₁}, b^{n₂}, c^{n₃}) : a, b, c ∈ F^*, abc = 1}.

**Lemma 0 (charge).** If g₀ ∈ Tr(T,T′), then Tr(T,T′) = g₀·Aut(T), det Aut(T) is a subgroup of (F^*)³ containing Z, and TI_SL(T,T′) ⟺ det g₀ ∈ det Aut(T).

*Proof.* gT = T′ ⟺ g₀^{-1}g ∈ Aut(T). The element g₀h lies in S iff det h = (det g₀)^{-1}, and det Aut(T) is a group. The scalar triple (aI, bI, cI) with abc = 1 acts as multiplication by abc = 1, so it lies in Aut(T). Its determinant triple is (a^{n₁}, b^{n₂}, c^{n₃}). ∎

(This lemma is also Lemma 0 of the repository note SpecialLinearTensorIsomorphismOverInfiniteFields and Lemma 1 of NormalSubgroupOrbitLaw.)

## 2. Item 5: the determinant group modulo scalars

Let L = lcm(n₁,n₂,n₃) and ψ(x,y,z) = x^{L/n₁} y^{L/n₂} z^{L/n₃}, a homomorphism (F^*)³ → F^*. Let 𝒮 be the set of primes dividing n₁n₂n₃.

**Lemma 5.**
- (i) ψ(Z) = 1.
- (ii) ψ is surjective.
- (iii) ker ψ / Z is a finite abelian group of order ≤ n₁n₂, and every prime dividing its order lies in 𝒮.

*Proof.* Fix a generator ω of the cyclic group F^* and write elements as exponents in ℤ/N.

(i) ψ(a^{n₁}, b^{n₂}, c^{n₃}) = (abc)^L = 1.

(ii) For each prime p, some nᵢ has the maximal p-adic valuation among n₁,n₂,n₃, and then p ∤ L/nᵢ. So gcd(L/n₁, L/n₂, L/n₃) = 1, and an integer combination of the three exponents is 1. Hence ψ is surjective and |ker ψ| = N².

(iii) Z is the image of the homomorphism φ : {(s,t,u) ∈ (ℤ/N)³ : s+t+u = 0} ≅ (ℤ/N)² → (ℤ/N)³ given by (s,t,u) ↦ (n₁s, n₂t, n₃u). So |Z| = N²/|ker φ|, and therefore |ker ψ/Z| = |ker φ|. Now ker φ embeds, via (s,t,u) ↦ (s,t), into {s : n₁s = 0} × {t : n₂t = 0}. That group has order gcd(n₁,N)·gcd(n₂,N) ≤ n₁n₂, and its prime divisors divide n₁n₂. ∎

## 3. Item 1: the reduction

**Theorem 1.** Let s ≥ 1. There is a randomised algorithm with the following inputs, oracle and guarantees.

Inputs and oracle:
- input T, T′ ∈ V;
- access to a SEARCH-TI oracle on format (n₁,n₂,n₃);
- hypothesis (H): the prime factorisation of N_{𝒮′} is available, where N_{𝒮′} is the largest divisor of q − 1 coprime to n₁n₂n₃. (H) holds automatically when q ≤ poly(input size), by trial division.

Guarantees:
- It makes at most 1 + m search queries, m = max(12⌈log₂ q⌉, 16s), each a pair of tensors in V.
- It runs in time poly(n₁n₂n₃, log q, s) plus the oracle calls.
- It never accepts a NO instance of TI_SL, and it rejects a YES instance with probability ≤ e^{−s}.
- On YES instances of TI it also outputs, with the same error, generators of det Aut(T) and the order |det Aut(T)| = [Aut(T) : Aut(T) ∩ S].

The algorithm:
1. Query g₀ := SEARCH(T, T′). If the answer is ⊥, reject. Put δ₀ = det g₀.
2. For j = 1..m: sample hⱼ uniformly from G (sample each matrix uniformly from F^{nᵢ×nᵢ} until it is invertible; each attempt succeeds with probability ≥ ∏_{k≥1}(1 − 2^{−k}) > 1/4). Query rⱼ := SEARCH(T, hⱼT), which is not ⊥. Put aⱼ := hⱼ^{-1} rⱼ ∈ Aut(T) and δⱼ := det aⱼ.
3. Let D′ = ⟨Z, δ₁, …, δ_m⟩. Accept iff δ₀ ∈ D′, decided as in Lemma 4.

**Lemma 1 (uniform automorphisms from any search oracle).** a₁, …, a_m are independent and uniformly distributed on Aut(T).

*Proof.* Everything the oracle sees and returns (the queries, the answers rⱼ, its coins) depends on h₁, …, h_m only through Sⱼ = hⱼT. The hⱼ are independent and uniform on G. So conditional on all oracle-visible data, the hⱼ are independent, and hⱼ is uniform on the fibre {h : hT = Sⱼ}. Since rⱼT = Sⱼ, that fibre is rⱼ·Aut(T). Write hⱼ = rⱼvⱼ with vⱼ uniform on Aut(T), independent across j and of the oracle-visible data. Then aⱼ = hⱼ^{-1}rⱼ = vⱼ^{-1}, which is uniform. Independence and uniformity hold conditionally on every value of the oracle-visible data, hence unconditionally. ∎

**Lemma 2 (generation).** Let D be a finite group of order ≤ (q−1)³ and let x₁, …, x_m be independent uniform elements of D, with m = max(12⌈log₂ q⌉, 16s). Then Pr[⟨x₁,…,x_m⟩ ≠ D] ≤ e^{−s}.

*Proof.* Let Hₖ = ⟨x₁,…,xₖ⟩. While Hₖ ≠ D, Pr[x_{k+1} ∉ Hₖ] ≥ 1/2, and every such event at least doubles |H|. So at most ℓ = ⌊3 log₂ q⌋ such events happen before H = D. The number of "new" events stochastically dominates a Bin(m, 1/2) variable up to the moment H = D, so Pr[H_m ≠ D] ≤ Pr[Bin(m, 1/2) < ℓ]. Since ℓ ≤ m/4, Chernoff's bound gives Pr[Bin(m,1/2) ≤ m/4] ≤ e^{−m/16} ≤ e^{−s}. ∎

By Lemmas 1 and 2, with D = det Aut(T) (a homomorphic image of Aut(T), so the δⱼ are independent and uniform on D), we have D′ = D with probability ≥ 1 − e^{−s}. In every case D′ ⊆ D, because Z ⊆ D by Lemma 0.

**Lemma 4 (membership).** Given explicit δ₀, δ₁, …, δ_m ∈ (F^*)³ and hypothesis (H), one can decide δ₀ ∈ ⟨Z, δ₁,…,δ_m⟩ = D′ in randomised time poly(n₁n₂n₃, log q, m), and compute |D′|.

*Proof.* Write N = q − 1 = N_𝒮·N_{𝒮′}, where N_𝒮 is the 𝒮-part, found by trial division by the primes dividing n₁n₂n₃. By the Chinese remainder theorem, choose integers e_𝒮 ≡ 1 (mod N_𝒮), e_𝒮 ≡ 0 (mod N_{𝒮′}), and e_{𝒮′} = 1 − e_𝒮 (mod N). Then x ↦ (x^{e_𝒮}, x^{e_{𝒮′}}) is the decomposition F^* = F^*_𝒮 × F^*_{𝒮′} into 𝒮-part and 𝒮′-part. Apply it coordinatewise to (F^*)³. Every subgroup H of a finite abelian group satisfies H = H_𝒮 × H_{𝒮′}, where H_𝒮 = H^{e_𝒮} ⊆ H. Hence δ₀ ∈ D′ ⟺ (δ₀)_𝒮 ∈ D′_𝒮 and (δ₀)_{𝒮′} ∈ D′_{𝒮′}, and |D′| = |D′_𝒮|·|D′_{𝒮′}|. The two parts are generated by the corresponding parts of Z and of the δⱼ. Z is generated by the explicit elements (a^{n₁}, 1, a^{−n₃}) and (1, a^{n₂}, a^{−n₃}) with a a generator of F^*, but generators are not needed below.

*𝒮′-part.* By Lemma 5(iii), ker ψ / Z is an 𝒮-group, so (ker ψ)_{𝒮′} = Z_{𝒮′} ⊆ D′_{𝒮′}. Hence for δ in the 𝒮′-part:
- δ ∈ D′_{𝒮′} ⟺ ψ(δ) ∈ ψ(D′_{𝒮′}). For ⇐, if ψ(δ) = ψ(d), then δd^{-1} ∈ (ker ψ)_{𝒮′} ⊆ D′_{𝒮′}.
- C := ψ(D′_{𝒮′}) = ⟨ψ((δⱼ)_{𝒮′})⟩ is a subgroup of the cyclic group F^*_{𝒮′}. So C is the unique subgroup of order c := lcm_j ord ψ((δⱼ)_{𝒮′}), and y ∈ C ⟺ y^c = 1.
- With the factorisation of N_{𝒮′} from (H), each order is computed by the standard procedure of removing prime factors of N_{𝒮′} one at a time.
- Also |D′_{𝒮′}| = c·|Z_{𝒮′}|, and |Z_{𝒮′}| = N_{𝒮′}² because ker φ in the proof of Lemma 5 is an 𝒮-group.

*𝒮-part.* F^*_𝒮 is cyclic of order N_𝒮, and all prime factors of N_𝒮 are ≤ max nᵢ.
- Find a generator: take x uniform in F^*, put w = x^{e_𝒮}, and test w^{N_𝒮/p} ≠ 1 for each p ∈ 𝒮 dividing N_𝒮. This succeeds with probability ∏_{p∈𝒮}(1 − 1/p) ≥ 1/(2 log₂(2n₁n₂n₃)) per trial.
- Discrete logarithms to base w take time poly(log q, max nᵢ) by Pohlig–Hellman. So every 𝒮-part becomes an explicit vector in (ℤ/N_𝒮)³, including the two generators of Z_𝒮 computed from w.
- Membership of the vector of (δ₀)_𝒮 in the subgroup generated by the vectors of the generators, and the order of that subgroup, follow from a Hermite (or Smith) normal form of an integer matrix with columns the generator vectors and N_𝒮·e₁, N_𝒮·e₂, N_𝒮·e₃. ∎

*Proof of Theorem 1.*
- If Tr(T,T′) = ∅, the first query returns ⊥ and we reject correctly.
- Otherwise TI_SL(T,T′) ⟺ δ₀ ∈ D (Lemma 0). We accept iff δ₀ ∈ D′, and D′ ⊆ D. So acceptance is always correct.
- On a YES instance, rejection requires D′ ≠ D, which has probability ≤ e^{−s} (Lemmas 1, 2).
- On YES instances of TI, D′ = D with the same probability, so the δⱼ and Z generate det Aut(T), and Lemma 4 gives its order. That order equals [Aut T : Aut T ∩ S] because Aut T ∩ S = ker(det|_{Aut T}).
- The cost bounds are immediate. ∎

**Remarks.**
1. **Where (H) is used.** Hypothesis (H) is used only for orders in the cyclic group F^*_{𝒮′}. All structured determinant images of algebraic stabilisers are subgroups μ_c with c computable from the structure. The need for factoring comes from seeing D only through samples. Quantumly (Shor), (H) is free.
2. **Where the Kummer part sits.** The Kummer part of the charge, which every earlier repository route found hardest (it is the (ℤ/γ)² factor, γ = gcd(n, q−1), in the repository note ShrinkingTheSpecialLinearTensorIsomorphismQuestion), lives in the 𝒮-part. Here it is handled exactly and cheaply by Pohlig–Hellman. The geometric part lives in the ψ-coordinate.
3. **Witnesses.** In general the algorithm certifies only the decision. An explicit SL-transporter would need discrete logarithms in the 𝒮′-part.

## 4. Item 2: corollaries

**Corollary 2.**
- (a) If SEARCH-TI reduces to TI in polynomial time over F_q (a polynomial-time form of the search-to-decision question; compare Grochow–Qiao arXiv 1907.00309, Theorem C and Open Question 10.5, and Grochow–Qiao arXiv 2306.16317, §7.3), then TI_SL ≤ TI by a randomised polynomial-time reduction with one-sided error, under (H). In particular this holds over every fixed field. So OQ 1.9 is implied by search-to-decision for TI, on all inputs, with no rigidity hypothesis.
- (b) Let 𝒞 ⊆ V be closed under G. If search for TI on 𝒞 reduces in polynomial time to TI, then TI_SL restricted to 𝒞 reduces to TI.
- (c) TI_SL ≤_R TI in time q^{O(min nᵢ)}·poly(n₁n₂n₃, log q), with decision queries of length O(n₁+n₂+n₃).

*Proof.* (a) Compose Theorem 1 with the assumed reduction.

(b) Every query of Theorem 1 is (T, T′) or (T, hT). If T ∈ 𝒞 then every query lies in 𝒞 × 𝒞, or the first query already fails.

(c) Grochow–Qiao, arXiv 2306.16317, Section 7.3 (Lemma 7.7 and Proposition 7.8), give a search-to-decision reduction for TI on format n×m×ℓ. It runs in time 2^{n}·q^{O(n)}·poly(n,m,ℓ,log q), with decision queries of length O(n+m+ℓ), where n is the dimension of the mode that is made monomial. Any mode may be chosen after permuting modes, so choose the smallest. Compose with Theorem 1. ∎

For comparison, the repository's Corollary 2.5 of NormalSubgroupOrbitLaw individualises in all three modes, giving q^{O(n₁+n₂+n₃)}. Corollary 2(c) pays only for the smallest mode.

## 5. Item 3: the strict sandwich in model S

Model S is defined in the repository note TensorStructureQueriesSeeOnlyDeterminants, §1. The reduction knows T and accesses T′ only through questions about structures built from explicit data and copies of hT and hT′. A *decision* model-S algorithm receives yes/no answers. A *search* model-S algorithm receives transporters.

**Theorem 3.** Let n₁ = n₂ = n₃ = n ≥ 5, and consider strongly rigid T (almost all T for n ≥ 8, by Lemma R of the same note).
- (i) Any bounded-error decision model-S algorithm for TI_SL whose queries have total size ≤ 2^{n/2}/q needs ≥ q^{n−1}/(12 gcd(n, q−1)) queries. This is Corollary G1 there.
- (ii) Theorem 1 is a search model-S algorithm. It decides TI_SL with 1 + O(log q) queries on every input, not only on rigid ones. Its queries are the structures (T, T′) and (T, hT).
- (iii) Any model-S algorithm that computes a transporter, even when it also has a TI_SL oracle, needs ≥ q^{n−1}/(5 gcd(n, q−1)) queries. This is Corollary C there.

Hence, inside model S, TI <_S TI_SL <_S SEARCH-TI, with exponential gaps on both sides.

*Status.* (ii) is proved above. (i) and (iii) are cited, informal and unaudited results of the repository, so the strictness is CONDITIONAL on them.

**Interpretation (why the existing routes stop).** Every positive class for OQ 1.9 in the repository computes a transporter on its class. Examples: Jennrich decomposition for concise minimal-rank cubes, module isomorphism for two commutative modes, Kronecker forms for pencils, average-case transporter recovery. Every barrier forbids exactly the passage from decision answers to transporters (model S, covariant marks, the tower theorem). Theorem 1 shows that the transporter is all that is ever needed. Theorem 3 shows that decision answers to structure queries provably cannot supply the charge, and that charge answers provably cannot supply a transporter. So OQ 1.9 is a strictly weaker question than search-to-decision. Within structure queries it is still exponentially hard, and an answer to it must read coordinates of T′ outside model S.

## 6. Item 4: the general law

**Proposition 4.** Let G be a finite group, with uniform sampling in polynomial time, acting on a set X with computable action. Let N ⊴ G with A = G/N abelian, and let π : G → A be computable. Assume membership in subgroups of A given by generators is decidable in polynomial time. Then N-orbit equality reduces to G-SEARCH by a randomised polynomial-time reduction with one-sided error, using 1 + O(log|A| + s) search queries.

*Proof.* This is Lemma 0, Lemma 1 and Lemma 2 with det replaced by π. ∎

Instances:
- even-GI ≤ GI-search (A = ℤ/2);
- special (determinant-one) monomial code equivalence ≤ its search problem;
- SL(V)×SL(W)-isometry of alternating matrix spaces and of class-2 exponent-p groups ≤ their search problems;
- with (H) for membership, all the SL versions of the TI-complete problems in Grochow–Qiao arXiv 1907.00309.

## What is new relative to the sources

1. **Theorem 1.** The repository had "search + stabiliser generators" (NormalSubgroupOrbitLaw, mark branch, q^{n−1} queries) and "rigid search-to-decision ⇒ both leaves" (ShrinkingTheSpecialLinearTensorIsomorphismQuestion; the worst case "does not shrink to the generic core"). New here:
   - search alone suffices, on every input, with O(log q) queries of the input's format, via uniform automorphism sampling;
   - an exact membership procedure for det Aut(T) through Lemma 5, which isolates the Kummer part in the 𝒮-part.
2. **Corollary 2.** (a) and (b) are new as worst-case statements. (c) improves q^{O(n₁+n₂+n₃)} to q^{O(min nᵢ)}.
3. **Theorem 3.** The three-level comparison is new as a statement. Its lower bounds are the repository's.
4. **Proposition 4.** Classical method (Babai's random coset), packaged for abelian-quotient refinements.
5. **Lemma 5.** The explicit order bound n₁n₂ and the 𝒮-primality of ker ψ/Z are new in this form. The repository states only the cube case, as the γ² Kummer group.

## Enumeration-only data

1. **Lemma 5 check** (program `prog/chargegroup.cpp`). For all N = q−1 ≤ 40 and all 1 ≤ n₁,n₂,n₃ ≤ 6 (8640 cases), exhaustive computation in (ℤ/N)³ confirms ψ(Z) = 0, ψ onto, |ker ψ|/|Z| = |ker φ|, and that every prime factor of this index divides n₁n₂n₃. No failures.
2. **A failed route** (program `prog/quadflat.cpp`). We tested whether a *quadratic* equivariant square matrix could give a polynomial-time SL³-semi-invariant on n×n×n tensors, which would read the geometric charge directly. The map is M_T : Λ²B^* ⊗ C^* → Λ²A ⊗ C, given by β∧β′⊗γ ↦ (T(β)⌟γ) ∧ T(β′) − (T(β′)⌟γ) ∧ T(β), of size n·C(n,2) on both sides. For random T over F_{1000003} its rank is 9, 16, 25, 36, 49 for n = 3, …, 7 (size 9, 24, 50, 90, 147). So it is invertible only for n = 3, and its rank is n², a fraction 2/(n−1) of its size. This agrees with the rank obstruction in the repository note SpecialLinearTensorTransport (CubeEscape.md: equivariant bounded-degree compressions have rank fraction O(1/n) on balanced cubes). A parity count also shows why linear constructions fail. For Schur modules of bounded size, adding one box changes the dimension by a factor Θ(n^{±1}), so a degree-d construction needs d even to be square. Its weight dn^{-1}·dim U is then even when n is odd, so even a successful one would read only the square of the geometric charge when n and q are odd.

## Open questions

1. **Factoring.** Remove (H): decide δ₀ ∈ det Aut(T) from uniform samples without factoring q − 1, or show that black-box membership from samples is as hard as factoring the 𝒮′-part of q − 1.
2. **Derandomisation.** Make Theorem 1 deterministic, at least for fixed q.
3. **The real open question.** OQ 1.9 itself. By Theorem 3 any positive answer must leave model S, reading coordinates of T′ non-equivariantly. Grochow–Qiao Open Question 10.5 (search-to-decision in q^{Õ(n)} with Õ(n) blow-up), in polynomial form, would settle it by Corollary 2(a).
4. **Converse.** Does TI_SL ≤ TI imply any search-to-decision statement outside model S? In model S it does not (Corollary C).
5. **Counting.** Item 1 computes [Aut T : Aut T ∩ S] from search. Is |Aut(T)| itself in FP^{SEARCH-TI} (a Mathon analogue relative to search)? Is it in FP^{TI}?
