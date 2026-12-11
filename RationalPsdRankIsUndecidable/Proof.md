# Rational positive semidefinite rank is undecidable: proofs

## 1. Definitions

Let F ⊆ R be a subfield. For a nonnegative matrix M ∈ Q^{m×n}, the **psd rank over F**, written psd_F(M), is the least k such that there are symmetric positive semidefinite k×k matrices A_1, …, A_m and B_1, …, B_n with entries in F and tr(A_i B_j) = M(i|j) for all i, j. Clearly psd_R(M) ≤ psd_Q(M). By an *F-factorization of size k* we mean such a family.

A partial matrix S has entries in Q ∪ {∗}; a completion replaces each ∗ by a real number; an F-completion by an element of F.

Notation follows Shitov, *The complexity of positive semidefinite matrix factorization* (SIAM J. Optim. 27 (2017); arXiv 1606.09065), cited as [Sh]. Lemma numbers "Sh x.y" refer to it.

## 2. Inputs

- **(BB)** Z is Diophantine in Q (proved in Bhargava–Burungale, arXiv 2611.16130); hence rational solubility of integer polynomial equations is Σ⁰₁-complete (see the companion package RationalExtensionComplexityIsUndecidable, §2).
- **(T)** Tarski–Seidenberg.
- [Sh], whose real-number proof we re-run over Q. We do not use any statement of [Sh] as a black box except the purely combinatorial Observation Sh 6.4 (the sqrt condition holds for B(f)), which does not involve the field.

## 3. Bounded encoding

**Lemma 3.1.** There is a computable map F ↦ φ from Z[x_1, …, x_n] to Z[w_1, …, w_N] such that every real zero of φ lies in [−1,1]^N and φ has a rational zero iff F does.

*Proof.* As in Lemma 3.1 of the companion package, without the final rescaling to [0,1] and after clearing denominators: with b = (2v² − 1)², φ is the sum of squares of b^d F(y/b), 1 − v² − Σ_j c_{0j}², 1 − y_i² − Σ_j c_{ij}². Real zeros lie in [−1,1]^N; rational zeros have b ≠ 0 and give x = y/b; conversely a rational zero x of F gives one of φ by choosing rational v near 1/√2 and Lagrange's four squares. ∎

So φ satisfies the hypothesis of Sh Theorem 3.3 (no real solutions outside [−1,1]^N), with the additional property that its rational solubility is that of F. This replaces Sh Theorem 3.3, whose construction (y_j = 2^{−2^j} scaling) does not preserve rational points in the direction we need.

## 4. Rational versions of the auxiliary lemmas

Throughout, "rational factorization" means Q-factorization.

**Lemma 4.1 (= Sh Ex. 4.1, 4.2, 4.3, Obs. 4.5 over Q).**
(i) psd_Q(I_n) = n. (ii) psd_Q(A + B) ≤ psd_Q(A) + psd_Q(B). (iii) psd_Q(A ∘ A) ≤ rank(A) for rational A (∘ = entrywise product). (iv) psd_Q(A | B) ≤ psd_Q(A) + psd_Q(B).

*Proof.* (i) Lower bound from psd_R(I_n) = n; upper bound by diagonal unit matrices. (ii) Block-diagonal sums of rational factors. (iii) Write A = UV with rational U (rows u_i) and V (columns v_j) of inner size rank(A); then A(i|j)² = (u_i·v_j)² = tr(u_i u_i^T · v_j v_j^T). (iv) Rows diag(A_i, A'_i), columns diag(B_j, 0) for A and diag(0, B'_j) for B. ∎

**Lemma 4.2 (= Sh Obs. 4.6 over Q).** Let (A_i), (B_j) be a rational factorization of size k of M, and let W ⊆ Q^k be the span of the ranges of all A_i, d = dim W. Then psd_Q(M) ≤ d.

*Proof.* Gram–Schmidt is not available over Q; we use a congruence instead. Let K = W^⊥ ∩ Q^k, which equals the common kernel of the A_i (A_i symmetric), of dimension k − d. Choose a rational invertible T whose first k − d columns span K. Put Â_i = T^T A_i T and B̂_j = T^{−1} B_j T^{−T}. Both are rational psd and tr(Â_i B̂_j) = tr(A_i B_j). Since A_i T e_a = 0 for a ≤ k − d, Â_i vanishes outside its lower-right d×d block Â'_i; hence tr(Â_i B̂_j) = tr(Â'_i B̂'_j), where B̂'_j is the lower-right d×d principal block of B̂_j, again psd. ∎

The same holds with the roles of rows and columns exchanged.

**Lemma 4.3 (= Sh Lemma 4.4 over Q).** psd_Q([[A, B], [0, C]]) ≥ psd_Q(A) + psd_Q(C).

