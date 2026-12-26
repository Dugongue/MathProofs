# A density bound for products of apolar kernels after quadrics

Let $h(s)=-s\log_2s-(1-s)\log_2(1-s)$ be binary entropy, extended continuously to $[0,1]$. Let $I$ be the inverse of $h$ on $[0,1/2]$, and put
$$
B_0=\min_{0\le z\le1/4}
\left[z+I\big(1-h(2z)+h(z)\big)\right].
$$
The value is approximately $0.30170$. The exact definition above suffices throughout.

**Theorem.** Fix $0\le B<B_0$. For all sufficiently large $m$, let $A$ be the quotient of a polynomial ring in $m+1$ variables by $m$ general quadrics over an infinite field of any characteristic. For any finite list of degrees
$$
e_j\ge\lceil(1-B)m\rceil
$$
and general forms $f_j$ of these degrees, all the maps $\bigoplus_j A_{T-e_j}\to A_T$ given by multiplication and summation have maximal rank. In particular,
$$
\operatorname{Hilb}_{A/(f_j)}(s)
=\left[\frac{(1-s^2)^m\prod_j(1-s^{e_j})}{(1-s)^{m+1}}\right]_+ ,
$$
where truncation starts at the first nonpositive coefficient. The threshold on $m$ depends only on $B$. Generality is understood separately for each list.

The argument strengthens the exponent in [Mixed degrees after a complete intersection of points](Shadow.md). We use its uniform position and normalized matching estimates, first deficient degree bound and incidence calculation. We replace its parameter count for successive kernels by a tangent space estimate involving several complementary degrees.

## When half of the divisors belong to a small family

Let $\mathcal F$ be a nonempty family of $k$-subsets of an $m$-element set. Suppose for each member at least half of its $j$-subsets lie in a fixed family $\mathcal D$ of $j$-subsets, $1\le j\le k$. Then
$$
\log_2|\mathcal F|
\le\log_2\binom mk-\frac{k}{j}
\left(\log_2\binom mj-\log_2|\mathcal D|-o(m)\right). \tag{1}
$$
The error inside the parentheses is uniform in the families and indices.

Take a uniform $X\in\mathcal F$ and a uniform $j$-subset $Y$ of $X$. Conditional on $X$, let $Z$ be the distance of $Y$ from $\mathcal D$ in the metric counting single-element exchanges. Expose an ordered sample without replacement giving $Y$. For each next draw, the conditional expected distances corresponding to any two available choices differ by at most one. Transposing those choices in the remaining sample couples the resulting sets by at most one exchange. The successive differences of the martingale of conditional expectations are therefore bounded in absolute value by one. By orthogonality the conditional variance is at most $j$. Since $Z=0$ with conditional probability at least $1/2$, this implies $\mathbb E[Z\mid X]\le\sqrt{2j}$. In particular $Z\le m^{3/4}$ with probability $1-O(m^{-1/4})$.

The ball of that radius around a fixed set has size at most $(1+m)^{2\lfloor m^{3/4}\rfloor+2}=2^{o(m)}$. Recording whether $Y$ lies in this neighborhood of $\mathcal D$, and allowing all $2^m$ possibilities on the exceptional event, bounds its entropy by
$$
\mathsf H(Y)\le\log_2|\mathcal D|+o(m).
$$
For completeness, order $X$ uniformly at random with $Y$ its first $j$ entries as a set. Let $s_\ell$ denote the entropy of the $\ell$th entry given the preceding entries. The deficits $\log_2(m-\ell+1)-s_\ell$ are nondecreasing. Indeed, after any prefix of length $\ell-1$, the next two entries have identical marginals supported on at most $m-\ell+1$ symbols and their joint law avoids the diagonal. The product of the marginals gives the diagonal mass at least $1/(m-\ell+1)$ by Cauchy–Schwarz. Relative entropy from that product is therefore at least $\log_2((m-\ell+1)/(m-\ell))$ by restricting the product to the off-diagonal and renormalizing. Averaging yields this lower bound for $s_\ell-s_{\ell+1}$ by conditional mutual information. Comparing average deficits through $j$ and through $k$ gives
$$
\log_2\binom mk-\log_2|\mathcal F|
\ge\frac{k}{j}\left(\log_2\binom mj-\mathsf H(Y)\right).
$$
This proves (1).

