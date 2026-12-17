# Evasiveness of linear-algebraic invariants of tensors over F_2

## Setting and notation

A *format* is n = (n_1, ..., n_k) with all n_i >= 1; V = F_2^{n_1} ⊗ ... ⊗ F_2^{n_k} is the space of k-tensors, N = n_1 ··· n_k, and the N input bits are the entries x_c, c = (c_1, ..., c_k) a cell. G = GL_{n_1}(F_2) x ... x GL_{n_k}(F_2) acts by g·x = (g_1 ⊗ ... ⊗ g_k)x. A Boolean function f on V is *invariant* if f(g·x) = f(x) for all g; equivalently its 1-set F = f^{-1}(1) is a union of G-orbits. Write e_c = e_{c_1} ⊗ ... ⊗ e_{c_k} (unit tensor), J the all-ones tensor, R1 the set of rank-one tensors a_1 ⊗ ... ⊗ a_k (all a_i ≠ 0). R1 is one G-orbit and contains J and every e_c. A *flip* of x at c is x + e_c. |x| is the Hamming weight, ⟨y, x⟩ = Σ_c y_c x_c, and x(a_1, ..., a_k) = ⟨a_1 ⊗ ... ⊗ a_k, x⟩ is the multilinear form of x.

Measures: D (decision-tree depth; *evasive* means D = N), s, s_0, s_1, deg (real degree), deg_2 (F_2-degree). E(f) = Σ_{x ∈ F} (-1)^{|x|} is the *signed count*; deg f = N iff E(f) ≠ 0, and deg_2 f = N iff |F| is odd. For an orbit O, σ(O) = Σ_{x∈O} (-1)^{|x|}.

Flattenings. For a mode i, x_(i) is the n_i x (N/n_i) matrix of x. Its column space U_i(x) ⊆ F_2^{n_i} is the *mode-i span*, its row space R_i(x) ⊆ ⊗_{j≠i} F_2^{n_j} is the *mode-i slice space*, and ρ_i(x) = dim U_i = dim R_i. The *multilinear rank* is ρ(x) = (ρ_1, ..., ρ_k). Always x ∈ U_1 ⊗ ... ⊗ U_k and R_i ⊆ ⊗_{j≠i} U_j. A subspace of F_2^m is *unit-free* if it contains no standard basis vector e_j; E_m = {v : |v| even} is unit-free. q-binomials [m choose j] are taken at q = 2.

**Driving question.** Is every nonconstant invariant f evasive?

## Results table

| # | Statement | Status |
|---|---|---|
| 1 | k = 2 (m x n matrices, G = GL_m x GL_n): every nonconstant invariant property has s = N and deg = N; in particular it is evasive | PROVED |
| 2 | Fourier transfer: the Fourier coefficient of an invariant f is constant on G-orbits; E(f) = Σ_{x∈F} (-1)^{x_{1...1}}; σ(O) = \|O\| Φ(x) / \|R1\| with Φ(x) = Σ_{a_i ≠ 0} (-1)^{x(a_1,...,a_k)} | PROVED |
| 3 | Every nonconstant invariant f has deg f >= N Π_i 2^{n_i-1}/(2^{n_i}-1) > N/2^k; if moreover deg f < N then deg f >= (3/2) N Π_i 2^{n_i-1}/(2^{n_i}-1) | PROVED |
| 4 | Sylow parity: \|F\| ≡ f(0) + f(R1) (mod 2) in every format. Hence deg_2 f = N iff f(0) ≠ f(R1), and then E(f) is odd, deg = D = N. This extends Rivest–Vuillemin (which applies only when every n_i is a power of 2, and then covers exactly f(0) ≠ f(J)) to all formats | PROVED |
| 5 | Flip–rank lemma (any k): if U_j(x) is unit-free for every j in a set D with \|D\| >= 2, every flip raises ρ_i by exactly one for i ∈ D and does not lower ρ_i for i ∉ D. Every orbit with \|{i : ρ_i < n_i}\| >= 2 contains such an x | PROVED |
| 6 | k = 3, all n_i >= 2: every nonconstant invariant property that depends only on the multilinear rank has s = N (so s = bs = C = D = N). This covers [ρ <= r] (s_1 = N), conciseness (s_0 = N), slice rank <= 1, and every Boolean combination of flattening-rank conditions | PROVED |
| 7 | Orbit indicators: for every orbit O whose multilinear rank ρ has at least two non-full coordinates, s(1_O) = N; more generally s(f) = N whenever f is constant on the stratum ρ(x) = ρ + 1_D and f(O) differs from that constant | PROVED |
| 8 | Classification of the GL_2 x GL_2 x GL_n orbits on 2 x 2 x n tensors (11 types, n >= 4), with sizes and signed counts as polynomials in q = 2^n | PROVED |
| 9 | 2 x 2 x n, every n >= 1: every nonconstant invariant property is evasive; each one has s = N or deg = N. The properties with s < N are exactly identified by the proof up to three families, each with E ≠ 0 | PROVED |
| 10 | Complete tables for 2 x 2 x 2 (8 orbits, 254 nonconstant properties) and 2 x 2 x 3 (10 orbits, 1022 properties): all evasive; the properties with deg < N are listed | PROVED |
| 11 | Tensor rank on 2 x 2 x n (q = 2^n): E(rank <= 2) = (q-2)(6q-17) ≠ 0 (n >= 2), E(rank <= 3) = (q-2)(q-4)(q-8) ≠ 0 (n >= 4); deg = N, and s_1 = N for n >= 3 | PROVED |
| 12 | 2 x 2 x n: σ(B1) + σ(B2) + σ(G) + σ(H2) = 0 identically (n >= 3), so B1 ∪ B2 ∪ G ∪ H2 is an evasive invariant property with deg < N for every n >= 3. For n >= 9 a union has deg < N iff its signed-count polynomial vanishes identically; that this one (and its complement) is the only such union is enumeration-only | PARTIAL |
| 13 | Slice formula: for k = 3, E(F) = Σ_R t(R) over the mode-1 slice spaces R of F, with t(0) = 1 and t(R) = 2^{d(d-1)/2} Π_{i=1}^{d-1}(2^{n_1-i}-1) · (2^{n_1}[R ⊆ Ev] - 1), d = dim R | PROVED |
| 14 | Closed Möbius formula for the signed count of every multilinear-rank stratum E(ρ(x) = ρ) and threshold E(ρ(x) <= r) of 3-tensors | PROVED |
| 15 | Dichotomy conjecture: every nonconstant invariant property of k-tensors over F_2 has s = N or deg = N (hence is evasive) | OPEN (proved for k = 2, for 2 x 2 x n, for multilinear-rank properties and for f(0) ≠ f(R1); no counterexample in 2 x 3 x 3) |

