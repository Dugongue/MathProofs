# Halfspaces, comparison trees and threshold lists against quadratic polynomials and rank functions over F_2

This file extends two recent preprints of Timothy Werby:

- [W1] "Every function of (1/4 - eps)N halfspaces has exponentially small correlation with inner product", Hexagon 2612.02955. We use its Theorem 2.1 (general theorem for a bounded matrix M), Theorem 1.1, Corollaries 1.2 and 1.3.
- [W2] "Exact threshold decision lists computing inner product need cubic size", Hexagon 2612.03622. We use its Lemma 2.1 (calculus of the factorization norm gamma_2), Lemma 2.2, Theorem 1.2, Corollary 3.2, Theorem 1.5 and Corollary 1.4.

The results used from the companion package ExactQueryComplexityII (files QuadraticPolynomials.md and SymmetricAndAlternatingMatrices.md) are cited by file and item.

## Results table

| # | Statement (one line) | Status |
|---|---|---|
| 1 | The +-1 matrix of a quadratic polynomial q across a bipartition (S,T) has singular values 2^{(n-r)/2} (multiplicity 2^r) and 0, r = rank_F2 A[S,T]; its margin complexity and gamma_2 norm are exactly 2^{r/2} | PROVED |
| 2 | Werby's general theorem [W1, Thm 2.1] holds with arbitrary leaf labels of factorization norm <= 1 (e.g. u_l(x) XOR v_l(y)) at no cost | PROVED |
| 3 | For every quadratic q and every tree with <= k halfspace (comparison) queries per path: corr <= Lambda(rho,k) <= Pr[Bin(floor(rho/2),1/2) <= k], rho = max cut-rank of the graph of q; exact computation needs >= ceil(rho/2) queries | PROVED |
| 4 | Cut-rank facts: rho = max rank of an off-diagonal submatrix; additive over components; rho >= induced matching number; bipartite: rho >= rank/2; rho(K_n)=1, rho(K_{a,b})=2 (a,b>=2), rho(P_n)=rho(C_n)=floor(n/2), rho(mK_2)=m | PROVED |
| 5 | (negative) No bound rho >= c·rank with c > 0: K_{2h} has rank 2h and rho = 1, and every pair (rank 2h, rho) with 1 <= rho <= 2h occurs; the form of K_n (rank 2·floor(n/2)) is computed exactly by ceil(log2(n+1)) halfspace queries | PROVED |
| 6 | (positive) rho <= mr(G) <= 3·rho over every field, mr = minimum rank over all choices of the diagonal; mr <= 2·rho for bipartite G; the factor 2 is attained (odd paths) | PROVED |
| 7 | mr(G) <= 2·rho(G) for every graph | OPEN (conjecture; true for all graphs on <= 7 vertices) |
| 8 | Halfspace-tree depth of every quadratic q: ceil(rho/2) <= D_lin(q) <= (mr+1)·ceil(log2(n+1)) <= (3rho+1)·ceil(log2(n+1)) | PROVED |
| 9 | Correlation in terms of the minimum rank: corr <= Pr[Bin(floor(mr/6),1/2) <= k]; bipartite q of rank 2h: corr <= Pr[Bin(floor(h/2),1/2) <= k]; the k = 0 bound equals the bias iff rho = rank | PROVED |
| 10 | Lists of exact threshold (or any blocky) queries computing q need >= ((rho-20)/50)^3 queries; r-lists and trees likewise with rho for N; an exact threshold list with <= (n+1)^{mr+1} queries exists | PROVED |
| 11 | XOR functions: Werby's theorem for the centred matrix; margin complexity >= (1-mu^2)/Phi, sign-rank >= (1-|mu|)/Phi, Phi = max nontrivial normalized Fourier coefficient | PROVED |
| 12 | m x n matrices, f = [rank <= K]: max over Q != 0 of |sum_{rank C <= K} (-1)^{<Q,C>}| = 2^K·N(m-1,n-1,K), attained at rank-one Q | PROVED |
| 13 | Sum over GL_n(F_2) of (-1)^{<Q,C>} = (-1)^s 2^{C(s,2)+s(n-s)} |GL_{n-s}| for rank Q = s | PROVED (known as a Delsarte eigenvalue; short new proof) |
| 14 | Symmetric and alternating thresholds: exact maximal nontrivial Fourier coefficient for every K | PROVED |
| 15 | Singularity of A+B (general, symmetric, alternating n x n): exact Phi; correlation bounds for comparison trees; exact computation needs >= (n-1)/2 resp. (n-2)/2 queries; sign-rank >= 2^n - 1 / 2^n - 2 or 2^n - 1 / 2^{n-1} - 1; margin complexity Theta(2^n) with explicit constants; blocky lists need >= ((n-c)/25)^3 and 2^n - 1 suffice | PROVED |
| 16 | A single comparison query never computes a quadratic polynomial across a cut of rank >= 2; so the exact-computation bound ceil(r/2) of item 3 is not sharp at r = 2 | PROVED |
| 17 | Werby's open range for quadratic polynomials: whether (1/4+nu)rho queries force correlation o(1), and whether some quadratic family admits trees with (1-nu)rho queries and constant correlation | OPEN |

