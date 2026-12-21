# Simultaneous scale fibres for finite-dimensional definable families of null sequences

The separated-frequency argument of [All coefficients](AllCoefficients.md) can handle nonlinear parameter dependence. Its only use of linear structure in choosing a successful frequency is replaced by dimension drop along frontiers.

Fix an o-minimal expansion of the real field, allowing parameters in definitions. An admissible family consists of a nonempty compact definable set $C$ and continuous definable functions $a_i:C\to\mathbb R$ such that $\sup_{c\in C}|a_i(c)|\to0$. Require that for every $c$ infinitely many of the numbers $a_i(c)$ are nonzero. No definability of the indexing by $i$ is assumed.

**Theorem.** For any countable collection of admissible families, a compact host $E\subset[0,1]$ of arbitrarily high measure and a full-measure subset $E_*\subseteq E$ can be chosen as in [All coefficients](AllCoefficients.md), simultaneously for every member of every family. More precisely, writing
$$
 S_x(c)=\{t\ne0:x+t a_i(c)\in E\text{ for every }i\},
$$
we have the following properties.

1. For each member $c$, the set $\bigcup_x S_x(c)$ has zero Hausdorff measure for one common gauge $f$ with $f(r)/r\to\infty$. The assertion concerns each member individually.
2. For every member $c$ and every fixed $t\ne0$, the set of bases $x$ with $t\in S_x(c)$ is Lebesgue null.
3. Given in advance any gauge $g$ with $g(r)/r\to\infty$, we can ensure that for every finite tuple of members $c_l$ from any of the families, every $x_l\in E_*$, all nonzero real coefficients $\lambda_l$ and every $\eta>0$,
$$
 \mathcal H^g\left((0,\eta)\cap\bigcap_l\lambda_l^{-1}S_{x_l}(c_l)\right)=\infty .
$$
Each such intersection has Hausdorff dimension one.

For example one may allow $a_i(c)=e^{-i^c}$ simultaneously over all $c>0$, by exhausting with compact intervals in the structure of restricted analytic functions. For any given nonzero null sequence $u_i$ one can allow every nonzero real polynomial $P$ with $P(0)=0$ acting by $a_i(P)=P(u_i)$. At each degree take coefficient vectors bounded above in norm and bounded away from zero. Uniform convergence follows on each compact family, and a nonzero univariate polynomial cannot vanish at infinitely many distinct $u_i$.

## A choice lemma for definable functions

Let $C$ be compact and definable of dimension at most $r$. For finitely many continuous definable real functions $L$ on $C$, and fixed $0<a<B$, choose $r+1$ positive integers $Q_1,\ldots,Q_{r+1}$ so that for each $c\in C$ there exists a single $j$ with
$$
 Q_j|L(c)|\notin[a,B]\qquad\text{for every listed }L.
$$
The first frequency and all the successive ratios may be required to exceed arbitrary prescribed constants.

Induct on dimension. A zero-dimensional compact definable set is finite, so sufficiently large $Q_1$ works. Otherwise for each function take the frontier
$$
 \overline{\{c\in C:L(c)\ne0\}}\setminus\{c\in C:L(c)\ne0\}.
$$
It is compact because the nonzero locus is relatively open. Their union $C'$ has dimension at most $r-1$ by the frontier dimension theorem. See [Tressl, Theorem 6.5 and Section 7](https://personalpages.manchester.ac.uk/staff/marcus.tressl/papers/IntroductionO-minimalApplicationToNeuralNetworkLearning.pdf) for this fact and the restricted analytic structure. Choose the first $r$ frequencies by induction on $C'$ (arbitrarily if empty). The set where each of these frequencies has a violating function is compact and disjoint from $C'$. On this set the nonzero absolute values of each listed function are bounded away from zero. Otherwise a convergent subsequence gives a point of its frontier. Thus a sufficiently large last frequency works everywhere still needed. This proves the lemma.

