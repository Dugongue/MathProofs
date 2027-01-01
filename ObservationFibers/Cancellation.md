# Canonization and finite cancellation in the same velocity trace

Excite a nonempty finite set $S$ of horizontal velocity fields with equal positive amplitudes, using the unit coefficient vector $|S|^{-1/2}\mathbf1_S$. Observe only the vertical velocity at the origin for the unforced incompressible Navier–Stokes equations on $\mathbb R^3$ at viscosity one. Write $v_x(t)$ for this observation from coefficient vector $x$.

Call an input admissible if

$$
v_x(t)=O(t^{-2})\qquad(t\to\infty).
\tag{1}
$$

Identify admissible inputs by their initial trace,

$$
x\sim y\quad\Longleftrightarrow\quad
v_x(t)-v_y(t)\longrightarrow0\qquad(t\downarrow0).
\tag{2}
$$

Write $x\simeq y$ if they can be joined by a norm-continuous path of **real unit vectors** satisfying (1) and staying in the same class of (2). Allow all retained fields along the path. A canonical form for either relation returns an equivalent finite excitation and is constant on each class.

**Theorem.** There is one fixed countable sequence of initial fields with the following properties. Some fields come in pairs marked by binary strings $q$. For any decision oracle $A$ retain member $A(q)$ in each such pair and all unpaired fields. All complexity statements below are relative to $A$.

* Admissibility is decidable in polynomial time. Both equivalence relations have finite classes on finite excitations. Each real fiber of (2) through such an input is compact and contained in a finite-dimensional coordinate space.
* The relation $\sim$ has a polynomial-time complete invariant. A polynomial-time canonical form exists **exactly when $\mathsf P^A=\mathsf{NP}^A$**.
* The relation $\simeq$ is $\mathsf{PSPACE}^A$-complete, already between singleton excitations. A polynomial-time canonical form exists **exactly when $\mathsf P^A=\mathsf{PSPACE}^A$**.
* For each integer $d\ge2$ there are polynomial-time recognizable lists $L_d,R_d$ of admissible finite excitations. They have equal size in each path component. Pairing $d$ tagged copies of $L_d$ with $d$ tagged copies of $R_d$ inside the components takes polynomial time in both directions. Removing the tags is possible in polynomial time **exactly when $\mathsf P^A=\mathsf{PSPACE}^A$**.

For either relation, returning an equivalent excitation of minimum cardinality has the same polynomial-time threshold as canonicalization. Even a factor $h^{1-\epsilon}$ approximation to that minimum for some fixed $0<\epsilon<1$ has exactly that threshold, where $h$ is the input cardinality. Approximate outputs need not be constant on a class.

In fact, write $aL+bR$ for a disjoint union of tagged copies with $L=L_d,R=R_d$. For any fixed nonnegative integers $a,b,c,e$, a component-preserving bijection

$$
aL+bR \longleftrightarrow cL+eR
$$

computable in polynomial time in both directions exists exactly when

$$
a+b=c+e\quad\text{and}\quad
\big(d\mid a-c\ \text{ or }\ \mathsf P^A=\mathsf{PSPACE}^A\big).
\tag{3}
$$