---

## Conventions

Inputs x in F_2^n = {0,1}^n are uniform. A quadratic polynomial is q(x) = sum_{ij in E(G)} x_i x_j + s·x + c over F_2, with graph G on [n] and F_2 adjacency matrix A = A_G (symmetric, zero diagonal). Every F_2-polynomial of degree <= 2 has this form uniquely (QuadraticPolynomials.md, Conventions). For S ⊆ [n] with complement T, write x = (x_S, x_T), and r(S) = rank_F2 A[S,T], the *cut-rank* of S. Put

rho(G) = max over S of r(S),   mr(G) = min over diagonal D of rank_F2 (A + D).

For h : {0,1}^n -> {0,1}, corr(h,q) = |E (-1)^{h(x)+q(x)}|.

A *comparison query* for the bipartition (S,T) is [a(x_S) >= b(x_T)] with arbitrary real functions a, b. A halfspace [w·x >= theta] is a comparison query for *every* bipartition (a = w_S·x_S - theta, b = -w_T·x_T). A *(k,c)-tree* for (S,T) has at most k comparison queries and c one-sided bit queries (functions of x_S alone or of x_T alone) on each path, as in [W1, Section 2]. Halfspace trees, functions of k halfspaces and threshold circuits with k input-reading gates are (k,0)-trees for every bipartition [W1, Section 1, items (i)-(iii)].

Lambda(N,k) = 2^{-N/2} C(m,k) + 2^{-m} sum_{i<k} C(m,i) with m = floor(N/2), as in [W1, Thm 1.1]; Bin(t,1/2) is a binomial variable; H is binary entropy. gamma_2 and margin complexity mc are as in [W2, Section 2]. N(a,b,r) is the number of a x b matrices over F_2 of rank r; gamma_n = prod_{j=1}^n (1 - 2^{-j}) = |GL_n|/2^{n^2}; a_k = number of nonsingular alternating 2k x 2k matrices; beta_k = a_k / 2^{k(2k-1)} = prod_{j=1}^k (1 - 2^{1-2j}).

---

## Part I. Halfspaces against quadratic polynomials

### Item 1 (PROVED). The matrix of q across a bipartition

**Lemma 1.** Let q have graph G, (S,T) a bipartition, r = r(S), and M[x_S, x_T] = (-1)^{q(x)}. Then:
(a) M = D_1 H D_2 with D_1, D_2 diagonal +-1 matrices and H[x_S,x_T] = (-1)^{x_S^T C x_T}, C = A[S,T].
(b) The nonzero singular values of M all equal 2^{(n-r)/2}, with multiplicity 2^r. So ||M|| = 2^{(n-r)/2} and delta := ||M||/2^{n/2} = 2^{-r/2}.
(c) gamma_2(M) = mc(M) = 2^{r/2}.