## Products in complementary degrees

Use $H(i)=\dim A_i=\sum_{\ell=0}^i\binom m\ell$. Work over the algebraic closure. Fix an active degree $e$ and target $e\le T\le m-2$, and write
$$
t=T-e,\qquad a=m-1-T.
$$
For $\lambda\in A_T^*\setminus\{0\}$ define
$$
K_i=\{g\in A_i: \lambda(gA_{T-i})=0\},
\qquad r_i=\operatorname{codim} K_i,\qquad r=r_t.
$$
Stratify by all the ranks $r_i$. By [the normalized shadow estimate](Shadow.md), $r_i=r_{T-i}\le rH(T-i)/H(e)\le2r$ for $i\le t$, since $B_0\le1/2$ by taking $z=0$. Our goal is the affine dimension bound
$$
\dim(\text{stratum})\le rH(T)/H(t). \tag{2}
$$
Full rank $r=H(t)$ is automatic. In particular we may suppose $t\ge1$.

Tangent vectors to the rank stratum annihilate
$$
W=\sum_{i=0}^t K_i K_{T-i}\subset A_T.
$$
Indeed, choose bases putting the pairing in degrees $i,T-i$ in a block with an identity of size $r_i$ and zeros elsewhere. Differentiating minors of size $r_i+1$ bordered around that identity forces every entry of the variation between the kernels to vanish. Consequently the dimension of the stratum is at most the largest codimension of such a sum of products. This uses only that local dimension is bounded by tangent dimension.

For an upper bound on codimension we can allow arbitrary pairs of subspaces in these degrees of codimensions at most $2r$, and check the monomial specialization
$$
A^0=k[x_1,\ldots,x_m,z]/(x_1^2,\ldots,x_m^2).
$$
Indeed for each tuple of dimensions the condition that some subspaces have sum of products of rank below a given integer is closed over the regular sequence locus, by proper projection from a product of relative Grassmannians. Only finitely many dimensions and degrees occur for each $m$. Thus the worst codimension in the monomial specialization bounds the generic one. No specialization of a tangent space is required.

In $A^0$ index the basis of degree $j$ by subsets of size at most $j$, using $z$ to fill degree. Take leading pivots in one common monomial order. For an output set $X$ of size $k$ put
$$
i=\min(t,\lfloor k/2\rfloor),\qquad j=k-i.
$$
If some $i$-subset $U$ of $X$ is a pivot in the chosen degree-$i$ subspace and $X\setminus U$ is a pivot in the complementary degree-$T-i$ subspace, then $X$ is a pivot of the product span. The two leading monomials multiply without a repeated $x$-variable, and killing nonsurviving lower terms cannot change that leading term. Thus every missed $X$ has at least half of its $i$-subsets missing as first pivots, or at least half of its $j$-subsets missing as second pivots by complementation in $X$. For either alternative the relevant family of missing pivots has size at most $2r$. All these conclusions use the same output order, so counting distinct covered sets bounds the dimension of the sum.

## Uniform asymptotics

Suppose (2) fails along a sequence $m\to\infty$. Pass to a subsequence with
$$
t/m\to u,\qquad a/m\to v,\qquad m^{-1}\log_2 r\to x,\qquad y=1-h(u).
$$
Here $u+v\le B<1/2$, $0\le x\le h(u)$ and $y>0$. The proposed bound (2) has exponent $x+y$ by Stirling's formula, with exponents meaning base-two logarithms divided by $m$.

