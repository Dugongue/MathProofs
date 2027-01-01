# Full information in every unfinished remainder

Use five equal planar Newtonian masses with gravitational constant and total mass one, standard independent Gaussian initial positions and velocities, diameter $D(t)$ and lower power

$$
u=\liminf_{t\to\infty}\frac{\log D(t)}{\log t}
$$

on forward complete motions. All probabilities below are **unconditional**. A fixed compact set $K$ of powers will be specified below. Every test includes forward completeness and $u\in K$.

## Extracting a coordinate

The physical input is [OpenAI, Universal computation and algorithmic randomness in Newtonian gravity](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Universal-computation-and-algorithmic-randomness-in-Newtonian-gravity-December-29-2026/paper.pdf), abbreviated IV. This application inherits the computer-assisted inputs there. We give the transfer argument since arbitrary atoms of the power law could otherwise affect both the probabilities and their degrees.

Choose dyadic $l<r$ just below $9/8$ in the complete-motion range of IV, Lemma 16.3 and Section 17.4. For binary tapes define

$$
g(y)=l+(r-l)\sum_{i\ge1}y_i2^{-i^3}.
$$

Its positive gaps give an effective inverse on the image. Covers by $2^n$ intervals of length at most $2(r-l)2^{-(n+1)^3}$ give Hausdorff dimension zero. Let $\nu$ be the subprobability on tapes pulled back from the powers in the image on the complete domain. Lemma 16.3 applied to this one computable function gives $\nu(E)\ge c\ell(E)$ for all Borel tape sets, with $c>0$ and fair probability $\ell$. The dyadic ambiguity is fair-null, and the upper power prescribed in the lemma only narrows the contributing launches.

Images of cylinders are effectively closed. Their masses have uniform finite-jump descriptions by IV, Section 17.1 and Lemmas 17.2 and 9.1, using the bounded ranks of the pullbacks modulo null sets. Thus all the following choices use just arithmetic in the sense of a fixed finite number of number-quantifier alternations. At step $j\ge1$ remove cylinders of length $2j+3$ containing atoms of mass at least $2^{-j}$. Such an atom is a path through the tree of prefixes with mass at least that bound, by continuity from above. Existence through a prefix is an arithmetic test by finite branching and arbitrarily long extensions. At most $2^j$ cylinders are lost at this step, so total discarded fair mass is at most $1/8$.

Take $K$ to be the image of the remaining compact set. Its raw mass $m$ is at least $7c/8$. The restricted measure is atomless. Its cylinder masses are limits of the masses after finite removals, again arithmetic uniformly. The continuous cumulative function

$$
F(v)=\Pr(u\in K,\ u\le v,\ \text{forward complete})/m
$$

has uniform distribution conditional on the defining event of mass $m$. Indeed for $0<t<1$ the last point of $[l,r]$ with $F\le t$ has value $t$ by continuity. The function is arithmetically describable by cylinder sums. One can obtain uniform approximations by taking a depth with every normalized cylinder mass below the desired error, which exists by finite branching and absence of atoms, then interpolating across the ordered intervals.

## A fixed raw interval

Choose once and for all a positive dyadic $d<m$. Keep just $0<v<1$ for $v=mF(u)/d$. The raw mass on this coordinate is $d$ times Lebesgue measure. For a set of integers $A$ put

$$
p_A=\sum_{e\in A}2\,4^{-e-1}.
$$

In the unit interval use consecutive disjoint open intervals $I_e$ of the displayed individual lengths, starting at zero, and retain exactly the affirmative indices. They accumulate at $2/3$. The result has raw probability $d p_A$ and is relatively open on the power set $K$. Its degree under arbitrary rational approximation is exactly that of $A$. The tail after a digit has mass at most one third of that digit's possible weight, so fixed gaps decide digits successively after subtraction of the known prefix. Conversely truncation gives the required approximations. This includes finite and empty sets.

