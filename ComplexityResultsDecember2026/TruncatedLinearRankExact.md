# Exact tensor rank of truncated multiplication by a linear polynomial

**Status:** Informal proof, for review. No claim of novelty. This treats a quotient-algebra tensor distinct from the full-product tensor.

Let $F=\mathbb F_q$, and let $T_n$ be the bilinear map
\[
F^2\times F^n\longrightarrow F^n,
\qquad (a,b),(c_0,\ldots,c_{n-1})\longmapsto [x^{<n}]\bigl((a+bx)\sum_{i=0}^{n-1}c_ix^i\bigr).
\]
Here $[x^{<n}]$ means reduction modulo $x^n$. A multiplication in a bilinear algorithm is one product of an $F$-linear form in $(a,b)$ and an $F$-linear form in the $c_i$.

## Theorem

For every prime power $q$ and every $n\ge1$,
\[
\operatorname{rank}_F(T_n)=n+\left\lceil\frac{n-1}{q}\right\rceil.
\]
Thus this family has an exact deterministic polynomial-time rank formula in the binary encodings of $q$ and $n$. For example, the ranks over $\mathbb F_2$ at $n=2,3,4,5,6$ are $3,4,6,7,9$.

## Lower bound

Flatten along the $n$ output coordinates. The resulting $n$-dimensional matrix slice space $H\subset F^2\otimes F^n$ has basis
\[
H_k= e_0\otimes e_k+\mathbf1_{k\ge1}e_1\otimes e_{k-1},\qquad 0\le k<n.
\]
For each projective line $\ell\le F^2$ let $P_\ell=\ell\otimes F^n$. The only nonzero rank-one matrices in $H$ lie on the line $F H_0$, with row direction $F e_0$. Indeed, a matrix $\sum_k d_k H_k$ has first row $(d_0,\ldots,d_{n-1})$ and second row $(d_1,\ldots,d_{n-1},0)$. If the second row vanishes, only $d_0$ can remain. If it is a nonzero scalar multiple $\alpha$ of the first, the last coordinate forces $d_{n-1}=0$, and backward induction through $d_{i+1}=\alpha d_i$ forces all $d_i=0$. A matrix with first row zero is also zero. Hence
\[
\dim(H\cap P_\ell)=\begin{cases}1&\ell=F e_0,\\0&\ell\ne F e_0.\end{cases}
\]
Suppose $T_n$ has a rank-$r$ decomposition, and let $S$ be the span of its $r$ rank-one matrix factors. Then $H\subseteq S$, $\dim S=h\le r$, and $S=\sum_{\ell\in\mathbf P^1(F)}(S\cap P_\ell)$. Since $\dim(S\cap P_\ell)\le h-n+\dim(H\cap P_\ell)$, summing over the $q+1$ directions gives
\[
h\le(q+1)(h-n)+1,
\qquad h\ge n+\left\lceil\frac{n-1}{q}\right\rceil.
\]
This also handles $n=1$.

## Matching algorithm

Write $n=kq+t$ with $1\le t\le q$ (so $k=\lfloor(n-1)/q\rfloor$) and split
\[
C(x)=\sum_{j=0}^{k-1}x^{jq}C_j(x)+x^{kq}C_*(x),
\qquad \deg C_j<q,\quad\deg C_*<t.
\]
A full $q$-coefficient block product $(a+bx)C_j(x)$ has degree at most $q$ and can be recovered from its $q+1$ values on $\mathbf P^1(F)$, costing $q+1$ bilinear products. Explicitly, homogenize to degree $q$, evaluate at all finite points and infinity, multiply the two evaluated linear forms, then interpolate. Evaluation is injective because a nonzero homogeneous degree-$q$ binary form cannot vanish at all $q+1$ rational projective points: its dehomogenization has at most $q$ roots unless it is the zero polynomial, and infinity detects the leading coefficient.

If $t\ge2$, the final block product has degree at most $t$, and the same construction (using any $t+1\le q+1$ projective points) costs $t+1$. The unneeded last coefficient may be discarded. Total cost is $k(q+1)+(t+1)=n+k+1=n+\lceil(n-1)/q\rceil$. If $t=1$, only $a c_{kq}$ contributes below degree $n$, costing one product. Total cost is $k(q+1)+1=n+k=n+\lceil(n-1)/q\rceil$. Combining with the lower bound proves the theorem.

## Verification scope and prior work

The proof is algebraic and has not been formalized in Lean. The algorithm and rank formula are for a linear first factor and reduction modulo $x^n$; they make no claim about unrestricted polynomial multiplication or arbitrary quotient algebras. Classical finite-field polynomial-multiplication rank studies include Kaminski and Bshouty, *Polynomial multiplication over finite fields*, FOCS 1987, DOI [10.1109/SFCS.1987.41](https://doi.org/10.1109/SFCS.1987.41). That citation supplies prior-work context, not a dependency of this proof.
