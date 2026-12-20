# The sharp asymptotic subrank bound from two chosen entries per support point

Let $T\ne0$ be a tensor of order $d\ge3$ over any field, with $N$ nonzero entries in fixed bases. Regard the basis indices in distinct modes as disjoint vertices. From every support point choose any two of its vertices, with no consistency requirement between points. Let $m$ be the matching number of the graph formed by the chosen pairs.

**Theorem.** With $\boxtimes$ denoting the modewise tensor product and $Q$ ordinary tensor subrank, one has

$$
\widetilde Q(T):=\lim_{k\to\infty}Q(T^{\boxtimes k})^{1/k}
\ \le\ (mN^{d-1})^{1/d}.
$$

The same upper bound holds for the limsup obtained with geometric border subrank or slice rank. For every $d$ and positive integers $b,L$, equality holds simultaneously for all three quantities on explicit binary tensors with $m=db$ and $N=dbL$. Their ordinary and geometric border subranks are exactly $db$ on one copy. In particular the amplification factor is exactly $L^{1-1/d}$.

This applies to the edge tensors of David Ganz, [Computing Geometric Rank and Partition Rank is NP-Hard, and Fixed-Field Analytic Rank is #P-Complete](https://hexagonmath.org/2612.04195), §7, by choosing the two endpoints. The bound also applies when the remaining indices are shared arbitrarily. The quantity on the right may be minimized over all pair selections.

## A matching inequality for entropy

Use natural logarithms. Give the support any probability distribution $p$. Write $X$ for the random support point, $X_i$ for its $i$-th coordinate, $e(x)=\{u(x),v(x)\}$ for its chosen pair, and $q_w$ for the probability that $w$ belongs to the chosen pair. For each vertex with $q_w>0$, independently choose one incident support point $x$ with probability $p_x/q_w$. The points chosen at both ends form a matching, even when some pairs were repeated. Thus

$$
\sum_{x:p_x>0}\frac{p_x^2}{q_{u(x)} q_{v(x)}}\le m.
$$

At a vertex $w$ in mode $i$ let $a_w=\Pr[X_i=w]$. At either selected endpoint $a_w\ge q_w$, and at every other coordinate of $x$ we have $a_w\ge p_x$. Consequently

$$
\begin{aligned}
\sum_i H(X_i)-(d-1)H(X)
&=\sum_{x:p_x>0}p_x\log\frac{p_x^{d-1}}{\prod_i a_{x_i}}\\
&\le\sum_{x:p_x>0}p_x\log\frac{p_x}{q_{u(x)}q_{v(x)}}\\
&\le\log m
\end{aligned}
$$

by concavity of the logarithm. Some mode therefore has entropy at most $((d-1)\log N+\log m)/d$.

## From entropy to rank

A slice has a fixed vector in one mode tensored with an arbitrary tensor on the other modes. In $T^{\boxtimes k}$ split the expansion into at most $(k+1)^N$ types according to the empirical distribution of the $k$ support points. In each type use the low-entropy mode above. Its coordinate strings number at most $\exp(kH(X_i))$, since each such string has probability $\exp(-kH(X_i))$ under the corresponding product distribution. Grouping by that string gives the slice rank bound

$$
(k+1)^N(mN^{d-1})^{k/d}.
$$

For completeness, slice rank at most $s$ is closed over an algebraic closure. For each choice of slice counts $s_i$ summing to at most $s$, take subspaces of dimension $s_i$ in each mode, ignoring impossible choices. The tensor must vanish after quotienting all modes by those subspaces. This closed incidence condition is also sufficient by expansion in adapted bases, and projects to a closed set by projectivity of the Grassmannians.

A diagonal of size $r$ has slice rank $r$. For two modes this is matrix rank. For higher order, given a decomposition with fewer than $r$ slices, contract the first mode with a covector killing the $s_1$ slice vectors there and nonzero on at least $r-s_1$ coordinates. Such a vector exists over an infinite extension by dimension and avoidance of finitely many proper subspaces. This contradicts induction on the remaining diagonal after restricting to the nonzero coordinates and rescaling. Hence slice rank bounds even geometric border subrank, as linear images preserve slice bounds. Taking roots proves the upper bound. The ordinary limit exists by supermultiplicativity of subrank under powers.

## Sharpness via balanced stars

Take $b$ stars centred in each mode, with $L$ leaves per star. A support point is a pair $(j,t)$ consisting of a star name and a leaf label in $\{1,\ldots,L\}$. In the centre mode of $j$ put just $j$, in each other mode put $(j,t)$, with distinct symbols for different names. All coefficients are one. Select the centre and any one of the other vertices per point. The matching number is $db$. Grouping each star gives one slice, while retaining one leaf per star gives a diagonal of size $db$. This proves the single-copy assertions.

Take $k$ divisible by $db$ and consider star-name strings in which each name occurs $k/(db)$ times. Their number is at least $(db)^k/(k+1)^{db}$, since the balanced multinomial coefficient is maximal. All modes know the whole name string, so these strings give disjoint direct summands with no cross terms.

Fix one such string. Group the leaf labels by centre mode. There are $M=L^{k/d}$ possible strings of labels per group. Identify each set with $\mathbb Z/M\mathbb Z$. Every tuple $x=(x_1,\ldots,x_d)$ occurs, with mode $i$ seeing all of $x$ except $x_i$. We will extract a diagonal of size $M^{d-1-o(1)}$ as $M$ grows. For $L=1$ a single tuple already suffices.

Take a subset $B\subset\mathbb Z/M\mathbb Z$ of size $M^{1-o(1)}$ containing no progression $z,z+\delta,z+2\delta$ with $\delta\ne0$. Retain in each mode the projections of the code

$$
C=\{x \mid \sum_i x_i=0,\quad x_1+2x_2\in B\}.
$$

Every projection omitting one coordinate is injective on $C$, and $|C|=M^{d-2}|B|$ by solving for $x_1,x_3$ given a label in $B$ and the remaining coordinates. If all projections of a tuple $y$ survive, put $\delta=-\sum_i y_i$. The completion of projection $i$ to a codeword must be $y+\delta e_i$. Testing $i=3,1,2$ gives three labels in $B$ in progression with step $\delta$. Thus $\delta=0$ and $y\in C$. The retained entries form exactly a diagonal.

Here is the elementary sphere construction for $B$ following F. A. Behrend, *On sets of integers which contain no three terms in arithmetical progression* (1946). For large $M$ take $h=\lfloor\sqrt{\log M}\rfloor$ and $t=\lfloor (M/3)^{1/h}/2\rfloor$. Encode vectors of $h$ digits from $0$ through $t-1$ in base $2t$, retaining a common squared Euclidean norm with at least $t^h/(1+ht^2)=M^{1-o(1)}$ vectors. The numbers lie below $M/3$, so the progression equation lifts to integers and then to digit vectors without carries. Strict convexity of the squared norm forces the three vectors to coincide.

Multiplying by the number of balanced strings and taking $k$-th roots gives the lower bound $db\,L^{(d-1)/d}$, exactly $(mN^{d-1})^{1/d}$. $\square$

