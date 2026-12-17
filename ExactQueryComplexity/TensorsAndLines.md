# Query complexity of tensor predicates over F_2 and of collinearity predicates

All functions are Boolean functions of N input bits. Measures: D (decision-tree depth), s, s_0, s_1 (sensitivity), bs, bs_0, bs_1 (block sensitivity), C, C_0, C_1 (certificate complexity), deg (real multilinear degree), deg_2 (degree over F_2). "Evasive" means D = N.

General facts used (cited by name): s <= bs <= C <= D <= N; s_b <= bs_b <= C_b; deg <= D; for monotone f, s_0 = bs_0 = C_0 = largest maxterm and s_1 = bs_1 = C_1 = largest minterm (Nisan); **parity criterion**: deg(f) = N iff E(f) := sum over 1-inputs of (-1)^{|x|} is nonzero (so E(f) != 0 implies f evasive); **F_2 Möbius formula**: the coefficient of the monomial x_T in the F_2-polynomial of f is the number of 1-inputs with support contained in T, mod 2 (so deg_2 = N iff f has an odd number of 1-inputs); **mod-p orbit lemma** (the Rivest–Vuillemin argument): if a p-group acts transitively on the N variables and preserves f, every orbit of nonempty proper subsets has size divisible by p, so E(f) ≡ f(0) + (-1)^N f(1) and #f^{-1}(1) ≡ f(0) + f(1) (mod p).

## Results table

| # | Statement (one line) | Status |
|---|---|---|
| 1 | RANK<=1 on n_1 x ... x n_k over F_2 (at least two n_i >= 2): s = s_1 = bs = C = C_1 = D = N | PROVED |
| 2 | RANK<=1: s_0 = bs_0 = C_0 = 3 for every such format and every k >= 2 | PROVED |
| 3 | RANK<=1: deg = N (explicit nonzero E) | PROVED |
| 4 | RANK<=1: deg_2 = N - max_i n_i; also C(zero tensor) = N - max_i n_i | PROVED |
| 5 | RANK=1 (exactly): s_0 = s = C_0 = C_1 = D = deg = deg_2 = N for every format (s_1 = N if two n_i >= 2) | PROVED |
| 6 | EQUAL-SLICES (m >= 2 slices of a bits): D = s = C_1 = N, C_0 = bs_0 = 2, s_0 = 2 (m = 2) or 1 (m >= 3), deg = a·m or a(m-1) (m even/odd), deg_2 = a(m-1) | PROVED |
| 7 | SOME-SLICE-ZERO: s_1 = bs_1 = C_1 = a, s_0 = bs_0 = C_0 = m, D = deg = deg_2 = N (known: tribes-type) | PROVED |
| 8 | DEP_{a,m} (m slices in F_2^a linearly dependent, m <= a): s = s_1 = bs = C = C_1 = D = deg = N | PROVED |
| 9 | DEP: over F_2, 1 + DEP = sum over m-tuples of pairwise disjoint nonempty row sets T_j of prod x_{ij}; hence deg_2 = a | PROVED |
| 10 | DEP: s_0 = m^2 - m + 1 | PROVED |
| 11 | DEP: m^2 - m + 1 <= bs_0 <= C_0 <= m^2 - 1; C_0 = 1, 3, 8 for m = 1, 2, 3; every 0-input has C(x) >= m(m+1)/2, attained | PARTIAL (C_0 exact for m <= 3 only) |
| 12 | SYM_k (n^k tensor symmetric): D = s = C_1 = n^k - n, C_0 = bs_0 = 2, s_0 = 1 (k >= 3) or 2 (k = 2), deg = sum over orbits, deg_2 = n^k - C(n+k-1, k); k = 3: deg = n^2(n-1) | PROVED |
| 13 | PERM_k (tensor is the unit tensor up to permutations in each mode): s_1 = C_1 = D = deg = N, C_0 = bs_0 = n^{k-1}, s_0 = 1, deg_2 = n^k - n + 1 | PROVED |
| 14 | Subspace membership 1_{V^perp}: D = s_1 = C_1 = |supp V|, deg = max weight in V, deg_2 = dim V, s_0 = max coordinate multiplicity, C_0 = spanning weight sigma(V) | PROVED |
| 15 | "T vanishes on X x Y x Z": with A, B, C the spans, D = |supp A||supp B||supp C|, deg_2 = dim A dim B dim C, C_0 = sigma(A)sigma(B)sigma(C) (sigma is multiplicative), s_0 = mu(A)mu(B)mu(C) | PROVED |
| 16 | "T has a nontrivial isotropic triple" is constant 1 unless n_1 = n_2 = n_3 = 1; cubic variant CUBZERO_n: constant for n >= 4, exact table for n <= 3 | PROVED |
| 17 | TTT_n (S contains a row, column or main diagonal of [n]^2): C_1 = n, s = bs = C = C_0 = 2n - 1, D = deg = n^2, deg_2 = n^2 / n^2 / n^2 - 1 / n^2 - 2 for n ≡ 1, 2, 3, 0 (mod 4) | PROVED |
| 18 | ROOK_{n,m} (contains a full row or column): C_1 = max(n,m), C_0 = n + m - 2, D = deg = deg_2 = nm | PROVED |
| 19 | COLL3_n on [n]^2: C_1 = 3, s = bs = C = C_0 = n^2 - g(n) with max(sqrt(2n), n^{2/3}/4) <= g(n) <= 2n (g = least maximal no-three-in-line set; the n^{2/3} bound uses geometric domination); g(3) = g(4) = 4; COLL3_3 evasive, deg = 9, deg_2 = 8 | PARTIAL (D open for n >= 4) |
| 20 | COLL3 and LINE on AG(2,q): evasive, deg = q^2; C_1 = 3 resp. q; C_0 = q^2 - (least complete arc) resp. max minimal blocking set; deg_2 = q^2 for q even; q = 3: C_0 = 5, deg_2 = 8 | PROVED |
| 21 | COLL_n on [n]^2 (n collinear points) equals TTT_n; COLL4_n: C_1 = 4, C_0 = n^2 - g_4(n); COLL4_4: C_0 = 7, D = 16, deg_2 = 14 | PROVED |
| 22 | RECT_{n,m} (grid set contains the 4 corners of an axis-parallel rectangle = bipartite C_4): C_1 = 4, s_0 = bs_0 = C_0 = (n-1)(m-1); deg = nm when n = m and under a prime condition; deg_2 = nm iff n, m both even | PROVED |

