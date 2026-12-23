# Sparse observations in a strictly ergodic system

One stationary process can give independent fair bits on every translated and dilated set of squares, have zero topological entropy on its support, and be mixing of all orders. Its support can also be minimal and uniquely ergodic. Even uniform frequencies of all words in every point of the support allow the prescribed independence on infinite sets.

## 1. The theorem

Let $G$ be a countably infinite amenable group. Shifts act by left translation, $(gx)_u=x_{g^{-1}u}$. A claim for sufficiently Følner nonempty finite $E$ means it holds when $|EL\setminus E|\le d|E|$ for some fixed finite $L\ni e$ and $d>0$. A family $\mathcal S$ of subsets is uniformly sparse when

$$
\sup_{S\in\mathcal S,\ g\in G}|S\cap gE|/|E|\longrightarrow 0
$$

along right Følner sets. The empty supremum here is zero. We can adjoin all sets of any fixed bounded cardinality. For finite $K$, the family of all $SK$ remains uniformly sparse by applying the definition to $Ek^{-1}$ for each $k\in K$.

All alphabets are finite. Let $Z$ be the unique Gibbs measure for a translation covariant finite-range specification. Thus conditional laws in any finite region given its exterior are prescribed by kernels depending on the exterior across a fixed finite symmetric neighborhood $D_0\ni e$, with local admissibility rules if there are hard constraints. Include all interactions and constraints in $D_0$. Uniqueness is among all solutions of the specification, including nonstationary ones. A local observation has the form $X_g=f((Z_{gu})_{u\in K})$ for a fixed finite window $K\ni e$.

**Theorem.** For such an $X$ with positive entropy rate, uniform sparsity is equivalent to existence of a stationary $Y$ matching the law of $X$ on each whole $S\in\mathcal S$, with support a strictly ergodic subshift of zero topological entropy. Its support can be taken inside the support of $X$, and its law mixing of all orders. For iid $Z$, fix in advance any proper left-invariant metric on $G$ and any $a>0$. For every $r$ one can have

$$
\|\mathcal L(Y_A,Y_B)-\mathcal L(Y_A)\otimes\mathcal L(Y_B)\|_{\rm TV}
\le C_r\exp(-a\,{\rm dist}(A,B))
$$

for nonempty $A,B$ of total cardinality at most $r$. For iid fair bits one can additionally require the Koopman representation on the mean-zero space to be a countably infinite direct sum of the regular representation.

Strict ergodicity means minimality and uniqueness of the invariant probability. The quantitative estimate concerns fixed orders only. For iid input of full support every assignment on any one test set extends to some point of the subshift by compactness. In the opening example every nonzero integral dilation and translate of the squares meets an interval of length $n$ in at most $1+\sqrt n$ points.

Necessity follows from

$$
\log|\operatorname{supp}(Y_E)|\ge H(Y_E)\ge H(X_{S\cap gE})\ge |S\cap gE|h(X).
$$

Indeed the entropy rate is the infimum of normalized finite-set entropies. Cover a large right Følner set $V$ by its intersections with $gE$ for $g\in VE^{-1}$. Each site is covered $|E|$ times. The chain rule in a common order gives $|E|H(X_V)\le |VE^{-1}|H(X_E)$, proving the infimum rule by taking limits and infima. The analogous word-count limit for subshifts follows by applying the cover bound to the uniform law on allowed $V$-words.

## 2. Uniform separators

For finite symmetric $D\ni e$ and $\beta>0$ join distinct $x,y$ if $y\in xD$. We construct a set $B$ with $|B\cap E|\le\beta|E|$ on every sufficiently Følner set, leaving components of uniformly bounded size with specified roots. The construction is an equivariant local rule from any proper coloring of a suitable finite-degree Cayley graph. Bounds are uniform over colorings with the chosen finite palette.

Choose $0<\tau<1/2$ and $\delta>0$ so small that

$$
\frac{\delta+\tau|D|}{1-\tau}+\frac{\delta}{\tau(1-\tau)}<\beta/2.
$$

Take $k$ with $(1-\tau)^k<\beta/4$. Choose finite shapes $F_k,\ldots,F_1$ in that order containing $e$, such that at most $\delta|F_i|$ points $x$ of $F_i$ have $xD\not\subset F_i$, and for each $j>i$ at most $\delta|F_i|$ have $xF_j\not\subset F_i$. Right Følner sets translated on the left suffice.