*Proof.* (a) q(x) = q_S(x_S) + q_T(x_T) + x_S^T C x_T, where q_S collects edges inside S, linear terms on S and the constant, q_T the rest; D_1 = diag((-1)^{q_S}), D_2 = diag((-1)^{q_T}).
(b) (H H^T)[x,x'] = sum_y (-1)^{(x+x')^T C y} = 2^{|T|}·[C^T(x+x') = 0]. The 0/1 matrix of "x - x' in ker C^T" is block diagonal with 2^r all-ones blocks of size 2^{|S|-r}; its eigenvalues are 2^{|S|-r} (multiplicity 2^r) and 0. Hence the nonzero eigenvalues of HH^T are 2^{n-r}.
(c) Lower bound: mc(M) >= sqrt(|X||Y|)/||M|| = 2^{r/2} [W2, Lemma 2.2]. Upper: write C = U^T [[I_r,0],[0,0]] V with U, V invertible; let phi(x), psi(y) be the first r coordinates of Ux, Vy, so x^T C y = phi(x)·psi(y). Put u_x = D_1(x) 2^{-r/4}((-1)^{phi(x)·z})_{z in F_2^r} and v_y = D_2(y) 2^{r/4} e_{psi(y)}. Then <u_x,v_y> = M[x,y], ||u_x|| = ||v_y|| = 2^{r/4}; and mc(M) <= gamma_2(M) since M∘M = J. ∎

### Item 2 (PROVED). Free leaf labels in Werby's general theorem

**Theorem 2.** Let M be a real X x Y matrix with |M| <= 1, sigma = ||M||, delta = sigma/sqrt(|X||Y|). Let a (k,c)-tree carry at leaf l a real matrix L_l with |L_l| <= 1 entrywise and gamma_2(L_l) <= Gamma, and let L(x,y) = L_{l(x,y)}[x,y]. Then for every t >= 0

|sum_{x,y} L(x,y) M[x,y]| / (|X||Y|) <= Gamma·2^{c/2} C(t,k) delta + Pr[Bin(t,1/2) < k].

In particular (Gamma = 1) every leaf may output any u_l(x) XOR v_l(y).

*Proof.* Steps A–F of the proof of [W1, Thm 2.1] concern only the queries and are unchanged: final rectangles R = A x B, each inside one leaf, grouped into types with sum of sqrt|R| per type <= 2^{c/2} sqrt(|X||Y|), types of size > t of total mass <= Pr[Bin(t,1/2) < k], and <= C(t,k) types of size <= t. In Step G use |sum_R L_l M| <= min(|R|, Gamma sigma sqrt|R|): the first from |L|,|M| <= 1, the second from [W2, Lemma 2.1(v)] applied to the A x B submatrices (gamma_2 and operator norm do not increase on submatrices). Sum as in [W1, Step G]. ∎

[W1, Thm 2.1] would charge a factor 2 for reading u(x), v(y) as two one-sided bits; Theorem 2 removes it when they are only XORed at the leaf.

### Item 3 (PROVED). Halfspace queries against a quadratic polynomial

**Theorem 3.** Let q have graph G.
(a) For every bipartition (S,T) with r = r(S), every (k,c)-tree for (S,T) with leaves outputting u_l(x_S) XOR v_l(x_T), every t >= 0: corr(h,q) <= 2^{c/2} C(t,k) 2^{-r/2} + Pr[Bin(t,1/2) < k].
(b) For every h computed by a tree with at most k halfspace queries per path (any function of k halfspaces, any threshold circuit with k input-reading gates, any linear decision tree of depth k), with rho = rho(G): corr(h,q) <= Lambda(rho,k) <= Pr[Bin(floor(rho/2),1/2) <= k].
(c) With m = floor(rho/2) and 0 <= k <= m/2: corr <= 2^{-m(1-H(k/m))}; for fixed eps in (0,1/4), k <= eps·rho, rho even: corr <= 2^{-(1-H(2eps))rho/2}.
(d) If k < ceil(rho/2), h errs on a fraction >= (1 - Lambda(rho,k))/2 > 0 of inputs; exact computation needs ceil(rho/2) halfspace queries on some path.

*Proof.* (a) Theorem 2 with M = (-1)^q, Gamma = 1, delta = 2^{-r/2} (Lemma 1(b)). (b) A halfspace tree is a (k,0)-tree for the optimal bipartition; t = floor(rho/2) gives Lambda(rho,k), and 2^{-rho/2} <= 2^{-m} the binomial form, as in [W1, Thm 1.1]. (c), (d): the proofs of [W1, Cor 1.2, 1.3] use only corr <= Lambda(N,k) and apply with N = rho. ∎

For general Boolean f: corr(h,f) <= min_S [C(t,k) delta_S(f) + Pr[Bin(t,1/2) < k]], delta_S(f) the normalized norm of the matrix of f across S.

### Item 4 (PROVED). Facts about the maximum cut-rank

**Lemma 4.** (a) rho(G) = max{rank A[P,Q] : P, Q disjoint}. (b) rho is monotone under induced subgraphs and additive over disjoint unions. (c) rho <= floor(n/2) and rho <= mr <= rank A. (d) rho >= induced matching number. (e) G bipartite with biadjacency B: rho >= rank B = rank(A)/2. (f) rho(K_n) = 1 (n >= 2); rho(K_{1,b}) = 1; rho(K_{a,b}) = 2 (a,b >= 2); rho(P_n) = rho(C_n) = floor(n/2) (n >= 3); a perfect matching on 2m vertices has rho = m.

*Proof.* (a) A[P,Q] is a submatrix of A[P, [n]∖P]. (b) By (a); for disjoint unions A[S,S^c] is block diagonal. (c) Off-diagonal submatrices of A and A+D coincide. (d) One end of each induced-matching edge in P, the other in Q: a permutation matrix. (e) Colour classes. (f) K_n: off-diagonal blocks are all-ones. Star: if the centre is in S the rows of A[S,T] are the all-ones row and zero rows; otherwise every row is the centre indicator; rank 1. K_{a,b}: rank A = 2, and an induced C_4 with P = {x_1,y_1}, Q = {x_2,y_2} gives [[0,1],[1,0]]. P_n: forest, biadjacency rank nu = floor(n/2). C_n, n odd: induced P_{n-1}. C_n, n ≡ 0 (mod 4): P = vertices ≡ 1,2 (mod 4); every vertex has exactly one neighbour in the other class, so A[P,Q] is a permutation matrix of size n/2. C_n, n = 4j+2: P = {i <= 4j : i ≡ 1,2 (mod 4)} ∪ {4j+1}, Q = the other 2j+1 vertices; every row except those of 1 and 4j+1 has a single 1 in its own column, row 4j+1 has columns 4j and 4j+2, row 1 has column 4j+2 only, and column 4j meets only row 4j+1, so A[P,Q] is triangular after reordering. ∎

(Cut-rank is known from the work of Bouchet and of Oum; it is invariant under local complementation. Not used here.)

### Item 5 (PROVED). Rank controls neither rho nor halfspace complexity

**Proposition 5.** (a) K_{2h} has rank 2h and rho = 1. (b) For every h >= 1 and 1 <= rho_0 <= 2h some graph has rank 2h and rho = rho_0. (c) q_n(x) = C(|x|,2) mod 2, the form of K_n, has rank 2·floor(n/2) and is computed by a halfspace tree of depth ceil(log2(n+1)). Hence no inequality rho >= c·rank (c > 0), and no bound corr <= exp(-Omega(rank q)) against o(rank q) halfspaces.

*Proof.* (a) (J+I)^2 = I for even size. (b) Blocks K_{2a} (rank 2a, rho 1), K_2 (rank 2, rho 1), C_4 (rank 2, rho 2), additive by Lemma 4(b): K_{2(h-b-j+1)} ⊔ (j-1)K_2 ⊔ bC_4 (j >= 1, b+j <= h) has rank 2h and rho = j + 2b; this covers every odd rho_0 <= 2h-1 (j = 1) and even rho_0 <= 2h-2 (j = 2); hC_4 gives 2h. (c) q_n depends on |x| only, found by binary search with [x_1+...+x_n >= theta]. ∎

### Item 6 (PROVED). rho <= mr <= 3·rho

**Theorem 6.** Let A be symmetric over a field F, rho(A) = max{rank A[P,Q] : P ∩ Q = ∅}, mr(A) = min over diagonal D of rank(A + D). Then rho <= mr <= 3 rho. If the graph of A is bipartite, mr <= 2 rho. For odd paths mr = n - 1 = 2 rho, over every field.

*Proof.* Left inequality: Lemma 4(c). If rho = 0, A is diagonal. Otherwise choose disjoint P, Q, |P| = |Q| = rho, with C = A[P,Q] invertible. Let W = P ∪ Q, R = the rest, L = A[:,Q] C^{-1} A[P,:] (rank <= rho). Then L[P,:] = A[P,:]; L[:,Q] = A[:,Q]; and for distinct u, w in R, P ∪ {u} and Q ∪ {w} are disjoint, so rank A[P∪{u},Q∪{w}] <= rho = rank C and the Schur complement vanishes: A[u,w] = A[u,Q]C^{-1}A[P,w] = L[u,w]. Choose D_uu = L_uu - A_uu on R and D = 0 on W (diagonal of L on W already agrees). Then E = A + D - L vanishes on rows P, columns Q and on R x R; its rows R are supported on columns P. So rank E <= |Q| + |P| = 2 rho and rank(A+D) <= 3 rho. Bipartite: mr <= rank A = 2 rank B <= 2 rho. Paths: rows 1..n-1, columns 2..n of A+D are triangular with unit diagonal, so rank >= n-1; rank A = n-1 for n odd; rho = (n-1)/2. ∎

**Summary.** For alternating matrices of rank 2h, rho takes every value in [1, 2h]; the sharp lower bound in terms of rank is 1. For bipartite graphs (bilinear forms split by colour classes) rho >= rank/2 = h, sharp for perfect matchings, and rho = 2h for disjoint C_4's. For a bilinear form x^T C y with prescribed split, comparison trees for that split see r = rank C; halfspace trees see rho(G_C) in [rank C, 2 rank C], both ends attained (matching; C = I_h ⊗ J_2). For general symmetric matrices rank says nothing (rho(I_n) = 0). The controlling quantity is mr, up to a factor in [2,3].

### Item 7 (OPEN). The constant 2

**Conjecture 7.** mr(G) <= 2 rho(G) for every graph over F_2. Proved for bipartite graphs; sharp by odd paths. PARTIAL attempt: with P, Q as in Theorem 6 and a_u = A[u,Q]C^{-1}, exchanging p for u when a_u[p] = 1 shows that the rows of R can be made combinations of the rows of P (so rank <= 2 rho) for every coordinate p of P met by some a_u; the missing step is the case of coordinates p with a_u[p] = 0 for all u in R. Evidence: Enumeration-only data 1–2.

### Item 8 (PROVED). Halfspace-tree depth of quadratic polynomials

**Theorem 8.** ceil(rho/2) <= D_lin(q) <= (mr+1)·ceil(log2(n+1)) <= (3 rho + 1)·ceil(log2(n+1)); and q is a Boolean function of (mr+1)·n halfspaces.

*Proof.* Lower: Theorem 3(d). Upper: let N = A + D have rank r = mr over F_2. Step 1: N = sum_{a<=p} u_a u_a^T + sum_{b<=m}(v_b w_b^T + w_b v_b^T) with p + 2m = r, by induction (if N_ii = 1 subtract u u^T, u = N e_i: Schur complement of a 1 x 1 block; else pick N_ij = 1 and subtract v w^T + w v^T, v = N e_i, w = N e_j: Schur complement of [[0,1],[1,0]]). Step 2: for i < j, A_ij = N_ij. With integer forms U_a = sum_i u_ai x_i, V_b, W_b: sum_{i<j} u_ai u_aj x_i x_j = C(U_a,2) and sum_{i≠j} v_bi w_bj x_i x_j = V_b W_b - sum_i v_bi w_bi x_i, so q ≡ sum_a C(U_a,2) + sum_b V_b W_b + Lin(x) + c (mod 2) with Lin the parity of a 0/1 integer form. Step 3: q is a function of r+1 integer forms with values in {0..n}, each found by binary search with ceil(log2(n+1)) halfspaces (or by the n halfspaces [form >= j]). Then Theorem 6. ∎

### Item 9 (PROVED). Correlation in terms of mr; tightness at k = 0

**Corollary 9.** (a) corr(h,q) <= Pr[Bin(floor(mr/6),1/2) <= k]; for k <= m'/2, m' = floor(mr/6): corr <= 2^{-m'(1-H(k/m'))}. (b) G bipartite of rank 2h: corr <= Pr[Bin(floor(h/2),1/2) <= k]. (c) At k = 0 the bound 2^{-rho/2} is at least the bias |E(-1)^q| in {0, 2^{-rank/2}} (companion SymmetricAndAlternatingMatrices, Section 1, fact (ii)), with equality iff rho = rank, e.g. parity(x)·parity(y) (K_{a,b}, a,b >= 2, bias 1/2); for IP_N the bound is the square root of the bias.

