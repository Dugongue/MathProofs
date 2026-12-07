# Part 2. The exact operation count at which roots of short integer programs become hard

**Status.** Informal proofs, checked by hand by the author only. Nothing is machine-checked. No open separation is claimed.

**Summary.**

| k | ROOT(k) | #ROOT(k) |
|---|---|---|
| ≤ 2 | FP | FP |
| 3, 4 | NP-complete under randomized reductions (unconditional) | #P-hard under randomized parsimonious reductions |
| ≥ 5 | NP-complete under deterministic reductions | #P-complete, deterministic parsimonious |

- Exact SUM(k) behaves like #ROOT(k) (§5): FP for k ≤ 2, #P-hard at 3 (randomized) and at 6 (deterministic).
- Gap-SUM(k) is in BPP for every k.
- The polynomial-time methods stop at exactly **k = 3**. The cleanest hard instance there is P(x) = N − x·⌊(N+r)/x⌋, whose roots are the divisors of N in (r, 2^n).
- Deterministic NP-hardness at k = 3, 4 is open. Our reduction needs only a deterministic construction of primes in short intervals.

## 0. Definitions

A *k-op program* is a straight-line program r_t := r_i ∘ r_j (t ≤ k), with ∘ ∈ {+, −, ×, ⌊/⌋}. Each operand is x, an integer constant, or an earlier register. Floors are taken toward −∞, and ⌊u/0⌋ := 0. The output is the last register. Constants and all intermediate values have n^{O(1)} bits.

- ROOT(k): given P and n, is there x ∈ [0, 2^n) with P(x) = 0?
- #ROOT(k): count such x.
- For 0/1-valued P: exact SUM(k) is Σ_{x<2^n} P(x). Gap-SUM(k) distinguishes all zero from at least half ones.

"Randomized reduction" means a polynomial-time many-one reduction that may fail with probability ≤ 2^{−poly}, and the failure is detected (Las Vegas). So ROOT ∈ P would give NP ⊆ ZPP. ROOT(k) ∈ NP for every k: guess x and evaluate k operations on poly-bit integers.

## 1. The polynomial-time side

**Theorem 1.**
(a) For every fixed k, ROOT and #ROOT of division-free k-op programs are in FP.
(b) Let the output of a program be u ∘ v, where each of u, v is either a polynomial in x of degree ≤ D (rational coefficients, poly bits) or ⌊f/g⌋ with f, g such polynomials. If ∘ is + or −, at most one of u, v is a floor; if ∘ is ⌊/⌋, again at most one of u, v is a floor. Then the zero set in [0, 2^n) is a union of O(D) intervals. Their endpoints are computable in time poly(bits) for fixed D.
(c) Every program with ≤ 2 operations satisfies (b) with D ≤ 2. Its zero set is a union of at most 20 intervals. Hence ROOT(2), #ROOT(2) and exact SUM(2) are in FP.

*Proof.* (a) The value is an integer polynomial of degree ≤ 2^k with poly-bit coefficients. Either it vanishes identically (2^n roots), or it has at most 2^k real roots. Isolate them to integer precision (Sturm sequences, or recursion on derivatives with binary search on monotone pieces, evaluating exactly at integers) and test the neighbouring integers.

(b) All program values are integers. For integer v and u = ⌊f/g⌋:
- if g > 0: u = v ⟺ gv ≤ f < g(v+1); u ≥ v ⟺ f ≥ gv; u < v ⟺ f < gv;
- if g < 0: the same with the inequalities reversed;
- if g = 0: u = 0.

Each case of u ∘ v = 0 becomes a Boolean combination of O(1) such conditions:
- u ± v = 0 ⟺ u = ∓v;
- u·v = 0 ⟺ u = 0 or v = 0;
- ⌊u/v⌋ = 0 ⟺ v = 0, or 0 ≤ u < v, or v < u ≤ 0.

Every atom is then a sign condition on a polynomial of degree ≤ 2D + 1. The real roots of these finitely many polynomials split [0, 2^n) into O(D) pieces on which the condition is constant. Endpoints are found as in (a), and counting is summing interval lengths. The excluded case of two floors (e.g. ⌊c/x⌋ = ⌊d/x⌋) is excluded because "⌊a⌋ = ⌊b⌋" is "no integer in (a, b]", which is no longer a sign condition.

