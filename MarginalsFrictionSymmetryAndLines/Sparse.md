# Which observations can conceal all entropy?

Take an infinite countable amenable group $G$. Fix a family of subsets of $G$, possibly uncountable. We ask for a stationary process of entropy zero whose restriction to **each whole set** has the law of independent fair bits. We give an exact criterion. When it holds we can require mixing of all orders, full support, and exact independence beyond a finite separation depending on the number of sites tested.

On the plane lattice one such field can look exactly like fair bits on every union of ten affine lines, with arbitrary slopes and positions. On the integers the same is possible simultaneously on every translated and dilated set of squares. The bound ten can be any fixed finite number. We also treat interacting random fields.

## 1. The density criterion

Stationarity means invariance under left translations. For a nonempty family $\mathcal S$ put

$$
\delta(\mathcal S)=
\inf_{0<|F|<\infty}\ \sup_{S\in\mathcal S,\ g\in G}
\frac{|S\cap gF|}{|F|}.
$$

Call $\mathcal S$ uniformly sparse if this vanishes. For one set in $\mathbb Z$ this means zero upper Banach density. The supremum tends to $\delta(\mathcal S)$ along any right Følner sequence of sets $F$. Indeed

$$
|S\cap E|\,|F|
\le\sum_{x\in EF^{-1}}|S\cap xF|
\le |EF^{-1}|\,|F|\sup_{T,g}|T\cap gF|/|F|.
$$

Apply this to all translates of growing right Følner sets $E$, first with $F$ fixed, then take the infimum. Thus uniform sparsity is preserved under finite unions of families, unions of boundedly many members and thickening $S\mapsto SK$ for fixed finite $K$, since right translates of a right Følner sequence are again right Følner. Families of sets of bounded cardinality are uniformly sparse.

Use finite alphabets unless stated otherwise. A finite-range Markov random field $Z$ has a finite symmetric neighborhood $D$ containing the identity such that for each finite $C$ the conditional law on $C$ given its exterior depends only on the exterior boundary $CD\setminus C$. A local observation has the form $X_g=f((Z_{gu})_{u\in K})$ for fixed finite $K$.

**Theorem.** Let $X$ be a local observation of a stationary finite-range Markov random field $Z$ on $G$. If $h(X)>0$, the following conditions are equivalent.

1. The family $\mathcal S$ is uniformly sparse.
2. Some stationary process $Y$ of entropy zero satisfies $\mathcal L(Y|_S)=\mathcal L(X|_S)$ for every $S\in\mathcal S$.
3. For every $a\in[0,h(X)]$ there is such a match with entropy $a$ and exactly the same topological support as $X$.

In condition 3, ergodicity and mixing of all orders of $Z$ can each be retained. Moreover for each integer $r$ there is a single local observation of $Z$ augmented by independent finite-valued iid labels matching $Y$ on **all** sets of at most $r$ sites. For iid $Z$ this implies that for each $r$ there is a finite $D_r$ such that whenever $|A|+|B|\le r$ and $AD_r\cap B=\varnothing$, the vectors $Y|_A$ and $Y|_B$ are independent.

Every stationary match satisfies

$$
h(Y)\ge\delta(\mathcal S)\,h(X). \tag{1}
$$

Indeed, writing $H_V(F)$ for the joint Shannon entropy on $F$, a stationary field $V$ has rate

$$
h(V)=\lim_n\frac{H_V(E_n)}{|E_n|}
=\inf_{0<|F|<\infty}\frac{H_V(F)}{|F|}
$$

for right Følner sets $E_n$. Cover $E_n$ by its intersections with $xF$ for $x\in E_nF^{-1}$. Each site occurs $|F|$ times. Summing the chain rule in a common order and using that conditioning reduces entropy gives $|F|H_V(E_n)\le |E_nF^{-1}|H_V(F)$. This proves the entropy infimum rule. Now $H_Y(gF)\ge H_X(S\cap gF)\ge |S\cap gF|h(X)$ proves (1).

## 2. One reduction of entropy

**Lemma.** For any uniformly sparse family and $\eta>0$, we can replace $X$ by a local observation of $Z$ and fresh independent finite-valued iid labels, preserving the prescribed laws and support, with entropy less than $\eta$. Every intermediate rate between this value and $h(X)$ is possible by the same kind of replacement.

We resample the hidden field. Use the family $\mathcal T$ of all left translates of $SK$, $S\in\mathcal S$. Preserving the law of the hidden labels on these sets suffices. Write $s$ for the hidden alphabet size.