---

## 1. Matrices: the base case

**Theorem 1.** Let f be a nonconstant GL_m x GL_n-invariant function of m x n matrices over F_2. Then s(f) = mn and deg f = mn. Hence s = bs = C = D = deg = N.

*Proof.* Orbits are the rank classes, so f = φ(rank) and, with μ = min(m, n), φ is nonconstant on {0, ..., μ}. Let r_0 be the least r with φ(r) ≠ φ(r+1); 0 <= r_0 < μ.

*Sensitivity.* As in the companion package ExactQueryComplexity (MatricesOverF2, Theorem 4), choose A of rank r_0 with column space inside E_m and row space inside E_n (possible since r_0 <= μ - 1). By the rank-one update lemma every flip A + E_ij has rank r_0 + 1, so all mn bits are sensitive at A.

*Degree.* Let σ(k) be the signed count of rank-k matrices and P(r) = Σ_{k<=r} σ(k). By the companion package (MatricesOverF2, Theorem 2), P(r) = 2^r N(m-1, n-1, r) for r < μ, where N(a, b, r) is the number of a x b matrices of rank r; and P(μ) = Σ_A (-1)^{|A|} = 0. Abel summation gives

E(f) = Σ_k φ(k) σ(k) = Σ_{r=0}^{μ-1} (φ(r) - φ(r+1)) P(r).

For r <= min(m-1, n-1), N(m-1, n-1, r) = 2^{r(r-1)/2} · (odd) (companion, proof of Theorem 2), so the 2-adic valuation of P(r) is r(r+1)/2, strictly increasing in r. The term r = r_0 has a coefficient ±1 and the smallest valuation among the nonzero terms, so E(f) ≠ 0. ∎

*Check.* 2 x 2: σ = (1, 1, -2) on ranks 0, 1, 2; the six nonconstant properties have E ∈ {1, 1, -2, 2, -1, -1}, all nonzero.

## 2. Fourier coefficients of invariant functions

For f : V → {0,1} let \hat f(y) = Σ_x f(x) (-1)^{⟨y,x⟩}. Then f = 2^{-N} Σ_y \hat f(y) Π_{c ∈ supp y}(1 - 2x_c), so deg f = max{|y| : \hat f(y) ≠ 0} and E(f) = \hat f(J).

**Theorem 2.** Let f be invariant.
(a) \hat f(g^T y) = \hat f(y) for every g ∈ G (g^T = (g_1^T, ..., g_k^T)); since g ↦ g^T maps G onto G, \hat f is constant on every G-orbit.
(b) E(f) = \hat f(y) for every rank-one y; in particular E(f) = Σ_{x∈F} (-1)^{x_{1...1}} = |F| - 2|F ∩ {x_{1...1} = 1}|.
(c) E(f) = |R1|^{-1} Σ_{x∈F} Φ(x), where Φ(x) = Σ_{y ∈ R1} (-1)^{⟨y,x⟩} = Σ_{a_1,...,a_k ≠ 0} (-1)^{x(a_1,...,a_k)} and |R1| = Π_i (2^{n_i} - 1). For an orbit O and any x ∈ O, σ(O) = |O| Φ(x)/|R1|.

