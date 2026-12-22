# Arbitrarily slow growth of translated exceptional menus

Fix an infinite real set $`A`$. Given a compact set $`E`$, let $`D_K(E)`$ consist of all $`v\in\mathbb R^K`$ such that there are translations $`b_1,\ldots,b_K`$ with

```math
\forall a\in A\quad\exists l\le K\qquad b_l+v_l a\in E.
```

Each point can choose its own entry. We include vectors with a zero coordinate. The ordinary exceptional slopes are $`D_1(E)`$ with zero removed. The sets are Borel by projecting closed conditions on bounded parameter boxes and taking countable unions.

**Theorem.** Prescribe any sequence of finite sets $`F_n\subset\mathbb R^K`$ and any positive $`g(n)\to\infty`$. For each $`\eta>0`$ there is a compact $`E\subset[0,1]`$ of measure greater than $`1-\eta`$ such that for every sufficiently large $`n`$ and **every** translate $`u\in\mathbb R^K`$, the set

```math
F_n\cap(D_K(E)-u)
```

is covered by at most $`g(n)`$ coordinate hyperplanes of the form $`v_l=c`$. In particular for $`K=1`$ its cardinality is at most $`g(n)`$, regardless of the size, separation or arithmetic structure of $`F_n`$. One $`E`$ works for any prescribed countable collection of these data, including different infinite sets and different $`K`$.

For example take a list of all points of a countable additive subgroup of the line and let $`F_n`$ be the first $`n`$. The count is uniformly small in every translate of every sufficiently long prefix. One may also take $`F_n`$ to be a full grid of binary subset sums through position $`n`$. The same assertion applies to the pattern $`\{2^{-2^j}:j\ge1\}`$ and to sequences with arbitrarily larger gaps.

