# Exponential unit equations inside rank-two completion: proofs

Status: informal, not independently audited. Cited by name, not opened: the Dirichlet–Chevalley–Hasse S-unit theorem (O^× ≅ μ × ℤ^{|S|−1}); Kronecker's theorem (an algebraic number all of whose absolute values are 1 is a root of unity); computability of a fundamental system of S-units and of discrete logarithms in O^× (standard algorithmic number theory); Baker–Győry effectivity for two-unknown S-unit equations; the ineffective finiteness theorems of Evertse, van der Poorten–Schlickewei, and Evertse–Schlickewei–Schmidt.

## 0. Completion in vector form

Let O be a commutative domain and let M be a partial matrix over O whose rows 1, 2 and columns 1, 2 form a specified identity block. If N is a completion of rank ≤ 2, then, because N[{1,2},{1,2}] = I is invertible, the Schur complement vanishes: N_ij = N_i1N_1j + N_i2N_2j for all i, j. So a completion is the same as rows u_i = (N_i1, N_i2) ∈ O² and columns w_j = (N_1j, N_2j) ∈ O² with u_i·w_j = M_ij on the specified positions. The anchor rows are e_1, e_2 and so are the anchor columns. A specified entry (i, anchor column a) pins the a-th coordinate of u_i, and similarly for columns. We use the following kinds of rows:
- universe rows R_a = (1, a): anchor column 1 specified as 1, coordinate a free;
- unit rows Z_ε = (0, ε): anchor column 1 specified as 0;
- Q-rows (q, 0): anchor column 2 specified as 0;
- constant rows (g_1, g_2): both anchor entries specified.

Columns are unpinned unless stated otherwise.

## 1. Theorem A: ELE(O) ≤ COMPL_2(O)

Given an ELE system, introduce one unit row Z_i = (0, ε_i) for each unknown ε_i, together with one *unit column* U_i specified by Z_i·U_i = 1. Then ε_i·(U_i)_2 = 1, which forces ε_i ∈ O^×. Conversely U_i = (0, ε_i^{−1}) works.

**Named units.** ε_i = κ: specify (Z_i, anchor column 2) = κ.

**Gadget G1 (step).** For universe rows R_a, R_b, a unit row Z_ε and a constant c ∈ O, add a column Y and specify

  R_a·Y = 0,  Z_ε·Y = 1,  R_b·Y = c.

The middle entry gives εy_2 = 1. The first gives y_1 = −a y_2. The third gives y_1 + b y_2 = c, hence (b − a)y_2 = c, i.e.

  b − a = cε.

Conversely, if b − a = cε then Y = (−aε^{−1}, ε^{−1}) satisfies all three. The row Z_ε may take part in any number of such gadgets, so a unit is reused, not copied.

**Linear equations.** For Σ_{k=1}^m c_kε_{i_k} = c_0, take universe rows R_{a_0}, …, R_{a_m}, where R_{a_0} = (1, 0) is constant, and specify (R_{a_m}, anchor column 2) = c_0. Add a G1 gadget for each step a_{k−1} → a_k with constant c_k and unit row Z_{i_k}. Then a_k − a_{k−1} = c_kε_{i_k}, so Σ c_kε_{i_k} = a_m − a_0 = c_0. Conversely, any unit solution determines the a_k by partial sums, and the gadget columns as above.

**Gadget G2 (product), forcing ε_1 = ε_2ε_3.** It uses one Q-row Q = (q, 0), one universe row R_t, the constant row K = (1, 1) and three columns W, V, Y_0, with

  Z_{ε_1}·W = 1,  Q·W = 1,  R_t·W = 0;
  Z_{ε_2}·V = 1,  Q·V = 1,  K·V = 0;
  (anchor row e_1)·Y_0 = 0,  R_t·Y_0 = 1,  Z_{ε_3}·Y_0 = 1.

Reading these off:
- from W: w_2 = ε_1^{−1}, qw_1 = 1, w_1 + t w_2 = 0, so t = −w_1/w_2 = −q^{−1}ε_1;
- from V: v_2 = ε_2^{−1}, qv_1 = 1, v_1 + v_2 = 0, so q^{−1} = −ε_2^{−1};
- hence t = ε_2^{−1}ε_1;
- from Y_0 = (0, y): ty = 1 = ε_3y, so t = ε_3.

Thus ε_1 = ε_2ε_3. Conversely, given units with ε_1 = ε_2ε_3, put q = −ε_2, t = ε_3, W = (−ε_2^{−1}, ε_1^{−1}), V = (−ε_2^{−1}, ε_2^{−1}), Y_0 = (0, ε_3^{−1}). Every specified entry checks: for example w_1 + t w_2 = −ε_2^{−1} + ε_3ε_1^{−1} = 0.

The pattern has size linear in the system, and every specified entry is a constant of the system, 0, or ±1. This proves Theorem A. ∎

**Remark (where units enter).** A free column joined by specified entries to two universe rows R_a, R_b forces (b − a)·y_2 = constant. So differences of universe scalars meet units only in the form "difference ∈ c·O^×". G1 is exactly this, and G2 is the multiplicative bookkeeping. Neither gadget creates a product of two non-unit scalars with a readable output.

## 2. Theorem B: ELE(O) is decidable when O^× has rank ≤ 1

Rank 0 (O^× finite, computable): guess the values. From now on, O^× = μ × ⟨η⟩ with μ finite and η of infinite order. By the S-unit theorem this means S = {v_1, v_2}. Write |·|_v for absolute values normalised so that the product formula ∏_v |x|_v = 1 holds for x ∈ K^×, and |x_1 + ⋯ + x_r|_v ≤ r²·max_k |x_k|_v holds at every place (the factor r² covers complex places, where the normalised value is the square of the usual one).