(c) The first register t1 is one operation on x and constants. So it is a polynomial of degree ≤ 2 (x ± c, cx, x·x, x ± x), or ⌊f/g⌋ with f, g ∈ {x, constant}, or a constant. Then t2 = t1 ∘ s with s ∈ {x, constant, t1}.
- If t1 is a polynomial, t2 is a polynomial or one floor of polynomials.
- If t1 is a floor and s ∈ {x, constant}, (b) applies.
- If t1 is a floor and s = t1: t1 − t1 = 0; t1 + t1 = 0 ⟺ t1 = 0; t1·t1 = 0 ⟺ t1 = 0; ⌊t1/t1⌋ = 0 ⟺ t1 = 0.

Interval count: at most 4 polynomials of degree ≤ 2 occur (g, f − gv, g(v+1) − f, v). Together they have at most 7 real roots, which with the point x = 0 gives at most 2·9 + 2 ≤ 20 maximal integer intervals. ∎

**Cited polynomial-time classes (not redone).**
- *Linear-floor programs* (constant multipliers and divisors, s floors) are integer programming or lattice-point counting in dimension s + 1. So ROOT and #ROOT are in FP for fixed s (Lenstra 1983; Barvinok 1994; worked out in Part 3 T-C, not repeated here).
- Exact sums Σ_{x<X} ⌊(ax+b)/c⌋ have an Euclid-type reciprocity recursion with O(log) steps (Knuth, TAOCP vol. 1, §1.2.4 exercises; from memory).
- Ibarra–Leininger–Moran (TCS 19, 1982; abstract and introduction read) show NP-completeness of bounded inequivalence for chains of ×c and /2, but only with an **unbounded** number of operations. This is consistent with Lenstra at a fixed number of floors.
- *A 4-op subclass:* N − (ax+e)·⌊N'/(ax+e)⌋ asks for a divisor of N in the residue class e mod a. Lenstra (Math. Comp. 1984, "Divisors in residue classes") lists all such divisors in polynomial time when a > N^{1/3}. Coppersmith–Howgrave-Graham–Nagaraj lower this to N^{1/4}. Both from memory.

## 2. k = 3: randomized NP-completeness

**Theorem 2.** ROOT(3) is NP-complete under randomized many-one reductions, unconditionally. The reduction is parsimonious, so #ROOT(3) is #P-hard under randomized parsimonious reductions. The source is #X3C, which yields k-subset-sum instances with the cardinality fixed automatically, and whose #P-completeness is cited from memory. The hard programs are

 P(x) = N − x·⌊c/x⌋, c = N + r (3 operations),

whose roots in [0, 2^n) are exactly the divisors of N in (r, 2^n).

*Root set.* x = 0: P = N ≠ 0. For x ≥ 1, P(x) = 0 ⟺ x⌊c/x⌋ = N ⟺ c mod x = r ⟺ (x | N and x > r).

*Source.* k-Subset-Sum: w_1, …, w_M ∈ [0, W], target T, cardinality k. Is there S with |S| = k and Σ_S w = T? It is NP-complete: from Subset Sum, add M zero items and set k = M.
- Put B = (M+1)(W+1), w'_i = w_i + B and τ* = kB + T.
- Then Σ_S w' = τ* ⟺ (|S| = k and Σ_S w = T). Indeed |S| ≤ k−1 gives Σ_S w' ≤ kB − B + (k−1)W < kB, and |S| ≥ k+1 gives Σ_S w' ≥ kB + B > kB + T.
- For every other S, |Σ_S w' − τ*| ≥ 1.

*Scale.* Let Λ = 4⌈log₂(12M(W+1))⌉ + 4, n = ⌈Λ(τ* + ½)/(W+1)⌉ and δ = n/(τ* + ½). Then Λ/(W+1) ≤ δ ≤ (Λ+1)/(W+1), and **2^n = 2^{δ(τ*+½)} exactly**. Put η = δ/(8M).

*Primes.* For each i choose distinct primes p_i with |log₂ p_i − δw'_i| ≤ η. Each window [X, X·2^{2η}], with X = 2^{δw'_i − η}, has length ≥ X·δ/(12M). Also log₂ X ≥ δB − 1 ≥ Λ(M+1) − 1, and log₂(12M/δ) + 1 ≤ 0.475·log₂ X by the choice of Λ.