For finitely many compact domains of dimension at most $r$ the same choices can be made by taking their disjoint union, using a separate tag coordinate and extending each test by zero on the other components.

## Construction

We detail the uniform changes to [the all-coefficients argument](AllCoefficients.md) and [the construction of the gate and random refinement](../ErdosSimilarityFibres/CrossSections.md). At stage $h\ge2$ take the first $h$ families, lists of at most $h$ members and $1/h\le|\lambda_l|\le h$. Let $r$ be the largest dimension of the finitely many compact parameter domains of such lists including their coefficients. Take $M=r+1$ periodic frequencies at this stage. Choose $0<p=p_h<1/100$ in advance so $\sum_h M p_h<\infty$ and $\sum_h 6p_h<\epsilon$. The quantities $r,M$ depend on the families and $h$ only, irrespective of the number of sequence terms eventually used.

### Uniform exclusion estimates

We need the gate and the fine periodic deletion to work separately at every parameter value with the same measure estimates. For the first gate test and the simultaneous $M$ stripes use the same $n,L$, finite collection of majorants and trigonometric polynomials as in the periodic deletion argument of [All coefficients](AllCoefficients.md), using $M$ where that proof used $h+1$. These choices require no sequence values. At every parameter of one family choose $n$ terms successively decreasing sufficiently rapidly in absolute value for the required nontrivial integer combinations to be nonzero. This is possible because infinitely many terms are nonzero and they tend to zero. The finitely many nonzero combinations stay bounded away from zero on some neighborhood. Take a finite cover by such neighborhoods. We now have finitely many probe choices and a uniform positive lower bound for all required absolute values on the respective neighborhoods.

Consequently the coarse frequency $q$ can be chosen simultaneously. Indeed a nonconstant character with coefficient $v$ in the scale variable has integral of modulus at most $1/(\pi q|v|)$ over any interval. The same uniformity holds for the refined frequencies, since sufficiently large successive ratios make the last nonzero row dominate uniformly by the lower bound and the upper bounds on the finitely many probes. In that step the intervals on which the available gate subsets are constant can depend on the parameter and may be arbitrarily short. Use **unnormalized** integrals of the characters for the approximation errors. Their sum is uniformly small because the number of intervals is bounded uniformly. In fact the boundary phases $-q t a_i(c)\pm p$ on $[-h,h]$ are affine in $t$ with uniformly bounded slopes. The number of crossings modulo one for any pair, and of crossings at zero, is bounded in terms of that slope bound and $h$, treating identical phases as a single boundary. The estimates of the constant terms are multiplied by interval lengths, which sum to $2h$. This gives the periodic exclusion estimates of the linked proofs for every member with no parameter-dependent loss.

For the second gate test choose sufficiently many distinct small nonzero probes at each parameter. Again use continuity and compactness to obtain finitely many choices with uniform positive separation and magnitudes below $1/(8h)$. For $1/h\le|t|\le h$ the displacements therefore have uniform positive pairwise circle separation. In the concentration estimates for both the coarse and the refined random marks, discretize the finitely many displacement vectors themselves, without requiring differentiability in the parameter. At mesh $\delta$ there are at most polynomially many boxes in $1/\delta$ in any fixed bounded finite-dimensional displacement space. Take actual representatives in the occupied boxes at mesh $\delta/100$ and apply the same bounded differences estimates with exponential tails in $1/\delta$. The neighborhood enlargement of radius $\delta$ transfers a hit to every vector in the box. For the refinement inside the fixed gate $V$, loss due to crossing an endpoint of $V$ is at most the number of endpoints times the number of probes times $2\delta$ in base measure, which can be made arbitrarily small. This proves the uniform translation estimates as well.

### Simultaneous retention

