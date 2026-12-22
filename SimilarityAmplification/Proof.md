# Independent centers and repeated intersections in the Erdős similarity problem

For an arbitrary infinite real pattern we prove a transfer theorem for excluding **all** nonzero dilations. It suffices to make the common slopes of countably many independent centers small on an event of positive probability. Even a countable cover by pieces that become small after different numbers of independent intersections suffices. We also construct a compact set for which the center sections at every fixed nonzero slope are simultaneously small at prescribed resolutions. We do not establish that this horizontal estimate implies the required smallness of the common slopes.

## Set-up

Call $A$ universal if every positive-measure compact subset of the line contains a translate of a nonzero dilate of $A$. Work with a bounded pattern $A\subset[-1,1]$ having $0$ in its closure. An unbounded pattern is immediate. For a bounded infinite pattern one may translate an accumulation point to zero and rescale. On compact targets one may adjoin zero. Passing to any infinite subpattern is also sufficient for proving nonuniversality.

Fix distinct points $a_i$ of $A$ in an infinite list. Let $N_j=2^j$ and let $d_j$ be the least pairwise distance among the first $N_j$ points. Set
$$
 r_j=2^{-j}d_j/100 .
$$
Take any positive summable $p_j$ with $p_jN_j$ increasing to infinity, for example $p_j=(j+3)^{-2}$. Use the nondecreasing Hausdorff cost
$$
 h(0)=0,\qquad h(r)=\exp(-p_jN_j)\quad (r_{j+1}<r\le r_j),
$$
extended constantly above $r_1$. Hausdorff measure uses arbitrary set covers of arbitrarily small diameter with this cost. Call a subset of the line small if it is contained in a countable union of dilates of sets of finite $\mathcal H^h$ measure. This convention avoids any doubling hypothesis on $h$. Small sets form a sigma ideal invariant under nonzero rescaling. In particular every countable set is small. We will also indicate how to allow any prescribed countable list of these costs together.

Let $E_i$ be positive-measure compact sets, indexed by a finite or countably infinite list, and let $c_i$ be fixed nonzero scalars. Require
$$
 \sum_i\sup_{|v|\le1}
 \frac{|(E_i+c_i v)\mathbin{\triangle}E_i|}{|E_i|}<\infty .
 \tag{1}
$$
Here $|\cdot|$ is Lebesgue measure. There is no condition on a finite list. For any sequence of sets one can arrange (1) by making $|c_i|$ sufficiently small, by translation continuity. Multiplying all $c_i$ by the same fixed nonzero scalar preserves (1) by telescoping.

Give $Y=\prod_i E_i$ the product probability $\mu$ of normalized Lebesgue measures. Write
$$
 C(y)=\{s\ne0:y_i+c_i s A\subset E_i\ \text{for every }i\},\qquad
 P=\{(y,s):s\in C(y)\}.
$$
The relation $P$ is relatively closed in $Y\times\mathbb R^*$, and compact on closed bounded slope bands away from zero. We may use the whole pattern in all the definitions even though the estimates only use the selected list of probes.

## Transfer theorem

If any one of the following tests succeeds, a positive-measure compact set avoiding all copies of $A$ exists.

1. On a set of centers $y$ of positive outer probability, $C(y)$ is small, or on such a set $C(y)$ has packing dimension less than one.
2. The relation $P$ is covered by countably many compact pieces $D$. For each piece there is a finite $m\ge1$, allowed to depend on the piece, for which
$$
 \{s\ne0:(y^a,\lambda_a s)\in D\text{ for }1\le a\le m\}
 \tag{2}
$$
is small outside a set of joint product outer measure zero, using $\mu^m$ for $(y^1,\ldots,y^m)$ and Lebesgue measure for $(\lambda_1,\ldots,\lambda_m)\in(1,2)^m$. In particular it suffices that for each piece some such intersection is almost surely empty.

