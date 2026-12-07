# Fine-grained fixed-shape hierarchies: which sequences of fragment degrees a computable field can have

Status: internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed. Informal mathematics. Lemmas 2.1 and 2.2 are classical finite-injury constructions, given here with proof sketches.

## 0. Setting

H10_{v,d}(K) is the set of integer systems in at most v unknowns of degree at most d solvable in the field K (no parameters). For a computable field all fragments are c.e., uniformly in (v, d), and nested: H10_{v,d} ≤_m H10_{v′,d′} for v ≤ v′, d ≤ d′ (identity on instances of the smaller shape, a fixed no-instance otherwise), and ⊕_{(v,d)} H10_{v,d}(K) ≤_m H10(K).

Input (proved in the package UniformVersusFixedShapeHilbertTenth, Theorems 3.2 and 5.2). Let P = Q^tr(√−1). For uniformly c.e. sets (A_j)_{j≥1}, a computable increasing sequence of odd primes (q_j) and a computable injection (j, x) ↦ ℓ_{j,x} into the primes with computable range, the field K = P(ℓ_{j,x}^{1/q_j} : x ∈ A_j) is a computable PAC algebraic field of characteristic 0 with
 (R1) x ∈ A_j iff x^{q_j} − ℓ_{j,x} has a root in K;
 (R2) Root_{≤B}(K) ≡_tt ⊕_{q_j ≤ B} A_j;
 (R3) ⊕_{q_j ≤ dv} A_j ≤_m H10_{v,d}(K) ≤_m Root_{≤B(v,d)}(K) for d ≥ 2, with B(v, d) computable, and H10_{1,d}(K) ≡_m Root_{≤d}(K);
 (R4) H10(K) ≡_tt ⊕_j A_j.
We may take B monotone.

## 1. The exact realisation theorem along a cofinal chain

**Theorem 1.1.** Let (a_j)_{j≥1} be Turing degrees and c a Turing degree. The following are equivalent.
(i) There are a computable field K and a computable cofinal chain of shapes s₁ < s₂ < … (componentwise non-decreasing, cofinal in N²) with deg_T H10_{s_j}(K) = a_j for all j and deg_T H10(K) = c.
(ii) There are uniformly c.e. sets B_j with deg_T B_j = a_j and B_j ≤_T B_{j+1}, and c is a c.e. degree with ⊕_j B_j ≤_T c (for some such choice of the B_j).
Moreover in (ii) ⇒ (i) the field can be taken PAC, algebraic over Q, with s_j = (n_j, n_j), and every fragment (v, d) with n_j ≤ min(v, d) ≤ max(v, d) < n_{j+1} has degree between a_j and a_{j+1}.

*Proof.* (i) ⇒ (ii). Put B_j = H10_{s_j}(K): uniformly c.e., ascending under ≤_m by nesting, and ⊕_j B_j ≤_m H10(K), which is c.e.

(ii) ⇒ (i). Let W be a c.e. set of degree c. Put A_j = B_j ⊕ C_j with C_j = {0} if j ∈ W and C_j = ∅ otherwise; (A_j) is uniformly c.e. and A_j ≡_T B_j (finite difference). Choose q₁ = 3, n_j = max(2, ⌈√q_j⌉) and q_{j+1} a prime > B(n_j, n_j). By (R3) with dv = n_j² ≥ q_j and q_{j+1} > B(n_j, n_j): ⊕_{i≤j} A_i ≤_m H10_{n_j,n_j}(K) ≤_m Root_{≤B(n_j,n_j)}(K) ≡_tt ⊕_{i≤j} A_i, and ⊕_{i≤j} A_i ≡_T B_j because B_i ≤_T B_j for i ≤ j. By (R4), H10(K) ≡_tt ⊕_j B_j ⊕ W ≡_T c. The sandwich for intermediate shapes uses monotonicity of B. ∎