*Proof.* (a) ⟨g^T y, x⟩ = ⟨y, g x⟩, so \hat f(g^T y) = Σ_x f(x)(-1)^{⟨y, gx⟩} = Σ_{x'} f(g^{-1}x')(-1)^{⟨y,x'⟩} = \hat f(y). (b) J and e_{1...1} lie in the orbit R1. (c) Average (b) over y ∈ R1; for an orbit, Φ is constant on O because R1 is G-stable. ∎

## 3. A linear lower bound on the degree

**Lemma 3.1.** If y ∈ V is nonzero, the number of tuples (a_1, ..., a_k) of nonzero vectors with y(a_1, ..., a_k) = 1 is at least Π_i 2^{n_i - 1}, with equality for rank-one y. If some flattening of y has rank >= 2, it is at least (3/2) Π_i 2^{n_i-1}.

*Proof.* Induction on k. For k = 1, y is a nonzero functional and takes the value 1 on 2^{n_1 - 1} vectors. For k >= 2 the map a_1 ↦ y(a_1, ·, ..., ·) is linear and nonzero, so it is nonzero for at least 2^{n_1} - 2^{n_1 - 1} vectors a_1, and each value is a nonzero (k-1)-tensor. If the mode-1 flattening has rank >= 2, the kernel has codimension >= 2 and at least 2^{n_1} - 2^{n_1-2} = (3/2)2^{n_1-1} vectors a_1 qualify; reorder the modes for other flattenings. Rank one: y(a) = Π_i ⟨u_i, a_i⟩, and each factor is 1 for exactly 2^{n_i-1} of the a_i. ∎

**Theorem 3.** Let f be invariant and nonconstant. Then deg f >= N Π_i 2^{n_i-1}/(2^{n_i}-1) > N/2^k. If deg f < N, then deg f >= (3/2) N Π_i 2^{n_i-1}/(2^{n_i}-1).

*Proof.* As f is nonconstant, \hat f(y) ≠ 0 for some y ≠ 0, and by Theorem 2(a) \hat f(g y) ≠ 0 for every g ∈ G, so deg f >= max_g |g y| >= the average of |g y| over uniform g ∈ G. The entry (g y)_c equals y(g_1^T e_{c_1}, ..., g_k^T e_{c_k}), and for uniform g_i the vectors g_i^T e_{c_i} are independent and uniform among nonzero vectors. So the average is N times the fraction in Lemma 3.1. If deg f < N then \hat f vanishes on R1 = orbit of J, so the chosen y is not of rank one; a nonzero tensor all of whose flattenings have rank 1 is rank one, and the second bound of the lemma applies. ∎

For 3-tensors this gives deg f > N/8, and deg f > 3N/16 whenever deg f < N.

## 4. Sylow parity

**Theorem 4.** For every format and every invariant f, |F| ≡ f(0) + f(e_{1...1}) (mod 2). Consequently:
(a) deg_2 f = N if and only if f(0) ≠ f(R1);
(b) if f(0) ≠ f(R1), then E(f) is odd, so deg f = D(f) = N.

*Proof.* Let P = U_{n_1} x ... x U_{n_k}, U_m the upper unitriangular group, a 2-group. P permutes F, so |F| ≡ |Fix_P ∩ F| (mod 2). U_m is generated by the transvections I + E_{ab}, a < b. In mode 1, I + E_{ab} adds slice b of x to slice a, so x is fixed iff slice b is zero; ranging over all a < b, x is fixed by U_{n_1} iff x is supported on the slice c_1 = 1. Doing this in every mode, Fix_P = {0, e_{1...1}}. (a) is the Möbius criterion for deg_2, and e_{1...1} ∈ R1. (b) E(f) ≡ |F| (mod 2). ∎

*Relation to Rivest–Vuillemin.* The elements of G that act on V by permuting coordinates are the tuples of permutation matrices, S_{n_1} x ... x S_{n_k}. A 2-subgroup of it is transitive on cells only if each S_{n_i} contains a transitive 2-subgroup, i.e. every n_i is a power of 2; then the cyclic shifts form one, and Rivest–Vuillemin gives evasiveness when f(0) ≠ f(J). Since J ∈ R1, that is the same condition as in Theorem 4, which needs no hypothesis on the format and also gives deg_2 = N. **What is left** after Theorems 4 is exactly the class f(0) = f(R1); for these, deg_2 f < N always. Examples in the companion package: RANK<=1 (f(0) = f(R1) = 1, deg_2 = N - max n_i < N) and EXACT-RANK-1 (f(0) = 0 ≠ f(R1), deg_2 = N), both consistent with (a).

## 5. The flip–rank lemma

**Lemma 5.1 (rank-one updates).** Let M be a matrix and u, v vectors. (i) If u ∉ col M and v ∉ row M, then rank(M + uv^T) = rank M + 1 (companion, MatricesOverF2 §4). (ii) If u ∉ col M or v ∉ row M, then rank(M + uv^T) >= rank M.

*Proof of (ii).* Let v ∉ row M and M' = M + uv^T. Then row M ⊆ row M' + ⟨v⟩. If rank M' = rank M - 1, dimensions force row M = row M' ⊕ ⟨v⟩, so v ∈ row M, a contradiction. The case u ∉ col M follows by transposing. ∎

The flip at c changes the mode-i flattening by e_{c_i} (⊗_{j≠i} e_{c_j})^T. A product w_1 ⊗ ... ⊗ w_m of nonzero vectors lies in U_1 ⊗ ... ⊗ U_m iff every w_j ∈ U_j (contract with functionals).

**Theorem 5.** Let x ∈ V and let D ⊆ [k] be such that U_j(x) is unit-free for all j ∈ D.
(a) If |D| >= 2, every flip of x raises ρ_i by exactly 1 for each i ∈ D.
(b) If D ≠ ∅, no flip lowers ρ_i for i ∉ D.
(c) For every x, with D(x) = {i : ρ_i(x) < n_i} and |D(x)| >= 2, some x' in the G-orbit of x has every flip of multilinear rank ρ(x) + 1_{D(x)}.

*Proof.* (a) For i ∈ D, e_{c_i} ∉ U_i. Pick j ∈ D \ {i}: e_{c_j} ∉ U_j, so ⊗_{l≠i} e_{c_l} ∉ ⊗_{l≠i} U_l ⊇ R_i. Apply Lemma 5.1(i). (b) For i ∉ D pick j ∈ D; then ⊗_{l≠i} e_{c_l} ∉ R_i, and Lemma 5.1(ii) applies. (c) For j ∈ D(x), dim U_j < n_j, so some g_j ∈ GL_{n_j} maps U_j into E_{n_j}; put g_j = I otherwise and x' = g x. Then U_j(x') = g_j U_j(x) is unit-free for j ∈ D(x); by (a) those coordinates rise by one, and by (b) the others, which equal n_i, stay. ∎

## 6. Every multilinear-rank property is maximally sensitive (k = 3)

Assume k = 3 and n_1, n_2, n_3 >= 2 (if some n_i = 1 the tensors are matrices, Theorem 1).

**Lemma 6.1 (realisable ranks).** ρ is the multilinear rank of some tensor iff ρ = 0, or 1 <= ρ_i <= n_i and ρ_i <= ρ_j ρ_l for {i, j, l} = {1, 2, 3}. Moreover for (a, b, c) with these properties there is a 0/1 tensor x_0 = Σ_{p∈P} e_p of format a x b x c with multilinear rank (a, b, c), |P| = max(a, b, c), and all three coordinate projections [a]x[b]x[c] → (pairs of coordinates) injective on P.

