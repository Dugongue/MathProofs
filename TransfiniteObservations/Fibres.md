# One smooth function with zero-dimensional levels

**Theorem.** There is one computably smooth real function $f$ on $[0,1]$ with the following properties.

* Every level has Hausdorff dimension zero.
* Each level is either countable or has packing dimension one.
* There is a uniform family of computably smooth scalar maps $h_e$ such that, on the compact set $K$ of the [calibration theorem](Calibration.md), the tests
  $$
  f^{-1}(h_e(u))\text{ is uncountable}
  $$
  realize **all lightface analytic tests** on the power. Equivalently one can ask if the level has packing dimension one.

Thus one smooth function suffices for the entire [analytic probability spectrum](Hyperjump.md), including the hyperjump degree. Along any computable well-order the [stage tests](Spectrum.md) are included. Indeed a single real can record the truth values at every node of a well-founded Borel description, subject to the local arithmetic rules for union, complement and basic membership. Induction gives existence and uniqueness, so either answer is analytic. The Newtonian input for all these applications is [OpenAI, IV, Lemma 16.3](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Universal-computation-and-algorithmic-randomness-in-Newtonian-gravity-December-29-2026/paper.pdf).

Here computably smooth means that uniform approximations to every derivative are available effectively in the order and the requested precision. The functions are mathematical constructions. Dimension and uncountability are exact properties of whole levels.

## A closed set of digit strings

Write $u=g(y)$ on $K$ as in the calibration theorem. Use the uniform tree representation of [analytic tests](Hyperjump.md) on the binary tape $y$. A parameter tape $z=1^e0y$ specifies a tree test. There is an effectively closed relation $R(z,w)$ with $w$ a sequence of natural numbers, whose nonempty sections on those parameters mean exactly acceptance. Enumerate forbidden finite prefixes for the indicated tree once the first zero is seen. The all-ones parameter can allow every witness.

In a new binary string place the successive bits of $z$ at the square positions $1,4,9,\ldots$. The remaining positions carry the following record. For each successive witness digit $n$ write $1^n0$. At the $k$th such delimiter check the first $k$ parameter bits and the $k$ witness entries against all forbidden prefixes enumerated through step $k$ that fit these lengths. Reject only a witnessed violation. If $m$ is the current total number of nonsquare positions used, append $m^2$ compulsory zeros followed by $(m+m^2)^2$ arbitrary bits. Then start the next digit. At the start of any digit one may instead write ones forever, giving a terminal record.

The allowed strings form a compact set. A violation of padding or a failed check is visible in finite data. Infinite records satisfy exactly $R$ by exhaustion of the checks. Every finite prefix has decidable extendibility. There are enough square positions by the $k$th delimiter, since the first block uses at least six nonsquare places and subsequent completed block lengths grow at least quadratically. More explicitly, before delimiter $k$ the nonsquare count including that delimiter is at least $k^2$ by induction from $m\mapsto m+m^2+(m+m^2)^2+1$. Check all completed tests, finish any unfinished padding or free block, and terminate with ones. Unread parameter digits may be chosen arbitrarily.

Embed the strings into the unit interval. At depth $j$ give each binary cylinder length

$$
L_j=2^{-j}/(j+1)
$$

by keeping subintervals at the two ends of the parent. The depth-zero length is one. The sibling gap after depth $j$ is $2^{-j}/((j+1)(j+2))$. Call the compact image of the allowed strings $C$. Its extreme points are computable by prefix extendibility. They are distinct. Work on their convex hull and rescale it affinely to $[0,1]$ at the end.

## Sizes of the sections

Fix $z$. There are countably many terminals. For infinite records consider the endpoints of the compulsory zero blocks. For a given $m$ there are at most $2^m$ possibilities for the nonsquare prefix before the zeros, and the square bits are fixed. The resulting cylinder lengths are at most $2^{-m-m^2}$. Infinite records meet such covers at arbitrarily large $m$. For every $s>0$ the tail of

$$
\sum_m 2^m2^{-s(m+m^2)}
$$

tends to zero. Thus even the union over all infinite witness paths for the fixed parameter has Hausdorff dimension zero.

