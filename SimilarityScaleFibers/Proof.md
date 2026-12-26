# Rough scale choices and large fibers for a single infinite pattern

Let $a_i$ be distinct nonzero real numbers tending to zero. For compact $E\subset[0,1]$ put

$$
I(E)=\{(x,t):t\ne0,\ x\in E,\ x+a_i t\in E\ \text{for every }i\},
\qquad S_E(x)=\{t:(x,t)\in I(E)\}.
$$

The center condition follows from closedness. We retain it for measurable modifications. Write $\pi_0(x,t)=x$ and $\pi_i(x,t)=x+a_i t$.

The question of [Erdős](https://www.erdosproblems.com/120) asks for a positive-measure host with **empty** incidence set. We study how far one can go by excluding families of copies that admit short descriptions across centers. We also show why such exclusions alone do not suffice. Even for the geometric sequence, one host can exclude every Lipschitz choice on every positive-measure domain while offering almost every surviving center a set of choices arbitrarily close to length in the Hausdorff gauge scale.

## 1. Statements

A bounded subset of the plane has finite upper one-dimensional Minkowski content here if at most $C2^r$ dyadic squares of side $2^{-r}$ meet it, for every integer $r\ge0$. We use a half-open partition. A gauge $g$ is nondecreasing, positive at positive radii and tends to zero at zero.

**Theorem A.** Given any such sequence and $\eta>0$, there is a compact $E\subset[0,1]$ with $|E|>1-\eta$ having the following properties.

1. For **every** Lipschitz function $f$ on any subset of the line, the centers with $(x,f(x))\in I(E)$ form a null set. In particular there is no scale choice of bounded variation on a positive-measure set.
2. Every $S_E(x)$ has length zero, with no exceptional center.
3. After seeing $E$, specify any countable collection of bounded sets of finite upper one-dimensional Minkowski content in the parameter plane. One further open deletion of arbitrarily small length eliminates every copy in their union. This includes families without rectifiable parametrizations.

There is a quantitative version of 3 below allowing the covering constant to grow. All three exclusions pass from a subsequence to the original pattern. Thus the exclusion statements apply to arbitrary bounded infinite patterns after centering at an accumulation point. Unbounded patterns cannot lie in a bounded host.

**Theorem B.** Suppose at most $K$ magnitudes, counted with multiplicity, lie in each dyadic annulus $[2^m,2^{m+1})$, $m\in\mathbb Z$. Given **any prescribed gauge** with $g(r)/r\to\infty$, the host in Theorem A can simultaneously satisfy

$$
\mathcal H^g(S_E(x)\cap(0,\rho))=\infty
\quad\text{for almost every }x\in E,\quad\text{for every }\rho>0.
$$

The same infinite-measure conclusion holds for each measurable null modification, with an exceptional set allowed to depend on the modification. More precisely, at almost every surviving center there are finite nonzero measures on arbitrarily small positive scale bands, giving zero mass to the removed outcomes, with interval masses $o(g(r))$ uniformly on intervals of length $r$. Hausdorff measure can be taken as outer measure. A prescribed countable list of gauges is allowed. By including $r^{1-1/m}$ for every integer $m\ge2$ we get Hausdorff dimension one in these fibers. In particular a countable cover as in A.3 is impossible here. Indeed for a family with at most $C2^r$ occupied squares the integral over centers of the number of occupied squares above the center at depth $r$ is at most $C$. Fatou gives finite lower limit almost everywhere, hence finite fibers there.

For instance $a_i=2^{-i}$ and $a_i=2^{-2^i}$ both qualify. One can take a logarithmic correction of any fixed iterated depth, or a slower divergent correction chosen in advance. **Theorem C.** The same infinite-measure conclusion holds for each $E\cap F$ of positive length, including any subsequent null modification, where $F$ is a compact subset of the interval chosen **after** $E$ and, for some $\epsilon>0$,

$$
\sum_{m\ge1} m^\epsilon |(F+[-2^{-m},2^{-m}])\setminus F|<\infty.
$$

For example one can delete infinitely many arbitrary open intervals of lengths bounded by $C j^{-1-\delta}$ in some enumeration, $\delta>0$. Indeed each contributes at most $\min(C j^{-1-\delta},2^{1-m})$ to this exterior layer, and the two outside endpoints cost at most $2^{1-m}$ together. Splitting at $2^{m/(1+\delta)}$ gives exponential decay. Only the extra set $F$ is required to satisfy the series bound.

The approach starts from local tests on centers and the distinction between fixed scales and fixed centers in [OpenAI Codex and Cinna Davis, *Copies of the doubly exponential pattern after positive-measure deletions*](https://github.com/1337isnot1337/solved-conjectures/blob/c807a67a94f3b0527ec3318662dbceffe557429a/research/erdos-similarity/DELETIONS.md). The mechanism here uses random physical cells. A count of occupied squares and a projection constraint handle families chosen after the host. A normalized product of survival indicators gives large fibers. Its second moments are controlled by counting shared cells, including after projection onto any one row. We prove these statements directly. No formal verification or priority claim is made.

## 2. Meshes and random holes

It suffices to prove both theorems under the annulus hypothesis. For A take a subsequence decreasing in magnitude by at least a factor of two. For B use the whole sequence. By a fixed rescaling and reordering assume $0<|a_i|\le1$ in nonincreasing order. A fixed change of slope units preserves Lipschitz regularity and the covering condition up to constants. For the gauge conclusion one may use the correspondingly rescaled gauge in the construction. Rescaling can at most double the annulus bound, and we use $K$ for the resulting bound.

Enumerate occupied annuli $[2^{-R-1},2^{-R})$ by strictly increasing integer exponents $R_1,R_2,\ldots$, allowing $R=-1$. There are arbitrarily large $n$ for which

$$
R_n-R_{\lfloor n/2\rfloor}\ge 10\log_2(2+R_n).
$$

Otherwise summing the reverse inequalities along repeated halving gives $R_n\le O(1)+O(\log n)\log(2+R_n)$, impossible since $R_n\ge n-2$.

At stage $j\ge2$ take such an $n=n_j$ as large as needed, with $n_j$ strictly increasing, and set

$$
M=2^{R_n+1},\qquad A=2^{-\lfloor n/5\rfloor},\qquad
p=p_j=400j/n,\qquad q_j=-\log(1-p_j).
$$

Require $p<1/4$. Select one probe in every third occupied annulus between ranks $\lceil n/4\rceil$ and $\lfloor n/2\rfloor$. The resulting list $F$ of indices has size $N\ge n/20$ for large $n$, indices at most $Kn$, and

$$
a_*=\min_{i\in F}|a_i|,\qquad
M a_*\ge(2+R_n)^{10},\qquad
\max_{i\in F}|a_i|\le A .
$$

Distinct selected probes differ by at least $a_*/2$ in absolute distance.

Mark each half-open mesh cell $[k/M,(k+1)/M)$ independently with probability $p$, independently across stages. Use the whole real line. Remove the open interval $((k-1)/M,(k+2)/M)$ for each marked cell. Take $E$ to be the compact remainder in $[0,1]$. Its expected loss is at most $3\sum_j p_j$. This can be made less than $\eta/2$. All other conclusions below will hold almost surely.

## 3. Uniform exclusion after the marks are seen

Work on $D_j=[0,1]\times\{1/j\le |t|\le j\}$. Let $d=2^{-r_j}$ be the coarsest dyadic length at most $1/(8MA)$. Consider all square trees through depth $r_j$ in this band with at most $e^j 2^r$ occupied squares at each depth $0\le r\le r_j$. Ancestors are included. Their number has logarithm at most

$$
C(j+e^j/d).
$$

Indeed the unit squares meeting the band number $O(j)$ and each occupied parent records just four child bits. It is enough to use the union of the terminal squares for each tree.

For a fixed tree let $Z$ be the supremum of the masses of positive Borel measures on its terminal union in $D_j$, supported in the sense of full mass on pairs surviving the current stage in rows $F$, with

$$
(\pi_0)_*\mu\le dx,\qquad
(\pi_i)_*\mu\le (i+1)^2\,dx\quad(i\in F). \tag{1}
$$

Only finitely many relevant marks occur. In a terminal square replace $t$ by its midpoint coordinate $t_0$. This moves each row by less than $1/(4M)$. For any surviving pair the cells containing $x+a_i t_0$ must therefore be unmarked. These cells are distinct by the lower spacing and $|t_0|\ge 1/(2j)$. Integrating in $x$ over the square's horizontal interval and summing gives

$$
\mathbb E Z\le e^j(1-p)^N\le e^{-19j}.
$$

Changing one mark changes $Z$ by at most $3\sum_{i\in F}(i+1)^2/M\le C_K n^3/M$. Indeed restrict any competitor by discarding pairs affected by the new hole. This comparison in both directions requires no maximizing measure. At most $CjM$ marks matter. The bounded differences inequality gives

$$
\Pr(Z>1/j)\le \exp(-c_K M/(j^3 n^6))
$$

for large $j$. Since $1/d<16MA$, taking $n_j$ large in terms of $j,K$ beats the entire tree count with summable error. Thus almost surely all these suprema are at most $1/j$ eventually.

In particular no nonzero finite measure on $I(E)$ obeying (1) for all rows can be carried by a bounded set whose occupied square counts meet these bounds at infinitely many stages. Restrict first to a fixed band away from zero of positive mass. A common finite factor in (1) is immaterial by normalization. One may take closures of bounded sets with finite upper Minkowski content since this multiplies the counts by at most nine. For the quantitative version in A.3 it suffices that the **closures** meet the tree bounds at infinitely many stages, separately for each set.

For a Lipschitz graph on a positive-measure set of successful centers, extend the function to the interval with the same Lipschitz constant and restrict to a measurable positive-measure set of successes in a fixed bounded band. This is possible even for a domain of positive outer measure since the extended graph has Borel success set. Its occupied counts are $O_f(2^r)$. Lebesgue measure on these centers, lifted to the graph, has row densities at most two for all sufficiently late rows, because the maps $x\mapsto x+a_i f(x)$ have lower Lipschitz constant at least $1/2$. Only late rows enter the stage estimate, a contradiction. A function of bounded variation extends from its domain by filling gaps with bounded variation and is Lipschitz on countably many pieces up to a null set. For example use the sets where the variation measure of every centered interval is bounded by a fixed multiple of its length, which exhaust almost every point by differentiation. This proves A.1.

For A.2, fix a grid center $x_0=k/M$ in the unit interval and measure the fraction of $t$ in the stage band for which the cells containing $x_0+a_i t$ for $i\in F$ are all unmarked. Its expectation is at most $e^{-20j}$. Changing one mark affects this fraction by at most $C N/(M a_*)$, by the lengths of the preimages. The sum of the individual bounds, using actual preimage lengths for each cell, is at most $N$. Thus the probability of exceeding $1/j^3$ is at most

$$
\exp(-c M a_* /(j^6 N^2)).
$$

This beats the $M+1$ choices by the record inequality and $n\le R_n+2$. Round any center to the nearest grid point. The enlargement ensures every surviving scale is counted there. The band has length at most $2j$, so the bound tends to zero in absolute length.

## 4. Eliminating the specified families

Here is the compactness step turning the measure exclusion into an actual deletion. Let $D$ be a compact piece of $I(E)$ in the closure of one specified family, in a closed bounded band away from zero. Assume $D$ is nonempty. Write $w_i=(i+1)^2$ for $i\ge0$. For every $L>0$ there is no probability on $D$ satisfying $(\pi_i)_*\mu\le L w_i\,dx$ for all $i$, by Section 3.

Test these inequalities by nonnegative continuous functions on $[0,1]$. Compactness of the space of probabilities on $D$ gives finitely many tests whose inequalities already have no common solution. The vectors of their integrals form a compact convex set disjoint from the closed lower orthant with the prescribed upper bounds. Strict separation gives a nonnegative linear combination violating the bound uniformly on $D$, since the orthant is unbounded in every negative direction. Combining tests for each row and normalizing the minimum on $D$ to one gives finitely supported continuous $f_i\ge0$ with

$$
\sum_i f_i(\pi_i(x,t))\ge1\quad ((x,t)\in D),\qquad
\sum_i w_i\int_0^1 f_i<1/L .
$$

Choose $c>0$ with $\sum_i c/w_i<1$. Delete the union of $\{f_i>c/w_i\}$ in the physical interval. Every pair loses a row, possibly its center, and the cost is less than $1/(cL)$. Relative open sets suffice, or extend to open sets in the line with arbitrarily small extra cost. Summable budgets over families and bands prove A.3. The remainder is compact, so losing the center also eliminates a copy of the original sequence.

**Consequence for unrestricted avoidance.** If some positive-measure compact host has its whole nonzero incidence relation covered by countably many sets of finite upper one-dimensional Minkowski content, there is a positive-measure compact host with no copy at all. Indeed translate and dilate the first host into the unit interval, intersect with a host of A of sufficiently small loss, and apply A.3. Joint affine changes preserve the covering property. This implication allows exceptional families to vary from host to host. No such cover for arbitrary patterns is assumed in proving A or B.

## 5. Shared cells

We now prove B for the original annular sequence. Add $a_0=0$. For a mesh of width $h$ write $C_h(x,t)$ for the finite set of marks whose open holes would hit some point $x+a_i t$, including $i=0$. Finiteness follows from boundedness. Fix a band $T=[\tau,2\tau]$, $0<\tau\le1/2$, with uniform probability $m$. We need the following estimates for the number $H$ of marks shared by two configurations.

* At fixed $x,t$ with $t\in T$, for uniform $s\in T$,
  $H=|C_h(x,t)\cap C_h(x,s)|$ satisfies $\Pr(H\ge u)\le C e^{-c u}$.
* For fixed $k\ge1$, the same estimate holds with $x=y-a_k t$ in the first configuration and $x'=y-a_k s$ in the second, uniformly in $y$.

All constants can be chosen depending only on $K$. Neither bound requires a randomly translated grid.

For the first assertion, rows with $\tau|a_i|<8h$ together touch a bounded number of marks. In each annulus $2^v h\le\tau |a_i|<2^{v+1}h$ there are at most $2K$ rows, touching at most $6K$ marks. At $v\ge3$, a shared mark implies $|a_i t-a_{i'}s|<3h$, so the other magnitude is comparable within an absolute factor. There are $O(K^2)$ possible pairs at that annulus, each allowing a fraction $O(2^{-v})$ of the band for $s$. Having more than $C+C K v_0$ shared marks forces some such match at $v\ge v_0$ for $v_0\ge3$. Summing the geometric tail proves the estimate.

For the second assertion the displacements from $y$ are $(a_i-a_k)t$. Partition the indices into three classes according as $|a_i|>4|a_k|$, $|a_k|/4\le |a_i|\le4|a_k|$, or $|a_i|<|a_k|/4$, including index zero in the last class. The middle class accounts for $O(K)$ marks on either side. In the first class the new magnitudes are comparable to the original ones, so the first argument applies with $O(K)$ occupancy. Cross matches of first and last classes can only involve $O(K+1)$ marks. Indeed the former displacements have size greater than $3\tau|a_k|$ and the latter at most $5\tau|a_k|/2$, so a match forces $h\ge\tau|a_k|/6$, when the whole last class touches a bounded number of marks.

Within the last class, discard index zero and its $b$ largest nonzero magnitudes on each side, accounting for at most $6(b+1)$ marks. The rest lie within $C\tau |a_k| 2^{-b/K}$ of $y-a_k t$ and $y-a_k s$ respectively, by the annulus bound. If $h\ge\tau |a_k| 2^{-b/K}$ each cluster touches a bounded number of marks. Otherwise a shared mark between the clusters requires $|t-s|\le C\tau 2^{-b/K}$. This gives the uniform exponential tail.

Write $H_j$ for either count at stage $j$. With $Q_b=\sum_{j\ge b}q_j$ sufficiently small, Jensen's inequality applied with weights $q_j/Q_b$ (put unused weight at zero) gives for every $u\ge b$

$$
\int_T \exp\left(\sum_{j=b}^u q_j H_j\right)\,dm(s)
\le 1+C Q_b. \tag{2}
$$

Indeed the exponential tail bounds the integral of $H_j\exp(Q_b H_j)$ uniformly. The constant in the first case is independent of the band. Increase the starting sizes $n_j$ so even $Q_2$ is sufficiently small.

## 6. A random measure on the successful scales

For a fixed start $b$, fixed $x$ and band $T$, let

$$
d\nu_u(t)=\prod_{j=b}^u
\frac{\mathbf1\{\text{no stage }j\text{ mark in } C_{1/M_j}(x,t)\}}
{(1-p_j)^{|C_{1/M_j}(x,t)|}}\,dm(t).
$$

Here $M_j$ is the mesh denominator at stage $j$. Each factor has mean one. For a pair of scales the expected product at one stage is exactly $\exp(q_j H_j)$, since shared marks are counted twice in the normalization. Thus the total mass is a martingale of mean one with second moment at most $1+C Q_b$ by (2). Testing on a countable dense family of continuous functions gives an almost sure weak limit $\nu$ on the compact band, with mass converging in $L^2$. Consequently

$$
\Pr(\nu(T)=0)\le C Q_b .
$$

The limit is supported on configurations surviving every stage from $b$ on, since each fixed stage leaves a closed set. The same construction is measurable in $x$ by the countable tests, setting a failed limit equal to zero.

For use with null modifications, integrate these measures against $dx$ on $[0,1]$. Almost surely the resulting measure on pairs projects absolutely continuously under **every** $\pi_k$. For $k=0$ this follows from the construction. For $k\ge1$ let $W_u(x,t)$ be the product density above. The projected density at finite horizon is

$$
F_u(y)=\int_T \mathbf1_{[0,1]}(y-a_k t)\,W_u(y-a_k t,t)\,dm(t).
$$

These are martingales with bounded expected squared $L^2(dy)$ norm by the second estimate of Section 5 and bounded support. Their limits in $L^2$ give the projected densities. To identify them, test against a continuous function of $y$ and use convergence of the fiber integrals for almost every $x$ with uniform integrability on the product of $x$ and the randomness, from (2). This gives equality almost surely on a countable determining family. Intersect over rows, starts and dyadic bands. In any such realization, for any fixed Lebesgue null set $Z$, almost every center has zero fiber mass on outcomes hitting $Z$ in any row. A Borel null superset suffices.

## 7. Gauges as close to length as prescribed

We specify how fast the meshes grow. At stage $j$, in any band under consideration the number of possible marks for a configuration is at most $3Kn_j+C$. Indeed there are at most $Kn_j$ probes in the first $n_j$ occupied annuli, and all others are within one mesh width of the center. Thus through stage $j$ the density relative to $m$ is deterministically bounded by

$$
B_j=\exp(C_K(j+1)^2)
$$

for a sufficiently large fixed $C_K$, because $q_j\le 800j/n_j$. Crucially this bound is independent of the actual mesh choices.

Use the coordinate $v=t/\tau-1$ on the unit interval. Choose increasing integers $d_j$ so that

$$
\inf_{0<r\le 2^{-d_j}} g(r)/r \ge j^4 B_j .
$$

For a list of gauges require the same for its first $j$ members. Impose in addition $Q_{j+1}\le 2^{-4d_{j+1}}j^{-6}$ for every $j$. This is possible by prescribing summable upper bounds for the individual $q_i$ in advance, since the $d_j$ were chosen independently of the meshes. For instance each $q_i$ can be bounded by $2^{-i}$ times the minimum of all earlier required tail bounds. All previous requirements only asked for sufficiently large $n_i$.

For each $j$ form the limit measure of the tail beginning at $j+1$ on the same band. Its mass on any dyadic interval $D$ in $v$ has expectation $|D|$ and variance at most $C Q_{j+1}$, by integrating the nonnegative covariance kernel in (2) over $D\times D$. Deterministic endpoints have zero mass almost surely by the mean measure identity, so weak convergence suffices for intervals. By Chebyshev and a union bound, the probability that any cell at depth $d_{j+1}$ has mass greater than $2|D|$ is at most $C 2^{3d_{j+1}} Q_{j+1}$, summable in $j$. Almost surely, eventually every such cell has mass at most twice its length.

For any fixed earlier start, its limit measure is dominated by $B_j$ times this tail measure, by the finite-horizon inequality and continuous nonnegative tests. Hence for intervals of lengths between $2^{-d_{j+1}}$ and $2^{-d_j}$ in normalized coordinates the mass is at most $6B_j$ times the length. In physical coordinates an interval of length $r$ in this range after division by $\tau$ has mass at most $6 B_j r/\tau$, while $r\le2^{-d_j}$. The ratio to $g(r)$ tends uniformly to zero for fixed $\tau$. Any positive surviving mass, even after deleting a set of measure zero for this fiber law, therefore forces infinite Hausdorff measure by summing over interval covers.

## 8. Returning to the initial holes

For each $b$ choose a deterministic dyadic $\tau_b\le2^{-b}$ so small that the $2\tau_b$ neighborhoods of all possible endpoints of the first $b-1$ stages in $[-1,2]$, together with 0 and 1, have total length less than $2^{-b}$. There are finitely many such endpoints. For almost every $x\in E$ the entire band $[\tau_b,2\tau_b]$ is therefore safe for the earlier stages for all sufficiently large $b$. By (2), $\sum_b Q_b<\infty$ under the schedule above, so Fubini and Borel–Cantelli give almost surely positive limiting mass for almost every center at every sufficiently late start. Apply Sections 6 and 7 to these countably many bands. All almost sure assertions hold together in a realization with loss below $\eta$. This proves B.

## 9. Deletions chosen after the host

The uniformity in $k$ in Section 5 allows a stronger transfer. Let $D_{k,b}$ be the projected density from Section 6 on the band of Section 8. For every integer $p\ge2$, all sufficiently large $b$ and every $k\ge1$,

$$
\mathbb E\int D_{k,b}(y)^p\,dy\le C_{p,K}. \tag{3}
$$

Indeed expand the finite product moment using $p$ independent scale variables with law $m$ at the same projected point $y$. At one level the number of repeated constraints, namely the sum of the sizes of the $p$ mark sets minus their union size, is at most the sum of the pairwise shared counts. The expected product of densities is thus at most the product over pairs of the exponential kernels in (2). Hölder with exponent $\binom p2$ and (2) bound the integral uniformly once $\binom p2 Q_b$ is small enough. The available $y$ range is bounded. Fatou along a subsequence of the $L^2$ convergence proves (3).

For almost every realization, for each integer $p\ge2$ there is a subsequence of starts tending to infinity along which

$$
\sum_{k\ge1} k^{-2}\|D_{k,b}\|_p^p
$$

stays bounded. This follows from Fatou in $b$ after taking the expectation of the sum. Also the total fiber masses tend to one at almost every $x$ by their variance bounds and summability. Fix one realization satisfying all these conditions and the preceding results. None depends on $F$.

Take $p$ so large that $2/(p-1)<\epsilon$. For $x\in F$ the loss in row $k$ can occur only in the exterior layer of width $2\tau_b |a_k|$. Write $s_{k,b}$ for its length. Integrated over these centers, the total lost mass is at most

$$
\sum_{k\ge1}\|D_{k,b}\|_p s_{k,b}^{1-1/p}
\le
\left(\sum_{k\ge1}k^{-2}\|D_{k,b}\|_p^p\right)^{1/p}
\left(\sum_{k\ge1} k^{2/(p-1)}s_{k,b}\right)^{1-1/p}.
$$

The second sum tends to zero by dominated convergence. Indeed $|a_k|\le C 2^{-k/K}$ and the assumed series bounds the dominating sum by grouping at most $O(K)$ consecutive indices at each dyadic depth. Each fixed layer shrinks to zero in measure by compactness of $F$. Along the bounded subsequence the integrated loss tends to zero. Pass to a further subsequence for almost everywhere convergence. At almost every center in $E\cap F$ the retained mass then tends to one, since the earlier levels are eventually safe. The gauge estimates and null-set transfer apply unchanged. This proves C.

The exterior-layer series can diverge for a general compact set of positive length. We have no unrestricted deletion theorem, and no proof here of the unrestricted Erdős similarity conjecture.
