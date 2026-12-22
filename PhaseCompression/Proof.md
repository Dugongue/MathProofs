# Phase compression for the Erdős similarity problem

We give a sufficient condition for measure nonuniversality of a single set. It permits independent infinite digit strings on every point. It also covers sparse subsets of powers of a quadratic unit that cannot satisfy the earlier rational grid condition. The conjecture for arbitrary infinite sets remains open here.

## Theorem

Suppose for arbitrarily large integers $m$ there are $R=2^m$ rows with scales
$$
 0<u_1\le1,\qquad 0<u_{i+1}\le 2^{-8m}u_i.
$$
Each row carries a set $V_i$ of $L$ real numbers in $[1,2^m]$ with pairwise distances at least one. Suppose $A$ contains points
$$
 z_{iv}=b+u_i v/2^m+e_{iv},\qquad v\in V_i,\qquad |e_{iv}|\le u_R2^{-8m}.
 \tag{2}
$$
All data can vary with $m$. Assume $D\ge1$ and
$$
 \frac{L\log m}{Dm}\longrightarrow\infty .
$$
For each $1\le h\le R$ require **one common list** of at most $D(h+1)$ real numbers such that every displacement
$$
 (u_i/u_j)v,\qquad 0\le j-i\le h,\quad v\in V_i,
$$
is within $2^{-5m}$ of an integer combination of the list with sum of absolute coefficients at most $2^{Cm}$ for a fixed $C\ge1$. The list may depend on $h$ and $m$. Its entries may have arbitrary size.

Then for every $\eta>0$ there is a compact $E\subset[0,1]$ of measure greater than $1-\eta$ containing no translate of any nonzero dilate of $A$. When $u_i=a q^i$ with $0<a\le1$ and the centers stay bounded, we can simultaneously exclude all images $f(A)$ under locally $C^{1,\alpha}$ maps, $0<\alpha\le1$, whose derivative is nonzero at some subsequential limit of the centers.

We use the selector tree from OpenAI's geometric case as presented by [Iosevich and Yavicoli](https://arxiv.org/abs/2611.02454). The selector argument below follows our earlier sparse array proof. The change is to observe at independent reference scales and recover the entire joint record by rounding only the phases of the list entries. In particular, neither the number of distinct displacements nor the rational rank of a row needs to be small.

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

With $K=4(C+7)$ take
$$
 M=2+\lceil8KDm/(pL)\rceil,\qquad
 d=\lceil2^{M-1}\log(1/p)\rceil .
$$
Since $M=o(\log m)$, we have $d\log(2M)=o(m)$. Thus $(2M)^d$ consecutive rows fit in the final block before the reserve row. Use only these tree rows for observations.

Give the root of a full ordered $M$-ary tree of height $d$ that block. At a vertex of remaining height $h$, split its block into $M$ consecutive pairs of intervals of length $r=(2M)^{h-1}$. The first interval of pair $l$ belongs to edge $l$, the second to its child subtree. Spare rows at leaves are unused.

Every nonlast edge carries a table of independent fair bits indexed by the prefix address through its last row. A point takes the first edge reporting one or the last edge by default if all report zero. Each leaf carries a table of independent rejection bits of mean $p$ indexed by the prefix through the last row of its incoming edge. All tables are independent. Delete points rejected at their reached leaf, at expected cost $p$.

Fix a center $x'\in[0,1]$ outside the boundary deletion. Reveal only the entries at its addresses. The probability it never takes a default is $(1-2^{1-M})^d\le p$. At its first default vertex consider the exact probes from the first $M-1$ outgoing edges. Each reaches the vertex and skips the siblings preceding its own edge. Indeed all ancestor choices were nondefault and all the prefixes needed for these decisions and earlier siblings end before the probe row.

Each probe can activate its own edge and be rejected in that child subtree. For fixed probe addresses these events are independent with probability $p/2$ each, conditional on the center entries. Within one edge the prefix already separates the probes and the center. All descendant tables retain those distinctions, and different children use disjoint tables.

## Counting the joint records

At this vertex record the addresses queried anywhere on each nonlast probe's own edge or in its child subtree. For a probe from row $i$, coordinates before $i$ are fixed. Every other queried coordinate $j$ has $0\le j-i\le 2r$. Use the common list for $h=2r$, fixing one allowed representation per displacement in advance.

