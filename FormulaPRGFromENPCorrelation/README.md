# A pseudorandom generator for Boolean formulas from the E^NP correlation bound

**Status:** written proof, not independently audited. Every result here is **conditional** on Theorem 4.3 of the JetBrains Research manuscript "Superpolynomial Lower Bounds in E^NP for Boolean Formulas and Near-Linear-Width Branching Programs" (Algorithms and Complexity Theory Lab, December 2026, [ai-complexity-notes, Paper 1](https://github.com/jet-complexity/ai-complexity-notes/tree/main/papers/01-formula-branching-program-lower-bounds)). That manuscript is AI-generated and, by its authors' statement, checked only by AI agents. The derivation below from that theorem is elementary and complete.

## Results

| # | Statement (assuming hypothesis (H) below) |
|---|---|
| Theorem 1 | For every n and s ≥ n there is a generator G: {0,1}^d → {0,1}^n with seed length d = (sn)^{o(1)} that fools every full-binary-basis formula with at most s leaves on n inputs to error (sn)^{-ω(1)}. Each output bit is computable in deterministic time 2^{(sn)^{o(1)}} with an NP oracle. |
| Corollary 2 | CAPP for formulas: given a formula Φ with s leaves, a deterministic algorithm with an NP oracle outputs Pr[Φ = 1] within ±s^{-ω(1)} in time 2^{s^{o(1)}}. |
| Corollary 3 | The same generator fools binary circuits of depth c·log n, for every fixed c, at the same seed length. |

## The hypothesis

Write F(N) = (log log N)/(log log log N) and corr_N(L, f) = |E_x (-1)^{L_N(x)+f(x)}| for x uniform on {0,1}^N.

**(H)** [Paper 1, Theorem 4.3 at δ = 1.] There are a language L ∈ E^NP, a function D(N) with D(N)/log N → ∞ and D(N) ≤ (log N)^2 for large N, and η(N) = 2^{-N^{1-o(1)}}, such that for all sufficiently large N every binary formula with at most 2^{D(N)} leaves (and every binary circuit of depth at most D(N)) satisfies corr_N(L, f) ≤ η(N).

(The theorem gives D(N) = d_N ≈ (log N)F(N)/12 and η(N) = 2^{-N/2^{(log N)^{1-1/P}}} with P = ⌈log log log N⌉.)

The fact that (H) holds at **every** large length N, not only infinitely often, is what makes a generator possible. The oracle-free companion results (Papers 2 and 4 of the same repository) are infinitely-often and do not give one.

## Ingredients

**Formula size of small functions.** Every Boolean function on a variables has a binary formula with at most 3·2^a leaves. Proof: f = (x_1 ∧ f_1) ∨ (¬x_1 ∧ f_0), so L(a) ≤ 2L(a−1) + 2 with L(0) = 1, giving L(a) = 3·2^a − 2.

**Polynomial design.** Let q be the least power of two with q ≥ N, fix A ⊆ F_q with |A| = N, and let U = A × F_q, so |U| = Nq < 2N². For a polynomial p ∈ F_q[t] of degree at most a, let S_p = {(α, p(α)) : α ∈ A}. Then |S_p| = N. Distinct p, p′ of degree at most a agree on at most a points, so |S_p ∩ S_{p′}| ≤ a. There are q^{a+1} ≥ N^{a+1} such sets.

**Generator.** Given n, order the polynomials of degree ≤ a lexicographically as p_1, p_2, …, take a = ⌈log n / log N⌉ so that N^{a+1} ≥ n, and set

G(z)_i = L_N(z|_{S_{p_i}}),  z ∈ {0,1}^U, i = 1, …, n,

where z|_S lists the bits of z on S in the order of the first coordinate α ∈ A.

## Proof of Theorem 1

Let Φ be a formula with at most s leaves on n inputs and suppose |Pr_z[Φ(G(z)) = 1] − Pr_y[Φ(y) = 1]| > ε.

*Hybrid step.* Let H_i be the distribution whose first i bits are G(z)_1, …, G(z)_i and whose remaining bits are uniform. Then H_0 is uniform and H_n = G(U). Some i has |Pr[Φ(H_i) = 1] − Pr[Φ(H_{i−1}) = 1]| > ε/n. The standard Yao argument gives a bit b and the predictor P(z) = Φ(G(z)_1, …, G(z)_{i−1}, b, r_{i+1}, …, r_n) ⊕ b ⊕ c, with uniform r and a fixed c ∈ {0,1}, such that Pr_{z,r,b}[P = G(z)_i] > 1/2 + ε/n.

*Fixing.* Write z = (x, w), with x the bits on S_{p_i} and w the rest. Averaging fixes w, r and b while keeping the advantage. Then G(z)_i = L_N(x). For j < i, G(z)_j depends on x only through the at most a bits on S_{p_j} ∩ S_{p_i}, so it is a function of at most a bits of x and has a formula with at most 3·2^a leaves.

*Size.* Substituting these formulas for the leaves of Φ gives a binary formula P′(x) with at most 3s·2^a leaves. The final XOR with the constant b ⊕ c is absorbed into the top gate. P′ satisfies Pr_x[P′(x) = L_N(x)] > 1/2 + ε/n, that is, corr_N(L, P′) > 2ε/n.

*Choice of N.* Let N be the least integer at least the threshold of (H) with 2^{D(N)} ≥ 6sn. Since 2^a ≤ 2n^{1/log N} ≤ 2n, we have 3s·2^a ≤ 6sn ≤ 2^{D(N)}, so (H) applies to P′ and gives 2ε/n < η(N). Hence ε < nη(N)/2.

*Parameters.* Write K = sn.
- **Seed.** D(N)/log N → ∞, so for every c we eventually have D(N) ≥ c log N, and minimality gives N ≤ (6K)^{1/c} + 1. Hence N = K^{o(1)} and d = |U| < 2N² = K^{o(1)}.
- **Error.** D(N) ≤ (log N)² and 2^{D(N)} ≥ 6K give log N ≥ (log 6K)^{1/2}, so N ≥ 2^{(log K)^{1/2}}. Then ε < nη(N)/2 ≤ K·2^{-N^{1-o(1)}} ≤ 2^{-2^{(1/2 - o(1))(log K)^{1/2}}} = K^{-ω(1)}.
- **Time.** Output bit i needs O(N log² q) operations to list S_{p_i} and one evaluation of L_N, which takes time 2^{O(N)} = 2^{K^{o(1)}} with an NP oracle. ∎

## Proof of Corollaries 2 and 3

**Corollary 2.** Variables absent from Φ can be dropped, so n ≤ s and K ≤ s². Enumerate all 2^d = 2^{s^{o(1)}} seeds, evaluate Φ(G(z)) for each, and output the average. Each evaluation costs n·2^{s^{o(1)}} + poly(s). By Theorem 1 the average is within s^{-ω(1)} of Pr[Φ = 1]. ∎

**Corollary 3.** A binary circuit of depth Δ unfolds into a formula with at most 2^Δ leaves. Take s = n^c. ∎

## Comparison and remarks

- Unconditional generators for formulas need seed polynomial in s, such as s^{1/3+o(1)} for De Morgan formulas (Impagliazzo–Meka–Zuckerman 2012). Under (H) the seed drops to s^{o(1)}. The price is an NP oracle in the generator, inherited from E^NP.
- Paper 2 of the same repository claims exact deterministic #SAT for poly-size formulas in time 2^{n − n^{1−o(1)}} without an oracle. Corollary 2 is approximate and uses an oracle, but its running time is 2^{s^{o(1)}}. The two are complementary: exact and oracle-free, or approximate and subexponential with an NP oracle.
- The argument uses only closure of formulas under substituting small formulas at the leaves and under XOR with a constant. Any class in (H) with these closure properties gets a generator in the same way.
- Correlation 2^{-N^{1-o(1)}} is far more than the NW argument needs. The bottleneck is the size budget 2^{D(N)}, which is only barely superpolynomial in N. That is why the seed is K^{o(1)} rather than polylogarithmic.

## Open questions

- Remove the NP oracle from the generator. An all-lengths average-case version of Paper 4 (NSUBEXP ⊄ NC¹) would give a nondeterministic, subexponential-time analogue.
- Generators for the near-linear-width branching programs of Paper 1, Theorem 1.2. Substituting a-bit functions into a branching program multiplies the width by 2^a, which needs a more careful design.

## Credits

The hypothesis (H) is Theorem 4.3 of the JetBrains Research Algorithms and Complexity Theory Lab manuscript cited above. The generator is the Nisan–Wigderson construction (1994) with the Reed–Solomon design.

Authored by AI; not verified by humans.
