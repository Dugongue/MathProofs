# Nonlinear dependence on the common scale

Let $\mathcal U$ be any countable collection of sequences of nonzero reals tending to zero. Let $V$ be a real vector space with a finite or countable algebraic basis of real analytic functions on $\mathbb R$ vanishing at zero. Thus one may include, for example, every polynomial with zero constant term and all finite real linear combinations from a prescribed countable dictionary of analytic functions vanishing at zero.

For compact $E\subseteq[0,1]$, $F\in V\setminus\{0\}$ and $u\in\mathcal U$, put
$$
 S_x(F,u)=\{t\ne0:x+F(t u_i)\in E\text{ for every }i\}.
$$
The scale is applied **inside** $F$. In particular, varying $t$ need not trace a line in the space of configurations.

**Theorem.** Given $\epsilon>0$ and a Hausdorff gauge $g$ satisfying $g(r)/r\to\infty$ at zero, there exist a compact $E\subset[0,1]$ of measure above $1-\epsilon$ and a full-measure subset $E_*\subseteq E$ with all of the following properties.

* For every $F,u$, the union $\bigcup_x S_x(F,u)$ has zero Hausdorff measure for one common gauge $f$ with $f(r)/r\to\infty$.
* For every $F,u$ and every $t\ne0$, the bases $x$ with $t\in S_x(F,u)$ form a Lebesgue null set.
* For all finite lists $F_l,u^{(l)}$, all $x_l\in E_*$ and every $\eta>0$,
$$
 \mathcal H^g\left((0,\eta)\cap\bigcap_l S_{x_l}(F_l,u^{(l)})\right)=\infty.
$$
Each intersection has Hausdorff dimension one.

We extend [the separated frequency proof](AllCoefficients.md) and use the gate, endpoint margins and branching construction of [the cross-section theorem](../ErdosSimilarityFibres/CrossSections.md). We give the details needed for analytic scale paths, in particular the effects of critical points on the fine grid estimates.

## Uniform analytic estimates

Let $W$ be any fixed finite-dimensional space of real analytic functions on $\mathbb R$ vanishing at zero. Use any norm on $W$. On a fixed compact interval $J$ of positive length we use three facts.

1. The integral of $e^{2\pi i P(t)}$ over any subinterval of $J$ tends uniformly to zero as $\|P\|\to\infty$ in $W$. Otherwise pass to a subsequence of $P/\|P\|$ converging to a unit vector $P_0$ with all derivatives converging uniformly on $J$. The derivative of $P_0$ has finitely many zeros there. Outside arbitrarily short neighborhoods of them the derivatives of the normalized functions are bounded away from zero and the second derivatives bounded. Integration by parts on the remaining intervals proves the assertion.
2. Nonzero elements of $W+\mathbb R$ have uniformly bounded numbers of distinct zeros on $J$. For each unit vector and each point some derivative of finite order, possibly zero, is nonzero. Compactness of the unit sphere times $J$ gives a finite cover by products of neighborhoods and intervals on which the respective derivative stays bounded away from zero. Rolle's theorem on each such interval gives the bound.
3. For $P$ ranging in a compact subset of $W$ excluding zero, the length of the preimage in $J$ of any interval of length $\Delta<1$ is $O(\Delta^\sigma)$ for some $\sigma>0$. Use the same finite cover, this time with positive derivative orders only since no such $P$ is constant. On an interval with $|P^{(k)}|\ge c>0$, a preimage of length $l>0$ contains $k+1$ points of pairwise distance at least $l/(3k)$ by greedy selection. The divided difference of order $k$ there has magnitude at most $(k+1)\Delta(3k/l)^k$, by subtracting a constant and interpolating. It has magnitude at least $c/k!$ by the mean value formula. This gives the claimed power bound.

These assertions apply to every finite span of the functions $t\mapsto F(t a)$ occurring at a fixed stage, since $a$ is then drawn from finitely many fixed numbers.

