# Asymptotic restriction of tensors is field-invariant; exact finite-level gap for field multiplication

**Status:** informal, for review; not independently audited. The field-invariance statement is close to known restriction-of-scalars arguments; the novelty is the exact finite-level formula and the explicit Hasse consequences.

## Headline

The asymptotic restriction preorder of tensors does not depend on the field. For every field extension L/K and all tensors T, S with entries in K, T ≲_K S holds if and only if T ≲_L S. Hence asymptotic rank, asymptotic subrank and the extremal values of Strassen's spectrum are the same over Q, every Q_v, Q̄ and C, so the Hasse principle holds for them automatically. The finite-level gap is nevertheless permanent and has an exact arithmetic formula. For a finite separable extension L/K of degree d over an infinite field K, whose Galois closure has group G:

R_K(μ_L^{⊠m}) = 2d^m − |G|^{-1} Σ_{g∈G} fix(g)^m and R_{K̄}(μ_L^{⊠m}) = d^m.

So the rank ratio between the arithmetic and geometric fields tends to exactly 2 − 1/|G|, while the asymptotic ranks agree.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Scalar-restriction lemma. Let K ⊂ L be any field extension and X, Y order-k tensors over K. If X ≤_L Y, then for some finite extension F/K of degree d, X is a K-restriction of the direct sum of d^{k−1} copies of Y. For K infinite, k = 3 and F/K simple, 2d − 1 copies suffice. | PROVED |
| 2 | Field invariance. T ≲_K S ⟺ T ≲_L S for every extension L/K. Consequently R̃_K = R̃_L and Q̃_K = Q̃_L. Every point of Δ_L restricts to a point of Δ_K, and the restricted points already attain min_{Δ_K} and max_{Δ_K} on K-tensors. For a number field K and every place v: R̃_K = R̃_{K_v} = R̃_{K̄} = R̃_C, and likewise for Q̃ and ≲. | PROVED |
| 3 | Exact rank of powers of field-multiplication tensors: R_K(μ_L^{⊠m}) = 2d^m − t_m with t_m = \|X^m/G\| = \|G\|^{-1} Σ_g fix(g)^m, while R_{K̄}(μ_L^{⊠m}) = d^m. Hence R_K/R_{K̄} → 2 − 1/\|G\|. For every quadratic field: R_Q = 3·2^{m−1} against R_{Q̄} = 2^m. Also t_m ≤ Q_K(μ_L^{⊠m}) ≤ d^m − 1 < d^m = Q_{K̄}(μ_L^{⊠m}). | PROVED |
| 4 | Every non-asymptotic invariant drops; no asymptotic one does. The 2×2×2 tensor T_i of multiplication in Q(i) has rank, border rank, subrank and border subrank (3, 3, 1, 1) over Q and over R, and (2, 2, 2, 2) over Q(i). Its asymptotic rank and asymptotic subrank are 2 over both fields. Every Strassen upper support functional equals 2 on every nondegenerate 2×2×2 tensor over every field. | PROVED |
| 5 | Lind–Reichardt tensor (rank 9 over Q, 8 over every completion): R_Q(T_LR^{⊠m}) ≤ 3·8^m for all m, so R̃_Q(T_LR) ≤ 8. The rational Hasse defect never compounds under tensor powers. | PROVED, given the cited input that R_{Q(√2)}(T_LR) = 8 |
| 6 | Computability contrast. Rank over Q is undecidable. Over Q, however, {(T, x) : R̃(T) < x} and {(T, x) : Q̃(T) > x} are computably enumerable, uniformly in tensors with rational entries and rational x, and T ≲ S is a Π⁰₂ relation. | PROVED (undecidability via Bhargava–Burungale, arXiv 2611.16130). |

---

## Conventions

K is a field. An order-k tensor over K is an element of K^{n_1} ⊗ … ⊗ K^{n_k}; most statements are for k = 3, but Items 1, 2 and 6 hold for all k ≥ 3.

