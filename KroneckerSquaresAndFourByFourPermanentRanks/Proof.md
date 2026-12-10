# Kronecker squares and the ranks of the 4×4 permanent: definitions, statements, proofs

Throughout, k is an algebraically closed field. For a tensor S in a product of finite-dimensional spaces, R(S) is its rank and BR(S) its ordinary (Segre) border rank: the least r such that S lies in the Zariski closure σ_r of the set of sums of at most r decomposable tensors. Ranks are computed over k with all factors kept separate unless said otherwise.

## 0. Objects and the cited inputs

**Row tensors.** For n ≥ 1 and ε ∈ {+,−}, let e_1, …, e_n be the standard basis of k^n and

  R_n^ε = Σ_{σ ∈ S_n} χ_ε(σ) e_{σ(1)} ⊗ ⋯ ⊗ e_{σ(n)} ∈ (k^n)^{⊗n},

with χ_+ = 1, χ_− = sgn. R_n^+ is the symmetric tensor of the monomial x_1⋯x_n (up to the factor n!, see §3), and R_n^− is the Levi-Civita (row determinant) tensor. In characteristic 2 they coincide.

**Coefficient tensors.** Let V_n = k^n ⊗ k^n with basis x_{ij} = e_i ⊗ f_j. Following [A] (2612.00984),

  T_n^ε = Σ_{ρ,σ ∈ S_n} χ_ε(ρ) χ_ε(σ) x_{ρ(1)σ(1)} ⊗ ⋯ ⊗ x_{ρ(n)σ(n)} ∈ V_n^{⊗n}.

**Factorwise Kronecker product.** For S ∈ U_1 ⊗ ⋯ ⊗ U_n and S' ∈ U'_1 ⊗ ⋯ ⊗ U'_n, S ⊠ S' ∈ (U_1⊗U'_1) ⊗ ⋯ ⊗ (U_n⊗U'_n) is the image of S ⊗ S' under the regrouping isomorphism. It is bilinear in (S, S') and (u_1⊗⋯⊗u_n) ⊠ (u'_1⊗⋯⊗u'_n) = (u_1⊗u'_1) ⊗ ⋯ ⊗ (u_n⊗u'_n).

**Input A** ([A, Theorem 1.1], computer-certified there; the rank computations are not rechecked here). BR(T_4^±) ≥ 52 if char k ∈ {0, 2, 3}, and BR(T_4^±) ≥ 44 in every characteristic.

**Input B** ([A, Proposition 6.1], border substitution of Landsberg–Michałek). For 2 ≤ m < n, either sign, every characteristic: BR(T_n^ε) ≥ C(n,m)^2 − 1 + BR(T_m^ε). We re-derive the analogous statement for row tensors in Lemma 5.1 and check the argument of [A] there.

What we checked in [A] (K2): the rank-one cost formula C(m−1,p)C(n−1,q) of the projected Koszul map, the bound BR ≥ ⌈rank/cost⌉, the arithmetic 51·441 = 22491 < 22560 ≤ 22666, and the substitution proof of Proposition 6.1. The finite-field ranks of Proposition 3.1 and the integer certificates of §4 of [A] are taken as stated.

## 1. Kronecker squares

**Lemma 1.1.** T_n^ε = R_n^ε ⊠ R_n^ε under V_n = k^n ⊗ k^n, over Z and hence in every characteristic.

*Proof.* R_n^ε ⊠ R_n^ε = Σ_{ρ,σ} χ_ε(ρ)χ_ε(σ) ⊗_t (e_{ρ(t)} ⊗ f_{σ(t)}) = Σ_{ρ,σ} χ_ε(ρ)χ_ε(σ) ⊗_t x_{ρ(t)σ(t)}. ∎

**Lemma 1.2 (submultiplicativity).** R(S⊠S') ≤ R(S)R(S') and BR(S⊠S') ≤ BR(S)BR(S'), over any algebraically closed field.