Properly color the graph joining distinct centers whose translates of some common $F_i$ intersect. At scale $i=1,\ldots,k$ process the color classes in order. Accept $xF_i$ if at least $(1-\tau)|F_i|$ sites are still uncovered, assigning its fresh sites as one piece. Same-color candidates at this scale are disjoint. Each of the boundedly many rounds uses a finite window.

Write $R_i$ for the uncovered set after scale $i$, starting at $R_0=G$. Every $x$ satisfies $|R_i\cap xF_i|\le(1-\tau)|F_i|$. In the sum over $x\in E$ of these counts, centers in $R_{i-1}$ contribute at most $(1-\tau)|F_i||R_{i-1}\cap E|$. Each contributing center outside $R_{i-1}$ lies in an earlier accepted tile and its $F_i$-translate exits that tile. The sum of sizes of all accepted tiles meeting $E$ is at most $|EH|/(1-\tau)$ for $H=\bigcup_j F_j^{-1}F_j$, since their fresh pieces lie disjointly in $EH$. Thus these other centers number at most $(\delta/(1-\tau)+o(1))|E|$. Dividing the sum by $|F_i|$ gives $|R_i\cap E|+o(|E|)$ by right Følner invariance. Iteration bounds the final uncovered fraction by $(1-\tau)^k+\delta/(\tau(1-\tau))+o(1)$.

Put $R_k$ in $B$. From each fresh piece also put in $B$ every point whose $D$-neighborhood exits the piece. Each tile loses at most $(\delta+\tau|D|)|F_i|$ such sites by charging holes at most $|D|$ times each. The same enlargement estimate proves the bound. Errors are uniform since only fixed finite enlargements occur. Each remaining component lies in one piece. Order each shape in advance and use its translated order to root each component. Bounded exploration finds the rooted component locally.

## 3. Auxiliary colorings and conditional means

For a Cayley graph of degree $L$ take $q>2L+1$ colors with the uniform proper coloring specification. This gives a unique Gibbs field. We give the coupling argument to control the dependence of small sets.

In a finite region with two admissible exterior conditions, couple the two uniform filling laws by updating a uniformly chosen site using a maximal coupling of the single-site conditional laws. Start with the correct marginals and take a stationary coupling by Cesàro averaging. Changing one neighbor's color changes the uniform law on allowed colors by total variation at most $1/(q-L)$. Summing over changed neighbors gives at stationarity a disagreement probability bounded by the sum of neighboring disagreement probabilities divided by $q-L$. Exterior probabilities are bounded by one. Iteration gives the bound $\theta^d$ at graph distance $d$ from the exterior, where $\theta=L/(q-L)$. Components with no exterior have disagreement zero. Proper colorings exist by a greedy construction. Finite-volume limits with a proper exterior satisfy the specification by locality. The disagreement estimate proves uniqueness, hence stationarity.

For finite sets $A,B$ at positive graph distance $d$ the joint law differs from the product by at most $|A|\theta^d$ in total variation. Condition on the exterior of the graph neighborhood of radius $d-1$ around $A$ and compare with the average over boundary conditions. Infinite distance gives zero by taking arbitrarily large radii. If all edges have metric length at most $R$, take $q$ so large that $\theta\le e^{-aR}$ and $L\theta<1/2$. This gives both the metric estimate and summability over translates of $B$ since the number of translates at distance at most $d$ is at most $|A||B|\sum_{j=0}^d L^j$. For an edgeless graph take iid colors.

For any bounded cylinder function of a unique Gibbs source, the conditional mean given the field off a sufficiently large finite neighborhood of the cylinder differs uniformly from the ordinary mean by an arbitrarily small amount, up to null sets. Otherwise condition on positive-probability exterior events receding from the cylinder with means separated in one direction. A weak limit satisfies all finite specification identities against exterior cylinder functions since each event eventually lies outside the relevant volume. Locality permits passage to the limit and the hard constraints persist. This contradicts uniqueness. Conditioning on less information preserves the bound.

Independent finite products have the product specification and remain unique. In any solution the conditional law of each layer given complete other layers satisfies that layer's specification, by integrating the product kernels against cylinders of those other layers. Thus it is the given unique law. The conditional mean property gives mixing of all orders by conditioning one fixed cylinder against the other distant cylinders successively and approximating measurable events. For products of the auxiliary colorings and iid layers the quantitative and summability bounds pass to local observations by a finite sum and a fixed enlargement of tested windows.

## 4. Keeping low-order laws after removing bad outcomes

