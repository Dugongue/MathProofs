# Simultaneous growth of the degree and the number of variables

The constants in the [multilinear argument](TensorInterval.md) can be controlled uniformly. Work in characteristic zero. For every $d\ge2$ and $n,r\ge1$ put
$$
 R=\left(\frac{n^d}{\max(n,r)}\right)^{1/(d-1)},\qquad
 T=\left\lfloor\frac{c R}{d^3\log(2d)}\right\rfloor .
$$
For an absolute constant $c>0$, every sublist of $r$ general homogeneous forms of arbitrary prescribed degrees at least $d$ in $n$ variables has zero positive Koszul homology through total degree $T$. Thus the predicted Fröberg series holds in this range, including when $d$ varies with $n$. The factor depending on $d$ is a sufficient loss. In particular, when $r/n$ is at most exponential in $d$, the interval has length at least a constant times $n/(d^3\log(2d))$ up to rounding, with the constant allowed to depend on the exponential rate.

## Equal degrees

Use $r'=\max(n,r)$ forms of degree $d$ and discard unused forms. Write $\eta$ for the constant in the definition of $T$ for this equal-degree argument. We may assume $T\ge d$ since otherwise exactness is automatic. As $R\le n$ we have
$$
 n\ge d^4\log(2d)/\eta,\qquad m=\lfloor n/d\rfloor\ge n/(2d),\qquad r'\le n^d.
$$
Use $d$ blocks of size $m$ and the Gaussian tensor of the linked proof. For a polynomial multidegree $(l_i)$ of total at most $T$ and a proper subset $S$ of uncontracted blocks, put $k=|S|$, $j=d-k$, and
$$
 A_S=\prod_{i\in S}(m+l_i),\qquad B_S=\prod_{i\in S}(1+l_i).
$$

We recall the centered estimate in notation suited to tracking constants. With $p$ a positive integer, the $2p$-moment of the norm of the centered Gram term for $S$, raised to $1/(2p)$, is at most
$$
 K \left(r'\binom{n+T}{T}\right)^{1/(2p)}
 \frac{A_S}{m^k}
 \left(\sqrt{v_S}+v_S\right),\qquad
 v_S=\frac{\lceil r'B_S/A_S\rceil+p}{m^j}.
$$
Here $K$ is absolute. Indeed the comparison is with a centered sample covariance having $m^j$ samples and $\lceil r'B_S/A_S\rceil$ columns. Its scalar norm moment bound uses a sphere net independent of the block count. The dimension factor bounds the size of the original trace.

Choose
$$
 p=\left\lceil 10\big( d\log(2n)+T\log(\mathrm e(n+T)/T)\big)\right\rceil .
$$
The dimension factor is bounded by $2$, and the estimate with an extra factor of two holds simultaneously with positive probability by Markov and a union bound over at most $2^d(T+1)^d$ choices. We have $A_S/m^k\le\exp(T/m)\le2$ for sufficiently small $\eta$. Also
$$
 p\le K_1\eta\log(2/\eta)n/d^3
$$
with absolute $K_1$. For the first term use decreasing $\log(2n)/n$ above $n=d^4\log(2d)/\eta$ and substitute that endpoint. For the second use the increasing function $s\log(\mathrm e(n+s)/s)$ at $s=\eta n/(d^3\log(2d))$.

It suffices to make $\sum_S\sqrt{v_S}$ arbitrarily small, uniformly in the multidegree. Indeed the sum of the $v_S$ is at most the square of this sum. The mean commutator is scalar with coefficient
$$
 \prod_i(1+l_i/m)-\prod_i(l_i/m)\ge1,
$$
so the triangle inequality then gives strict positivity.

The rounding and moment terms in the sum of square roots contribute at most
$$
 \sqrt{p+1}\left((1+1/\sqrt m)^d-1\right)
 \le 2d\sqrt{(p+1)/m}
 \le K_2\sqrt{\eta\log(2/\eta)}
$$
since $d/\sqrt m$ is uniformly small. The other contribution is at most
$$
 2^d\sqrt{\frac{r'(2T)^{d-1}}{m^d}}
 \le 2^d(2d)^{d/2}
 \left(\frac{2\eta}{d^3\log(2d)}\right)^{(d-1)/2}.
$$
Here $B_S\le(2T)^{d-1}$ and $A_S\ge m^k$. The right side tends uniformly to zero with $\eta$, since for $0<\eta\le1$ it is bounded by $\sqrt\eta$ times a sequence tending to zero as $d\to\infty$. This proves the required simultaneous bounds and the equal-degree claim by the commutator argument.

## Arbitrary degrees

Take $c=\eta/4$ in the statement and use its $T$. In $v=n-a$ variables with $0\le a\le\lfloor T/d\rfloor$, the corresponding $R$ for at most $r$ forms is at least $(v/n)^{d/(d-1)}R\ge R/4$ as $v\ge n/2$. Apply the [individual degree raising lemma](Scaled.md) by descending induction on $a$ for horizons $T-ad$. The last horizon is less than $d$. At each earlier step start from equal degrees $d$, covered by the previous estimate in dimension $v$, then raise degrees one by one. Restricting to a hyperplane requires exactness only through $T-(a+1)d$ or less, already available. This proves the mixed claim.

## A further choice of the base degree

In fact one may use any integer $2\le b\le d$ and obtain the interval through
$$
 \left\lfloor
 \frac{c' nd}{b^4\log(2b)}
 \left(\frac n{\max(n,r)}\right)^{1/(b-1)}
 \right\rfloor
$$
with another absolute constant $c'>0$. Indeed rescale the equal-degree result for $b$ by $q=\lfloor d/b\rfloor\ge d/(2b)$, substituting $q$th powers of the variables. The polynomial ring is free over their subring on monomials with exponents less than $q$, so exactness through $U$ becomes exactness below $q(U+1)$. Start the individual raising induction at degree $bq\ge d/2$ and decrease the horizon by $bq$ at each restriction. With $c'\le\eta/8$ all dimensions in this induction are at least $n/2$, with at least one fourth of the original equal-degree scale, as required.

In particular, if $d\ge 2+\lceil\log(\max(1,r/n))\rceil$, use that last integer as $b$. The exponential factor is at least $1/\mathrm e$, so the loss from $nd$ depends only on the ratio of the generator count to the number of variables, growing at most as the fourth power of its logarithm times an iterated logarithm for large ratios.