*Proof.* The rank statement follows from bilinearity and the displayed identity for decomposable tensors. For border rank, the map φ(S,S') = S⊠S' is a morphism of affine spaces, and it sends X_r × X_{r'} into X_{rr'}, where X_r is the set of sums of at most r decomposable tensors. Over an algebraically closed field the Zariski closure of a product of subsets of two affine spaces is the product of the closures, so φ(σ_r × σ_{r'}) = φ(cl(X_r × X_{r'})) ⊂ cl(φ(X_r × X_{r'})) ⊂ σ_{rr'}. ∎

**Corollary 1.3.** BR(R_n^ε) ≥ ⌈√BR(T_n^ε)⌉. In particular, by Input A, BR(R_4^±) ≥ 8 when char k ∈ {0,2,3}, and BR(R_4^±) ≥ 7 in every characteristic (7² = 49 ≥ 44 > 36).

## 2. The Glynn decomposition of the row permanent tensor

**Lemma 2.1.** If 2 is invertible in k, then with ℓ_δ = Σ_i δ_i e_i for δ ∈ {±1}^n, δ_1 = 1,

  2^{n−1} R_n^+ = Σ_{δ ∈ {±1}^n, δ_1 = 1} (δ_2⋯δ_n) ℓ_δ^{⊗n}.

Hence R(R_n^+) ≤ 2^{n−1}, and the decomposition is symmetric.

*Proof.* The coefficient of e_{w_1}⊗⋯⊗e_{w_n} on the right is Π_{i=2}^n Σ_{δ_i = ±1} δ_i^{1+c_i}, where c_i is the number of occurrences of i in the word w. A factor is 2 if c_i is odd and 0 otherwise. If all c_i (i ≥ 2) are odd then Σ_{i≥2} c_i = (n−1) + 2t with t ≥ 0 and c_1 = 1 − 2t ≥ 0, so t = 0 and every letter occurs exactly once: w is a permutation, with coefficient 2^{n−1}. ∎

This is the tensor form of Glynn's formula [G]. Combined with Lemmas 1.1 and 1.2:

**Corollary 2.2.** If char k ≠ 2, then T_n^+ = 4^{1−n} Σ_{δ,δ'} (Πδ)(Πδ') (ℓ_δ ⊗ ℓ_{δ'})^{⊗n}, so R(T_n^+) ≤ 4^{n−1}, with a symmetric decomposition.

## 3. Theorem 1: the ordinary border rank of the x_1x_2x_3x_4 tensor

**Theorem 1.**
(a) If char k ∈ {0, 3}, then BR(R_4^+) = R_sym-border(R_4^+) = 8; in particular the ordinary border rank of the symmetric tensor of x_1x_2x_3x_4 is 8.
(b) If char k ≥ 5, then 7 ≤ BR(R_4^+) ≤ 8.
(c) If char k = 2, then 8 ≤ BR(R_4^+) = BR(R_4^−) ≤ 12.
(d) BR(R_4^−) ≥ 8 in characteristics 0, 2, 3 and ≥ 7 in every characteristic.

*Proof.* Lower bounds: Corollary 1.3. Upper bound 8 for char ≠ 2: Lemma 2.1 with n = 4, and its decomposition is symmetric, so the symmetric border rank is at most 8 too; symmetric border rank is at least ordinary border rank. In characteristic 2, R_4^+ = R_4^−, and Houston, Goucher and Johnston [HGJ] prove that the 4×4 determinant tensor has rank 12 over F_2; a decomposition over F_2 is one over k, so BR ≤ R ≤ 12. ∎

*Remarks.* (i) Over C, the symmetric (Waring) border rank of x_0x_1x_2x_3 equal to 8 follows from Theorem 8.21 of Mańdziuk–Ventura [MV], whose hypothesis a_n ≥ Σ_{i<n} a_i − 2 holds for exponents (1,1,1,1). That part is therefore prior art. Before [MV], Oeding [O] notes that only the lower bound 7 (Guan) was known for xyzw, and [O] has since been withdrawn by its author for a technical error. The statement of Theorem 1(a) about ordinary border rank is stronger, because ordinary border rank can be strictly smaller than symmetric border rank (Shitov). Theorem 1(a) shows the two agree for x_1x_2x_3x_4, and it also covers characteristic 3. (ii) The proof uses no apolarity: it is "square, then apply a flattening bound to the square". A lower bound L for a Kronecker square gives the lower bound ⌈√L⌉ for the factor. This beats every direct flattening of R_4^+ because the square has 16-dimensional factors, which leaves room for the projected Koszul maps of [A].

## 4. Theorem 2: Waring and symmetric ranks of perm_4 and det_4

Let s : S^d W → W^{⊗d} be the symmetrizer, s(w_1⋯w_d) = Σ_{τ ∈ S_d} w_{τ(1)} ⊗ ⋯ ⊗ w_{τ(d)}. It is well defined and linear in every characteristic. Write perm_4, det_4 ∈ S^4 V_4 for the usual forms in the x_{ij}.

**Lemma 4.1.** s(perm_4) = T_4^+ and s(det_4) = T_4^−. For linear forms ℓ_1, …, ℓ_4, s(ℓ_1ℓ_2ℓ_3ℓ_4) = L^{⊗4} R_4^+, where L : k^4 → V_4 sends e_i ↦ ℓ_i.

*Proof.* s(Π_i x_{iσ(i)}) = Σ_τ ⊗_t x_{τ(t), στ(t)}. Summing over σ with weight χ_ε(σ) and substituting ρ = τ, π = στ, a bijection S_4 × S_4 → S_4 × S_4 with χ_ε(σ) = χ_ε(ρ)χ_ε(π), gives T_4^ε. The second identity is the definition of s. ∎

**Theorem 2.** Let char k = 0.
(a) The Waring rank and the Waring border rank of perm_4 lie in [52, 64]; so do BR(T_4^+) and the symmetric border rank of T_4^+.
(b) The Waring rank and the Waring border rank of det_4 are at least 52.
If char k = 3, then 52 ≤ BR(T_4^+) ≤ R_sym(T_4^+) ≤ 64 as tensors.

*Proof.* If f = Σ_{a ≤ r} λ_a ℓ_a^4 (or a limit of such), then s(f) = 24 Σ λ_a ℓ_a^{⊗4} (or a limit), so BR(s(f)) ≤ Waring border rank ≤ Waring rank. Lemma 4.1 and Input A give 52. For the upper bound, Corollary 2.2 gives 64 symmetric terms (ℓ_δ⊗ℓ_{δ'})^{⊗4}; since s is injective on S^4 in characteristic 0, the corresponding identity 24·perm_4 = 4^{−3} Σ ± (ℓ_δ⊗ℓ_{δ'})^4 holds, where ℓ_δ⊗ℓ_{δ'} denotes the linear form Σ_{ij} δ_iδ'_j x_{ij}. The char 3 statement is Input A plus Corollary 2.2. ∎

*Remark.* The previous lower bounds we know of are 35 for the Waring rank of perm_4 (Shafiei [Sh]) and 50 for det_4 (Derksen–Teitler [DT]). [A] states the symmetric border-rank bound 52 but does not draw the Waring-rank comparison.

## 5. Theorem 3: border product rank of perm_4 and det_4

The product rank pr(f) of a form f of degree d is the least r with f = Σ_{s ≤ r} Π_{i ≤ d} ℓ_{s,i}, the top fan-in of a homogeneous ΣΠΣ circuit. The border product rank bpr(f) is the least r with f in the Zariski closure of that set. Always bpr ≤ pr.

**Theorem 3.**
(a) If char k ∈ {0, 3}, then bpr(perm_4) ≥ 7 and bpr(det_4) ≥ 7.
(b) If char k ≥ 5, then bpr(perm_4), bpr(det_4) ≥ 6.
(c) If char k ≠ 2, then pr(perm_4) ≤ 8 (Glynn [G]).
Hence, in characteristics 0 and 3, bpr(perm_4) and pr(perm_4) both lie in {7, 8}.

*Proof.* Suppose f ∈ cl{Σ_{s ≤ r} Π_i ℓ_{s,i}}. Since s is linear, hence Zariski continuous, s(f) ∈ cl{Σ_{s ≤ r} L_s^{⊗4} R_4^+} by Lemma 4.1. Each L_s^{⊗4}R_4^+ has rank at most R(R_4^+) ≤ 8 (Lemma 2.1, char ≠ 2). So BR(s(f)) ≤ 8r. With f = perm_4 or det_4, s(f) = T_4^± (Lemma 4.1). Input A gives 8r ≥ 52, so r ≥ 7, in characteristics 0 and 3, and 8r ≥ 44, so r ≥ 6, in characteristic ≥ 5. Part (c): perm_n = 2^{1−n} Σ_{δ_1 = 1} (Πδ) Π_i (Σ_j δ_j x_{ij}) has 2^{n−1} products [G]. ∎

*Remarks.* Earlier bounds on pr(perm_4) are 5, from Shafiei's Waring bound together with the Ilten–Teitler comparison [IT], and the improvement recorded from Ilten–Süß [IS] (6; we did not recheck this value). For det_4 the ordinary bound pr(det_4) ≥ 7 already follows from [DT] and [IT]. The border bounds are new as far as we know. The comparison argument for ordinary product rank in [IT] uses Waring rank and characteristic 0; the argument above works with ordinary border rank and so also in characteristic 3. Nisan–Wigderson partial derivatives give bpr(perm_n) ≥ C(n, ⌊n/2⌋), which is 6 at n = 4.

## 6. Theorem 4: n×n coefficient tensors and row tensors

**Lemma 6.1 (substitution for row tensors).** For 1 ≤ m < n, either sign, every characteristic: BR(R_n^ε) ≥ C(n,m) − 1 + BR(R_m^ε).

*Proof.* We follow [A, Prop. 6.1] and [LM, Prop. 2.3]. Group the first n − m factors. Contraction with e_{a_1}⊗⋯⊗e_{a_{n−m}} is zero unless the a_i are distinct, and otherwise gives ±R_A, where A = [n] ∖ {a_i} and R_A = Σ_{bijections β: [m] → A} χ_ε(β) e_{β(1)}⊗⋯⊗e_{β(m)} (signs relative to the increasing order of A). The image E is spanned by the C(n,m) tensors R_A. They have disjoint supports and unit coefficients, so they are linearly independent in every characteristic. The line form of substitution, BR(T) ≥ dim E − 1 + min_{0 ≠ v ∈ E} BR(v), is proved in [A, Prop. 6.1] for any number of remaining factors and every characteristic; we checked that proof. For 0 ≠ v = Σ c_A R_A, the diagonal torus t·e_i = t^{w_i}e_i with w_i = 2^i acts on R_A by t^{m·w(A)}, with w(A) = Σ_{i∈A} w_i, and these are distinct for distinct A. Normalizing by the least weight in the support and letting t → 0 degenerates v to a nonzero multiple of a single R_A. R_A is a copy of R_m^ε under a coordinate inclusion with a left inverse, so BR(v) ≥ BR(R_m^ε). ∎

**Theorem 4.**
(a) Write b_n^ε for the best lower bound on BR(T_n^ε) and r_n^ε for that on BR(R_n^ε). Lemma 6.1, Input B and Corollary 1.3 give the recursions b_n ≥ max_m (C(n,m)^2 − 1 + b_m), r_n ≥ max_m (C(n,m) − 1 + r_m) and r_n ≥ ⌈√b_n⌉. Starting from b_2 = 4 (T_2 is a 4×4 matrix of rank 4) and r_2 = 2, in every characteristic:

| n | lower bound on BR(T_n^±) (all char) | bound in [A, Cor. 6.2] (all char) | classical flattening C(n,⌊n/2⌋)^2 |
|---|---|---|---|
| 3 | 12 | — | 9 |
| 5 | 111 | 68 | 100 |
| 6 | 411 | 268 | 400 |
| 9 | 15986 | 15919 | 15876 |
| 10 | 63614 | 44143 | 63504 |

The derivations are b_3 ≥ 9 − 1 + b_2 = 12; b_5 ≥ C(5,3)^2 − 1 + b_3 = 111; b_6 ≥ C(6,3)^2 − 1 + b_3 = 411; b_9 ≥ C(9,5)^2 − 1 + b_5 = 15986; b_10 ≥ C(10,5)^2 − 1 + b_5 = 63614. In characteristics 0, 2, 3 the bound in [A, Cor. 6.2] is 51 larger (76, 276, 15927, 44151), and it is still exceeded at n = 5, 6, 9, 10. For n = 7, 8 the bound of [A] (1276 and 4951 in char 0, 2, 3) remains the best this recursion gives.
(b) **Correction to [A, Cor. 6.2].** For n = 5, 6 and every n ≥ 10, the bound C(n,4)^2 + 51 of [A] is weaker than the classical flattening bound C(n,⌊n/2⌋)^2 (100 > 76, 400 > 276, and C(n,⌊n/2⌋) ≥ C(n,4) + 1 with C(n,⌊n/2⌋)^2 − C(n,4)^2 ≥ 2C(n,4) + 1 > 51 for n ≥ 10). The corollary is the best bound available only for n ∈ {7, 8}; at n = 9 it is barely above the flattening and below (a).
(c) Upper bounds: BR(T_3^+) ≤ 16 if char ≠ 2 (Lemma 1.2 with R(R_3^+) ≤ 4 from Lemma 2.1), and BR(T_3^−) ≤ 25 in characteristic 0 (Lemma 1.2 with R(R_3^−) ≤ 5, Derksen's rank-5 decomposition of the 3×3 determinant tensor). Hence 12 ≤ BR(T_3^+) ≤ 16. R(T_n^+) ≤ 4^{n−1} if char ≠ 2 (Corollary 2.2). BR(T_4^−) ≤ 144 over C (Lemma 1.2 with BR(R_4^−) = 12 [HJK]). In characteristic 2, BR(T_4) ≤ 144 (Lemma 1.2 with [HGJ]).
(d) Order of growth: C(n,⌊n/2⌋)^2 ≤ BR(T_n^+) ≤ 4^{n−1} for char ≠ 2, so BR(T_n^+) is determined up to a factor (π/8 + o(1))·n.
(e) Row permanent tensors in characteristics 0, 2, 3: r_3 = 4, r_4 = 8 (Theorem 1), r_5 ≥ 13, r_6 ≥ 23, r_7 ≥ 42, r_8 ≥ 77, r_9 ≥ 138, r_10 ≥ 264. For n = 7, 8 these use r_4 = 8: C(7,4) − 1 + 8 = 42 > 38 and C(8,4) − 1 + 8 = 77 > 68. The flattening bound C(n,⌊n/2⌋) is 35 and 70 there. In every characteristic, the same with r_4 ≥ 7 gives r_7 ≥ 41 and r_8 ≥ 76.

*Proof.* (a) and (e) are the recursions with the stated base cases; r_3 ≥ C(3,2) − 1 + r_2 = 4, matched by Lemma 2.1 when char ≠ 2. (b) is arithmetic. For n ≥ 10, C(n,5) > C(n,4) and the gap C(n,⌊n/2⌋) − C(n,4) ≥ 1, so the squared gap is at least 2C(n,4) + 1 ≥ 421. (c) and (d) are Lemma 1.2, Corollary 2.2, the cited values, and C(n,⌊n/2⌋) ~ 2^n √(2/(πn)). ∎

## 7. The identity-testing side (2612.01020): what transfers and what does not

The read-k identity tests of [K] (2612.01020) were crossed with our decision problems for tensors and bilinear systems. We record the outcome as no-go statements, each with its reason, so that they are not proposed again.

N1 (killed, prior art). *Testing whether two rank-r decompositions define the same n-factor tensor.* The difference is a set-multilinear depth-3 formula. This is read-2r, but it is already handled by the Raz–Shpilka white-box test for noncommutative/set-multilinear formulas and by Forbes–Shpilka quasipolynomial hitting sets for read-once oblivious ABPs, in every characteristic and without a bound on r. [K] adds nothing here.

N2 (killed, prior art). *Verifying a border decomposition ε^{−h} Σ_a ⊗_i u_a^i(ε) → T.* Interpolation in ε reduces this to finitely many ROABP identities of width r(deg+1), the same tools as in N1.

N3 (no gain). *Hitting sets to lower bounds.* A hitting set of size 2^{O_k(log² n)} for n-variable read-k formulas yields, by Heintz–Schnorr, explicit non-read-k polynomials on O_k(log² n)·polylog variables. That gives no new lower bound against our explicit families (perm_m, det_m, Manin-type forms), which are already excluded from read-k for k = o(m) by Kalorkoti's Ω(m³) formula-size bound. Subformulas without variables collapse to one scalar, and chains of affine scalar operations compose, so a read-k formula has O(km²) leaves.

N4 (no transfer found). *Determinantal complexity.* We found no route from BR(T_m^+) to dc(perm_m). A determinantal representation pads to x_0^{N−m}perm_m, a form of degree N, and its coefficient tensor lives in a different format. Border rank of the degree-m coefficient tensor gives no information about the padded degree-N tensor that is comparable with the known dc bounds (dc(perm_m) = Ω(m³)).

Positive remark (from [K], not new here): in characteristics 2 and 3, [K] gives the first deterministic polynomial-time white-box and quasipolynomial black-box tests for general read-4 formulas. The earlier Kaplan–Shpilka tests need characteristic 0 or at least 5. Any of our identity problems in characteristic 2 or 3 that reduce to read-4 formulas inherit these tests.

## References

[A] Hexagon 2612.00984, *Border rank at least fifty-two for the 4×4 determinant and permanent coefficient tensors via Hauenstein–Oeding–Ottaviani–Sommese flattenings* (2026).
[K] S. Kintali, Hexagon 2612.01020, *Deterministic Polynomial Identity Testing for Bounded-Read Arithmetic Formulas* (2026).
[DT] H. Derksen, Z. Teitler, Lower bound for ranks of invariant forms, J. Pure Appl. Algebra 219 (2015).
[G] D. G. Glynn, The permanent of a square matrix, European J. Combin. 31 (2010).
[HGJ] R. Houston, A. P. Goucher, N. Johnston, A new formula for the determinant and bounds on its tensor and Waring ranks, arXiv:2301.06586; Combin. Probab. Comput. (2024).
[HJK] J. I. Han, J.-H. Ju, Y. Kim, The border rank of the 4×4 determinant tensor is twelve, arXiv:2510.11051.
[IS] N. Ilten, H. Süß, Fano schemes for generic sums of products of linear forms, arXiv:1610.06770.
[IT] N. Ilten, Z. Teitler, Product ranks of the 3×3 determinant and permanent, Canad. Math. Bull. 59 (2016).
[LM] J. M. Landsberg, M. Michałek, A 2n² − log₂(n) − 1 lower bound for the border rank of matrix multiplication, IMRN 2018.
[MV] T. Mańdziuk, E. Ventura, Border apolarity and varieties of sums of powers, arXiv:2310.19625, Theorem 8.21.
[O] L. Oeding, Border ranks of monomials, arXiv:1608.02530 (withdrawn by the author, 2024).
[Sh] N. Shafiei, Apolarity for determinants and permanents of generic matrices, J. Commut. Algebra 7 (2015).
