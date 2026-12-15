# Simulating global decisions on the affine arithmetic graph

A fixed table of arithmetic tests can imitate a coloring chosen with full knowledge of an interval. The imitation preserves the frequencies of **all** bounded neighborhoods to prescribed accuracy. Even when the objective couples unboundedly many neighborhoods through a zero-error code, a table suffices for approximate optimization. The [capacity theorem](Capacity.md) treats that case.

We use V. Vojdanovski, [Ordinary Chowla correlations of all orders](https://hexagonmath.org/2612.02033v2), Theorem 1, under its primitive Dirichlet GRH premise, with periodic weights and squarefree masks. No rate is needed.

## 1. Geometry and statements

Fix finitely many rational affine maps $s(x)=a x+b$ with $a>0$. On $[N]=\{1,\ldots,N\}$ draw an edge of type $s$ from $n$ to $s(n)$ whenever the latter belongs to $[N]$. Distance ignores orientations. Keep edge types, loops and directions as data. Mark each vertex by

* $\lambda(n)=(-1)^{\Omega(n)}$, counting prime factors with multiplicity, and $Q(n)=\mu(n)^2$, the squarefree indicator,
* any fixed finite list of residues and rational interval tests on $n/N$.

This includes Möbius since $\mu=Q\lambda$. Degrees are bounded independently of $N$.

**Theorem A (simultaneous matching).** Put $y_N=\log\log(N+16)$ and take independent fair signs $\xi_d$ indexed by positive integers. Write $r_N(n)$ for what remains after removing all prime factors at most $y_N$ from $n$. Replace only the mark $\lambda$ by

$$
 L_N(n)=\lambda(n/r_N(n))\,\xi_{r_N(n)}.
$$

Almost surely there are permutations $\pi_N$ of $[N]$ which match all marks at all but $o(N)$ vertices and satisfy $\pi_N(s(n))=s(\pi_N(n))$ at all but $o(N)$ existing edges of each type. One sequence of permutations works simultaneously for **every fixed** positive-slope rational affine map, modulus and rational interval. In particular $|\pi_N(n)-n|/N$ tends to zero in probability for uniform $n$. Independence between cutoffs is unnecessary.

Independent signs at every integer would break $\lambda(2n)=-\lambda(n)$ on a positive density of edges. The shared sign on each remaining factor avoids this problem.

A **table** is a finite decision rule, fixed as $N$ varies, using residues of $n$, rational affine inequalities in $n,N$ and tests of $\lambda$ and $Q$ on positive integer values of fixed positive-slope rational affine functions of $n$. Integrality and positivity can be tested first. Arguments may lie outside $[N]$.

**Theorem B (finite decisions).** Fix a finite additional color alphabet and a radius $R$. For each coloring form the probability vector of rooted, marked and colored radius-$R$ balls at a uniform vertex. Let $K_N$ be the set of these vectors.

1. $K_N$ converges in Hausdorff distance in total variation to a compact convex set $K$.
2. $K$ is the closure of the limiting vectors of tables. Given $\varepsilon>0$, a **finite list** of tables suffices to approximate every coloring of every sufficiently large interval within $\varepsilon$. The table can be chosen after seeing the coloring.
3. For rational input, $K$ has computable finite rational polytope approximations with certified Hausdorff error. This gives no effective threshold in $N$.

Local convergence implying edit convergence in hyperfinite graph families is part of the theory of [Newman and Sohler](https://doi.org/10.1137/120890946). We give a direct partition proof. The arithmetic issues are to identify the correct shared signs and produce both the partition and its component decisions from the same arithmetic marks.

## 2. Finite observations

For finitely many positive-slope rational affine forms in the root $n$, split into progressions clearing all integrality conditions. On each progression write the integral forms as $A_i t+B_i$. Ignore a bounded initial segment where necessary. Group proportional forms. In each group divide out the positive gcd of the two coefficients to write the forms as $d_i F(t)$ with the same primitive integral form $F$. Their Liouville signs are $\lambda(d_i)$ times one sign. Across distinct groups the latter signs are independent fair signs in the limiting law, independent of all squarefree tests and fixed residue data.

Indeed expand sign indicators in products. Every nonconstant monomial has average zero by the affine theorem with the prescribed squarefree masks, expanding complements by subtraction. The constant term has an elementary limit. Testing only prime squares up to a prime cutoff $B$ gives periodic masks. For $p>B$ larger than all slopes a form loses at most $T/p^2+1$ arguments on $1\le t\le T$, and only $p=O(\sqrt T)$ matter. The upper limiting loss per form is at most $\sum_{j>B}j^{-2}\le 1/B$. Rational affine inequalities split the interval into subintervals with rational limiting lengths, so the same computation applies by differencing cutoffs. This effectively approximates limiting laws for all tables, fixed balls and finite comparisons of affine images.

For the random field the same limiting law holds almost surely. Within a proportional group all $d_i$ eventually have only small prime factors. Between two distinct groups a coincidence of remaining factors forces the two values to have a ratio of two $y_N$-smooth integers at most $C N$. There are $N^{o(1)}$ such integers, since there are at most $y_N$ primes and each exponent has $O(\log N)$ choices. For each ratio there is at most one root by nonproportionality. Outside these exceptional sites the expectation follows the independent group rule exactly. Changing one $\xi_d$ affects at most $N^{o(1)}$ roots for a fixed observation, by the same smooth count and injectivity. The bounded differences inequality for at most $O(N)$ independent signs bounds the probability of any fixed positive deviation in frequency by $2\exp(-N^{1-o(1)})$. Summability and countable intersection give simultaneous convergence for every fixed observation. The random-field calculation itself is unconditional.

## 3. Cutting few edges

Include inverse maps in a finite symmetric list $S$. For every $\eta>0$ there is a finite nonempty set $F$ of positive-slope rational affine maps with

$$
 |Fs\mathbin{\triangle} F|\le \eta |F|\qquad(s\in S).
$$

Take slopes $a$ given by a box of exponents $[-m,m]$ on the primes of the slopes in $S$. Multiplication by a prescribed slope loses a fraction tending to zero at the faces. After fixing this box choose a common denominator $D$ for all $a b_s$, where $b_s$ is the translation part of $s$. Take translations $j/D$, $|j|\le M$. Right composition translates that index by a bounded integer for each slope. Large enough $m$ then $M$ give the claim, also for an empty prime set.

Give independent continuous uniform priorities to the rational points in $\bigcup_{n\le N}F(n)$, where $F(n)=\{f(n):f\in F\}$. Send each $n$ to its lowest priority point. Partition into fibers, keeping all edges internal to each fiber. Each part has size at most $|F|$ by injectivity. On an edge $n\to s(n)$ the two candidate lists are $F(n)$ and $(Fs)(n)$. Apart from finitely many roots where different maps agree, the probability of a cut is at most $\eta$, since the least point of the union is uniform. The expected number of cut edges divided by $N$ is at most $|S|\eta+o(1)$.

Determine the entire part of $n$ by testing candidates $g^{-1}f(n)$ with $f,g\in F$, retaining only those in the interval with the same winner. All list intersections are finite comparisons. The expected frequency of each marked part type counted by vertices has a limit given by Section 2 and finite random orderings. It is the same for both models. Each priority can affect only boundedly many root tests, again by injectivity of the finitely many maps. Bounded differences therefore gives partitions realizing all expected frequencies and cut densities up to $o(1)$ simultaneously, conditional on any realization of the marks having the stated limiting observations.

Match as many entire parts of each isomorphism type as possible in the two partitions. Vertex frequencies determine part counts after division by part size, so only $o(N)$ vertices remain unmatched. Complete the bijection arbitrarily. Only cuts and edges incident to unmatched vertices can fail. Let $\eta$ tend to zero by a diagonal choice, also enlarging the list of maps and marks along an enumeration. Interval tests for a fixed fine grid give the displacement assertion. This proves Theorem A.

## 4. A deterministic partition and all its colorings

Replace each point's priority by $b$ fair bits, breaking ties by numerical point. For lists of size at most $2|F|$ the probability of any tie is at most $2|F|^2 2^{-b}$. We can implement these bits arithmetically for the finite tests needed here.

Choose a common positive denominator multiplier $D_0$ so $D_0 f(n)$ is integral for $f\in F$ and integral $n$. At point $z$ use the signs

$$
 \lambda(D_0 z+c_j), \qquad 1\le j\le b,
$$

with an arbitrary default at nonpositive arguments. In any fixed finite inspection the queried points are rational affine forms $z=h(n)$ of positive slope. Identify identical forms. Choose positive integers $c_j$ successively so the bit forms have distinct roots from each other and from every original sign form inspected. Indeed for two different $h$ at the same bit their roots coincide for at most one choice of $c_j$ (or never for equal slopes), and a previously chosen root also forbids at most one choice. These comparisons survive restriction to any progression. All queried priorities are at candidates of actual interval vertices, so integrality holds. Isolated coincidences affect only finitely many roots. Section 2 gives exactly the independent bit law in the limiting observation. The *same point* receives the same bits wherever inspected.

Use this for complete part inspection and the edge tests in Section 3. The deterministic partition has limiting cut density at most

$$
 \delta=|S|(\eta+2|F|^2 2^{-b}).
$$

Let $w_T$ be the limiting vertex mass of each uncolored part type $T$ with original marks and induced edges. For a coloring $c$ of $T$, let $v(T,c)$ be the ball vector computed inside the part with uniform root. Form the polytope

$$
 P=\sum_T w_T\,\operatorname{conv}\{v(T,c): c\text{ colors }T\}.
$$

The sum takes one vector from each scaled convex hull and adds them. The finite-interval polytopes with empirical weights converge to $P$. Their points are realizable on the cut graph up to $o(1)$ by rounding the numbers of copies assigned each coloring, with bounded absolute rounding cost per type. Conversely every cut coloring gives such a point. Restoring an edge changes only balls rooted within distance $R$ of its ends. With $\Delta$ a degree bound and $C_R=2\sum_{j=0}^R(1+\Delta)^j$, we have

$$
 \limsup_N d_H(K_N,P)\le C_R\delta .
$$

Arbitrarily small $\delta$ gives a Cauchy sequence of compact sets and the limit is convex by approximation. Rational weights within any required error follow from Section 2.

Finally order each part numerically and choose the first isomorphism to its fixed representative in lexicographic order. To implement a mixture of colorings, use extra bits at the least vertex of the part. These are signs of that vertex plus new integer offsets. Apply the same finite root avoidance, including all priority forms and all possible least vertices in the inspection. The extra bits are independent of the inspected partition and marks in the limit. Dyadic mixtures to arbitrary accuracy follow, with consistent choices across a part. Each vertex computes its color by a table. Restoring edges changes the vector by at most $C_R\delta$ in the limit. A finite net of mixtures and arbitrarily small $\delta$ prove Theorem B.

Conversely, matching as in Theorem A even just for successor and the sign mark forces ordinary shift Chowla. Transport any fixed word along matched paths, discarding the vanishing fraction meeting errors. The random model has fair word frequencies by Section 2, hence so does the original sequence.
