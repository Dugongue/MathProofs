# Exact mixtures with diffuse conditional scales

## The criterion

Fix an infinite compact real set $A$ and a full-support probability $\rho$ on it. An affine copy has parameters $(b,s)$ with $s\ne0$. Its sampled output is $Y=b+sZ$ with $Z$ drawn independently from $\rho$. We test [Erdős's similarity problem](https://www.erdosproblems.com/120) by retaining this independence and the exact output law.

**Theorem.** If $A$ is measure universal, the following is possible for every probability density $f$ on the line. Choose any $0<\epsilon<1$, any $0<\tau<1$, any finite list of atoms of $\rho$, and any sequence of finite subsets $P_j\subset A$ with sizes $N_j\ge2$ and diameter-to-minimum-spacing ratios $R_j$. Assign tests to slope bands $B_j$ equal to $[v_j,2v_j]$ or its negative with $v_j>0$. Choose any $\alpha_j>0$ with $\sum_j\alpha_j<1/2$.

There is one probability $\nu$ on nondegenerate affine maps giving $Y$ exactly the density $f$. The copies may be required to lie in $\{f>0\}$ for a Borel representative. The following hold simultaneously.

1. Conditionally on $b+sa$ for each listed atom $a$, the scale law gives zero mass to every set of packing dimension less than $1-\epsilon$, almost surely. For the sampled output $Y$ this holds for a submeasure of the joint law of $(Y,s)$ of mass at least $1-\tau$.
2. For any interval $J\subset B_j$ of length at most $v_j/(100R_j)$ and every Borel $D$,
$$
 \Pr(Y\in D,\ s\in J)\le 2\exp(-c\alpha_j N_j)\int_D f(y)\,dy
 \tag{1}
$$
whenever $N_j$ is sufficiently large in terms of $\alpha_j$, with absolute $c>0$. For a fixed atom replace $Y$ by $b+sa$ and multiply the bound by $1/\rho\{a\}$.

Conversely even the exact density assertion on normalized indicators of positive-measure compact sets implies universality, by full support. A countable dense atomic law can always be used. No spacing hypothesis is required. The scales in (1) can be extremely small, so a power law at all radii does not follow.

Part 1 concerns one mixing law and all positive-mass portions of its conditional distributions. Large dimension of the set of available choices alone would not give that conclusion. The proof combines the [exact mixture lemma](mixtures.md) with independent affine charts, then uses [random periodic grids](grids.md) on the output line. We use ordinary disintegration on standard Borel spaces.

## 1. Independent charts and a shared scale

First fix a positive-measure compact target $E$. Write $k$ for the number of listed atoms plus one and choose $m>2k/(\epsilon\tau)$. We will construct a nonzero finite law on copies inside $E$ whose aggregate output is dominated by Lebesgue measure up to a constant and which satisfies part 1.

Choose $\lambda_i\in[1,2]$ and $c_i$ in a sufficiently large bounded interval independently with uniform densities, for $1\le i\le m$. Use the same input $x$ in all charts $c_i+\lambda_i x$. Let
$$
          F=\{x\in[0,1]:c_i+\lambda_i x\in E\ \text{for all }i\}.
$$
Its expected length is positive by Fubini, since the interval of offsets can include $E-[0,2]$. For each realization use the exact mixture lemma on $1_F\,dx$, with total mass $|F|$, choosing the zero measure if needed. This gives parameters $(b,s)$ mapping $A$ into $F$. Average, then normalize. The choice of laws is measurable as detailed below.

In chart $i$ write $b_i=c_i+\lambda_i b$, $s_i=\lambda_i s$. For any **one** observation, either a shared random $Z$ or one of the fixed listed atoms, form the vector $y_i=b_i+s_i Z$ using that same observation in all charts. The joint law of $(\lambda,y)$ has bounded density. Indeed before the chart changes the distribution of $x=b+sZ$ at fixed chart parameters is $1_F\,dx$ for the sampled observation, and dominated by this measure divided by the atom weight for a fixed observation. At fixed $\lambda,x$ the transformation from offsets to $y$ is a translation. Integrating $x$ over the unit interval proves the assertion.

## 2. Removing exceptional charts

For each observation type and each chart disintegrate the scale $s_i$ given $y_i=y$, obtaining a probability kernel $\sigma_y$. Mark the Borel pairs $(y,t)$ where
$$
 \limsup_{n\to\infty}\frac{-\log_2\sigma_y(I_n(t))}{n}<1-\epsilon
$$
with $I_n(t)$ the half-open dyadic cell of length $2^{-n}$ and $-\log 0=+\infty$. Each marked section in $t$ is covered by countably many bounded sets of upper box dimension strictly below $1-\epsilon$. Indeed fix a rational exponent $d<1-\epsilon$ and require mass at least $2^{-nd}$ for all $n$ beyond a fixed cutoff. At most $2^{nd}$ cells can qualify.

Conversely, after removing marked pairs the conditional law annihilates every set of packing dimension below $1-\epsilon$. Such a set has a countable cover by bounded sets of upper box dimension below that threshold, by the countable-cover characterization of packing dimension. On a piece of upper box dimension below $d<1-\epsilon$, the mass of cells meeting the piece with mass below $2^{-nd}$ is summable in $n$. Almost every point of the piece is therefore marked. This argument is deterministic for each conditional measure, with no exceptional family of test sets.

For one observation type, no prescribed $r$ charts with $r\epsilon>1$ can all be marked with positive probability. At fixed vector $y$ their $\lambda$ coordinates would belong to
$$
           \{u(t_1,\ldots,t_r):u\in\mathbb R,\quad                    t_i\text{ in the corresponding marked section}\}
$$
since the reciprocal $u=1/s$ is common. This set is Lebesgue null in $r$ dimensions. On bounded pieces the product before multiplication has upper box dimension at most $1+\sum d_i<r$, and the map is Lipschitz. Equivalently one can disintegrate at $y$ and use absolute continuity of the conditional $\lambda$ law there. Hence at most $\lfloor1/\epsilon\rfloor$ charts are marked almost surely per type.

Choose one chart uniformly and independently. Discard it if it is marked for any listed atom. This removes probability at most $(k-1)/(m\epsilon)$ and is a decision on parameters alone. Retain its affine map otherwise. For each listed atom the resulting joint distribution is dominated by the average of the corresponding unmarked chart laws. Thus its conditional distributions have the claimed property. Indeed restrictions preserve conditional absolute continuity and finite sums preserve nullity. For the sampled output discard its marked pairs only in defining the good submeasure, losing at most $1/(m\epsilon)$ additional mass. This last discard may depend on $Z$, so it is important that it is not applied to the mixing law. After normalization its loss is less than $\tau$.

## 3. Filling an arbitrary density

Every nonzero residual density admits a nonzero finite mixing law with these properties whose output measure is dominated by the residual. Apply the compact-target construction inside a compact subset of positive measure where the residual is bounded below by a positive constant, and multiply the law by a sufficiently small positive number. Subtract at least half the supremum of admissible masses at each step, always requiring the maps to land inside the original positive set. If the limiting residual were nonzero the fixed positive mass available under it would contradict summability. Summing the laws gives the exact required output. The conditional assertions pass to sums by disintegration, summing the good submeasures separately.

For subsequent averaging we give details of measurability. All the parameter spaces of finite Borel measures here are standard Borel. The chart choices in Section 1 can be made universally measurably by the Jankov–von Neumann selection theorem. The mass and pushforward equalities are countably many Borel tests, and requiring the copies to lie inside the compact target is Borel by testing a countable dense set of pattern points. Universal measurability suffices under the specified integration law.

We will also select exact laws for varying Borel densities, without a non-Borel universal test over all possible small sets. For a joint measure on the line squared one can take a conditional kernel Borel in both the measure and the conditioning value. For example use ratios on shrinking dyadic cells for a countable determining algebra of intervals and reconstruct the probability where the limits define one, using a fixed default otherwise. The martingale convergence theorem gives the required version. The reconstruction is Borel since probability measures embed by these evaluations as a Borel subset of a countable product.

The condition on a conditional scale distribution is equivalent to giving its own marked section zero mass. The two implications are precisely the two covering arguments in Section 2. Thus this condition is a Borel test by integration. Include the good submeasure of the sampled joint law as an additional selection variable with its own test, domination and mass inequality. Under general Borel targets $D$, the condition that a compact copy lies entirely inside $D$ need not be Borel. For the next step impose instead containment in the random **closed** survivor and require the correct aggregate output. To impose the original positive set as well, exhaust it up to a null set by countably many fixed compact subsets and require each copy to lie inside some one of them. Existence with this requirement follows from the same residual argument, since every positive residual has positive mass in one of those subsets.

The conditional nullity property passes also to arbitrary measurable averages. For clarity, for a joint measure with the property every Borel set whose vertical sections have packing dimension below $1-\epsilon$ has measure zero. Conversely the Borel set of marked pairs of that very joint measure is such a set. This characterization is preserved under integration.

## 4. Short-interval control by randomized deletions

Independently for each $j$ run the random periodic deletion in Section 1 of [the finite grid estimate](grids.md) on the entire line with pattern $v_jP_j$ or its negative and budget $\alpha_j$. Ignore tests below the size threshold there. For any fixed interval in (1) choose its own representative in the band. The collision and marked-cell estimates in that proof show that the probability that **any** translate at **any** scale in the interval survives is at most $\exp(-c\alpha_j N_j)$. This uses the random experiment before fixing a realization. The proof is uniform in the translation phase, and works on the whole line. One can use the explicit Borel failure event for the representative in place of the existential event.

Write $E_\omega$ for the common closed survivor. Its graph is Borel and $q(y)=\Pr(y\in E_\omega)\ge1/2$ by the pointwise deletion bounds. Use Section 3 with the random finite density
$$
                 f_\omega(y)=f(y)1_{E_\omega}(y)/q(y),
$$
by normalizing and rescaling, and use the zero law for zero mass. The average of the selected laws has output density exactly $f$, preserves part 1, and is supported in the required sense. For scales in $J$ a contribution is possible only on the representative's failure event. Even there the sampled mass above $D$ is at most $2\int_D f$. This proves (1), and the atom version follows by nonnegativity. The estimates can also be read conditionally by taking countably many intervals and approximating endpoints, using slightly smaller interval lengths if necessary.

## 5. Implications and limits

Choose a countable dense atomic law and a prescribed finite subset of its atoms. For a hypothetical universal pattern, in every compact positive-measure host there must be a **single** probability on copies with the above conditional packing bounds at those probes and with a prescribed aggregate, even when translations and scales are forced onto exceptional sets. For example, at a listed atom the law of the observed location is absolutely continuous. Consequently the parameter law annihilates every Borel set of packing dimension below $2-\epsilon$. To see this for a bounded set of upper box dimension $d<2-\epsilon$, cover its invertible linear image in coordinates $(b+sa,s)$ by dyadic squares at level $n$. Integrating the number of squares above a horizontal coordinate gives at most $O(2^{n(d'-1)})$ for any $d'>d$. Markov's inequality and summability bound the section counts almost everywhere by $2^{n(d''-1)}$ for $d'<d''<2-\epsilon$, eventually. If $d''<1$ these sections are empty almost everywhere. Apply the conditional assertion and then countable covers.

One may arrange tests repeated on every dyadic slope band with $\alpha_j N_j\to\infty$. Then the conditional scales given the sampled output are atomless almost surely, even without discarding the small submeasure, by (1). The quantitative control need not give a fixed positive Hausdorff dimension for extremely sparse patterns. The packing estimates do not force positive area or positive length of the scale projection. This distinction prevents a contradiction with thin exceptional sets and leaves the unrestricted problem open.

## 6. A prediction test at every fine resolution

There is a stronger conclusion concerning prediction at one resolution at a time. Fix $0<\beta,\kappa<1$ before choosing the law. Write $V$ for the sampled output, or for $b+sa$ at **any** atom of $\rho$, including those outside the finite list. For each $n$ a predictor can choose up to $2^{(1-\beta)n}$ dyadic cells of length $2^{-n}$ as a Borel function of $V$. The same law in the theorem can satisfy
$$
 \limsup_{n\to\infty}\ \sup_{\text{predictors}}
 \Pr\{s\text{ is in the predicted list}\}\le\kappa
 \tag{2}
$$
for each such observation separately. The onset may depend on the atom. In particular with base-two entropy,
$$
 \liminf_{n\to\infty}
 \frac{H(\lfloor 2^n s\rfloor\mid V)}n
 \ge (1-\kappa)(1-\beta).
$$
Indeed predict all cells of conditional probability larger than $2^{-(1-\beta)n}$ and count the information on the complement. This result gives a lower entropy bound at all sufficiently fine scales, whereas the packing argument alone may see only a subsequence.

**Proof.** Increase $m$ in Section 1 so that for a fixed integer $r>1/\beta$ we have $2r/m<\kappa$. Before choosing a chart, for any one observation type the bounded joint density of $(\lambda,y)$ still holds, with a constant depending on that observation. Confine the shared scale to $1/L\le|s|\le L$ for now. At any $r$ specified charts, even allowing predictors to see the entire vector $y$, the predicted tuples of scales occupy at most $2^{r(1-\beta)n}$ product cells. For fixed $y$ every corresponding vector of $\lambda$ coordinates must lie in one of those cells multiplied by the common scalar $1/s$. Since the relevant scales are bounded by $2L$, discretizing the scalar at step $2^{-n}$ covers that region by at most $O_{L,r}(2^{n+r(1-\beta)n})$ cubes of side $O_L(2^{-n})$. Its volume is $O_{L,r}(2^{(1-r\beta)n})$. The remaining $\lambda$ and all $y$ coordinates are bounded. Integrating the density and summing over the finitely many choices of charts gives a bound tending to zero uniformly over the predictors. Then let $L$ grow to infinity.

Thus the expected fraction of successfully predicted charts has upper limit at most $(r-1)/m$. Choosing the chart uniformly and retaining only charts allowed in Section 2 costs a factor of at most two by the total retention probability. This holds for arbitrary atoms because their observation laws were needed one at a time and retention was independent of the sampled symbol.

The estimate passes to mixtures by bounding the best success probability by the average of the component optima and applying the reverse Fatou inequality to bounded functions. For the measurable choices in Section 3 the optimum is a Borel function of the measure. It is the integral of the sum of the largest allowed number of conditional cell masses, equivalently the pointwise supremum over the countable collection of finite lists followed by integration. Measurable near maximizers follow by taking the first list within any positive tolerance. Thus (2) can be added to the selection conditions for the sampled output and the countably many atoms. This completes the proof.

**A test using a host alone.** For a compact positive-measure $E$ use normalized Lebesgue measure on $E$ as output. For $y\in E$ consider all scales of copies in $E$ containing $y$, with no restriction on which point of $A$ maps to $y$. For each $\beta>0$ below one, the proportion of $y$ for which these scales occupy at most $2^{(1-\beta)n}$ dyadic cells tends to zero. Indeed one can predict the entire list there. Membership of a cell in the list is Borel by compact exhaustion of its nonzero part and compactness of the copy conditions including the choice of the pattern point. Now apply (2) and let $\kappa$ decrease to zero, allowing the mixing law to change. Thus finding just one host with a positive proportion of such locations along a subsequence would disprove universality.

The same test holds with a **prescribed** pattern point $a$ mapping to $y$. Give $a$ weight $1-\xi$ in a full-support sampling law. The distribution of $b+sa$ differs from normalized Lebesgue measure on $E$ by at most $\xi$ in total variation, by the exact mixture identity. Predict the whole corresponding list at the sparse locations. Their upper limiting proportion is at most $\kappa+\xi$, and both numbers can be arbitrarily small.

More generally, take finitely many compact positive-measure hosts $E_i$, prescribed nonzero constants $d_i$ and the same prescribed $a$. At independent uniform $y_i\in E_i$ consider the **common** scales
$$
        \{s\ne0:y_i+d_i s(A-a)\subset E_i\ \text{for every }i\}.
$$
Their number of occupied cells obeys the same in-probability lower bound. Slice the product of hosts along the direction $(d_i)_i$. On each positive-length slice use the preceding one-point result in the line parameter with the given direction vector, so the scale in that parameter is exactly $s$. The other slices carry zero volume. Integrate by Fubini and bounded convergence. This argument holds for every fixed finite vector of coefficients. It gives convergence in probability and does not assert an almost sure lower box bound.

## 7. Direct proof of the host test

The last test has a short independent proof. It clarifies why the probability conclusion is uniform enough to allow a different sparse set of locations at each resolution.

Take $m$ independent uniform locations $y_i$ in $E$ and independent coefficients $\lambda_i$ uniform on $[1,2]$, with $m\beta>1$. Almost surely there is a common nonzero $s$ with $y_i+\lambda_i s(A-a)\subset E$ for all $i$. Indeed for fixed coefficients slice the product along the coefficient vector. On each line the set of parameters in the compact slice with no such anchored copy is measurable by compact exhaustion away from scale zero. If it had positive measure, universality would give a copy of $A$ in this bad set itself, impossible at its point corresponding to $a$. Apply Fubini.

Suppose the proportion of sparse locations at resolution $n$ is $p_n$. At fixed locations all of which are sparse, each $\lambda_i s$ is in a list of size at most $2^{(1-\beta)n}$. Restricting to $1/L\le |s|\le L$, the same elementary covering in Section 6 gives probability at most $C_{m,L}2^{(1-m\beta)n}$ over the coefficients. Thus
$$
 p_n^m\le \Pr(\text{no common scale in the band})+
                         C_{m,L}2^{(1-m\beta)n}.
$$
Let $n$ tend to infinity and then $L$ tend to infinity. This proves $p_n\to0$. The slice argument from Section 6 then gives the several-host result. This proof does not construct the exact mixing law.