*Proof.* Necessity: R_i ⊆ U_j ⊗ U_l. Sufficiency: by symmetry let a = max. Since b, c <= a <= bc, choose a distinct pairs (j_t, k_t) ∈ [b] x [c], t = 1..a, covering every j and every k: first the max(b,c) pairs (min(t,b), min(t,c)), which are distinct and cover both coordinates, then any further distinct pairs. Put P = {(t, j_t, k_t)}. The mode-1 slices are distinct unit matrices, hence independent. For fixed j the mode-2 slice is Σ_{t : j_t = j} e_t ⊗ e_{k_t}; different j use disjoint sets of t, so the b nonzero slices are independent; the same for mode 3. Embed in a sub-box of the full format. ∎

**Lemma 6.2 (one deficient mode).** Let ρ = (n_1, n_2, d) be realisable with d < n_3 and d < n_1 n_2. Then some x with ρ(x) = ρ has every flip of multilinear rank (n_1, n_2, d + 1).

*Proof.* Take x_0 from Lemma 6.1 for (n_1, n_2, d) and let R_0 ⊆ M_{n_1 x n_2} be its mode-3 slice space (dimension d, column spaces spanning F_2^{n_1}, row spaces spanning F_2^{n_2}). All elements of R_0 are supported in the projection of P to the first two coordinates, which has |P| = max(n_1, n_2, d) < n_1 n_2 elements (n_1, n_2 >= 2). So some position (q_1, q_2) is zero in every M ∈ R_0. Choose h_1 ∈ GL_{n_1}, h_2 ∈ GL_{n_2} with h_1^T 1 = e_{q_1}, h_2^T 1 = e_{q_2}, and put R = h_1 R_0 h_2^T. For M ∈ R_0, the weight parity of h_1 M h_2^T is 1^T h_1 M h_2^T 1 = M_{q_1 q_2} = 0, so R consists of even-weight matrices and contains no unit matrix E_ij; its spans are still full. Let M_1, ..., M_d be a basis of R and u_1, ..., u_d a basis of a d-dimensional subspace U ⊆ E_{n_3} (d <= n_3 - 1), and x = Σ_t M_t ⊗ u_t. Then U_3(x) = U is unit-free, R_3(x) = R contains no E_{c_1 c_2}, and U_1, U_2 are full. For a flip at c: mode 3 rises by Lemma 5.1(i); modes 1, 2 cannot rise and do not drop by Lemma 5.1(ii), because e_{c_3} ∉ U_3 implies the relevant product vector is outside R_1, R_2. ∎

**Theorem 6.** Let f = φ(ρ(x)) be invariant, nonconstant, and depend only on the multilinear rank. Then s(f) = N, hence s = bs = C = D = N.

*Proof.* Let Λ be the set of realisable ranks and define a step from ρ ∈ Λ: if |D(ρ)| >= 2, ρ → ρ + 1_{D(ρ)} (Theorem 5(c)); if D(ρ) = {i} and ρ_i < Π_{j≠i} n_j, ρ → ρ + e_i (Lemma 6.2, after permuting modes). In both cases there is a witness x of rank ρ all of whose flips have rank equal to the target. A rank with no step has D = ∅ (then ρ = n) or D = {i} with ρ_i = Π_{j≠i} n_j < n_i; in both cases ρ = τ := (min(n_1, n_2 n_3), min(n_2, n_1 n_3), min(n_3, n_1 n_2)) (at most one coordinate can be truncated). Steps increase Σρ_i, so every ρ ∈ Λ reaches τ, and the step graph on Λ is connected. As φ is nonconstant on Λ, some step ρ → ρ' has φ(ρ) ≠ φ(ρ'), and its witness x has all N flips sensitive. ∎

**Corollaries.**
- *Multilinear rank thresholds* f = [ρ_1 <= r_1, ρ_2 <= r_2, ρ_3 <= r_3] (any intersection of flattening-rank conditions), when nonconstant: along an up-path from 0 to τ the first change of value goes from 1 to 0, so **s_1 = N**.
- *Conciseness* CONC = [ρ = n] (nonconstant iff n_i <= n_j n_l for all i): the last step into τ = n goes from 0 to 1, so **s_0 = N**.
- *Slice rank <= 1* = [min_i ρ_i <= 1], *some flattening singular*, unions and differences of rank strata: s = N.
- For general k, Theorem 5(c) gives the same conclusion for every φ whose value changes along some step with |D| >= 2.

## 7. Orbit indicators and orbit unions

**Theorem 7.** Let O be a G-orbit of multilinear rank ρ with |D(ρ)| >= 2 (k arbitrary). Then O contains x whose N flips all have multilinear rank ρ + 1_D. Hence s(f) = N for every invariant f that is constant on the stratum {ρ(x) = ρ + 1_D} and differs from that constant on O; in particular s_1(1_O) = N.

*Proof.* Theorem 5(c) applied to any x ∈ O. ∎

This disposes of the indicator of every orbit that is non-full in at least two modes. The remaining orbits (concise, or deficient in one mode) are treated below for 2 x 2 x n; in 2 x 3 x 3 every orbit indicator has s = N by enumeration.

## 8. The orbits of 2 x 2 x n tensors

Write a 2 x 2 x n tensor as its n mode-3 slices M_1, ..., M_n ∈ M_2 = M_{2x2}(F_2) and let R = span(M_t), the mode-3 slice space.

**Lemma 8.1.** Two tensors are in the same G-orbit iff their slice spaces are equivalent under M ↦ AMB^T, (A, B) ∈ GL_2 x GL_2.

*Proof.* GL_n acts on the slice tuple by invertible linear recombination, which preserves R; two surjections F_2^n → R differ by an element of GL_n. ∎

**Theorem 8 (classification).** The classes of subspaces R ⊆ M_2 are the eleven types below (types with dim R = d exist for d <= min(n, 4)). In the table, p is the number of subspaces of the type, z the number of rank-one matrices in R^⊥ (annihilator under ⟨M, N⟩ = Σ M_ij N_ij), and q = 2^n. The orbit size is p Π_{i<d}(q - 2^i) and

