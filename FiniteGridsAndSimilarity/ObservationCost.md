# A covering test and a measure on surviving dilations

An infinite real pattern $A$ is fixed. Its translations and dilations are $x+tA$. A list of observations will encode the dilation while the unknown translation acts by adding the same vector to every column. We give a sufficient condition for excluding all copies over a prescribed set of dilations. Its dual says what sort of measure must exist if the full Erdős similarity conjecture fails.

The observations below use the same random deletion principle as [the vector-space construction](VirtualGrids.md). Compare [Kulkarni and Mora Cuéllar on exceptional parameters](https://arxiv.org/abs/2611.15734). We count distinguishable arrays on a torus, which need not be ordered like the real intervals of scales. All logarithms are natural.

## The finite bound

Let $S\subset\mathbb R$ be a set of dilations. Choose $n$ distinct points $a_1,\ldots,a_n\in A$ and $d\ge1$ real frequencies $\lambda_i$. For $t\in S$ form the columns
$$
 v_j(t)=(\lambda_i t(a_j-a_1)\bmod1)_{i=1}^d.
$$
Use maximum circle distance on the torus. Suppose distinct columns have distance at least $1/8$ for every $t\in S$. Put $\rho=1/(128d)$. Suppose a catalogue of $M\ge1$ lists of $n$ columns covers these arrays within error $\rho$, allowing arbitrary common translations on the torus and arbitrary permutations of the columns. The anchor can match any column.

**Lemma.** There is a relatively open deletion in $[0,1]$ meeting every copy at scales in $S$ contained there, of measure at most
$$
 10\,\frac{\log(2nM)}n .
$$

**Proof.** Discard unused lists. From each remaining list make at most $n$ lists by subtracting a possible anchor column from every entry. One such centered list approximates the actual columns up to permutation within $2\rho$, since $v_1=0$. Every centered list is separated by at least $1/8-2\rho>1/16$.

Divide the torus into half-open cubes of side $1/16$. Mark cubes independently with probability $p=\log(2n^2M)/n$. If $p\ge1$ delete everything. Otherwise take the closed $2\rho$-neighborhoods of the marked cubes. Also take every base point $y$ for which some centered list added to $y$ misses all marked cubes. This is a measurable set. At fixed $y$ a given list visits $n$ different cubes. Consequently expected normalized Haar measure of the union is at most
$$
 p(1+64\rho)^d+nM e^{-pn}
 \le e^{1/2}p+1/(2n)<10\log(2nM)/n .
$$
Pull back the union to the unit interval by $z\mapsto(\lambda_i z)_i+u$ modulo one with an independent uniform torus shift $u$. The expected measure is unchanged. For a copy, take $y$ to be the image of $x+ta_1$. Either the base point is deleted or a marked cube is reached by the centered list, in which case some actual column added to $y$ enters its neighborhood. Choose an outcome below the bound and enlarge to a relatively open set by outer regularity. $\square$

In particular $\log M=o(n)$ along a subsequence suffices for arbitrarily cheap deletion. The frequencies, probes and dimension may change each time.

## Covers at different levels

Fix a compact band $I=\{t:1\le |t|\le 2\}$. At each level $q\ge1$ choose a separated system as in the lemma valid on $I$, with $n_q=2^q$ and dimension $d_q$. Such systems always exist for bounded infinite $A$. Take points $a_*+\sigma u_i$ on one side of an accumulation point $a_*$ with $\sigma=\pm1$, $u_i>0$ and $u_{i+1}<u_i/100$. Use the first $n_q$ points and frequencies $1/(6u_i)$ for those indices. For $i<j$ the $i$th coordinate of the difference has absolute value before reduction between $0.99/6$ and $1/3$.

Bin each coordinate of each column into $128d_q$ equal half-open intervals of the circle. The level $q$ partition records all bins through that level. Call its nonempty atoms cylinders. Fix positive numbers $b_q$ with $\sum b_q<\infty$ and $n_q b_q\to\infty$. Give each cylinder of level $q$ weight
$$
 h_q=\exp(-n_q b_q).
$$

**Covering theorem.** If $S\subseteq I$ admits covers of total weight at most one by cylinders of arbitrarily late starting level, then copies with scales in $S$ can be hit at arbitrarily small measure cost. The same holds for countable unions of such sets.

Indeed a cover starting at $Q$ uses at most $\exp(n_q b_q)$ cylinders at level $q$. One representative per such cylinder gives a catalogue for that level. Apply the lemma to each nonempty group and take the union. The cost is bounded by
$$
 B_Q=10\sum_{q\ge Q}\left(b_q+\frac{\log(2n_q)}{n_q}\right)\longrightarrow0.
$$
For a countable union divide the budget geometrically.

## A probability measure on surviving scales

Let $\kappa$ be the infimum of the measure of relatively open sets in $[0,1]$ meeting all contained copies at scales in $I$. By the compactness argument of [Proposition 2](FiniteGrids.md), this equals $C_0(A)$.

**Theorem.** Suppose $\kappa>0$. For every compact $E\subseteq[0,1]$ of measure greater than $1-\kappa/2$, let
$$
 S=\{t\in I: \exists x,\ x+tA\subseteq E\}.
$$
For every observation schedule above and every such sequence of weights there exists a Borel probability measure $\mu$ supported on $S$ with
$$
 \mu(D)\le h_q
$$
for every level $q$ cylinder $D$ once $B_q<\kappa/2$.

**Proof.** The set $S$ is compact by projection, since any fixed point of $A$ bounds the allowed translations and all point conditions are closed. Start at the first $Q$ with $B_Q<\kappa/2$. No cover of $S$ from these levels can have weight at most one. Otherwise the deletion in the covering theorem together with $[0,1]\setminus E$ would cost less than $\kappa$.

Keep the cylinders meeting $S$, linked by refinement, under an artificial root. On any finite truncation put capacity $h_q$ at each level $q$ node. A unit flow exists. Indeed the maximum flow into a subtree is its node capacity at a leaf and otherwise the smaller of its capacity and the sum of its children's maxima. This is also the minimum weight of a cut meeting all paths through that subtree, by the same recursion. At the root sum over children. Any such cut covers $S$. A diagonal limit gives coherent unit flow on the infinite tree and hence a probability on paths with each node mass at most its capacity.

Map each path to the minimum of the intersection of the nested compact closures of its nodes intersected with $S$, taking the intersection with $S$ before closure. This map is measurable as the limit of the successive minima. At fixed level each ambient cylinder is a finite union of intervals and points, because the observations are linear modulo one on a bounded band. Thus at most three node closures can contain any fixed point, corresponding to approach from either side or membership at that point. The projected mass at any point is at most $3h_q$ at every level, hence zero. Off the countable set of all partition boundaries, the projected point belongs to every node on its path. This proves the asserted bound. $\square$

If a measure universal infinite set exists, it is bounded and some dyadic rescaling has positive $\kappa$ by Proposition 2. For that rescaling the theorem applies, for example with $b_q=1/q^2$. Even after removing any sufficiently small open set, at least $\exp(2^q/q^2)$ different observation histories must then occur among surviving scales at every sufficiently late level, with a single measure realizing the bounds across levels for the chosen schedule. The theorem does not give a cheap cover of the full band for an arbitrary sequence.
