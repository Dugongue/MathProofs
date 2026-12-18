# Exact constants for the elementary arithmetic bounds of Part II of "Arithmetic Tensor Geometry Done Right"

All logarithms are base 2. "Arithmetic Tensor Geometry Done Right" is cited as [Book]. The preprints are cited by title: "Arithmetic tensor geometry" [AT] and "Simultaneous adelic comparison and arithmetic tensor geometry" [SAC].

## Results

| # | Statement (one line) | Status | Inputs |
|---|---|---|---|
| 1 | The single-cut two-error rank bound ([Book] Theorem 8.2 = [AT] Theorem 2.1) is exact: for every rational ratio b/q there are families where the minimum rank of Z equals the ceiling of the bound, namely r q/(q+b). Built from cyclotomic polynomials of a weighted cyclic shift. | PROVED | unconditional |
| 1.1 | Consequently, for every real β ≥ 0, the least possible value of rank(Z)/r as ε → 0, q → ∞, b/q → β is exactly 1/(1+β). | PROVED | unconditional; [Book] Thm 8.2 (proved in [Book]) |
| 2 | Reduction lemma: for a tensor with p-integral rational entries, slice rank over Q is at least slice rank of the reduction over F_p (over any discrete valuation ring). | PROVED (standard argument) | unconditional |
| 3 | Support form of the two-error bound: sr(Z) ≥ sr_{F_p}(Y mod p) − sr(L) ≥ sr_{F_p}(Y mod p) − D²‖L‖_F². For the diagonal tensor: sr(Z) ≥ d − 4^b‖L‖_F², linear in d, for every q ≥ 1 and any b. Exact for matrices at every b. | PROVED | unconditional; Tao's diagonal lemma (KNOWN) |
| 3.1 | [Book] Problem 12.3 in general form: no divisibility condition on A is needed; sr(V) ≥ d − 4(‖T⁺−Y‖_F + ‖T⁻−V‖_F)² = d − o(d). The second-embedding bound of [Book] Ch. 12 improves from d^{1/2−o(1)} to d − o(d). | PROVED | unconditional (the book's version uses [AT] Thm 1.1) |
| 4 | Conjugate slice-rank inequality over every number field K: if Tr_{K/Q}(T) ≡ 0 (mod p), one conjugate of T approximates an integral target Y and the others approximate rational tensors V_j with denominator D, then Σ_j sr(V_j) ≥ sr_{F_p}(Y mod p) − D²(Σ errors)². Exact (no loss) under entrywise error < 1/D, and over global function fields F_q(t) under the ∞-adic analogue. Any number of legs. | PROVED | unconditional |
| 5 | [Book] Problem 12.4 in sharp form: the least denominator-to-precision ratio b/q that lets a slice-rank-one (or rank-one) Z imitate the diagonal D(d) lies between (1−o(1))d − 1 and 2N(d) = d^{1+o(1)}, where N(d) is the least N with a 3-AP-free d-subset of {0,…,N}. The book's construction has b/q = d² − 1. | PROVED | Behrend's theorem (KNOWN); [Book] Thm 8.2 |
| 6 | Sharp Smith-factor adelic inequality over every number field: Σ_{v finite} n_v log(r / Σ_j |δ_{j,v}|_v^λ) ≤ λ(Σ_{v|∞} n_v log‖σ_v T‖_F − ½ log r). The −½ log r cannot be improved; over Q equality holds exactly for T = δ·(partial signed permutation). | PROVED | unconditional |

---

## 0. Notation and conventions

A *tensor* with k legs is an array W = (W_{i_1…i_k}) with i_s ∈ [d_s] = {1,…,d_s}. A tensor is *integral* (resp. *p-integral*) if its entries lie in Z (resp. in Z_(p), the rationals whose denominator is prime to p). ‖W‖_F is the Frobenius norm and supp(W) the set of positions of nonzero entries. For a prime p and p-integral W, W̄ denotes its entrywise reduction in F_p.

A *two-error decomposition* of a target Y, as in [Book] Definition 8.1, is Y = Z + G + L with Z ∈ 2^{−b}Z, G ∈ 2^q Z entrywise (integers b ≥ 0, q ≥ 1), and ‖L‖_F ≤ ε‖Y‖_F.

*Slice rank* ([Book] Definition 12.1, extended to k legs): a slice is v ⊗ M with v a vector on one leg s and M a tensor on the other legs; sr_F(W) is the least number of slices over the field F summing to W. Equivalently (Sawin–Tao, "Notes on the slice rank of tensors", arXiv:1612.03960, §1), sr_F(W) is the least Σ_s dim U_s over subspaces U_s ⊆ F^{d_s} such that

  W ∈ Σ_s F^{d_1} ⊗ … ⊗ U_s ⊗ … ⊗ F^{d_k}  (U_s in slot s).   (0.1)

(Given r slices, let U_s be the span of the vectors placed on leg s; conversely expand W along a basis of each U_s.)

D(d) = Σ_{i=1}^d e_i ⊗ … ⊗ e_i (k legs) is the diagonal tensor; for k = 3 it is the shared label D_ABC(d) of [Book].

**Diagonal lemma (KNOWN).** Over every field F, a tensor Σ_{i∈S} c_i e_i^{⊗k} with all c_i ≠ 0 has slice rank |S|. Source: T. Tao, "A symmetric formulation of the Croot–Lev–Pach–Ellenberg–Gijswijt capset bound" (blog, 2016), Lemma 1; see also Sawin–Tao, arXiv:1612.03960.

---

## 1. The single-cut two-error bound is exact

[Book] Theorem 8.2 (proved in full in [Book] Ch. 8; it is [AT] Theorem 2.1) says: if Y is a product of shared labels, Y = Z + G + L is a two-error decomposition with ε < 1, and some flattening of Y has rank r, then the corresponding flattening rank R of Z satisfies

  R ≥ B(r, q, b, ε) := (1 − ε²) r · (q − λ_ε)/(q + b),  λ_ε := log(1 + ε/√(1−ε²)).   (1.1)

The [Book] (Problem 8.3) shows tightness only at the extreme ratio b/q = r − 1 (rank one), and block-diagonal copies of the rank-one example give b/q ∈ {1, 2, 3, …} only. Theorem 1 gives exact tightness at every rational ratio, including all ratios in (0,1), where block examples give nothing.

### 1.1 Construction

Fix integers m ≥ 2, h ≥ 1. Let T = T_{m,h} be the m × m matrix with

  T_{i,i+1} = 2^{−h} (1 ≤ i ≤ m−1),  T_{m,1} = 2^{h(m−1)},  all other entries 0.

Let 𝒟 be a set of divisors of m, not containing all of them, Φ_d the d-th cyclotomic polynomial, and

  g(u) = ± Π_{d∈𝒟} Φ_d(u) = Σ_{l=0}^{k} g_l u^l,  k = Σ_{d∈𝒟} φ(d),

with the sign chosen so that g_0 = 1 (Φ_d(0) = 1 for d ≥ 2 and Φ_1(0) = −1). Since 𝒟 omits some divisor of m, k ≤ m − 1. Put R = m − k ≥ 1 and Z_0 = g(T).

**Lemma 1.2 (shape of Z_0).** Z_0 = I_m + U + W, where U is strictly upper triangular with (i, i+l) entry g_l 2^{−hl} for 1 ≤ l ≤ k, i + l ≤ m, and W is strictly lower triangular with (i, i+l−m) entry g_l 2^{h(m−l)} for 1 ≤ l ≤ k, i + l > m; all other entries of U, W are 0.

*Proof.* T is the weighted adjacency matrix of the directed m-cycle 1 → 2 → … → m → 1. For 1 ≤ l ≤ m−1, (T^l)_{i,j} is the product of the weights along the unique walk of length l from i, which ends at j ≡ i + l (mod m). If i + l ≤ m the walk uses l steps of weight 2^{−h}; otherwise it uses the closing edge once and l − 1 other edges, with weight 2^{−h(l−1)}·2^{h(m−1)} = 2^{h(m−l)}. The positions (i, i+l) and (i, i+l−m) for 1 ≤ l ≤ k ≤ m−1 are off the diagonal and pairwise distinct for distinct l, so Z_0 = g_0 I + Σ_{l=1}^k g_l T^l has the stated entries. ∎

**Lemma 1.3 (rank).** rank_Q Z_0 = R = m − k.

*Proof.* T^m = (2^{−h})^{m−1} 2^{h(m−1)} I = I, and the characteristic polynomial of T (a weighted cycle) is t^m − 1, which has m distinct roots. So T is diagonalizable over C with eigenvalues exactly the m-th roots of unity, each with a one-dimensional eigenspace. Then g(T) is diagonalizable with eigenvalues g(ζ), ζ^m = 1, and its kernel is the sum of the eigenspaces with g(ζ) = 0. The roots of g are the primitive d-th roots of unity for d ∈ 𝒟; since each such d divides m these are m-th roots of unity, and there are Σ_{d∈𝒟} φ(d) = k of them. So rank_C g(T) = m − k, and the rank of a rational matrix is the same over Q and C. ∎

**Theorem 1.** Let r = tm. Put Y = I_r, Z = I_t ⊗ Z_0 (block diagonal), G = −I_t ⊗ W, L = −I_t ⊗ U, b = hk, q = hR. Then:

1. Y = Z + G + L, Z ∈ 2^{−b}Z, G ∈ 2^q Z, and ε² := ‖L‖_F²/‖Y‖_F² = (1/m) Σ_{l=1}^k (m − l) g_l² 4^{−hl} ≤ ‖g‖_2² 4^{−h};
2. rank Z = tR = r q/(q + b);
3. B(r, q, b, ε) → tR as h → ∞ (with m, 𝒟, t fixed). Hence for all h ≥ h_0(m, 𝒟), ⌈B(r,q,b,ε)⌉ = tR, so the minimum rank of a Z in a two-error decomposition of I_r with these (b, q) and this error level equals ⌈B⌉ exactly.

*Proof.* (1) Y − Z = −(I_t ⊗ (U + W)) = G + L. The entries of Z are 1, g_l 2^{−hl} with l ≤ k, and integers, so Z ∈ 2^{−hk}Z. Entries of W are g_l 2^{h(m−l)} with m − l ≥ m − k = R, so G ∈ 2^{hR}Z. The entry count gives ‖L‖_F² = t Σ_l (m−l) g_l² 4^{−hl} and ‖Y‖_F² = tm; the bound uses (m−l)/m ≤ 1 and 4^{−hl} ≤ 4^{−h}. (2) Lemma 1.3 and block diagonality; tR = tm·R/m = r·hR/(hR + hk). (3) B = (1−ε²)·tm·(hR − λ_ε)/(hm) = t(1 − ε²)(R − λ_ε/h). As h → ∞, ε → 0 by (1), λ_ε → 0, so B → tR. Once B > tR − 1, the integer lower bound from (1.1) is ⌈B⌉ = tR, which is attained by (2). ∎

**Lemma 1.4 (every ratio occurs).** For coprime integers k_0 ≥ 1, R_0 ≥ 1 there are m and 𝒟 with k/R = k_0/R_0.

*Proof.* Let n = k_0 + R_0 = 2^c n' with n' odd. Choose a ≥ c with 2^a ≥ n', and let m = 2^a n', so n | m. The target is k = k_0 m/n ∈ [1, m−1]. The divisors 2^j e (0 ≤ j ≤ a, e | n') of m are distinct, and φ(2^j e) = φ(2^j)φ(e). The values φ(2^0), φ(2^1), …, φ(2^a) are 1, 1, 2, 4, …, 2^{a−1}, whose subset sums are exactly {0, 1, …, 2^a}. So every Σ_{e|n'} φ(e) c_e with 0 ≤ c_e ≤ 2^a is a sum Σ_{d∈𝒟} φ(d) for some set 𝒟 of divisors. Every integer k ∈ [0, m] has this form: process the divisors e ≠ 1 of n' in any order, taking c_e = min(2^a, ⌊k_rem/φ(e)⌋). If every such c_e equals 2^a, the remainder is k − 2^a Σ_{e≠1} φ(e) ≤ m − (m − 2^a) = 2^a. Otherwise the remainder after the first e with c_e < 2^a is < φ(e) ≤ n' ≤ 2^a and never increases. In both cases c_1 = remainder ∈ [0, 2^a]. Since k < m, 𝒟 omits at least one divisor. ∎

Example (k/R = 2/3, which no block construction reaches): m = 10, 𝒟 = {10}, g = Φ_10(u) = 1 − u + u² − u³ + u⁴, k = 4, R = 6, b = 4h, q = 6h. Z_0 has rank 6. Its upper entries at offsets l = 1, …, 4 are −2^{−h}, 2^{−2h}, −2^{−3h}, 2^{−4h}, and its lower (wrap) entries are −2^{9h}, 2^{8h}, −2^{7h}, 2^{6h}. The smallest example, 𝒟 = {1} with m = 3 (g = 1 − u), is

  Z_0 = [[1, −2^{−h}, 0], [0, 1, −2^{−h}], [−2^{2h}, 0, 1]],

which has determinant 1 − 2^{−h}·2^{h} = 0, b = h, q = 2h, and rank 2 = 3·q/(q+b).

**Corollary 1.1.** For every real β ≥ 0 and every δ > 0 there are two-error decompositions of I_r (for infinitely many r), with q → ∞, b/q → β and ε → 0, such that rank Z ≤ (1/(1+β) + δ) r. Combined with (1.1), the least asymptotic value of rank Z / r is exactly 1/(1+β).

*Proof.* Pick coprime k_0, R_0 with k_0/R_0 < β (any value with 1/(1 + k_0/R_0) < 1/(1+β) + δ; for β = 0 use the identity, Z = I). Take m, 𝒟 from Lemma 1.4, so k/R = k_0/R_0. Given large q and b with b/q → β, choose an integer h ∈ [q/R, b/k]. This interval has length q(b/q − k/R)/k → ∞. Apply Theorem 1 with this h. Its Z lies in 2^{−hk}Z ⊆ 2^{−b}Z and its G lies in 2^{hR}Z ⊆ 2^q Z, ε → 0 because h ≥ q/R → ∞, and rank Z = r R/m = r/(1 + k_0/R_0). The lower bound is (1.1) with ε → 0 and b/q → β. ∎

Remark. In Theorem 1 the error L is strictly upper triangular and G strictly lower triangular, as in the [Book] impostor. The new ingredient is that Z is a polynomial in one weighted cyclic shift, which can lower the rank by any Galois-stable set of roots of unity rather than by m − 1 only.

---

## 2. Reduction modulo p does not increase slice rank

**Lemma 2.** Let A be a discrete valuation ring with fraction field F and residue field κ (for example A = Z_(p), F = Q, κ = F_p, or A = F_q[t]_(π)). Let W be a tensor with entries in A and W̄ its reduction. Then sr_F(W) ≥ sr_κ(W̄). The same holds for every flattening rank.

*Proof.* Take subspaces U_s ⊆ F^{d_s} as in (0.1) with Σ_s dim U_s = sr_F(W), and let M_s = U_s ∩ A^{d_s}. The quotient A^{d_s}/M_s is torsion-free: if c x ∈ M_s with 0 ≠ c ∈ A and x ∈ A^{d_s}, then x ∈ U_s, so x ∈ M_s. A finitely generated torsion-free module over a principal ideal domain is free, so M_s is a direct summand of A^{d_s}. Its rank is a_s = dim U_s, since every vector of U_s has a nonzero multiple in A^{d_s}. Choose a basis f^{(s)}_1, …, f^{(s)}_{d_s} of A^{d_s} whose first a_s vectors form a basis of M_s, hence of U_s over F. Expand W in the product basis f^{(1)}_{i_1} ⊗ … ⊗ f^{(k)}_{i_k}. Its coefficients lie in A, because the change of basis lies in GL_{d_s}(A). Condition (0.1) says exactly that the coefficients with i_s > a_s for every s are zero. Reduce modulo the maximal ideal. The vectors f̄^{(s)}_i form a basis of κ^{d_s}, and the coefficients of W̄ on the same box are zero. So W̄ ∈ Σ_s κ^{d_1} ⊗ … ⊗ span(f̄^{(s)}_1, …, f̄^{(s)}_{a_s}) ⊗ … ⊗ κ^{d_k}, and sr_κ(W̄) ≤ Σ a_s. For a flattening, the same argument applies to the row space of a matrix (one subspace, one leg group). ∎

---

## 3. Support form of the two-error bound: slice rank is linear

**Theorem 3.** Let p be a prime and Y an integral tensor with k ≥ 2 legs. Suppose Y = Z + G + L, where the entries of G lie in pZ_(p) and the entries of L lie in (1/D)Z for a positive integer D (Z is then determined, and needs no hypothesis). Then

  sr_Q(Z) ≥ sr_{F_p}(Ȳ) − sr_Q(L) ≥ sr_{F_p}(Ȳ) − min( |supp L|, min_s |π_s(supp L)| ),  and  |supp L| ≤ D²‖L‖_F²,

where π_s is the projection of a position onto its s-th index. The same holds for every flattening rank in place of sr.

In particular, in the setting of [Book] (Z ∈ 2^{−b}Z, G ∈ 2^q Z, any q ≥ 1, p = 2, D = 2^b; then L = Y − Z − G ∈ 2^{−b}Z), for the diagonal Y = D(d):

  sr(Z) ≥ d − 4^b ‖L‖_F² = d(1 − 4^b ε²).   (3.1)

*Proof.* W := Y − G = Z + L has entries in Z_(p) and W̄ = Ȳ, because G ≡ 0 (mod p). By subadditivity of slice rank, sr(W) ≤ sr(Z) + sr(L), and by Lemma 2, sr(W) ≥ sr_{F_p}(Ȳ). For each s, L = Σ_{i ∈ π_s(supp L)} e_i ⊗ L|_{(s-th index = i)}, with e_i placed on leg s, is a sum of |π_s(supp L)| slices. Also |π_s(supp L)| ≤ |supp L|. Every nonzero entry of L has absolute value at least 1/D, so |supp L| ≤ D²‖L‖_F². For (3.1), sr_{F_2}(D(d) mod 2) = d by the diagonal lemma, and ‖Y‖_F² = d. ∎

**Comparison with [Book] Theorem 12.2.** That theorem gives sr(Z) ≥ (1/27) d^{1/2 − 9t/2} with t = log(1 + 3ε) + b/(b+q). It loses a square root even when ε = 0, and needs t < 1/9 to force growth. Bound (3.1) is linear and needs no relation between b and q. When ε = 0 it gives sr(Z) = d for every b (then L = 0 and Z = Y − G is integral). It is stronger than Theorem 12.2 whenever 4^b ε² ≤ 1 − d^{−1/2}. Theorem 12.2 remains better only when 4^b ε² ≥ 1 while b/q is small and ε is tiny (see Open question 1).

**Sharpness.** (i) b = 0, any k: take Z = Σ_{i>e} e_i^{⊗k}, G = 0, L = Σ_{i≤e} e_i^{⊗k}. Then sr Z = d − e = d − ‖L‖_F². (ii) k = 2 (matrices), every b ≥ 1: take Y = I_{2t}, q = b, Z = I_t ⊗ [[1, 2^{−b}], [2^b, 1]] (rank t), G = −I_t ⊗ [[0,0],[2^b,0]], L = −I_t ⊗ [[0, 2^{−b}],[0,0]]. Then d − 4^b‖L‖_F² = 2t − 4^b·t·4^{−b} = t = rank Z. So the factor D² in Theorem 3 cannot be lowered for matrices at any b.

**Corollary 3.1 ([Book] Problem 12.3 in general form).** Let T^± = A ± √3 B with A, B integral, Y = D(d), and V any tensor with entries in (1/2)Z. Then

  sr(V) ≥ d − 4(‖T⁺ − Y‖_F + ‖T⁻ − V‖_F)².

So if both errors are o(√d), then sr(V) ≥ d − o(d), with no condition on A. Likewise, in the Q(√2) example of [Book] Ch. 12 (V integral), sr(V) ≥ d − (‖T⁺ − Y‖_F + ‖T⁻ − V‖_F)². This improves d^{1/2−o(1)} to d − o(d), and it no longer depends on [AT] Theorem 1.1.

*Proof.* Y = −V + 2A + L with L = (Y − T⁺) + (V − T⁻) = Y + V − 2A ∈ (1/2)Z and ‖L‖_F ≤ the sum of the two errors. Apply Theorem 3 with p = 2, D = 2 (resp. D = 1), Z = −V, G = 2A, and sr(−V) = sr(V). ∎

The worked solution to Problem 12.3 in [Book] asks for 2^{k(d)} | A with k(d) → ∞, which is sufficient but not necessary.

---

## 4. Conjugate slice-rank inequality over number fields and function fields

**Theorem 4.** Let K be a number field of degree n with embeddings σ_1, …, σ_n : K → C, and let p be a prime. Let T be a tensor (k legs) with entries in K such that Tr_{K/Q}(T) has all entries in pZ_(p) ∩ Z. Let Y be an integral tensor. For 2 ≤ j ≤ n let V_j be rational tensors whose entries lie in (1/D)Z. Put

  e_1 = ‖σ_1(T) − Y‖_F,  e_j = ‖σ_j(T) − V_j‖_F (j ≥ 2).

Then

  (a) Σ_{j=2}^n sr_Q(V_j) ≥ sr_Q(Σ_j V_j) ≥ sr_{F_p}(Ȳ) − ⌊D² (Σ_{j=1}^n e_j)²⌋;
  (b) if moreover, entry by entry, Σ_j |σ_j(T) − (target)_j| < 1/D (with target Y for j = 1 and V_j for j ≥ 2), then Σ_{j≥2} sr(V_j) ≥ sr_{F_p}(Ȳ) exactly.

For Y = D(d) the right side is d − ⌊D²(Σ e_j)²⌋. So some conjugate approximant has slice rank at least (d − D²(Σ e_j)²)/(n − 1).

*Proof.* Put Z = −Σ_{j≥2} V_j, G = Tr_{K/Q}(T) = Σ_{j=1}^n σ_j(T), and L = Y − Z − G = (Y − σ_1 T) + Σ_{j≥2} (V_j − σ_j T). L is real, and since Y, G are integral and V_j ∈ (1/D)Z, L has entries in (1/D)Z. The triangle inequality gives ‖L‖_F ≤ Σ e_j. Theorem 3 gives (a), together with subadditivity sr(Σ V_j) ≤ Σ sr(V_j) and sr(−X) = sr(X). In (b) every entry of L has absolute value < 1/D and lies in (1/D)Z, so L = 0 and Theorem 3 applies with sr(L) = 0. ∎

**When is the trace hypothesis automatic? (KNOWN.)** By definition of the inverse different, x ∈ 𝔡_K^{−1} iff Tr(xO_K) ⊆ Z (J. Neukirch, Algebraic Number Theory, Ch. III, §2). Hence Tr(O_K) ⊆ pZ iff O_K ⊆ p𝔡_K^{−1} iff 𝔡_K ⊆ pO_K. This holds for Q(√2) and Q(√3) with p = 2 (𝔡 = (2√2), (2√3)), and for Q(∛2) with p = 3 (𝔡 = (3∛4)), matching [Book] Problems 11.2 and 11.5. For arbitrary K the hypothesis holds for every T with entries in p𝔡_K^{−1}.

**Theorem 4′ (global function fields; exact).** Let A = F_q[t], let K/F_q(t) be a finite separable extension of degree n, and let π ∈ A be irreducible. Let Ω be an algebraic closure of F_q((1/t)), with the absolute value |f|_∞ = q^{deg f} extended to Ω, and let σ_1, …, σ_n : K → Ω be the embeddings over F_q(t). Let T be a tensor over K with Tr_{K/F_q(t)}(T) ∈ π A_(π) ∩ A entrywise, Y a tensor over A, and V_j (j ≥ 2) tensors over (1/D)A for some 0 ≠ D ∈ A. If every entry of every σ_1(T) − Y and σ_j(T) − V_j has absolute value < q^{−deg D}, then

  Σ_{j=2}^n sr_{F_q(t)}(V_j) ≥ sr_{A/π}(Y mod π).

*Proof.* Define Z, G, L as in Theorem 4; Tr = Σ_j σ_j because K/F_q(t) is separable. L has entries in (1/D)A. By the ultrametric inequality each entry of L has absolute value < q^{−deg D}, while a nonzero f/D (f ∈ A) has |f/D|_∞ ≥ q^{−deg D}. So L = 0, Y − G = Z is π-integral, and Z ≡ Y (mod π). Lemma 2 with the discrete valuation ring A_(π) and subadditivity finish the proof. ∎

Over function fields the errors at the n places combine through a maximum rather than a sum, so no loss term appears. This is the function-field form of the [Book] Ch. 11–12 transfer, and it is unconditional.

---

## 5. How many denominator bits a low-slice-rank impostor needs

[Book] Problem 12.4 constructs, for Y = D(d) (three legs), a rank-one Z with b/q = d² − 1 and ‖L‖_F = o(√d), showing that some bound on b/q is needed. The next theorem pins the exponent of d at 1.

Let N(d) be the least N such that {0, 1, …, N} contains a d-element set with no nontrivial three-term arithmetic progression (x + y = 2z with x, y, z in the set forces x = y = z).

**Theorem 5.** Let Y = D(d) on three legs, d ≥ 2.

(a) For every q ≥ 1 there is a decomposition Y = Z + G + L with Z of tensor rank one, G ∈ 2^q Z, Z ∈ 2^{−b}Z with b = 2N(d) q, and ‖L‖_F² ≤ d³ 4^{−q}. With q = ⌈log d⌉ + u, the relative error satisfies ε² ≤ 4^{−u}.

(b) If Z has slice rank 1, or more generally some single-leg flattening of Z has rank ρ, then

  b/q ≥ (1 − ε²) (d/ρ)(1 − λ_ε/q) − 1.

(c) By Behrend's theorem (KNOWN: F. A. Behrend, "On sets of integers which contain no three terms in arithmetical progression", Proc. Nat. Acad. Sci. USA 32 (1946) 331–332), N(d) ≤ d·2^{O(√log d)}. Hence, as ε → 0 and q → ∞, the least ratio b/q that admits a slice-rank-one (or rank-one) Z lies between d − 1 − o(d) and d^{1+o(1)}.

*Proof.* (a) Let S = {s_1, …, s_d} ⊆ {0, …, N} with N = N(d) be 3-AP-free, M = 2^q, and

  Z_{ijk} = M^{s_i} · M^{s_j} · M^{−2 s_k} = M^{e(i,j,k)},  e = s_i + s_j − 2s_k ∈ [−2N, 2N].

Z = u ⊗ u ⊗ w is rank one. Here e = 0 iff s_i + s_j = 2s_k iff i = j = k, by 3-AP-freeness and distinctness of the s_i. Put G_{ijk} = −Z_{ijk} when e > 0 (a multiple of M = 2^q), L_{ijk} = −Z_{ijk} when e < 0, and 0 otherwise. On the diagonal Z = 1 = Y, and off the diagonal Z + G + L = 0 = Y. Entries of Z lie in M^{−2N}Z, so b = 2Nq. Each nonzero entry of L has absolute value ≤ M^{−1}, and there are at most d³ − d of them, so ‖L‖_F² ≤ d³4^{−q} and ε² = ‖L‖_F²/d ≤ d²4^{−q} ≤ 4^{−u}.

(b) If Z has slice rank 1, its single slice v ⊗ M sits on some leg s, and the flattening of Z across s | (other two legs) has rank 1. The flattening of D(d) across that cut is a d × d² matrix consisting of an identity block and zero columns, so D(d) is a product of shared labels (one shared label of size d) with flattening rank d at that cut. [Book] Theorem 8.2 (inequality (1.1) with r = d, R ≤ ρ) gives ρ ≥ (1 − ε²) d (q − λ_ε)/(q + b), which rearranges to the claim.

(c) follows from (a), (b) and Behrend's bound. ∎

Remark. If Z is a sum of r slices all on the same leg, (b) gives b/q ≥ (1 − o(1)) d/r − 1. Monomial constructions Z_{ijk} = M^{α_i + β_j + γ_k} correspond exactly to integer families {(α_i, β_i, γ_i)} with α_i + β_j + γ_k = 0 iff i = j = k (tricolored sum-free families in Z), and b/q = max over (i, j, k) of −(α_i + β_j + γ_k). Part (a) is the case (s_i, s_i, −2s_i). Whether any construction reaches b/q = O(d) is Open question 2.

---

## 6. The Smith-factor adelic inequality: sharp constant over every number field

[Book] Theorem 13.3 ([SAC] §1): for a nonzero integer matrix T of rank r with Smith factors d_1, …, d_r and every λ > 0,

  Σ_p log( r / Σ_j |d_j|_p^λ ) ≤ λ log ‖T‖_F.

**Setting.** Let K be a number field, places v with weights n_v = [K_v : Q_{v_0}]/[K : Q], |·|_v the absolute value extending that of Q_{v_0}, so Σ_v n_v log|c|_v = 0 for c ∈ K^× ([Book] Ch. 13). For an infinite place v let σ_v be a corresponding embedding into C. Let T ∈ K^{m×n} have rank r ≥ 1. For a finite place v, the local ring O_(v) is a discrete valuation ring, so after scaling T by a power of a uniformizer it has a Smith form: T = U diag(δ_{1,v}, …, δ_{r,v}, 0, …) V with U, V invertible over O_(v). The absolute values |δ_{j,v}|_v are well defined. Because the r × r minors of UTV are O_(v)-linear combinations of those of T and conversely (Cauchy–Binet),

  Π_j |δ_{j,v}|_v = max_μ |μ|_v,  over all r × r minors μ of T.   (6.1)

**Theorem 6.** For every λ > 0,

  Σ_{v finite} n_v log( r / Σ_{j=1}^r |δ_{j,v}|_v^λ ) ≤ λ ( Σ_{v|∞} n_v log ‖σ_v T‖_F − ½ log r ).   (6.2)

The left side has finitely many nonzero terms. The constant −½ log r is optimal for every K, r and λ: equality holds for T = δ·P with δ ∈ K^× and P an m × n matrix with r entries ±1 in distinct rows and columns and zeros elsewhere. For K = Q and T integral, (6.2) is [Book] Theorem 13.3 with the extra term −(λ/2) log r. In that case equality holds if and only if T = δP with δ a positive integer and P as above.

*Proof.* Fix one nonzero r × r minor μ_0 of T. Let S be the finite set of finite places where some entry of T is not v-integral or |μ_0|_v ≠ 1. For a finite v ∉ S, T is v-integral, so |δ_{j,v}|_v ≤ 1, and by (6.1) Π_j |δ_{j,v}|_v ≥ |μ_0|_v = 1. So every |δ_{j,v}|_v = 1 and the term is log(r/r) = 0.

For every finite v, the arithmetic–geometric mean inequality gives Σ_j |δ_{j,v}|_v^λ ≥ r Π_j |δ_{j,v}|_v^{λ/r}. Then by (6.1),

  log( r / Σ_j |δ_{j,v}|_v^λ ) ≤ −(λ/r) log max_μ |μ|_v ≤ −(λ/r) log |μ_0|_v.

Multiply by n_v, sum over finite v, and use the product formula for μ_0:

  LHS ≤ −(λ/r) Σ_{v<∞} n_v log|μ_0|_v = (λ/r) Σ_{v|∞} n_v log|σ_v(μ_0)|.

For an infinite place let s_1 ≥ … ≥ s_r > 0 be the nonzero singular values of σ_v T. By Cauchy–Binet, Σ_μ |σ_v μ|² = e_r(s_1², …, s_r², 0, …) = Π_{i≤r} s_i². By the AM–GM inequality,

  |σ_v μ_0| ≤ Π_{i≤r} s_i ≤ (Σ_i s_i² / r)^{r/2} = (‖σ_v T‖_F² / r)^{r/2}.

So log|σ_v μ_0| ≤ r log‖σ_v T‖_F − (r/2) log r. Since Σ_{v|∞} n_v = 1, (6.2) follows.

*Equality for T = δP.* Locally, P has Smith factors all 1, so δ_{j,v} = δ for all j and the left side is Σ_{v<∞} n_v (−λ log|δ|_v) = λ Σ_{v|∞} n_v log|σ_v δ|. On the right, ‖σ_v T‖_F = |σ_v δ| √r, so the right side is the same.

*Only if (K = Q, T integral).* Suppose equality holds. Then every step above is an equality for the chosen μ_0. (i) Equality in AM–GM at each prime p means all |d_j|_p are equal for each p, so the positive integers d_j are all equal to some δ. (ii) Equality |μ_0| = (Σ_μ |μ|²)^{1/2} means μ_0, on rows I and columns J, is the only nonzero r × r minor. Then every row i ∉ I is zero. Indeed, rows I are independent and span the row space, so row_i = Σ_{l∈I} c_l row_l. Replacing row l by row i in μ_0 gives the minor c_l μ_0 by multilinearity, which must vanish, so c_l = 0. Likewise every column outside J is zero. Hence T is an invertible r × r block M padded by zeros. (iii) Equality in the singular-value AM–GM makes all s_i equal to s, so M Mᵀ = s² I (a symmetric matrix with the single eigenvalue s²). By (i), M = δ M′ with M′ integral and all Smith factors 1, so M′ ∈ GL_r(Z). Then M′M′ᵀ = (s/δ)² I, and taking determinants gives (s/δ)^{2r} = 1. So M′ is an integral orthogonal matrix. Each row is an integer vector of norm 1, hence ±e_j, and orthogonality puts these in distinct columns. So M′ is a signed permutation matrix. ∎

Remark. The intermediate inequality LHS ≤ (λ/r) Σ_{v|∞} n_v log‖∧^r σ_v T‖_2 − (λ/r) h(∧^r T) also follows: replace μ_0 by the vector of all minors and keep the height of the Plücker point. Over Q with integral T it reads LHS ≤ (λ/r) log D with D = d_1⋯d_r, the middle step of the [Book] proof. The ½ log r gain is the same arithmetic–geometric loss as in the [SAC] introduction's remark that Bost and Chen sharpened a Bost–Künnemann slope bound by ½ log q for a rank-q generator. Theorem 6 records its exact form for Smith factors, with equality cases, over every number field.

---

## Enumeration-only data

These are computational checks only, not proofs. They are C++ programs `check_cycle.cpp` and `check_smith.cpp`, compiled with g++ -O2 -std=c++17.

1. Theorem 1, 13 cases: (m, 𝒟, h) = (3,{3},5), (3,{1},5), (4,{2},4), (4,{4},4), (5,{5},3), (6,{3},3), (6,{2,6},3), (8,{2,8},3), (10,{10},2), (10,{5},2), (10,{2,10},2), (12,{4,12},2), (12,{3,6},2). In every case the rank of 2^{hk}Z_0 modulo the primes 10⁹+7, 998244353 and 10⁹+9 equals R = m − k, the divisibility and denominator exponents are as stated, and ⌈B(m, q, b, ε)⌉ = R. Examples: m = 10, 𝒟 = {10}, h = 2 gives k = 4, R = 6, q = 12, b = 8, ε ≈ 0.244, B ≈ 5.490, ceiling 6. m = 12, 𝒟 = {3,6}, h = 2 gives R = 8, B ≈ 7.934. m = 8, 𝒟 = {2,8} (g = 1 + u + u⁴ + u⁵, not a polynomial in a single power of T) gives R = 3, B ≈ 2.906.
2. Theorem 6 over Q: 59 994 tests on random integer matrices of size up to 4 × 4 with entries up to 12, λ ∈ {1/4, 1, 3}, Smith factors computed from determinantal divisors. There were no violations of (6.2). Every case of equality was a scaled partial signed permutation matrix, and every scaled partial signed permutation gave equality.

---

## Open questions

1. (Slice rank between the two regimes.) Let Y = D(d) on three legs and Y = Z + G + L with Z ∈ 2^{−b}Z, G ∈ 2^q Z. If b/q → 0 and ‖L‖_F/√d → 0 but 4^b‖L‖_F² is unbounded, must sr(Z) ≥ (1 − o(1)) d? Theorem 3 settles the case 4^b ε² → 0, and the matrix analogue holds by (1.1). [Book] Theorem 12.2 gives only d^{1/2−o(1)}.
2. (Linear denominators for rank-one impostors.) In Theorem 5, is the least b/q admitting a slice-rank-one (or rank-one) Z with ε → 0 equal to Θ(d)? It lies in [d − 1 − o(d), 2N(d)]. For monomial constructions this is a question about the least exponent range of tricolored sum-free families in Z (remark after Theorem 5).
3. (Exact single-cut curve at finite precision.) For fixed (r, q, b) with q not large, determine min rank Z over decompositions with ‖L‖_F ≤ ε√r. Theorem 1 settles it only for h ≥ h_0 on the lattice b/q = k/R.
4. (Tensor version of Theorem 1.) For the k-leg diagonal, determine the least asymptotic value of sr(Z)/d as a function of β = lim b/q. By Theorem 3 it is 1 at β = 0 when 4^b ε² → 0, and by Theorem 5 it reaches 1/d at β ≈ d^{1+o(1)}.

## Relation to earlier work

Theorem 1 generalizes the rank-one impostor of [Book] Ch. 8 and Problem 8.3, adapted there from the precision discussion after [AT] Theorem 6.1. The precision discussion in [AT] Theorem 2.1 does not address sharpness at intermediate ratios. Theorems 3–5 bear on [Book] Theorem 12.2 and Problems 12.3–12.4. Theorem 3 replaces the planar route, which goes through [AT] Theorem 1.1, by Tao's diagonal lemma and a reduction lemma. Theorem 4 extends the quadratic transfer of [Book] Theorem 11.2 and Ch. 12 to every number field and to global function fields, for slice rank rather than the planar supremum. Theorem 6 sharpens [Book] Theorem 13.3 ([SAC] §1), in the spirit of the Bost–Chen ½ log q refinement that [SAC] cites. The repository notes ArithmeticTensorEngine, ArithmeticTensorFrontiers and ArithmeticTensorBounds work with integral cokernels, scale selection and diagonal measurements of colouring tensors. None of them treats the sharpness of the Ch. 8, 12 or 13 inequalities.