σ(O) = p · Π_{0<i<d}(q - 2^i) · (q z - 9)/9.

| type | R | d | ρ | rank | p | z | σ(O) |
|---|---|---|---|---|---|---|---|
| 0 | 0 | 0 | (0,0,0) | 0 | 1 | 9 | 1 |
| R1 | ⟨uv^T⟩ | 1 | (1,1,1) | 1 | 9 | 5 | 5q - 9 |
| B3 | ⟨invertible⟩ | 1 | (2,2,1) | 2 | 6 | 3 | 2(q - 3) |
| B1 | {u_0 v^T : v} | 2 | (1,2,2) | 2 | 3 | 3 | (q-2)(q-3) |
| B2 | {u v_0^T : u} | 2 | (2,1,2) | 2 | 3 | 3 | (q-2)(q-3) |
| G | two rank-ones, u_1≠u_2, v_1≠v_2 | 2 | (2,2,2) | 2 | 18 | 2 | 2(q-2)(2q-9) |
| W | exactly one rank-one | 2 | (2,2,2) | 3 | 9 | 1 | (q-2)(q-9) |
| A | no rank-one (anisotropic) | 2 | (2,2,2) | 3 | 2 | 0 | -2(q-2) |
| H1 | N^⊥, rank N = 1 | 3 | (2,2,3) | 3 | 9 | 1 | (q-2)(q-4)(q-9) |
| H2 | N^⊥, rank N = 2 | 3 | (2,2,3) | 3 | 6 | 0 | -6(q-2)(q-4) |
| F | M_2 | 4 | (2,2,4) | 4 | 1 | 0 | -(q-2)(q-4)(q-8) |

*Proof.* Rank-one matrices uv^T number 9 and form one class; invertible ones number 6 and form one class. A 3-dimensional R is N^⊥ for a unique N ≠ 0, and (A,B) acts on N by (A^{-T}, B^{-T}), so its class is the rank of N. For planes: u_1 v_1^T + u_2 v_2^T has rank one iff u_1 = u_2 or v_1 = v_2. So a plane with three rank-ones is {u_0 v^T} or {u v_0^T} (3 each, one class each since GL_2 is transitive on nonzero vectors). Planes with exactly two rank-ones are given by two rank-ones with u_1 ≠ u_2, v_1 ≠ v_2: 9·4/2 = 18, one class since GL_2 is transitive on ordered bases. With exactly one rank-one: after moving it to E_11, the other two elements M, M + E_11 are invertible, which forces M_22 = 0 and M_12 = M_21 = 1; both choices of M_11 give the same plane, so there are 9 planes, one class. With none: if {P, Q, P+Q} are invertible, then P^{-1}{P, Q, P+Q} contains I, and the only anisotropic plane through I is {I, C, C^2} with C = [[0,1],[1,1]] (I + S, I + [[1,1],[0,1]], I + [[1,0],[1,1]] are singular); so the anisotropic planes are the two cosets ⟨C⟩ and S⟨C⟩ (S = [[0,1],[1,0]]), swapped by M ↦ SM. Total 3+3+18+9+2 = 35, all planes. Ranks ρ_1, ρ_2 are the dimensions of the sums of column spaces and of row spaces. Tensor rank: x = Σ_{l<=r} a_l ⊗ b_l ⊗ c_l iff R lies in the span of the r rank-one matrices a_l b_l^T, which gives the rank column (W and A planes lie in no span of two rank-ones; H1 = J^⊥ is spanned by the rank-ones [[1,1],[0,0]], [[1,0],[1,0]], J and I^⊥ by E_12, E_21, J).

Signed counts: by Theorem 2(c), Φ(x) = Σ_{a,b ≠ 0} Σ_{c ≠ 0} (-1)^{⟨c, w(a,b)⟩} with w(a,b) = (a^T M_t b)_t, and the inner sum is q[w = 0] - 1. Now w(a,b) = 0 iff ab^T ∈ R^⊥, so Φ = qz - 9 and |R1| = 9(q-1). The z values: R^⊥ is M_2 (z = 9); {M_11 = 0} (5); {trace 0} (u·v = 0: 3); {N : u_0^T N = 0} (3); ⟨E_12, E_21⟩ for R = ⟨E_11, E_22⟩ (2); for W = ⟨E_11, S⟩, R^⊥ = {[[0,a],[a,b]]} (1); for A = ⟨I, C⟩, R^⊥ = {[[a,b],[a+b,a]]}, all three nonzero elements invertible (0); ⟨N⟩ (1 or 0); 0 (0). ∎

These formulas reproduce every orbit size and signed count found by exhaustive enumeration for n = 2, 3, 4, 5.

## 9. Every invariant property of 2 x 2 x n tensors is evasive

Call a tensor *robust* if for every t the slices other than M_t still span R. If n >= d + 1, the slices (B_1, ..., B_d, B_1 + ... + B_d, 0, ..., 0) for a basis B of R are robust (any d of B_1, ..., B_d, ΣB_i form a basis). For robust x, the flip at (i, j, t) has slice space R + ⟨E_ij⟩.

