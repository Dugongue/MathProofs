# When a local replacement preserves self-avoiding walk growth

The honeycomb connective constant has an exact evaluation. A natural way to transfer such an evaluation to the square lattice would be to replace each four-way junction with a finite network of three-way junctions. We show that even agreement on ordinary walks up to subexponential factors is insufficient for that construction. The extra passages through a network matter at exponential scale.

We first prove an equality criterion for a general local weight on $\mathbb Z^d$, $d\ge2$. It distinguishes a change of endpoint factors, which is harmless, from an internal bias, which produces a strict gap in Jensen's inequality. The conclusion applies in particular to the square and simple cubic lattices.

## The equality criterion

Write $\mathcal D=\{\pm e_i:1\le i\le d\}$ for the possible headings. Give each unordered pair of distinct ports $a,b\in\mathcal D$ a strictly positive single-passage weight $w_{ab}$. A walk entering with heading $i$ and leaving with heading $j$ uses ports $-i,j$. Write
$$
 f(i,j)=\log w_{-i,j},\qquad f(i,j)=f(-j,-i).
$$
At a site visited twice by a trail, prescribe a nonnegative weight for each pairing of four distinct ports. This weight replaces the two single-passage weights. Count rooted nearest-neighbor trails with no repeated edge, at most two visits per site and endpoints visited just once. Endpoint weights are one. No disconnected cycles are counted. Write $Z_n$ for the sum of weights over these trails of length $n$.

Let $c_n$ count ordinary rooted self-avoiding walks and $\mu=\lim c_n^{1/n}$. On the uniform law on these walks write $S_n$ for the sum of $f$ over internal sites. Define
$$
 A=\limsup_n \frac1n\mathbb E S_n,\qquad P=\limsup_n \frac1n\log Z_n .
$$

**Theorem.** We always have $P\ge\log\mu+A$. Equality holds exactly when both conditions below hold.

1. For some $c\in\mathbb R$ and odd function $\phi$ on $\mathcal D$,
$$
 f(i,j)=c+\phi(i)-\phi(j)\qquad(j\ne-i).
$$
2. All double-passage weights are zero.

In particular suppose for some $t>0$ the mean log weight per step of a uniform ordinary walk tends to $\log t$. The full exponential growth equals $t\mu$ exactly when both conditions hold, with $c=\log t$. The mean hypothesis follows, for example, if all ordinary weights are $t^n\exp(o(n))$ uniformly. No assumption on the existence of a limiting turn density is needed.

## A local test for a strict gap

