# Sparse arrays in the Erdős similarity problem

We prove a sufficient condition for a single set to be nonuniversal in measure. Gaps between rows can grow arbitrarily fast from array to array. The rows need not have the same internal pattern. The condition does not cover every infinite set.

## Theorem

Suppose that along an unbounded sequence of positive integers $m$ we have $R=2^m$ and scales
$$
 0<u_1\le1,\qquad 0<u_{i+1}\le 2^{-4m}u_i\quad(1\le i<R).
$$
Assume that for every integer $1\le h\le R$,
$$
 \#\{u_i/u_j:1\le i\le j\le R,\ j-i\le h\}\le C(h+1)
 \tag{1}
$$
with $C\ge1$ independent of $m$. For each row let $V_i\subset\{1,\ldots,2^m\}$ and put $L=\min_i |V_i|$. Require
$$
 L\log m/m\longrightarrow\infty.
$$

Suppose $A\subset\mathbb R$ contains points $z_{iv}$ for every $1\le i\le R$ and $v\in V_i$ satisfying, for a common center $b$,
$$
 |z_{iv}-(b+u_i v/2^m)|\le u_R 2^{-4m}.
 \tag{2}
$$
The center, scales and row patterns may change with $m$.

For every $\eta>0$ there is a compact $E\subset[0,1]$ of measure greater than $1-\eta$ containing no translate of any nonzero dilate of $A$.

In particular $u_i=a q^i$ works for any $0<a\le1$ and $0<q\le2^{-4m}$. In this case, if the centers stay bounded, the same conclusion holds simultaneously for images $f(A)$ under all locally $C^{1,\alpha}$ maps on the line, $0<\alpha\le1$, with derivative nonzero at some subsequential limit of the centers. Another example for the affine assertion is $u_i=q^i w^{\lfloor\beta i\rfloor}$ with $0<w\le1$ and $\beta\ge0$, since each index difference allows at most two floor differences.

We use the selector tree from OpenAI's geometric case, as presented by [Iosevich and Yavicoli](https://arxiv.org/abs/2611.02454). Compare also the separated scales in [Jiang and Xi](https://arxiv.org/abs/2610.11449). Our count uses one circle phase per **distinct quotient** of row scales. The size of a quotient has no effect on its contribution.

## Finite test

Fix $0<p<1/10$ and $0<\gamma<1/2$. We may use just the last $\lfloor\gamma R\rfloor$ rows. For sufficiently large $m$ and any $0<c\le1$ we delete a measurable subset of $[0,1]$ of measure at most $4p$ meeting every configuration contained there with points
$$
 y_{iv}=x+c u_i t v/2^m+e_{iv},\qquad
 1\le|t|\le2,\qquad |e_{iv}|\le c u_R.
 \tag{3}
$$
Only the indicated final rows are required. The center $x$ need not belong to the configuration.

Reserve row $R$ and take as new center $x'$ any actual point from it. Then $|x'-x|\le3c u_R$. For every other required point, its distance from the exact probe $x'+c u_i t v/2^m$ is at most $4c u_R$.

For each used row $j<R$ observe a point $y$ by the index of the cell containing
$$
 \left\{\frac{y}{8c u_j}\right\}
$$
in the partition of the circle into $2^{m+6}$ equal half-open cells. A prefix address through $j$ lists all observed indices up to $j$ in row order. Delete every point of the unit interval within circle-coordinate distance $2^{-4m}$ of any observed cell boundary. The cost is $O(R 2^m 2^{-4m})=o(1)$ by covering the unit interval with whole periods of length $8c u_j\le1$ for large $m$.

If the actual points survive, each has the same address as its exact probe in all observed coordinates, since $4c u_R/(8c u_j)\le 2^{-4m}/2$. At any coordinate $j<i$, the exact probe agrees in cell index with the surviving center $x'$ by scale separation. At coordinate $i$ it differs from the center, and different choices of $v$ give different cells. The minimum separation there is $2^{-m}/8$ and displacements have absolute value at most $1/4$. Thus a prefix including a group of rows distinguishes all their probes from one another and from the center.

## The selector tree

Take
$$
 M=\max(2,\lceil1000Cm/(pL)\rceil),\qquad
 d=\lceil2^{M-1}\log(1/p)\rceil .
$$
Since $M=o(\log m)$, we have $d\log(2M)=o(m)$. Thus $(2M)^d$ consecutive rows fit in the final block before the reserve row. Use only these tree rows for observations.

Give the root of a full ordered $M$-ary tree of height $d$ that block. At a vertex of remaining height $h$, split its block into $M$ consecutive pairs of intervals of length $r=(2M)^{h-1}$. The first interval of pair $l$ belongs to edge $l$, the second to its child subtree. Spare rows at leaves are unused.

Every nonlast edge carries a table of independent fair bits indexed by the prefix address through its last row. A point takes the first edge reporting one or the last edge by default if all report zero. Each leaf carries a table of independent rejection bits of mean $p$ indexed by the prefix through the last row of its incoming edge. All tables are independent. Delete points rejected at their reached leaf, at expected cost $p$.

Fix a center $x'\in[0,1]$ outside the boundary deletion. Reveal only the entries at its addresses. The probability it never takes a default is $(1-2^{1-M})^d\le p$. At its first default vertex consider the exact probes from the first $M-1$ outgoing edges. Each reaches the vertex and skips the siblings preceding its own edge. Indeed all ancestor choices were nondefault and all the prefixes needed for these decisions and earlier siblings end before the probe row.

