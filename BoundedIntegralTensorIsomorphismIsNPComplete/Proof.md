# Bounded integral tensor isomorphism is NP-complete: proofs

Written proof, not independently audited.

## 0. Problems

Action convention: (A, B, C) ∈ GL_a(Z) × GL_b(Z) × GL_c(Z) acts on T ∈ Z^{a×b×c} by

  ((A, B, C)·T)_{i'j'l'} = Σ A_{i'i} B_{j'j} C_{l'l} T_{ijl}.

The box constrains the matrices A, B, C themselves.

- **BoxTI_Z(N)**, for a fixed integer N ≥ 1. Input: T, T' ∈ Z^{a×b×c}. Question: is there (A, B, C) ∈ GL(Z)³ with all entries in [−N, N] and (A, B, C)·T = T'?
- **BoxTI_Z.** The same, with N part of the input in binary.
- **BoxKnap(N)**, for a fixed integer N ≥ 1. Input: integers a_1, …, a_n, t. Question: is there x ∈ [−N, N]^n with Σ x_i a_i = t?

Membership in NP is immediate for all three, since unimodularity is checked by computing a determinant. For BoxTI_Z the witness entries have bit length ≤ log N + 1.

## 1. Box knapsack

**Lemma 1.** BoxKnap(N) is NP-complete for every fixed N ≥ 1, under deterministic polynomial-time Karp reductions.

*Proof.* We reduce from monotone 1-in-3 SAT, which is NP-complete (Schaefer 1978): clauses of three unnegated variables, and we ask for an assignment making exactly one variable per clause true.

1. **Items.** For each variable v_i take three items x_i, y_i, z_i.
2. **Integer linear constraints.**
   - (R1_i) x_i + y_i = N;
   - (R2_i) x_i − N z_i = 0;
   - (R3_c) Σ_{i ∈ c} x_i = N for each clause c.
3. **Forcing.** With all items in [−N, N]:
   - (R2_i) gives x_i ∈ {−N, 0, N};
   - (R1_i) gives y_i = N − x_i ∈ [−N, N], hence x_i ≥ 0;
   - so x_i ∈ {0, N}, and (R3_c) says exactly one variable per clause is set to N.

   Conversely, a 1-in-3 assignment gives x_i = N·[v_i true], z_i = [v_i true] and y_i = N − x_i, all in [−N, N].
4. **Merging the constraints into one equation.** Number the constraints r = 1, …, R, with coefficient matrix (M_{r,w}) over the items w and right-hand sides t_r. Every row has ℓ¹-norm ≤ N + 2 (the rows have norms 2, N + 1 and 3). So for any assignment in the box, each row sum S_r = Σ_w M_{r,w} w satisfies |S_r| ≤ N(N + 2), and |S_r − t_r| ≤ N(N + 3). Let B = 2N(N + 3) + 1, and put a_w = Σ_r M_{r,w} B^r and t = Σ_r t_r B^r.
5. **Equivalence.** Then Σ_w w·a_w = t iff Σ_r (S_r − t_r) B^r = 0. All digits satisfy |S_r − t_r| < B, so this holds iff every S_r = t_r: at the least r with a nonzero digit, B would have to divide that digit.

All numbers have bit length O(R log B), polynomial in the formula size. ∎

## 2. Theorem 3

**Theorem 3.** For every fixed N ≥ 1, BoxTI_Z(N) is NP-complete under deterministic polynomial-time Karp reductions, already for tensors of format 1 × 1 × c. Hence BoxTI_Z (N in the input) is NP-complete as well.

Without the box, TI over Z in format 1 × 1 × c is in P: w ∈ GL_c(Z)·(±v) iff gcd(w) = gcd(v).

*Proof.* Take an instance (a_1, …, a_n, t) of BoxKnap(N). Put