Let $\mu$ be a product of at most $m$ finite probability spaces, each positive atom having mass at least $p>0$. Let $V$ be the span of functions depending on at most $k$ coordinates. Put

$$
L_k=\sum_{j=0}^k\binom mj p^{-j}.
$$

For a bad event $B_*$ with $u=\sqrt{L_k\mu(B_*)}<1/2$, there is a probability on its complement agreeing with $\mu$ on $V$ and at total variation distance at most $2u$ from $\mu$.

Indeed use the orthogonal projection $P$ onto $V$ in $L^2(\mu)$. In a product orthonormal basis with constant first vector in each factor retain the products with at most $k$ nonconstant factors. The sum of squared values of a full single-coordinate basis at an atom is the reciprocal of its probability. Thus the retained sum of squares at any support point is at most $L_k$. By Cauchy–Schwarz,

$$
\|P(1_{B_*}f)\|_\infty\le u\|f\|_\infty .
$$

Solve $v=P(1_{B_*}(1+v))$ by geometric iteration. Then $\|v\|_\infty\le u/(1-u)<1$ and $v\in V$. The density $(1+v)1_{B_*^c}$ is nonnegative and projects to the constant one. This proves the assertion including normalization and the distance bound.

In particular if $\mu(B_*)\le e^{-cm}$ for fixed $c>0$, one may take $k=\lfloor\epsilon m\rfloor$ for any sufficiently small fixed $\epsilon>0$ and obtain exponentially small error in total variation. This follows from $L_k\le \exp(m(H_2(\epsilon)+\epsilon\log(1/p)))$ for $\epsilon<1/2$, with $H_2$ binary entropy in natural units.

## 5. One-step proposition

Let $X=f(Z)$ be a local observation as in Section 1, $\mathcal S$ uniformly sparse, and $\eta>0$. Fix finitely many cylinder indicators $\phi$ on the observed alphabet. There are stationary $X_t$ for $0\le t\le1$, each a local observation of $Z$ augmented by independent proper coloring and finite iid layers as in Section 3, with the following properties.

* Each law matches $X$ on every $S\in\mathcal S$, with support inside the old support.
* For every point $x$ of each new support and every sufficiently Følner $E$,

$$
\left||E|^{-1}\sum_{g\in E}\phi(g^{-1}x)-\mathbb E\phi(X)\right|\le\eta .
$$

* The topological entropy of the support of $X_0$ is at most $\eta$. The law of $X_1$ couples stationarily to $X$ with disagreement at the identity at most $\eta$. Each pair $X_t,X_u$ couples stationarily with disagreement there at most $|K||t-u|$.

### Uniformly typical fillings

Fix $0<\rho<\min(\eta/8,1/8)$. All tested functions pulled back to $Z$ use a common finite window $W\ni e$. Choose a finite $J\supseteq W$ so that conditioning off $J$ changes their expectations by at most $\rho/8$, by Section 3. By Section 2 take a fixed secondary separator $T$ for $D_0$, with remaining component sizes at most $M$, and density bound $\rho/(16|J|)$. Here a single deterministic coloring suffices.

Choose $L\supseteq J$ finite and $0<d<\rho/(16|J|)$ such that every finite $C$ of size $m$ with $|CL\setminus C|\le dm$ satisfies the density bound for $T$ in $C$. Fix such a $C$. For each test call a filling typical when

$$
\left|m^{-1}\sum_{g\,\colon\,gW\subseteq C}\phi(g^{-1}X)-\mathbb E\phi(X)\right|\le\rho .
$$

These sums use only the filling. We require typicality for all listed tests.

Given the exterior and $Z$ on $T\cap C$, the fillings on components of $C\setminus T$ in the $D_0$ graph are independent. Indeed each conditional law given all other components depends only on the fixed boundary. Each component has size at most $M$, so every positive conditional atom has probability at least a fixed $p>0$, by finitely many shapes up to translation and boundary assignments.

For all but at most $|J|(|CJ\setminus C|+|T\cap C|)\le\rho m/8$ centers in $C$ the whole $gJ$ lies in $C\setminus T$. Thus each normalized sum has conditional mean within $\rho/4$ of its target, counting omitted summands as zero. Changing one component changes each average by at most $M|W|/m$. The bounded differences inequality on at most $m$ independent components and a union bound give conditional failure probability at most $e^{-cm}$ for some $c>0$ and all large $m$. Explicitly the Doob martingale revealing components has increments with conditional range of length at most $M|W|/m$. Applying the exponential bound $e^{s^2 b^2/8}$ for a centered variable of range length $b$ to each increment gives two-sided tail at deviation $\rho/2$ at most $2\exp(-m\rho^2/(2M^2|W|^2))$ per test.