## Uniform exclusion at each stage

At stage $h\ge2$ take the first $h$ sequences and functions in the span of the first $h$ basis functions with coefficient magnitudes at most $h$, whose first nonzero Taylor coefficient is at some order $k\le h$ and has magnitude at least $1/h$. There are finitely many compact strata, one for each order. They exhaust all nonzero functions as $h$ increases. Take lists of length at most $h$. The number of real coefficients in a list is at most $h^2$, so use $M=h^2+1$ periodic frequencies. Choose the gate parameter $0<p=p_h<1/100$ with $\sum_h M p_h<\infty$ and $\sum_h 6p_h<\epsilon$.

Use the same choices of $n,L$ and finite trigonometric majorants as in the periodic part of the all-coefficients proof with $M$ frequencies. In particular $L=\lfloor pn/2\rfloor$ and, with $B$ the number of grid arcs there, require
$$
 (4n+1) B^M(1-p^M)^L<2^{-h}/(8h).
$$
Take the $n$ probes $a_i$ from each sequence so rapidly decreasing in magnitude that for every nonzero integer vector $w$ from a single row of any frequency matrix in the approximants, including those for the first gate,
$$
 \sum_i w_i a_i^k\ne0\qquad(1\le k\le h).
$$
This uses domination by the first nonzero term. Thus $\sum_i w_i F(t a_i)$ has norm bounded below uniformly on each tested stratum, by examining its coefficient of degree $k$ in $t$.

For the first periodic gate $\|qz\|<p$, large integer $q$ makes every required nonconstant character integral small by fact 1. For the refined periodic test, the position phases are $Q_j F(t a_i)$, and nonconstant character phases have the form
$$
 \sum_{j=1}^M Q_j \sum_i w_{ji}F(t a_i).
$$
With $Q_1$ and all ratios sufficiently large the norm tends uniformly to infinity by dominance of the last nonzero row. As in the linked proof, for fixed $t$ the set of probes in the periodic gate changes at at most $2n$ boundary points of the base phase circle. As $t$ varies in $[-h,h]$, the circular order of
$$
 -q F(t a_i)\pm p \pmod1
$$
changes on a uniformly bounded finite partition. Indeed the phase functions are bounded with $q$ fixed and one tests equality modulo one by finitely many equations in $W+\mathbb R$ for a fixed finite-dimensional $W$. Use fact 2, ignoring identically coincident curves. Include crossings at zero. On each resulting interval use the uniform **unnormalized** integral bound of fact 1. This avoids requiring any lower bound on the lengths of the intervals. Since their number is bounded uniformly in $F$, the periodic argument gives an exceptional set of scales of length at most $2^{1-h}$ per member on $[-h,h]$, as before.

The second gate and the fine random deletion need small probes with uniformly separated displacements for $1/h\le |t|\le h$. For sufficiently small $|a|$ on each stratum,
$$
 |F(t a)|\asymp_h |a|^k
$$
uniformly there by the Taylor expansion and coefficient bounds. Take sufficiently many probes with magnitudes small enough and successive ratios so small that the resulting displacements have magnitudes below $1/4$ and decrease in magnitude by a factor of at least two. The separation is uniformly positive for the finite list. For the fixed-scale tests with random cells of mesh $\delta$, discretize the displacement vectors directly in boxes of mesh $\delta/100$. There are only polynomially many boxes in $1/\delta$ at this fixed stage. The same bounded differences and enlargement argument applies at actual representatives, with failure probability exponentially small in $1/\delta$. At the fine deletion the gate boundaries affect a set of bases of length at most the number of endpoints times the number of probes times $2\delta$, which tends to zero. The uniform length bound for surviving translations is thus retained.

## Keeping simultaneous copies

After choosing the gate $V$, take $\gamma>0$ so its closed $\gamma$-neighborhood has length at most $6p$. For $0<t\le1$ the unretained terms of each sequence have $|F(t u_i)|<\gamma$ uniformly on all tested strata after taking sufficiently long finite initial segments, by boundedness of the derivatives near zero. At bases outside the enlarged gate these terms cannot enter $V$. Let $N\ge1$ bound the total number of retained terms in a list.