**Lemma 9.1 (flip witnesses).** Write T → S if some tensor of type T has all N flips in types S.
(a) 0 → {R1} (x = 0).
(b) R1 → {G} for n >= 2: x = J, whose flips have R = ⟨J_2, E_ij⟩ = {J_2, E_ij, J_2 + E_ij}, with exactly two rank-ones.
(c) B3 → {W, G} for n >= 2: all slices I; R becomes ⟨I, E_ij⟩, which contains the invertible I and the rank-one E_ij.
(d) B1, B2 → {H1} for n >= 3: robust x with R = {(1,1)^T v^T}; E_ij ∉ R and (R + E_ij)^⊥ = {(1,1)^T w^T : w_j = 0}, spanned by a rank-one matrix.
(e) W → {H2} for n >= 3: robust x with R = ⟨I, J⟩ = {0, I, S, J} (one rank-one); R^⊥ = R, and (R + E_ij)^⊥ = {N ∈ R : N_ij = 0} = ⟨I⟩ or ⟨S⟩, rank 2.
(f) A → {H2} for n >= 3: robust x with R anisotropic; R^⊥ is anisotropic (computed for ⟨I, C⟩, and the annihilator is equivariant under (A,B) ↦ (A^{-T}, B^{-T}), which preserves rank), so the nonzero element of (R + E_ij)^⊥ has rank 2.
(g) G → {H1, H2} for n >= 3: robust x with R = ⟨[[1,0],[1,0]], [[1,1],[0,0]]⟩ (two rank-ones, third element S), which contains no unit matrix, so every flip has a 3-dimensional R.
(h) H1 → {F} for n >= 4: robust x with R = J^⊥ = even-weight matrices; R + E_ij = M_2.
(i) For n = 2: B1, B2 → {W, G} (apply the mode permutation (1 3), a coordinate permutation that maps orbits to orbits, sends B3 to B1, and preserves W ∪ G = the rank-(2,2,2) orbits other than A, A being the only orbit of size 12), and A → {W, G}: for slices (P, Q) spanning an anisotropic plane, the flipped plane ⟨P + E_ij, Q⟩ is 2-dimensional (P + E_ij ∉ {0, Q}, else P or P + Q would be a unit matrix), contains the invertible Q, and is not anisotropic: otherwise it would be the unique anisotropic plane through Q, i.e. {P, Q, P+Q}, forcing E_ij = 0 or E_ij = Q.

**Theorem 9.** For every n >= 1 and every nonconstant invariant f on 2 x 2 x n tensors, s(f) = N or E(f) ≠ 0. In particular every such f is evasive.

*Proof.* n = 1 is Theorem 1. Write c_T for the value of f on type T.

*n >= 3.* By Lemma 9.1, s = N unless all of the following hold: c_0 = c_R1 (a); c_R1 = c_G (b); c_B1 = c_B2 = c_H1 (d); c_W = c_A = c_H2 (e, f); c_G ∈ {c_H1, c_H2} (g); c_H1 = c_F if n >= 4 (h); c_B3 ∈ {c_W, c_G} (c). Put α = c_0 = c_R1 = c_G, β = c_B1 = c_B2 = c_H1 (= c_F), γ = c_W = c_A = c_H2; then α ∈ {β, γ} and c_B3 ∈ {α, γ}.
- α = β = γ: then c_B3 = α and f is constant.
- α = β ≠ γ: the γ-side is {W, A, H2}, possibly with B3. Its signed count is (q-2)(q-9) - 2(q-2) - 6(q-2)(q-4) = -(q-2)(5q-13), plus 2(q-3) if B3 is included. Since (q-2)(5q-13) - 2(q-3) = 5q^2 - 25q + 32 > 0 for q >= 4, E ≠ 0.
- α = γ ≠ β: then c_B3 = α and the β-side is {B1, B2, H1} (plus F if n >= 4) with signed count 2(q-2)(q-3) + (q-2)(q-4)(q-9) = (q-2)(q^2 - 11q + 30), which is 36 for q = 8, and for n >= 4 adding σ(F) gives (q-2)(2(q-3) - (q-4)) = (q-2)^2 > 0. So E ≠ 0.

*n = 2.* Types 0, R1, B1, B2, B3, G, W, A. By Lemma 9.1(a, b), s = N unless c_0 = c_R1 = c_G =: α. If c_W = α, then by (c), (i) any of B1, B2, B3, A with value ≠ α is a fully sensitive orbit, so f is constant. If c_W ≠ α, the non-α side is {W} ∪ S ∪ T with S ⊆ {B1, B2, B3}, T ⊆ {A}, and E = -10 + 2|S| - 4|T| ∈ [-14, -4], nonzero. ∎

The proof also shows that the properties with s < N lie in three explicit families (up to complement: {W, A, H2}, {B3, W, A, H2}, {B1, B2, H1 (, F)} for n >= 3); enumeration for n = 3, 4, 5 confirms that exactly these three have s < N.

## 10. Complete tables for 2 x 2 x 2 and 2 x 2 x 3

These are the specialisations q = 4 and q = 8 of Theorem 8 (H1, H2 absent for n = 2, F absent for n <= 3).

| type | ρ | rank | size (2x2x2) | σ (2x2x2) | size (2x2x3) | σ (2x2x3) |
|---|---|---|---|---|---|---|
| 0 | (0,0,0) | 0 | 1 | 1 | 1 | 1 |
| R1 | (1,1,1) | 1 | 27 | 11 | 63 | 31 |
| B1 | (1,2,2) | 2 | 18 | 2 | 126 | 30 |
| B2 | (2,1,2) | 2 | 18 | 2 | 126 | 30 |
| B3 | (2,2,1) | 2 | 18 | 2 | 42 | 10 |
| G | (2,2,2) | 2 | 108 | -4 | 756 | 84 |
| W | (2,2,2) | 3 | 54 | -10 | 378 | -6 |
| A | (2,2,2) | 3 | 12 | -4 | 84 | -12 |
| H1 | (2,2,3) | 3 | – | – | 1512 | -24 |
| H2 | (2,2,3) | 3 | – | – | 1008 | -144 |

**Theorem 10.** All 2^8 - 2 = 254 nonconstant invariant properties of 2 x 2 x 2 tensors and all 2^10 - 2 = 1022 of 2 x 2 x 3 tensors are evasive (Theorem 9). The ones with deg < N (E = 0), up to complement, are:
- 2 x 2 x 2: B1∪B2∪G, B1∪B3∪G, B2∪B3∪G (2 + 2 - 4 = 0) and 0∪R1∪B_i∪W∪G for i = 1, 2, 3 (1 + 11 + 2 - 10 - 4 = 0). Six in all.
- 2 x 2 x 3: B1∪W∪H1, B2∪W∪H1 (30 - 6 - 24 = 0) and B1∪B2∪G∪H2 (30 + 30 + 84 - 144 = 0). Three in all.