*Proof.* Pr[Bin(m,1/2) <= k] is nonincreasing in m; floor(rho/2) >= floor(mr/6) (Theorem 6); Lemma 4(e). ∎

So the correct statement is: every quadratic polynomial of minimum rank r has correlation 2^{-Omega(r)} with every function of at most eps·r halfspaces (eps < 1/24); for bipartite forms the same with rank. With rank in general it is false (Proposition 5(c)).

### Item 10 (PROVED). Exact threshold lists and trees

**Theorem 10.** (a) Every decision list of k >= 1 blocky queries (in particular exact threshold queries) computing q has rho/2 <= 25k^{1/3} + 10, i.e. k >= ((rho-20)/50)^3 for rho >= 20. (b) For r >= 1 and rho >= 16r + 80, every r-decision list of exact threshold queries computing q has >= rho^3/(8192(2r+8.62)^2) items. (c) For rho >= 512, every decision tree of exact threshold queries computing q has >= 1 + rho^3/(8192(6 log2 rho + 8.62)^2) leaves. (d) q has an exact threshold decision list (equality firing, integer weights) with <= min(2^{n-1}, (n+1)^{mr+1}) queries.

*Proof.* (a) mc = 2^{rho/2} across the optimal cut (Lemma 1(c)) and [W2, Thm 1.2]; exact threshold queries are blocky for every bipartition. (b), (c): the proof of [W2, Thm 1.5] uses only [W2, Cor 3.2] with L_F = log2(sqrt(|X||Y|)/||F||) = rho/2 here; replace N by rho. (d) With the r+1 integer forms F_j of Theorem 8 and K = n+1, "F_j = tau_j for all j" is the single exact threshold condition sum_j K^{j-1}(F_j - tau_j) = 0 (the top nonzero bracket dominates). List these for all tau with value 1; default 0. The bound 2^{n-1} lists the points of the smaller preimage. ∎