## Every unfinished stage

Fix any ordinal $\alpha$ and take the winning set $W$, rank cuts $A_\beta$ and stopping ordinal $\Gamma$ of [OpenGames](OpenGames.md) on $M_\alpha$. Use exactly the same intervals for all cuts and the full event. Write $P=d p_W$ and $P_\beta=d p_{A_\beta}$. For **every** ordinal $\beta<\Gamma$,

$$
P_\beta<_T P,\qquad
0<P-P_\beta,\qquad
P-P_\beta\equiv_T P\equiv_T W,\qquad
D_\alpha<_T P<_T D_{\alpha+1}.
$$

Indeed $P-P_\beta=d p_{W\setminus A_\beta}$ by disjointness and the rank comparison theorem gives the degree statements. At $\Gamma$ the full probability is reached for the first time. The remainders tend to zero since finitely many winning indices below any digit cutoff have all entered by a bounded stage. The assertion is pointwise in the ordinal cut. It does not give a uniform procedure from arbitrary presentations of ordinals.

Taking $\alpha=\omega$ gives a probability above the graph that already computes the jump of all finite arithmetic orders combined. For any $\alpha$ the ordinal $\Gamma$ exceeds the heights of all parameter-definable well-founded relations on $M_\alpha$. Ranks refer to the games used to specify a set of intervals, with no interpretation as elapsed time of the motion.

## One event with the same law in every window meeting a Cantor set

There is a simultaneous strengthening. Let $C$ be the ordinary middle-thirds Cantor set on the $v$ axis. In **every** component gap $(a,b)$ of $[0,1]\setminus C$ place the affinely rescaled copy $a+(b-a)I_e$ for each $e$. Keep the affirmative copies in all gaps. Denote the resulting open set by $O_A$. Its raw mass is still $d p_A$ since the gaps have total length one. The construction preserves differences for nested index sets.

For every open rational interval $J\subseteq(0,1)$ with $J\cap C\ne\varnothing$,

$$
\deg_T\Pr(v\in O_A\cap J,\ u\in K,\ \text{forward complete})=\deg_T A.
$$

To prove this, at most two gaps cut by the endpoints of $J$ contribute partial copies. All remaining intersecting gaps are whole. Their total length is rational, since $C$ is null and the partial lengths and $|J|$ are rational. It is strictly positive. A sufficiently short basic Cantor interval through a point of $J\cap C$ lies inside $J$ and contains a whole removed middle third.

In a partial gap rescale to the unit interval. A rational subinterval takes either finitely many pieces of the $I_e$, or all sufficiently late ones together with finitely many initial pieces. This follows from the sole accumulation endpoint $2/3$, including when an endpoint of the subinterval equals it. The contribution divided by $d$ is consequently a rational plus either zero or the gap length times $p_A$. Thus the total is

$$
d(c_J p_A+b_{J,A}),
$$

where $c_J$ is positive rational and $b_{J,A}$ is rational determined by finitely many bits. For fixed $J,A$ these constants can be hardwired in degree comparisons. This argument does not assert uniform recovery of the finite correction without advice. It proves the claim and gives **the same strict cut and full remainder laws in every such window**, simultaneously at all stages. In particular around every point of $C$ in the interior there are arbitrarily short windows retaining all the information. Endpoints zero and one can also be treated by one-sided neighborhoods.

## Uniform recovery with no finite advice

There is a variant where the same decoder works in every such rational window, for **every** index set, with no unknown finite correction as advice. Keep the intervals $I_e$ unchanged, but use just positions $e=j^2$ for $j=1,2,\ldots$. At that position ask for bit $\nu_2(j)$ of $A$, where $\nu_2(j)$ is the largest exponent of two dividing $j$. Every bit occurs arbitrarily late. Write $p$ for the resulting separated series. The thinning and repetition preserve nested differences exactly.