We use [Kesten's pattern theorem in the cube form, Theorem 6.1 here](https://arxiv.org/pdf/math-ph/0212035). For a fixed simple path in a cube joining two corners, a uniform long self-avoiding walk has at least $\eta n$ translated occurrences with probability tending to one, for some $\eta>0$. An occurrence uses the prescribed segment and has no other vertices in that cube. We need only the resulting linear lower bound on the expected number.

Suppose two such paths in the same cube have the same endpoints, length, first and last directions, but internal log weights differing by $\Delta\ne0$. Color translated copies of the cube by the coordinates of their lower corner modulo its side length in vertices. Cubes of each color are disjoint. At each $n$ some color has expected number of occurrences of the first path at least $\kappa n$ for all large $n$, with fixed $\kappa>0$.

In that color call either oriented path a slot, with the rest of the walk disjoint from the cube. Replacing a slot by the other path is an involution and does not affect the slots in the other cubes of the chosen color. The uniform walk law conditioned on a replacement orbit therefore has independent fair choices at all its slots. If there are $m$ slots, the conditional mean of $\exp S_n$ equals
$$
 \exp(\mathbb E[S_n\mid\text{orbit}])\,\cosh(\Delta/2)^m .
$$
The boundary transitions are unchanged. A second application of Jensen over orbits gives
$$
 \log Z_n\ge \log c_n+\mathbb E S_n+\kappa n\log\cosh(\Delta/2).
$$
This proves strictness whenever one such replacement exists.

## Solving the local equalities

Concatenation of letters below means concatenation of unit steps. Write $h_i=f(i,i)=h_{-i}$. For perpendicular headings $i,j$ compare $iijj$ with $ijij$ in a square of side two. Other coordinates, if present, stay at zero. Both paths have identical boundary directions. Equality of internal sums requires
$$
 f(i,j)+f(j,i)=h_i+h_j .
$$
Consequently $a(i,j)=f(i,j)-(h_i+h_j)/2$ is antisymmetric, has zero diagonal and satisfies $a(-i,-j)=-a(i,j)$. For three distinct axes compare $ijki$ with $ikji$ followed in both cases by the common continuation $jk$ to a cube corner. Equality requires
$$
 a(i,j)+a(j,k)+a(k,i)=0 .
$$
This holds for all signs of the three headings, using the corresponding oriented cube.

The graph on headings joining perpendicular pairs is complete multipartite with parts $\{i,-i\}$. Its simple cycles reduce along chords to triangles and quadrilaterals $i,j,-i,-j,i$. Indeed in a chordless cycle all nonconsecutive vertices are in the same part as the first vertex, when measured from that vertex, leaving room for at most one such vertex. The quadrilateral sums vanish by simultaneous sign reversal. Thus $a(i,j)=\phi(i)-\phi(j)$ by path integration. Replacing $\phi(i)$ by $(\phi(i)-\phi(-i))/2$ preserves these differences and makes $\phi$ odd.

It remains to compare the straight weights. In a square of side four use the following two words, writing $E,N$ for two perpendicular directions and $W,S$ for their opposites.
$$
 \mathrm{EENWNEEENN},\qquad \mathrm{ENNESEENNN}.
$$
Both are simple, from $(0,0)$ to $(4,4)$, with first heading east and last heading north. Their horizontal step counts are six and four. The potential differences telescope, while the half contributions from the first and last steps are the same. Hence the difference in log weights is $2(h_E-h_N)$. This forces all $h_i$ to equal a common $c$. In dimension two the triangle comparison was unnecessary. These finitely many comparisons prove condition 1 under equality.

## The second passage

Suppose one pairing of four distinct ports has weight $b_0>0$. Write its pairs as $\{a,b\}$ and $\{e,c\}$, choosing their ordering so that $b,e$ are perpendicular and $a,c$ are perpendicular. This is possible because parallelisms between the two pairs form a partial matching and the other matching avoids them.

At a site $O$ traversed from $O+a$ to $O+c$, insert the four steps $b,e,-b,-e$ before leaving. This realizes the indicated double passage through $O$. The required empty sites are $O+b,O+b+e,O+e$.

Here is a cube pattern guaranteeing this clearance. Center the cube $[-3,3]^d$ at $O=0$. Start at a corner with component three along $a$ and minus three along $c$. Set the remaining coordinates to any corner signs. Keep the $a$ component at three while bringing the others successively to zero. Go straight to $O$ and then to $3c$. Keeping that component at three, finish monotonically to the opposite corner. The entire path is coordinatewise monotone. The three detour sites avoid the two central segments because the four ports are distinct and $b+e$ has two nonzero components. They avoid the rest by distance. They are therefore free at every occurrence.

Choose a color as above, with expected slot count at least $\kappa' n$. Each insertion multiplies the weight by the same $\rho>0$, namely $b_0$ times the three new single weights divided by $w_{ac}$. All choices of slots give different outputs even across different base walks. The doubly visited sites identify the inserted four-step loops, whose deletion recovers the base and the choices. Thus for $z>0$,
$$
 \sum_{l=n}^{5n} Z_l z^l\ge c_n z^n
 \exp\left(\mathbb E S_n+\kappa'n\log(1+\rho z^4)\right).
$$
Indeed sum over subsets on each walk and apply Jensen. There are at most $n$ slots because each uses an internal vertex. For $0<z<e^{-P}$ the left side is bounded independently of $n$. Pass to the limsup on the right after taking log and dividing by $n$, then let $z\uparrow e^{-P}$. The pressure is finite by the finite number of local weights and bounded degree. We obtain
$$
 P\ge \log\mu+A+\kappa'\log(1+\rho e^{-4P})>\log\mu+A .
$$
This proves necessity of condition 2. Conversely, if both conditions hold, only ordinary paths have positive weight and their log weights are $(n-1)c$ plus a bounded endpoint difference. This proves equality.

## Consequences for exact transfer

Consider a uniform replacement of each lattice site by a finite graph of maximum degree three with distinct leaf ports, one per incident direction. Glue the ports of neighboring blocks. Give all allowed edges positive weights. Sum over simple internal paths for a single passage and vertex-disjoint internal path pairs for a double passage. Assume every pair of ports is connected. The local weights multiply along an ordered coarse trail, since the disjointness tests in different blocks involve disjoint vertices. Endpoint choices for single visits may be fixed with positive weights, affecting these sums by bounded factors.

Take four ports and a minimal subtree spanning them. After suppressing degree-two vertices it has four leaves and two branching vertices. Its middle edge separates two pairs whose connecting paths are disjoint. Thus some double passage is positive. In particular, **if the replacement has ordinary mean log weight per coarse step tending to $\log t$, then its growth per coarse step is strictly greater than $t\mu$**. Extra possible visits in larger networks can only increase the sum. This includes block decompositions of a trivalent lattice satisfying the assumptions. The statement compares coarse steps at fixed microscopic weights, which need not be the same as counting microscopic edges.

One can also apply the theorem directly to the nonnegative homogeneous [Yang–Baxter weights, equation (1)](https://arxiv.org/pdf/1708.00395). Here the coarse sites are rhombi, single passages use one of $u_1,u_2,v$, and two passages use $w_1$ or $w_2$. For $\pi/3\le\theta\le2\pi/3$ all single weights are positive. The formula for $w_1$ vanishes in this interval only at $2\pi/3$, and that for $w_2$ only at $\pi/3$. Even at the honeycomb specialization one double weight survives. Thus the mean log single weight misses the full log growth strictly. This comparison uses the single-trail convention with ordinary endpoints stated above.

For context see [the honeycomb evaluation](https://arxiv.org/abs/1007.0575) and [Glazman's weighted model](https://arxiv.org/abs/1402.5376). The theorem excludes a particular transfer of those evaluations to ordinary walks. It gives no obstruction to signed cancellations, correlated blocks or a different choice of critical parameters. In particular it does not determine either the square or cubic connective constant.

[Checks](passage_checks.py) verify the test paths, rank of their linear constraints and all orientations of the detour for the two lattices.
