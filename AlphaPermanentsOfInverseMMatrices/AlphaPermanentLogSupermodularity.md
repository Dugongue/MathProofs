# Principal α-permanents of inverse M-matrices: answers to three open problems of Sra (Hexagon 2610.00727)

## Headline

In "A Koteljanskii inequality for permanents" (Hexagon 2610.00727), Suvrit Sra asks (Open problem (c)): *for fixed n, is there an α_n such that S ↦ per_α(A_S) is log-supermodular for every n×n inverse M-matrix A and every α ≥ α_n?* **Yes: α_n = 4(n−2) works, for every matrix with the path-product property. The order is sharp: Sra's own family forces α_n ≥ n−5, so the optimal threshold is Θ(n).** We also prove that every inverse M-matrix of order at most 4 satisfies the permanental Koteljanskii inequality, so Sra's 5×5 counterexample has minimal order (Open problem (a)). Finally, Open problem (d), whether f_A = Σ_S per(A_S)^{-1} x_0^{n−|S|} x^S is always Lorentzian, has a negative answer, and Sra's own 5×5 matrix is a counterexample. The paper reports that its numerical tests found no counterexample, including that matrix, so this corrects the paper.

Why the author would care: (c) is the finite-n converse of the paper's Theorem A.1, which says that every fixed α fails once n is large. Together the two results give a sharp picture: failure needs n ≳ α, and n ≲ α/4 is impossible. (a) and (d) concern the paper's own example.

## Results