Now choose $0<\epsilon<1/2$ small enough for Section 4 with these $p,c$. Any marginal on at most $\epsilon m$ hidden sites uses at most that many independent components under the conditioning. Section 4 therefore gives a law on typical fillings preserving all these marginals. Average out the values on $T\cap C$ with their true conditional probabilities. The resulting high endpoint law, given the exterior, still matches all the marginals and has total variation distance at most $\eta/|K|$ from the original conditional law once $m$ is sufficiently large. It uses only original positive fillings. Only the $D_0$ exterior boundary matters in these constructions.

Apply Carathéodory's theorem to the vector of marginal indicators on up to $\epsilon m$ sites under this high endpoint. For hidden alphabet size $s$ we obtain a low endpoint on at most

$$
1+\sum_{j\le\epsilon m}\binom mj s^j
\le 2\exp(m(H_2(\epsilon)+\epsilon\log s))
$$

typical fillings, with exactly the same marginal constraints. We may decrease $\epsilon$ further so that $H_2(\epsilon)+\epsilon\log s<\eta/4$. Choose the minimum allowed size $m_0$ large enough for all estimates above and for $\log(2m)/m<\eta/4$ whenever $m\ge m_0$.

### Outer separator and simultaneous replacement

Choose a finite $F\ni e$ so that every left translate of every $SK$ meets each $gF$ in at most $\epsilon |F|/(1+d)$ sites. Take finite symmetric $D\supseteq D_0\cup L\cup F^{-1}$ with $|D|\ge(1+d)m_0$. Apply Section 2 with this $D$ and $\beta>0$ chosen below, using a fresh independent Gibbs coloring as in Section 3. Denote the resulting outer separator by $B$. For each rooted component $C$ of its complement write $b_C=|CD\setminus C|$. Call it good when $b_C\le d|C|$. Then $|C|\ge m_0$ because $|CD|\ge|D|$, and the typical filling construction applies.

For any translate $U$ of $SK$ we have

$$
|U\cap C|\,|F|\le\sum_{x\in CF^{-1}} |U\cap xF|
\le |CD|\epsilon |F|/(1+d).
$$

On good components this gives $|U\cap C|\le\epsilon |C|$. All choices of endpoint laws can be fixed separately for each rooted shape and boundary assignment by translating the root to $e$ before doing the construction. This also explains why the deterministic secondary separator needs no stationarity. The estimates apply uniformly to all translates.

Keep $Z$ on $B$ and on bad components. Given the partition and the hidden labels on $B$, the original component fillings are conditionally independent with their own boundary laws, by the same conditional independence argument as before on finite lists of components. In each good component couple the high endpoint maximally to the actual filling. Draw the low endpoint independently given the boundary. With one independent switch at the root choose the high endpoint with probability $t$ and the low one otherwise. Apply $f$ to the resulting hidden field. Each sampling rule is a finite table because the component sizes are bounded. A tuple of draws for every possible table input at each site supplies finite iid randomness. For two parameters one can couple the two switches by nested events using a three-valued label.

Every requested restriction law is preserved by conditional independence and the marginal constraints, first on finite subsets and hence on entire sets. The support only shrinks, since each selected filling had positive original conditional probability and only finitely many components meet any finite window. A union bound over the observation window gives both disagreement estimates.

### Frequencies and word counts

Inside a sufficiently Følner $E$, components meeting $E$ whose $D$-neighborhoods exit $E$ occupy $o(|E|)$ sites, uniformly over all partitions. Their sites in $E$ lie within a fixed finite enlargement of the boundary by the common component size bound. For remaining components,

$$
\sum_C b_C\le |D||B\cap E|.
$$

Hence the fraction outside complete good components is at most $\beta(1+|D|/d)+o(1)$. Take $\beta<1/2$ with $\beta(1+|D|/d)<\rho$. Each complete good component omits at most $|W|d|C|$ centers of the frequency test since $W\subseteq L$. Summing typicality and charging omitted terms and exceptional sites gives error at most $\rho+|W|d+\rho+o(1)<\eta$. This holds throughout the support by closedness of each finite-window condition.

