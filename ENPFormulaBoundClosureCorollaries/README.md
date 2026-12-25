# Thresholds of formulas, arithmetic formulas over Z and F_q, and unambiguous programs against the E^NP correlation bound

**Status:** written proof, not independently audited. Every result here is **conditional** on Theorem 4.3 of the JetBrains Research manuscript "Superpolynomial Lower Bounds in E^NP for Boolean Formulas and Near-Linear-Width Branching Programs" (Algorithms and Complexity Theory Lab, December 2026, [ai-complexity-notes, Paper 1](https://github.com/jet-complexity/ai-complexity-notes/tree/main/papers/01-formula-branching-program-lower-bounds)), and Theorem 6.10 of the same manuscript for Part D. That manuscript is AI-generated and, by its authors' statement, checked only by AI agents. The derivations here are complete and elementary.

## Results

Here L ∈ E^NP, D(N) ≈ (log N)·F(N)/12 with F(N) = (log log N)/(log log log N), and η(N) = 2^{-N^{1-o(1)}} are as in hypothesis (H) below.

| # | Statement (assuming (H)) |
|---|---|
| A1 | If (-1)^{L_N} = sgn(Σ_i w_i (-1)^{g_i}) everywhere, with integer weights, a nowhere-zero sum, and each g_i a formula with at most 2^{D(N)} leaves, then Σ_i \|w_i\| ≥ 1/η(N) = 2^{N^{1-o(1)}}. In particular, a majority of fewer than 2^{N^{1-o(1)}} such formulas does not compute L_N. |
| A2 | The same holds when the g_i are replaced by an integer-coefficient polynomial threshold function of degree k over formulas with at most 2^{D′} leaves each, provided k·2^{D′} ≤ 2^{D(N)}: the total coefficient weight is at least 1/η(N). |
| A3 | A threshold gate with arbitrary real weights over t formulas of at most 2^{D(N)} leaves needs t ≥ N^{1-o(1)}. |
| B | An arithmetic formula over Z (operations +, −, ×, arbitrary integer constants) with at most N^{F(N)/12} leaves agrees with L_N on at most a 1/2 + η(N)/2 fraction of {0,1}^N. The same holds over F_2. Consequently, the integer multilinear interpolant p_N of L_N, whose coefficients are computable in E^NP, has Z-formula size at least N^{F(N)/12}. |
| C | For every fixed finite field F_q there is c_q > 0 such that no F_q-arithmetic formula with at most N^{c_q F(N)} leaves computes L_N on more than a 1/2 + η(N)/2 fraction of the cube, for any 0/1 read-out of the field output. |
| D | The non-oblivious parity branching program bound of Paper 1 (width N^{1/2−ε}, length N^{2cε F(N)}) holds verbatim for unambiguous branching programs. |

## The hypothesis

corr_N(L, f) = |E_x (-1)^{L_N(x)+f(x)}| with x uniform on {0,1}^N.

**(H)** [Paper 1, Theorem 4.3 at δ = 1.] There are L ∈ E^NP, D(N) with D(N) ≥ (1 − o(1))(log N)F(N)/12, and η(N) = 2^{-N^{1-o(1)}} such that, for all large N, every binary formula (full binary basis) with at most 2^{D(N)} leaves and every binary circuit of depth at most D(N) has correlation at most η(N) with L_N.

The constant functions are formulas with one leaf, so |E(-1)^{L_N}| ≤ η(N) as well.

## Part A: thresholds of formulas

**Lemma (discriminator; Hajnal–Maass–Pudlák–Szegedy–Turán).** Suppose (-1)^{f(x)} = sgn(Σ_{i=1}^t w_i (-1)^{g_i(x)}) with integers w_i and the sum never zero. Then some i has |E[(-1)^{f+g_i}]| ≥ 1/W, where W = Σ|w_i|.

*Proof.* The sum is a nonzero integer of sign (-1)^f, so (-1)^{f(x)}·Σ_i w_i (-1)^{g_i(x)} ≥ 1 for every x. Taking expectations, Σ_i |w_i|·|E[(-1)^{f+g_i}]| ≥ 1, and the maximum of |E[(-1)^{f+g_i}]| is at least 1/W. ∎

**A1.** Apply the lemma with f = L_N. Some g_i has correlation at least 1/W, so (H) forces 1/W ≤ η(N). For MAJ of t formulas, use weight 1 on each. If t is even, add the constant formula 0 with weight 1 to break ties; this is harmless because the constant also has correlation at most η(N). ∎

**A2.** In ±1 notation, a monomial of degree j ≤ k in the g_i is (-1)^{g_{i_1} ⊕ ⋯ ⊕ g_{i_j}}. The XOR of j formulas, each with at most 2^{D′} leaves, is a formula with at most k·2^{D′} ≤ 2^{D(N)} leaves. Apply A1 to the monomials. ∎

**A3.** By Muroga's theorem (1971), every linear threshold function of t Boolean inputs has an integer realization w·u ≥ θ with |w_i|, |θ| ≤ (t+1)^{(t+1)/2}. Writing it as sgn(2w·u − 2θ + 1) in ±1 variables gives a nowhere-zero integer form. Together with the constant term, its total weight is W ≤ 2^{O(t log t)}. A1 then gives 2^{O(t log t)} ≥ 2^{N^{1-o(1)}}, so t ≥ N^{1-o(1)}. ∎

Remark. The one-sided top-OR lemma of Paper 1 (Section 6) covers OR and AND of fewer than (1 − η)/(2η) formulas. A1 extends this to majority and integer-weight threshold tops at the same scale, 2^{N^{1-o(1)}}.

## Part B: arithmetic formulas over Z and F_2

An **arithmetic formula over a ring R** is a tree whose leaves are variables x_i or constants of R, and whose internal nodes are binary + or ×; − is allowed over Z. Its leaf count is its size. Evaluate it on x ∈ {0,1}^N ⊂ R^N.

**F_2.** An F_2 formula with s leaves is literally a Boolean formula with s leaves: + is XOR, × is AND, and the constants 0, 1 are Boolean constants. On {0,1}^N it computes a Boolean function. (H) gives correlation at most η(N) whenever s ≤ 2^{D(N)}.

**Z.** Let Φ be an integer formula. Reducing every constant mod 2 and reading + and − as XOR and × as AND gives a Boolean formula Φ̄ with the same leaves. By induction on the tree, Φ̄(x) ≡ Φ(x) (mod 2) for every x ∈ {0,1}^N. Let A = {x : Φ(x) = L_N(x)}. On A, Φ(x) ∈ {0,1}, so Φ̄(x) = L_N(x). Hence Pr[Φ̄ = L_N] ≥ Pr[A], and Pr[A] ≥ 1/2 + γ gives corr(L, Φ̄) ≥ 2γ. (H) forces 2γ ≤ η(N). ∎

**Explicit polynomial.** The integer multilinear interpolant of L_N is p_N = Σ_S c_S ∏_{i∈S} x_i with c_S = Σ_{T⊆S} (−1)^{|S∖T|} L_N(1_T). Each c_S is a signed sum of 2^{|S|} ≤ 2^N values of L_N, each computable in E^NP, so the coefficient map (N, S) ↦ c_S is computable in time 2^{O(N)} with an NP oracle. Any Z-formula computing p_N as a polynomial computes L_N on the cube. Hence p_N has Z-formula size at least N^{F(N)/12}, up to the (1 − o(1)) in D(N).

Scope. This is a lower bound for formulas with integer constants. It does not cover rational constants with even denominators, or real and complex constants. The coefficients of p_N are E^NP-explicit, not #P-explicit, so p_N is not known to lie in VNP.

## Part C: arithmetic formulas over a fixed finite field F_q

Let b = ⌈log q⌉ and fix an injection enc: F_q → {0,1}^b. Let Φ be an F_q-formula with s leaves and π: F_q → {0,1} any read-out.

1. **Balancing.** By Brent's theorem (1974), restated for division-free formulas over commutative rings, Φ is equivalent as a polynomial to an F_q-formula Φ′ of depth at most c_B log s + c_B, for an absolute constant c_B.
2. **Bit simulation.** Replace each field value by its b-bit encoding. Each output bit of a field gate is a Boolean function of 2b bits, and every Boolean function of m bits has a binary circuit of depth at most 2m (multiplexer recursion). An input x_i ∈ {0,1} is encoded by literals and constants (enc(0), enc(1)). The read-out π ∘ enc^{-1} adds depth at most 2b.
3. **Depth.** The result is a binary circuit of depth at most 4b(c_B log s + c_B) + 2b computing x ↦ π(Φ(x)).

If this is at most D(N), (H) applies. That holds whenever log s ≤ D(N)/(5 c_B b) for large N, so c_q = 1/(60 c_B ⌈log q⌉) suffices, up to the (1 − o(1)) in D(N). Over q = 2 Part B gives the sharp constant 1/12 without balancing. ∎

## Part D: unambiguous branching programs

A nondeterministic branching program is **unambiguous** if every input has at most one accepting source-to-sink path. Then the number of accepting paths equals the 0/1 output, and the parity program on the same graph computes the same function. Hence the class of unambiguous programs of width W and length L is contained in the class of parity programs of width W and length L. Paper 1, Theorem 6.10 / Corollary 6.12 (parity programs of width N^{1/2−ε} and length N^{2cεF(N)}, correlation at most 2^{-N^{1−ε′}}) therefore applies verbatim to unambiguous programs. ∎

Remark. This matters because NL = UL (Hoza, ECCC TR26-323, 2026) is uniform and polynomial-width. The isolation it uses multiplies width by a polynomial factor, far above N^{1/2}. So D does not transfer Paper 1 to general nondeterministic programs beyond the width P1 already handles.

## Open questions

- Approximate (agreement 1/2 + γ) majority of formulas: the discriminator argument needs exact computation, and an approximate version with t = 2^{N^{Ω(1)}} would need a different argument.
- Rational and characteristic-0 constants in Part B. Reduction modulo a prime p fails when p divides a denominator, and the depth bound of Part C grows with log p.
- Formula size of a VNP polynomial (for example the permanent over Z) via Part B. This would need L to be replaced by a language computable from #P-explicit coefficients.

## Credits

(H) and the branching-program bound are due to the JetBrains Research Algorithms and Complexity Theory Lab manuscript cited above. The other tools are classical: the discriminator lemma (Hajnal, Maass, Pudlák, Szegedy, Turán 1993), Muroga's weight bound (1971), and Brent's balancing (1974).

Authored by AI; not verified by humans.
