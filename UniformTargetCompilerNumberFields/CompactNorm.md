# A shorter polynomial for the norm comparison

Let \(N/\mathbb Q\) be a number field of degree \(\ell\) that is Galois over a subfield \(K\). Put \(n=2\ell\) and
\[
 C=\max(4n+1,2^{\ell+1}+1),\qquad
 h(z)=C\prod_{j=1}^{n}(z-j).
\]
Suppose \(\alpha\in\mathcal O_N\), \(I\) is a nonzero ideal of \(\mathcal O_K\), and \(k\in K\). If \(h(\alpha)\) divides \(I\mathcal O_N\) and \(\alpha\equiv k\pmod{I\mathcal O_N}\) locally at the primes of \(I\mathcal O_N\), then \(\alpha\in\mathcal O_K\).

Assume \(\alpha\notin K\). Choose \(\sigma\in\operatorname{Gal}(N/K)\) moving \(\alpha\). Since \(I\mathcal O_N\) and \(k\) are fixed under \(\sigma\), subtraction gives \(\sigma\alpha-\alpha\in I\mathcal O_N\). Thus \(h(\alpha)\) divides this nonzero algebraic integer. If \(M=\max_{\tau:N\hookrightarrow\mathbb C}|\tau\alpha|\), taking absolute norms gives
\[
 |\operatorname{N}_{N/\mathbb Q}(h(\alpha))|
 \le |\operatorname{N}_{N/\mathbb Q}(\sigma\alpha-\alpha)|
 \le (2M)^\ell .
\]

For each embedding \(\tau\), at most one integer \(j\) can have \(|\tau\alpha-j|<1/2\). Therefore at least \(n-\ell=\ell\) of the integers in the displayed product satisfy \(|\tau\alpha-j|\ge1/2\) for all \(\tau\). If \(M\ge2n\), at an embedding attaining \(M\) these same factors have absolute value at least \(M-n\ge M/2\). For each of \(\ell\) such integers, \(|\operatorname{N}(\alpha-j)|\ge M/2^\ell\). Every other factor has nonzero integral norm, because \(\alpha\notin K\) excludes \(\alpha=j\). Consequently
\[
 |\operatorname{N}(h(\alpha))|
 \ge C^\ell (M/2^\ell)^\ell
 > (2M)^\ell .
\]
If \(M<2n\), every factor again has absolute norm at least one, and \(C^\ell>(4n)^\ell>(2M)^\ell\). Both cases contradict the divisibility bound.

This polynomial can replace the longer one in the finite congruence formula for \(\mathcal O_K\). The formula includes each integer root \(1,\ldots,n\) as an exact equality branch. For example, degree \(6\) uses \(12\) factors and scalar \(129\). [Poonen, Lemma 3.2](https://arxiv.org/html/2510.19553v1#S3)

## The rational branch over an order

Suppose \(R\) is any order in a number field \(L\subseteq N\) and an infinite multiplication image \([T]E(L)\) lies in \(E(\mathbb Q)\). Ratios \(S\) of nonzero formal parameters from this image are rational. They weakly approximate the integers at any finite set of rational primes by taking simultaneous factorial multiples of a nontorsion point and using the differential of multiplication by an integer in the formal group. The ratio formula uses fractions of elements of \(R\). [Poonen, Theorem 4.2](https://arxiv.org/html/2510.19553v1#S4)

For \(\alpha\in R\), allow the exact equality branch \(h(\alpha)=0\). In the congruence branch choose \(a,b,c,d\in R\) with \(a/b,c/d\in S\). Impose Bézout equations for \((a,b)\), \((c,d)\), and \((a,d)\), and impose
\[
 a=h(\alpha)q,\qquad d\alpha-c=aw
\]
with \(q,w\in R\). If \(a/b=A/B\) in lowest rational terms, then \(a=Au,b=Bu\) for some \(u\in R\), by integer Bézout for \(A,B\). Bézout for \(a,b\) forces \(u\) to be a unit of \(R\). Likewise \(c=C'v,d=Dv\) for a unit \(v\) and coprime integers \(C',D\). Bézout for \(a,d\) forces \(\gcd(A,D)=1\), since no rational prime is a unit of an order. The equations then give \(h(\alpha)\mid A\) and \(D\alpha-C'\in AR\). In \(\mathcal O_N\), subtract all conjugates and cancel \(D\) modulo \(A\). The norm comparison for \(K=\mathbb Q\) forces \(\alpha\in\mathbb Q\cap R=\mathbb Z\).

Conversely, for an integer \(\alpha\) with \(h(\alpha)\ne0\), choose \(a/b\in S\) with positive valuation at every prime of \(h(\alpha)\) to at least the required multiplicity. Its reduced rational numerator \(a\) is divisible by \(h(\alpha)\). Choose \(c/d\in S\) approximating \(\alpha\) at the primes of \(a\) to at least their multiplicities. With reduced rational numerator and denominator, \(d\) is coprime to \(a\) and \(d\alpha-c\in a\mathbb Z\). These choices and the integer Bézout witnesses satisfy the formula in \(R\).