---

## Part II. Rank functions as XOR functions

### Item 11 (PROVED). XOR functions

Let f : V = F_2^d -> {+-1}, mu = E f, f^(Q) = sum_c f(c)(-1)^{<Q,c>}, M_f[a,b] = f(a+b), Phi = max_{Q≠0}|f^(Q)|/2^d.

**Lemma 11.** (a) M_f has eigenvectors chi_Q and eigenvalues f^(Q); M' = M_f - mu J has ||M'|| = 2^d Phi. (b) For every (k,c)-tree h: |E(-1)^h f(a+b) - mu E(-1)^h| <= 2^{c/2} C(t,k) Phi + (1+|mu|) Pr[Bin(t,1/2) < k]. (c) If |mu| < 1: mc(M_f) >= (1-mu^2)/Phi and sign-rank(M_f) >= (1-|mu|)/Phi.

*Proof.* (a) Direct. (b) [W1, Thm 2.1] for M'/(1+|mu|). (c) If M_f∘G >= 1, Pi = J - mu M_f >= 0 gives <G,M'> >= 4^d(1-mu^2) and |<G,M'>| <= gamma_2(G)||M'||2^d [W2, Lemma 2.1(v)]. Sign-rank: the generalization of Forster's theorem by Forster, Krause, Lokam, Mubarakzjanov, Schmitt and Simon (known), applied to M', whose entries have the signs of M_f and absolute value >= 1-|mu|. ∎

