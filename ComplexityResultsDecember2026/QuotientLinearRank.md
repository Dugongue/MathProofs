# Linear multiplication in a finite-field quotient: exact root-free rank and a one-bit bound

**Status:** Informal proof, for review. No novelty claim. The unresolved one-bit cases are identified explicitly.

Let $F=\mathbb F_q$, let $f\in F[x]$ be monic of degree $n\ge1$, and put $A=F[x]/(f)$. Let $T_f:F^2\times A\to A$ send $((a,b),c)$ to $(a+bx)c$. Let $z$ be the number of **distinct** roots of $f$ in $F$ (so $0\le z\le\min(n,q)$); multiplicity does not increase $z$.

## Theorem

\[
n+\left\lceil\frac{n-z}{q}\right\rceil
\ \le\ \operatorname{rank}_F(T_f)\ \le\ 
n+\left\lceil\frac n q\right\rceil.
\]
The bounds differ by at most one. Consequently:

1. If $f$ has no $F$-rational root, then $\operatorname{rank}(T_f)=n+\lceil n/q\rceil$ exactly.
2. If $\lceil(n-z)/q\rceil=\lceil n/q\rceil$, the same exact formula holds, including many polynomials with roots.
3. If $f$ splits into distinct linear factors, then $\operatorname{rank}(T_f)=n$ exactly.
4. If $f=x^n$, the sharper exact formula $n+\lceil(n-1)/q\rceil$ follows from the separate direct construction for truncated multiplication.
5. If $q\ge n$, the complete classification is: rank $n$ exactly when $f$ splits into distinct linear factors, and rank $n+1$ otherwise.
6. More generally, if every $F$-rational root of $f$ is simple, then the **lower bound is attained exactly**: $\operatorname{rank}(T_f)=n+\lceil(n-z)/q\rceil$.
7. For arbitrary $q,n,f$, the threshold decision $\operatorname{rank}(T_f)=n$ is equivalent to $f$ splitting into $n$ distinct linear factors, and is therefore deterministic polynomial time.

The number $z$ can be computed in deterministic polynomial time in $n$ and $\log q$: compute $x^q\bmod f$ by repeated squaring, then $\deg\gcd(f,x^q-x)$; no degree-$q$ expansion is needed. Thus these rank classifications and the one-bit bound are algorithmic over an explicitly represented finite field.

## Lower bound

Flatten along the $n$ output coordinates. The slice space $H\subset F^2\otimes A^*$ has dimension $n$ and consists of the two-row matrices
\[
M_\lambda=(\lambda,\lambda\circ M_x),\qquad \lambda\in A^*,
\]
where $M_x(c)=xc$. The first row makes $\lambda\mapsto M_\lambda$ injective.

For a projective row direction $\ell\le F^2$, put $P_\ell=\ell\otimes A^*$. A nonzero $M_\lambda$ cannot have zero first row. It lies in a rank-one row-direction space precisely when $\lambda\circ M_x=\alpha\lambda$ for some $\alpha\in F$. Such a nonzero eigenfunctional exists exactly when $f(\alpha)=0$. Since $A$ is cyclic as an $F[x]$-module, each such eigenspace is one-dimensional: $\lambda(x^j)=\alpha^j\lambda(1)$ for $0\le j<n$, and consistency with $f(x)=0$ requires $f(\alpha)=0$. The remaining projective direction, with first row zero, intersects $H$ trivially. Therefore
\[
\sum_{\ell\in\mathbf P^1(F)}\dim(H\cap P_\ell)=z.
\]

For any rank-$r$ decomposition, let $S$ be the span of its rank-one matrix factors. Then $H\subseteq S$, $h=\dim S\le r$, and $S=\sum_\ell (S\cap P_\ell)$. The Grassmann dimension inequality gives $\dim(S\cap P_\ell)\le h-n+\dim(H\cap P_\ell)$. Summing over the $q+1$ directions yields
\[
h\le(q+1)(h-n)+z,
\qquad h\ge n+\left\lceil\frac{n-z}{q}\right\rceil.
\]

## Upper bound and split case

