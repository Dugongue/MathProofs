# Order-dependent analytic and geometric ranks

For an order-\(d\) tensor \(T\) over \(\mathbb F_q\), use \(\operatorname{AR}(T)=-\log_q\Pr[T(x_1,\ldots,x_{d-1},-)=0]\) for analytic rank. Use the algebraic codimension of the zero-contraction locus for geometric rank \(\operatorname{GR}(T)\). Chen–Zhao §7.3 asks whether there is an absolute two-sided comparison, including the convention of rounding analytic rank up. The answer under these conventions is negative. Over \(\mathbb F_2\) there are nonzero order-\(d\) tensors with \(\lceil\operatorname{AR}\rceil=1\) and \(\operatorname{GR}=2^{d-2}\). Even multiplying the analytic rank by an arbitrary scalar depending on \(d,q\) before rounding cannot give an absolute two-sided comparison. [Chen–Zhao, §7.3](https://arxiv.org/html/2607.21015v1#S7.SS3)

## The diagonal calculation

For \(n\ge1\), let \(I_{d,n}=\sum_{a=1}^n\prod_{i=1}^d x_{ia}\). The contraction is zero exactly when \(\prod_{i<d}x_{ia}=0\) for every \(a\). These are independent events in the finite-field probability calculation. Geometrically, for each coordinate \(a\) at least one of the \(d-1\) variables must be zero. The choices yield a finite union of coordinate subspaces, each of codimension \(n\). Therefore
\[
\operatorname{GR}(I_{d,n})=n,\qquad
\operatorname{AR}(I_{d,n})=-n\log_q(1-(1-1/q)^{d-1}).
\]
For \(q=2\), put \(n=2^{d-2}\) for \(d\ge2\). The union bound gives bias at least \(1-n2^{1-d}=1/2\). The bias is less than one, so the rounded rank is one. The same mechanism works along growing fields. For \(q=d\) a prime power, \((1-1/q)^{d-1}\le1/2\) by Bernoulli's inequality applied to its reciprocal. With \(n=\lfloor\log_2 q\rfloor\) the bias is at least \(2^{-n}\ge q^{-1}\). This gives rounded analytic rank one and unbounded geometric rank along \(q=d\).

These diagonal tensors also have partition rank \(n\). The coordinate expansion gives the upper bound. For any partition decomposition with \(r\) terms, take from each term the factor on the side omitting the last slot. The \(r\) homogeneous equations given by those factors cut out a subset of the zero-contraction locus and have common zero locus of codimension at most \(r\). Thus geometric rank is a lower bound for partition rank and gives \(n\) here. In particular the rounded finite-field separation \(A(d)\) of Lampert–Moshkovitz satisfies \(A(d)\ge2^{d-2}\). This answers the \(A(d)=\omega(\log d)\) clause of their Problem 2, even over the single field \(\mathbb F_2\). The geometric clause already follows from the later \(d-o(d)\) determinant partition rank bound of Chen–Zhao together with geometric rank two. [Lampert–Moshkovitz, Problem 2](https://drops.dagstuhl.de/storage/00lipics/lipics-vol362-itcs2026/html/LIPIcs.ITCS.2026.90/LIPIcs.ITCS.2026.90.html) · [Chen–Zhao, §5](https://arxiv.org/html/2607.21015v1#S5)

## Multiplicative normalizations

Suppose constants \(c,C>0\) and scalars \(a_{d,q}>0\) gave
\[
c\lceil a_{d,q}\operatorname{AR}(T)\rceil\le \operatorname{GR}(T)
\le C\lceil a_{d,q}\operatorname{AR}(T)\rceil
\]
for all \(T,d,q\). Fix \(q=2\) and write \(b_d=-\log_2(1-2^{1-d})\). Apply the right inequality to \(I_{d,n}\), divide by \(n\), and let \(n\) grow to get \(1\le C a_{d,2} b_d\).

The order-\(d\) determinant has geometric rank two, since its zero-contraction locus is the rank-at-most-\(d-2\) locus of \(d\times(d-1)\) matrices. Its probability of zero contraction over \(\mathbb F_2\) is \(1-\prod_{j=2}^d(1-2^{-j})\). The probability is at most \(\sum_{j=2}^d2^{-j}<1/2\), so its analytic rank exceeds one. The left inequality applied to this determinant gives \(a_{d,2}\le2/c\), inconsistent with \(1\le C a_{d,2}b_d\) as \(b_d\to0\). The argument with unrounded analytic rank is the same.

The single-coordinate analytic rank formula and the determinant calculation have appeared before. The diagonal amplification addresses rounding, and the two families together rule out an order- and field-dependent multiplicative normalization. Results with constants depending on tensor order have a different scope. [Lampert–Moshkovitz](https://doi.org/10.4230/LIPIcs.ITCS.2026.90) · [Chen–Ye](https://arxiv.org/abs/2611.30721)