There is a localized converse formulation of the second test. Under universality there must be a nonempty compact $Q\subset P$ such that for **each** nonempty relatively open part of $Q$ and **every** finite $m$, (2) with that part in place of $D$ is nonsmall on a set of positive outer product measure. The scalar interval $(1,2)$ can throughout be replaced by any fixed nonempty bounded open interval of positive scalars bounded away from zero.

The proof uses three operations. Random holes turn coverings of slope sections into deletions on the line. Translation continuity transfers independent centers to a common input coordinate. A countable family of small perturbations then permits different pieces to require different numbers of intersections.

## Random holes on a single line

For a compact $F\subset[0,1]$ put $S_F(x)=\{s\ne0:x+sA\subset F\}$. Suppose the centers $x\in F$ where $S_F(x)$ is small have positive outer measure. We show directly how to obtain a positive compact avoiding set.

For each integer band $1/b\le|s|\le b$, $b\ge1$, and integer $L\ge1$, run the following tests for $j$ sufficiently large. Partition the line into cells of length $Lr_j$. Mark each cell meeting $[-2,3]$ independently with probability $2p_j$ and remove its open concentric enlargement of five times the cell length. The expected cost per level in the unit interval is $O(p_j)$, once $Lr_j<1$. The starting level can be chosen separately for each pair $(b,L)$ so that all tests together have arbitrarily small expected cost.

Fix $x$ and a slope interval of length at most $Lr_j$ meeting the band. At a representative slope in the interval and band the first $N_j$ probe points are separated by at least $d_j/b>Lr_j$ at late levels. If any copy from this interval and band lies in $F$, those representative points lie in $[-2,3]$. Moving within the interval changes them by at most $Lr_j$. We use half-open cells, and the fivefold enlargement includes all endpoint cases. Hence survival of any such copy requires all the representative cells to be unmarked, with probability at most
$$
 (1-2p_j)^{N_j}\le \exp(-2p_jN_j).
 \tag{3}
$$

If a piece of slopes is a dilate by a factor of modulus at most $L$ of a finite-$\mathcal H^h$ set, apply (3) to its dilated covers at arbitrarily small mesh. For cover diameters in $(r_{j+1},r_j]$ the probability bound is $h(r)^2$, so the total is at most the largest cost times a bounded sum of costs. Singleton cover elements have survival probability zero by taking $j$ arbitrarily large. Thus each small section has zero probability of any surviving slope. The same proof handles countably many prescribed costs by assigning separate summable budgets and taking the ideal generated by all their small sets.

For precision on measurability, encode the marks by a countable product of finite discrete spaces. The relation of surviving copies with $x\in F$ on a closed band is closed in the product of marks, centers and slopes, because holes are open and the mark conditions are clopen. Its projection over the compact band is closed. The probability of any surviving slope is therefore Borel in $x$. Its zero set contains all the small sections. Choose the expected deletion cost smaller than half the outer measure in the hypothesis. Fubini and the expectation bound give a realization with a positive-measure set of undeleted centers in $F$ admitting no surviving slope. Take a positive compact subset. Any copy in it would include its center by closure, a contradiction.

This argument also works for compact $F$ in any bounded interval, by translation and rescaling. In particular, under universality $S_F(x)$ is nonsmall for almost every $x\in F$.

## Transport to independent centers

Assume universality. Choose $x$ uniform on $[0,1]$ independently of $y\sim\mu$. Set $b_i=y_i-c_i x$ and
$$
 F_b=\{z\in[0,1]:b_i+c_i z\in E_i\ \text{for every }i\}.
$$
This compact set contains $x$. Its slope section at $x$ is contained in $C(y)$.

We record a measurability point since $b$ can have infinitely many coordinates. Run the random tests above on $F_b$ with budgets tending to zero. The set of $(x,b)$ with $x\in F_b$ and zero survival probability for **every** budget is Borel by the same compact-band argument. It contains all pairs with small slope section. For each fixed $b$ its $x$-section is null. Otherwise the last compact-subset argument with a sufficiently small budget contradicts universality.