Since η is a unit, |η|_v = 1 for v ∉ S. So |η|_{v_1}|η|_{v_2} = 1, and by Kronecker |η|_{v_1} ≠ 1. Relabel so that Q := |η|_{v_1} > 1 and |η|_{v_2} = Q^{−1}.

### Lemma 2.1 (gap lemma)
Let b_1, …, b_r ∈ K^×. Put A = r⁴·max_k|b_k|_{v_1}·max_k|b_k|_{v_2}·|δ|_{v_1}|δ|_{v_2}, where δ ∈ ℤ∖{0} satisfies δb_k ∈ O for all k, and put B = max(0, log A / log Q). Suppose integers n_1, …, n_r satisfy Σ_k b_kη^{n_k} = 0, and no nonempty proper subsum vanishes. Then any two consecutive distinct values among the n_k differ by at most B. Hence max n_k − min n_k ≤ (r − 1)B.

*Proof.* Let N_lo < N_hi be consecutive distinct values, L = {k : n_k ≤ N_lo} and H = {k : n_k ≥ N_hi}. Both are nonempty and proper, so γ := Σ_{k∈L} b_kη^{n_k} ≠ 0 by minimality, and γ = −Σ_{k∈H} b_kη^{n_k}. Then:
- at v_1, every term of L has |b_kη^{n_k}|_{v_1} ≤ max|b|_{v_1}·Q^{N_lo}, so |γ|_{v_1} ≤ r²·max|b|_{v_1}·Q^{N_lo};
- at v_2, every term of H has |b_kη^{n_k}|_{v_2} ≤ max|b|_{v_2}·Q^{−N_hi}, so |γ|_{v_2} ≤ r²·max|b|_{v_2}·Q^{−N_hi};
- at v ∉ S, δγ ∈ O ⊆ {|x|_v ≤ 1}, so |γ|_v ≤ |δ|_v^{−1};
- and ∏_{v∉S}|δ|_v^{−1} = |δ|_{v_1}|δ|_{v_2} by the product formula for δ.

The product formula for γ now gives 1 = ∏_v |γ|_v ≤ A·Q^{N_lo − N_hi}, so N_hi − N_lo ≤ log A / log Q. ∎

### Proof of Theorem B
Given an ELE system:
1. Guess a root of unity ζ_i ∈ μ for each unknown and write ε_i = ζ_iη^{n_i}. A multiplicative constraint ε_iε_j = ε_k becomes the check ζ_iζ_j = ζ_k and the linear equation n_i + n_j = n_k. A named unit κ = ζη^e (computable discrete logarithm) becomes ζ_i = ζ and n_i = e.
2. In each linear equation, merge terms that carry the same unknown, and write it as Σ_k b_kη^{n_{i_k}} = 0. Here b_k = (sum of the coefficients of ε_{i_k})·ζ_{i_k}; the constant term −c_0 counts as a term with an exponent variable fixed to 0. Discard terms with b_k = 0.
3. Guess a partition of the terms of each equation into blocks. For each block, guess integer offsets o_k ∈ [0, (|block| − 1)B] with minimum 0. Check that Σ_{k∈block} b_kη^{o_k} = 0, which is exact arithmetic in K. Add the linear equations n_{i_k} − n_{i_{k_0}} = o_k, where k_0 is a term of offset 0.
4. Decide solvability of the resulting system of integer linear equations (Smith normal form).

*Soundness.* A solution of the final system makes every guessed block vanish, so every equation holds.

*Completeness.* Given a solution, take the actual roots of unity. Every vanishing sum of nonzero terms splits into minimal vanishing subsums (by induction on the number of terms). By Lemma 2.1 each block has exponent spread ≤ (|block| − 1)B, so the correct offsets are among the guesses. Note that different unknowns may share an exponent value; this is allowed, since offsets may be 0. ∎

For O = ℤ[1/p]: η = p, μ = {±1}, v_1 = ∞, v_2 = p, Q = p, and B = log_p(r⁴·max|b|_∞·max|b|_p·|δ|_∞|δ|_p). For real quadratic O_K: η is the fundamental unit, v_1, v_2 are the two real places, and Q = max(|η|, |η′|).

## 3. Theorem C: unit rank at least two

Given b_1, b_2, b_3 ∈ K^×, choose δ ∈ ℤ∖{0} with δb_k ∈ O. The ELE system δb_1ε_1 + δb_2ε_2 + δb_3ε_3 = δ (no other constraints) is solvable iff b_1x_1 + b_2x_2 + b_3x_3 = 1 has a solution in O^×. By Theorem A it reduces to COMPL_2(O). ∎

**Why Theorem B's argument stops at rank 2.** With two independent units, a vanishing subsum can be minimal yet have unbounded "spread" in one coordinate of the exponent lattice, compensated in another coordinate. Bounding it is exactly the effective S-unit problem in three or more unknowns. For two unknowns (x + y = 1) Baker's theory gives effective bounds. For three or more, the finiteness of non-degenerate solutions (Evertse; van der Poorten–Schlickewei; Evertse–Schlickewei–Schmidt for the uniform bound) is proved through the Subspace Theorem and is ineffective. To our knowledge, deciding solvability of b_1x_1 + b_2x_2 + b_3x_3 = 1 in S-units of rank ≥ 2 is open. We cite this state of the art by name only.

## 4. Corollary D
Combine Theorems A–C with the decidability of COMPL_2 for ℤ and imaginary quadratic O_K (ProductReadoutLawAndTheDecidableSide Cor. 4.2(a), via the Bianchi package). ∎