### Item 12 (PROVED). General matrices

**Theorem 12.** For Q of rank s >= 1, Pi_K(Q) := sum_{rank C <= K}(-1)^{<Q,C>} = 2^K S_K(Q''), where S_K is the sum over (m-1) x (n-1) matrices of rank exactly K and Q'' has rank s-1. Hence max_{Q≠0}|Pi_K(Q)| = 2^K N(m-1,n-1,K), attained at rank-one Q.

*Proof.* Pi_K is invariant under Q -> g^T Q h^T; take Q = [[1,0],[0,Q'']], C = [[c,b^T],[a,C'']], <Q,C> = c + <Q'',C''>, k = rank C''. If a ∉ col C'' or b ∉ row C'', rank C does not depend on c (k+2 if both fail; k+1 if one fails, since the top row then lies in the span of the others for both c, resp. its transpose), and the sum over c cancels. If a = C''y, b^T = z^T C'', operations give rank k + [c ≠ z^T a], and summing over c leaves (-1)^{z^T a}[k = K]. The pairing (a,b) -> z^T a between col C'' and row C'' is well defined and nondegenerate, so summing over a, b gives 2^k. ∎

(For Q = all-ones this recovers ExactQueryComplexity, MatricesOverF2, item 2. These are eigenvalues of the bilinear forms scheme, known from Delsarte.)

### Item 13 (PROVED). The full sum over GL_n

**Theorem 13.** sum_{C in GL_n(F_q)} psi(<Q,C>) = (-1)^s q^{C(s,2)+s(n-s)} |GL_{n-s}| for rank Q = s.

*Proof.* [ker C = 0] = sum_{U ⊆ ker C} mu(0,U), mu(0,U) = (-1)^d q^{C(d,2)} (known). The C with CU = 0 form a subspace of dimension n(n-d) on which the character is trivial iff row(Q) ⊆ U; there are [n-s,d-s]_q such U. With d = s+e, M = n-s, the sum is (-1)^s q^{C(s,2)+nM} sum_e [M,e]_q (-1)^e q^{C(e,2)} q^{-eM} = (-1)^s q^{C(s,2)+nM} prod_{j=1}^M (1-q^{-j}) (q-binomial theorem) = (-1)^s q^{C(s,2)+sM}|GL_M|. ∎

### Item 14 (PROVED). Symmetric and alternating thresholds

**Theorem 14.** (a) Alt_n, 2t <= n-2: max_{B≠0}|sum_{rank A <= 2t}(-1)^{<B,A>}| = 4^t N_alt(n-2,2t), at every B of rank 2. (b) Sym_n, K <= n-1: max_{Q≠0}|Pi_K(Q)| = 2^K max(N_sym(n-2,K) + N_sym(n-2,K-1), [K even] N_alt(n-1,K)), at Q = x_{n-1}x_n and Q = x_n.