Now shift only the first $n$ coordinates of $y$ by $-c_i x$ and leave the tail unchanged. The resulting law of $(x,b)$ is absolutely continuous with respect to Lebesgue measure in $x$ and the first $n$ coordinates times the original product in the tail. Thus this law gives the Borel exception measure zero. These laws converge in total variation to the law with all coordinates shifted. Indeed, conditional on $x$ the sum of the total variation distances in the tail is bounded by the tail of (1). One can couple each pair of uniform laws on its overlap and use the union bound. This proves the transfer even for countably many coordinates.

Consequently $C(y)$ is nonsmall for almost every $y$, also in the outer-measure sense. To see the last detail, the preimage of the Borel exception under $(x,y)\mapsto(x,b)$ contains the entire $x$-interval over each defective $y$. Integrate first in $x$.

### Packing dimension

Take $m$ independent tuples and replace their coefficients by $\lambda_a c_i$, where the $\lambda_a$ are any fixed nonzero reals. The combined list satisfies (1). Therefore the common section in (2) with $P$ in place of $D$ is nonempty almost surely for any fixed multipliers. This event is Borel by compact-band exhaustion, so Fubini applies with $\lambda_1=1$ and the other multipliers varying in $(1,2)$.

Suppose a set of positive outer probability had $\dim_P C(y)\le d<1$. Choose $m$ with $md<m-1$. For any $m$ such tuples the image of $\prod_a C(y^a)$ under
$$
 (t_1,\ldots,t_m)\longmapsto (t_2/t_1,\ldots,t_m/t_1)
$$
is Lebesgue null. Indeed cover each set countably by bounded sets of upper box dimension below a common $d'>d$ with $md'<m-1$, using the countable-cover definition of packing dimension. Restrict to bands separated from zero and take products of covers. The map is Lipschitz on each bounded band and the product upper box dimension is at most $md'$. This contradicts the almost-everywhere ratio conclusion above. In detail, a positive-outer-measure set has an $m$-fold Cartesian power meeting every conull Borel subset of $Y^m$, by successively choosing coordinates in conull sections. Taking countably many $d$ proves the packing assertion of test 1.

## A different number of intersections on every piece

Suppose the cover in test 2 exists. We will realize a compact family of transformations on one interval. A transformation is specified by parameters $w=(b,\lambda)$ with $1<\lambda<2$. Put
$$
 H_w(x)=(b_i+c_i\lambda x)_i,\qquad F_w=\{x\in[0,1]:H_w(x)\in Y\}.
$$
Use the product topology on parameters. We work in a compact parameter box by restricting $\lambda$ to a closed positive-length interval in $(1,2)$ and $b_i$ to $E_i+[-2|c_i|-1,2|c_i|+1]$. Endpoints of the scalar interval cause no problem since its relative neighborhoods have positive length.

**Perturbation lemma.** Call a parameter regular if the sum over $i$ of the measures in $[0,1]$ where $b_i+c_i\lambda x\notin E_i$ is finite. There is a regular root with $|F_w|>0$. Given a regular parent, any neighborhood of it, any positive loss allowance and any piece $D$ requiring $m$ intersections, one can find $m$ regular children in the neighborhood such that

* each child loses less than the allowance from the parent's $F_w$,
* for almost every $x$ common to the children the section (2), evaluated at $y^a=H_{w_a}(x)$ and the child multipliers, is small.

For the first assertion fix a permitted $\lambda$, and sample the $b_i$ as independent uniform points of $E_i$. The expected sum of the missing measures is finite by (1). On a sufficiently short interval $[0,\gamma]$ the expected missing fraction is less than $1/2$ by dominated convergence, using translation continuity for each coordinate. This supplies a root.

