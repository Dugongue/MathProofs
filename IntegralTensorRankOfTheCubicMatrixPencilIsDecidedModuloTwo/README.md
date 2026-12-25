# The integral tensor rank of the cubic matrix pencil is decided modulo 2

Status: written proof, audited once; not peer-reviewed.

## Summary

Let $M$ be an integer $n\times n$ matrix whose characteristic polynomial $f$ is irreducible, and consider the $2\times n\times n$ tensor with slices $I$ and $M$, i.e. the pencil $sI+tM$. Over the rationals its tensor rank is $n+1$, realised by Lagrange interpolation. By the Latimer–MacDuffee correspondence the integral conjugacy classes of such $M$ are ideal classes of $\mathbb{Z}[\theta]$, and every optimal rational decomposition is an interpolation decomposition twisted by a field element, so one might expect the integral rank to depend on the ideal class. For $3\times3$ matrices it does not: the integral rank is $4$ if $f$ has a root modulo $2$ (under mild hypotheses) and $5$ if it does not, and it equals the rank of the reduction modulo $2$. The single obstruction is that $\mathbb{P}^1(\mathbb{F}_2)$ has only three points. Inverting the primes below $n$ removes all obstructions in every dimension.

## Results

| Result | Statement | Where |
|---|---|---|
| Theorem A | $n=3$: integral rank is $4$ or $5$; it is $5$ if $f$ has no root mod $2$; $4$ forces a root mod $2$; $4$ if $f$ has a root mod $2$, the index $[\mathcal O_K:\mathbb{Z}[\theta]]$ is odd and the ideal is invertible | [Proof](Proof.md), Sections 5 and 9 |
| Corollary A′ | Under those hypotheses ${\rm rank}_\mathbb{Z}={\rm rank}_{\mathbb{Z}_{(2)}}={\rm rank}_{\mathbb{F}_2}$; a local–global principle; independence of the ideal class | [Proof](Proof.md), Section 9 |
| Theorem B | Rational rank $n+1$; integral rank at most $2n-1$ for every integer matrix, $=3$ for $n=2$; at least $n+2$ when $M\bmod\ell$ is cyclic with fewer than $n-\ell$ roots (e.g. $n\ge5$, $\ell=2$) | [Proof](Proof.md), Sections 3–5 |
| Theorem C | Every rational decomposition of length $n+1$ is a twisted interpolation decomposition; integral rank $n+1$ iff some lattice in the class is stable under an interpolation decomposition | [Proof](Proof.md), Section 6 |
| Theorem D (extension) | If the ideal is invertible and every prime $<n$ is inverted, the rank is $n+1$; hence ${\rm rank}_{\mathbb{Z}_{(\ell)}}=n+1$ for all primes $\ell\ge n$ | [Proof](Proof.md), Section 8 |

## What is new and what is known

*Known.* The rank of a matrix pencil over a field (Grigoriev; J. Ja'Ja', *Optimal evaluation of pairs of bilinear forms*, SIAM J. Comput. 8 (1979) 443–462), which gives Theorem B(1). The counting argument of Proposition 4 ("not enough points of $\mathbb{P}^1(\mathbb{F}_q)$") is standard. Theorem C(a) is in the spirit of the classical characterisation of optimal bilinear algorithms for multiplication modulo a polynomial as interpolation algorithms (S. Winograd, *On multiplication of polynomials modulo a polynomial*, SIAM J. Comput. 9 (1980) 225–229); we did not find this exact statement and give a self-contained proof. The elimination bound $2n-1$ is elementary.

*To our knowledge new.* Theorem A(4), Corollary A′, the integral criterion Theorem C(b), and Theorem D (new in this write-up). Tensor rank over $\mathbb{Z}$ is hard in general (Y. Shitov, *How hard is the tensor rank?*, arXiv:1611.01559); here a natural arithmetic family has exactly computable integral rank governed by one local condition. The novelty claim rests on a literature search only; the literature on bilinear complexity over rings is large and partly old.

## Open questions

1. Is ${\rm rank}_\mathbb{Z}(T_M)=4$ for every $3\times3$ integer matrix with irreducible characteristic polynomial having a root modulo $2$, without the hypotheses on the index and on invertibility? (Theorem A(3) gives the converse unconditionally.)
2. For $n=4$, with $\Lambda$ invertible (so that $M\bmod\ell$ is cyclic for every $\ell$), Proposition 4 shows that ${\rm rank}_\mathbb{Z}(T_M)=5$ requires $f\bmod2$ to have both roots $0$ and $1$ and $f\bmod3$ to have a root. Are these conditions sufficient (say when $\mathbb{Z}[\theta]=\mathcal O_K$)?
3. Determine ${\rm rank}_\mathbb{Z}(T_M)$ for $n\ge5$; when $M\bmod2$ is cyclic it lies in $[n+2,2n-1]$.

## References

* M. F. Atiyah, I. G. Macdonald, *Introduction to Commutative Algebra*, Addison-Wesley, 1969.
* K. Conrad, *The conductor ideal of an order*, expository notes.
* J. Ja'Ja', *Optimal evaluation of pairs of bilinear forms*, SIAM J. Comput. 8 (1979) 443–462.
* C. G. Latimer, C. C. MacDuffee, *A correspondence between classes of ideals and classes of matrices*, Ann. of Math. 34 (1933) 313–316.
* J. Neukirch, *Algebraic Number Theory*, Springer, 1999: Ch. I, Prop. (8.3) and §12; Ch. VII, Thm. (13.2).
* Y. Shitov, *How hard is the tensor rank?*, arXiv:1611.01559.
* S. Winograd, *On multiplication of polynomials modulo a polynomial*, SIAM J. Comput. 9 (1980) 225–229.
