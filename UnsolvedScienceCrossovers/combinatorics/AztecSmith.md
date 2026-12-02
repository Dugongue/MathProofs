# Smith forms of weighted and rank-one perturbed Aztec operators

## Weighted operators

For each $n\ge1$ and $H=\left(\begin{smallmatrix}a&b\\c&d\end{smallmatrix}\right)\in M_2(\mathbb Z)$, let $K_n(H)$ map the array $v_{r,s}$ indexed by $0\le r<n,\ 0\le s\le n$ to the array indexed by $0\le r\le n,\ 0\le s<n$ by
$$
(K_n(H)v)_{r,s}=a v_{r,s}+b v_{r,s+1}+c v_{r-1,s}+d v_{r-1,s+1},
$$
taking both out-of-range rows to be zero. If $H=0$, then $K_n(H)=0$. Otherwise let $g=\gcd(a,b,c,d)>0$ and $q=|\det H|/g^2$. The Smith invariant factors in divisibility order are $n^2$ copies of $g$ followed by $gq,gq^2,\ldots,gq^n$. In the singular case the last $n$ factors are zero.

**Proof.** For free rank-two integral modules $X,Y$, view the domain and range as $\operatorname{Sym}^{n-1}X\otimes(\operatorname{Sym}^{n}Y)^*$ and $\operatorname{Sym}^{n}X\otimes(\operatorname{Sym}^{n-1}Y)^*$, using monomials in $X$ and duals to monomials in $Y$. The action of $x\otimes y$ is multiplication by $x$ on the first factor and precomposition with multiplication by $y$ on the second. The matrix of the action of the tensor with coefficient matrix $H$ is $K_n(H)$. Changes of basis in $X,Y$ give unimodular changes on all the displayed factors. Reducing $H$ to its own Smith form and swapping the inner basis labels reduces the calculation to $g$ times the map $v\mapsto (xv_{k+1}+qyv_k)_k$ on degree-$n-1$ polynomials $v_k(x,y)$.

Index a coefficient by $(k,j)$, with $j$ the $y$-exponent. It contributes to range positions $(k-1,j)$ with weight $1$ and $(k,j+1)$ with weight $q$ when the positions are in range. A whole input diagonal $j-k=b_0$ lands on the output diagonal $j-k=b_0+1$. For $b_0<0$ the block is triangular with diagonal $1$. For $b_0\ge0$ the block has size $\ell=n-b_0$, diagonal $q$, and superdiagonal $1$. Its first $\ell-1$ rows and last $\ell-1$ columns give a determinant-one minor, while the full determinant is $q^\ell$. So its Smith form is $\ell-1$ units followed by $q^\ell$. There is one such block of each length from $1$ to $n$. Scaling the resulting diagonal by $g$ proves the claim, including the case of zero pivots. $\square$

### Determinantal ideals over arbitrary base rings

The symmetric-power reduction also gives a ring version. If the entries of $H$ generate the unit ideal in a commutative ring $R$, then the ideal of $k$-minors of $K_n(H)$ is $R$ for $k\le n^2$ and $(\det H)^{r(r+1)/2}R$ for $k=n^2+r$. Indeed, at each maximal ideal one of the four entries of $H$ becomes a unit, so local row and column elimination reduces $H$ to $\operatorname{diag}(1,\det H)$ up to units. The diagonal blocks used in the proof then give the asserted ideals locally. Equality of ideals can be checked at every maximal localization. This computes the scheme-theoretic determinantal ideals on the entire locus where the coefficient matrix has a unit entry locally.

## An all-ones perturbation

Let $n\ge2$ be even. Write $K=K_n\left(\begin{smallmatrix}-1&1\\1&1\end{smallmatrix}\right)$ for the rotated Aztec Kasteleyn matrix of ARXM-30060, and let $J$ be the all-ones matrix of the same shape. For each odd integer $t$, the Smith form of $K+tJ$ is
$$
\underbrace{1,\ldots,1}_{n^2+1},\quad 2^2,2^3,\ldots,2^{n-1},\quad
2^n\left|2+t\big((n+1)^2-2^n\big)\right|.
$$
The middle list is empty for $n=2$. The last multiplier in absolute value is odd and nonzero.

**Proof.** Write the original outer basis as $(a,b)$ and replace it by $(x,y)=(a+b,b)$. Replace the original inner basis $(e_0,e_1)$ by $(e_0,e_1-e_0)$ in the symmetric powers. The difference now contracts by the second basis vector, and the sum contracts by that vector plus $2e_0$. The resulting map is $xv_{k+1}+2yv_k$. Reduce the diagonal blocks as above to obtain a diagonal $D$ with $N=n^2$ units and pivots $2^\ell$ for $1\le\ell\le n$. In these integral row and column bases the perturbation is $t\alpha\beta^\mathsf{T}$.