For the perturbation, sample each child independently. Choose a long finite prefix. Sample $\lambda$ from a sufficiently short interval near the parent scalar and the prefix $b_i$ from sufficiently short intervals near the parent values, all with densities. One-sided intervals inside the allowed coordinate sets suffice. The sum of the losses on the prefix can be made arbitrarily small by continuity in measure of inverse images under nondegenerate affine maps. This follows by approximating each indicator in $L^1$ by continuous compactly supported functions, since the slopes in each fixed coordinate stay bounded away from zero. Outside the prefix sample $b_i$ independently and uniformly from $E_i$. The expected sum of the tail losses is uniformly small by (1), including the factor two by telescoping. Taking the prefix long enough and then shrinking the finite neighborhoods, there is positive probability all children meet the allowances and are regular. For a finite list take the entire list as prefix.

For fixed $x$ and fixed child scalars, the law of the output tuples **restricted to membership in $Y$** is absolutely continuous with respect to the independent product $\mu^m$. On the prefix this follows from the densities. In the tail, translating a uniform point of $E_i$ and restricting the output to $E_i$ gives a subprobability dominated by the original uniform law. The product domination follows on cylinders and then on all Borel sets. The child scalars have a joint density. Thus the exceptional null set for (2) is avoided almost surely at each fixed $x$, when all outputs belong to $Y$. Integrating in $x$ proves the lemma. Throughout, a null exceptional set may be enlarged to a Borel null set.

**Construction.** Keep the root and every child permanently. At round $n$, for each parameter present at the start of the round and each of the first $n$ pieces, attach a tuple of children as in the lemma within distance $2^{-n}$ of that parameter in a compatible product metric. There are finitely many attachments per round. Distribute the allowances so that the sum over all children is less than half the root measure. Then
$$
 F=\bigcap_w F_w
$$
over the retained parameters is compact of positive measure, by charging each new loss to its parent. Let $W$ be the closure of the retained parameters. By continuity $H_w(x)\in Y$ for every $w\in W$ and $x\in F$. Every nonempty relatively open subset of $W$ contains a whole attached tuple for each prescribed piece, by density and the repeated attachments.

Discard a null set of $x$ from $F$ so all countably many tuple conclusions hold. Fix such an $x$. If $x+sA\subset F$ for $s\ne0$, then
$$
 w\longmapsto (H_w(x),\lambda s)
$$
is a continuous map of $W$ into $P$. The inverse images of the compact pieces are closed and cover $W$. By Baire one of them contains a nonempty relatively open subset. It therefore contains a tuple attached for that very piece. Hence $s$ lies in the small section belonging to that tuple. The countable union over attached tuples is small. We have proved that $S_F(x)$ is small for almost every $x\in F$. The single-line deletion argument now gives a compact avoiding set.

### Localization

Call a compact subset of $P$ removable if it passes the condition on one piece of test 2 for some $m$. Consider the sigma ideal of sets covered by countably many removable compact pieces. If $A$ is universal, some compact band of $P$ is outside the ideal. From this band remove the union of all relatively open sets in the ideal. This union lies in the ideal by second countability. The compact remainder $Q$ is nonempty and every nonempty relatively open subset of it lies outside the ideal. Indeed otherwise the corresponding open subset of the band would itself be in the ideal. Any such part of $Q$ is a countable union of compact subsets. If its intersection test gave small sections almost everywhere for some $m$, all these compact subsets would be removable. This proves the localized claim.

The transfer theorem thus supplies an equivalence when one is free to choose the input sets. If $A$ already has a positive compact avoiding set, take it as the sole $E_i$. The relation is empty. The substantive direction is that one can instead work with separate sets, independent centers and different finite intersection orders.

## An integral test using only individual sections

For $b\ge 2$ an integer put $I_b=\{1/b\le|s|\le b\}$ and $I_b^+=\{1/(2b)\le|s|\le2b\}$. Define
$$
 q_i(s,\rho)=\Pr_{y_i\in E_i}\{\exists t\in I_b^+:\ |s-t|\le\rho,\ y_i+c_i t A\subset E_i\}.