In the notation of the all-coefficients proof, use the product of $N$ periodic tents of radius $a=p/4$, padding vectors with zeros. Its Fourier coefficients are nonnegative and sum to one, with constant term $a^N$. Truncate with omitted sum below $a^N/8$. The successful fraction $c_*=a^N/2$ is fixed before choosing the starting depth $b$.

For each retained character let $P(t)$ be its integer combination of the functions $F_l(t u_i^{(l)})$. Use a fixed basis for the finite span $W$ of all these functions over all choices of the coefficients. The coordinates of $P$ are linear forms in at most $h^2$ free parameters. Choose the maximum coordinate norm on $W$. For a small enough $\alpha>0$, $\|P\|<\alpha$ implies $|P(t)|<1/16$ throughout $[0,1]$. By fact 1, if $\|P\|>\beta$ for sufficiently large $\beta$, the normalized average of $e^{2\pi i P(t)}$ over every interval $2^{-d}J$ with $1\le d\le b$ and $J$ a depth-$b$ dyadic interval in $[1,2]$ has modulus below $a^N/8$. These finitely many intervals have positive length.

Use the linear dependence lemma of [All coefficients](AllCoefficients.md) with thresholds $\alpha,\beta$ for every coordinate form of every such $P$. Require $Q_1$ and the successive ratios also sufficiently large for the preceding exclusion tests. For any given tuple there is a single $Q_j$ such that each $Q_jP$ is either small or large in the indicated norm. The small characters have positive real part, and the large ones have small averages. Consequently on every specified interval at least fraction $c_*$ of the scale choices put all phases $Q_j F_l(t u_i^{(l)})$ within $p/4$ of zero. As long as every base $x_l$ avoids all stripes $\|Q_j x_l\|\le2p$, one successful frequency suffices to avoid the simultaneous periodic deletion.

The fine random test needs a modification at critical points. Write $\Delta$ for its mesh. For fixed bases and parameters, vary the normalized scale over the permitted points of one starting interval. Require every retained position to remain farther than $3\Delta$ from every marked cell, without restricting to the gate. At each point at most $9N$ marks could prevent this, so the expected successful length is at least $c_*2^{-b}(1-p)^{9N}$. Changing one mark affects a length at most $C\Delta^\sigma$ by fact 3. Indeed each retained analytic function of the normalized variable $u$,
$$
 F_l(2^{-d}u\,u_i^{(l)}),
$$
belongs to a compact set of nonconstant analytic functions in a fixed finite span. Here $d\le b$, the sequence terms are nonzero, and the selected $F_l$ lie in the compact strata. There are only boundedly many integer shifts in testing a circle cell. The constants can depend on all finite data chosen before $\Delta$.

Moreover the **sum** of the change bounds, using the actual preimage lengths, is at most $9N$ since at each scale at most $9N$ cells are relevant. Hence the sum of their squares is $O(\Delta^\sigma)$. Bounded differences gives failure probability at most $\exp(-c\Delta^{-\sigma})$ for losing half the stated expectation. This beats every polynomial in $1/\Delta$. Discretize coefficients and bases at sufficiently small constant times $\Delta$, with separate representatives for each successful frequency. The paths depend Lipschitz continuously on these parameters at a fixed stage. Positions change by less than $\Delta/10$, and periodic phases by less than $p/4$ for $\Delta$ small relative to the frequencies. Thus the same safe scale choices transfer to all tuples in a box. Finally all scale derivatives are bounded above uniformly, so sufficiently fine dyadic descendants meeting these good choices preserve the safe margins. As in the gate construction the allowed fraction of descendants is at least
$$
 \sigma_h=\tfrac14 c_*(1-p)^{9N},
$$
available before $b$ is chosen.

