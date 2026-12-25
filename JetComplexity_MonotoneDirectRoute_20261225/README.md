# NEXP versus nondeterministic branching programs: a monotone direct route

**Status:** informal and written for review. Every lower bound below is conditional on the counting theorems of an AI-generated, unverified manuscript (paper 02 below). The new ingredient, the complementary-witness lemma of Section 2, is elementary.

## Sources

- **[EFC]** is paper 02 of [jet-complexity/ai-complexity-notes](https://github.com/jet-complexity/ai-complexity-notes), Hexagon 2612.07895, *Deterministic #SAT for Boolean formulas of superpolynomial size and near-linear-width branching programs*. It is AI-generated and unverified. We use:
  - **[EFC, Cor. "Wide branching programs"](ii).** Fix ε > 0 and k. For large n, the number of inputs accepted by a layered, not necessarily oblivious, nondeterministic or parity branching program (BP) of width ≤ n^{1/2−ε} and length ≤ n^k is computed deterministically in time 2^{n − n^{1−o(1)}}. In their model each node reads its own variable, and each edge out of it is labelled by a literal or a constant of that variable.
  - **[EFC, Lemma "Balanced product tree for monoid programs"]** and **[EFC, Thm "Wide-gate counting via filtered lists"](ii)**. The proof of the corollary uses only these two results and the encoding length D of the monoid.
  - **[EFC, Thm "Generic algorithmic consequences", item 2, with its instantiation].** For fixed k, depth-d circuits with n^k wires over AND, OR, XOR, MOD_m, symmetric gates and linear thresholds with weights of n^k bits are counted in time 2^{n − n^{1−o(1)}} whenever 10kd ≤ γF(n). Here 0 < γ < 1/12 and F(n) = log log n / log log log n.
- **[JMV]** H. Jahanjou, E. Miles and E. Viola, *Local reductions*, ICALP 2015, arXiv 1311.3171v3, Theorem 1 and Section 6.
- **[IKW]** R. Impagliazzo, V. Kabanets and A. Wigderson, *In search of an easy witness*, JCSS 2002.
- **[Žák]** S. Žák, the nondeterministic time hierarchy theorem (1983).
- **[MWTA]** is [JetComplexity_MurrayWilliamsTransferAudit_20261225](../JetComplexity_MurrayWilliamsTransferAudit_20261225/README.md) in this repository. Its Theorem F proves NEXP ⊄ deterministic BPs of width n^{1−ε} and NEXP ⊄ parity BPs of width n^{1/2−ε}. Its open question 2 asks for nondeterministic BPs.
- **[TT]** is [JetComplexity_ThresholdTransfer_20261225](../JetComplexity_ThresholdTransfer_20261225/README.md) in this repository, for comparison in Section 5.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Exact statement of [JMV] Theorem 1 and its use with T = 2^N N² | quoted from the source |
| 2 | **Complementary-witness lemma.** The direct route needs only restriction, O(1)-junta substitution and monotone AND/OR, not negation, provided the class can count | proved, elementary |
| 3 | **Theorem G.** For every ε > 0, NEXP ⊄ poly-length layered **nondeterministic** BPs of width n^{1/2−ε} | conditional on [EFC]; answers [MWTA] open question 2 |
| 4 | **Theorem H.** For every fixed prime p and ε > 0, NEXP ⊄ poly-length layered F_p-weighted BPs of width n^{1/2−ε} (accept iff the path weight is nonzero) | conditional on [EFC]'s proof, applied to a monoid it does not name |
| 5 | **Theorem T.** For every nondecreasing d(n) = o(log log n / log log log n), NEXP ⊄ poly-size circuits of depth d(n) over threshold (any weights), MOD_m, symmetric and AND/OR/NOT gates | conditional on [EFC]; a corollary by the direct route |

## 1. The local reduction, as stated

**[JMV, Theorem 1] (local reductions).** Let M be an algorithm running in time T = T(n) ≥ n on inputs (x, y) with |x| = n. Given x ∈ {0,1}^n, one can output in time poly(n, log T) a circuit D : {0,1}^ℓ → {0,1}^{3v+3}. D maps an index to a clause of a 3-CNF φ in v-bit variables, with v = Θ(ℓ), such that:
1. φ is satisfiable iff there is y ∈ {0,1}^T with M(x, y) = 1;
2. for any r ≤ n, one can take ℓ = max(log T, n/r) + O(log n) + O(log log T), and then each output bit of D is a decision tree of depth O(log r) on the index bits.

So x is **hardwired** into D, which is computed from x in time poly(n, log T). The authors add that locality O(log r), rather than O(1), is needed only to index the bits of x, and that for T = 2^{Ω(n)} one takes r = n/log T, which makes D an NC⁰ map with 2^ℓ = T·log^{O(1)} T.

**Use here.** L ∈ NTIME[2^N N²] has a verifier M with T = 2^N N² ≥ 2^N. With r = 1 we get ℓ = N + O(log N), and every output bit of D_x (each variable-index bit and each sign) is a decision tree of depth O(1) in the index. In particular it depends on at most h = O(1) index bits. In [JMV]'s proof of Theorem 1 a clause index is a variable label followed by a 2-bit clause number and a 1-bit control string, so v ≤ ℓ. This is the form used in [MWTA] Section 3. [MWTA] cited only the abstract, but the full statement agrees with how it is used there: x hardwired, D_x built in poly(N) time, ℓ′ = N + O(log N).

The checking pattern itself appears in [JMV] Section 6, in its proof of Williams' ACC lower bound: guess a witness circuit C_x, connect three copies of it to the depth-O(1) decision trees, and test for a violated clause. That proof uses E^NP. The NEXP version replaces E^NP with [IKW].

## 2. The complementary-witness lemma

Let 𝒦 be a class of circuit-like devices on n inputs. We assume five properties.
- (K1) 𝒦 ⊆ P/poly, and 𝒦-devices are evaluated in polynomial time.
- (K2) 𝒦 is closed under restriction (fixing inputs).
- (K3) 𝒦 is closed under substituting, for each input, a depth-h decision tree over new variables (h = O(1)).
- (K4) 𝒦 is closed under binary AND and binary OR, and under the selection (s ∧ A) ∨ (¬s ∧ B), where s is a depth-h decision tree.
- (K5) The size and complexity parameter grow by at most a constant factor under (K2)–(K4) applied O(1) times.

Assume further that #SAT for 𝒦-devices on n variables, at the size and parameter reached after (K2)–(K5), runs in deterministic time 2^{n − ω(log n)}.

**Lemma (complementary witnesses).** Under these assumptions, NEXP ⊄ 𝒦.

*Proof.* Suppose NEXP ⊆ 𝒦. By (K1), NEXP ⊆ P/poly. [IKW] then gives NEXP = EXP, together with a constant c such that for every x ∈ L, φ_x has a satisfying assignment that is the truth table of a circuit of size N^c. Here L ∈ NTIME[2^N N²] \ NTIME[2^N] comes from [Žák], and φ_x, D_x come from Section 1.

Let A(x, j) be bit j of the truth table of the lexicographically first circuit of size N^c that satisfies φ_x, and 0 if there is none. Let Ā = 1 − A. Both are in EXP, because satisfaction of φ_x is checked clause by clause in time 2^{O(N)}. So both are in 𝒦. Fix devices P and P̄ for them at input length m = N + v ≤ 2ℓ.

The nondeterministic algorithm on x runs in three steps.
1. Guess P and P̄, and restrict both to x, giving P_x and P̄_x on v inputs.
2. Build two devices on the ℓ index bits r:
   - U(r) = P_x(r_{≤v}) ∨ P̄_x(r_{≤v}), where r_{≤v} is the first v bits of r;
   - V(r) = ⋀_{t=1}^{3} [ (pos_t(r) ∧ P̄_x(q_t(r))) ∨ (¬pos_t(r) ∧ P_x(q_t(r))) ].

   Here q_t(r) is the t-th variable index of clause r and pos_t(r) says that the t-th literal is positive. Both are depth-h decision trees in r (Section 1), so U, V ∈ 𝒦 by (K2)–(K4).
3. Count both devices, and accept iff #U = 2^ℓ and #V = 0.

*Completeness.* If x ∈ L, take the true devices. Then P_x computes a satisfying assignment a and P̄_x computes ¬a. So U ≡ 1, and V(r) = 1 exactly when every literal of clause r is false under a, which never happens.

*Soundness.* Suppose both checks pass. Since U ≡ 1, for every y at least one of P_x(y), P̄_x(y) equals 1. Define a(y) = 1 iff P̄_x(y) = 0. Fix a clause r. Since V(r) = 0, some t has a false bracket.
- If literal t is positive, then P̄_x(q_t) = 0, so a(q_t) = 1 and the literal is true.
- If literal t is negative, then P_x(q_t) = 0. By U, P̄_x(q_t) = 1, so a(q_t) = 0 and the literal is true.

So a satisfies φ_x, and x ∈ L by [JMV] (1).

*Time.* Building the devices takes poly(N). By (K5) and the hypothesis, the two counts take time 2^{ℓ − ω(log ℓ)} = 2^{N + O(log N) − ω(log N)} = o(2^N). So L ∈ NTIME[2^N], which contradicts [Žák]. ∎

**Why this matters.** [MWTA] built the violated-clause test as ¬⋁_t (W(q_t) ⊕ s_t), which needs negation of the witness device. Nondeterministic BPs are not known to be closed under negation at small width. Here the second witness P̄ supplies the negation, and the covering count #U = 2^ℓ certifies, with a counter and no complement, that P̄ is at least ¬P. Agreement P_x ∧ P̄_x = 0 is never checked and is not needed.

## 3. Theorem G: nondeterministic branching programs

**Theorem G.** Assume [EFC, Cor. "Wide branching programs"](ii). Then for every ε > 0, NEXP has no layered nondeterministic BPs of width n^{1/2−ε} and polynomial length.

*Proof.* We check (K1)–(K5) for 𝒦 = layered nondeterministic BPs of width w and length λ, in the model of [EFC].
- (K1) A nondeterministic BP of polynomial size is evaluated by reachability, so it lies in NL/poly ⊆ P/poly.
- (K2) Fixing a variable turns the edges that read it into unconditional edges or deletes them. Width and length are unchanged.
- (K3) Replace each node by its own depth-h decision tree on the new variables. At a leaf with value β, attach the node's β-edges and its unconditional edges. Width is at most 2^h·w and length at most (h+1)λ. Accepting paths correspond to accepting paths of the original on the substituted input (the splicing lemma of [BranchingProgramGenerator](../JetComplexity_BranchingProgramGenerator_20261225/README.md), Lemma 2).
- (K4) Pad both programs to equal length with width-1 identity chains.
  - AND: run them in sequence, with unconditional edges from the accepting nodes of the first to the start of the second. Width is the maximum.
  - OR: run them in parallel, with a new start layer that has unconditional edges to both start nodes. Width is the sum plus 1.
  - Selection: first a depth-h tree for s, then the two programs in parallel.
- (K5) Each of U and V uses at most three stages of these operations. So both have width ≤ 2^{O(h)}·m^{1/2−ε} + O(1) ≤ ℓ^{1/2−ε/2} for large ℓ, since m ≤ 2ℓ. Their length is poly(ℓ), with an exponent fixed by the lengths of P and P̄.

[EFC] (ii), with ε/2 in place of ε, counts both U and V in time 2^{ℓ − ℓ^{1−o(1)}}. The lemma applies. ∎

**Remarks.**
- Theorem G covers Theorem F(ii) of [MWTA], the parity case, at the same width, through a different class. Neither contains the other.
- Width n^{1/2−ε} is exactly [EFC]'s counting barrier for nondeterministic programs, which comes from the encoding length D = W². Any counter for nondeterministic width n^{1−ε} would lift Theorem G to that width by the same proof.
- Nondeterministic BPs of polynomial size compute NL/poly. Theorem G restricts the width but not the length, so its class is not known to be inside NC¹. Unconditionally, nothing of this kind is known for NEXP.

## 4. Theorem H: F_p-weighted branching programs

**Model.** Fix a prime p. An F_p-weighted layered BP has edges labelled by a literal or constant and by a weight in F_p. Its value on x is the sum, over consistent start-to-accept paths, of the product of the weights. It accepts iff the value is nonzero.

**Counting, by [EFC]'s proof.** Encode each layer as a W×W matrix over F_p. Entry (u,v) is w₀[x_i = 0] + w₁[x_i = 1] + w_*, where x_i is the variable read by u and the w are the summed edge weights. Each of its ⌈log p⌉ bits is a function of x_i alone, so it is a literal or a constant. This is a monoid program in the sense of [EFC] with encoding length D = W²⌈log p⌉. Its product is matrix multiplication and its output map tests whether the start-to-accept sum is nonzero; both are poly-size circuits.

The proof of [EFC, Cor. "Wide branching programs"](ii) uses only D ≤ n^{1−2ε}, the monoid-tree lemma and the wide-gate theorem. It therefore counts these programs, for W ≤ n^{1/2−ε} and length n^k, in time 2^{n − n^{1−o(1)}}. [EFC] states this only for p = 2. We claim no more than this re-reading.

**Theorem H.** Under [EFC] as above, for every fixed prime p and ε > 0, NEXP has no poly-length layered F_p-weighted BPs of width n^{1/2−ε}.

*Proof.* We check (K1)–(K4); (K2) and (K3) are as in Theorem G, since the splicing keeps each path's weight.
- (K1) The value is a W×W matrix product, so it is in P/poly.
- AND: [c₁ ≠ 0] ∧ [c₂ ≠ 0] = [c₁c₂ ≠ 0], and composing two programs in sequence multiplies their values.
- OR: by Fermat, [c ≠ 0] = c^{p−1} in F_p. So [c₁ ≠ 0] ∨ [c₂ ≠ 0] = [1 − (1 − c₁^{p−1})(1 − c₂^{p−1}) ≠ 0].
  - Powers come from p − 1 sequential copies.
  - Sums come from parallel copies under a new start layer.
  - Scalars come from edge weights.
  - The constant 1 is a width-1 chain.

  Width grows by a factor depending only on p, and length by a factor of O(p).
- Selection is as in Theorem G.

The widths stay ≤ ℓ^{1/2−ε/2}, and the lemma applies. ∎

For p = 2 this is Theorem F(ii) of [MWTA]. For p ≥ 3 the class contains MOD_p-counting BPs, accepting iff the number of paths is ≢ 0 mod p.

## 5. Theorem T: threshold circuits of slowly growing depth

**Theorem T.** Assume [EFC, Thm "Generic algorithmic consequences", item 2]. Let d(n) be nondecreasing with d(n) = o(F(n)). Then NEXP has no polynomial-size circuits of depth d(n) whose gates are linear thresholds with arbitrary real weights, MOD_m for fixed m, arbitrary symmetric gates, or AND/OR/NOT.

*Proof.* By Muroga's bound, a threshold gate of fan-in f has an equivalent with integer weights of O(f log f) bits. So with n^k wires, all weights have n^{k+1} bits, which is in [EFC]'s range. The class is in P/poly.

Restriction is free. Junta substitution and the AND, OR and selection steps add O(1) depth and O(ℓ) wires. Negation is free, so the route of [MWTA] Section 3 could also be used.

The devices U and V have ℓ inputs, at most ℓ^{K+1} wires and depth ≤ d(2ℓ) + O(1). Since F(2ℓ) ~ F(ℓ) and d = o(F), the condition 10(K+2)(d(2ℓ) + O(1)) ≤ γF(ℓ) holds for large ℓ. So [EFC] counts U and V in time 2^{ℓ − ℓ^{1−o(1)}}, and the lemma applies. ∎

**Comparison, stated honestly.** [EFC] itself derives only constant depth (NTIME[2^n] ⊄ TC⁰, via Williams' ACC theorem).
- [TT], Corollary 1.2, gets depth (log log N)^{1/2−o(1)} for a language in the much smaller class NTIME[2^{N^{1/log* N}}], average-case, from paper 04.
- Theorem T has larger depth, o(log log n / log log log n), but only for NEXP and in the worst case.
- Paper 01's E^NP bound (see [TT], Remark 1.4) reaches depth Θ(F) at every length, for a different class.

The three are incomparable. Theorem T is a straightforward consequence of [EFC] and the direct route, and is recorded for completeness.

## Open questions

1. Can the complementary-witness lemma be pushed to NQP, or to NE at fixed width? Obstructions 1 and 2 of [MWTA] apply unchanged.
2. Does an analogue of Theorem G hold for nondeterministic BPs of width between n^{1/2} and n^{1−ε}? This would need a counter that avoids the W² matrix encoding, which is open problem 2 of [EFC].
3. Does Theorem H extend to composite moduli m? The OR step used Fermat's little theorem, which needs a prime modulus.

## Credits

The counting theorems and the monoid-program framework are those of the AI-generated manuscript [EFC], jet-complexity/ai-complexity-notes paper 02. The local reduction, and the three-copies checking pattern, are due to Jahanjou, Miles and Viola. The algorithm-to-lower-bound method is due to Williams. The easy-witness collapse is due to Impagliazzo, Kabanets and Wigderson. The nondeterministic time hierarchy is due to Žák. Muroga's weight bound is classical. The complementary-witness lemma and Theorems G, H and T, in the form stated here, are written for this package.

Authored by AI; not verified by humans.
