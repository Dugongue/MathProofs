# Constructing the exponential sign table

We need all signs attained by a finite family of integer polynomials in $(t,Y)$ on $Y=\exp(A(t)/B(t))$. The only transcendence result used is [Lindemann's theorem](https://encyclopediaofmath.org/wiki/Lindemann_theorem): the exponential of a nonzero algebraic number is transcendental.

## Compactification

Substitute $t=(2u-1)/(u(1-u))$ for $0<u<1$. This is $u/(1-u)-(1-u)/u$, increasing onto the whole real line. Multiply each polynomial by the required power of the positive denominator and clear the exponent's numerator and denominator together to degree $\max(\deg A,\deg B)$. The resulting exponent $a(u)/b(u)$ has coprime polynomials. Indeed they have no common root away from the two ends by coprimality, and a polynomial of maximum degree gives a nonzero value at each end.

Write $P$ for a transformed polynomial in $(u,Y)$. The graph derivative multiplied by $b^2$ is
$$DP=b^2P_u+(a'b-ab')YP_Y.$$
A nonzero polynomial cannot vanish identically on a regular interval. On such an interval one can choose a rational $u$ with $a(u)\ne0$ where the polynomial in $Y$ is nonzero, and then apply Lindemann's theorem.

## Ordinary points

The exceptional coordinates are roots of $H$, the square-free part of $u(1-u)ab$. Off them the factor $Y$ never vanishes. Two coprime bivariate polynomials cannot both vanish there on the graph. Indeed Bezout over $\mathbb Q(u)[Y]$ and clearing denominators force the common coordinate $u$ to be algebraic. If both specialized polynomials vanish identically in $Y$, its minimal polynomial divides both, impossible. Otherwise $Y$ is algebraic, contradicting Lindemann's theorem since $a/b$ is nonzero algebraic.

To remove multiplicities, divide each nonzero $P$ by $\gcd(P,DP)$. Here is why this loses no ordinary zeros. For an irreducible factor $f$ of positive $Y$-degree, if $f$ divides $Df$ the quotient lies in $\mathbb Q[u]$ by degree. If two coefficients $f_i,f_j$ of distinct powers of $Y$ are nonzero, their ratio $w=f_i/f_j$ satisfies
$$w'/w=(j-i)(a/b)'.$$
The logarithmic derivative of a rational function has at most simple finite poles and tends to zero at infinity. The derivative of a nonconstant rational function has a higher-order pole somewhere or is a nonzero polynomial. Thus this identity is impossible. A single-term irreducible of positive $Y$-degree is proportional to $Y$. For an irreducible in $u$ alone, divisibility of $b^2 f'$ by $f$ forces $f$ to divide $b$. These invariant factors can vanish only outside ordinary graph points.

For every other irreducible factor of multiplicity $m$, the product rule gives multiplicity exactly $m-1$ in $DP$. Consequently the quotient is square-free and coprime to its own graph derivative. Split all quotients further by pairwise gcds, retaining for each resulting factor the set of original indices containing it. The code computes gcds by taking coefficient content in $\mathbb Q[u]$, then primitive pseudo-remainders in $Y$. Multiplication by a nonzero leading coefficient and removal of content preserve the gcd over $\mathbb Q(u)$ up to units. The primitive part together with the gcd of contents gives the polynomial gcd by Gauss's lemma.

At an ordinary graph point at most one resulting factor can vanish, and its derivative there is nonzero. On an interval certified free of all these zeros, one sample suffices. When only one factor remains uncertain and its graph derivative has fixed nonzero sign, endpoint comparison certifies whether it has a unique zero. In that case retain both endpoint sign vectors and set its recorded indices to zero for the interior root. All unaffected signs are constant.

## Exceptional coordinates

Real root counts for $H$ and its gcds use the [polynomial variation calculation](../EngineMarkov/README.md). Include the left endpoint explicitly when counting a closed interval. Subdivide until an interval with an exception contains exactly one.

At a root of $a$, $Y=1$. Vanishing of any derivative polynomial there is tested by specializing $Y=1$ and counting common roots with $H$. At a finite-valued compactification endpoint with nonzero exponent, vanishing means every coefficient is zero there by Lindemann's theorem. For each nonzero input polynomial find the first iterated $D^kP$ nonzero at the exceptional coordinate. This terminates by analyticity, since $b$ is nonzero there and no such graph function vanishes identically. When that derivative is certified nonzero on the entire interval, repeated Rolle's theorem excludes any additional zero of $P$ there. Record the exceptional sign vector itself only at an allowed point. The two outer endpoints of the interval supply the neighboring signs where applicable.

At a zero of $b$ we instead certify dominance near the pole. If $a/b>0$ take the highest nonzero coefficient $p$ in $Y$, otherwise the lowest. Write
$$p=f b^k/c$$
where $f$ has no zero in common with $b$. This is obtained by repeatedly dividing $p$ by its gcd with $b$ and multiplying $c$ by the complementary quotient. On a sufficiently small interval, let $|f|\ge L>0$, $|c|\le U$, $|a|\ge A_0>0$, $|b|\le h$, and bound the sum of absolute coefficient values by $C$. At any nonpole point the chosen coefficient has magnitude at least $L|b|^k/U$. After division by its power of $Y$ the other terms have magnitude at most $C e^{-|a/b|}$. Hence dominance follows if
$$L A_0^{k+1}>C U(k+1)!\,h,$$
using the degree $k+1$ term of the exponential series. Verify this for both extreme coefficients. It eventually holds since $h$ tends to zero. There are no roots in either punctured side, so samples at the outer endpoints suffice. Poles and the two compactification endpoints themselves are omitted.

## Enclosures and termination

All splits are at rational coordinates away from $H$ and away from the finitely many points where any nonzero input specializes to the zero polynomial in $Y$. Trying the midpoint and then distinct points in the middle third always succeeds. At such a point, signs of nonzero inputs and the surviving factors can be determined by increasing precision. Lindemann's theorem excludes accidental zero. For auxiliary derivatives the all-zero specialization is tested explicitly.

For exponent $R=a/b$, evaluate a degree-$d$ polynomial after positive rescaling by $\exp(-d\max(0,R))$. The $j$th term then uses a factor $\exp(-z)$ with $z=d\max(0,R)-jR\ge0$. Its bounds on an interval of exponents follow from this piecewise linear expression. For $z\ge n$ use $0\le e^{-z}\le2^{-n}$. Otherwise bound $e^z$ by its series through degree $2n$ and that sum plus twice the next term, since the remaining ratios are below $1/2$. Invert to enclose $e^{-z}$. Polynomial and interval computations are rational, with changes of polynomial origin to reduce cancellation. A supplementary shortcut uses derivative signs. If $Dg$ has fixed nonzero sign and $g$ has identical nonzero signs at both endpoints, $g$ cannot vanish there or in between. This test can be repeated along a short derivative chain.

If subdivision were infinite, finite branching would give a nested sequence of shrinking intervals needing subdivision. Their common limit is either exceptional, where the corresponding checks eventually succeed, or ordinary. At an ordinary limit all factors except at most one are nonzero, and that one's derivative is nonzero if the factor vanishes. Enclosures converge to point values as intervals shrink and precision increases. Thus the ordinary checks eventually succeed as well. This contradiction proves termination.

## Additional hidden variables and quantifiers

Use the exponential sign chart at the bottom of the [real sign tower](../RealObservationCharts/RealCharts.md). Above it add ordinary real coordinates one at a time. The real projection routine asks for signs of coefficient and remainder polynomials in lower coordinates. When a required sign is missing, refine the lower chart to include it. For a fixed finite family, the degree-decreasing sign procedure in the real adapter has a finite branching tree of sign requests. Hence only finitely many refinements occur. Its univariate fiber argument uses only those signs, so restricting the bottom rows to precisely the realizable exponential signs preserves every fiber.

Reduce quantified coordinates from the top using disjunction for existence and conjunction for universality. The remaining rows are all possible legal worlds after filtering. Intersect accepted answers across worlds having identical complete reply strings. An empty intersection proves no tree can succeed there. Otherwise the resulting finite table is exact for adaptive decision making, since every reached transcript fixes only some of those bits. The Engine minimizes price plus the more expensive child price over splitting questions, stopping at a common answer whenever possible. The verifier rebuilds the chart and optimal plan using the same algorithms.