Choose $\gamma>0$ so the closed $\gamma$-neighborhood of $V$ has measure at most $6p$. Work with bases outside this neighborhood. At scales $0<t\le1$, terms with $|\lambda_l a_i(c_l)|<\gamma$ do not enter the gate. By uniform convergence we can fix **finite initial segments** containing all potentially relevant terms. For the periodic test use the full vectors $v$ of velocities $\lambda_l a_i(c_l)$ in these segments, padding by zero to a common dimension $N\ge1$. This avoids discontinuity when a term enters or leaves the list of relevant velocities. The coordinates are continuous definable functions on compact definable parameter domains.

Use the product of periodic tents of radius $p/4$ as in the all-coefficients proof. Its Fourier coefficients are nonnegative, with sum one and constant coefficient $(p/4)^N$. Truncate the series with absolute error less than $(p/4)^N/8$. The allowed fraction $c_*=(p/4)^N/2$ is fixed before choosing the starting depth $b$. The finite family of phase functions $L=k\cdot v$ for retained Fourier indices $k$ fits the choice lemma. Apply it with $a=1/16$, $B>8\cdot 2^{2b}/(p/4)^N$, imposing also the lower bounds for the stage exclusion estimates. The selected safe frequency for each tuple has positive real part in every character with $|Q_j L|<a$ on the normalized scale intervals after dyadic rescaling. For the other characters the normalized integral has modulus at most $2^{2b}/B$. This gives the fraction $c_*$ for the periodic phase condition as before.

For the fine **random** test, now omit the velocities of magnitude less than $\gamma$. The retained speeds are bounded below by $\gamma$ and above uniformly on the stage domains. Discretize bases and full vectors of velocities with mesh $\Delta/100$, using separate representatives for each possible retained subset and each successful periodic frequency. This preserves the polynomial bound on the number of boxes in $1/\Delta$. The concentration and margin argument of Section 3 of the linked gate construction therefore applies with no loss beyond its stated bound
$$
 \sigma_h=\tfrac14 c_*(1-p)^{9N}
$$
for the fraction of admitted descendants. Empty retained lists are harmless because all positions then miss the gate. Requiring the bases to avoid every periodic stripe of width $4p$ costs at most $4Mp$ at this stage.

### One gauge for all scale projections

At each stage the periodic deletion estimate gives an exceptional set in $[-h,h]$ of length at most $2^{1-h}$ for each member tested. We need uniform control on the **number** of intervals in these covers as well, since there are now uncountably many members. Use the actual survivor set for the finite periodic test. In the rectangle $0\le x\le1$, $|t|\le h$, the condition that $x+t a_i(c)$ lies in the periodic deletion is a union of finitely many open strips for each of the finitely many probes. Their number is bounded uniformly in $c$ by the fixed gate, frequencies and upper bounds on the probe magnitudes. The complement in the rectangle is a union of a uniformly bounded number of compact convex sets by distributing the complementary closed half-plane conditions. Its projection on $t$ is therefore a union of uniformly boundedly many intervals. It contains every true surviving scale in this band and has length at most $2^{1-h}$ by the estimates already proved.

Take $s_h<s_{h-1}/4$ sufficiently small that for **each** such projection a cover by intervals of length $s_h$ has total length at most $2^{3-h}$. The uniform interval count allows the same $s_h$ for every member. Set $f(s_h)=2^{h/2}s_h$ and interpolate linearly down to zero as in the linked construction. The resulting gauge works for every member separately.

Finally use the endpoint margins, starting depths and branching construction there with the fractions $\sigma_h$. All bounds needed to choose the starting depth precede the choice of the periodic frequencies. For any fixed tuple of members and base points in the resulting full-measure set $E_*$, every condition holds for all sufficiently late stages. The cylinder mass estimate gives infinite Hausdorff $g$-measure in arbitrarily small positive bands, with dimension one by first replacing $g$ near zero by $\min(g(r),r\log(1/r))$. The uniform translation bounds tend to zero for every fixed nonzero scale. This proves all three assertions.