Before reduction modulo $f$, compute the full product $(a+bx)C(x)$ for the unique representative $C$ with degree $<n$. Split $C$ into $q$-coefficient blocks and a final block of length $1\le t\le q$. A full block needs $q+1$ bilinear products by degree-$q$ projective interpolation over $\mathbf P^1(F)$; the final block needs $t+1$. This totals $n+\lceil n/q\rceil$. Reducing the recovered polynomial modulo $f$ is linear postprocessing, so the same upper bound holds for $T_f$. The projective interpolation is valid because a nonzero homogeneous binary form of degree $q$ cannot vanish on all $q+1$ rational projective points.

If $f$ splits into distinct linear factors, the Chinese remainder isomorphism $A\cong F^n$ turns $T_f$ into $n$ coordinatewise scalar products: evaluate $a+bx$ and $c$ at the $n$ roots, multiply coordinatewise, then interpolate. This costs $n$ and meets the flattening lower bound.

## Counting all optimal algorithms in the split-squarefree case

If $f$ has $n$ distinct rational roots, then $H$ itself is spanned by exactly its $n$ rank-one projective lines, one for each root. Every rank-$n$ decomposition has factor span $H$, so its rank-one matrix factors must use each line once. Consequently the number of ordered minimal decompositions into nonzero vector triples $(u_i,v_i,w_i)$, with equality as tensors and with no rescaling quotient, is exactly
\[
n!\,(q-1)^{2n}.
\]
The factorial orders the $n$ root lines. For each line, one may rescale the first two nonzero factors independently in $(q-1)^2$ ways; the output factor is then forced. This count is computable in deterministic polynomial time as a binary integer of $O(n\log n+n\log q)$ bits.
## Simple rational roots: matching the lower bound

Suppose every rational root has multiplicity one. Write $f=g h$, where $g=\prod_{f(\alpha)=0}(x-\alpha)$ has degree $z$ and $h$ has no rational root. Then $\gcd(g,h)=1$, and the Chinese remainder isomorphism is $A\cong F^z\times F[x]/(h)$. The first $z$ scalar coordinates cost one bilinear product each. If $m=\deg h=n-z>0$, the root-free theorem above gives a decomposition of the remaining linear-multiplication map with $m+\lceil m/q\rceil$ products. Thus $T_f$ uses at most $z+m+\lceil m/q\rceil=n+\lceil(n-z)/q\rceil$ products, meeting the lower bound. If $h=1$, only the $z=n$ scalar coordinates remain and the same formula holds.
## Unbounded rank drop after extending the field

For each $n>1$, choose an irreducible monic $f\in F_q[x]$ of degree $n$. It has no $F_q$-rational root, so the exact base-field rank is $n+\lceil n/q\rceil$. Finite fields are perfect; over the algebraic closure $\overline F_q$, the polynomial $f$ splits into $n$ distinct linear factors. The split-squarefree construction and flattening lower bound therefore give rank $n$ over $\overline F_q$. Thus this $2\times n\times n$ cyclic-pencil family has additive rank drop exactly $\lceil n/q\rceil$ under scalar extension, unbounded as $n\to\infty$ for fixed $q$. The claim is about ordinary tensor rank, not border rank or asymptotic rank; no originality claim is made.
## Boundary of the result

The only unresolved inputs under this argument are those for which $\lceil(n-z)/q\rceil=\lceil n/q\rceil-1$, at least one rational root is repeated, and no separate construction applies. Their rank is one of two consecutive integers. Closing them requires either a decomposition that saves one product from the full polynomial algorithm, or a stronger lower bound sensitive to the position of the root eigenspaces in the multiplication-by-$x$ pencil. The row-direction count alone cannot decide that bit.

Classical finite-field polynomial-multiplication rank context: Kaminski and Bshouty, *Polynomial multiplication over finite fields*, FOCS 1987, DOI [10.1109/SFCS.1987.41](https://doi.org/10.1109/SFCS.1987.41). The large-field classification is also a direct special case of the finite-field matrix-pencil formula cited in Christandl, Jensen, and Zuiddam, *Tensor rank is not multiplicative under the tensor product*, Linear Algebra Appl. 543 (2018), Remark 29 ([paper](https://ir.cwi.nl/pub/27285/1-s2.0-S0024379517306900-main.pdf#page=13)); that remark attributes the formula to Bürgisser, Clausen, and Shokrollahi, *Algebraic Complexity Theory*, §19.5. The present special-family proofs are self-contained and have not been formalized in Lean.
