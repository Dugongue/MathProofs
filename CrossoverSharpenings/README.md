# Sharpenings of five crossover theorems: stable bundles, read-two canonization, prior identifiability, integral completion, and box certificates for max-cut

**Status:** written informal proofs, self-checked, not independently audited. "Entry n" or "#n" refers to a working list of thirty results in this repository; every source file is named in the text.

These are informal written proofs, self-checked, not independently audited. Each section gives the exact statement, the entries it uses, its status, the proof, what was searched to check novelty, and the weakest step. Repository files are cited as `Package/File.md`. "Read" means the cited statement and proof were read in the source.

Six results are PROVED: S1–S6. S3 cites one classical recursion-theoretic fact for its transfinite clause.

---

## S1. Sums of three cubes on a complex with Betti profile (6,4), and a strength compiler for cubic equations (#27 x #2, profile governed by #29's strength)

**Background.** Let c ≥ 2 be even. In the rank-c reduction problem (RED_c) the input is a finite simply connected complex M with a reduced stable oriented bundle η, and the question is whether η has an oriented rank-c representative. It is the bundle half of the immersion problem in `PortfolioTopTenAudit/ImmersionCutoff-repaired.md` (#27). The Euler-class universality theorem, proved from #27 §1 together with Theorem D of Hexagon 2612.00484v2 (#2), gives the following. For integral quadratic forms Q_1, …, Q_s in r unknowns there is a computable simply connected 2c-complex X(Q) with H^c = Z^r and H^{2c} = Z^s, and no other reduced cohomology, together with a homomorphism b ↦ f_b from Z^s to [X(Q), BSO]. The map f_b has an oriented rank-c representative iff the system Q_j(x) = b_j has an integral solution. Here Q_j is any integral quadratic form, that is, (1/2)x^T M x with M symmetric integral and even diagonal. The earlier encoding of sums of three cubes used (b_c, b_{2c}) = (7, 5).

**Strength.** As in `GrochowUniverseSecondRound/ExactQuinticStrength.md` (#29), the strength of a cubic form F_3 over Q is the least σ with F_3 = Σ_{i=1}^σ L_i q_i, where the L_i are linear forms and the q_i quadratic forms over Q. Call such a decomposition *integral* when all L_i and q_i have integer coefficients.

**Theorem S1.** Let c ≥ 2 be even.
(a) *Compiler.* Let F ∈ Z[x_1..x_m] have degree ≤ 3, F = F_3 + F_2 + F_1 + F_0 by homogeneous parts, and let F_3 = Σ_{i=1}^σ L_i q_i be an integral decomposition. There is a fixed simply connected 2c-complex X_F with (b_c, b_{2c}) = (1+m+σ, 2+σ), and an affine map κ ↦ b(κ) ∈ Z^{2+σ}, such that f_{b(κ)} has a rank-c representative iff F(x) = κ has an integral solution.
(b) *Three cubes at (6,4).* There is one simply connected 2c-complex X with (b_c, b_{2c}) = (6, 4) on which f_{(1,0,0,κ)} reduces to rank c iff κ is a sum of three integer cubes. An algorithm for RED_c on complexes with b_c ≤ 6 and b_{2c} ≤ 4 would therefore decide sums of three cubes, for which no algorithm is known.
(c) *Optimality inside the compiler.* For F = x^3 + y^3 + z^3 every rational decomposition has σ ≥ 2. So (6,4) is the least profile that (a) can give for this equation.

**Status.** PROVED, given the universality theorem stated above. That theorem is self-contained modulo classical facts: Bott periodicity, finiteness of π_{2c-1}BSO(c) ⊗ Q-torsion, p_{c/2} = e^2, and the cup-product formula for Whitehead-product attaching maps.

**Proof.** (a) Take unknowns (w, x_1..x_m, A_1..A_σ), so r = 1+m+σ. Take the s = 2+σ forms and right-hand sides
- Q_0 = w^2, with right side 1;
- Q_i = wA_i − q_i(x), with right side 0, for 1 ≤ i ≤ σ;
- Q_{σ+1} = Σ_i L_i(x)A_i + F_2(x) + w F_1(x), with right side κ − F_0.

Each Q_j is an integral quadratic form. Its cross terms such as wA_i, L_iA_i and wx_k have integer coefficients, and its diagonal coefficients are integers, so it equals (1/2)x^T M x with M even on the diagonal. Over Z, Q_0 = 1 forces w = ±1.
- If w = 1, then A_i = q_i(x), and the last row reads F_3(x) + F_2(x) + F_1(x) = κ − F_0, that is, F(x) = κ.
- If w = −1, then A_i = −q_i(x), and the last row reads −F_3(x) + F_2(x) − F_1(x) = κ − F_0. Since F_3(−x) = −F_3(x), F_2(−x) = F_2(x) and F_1(−x) = −F_1(x), this is F(−x) = κ.

Conversely, a solution of F(x) = κ lifts with w = 1 and A_i = q_i(x). Solvability of the system is therefore equivalent to solvability of F = κ, and the right-hand side (1, 0, …, 0, κ − F_0) is affine in κ. Apply the universality theorem.

(b) x^3 + y^3 = (x+y)(x^2 − xy + y^2) and z^3 = z·z^2 give an integral decomposition with σ = 2 and m = 3. The rows are w^2 = 1, wA − (x^2 − xy + y^2) = 0, wB − z^2 = 0 and (x+y)A + zB = κ, so the profile is (6,4).

(c) σ = 1 would mean x^3 + y^3 + z^3 = L·q over Q. Then the cubic would be reducible over C. But the Fermat cubic curve is smooth: its gradient (3x^2, 3y^2, 3z^2) vanishes only at 0. A smooth plane curve is irreducible, since two components would meet in a singular point. ∎

**Self-audit.** Take κ = 3. The row values w = 1, (x,y,z) = (1,1,1), A = 1, B = 1 give (1+1)·1 + 1·1 = 3. ✓ Take κ = 4, which is not a sum of three cubes (cubes are 0, ±1 mod 9). Mod 9 the rows force x^3 + y^3 + z^3 ≡ ±4 with w = ±1, which is impossible. ✓ The diagonal entries: −x^2 and −y^2 give M_xx = M_yy = −2, which is even, and +xy gives M_xy = 1. ✓

A trap I checked: dropping the row w^2 = 1 does not give a (6,3) encoding. With w free, the point w = κ^2, (x,y,z) = (κ, −κ, κ), A = 3, B = 1 solves the remaining rows for every κ ≠ 0.

**Why new.** I grepped this repository and unpublished notes for "three cubes" combined with "strength" or "x^2 − xy". The only hit is `ManinExtensionComplexityAndFibrewise/QuantitativeBilinear.md`, which encodes the cubes problem with bilinear maps Z^6 × Z^5 → Z^8. It has no symmetric-form profile and no strength decomposition. The previously recorded symmetric profile was (7,5).

**Weakest step.** The universality theorem itself, and in particular the step forcing an even Euler class on the bottom spheres. The new content here is purely algebraic. The decidable side (b_c ≤ 2 or b_{2c} ≤ 1) depends on #27's periodicity lemma, and nothing between that side and (6,4) is settled.

---

## S2. A canonization exponent hierarchy for read-two families (#3 x #9, with Fortnow–Grochow Theorem 5.5(2))

**Setting.** Families, labels and libraries are as in `ComplementaryDeltaMatroids/README.md` (#9). A family is a logspace transducer that lists, on input 1^N, predicates from a fixed finite Boolean library 𝓛 on scopes in [N], with every position read at most twice. Two words are equivalent iff their label vectors (the predicate outputs) are equal. A relation is *polynomially bounded* if for some polynomial p, x ∼ y implies |x| ≤ p(|y|). (Fortnow–Grochow, *Complexity classes of equivalence problems revisited*, §2.2; read in the arXiv HTML.)

Let 𝓛 be in #9's hard regime and contain a canalizing predicate, or let 𝓛 = {NAE_3}. Then there is a logspace-uniform read-two family F with the following properties (#3 x #9 read-two canonization theorem, proved with forced pins and an equality chain for NAE_3):
- a 3-CNF φ on m variables maps in logspace to a label λ(φ) of the length-n(m) tests;
- λ(φ) is realizable by a word of length n(m) iff φ is satisfiable;
- every coordinate of λ(φ) is attainable individually.

**Theorem S2.** Fix such 𝓛 and F. For every integer d ≥ 2 there is a logspace-uniform read-two family F_d over 𝓛 with the following properties.
1. F_d is polynomially bounded, and its label is a logspace complete invariant. Its shortlex canonical form is in FP^NP.
2. If F_d has a canonical form computable in deterministic time O(N^{d−1}), then P = NP. If it has one computable in expected time O(N^{d−1}) on every input (Las Vegas), then NP = ZPP. If it has one computable in worst-case time O(N^{d−1}) with success probability ≥ 2/3 (bounded error), then NP = RP.
3. Relative to the oracle B of Fortnow–Grochow Theorem 5.5(2), F_d has an FP^B canonical form while P^B ≠ NP^B.

Consequently, assuming P ≠ NP, the canonization time of F_d is not O(N^{d−1}): canonization exponents grow without bound along the sequence F_2, F_3, …. Yet no relativizing argument can show that any single F_d lacks a polynomial-time canonical form. The threshold is therefore the length spread. Polynomially bounded spread admits only exponent lower bounds, while the superpolynomial spread of the union over d gives "polynomial-time canonical form iff P = NP".

**Status.** PROVED.

**Proof.** Let r be the largest arity in 𝓛, M_n the number of tests of F at length n, and ρ(n) = n + 1 + max_{n' ≤ n} M_{n'}. Put Λ(n) = 2(2ρ(n)+1). This is even and injective in n. Put

s(n) = 2(r+1)Λ(n) + 1 (odd), and ℓ_d(n) = 2^a (2s(n)+1) with a = d⌈log_2(s(n)+2)⌉ + 1 (even).

Both s and ℓ_d are injective. Their images are disjoint, because s is odd and ℓ_d is even. Both decode in logspace. Also (s+2)^d ≤ ℓ_d(n) ≤ 2^{d+2}(s+2)^{d+1}.

F_d at length s(n) lists the tests of F at length n on the first n positions, followed by Λ(n) − M_n dummy tests on fresh positions. A dummy test is a private copy of one fixed nonconstant P ∈ 𝓛. F_d at length ℓ_d(n) lists the same predicate sequence, but every test gets its own fresh disjoint scope. Let L_0 be a constant with r(2⌊log_2 L⌋ + 1) ≤ L for all L ≥ L_0. At every other length L ≥ L_0, F_d lists μ(L) = 2⌊log_2 L⌋ + 1 private copies of P. At lengths below L_0 it lists nothing. All new positions are read once, so F_d is read-two. Its label is computed in logspace by running the transducer.

*1.* A label of even length Λ(n) occurs only at the lengths s(n) and ℓ_d(n). A label of odd length 2j+1 occurs only at lengths L with ⌊log_2 L⌋ = j. The empty label occurs only at the finitely many lengths below L_0. So equivalent words have lengths related by a fixed polynomial (ℓ_d ≤ 2^{d+2}(s+2)^{d+1}), and F_d is polynomially bounded. Shortlex is in FP^NP by length search and then prefix search, each step an NP query, as in the converse of #3 (`CanonicalFormsAndPNP/PROOF.md`).

*2.* Let c be a canonical form running in time ≤ C(N+1)^{d−1}. Then |c(w)| ≤ C(|w|+1)^{d−1}. Given φ, compute λ = λ(φ) and extend it by the outputs of one fixed attaining tuple for each dummy. Build the lexicographically least word of length ℓ_d(n) with this label, writing test by test the least tuple attaining each output. This word exists because the coordinates are individually attainable and the scopes are disjoint, and it takes time polynomial in ℓ_d(n). Run c on it and accept iff the output has length s(n).

Suppose φ is satisfiable. Then the class contains a word w of length s(n). The canonical value is c(w), whose length is at most C(s+1)^{d−1} < (s+2)^d ≤ ℓ_d once s > C. Every class member has length s or ℓ_d, so the output has length s. Suppose φ is unsatisfiable. Then every class member is long, and so is the output.

The total time is polynomial in n for fixed d. Finitely many small n are hardwired. So 3SAT ∈ P.

For a Las Vegas c, the fixed output c(w) is printed by some run halting within the expected time, so the same length bound holds. The procedure has zero error, so 3SAT ∈ ZPP. For a bounded-error c, the correct output has length at most the worst-case time. Accept only if the output is short and its first n bits realize λ, which can be checked. Then there are no false positives, and 3SAT ∈ RP.

*3.* The label map is an oracle-free polynomial-time complete invariant, and F_d is polynomially bounded. So F_d ∈ Ker(FP^B)_p, and by Fortnow–Grochow Theorem 5.5(2) (read in source: "CF(FP^B)_p = Ker(FP^B)_p" with P^B ≠ NP^B), F_d ∈ CF(FP^B)_p.

The consequences follow. Part 2 says that P ≠ NP rules out an O(N^{d−1}) canonical form. Part 2 relativizes, so relative to B the polynomial-time canonical form given by part 3 must have exponent ≥ d − 1. Any proof that F_d has no polynomial-time canonical form unless P = NP would fail relative to B, so it cannot relativize. ∎

**Self-audit.** *The empty-label trap.* If the uncoded lengths listed nothing, all of their words would form one class spanning every length. That class is not polynomially bounded, and part 3 would fail. The odd label lengths μ(L) are what prevent this. They never collide with the even Λ(n). *Tiny case.* d = 2 with φ = (x) ∧ (¬x): the long anchor's class has no short member, and the output is long. ✓ *Hypothesis use.* F needs individually attainable coordinates, which the base theorem supplies, and logspace-computable λ(φ), which is needed only for the remark on logspace invariants.

**Why new.** `CanonizationConsequences/Results.md` and `Refinements.md` treat unrestricted relations (anchor records, logspace, randomized and equal-length variants). The read-two canonization theorem states the union over d and a one-length barrier. I grepped for "exponent", "time hierarchy" and "N^{d-1}" together with "canonical form" in this repository and unpublished notes, and found no hits. No file gives polynomially bounded natural families with growing conditional canonization exponents together with the matching relativization limit.

**Weakest step.** Correctness of the base read-two family F, which this result inherits. In particular it inherits the soundness of #9's gadgets when the pins are forced rather than preferred by lexicographic order.

---

## S3. Identified priors are hyperarithmetic and cofinal in the hyperarithmetic degrees, and identification is everywhere unstable (#19 x #11)

**Setting.** K is the channel of `CountableChannelInversion/CountableChannelInversion.md` (#19, read in full), Δ is its prior simplex, and y_T is the computable output attached to a tree T. Fib(y_T) is affinely homeomorphic to P([T]). Explicitly, a measure ν corresponds to the prior with
- x_s = a2^{−|s|}ν([s]),
- slack coordinates s_s = ε_s(1_T(s) − x_s), where ε_s = 2^{−e(s)−4},
- spare mass p(∗) = 1 − Σ(x_s + s_s),

with a = 1/4. A prior is *identifiable from y* if Fib(y) has at most one point. Identifiability is Π¹₁-complete on Y, and a unique prior is Δ¹₁ in its output (#19 x #11 identifiability theorem; the second fact is re-proved in (b) below).

**Theorem S3.**
(a) *A fixed computable sequence.* There is a uniformly computable sequence (y_n) of feasible outputs such that {n : the prior of y_n is identifiable} is Π¹₁-complete. This is the one-parameter shape of #11 (one scalar, one sample), raised from Π⁰₁ to Π¹₁.
(b) *Degree spectrum.* Let 𝒟 be the set of Turing degrees of unique priors of computable identifiable outputs. Then 𝒟 consists of hyperarithmetic degrees, and 𝒟 contains the degree of every Π⁰₁-singleton of Baire space. In particular 𝒟 contains 0^{(n)} for every n, and, by a classical theorem, 𝒟 is cofinal in the hyperarithmetic degrees. Identification is thus always possible in principle from a computable output, yet the identified prior can be as complex as any hyperarithmetic real.
(c) *Instability.* Let ι be the map sending an identifiable feasible output to its unique prior. For every tree T with exactly one branch there are trees T_k with exactly one branch such that y_{T_k} → y_T in ℓ¹, while ‖ι(y_{T_k}) − ι(y_T)‖₁ ≥ 1/8 for all k. So ι is discontinuous at every such point, even though K contracts total variation by the factor δ.

**Status.** PROVED. The arithmetic clause of (b) is proved here in full. The cofinality clause beyond the arithmetic levels cites the classical fact that every hyperarithmetic real is computable from some Π⁰₁-singleton of Baire space (Kleene and Spector; see Sacks, *Higher Recursion Theory*, Ch. I–II). I cite that fact and did not re-read it.

**Proof.** (a) Let W ⊆ N be Π¹₁-complete, for example Kleene's O. By Kleene's normal form there is a computable R with n ∈ W ⇔ ∀f ∈ N^N ∃k R(n, f↾k). Let T_n = {σ : ∀k ≤ |σ| ¬R(n, σ↾k)}. This is uniformly computable and prefix-closed, and [T_n] = ∅ iff n ∈ W. Let T* = {∅} ∪ {0^j : j ≥ 1} ∪ {1⌢σ : σ ∈ T}, so [T*] = {0^∞} ∪ 1⌢[T]. By #19, Fib(y_{T_n*}) ≅ P([T_n*]), which is never empty and is a singleton iff [T_n] = ∅. So with y_n = y_{T_n*} the index set is exactly W.

(b) *Upper bound.* Let y be computable with Fib(y) = {p}. Fib(y) is a Π⁰₁ subset of the computable Polish space ℓ¹(I), because Δ and the equations Kq = y are co-c.e. closed. For a basic ball N_m,

p ∈ N_m ⇔ ∃q (q ∈ Fib(y) ∧ q ∈ N_m) ⇔ ∀q (q ∉ Fib(y) ∨ q ∈ N_m).

These are Σ¹₁ and Π¹₁ respectively. So {m : p ∈ N_m} is Δ¹₁, and a Cauchy name of p is obtained arithmetically from it. Hence p is hyperarithmetic.

*Realization.* Let {b} be a Π⁰₁-singleton of Baire space. Then {b} = [T] for a computable tree T, and y_T is computable and feasible with Fib(y_T) = {p_b}, where p_b corresponds to δ_b. From p_b compute b by positive-child search: x_s > 0 iff s ⊂ b, and positivity is semidecidable (#19, last line of the fibre proof). Conversely, b computes p_b. The coordinates x_s = a2^{−|s|}[s ⊂ b] and s_s = ε_s(1_T(s) − x_s) are computable from b. For an ℓ¹ modulus at precision η, choose L with 2a2^{−L} < η/3. The prefixes of b of length < L are finitely many and computable from b. Choose M larger than their e-indices with 2^{−M−3} < η/3. The coordinates with e-index ≥ M then have total mass < 2η/3. The spare coordinate is 1 minus a sum computable to any precision. So p_b ≡_T b.

*Arithmetic levels.* Y = X' is equivalent to ∀e∀s'∃s θ(e, s, s', X, Y), where θ is the decidable condition

(e ∉ Y ∨ Φ^X_{e,s}(e)↓) ∧ (Φ^X_{e,s'}(e)↓ → e ∈ Y).

So X_n := ⊕_{k≤n} ∅^{(k)} is the unique solution of a Π⁰₂ condition ∀u∃s θ'(u, s, X). Let g(u) be the least s with θ'(u, s, X_n). Then Z = (X_n, g) is the unique solution of

∀u [θ'(u, g(u), X) ∧ ∀s < g(u) ¬θ'(u, s, X)],

which is Π⁰₁ in Baire space. Moreover Z ≡_T X_n ≡_T ∅^{(n)}, since g is computable from X_n by search. So 0^{(n)} ∈ 𝒟.

(c) Let b be the unique branch of T. Choose integers m_k → ∞ with m_k ≠ b(0). Put

T_k = {s ∈ T : |s| ≤ k} ∪ {prefixes of (m_k)⌢0^∞}.

This is prefix-closed. Its part from T has finite height, so its only branch is (m_k)0^∞.

T_k → T pointwise:
- A node s ∈ T lies in T_k once k ≥ |s|.
- A node s ∉ T lies in T_k only if it is a prefix of (m_k)0^∞ of length ≥ 1. Its first symbol then equals m_k, which happens for finitely many k.

Each coordinate of y_T is ½q_j(1 ± δb_j(T)), where b_j(T) is a or 0 for the root and conservation tests and ε_s 1_T(s) for membership tests. So the coordinates converge, and the geometric weights q_j make the convergence hold in ℓ¹.

The prior ι(y_{T_k}) has x_{(b(0))} = 0, because its branch starts with m_k. The prior ι(y_T) has x_{(b(0))} = a/2. Their coordinates at (m_k) are a/2 and 0 respectively; when (m_k) ∈ T the slack coordinates differ there as well, but the two coordinates already give distance ≥ a = 1/4. Hence ‖ι(y_{T_k}) − ι(y_T)‖₁ ≥ a/2 + a/2 ≥ 1/8. ∎

**Self-audit.** *Is the T_k-branch really unique?* Nodes of T_k off the new branch have length ≤ k, so no other infinite path exists. ✓ *Does (c) need (m_k) ∉ T?* No. If (m_k) ∈ T, it is a node of T_k by either clause, and all claims stand. ✓ *Upper bound for computable y only.* That is all (b) asserts. ✓ *Smallest case of (c).* T = {0^j}. With m_k = k for k ≥ 1, T_k is the tree of the earlier construction, with distance a = 1/4 ≥ 1/8. ✓

**Why new.** I grepped this repository for "singleton", "hyperarithmetic" and "identif" in `CountableChannelInversion/` and `ManinLensExactBranchSpaces/`. #19 gives a Kleene-tree output with no hyperarithmetic prior, a non-identifiable phenomenon. `ExactBranchSpaces.md` (line 81) notes "a unique noncomputable trajectory" for lens families, without a degree spectrum. No file gives the hyperarithmetic upper bound together with cofinality for identified priors, or the instability of identification.

**Weakest step.** The cited cofinality theorem beyond the arithmetic levels. The rest is self-contained.

---

## S4. Integral rank-three completion: the singleton-or-infinite dichotomy, every finite count, every residue class, and the failure of finite-ring probes (#18 x #11 x #12)

**Entry used.** #18, Theorem 1 of `PortfolioCrossoverTheoremsIII/SparseRankThree.md`, read. For every finite-presentation affine family S → A^1_Z it gives, in linear time, a symmetric pattern with the following properties: 0/1 observations plus one observed parameter t at a symmetric pair of positions; blank diagonal; observed degree ≤ 7. Its scheme of rank-≤3 completions (4×4 minors) is isomorphic to S over A^1, over every commutative ring. Every completion has rank exactly 3. #11 supplies the shape: one unknown, one sample, a singleton-versus-infinite fibre dichotomy, and co-c.e.-complete identifiability. #12 supplies the progression method: periodic finite probes against completeness on every residue class.

**Device (P).** Fix a Σ⁰₁-complete set K_0 and put S' = {n : ⌊log_2(n+1)⌋ ∈ K_0}. For every q ≥ 1 and r, S' ∩ (r + qN) is Σ⁰₁-complete. The block of n with ⌊log_2(n+1)⌋ = j consists of 2^j consecutive integers. Once 2^j ≥ q, its least element ≡ r mod q is computable from j, and it lies in S' iff j ∈ K_0. Finitely many small j are sent to fixed yes- or no-instances. By the DPRM theorem, S' = {n : ∃w ∈ Z^k, P(n,w) = 0} for a fixed P ∈ Z[t, w].

**Theorem S4.**
(a) There is one fixed pattern Π, with one observed integer n, such that Π(n) always has an integral completion, computable from n. The number of integral completions is either exactly 1 or infinite, and {n : exactly one} is Π⁰₁-complete.
(b) For every m ≥ 1 there is a fixed pattern Π_m such that Π_m(n) always has at least m integral completions, and has either exactly m or infinitely many. {n : exactly m} is Π⁰₁-complete, and {n : infinitely many} is Σ⁰₁-complete.
(c) In (a) and (b), the set restricted to n ≡ r (mod q) remains Π⁰₁-complete (respectively Σ⁰₁-complete), for every q ≥ 1 and r.
(d) For every M ≥ 1, the set of completions of Π_m(n) over Z/M depends only on n mod M. Consequently, for no finite list of moduli M_1, …, M_j and no residue class r + qN is integral uniqueness (or "exactly m") on that class a function of the Z/M_i-completion data. This holds even for non-computable functions.

**Status.** PROVED (inherits #18 Theorem 1).

**Proof.** (b) contains (a) as m = 1. Over Spec Z[t] take unknowns (z, w_1..w_k, u) and equations

∏_{i=0}^{m}(z − i) = 0,  (z − m)w_l = 0 (all l),  (z − m)u = 0,  ∏_{i=0}^{m−1}(z − i)·P(t, w) = 0.

Over the domain Z at t = n:
- z ∈ {0, …, m}.
- If z = i < m, then z − m ≠ 0 forces w = 0 and u = 0, and the last equation holds. This gives exactly m points.
- If z = m, the last equation reads m!·P(n,w) = 0, that is, P(n,w) = 0, and u is free. This gives no point if P(n,·) has no integral zero, and infinitely many (one for each u ∈ Z) otherwise.

Apply #18 Theorem 1 to this family. Integral completions of Π_m(n) are the Z-points over t = n, so their number is m or ∞, according to whether n ∉ S' or n ∈ S'. The point z = 0 maps to a completion through the polynomial inverse of the isomorphism. So {n : exactly m} = N ∖ S' is Π⁰₁-complete, and its complement is Σ⁰₁-complete. Membership is direct: "at least m+1 completions" is Σ⁰₁, since one searches for distinct integer tuples with vanishing 4×4 minors.

(c) The sets of (a) and (b) are N ∖ S' and S', so (P) applies.

(d) Π_m(n) has 0/1 entries except n at two positions, so over Z/M the instance, and hence its completion set, depends only on n mod M. The data of finitely many moduli are therefore periodic with period M* = lcm(M_i). Let Q = lcm(q, M*). On a class r' + QN contained in r + qN, the probe data are constant. If uniqueness on r + qN were a function of the data, it would be constant on r' + QN, hence decidable there. But by (c), applied with modulus Q, it is Π⁰₁-complete on r' + QN. ∎

**Self-audit.** Take m = 1 and P = n − w^2. For n = 4 there are infinitely many completions (z = 1, w = ±2, u arbitrary). For n = 3 there is exactly one. ✓ The step "m! ≠ 0" uses characteristic 0. Over Z/M the counts are of a different nature, but (d) only needs periodicity. ✓ Over C the scheme has positive dimension whenever P(n,·) is nonconstant, so the singleton case is invisible over C. This is consistent with the decidability of uniqueness over C: it is a different question.

**Why new.** The integral uniqueness theorem for this pattern class (co-c.e.-completeness, decidable over C, R, Q_p and Z_p) states only uniqueness. I grepped the repository's completion files for "exactly", "infinitely many completions", "residue" and "periodic", and found nothing on completion counts. #11's singleton-or-infinite fibre shape and #12's periodic-probe method had not been applied to completion.

**Weakest step.** #18 Theorem 1 as a black box. In particular I rely on its inverse map being polynomial, which is needed only for "computable from n" in (a).

---

## S5. The box product (Schmüdgen) degree of max-cut and Laplacian Bell certificates equals the Boolean sum-of-squares degree (#22 x #30)

**Setting.** G is a connected graph on n ≥ 2 vertices with Laplacian L. On the box [−1,1]^n put g_i = 1 − x_i^2 and g_U = ∏_{i∈U} g_i. For 1 ≤ k ≤ n let T_k be the quadratic module generated by {g_U : 1 ≤ |U| ≤ k}. T_1 is the Putinar module Q_box and T_n the full product module. A certificate of degree ≤ D is an identity f = σ_∅ + Σ_U σ_U g_U with sums of squares σ_U and every displayed summand of degree ≤ D, which is the convention of `HexagonResearchExtensions/TransversalPutinar.md` and `BoxFacetRates.md` (#22, read). D^{(k)}(f) is the least such D (∞ if none).

#30 (`HexagonGeometryAndProofs/ConstantRelativeBellGap.md`, read) defines the classical degree d_Bool(γ): the least degree 2 max deg p_j of an identity γ − 4Cut(x) = Σ p_j^2 in the classical quotient R[x]/I, I = (x_i^2 − 1). It proves that this equals the degree for γ − A^T L B. Consider two box forms:
- the Laplacian form f_γ = γ − x^T L x;
- the adjacency (multilinear) form h_γ = γ − 2|E| + 2Σ_{ij∈E} x_i x_j.

Both equal γ − 4Cut on {±1}^n, and f_γ = h_γ + Σ_i deg(i) g_i.

**Lemma (multilinear square reduction).** Let ML: R[x] → R[x] reduce every exponent ≥ 2 by x_i^2 ↦ 1. ML is linear, its kernel is I, and it fixes multilinear polynomials. For multilinear q,

ML(q^2) = Σ_{U⊆[n]} g_U (∂_U q)^2,  where ∂_U = ∏_{i∈U} ∂/∂x_i,

and every summand has degree ≤ 2 deg q.

*Proof.* Induct on the number of variables, over an arbitrary commutative coefficient ring containing R. Write q = A + x_1B with A, B free of x_1. Reducing x_1 only gives A^2 + 2x_1AB + B^2 = q^2 + g_1B^2 = q^2 + g_1(∂_1 q)^2. The reduction in x_2..x_n is linear over R[x_1], so ML(q^2) = ML'(q^2) + g_1 ML'((∂_1 q)^2). Applying the induction hypothesis to q and ∂_1 q as multilinear polynomials in x_2..x_n gives the formula. ∂_U q is multilinear of degree ≤ deg q − |U| and vanishes when |U| > deg q, so each summand has degree ≤ 2|U| + 2(deg q − |U|). ∎

**Theorem S5.** For every connected G, every γ, and every k ≥ d_Bool(γ)/2:

D^{(k)}(f_γ) = D^{(k)}(h_γ) = D^{(k)}(γ − a^T L b on [−1,1]^{2n}) = d_Bool(γ).

For every k ≥ 1 all three are ≥ d_Bool(γ). Consequently #30's whole classical diagram transfers to box certificates with products of at most k = d_Bool/2 generators:
- on K_{2s+1} with s(s+1) attached triangles, the degree is exactly 2s+2 for β_C ≤ γ < β_*, 4 for β_* ≤ γ < β_Q, and 2 for γ ≥ β_Q, with none below β_C;
- on #30's second family it is Θ(|V(G)|) for β_C ≤ γ ≤ β_C + (β_Q − β_C)/288.

**Status.** PROVED.

**Proof.** *Lower bound.* g_U ∈ I for U ≠ ∅, so any certificate of degree ≤ D reduces mod I to γ − 4Cut ≡ σ_∅. Here deg σ_∅ ≤ D, and the top-degree forms of a sum of squares cannot cancel, so each square has degree ≤ D/2. This is a classical certificate of degree ≤ D. The same holds on [−1,1]^{2n}, which gives the two-family statement.

*Upper bound.* Let γ − 4Cut ≡ Σ p_j^2 mod I with 2 max deg p_j = d = d_Bool(γ). Put q_j = ML(p_j), so deg q_j ≤ d/2 and q_j ≡ p_j. Since h_γ is multilinear and h_γ ≡ Σ q_j^2,

h_γ = ML(h_γ) = Σ_j ML(q_j^2) = Σ_j Σ_{|U|≤d/2} g_U (∂_U q_j)^2.

This is a T_k-certificate of degree ≤ d for k ≥ d/2. Adding Σ deg(i) g_i, whose summands have degree 2 ≤ d, gives one for f_γ. Here d ≥ 2, because 4Cut is nonconstant on the cube when G has an edge. The two-family form γ − a^T L b is already multilinear in (a, b), so the same argument applies with #30's two-family degree, which #30 proves equal to d_Bool. Insert #30's values. ∎

**Example (K_3, γ = 8 = β_C).** Here h_8 = 2 + 2(x_1x_2 + x_2x_3 + x_1x_3). With q = (1 + x_1x_2 + x_1x_3 + x_2x_3)/√2, which is the multilinear reduction of #30's triangle certificate ((x+y)(x+z))/√2, the lemma gives the identity

h_8 = ½[(1 + x_1x_2 + x_1x_3 + x_2x_3)^2 + g_1(x_2+x_3)^2 + g_2(x_1+x_3)^2 + g_3(x_1+x_2)^2 + g_1g_2 + g_1g_3 + g_2g_3].

At x = 0 both sides equal 2. At (1, 1, −1) both sides are 0. The degree is 4 = d_Bool(8).

**Why new.** I grepped this repository for "Schmüdgen" or "preordering" together with "multilinear" or "Boolean": no hits. The known zero-margin box result for Laplacian Bell forms gives d_Bool ≤ D_box < ∞ and nothing exact. The reduction identity is elementary and may be folklore in the Lasserre-hierarchy literature. The contribution is the exact transfer of #30's degree diagram, and the level k = d/2 at which products suffice.

**Weakest step.** None of substance. The identification of #30's classical degree with SoS in the quotient R[x]/I is #30's own definition ("in the classical quotient all signs commute").

---

## S6. The diagonal decides zero-margin Putinar certificates: adjacency box forms of odd cycles and of #30's clique-plus-triangles graphs (#22 Theorem 2 x #30)

**Theorem S6.** Keep the setting of S5, and call a vertex i *neutral* at a cut x* if it has as many cut as uncut incident edges.
(a) Suppose some maximum cut x* has two adjacent neutral vertices i ~ j. Then the edge ij is uncut at x*. Moreover h_{β_C} ∉ Q_box, and there are c, ε_0 > 0 with D^{(1)}(h_{β_C+ε}) ≥ cε^{−1/4} for 0 < ε < ε_0. Meanwhile D^{(k)}(h_γ) = d_Bool(γ) < ∞ for every γ ≥ β_C and k ≥ d_Bool(γ)/2 (S5).
(b) Suppose no maximum cut has a neutral vertex. Then h_{β_C} ∈ Q_box.
(c) For every connected G, the Laplacian form satisfies f_{β_C} ∈ Q_box.
(d) The hypothesis of (a) holds for every odd cycle C_{2r+1} (r ≥ 1) and for every graph of #30's clique-plus-triangles family. So on that family the adjacency box form needs Putinar degree → ∞ as γ ↓ β_C and has none at β_C, while its product degree is exactly 2s+2 and the Laplacian box form has a finite zero-margin Putinar certificate.

So the Schmüdgen–Putinar separation phenomenon studied in #22 (product + ε needs degree Θ(ε^{−1/(2r)})) occurs at the classical optimum of #30's own Bell graphs, and only for the zero-diagonal relaxation.

**Status.** PROVED. (b) and (c) use Marshall's boundary Hessian theorem: M. Marshall, *Representations of non-negative polynomials having finitely many zeros*, Ann. Fac. Sci. Toulouse 15 (2006); *Positive Polynomials and Sums of Squares*, §9.5. I cite it and did not re-read it.

**Proof.** Write F = 2Σ_E(1 − x_ix_l). This is multilinear, h_γ = γ − F, and max_{box} F = β_C, attained at the maximum cuts.

(a) Put u_l = x*_l x_l and e = x*_i x*_j. Fix x_l = x*_l for l ∉ {i, j}. Collecting the terms of F that involve i or j,

F = const − 2A_i u_i − 2A_j u_j − 2e u_iu_j, with A_i = Σ_{l~i, l≠j} x*_i x*_l.

Neutrality of i means Σ_{l~i} x*_i x*_l = 0, that is, A_i = −e, and likewise A_j = −e. So on this 2-face

F = const + 2e u_i + 2e u_j − 2e u_iu_j = C − 2e(1 − u_i)(1 − u_j),

and C = F(x*) = β_C. Hence h_{β_C} = 2e(1 − u_i)(1 − u_j) on the face. Nonnegativity at u = 0 forces e = +1, so the edge is uncut.

Now take any Putinar certificate h_{β_C+ε} = σ_0 + Σ_l σ_l g_l of degree ≤ D, and restrict it to the face. For l ∉ {i, j}, g_l vanishes there because x_l = ±1. We obtain

2(1 − u_i)(1 − u_j) + ε = σ_0' + σ_i' g_i + σ_j' g_j

in R[x_i, x_j], of degree ≤ D. Apply #22 Theorem 2 (read) with k = 2, p = (x*_i, x*_j), local functions G_1 = 1 − x*_i x_i and G_2 = 1 − x*_j x_j, and generators h_1 = g_i, h_2 = g_j. The hypotheses hold:
- G_1 and G_2 vanish at p with independent gradients;
- h_1 = (1 + x*_i x_i)G_1 with a positive analytic factor near p and S_1 = {1} a proper subset of [2], and likewise h_2;
- h_0 = 1.

Dividing the certificate by 2, the target is G_1G_2 + ε/2, so D ≥ c(ε/2)^{−1/4}, and no certificate exists at ε = 0. Constants are absorbed into c.

(b) Q_box is Archimedean, since n − Σx_i^2 = Σ g_i. A maximizer of the multilinear F in the box with some x_l ∈ (−1, 1) has ∂_l F = 0. Moving x_l to ±1 keeps the maximum, so the set of maximizers is a union of faces through maximum-cut vertices. A positive-dimensional such face has a maximum-cut vertex with a neutral neighbour flip. Hence, under (b), the zeros of h_{β_C} in the box are the finitely many maximum cuts. At such an x*, with local parameters t_l = g_l, x_l = x*_l(1 − t_l)^{1/2}, the linear coefficient of h_{β_C} in t_l is cut_l − uncut_l. Indeed ∂F/∂x_l = −2Σ_{m~l} x_m, and dx_l/dt_l = −x*_l/2 at 0. A maximum cut has cut_l ≥ uncut_l, since flipping l cannot help, and under (b) the inequality is strict. So the boundary Hessian condition holds, and Marshall's theorem gives h_{β_C} ∈ Q_box.

(c) The same computation for f_{β_C} gives linear coefficients x*_l(Lx*)_l = 2cut_l. Strict convexity in each coordinate (L_ll = deg l ≥ 1) makes the zeros exactly the maximum cuts. At a maximum cut, cut_l ≥ deg(l)/2 > 0. Marshall applies.

(d) In C_{2r+1} a maximum cut leaves exactly one edge uncut. Its two endpoints have degree 2, with one cut and one uncut edge, so they are adjacent and neutral. In #30's family every maximum cut cuts exactly two edges of each triangle, since #30's values add and each triangle has maximum 8. The two non-root vertices b, c of a triangle are fresh. Give them equal signs opposite to the root, which is allowed because #30 notes that an optimizing triangle cut can be flipped to match its root sign. Then bc is the uncut edge, and b and c are adjacent and neutral. The remaining claims are S5 and (c). ∎

**Self-audit.** *K_3.* On the face x_3 = −1, h_8 = 2 + 2(x_1x_2 − x_1 − x_2) = 2(1 − x_1)(1 − x_2). ✓ Its Putinar degree at 8 + ε is ≥ cε^{−1/4}. Its product degree is 4, with the explicit identity in S5. At γ = 9, h_9 = (x_1 + x_2 + x_3)^2 + Σg_i, a degree-2 Putinar certificate, consistent with d_Bool(9) = 2 and with S5. ✓ *Does restriction preserve the certificate form?* Squares restrict to squares, and degrees do not increase. ✓ *Is Theorem 2 applicable when the g_i are not the generators?* Theorem 2 only asks the generators h_j to factor locally as a positive analytic function times a proper subproduct of the G_i. ✓ *Consistency with (c).* f = h + Σ deg(l) g_l, and the added generators supply exactly the linear terms that (a) shows are missing. ✓

**Why new.** No repository file under `HexagonGeometryAndProofs` or `HexagonResearchExtensions` mentions neutral vertices, adjacency box forms or Marshall's theorem. #22's lower bounds are stated for products of generators at corners. Here the product arises from a combinatorial condition at a maximum cut, on #30's own graphs.

**Weakest step.** Marshall's theorem in (b) and (c), which is cited. Part (a), the headline obstruction, uses only #22 Theorem 2 and a restriction. The case of neutral vertices with no adjacent neutral pair is left open: the zeros are infinite, so Marshall does not apply, and the face restriction does not give a product.

---

## Open edges recorded with these results
- S1: is RED_c decidable at b_c = 3? Two integral quadrics in three unknowns cut out curves of genus ≤ 1 with effectively computable integral points, but the component bookkeeping and #27's periodicity lemma are needed. The profiles between b_c ≤ 2 and (6,4) are open.
- S2: a nonuniform version for the one-length hard families, where polynomial-size canonization would hold iff NP ⊆ P/poly. The tournament argument needs paired records, which read-two libraries do not obviously provide.
- S3: is there a canonical form s for output-equivalence with s(p) hyperarithmetic in p? A no-answer would follow from a hyperarithmetic minimal pair among the branches of a computable tree with no hyperarithmetic branch.
- S6: neutral vertices without an adjacent neutral pair; and a polynomial upper bound for the Laplacian D_box(β_C) in terms of d_Bool.