*Proof.* Let (A_α), (B_β) be a rational factorization of size k, rows split into the groups I_1 (rows of A) and I_2 (rows of C), columns into J_1, J_2. For i ∈ I_2, j ∈ J_1 we have tr(A_i B_j) = 0 with A_i, B_j psd, hence A_i B_j = 0, i.e. range(B_j) ⊆ ker(A_i) = range(A_i)^⊥. Let W_2 be the span of the ranges of A_i (i ∈ I_2) and W_1 that of B_j (j ∈ J_1); these are rational subspaces with W_1 ⊥ W_2, so dim W_1 + dim W_2 ≤ k. Lemma 4.2 applied to the rows I_2 gives psd_Q(C) ≤ dim W_2 (we may delete the columns J_1, which only removes columns), and its column version applied to J_1 gives psd_Q(A) ≤ dim W_1. ∎

**Lemma 4.4 (= Sh Ex. 4.7 over Q).** For rational λ ∈ [0, 4], P(λ) = [[λ,1,1],[1,1,0],[1,0,1]] has psd_Q(P(λ)) = 2.

*Proof.* Lower bound: the lower-right 2×2 block is I_2. Upper bound: A_2 = B_2 = diag(1,0), A_3 = B_3 = diag(0,1), A_1 = [[1,a],[a,1]], B_1 = [[1,1],[1,1]] with a = (λ − 2)/2 ∈ [−1, 1]. Then A_1, B_1 are psd and rational, tr(A_1B_1) = 2 + 2a = λ, and the other eight traces are the entries of P(λ). ∎

**Lemma 4.5 (= Sh Lemma 4.8 over Q).** Let S ∈ Q_{≥0}^{n×n}, b, c rational nonnegative column/row vectors and N a positive integer, and let G be the matrix of Sh Lemma 4.8 (S bordered by b, c, the N-gadget rows and columns 1', 2'). If psd_Q(G) ≤ r + 2, then there is a rational y ≥ 0 with psd_Q(A(y)) ≤ r, where A(y) = [[S, b], [c, y]].

*Proof.* We follow Sh 4.8 and check that every object constructed is rational. Let (A_α), (B_β) be a rational factorization of size r + 2. Replace the Cholesky vectors of [Sh] by ranges: put U = range(A_{1'}) + range(A_{2'}) and V = range(B_{1'}) + range(B_{2'}), rational subspaces of Q^{r+2}. The zero pattern of G gives A_α B_{β} = 0 whenever the corresponding entry is 0, hence range(A_α) ⊆ V^⊥ for α ≤ n − 1, and symmetrically. Steps 1–3 of [Sh] use only dimensions of these subspaces, Lemma 4.1(i), (iv), Lemma 4.2 and Lemma 4.3, all valid over Q; they either finish the proof (then psd_Q(A(y)) ≤ r for every y, take y = 0) or give dim U = dim V = 2, dim U^⊥ = dim V^⊥ = r, and Q^{r+2} = U ⊕ V^⊥ = V ⊕ U^⊥.

