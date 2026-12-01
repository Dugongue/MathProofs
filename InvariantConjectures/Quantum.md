# Recovering a quantum Markov memory algebra from its output

Guţă and Kiukas asked in §7 for an explicit algorithm to recover the dynamics equivalence class of a primitive discrete-time quantum Markov chain from its stationary output. Their Theorem 2 identifies the gauge as unitary memory conjugation and one common phase. The general spectral reconstruction of Fanizza, Galke, Lumbreras, Rouzé and Winter already obtains a minimal linear realization from marginals. The extra step here recovers the multiplication and involution of the hidden matrix algebra inside that realization, and outputs the physically normalized Kraus operators. The same construction treats irreducible periodic dynamics, for which Girotti, Kiukas and Guţă recently proved the same gauge characterization. [Guţă–Kiukas, §7](https://arxiv.org/pdf/1402.3535#page=20) · [Fanizza et al.](https://arxiv.org/abs/2312.07516) · [Girotti–Kiukas–Guţă, Theorems 5 and 6](https://arxiv.org/html/2603.20761v1)

**Theorem.** Fix a bound $D$ on the memory dimension of an irreducible discrete-time quantum Markov chain with pure ancillary input. The exact stationary density matrix of $2D^2-1$ consecutive outputs determines its Kraus tuple up to unitary memory conjugation and one global phase. A deterministic algorithm returns a tuple in that equivalence class, as well as the dimension and period, using polynomially many exact arithmetic and univariate root operations in the size of the supplied dense marginal. After the initial Hankel compression, the remaining stages use polynomially many operations in $D$ and the output alphabet size. An exact expectation oracle on at most four copies of the same marginal gives a second implementation with polynomially many structured queries in $D$ and the alphabet size.

## The invariant

For a physical output basis indexed by $i=1,\dots,k$, write

$$
\sum_i K_i^*K_i=I,\qquad
T_{ij}(X)=K_i^*XK_j,\qquad T=\sum_i T_{ii}.
$$

The Schrödinger adjoint of $T$ has a faithful stationary density $\sigma$. For a length-$t$ word $a$ in the physical indices, write $K_a=K_{a_t}\cdots K_{a_1}$. A word $w$ of pairs $(i,j)$ is equivalently a pair of physical words $(a,b)$ of the same length. Its transfer $T_w$ is the product of the individual $T_{ij}$ in word order. The stationary coefficient

$$
f(w)=\operatorname{Tr}\bigl(\sigma T_w(I)\bigr)
$$

is the output matrix element with row $b$ and column $a$. Shorter coefficients are available by partial trace. These definitions also include the empty word and its identity transfer.

Let $p$ be the period. When $k=1$, the only Kraus operator is unitary and has a proper invariant eigenspace in every dimension greater than one. Irreducibility therefore gives dimension one and one may output $K_1=1$. Assume below that $k\ge2$.

The periodic decomposition splits the memory as $\bigoplus_{c\in\mathbb Z/p}\mathcal H_c$, where each $K_i$ maps $\mathcal H_c$ to $\mathcal H_{c+1}$. Put

$$
\mathcal B=\bigoplus_c\operatorname{End}(\mathcal H_c),\quad
r=\dim_{\mathbb C}\mathcal B=\sum_c (\dim\mathcal H_c)^2.
$$

The transfers preserve $\mathcal B$, and $I$ lies in $\mathcal B$. Recover these transfers in any minimal linear output realization $V$ as below. Write $\widehat T_{a,b}$ for the recovered paired-word transfers. At any common length $L$ divisible by $p$ where the physical $K_a$ span $\mathcal B$, choose a basis of those words, with index set $\mathcal I$. The new invariant is the one-sided multiplication algebra extracted from the following linear system:

$$
\mathcal A=\left\{Y\in\operatorname{End}(V):
  \exists C\in\mathbb C^{\mathcal I\times\mathcal I},\
  Y\widehat T_{a,b}=\sum_{u\in\mathcal I}C_{ua}\widehat T_{u,b}
  \quad(a,b\in\mathcal I)\right\}.
$$

The same coefficient column acts in every placement of the second word. In memory coordinates this gives exactly the left regular copy of $\mathcal B$. Indeed, left multiplication by any $A\in\mathcal B$ satisfies the displayed constraints because $A K_a^*$ expands in the chosen left basis, independently of $b$. Conversely, take the linear combination of the equations over $a,b$ that formally replaces both $K_a^*$ and $K_b$ by $I$. The left side becomes $Y$ and the right side is left multiplication by one linear combination of the $K_u^*$. This works even when the individual $K_a$ are singular. It also works for the direct sum without matching its summands in advance.

Changing the coordinate basis of $V$ conjugates $\mathcal A$. Changing the word basis leaves $\mathcal A$ unchanged. For the recovered boundary vector $e$ corresponding to $I$, the evaluation map $Y\mapsto Ye$ is a bijection $\mathcal A\to V$. Consequently the multiplication on $V$ is $x\cdot y=Y_xy$ for the unique $Y_xe=x$. The conjugate-linear involution is recovered by sending each vector $\widehat T_{a,b}e$ to $\widehat T_{b,a}e$ and extending conjugate-linearly. These vectors span and the rule is consistent, since the genuine involution on the hidden memory obeys it. Thus the output fixes a constructive unital star-algebra structure on the minimal linear realization.

## Why a spanning homogeneous length exists

By the periodic decomposition theorem, the restriction of the Schrödinger channel at times divisible by $p$ to each diagonal block is primitive, with a faithful trace-one stationary density on that block. To see the joint homogeneous-word span, vectorize each $K_a$ at length $L=\ell p$ as a vector in $\mathcal B$. Its Gram frame operator is

$$
G_\ell=\sum_{|a|=\ell p}\lvert K_a\rangle\!\rangle\langle\!\langle K_a\rvert .
$$

The $(c,d)$ block of $G_\ell$ is a reshuffling of the matrix of the Schrödinger map $X\mapsto\sum_a (K_a|_{\mathcal H_c}) X (K_a|_{\mathcal H_d})^*$ on rectangular $(c,d)$ matrices. Reshuffling follows directly by expanding the four coordinate indices. The diagonal maps converge to $X\mapsto\operatorname{Tr}(X)\sigma_c$, whose Choi matrix is positive definite as $\sigma_c$ is faithful. The off-diagonal maps converge to zero. In fact the only peripheral eigenvectors of the $p$-step channel lie in the diagonal blocks: each diagonal primitive channel contributes its stationary vector, already accounting for the $p$ peripheral eigenvalues of the one-step channel, which are algebraically simple. An off-diagonal block is invariant under the $p$-step map and therefore has spectral radius strictly below one. Thus $G_\ell$ converges to a positive definite block diagonal frame operator. For some finite $\ell$, it has full rank $r$. This proves the span assertion even when different cyclic blocks have equal dimensions.

We also need a uniform polynomial bound on $L$. By the [quantum Wielandt bound of Michałek and Shitov](https://arxiv.org/abs/1809.04387), take a common integer $B=O(D^2\log(2D))$ at which products of the $p$-step Kraus operators span the full matrix algebra separately on every cyclic block. One can use $B=\lceil 2D^2(6+\log_2 D)\rceil$, which works on every block. The theorem supplies fullness at all sufficiently large lengths. Let $W_m$ be the joint span of words of length $mpB$ in $\mathcal B$, with $W_0=\mathbb C I$. The projection of $W_1$ to each block is surjective. Thus $W_1$ contains a simultaneously invertible $A$: the determinant on each block restricts to a nonzero polynomial on $W_1$, and their product is nonzero. This existence is sufficient for the growth argument and the algorithm never needs to find $A$.

Now $AW_m\subseteq W_{m+1}$. If the two spaces have equal dimensions, $W_{m+1}=AW_m$, and right multiplication by $W_1$ as a linear span gives $W_{m+2}=AW_{m+1}$. Repeating shows the dimensions would then be constant forever. The frame argument rules out stagnation below dimension $r$, including along these multiples of $pB$. Hence $W_r=\mathcal B$. The algorithm can use the single common length $L=rpB=O(D^5\log(2D))$, or shorten it when a spanning set is detected earlier.

## Finite observations and the linear realization

At a spanning homogeneous length, the vectors $K_a^*K_b$ span $\mathcal B$, as linear combinations can replace $K_a^*$ by $I$. The prefix functionals $X\mapsto\operatorname{Tr}(\sigma K_a^*XK_b)$ also span the dual. For example, linear combinations with one argument set to $I$ give trace pairings with $\sigma A$ for all $A\in\mathcal B$; $\sigma$ belongs to $\mathcal B$ and is invertible. Block diagonality of $\sigma$ follows from the periodic theorem or uniqueness, since the block-diagonal projection commutes with the Schrödinger evolution.

Let $N=D^2-1$. The spans of the vectors $T_we$ and the functionals $\operatorname{Tr}(\sigma T_w(\,\cdot\,))$ taken over words of length at most $t$ can stop increasing only once they are invariant under all single-letter transfers or their duals, respectively. Each starts at dimension one. Since both eventual dimensions are $r\le D^2$, both attain dimension $r$ by $t=N$. Thus the matrix with entries $f(uv)$ for words $u,v$ of length at most $N$ has rank $r$. Choose row words $u_1,\ldots,u_r$ and column words $v_1,\ldots,v_r$ giving an invertible submatrix $H$. In the basis $T_{v_j}(I)$, compute

$$
\widehat T_{ij}=H^{-1}\bigl(f(u_a(i,j)v_b)\bigr)_{a,b},\qquad
e=H^{-1}\bigl(f(u_a)\bigr)_a .
$$

The prefix functional in these coordinates is the row $(f(v_b))_b$. All needed entries have length at most $2N+1=2D^2-1$. This realization can now calculate $f(w)$ at any length by multiplying its matrices. In particular it can calculate every longer Gram matrix of physical word operators without extra observations.

All peripheral eigenvectors of the genuine Heisenberg operator lie in $\mathcal B$, by the same dimension count as in the Schrödinger picture. The period can be read using just arithmetic: for $1\le q\le D$ compute $\dim\ker((\sum_i\widehat T_{ii})^q-I)$. These dimensions are $\gcd(p,q)$, so the smallest maximizing $q$ is $p$.

## Searching the long word basis without a long density matrix

Fix the polynomial length $L=rpB$. The value $f(a,b)$ is the inner product $\langle K_a,K_b\rangle_\sigma=\operatorname{Tr}(\sigma K_a^*K_b)$. Keep a list of already selected words $b_1,\ldots,b_s$ with positive definite Gram matrix $G$. For a candidate word $a$, set $v_a=(f(b_i,a))_i$. The squared norm of its component orthogonal to the current span is

$$
R(a)=f(a,a)-v_a^*G^{-1}v_a\ge0.
$$

The correction is zero for the empty selected list. For a physical prefix $u$, let $R(u*)$ be the sum of $R(a)$ over all length-$L$ words having prefix $u$. With exact arithmetic, this sum is zero exactly when every such word is in the current span.

Each prefix sum is computable by matrix products of length $L$, without enumeration of its completions. For the diagonal term $\sum_a f(a,a)$, use $\widehat T_{jj}$ at specified indices and $\sum_j\widehat T_{jj}$ at free indices. For the quadratic correction, expand it into $s^2$ terms. The sum of $f(b_i,a)\overline{f(b_j,a)}$ over the prefix is computed in the tensor-square realization $V\otimes\overline V$: at position $t$ use $\widehat T_{b_i(t),a_t}\otimes\overline{\widehat T_{b_j(t),a_t}}$ if fixed, and sum that operator over the common free $a_t$ otherwise. Use the corresponding tensor-square boundary vector and functional. Expanding the product of sums gives exactly the required shared-word summation.

Whenever $s<r$, the empty-prefix residual sum is positive because all length-$L$ words span. At each depth try the $k$ extensions of the current prefix and keep one with positive sum. At least one exists by additivity. The final word has $R(a)>0$ and adds one basis element. Repeating $r$ times gives $\mathcal I$ using polynomially many operations in $r,L,k$. The linear system for $\mathcal A$ uses only the resulting $r^2$ paired word transfers, each computed by a length-$L$ matrix product. Thus the proof does not require access to longer marginals or the construction of their exponentially large matrices.

## Producing a normalized physical tuple

Find the center of $\mathcal B$ by linear equations in the recovered product, then split its identity into minimal central projections using spectral projections of central self-adjoint elements. This is a finite linear-algebra algorithm. In any center corner having dimension greater than one as a subalgebra of the center, extract a nonscalar self-adjoint element from the Hermitian and skew-Hermitian parts of a basis and split that corner by a nontrivial spectral projection. Each projection is a polynomial in the element, obtained by interpolation on its distinct real eigenvalues computed from left multiplication. Apply the same procedure within each simple block to obtain orthogonal minimal projections $e_{11},\ldots,e_{dd}$. For each $i$ find a nonzero element $v_i$ of the one-dimensional space $e_{ii}\mathcal B e_{11}$ and normalize it so $v_i^*v_i=e_{11}$, with $v_1=e_{11}$. Then $v_iv_j^*$ are matrix units. The operations are exact arithmetic, root selection, and linear algebra.

For each source summand $c$, the recovered maps $\widehat T_{ij}$ read the target summand $c+1$ and output in summand $c$. These successors can be identified by applying $\sum_i\widehat T_{ii}$ to the minimal central projections. In the matrix coordinates just constructed, assemble the map

$$
X\otimes E_{ij}\longmapsto (\widehat T_{ij}(X))_c,\qquad X\in M_{\dim\mathcal H_{c+1}}(\mathbb C).
$$

It is a unital completely positive map with one Kraus operator in its Heisenberg representation: the isometry $V_c$ formed by stacking the blocks of the original physical $K_i$ from summand $c$ to $c+1$. Its Choi matrix is nonzero positive semidefinite of rank one. A nonzero column divided by the square root of its diagonal entry gives a factor vector, which reshapes into $V_c$ up to phase with the usual Choi convention. Take its $k$ component blocks and assemble them into the cyclic tuple. Exact unitality gives $\sum_i K_i^*K_i=I$ for this tuple. Taking the trace-pairing representative of the recovered prefix functional also returns its faithful stationary density.

The matrix-unit choices correspond to unitary coordinates within blocks, plus possible relabeling of the blocks. If the reconstructed isometry on arrow $c\to c+1$ differs by phase $\alpha_c$, choose $\lambda$ with $\lambda^p=\prod_c\alpha_c$. The equations $\alpha_c=\lambda\,u_{c+1}\overline{u_c}$ have a solution in unit phases $u_c$: set $u_0=1$, define the rest recursively, and use the product equality for cyclic consistency. Thus independent arrow phases correspond exactly to a common phase and block-diagonal memory unitaries. This proves recovery of a representative of the correct output equivalence class.

## Polynomially many structured exact observable queries

Suppose instead of the full marginal table one may query exact expectations in up to four independent copies of the $2N+1$ output marginal. Each operator may be specified as a product of factors on disjoint groups of at most four sites, with arbitrarily chosen site groupings. Real and imaginary parts may be queried separately as Hermitian observables. Under this oracle the initial Hankel compression also takes polynomially many arithmetic operations and queries in $D,k$.

Keep an invertible Hankel submatrix $H_s$ on $s$ row and column words, with the empty submatrix permitted. For candidate words $u,v$, define the Schur complement entry

$$
Q(u,v)=f(uv)-
 \bigl(f(uv_j)\bigr)_j H_s^{-1}
 \bigl(f(u_i v)\bigr)_i .
$$

The correction is zero when $s=0$. For fixed lengths of $u,v$ at most $N$ and any prescribed initial letters, consider the sum of $|Q(u,v)|^2$ over all compatible pairs. It is positive exactly when a pair with nonzero Schur complement exists. Expanding the square gives polynomially many terms in $s$: each involves a product of at most four coefficients or their conjugates.

A coefficient $f(w)$ is the expectation of the tensor product of its local matrix units on one copy of the marginal. Products of coefficients are expectations on independent copies. Conjugation replaces matrix units by their adjoints. In each term of the expansion, a free letter in $u$ or $v$ labels one position in each participating copy in which that letter occurs. Summing over the letter gives a single factor acting on those at most four positions. Distinct free letters occupy disjoint positions, so the sum over all letters is a product of these factors and the fixed-index operators. Each factor has polynomial size in $k$. Sites outside each coefficient's word carry identities. For a non-Hermitian product operator, its real and imaginary expectation are obtained from its Hermitian and skew-Hermitian parts. This describes all operators in the oracle queries without listing the candidate words.

Try the $(N+1)^2$ choices of lengths. If every sum is zero, the rank is $s$. Otherwise, in a positive length pair fix consecutive letters of $u$ and $v$ one at a time, retaining a positive sum at each step. The final chosen pair has nonzero Schur complement, so it enlarges the invertible submatrix. Repeat at most $D^2$ times, then query its single-letter shifts and boundary entries individually. The rest is the polynomial reconstruction on the compressed data already proved.

An explicitly supplied dense marginal can have exponentially many entries in $D$. The structured query result uses exact expectations as unit-cost data. It does not bound the copies or accuracy needed to estimate these expectations in a physical experiment.