We recall the first deficient degree argument. If $p$ is the least index with $r_p<H(p)$, then $1\le p\le t$ and $H(p-1)\le2r$. The uniform position of the $2^m$ points from [the complete intersection construction](Points.md) implies that any nonzero $g\in K_p$ vanishes on at most $H(p)-1$ of them. Since $H(T-p)\le2^m-H(p)$, multiplication by $g$ is injective in degree $T-p$. The projective choice of $g$ and the linear choice of $\lambda$ annihilating $gA_{T-p}$ bound the stratum dimension by
$$
H(p)-1+H(T)-H(T-p)=H(p)-1+H(a+p)-H(a).
$$
As $p\le t$, the upper exponent is at most $h(B)<1$. Hence failure of (2) forces $x<h(u)$ and $u>0$. Also $\limsup p/m\le I(x)$ by $H(p-1)\le2r$. We conclude
$$
x+y\le h(v+I(x))<1. \tag{3}
$$

By the tangent estimate and specialization there must be a family of missed sets of a fixed size $k$ in one of the two alternatives above with size exceeding $rH(T)/(2(m+1)H(t))$. Choose such a family for each $m$ and pass to a further subsequence so $k/m\to w$ and the alternative is fixed. Thus $h(w)\ge x+y>0$, in particular $0<w<1$. The subset sizes in (1), divided by $m$, tend to one of
$$
s=\min(u,w/2),\qquad s=w-\min(u,w/2).
$$
Both are positive, so the factor outside the parentheses in (1) stays bounded. With $|\mathcal D|\le2r$, the bound gives
$$
x+y\le h(w)-\frac{w}{s}(h(s)-x). \tag{4}
$$

If $w\ge2u$, both possible $s$ lie in $[u,1-u]$ and are strictly below $w$. Hence $h(s)\ge h(u)>x$, and the right side of (4) is strictly below $1-h(u)+x=x+y$. This includes the equality case $w=2u$.

Otherwise $s=w/2$. Put $b=I(x+y)$, so $w\ge b$. The function $h(w)-2h(w/2)$ decreases on $(0,1)$ by strict concavity. Thus (4) implies
$$
x+y\le h(b)-2h(b/2)+2x,\qquad I(x)\ge b/2.
$$
Set $c=I(x)$. We have $h(\min(2c,1/2))-h(c)\ge y$. If $c\le1/4$, continuity gives some $z\in[0,c]$ with $h(2z)-h(z)=y$. If $c>1/4$, then $1-h(1/4)\ge1-h(c)\ge y$ and there is such a $z$ in $[0,1/4]$. In both cases $h(z)\le x$. Since $I$ is convex and (3) gives $v\ge I(x+y)-I(x)$,
$$
v\ge I(h(z)+y)-I(h(z))=z.
$$
But $u=I(1-y)$, so $B\ge u+v\ge I(1-h(2z)+h(z))+z\ge B_0$. This contradiction proves (2) uniformly in the field, active degree and target. In particular the use of strict inequalities did not require a prescribed gap between $x$ and $h(u)$.

Finally, [the mixed incidence argument](Shadow.md) converts (2) to maximal rank. Briefly, a conical stratum of dimension $\gamma H(T)$ imposes at least $\gamma H(T-e_j)$ linear conditions on each form for its image to be annihilated by the specified functional. Projectivizing the functional subtracts one dimension. Thus for a general tuple the projective annihilator is empty if the sum of source dimensions is at least $H(T)$, and otherwise has dimension at most $H(T)-\sum_jH(T-e_j)-1$ since $\gamma\le1$. In degrees from $m-1$ onward maximal rank holds by [Proposition 3](Points.md). The open tests are finite as one form nonzero on all points fills every sufficiently large degree. With two or more forms, the two smallest degrees sum to at least $m+1$, so the first zero occurs before their pair term by $H(e_1-1)+H(e_2-1)\ge2^m$ after sorting. The stated truncation follows, also directly for zero or one extra form. This proves the theorem.