At the low endpoint record first $B\cap E$, with at most $\exp(|E|H_2(\beta))$ choices. Complete components with neighborhoods inside $E$ can be read off by taking components inside $E$ and checking neighborhood containment. Record all exceptional labels directly. For each complete good component there are at most $m=|C|$ possible roots and its boundary is known from $B$ and those labels. Thus its logarithmic cost is at most $\log(2m)+m(H_2(\epsilon)+\epsilon\log s)$. The normalized log word count is at most

$$
H_2(\beta)+\beta(1+|D|/d)\log s+\eta/2+o(1).
$$

Choose $\beta$ sufficiently small to make the limit at most $\eta$. Applying $f$ only enlarges the window by a fixed finite set and therefore preserves this upper bound. This proves the proposition.

## 6. Strict ergodicity and spectrum

Iterate the low endpoint of Section 5 with decreasing tolerances tending to zero. At step $j$ include the first $j$ cylinder indicators in a fixed enumeration, and preserve, besides $\mathcal S$, all sets of cardinality at most $r_j$, where $r_j$ increases to infinity and dominates the sizes of the listed windows. Each finite stage is a local observation of a unique Gibbs field by Section 3. All finite laws stabilize, giving a stationary limit. The limit support lies in every stage support by nesting, hence has zero topological entropy. The same nesting gives uniform frequencies of all cylinders on the limit support, with each target equal to its limiting probability by preservation. Any invariant measure there has these cylinder probabilities by integrating the frequency estimates. Any nonempty closed invariant subset supports an invariant probability by Følner averaging, so uniqueness and full support on the limit subshift imply minimality.

For each fixed number of sites the limiting laws agree at all placements with one finite stage. Thus mixing of all orders follows on cylinder events and then by approximation on arbitrary measurable events. For iid input the fixed-order exponential bound follows from Section 3, which also gives absolute summability over $g\in G$ of correlations $\langle v,U_gv\rangle$ for every centered cylinder function $v$. Here $U_g v(x)=v(g^{-1}x)$ is the Koopman action on complex functions.

For iid fair bits use signs and include every set of at most six sites in the original tests. We prove the representation assertion. For a centered cylinder $v$ the synthesis map $\delta_g\mapsto U_gv$ extends boundedly from $\ell^2(G)$ by the summable correlation bound. Indeed its Gram matrix has uniformly summable absolute row and column sums. Take a countable dense list of centered cylinders and weight the corresponding maps so their operator norms are at most $2^{-j}$. Summing them on the Hilbert direct sum of their domains gives a bounded intertwiner with dense range. Polar decomposition of its adjoint embeds the mean-zero space equivariantly into the direct sum of regular representations.

For the reverse inclusion fix $b\ne e$. The triples $\{e,b,c\}$ for $c\notin\{e,b\}$ have trivial left stabilizer with at most one exception. A nonidentity stabilizer element would act as a three-cycle, so the triple would be a cyclic subgroup of order three with $c=b^2$. Each translation orbit has at most three representatives containing $e$. Take infinitely many inequivalent triples with trivial stabilizer. The products of signs on all their translates are orthonormal centered functions by six-site independence, giving the reverse embedding.

For completeness let $H$ be the direct sum of regular representations and $V$ the mean-zero representation. The two embeddings give $V\simeq H\oplus W$ and $H\simeq W\oplus W'$ for some representations $W,W'$. Since $H$ is equivalent to its countable direct sum, $H$ absorbs an extra copy of $W$ by reindexing the countably many copies of $W$ in this decomposition. Hence $V\simeq H$.

## Context

[Pavlov](https://arxiv.org/abs/2308.08013) gives unrestricted interpolation on a sparse set in a minimal zero-entropy subshift. [Koutsogiannis, Le, Moreira, Pavlov and Richter](https://arxiv.org/abs/2401.15339) study interpolation in several classes including strictly ergodic systems. Here one invariant probability must give the specified whole restriction laws on all members of a family simultaneously. For fixed-order independence with mixing and zero entropy see [Flaminio](https://doi.org/10.1090/S0002-9939-1993-1154245-2).

For related amenable tiling constructions see [Downarowicz, Huczek and Zhang](https://arxiv.org/abs/1502.02413) and [Downarowicz and Huczek](https://arxiv.org/abs/1705.07365). Section 2 needs bounded pieces with a uniformly sparse separator produced from a local coloring rule. For the alternative with unchanged support see [Sparse observations](Sparse.md), and for the positive-entropy construction see [Positive rates](Positive.md).