## Assembly

For uniform gauge covers of the scale projection, use the surviving scales for the finite periodic exclusion test. At fixed scale each position test is membership of the base in finitely many translated arcs. The partition of $[-h,h]$ by the circular order of their endpoints again has a uniformly bounded number of pieces by fact 2, now using the actual fixed periodic frequencies and gate. Whether some base avoids all tests is constant on each piece, with endpoints treated separately. Thus the surviving scales are covered by a bounded number of intervals of total length at most $2^{1-h}$ per member, uniformly at the stage. Subdivision at a common sufficiently small length $s_h<s_{h-1}/4$ costs at most $2^{3-h}$ in total length per member. Interpolating $f(s_h)=2^{h/2}s_h$ gives the required common gauge.

Follow Section 4 of [the cross-section theorem](../ErdosSimilarityFibres/CrossSections.md) with these fractions and the expanded list of base exclusions. The resulting full-measure set uses $\sum_h M p_h<\infty$. For any fixed tuple the displacements at scales $t\to0$ are uniformly $O(t)$ over all terms by the derivative bound near zero and boundedness of each sequence, so its earlier-endpoint condition still holds. The binary construction on every sufficiently late starting band yields interval mass $o(g(r))$ at physical length $r$, giving the required infinite measure and dimension as before. Fixed-scale translation bounds go to zero for each member.

The theorem permits parameters in the analytic functions to vary across a finite list. It does not claim that the projections stay null after taking their union over all functions.


## Stronger exclusion for arbitrary analytic germs

The first two nullity assertions, taken without the simultaneous retention requirement for the additional functions, can be imposed on **every nonzero real analytic germ $F$ at zero with $F(0)=0$**, allowing arbitrary tails. More precisely replace $S_x(F,u)$ for this assertion by the scales where $x+F(tu_i)\in E$ for all sufficiently large $i$. For each fixed $t$ the eventual evaluations are defined and independent of the representative. The simultaneous large-intersection assertion continues to hold on the original space $V$ only.

Here are the uniformity details needed for this strengthening. At stage $h$ also test the first $h$ sequences starting after index $h$, with germs
$$
 F(z)=\sum_{l\ge k} c_l z^l,\qquad
 1\le k\le h,\quad |c_k|\ge 1/h,\quad |c_l|\le h^{l+1}.
$$
Every fixed germ under consideration belongs to these families for all sufficiently large $h$. Use only probes of magnitude below $1/(4h^2)$ for these extra tests. Every $F(t a_i)$ for these probes is then defined on a neighborhood of $[-2h,2h]$, and the families for fixed probes are compact in the topology of uniform convergence of all derivatives on that interval. This follows by diagonal extraction of coefficients and geometric bounds for the differentiated series.

Choose the sparse periodic probes exactly as before for both the coarse and the refined tests. For every required nonzero row of integer coefficients, the leading Taylor coefficient of its combination of probe functions is uniformly bounded away from zero at fixed $h$ and fixed tested order. The combinations therefore form compact families of nonconstant analytic functions. For a combination using several frequency rows, divide by the frequency of the last nonzero row. Taking the successive ratios sufficiently large gives the same conclusion for its compact closure by dominance of that row's leading coefficient. Thus the proof of fact 1 by subsequences still gives uniform cancellation at large frequencies.

For endpoint orderings, two different probes give a difference with nonzero leading term since their absolute values are distinct. Adding bounded constants preserves nonconstancy. Only finitely many constants need be considered at fixed frequencies. The uniform zero bound follows from exactly the finite-cover derivative argument in fact 2, this time using compact families that exclude the identically zero function. Endpoints from the same probe give constant differences, with ties harmless. The uniform count of covering intervals thus still holds. For the random tests the estimates $|F(t a_i)|\asymp_h |a_i|^k$ for sufficiently small probes on $1/h\le |t|\le h$ follow uniformly by the coefficient bounds. Discretizing displacement vectors is unchanged.