- **Restriction.** X ≤_K Y means X = (A_1 ⊗ … ⊗ A_k)Y for K-linear maps A_i.
- **Direct sum, product and unit tensors.** ⊕ is the direct sum and ⊠ the Kronecker product. ⟨n⟩ = Σ_{i=1}^n e_i^{⊗k} is the unit tensor.
- **Rank, subrank and border variants.** R_K(X) = min{r : X ≤_K ⟨r⟩} and Q_K(X) = max{r : ⟨r⟩ ≤_K X}. Border rank and border subrank use degeneration over K[ε] in the usual way.
- **Asymptotic rank and subrank.** R̃_K(X) = lim_n R_K(X^{⊠n})^{1/n} = inf_n R_K(X^{⊠n})^{1/n}, and Q̃_K(X) = lim_n Q_K(X^{⊠n})^{1/n} = sup_n Q_K(X^{⊠n})^{1/n}. Both limits exist by Fekete's lemma: R is submultiplicative and Q is supermultiplicative under ⊠.
- **Asymptotic restriction.** X ≲_K Y means X^{⊠n} ≤_K ⟨2^{o(n)}⟩ ⊠ Y^{⊠n}.
- **Asymptotic spectrum.** Δ_K is Strassen's asymptotic spectrum: the set of maps φ from order-k tensors over K to R_{≥0} with φ(⟨n⟩) = n, φ(X ⊕ Y) = φ(X) + φ(Y) and φ(X ⊠ Y) = φ(X)φ(Y), and with X ≤_K Y ⇒ φ(X) ≤ φ(Y).

**Strassen duality** ([Str88]: V. Strassen, *The asymptotic spectrum of tensors*, J. reine angew. Math. 384 (1988), spectral characterization theorem, valid over an arbitrary field; also Wigderson–Zuiddam, *Asymptotic spectra: theory, applications and extensions*, the duality theorem for tensors). For nonzero tensors over K:

- X ≲_K Y ⟺ φ(X) ≤ φ(Y) for all φ ∈ Δ_K;
- R̃_K(X) = max_{Δ_K} φ(X) and Q̃_K(X) = min_{Δ_K} φ(X).

**Structure tensors.** For a finite-dimensional K-algebra A with basis (a_i), its structure tensor is μ_A = Σ_{i,j} a_i^* ⊗ a_j^* ⊗ a_i a_j ∈ A^* ⊗ A^* ⊗ A. Then R_K(μ_A) is the bilinear complexity of A. Standard facts:

- (F1) A ≅ B ⇒ μ_A ≅ μ_B.
- (F2) μ_{A×B} = μ_A ⊕ μ_B.
- (F3) μ_{A⊗_K B} = μ_A ⊠ μ_B.
- (F4) μ_A viewed over L is μ_{A⊗_K L}, the structure tensor of the L-algebra A ⊗_K L.

---

## Item 1. Scalar-restriction lemma (PROVED)

**Lemma 1a (finite extensions).** Let F/K be a finite extension of degree d. Fix a K-basis e_1 = 1, e_2, …, e_d of F and a K-linear λ: F → K with λ(1) = 1. Let τ_λ ∈ (K^d)^{⊗k} be the tensor with coordinates τ_{j_1…j_k} = λ(e_{j_1} ⋯ e_{j_k}). If X and Y are order-k tensors over K and X ≤_F Y, then X ≤_K τ_λ ⊠ Y. Moreover R_K(τ_λ) ≤ d^{k−1}, so X ≤_K ⟨d^{k−1}⟩ ⊠ Y. For k = 3, R_K(τ_λ) ≤ R_K(μ_F).

*Proof.*