Given a rational window satisfying the promise, the previous calculation gives its raw mass divided by $d$ as $c_Jp+b$, with $c_J>0$ known and $b$ one of a **known finite list** of rational values. Indeed the gap containing a rational endpoint, if any, is determined by its eventually periodic ternary expansion, allowing the two expansions of terminating points. Inside each partial gap rational comparison with $2/3$ and the explicit interval endpoints identifies the finite corrections and a possible tail. List every assignment to the finitely many relevant bits. Thus dividing further by $c_J$ gives a number $y=p+b/c_J$ with a known common denominator $D\ge1$ for the possible offsets.

Choose $r$ large enough that $4^{-r}<1/(2D)$. To read a bit choose $j$ with that label so late that $(j-1)^2<j^2-r$. Modulo the lattice $(1/D)\mathbb Z$, the number $4^{j^2-r}y$ loses the entire rational offset and all earlier digits. The desired digit contributes either zero or $h=4^{-r}/2$. Later digits contribute at most $h/3$. Distance to the lattice is exactly the remaining contribution because $4h/3<1/(2D)$. Approximate that distance to error below $h/4$ to distinguish the cases. Conversely the window mass is uniformly approximable from $A$ by the same finite decomposition and geometric tails.

Thus even the positive remainders in arbitrarily small windows admit uniform recovery of their **remaining index sets**. In fact the full winning problem is recovered uniformly **without being given the ordinal cut**. Search the nonempty remainder index set for any $q$ in it. In the game where II chooses between $q$ and an input $e$, victory is equivalent to $e\in W$ and every victory has rank above the cut. One more remainder query decides this. The reverse reduction for a specified cut may still use a fixed rank representative. Thus neither location nor the stage at which observation began needs to be encoded in the recovery procedure beyond the rational window itself.

## When one finite formula recovers a probability

For a finite parameter-free test over $M_\lambda$ on the power input, use inner probability on $K$. The strict rational lower cut of its mass is definable in $M_\lambda$. Indeed compact subsets on the remaining tapes are given by binary subtrees. Their mass is a decreasing limit of masses of finite-depth covers, and containment requires just quantification over paths and the test formula. All these real codes and arithmetic tests are available. This inner probability agrees with ordinary probability for completed-measurable events. On the compact tape space open sets are exhausted by finite cylinder unions, and simultaneous open outer and closed inner approximation is preserved by complements and countable unions, using summable errors and finite truncation. Removing a Borel null set gives the completed case.

Thus if **any** such test has mass $d p_A$, the digit gaps make $A$ definable there by ordinary arithmetic from the lower cut. A lower cut as a predicate allows two-sided approximation by bisection. Conversely definability of $A$ gives one finite formula for the interval event, including the version with all Cantor gaps. For $\alpha<\lambda$ and $A=D_\alpha$ this is equivalent to definability of the least earlier representative of that theory by [Returns](Returns.md). Equality of all probability bits can therefore suffice for recovery even if the particular original stage is unavailable.

## Terminal probabilities in ordinal play

At the end of [the ordinal game](OrdinalGames.md) take $A_\theta$ here to be the sentence truth of $V_\theta$, using a distinct convention from the rank cuts above. The one terminal formula over $M_\theta$ gives the entire predicate and hence one fixed finite definition of the corresponding event. For each prescribed finite list of sentence indices, either player can force correct bits for all those sentences in the universe. In particular the first $n$ bits can be fixed, leaving raw uncertainty at most $2d\,4^{-n}/3$ from the remaining geometric tail.

There is no parameter-free definable rule that, given $n$, supplies approximations to the universally correct prefixes with errors small enough to decode the first $n$ bits for every $n$. Such a rule would define truth by the same gap test, contrary to the diagonal in [OrdinalGames](OrdinalGames.md). These are statements about individual finite lists and actual probabilities attached to set-sized stages. We have not assumed a single definable probability for truth in the universe, nor a finite-time physical procedure for answering the logical questions.