**A small separating set.** Fix $0<\epsilon<1/4$. Choose finite nonempty $F$ so $|T\cap gF|\le\epsilon|F|$ for every $T\in\mathcal T$ and $g\in G$. Enlarge $D$ to include $F,F^{-1}$ and enough elements that $|D|\ge1/\epsilon$. Join distinct $x,y$ when $y\in xD$.

Given $\beta>0$, a local rule on fresh iid labels selects a set $B$ of probability $\Pr(e\in B)\le\beta$ whose complementary components have uniformly bounded size. Choose a finite left Følner set $W$ nearly invariant under $D$. At each $x$ choose the site with smallest independent uniform label in $xW$. For continuous labels the probability that $x$ and $xu$ choose different sites is

$$
\frac{|W\triangle uW|}{|W\cup uW|},\qquad u\in D,
$$

by looking at the minimum on the union. Finite uniform labels with ties broken by a fixed ordering of $W$ relative to each site change the probabilities arbitrarily little, by bounding the chance of ties on the finite union. Put $x$ in $B$ if its choice differs from a neighbor's. The union bound gives the desired $\beta$. On each complementary component $C$ the chosen site $w$ is constant, so $C\subset wW^{-1}$. Thus the component and boundary are locally readable. Choose a root in $C$ by an ordering of $W^{-1}$ relative to $w$.

**Conditional replacement.** Given the partition marks and the labels of $Z$ on $B$, the component fillings are independent with their ordinary boundary-conditioned distributions. Indeed the partition is independent of $Z$, and for each fixed partition the Markov property gives the distribution in any one component given everything outside it using only its boundary labels in $B$. Iterate on finite lists of components.

Write $m=|C|$, $b_C=|CD\setminus C|$. The double count in Section 1 gives

$$
|T\cap C|\le\epsilon |CF^{-1}|\le\epsilon(m+b_C).
$$

For each rooted shape and boundary assignment choose a distribution supported on the original conditional support that matches every marginal on up to $\epsilon(m+b_C)$ sites. Use the indicators of assignments on all these subsets as coordinates. By Carathéodory's theorem their expectation is a convex combination of at most

$$
1+\sum_{j\le\min(m,\epsilon(m+b_C))}\binom mj s^j \tag{2}
$$

original vectors. Choose this sparse distribution consistently by translation from the root. Null boundary assignments can be ignored.

Independently in each component use the sparse law with probability $\lambda$ and the original law otherwise. There are finitely many rooted shapes and boundary assignments up to translation. Thus one finite-valued independent label per root suffices, for instance a tuple with a draw for each possible law and an independent switch. This is a local observation of the augmented field. At every $\lambda$ the law on each $T$ is unchanged by conditional independence and the matched marginals, first on each finite subset and hence on the whole set. For $\lambda<1$ the support is unchanged. On a finite window all components meeting it can use the original laws with positive probability, and sparse sampling introduces no forbidden patterns. These conclusions pass to the observation $f$.

**Entropy cost.** At $\lambda=1$, in a large right Følner set $E$ first record $B\cap E$ and the hidden labels there, at entropy cost at most $|E|(H_2(\beta)+\beta\log s)$ for $\beta<1/2$, with $H_2$ binary entropy. Components meeting $E$ whose one-step neighborhoods leave $E$ cost $o(|E|)$ to record directly. Indeed their points in $E$ are in a fixed finite-width boundary layer since each component has at most $|W|$ sites. The remaining components and their exterior boundaries can be read from $B\cap E$ by taking components inside $E$ and checking containment of their neighborhoods.

For these remaining components $\sum_C b_C\le |D||B\cap E|$. A component with $b_C>m$ costs at most $m\log s\le b_C\log s$. In all others $m\ge |D|/2$ since $m+b_C\ge |D|$. Conditional on the recorded data the component has at most $m$ possible roots. Thus by (2) the logarithm of its number of possible words is at most

$$
\log(2m)+m\big(H_2(2\epsilon)+2\epsilon\log s\big).
$$

Here we used $\sum_{j\le pm}\binom mj\le\exp(mH_2(p))$ for $p\le1/2$, by weighting with the binomial probabilities. In particular there is no need to transmit the whole auxiliary partition process. Subadditivity bounds the new hidden entropy rate by