*Proof.* (a) Companion Theorem 2(a): A_{2t}(n,m) = 4^t P_t(n-2,m-1), a character sum over N_alt(n-2,2t) matrices, trivial for m = 1. (b) If Q|_R ≠ 0, Q ~ Q' ⊕ x_n^2 and companion Lemma 1.4(P) gives 2^K S^A_K(Q'). If Q|_R = 0, Q ≠ 0, then either Q ~ Q'' ⊥ x_{n-1}x_n and Lemma 1.4(H) gives 2^K(S_K(Q'') + S_{K-1}(Q'')), or Q ~ E ⊕ 0, whose partial sums have the same absolute values as those of H ⊕ 0 by companion Theorem 3 (they differ only by the sign of lambda in odd partial sums). Bound each sum by the count, equality for the trivial character. ∎

### Item 15 (PROVED). Singularity of A + B

F(A,B) = [A+B singular], f = (-1)^F, p = density of nonsingular, mu = 2p - 1.

**Theorem 15.** (a)

| space | p | Phi |
|---|---|---|
| n x n | gamma_n | 2^{1-n} gamma_{n-1} |
| Sym_n | nu_n := beta_{n/2} (n even), (1-2^{-n}) beta_{(n-1)/2} (n odd) | 2^{1-n} nu_{n-2} |
| Alt_n, n = 2M | beta_M | 2^{2-n} beta_{M-1} |

(b) For every (k,0)-tree h, with t = n-1 (general, Sym) or n-2 (Alt): |Cov((-1)^h, f)| <= (2-2p) Pr[Bin(t,1/2) <= k], 2 - 2p <= 1.43. Exact computation needs >= (n-1)/2 queries (general, Sym), >= (n-2)/2 (Alt).
(c) Sign-rank >= 2^n - 1 (general), 2^n - 2 (Sym, n even), 2^n - 1 (Sym, n odd), 2^{n-1} - 1 (Alt); <= (2^n-1)^2 + 1, 2^{n-1}(2^n-1) + 1, (2^n-1)(2^{n-1}-1) + 1.
(d) mc >= 2(2^n-1)(1-gamma_n) (general), 2(2^n-2)(1-nu_n) or 2(2^n-1)(1-nu_n) (Sym, n even/odd), (2^n-2)(1-beta_M) (Alt); mc <= 2^{n+1} - 3 in all three (n >= 2).
(e) Blocky decision lists computing F need >= ((n-10)/25)^3 (general), ((n-11)/25)^3 (Sym), ((n-12)/25)^3 (Alt) queries; the list [Av = Bv] (v ≠ 0) -> 1, default 0, uses 2^n - 1.

*Proof.* (a) gamma_n: count of GL_n. a_k = |GL_{2k}|/|Sp_{2k}| = 2^{k(k-1)} prod_{j<=k}(2^{2j-1}-1) (known group orders). Sym: companion Theorem 3 with Q = 0 gives #nonsingular = 2^n a_{n/2} (n even) and (2^n-1)4^M a_M (n = 2M+1) (known, MacWilliams). Phi: f^(Q) = -2 sum_{singular} chi_Q for Q ≠ 0. General: Theorem 12 with K = n-1. Alt: Theorem 14(a) with 2t = n-2, exponent 1 + 2(M-1) + (M-1)(2M-3) - M(2M-1) = 2 - 2M. Sym: Theorem 14(b) with K = n-1; both terms equal #nonsingular Sym_{n-2} (for n odd, a_M = 4^{M-1}(2^{2M-1}-1)a_{M-1}), giving 2^{1-n} nu_{n-2}.
(b) Lemma 11(b) with Phi <= 2^{-t}; p <= 1/2 so 1+|mu| = 2-2p, and p >= 0.2887 resp. 0.4194. If h = F, Cov = 4p(1-p) >= 0.82 while for k < t/2 the right side is <= 0.72.
(c), (d) Lower: Lemma 11(c), with gamma_n/gamma_{n-1} = 1-2^{-n}, beta_M/beta_{M-1} = 1-2^{1-n}, nu_n/nu_{n-2} = 1-2^{1-n} (even), 1-2^{-n} (odd). Upper: 2^{dim ker C} = 2^{-n} sum_{v,w}(-1)^{w^T C v} = sum_chi c_chi chi(C), c_chi >= 0, sum c_chi = 2^n, c_1 >= (2^{n+1}-1)/2^n. G = 2^{dim ker(A+B)} - 3/2 has the sign pattern of F and |2G| >= 1; its rank is at most the number of characters used (identify (v,w) with (w,v) for symmetric spaces; w = v is trivial on Alt), and gamma_2(2G) <= (2c_1 - 3) + 2(2^n - c_1) = 2^{n+1} - 3.
(e) [W2, Thm 1.2] with log2 mc >= n, n-1, n-2 from (d); [Av = Bv] is an equality query. ∎