---

## Part I. Rank at most one

**Definitions.** A k-tensor is an array x in {0,1}^{[n_1] x ... x [n_k]}, N = n_1 ··· n_k, read over F_2. A *box* is a set A_1 x ... x A_k with every A_i nonempty. Over F_2 a tensor u_1 ⊗ ... ⊗ u_k with all u_i nonzero has support supp u_1 x ... x supp u_k, so **a tensor has rank <= 1 iff its support is empty or a box**, and rank exactly 1 iff its support is a box. RANK1_{n}(x) = [rank x <= 1], EXACT1_{n}(x) = [rank x = 1]. The format is *nondegenerate* if at least two n_i are >= 2 (otherwise every tensor is a vector and RANK1 ≡ 1). For a set P of cells, box(P) = π_1(P) x ... x π_k(P), the smallest box containing P. A *line* is a set of cells that agree in all coordinates but one; every subset of a line is a box or empty.

### Item 1 (PROVED). For a nondegenerate format, s(RANK1) = s_1 = bs = C = C_1 = D = N.

*Proof.* Let J be the all-ones tensor (a box). For any cell p, consider J - p. Each coordinate value v of direction i is still attained in J - p: pick j != i with n_j >= 2 (possible since two directions have size >= 2); the cell agreeing with p except in coordinate j lies in J - p. So box(J - p) = J ≠ J - p, and J - p is not a box. Thus all N cells are sensitive at J, s_1 = N, and N = s <= bs <= C <= D <= N. C_1 >= s_1 = N. ∎

### Item 2 (PROVED). For a nondegenerate format, s_0 = bs_0 = C_0 = 3.

*Proof.* A 0-input x is a nonzero tensor whose support (also called x) is not a box.

*Certificates.* A partial assignment fixing 1s on P and 0s on Z certifies f = 0 iff no box B satisfies P ⊆ B, B ∩ Z = ∅. Every box containing P contains box(P), so this holds iff P ≠ ∅ and Z ∩ box(P) ≠ ∅. With at most 2 fixed cells: either |P| <= 1 (then box(P) = P, disjoint from Z) or P has 2 cells and Z = ∅. So C(x) >= 3 for every 0-input.