So the fragment-degree sequences along a cofinal chain are exactly the ascending sequences with uniformly c.e. representatives, and the whole problem can be any c.e. degree above their uniform join. If the a_j are not eventually constant, the sequence has no least upper bound (Spector's exact pair theorem), so c is strictly above every a_j and is never a supremum.

## 2. Strictly ascending chains

**Lemma 2.1 (independent sequences; classical).** There is a uniformly c.e. sequence (D_i) such that D_i ≰_T ⊕_{k≠i} D_k for every i.

*Sketch.* Friedberg–Muchnik with requirements R_{i,e}: D_i ≠ Φ_e(⊕_{k≠i} D_k). R_{i,e} picks a fresh witness x in column i, waits for Φ_e(x) = 0 with use u, enumerates x into D_i and restrains the other columns below u. Each requirement is injured only by higher-priority enumerations into other columns, finitely often. (Soare, Recursively Enumerable Sets and Degrees, Ch. VII.)

**Lemma 2.2 (independent sequence with low join).** There is a uniformly c.e. independent sequence (D_i) whose uniform join E = ⊕_i D_i is low.

*Sketch.* Add lowness requirements N_e: if Φ_e^{E_s}(e) converges, restrain E below its use, interleaved in priority with the R_{i,e}. An R requirement acts at most once after it was last initialised, and an N requirement is injured only by higher-priority R actions, finitely often. So E′ ≤_T ∅′ by the usual guessing (Soare, Ch. VII, the low simple set and Friedberg–Muchnik arguments combined).

Strict ascent forces incompleteness of every term: if B_j <_T B_{j+1} with B_{j+1} c.e., then B_j ≢_T ∅′.

**Theorem 2.3.** (a) There is a computable PAC field K of characteristic 0 whose fragment degrees along a cofinal chain are strictly ascending, every fragment H10_{v,d}(K) is incomplete (so no fragment is Σ⁰₁-hard), and H10(K) is 1-complete.
(b) There is a computable PAC field K of characteristic 0 whose fragment degrees along a cofinal chain are strictly ascending and H10(K) has intermediate (indeed low) c.e. degree.

*Proof.* (a) Lemma 2.1, B_j = D₁ ⊕ … ⊕ D_j, strictly ascending; W = ∅′ in the proof of Theorem 1.1. Every fragment is ≤_T ⊕_{q_i ≤ B(v,d)} A_i ≡_T B_m for some m, incomplete. H10(K) is c.e., and ∅′ ≤₁ H10(K) via j ↦ "x^{q_j} = ℓ_{j,y}", where y is the element of A_j = B_j ⊕ C_j that codes 0 ∈ C_j, so it is 1-complete. (b) Lemma 2.2, W = ∅: H10(K) ≡_T ⊕_i D_i, low; strictly above every a_j by Spector. ∎

Part (a) is a computable counterpart of the pseudo-finite example with fragments at one intermediate degree and a complete whole problem: the undecidability threshold is finite, the completeness threshold is infinite, and here the field is computable and the fragments climb strictly.

## 3. Prescribed jumps: where and how sharply the degree changes

**Theorem 3.1 (one unknown).** For K as in §0, H10_{1,d}(K) ≡_T ⊕_{q_j ≤ d} A_j. So along the line v = 1 the degree is a step function of d that can change only at the primes q_j, and at a prescribed prime q_j it changes from deg(⊕_{i<j} A_i) to deg(⊕_{i≤j} A_i). Any prescribed set of jump positions among the primes and any ascending uniformly c.e. values are realised. A jump can be abrupt (from 0 directly to ∅′ at one prescribed prime: A_j = ∅′, all other A_i = ∅) or gradual (strictly ascending at every prime q_j).

*Proof.* (R3) for v = 1 and (R2). ∎

**Proposition 3.2 (two-dimensional location).** For general (v, d) the coding at q_j is visible at every shape with dv ≥ q_j and invisible at every shape with B(v, d) < q_j. Between, the location of the jump is not determined by this method.

## 4. Limits: what is not realisable

1. Non-ascending sequences (nesting).
2. Non-c.e. degrees, or sequences without uniformly c.e. representatives, for computable fields. Concretely: let (D_i) be independent as in Lemma 2.1 and g : N → N non-decreasing and unbounded with g ≰_T ∅^{(4)}. The degrees a_j = deg(D₁ ⊕ … ⊕ D_{g(j)}) are ascending c.e. degrees, but no computable field realises them along any computable chain. (Along a non-computable chain any subsequence of a realised sequence is realised, so this example is realisable along a non-computable chain; the computability of the chain is essential.) If uniformly c.e. B_j had deg B_j = a_j, then g(j) would be the unique k with B_j ≡_T D₁ ⊕ … ⊕ D_k (unique by independence), and Turing equivalence of c.e. sets is a Σ⁰₄ relation of their indices, so g ≤_T ∅^{(4)}.
3. A whole-problem degree that is not c.e., or not above the uniform join of the chain.
4. Equality of the whole problem with the supremum of a sequence that is not eventually constant (Spector).
5. Continuation past completeness: once a fragment is Σ⁰₁-hard, every larger fragment is 1-complete (c.e. and m-hard), so the sequence is constant ∅′ from there on.
6. Characteristic p algebraic fields carry no fixed-shape hierarchy at all: for every algebraic extension F_p^(N) of F_p, every fragment is decidable (a fragment only queries Div(N) below a bound depending on the shape, via Lang–Weil), whatever the degree of the whole problem.

## 5. Open

1. Jumps at composite degrees on the line v = 1. Kummer codings move information only at prime degrees. A coding by a degree-n field whose Galois closure has group S_n (n ≥ 5) is invisible to Root_{<n}: a splitting field of degree < n meets the Galois closure inside its quadratic subfield. A computable PAC construction controlling K ∩ (Galois closure) is not written out here.
2. The exact two-dimensional jump location: the largest permutation degree a shape (v, d) can see lies between dv and the Bezout-type bound.
3. Turing versus many-one: Theorem 1.1 is about Turing degrees. Along the chain the fragments are tt-equivalent to finite joins; the exact m-degrees are those of positive Boolean closures, and the m-degree version of Theorem 1.1 was not checked.