1. Let X = (A_1 ⊗ … ⊗ A_k)Y with A_i matrices over F. Write A_i = Σ_j e_j A_{i,j} with A_{i,j} over K.
2. Expanding gives X = Σ_{j_1,…,j_k} e_{j_1} ⋯ e_{j_k} (A_{1,j_1} ⊗ … ⊗ A_{k,j_k})Y.
3. Apply the K-linear map Λ = λ ⊗ id from F ⊗_K (K-tensors) to the K-tensors. Since X has entries in K and λ(1) = 1, Λ(X) = X. Since λ is K-linear, Λ(c·Z) = λ(c)Z for c ∈ F and Z a K-tensor. Hence X = Σ τ_{j_1…j_k} (A_{1,j_1} ⊗ … ⊗ A_{k,j_k})Y.
4. Define Ã_i: K^d ⊗ K^{n_i'} → K^{n_i} by f_j ⊗ y ↦ A_{i,j}y. Then (Ã_1 ⊗ … ⊗ Ã_k)(τ_λ ⊠ Y) equals the right-hand side of step 3, so X ≤_K τ_λ ⊠ Y.
5. τ_λ is a d × … × d tensor. Each slice with the last k − 1 indices fixed is a vector, so its rank is at most d^{k−1}. Since τ ≤ ⟨r⟩ implies τ ⊠ Y ≤ ⟨r⟩ ⊠ Y, we get X ≤_K ⟨d^{k−1}⟩ ⊠ Y.
6. For k = 3, τ_λ = (id ⊗ id ⊗ ℓ)μ_F, where ℓ: F → F^*, w ↦ λ(w ·), is K-linear. So τ_λ ≤_K μ_F. ∎

**Lemma 1b (reduction to finite extensions).** Let L/K be any extension and X, Y tensors over K. If X ≤_L Y, then X ≤_F Y for some finite extension F/K. In particular R_F(X) ≤ R_L(X) for some finite F/K.

*Proof.*

1. The relation X = (A_1 ⊗ … ⊗ A_k)Y is a finite set of polynomial identities with coefficients in K, in the finitely many entries of the A_i.
2. Let A = K[entries] ⊂ L. It is a nonzero finitely generated K-algebra; let 𝔪 be a maximal ideal of A.
3. By Zariski's lemma (Atiyah–Macdonald, Prop. 7.9 / Cor. 5.24), F = A/𝔪 is a finite extension of K.
4. The homomorphism A → F is the identity on K, so it maps the identities of step 1 to identities over F. ∎

**Lemma 1c (constant for simple extensions).** If K is infinite and F = K[x]/(f) with deg f = d, then R_K(μ_F) ≤ 2d − 1.

*Proof.* Multiply two polynomials of degree < d by evaluating them at 2d − 1 distinct points of K. This takes 2d − 1 bilinear products. Interpolation, followed by reduction modulo f, is linear. ∎

Combining Lemmas 1a–1c: if K is infinite and F/K is simple, then R_K(X) ≤ (2d − 1) R_F(X) for every X over K.

---

## Item 2. The asymptotic restriction preorder does not depend on the field (PROVED)

**Theorem 2.** Let L/K be any field extension and T, S nonzero order-k tensors over K. Then:

- (a) T ≲_K S ⟺ T ≲_L S.
- (b) R̃_K(T) = R̃_L(T) and Q̃_K(T) = Q̃_L(T).
- (c) For φ ∈ Δ_L, the restriction φ|_K of φ to K-tensors lies in Δ_K. Moreover min_{φ∈Δ_L} φ(T) = min_{Δ_K} and max_{φ∈Δ_L} φ(T) = max_{Δ_K}.
- (d) For a number field K and every place v: R̃_K(T) = R̃_{K_v}(T) = R̃_{K̄}(T) = R̃_C(T), and the same holds for Q̃ and for ≲. Thus the Hasse principle holds for every asymptotic restriction invariant.

*Proof of (a).*

1. The direction ⇒ is trivial, since ≤_K ⊂ ≤_L.
2. Conversely, suppose T^{⊠n} ≤_L ⟨a_n⟩ ⊠ S^{⊠n} with a_n = 2^{o(n)}. Fix n.
3. By Lemma 1b, the restriction maps can be taken over one finite extension F_n/K, of degree d_n.
4. Taking m-th Kronecker powers of these maps gives T^{⊠nm} ≤_{F_n} ⟨a_n^m⟩ ⊠ S^{⊠nm}, still over F_n.
5. By Lemma 1a, T^{⊠nm} ≤_K ⟨d_n^{k−1} a_n^m⟩ ⊠ S^{⊠nm}.
6. For any φ ∈ Δ_K this gives φ(T)^{nm} ≤ d_n^{k−1} a_n^m φ(S)^{nm}. Take m-th roots and let m → ∞: φ(T) ≤ a_n^{1/n} φ(S). Then let n → ∞: φ(T) ≤ φ(S).
7. Strassen duality over K now gives T ≲_K S. ∎

*Proof of (b).*

1. For each n, ⟨Q_L(T^{⊠n})⟩ ≤_L T^{⊠n}, so by (a) ⟨q⟩ ≲_K T^{⊠n} with q = Q_L(T^{⊠n}).
2. By duality, q ≤ φ(T)^n for all φ ∈ Δ_K. Hence Q_L(T^{⊠n})^{1/n} ≤ Q̃_K(T); take the supremum over n.
3. The rank statement is the same argument with T^{⊠n} ≤_L ⟨R_L(T^{⊠n})⟩. It also follows directly from Lemmas 1a and 1b: R_K(T^{⊠nm}) ≤ d_n^{k−1} R_L(T^{⊠n})^m.
4. The inequalities R̃_L ≤ R̃_K and Q̃_L ≥ Q̃_K are trivial. ∎

*Proof of (c).*

1. The restriction φ|_K is monotone for ≤_K because ≤_K ⊂ ≤_L; the other axioms are inherited.
2. The extremal values follow from (b) and duality over both fields: Q̃_K(T) = Q̃_L(T) = min_{Δ_L} φ(T), and the same for max and R̃. ∎

*Proof of (d).* Apply (b) to K ⊂ K_v ⊂ C and K ⊂ K̄ ⊂ C, using a field embedding K_v ↪ C (possible since |K_v| ≤ |C|) or an algebraic closure. ∎

*Remark.* For K = R and L = C, part (b) recovers the classical fact that the exponent of matrix multiplication depends only on the characteristic (Schönhage 1981; Bürgisser–Clausen–Shokrollahi, *Algebraic Complexity Theory*, Ch. 15). The point here is that the whole preorder ≲ and the subrank side are field-free as well, for arbitrary extensions, including transcendental ones and those of positive characteristic.

---

## Item 3. The finite-level gap is permanent and given by a Galois count (PROVED)

**Setting.** K is an infinite field. L/K is finite separable of degree d ≥ 2. M is the Galois closure of L/K and G = Gal(M/K). X = Hom_K(L, M) is the transitive G-set of size d. G acts diagonally on X^m. Put t_m = |X^m / G| = |G|^{-1} Σ_{g∈G} fix_X(g)^m (Burnside's lemma).

**Theorem 3.** For every m ≥ 1:

- (a) R_K(μ_L^{⊠m}) = 2d^m − t_m.
- (b) R_M(μ_L^{⊠m}) = R_{K̄}(μ_L^{⊠m}) = d^m and Q_M(μ_L^{⊠m}) = d^m.
- (c) R_K(μ_L^{⊠m}) / R_{K̄}(μ_L^{⊠m}) = 2 − t_m/d^m, which tends to 2 − 1/|G|. The error satisfies |t_m − d^m/|G|| ≤ (d − 2)^m.
- (d) t_m ≤ Q_K(μ_L^{⊠m}) ≤ d^m − 1.
- (e) R̃_K(μ_L) = Q̃_K(μ_L) = d, consistent with Theorem 2.

*Proof.*

**Step 1: structure of the power.** By (F3), μ_L^{⊠m} = μ_{L^{⊗m}}, where L^{⊗m} = L ⊗_K … ⊗_K L. This algebra is étale because L/K is separable. Under the anti-equivalence between finite étale K-algebras and finite continuous Gal(K^{sep}/K)-sets, A ↦ Hom_K(A, K^{sep}):

- Hom_K(L^{⊗m}, K^{sep}) = X^m with the diagonal action, which factors through G.
- So L^{⊗m} ≅ ∏_{j=1}^{t_m} L_j, where the L_j are fields corresponding to the orbits and [L_j : K] equals the orbit size.

By (F1) and (F2), μ_L^{⊠m} ≅ ⊕_j μ_{L_j}.

**Step 2: part (a).**

- Lower bound: by the Alder–Strassen theorem (A. Alder, V. Strassen, *On the algorithmic complexity of associative algebras*, Theoret. Comput. Sci. 15 (1981); BCS Ch. 17), R(A) ≥ 2 dim A − t(A), where t(A) is the number of maximal two-sided ideals. For A = ∏_j L_j we have dim A = d^m and t(A) = t_m.
- Upper bound: each L_j is simple over K by the primitive element theorem, so Lemma 1c gives R_K(μ_{L_j}) ≤ 2[L_j : K] − 1. Summing over j gives 2d^m − t_m.

**Step 3: part (b).** L ⊗_K M ≅ M^X as M-algebras, because M contains every conjugate of L. By (F4) and (F2), μ_L over M is isomorphic to ⟨d⟩, so μ_L^{⊠m} ≅_M ⟨d^m⟩. Rank and subrank of ⟨d^m⟩ equal d^m over any field: they are bounded by flattening rank, which is d^m.

**Step 4: part (c).**

1. Since G acts faithfully on X, every g ≠ 1 moves at least two points. So fix(g) ≤ d − 2.
2. Hence 0 ≤ t_m − d^m/|G| ≤ ((|G| − 1)/|G|)(d − 2)^m.

**Step 5: part (d).**

1. Lower bound: each summand μ_{L_j} is nonzero, so ⟨1⟩ ≤ μ_{L_j}, and Q_K is at least the number of summands.
2. Upper bound: suppose ⟨d^m⟩ ≤_K μ_L^{⊠m}, a tensor of format d^m × d^m × d^m. The flattenings of ⟨d^m⟩ have full rank, so all three restriction maps are invertible. Then μ_L^{⊠m} ≅ ⟨d^m⟩ over K, and R_K = d^m.
3. That contradicts (a), because t_m < d^m: t_m = d^m would force G = 1, i.e. L = K.

**Step 6: part (e).** By (c), R_K(μ_L^{⊠m})^{1/m} → d. By Theorem 2(b), Q̃_K(μ_L) = Q̃_{K̄}(μ_L) = Q̃(⟨d⟩) = d. ∎

**Examples.**

- **Quadratic fields** (|G| = 2, fix(σ) = 0): t_m = 2^{m−1}, so R_Q(μ_L^{⊠m}) = 3·2^{m−1} for every quadratic field L.
- **L = Q(∛2)** (G = S_3; the identity, three transpositions and two 3-cycles fix 3, 1 and 0 points): t_m = (3^m + 3)/6 for m ≥ 1. This gives R_Q(μ_L) = 5 and R_Q(μ_L^{⊠2}) = 16 (against 9 over Q̄), with ratio → 11/6.
- **Finite fields.** The same proof works for K = F_q and L = F_{q^d} whenever q ≥ 2d − 2, which is needed for Lemma 1c. Here G = Z/d acts regularly, so t_m = d^{m−1} and R_{F_q}(μ_L^{⊠m}) = (2d − 1)d^{m−1}.

---

## Item 4. Every non-asymptotic invariant drops; no asymptotic one does (PROVED)

Let T_i = e_1^* ⊗ e_1^* ⊗ e_1 − e_2^* ⊗ e_2^* ⊗ e_1 + e_1^* ⊗ e_2^* ⊗ e_2 + e_2^* ⊗ e_1^* ⊗ e_2. This is μ_{Q(i)} in the basis (1, i).

Cayley's hyperdeterminant Δ of a 2×2×2 tensor (a_{pqr}) is the degree-4 polynomial a_{000}²a_{111}² + a_{001}²a_{110}² + a_{010}²a_{101}² + a_{100}²a_{011}² − 2(sum of the six products of two antipodal pairs) + 4(a_{000}a_{011}a_{101}a_{110} + a_{001}a_{010}a_{100}a_{111}). It satisfies:

- Δ((g_1 ⊗ g_2 ⊗ g_3)Z) = det(g_1)² det(g_2)² det(g_3)² Δ(Z).
- Δ(Z) = 0 if some flattening of Z has rank ≤ 1. After a change of basis that slice is zero, and every monomial meets it.

The only nonzero entries of T_i are a_{000} = 1, a_{110} = −1, a_{011} = 1, a_{101} = 1. So Δ(T_i) = 4·(1·1·1·(−1)) = −4, while Δ(⟨2⟩) = 1.

**Proposition 4.**

- (a) Over Q and over R: R(T_i) = 3, border rank 3, subrank 1, border subrank 1.
- (b) Over Q(i): T_i ≅ ⟨2⟩, so all four invariants equal 2.
- (c) R̃(T_i) = Q̃(T_i) = 2 over both fields.
- (d) For every field K, every nondegenerate (Δ ≠ 0) 2×2×2 tensor Z over K and every θ in the probability simplex, Strassen's upper support functional is ζ^θ_K(Z) = 2. Here ζ^θ_K(Z) = min over K-bases of max over probability distributions P on the support of 2^{Σ_i θ_i H(P_i)}. So these functionals, too, do not see the field on this format.

*Proof.*

**Rank and border rank in (a).**

1. A real tensor of rank ≤ 2 is either g·⟨2⟩, with Δ = det² ⋯ > 0, or has a flattening of rank ≤ 1, with Δ = 0. So Δ ≥ 0 on the set of real tensors of rank ≤ 2, and hence on its Euclidean closure.
2. If border rank over Q, or over R, were ≤ 2, there would be rank-≤ 2 decompositions with Laurent-polynomial coefficients in ε. Evaluating at small real ε gives real tensors of rank ≤ 2 converging to T_i, so Δ(T_i) ≥ 0. This contradicts Δ(T_i) = −4.
3. The upper bound R_Q(T_i) ≤ 3 is Karatsuba's identity, and also Lemma 1c.

**Subrank and border subrank in (a).**

1. Suppose ⟨2⟩ ⊴ T_i over R. Then ⟨2⟩ = lim_{ε→0} ε^{−h}(A(ε) ⊗ B(ε) ⊗ C(ε))T_i.
2. Every tensor in this family has Δ = ε^{−4h} det² det² det² Δ(T_i) ≤ 0, so the limit has Δ(⟨2⟩) ≤ 0, a contradiction.
3. Hence the border subrank is 1, and so is the subrank.

**Part (b).** This is Theorem 3(b) with M = Q(i).

**Part (c).** This is Theorem 2(b) together with (b).

**Part (d).**

1. Upper bound: ζ ≤ 2, since every marginal of P is a distribution on 2 points and so has entropy ≤ 1.
2. Lower bound: in any basis, the coordinates still have Δ ≠ 0, so the support Φ contains the variables of some monomial of Δ. Each monomial uses either an antipodal pair {x, x̄}, or the whole even-weight set {000, 011, 101, 110}, or the whole odd-weight set.
3. In each case the uniform distribution on that subset has all three marginals uniform. So max_P 2^{Σθ_i H(P_i)} ≥ 2^{Σθ_i} = 2. ∎

---

## Item 5. The rational Hasse defect does not compound (PROVED, given the cited input)

The repository folder TensorLocalGlobalAndPadicClosures (note LocalGlobalFailureForTensorRankAndBorderRank) constructs an integer 4×4×8 tensor T_LR from the Lind–Reichardt curve. It has rank 9 over Q and rank 8 over R, over every Q_p and over Q(√2).

**Corollary 5.**

- R_Q(T_LR^{⊠m}) ≤ 3·R_{Q(√2)}(T_LR^{⊠m}) ≤ 3·8^m for all m.
- Hence R̃_Q(T_LR) ≤ 8. By Theorem 2(d), R̃_Q(T_LR) = R̃_{Q_v}(T_LR) for every place v.

*Proof.* Apply Lemma 1a with F = Q(√2), whose multiplication tensor has rank 3 by Lemma 1c. Rank is submultiplicative over Q(√2). ∎

So the defect R_Q − max_v R_{Q_v}, which is unbounded under direct sums by that note, is at most a factor 3 at every tensor power and vanishes exponentially.

---

## Item 6. Computability contrast (PROVED)

**Theorem 6.** Tensors have rational entries and x ranges over positive rationals.

- (a) The predicate "R_Q(T) ≤ r" is undecidable. This uses the undecidability of Hilbert's tenth problem over Q (Z is Diophantine in Q, Bhargava–Burungale, arXiv 2611.16130). It follows from Shitov, *How hard is the tensor rank?*, arXiv 1611.01559: tensor rank over any integral domain D is polynomial-time equivalent to solvability of polynomial systems over D.
- (b) {(T, x) : R̃_Q(T) < x} is computably enumerable.
- (c) {(T, x) : Q̃_Q(T) > x} is computably enumerable.
- (d) {(T, S) : T ≲_Q S} is Π⁰₂.

*Proof.*

**Part (b).**

1. By Theorem 2, R̃_Q = R̃_{Q̄}.
2. Since R̃ = inf_n R(T^{⊠n})^{1/n}, we have R̃(T) < x ⟺ ∃n R_{Q̄}(T^{⊠n}) < x^n.
3. For fixed n and s, "R_{Q̄}(T^{⊠n}) ≤ s" is an existential sentence with rational coefficients over Q̄. It is decidable because the theory of algebraically closed fields of characteristic 0 is complete and decidable (Tarski–Chevalley quantifier elimination).
4. Enumerate n.

**Part (c).** The same argument with sup and subrank: "⟨s⟩ ≤_{Q̄} T^{⊠n}" is existential.

**Part (d).**

1. By duality, T ≲ S ⟺ ∀ rational δ > 0 ∃n: T^{⊠n} ≤_{Q̄} ⟨⌈2^{δn}⌉⟩ ⊠ S^{⊠n}.
2. Direction ⇐: for each δ one such n gives φ(T)^n ≤ 2^{δn} φ(S)^n for every φ, hence φ(T) ≤ 2^δ φ(S). Let δ → 0 and apply duality.
3. Direction ⇒: this is the definition of ≲.
4. Theorem 2(a) allows working over Q̄, where the inner statement is decidable. ∎

---

## What is new relative to the literature and our earlier packages

1. **Lemma 1.** This is Schönhage's restriction-of-scalars argument, stated for restriction between arbitrary tensors and arbitrary extensions, with the Zariski reduction. It is standard in spirit and is included for completeness.
2. **Theorem 2.** Field invariance of the full asymptotic restriction preorder and of asymptotic subrank, for arbitrary (including transcendental and positive-characteristic) extensions. The classical statement covers only ω and matrix multiplication. We found no statement for general tensors, ≲ or Q̃, but experts may regard it as folklore. It shows the target question "when does asymptotic rank over Q drop over Q̄" has the answer "never".
3. **Theorem 3.** The exact formula 2d^m − |G|^{-1} Σ fix(g)^m for the rank of tensor powers of number-field multiplication, and the limiting ratio 2 − 1/|G|, appear to be new. They combine Alder–Strassen with the étale/Galois-set dictionary.
4. **Proposition 4.** The individual values in (a) and (b) are classical over R. The packaging is new: Q-versions via the sign of the hyperdeterminant, the asymptotic equality, and part (d) on support functionals.
5. **Corollary 5.** New. It is a direct consequence of Lemma 1a applied to the Hasse-failure tensor of TensorLocalGlobalAndPadicClosures.
6. **Theorem 6.**
   - (a) is Shitov combined with the treated-as-established undecidability of H10(Q).
   - (b)–(d) are elementary once Theorem 2 is available. The contrast is new: rank over Q is undecidable while asymptotic rank over Q is semicomputable.
7. **Relation to earlier work.** This contrasts with AnalyticRankOfBilinearMaps and OscillationPatternsOfAnalyticRank, where analytic rank genuinely oscillates along field extensions. Analytic rank is not a point of the asymptotic spectrum, and Theorem 2 shows that oscillation is impossible for anything controlled by ≲.

## Enumeration-only data

None. No programs were run. The small cases of Theorem 3 were checked by hand against Burnside's lemma: Q(∛2) gives t_1 = 1 and t_2 = 2, with L ⊗ L ≅ L × (a sextic field).

## Open questions

1. **Surjectivity of restriction.** Is the restriction map Δ_L → Δ_K surjective? Theorem 2 shows only that its image determines ≲_K and attains the extremes.
2. **Worst-case rank ratio.** For a degree-d extension L/K, what is sup_T lim sup_m R_K(T^{⊠m}) / R_L(T^{⊠m})? Lemmas 1a and 1c bound it by 2d − 1. Theorem 3 gives 2 − 1/|G|, and m = 1 with L Galois gives (2d − 1)/d. Is it always < 2?
3. **Exact subrank of powers.** What is Q_Q(μ_L^{⊠m})? Is Q_Q(T_i^{⊠m}) = 2^{m−1} for the quadratic case? Item 3 only gives the window [t_m, d^m − 1]. Subrank of a cubic field already exceeds 1: take a = b = (1, α).
4. **Support functionals.** Are Strassen's upper and lower support functionals field-independent: is ζ^θ_K(T) = ζ^θ_{K̄}(T) for every T? Theorem 2 does not apply, because ζ^θ is a spectral point only on oblique tensors.
5. **Computability.** Is R̃(T) ≤ x, with a non-strict inequality, decidable? Is R̃ computable at all? Both are classical open questions, now known to be field-free. Is ≲ of lower arithmetical complexity than Π⁰₂?
6. **Border rank of powers.** For the Q(i) family, what is the border rank over Q of T_i^{⊠m}? The trivial window is [2^m, 3·2^{m−1}].