For the upper bound, take p ∈ x and q ∈ box(x) \ x. Walk from p to q changing one coordinate at a time, each step staying inside box(x). The first cell on the walk outside x is a cell z ∉ x that differs from some p' ∈ x in exactly one coordinate i. Since z ∈ box(x), some p'' ∈ x has p''_i = z_i. Then z ∈ box({p', p''}), so {p' = 1, p'' = 1, z = 0} is a certificate of size 3. Hence C_0 = 3.

*Sensitivity.* Neighbours y = x ⊕ e_p with f(y) = 1 are of two kinds.
(a) Addition: y = x ∪ {p} = Y a box. If Y had at most one direction of size >= 2, Y would be a line and x ⊂ Y a box, which is false. So Y has two directions of size >= 2, and as in Item 1 the projections of Y - p are those of Y, so Y = box(x). **There is at most one addition neighbour.**
(b) Removal: y = x - {p} = Y a box. Suppose there are two, Y_1 = x - p_1 and Y_2 = x - p_2 with p_1 ≠ p_2, and put Z = x - {p_1, p_2} = Y_1 - p_2 = Y_2 - p_1. If Y_1 has two directions of size >= 2, then box(Z) = Y_1, and Z ⊆ Y_2 gives Y_1 ⊆ Y_2. Equal sizes give Y_1 = Y_2, but p_1 ∈ Y_2 \ Y_1, a contradiction. So Y_1 and (symmetrically) Y_2 are lines. If |Z| >= 2, two distinct cells of Z determine the line, so Y_1 and Y_2 lie on the same line L and x = Y_1 ∪ Y_2 ⊆ L is a box, a contradiction. Hence |Z| <= 1 and |x| <= 3.
Count: if |x| >= 4 there are at most 1 + 1 = 2 neighbours. If |x| = 2 there is no addition neighbour (a 3-cell box is a line, which would make x a box) and at most 2 removals. If |x| = 3, three removals would need every pair of x to lie on a line: p, q differ only in coordinate i and p, r only in coordinate j. If i = j, x is on a line. If i ≠ j, q and r differ in two coordinates. So there are at most 2 removals and at most 1 addition, and s_0 <= 3.
*Example with 3:* x = {p, p + e_i, p + e_j} (with i ≠ j, both directions of size >= 2, writing p + e_i for a change of coordinate i). Removing p + e_i or p + e_j leaves a 2-cell line, and adding p + e_i + e_j gives a 2 x 2 box. So s_0 = 3, and 3 = s_0 <= bs_0 <= C_0 = 3. ∎

*Check (2 x 2, f = [ad = bc]).* x = [[1,1],[1,0]]: flipping (2,2), (1,2) or (2,1) gives rank 1, while flipping (1,1) gives [[0,1],[1,0]] of rank 2. So s_0 = 3. The certificate {x_11 = 1, x_22 = 1, x_12 = 0} has size 3 and works on every input that contains it, since then the determinant is x_11 x_22 + x_12 x_21 = 1.

### Item 3 (PROVED). deg(RANK1) = N for nondegenerate formats.

*Proof.* E = 1 + Σ_{boxes} (-1)^{|A_1|···|A_k|}. A product is odd iff every |A_i| is odd. Direction i has 2^{n_i} - 1 nonempty sets, 2^{n_i - 1} of them of odd size. Writing P = ∏ 2^{n_i - 1}, E = 1 + ∏(2^{n_i} - 1) - 2P. If n_i = 1 the factors are 1 and 1. If n_i >= 2 then 2^{n_i} - 1 >= (3/2)2^{n_i - 1}. With at least two such i, ∏(2^{n_i} - 1) >= (9/4)P, so E >= 1 + P/4 > 0. ∎
*Check:* 2 x 2 gives E = 1 + 9 - 8 = 2. Directly: 1 (zero) - 4 (singletons) + 4 (dominoes) + 1 (J) = 2. For 2 x 2 x 2, E = 1 + 27 - 16 = 12.

### Item 4 (PROVED). deg_2(RANK1) = N - max_i n_i, for every format (degenerate ones included). Also C(0) = N - max_i n_i.

*Proof.* By the Möbius formula, coef(T) ≡ 1 + #{boxes ⊆ T} (mod 2). Write a box as A_1 x B with B a box in the remaining directions. For fixed B the admissible A_1 are the nonempty subsets of r(B) = {c : {c} x B ⊆ T}, giving 2^{r(B)} - 1 ≡ [r(B) >= 1]. So

coef(T) ≡ 1 + |∪_c Boxes(T_c)| (mod 2),

where T_c is the slice {w : (c, w) ∈ T} and Boxes(S) is the set of boxes contained in S.

*Upper bound.* If some slice T_c is the full product, the union is the set of all boxes, of odd size ∏_{i>=2}(2^{n_i} - 1), and coef(T) = 0. By symmetry the same holds in every direction. So coef(T) = 1 forces the complement M of T to meet every axis-parallel hyperplane {x_i = c}, and |M| >= max_i n_i.

*Lower bound.* Let n_1 = max n_i, choose surjections σ_j : [n_1] → [n_j], and put M = {(c, σ_2(c), ..., σ_k(c))}, of size n_1. Then T_c is the full product minus the single point m_c, so Boxes(T_c) is the set of boxes avoiding m_c. The union is the set of boxes not containing every m_c. A box containing all m_c contains their box, which is the full product (σ_j surjective). So the union has ∏(2^{n_j} - 1) - 1 elements, an even number, and coef(T) = 1.

*C(0).* A certificate for the zero tensor leaves a set U free. If U contains two cells not on a common line, setting exactly those to 1 gives a non-box. So U lies in a line, and |U| <= max n_i is attained. ∎
*Checks:* 2 x 2 gives deg_2 = 2, matching f = 1 + ad + bc over F_2. For 2 x 2 x 2 take M = {111, 222}: the boxes avoiding both number 27 - 8 - 8 + 1 = 12, plus the zero tensor makes 13, which is odd. So deg_2 = 6.

### Item 5 (PROVED). EXACT1 (rank exactly 1).

The zero tensor is a 0-input whose every flip gives a single cell, a box, so s_0 = N, C_0 = N and D = N. At J (nondegenerate format) every flip gives a non-box (Item 1), so s_1 = C_1 = N. E = ∏(2^{n_i} - 1) - 2P is odd minus even, so it is nonzero and deg = N. The number of 1-inputs, ∏(2^{n_i} - 1), is odd, so deg_2 = N. (In degenerate formats EXACT1 is OR, consistent with all of this except s_1.) ∎

---

## Part II. Slice predicates of 3-tensors

A 3-tensor is viewed as m slices X_1, ..., X_m ∈ F_2^a (a = n_1 n_2 bits per slice, m = n_3), N = am.

### Item 6 (PROVED). EQSL(X) = [X_1 = ... = X_m], m >= 2.

EQSL = AND_a ∘ AllEq_m, where AllEq_m is evaluated on the m bits of one position (the "fibre").
- At the zero tensor every flip breaks a fibre, so s_1 = C_1 = s = D = N.
- C_0 = 2: two unequal bits of one fibre form a certificate, and one bit cannot certify.
- s_0: a flip changes one fibre, so it helps only when exactly one fibre is bad. A bad fibre with w ones (1 <= w <= m-1) becomes constant after one flip iff w = 1 or w = m - 1; both hold only if m = 2. So s_0 = 2 for m = 2 and s_0 = 1 for m >= 3. bs_0 = 2: for the fibre (1, 0, ..., 0) the blocks {1} and {2, ..., m} both fix it, and bs_0 <= C_0 = 2.
- Degrees: AllEq_m = ∏x_i + ∏(1 - x_i). Its top coefficient is 1 + (-1)^m, and the coefficient of each (m-1)-subset monomial is ±1. So deg(AllEq_m) = m (m even) or m - 1 (m odd), and over F_2 deg_2 = m - 1. A product of polynomials on disjoint variable sets has degree equal to the sum, so deg = a·deg(AllEq_m) and deg_2 = a(m-1). ∎
*Check:* a = 1, m = 2 gives f = 1 - x - y + 2xy (deg 2) and f = 1 + x + y over F_2 (deg_2 1).

### Item 7 (PROVED; known, tribes-type). ZSL(X) = [some X_j = 0].

C_1 = a (fix a zero slice). C_0 = m (one 1 per slice). s_1 = a: take X_1 = 0 and all other slices of weight >= 2. s_0 = m: all slices of weight 1. Monotonicity in the complemented variables gives bs = s on each side. D = N by the adversary that answers 0 unless the query is the last unread bit of its slice. deg = N and deg_2 = N, because f = 1 + ∏_j (1 + ∏_i (1 + x_{ij})) contains the full monomial with coefficient ±1. ∎

### DEP_{a,m}(X) = [X_1, ..., X_m linearly dependent over F_2], 1 <= m <= a (for m > a it is ≡ 1). Equivalently, the a x m matrix with columns X_j is not of full column rank.

### Item 8 (PROVED). s = s_1 = bs = C = C_1 = D = deg = N.

*Sensitivity.* For m = 1 the function is NOR and the claim is clear. For m >= 2 choose c_1, ..., c_{m-1} linearly independent in the even-weight subspace (dimension a - 1 >= m - 1) and put c_m = c_1 + ... + c_{m-1}. The kernel is spanned by λ = (1, ..., 1), and the column space U consists of even-weight vectors, so it contains no unit vector. Flip (i, j): the other columns are independent (any dependency among them would be a kernel vector with λ_j = 0) and span U, while the new column c_j + e_i ∉ U because c_j ∈ U and e_i ∉ U. So every flip produces full rank, s_1 = N, and everything up to D equals N.

*Degree.* Let I_m = Σ over independent tuples of (-1)^{wt}. For a subspace U, Σ_{c ∈ U} (-1)^{wt c} equals |U| if U lies in the even-weight space Ev and 0 otherwise. Hence Σ_{c ∉ U} (-1)^{wt c} = -|U|·[U ⊆ Ev], and summing over the last column gives I_m = -2^{m-1}·#{independent (m-1)-tuples in Ev} = -2^{m-1} ∏_{i=0}^{m-2} (2^{a-1} - 2^i). This is nonzero for m <= a, so E(DEP) = -I_m ≠ 0 and deg = N. ∎
*Check:* a = m = 2: the six invertible 2 x 2 matrices have weights 2, 2, 3, 3, 3, 3, so I_2 = 2 - 4 = -2 = -2·(2 - 1).

### Item 9 (PROVED). F_2-polynomial of independence; deg_2(DEP) = a.

For column supports T = (T_1, ..., T_m), T_j ⊆ [a], let N(T) = #{independent tuples with c_j ∈ F_2^{T_j}}.

**Lemma.** N(T) ≡ 1 (mod 2) iff the T_j are nonempty and pairwise disjoint.
*Proof (induction on m).* For m = 1, N = 2^{|T_1|} - 1. For m >= 2, N(T) = Σ over independent (c_1, ..., c_{m-1}) of 2^{|T_m|} - |F^{T_m} ∩ U|, where U is their span. This term is 0 if T_m = ∅. Otherwise it is odd iff F^{T_m} ∩ U = 0, since the intersection is a subspace whose size is a power of 2. Now F^{S} ∩ U = 0 holds iff the projections π(c_j) that delete the coordinates in S are independent, and π(c_j) ranges over F^{T_j \ S} with fibres of size 2^{|T_j ∩ S|}. So with S = T_m, N(T) ≡ [T_m ≠ ∅]·∏_{j<m} 2^{|T_j ∩ T_m|}·N(T_1 \ T_m, ..., T_{m-1} \ T_m). This is 0 mod 2 unless every T_j is disjoint from T_m, in which case it equals N(T_1, ..., T_{m-1}). ∎

By the Möbius formula, over F_2:

**1 + DEP_{a,m}(x) = Σ over (T_1, ..., T_m) pairwise disjoint and nonempty of ∏_j ∏_{i ∈ T_j} x_{ij}.**

The largest such monomial has Σ|T_j| = a (partition [a] into m nonempty blocks, possible since m <= a), so deg_2 = a. For a = m this recovers det = per over F_2. ∎ *Check:* a = 3, m = 2. For T_1 = {1,2}, T_2 = {3} (disjoint) the count is 3·1 = 3, which is odd. For the overlapping supports T_1 = {1,2}, T_2 = {2,3} it is 3·3 - 1 = 8 (the one excluded pair has c_1 = c_2 = e_2), which is even, as the lemma predicts. So deg_2(DEP_{3,2}) = 3.

### Item 10 (PROVED). s_0(DEP_{a,m}) = m^2 - m + 1.

Let X have independent columns c_j and column space W. Flipping (i, j) makes the columns dependent iff there is μ with μ_j = 1 and Σ μ_l c_l = e_i (a dependency must use the new column, since the old ones are independent). This holds iff e_i ∈ W and the coordinate vector λ^{(i)} of e_i in the basis (c_l) has λ^{(i)}_j = 1. So s(X) = Σ_{i : e_i ∈ W} wt(λ^{(i)}). The λ^{(i)} are independent vectors of F_2^m, at most m of them, and at most one of weight m. Hence s(X) <= m + (m-1)^2. Equality: the vectors 1, 1 + e_1, ..., 1 + e_{m-1} are independent, because 1 + (1 + e_j) = e_j. Let Λ be the matrix with these rows. Take the top m x m block of X to be (Λ^T)^{-1} and the rest 0. Then W = span(e_1, ..., e_m) with these coordinate vectors. ∎ (For a = m this is the maximum weight of an invertible matrix, n^2 - n + 1, which is the number of ones in adj(X) = X^{-1}.)

### Item 11 (PARTIAL). Certificates for independence.

**Reformulation.** A set F of fixed entries certifies the independence of X iff, writing F_r for the fixed columns of row r, for every nonzero s ∈ F_2^m there is a row r with supp(s) ⊆ F_r and ⟨X_r|_{F_r}, s⟩ = 1.
*Proof.* If some s fails, then for each row r with a free entry in supp(s), set one such free entry so that the row's sum over supp(s) is 0. Every other row already sums to 0 over supp(s). Then Σ_{j ∈ supp s} c_j = 0. Conversely the covering row witnesses Σ_{supp s} c_j ≠ 0 in every completion. ∎ The cost of the certificate is Σ_r |F_r|.

(a) **Every 0-input has C(X) >= m(m+1)/2, and this is attained.** *Lower bound, by induction on m.* The case m = 1 is clear. The vector s = 1 needs a row r_0 with F_{r_0} = [m] and odd weight; pick j with X_{r_0 j} = 1. Given s' ∈ F_2^{[m]-j} nonzero, put s'' = s' + ⟨X_{r_0}, s'⟩e_j. Then r_0 does not cover s'', so some row r ≠ r_0 does. Define new rows on [m] - j by F'_r = F_r - j and w_r = (X_r + X_{rj}X_{r_0})|_{F'_r} (with X_{rj} := 0 if j ∉ F_r). Then ⟨w_r, s'⟩ = ⟨X_r, s''⟩ = 1, so the new rows form a cover for m - 1 of cost at most cost - m. Induction gives cost >= m + m(m-1)/2. *Attained* by the unit lower-triangular X, fixing the diagonal and the zeros above it.

(b) **m^2 - m + 1 <= bs_0 <= C_0 <= m^2 - 1 for m >= 2.** The lower bound comes from Item 10. *Upper bound:* the rows span F_2^m, so some row u_1 has odd weight. Extend it to m - 1 independent rows u_1, ..., u_{m-1} and fix them completely (cost m(m-1)). These cover every s outside a line {0, k}, and k ≠ 1 because ⟨u_1, 1⟩ = 1. A row w with ⟨w, k⟩ = 1 exists and is not among the u_i; fix it on supp(k) (cost <= m - 1).

(c) **C_0 = 1, 3, 8 for m = 1, 2, 3 (any a >= m).** m = 1 is NOR. For m = 2 the bounds of (b) meet. For m = 3 the bound (b) gives <= 8. For >= 8 take rows 110, 011, 111 (zero rows elsewhere), which is invertible. Even allowing every row to be reused, a cover needs (full, 111) to cover s = 111, at cost 3. The remaining vectors 110, 011, 101 have weight 2. A size-2 set covers at most one of them, and a full row covers at most two (110 and 011 cover two each, 111 none). So they cost at least 3 + 2, and the total is >= 8. ∎
*Check:* in this 3 x 3 example the free entry of the optimal certificate is (row 011, column 3). Flipping it gives rows 110, 010, 111, which are still independent.

---

## Part III. Symmetry and permutation predicates

### Item 12 (PROVED). SYM_{n,k}(T) = [T_{i_1...i_k} is invariant under permuting indices], k >= 2, n >= 2.

The cells split into S_k-orbits. SYM = AND over orbits O of AllEq_{|O|}. The orbits of size 1 are the n constant tuples, which are irrelevant variables. Every other orbit has size k!/∏(multiplicities)!, which is >= 3 when k >= 3 and exactly 2 when k = 2.
- At the zero tensor every relevant bit is sensitive, so s = s_1 = C_1 = D = n^k - n.
- C_0 = bs_0 = 2, and s_0 = 1 (k >= 3) or 2 (k = 2), by Item 6 applied to one orbit.
- deg = Σ_O d(|O|) with d(t) = t for t even and t - 1 for t odd. deg_2 = Σ_O (|O| - 1) = n^k - #orbits = **n^k - C(n+k-1, k)**.
- k = 3: there are n(n-1) orbits of size 3 and C(n,3) of size 6, so **deg = 2n(n-1) + 6C(n,3) = n^2(n-1)** and deg_2 = n^3 - C(n+2, 3). k = 2: deg = n(n-1) and deg_2 = C(n,2).
*Check:* n = 2, k = 3 has two orbits of size 3, so deg = 4 = n^2(n-1) and deg_2 = 4 = 8 - C(4,3). ∎

### Item 13 (PROVED). PERM_{n,k}(T) = 1 iff supp T is a *permutation array*: n cells whose k coordinate projections are all bijections onto [n]. Equivalently T is the unit tensor Σ_i e_i^{⊗k} after independent permutations of the k modes. N = n^k, n >= 2, k >= 2.

- **s_1 = C_1 = D = N:** any flip at a 1-input changes the number of cells.
- **s_0 = 1:** two distinct permutation arrays P, Q have |P \ Q| >= 2, because n - 1 common cells determine the last one. So |P Δ Q| >= 4, and no input has two 1-neighbours.
- **C_0 = bs_0 = n^{k-1}.** *Upper bound:* a 0-input either has two 1s agreeing in some coordinate (certificate of size 2), or its 1s form a partial permutation array with at most n - 1 cells. In the second case some value c is unused in direction 1, and the n^{k-1} zeros of the slice {x_1 = c} certify, since every permutation array meets every slice. *Lower bound at the zero tensor:* each cell lies in (n-1)!^{k-1} of the n!^{k-1} arrays, so fewer than n^{k-1} fixed zeros miss some array. *Blocks:* the n^{k-1} arrays {(i, i + a_2, ..., i + a_k) mod n} for (a_2, ..., a_k) ∈ Z_n^{k-1} are pairwise disjoint, so bs_0 >= n^{k-1}.
- **deg = N:** E = (-1)^n n!^{k-1} ≠ 0.
- **deg_2 = n^k - n + 1.** coef(T) = #{arrays ⊆ T} mod 2. *Upper bound:* if two slices T_c, T_{c'} of direction 1 are equal, swapping the remaining coordinates of the cells with x_1 = c and x_1 = c' is a fixed-point-free involution on the arrays inside T, so the count is even. So the n complement slices must be distinct subsets; at most one is empty, and the complement has >= n - 1 cells. *Lower bound:* for T = all minus {(j, ..., j) : j < n}, inclusion–exclusion gives #arrays = Σ_{S ⊆ [n-1]} (-1)^{|S|}(n - |S|)!^{k-1}. Only S = [n-1] contributes an odd term, so the count is odd. ∎
*Checks:* n = 2, k = 2: PERM = x_11 x_22 (1+x_12)(1+x_21) + x_12 x_21 (1+x_11)(1+x_22). The degree-4 coefficient is 1 + 1 = 0 and every degree-3 monomial has coefficient 1, so deg_2 = 3 = 4 - 2 + 1. For k = 2 the formula is the maximum number of ones in an invertible n x n F_2-matrix. For n = 2, k = 3 the 4 arrays are the antipodal pairs of the cube; deleting one cell leaves 3, so deg_2 = 7.

---

## Part IV. Multilinear-form predicates

### Item 14 (PROVED). Subspace membership.

Let V ⊆ F_2^N be a subspace and f(x) = [⟨v, x⟩ = 0 for all v ∈ V] = 1_{V^⊥}. Let N' = |supp V|. For a coordinate i, let φ_i ∈ V* be v ↦ v_i. Define μ(V) = max_{φ ≠ 0} #{i : φ_i = φ} (the largest number of equal nonzero columns of a generator matrix), and σ(V) = the least w such that the vectors of V of weight <= w span V.
(a) **D = s_1 = bs_1 = C_1 = N'.** At any 1-input, flipping i leaves V^⊥ iff e_i ∉ V^⊥ iff i ∈ supp V. A certificate must fix all of these coordinates, and coordinates outside supp V are irrelevant. *Adversary for D:* the consistent set A = {x : x|_Q = answers} is an affine subspace. Keep A ∩ V^⊥ ≠ ∅ by answering each query with a value taken by some point of A ∩ V^⊥. A ⊆ V^⊥ requires every unqueried coordinate to be irrelevant, so f stays undetermined until all N' relevant coordinates are read.
(b) **deg = max{wt v : v ∈ V}**, since f = |V|^{-1} Σ_{v ∈ V} ∏_{i ∈ supp v} (1 - 2x_i) is the Fourier expansion. **deg_2 = dim V = r:** f = ∏_{j<=r} (1 + ⟨b_j, x⟩) for a basis b_j, so deg_2 <= r. Restricting to an information set I (|I| = r, V → F_2^I bijective), with the other coordinates set to 0, gives the indicator of {0} in F_2^r, of degree r.
(c) **s_0 = μ(V):** x + e_i ∈ V^⊥ iff φ_i equals the syndrome functional v ↦ ⟨v, x⟩, and every nonzero functional is a syndrome.
(d) **C_0 = σ(V):** by the duality between restriction of V^⊥ and shortening of V, the minimum certificate of x is min{wt v : v ∈ V, ⟨v, x⟩ = 1}. Maximising over nonzero functionals φ: if the vectors of weight <= w span V, some such vector has φ = 1. If those of weight < σ span a proper subspace, a φ vanishing on it forces weight >= σ.
(e) μ(V) <= bs_0 <= σ(V). (Blocks B with Σ_{i ∈ B} φ_i = φ must each meet every v with φ(v) = 1.) ∎

### Item 15 (PROVED). "T vanishes on a product set."

f(T) = 1 iff T(x, y, z) = Σ T_{ijk} x_i y_j z_k = 0 for all (x, y, z) ∈ X x Y x Z. Since T(x, y, z) = ⟨T, x ⊗ y ⊗ z⟩ and span{x ⊗ y ⊗ z} = A ⊗ B ⊗ C, where A, B, C are the spans of X, Y, Z, Item 14 applies with V = A ⊗ B ⊗ C. Write a, b, c for their dimensions.
- **D = s_1 = C_1 = |supp A||supp B||supp C|**: the support of a tensor-product code is the product of the supports.
- **deg_2 = abc.** deg = max weight in A ⊗ B ⊗ C, which lies between maxwt(A)maxwt(B)maxwt(C) and N'. The lower bound can be strict: for A = B = the even code of length 3, the matrix with rows 110, 101, 011 lies in A ⊗ B and has weight 6 > 4.
- **s_0 = μ(A)μ(B)μ(C).** The coordinate functional at (i, j, k) is φ^A_i ⊗ φ^B_j ⊗ φ^C_k. Over F_2 a pure tensor with nonzero factors determines its factors (its support is supp × supp × supp).
- **C_0 = σ(A)σ(B)σ(C).** *Multiplicativity σ(A ⊗ B) = σ(A)σ(B):* "<=" because products of spanning low-weight vectors span. For ">=", choose φ_A, φ_B attaining σ and view v ∈ A ⊗ B as a matrix whose columns lie in A and whose rows lie in B. Applying φ_A to every column gives r ∈ B, and (φ_A ⊗ φ_B)(v) = φ_B(r). If this is 1 then wt(r) >= σ(B), and each column j with r_j = 1 has φ_A = 1, so it has weight >= σ(A). Hence wt(v) >= σ(A)σ(B), and induction handles three factors.
*Examples.* X = Y = Z = F_2^n: f = [T = 0], with σ = μ = 1, C_0 = s_0 = 1 and deg_2 = n^3. X = Y = Z = the even-weight vectors (n >= 3): C_0 = 8, s_0 = 1, deg_2 = (n-1)^3, D = n^3. X, Y, Z single vectors x, y, z: f is the parity of T over supp x × supp y × supp z, and every measure equals |x||y||z| except deg_2 = 1. ∎

### Item 16 (PROVED). Isotropic vectors.

(a) ISO(T) = [∃ nonzero x, y, z with T(x, y, z) = 0] is ≡ 1 unless n_1 = n_2 = n_3 = 1. If n_3 >= 2, fix nonzero x, y; the functional T(x, y, ·) has a nonzero kernel vector. The other modes are symmetric. When all n_i = 1, ISO = NOT.
(b) CUBZERO_n(T) = [∃ x ≠ 0 : T(x, x, x) = 0], with T ∈ F_2^{n x n x n}. Over F_2, T(x, x, x) = Σ_{∅ ≠ S, |S| <= 3} c_S x^S with c_S = ⊕{T_{ijk} : {i, j, k} = S}. This function vanishes only at 0 iff it equals OR_n = Σ_{S ≠ ∅} x^S, which needs c_S = 1 for all nonempty S. That is impossible for n >= 4, where |S| = 4 terms are needed, so **CUBZERO_n ≡ 1 for n >= 4**. For n <= 3, CUBZERO = NOT AND_S PAR(class S), where the classes partition [n]^3 into n classes of size 1, C(n,2) of size 6 and C(n,3) of size 6.
For n = 2 (N = 8) and n = 3 (N = 27): s = s_0 = bs = C = C_0 = D = deg = N; s_1 = bs_1 = C_1 = 6; deg_2 = number of classes = 3 (n = 2), 7 (n = 3). At an input where every class parity is 1 except one class of size 6, the 6 bits of that class are sensitive; a 1-certificate fixes one bad class; at a 0-input every bit is sensitive. The degrees are those of a product of disjoint parities. n = 1 is NOT. ∎

---

## Part V. Lines in grids and planes

Each function here is monotone in the set S. Minterms are the forbidden configurations, maxterms are the complements of maximal configuration-free sets, and s = bs = C = max(C_0, C_1).

**Inclusion–exclusion identity.** If f = OR over a family 𝓛 of sets L of AND_L, then E(f) = (-1)^{N+1} Σ_{∅ ≠ 𝓕 ⊆ 𝓛, ∪𝓕 = [N]} (-1)^{|𝓕|}, and the F_2-coefficient of T is #{∅ ≠ 𝓕 : ∪𝓕 = T} mod 2. (Proof: Σ_{x ⊇ U} (-1)^{|x|} = (-1)^N [U = [N]], and Σ_{x ⊆ T, x ⊇ U} 1 = 2^{|T \ U|}.)

### Item 17 (PROVED). TTT_n(S) = 1 iff S ⊆ [n]^2 contains a full row, a full column or one of the two main diagonals D_1, D_2.

- **C_1 = s_1 = n.**
- **C_0 = s_0 = bs_0 = 2n - 1, and s = bs = C = 2n - 1.** A maxterm is a minimal transversal X of the 2n + 2 lines. Minimality means every point of X owns a line (meets it alone). View X as a bipartite graph between rows and columns. A point owns its row (column) iff that row (column) vertex is a leaf. Points owning neither row nor column own a diagonal, so there are at most 2 of them. Edges at leaves number at most L, the number of leaves. L = 2n means a perfect matching (n points). L = 2n - 1 is impossible: the single non-leaf vertex, say a row v, would have degree d >= 2, while counting columns gives n = d + (n - 1). If L <= 2n - 3 then |X| <= 2n - 1. If L = 2n - 2 with 2n - 2 leaf edges, the two non-leaf vertices must be a row u and a column w, all leaf rows must hang on w and all leaf columns on u, and the only further edge is (u, w), so |X| <= 2n - 1. *Attained* by row n ∪ column n: (i, n) owns row i, (n, j) owns column j, (n, n) owns D_1, and D_2 is hit.
- **E and D.** Index covering families by missing rows A, missing columns B and a diagonal set Δ; covering means A x B ⊆ ∪Δ. With ε = [n odd]: Δ = ∅ contributes -1; Δ = {D_1} or {D_2} contribute -(n-1) each; Δ = {D_1, D_2} contributes -1 + (2n - ε) - 2(n - ε) + (n - ε)/2. The last term counts A = {i}, B = {i, n+1-i} and its transpose, and A = B = {i, n+1-i}; larger A x B is impossible because a column meets D_1 ∪ D_2 in at most 2 cells. The total is **Σ = (ε - 3n)/2 ≠ 0**, so **deg = D = n^2** (evasive).
- **deg_2.** coef(all) ≡ (3n - ε)/2, which is odd iff n ≡ 1, 2 (mod 4). For T = all minus a cell p, only lines avoiding p are allowed. Counting by the same method: if p is on no diagonal, the count is 1 + 3 + 3 + (2^α + 2^β - 1) with α, β ∈ {1, 2}, which is even. If p is on exactly one diagonal, the count is 1 + 3 = 4. If p is the centre (n odd), the count is 1. So for n odd deleting the centre gives deg_2 >= n^2 - 1, and for n even no single deletion works. For T = all minus {(1,1), (1,n)}, which kills row 1, columns 1 and n and both diagonals, the only covering family is rows 2..n together with columns 2..n-1, so the count is 1 and deg_2 >= n^2 - 2 always. Hence **deg_2 = n^2 (n ≡ 1, 2), n^2 - 1 (n ≡ 3), n^2 - 2 (n ≡ 0) mod 4.** ∎
*Checks:* n = 2: TTT_2 = [|S| >= 2] on 4 points, with E = 6 - 4 + 1 = 3 = (6 - 0)/2 and deg_2 = 4 (2^4 - 1 - 4 = 11 is odd). n = 3: counting line-free sets by size gives 1, 9, 36, 76, 78, 28, 2, so Σ(-1)^{|S|} = 4 = (9 - 1)/2. The two 6-sets are complements of {centre, two opposite corners}.

### Item 18 (PROVED). ROOK_{n,m}(S) = [S contains a full row or a full column], n, m >= 2.

C_1 = s_1 = max(n, m). C_0 = s_0 = bs_0 = n + m - 2: maxterms are minimal edge covers of K_{n,m}, which are star forests with at least 2 stars (one star cannot cover both sides), so they have n + m - #stars <= n + m - 2 edges; two stars attain this. The covering families are those with A = ∅ or B = ∅: their signed sum is -1, giving deg = D = nm, and their number is 2^n + 2^m - 1, which is odd, giving deg_2 = nm. ∎

### Item 19 (PARTIAL). COLL3_n(S) = [S ⊆ [n]^2 contains three points collinear in R^2], n >= 3.

- **C_1 = s_1 = bs_1 = 3.**
- **C_0 = s_0 = bs_0 = s = bs = C = n^2 - g(n)**, where g(n) is the least size of an inclusion-maximal set with no three collinear points. (The certificate of a 0-input x has size n^2 - max{|y| : y ⊇ x line-free}, and the minimum of this over x is attained at a smallest maximal set.) This minimum is the "geometric domination" version of the no-three-in-line problem, which has been studied in the literature.
- **sqrt(2n) < g(n) <= 2n.** The upper bound holds because a maximal set has at most 2 points per row. For the lower bound, each of the C(g, 2) lines through two points covers at most n - 2 further grid points, so C(g, 2)(n - 2) >= n^2 - g >= n(n - 2), giving g(g-1)/2 >= n.
- **A stronger lower bound from geometric domination.** A maximal no-three-in-line set S is a geometric dominating set of the grid: every grid point outside S is collinear with two points of S. Hence g(n) >= D_n, the geometric domination number, and D_n = Ω(n^{2/3}) (Aichholzer–Eppstein–Hainzl, arXiv 2203.13170; see also [DiscreteGeometry/T4-1](../DiscreteGeometry/T4-1.md) in this repository, which gives n^{2/3}/4 <= D_n <= 1700 n^{2/3}). So C_0(COLL3_n) <= n^2 - n^{2/3}/4. Since a minimum dominating set need not be line-free, this does not give an upper bound on g(n) better than 2n.
- **g(3) = g(4) = 4, so C_0(COLL3_3) = 5 and C_0(COLL3_4) = 12.** The lower bounds come from the counting inequality (3·2/2 < 9 - 3 and 4·3 < 16 - 3 fail at g = 3). The four corners attain 4: for n = 4 their 6 lines are the 4 sides and 2 diagonals, which cover the other 12 points exactly once.
- n = 3: COLL3_3 = TTT_3 (Item 21), so it is evasive with deg = 9 and deg_2 = 8.
- n = 4: the dihedral group of the square (a 2-group) fixes exactly 4 line-free sets (∅, the corners, the inner 2 x 2 block, and the 8 edge-midpoints forming a convex octagon), so the number of line-free sets is even and deg_2(COLL3_4) <= 15.
- **D for n >= 4: open.** Only D >= C_0 >= n^2 - 2n is proved. ∎

### Item 20 (PROVED). Affine planes AG(2, q).

COLL3_q(S) = [S ⊆ F_q^2 has three collinear points] (q >= 3), LINE_q(S) = [S contains an affine line] (q >= 2).
- **Both are evasive with deg = q^2.** The translation group is a transitive p-group of order q^2 that preserves the function, f(∅) = 0 and f(all) = 1, so by the mod-p orbit lemma E ≡ ±1 (mod p).
- **For q even, deg_2 = q^2**, because #1-inputs ≡ f(0) + f(1) = 1 (mod 2).
- C_1 = 3 for COLL3_q and q for LINE_q.
- C_0(COLL3_q) = q^2 - k(q), where k(q) is the least size of a complete arc (cap) of AG(2, q), with sqrt(2q) < k(q) <= q + 2. The lower bound is the counting argument; the upper bound holds because affine arcs are projective arcs. (Smallest complete arcs are a classical topic.)
- C_0(LINE_q) is the largest minimal blocking set of AG(2, q), which is >= 2q - 1 (two intersecting lines form a minimal blocking set; removing the intersection point unblocks the other lines through it).
- **q = 3 (LINE_3 = COLL3_3 = the cap-set indicator in dimension 2):** C_0 = 5. A 3-cap covers at most 3 of the 6 other points, and every 4-cap is complete: for {00, 01, 10, 11}, the third points 02, 12, 20, 21, 22, 22 cover all 5. Caps by size number 1, 9, 36, 72, 54, so E = 10 ≡ 1 (mod 3). #1-inputs = 512 - 172 = 340 is even; caps through a point number 513/9 = 57, so caps avoiding it number 115, which is odd. Hence **deg_2 = 8**. ∎

### Item 21 (PROVED). COLL_n on [n]^2 equals TTT_n; COLL4.

A line containing n points of [n]^2 has primitive step (a, b) with (n - 1)max(|a|, |b|) <= n - 1, so it is a row, a column or a main diagonal. Hence "n collinear points" = TTT_n, so **COLL3_3 = TTT_3** and **COLL4_4 = TTT_4**.
COLL4_4: C_0 = 7, D = 16, deg = 16, deg_2 = 14 (n = 4 ≡ 0). The smallest maximal no-four-in-line set of [4]^2 has 9 points, for example the block [3]^2.
COLL4_n (n >= 4): C_1 = 4, and C_0 = s = bs = n^2 - g_4(n), where g_4(n) is the least maximal no-four-in-line set. Since every 4-collinear completion needs a line with 3 points of the set, (g_4(g_4 - 1)/6)(n - 3) >= n^2 - g_4 and g_4 <= 3n. ∎

### Item 22 (PROVED). RECT_{n,m}(S) = [S ⊆ [n] x [m] contains (a,b), (a,d), (c,b), (c,d) with a ≠ c, b ≠ d], n, m >= 2, i.e. the bipartite graph S contains C_4.

- **C_1 = s_1 = bs_1 = 4.**
- **C_0 = s_0 = bs_0 = (n-1)(m-1).** C_0 = nm - (least maximal C_4-free graph). A maximal C_4-free graph has no isolated vertex (an edge at an isolated vertex closes no cycle) and is connected (an edge between components closes no cycle), so it has >= n + m - 1 edges. The double star (row 1 full, column 1 full) is C_4-free, and adding (i, j) with i, j >= 2 closes (i,1)(1,1)(1,j)(i,j), so it is maximal with n + m - 1 edges. (The Zarankiewicz number z(n, m; 2, 2) is the size of the largest 0-input, not C_0.) Hence s = bs = C = max(4, (n-1)(m-1)).
- **deg_2 = nm iff n and m are both even.** Let F(n, m) be the number of C_4-free graphs, which is ≡ #1-inputs (mod 2). The row swap (1 2) is an involution whose fixed graphs have N(1) = N(2) of size <= 1, so F(n, m) ≡ (m + 1)F(n - 2, m). With F(0, m) = 1, F(1, m) = 2^m and symmetry, F is odd iff n and m are both even.
- **deg (hence D) = nm whenever some prime p and r ∈ {0, 2} satisfy p | n - r, with p odd and p ∤ m - 1, or p = 2 and m even (or the same with n, m exchanged).** In particular **deg(RECT_{n,n}) = n^2 for all n >= 2**. *Proof:* let Z_p cyclically permute p rows. The fixed graphs have those rows equal to a common A with |A| <= 1, so E(n, m) ≡ (1 + (-1)^p m)E(n - p, m) (mod p). Also E(0, m) = 1 and, from the column generating function, E(2, m) = (-1)^m + m(-1)^{m-1} = (-1)^m(1 - m). For n = m take p | n: if p is odd then p ∤ n - 1, and if p = 2 then m is even. (D = nm for every n, m is known: Yao's theorem on monotone bipartite graph properties.)
*Checks:* RECT_{2,2} = AND_4. RECT_{2,m} has E = ±(1 - m) ≠ 0 for m >= 2. F(2,3) = 4·1 is even, so deg_2(RECT_{2,3}) < 6. ∎

---

## Open questions

1. **C_0(DEP_{a,m}) for m >= 4:** is it m^2 - 1? It is known to lie in [m^2 - m + 1, m^2 - 1], with equality at the top for m = 2, 3. What is bs_0(DEP) for m >= 3?
2. **Is COLL3_n on [n]^2 evasive for every n >= 4?** Equivalently, does a nonzero Euler characteristic hold for the complex of no-three-in-line sets, or does some other adversary work? What is deg_2(COLL3_n)?
3. **g(n):** determine the least maximal no-three-in-line set of [n]^2, which lies between sqrt(2n) and 2n; what is its order of growth, and what is g(5)? (The counting bound gives g(5) >= 5.)
4. **deg(RECT_{n,m}) and deg_2(RECT_{n,m})** for the remaining pairs, for example (3, 4): is E(3, 4) ≠ 0? What is deg_2 when n or m is odd?
5. **Largest minimal blocking set of AG(2, q)**, which equals C_0(LINE_q), for q >= 4.
6. **deg for "T vanishes on A x B x C":** is it the maximum weight of A ⊗ B ⊗ C, and does it have a formula in terms of A, B, C? Is bs_0 = σ(A)σ(B)σ(C)?
7. **deg_2(COLL3_q) on AG(2, q) for odd q >= 5.**