The all-ones range vector has new inner coordinate zero for $k>0$, since contraction against a monomial containing $e_1-e_0$ vanishes. For $k=0$ its polynomial is
$$h_n(x,y)=\sum_{r=0}^n(x-y)^{n-r}y^r.$$
The all-ones functional on the original domain has coefficient $\sum_{s=k}^n\binom sk=\binom{n+1}{k+1}$ at inner coordinate $k$. On the outer factor it evaluates at $a=b=1$, hence $x=2,y=1$. Its coefficient at $(k,j)$ is $2^{n-1-j}\binom{n+1}{k+1}$.

In the $\ell$-square block with diagonal $2$ and superdiagonal $1$, eliminate the first $\ell-1$ rows at the unit superdiagonal. This can be done with surviving domain column $(1,-2,\ldots,(-2)^{\ell-1})^\mathsf{T}$, which kills the pivot rows, and surviving row functional $((-2)^{\ell-1},\ldots,-2,1)$, which kills the pivot columns. Their corner pairing is $\pm 2^\ell$. The row and column replacements are unimodular because the surviving row and column have unit coefficients in the rows and columns outside the chosen pivot block. The all-ones output is supported at the first row of this block, so $2^{\ell-1}$ divides $\alpha_\ell$. Along the surviving domain column the exponent is $j=n-\ell+k$, so its $k$th term in the evaluation of $\beta_\ell$ contains a factor $(-2)^k2^{\ell-1-k}$. Thus $2^{\ell-1}$ also divides $\beta_\ell$. When $\ell=1$, both are odd: $\alpha_1=\pm h_n(0,1)=\pm1$ and $\beta_1=\pm(n+1)$.

For $1\le r\le n$ set $S_r=r(r+1)/2$. Expand any $(N+r)$-minor of $D+t\alpha\beta^\mathsf{T}$ along its columns. Contributions from two perturbation columns vanish. For a surviving term, every row except possibly the perturbation row uses its original diagonal factor. The row set has total diagonal valuation at least $S_r$. Losing a factor $2^\ell$ loses at most one power of two because $2^{\ell-1}$ divides $\alpha_\ell$, and every $\beta$ coordinate is integral. Thus each such minor is divisible by $2^{S_r-1}$. The principal minor on the unit positions and $1,\ldots,r$ attains this bound. Its term for the first nonunit position has exact valuation $S_r-1$ because $t\alpha_1\beta_1$ is odd. All other terms are divisible by $2^{S_r}$, using $2(\ell-1)\ge\ell$ at each $\ell\ge2$. This proves that the first $N+1$ invariant factors are odd and the remaining valuations are exactly $2,3,\ldots,n$.

The rectangular determinant transfer used in our weighted Gram determinant proof gives, with one row and one column,
$$\det(K+tJ)=\det K\,(1+t\,\mathbf1^\mathsf{T}K^{-1}\mathbf1).$$
The certified upstream inverse sum for Propp's Problem 12 is $\mathbf1^\mathsf{T}K^{-1}\mathbf1=((n+1)^2-2^n)/2$, and the weighted Smith theorem gives $|\det K|=2^{S_n}$. At each odd prime the reduction of $K$ is invertible, and a rank-one change leaves rank at least $N+n-1$. Hence each odd prime can divide only the last invariant factor. This proves the formula. $\square$

## Verification and attribution

These are complete written proofs. The Smith calculation specializes to Kuperberg's known unweighted form. The weighted result allows arbitrary integral $H$, including singular matrices. The rank-one result uses the upstream all-orders Lean inverse sum and the rectangular determinant transfer used in the local spectral audit. The search found the unweighted form and known results on weighted tiling counts and inverse kernels. Priority for the two extensions is unverified.

- [Upstream Propp solution and Lean source](https://github.com/Okidoki9903/unsolved-science/tree/3924a870f2e90afc335a10e943d37cfaca94fcdc/submissions/solutions/ARXM-30060)
- [Propp's original problem](https://arxiv.org/abs/math/9801060v3)
- [Kuperberg, Kasteleyn cokernels, §5.3](https://arxiv.org/abs/math/0108150)
- [Local weighted spectral determinant transfer](https://github.com/Dugongue/MathProofs/blob/44110b0e0bc95ec2ce866497f604f62d771d1d14/DesignolleExtensions/SpectralHeredity.md)
- [Local Lean determinant identity](https://github.com/Dugongue/MathProofs/blob/44110b0e0bc95ec2ce866497f604f62d771d1d14/PortfolioTopTenAudit/SpectralDeterminantChecks.lean)