By Baker–Harman–Pintz (2001; cited from memory: for x ≥ x₀ the interval [x − x^{0.525}, x] contains ≫ x^{0.525}/log x primes), the window contains ≫ (window length)/log X primes, far more than M. Random sampling with AKS primality testing finds M distinct ones in expected poly time. The bit length is log₂ p_i ≤ (Λ+1)(M+2) + 1, which is polynomial. Instances with X < x₀ have bounded size and are solved by brute force. Any Hoheisel-type exponent θ < 1 works after rescaling Λ, so neither RH nor 0.525 is essential.

*Instance.* N = ∏ p_i (squarefree). Take r ∈ N with |log₂ r − δ(τ* − ½)| ≤ δ/8 (compute 2^{δ(τ*−½)} to O(μ + log M) relative bits) and c = N + r. For d = ∏_S p_i, |log₂ d − δΣ_S w'| ≤ Mη = δ/8.

*Correctness.* If d ∈ (r, 2^n), then δΣ_S w' > δ(τ* − ½) − δ/4 and δΣ_S w' < δ(τ* + ½) + δ/8. So τ* − ¾ < Σ_S w' < τ* + ⅝, hence Σ_S w' = τ*. Conversely, if Σ_S w' = τ*, then log₂ d ∈ [δτ* − δ/8, δτ* + δ/8], which lies inside (log₂ r, n).

Every divisor of N is such a d, and S ↦ ∏_S p_i is injective. So the roots of P in [0, 2^n) are in bijection with the solutions S. All registers have poly(M, log W) bits. ∎

*Prior art.* Schulz and Telha (arXiv 2007.09045, appendix read in full) prove RangeDivisor NP-complete under randomized reductions, from Partition and **assuming RH**. They credit Shor (cstheory.stackexchange q/4785, 2011, not obtained). What we add:
- no RH: we make the windows wider, of relative width ≍ 1/(M·W) instead of 2^{−b/2}, which BHP covers;
- the upper end of the range is exactly 2^n, so the problem is literally ROOT(3);
- parsimony.

The first point may already be in Shor's answer, which we have not read.

**Remark (product-free).** The program 1 + ⌊(N−1)/x⌋ − ⌊N/x⌋ + ⌊r/x⌋ has 6 operations and no product. For x ≥ 1 it equals (1 − [x | N]) + ⌊r/x⌋ ≥ 0, and it equals 1 at x = 0. So its roots are again the divisors of N in (r, 2^n). Product-free programs with computed divisors are therefore randomized NP-hard at ≤ 6 operations. Product-free programs with constant divisors are in P (Lenstra).