If a witness exists, fix one and let the free blocks vary. This gives a compact perfect subset $P$ of the section. Every nonempty relatively open part of $P$ contains a cylinder in $P$ and has upper box dimension one. Indeed at the end of a sufficiently late free block the number of free bits in that block alone is $j-o(j)$ for total depth $j$, since squares have density zero and the block length is quadratic in all preceding nonsquare places. The choices yield at least $2^{j-o(j)}$ points separated by a constant times $2^{-j}/(j+1)^2$.

Use the countable-cover definition of packing dimension, the infimum over countable covers of the supremum of the upper box dimensions of their members. In a countable cover of $P$ some member has closure containing a relatively open piece of $P$. Otherwise recursively choose nested nonempty relatively open pieces with closures avoiding successive closed sets and diameters tending to zero, contradicting compactness. Closure preserves upper box dimension by using finite closed-ball covers. Hence packing dimension is one. With no witness only terminals remain.

## Making the sections levels of one function

On $C$ prescribe the value

$$
v(z)=\sum_{i\ge1}z_i2^{-i^5}.
$$

This is injective in $z$ and constant on each section. Agreement through $j$ ambient digits fixes $\lfloor\sqrt j\rfloor$ parameter bits. The oscillation is thus at most $2\cdot2^{-(\lfloor\sqrt j\rfloor+1)^5}$. This decay allows smooth extension with all positive derivatives zero on $C$.

For details let $H$ be a smooth step increasing strictly from zero to one on the unit interval, constant outside it and flat at its endpoints. Take $H(t)=b(t)/(b(t)+b(1-t))$ with $b(t)=\exp(-1/t)$ for $t>0$ and zero otherwise. On the unit interval the denominator is at least $\exp(-2)$. Repeated differentiation of $b$ gives an exponential times a polynomial in $1/t$, with effective bounds from $x^n e^{-x}\le n!$ for $x\ge0$. These estimates, also applied with one extra power near zero, give computable derivatives and norm bounds at every order.

Each complementary gap in the hull corresponds to a branching prefix of depth $j$, with endpoints the extreme extensions in its two children. If its length is $d$ and left endpoint is $a$, write $H_d(t)=H((t-a)/d)$. Let $\Delta$ be the prescribed right endpoint value minus the left endpoint value. Add to the leftmost prescribed value the following term for every gap.

$$
\Delta H_d(t)+4e^{-1/d}H_d(t)(1-H_d(t)).
$$

There are at most $2^j$ gaps of that depth. Their lengths lie between the sibling gap and $L_j$. Thus the order-$k$ derivative norms at depth $j$, summed over the gaps, are bounded by

$$
2^j C_k\left(2\cdot2^{-(\lfloor\sqrt j\rfloor+1)^5}
 +e^{-2^j}\right)
\left(2^j(j+1)(j+2)\right)^k .
$$

The tails are effectively summable at each order since for fixed $k$ the negative exponent eventually exceeds every required linear bound, with a computable starting point. The sum is computably smooth. On $C$ the increments telescope. At depth $j$ the unaccounted oscillations sum to at most $2^j$ times the cylinder oscillation above, tending to zero. On each open gap the function is a nonconstant quadratic in a strictly increasing step. Thus every level gains at most two points per gap, even when both endpoint values agree. This proves the level assertions, including values not attained on $C$.

## The smooth change of parameter

On the entire original Cantor image prescribe $h_e(g(y))=v(1^e0y)$. Use the same step interpolation without the quadratic term and extend constantly outside the hull. At depth $j$ the original gaps have length at least $(r-l)2^{-(j+1)^3}/2$, by summing the smaller digits. The prescribed oscillation is at most $2\cdot2^{-(j+1)^5}$. Therefore the derivative sums are bounded at each order by a constant times

$$
\sum_j 2^{j+k(j+1)^3-(j+1)^5},
$$

with the same telescoping argument. This proves the uniform smoothness claim. The only dependence on the chosen predicate is its integer index. The distinction between countable and packing dimension one survives the countably many extra points created by interpolation.