All of them have s = N by the proof of Theorem 9 (none lies in the exceptional families). *Proof of the list:* these sums vanish by the table. That no other subset of the 8 (resp. 10) values sums to 0 is a finite check of 2^8 (resp. 2^10) sums of the integers in the table. ∎

So in the smallest formats there is **no counterexample**, and every nonconstant invariant property has s = N or deg = N.

## 11. Tensor rank on 2 x 2 x n

**Theorem 11.** On 2 x 2 x n (n >= 2), RANK<=2 = 0 ∪ R1 ∪ B1 ∪ B2 ∪ B3 ∪ G has E = 1 + (5q-9) + 2(q-2)(q-3) + 2(q-3) + 2(q-2)(2q-9) = (q-2)(6q-17) ≠ 0, so deg = D = N; for n >= 3 also s_1 = N. For n >= 4, RANK<=3 (the complement of F) has E = (q-2)(q-4)(q-8) ≠ 0 and s_1 = N. For n <= 3, RANK<=3 is constant.

*Proof.* The signed counts follow from Theorem 8 (the rank column). For n >= 3, a B1 tensor (rank 2) all of whose flips lie in H1 (rank 3, Lemma 9.1(d)) gives s_1 = N; for n >= 4 an H1 tensor (rank 3) all of whose flips lie in F (rank 4, Lemma 9.1(h)) does the same for RANK<=3. ∎

For n = 2 the claim s_1 = N is not made: enumeration gives s(RANK<=2) = 6 < 8 on 2 x 2 x 2, and the property is evasive through its degree (E = 14).

## 12. A property of degree < N in every 2 x 2 x n

**Theorem 12.** For every n >= 3, σ(B1) + σ(B2) + σ(G) + σ(H2) = (q-2)[2(q-3) + 2(2q-9) - 6(q-4)] = 0. Thus f = 1_{B1 ∪ B2 ∪ G ∪ H2} has deg f < N while s(f) = N (Theorem 9). For n >= 9, a union of orbits has E = 0 iff its signed count vanishes as a polynomial in q.

*Proof.* The identity is immediate from Theorem 8. Each union's signed count is a polynomial in q of degree <= 3 whose coefficients are bounded in absolute value by 270 (the sums of the absolute values of the coefficients of the eleven σ's: 270, 210, 42, 2). By Cauchy's bound a nonzero such polynomial has all roots of absolute value < 271 < 2^9. ∎

*Missing step:* that B1 ∪ B2 ∪ G ∪ H2 and its complement are the only unions whose polynomial vanishes identically, and that no other union has E = 0 for 4 <= n <= 8, was established by exact evaluation of all 2^11 subset sums for 4 <= n <= 40 (Enumeration-only data), not by hand.

## 13. Signed counts through slice spaces

**Theorem 13.** Let k = 3 and let F be an invariant set described by its mode-1 slice spaces (F = {x : R_1(x) ∈ 𝓡} for a family 𝓡 of subspaces of F_2^{n_2} ⊗ F_2^{n_3}). Let Ev be the even-weight hyperplane of F_2^{n_2 n_3}. Then E(F) = Σ_{R ∈ 𝓡} t(R) with t(0) = 1 and, for d = dim R >= 1,

t(R) = b_d (2^{n_1} [R ⊆ Ev] - 1), b_d = 2^{d(d-1)/2} Π_{i=1}^{d-1} (2^{n_1 - i} - 1).

*Proof.* t(R) is the signed count of n_1-tuples of slices spanning R, the sign being Π(-1)^{|s_i|}. If R ⊆ Ev all signs are +1 and the count is the number of n_1 x d matrices of rank d, Π_{i<d}(2^{n_1} - 2^i) = (2^{n_1} - 1) b_d. Otherwise parity is a nonzero functional on R; identifying R with F_2^d so that it becomes the coordinate sum, t(R) is the signed count of rank-d matrices of size n_1 x d, which by the companion package (MatricesOverF2, Theorem 2) is -2^{d-1} N(n_1 - 1, d - 1, d - 1) = -b_d. ∎

*Check:* for 2 x 2 x n with slices in mode 3 and R = ⟨uv^T⟩, the 5 even rank-ones give 5(q - 1) - 4 = 5q - 9 = σ(R1).

## 14. Signed counts of multilinear-rank strata

**Theorem 14.** For k = 3, a realisable ρ and r with 0 <= r_i <= n_i, write μ_d = (-1)^d 2^{d(d-1)/2}, A_i(w, ρ) = [n_i choose w][n_i - w choose ρ_i - w] and B_i(w, ρ) = 2^{n_i - w}[n_i - 1 choose w - 1][n_i - w choose ρ_i - w]. Then

E(ρ(x) = ρ) = Σ_{0 <= w <= ρ} 2^{w_1 w_2 w_3} Π_i μ_{ρ_i - w_i} · ( Π_i A_i(w_i, ρ) - Π_i B_i(w_i, ρ) ),

and E(ρ(x) <= r) is the sum of these over all ρ <= r.

*Proof.* For subspaces W = (W_1, W_2, W_3), Σ_{x ∈ W_1⊗W_2⊗W_3} (-1)^{⟨J,x⟩} = 2^{dim W_1 dim W_2 dim W_3} [J ⊥ W_1⊗W_2⊗W_3], and J ⊥ W_1⊗W_2⊗W_3 iff some W_i ⊆ E_{n_i} (if every W_i has an odd vector, their product pairs to 1 with J). Möbius inversion over the product of the three subspace lattices (μ(W, U) = μ_{dim U - dim W} in each factor) gives the signed count of tensors with mode spans exactly U. Sum over all U of dimensions ρ: the number of pairs W_i ⊆ U_i of dimensions (w, ρ_i) is A_i, and those with W_i ⊄ E_{n_i} number ([n_i choose w] - [n_i - 1 choose w])[n_i - w choose ρ_i - w] = B_i. Finally [∃i: W_i ⊆ E] = 1 - Π_i [W_i ⊄ E]. ∎