**Open at k = 3, 4 (deterministic).** The construction is deterministic except for finding primes in windows [X, X(1 + X^{−c})], which is open in deterministic polynomial time (Polymath4 setting; it follows from Cramér's conjecture). I found no 4-op program that encodes a quadratic congruence with a nonzero offset. In the 4-op shapes I checked, an exact divisibility condition always takes one of the forms f(x) | N (with f(x) ∈ {x, x+e, ax+e, x²}), "c mod x in an interval", or the trivial b | x², which has the root x = 0. The quadratic congruence needs x² twice with different offsets, which costs 5 operations. This is not a proof that 4 is impossible; no lower-bound argument for reductions is claimed.

## 3. k = 5: deterministic NP-completeness with a power-of-two bound

**Theorem 3.** The problem "is there x < 2^n with x² + e ≡ 0 (mod b)?", with the factorization of b given, is NP-complete under deterministic polynomial-time parsimonious reductions from Subset Sum. The program

 P(x) = (x·x + e) − b·⌊(x·x + e)/b⌋ (5 ops: ×, +, ÷, ×, −; all intermediate values ≥ 0)

has root count equal to the number of solutions S. So ROOT(5) is NP-complete and #ROOT(5) is #P-complete (#Subset-Sum #P-complete, cited from memory).

*Construction* (Manders–Adleman's, read through the secondary note ime.usp.br/~renatolg/docs/qc.pdf, which quotes their algorithm verbatim). Changes: Subset Sum as source, 4H < K, and parsimony.
- Subset Sum: w_1, …, w_m ≥ 1, target T, W = Σw_i, σ = 2T − W. Solutions S correspond bijectively to α ∈ {±1}^m with Σα_iw_i = σ (α_i = +1 ⟺ i ∈ S). If |σ| > W, output a fixed no-instance.
- Put τ_0 = 1, τ_i = 4w_i and ρ = 1 + 4σ (odd). Choose s with 2^s > 1 + 4W.
- Let q_0, …, q_m be the first m+1 odd primes. Let P_j = q_j^{e_j}, with e_j least such that P_j > (m+1)2^{s+4}, and K = ∏ P_j.
- Let θ_j = (K/P_j)·u_j with 1 ≤ u_j ≤ 2^{s+2}, u_j ≡ τ_j·(K/P_j)^{−1} (mod 2^{s+1}) and q_j ∤ u_j. If q_j | u_j, add 2^{s+1}; if the residue is 0, take u_j = 2^{s+1}.
- Then θ_j ≡ τ_j (mod 2^{s+1}), θ_j ≡ 0 (mod P_i) for i ≠ j, and q_j ∤ θ_j.
- H = Σθ_j < (m+1)2^{s+2}K/min P_j < K/4.
- b = 2^{s+2}K. Let a ∈ [0, b) with a ≡ ρ² (mod 2^{s+2}) and a ≡ H² (mod K); a is odd, so e := b − a ∈ [1, b).
- n = ⌈log₂(H+1)⌉, so H < 2^n ≤ 2H + 1 < K − H.

**Lemma 3.1.** For 0 ≤ x < K − H: x² ≡ H² (mod K) ⟺ x = Σα_jθ_j for some α ∈ {±1}^{m+1}. Then 0 ≤ x ≤ H, and α is unique.

*Proof.* (⟸) For each j, x ≡ α_jθ_j and H ≡ θ_j (mod P_j), so x² ≡ H².
(⟹) Mod P_j = q_j^{e_j} with q_j odd and θ_j a unit: (x − θ_j)(x + θ_j) ≡ 0, and q_j cannot divide both factors (it would divide 2θ_j). So x ≡ α_jθ_j (mod P_j) with α_j unique. Then x ≡ z := Σα_iθ_i (mod K) with |z| ≤ H. So x − z ∈ KZ ∩ [−H, K − 1] = {0}. ∎

**Lemma 3.2.** For odd ρ and E ≥ 3: y² ≡ ρ² (mod 2^E) ⟺ y ≡ ±ρ (mod 2^{E−1}).

*Proof.* y is odd, and z = y/ρ satisfies z² ≡ 1. In (Z/2^E)^× ≅ {±1} × ⟨5⟩, the solutions are ±1 and ±1 + 2^{E−1}. Conversely, (±ρ + 2^{E−1}t)² ≡ ρ² because 2E − 2 ≥ E. ∎

*Proof of Theorem 3.* For x ∈ [0, 2^n) ⊆ [0, K − H): P(x) = 0 ⟺ x² ≡ a (mod b) ⟺ x² ≡ H² (mod K) and x² ≡ ρ² (mod 2^{s+2}). By the two lemmas this holds ⟺ x = Σα_jθ_j ≥ 0 with Σα_jτ_j ≡ ±ρ (mod 2^{s+1}). Both sides have absolute value ≤ 1 + 4W < 2^s, so Σα_jτ_j = ±ρ, i.e. α_0 + 4Σα_iw_i = ±(1 + 4σ). Reducing mod 4: "+" forces α_0 = 1 and Σα_iw_i = σ, and "−" forces α_0 = −1 and Σα_iw_i = −σ.

The set V of valid α is closed under α ↦ −α with no fixed points. Its values Σα_jθ_j ≡ ±ρ are odd, hence nonzero, so exactly one of ±α gives x ≥ 0, and α ↦ x is injective by Lemma 3.1. Hence #roots = |V|/2 = #{S : Σ_S w = T}. All quantities have poly(m, log W) bits, and q_j ≤ O(m log m) are found by sieving. ∎

*Remark.* 4H < K guarantees that x² ≡ H² (mod K) has no solution in (H, K − H). That is the whole reason a power-of-two bound costs nothing. It resolves Part 4 §6 item 4: MPTF_2-SAT on binary input is NP-complete with no special bound. The same instance gives Manders–Adleman's αx² + βy = γ form. Fine-grained remark: n = Θ(m·(log W + log m)), so nothing finer than NP-completeness transfers. Algorithms for this modular problem are out of scope (bounded quadratic congruence, Manders–Adleman; poly-time without the bound, given the factorization of b).

## 4. Operation counts by resource

- No division: P for all k (Theorem 1a).
- Divisions by constants and no product of computed values: P for any fixed number of floors (Lenstra/Barvinok).
- One product of computed values plus one floor by a constant: NP-complete at 5 (deterministic, Theorem 3).
- One division by a computed value plus one product: NP-complete at 3 (randomized, Theorem 2).
- Computed divisors, no products: NP-hard at ≤ 6 (randomized).

So hardness appears exactly where one floor is combined with one nonlinear operation and an exact comparison. This is the "divisibility" atom f(x) | N, or g(x) ≡ 0 (mod b) with g nonlinear, that Theorem 1(b) excludes.

## 5. SUM

- Gap-SUM(k) is in BPP for every k (sample O(1) points), so it is NP-hard under deterministic reductions only if NP ⊆ BPP.
- Exact SUM(2) is in FP (Theorem 1c).
- Exact 0/1 SUM is #P-hard deterministically at 6 ops: [b | x² + e] = ⌊(x²+e)/b⌋ − ⌊(x²+e−1)/b⌋ (×, +, +, ÷, ÷, −), with the instance of Theorem 3.
- At 3 ops, [x | c] = ⌊c/x⌋ − ⌊(c−1)/x⌋ counts the divisors of c below 2^n. With the primes of Theorem 2 this count is Σ_{j<k} C(M, j) + #{|S| = k, Σ_S w ≤ T}. That is #P-hard if counting cardinality-k subsets of sum ≤ T is #P-hard (cited from memory; not checked).
- **Not settled:** deterministic Gap-SUM for 3 ≤ k ≤ 5. Derandomizing it for all k is CAPP for TC⁰ (Part 1).

## 6. Circuit classes and unconditional lower bounds

- **Level ≤ 2.** Zero sets are unions of ≤ 20 intervals. [x ≥ t] for a fixed t is a DNF with ≤ n terms, so every 2-op zero set (and every 0/1 function computed with 2 ops) is in depth-3 AC⁰ of size O(n). It is a proper subclass of AC⁰ and not a standard class.
- **Proved directly:** a set with more than 20 maximal intervals is not the zero set of any 2-op program. For example, the zero sets of x mod 2 (computed with 3 ops: x − 2⌊x/2⌋), of x mod 3, and of the Thue–Morse function all have more than 20 maximal intervals for n ≥ 6. So these need exactly 3 operations (x mod 2, x mod 3) or at least 3 (Thue–Morse).
- **Level 3.** The zero set of x − q⌊x/q⌋ (3 ops), for a constant odd prime q, restricts to MOD_q on the ≥ n/q bit positions i with 2^i ≡ 1 (mod q). So it is not in AC⁰[p] for primes p ≠ q (Smolensky 1987; a translation, nothing new). Divisor sets {x | N, x > r} are in TC⁰ (division); their position in AC⁰[p] is not determined here.
- **Level 5** contains the binary-input MPTF_2 of Part 4 (one remainder of a quadratic).
- From level 15 on, Part 4's THR∘MAJ embedding applies.
- **No transfer.** The level-2 class is not closed under AND₂ or projections. Part 1's fine transfer adds 2c_π + 1 operations, with c_π > 14. So no Williams-type lower bound follows from Theorem 1, and none is claimed.

## 7. Not proved; weakest steps; sources

Not proved:
- deterministic NP-hardness of ROOT(3) and ROOT(4);
- deterministic Gap-SUM for k ≥ 3;
- a classification of 3-op zero sets (e.g. whether Thue–Morse is one);
- any new circuit lower bound.

Weakest steps:
1. Theorem 2 depends on Baker–Harman–Pintz (cited from memory), and its x₀ may not be explicit, so the reduction exists but its small-size cut-off is not computed. Any Hoheisel-type exponent suffices.
2. The case analysis behind Theorem 1(c), and the interval count of 20, were checked by hand only.
3. The #P-hardness inputs (#Subset-Sum, #X3C, counting cardinality-k subsets of sum ≤ T) are cited from memory.
4. Manders–Adleman was read through a secondary note quoting their algorithm, not the JCSS original. Our Theorem 3 proof is self-contained in any case.

Sources:
- 2007.09045 (Schulz–Telha), appendix read in full;
- qc-usp.pdf (exposition of Manders–Adleman), algorithm and lemmas read;
- ILM80.pdf (Ibarra–Leininger–Moran), abstract and introduction read.

Not obtained: Shor's 2011 cstheory answer; the Manders–Adleman original.