Since mc = Theta(2^n), margin- and discrepancy-based bounds for these functions are capped at order n (trees) and n^3 (blocky lists) [W2, Cor 1.4]. General thresholds [rank <= K] follow the same way from Theorems 12 and 14.

---

## Part III. Werby's open range

### Item 16 (PROVED). One comparison cannot compute a cut of rank >= 2

**Proposition 16.** If r(S) >= 2, no single comparison [a(x_S) >= b(x_T)] equals q. So exact computation across a cut of rank 2 needs 2 comparisons, while Theorem 3(d) and Gröger–Turán give 1.

*Proof.* Rows of a comparison matrix have nested 1-sets. By Lemma 1, M contains a 4 x 4 submatrix D_1' H_2 D_2' (H_2 the 4 x 4 Sylvester matrix), whose rows are pairwise orthogonal, so their 1-sets pairwise differ in exactly 2 positions. Four distinct nested sets have |R_4| - |R_1| >= 3, a contradiction; submatrices of comparison matrices are comparison matrices. ∎

### Item 17 (OPEN). The range between rho/4 and rho

Established: rho, not rank, is the right parameter (Proposition 5); the method of [W1] is invariant under one-sided terms and relabellings of each side; by Theorem 2, corr(h XOR u(x) XOR v(y), IP_N) <= Lambda(N,k) for every k-comparison tree h, so one-sided terms at the leaves cannot help towards Werby's second question; the bound ceil(r/2) is not sharp at r = 2. Missing for a positive result: an argument using several bipartitions at once (a halfspace tree is a comparison tree for all of them) or more than the operator norm of one cut.

---

## Enumeration-only data

Exhaustive and randomized C++ computations. None is used in a proof.

1. All labelled graphs on 2–7 vertices: no violation of rho <= mr <= 3 rho, rho <= rank, or (bipartite) rho >= rank/2; max mr/rho = 2 for every n in 3..7. Joint counts (rho, mr) on 7 vertices: (1,1):120 (1,2):399 (2,2):7756 (2,3):28392 (2,4):21420 (3,3):148680 (3,4):1106808 (3,5):781056 (3,6):2520. Eight graphs on 7 vertices have rank 6 and rho = 1.
2. Random graphs and trees on 8–11 vertices (about 19,000 graphs): max mr/rho = 2.
3. rho(C_n) = rho(P_n) = floor(n/2) for 3 <= n <= 20; rho(K_n) = 1; rho(K_{a,b}) = 2 for 2 <= a <= b <= 6, 1 for stars.
4. 120 random quadratic polynomials on 4–10 variables with random bipartitions: power iteration gives ||M||^2 = 2^{n-r}.
5. Fast Walsh–Hadamard checks: Theorem 12 for m x n in {2x2, 2x3, 3x3, 2x5, 3x4, 3x5, 4x4, 4x5}, all K; Theorem 13 for every Q, n <= 4; Theorem 14(b) for Sym_n, n <= 6 (maxima by K: n=4: 1, 8, 28, 32; n=5: 1, 16, 140, 448, 448; n=6: 1, 32, 620, 4480, 13888, 14336); Theorem 14(a) for Alt_n, n <= 7; nonsingular counts of Sym_n 4, 28, 448, 13888, 888832 (n = 2..6). No failure. For even K the two terms in Theorem 14(b) coincide in every case.
6. Halfspace depth on 4 variables (all 1882 threshold functions, exact search): the 28 classes of quadratic polynomials (under cube symmetries and complement) have depth 0–3; every class with rho = 2 has depth exactly 2; parity of 4 bits has depth 3; no class has depth < rho.

## Open questions

1. Is mr(G) <= 2 rho(G) for every graph (Conjecture 7)?
2. Is D_lin(q) = Theta(rho) for every quadratic polynomial, i.e. can the factor log2(n+1) of Theorem 8 be removed? (For rho = 1 this asks for the halfspace depth of C(|x|,2) mod 2.)
3. Is D_lin(q) >= rho(G) always? True for n <= 4 and rho <= 2; for perfect matchings this is the open question whether IP_N needs N halfspace queries.
4. For [A+B singular]: is the comparison-tree complexity of order n^2, and is the sign-rank of order 2^n or 4^n?
5. Is there kappa > 1/4 such that every quadratic q has correlation o(1) with every tree of kappa·rho(q) halfspace queries?
