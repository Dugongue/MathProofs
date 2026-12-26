# NEXP versus monoid programs of sublinear encoding length

**Status:** informal and written for review. Every lower bound below is conditional on one *stated* theorem of an AI-generated, unverified manuscript (paper 02 below). Proposition B, the barrier, is unconditional and elementary.

## Sources

- **[EFC]** is paper 02 of [jet-complexity/ai-complexity-notes](https://github.com/jet-complexity/ai-complexity-notes), Hexagon 2612.07895, *Deterministic #SAT for Boolean formulas of superpolynomial size and near-linear-width branching programs*. It is AI-generated and unverified. We use:
  - **[EFC, Thm "Wide-gate counting via filtered lists"](ii)**, the formal version of its Theorem 1.3. Write ℓ = ⌈log n⌉, R = ⌈log ℓ⌉, P = ⌈log R⌉, and m = 2^{⌊ℓ(1−1/P)⌋} = n^{1−o(1)}. For every fixed H, the satisfying assignments of every circuit in 𝒢_n(m, H) are counted deterministically in time 2^{n − n^{1−o(1)}} + poly(|C|)²·σ·2^m.
  - Here 𝒢_n(f, H) is the class of single-output DAG circuits whose sources are literals or constants, whose gates have fan-in between 1 and f and compute arbitrary Boolean functions, and whose output has level ≤ H.
  - **[EFC, definition of monoid programs]**, and the construction in its **Lemma "Balanced product tree for monoid programs"**, which we re-prove in the form we need (Lemma 1).
- **[JMV]** H. Jahanjou, E. Miles and E. Viola, *Local reductions*, ICALP 2015, arXiv 1311.3171v3, Theorem 1.
- **[IKW]** R. Impagliazzo, V. Kabanets and A. Wigderson, *In search of an easy witness*, JCSS 2002.
- **[Žák]** S. Žák, the nondeterministic time hierarchy theorem (1983).
- **[BC]** M. Ben-Or and R. Cleve, *Computing algebraic formulas using a constant number of registers*, SIAM J. Comput. 1992.
- **[Brent]** R. Brent, *The parallel evaluation of general arithmetic expressions*, J. ACM 1974.
- **[MWTA]** is [JetComplexity_MurrayWilliamsTransferAudit_20261225](../JetComplexity_MurrayWilliamsTransferAudit_20261225/README.md) in this repository, Theorem F (deterministic BPs of width n^{1−ε}, parity BPs of width n^{1/2−ε}).
- **[MDR]** is [JetComplexity_MonotoneDirectRoute_20261225](../JetComplexity_MonotoneDirectRoute_20261225/README.md) in this repository, Theorems G (nondeterministic BPs of width n^{1/2−ε}) and H (F_p-weighted BPs, p prime), and its open questions 2 and 3.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Theorem M.** For every δ > 0, NEXP is not computed by poly-length monoid programs of encoding length n^{1−δ}. The product and output circuits are arbitrary poly-size circuits, and associativity is not needed in the soundness argument | conditional on the *stated* wide-gate theorem of [EFC]; extension |
| 2 | Theorems F, G and H of [MWTA] and [MDR] are special cases of Theorem M. This settles the check that H's re-reading of [EFC] for p > 2 is legitimate: it needs only the stated wide-gate theorem | corollary; re-check of [MDR] Thm H |
| 3 | **Corollary C1 (composite moduli).** For every modulus m ≥ 2, NEXP has no Z_m-weighted BPs of width n^{1/2−ε}, under any acceptance predicate on the value. This holds even for m growing up to 2^{n^{o(1)}}, and answers [MDR] open question 3 | conditional; corollary of M |
| 4 | **Corollary C2 (finite semirings).** The same holds for BPs weighted over any finite semiring with n^{o(1)}-bit elements, including truncated max-plus (accept iff the heaviest consistent path weighs at least θ) | conditional; corollary of M |
| 5 | **Corollary C3 (arithmetic formulas over big rings).** NEXP has no functions of the form Pred(Φ(x)), where Φ is a poly-size arithmetic formula over a finite commutative ring with n^{1−δ}-bit elements, such as Z/MZ with log M ≤ n^{1−δ} or GF(2^b) with b ≤ n^{1−δ}. Pred is a poly-size circuit | conditional; via Brent and Ben-Or–Cleve |
| 6 | **Proposition B (barrier).** Any layer-wise encoding of width-W nondeterministic BPs into D-bit symbols needs D ≥ W². Over F_q it needs (W²−1) log q, and deterministic needs log(W^W) = W log W. So [EFC]'s encodings are optimal, and the monoid route cannot reach nondeterministic width n^{1/2+ε} ([MDR] open question 2) | proved, unconditional, elementary |

## 1. Monoid programs and Lemma 1

**Monoid programs ([EFC]).** A monoid program on n variables of encoding length D and length T consists of three parts:
- a binary operation ∘ on {0,1}^D given by a circuit;
- an output map out : {0,1}^D → {0,1} given by a circuit;
- for each layer λ ∈ [T], a tuple a_λ(x) ∈ {0,1}^D each of whose coordinates is a literal or a constant.

[EFC] requires ∘ to be associative and the program accepts x iff out(a_1(x) ∘ ⋯ ∘ a_T(x)) = 1. Different coordinates of one layer may read different variables.

**The class.** MP[D(n)] is the class of languages L for which some k gives, for every n, a monoid program for L ∩ {0,1}^n with encoding length ≤ D(n), length ≤ n^k, an associative ∘, and circuits for ∘ and out of size ≤ n^k. It lies in P/poly, since evaluation is T applications of ∘ and one of out.

**Bracketed products.** Fix g ≥ 2 and T. Let β_{g,T} be the balanced bracketing of [EFC]'s tree lemma:
- the root has ⌈T/g^{H−1}⌉ children, where H is least with g^H ≥ T;
- each child covers a consecutive interval of at most g^{H−1} layers;
- the construction recurses into each interval, and an internal node with c children applies ∘ left to right to its c children's values.

For any operation ∘, write β_{g,T}^∘(z_1, …, z_T) for the resulting element. If ∘ is associative it equals z_1 ∘ ⋯ ∘ z_T. The **tree function** of a (not necessarily associative) program is f(x) = out(β^∘_{g,T}(a_1(x), …, a_T(x))).

**Lemma 1 (product tree with junta leaves).** Let ∘ and out be circuits on {0,1}^D and let g = ⌊m/D⌋ ≥ 2. Let H be least with g^H ≥ T. Suppose every coordinate of every a_λ is a Boolean function of at most 2^h literals of the input r ∈ {0,1}^ℓ, where h is fixed and 2^h ≤ m. Then the tree function r ↦ out(β^∘_{g,T}(a_1(r), …, a_T(r))) is computed by a circuit in 𝒢_ℓ(m, H+1). It has at most m^{H+2} nodes and is built in time 2^{O(m)}·m^{H+2}·poly(T, |∘|, |out|).

*Proof.* This is [EFC]'s construction with one extra bottom level.
- **Level 1.** For each layer λ and each bit b, a gate of fan-in ≤ 2^h ≤ m computes coordinate b of a_λ(r) from its literals.
- **Interior nodes.** For each non-root internal node v of β with c_v ≤ g children and each b ∈ [D], a gate computes bit b of the left-to-right ∘-product of its children's D-bit values. It has c_v·D ≤ m inputs.
- **Root.** The root gate computes out of the product of its children's values.

By induction on height, every node computes its bracketed value whether or not ∘ is associative. That is because each gate's truth table is defined as the left-to-right ∘-product of its children's values, and no regrouping is ever used. The height is H+1 and every fan-in is at most m. Each of the ≤ 2^m truth-table entries costs ≤ g evaluations of ∘. ∎

The only difference from [EFC]'s lemma is the extra level, which lets the leaves be O(1)-juntas instead of literals. [EFC] uses associativity only to identify the tree function with acceptance. Below, that identification is needed only in the completeness direction, where the true programs are associative.

## 2. Theorem M

**Theorem M.** Assume [EFC, Thm "Wide-gate counting via filtered lists"](ii). Then for every δ > 0, NEXP ⊄ MP[n^{1−δ}].

*Proof.* Suppose NEXP ⊆ MP[n^{1−δ}]. Then NEXP ⊆ P/poly.

**Setup.**
- [Žák] gives L ∈ NTIME[2^N N²] \ NTIME[2^N].
- [JMV] Theorem 1 with T = 2^N N² and r = 1 gives, for each input x with |x| = N, a 3-CNF φ_x in v-bit variables. Its clauses are indexed by r ∈ {0,1}^ℓ, where ℓ = N + O(log N) and v ≤ ℓ. Every bit of the t-th variable index q_t(r) and of the t-th sign pos_t(r) is a depth-h decision tree in r, with h = O(1). Also x ∈ L iff φ_x is satisfiable, and the map x ↦ (q_t, pos_t) is computed in poly(N) time. This is the form used in [MDR] Section 1.
- [IKW] gives NEXP = EXP and a constant c such that for x ∈ L, φ_x has a satisfying assignment that is the truth table of a circuit of size N^c.
- Let A(x, j) be bit j of the lexicographically first such truth table, and 0 if there is none. Then A ∈ EXP ⊆ MP[n^{1−δ}].
- Fix a program P = (∘, out, a_1, …, a_T) for A at input length n₀ = N + v ≤ 2ℓ. It has D ≤ n₀^{1−δ}, T ≤ n₀^k, and circuits of size ≤ n₀^k.

**Algorithm on input x.**
1. Guess P: any circuits ∘ and out, and any layers. Fix the x-part of the input, so that every coordinate becomes a literal of y ∈ {0,1}^v or a constant.
2. Build the program V on r ∈ {0,1}^ℓ over {0,1}^{D′}, with D′ = 3D + 3.
   - The first three components each carry a copy of P. In copy t, y := q_t(r) is substituted, so each coordinate is a literal of a depth-h decision tree in r. It is a function of ≤ 2^h literals of r.
   - The fourth component is {0,1}³ with the left-zero operation z ∘ z′ = z, which is associative. Layer 1 carries (pos_1(r), pos_2(r), pos_3(r)) and the other layers carry 000.
   - ∘_V acts componentwise.
   - out_V(y_1, y_2, y_3, z) = ⋀_{t=1}^{3} [out(y_t) ≠ z_t].
3. Build the 𝒢_ℓ(m, H+1) circuit of Lemma 1 for V. Count its satisfying assignments with [EFC] (ii), and accept iff the count is 0.

**Tree functions are componentwise.** Bracketing a componentwise operation brackets each component with the same β. So the tree function of V is

 V(r) = ⋀_t [ f_P(q_t(r)) ≠ pos_t(r) ],

where f_P(y) = out(β^∘_{g,T}(a_1(x, y), …, a_T(x, y))) is one fixed function of y. The fourth component's bracketed product is layer 1's value, because the left-zero operation returns the leftmost element of any bracketing.

**Completeness.** For x ∈ L, guess the true program. Its ∘ is associative, so f_P(y) = A(x, y) = a(y), a satisfying assignment. Literal t of clause r is false under a iff a(q_t) ≠ pos_t, so V(r) = 1 iff clause r is violated, which never happens. The count is 0.

**Soundness.** If the count is 0, put a := f_P. Then every clause r has some t with a(q_t(r)) = pos_t(r), which makes literal t true. So a satisfies φ_x and x ∈ L. No property of the guessed circuits is used here, and associativity in particular is not.

**Parameters.**
- D′ ≤ 3(2ℓ)^{1−δ} + 3 ≤ ℓ^{1−δ/2} for large ℓ. With g = ⌊m/D′⌋ ≥ ℓ^{δ/2 − 1/P}, we get H = O(k/δ), a constant.
- 2^h = O(1) ≤ m.
- The circuit has |C| ≤ m^{H+2} and explicit truth tables, so σ = O(|C|).

[EFC] (ii) with H+1 levels then counts in time 2^{ℓ − ℓ^{1−o(1)}} + 2^{O(m)}, where m = ℓ^{1−o(1)}. Since ℓ = N + O(log N), this is o(2^N), and the construction adds 2^{O(m)}·poly(N). So L ∈ NTIME[2^N], which contradicts [Žák]. ∎

**Remarks.**
1. **No closure properties of the class are needed.** Negation and the AND/OR combination happen in out_V, and junta substitution happens at the extra tree level. This is why the complementary-witness lemma of [MDR] is not needed here: a single witness program suffices, because out may be negated freely.
2. **Only stated results of [EFC] are used.** These are the wide-gate counting theorem and the definition of monoid programs, and Lemma 1 is re-proved above. Nothing depends on re-reading [EFC]'s proofs.
3. **Only NEXP.** Padding a language from length n to n^c turns encoding length n^{1−δ} into n^{c(1−δ)} relative to the original length, which exceeds n. So, exactly as in obstructions 1–2 of [MWTA], the argument says nothing about NE at a fixed encoding exponent, or about NQP. Height H must stay bounded or ≤ cF(n) for [EFC], so quasi-polynomial length is also out of reach.

## 3. Special cases and corollaries

**Width-W layered BPs over a semiring S.** Let each element of S have an e-bit code, with poly-size circuits for + and ·. Each node reads its own variable, and edges carry a literal or constant label and a weight. Entry (u, v) of layer λ's matrix depends only on the variable read by u, so each of its e bits is a literal or a constant. Matrix multiplication over S is associative. The program accepts iff Pred(row v₀ of the product) = 1, for any poly-size predicate Pred. This gives encoding length D = W²e. To make decoding total, map out-of-range codes to a fixed element and re-encode after each product.

- **Deterministic** (maps [W] → [W], D = W⌈log W⌉), **Boolean semiring** (nondeterministic, D = W²) and **F_2** (parity, D = W²). Theorem M recovers Theorem F of [MWTA] at widths n^{1−ε}, n^{1/2−ε} and n^{1/2−ε}, and Theorem G of [MDR].
- **F_p, p prime.** This recovers Theorem H of [MDR]. It also confirms that H's use of [EFC] for p > 2 is sound: the F_p matrix program is a monoid program in [EFC]'s own sense, and Theorem M needs only the stated wide-gate theorem. The Fermat-based OR step of [MDR] is not needed.

**Corollary C1 (composite moduli).** Assume [EFC] as in Theorem M. Let m(n) ≥ 2 and ε > 0 satisfy W²⌈log m⌉ ≤ n^{1−ε} with W = n^{1/2−ε}, which holds for instance for every fixed m and for every m ≤ 2^{n^{ε}}. Then NEXP has no poly-length Z_m-weighted layered BPs of width n^{1/2−ε}. This holds for every acceptance rule of the form "value ∈ S" with S decided by a poly-size circuit, such as value ≢ 0 (mod m). In particular, NEXP has no MOD_m-counting BPs of width n^{1/2−ε} (accept iff the number of accepting paths is ≢ 0 mod m) for any composite m. This answers [MDR] open question 3.

*Proof.* The semiring S = Z_m with e = ⌈log m⌉ gives D ≤ n^{1−ε}. Apply Theorem M with δ = ε. ∎

**Corollary C2 (other finite semirings).** The same holds for every semiring whose elements have n^{o(1)}-bit codes. One example is the **truncated max-plus semiring** on {−∞, 0, 1, …, Θ}, with a ⊕ b = max(a, b) and a ⊙ b = min(a + b, Θ). Here ⊙ is associative, distributes over max, and has −∞ as absorbing zero.

With integer edge weights in [0, Θ] and Θ ≤ poly(n), NEXP has no width-n^{1/2−ε} poly-length BPs that accept iff some consistent start-to-accept path has weight ≥ Θ. Truncation does not change this predicate, because weights are nonnegative. The same holds for min-plus with "weight ≤ θ".

**Corollary C3 (arithmetic formulas over big rings).** Assume [EFC] as in Theorem M, and fix δ > 0. Let R_n be finite commutative rings with ⌈log|R_n|⌉ ≤ n^{1−δ} whose ring operations have poly(n)-size circuits. Examples are Z/MZ with log M ≤ n^{1−δ}, and GF(2^b) with b ≤ n^{1−δ}, given an irreducible polynomial. Then NEXP is not computed by functions x ↦ Pred(Φ(x)), where:
- Φ is a poly-size arithmetic formula over R_n, with +, −, × and constants in R_n, in the Boolean inputs x_i ∈ {0, 1} ⊆ R_n;
- Pred is a poly-size circuit on the code of an element of R_n.

*Proof.*
1. [Brent] gives a formula of depth O(log s) and size poly(s) for every division-free formula of size s over a commutative ring. The identity used is F = F|_{G=0} + G·(F|_{G=1} − F|_{G=0}), where G is a subformula occurring once.
2. [BC] then gives a product of 4^{O(log s)} = poly(s) elementary 3×3 matrices over R_n. Each has one off-diagonal entry equal to a constant, x_i or −x_i, and one fixed entry of the product equals Φ(x).
3. The code of x_i ∈ {0, 1_R} or of −x_i ∈ {0, −1_R} has every bit equal to x_i or to 0, so it is a literal or constant coordinate. Hence this is a monoid program with D = 9⌈log|R_n|⌉ ≤ 9n^{1−δ} ≤ n^{1−δ/2}.
4. Theorem M applies with δ/2. ∎

**Instance.** Take R = Z/MZ with M = 2^{n^{1−δ}}. NEXP is not of the form x ↦ [Φ(x) > 0], where Φ is a poly-size integer arithmetic formula with |Φ(x)| < M/2 on {0,1}^n. Intermediate values may be arbitrarily large, because the ring map Z → Z/MZ commutes with the formula.

**Honest comparison.**
- For bounded m and for bounded rings, the classes in C1–C3 lie in non-uniform NC¹ or NL, and C1–C3 only extend the lists of [MWTA] and [MDR].
- **C3 with fixed R** is a formula over a finite ring, which is in NC¹ by Barrington's theorem. It adds nothing beyond [EFC]'s own NE ⊄ NC¹ consequence.
- **C3 with log|R| = n^{1−δ}.** We do not know whether the class is in NC¹. Its evaluation is in TC¹ (Brent depth O(log s), each level an n^{1−δ}-bit ring operation). Since Pred is arbitrary, it also contains P/poly functions of n^{1−δ}-bit linear compressions such as x ↦ C(x mod 2^b).
- **Linear compressions are unconditional.** For the commutative "linear" monoids (F_2^D under XOR, and Z_M under + with coordinate bits as literals), the lower bound needs no [EFC]: the product is an affine or integer-linear form Σ_i c_i x_i + c_0. Counting by dynamic programming over the variables takes poly(n)·M time, or 2^D·poly, and Williams' argument gives NEXP ⊄ {C(Σ c_i x_i mod M)} with log M ≤ n^{1−δ} unconditionally. The conditional content of Theorem M is the noncommutative case.

## 4. Proposition B: a barrier for the monoid route

[EFC]'s route to counting a branching program encodes each layer as a D-bit symbol and combines symbols through gates of fan-in m. The route needs g = ⌊m/D⌋ ≥ 2, and since m = n^{1−o(1)}, it needs D ≤ n^{1−o(1)}. The proposition shows that [EFC]'s choices of D cannot be improved within this route.

**Proposition B.** Fix W ≥ 2, a start node v₀ and an accept node w₀. Let 𝔐 be one of the three layer families below, each with its acceptance rule for a product of three layers.
- **Boolean.** W×W Boolean matrices; accept iff (R_1R_2R_3)_{v₀,w₀} = 1.
- **F_q.** W×W matrices over F_q; accept iff (R_1R_2R_3)_{v₀,w₀} ≠ 0.
- **Deterministic.** Maps [W] → [W], composed left to right; accept iff the image of v₀ is w₀.

Suppose there are a map φ : 𝔐 → {0,1}^D, an arbitrary operation ∘ on {0,1}^D, a bracketing β of three symbols, and out : {0,1}^D → {0,1}, such that for all R_1, R_2, R_3 ∈ 𝔐

 out(β^∘(φ(R_1), φ(R_2), φ(R_3))) = [R_1R_2R_3 is accepted].

Then D ≥ W² in the Boolean case, D ≥ (W² − 1) log q in the F_q case, and D ≥ log(W^W) = W log W in the deterministic case.

*Proof.* If φ(R) = φ(R′), then for all S, S′ the triples (S, R, S′) and (S, R′, S′) are accepted alike, because the left-hand side is the same. So D ≥ log of the number of classes of the relation R ≈ R′, which means "accepted alike in every context (S, ·, S′)". We bound the number of classes from below.

*Boolean.* Let R_{u,v} = 1 and R′_{u,v} = 0. Take the matrix units S = E_{v₀,u} and S′ = E_{v,w₀}. Then (SRS′)_{v₀,w₀} = R_{u,v}, so the context separates R from R′. All 2^{W²} matrices lie in distinct classes.

*F_q.* For row vectors α, β put S = Σ_u α_u E_{v₀,u} and S′ = Σ_v β_v E_{v,w₀}. Then (SRS′)_{v₀,w₀} = αRβ. So R ≈ R′ implies that, for every α, the linear functionals β ↦ αRβ and β ↦ αR′β have the same kernel. Hence for each α there is c_α ≠ 0 with αR = c_α αR′, and αR = 0 iff αR′ = 0.

We claim R = cR′ for one constant c. If R′ = 0 then R = 0. Otherwise:
- If αR′ and α′R′ are linearly independent, then expanding (α + α′)R gives c_{α+α′}(αR′ + α′R′) = c_α αR′ + c_{α′} α′R′. So c_α = c_{α′}.
- If rank R′ ≥ 2, any two α, α′ with αR′, α′R′ ≠ 0 can both be compared with a third α″ whose image is independent of both. So c_α is constant.
- If rank R′ = 1, write R′ = x y^T. Then αR = c_α (α·x) y^T for all α. Hence R = x′y^T for some x′, and the kernel condition {α : α·x′ = 0} = {α : α·x = 0} forces x′ = cx.

So each class lies inside {cR′ : c ∈ F_q^×} ∪ {0}. There are at least 1 + (q^{W²} − 1)/(q − 1) > q^{W²−1} classes.

*Deterministic.* Let f(u) = v ≠ f′(u). Let S be the constant map to u, and S′ the map sending v to w₀ and every other node to some node other than w₀. Then (S, f, S′) is accepted and (S, f′, S′) is not, so all W^W maps lie in distinct classes. ∎

The argument uses neither associativity of ∘ nor any property of out, and the bracketing is arbitrary. It also applies to any longer fixed length T ≥ 3, by padding with identity layers.


**What B says and does not say.**
- Every constant matrix is a legal BP layer: all edges are constant-labelled. So any counter that treats layers as D-bit symbols, composed by any rule in any bracketing, uses D ≥ W² for nondeterministic programs and D ≥ W² − 1 for parity programs. Fan-in m = n^{1−o(1)} then caps the width at n^{1/2−o(1)}. The thresholds n^{1/2−ε} (nondeterministic and parity) and n^{1−ε} (deterministic) in [EFC] are therefore the exact limits of the layer-wise monoid route, and [MDR] open question 2 cannot be answered by a better layer encoding.
- B does not exclude encodings that depend on the particular program, encodings of blocks of layers that exploit the bounded number of variables a block reads, or routes not based on the wide-gate theorem.

## Open questions

1. **Program-specific encodings.** Can a width-n^{2/3} nondeterministic BP be converted into a monoid program of encoding length n^{1−δ}? By Proposition B such a conversion must depend on the program. A positive answer would give NEXP ⊄ nondeterministic BPs of width n^{2/3} by Theorem M.
2. **Integer weights.** Is there a version of Theorem M for integer-weighted BPs with poly-bit values, which need D = W²·poly(n)? A counter that tolerates poly(n)-bit coordinates at the root only would suffice.
3. **NQP or NE.** By Remark 3, any analogue for these classes must avoid the padding loss. Is there a padding-robust parameter, unlike encoding length relative to input length, for which [EFC]'s counter still works?

## Credits

The monoid-program model and the wide-gate counting theorem are those of the AI-generated manuscript [EFC], jet-complexity/ai-complexity-notes paper 02. The local reduction is due to Jahanjou, Miles and Viola. The algorithm-to-lower-bound method is due to Williams. The easy-witness collapse is due to Impagliazzo, Kabanets and Wigderson, and the nondeterministic time hierarchy to Žák. Depth reduction for formulas is due to Brent, and the three-register simulation to Ben-Or and Cleve. Theorem M, Lemma 1 in its junta-leaf and associativity-free form, Corollaries C1–C3 and Proposition B, as stated here, are written for this package.

Authored by AI; not verified by humans.