$$
These probabilities are Borel by compact projection. The following is a sufficient condition using one admissible choice of the $E_i,c_i$. For every $b$ assume
$$
 \liminf_{j\to\infty}
 \frac{h(r_j)}{r_j}
 \int_{I_b^+}\prod_i q_i(s,r_j)\,ds <\infty .
 \tag{4}
$$
Then $A$ is nonuniversal.

Indeed take a maximal $r_j/2$-separated subset of $C(y)\cap I_b$. The intervals of radius $r_j/4$ around its points are disjoint up to endpoints and lie in $I_b^+$ at late levels. On them all individual tests pass. Intervals of radius $r_j/2$ cover the section. Its covering cost at that resolution is thus at most $2h(r_j)/r_j$ times the length of the set in $I_b^+$ passing all tests. The expectation of this length is the integral in (4) by independence, also for an infinite product by continuity from above. Fatou gives finite $\mathcal H^h$ measure for almost every section on the band. Take countably many bands and apply test 1. No measurable selection of maximal separated sets is needed.

## An unconditional estimate in the other direction

For comparison we show how small one can already make **all fixed-slope center sections** for an arbitrary $A$. Put
$$
 \delta_j=\min(r_j,\exp(-100 N_j)).
$$
For every $\eta>0$ there is a compact $E\subset[0,1]$ of measure greater than $1-\eta$ such that for all sufficiently large $j$ and every $2^{-j}\le |s|\le2^j$ the following holds. The set of $x\in[0,1]$ for which there are $x',s'$ with
$$
 |x-x'|\le\delta_j,\qquad |s-s'|\le\delta_j,\qquad x'+s'A\subset E
$$
has measure at most $\exp(-p_jN_j/2)$. In particular the fixed-slope sections have measure zero simultaneously. The estimate also controls approximate parameters, so it gives actual bounds on the factors of (4) when the scales match.

Here is a proof. Fix a late level, abbreviate $\delta=\delta_j$, $N=N_j$, $p=p_j$ and take a slope net within the two bands of mesh at most $\delta$ and cardinality $O(2^j/\delta)$. Independently mark cells of length $\delta$ meeting $[-2,3]$ with probability $p$. Delete their open concentric enlargements of length $11\delta$.

For a net slope $t$, let $Z_t$ be the measure of centers $x\in[0,1]$ for which the first $N$ points $x+t a_i$ belong to $[-2,3]$ and their cells are all unmarked. Their separation is at least $100\delta$, so $\mathbb E Z_t\le e^{-pN}$. Changing one bit alters $Z_t$ by at most $N\delta$, by taking the union of the $N$ translates of its cell. There are $O(1/\delta)$ bits. The bounded differences inequality gives
$$
 \Pr\{Z_t>e^{-pN/2}\}
 \le \exp\left(-c\,\frac{e^{-pN}}{N^2\delta}\right)
$$
for an absolute $c>0$ and large $j$. The inequality follows by revealing the bits one by one, using the exponential moment bound for a centered variable in an interval of length $N\delta$ on each martingale increment, and optimizing the exponential parameter. The union bound over the net tends to zero, since $\log(1/\delta)\ge100N$ and $p\to0$. Expected deletion cost is $O(p)$, so some realization satisfies all net bounds with cost $O(p)$ by Markov's inequality.

Any center counted in the assertion has all its net probes within $3\delta$ of the corresponding actual points, by taking $|t-s|\le\delta$. A marked cell would have deleted the actual point. Thus the bound for $Z_t$ applies. Perform the construction on a sufficiently late tail so the total deletion is less than $\eta$. The complement of the open holes in the unit interval is compact.

## What the estimates leave open

The last bound does not imply (4). For a single target it saves exponentially in $p_jN_j$, whereas covering the multiplier interval can cost on the order of $1/\delta_j$. Even the original separation $d_j$ can be arbitrarily small compared with $\exp(-N_j)$. The transfer theorem permits multiplication of the individual savings, subject to (1). We have no argument that makes this balance favorable for every infinite sequence.

