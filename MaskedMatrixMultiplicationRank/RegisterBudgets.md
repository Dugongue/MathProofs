# S2: space and control axis of the solver slider (2026-12-05)

Verdict in one line: once the solver may pick any algebraic program (recomputation and cancellation allowed), register-bounded existence is a closed-form threshold in every model I could settle. The NP/PSPACE classes from pebbling belong to the *fixed DAG*, not to the function. The proposed Regime 3 runs backwards: deciding whether a program exists is easy, and deciding whether a given looping program is correct is Π₂-complete. The one nontrivial threshold found is an in-place statement: division is worth exactly one register for in-place matrix-vector products.

## 0. Models

Ring K (Z, Q, R, or a field). Registers r_1..r_R, initially 0 unless stated.
- **Input access.** *RO*: inputs z = (x, y) are read-only operands. *IP* (in place): inputs start in registers and may be overwritten.
- **Instruction sets.** *BIN*: r_a := u ∘ v, where u, v ∈ {registers} ∪ {inputs (RO only)} ∪ K and ∘ ∈ {+, −, ×}. *FMA*: BIN plus r_a := r_a ± u·v. *÷*: additionally r_a := u / v, aborting if v = 0.
- **Control.** SL: straight-line. BR: finite branching on tests u = v or u < v (operands as above). LOOP: arbitrary goto with tests.
- **Output.** *Held*: the m outputs sit in m designated registers at halt. *Streamed*: an instruction out(r_a) appends to a write-only tape.

A bilinear map T: K^p × K^q → K^m is given by its coefficient tensor; entry k is f_k = xᵀ M_k y. The instance (T, R) is not tally, so the Mahaney barrier does not apply. It turns out not to matter, because the problem is in P.

## 1. Fixed-DAG pebbling: what is actually known

- Sethi (1975, "Complete register allocation problems", SIAM J. Comput. 4(3):226-248): the minimum number of registers to evaluate a given DAG with no recomputation is NP-complete. Read through Demaine–Liu's citation [17]; I did not read the primary source.
- Gilbert–Lengauer–Tarjan (1980, "The pebbling problem is complete in polynomial space", SIAM J. Comput. 9(3):513-524): black pebbling with recomputation is PSPACE-complete. Secondary source: Demaine–Liu ref [13].
- Demaine–Liu (SPAA 2018, "Red-Blue Pebble Game: Complexity of Computing the Trade-Off between Cache Size and Memory Transfers"). Read in source:
  - Thm 1: red-blue start-in-disk and start-in-cache are interreducible, and PSPACE-complete.
  - Thm 2: minimum pebbles plus transitions is PSPACE-complete, even with constantly many transitions.
  - Thm 3: the no-deletion variant is NP-complete for in-degree 7 (and in-degree 2 for the generalized version).
  - Their intro also cites Demaine–Liu 2017: n^{1/3}-additive inapproximability of black pebbling is PSPACE-complete.
- Papp–Wattenhofer (arXiv 2005.08609), read: they survey red-blue variants and confirm PSPACE-c in general and NP-c without deletion.

All of these take the **DAG** as input, so the computation's algebra is frozen. The question below is what happens when only the **function** is fixed.

## 2. Theorem A (register existence with algebraic freedom: closed form) — PROVED

Setting: RO input, any commutative ring K with 1, T bilinear with m ≥ 1 nonzero output forms.

(a) Streamed, FMA: R = 1 suffices.
(b) Streamed, BIN: R = 2 suffices. R = 1 suffices iff every M_k is supported in a single row or a single column. Necessity is proved for SL and BR over any infinite integral domain, including inputs restricted to Z^k, and for LOOP over R (BSS). For LOOP over Z or Q it is open; see Thm C(ii).
(c) Held, FMA: R = m suffices, and R < m is impossible.
(d) Held, BIN: R = m+1 suffices, and R < m is impossible.

Hence "∃ R-register program for T?" is decided in time linear in the size of T's support, in every cell except the open one in (b).