For every list entry $g$ round the phase $tg/(8\cdot 2^m)$ modulo one down to a multiple of $2^{-\lceil(C+6)m\rceil}$. In coordinate $j$ the probe displacement in circle units is $t(u_i/u_j)v/(8\cdot2^m)$. Using the integer combination of rounded phases recovers it modulo one with error at most
$$
 2^{-5m}/4 + 2^{Cm}2^{-\lceil(C+6)m\rceil}< 2^{-4m}/2.
$$
For a surviving copy every probe is at least $2^{-4m}/2$ from each boundary, by the margin at the actual point and the error bound $4cu_R$. Thus for fixed center the rounded phases determine the record. The same phases serve all outgoing edges together. With $K=4(C+7)$ the number of such records is at most
$$
 2^{D(2r+1)\lceil(C+6)m\rceil}\le \exp(KDmr).
$$
Apply independence only to records realized with these margins. Conditional on the center entries, the probability that some multiplier escapes the tests at this vertex with these margins is at most
$$
 \exp(KDmr-p(M-1)rL/2)<p
$$
for large $m$, since $M-1\ge 8KDm/(pL)$. The center entries determined the vertex, so there is no further union over vertices.

Delete centers taking no default and those with an escaping multiplier satisfying the stated margins at their first default vertex. These sets are measurable. For fixed tables the bounded center and multiplier ranges require only finitely many cell comparisons, given by linear inequalities in $(x',t)$. Their projections are measurable by elimination of linear inequalities. Integration bounds the expected total deletion by $3p+o(1)$, so some choice costs less than $4p$. A surviving configuration would have a surviving center $x'$ and a rejected exact probe, hence a rejected actual point by address agreement. This proves the finite test.

## All multipliers and nonlinear images

For each integer $n$, choose $p_n\in(0,1/10)$ with $\sum_n4p_n<\eta$. In band $2^n\le |s|\le2^{n+1}$ use the test with $c=2^n$ and $t=s/c$. For $c>1$ the same proof works once $8c u_j\le1$ throughout the final block, automatic for fixed $c$ and large $m$. Equation (2) contributes at most $2c u_R2^{-4m}$ of error. The translation absorbs $sb$. Taking a compact subset of the complement by inner regularity proves the affine assertion.

For geometric rows, instead assign summable costs to pairs $(n,l)$ with $n\in\mathbb Z$, $l\ge1$ an integer. Use $\gamma=1/(4(l+1))$ for the pair, with $c=2^n$. We group maps by uniform bounds so that a single array suffices for each group.

Pass to a subsequence of arrays whose centers converge to a point $b_*$, temporarily fixing this subsequence. For all maps with $2^n\le |f'(b_*)|\le2^{n+1}$ and derivative Hölder seminorm at most $l$ of order $1/l$ on $[b_*-1,b_*+1]$, the derivative at $b$ eventually belongs in absolute value to $[2^{n-1},2^{n+2}]$, uniformly. Use the three neighboring bands at that array. The linearization error at $b$ is at most $l(2u_i)^{1+1/l}$ in addition to the error in (2) multiplied by $|f'(b)|$. Uniformly on the final block,
$$
 u_i^{1+1/l}/u_R\le q^{((1-\gamma)(1+1/l)-1)R}\longrightarrow0.
$$
Hence (3) holds in the appropriate band with $x=f(b)$. Each map with nonzero derivative at $b_*$ belongs to one of these countably many classes after increasing $l$.

Finally choose a countable dense subset of the compact set of subsequential limits and a convergent subsequence for each chosen point. Continuity of the derivative makes nonvanishing at some limit imply nonvanishing at a chosen one. Distribute the total budget over these points, the pairs and the three bands with sum of all deletion bounds below $\eta$, and use inner regularity again.

## Independent digit strings

Take $u_i=q^i$, $0<q\le 2^{-8m}$, and in each row choose $L$ different even leading digits in $[2,2^m-2]$. For each leading digit $a$ independently use any offset
$$
 v_{ia}=a+\sum_{s\ge1}d_{ias}q^s,\qquad d_{ias}\in\{0,\ldots,2^m-1\}.
$$
Whenever $L\log m/m\to\infty$ the theorem applies. Indeed the tails have size at most $2^m q/(1-q)<2^{-5m}$. For lag $j-i$ retain the digits up to and including position $j-i$ in $q^{i-j}v_{ia}$. The omitted part has the same bound. All retained terms use the list $1,q^{-1},\ldots,q^{-h}$ with coefficient sum at most $(h+1)2^m\le 2^{3m}$. This works for each choice of strings, with the avoiding set allowed to depend on that choice.

Even short integer relations can be quantitatively excluded in these arrays. For fixed large $m$ there are choices such that for every nonzero integer combination of $k$ distinct points $y_{ia}=q^i v_{ia}/2^m$ with nonzero coefficients of absolute value at most $q^{-1/2}$, writing $i_0$ for the earliest supporting row, we have
$$
 \left|\sum c_{ia}y_{ia}\right|\ge 2^{-m-1}q^{i_0+4k}.
$$
To see this, regard the unscaled series $2^m y_{ia}$ as columns indexed by absolute powers of $q$. Choose independent uniform digits through absolute position $R+4RL$. For each support distinguish one earliest column by a fixed tie rule. On the $4k$ positions immediately following $i_0$, this column is uniform on a box with $2^m$ choices per coordinate, independently of the other columns. Their span has dimension at most $k-1$, and projection onto some set of that many or fewer coordinates is injective on the span. Thus the conditional probability that the distinguished restriction belongs to that span is at most $2^{-3mk}$. Summing over at most $(RL)^k\le 2^{2mk}$ supports at each size gives total probability less than one.

For a successful choice some integer coefficient of the combined series is nonzero by position $i_0+4k$. After factoring out the first nonzero power, the later terms have total absolute value bounded by $RL\,2^m q^{1/2}/(1-q)<1/2$. This proves the claim for arbitrary continuations. In particular the continuations can make the entire countable collection algebraically independent over the rationals, by choosing points successively from uncountably many continuations and avoiding the countable algebraic closure of the preceding field. Distinct strings give distinct values by leading digit domination.

## An example beyond rational grids

Let $\lambda=1+\sqrt2$. For $m=2^n$ sufficiently large put $R=2^m$, $T=2^R$, $g=\lceil\sqrt{\log m}\rceil$. Take the union of the arrays
$$
 \lambda^{-iT-j},\qquad 1\le i\le R,\quad
 1\le j\le m/2,\quad g\mid j.
$$
Use $q=\lambda^{-T}$, $u_i=q^i$ and $v=2^m\lambda^{-j}$. The smallest offset tends to infinity, hence separation holds. Since $\lambda^{-1}=\sqrt2-1$, each offset is an integer combination of $1,\sqrt2$ with coefficient sum at most $2^m 3^j$. Consequently the lists $q^{-l},\sqrt2 q^{-l}$ for $0\le l\le h$ work with $D=2$. The row size is asymptotic to $m/(2g)$. The theorem applies, including the nonlinear assertion at zero.

The consecutive ratios tend to zero in decreasing order. In fact, if $F(N)$ is the largest number of occupied exponents in an interval of length $N$, then $F(N)\log\log N/N\to0$. For $m\le(\log_2 N)/2$ the total contribution is $O(\sqrt N\log N)$. For $(\log_2 N)/2<m\le\sqrt N$ at most one row per array contributes, giving $O(\sqrt N)$ since $m$ doubles. For larger $m$ all gaps are at least a constant times $\sqrt{\log N}$, including between arrays since the next $T$ is $2^{R^2}$. These bounds give the limit.

For clarity, the earlier rational grid condition would require $2^k$ rows of scales $w_i$ decreasing by factors at least $2^{4k}$, points in each row within $w_{2^k}2^{-4k}$ of a common translate of $w_i 2^{-k}$ times distinct integers in $[1,2^k]$, and row sizes tending to infinity. Even without any quotient restriction this is impossible here.

Indeed, take the three largest of four points of the first row. The smallest of these three is at least $w_1 2^{-k-1}$ by the gap to the fourth positive point, and their span is at most $2w_1$. Divide by the smallest to get $1,\lambda^b,\lambda^c$ with $0<b<c$ and $\lambda^c\le 1+2^{k+2}$. The ratio
$$
 r=(\lambda^b-1)/(\lambda^c-1)
$$
is less than $1/\lambda$, whereas its conjugate is at least $(1-\lambda^{-1})/(1+\lambda^{-2})=1/2$. For integers $1\le a,d\le 2^k$, the nonzero algebraic integer $d(\lambda^b-1)-a(\lambda^c-1)$ has absolute norm at least one and conjugate of size at most $4\cdot 2^k$. Dividing the resulting lower bound by $d(\lambda^c-1)$ gives $|r-a/d|\gg 2^{-3k}$. But the grid index differences give such a fraction with error $O(2^{-3k}w_{2^k}/w_1)$, by the first-row spacing. This contradicts scale separation for large $k$.