Each probe can activate its own edge and be rejected in that child subtree. For fixed probe addresses these events are independent with probability $p/2$ each, conditional on the center entries. Within one edge the prefix already separates the probes and the center. All descendant tables retain those distinctions, and different children use disjoint tables.

## Counting the joint records

At this vertex record, for each exact probe on a nonlast edge, the addresses queried anywhere on its edge or in its child subtree. For a probe from row $i$, coordinates before $i$ are fixed. In every other queried coordinate $j$, we have $0\le j-i\le 2r$. The displacement on that circle is
$$
 v\theta_{u_i/u_j}\pmod1,\qquad
 \theta_\rho=\frac{t\rho}{8\cdot 2^m}\pmod1.
$$
Allow the at most $C(2r+1)$ phases to vary independently. For one quotient there are at most $R 2^m$ triples $(i,v,j)$ since $j$ is determined by $i$ and the quotient. Each cell index changes at most $v 2^{m+6}$ times around the phase circle. Including endpoints separately, the number of joint records is bounded for large $m$ by
$$
 (1+2R\,2^m\,2^m\,2^{m+6})^{C(2r+1)}
 \le \exp(20Cmr).
$$
Apply independence only to realized records. The conditional probability that some multiplier escapes all the tests is at most
$$
 \exp(20Cmr-p(M-1)rL/2)<p,
$$
since $M-1\ge500Cm/(pL)$. The vertex was fixed by the center entries, so no further union over vertices is needed.

Delete centers taking no default and those with an escaping multiplier at their first default vertex. These sets are measurable. For fixed tables the bounded center and multiplier ranges require only finitely many cell comparisons, given by linear inequalities in $(x',t)$. Their projections are measurable by elimination of linear inequalities. Integration bounds the expected total deletion by $3p+o(1)$, so some choice costs less than $4p$. A surviving configuration would have a surviving center $x'$ and a rejected exact probe, hence a rejected actual point by address agreement. This proves the finite test.

## All multipliers and nonlinear images

For each integer $n$, choose $p_n\in(0,1/10)$ with $\sum_n4p_n<\eta$. In band $2^n\le |s|\le2^{n+1}$ use the test with $c=2^n$ and $t=s/c$. For $c>1$ the same proof works once $8c u_j\le1$ throughout the final block, automatic for fixed $c$ and large $m$. Equation (2) contributes at most $2c u_R2^{-4m}$ of error. The translation absorbs $sb$. Taking a compact subset of the complement by inner regularity proves the affine assertion.

For geometric rows, instead assign summable costs to pairs $(n,l)$ with $n\in\mathbb Z$, $l\ge1$ an integer. Use $\gamma=1/(4(l+1))$ for the pair, with $c=2^n$. We group maps by uniform bounds so that a single array suffices for each group.

Pass to a subsequence of arrays whose centers converge to a point $b_*$, temporarily fixing this subsequence. For all maps with $2^n\le |f'(b_*)|\le2^{n+1}$ and derivative Hölder seminorm at most $l$ of order $1/l$ on $[b_*-1,b_*+1]$, the derivative at $b$ eventually belongs in absolute value to $[2^{n-1},2^{n+2}]$, uniformly. Use the three neighboring bands at that array. The linearization error at $b$ is at most $l(2u_i)^{1+1/l}$ in addition to the error in (2) multiplied by $|f'(b)|$. Uniformly on the final block,
$$
 u_i^{1+1/l}/u_R\le q^{((1-\gamma)(1+1/l)-1)R}\longrightarrow0.
$$
Hence (3) holds in the appropriate band with $x=f(b)$. Each map with nonzero derivative at $b_*$ belongs to one of these countably many classes after increasing $l$.

Finally choose a countable dense subset of the compact set of subsequential limits and a convergent subsequence for each chosen point. Continuity of the derivative makes nonvanishing at some limit imply nonvanishing at a chosen one. Distribute the total budget over these points, the pairs and the three bands with sum of all deletion bounds below $\eta$, and use inner regularity again.

## An example with sparse logarithmic scales

Take $m=2^n$ for large integers $n$, $R=2^m$, $T=2^R$, $q=2^{-T}$, $a=1$, $b=0$. In each row use $v=2^{m-j}$ for the multiples $j$ of $\lceil\sqrt{\log m}\rceil$ in $[1,m]$. The union $A$ of the exact arrays consists of powers of two with negative exponents $-(iT+j)$. We have $L\log m/m\to\infty$. All nonzero ordered differences of distinct points are unique by the dyadic valuation, ruling out any sum of two infinite sets inside $A$.

In fact if $D(N)$ is the maximum number of occupied exponents in any interval of length $N$, then
$$
 D(N)\log\log N/N\longrightarrow0.
$$
Arrays with $m\le\tfrac12\log_2 N$ contribute $O(\sqrt N\log N)$ in total by summing $m2^m$. With $\tfrac12\log_2 N<m\le\sqrt N$, the row separation exceeds $N$ for large $N$, so at most one row contributes per array, giving $O(\sqrt N)$ in total since $m$ doubles. For $m>\sqrt N$ the spacings are at least a constant times $\sqrt{\log N}$, including across arrays since the next $T$ is $2^{R^2}$. This gives the limit. Thus the array hypothesis can work even when the logarithmic occupancy multiplied by $\log\log N$ tends to zero.