**Proof.**
- (a) For each output k and each monomial c·x_i·y_j, apply r := r + x_i·y_j |c| times. Over a field, first compute q·f_k with integer coefficients, then scale by the constant 1/q. Emit r, then reset r := 0 + 0.
- (b, sufficiency) Build each monomial in r_1 by r_1 := c·z_{i1}, r_1 := r_1·z_{i2}, …, then accumulate r_2 := r_2 + r_1. The same works for any polynomial.
- (c) Use FMA with input operands directly into each output register.
- (d) Use one temporary register and the method of (b).
- Lower bounds (c, d): the held outputs occupy m distinct registers.
- (b, necessity): this is Lemma C1 plus the path argument in §4. ∎

**Collapse statement.** Sethi's NP-completeness and GLT's PSPACE-completeness concern evaluating one fixed DAG. Once the solver may re-derive the same polynomial function by any program, the register question becomes the trivial threshold of Thm A. Recomputation plus algebraic cancellation removes all of the hardness. The hardness lives in the DAG-as-channel and not in the map. This is a precise and limited form of the proposed Implication 1.

## 3. Lemma B (joint budget = multiplicative complexity) — PROVED

Setting: BIN, RO input, held outputs, R ≥ m+3. There is an SLP that computes T with at most L non-scalar multiplications (products of two non-constant operands) iff the multiplicative (quadratic) complexity of T is at most L.

Proof.
- (⇐) Take a quadratic algorithm f_k = Σ_l γ_kl·u_l·v_l, where u_l and v_l are linear forms in z (Strassen 1973 shows a division-free algorithm of this form exists over infinite fields).
  - Build u_l in s_1 using s_3 as a temporary: s_3 := α·z_i (a scalar operation), then s_1 := s_1 + s_3.
  - Build v_l in s_2 the same way.
  - Compute s_1 := s_1·s_2. This is the only non-scalar step.
  - For each k: s_3 := γ_kl·s_1, then o_k := o_k + s_3.
- (⇒) Any program is in particular an arithmetic circuit with L non-scalar multiplications. ∎

So with ample registers the slider is the multiplication count, which is the subject of [S1](SynthesisOverRings.md). I have not established hardness of multiplicative complexity for a *given* bilinear map. Håstad gives NP-hardness for tensor *rank*, which is not quadratic complexity (C ≤ R ≤ 2C).

## 4. Theorem C (looping register machines and <n,n,n>)

**Lemma C1 (chain lemma).** Consider a 1-register BIN program over a domain K with RO input. Along any fixed path its output p ∈ K[z] satisfies: if deg p = 2, then p_2 = c·ℓ·z_i or p_2 = c·ℓ², where ℓ is a linear form and p_2 is the degree-2 part.

Proof. Induct over instructions, tracking (deg r, r_2).
- A *load* (an instruction not reading r) produces u∘v with u, v single operands. Its value is affine or c·z_i·z_j.
- Instructions that read r are r ± a, a − r, r·a, r·r, r ± r, with a an input or constant.
- Starting from deg ≤ 1: r·z_i gives quadratic part ℓ·z_i, and r·r gives ℓ². Other steps keep r affine.
- From deg 2: ± a, scaling by a constant and r + r preserve the stated form. r·z_i and r·r raise the degree to ≥ 3.
- From deg ≥ 3 the degree never drops below 3, except by becoming the constant 0 (via r − r or r·0), which restarts the affine case. ∎

**Corollary (BIN streamed R = 1 criterion).** A bilinear f = xᵀ M y equals c·ℓ·z_i exactly when M is supported in one row (z_i = x_i, ℓ ∈ span y) or one column. It never equals c·ℓ² unless f = 0: in char ≠ 2, ℓ² has square terms; in char 2, ℓ² = Σ ℓ_i² z_i². For n ≥ 2, the entry C_11 = a_11 b_11 + a_12 b_21 of <n,n,n> fails the criterion.

**Theorem C.**
(i) For <n,n,n> with n ≥ 2 and RO input: R_min = 1 (FMA, streamed), 2 (BIN, streamed), n² (FMA, held), and n² or n²+1 (BIN, held; which one is not settled). Over any commutative ring this holds as upper bounds. The lower bounds hold in all control models listed in (ii).