Step 4: let Π be the projection onto V^⊥ along U and Π' the projection onto U^⊥ along V; both are rational linear maps. Put A'_n = Π A_n Π^T and B'_n = Π' B_n Π'^T, rational psd, and keep all other factors. For p ≤ n − 1 the zero entries G(p|1') = G(p|2') = 0 give range(A_p) ⊆ V^⊥, so A_p kills V (A_p is symmetric, ker A_p = range(A_p)^⊥ ⊇ V). Since I − Π' maps into V, A_p(I − Π') = 0, i.e. A_p = A_p Π', and by symmetry A_p = Π'^T A_p Π'. Hence tr(A_p B_n) = tr(Π'^T A_p Π' B_n) = tr(A_p Π' B_n Π'^T) = tr(A_p B'_n). Symmetrically, for q ≤ n − 1 the zero entries G(1'|q) = G(2'|q) = 0 give range(B_q) ⊆ U^⊥, so B_q = Π^T B_q Π and tr(A'_n B_q) = tr(A_n Π^T B_q Π) = tr(A_n B_q). Hence the new family is a rational factorization of A(y) with y = tr(A'_n B'_n) ∈ Q_{≥0}, and all rows A_1, …, A_{n−1}, A'_n have ranges in V^⊥, of dimension r. Lemma 4.2 gives psd_Q(A(y)) ≤ r. No square roots occur: every object is obtained from the rational factorization by rational linear algebra. ∎


**Lemma 4.6 (= Sh Lemma 5.2 over Q, in the form used).** Let S be a partial matrix with the sqrt condition (Sh Def. 5.1), and C a Q-completion of S with psd_Q(C) ≤ 3. Then there is a rational matrix D of rank ≤ 3 with D(i|j) = 0 ⟺ C(i|j) = 0 for all i, j.

*Proof.* Let (A_i), (B_j) be a rational factorization of size 3. The argument of Sh 5.2 (which uses only supports and orthogonality) shows that all A_i and B_j have rank ≤ 1. A rational psd matrix of rank ≤ 1 is q·ww^T with q ∈ Q_{≥0} and w ∈ Q^3: if A ≠ 0 pick a with A_aa > 0 and put w = A e_a, q = 1/A_aa. Write A_i = q_i w_i w_i^T and B_j = r_j v_j v_j^T, with w_i = 0 when A_i = 0, and similarly for B_j. Then C(i|j) = q_i r_j (w_i·v_j)², so D(i|j) = w_i·v_j has the same zero pattern (q_i, r_j > 0 whenever w_i, v_j ≠ 0) and rank ≤ 3. ∎

## 5. The reduction

Let φ be as in Lemma 3.1 and form, exactly as in Sh §6, the label set Σ(φ), the index set H(φ) ⊆ Σ³, and the matrices A(φ) (over Z[w]), B(φ) (partial, over Z ∪ {∗}) and C(φ) (zero pattern with ⋄ for "nonzero"). Let k be the number of ∗-entries of B, K = 9(length φ)⁴, and M = M(B, K) as in Sh Def. 5.3.

**Lemma 5.1 (= Sh 6.5 over Q).** If φ has a rational zero ξ, then B has a Q-completion B̃ with psd_Q(B̃) ≤ 3 and |B̃(u|v)| ≤ K.

*Proof.* B̃ = A(ξ) ∘ A(ξ) where A(ξ) = A_1(ξ) A_2(ξ) has rank ≤ 3 and rational entries; Lemma 4.1(iii). Entries are bounded as in [Sh] because ξ ∈ [−1,1]^N (Lemma 3.1). Entries of B that are multiples of φ become 0 and the fixed entries are unchanged, so B̃ is a completion. ∎

**Lemma 5.2 (= Sh 5.4 over Q).** If B has a Q-completion B̃ with psd_Q(B̃) ≤ 3 and entries in [0, K], then psd_Q(M) ≤ 2k + 3.

*Proof.* M − B̃ (with B̃ placed in the n×n block) is a disjoint sum of k blocks K·P(λ_e) with λ_e = 1 − B̃(e)/K ∈ [0,1] ∩ Q. Lemma 4.4 and Lemma 4.1(ii). ∎

**Lemma 5.3 (= Sh 5.5 over Q).** If psd_Q(M) ≤ 2k + 3, then B has a Q-completion B̃ with psd_Q(B̃) ≤ 3.

*Proof.* Induction on k, using Lemma 4.5 in place of Sh 4.8: each step replaces one ∗ by a rational number x ≥ 0 and lowers the bound by 2. ∎

**Lemma 5.4 (= Sh 6.6 and 6.7 over Q).** If B has a Q-completion B̃ with psd_Q(B̃) ≤ 3, then φ has a rational zero.

*Proof.* B satisfies the sqrt condition (Sh Obs. 6.4, a statement about the zero/one pattern of B). Lemma 4.6 gives a rational D of rank ≤ 3 with the zero pattern of B̃; since the fixed nonzero entries of B stay nonzero, D is a rank-≤3 completion of C(φ) in the sense of Sh 6.6. Factor D = (p_u · l_v) with rational p_u, l_v ∈ Q³ (rank factorization of a rational matrix). In Sh 6.6 every normalisation is one of: a change of basis by a nonsingular matrix determined by p_{(1,0,0)}, p_{(0,1,0)}, p_{(0,0,1)} (Step 4), a diagonal rescaling determined by p_{(1,1,1)} (Step 5), or a rescaling of single vectors (Steps 3, 7). All of these are rational when the p_u, l_v are. Hence the numbers y_i (third coordinate of the normalised l_{(1,0,x_i)}) are rational, and Steps 8–13 of [Sh], which are field-independent incidence arguments, give φ(y) = 0. ∎

## 6. Theorems

**Theorem 1.** The set {(M, r) : M ∈ Q_{≥0}^{m×n}, psd_Q(M) ≤ r} is Σ⁰₁-complete.

*Proof.* Membership: enumerate tuples of rational symmetric r×r matrices; positive semidefiniteness of a rational matrix is decidable (signs of principal minors), and the trace identities are exact. Hardness: F ↦ φ ↦ (M(B(φ), K), 2k + 3) is computable, and by Lemmas 3.1, 5.1–5.4, psd_Q(M) ≤ 2k + 3 ⟺ φ has a rational zero ⟺ F has a rational zero. Apply (BB). ∎

**Theorem 2.** (a) psd_R is computable on rational matrices. (b) M ↦ psd_Q(M) − psd_R(M) is not computable. (c) No computable function of the size of M bounds the bit size of an optimal rational psd factorization. (d) psd_Q is upper but not lower semicomputable.

*Proof.* (a) psd_R(M) ≤ r is an existential first-order sentence over the reals; (T). (b)–(d) exactly as Theorem 2 of the companion package, using Theorem 1. ∎

**Corollary 3.** For every irrational real algebraic θ, psd_Q and psd_{Q(θ)} differ as functions of rational matrices (Shitov, end of [Sh]); by Theorem 1 the first is not even computable, while psd_R is (Theorem 2a).

## 7. Weakest steps

1. Lemma 4.5 re-runs a real-number argument; we checked that every constructed object (subspaces U, V, projections Π, Π', the new factors and y) is rational. Cholesky vectors appear in [Sh] only to express zero-pattern consequences, which we replaced by range inclusions.
2. Lemma 5.4 relies on the incidence Steps 8–13 of Sh 6.6 being field-independent; they are (every step is "orthogonal to two given vectors, hence collinear to their cross product", which is rational).
3. (BB) is taken as proved; [Sh] is refereed (SIAM J. Optim. 2017).