- K = N Σ|a_i| + |t| + 1 and t' = t + K;
- L = 2N + 1;
- v = (LK, La_1, …, La_n, 1) ∈ Z^{n+2};
- w = (Lt', La_1, …, La_n, 1) ∈ Z^{n+2}.

Viewed as 1 × 1 × (n+2) tensors, the action of (α, β, U) ∈ GL_1(Z)² × GL_{n+2}(Z) is v ↦ αβUv with αβ = ±1. Since −U is in the box iff U is, it suffices to show:

  there is U ∈ GL_{n+2}(Z) with entries in [−N, N] and Uv = w  ⟺  BoxKnap instance is a yes-instance.

(⇐) Let x ∈ [−N, N]^n with Σ x_i a_i = t. Take U with first row (1, x_1, …, x_n, 0) and rows e_2, …, e_{n+2} below it. Then det U = 1, all entries are in [−N, N], and the first coordinate of Uv is LK + LΣx_i a_i = L(K + t) = Lt'. The other coordinates are unchanged.

(⇒) Let U be in the box with Uv = w, and let u = (u_0, …, u_n, u_{n+1}) be its first row.

1. From u·v = Lt': L(u_0K + Σ_{i≥1} u_i a_i) + u_{n+1} = Lt'. So L | u_{n+1}, and |u_{n+1}| ≤ N < L forces u_{n+1} = 0.
2. Then (u_0 − 1)K = t − Σ_{i≥1} u_i a_i, whose absolute value is ≤ |t| + NΣ|a_i| < K. So u_0 = 1 and Σ_{i≥1} u_i a_i = t.

The unbounded statement: GL_c(Z) acts transitively on the primitive vectors of Z^c, so the orbit of v is {w : gcd(w) = gcd(v)}. ∎

**Remark.** The hardness comes from the box alone. Unimodularity of U is not used in (⇒), and in (⇐) it is free. The same instances are trivial once N ≥ L|t|: then U = I + Lt·E_{1,n+2} works.

## 3. Not TI-complete unless the hierarchy collapses

**Fact (KNOWN).** For every finite field F_q, TI over F_q (field given as part of the input or fixed) is in NP ∩ coAM. The NP part is immediate. For coAM: the verifier applies a uniformly random element of GL × GL × GL to a random one of T, T', and the prover must say which one it was. This is a private-coin constant-round protocol for non-isomorphism, which can be made public-coin by Goldwasser–Sipser. It is the same as the classical protocol for graph non-isomorphism.

**Corollary 4.** If BoxTI_Z(N) ≤ TI_{F_q} under Karp reductions, or under randomized many-one reductions with bounded error, then coNP ⊆ AM and the polynomial hierarchy collapses to its second level (Boppana–Håstad–Zachos). Conversely TI_{F_q} ≤ BoxTI_Z(N) holds trivially. So bounded integral TI is NP-complete, and it is not TI-complete unless PH = Σ₂^p.

## 4. Cross-characteristic gadgets through bounded integral systems

Question (Grochow–Qiao, F_p versus F_ℓ): is TI_{F_p} ≤ TI_{F_ℓ} for primes p ≠ ℓ? Reductions that are covariant (equivariant through a homomorphism of the acting groups) are expected to be blocked by representation-theoretic degree bounds; that claim is not used or reproved here. The seed examined here proposes a non-covariant gadget: a bounded system over Z, which "specialises to every F_p simultaneously", as an intermediate.

**Proposition 5 (the seed route is closed).** Let X be any problem that is NP-hard under Karp reductions. Examples:
- box-solvability of B-systems over Z for a fixed nonzero bilinear form B (FeasibleManinBilinearSystems);
- B-systems over F_ℓ;
- BoxTI_Z(N);
- BoxKnap(N).

If TI_{F_p} ≤ X ≤ TI_{F_ℓ}, where the second reduction is defined on all instances of X, then coNP ⊆ AM and PH = Σ₂^p. The same holds for randomized many-one reductions with bounded error.

*Proof.* X ≤ TI_{F_ℓ} ∈ NP ∩ coAM gives NP ⊆ coAM, so coNP ⊆ AM. AM is closed under these reductions. ∎

**Why the specialisation idea fails on its own.**
- A box solution over Z reduces to a solution modulo every p. The converse fails: an F_p-solution need not lift to a box solution over Z, and F_p- and F_ℓ-solvability are independent of each other.
- So a single integral system does not transport F_p-isomorphism to F_ℓ-isomorphism in either direction.
- If one restricts the intermediate to the special systems produced from TI_{F_p} instances, the integral system is only a re-encoding of the F_p instance, and all the content is in the second map.

**What remains open.** A non-covariant reduction TI_{F_p} → TI_{F_ℓ} whose intermediate is not NP-hard. Proposition 5 does not touch that case.