(ii) BIN, streamed, R = 1, no division: <n,n,n> is not computable
  - by SL or BR programs over any infinite integral domain, even if correctness is required only on Z^{2n²}. Proof: there are finitely many paths and their sets cover Z^k, which is Zariski-dense in the irreducible A^k. So some path set is Zariski-dense, f equals that path's p_π identically, and this contradicts C1.
  - by LOOP programs over R with order tests (BSS model). Proof: countably many semialgebraic path sets cover R^k. By Baire, one has nonempty interior, so f = p_π on an open set, hence identically.
  - **OPEN:** LOOP over Z or Q. Countable path covers allow each path set to be thin, and I found neither a construction nor an invariant.

(iii) With ÷ and zero tests (over Q or R), BIN R = 1 computes every bilinear map, so it computes <n,n,n> streamed.
  - Proof. For entry C_ij, first load each a_ik into r and test it for zero, storing the pattern in finite control.
  - Then r := a_i1·b_1j (or start at the first nonzero a_ik).
  - For each later k with a_ik ≠ 0: r := r / a_ik; r := r + b_kj; r := r·a_ik. ∎

(iv) Loops never lower R_min in any cell settled above, because every threshold is attained by straight-line code.

So for RO models, the precise threshold theorem asked for is (i)-(iii): the thresholds are 1, 2 and n² according to instruction set and output convention. Division moves BIN-streamed from 2 to 1, and control flow moves nothing.

## 5. Theorem D (in place: division is worth exactly one register) — PROVED

Setting: K an infinite field, n ≥ 2, IP model with N = n² + n registers initially holding (A, x) ∈ K^{n²} × K^n. Target: halt with registers holding (A, Ax), so A is used catalytically.

Instructions: BIN and FMA (r_a := r_a ± r_b·r_c, with b and c possibly equal to a). More generally, any update r_a := P(r) is allowed if ∂P/∂r_a is a constant, or a constant plus a constant times a single register. No division.

Control: SL; or BR over any infinite K; or LOOP over K = R with order tests.