The formula reproduces exactly the stratum sums of the orbit enumerations for 2 x 2 x 3, 2 x 3 x 3 and 3 x 3 x 3 (for example E(ρ = (3,3,3)) = -654816 = signed count of concise 3 x 3 x 3 tensors, E(ρ = (2,3,3)) = 184104). Concise 2 x 2 x n tensors: E = -(q-2)(q-4)(q-8) for n >= 4 and -168 for n = 3, both nonzero (Theorem 8).

## 15. The driving question

**Conjecture 15 (sensitivity–degree dichotomy).** For every format and every nonconstant G-invariant f on k-tensors over F_2, s(f) = N or deg f = N. In particular every such f is evasive.

Proved cases: k = 2 (both hold, Theorem 1); f(0) ≠ f(R1) (deg = N, Theorem 4); f a function of multilinear rank, k = 3 (s = N, Theorem 6); every invariant f on 2 x 2 x n for all n (Theorem 9). Evidence: the conjecture holds for all 2^20 - 2 invariant properties of 2 x 3 x 3 tensors (enumeration). No counterexample to the driving question was found; in particular every invariant property of 2 x 2 x 2 and 2 x 2 x 3 tensors is evasive, by proof and by direct computation of D.

Neither alternative alone suffices: B1 ∪ B2 ∪ G ∪ H2 on 2 x 2 x n has deg < N (Theorem 12), and {W, A, H2} has s < N.

---

## Enumeration-only data

All values below come from exhaustive computation with a truth-table checker (orbits by breadth-first search under transvection generators); none is used as a theorem except where a proof above is cited.

1. **Orbit counts.** 2x2x2: 8; 2x2x3: 10; 2x2x4: 11; 2x2x5: 11; 2x3x3: 21; 3x3x3: 116. Every orbit satisfies σ(O) = |O| Φ(x)/|R1| (Theorem 2(c)).
2. **Direct D computation.** For all 254 nonconstant invariant properties of 2x2x2 and all 1022 of 2x2x3, D = N. In 2x2x2, s < N for exactly 16 properties (up to complement: {W} ∪ S ∪ T, S ⊆ {B1,B2,B3}, T ⊆ {A}), all with E ≠ 0; E = 0 for exactly the 6 listed in Theorem 10, all with s = 8. In 2x2x3, s < N for exactly 3 and E = 0 for exactly 3, disjoint.
3. **2x2x4 and 2x2x5:** exactly 3 properties (up to complement) have s < N, all with E ≠ 0 (-938, -912, -196 for n = 4; -4410, -4352, -900 for n = 5).
4. **2x2xn, 4 <= n <= 40:** exactly one union of orbits up to complement (B1 ∪ B2 ∪ G ∪ H2) has E = 0.
5. **2x3x3:** 21 orbits with sizes 1, 147, 882, 504, 294, 294, 2646, 5292, 10584, 10584, 10584, 28224, 588, 7056, 7056, 7056, 21168, 84672, 28224, 28224, 8064 and tensor ranks 0..5. Of the 2^20 - 1 nonconstant properties up to complement, 322 have s < N, and all 322 have E ≠ 0. None of the 322 is a function of multilinear rank. RANK<=2, RANK<=3, RANK<=4 all have s = N (RANK<=4 at an orbit of rank 5 whose flips all have rank 4).
6. **3x3x3:** 116 orbits; tensor ranks 0..6 with 1, 1, 4, 18, 44, 45, 3 orbits. Signed counts by multilinear rank: (0,0,0) 1; (1,1,1) 215; (1,2,2) 906; (1,3,3) 408; (2,2,2) 18210; (2,2,3) 26712; (2,3,3) 184104; (3,3,3) -654816 (and permutations).
7. **Signed counts of strata (Theorem 14 evaluated).** For every format with n_1 <= n_2 <= n_3, n_2 <= 4, n_3 <= 5 and n_1 >= 2, every realisable stratum has E(ρ(x) = ρ) ≠ 0 and every nonconstant threshold [ρ(x) <= r] has E ≠ 0 (full degree). The 2-adic valuation of E(ρ(x) = ρ) depended only on ρ, not on the format, in every case computed: (1,1,1) 0; (1,a,a) a(a-1)/2; (2,2,2) 1; (2,2,3) 3; (2,2,4) 6; (2,3,3) 3; (2,3,4) 8; (2,4,4) 6; (3,3,3) 5; (3,3,4) 7; (3,4,4) 7; (4,4,4) 9; (2,3,5) 10; (2,4,5) 11; (3,3,5) 10; (3,4,5) 11.

## Open questions

1. Conjecture 15, first for 2 x 3 x 3 (a proof replacing the enumeration) and 3 x 3 x 3 (116 orbits, 2^115 properties, beyond exhaustive search).
2. Is E(ρ(x) = ρ) ≠ 0 for every realisable ρ in every format, and is its 2-adic valuation a function of ρ alone? What is that function? (The naive minimal-term analysis of Theorem 14 does not decide it: the minimal 2-adic terms occur an even number of times already for ρ = (1,2,2).) A positive answer gives deg = N for every multilinear-rank stratum.
3. Does every nonconstant multilinear-rank threshold have full degree (true in all formats computed)?
4. Lemma 6.2 for every orbit: if ρ(x) = (n_1, n_2, d) with d < min(n_3, n_1 n_2), does every orbit of that rank contain a tensor whose slice space avoids all unit matrices? This would extend Theorem 7 to orbits deficient in a single mode.
5. Tensor-rank thresholds [rank <= r] for 2 <= r < max rank in general formats: s = N? (True in 2 x 2 x n for n >= 3 and in 2 x 3 x 3.)
6. For k >= 4, extend Lemma 6.2 and Theorem 6 to steps with a single deficient mode.