The bijection may make arbitrary jumps within a component. Every component used here is finite on the lists. This is a component-preserving version of the cancellation question in [Grochow, *Polynomial-Time Axioms of Choice and Polynomial-Time Cardinality*, Question 4.38](https://arxiv.org/abs/2301.07123).

Use sorted lists of distinct field names with self-delimiting binary encodings. Given in advance any nondecreasing unbounded positive integer function $g$ computable in polynomial time on unary input, the construction can bound all equivalent name lengths by $(m+2)^{g(m+2)}$ for every sufficiently large input length $m$. Length here means total encoding length. The large inputs used in the proof contain many distinct fields. Even their individual field names have polynomial length in the underlying block parameters.

## 1. Two systems of equations

Use the construction of [Two ends of one observation, §§2–3](../CubicChainsAndFluidTraces/TwoEnds.md) in the following form. Partition the coordinates into finite blocks $B$. Use as the short-time quadratics

$$
I_B(x)=\sum_{i\in B}x_i^2 .
$$

Use any countable list of homogeneous quadratic equations, each involving finitely many coordinates, for the long-time zero test. Then (2) means precisely equality of $I$, and (1) means that all the equations hold.

For clarity, in the short-time construction repeat every block equation with its own fixed positive multiplier, as small as necessary. A nonzero difference recurs on plateaux with a fixed nonzero oscillation by [the trace formula, §§4–6](../CubicChainsAndFluidTraces/Trace.md). In the long-time construction use just the periodic part of [the quadratic realization, §§1–4](../OneCubicAndOneSensor/Sensor.md), with no additional annular tests. After the two data maps are added, the estimates of Two ends give a periodic term in log time times $t^{-13/10}$ with error $O(t^{-2})$. Its Fourier coefficients are nonzero multiples of the specified equations. A nonzero periodic part violates (1). The same reasoning permits replacing (1) everywhere by $v_x(t)=o(t^{-3/2})$.

Thus the map from the real coefficient space $\ell^2$ is linear and bounded above and below into $L^2$, with arbitrarily small norm into $B^1_{2,\infty}$. The fields are smooth off the origin. Every unit input gives a global solution smooth at positive times, and its free heat velocity has identically zero vertical component.

We first explain how to put a finite bipartite graph into each block. Give each vertex $s$ a disjoint nonempty bundle of coordinates of size $H_s$, with one distinguished coordinate $x_s$. Impose equality of all coordinates in the bundle by squaring linear differences. For every two distinct nonadjacent vertices of the same block impose

$$
x_s x_{s'}=0 .
$$

Interactions between different blocks impose no conditions. A vertex may require a finite list of oracle answers. For each required answer use a separate coordinate in its bundle, paired with an additional coordinate forced to zero by a square equation. The bundle member has the label of the required bit. Both coordinates are in the same block. Hence the vertex survives exactly when **all** its answers are correct. Pairing and equations are fixed before the oracle is supplied.

An admissible finite excitation consists in each active block of one whole surviving bundle or the two bundles of an edge, since a bipartite graph has no triangle. A real vector at fixed positive block mass is described in the coordinates $\sqrt{H_s}x_s$ by a union of circles on the edges and the signed coordinate vertices. The radius is the square root of the block mass. Our surviving graphs have no isolated vertices. Within one graph component the circles connect all choices, including opposite signs. Different components give disjoint compact sets and cannot be joined. Consequently

$$
x\simeq y\quad\Longleftrightarrow\quad
I(x)=I(y)\text{ and the graph components agree in every active block}.
\tag{4}
$$

Indeed zero-mass blocks cannot participate in a path, and the positive blocks give a finite product. This proves the compactness and finiteness assertions. On a finite excitation $S$ with coefficients $|S|^{-1/2}\mathbf1_S$, the invariant is the list of fractions $|S\cap B|/|S|$.

## 2. A three-valued function

Fix a deterministic oracle machine deciding a $\mathsf{PSPACE}^A$-complete language uniformly in $A$. One can use acceptance of a space-bounded deterministic oracle machine with the space bound in unary, counting the query tape. Simulate it up to its configuration bound, rejecting if no decision occurs. The simulation uses polynomial space, and including a fixed machine and its polynomial bound gives completeness.

There is a single polynomial-space trit $h^A(z)\in\{0,1,2\}$ with the two properties below.

1. On inputs of one type it takes only values zero and one, and testing for zero there is $\mathsf{PSPACE}^A$-complete.
2. If a polynomial-time oracle procedure gives a trit different from $h^A(z)$ on every $z$, then $\mathsf P^A=\mathsf{PSPACE}^A$.

Use the complete decision problem for the first type. For the second, on an input $x$ to the complete machine let $C(t)$ be its configuration at time $t$, keeping halting states stationary. Use a fixed polynomial bit length $p$ for this input, so $2^p$ steps suffice. Ask about the concatenation $C(u)C(v)$ at two binary times up to $2^p$, supplying three distinct candidate prefixes of the same length at most $2p$. Return the index of the correct prefix if present and zero otherwise. Use zero on malformed inputs. This defines a polynomial-space function.

An avoiding procedure produces a list of at most two possible concatenations containing the true one. Starting with the empty prefix, extend the surviving prefixes by both bits. While more than two remain, present three distinct ones and delete the indexed candidate. This never deletes the truth. Repeat to full length.

To find the final configuration, solve an interval starting with a known left configuration. For a unit interval take one step. Otherwise obtain the list for the midpoint and right endpoint. If both possible midpoints agree, or the list has one entry, solve just the right half. If the midpoints differ, solve just the left half. Its answer selects one entry, which gives the right endpoint. Starting with $[0,2^p]$ this makes only one recursive call per level and uses polynomial time. This proves property 2.

## 3. Finite regular graphs with three possible partitions

Fix $z$, $d\ge2$ and a positive integer $T$ to be specified later. In this section a pair of vertices always means a right vertex followed by a left vertex. Within each pair put $d-1$ parallel edges, and between successive pairs put one edge from left to right. Parallel edges just supply tags. Adjacency in §1 ignores multiplicities.

For $i,j\in\mathbb Z/d\mathbb Z$ use three partitions of the $d^2$ labels,

$$
\pi_0(i,j)=i,\qquad \pi_1(i,j)=j,\qquad
\pi_2(i,j)=i+\mathbf1_{\{j=0\}}\pmod d .
\tag{5}
$$

The graph has left and right centers, with $d$ paths between corresponding centers. We want the $d$ paths at a particular left center $r$ to carry, in their middle sections, precisely the labels with $\pi_{h^A(z)}(i,j)=r$. Computing one graph edge must cost only polynomial time, regardless of the time needed to evaluate $h^A$.

### A reversible sequence

Use $m_0$ bits for a configuration of the machine for $h^A(z)$ and let $F$ be its single-step update, with stationary halting configurations and fixed defaults on invalid states. One step uses at most one oracle answer, with query determined by the current configuration. A sequence of invertible operations with clean work registers implements

$$
(U,V)\longmapsto (U,V\mathbin{\oplus}F^{2^k}(U)).
$$

For $k=0$ use this involution directly. For $k>0$ take a fresh zero register $W$, apply level $k-1$ from $U$ into $W$, apply it from $W$ into $V$, and undo the first application. The temporary space is restored. This recursive simulation uses one extra register per level and $3^k$ operations, each accessible by binary position in polynomial time by descending the three subblocks and reversing when needed. This is the recursive method of [Bennett](https://doi.org/10.1137/0218053).

Use level $m_0$, apply the following permutation to a separate arm label $(r,j)$ controlled by the trit in the output register, then undo the entire computation.

$$
(r,j)\longmapsto
\begin{cases}
(r,j)&0,\\
(j,r)&1,\\
(r-\mathbf1_{\{j=0\}},j)&2 .
\end{cases}
$$

An invalid control selects the identity. Call the full sequence $W_z$. Its length is $2\cdot3^{m_0}+1$. On the clean initial state $c_*$, with the initial configuration loaded and the remaining registers zero, the new arm label $(i,j')$ satisfies $\pi_{h^A(z)}(i,j')=r$. On **every** initial register string $c$, all computation registers return to $c$ and the arms undergo a permutation depending only on $c$. This last fact uses invertibility of individual operations even with arbitrary scratch contents.

### The graph

Use every computation register string $c$, including $c_*$. For every $c,r$ take a left center and a right center. Connect them by $d$ paths indexed initially by $(r,j)$. Each path contains the following successive pairs.

* The forward part has one pair for every prefix length of $W_z$, including zero and the full length. Its label is the prefix length and the **current** registers and arm.
* The middle part has $T$ pairs at positions $1,\ldots,T$, with the restored registers $c$ and the permuted arm.
* The return part runs through all prefix lengths of the inverse sequence starting from the permuted arm, with the analogous current-state labels.

Connect the left center to its first right vertices and the last left vertices to the right center. To implement transitions between consecutive prefix lengths, insert one extra pair per step, labeled by the state before that step and, for an oracle step, a proposed answer bit. For an oracle query include both versions and require the indicated answer for each version, as in §1. Connect the pair on one side to the given state and on the other to its update under that answer. No answer is required on ordinary steps. Use these extra pairs in both the forward and return parts.

At every prefix length **every** current state and arm occurs once, since the prefix acts bijectively. Thus this description is a finite table independent of $A$ before permissions, with polynomial-time local rules afterwards. One need never recognize a state as reachable from a particular center to test validity. At an oracle step the queried register is unchanged by the exclusive-or update, so the predecessor also needs just one lookup. Each surviving vertex has degree $d$. Number the parallel edges consistently at their two ends, using the last port for the single continuation and the arm index at each center. The two directions of the resulting port correspondence are polynomial-time local operations.

Each component has two centers and $d$ paths as claimed. In particular the forward part including its left center has left excess one. For $c_*$ the middle labels in each component are given by (5). Each paired vertex has one single continuation and $d-1$ edges to its partner, while each center has $d$ distinct neighbors. The graph is finite even before taking a component.

## 4. Which blocks and how many fields

For $n=|z|\ge1$ put

$$
f(n)=\min(n,\lfloor g(n)/8\rfloor),\qquad T=(n+2)^{f(n)} .
$$

Use all blocks $(z,d,k)$ with $d\ge2$, $0\le k\le f(n)$. Each block contains disjoint copies of the graph of §3 as follows.

* There is always the base copy. Give it a base multiplicity $H=(n+2)^k$.
* When $k>0$ is even, also include copies indexed by accepting transcripts of a fixed $\mathsf{NP}^A$-complete verifier on $z$, with guessed oracle answers. The verifier may be universal nondeterministic acceptance within a unary time bound. Its running time and the lengths of all transcripts are bounded by a fixed polynomial in $n$, independently of $A,d,k$. Check the computation with the proposed answers, and require the entire answer list at **every vertex** in this copy. Give each such copy base multiplicity one plus the number of queries in its transcript.

The second instruction includes syntactically accepting transcripts in the initial table. Exactly the honest ones survive, by the bundle requirement. There is also a possible single answer condition from the inserted pairs of §3. Handle that condition directly. At an oracle transition in the graph pair the **distinguished coordinates** of the two proposed versions directly on each side, keeping the one with the answer bit. All other coordinates of a version, including those for transcript checks, are tied to that distinguished coordinate. Thus this last test requires no increase of the base multiplicity. Before applying permissions the two versions are separate vertices with distinct bundles.

For each vertex $s$ of a copy the bundle size, subject to one change for odd $k$ below, is

$$
H_s=H
\begin{cases}
1&\text{left center or forward part},\\
t&\text{middle position }t,\\
T&\text{return part or right center}.
\end{cases}
\tag{6}
$$

In a transcript copy use the first available positions after the distinguished coordinate for its query checks. All additional coordinates used as forced-zero partners belong to the block but do not count in $H_s$. There is no other deletion.
For odd $k$ make a single change at the left centers with $r=0$. Give each such center size one. Between it and each first right vertex insert a chain of $H$ additional right-left pairs, with the same edge multiplicities as in §3, of bundle sizes $1,2,\ldots,H$ on the successive pairs. Label them by the initial center and arm and the binary position. They precede all register operations. Thus on a component from an initial center with $r=0$ the minimum excitation size in this block is one, whereas for $r\ne0$ it is $H$. Each new pair has zero effect on the side imbalance. In all blocks adjacent bundle sizes differ by a factor of at most two.

Use ordinary delimited names with $d,k$ in unary, $z$, the copy description, the part and side, the state and arm where applicable, the position and the within-bundle number. Use binary for positions and within-bundle numbers. Require canonical encodings, using one bit to distinguish a forced-zero partner if needed. All field names and all block computations on individual labels have polynomial size or time in $n+d$, since $\log T=O(n\log(n+2))$. When parsing input lists, test bundle completeness by comparing the number of distinct valid positions with the binary size in (6). Check required bits, nonadjacency exclusions and the at-most-two-vertices condition by the local graph rules. This proves polynomial-time admissibility. The procedures on whole bundles that follow an edge and write the adjacent bundle take polynomial time by (6).

A list of bit length $m$ activates at most $m$ blocks with $n,d\le m$. Any equivalent list uses only those blocks and at most two bundles per block. Each bundle has at most $\mathrm{poly}(m)T^2$ names in its own block, each of polynomial length. Since $T^2\le(m+2)^{g(m+2)/4}$, the asserted relative length bound follows for sufficiently large $m$.

## 5. The two canonization thresholds

Ordinary equivalence has the polynomial-time complete invariant $I$ from §1. If $\mathsf P^A=\mathsf{NP}^A$, testing for an admissible equivalent list of a given length at most the input length with a prescribed prefix takes polynomial time. Indeed guess the list and verify it. Determine first the minimum length, then the least representative bit by bit.

For the converse suppose an ordinary canonical form has output length bounded by $C(m+1)^b$ on inputs of length $m$. Fix $d=2$. For any positive even $k$, on accepted $z$ the block contains a short admissible excitation from a transcript copy, using just one left center bundle. Its total bit length is bounded by $(n+2)^c$ for a constant independent of $k\le f(n)$. Every excitation supported on that block alone has the same invariant. Choose a fixed even $k>bc+1$. Eventually $k\le f(n)$, and the canonical form of the base left center bundle has length less than $(n+2)^k$ on accepted inputs by comparison with the short excitation. On rejected inputs no transcript copy survives, and every admissible equivalent list contains at least $(n+2)^k$ fields. The base bundle is writable in polynomial time for this fixed $k$. This decides the complete language, with finitely many small inputs handled separately. This use of a fixed exponent chosen after the output clock follows the length argument in [Canonization, §7](../CubicChainsAndFluidTraces/Canonization.md).

The ordinary approximation assertion follows from the same blocks. Use a fixed even $k$ with $k\epsilon>c$ and input the base left center of size $h=(n+2)^k$. On an accepted input the approximation returns at most $h^{1-\epsilon}(n+2)^c<h$ fields, whereas on a rejection every output has at least $h$ fields.

For path equivalence, given a surviving vertex compute its left center in polynomial space by undoing prefix operations, or using the whole inverse program at a middle position. The current state and a binary position counter suffice. The center, copy and block identify its component. This proves the upper bound by (4). To see hardness take $d=2,k=0$, the clean left center $r=0$ and the first middle right vertex with clean registers and arm $(0,1)$. Both are singleton excitations by (6). For the decision type of §2 their path equivalence says exactly $h^A(z)=0$, by (5). This proves completeness.

To prove the path approximation assertion take instead $k=1$ and the same first middle right vertex of the base graph, now with $h=n+2$ fields. This block exists for all sufficiently long inputs. For a many-one reduction the finitely many shorter inputs can be mapped to fixed positive or negative examples, since the complete decision problem can include arbitrarily long trivial acceptances and rejections. Its component reaches a singleton at the left center exactly for trit zero on the decision type. Otherwise the minimum is $h$ by (6) and the odd-$k$ rule. The input is writable in polynomial time and any stated approximation must return fewer than $h$ fields precisely in the first case. In fact on these inputs even deciding whether any decrease is possible is $\mathsf{PSPACE}^A$-complete.

A polynomial-time path canonical form decides path equivalence by comparing outputs. Conversely the shortest and then first path representative is obtainable in polynomial space by enumerating lists up to the input length. If $\mathsf P^A=\mathsf{PSPACE}^A$, its length and bits can therefore be recovered in polynomial time. This proves the second threshold.

For both minimization upper bounds restrict the search to cardinality at most that of the input. Each such equivalent list has polynomial bit length because the active blocks are fixed and individual names there have polynomial length. First minimize cardinality, then encoding length, then the encoding in lexicographic order. For ordinary equivalence use the preceding nondeterministic tests with an extra cardinality constraint. For path equivalence use polynomial-space enumeration as above. These searches also give canonical forms.

## 6. Cancelling copies inside the components

For fixed $d$ take $L_d$ and $R_d$ to be all excitations of exactly one surviving vertex bundle on the indicated side in blocks of width $d$. Thus each is polynomial-time recognizable. Each component meeting the lists contains equally many vertices on both sides, because its two centers are opposite and all its remaining vertices are paired. Consequently $a+b=c+e$ is necessary in (3).

The port correspondence pairs $dL_d$ with $dR_d$ along edges. This proves sufficiency for $d\mid a-c$ by leaving common copies untouched and exchanging groups of $d$. If $\mathsf P^A=\mathsf{PSPACE}^A$, one can instead pair a single copy. In each component use the path leaving its left center on arm $j=0$. Match along every single continuation edge on this path, including the two edges at the centers. On the other paths match the two vertices of each pair. Determining which path contains a given vertex takes polynomial space by the inverse computation in §5, hence polynomial time under the assumption. The matching then uses a local edge in either direction. This proves sufficiency in full.

Suppose now there is a polynomial-time component-preserving bijection with polynomial-time inverse as in (3), with $a+b=c+e$ and $d\nmid a-c$. Fix an arbitrary sufficiently long input $z$ of §2. Work in block $(z,d,0)$, with clean computation registers at the centers. Call the left centers and forward parts the interior. In each component the number of source elements over the interior minus the number of target elements there is $a-c$, by the left excess one.

All interior excitations have polynomial bit length in $n$ by (6). Thus a fixed polynomial $B(n)$ bounds the lengths of their images and inverse images, including tags. For large $n$, $T>B(n)$ since $f(n)\to\infty$. No interior element can be paired directly to the return part or right center. Every pair crossing the interior boundary has its outer endpoint at a middle position $t\le B(n)$, since the encoding contains at least $t$ fields there.

For each arm label $(i,j)$ enumerate those first $B(n)$ middle positions with restored clean registers, on both sides with all relevant tags. Their actual names can be written without knowing $h^A(z)$. Compute the integer

$$
w_{ij}=
\#\{\text{outer targets with preimage in the interior}\}
-
\#\{\text{outer sources with image in the interior}\}.
$$

The interior is recognized in these tests just by its part label. Component preservation ensures all tested partners belong to the correct component, so no intermediate register calculation is needed. The enumeration and calls take polynomial time. Pairs entirely inside consume one source and one target. All crossings have been counted, even if the bijection jumps between different paths of the component. Therefore

$$
\sum_{\pi_{h^A(z)}(i,j)=r}w_{ij}=a-c
\qquad\text{for every }r .
\tag{7}
$$

No integer matrix satisfies (7) for all three partitions. Subtracting the ordinary and shifted row equations forces $w_{r,0}=w_{r-1,0}$ for all $r$. The first column sum would then be divisible by $d$, contrary to $d\nmid a-c$. Returning any failing partition gives a polynomial-time trit different from $h^A(z)$. Finitely many shorter inputs can be treated separately. Section 2 forces $\mathsf P^A=\mathsf{PSPACE}^A$, proving necessity.

The large middle positions make the counting argument possible in finite components. They are ordinary finite excitations with short individual field names, and every step in the tagged correspondence changes their number of fields by at most a factor of two. The complexity assertions refer to these explicit lists. They impose no cost model on measurements of the fluid and decide neither class equality.