Related results address [exceptional parameters and Fourier decay](https://arxiv.org/abs/2611.15734) and [all translates for prescribed atomless laws](https://aixiv.online/abs/2612.00211). See also [Yi Yu on sublogarithmic covers](https://aixiv.online/abs/2612.00808), which allows growing numbers of translates on selected prefixes for prescribed atomless measures. Here the list length is fixed in each assertion, and the conclusion bounds actual finite configurations for all sufficiently large table indices. Its order of choices is important. The finite offset table may be arbitrarily large before any points of the infinite pattern are selected.

## One deletion, independently of table size

Fix $`0<p<1/4`$ and finite $`F\subset\mathbb R^K`$. We will delete an open set of relative length at most $`p`$ from the unit interval so that for every $`u`$, any subfamily of $`F\cap(D_K(E)-u)`$ with no repeated value in any coordinate has size at most $`C_K p^{-2K}`$. Here $`E`$ is the complement. The table will affect the frequencies but not the cost.

Set $`c=p/(2K)`$ and put $`e(t)=\exp(2\pi i t)`$. We first prove the following finite sampling fact. For any finite collection of nonzero real vectors $`w\in\mathbb R^K`$ and any $`\rho>0`$, one can choose finitely many $`a_i\in A`$ and positive integers $`L_1,\ldots,L_K`$ such that simultaneously

```math
\left|\frac1M\sum_{i=1}^M e\left(a_i\sum_l L_l w_l\right)\right|<\rho.
```

We can assume $`A`$ bounded, since for unbounded $`A`$ the only possible lists have a zero coordinate, giving the theorem directly. Subtract a limit point from $`A`$, which changes only the translations and multiplies each displayed average by a constant of modulus one. Choose distinct nonzero terms approaching zero from one side.

First choose a finite list of real vectors $`t_i\in\mathbb R^K`$ giving averages of $`e(t_i\cdot w)`$ of modulus below $`\rho/2`$. Indeed averages on expanding boxes tend to zero for each nonzero $`w`$ by one-dimensional integration, and a sufficiently fine equal-volume subdivision supplies the finite averages. In the torus with coordinates indexed by $`w`$, let $`\Phi(t)=(t\cdot w\bmod1)_w`$. For any fixed accuracy $`\epsilon`$ its image on a sufficiently large centered box is an $`\epsilon`$-net in the closure of its image, by compactness. Thus the image of **every translate** of that box is also such a net, since the closure is a compact subgroup.

Here are the simultaneous choices. Take $`\epsilon`$ small enough that circular error $`3\epsilon`$ changes the exponential by less than $`\rho/2`$. Let $`R`$ be the box radius in the preceding paragraph, and choose $`\zeta>0`$ so a change by $`\zeta`$ in maximum norm changes every component of $`\Phi`$ by less than $`\epsilon`$. Start with an unrestricted real frequency vector. Choose $`|a_M|<\zeta/4`$ and working backwards successively choose the remaining $`|a_i|`$ so small that $`|a_{i-1}|/|a_i|<\zeta/(4(R+\zeta))`$. At the first step take a positive box of radius $`(R+\zeta)/|a_1|`$ lying entirely above one in each coordinate. For each step $`i`$, the central box of radius $`R/|a_i|`$ inside the available box has image under $`L\mapsto\Phi(a_iL)`$ within $`\epsilon`$ of the target $`\Phi(t_i)`$ at some point. Retain a closed box of radius $`\zeta/(2|a_i|)`$ there. It fits and preserves the approximation with error below $`2\epsilon`$. The ratio condition permits the next step, and the last box contains an integer vector. This proves the sampling fact.

## A covering estimate by a second moment

Let $`\psi(t)=\max(1-\|t\|/c,0)`$ where $`\|t\|`$ is distance to the nearest integer. Its Fourier coefficients are nonnegative, sum to one, and have constant term $`c`$, by the normalized self-convolution formula. Put $`\Psi=\psi^{\otimes K}`$ and $`m=c^K`$. Choose a cutoff $`H`$ so the Fourier mass outside the box of radius $`H`$ is below $`m^2/16`$. Use the sampling fact with $`\rho=m^2/16`$ for the following nonzero vectors, where $`\odot`$ denotes componentwise multiplication.

* $`k\odot(v-v')`$ for $`v,v'\in F`$ differing in every coordinate and $`0<\|k\|_\infty\le H`$.

Delete all $`z`$ with $`\|L_l z\|<c`$ for at least one $`l`$. This costs at most $`2Kc=p`$. Suppose $`v_1,\ldots,v_N`$ are a surviving list of offsets differing pairwise in every coordinate, for the same arbitrary shift $`u`$. Write $`b_j`$ for their individual translation vectors, and $`L=(L_l)_l`$. At each probe $`i`$ the function on the torus

```math
P_i(y)=\frac1N\sum_{j=1}^N\Psi(y+L\odot b_j+a_i L\odot v_j)
```

vanishes at $`y=a_i L\odot u`$. Its mean is $`m`$. Expanding at this zero and averaging in $`i`$ yields

```math
m\le\sum_{0<\|k\|_\infty\le H}\widehat\Psi(k)\frac1M\sum_i
\left|\frac1N\sum_j e(k\cdot(L\odot b_j+a_i L\odot v_j))\right|+m^2/16.
```

For each nonzero mode the mean square of the inner average is at most $`1/N+\rho`$ by the sampling fact. Since the Fourier weights sum to one, Cauchy–Schwarz gives $`m\le\sqrt{1/N+\rho}+m^2/16`$, hence $`N\le 2m^{-2}`$.

Finally a maximal list of offsets differing in every coordinate covers all surviving offsets by the $`KN`$ coordinate hyperplanes through its entries.

## All sufficiently large indices

Use costs $`p_j`$ with sum below $`\eta`$. For each $`j`$ choose an increasing cutoff $`n_j`$ so large that $`g(n)`$ dominates the preceding hyperplane bound for $`p_j`$ whenever $`n\ge n_j`$. Apply one deletion to the finite union of $`F_n`$ for $`n_j\le n<n_{j+1}`$. The compact complement of the open deletions has the desired measure. Countably many sets of data can be combined by splitting the budget.

## Sparse randomness with no prescribed positions

Let $`w_j`$ be any prescribed nonzero real numbers with $`\sum_j|w_j|<\infty`$, and prescribe $`h(n)\to\infty`$. The compact set can be chosen so that for **every** independent Bernoulli sequence $`X_j`$ with $`\sum_{j\le n}\operatorname{Var}X_j\ge h(n)`$ eventually, the law of

```math
u+\sum_j w_j X_j
```

gives zero mass to $`D_1(E)`$ for every $`u`$. Biases and the positions of deterministic digits may be chosen after $`E`$. Indeed take $`F_n`$ to be all prefix sums and $`g(n)=\max(1,h(n))^{1/4}`$. Condition on the tail. At most $`g(n)`$ possible prefix values can work, and each atom has mass $`O(h(n)^{-1/2})`$.

For the atom estimate, complement bits as needed to make all weights positive. Realize a Bernoulli variable of mean $`p_j`$ by using a fair bit with probability $`2\min(p_j,1-p_j)`$ and otherwise the more probable constant. Choose these switches independently. The expected number $`V`$ of fair bits is at least $`2h(n)`$ for late prefixes. Its variance is at most $`V`$, so fewer than $`V/2`$ fair bits occur with probability at most $`4/V`$. Conditional on the switches, subsets attaining any exact sum form an antichain. With $`l`$ fair bits the largest probability is at most $`\binom l{\lfloor l/2\rfloor}/2^l=O(l^{-1/2})`$ by Sperner's theorem. This proves the estimate without separation of subset sums.

For vector series with independent increments across indices the same conditioning works whenever each coordinate's maximal prefix atom is $`o(1/g(n))`$ and the possible prefix vectors belong to the prescribed finite sets. No independence across coordinates is needed.

These conclusions allow isolated exceptional slopes.