$$
H_2(\beta)+\beta(1+|D|)\log s+
\sup_{m\ge1/(2\epsilon)}\frac{\log(2m)}m+
H_2(2\epsilon)+2\epsilon\log s .
$$

First take $\epsilon$ small, fixing $F,D$, then $\beta$ small. A local observation cannot increase the rate since the fixed finite enlargement of a Følner set costs only $o(|E|)$ extra sites.

Finally the observed rate depends continuously on $\lambda$. Couple the switches using a common uniform variable at each root for the two parameter values, sharing all other draws. The disagreement probability at the observed origin is at most $|K|\,|\lambda-\lambda'|$. A stationary coupling with error $\rho$ on an alphabet of size $l$ bounds the difference of rates by $H_2(\rho)+\rho\log l$, by encoding the error indicators and corrected symbols. Thus we may stop strictly before $\lambda=1$ with entropy below $\eta$, and interpolate to any intermediate value. This proves the lemma.

## 3. Exact entropy and mixing

Start with $X^{(0)}=X$. For $a<h(X)$ use the lemma at stage $j$ to give the next field rate $(h(X^{(j)})+a)/2$. The hidden field at every finite stage is just $Z$ augmented with finitely many independent iid layers, still a finite-range Markov random field. Each field has the original support. In addition to $\mathcal S$ preserve all sets with at most $r_j$ sites, increasing $r_j$ strictly and taking it large enough to include the cardinality of a finite nonempty $E_j$ with

$$
H_{X^{(j)}}(E_j)/|E_j|\le h(X^{(j)})+1/(j+1).
$$

Every finite-dimensional law stabilizes, giving a stationary limit $Y$. All finite words have the original positivity status, so the supports agree. For every finite nonempty $E$ the limiting normalized entropy on $E$ is at least $a$, and the bounds for $E_j$ persist. The infimum rule gives exactly $h(Y)=a$. Taking $X$ itself covers the other endpoint.

Every joint moment of a fixed number of bounded cylinder functions, at **all** choices of translates, agrees with that at one finite stage. It suffices that $r_j$ dominate the sum of their support sizes. Products with iid layers preserve mixing of all orders, by independence on disjoint finite windows and approximation. Thus if $Z$ is mixing of all orders so is $Y$, first for cylinders and then for arbitrary events by approximation in measure. For ergodicity use the same argument with two functions and the mean ergodic theorem. In detail, along a two-sided Følner sequence the averaged correlations of cylinders at each finite stage tend to the product of their means if $Z$ is ergodic. For products of a hidden-field cylinder and an iid cylinder this follows because the iid correlation factors outside a finite set of translates, and finite linear combinations suffice. The equality of correlations transfers this criterion to $Y$. When $Z$ is iid the two separated groups of sites in the theorem have disjoint input windows at the matching finite stage, using $D_r=K_jK_j^{-1}$ for its observation window $K_j$. This finishes the proof.

## 4. Consequences

* For iid fair bits the exact criterion is uniform sparsity. The resulting zero-rate process has full support. Its independence range may depend on the number of sites. A single finite range valid for every order would imply positive entropy, by greedily selecting a positive fraction of sites in each finite set outside the forbidden differences and using their independence.
* In $\mathbb Z^d$ each proper affine hyperplane meets a side-$n$ lattice box in at most $n^{d-1}$ points by solving for one coordinate. Thus one field works simultaneously on all unions of any fixed number of such hyperplanes. More generally, the zero set of any nonzero real polynomial of degree at most $k$ meets a box in at most $kn^{d-1}$ points. Induct on dimension, writing the polynomial in the last variable with degree $j$. The leading coefficient has degree at most $k-j$ and off its zero set there are at most $j$ choices in each fibre. This proves the assertion also for whole algebraic hypersurfaces of bounded degree.
* In $\mathbb Z$, a translate of the squares dilated by any nonzero integer meets an interval of length $n$ in at most $1+\sqrt n$ points, by subtracting the first square from the last. All such sets can be tested together, even adjoining any bounded number of arbitrary extra times to each. Thus the present can remain a fair bit given all observations on the nonzero squares, although the entire future determines it by zero entropy.
* For a prescribed nondegenerate standard probability law one can get the same zero-entropy conclusion with that iid law on each $S$. Take countably many independent copies of the fair-bit construction, assemble uniform binary expansions site by site and apply a measurable map with the desired distribution. Every finite product has zero entropy and the increasing finite products generate, so the full action has zero Kolmogorov–Sinai entropy by approximation of finite partitions. Mixing of all orders passes by the same approximation. Necessity follows by taking a nonconstant binary quantization.