| # | Statement | Source question | Status |
|---|---|---|---|
| 1 | For every n ≥ 3, every n×n path-product matrix A (in particular every inverse M-matrix) and every α ≥ 4(n−2), S ↦ per_α(A_S) is log-supermodular | Sra 2610.00727, Open problem (c) | PROVED |
| 2 | The optimal threshold α*_n of item 1 satisfies n−5 ≤ α*_n ≤ 4(n−2) for n ≥ 7, so α*_n = Θ(n) | sharpness of (c) | PROVED (the lower bound uses Sra's Thm A.1 construction) |
| 3 | n = 3: log-supermodular for every α > 0. n = 4: log-supermodular for every α ≥ 1/τ ≈ 0.8393, where τ ≈ 1.1915 is the real root of 2τ³ = 2τ + 1. In particular every inverse M-matrix of order ≤ 4 satisfies per(A_{S∪T})per(A_{S∩T}) ≥ per(A_S)per(A_T), so 5 is the least order of a counterexample | Sra 2610.00727, Open problems (a) and (b), small orders | PROVED |
| 4 | f_A is not Lorentzian for Sra's 5×5 inverse M-matrix. In general, if f_A is Lorentzian then per(A)·per(A_{[n]∖{i,j}}) ≥ per(A_{[n]∖{i}})·per(A_{[n]∖{j}}) for all i ≠ j | Sra 2610.00727, Open problem (d) | PROVED (negative answer) |
| 5 | Refined form of (d): is f_A Lorentzian for every *symmetrizable* inverse M-matrix? | new | OPEN (numerical evidence for yes, n ≤ 7) |

---

## 0. Definitions and three lemmas

**α-permanent.** For a square matrix H indexed by a finite set S and α > 0, per_α(H) = Σ_{σ∈Sym(S)} α^{c(σ)} Π_{i∈S} H_{iσ(i)}, where c(σ) is the number of cycles of σ. We write A_S for the principal submatrix on S, and per_α(A_∅) = 1. The ordinary permanent is α = 1.

**Log-supermodular.** A function f : 2^{[n]} → (0,∞) is log-supermodular if f(S∪T)f(S∩T) ≥ f(S)f(T) for all S, T.

**Inverse M-matrix.** A is an inverse M-matrix if A = M^{-1}, where M is a nonsingular M-matrix: m_ij ≤ 0 for i ≠ j and M^{-1} ≥ 0 entrywise.

**Path-product matrix** (terminology of Johnson–Smith, "Path product matrices", Linear Multilinear Algebra 46, 1999). A is entrywise nonnegative with positive diagonal and satisfies:

- (P1) a_ik a_kj ≤ a_ij a_kk for all pairwise distinct i, j, k;
- (P2) a_ij a_ji ≤ a_ii a_jj for all i ≠ j.

**Lemma 0.1 (inverse M-matrices are path-product).** Let A be an inverse M-matrix. Then A has positive diagonal and satisfies (P1) and (P2).

*Proof.* Write A = M^{-1}. The (k,k) entry of MA = I gives Σ_l m_kl a_lk = 1. For l ≠ k we have m_kl ≤ 0 and a_lk ≥ 0, so m_kk a_kk ≥ 1 and hence a_kk > 0. Fix k, and let A/a_kk be the Schur complement of the entry a_kk, which is the matrix on [n]∖{k} with entries a_ij − a_ik a_kj / a_kk. Since A is invertible, the standard block-inverse identity gives (A/a_kk)^{-1} = (A^{-1})_{[n]∖k} = M_{[n]∖k}. A principal submatrix of a nonsingular M-matrix is a nonsingular M-matrix. Indeed, nonsingular M-matrices are exactly the matrices sI − B with B ≥ 0 and s > ρ(B) (Berman–Plemmons, *Nonnegative Matrices in the Mathematical Sciences*, Ch. 6). For such a matrix, M_J = sI − B_J with ρ(B_J) ≤ ρ(B) < s, by Perron–Frobenius monotonicity, and (sI − B_J)^{-1} = Σ_m B_J^m/s^{m+1} ≥ 0. Hence A/a_kk is itself an inverse M-matrix. In particular it is entrywise nonnegative, which is (P1), and it has positive diagonal, a_ii − a_ik a_ki / a_kk > 0, which is (P2) in strict form. ∎

**Normalisation.** Let D = diag(a_11, …, a_nn) and Â = D^{-1}A. Then per_α(A_S) = (Π_{i∈S} a_ii)·per_α(Â_S). The factor S ↦ Π_{i∈S} a_ii is multiplicative-modular: its value on S∪T times its value on S∩T equals its value on S times its value on T. So it does not affect log-supermodularity. Â has unit diagonal, and (P1), (P2) become

- (P1′) â_ik â_kj ≤ â_ij for distinct i, j, k;
- (P2′) â_ij â_ji ≤ 1.

From now on A has unit diagonal and satisfies (P1′) and (P2′). The weight of a walk v_0 → v_1 → ⋯ → v_L is the product Π a_{v_s v_{s+1}}.

**Lemma 0.2 (walk bound).** Every closed walk has weight ≤ 1. Every walk from i to j, with i ≠ j, has weight ≤ a_ij.

*Proof.* The proof is by induction on the length L.

- Take a walk from i to j whose vertices are pairwise distinct. If L = 1 the walk is the edge itself. Otherwise apply (P1′) repeatedly: a_{v0v1}a_{v1v2} ≤ a_{v0v2}, then a_{v0v2}a_{v2v3} ≤ a_{v0v3}, and so on.
- Take a closed walk v_0 → ⋯ → v_L = v_0 with v_0, …, v_{L−1} distinct. If L = 1 it is a loop of weight a_ii = 1. If L ≥ 2, its weight is at most a_{v0 v_{L−1}} · a_{v_{L−1} v0} by the path case, and this is ≤ 1 by (P2′).
- Otherwise some vertex repeats, say v_s = v_u with s < u, the pair not being the endpoints of a closed walk. Split off the closed subwalk v_s → ⋯ → v_u, which has weight ≤ 1 by induction. The remaining walk is shorter and has the same endpoints.

All weights are nonnegative, so the bounds multiply. ∎

**Lemma 0.3 (local criterion).** A function f : 2^{[n]} → (0,∞) is log-supermodular if and only if f(R∪{i,j})·f(R) ≥ f(R∪{i})·f(R∪{j}) for every R and all distinct i, j ∉ R.

*Proof.* Put g = log f and Δ_i g(R) = g(R+i) − g(R) for i ∉ R. The local condition says Δ_i g(R+j) ≥ Δ_i g(R). Iterating, Δ_i g is nondecreasing in R. Now fix S, T, list S∖T = {b_1, …, b_p} and put B_s = {b_1, …, b_{s−1}}. Then

g(S∪T) − g(T) = Σ_s Δ_{b_s} g(T ∪ B_s) ≥ Σ_s Δ_{b_s} g((S∩T) ∪ B_s) = g(S) − g(S∩T). ∎

**The partition function.** Put t = 1/α and

Z_S(t) = Σ_{σ∈Sym(S)} t^{|S|−c(σ)} Π_{i∈S} a_{iσ(i)}.

Then per_α(A_S) = α^{|S|} Z_S(1/α). The factor α^{|S|} is again multiplicative-modular, so log-supermodularity of per_α(A_·) is equivalent to that of Z_·(t). Each term of Z_S is nonnegative and the identity permutation contributes 1. Hence Z_S ≥ 1, and Z_{S'} ≤ Z_S whenever S' ⊆ S, because extending a permutation of S' by fixed points gives a term of Z_S with the same value.

**Cycle expansion.** For i ∈ S, an injective sequence U = (u_1, …, u_p) in S∖{i} with p ≥ 0 determines the cycle (i u_1 … u_p). Its weight is w_i(U) = a_{iu_1}a_{u_1u_2}⋯a_{u_p i}, with w_i(∅) = 1. Writing |U| = p and also U for its underlying set,

(0.4)  Z_S = Σ_U t^{|U|} w_i(U) Z_{S∖({i}∪U)},

because the cycle through i of length p+1 contributes t^p.

**Lemma 0.5 (exact identity).** Let R be a set and i ≠ j two elements outside R. Put X = Z_{R+i+j} Z_R − Z_{R+i} Z_{R+j}. Let Q be the part of Z_{R+i+j} coming from permutations in which i and j lie in the same cycle. Let U range over injective sequences in R (cycles through i inside R+i) and V over injective sequences in R (cycles through j inside R+j). Then

X = Q·Z_R + Σ_{U,V ≠ ∅, U∩V = ∅} t^{|U|+|V|} w_i(U) w_j(V) [Z_{R∖(U∪V)} Z_R − Z_{R∖U} Z_{R∖V}] − Σ_{U∩V ≠ ∅} t^{|U|+|V|} w_i(U) w_j(V) Z_{R∖U} Z_{R∖V}.

*Proof.* Split Z_{R+i+j} as P + Q, where P comes from permutations in which i and j lie in different cycles. Applying (0.4) at i and then at j,

P = Σ_{U∩V=∅} t^{|U|+|V|} w_i(U) w_j(V) Z_{R∖(U∪V)}

(empty U or V allowed). By (0.4), Z_{R+i} Z_{R+j} = Σ_{all U,V} t^{|U|+|V|} w_i(U) w_j(V) Z_{R∖U} Z_{R∖V}. Subtract. Pairs in which U or V is empty cancel exactly. ∎

---

## 1. Theorem 1 (answer to Open problem (c))

**Theorem 1.** Let n ≥ 3 and let A be an n×n path-product matrix, for example an inverse M-matrix (Lemma 0.1). Then for every α ≥ 4(n−2) the set function S ↦ per_α(A_S) is log-supermodular. If n ≤ 2 it is log-supermodular for every α > 0.

*Proof.* Normalise to unit diagonal and set t = 1/α ≤ 1/(4(n−2)). We prove, by induction on |S|, that Z restricted to subsets of S is log-supermodular for every S ⊆ [n]. Sets with |S| ≤ 1 are trivial. For the induction step, Lemma 0.3 shows that it suffices to prove X ≥ 0 in Lemma 0.5 for every R and every i, j with R ∪ {i,j} ⊆ [n]. Let r = |R| ≤ n−2.

If r = 0, then X = Z_{ij} − 1 = t a_ij a_ji ≥ 0. Assume r ≥ 1, and put ρ = a_ij a_ji.

(i) **Q term.** The permutations whose cycle through i and j is the transposition (i j) contribute t·ρ·Z_R to Q. All terms are nonnegative, so Q·Z_R ≥ tρ Z_R².

(ii) **Disjoint pairs.** Put S₁ = R∖U and S₂ = R∖V. Since U ∩ V = ∅ we have S₁ ∪ S₂ = R and S₁ ∩ S₂ = R∖(U∪V). So the bracket equals Z_{S₁∪S₂}Z_{S₁∩S₂} − Z_{S₁}Z_{S₂}, which is ≥ 0 by the induction hypothesis applied to R (|R| < |R|+2). The disjoint sum is therefore ≥ 0.

(iii) **Overlapping pairs.** Suppose U ∩ V contains a vertex x. The cycle (i U) splits as a walk i ⇝ x followed by a walk x ⇝ i, and (j V) splits as j ⇝ x followed by x ⇝ j. Hence

w_i(U) w_j(V) = [w(i⇝x) w(x⇝j)] · [w(j⇝x) w(x⇝i)] ≤ a_ij · a_ji = ρ

by Lemma 0.2, since each bracket is the weight of a walk from i to j or from j to i. With Z_{R∖U}, Z_{R∖V} ≤ Z_R, the overlapping sum is at most ρ Z_R² N, where

N = Σ_{u,v≥1} t^{u+v} #{(U,V) : |U| = u, |V| = v, U∩V ≠ ∅}.

Bound the count by summing over the common vertex x ∈ R. The number of injective sequences of length u through a given x is u (r−1)(r−2)⋯(r−u+1) ≤ u (r−1)^{u−1}. Hence

N ≤ r ( Σ_{u≥1} u t^u (r−1)^{u−1} )² = r t² / (1−(r−1)t)^4.

Combining (i)–(iii): X ≥ ρ Z_R² (t − N) ≥ ρ Z_R² t (1 − r t/(1−(r−1)t)^4).

With t ≤ 1/(4(n−2)) ≤ 1/(4r) we get r t ≤ 1/4 and (r−1)t < 1/4, so (1−(r−1)t)^4 > (3/4)^4 > 0.316 > 1/4 ≥ r t. Hence X ≥ 0. ∎

**Remarks.**

1. The proof uses only (P1), (P2), nonnegativity and a positive diagonal. Symmetrizability is not needed, so the statement covers every non-symmetrizable inverse M-matrix, including the 5×5 matrix of Sra's Theorem 1.2 (log-supermodular for all α ≥ 12 by Theorem 1).
2. In particular Theorem 1 settles Open problem (b), the symmetrizable case at α ∉ {1/2, 1}, for all α ≥ 4(n−2).
3. Optimising the constant: the argument works whenever r t ≤ (1−(r−1)t)^4. Asymptotically this is t ≤ 1/(c r) with c ≈ 3.63.

## 2. Proposition 2 (the threshold is Θ(n))

Let α*_n be the infimum of the α₀ such that S ↦ per_α(A_S) is log-supermodular for all n×n inverse M-matrices A and all α ≥ α₀. Embedding A ↦ A ⊕ I preserves the class and the property, so α*_n is nondecreasing in n.

**Proposition 2.** For n ≥ 7, n − 5 ≤ α*_n ≤ 4(n−2).

*Proof.* The upper bound is Theorem 1. For the lower bound, take k = n − 2 ≥ 5 in the construction of Sra's Theorem A.1 (Hexagon 2610.00727, Appendix A). Its proof shows the following: if (α(α+2)/(α+1)²)^k < α/(α+1), then for all sufficiently small t > 0 the entrywise positive (k+2)×(k+2) inverse M-matrix (I−B)^{-1} constructed there violates log-supermodularity of per_α. We check that this condition holds for every α ∈ [1, k−3]. Using ln(1+y) ≥ y/(1+y) with y = 1/(α(α+2)), and ln(1+1/α) ≤ 1/α, it suffices that k/(α+1)² > 1/α, that is, α² + (2−k)α + 1 < 0. This convex quadratic in α is 4 − k < 0 at α = 1 and also 4 − k < 0 at α = k − 3, so it is negative on [1, k−3]. Hence violations occur at every α ∈ [1, n−5], and α*_n ≥ n−5. ∎

## 3. Theorem 3 (orders 3 and 4; Open problem (a))

**Theorem 3.** Let A be a path-product matrix, for example an inverse M-matrix.

(a) If A is 3×3, then S ↦ per_α(A_S) is log-supermodular for every α > 0.

(b) If A is 4×4, it is log-supermodular for every α ≥ 1/τ, where τ ≈ 1.19149 is the real root of 2τ³ − 2τ − 1 = 0. In particular this holds for the ordinary permanent, α = 1.

Consequently every inverse M-matrix of order ≤ 4 satisfies Sra's permanental Koteljanskii inequality per(A_{S∪T})per(A_{S∩T}) ≥ per(A_S)per(A_T), while Sra's Theorem 1.2 gives a 5×5 counterexample. So **5 is the least order of an inverse M-matrix violating it.**

*Proof.* Normalise to unit diagonal and write r_xy = a_xy a_yx. For a 3-cycle, w(xyz) = a_xy a_yz a_zx; for a 4-cycle, w(xyzu) = a_xy a_yz a_zu a_ux. Two consequences of (P1′) are used throughout:

- (L1) w(ijk) = a_ij a_jk a_ki ≥ (a_ik a_kj) a_jk a_ki = r_ik r_jk.
- (L2) Every product of edge weights that can be split into a walk from x to y and a walk from y to x is at most r_xy, by Lemma 0.2.

By Lemma 0.3 we must show X ≥ 0 for every |R| ≤ n−2, and the case R = ∅ is trivial. Any case with |R| = 1 involves only the 3×3 principal submatrix on R ∪ {i,j}.

(a) **|R| = 1, R = {k}.** In Lemma 0.5 there are no disjoint pairs, and the only overlapping pair is U = V = (k). Also Q = t r_ij + t²(w(ijk) + w(ikj)). Hence

X = t r_ij + t²(w(ijk) + w(ikj) − r_ik r_jk) ≥ t r_ij ≥ 0

by (L1). This holds for every t > 0.

(b) **|R| = 2, R = {k,l}.** Write U, V ∈ {(k), (l), (kl), (lk)}. Every Z_{R∖U} equals 1, and Z_R = 1 + t r_kl. The two disjoint pairs ((k),(l)) and ((l),(k)) have bracket t r_kl. Expanding Lemma 0.5 and dividing by t gives

X/t = r_ij + t[q₃ + 2r_ij r_kl − r_ik r_jk − r_il r_jl] + t²[q₄ + r_kl q₃ + r_kl Σ_× + r_ij r_kl² − N₂] + t³[r_kl q₄ − c_i c_j],

where:

- q₃ = w(ijk) + w(ikj) + w(ijl) + w(ilj);
- q₄ is the sum of the six 4-cycle weights on {i,j,k,l};
- Σ_× = r_ik r_jl + r_il r_jk;
- c_i = w(ikl) + w(ilk) and c_j = w(jkl) + w(jlk);
- N₂ = (r_ik + r_il) c_j + (r_jk + r_jl) c_i.

**The t-bracket.** By (L1), w(ijk) ≥ r_ik r_jk and w(ijl) ≥ r_il r_jl. So the t-bracket is at least s := w(ikj) + w(ilj).

**The t²-bracket.** N₂ is a sum of eight terms. Each inequality below follows from one application of (P1′) to the factor shown in parentheses:

- r_ik w(jkl) ≤ w(iklj)  (a_jk a_ki ≤ a_ji)
- r_il w(jlk) ≤ w(ilkj)  (a_jl a_li ≤ a_ji)
- r_jk w(ikl) ≤ w(ijkl)  (a_ik a_kj ≤ a_ij)
- r_jl w(ilk) ≤ w(ijlk)  (a_il a_lj ≤ a_ij)
- x := r_ik w(jlk) ≤ W := w(ikjl)  (a_lk a_ki ≤ a_li)
- y := r_jl w(ikl) ≤ W  (a_kl a_lj ≤ a_kj)
- x′ := r_il w(jkl) ≤ W′ := w(iljk)  (a_kl a_li ≤ a_ki)
- y′ := r_jk w(ilk) ≤ W′  (a_lk a_kj ≤ a_lj)

If x, y ≤ W then x + y ≤ W + xy/W, because (W−x)(W−y) ≥ 0; if W = 0 then x = y = 0. Multiplying out gives xy/W = r_ik r_kl r_jl and x′y′/W′ = r_il r_kl r_jk. Therefore N₂ ≤ q₄ + r_kl Σ_×, and the t²-bracket is ≥ r_kl q₃ ≥ 0.

**The t³-bracket.** We have w(ikl) w(jlk) = r_kl w(ikjl) and w(ilk) w(jkl) = r_kl w(iljk). Hence

c_i c_j = r_kl(w(ikjl) + w(iljk)) + x₁ + x₂ ≤ r_kl q₄ + x₁ + x₂,

with x₁ = w(ikl) w(jkl) and x₂ = w(ilk) w(jlk). By (P1′), each of x₁, x₂ is at most each of r_ij, w(ikj), w(ilj). For example,

x₁ = a_ik (a_kl a_lj)(a_jk a_kl a_li) ≤ a_ik a_kj a_ji = w(ikj);
x₁ = (a_ik a_kl) a_lj (a_jk a_kl a_li) ≤ a_il a_lj a_ji = w(ilj);

the bound x₁ ≤ r_ij is (L2), and x₂ is symmetric. Put μ = min(r_ij, w(ikj), w(ilj)). Then

X/t ≥ r_ij + t s − t³(x₁ + x₂) ≥ (1 + 2t)μ − 2t³μ ≥ 0

whenever 2t³ ≤ 1 + 2t, that is, t ≤ τ, i.e. α ≥ 1/τ ≈ 0.8393. ∎

**Remark.** Sra's Remark A.2 shows that the 4-vertex members of his family violate log-supermodularity exactly for α < (√5 − 1)/2 ≈ 0.618. Hence 0.618 ≤ α*_4 ≤ 0.8393. Expanding X in Sra's family to leading order in its parameter gives X/t ≈ s²(1 + 2t − t³), whose root is t = (1+√5)/2. This suggests α*_4 = (√5 − 1)/2 (Open question 2 below).

## 4. Theorem 4 (negative answer to Open problem (d))

Recall Sra's polynomial f_A(x_0, x) = Σ_{S⊆[n]} per(A_S)^{-1} x_0^{n−|S|} Π_{i∈S} x_i.

**Theorem 4.**

(a) If f_A is Lorentzian, then per(A)·per(A_{[n]∖{i,j}}) ≥ per(A_{[n]∖{i}})·per(A_{[n]∖{j}}) for all i ≠ j.

(b) For the 5×5 inverse M-matrix A of Sra's Theorem 1.2, f_A is not Lorentzian.

*Proof.* (a) Put T = [n]∖{i,j} and c_S = 1/per(A_S). The partial derivative ∂^T f_A is

q = c_T x_0² + c_{T+i} x_0 x_i + c_{T+j} x_0 x_j + c_{[n]} x_i x_j.

Partial derivatives of Lorentzian polynomials are Lorentzian (Brändén–Huh, "Lorentzian polynomials", Ann. of Math. 192 (2020)). A quadratic form with nonnegative coefficients is Lorentzian if and only if its matrix has at most one positive eigenvalue. The matrix of q has trace c_T > 0 and determinant c_{[n]}(c_{T+i} c_{T+j} − c_T c_{[n]})/4. If the determinant were negative, the three eigenvalues would have signs (+,+,−), because (−,−,−) is excluded by the positive trace. That would be two positive eigenvalues. Hence c_{T+i} c_{T+j} ≥ c_T c_{[n]}, which is the stated inequality.

(b) Sra computes per(A) = 182784, per(A_{{3,4,5}}) = 546 and per(A_{{1,3,4,5}}) = per(A_{{2,3,4,5}}) = 9996. Since 546·182784 = 99800064 < 99920016 = 9996², the inequality of (a) fails for i = 1, j = 2. Explicitly, ∂_{x_3}∂_{x_4}∂_{x_5} f_A has two positive eigenvalues; numerically its Schur-complement test value is 1/832. ∎

## What is new relative to the sources

1. Theorem 1 answers Open problem (c) of Hexagon 2610.00727 affirmatively with α_n = 4(n−2). It holds for all path-product matrices, not just symmetrizable ones.
2. Proposition 2 shows from the paper's own Theorem A.1 family that linear growth is necessary, so the threshold is Θ(n).
3. Theorem 3 shows that 5 is the minimal order of a permanental Koteljanskii counterexample among inverse M-matrices (partial answer to (a)). It also settles (b) for n = 3 (all α) and n = 4 (α ≥ 0.84).
4. Theorem 4 answers (d) negatively with the paper's own matrix, correcting the paper's report that no counterexample was found.

## Enumeration-only data

These are C++ sanity checks, not proofs. The programs are beside this file and were compiled with g++ -O2 -std=c++17. Inverse M-matrices were generated as (I−B)^{-1} with B ≥ 0 and row sums < 1.

- **alphaperm_check.cpp.** Sra's 5×5 matrix violates log-supermodularity exactly for α up to ≈ 1.05; at α = 1 the minimal local ratio is 0.99880 = 832/833. Random inverse M-matrices, 3000 per size for n = 3..7, show no violation at α = 4(n−2). Sra's two-cycle family with parameter 10⁻³ has largest failing α ≈ 0.60, 1.55, 2.50, 3.50, 4.50, 5.45, 6.45 for n = 4, …, 10, which is roughly n − 3.5. This is consistent with Proposition 2 and suggests α*_n = n − O(1).
- **alphaperm_search.cpp.** The largest failing α over random inverse M-matrices was: none for n = 3 (consistent with Theorem 3(a)), 0.60 for n = 4 (below 0.618, consistent with Theorem 3(b)), and 1.45 and 1.20 for n = 5 and 6.
- **lorentz_check.cpp.** Lorentzian test via the Schur-complement criterion. For each T with m = n − |T| ≥ 2, the matrix P − ((m−1)/m)J must be negative semidefinite, where P has zero diagonal and P_ab = per(A_{T+a})per(A_{T+b}) / (per(A_T)per(A_{T+a+b})). Sra's matrix fails with top eigenvalue 1.202·10⁻³ = 1/832, as Theorem 4 predicts. Members of Sra's family with k ≥ 3 and a small parameter also fail.
- **lorentz_sym.cpp.**
  - For symmetric inverse M-matrices (3000 per size for n ≤ 5, 600 for n = 6, 150 for n = 7), there was no failure: the maximal eigenvalue is 0 up to rounding.
  - Among random non-symmetric matrices, every Lorentzian failure occurred together with a failure of log-supermodularity of the ordinary permanent.

## Open questions

1. Is α*_n = n − O(1)? The data suggest α*_n ≈ n − 3.5 for Sra's family. The bounds proved here are n − 5 ≤ α*_n ≤ 4(n−2).
2. Is α*_4 = (√5 − 1)/2? Proved here: (√5 − 1)/2 ≤ α*_4 ≤ 0.8393.
3. Refined form of Sra's (d): is f_A Lorentzian for every symmetrizable inverse M-matrix A? By Theorem 4(a) this would strengthen Sra's Theorem 1.1 at the top level, and the data above support it for n ≤ 7.
4. Sra's (b), still open: the symmetrizable case for 0 < α < 4(n−2), α ∉ {1/2, 1}, when n ≥ 5 and the graph of A^{-1} has cycles.