These extra tests are imposed only at the exclusion step. They increase neither the number of periodic frequencies nor the parameter dimension for preservation. For any fixed germ, sequence, starting index and bounded band, every scale admitting the specified tail from that index lies in the finite exceptional scale covers for all sufficiently large stages. Taking a countable union over starting indices and bands gives the gauge-null assertion. The analogous fixed-scale exceptional base estimates yield the second assertion.


## Simultaneous variation of the sequence and the analytic map

We can combine this result with [Definable families](DefinableFamilies.md). Fix one o-minimal expansion containing restricted analytic functions. Allow the null sequences to vary in countably many compact families of that note, with uniform convergence to zero, continuous definable coordinate functions and infinitely many nonzero entries at every parameter. In addition to the original $V$, allow countably many compact definable parameter domains of real analytic functions $F_\theta$ on the real line vanishing at zero and nonconstant for every parameter. Require evaluation to be definable on every bounded argument interval and all derivatives in that argument to be jointly continuous in the parameter and argument. Then the three assertions hold for every combination and every finite list, including choices of distinct parameters in different entries. The stronger exclusion for arbitrary individual germs still holds. Thus, for example, the construction permits simultaneously
$$
 a_i=e^{-i^c},\qquad F(z)=\sin(\lambda z),\qquad c>0,\quad \lambda\ne0,
$$
and arbitrary mixtures with polynomial maps and other families. Exhaust the displayed parameter ranges by compact boxes.

Here are the changes needed to prove the claim. For exclusion it suffices to use the preceding arbitrary-germ version. At each fixed order of the Taylor coefficient bounds, the finitely many periodic probes and random probes required there can be selected locally on the sequence parameter sets. The conditions on their nonzero magnitudes, strict gaps and small upper bounds persist on neighborhoods by continuity. Use finitely many closed neighborhoods covering each compact domain, making the choices with strict margins. This preserves all nonzero lower bounds for the Taylor coefficients of the tested integer combinations. It also preserves uniform compactness of the analytic families on the scale interval. Hence the same estimates work. Every fixed function is included for exclusion at all sufficiently late stages.

For preservation exhaust $V$ by the compact strata used earlier. Work with finitely many compact domains at each stage, and take the number of frequencies to be one more than the largest parameter dimension for the tested tuples. This number is fixed before constructing the gate. Use uniform convergence to keep fixed finite initial segments. In the periodic test keep even the terms which happen to vanish. In the random test omit any term whose entire displacement on $[0,1]$ in the scale variable has magnitude strictly below the gate buffer $\gamma$ in supremum norm. This omission is safe outside the enlarged gate. For any one retained index the parameters with supremum norm at least $\gamma$ form a compact set. Its paths are nonconstant by analyticity and vanishing at zero. On each of the finitely many rescaled intervals the same remains true, so the finite-cover derivative argument proves the preimage estimate of fact 3. To discretize in the random test, use boxes of the actual numerical sequence entries from the initial segments and of the path parameters when Lipschitz dependence is available. For merely continuous dependence on the path parameters a different covering estimate is needed, given below.

At fixed stage every derivative of any fixed order is uniformly bounded over all these paths. Choose an integer $k>1/\sigma$ for the exponent of the preimage estimate. The paths on $[1,2]$ in the normalized variable admit a uniform norm net of accuracy $\delta$ whose logarithmic cardinality is $O(\delta^{-1/k}\log(1/\delta))$. Indeed approximate by Taylor polynomials of degree $k-1$ on intervals of length a sufficiently small constant times $\delta^{1/k}$, rounding their coefficients in local coordinates to multiples of $\delta/(4k)$. Taylor's theorem bounds the remainders by $\delta/2$. Choose actual representatives of the resulting classes, retaining the factor-two loss in accuracy. Combine the nets for the finitely many paths and bases, splitting by retained subsets and successful frequencies. At accuracy a sufficiently small constant times $\Delta$, the logarithmic count is $o(\Delta^{-\sigma})$, as required. All margin transfers therefore still apply.