## 5. Brownian limits in every deterministic ordering

Take the fair-bit example on any $G$ above, coding the symbols as $-1,1$. Include all sets of size at most $2w$ in the tests for any fixed integer $w\ge1$. Write the result as $Y$. The same zero-entropy law has the following two properties.

* For every triangular array of distinct sites $g_{n,1},\ldots,g_{n,n}$ within each row and arbitrary deterministic signs $a_{n,i}$, the polygonal paths through

$$
\left(j/n,\ n^{-1/2}\sum_{i=1}^j a_{n,i}Y_{g_{n,i}}\right),\qquad 0\le j\le n,
$$

converge in distribution in $C[0,1]$ to standard Brownian motion.

* Let $F_n$ be any real multilinear polynomial of degree at most $w$ in finitely many distinct sites, with no constant term. Assume each site is used in at most $B$ monomials for a fixed $B$, the sum of squared coefficients is one and the largest absolute coefficient tends to zero. Then $F_n(Y)$ converges to a standard normal in distribution and in all moments.

**Proof.** Write $F_n=\sum_I c_I Y_I$ with distinct nonempty index sets and $Y_I=\prod_{g\in I}Y_g$. The $2w$-site laws give mean zero and variance one exactly. For a fixed cumulant order $r\ge3$, join two index sets if their sites lie within the finite differences $D_{rw}$ of Section 1, including the identity and taking the symmetric closure. The number of neighbors, counting the set itself, is at most $w|D_{rw}|B$. The joint cumulant of $r$ monomials vanishes unless the resulting graph on their $r$ occurrences is connected, since otherwise the variables split into two independent groups. This follows also by taking the mixed derivative of the log moment generating function. Every joint cumulant at order $r$ is bounded by a constant depending only on $r$, by the moment expansion and boundedness of the variables.

There are at most a constant number of connected ordered $r$-tuples with any specified first term, by enumerating spanning trees and choosing each child among the neighbors of its parent. Repetitions are allowed. Bound the product of coefficients by

$$
\max_I |c_I|^{r-2}\,(c_{I_1}^2+c_{I_2}^2)/2 .
$$

Summing with either of the first two positions fixed proves that the $r$th cumulant tends to zero. Thus the moments converge to the Gaussian moments, which determine the law. The dependence neighborhoods may grow arbitrarily fast with $r$.

For paths, apply the linear case to fixed linear combinations of disjoint time increments, after normalizing their variance. Pairwise independence gives the Brownian limiting covariance, with vanishing-variance combinations handled directly in $L^2$. For tightness, the same argument with $r=4$ bounds the fourth moment of any consecutive sum of $m$ signed terms by $C m^2$. After interpolation this gives a fourth moment bound $C'|t-s|^2$ for increments. Indeed for $t-s\ge1/n$ add the two partial end terms to the whole sum using the triangle inequality in $L^4$, and for smaller intervals use the slope bound $\sqrt n$. The standard moment criterion for tightness proves the assertion.

The array and signs are chosen independently of the realization. This is a statement of convergence in law for every deterministic array. For context see [*Smooth zero entropy flows satisfying the classical central limit theorem*](https://arxiv.org/abs/2210.10121) and the survey [*The method of cumulants for the normal approximation*](https://arxiv.org/abs/2102.01459).

## Context

The entropy infimum rule is classical. See Downarowicz, Frej and Romagnoli, [*Shearer's inequality and infimum rule for Shannon entropy and topological entropy*](https://arxiv.org/abs/1502.07459). For fixed finite orders, see Flaminio's [mixing independent tuples at entropy zero](https://doi.org/10.1090/S0002-9939-1993-1154245-2) and Hamdan's [matching of Markov marginals](https://doi.org/10.1016/S0019-3577(02)80028-3).

Pavlov's [*Minimal zero entropy subshifts can be unrestricted along any sparse set*](https://www.cambridge.org/core/journals/ergodic-theory-and-dynamical-systems/article/minimal-zero-entropy-subshifts-can-be-unrestricted-along-any-sparse-set/1357B8C6E5361EC6439CEA52634BD7A0) gives topological interpolation. Here we prescribe a probability law on every test set under one stationary measure. In the full-support fair-bit example the ambient subshift has positive topological entropy. For a different construction with zero topological entropy in one dimension see [Mixing and word growth](Mixing.md).