Claim: no such program exists. By contrast, one extra register suffices for n = 2 under FMA (the s-construction below). And with ÷ plus zero tests, zero extra registers suffice for every n over every field (Thm D').

**Proof.** Reduce to SL along a path valid on a Zariski-dense or open set, as in Thm C(ii); polynomial identities then extend. Write step t as φ_t (it changes coordinate a_t to P_t), and set Φ_t = φ_t∘…∘φ_1: K^N → K^N.
1. Chain rule: det JΦ_T = Π_t g_t, with g_t := (∂P_t/∂r_{a_t})∘Φ_{t−1}.
2. Φ_T = F with F(A, x) = (A, Ax), so det JF = det A. Hence no g_t is 0.
3. Let t₀ be the first t with g_t nonconstant; it exists because det A is nonconstant. Then det JΦ_{t₀−1} ∈ K*, so JΦ_{t₀−1} is invertible at every point of K^N. In particular every component h of Φ_{t₀−1} has ∇h ≠ 0 everywhere.
4. det A is irreducible, and the g_t multiply to det A. Since all earlier g_t are constants, g_{t₀} | det A, so g_{t₀} = λ·det A.
5. By the instruction restriction, g_{t₀} = κ + c·h_b for a component h_b with c ≠ 0. Hence ∇h_b = (λ/c)·∇det A = (λ/c)·adj(A)ᵀ, which vanishes at (A, x) = (0, x) because n ≥ 2. This contradicts step 3. ∎

**Upper bound with one extra register (n = 2, FMA).**
- s := s + a_21·x_1; s := s + a_22·x_2. Now s = y_2.
- x_1 := x_1·a_11; x_1 := x_1 + a_12·x_2. Now x_1 = y_1.
- x_2 := s + 0.

In general, n−1 extra registers suffice under FMA (compute y_2..y_n aside, then overwrite x_1). The exact e(n) for n ≥ 3 lies in [1, n−1] and is OPEN.

**Theorem D' (with ÷ and zero tests, zero extra registers, any field, any n).**
- Perform reversible in-place elimination PA = LU on the A-registers:
  - row swaps by x := x+y; y := x−y; x := x−y;
  - a_ik := a_ik / a_kk;
  - a_ij := a_ij − a_ik·a_kj. Without FMA, emulate this as (a_ij / a_ik − a_kj)·a_ik, skipping when a_ik = 0.
  - Skip a pivot when its column is zero.
  - The branch pattern is finite and is stored in control.
- Then apply x := Ux (for i = 1..n: x_i := u_ii·x_i + Σ_{j>i} u_ij·x_j), x := Lx (for i = n..1: x_i += Σ_{j<i} l_ij·x_j), and x := P⁻¹x by swaps.
- Finally undo the elimination step by step.
- Corollary: destructive in-place <n,n,n> (C overwrites B column by column, with A catalytic) needs exactly 2n² registers when ÷ is allowed.
- Over-place PLUQ itself is known: Dumas–Grenet, "Fast in-place accumulation", arXiv 2302.13600v7 §3.3.2, read in source. They count O(1) extra space; the exact-zero register count and the matching division-free impossibility are what is added here.
- Consistency check: Dumas–Grenet, arXiv 2307.12712, Thm 3 (read) computes accumulating C += AB in place with inputs restored and no extra register. This fits Thm D, because that target has Jacobian 1 and so gives no obstruction.

**Generalisation (same proof).** A catalytic in-place target F: K^N → K^N is impossible division-free with zero extra registers whenever det JF is nonconstant and every nonconstant divisor of det JF has a critical point in K^N.

**OPEN:** division-free destructive <n,n,n> with 2n² registers. Here A and B may end as garbage, so the Jacobian is unconstrained.

## 6. Theorem E (where undecidability actually lives) — PROVED

(a) Universality. RO, BIN, zero tests, LOOP over Z, 3 registers: every partial recursive φ: Z^k → Z is computable.
- Load |z_i| by a two-sided search: r_1 := r_1 + 1, then test r_1 − z_i and r_1 + z_i.
- Gödel-encode into one register by doubling (r := r + r).
- Run Minsky's 2-counter simulation (Minsky 1967, Computation: Finite and Infinite Machines, Thm 14.1-1; standard, not re-read).
- Decode 2^y → y with a third register (quotient counter).
- Consequence: "given a program P, is there an equivalent R-register program?" is trivially YES for R ≥ 3.

(b) Verification. Fix any bilinear T (for example <2,2,2>, streamed, so the T-phase needs 2 BIN registers). The set {P : P is a 2-register LOOP-BIN Z-program computing T on all of Z^k} is Π₂-complete. Restricted to a single input it is Σ₁-complete.
- Hardness: reduce from TOT. Given φ, P_φ does the following with 2 registers:
  1. r_1 := |x_1| by the two-sided search, using r_2 as the test register.
  2. r_2 := 2^{r_1} by the doubling loop, leaving r_1 = 0.
  3. Run Minsky's 2-counter machine for φ on (2^m, 0).
  4. If it halts, compute T streamed with the same two registers.
  Then P_φ computes T on all inputs ⟺ φ is total.
- Membership: ∀z ∃ halting run with correct output, and correctness is checkable after halting. ∎

So the correct Regime 3:
- Existence for an explicit bilinear T is decidable, and in P by Thm A.
- Verification of a looping solver is Π₂-complete; on one input it is Σ₁.
- Synthesis relative to a target given as a program is trivially yes above the universality threshold of 3 registers.
- Matrix mortality plays no role.

## Novelty search
- This repository: no hits for in-place, catalytic register or Ben-Or–Cleve.
- Web: nothing found on Jacobian-based exact-register lower bounds for in-place matvec. Dumas–Grenet note "Some initial lower bounds suggested that fast algorithms do indeed require extra space", citing Abrahamson FOCS'86 (time-space tradeoffs), which is a different setting.
- Thms A, C and E are elementary and likely folklore. Thm D is the candidate for something new, but it is modest.

## Weakest steps
1. Thm C(ii) over Z/Q with loops is open. A genuine 1-register looping trick over Z cannot be excluded, and it would also make Thm A(b) undecided in that cell.
2. Thm D's class of permitted instructions: the proof needs ∂P/∂r_a to be affine in a single register. A general update r_a := r_a + G(r) with G independent of r_a is fine, but r_a := r_a·r_b² or similar is not covered.
3. Lemma B relies on Strassen's division-avoidance and the quadratic-algorithm normal form (standard, not re-read). It states no hardness.
4. Sethi and GLT were read only via Demaine–Liu's citations.