It remains to justify the choice of a safe periodic frequency when the phase paths vary nonlinearly with the parameters. Denote a compact definable parameter space for a tuple by $C$, with parameter $c$. Use the finite tent approximation above and write $P(c,t)$ for any of its finitely many character phases. Its zero locus
$$
 Z_P=\{c\in C:P(c,t)=0\ \text{for every }0\le t\le1\}
$$
is closed and definable. Let $C'$ be the union of the frontiers $\overline{C\setminus Z_P}\setminus(C\setminus Z_P)$. This compact set has smaller dimension than $C$ by the frontier theorem used in [Definable families](DefinableFamilies.md).

For an integer $Q$ call a parameter good if the average of the actual product of tents with frequency $Q$ exceeds $a^N/2$ on each of the finitely many rescaled intervals. This is an open condition relative to $C$. On every compact subset disjoint from $C'$, all parameters are good for every sufficiently large $Q$. Otherwise take $Q$ tending to infinity and pass to a convergent subsequence of failing parameters there. A phase identically zero at the limiting parameter is identically zero in a relative neighborhood, so its character contributes positively. Every other phase converges with its derivatives to a nonconstant analytic function, since it vanishes at zero and is not identically zero. Its character integrals tend to zero by the argument of fact 1. This contradicts the constant coefficient and the bound on the omitted Fourier tail.

Induction on dimension now gives $\dim C+1$ frequencies covering $C$ by their good sets. Use the first $\dim C$ on $C'$ by induction, then the last on the compact uncovered remainder. For a zero-dimensional space one frequency suffices. The first frequency and successive ratios can be required arbitrarily large for the exclusion estimates. As in the linked choice lemma one can use a tagged finite union of parameter spaces. This proves the remaining periodic step and completes the extension.


## Full-dimensional coefficient sets of zero volume

Include all polynomials with zero constant term in $V$. For fixed $d\ge1$, the set
$$
 B_x(u)=\{b\in\mathbb R^d\setminus\{0\}: x+\textstyle\sum_{j=1}^d b_j u_i^j\in E\text{ for all }i\}
$$
has dimension $d$ for every $x\in E_*$ and every tested $u$, even in every neighborhood of zero. Yet $\bigcup_x B_x(u)$ has Lebesgue measure zero.

Indeed the projection allowing arbitrary $x$ is Borel by compactness of the host and closed point conditions before removing the zero vector. On $b_1\ne0$ use the smooth coordinate change with smooth inverse
$$
 (t,z_2,\ldots,z_d)\longmapsto(t,t^2 z_2,\ldots,t^d z_d).
$$
For fixed $z$ this is the path of $F(v)=v+\sum_{j=2}^d z_j v^j$. The first assertion and Fubini give volume zero, including the omitted hyperplane. Fix $x\in E_*$ and take $z$ in a bounded box of positive volume. Each section in the positive $t$ variable of the preimage in any given neighborhood of zero has dimension one by the third assertion. For $0<\alpha<1$, a set of zero Hausdorff $(d-1+\alpha)$-measure has sections of zero $\alpha$-measure for almost every $z$. Indeed take ball covers at radii tending uniformly to zero with summable total $(d-1+\alpha)$-cost over successive covers. Each ball affects a set of $z$ of volume $O(r^{d-1})$ and contributes at most $(2r)^\alpha$ to each section cover. Integrate and sum. Therefore the preimage has dimension $d$. The coordinate change preserves dimension by countable local bi-Lipschitz charts away from $t=0$. For $d=1$ the conclusion is immediate.

Compare [Burgin and Yip on polynomial and analytic images](https://arxiv.org/abs/2611.19824) and [Kulkarni and Mora Cuéllar on affine exceptional parameters](https://arxiv.org/abs/2611.15734). This is a particular host. It does not imply polynomial universality across all positive-measure hosts.
