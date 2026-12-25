# Universal optimization on maximum codes of an unlabeled path power

A single pair of parameter-free first-order formulas, observing **ordinary maximum codes** in powers of the four-vertex path, realizes every lower semicomputable rate in the unit interval by varying a positive integer moment and applying explicit affine changes of scale. The formulas see only graph adjacency and the chosen code as a unary predicate. They receive no coordinates, ordering, distinguished word or extra relation. The same maxima result when all codes are allowed.

The underlying graph has ordinary Shannon capacity two. The additional information is in an optimized statistic of its codes. We also give an exact criterion for replacing such an optimization by a single ordinary graph in every product context, including rational changes of the relative block lengths.

All logarithms are binary. A code is an independent set and powers use strong product. Let $`G=P_4`$.

## 1. Decoding a finite structure

For the proof label the path in order $`0_o,0_i,1_i,1_o`$. Call the subscript outer or inner. The two cliques indexed by the bit show that a code in $`G^n`$ has at most one vertex of each bit word. All outer words give equality. Thus a maximum code chooses exactly one representative per bit word.

Here and below, statements about definability mean that the indicated tests can be expanded into first-order formulas of fixed finite length. Write $`u\preceq v`$ for inclusion of closed neighborhoods. This is first-order by a universal quantifier over vertices. It is a product over sites of disjoint unions of two two-element chains, one chain per bit choice, since closed neighborhoods take products and on the path only the outer neighborhood is strictly contained in the corresponding inner one. The maximal vertices are precisely all-inner words. They form a clique. Every vertex $`u`$ has a unique maximal element above it, denoted by $`\widehat u`$, giving its bit word.

Vertices covered by a maximal element have exactly one outer letter. Their sets of confusable maximal vertices, called traces here, are exactly the half cubes fixing one bit. Equality of traces is definable, and two such classes are complements exactly when their traces are disjoint. This recovers the coordinates as unordered complementary pairs by a definable quotient. Quantification over a quotient uses representatives and equality of the represented classes. Restricting to a chosen code $`C`$, require that there be a maximal vertex of the order in $`C`$. There can be only one. Call it the origin and orient each coordinate so that the half containing it is zero. We can now test whether a coordinate belongs to the support of $`u`$ by testing which half contains $`\widehat u`$. We can also read whether $`u`$ is outer there. Indeed this happens exactly when the set of confusable maximal vertices of $`u`$ lies in one of the two halves there, by the product description.

Require a row of $`C`$ with each singleton support. These rows are unique. For distinct coordinates $`a,b`$ declare $`a<b`$ if the row supported on $`\{a\}`$ is outer at $`b`$. Require that comparability, including equality, be an equivalence relation and that $`<`$ order each class strictly and linearly. Call the classes blocks. All requirements thus far are first-order. If one fails, declare the code unaccepted and all selected sets below empty.

**Freedom of representation.** Any partition into linearly ordered blocks is realized by a maximum code. Take the all-inner zero word as origin. For a nonempty support $`S`$ choose the word outer at every one, and freely choose inner or outer at each zero. Different supports distinguish in any coordinate of disagreement, since the one there is outer. Singleton rows implement the orders. All rows of support size at least two are still free to carry arbitrary bits at their zero positions.

In each sufficiently large block we can consequently store **arbitrary interpretations of any fixed finite relational signature of positive arities** on its coordinates, independently in each block. For a tuple with at least two distinct entries, use the row whose support is the set of its entries. For a tuple with only one distinct entry add the first other coordinate of the block to its support. For each resulting support $`S`$ there are only boundedly many possible relation names and tuple patterns in the ordered set $`S`$, since its size is bounded by the largest arity or two. Reserve a different position among the first boundedly many members of the block outside $`S`$ for each name and pattern. Read outer as true. All tests are first-order by finite enumeration of the patterns. The rows used have zero support outside the block. If a required row is missing, or the block is too small, use the idle action described below. In constructing maximum codes all these bits are independent choices. This proves the assertion without any presumed interpretation of positions in the ambient graph.

Moreover, in a product of two accepted codes the origin is the product origin. Singleton rows on one side use the origin on the other side, so there are no cross comparisons. The blocks and their decoded structures are precisely the old ones. A product with an unaccepted code is unaccepted, since existence of an origin and of singleton rows descends to each factor and the order tests restrict to each side.

## 2. Exact profile realization

Let $`D`$ be a computably enumerable set of rational probability vectors on $`d`$ colors. There are first-order tests assigning each coordinate of an accepted code one color or idle. Write $`m_j`$ for the number colored $`j`$ and $`p_j=m_j/n`$. Then

* Every accepted code has $`p`$ in the convex hull of $`D\cup\{0\}`$.
* The closure of the profiles of accepted maximum codes is $`P=\overline{\operatorname{conv}}(D\cup\{0\})`$.
* Profiles combine by length-weighted averaging on products. Every $`p\in P`$ is a limit of profiles of maximum codes along **all** sufficiently large lengths.

Here is a proof. Take the enumerable set of nonnegative integer vectors $`b`$ of positive sum whose normalization lies in $`D`$. By the [Davis–Putnam–Robinson–Matiyasevich theorem](https://doi.org/10.1070/IM1971v005n01ABEH001005) it has a single polynomial representation with nonnegative integer witnesses. In the decoded structure of a block require cardinalities $`b_j`$ of unary relations and additional unary relations for the witnesses and intermediate values. A finite list of additions, multiplications, constants and equalities suffices by moving negative terms to the other side. Each cardinality equality has a binary bijection as certificate. A sum uses separate bijections onto two parts of a disjoint partition of its result. A product uses a ternary relation giving a bijection from the Cartesian product onto the result. Totality, uniqueness and surjectivity are first-order. Fixed constants use finitely many variables. The relations need not have disjoint underlying sets except where specified.

Require also disjoint color sets in the block, of cardinalities $`t b_j`$ for a common positive cardinal $`t`$, using the same multiplication test. The remainder is idle. All certificates are read from the code by Section 1. A block failing any test is entirely idle. Thus each valid block contributes a scaled member of $`D`$ with scale at most one. Conversely, for any fixed $`b`$ and witnesses, every sufficiently large multiple of $`\sum b_j`$ has room for their finitely many values and for all relation bits. Use one block, choosing $`t`$ to fill it exactly. Singleton blocks give arbitrary idle padding. The product law now gives the asserted closure. To approximate a fixed finite convex combination along all lengths, take copies of fixed realizing blocks with multiplicities rounded down from the desired length fractions and fill the bounded remainder by idle blocks. Approximating a point of the closure to successively smaller errors proves the final assertion.

For color $`j`$ define $`U_j(C)`$ to consist of the rows in $`C`$ whose support is contained in the positions of color $`j`$. These are parameter-free unary first-order tests in the graph with predicate $`C`$. On accepted codes

```math
|U_j(C)|\le 2^{m_j},
```

with equality on every accepted maximum code. The sets multiply exactly on products. Even for arbitrary codes, a maximum code can match their decoded counts or improve them. Indeed retain the ordered blocks and the relation bits of all successfully decoded blocks, realize these by Section 1, and replace failed blocks by idle singletons. Hence every nonnegative weighted product of the selected sizes, with some positive weight, has exactly the same finite maximum over all codes and over maximum codes.

For $`w\in\mathbb R_{\ge0}^d`$ with a positive component, omitting zero exponents, we obtain

```math
\lim_{n\to\infty}\frac1n\log\max_C\prod_j |U_j(C)|^{w_j}
=\max_{p\in P} w\cdot p.
\tag{1}
```

Thus unrestricted reoptimization of this statistic yields the support function of the entire prescribed body.

## 3. One observer for all lower semicomputable rates

Fix a uniform sequence $`(r_k)_{k\ge1}`$ of lower semicomputable reals in $`[0,1]`$ containing all such reals. For example enumerate all enumerations of rationals, retain running maxima clipped to the interval and include zero. We can prescribe the first term to be the sum of $`4^{-j-1}`$ over halting indices $`j\ge0`$. Its Turing degree is exactly halting by the geometric tail separating each successive digit.

There are **two fixed formulas** $`U,V`$ such that for every positive integer $`k`$,

```math
\lim_n\frac1n\log\max_C |U(C)|\,|V(C)|^k
=\frac k2+\frac1{8k}+k\delta_k r_k,
\qquad
\delta_k=\frac{(1/k-1/(k+1))^2}{16}.
\tag{2}
```

Take in Section 2 three colors and put $`s_j=1/j`$. For each rational stage approximation $`a`$ increasing to $`r_j`$, include

```math
(x_j,y_{j,a},1-x_j-y_{j,a})
=\left(\frac{s_j}4,\ \frac12-\frac{s_j^2}8+\delta_j a,\ 1-x_j-y_{j,a}\right),
```

where the third entry is defined by the first two. These are probability vectors. Use the first two selected sets. The directional value divided by $`k`$ is

```math
y_{j,a}+x_j/k=\frac12+\frac{s_k^2}8-\frac{(s_j-s_k)^2}8+\delta_j a.
```

For $`j\ne k`$ the loss strictly dominates the perturbation, since $`\delta_j\le(s_j-s_k)^2/16`$. This proves (2) by (1). For each fixed $`k`$ all competing indices have a uniform strict gap by isolation of $`s_k`$. Consequently the maximizing profile in $`P`$ is unique, with $`j=k`$ and $`a=r_k`$. Any sequence of codes asymptotically attaining (2) has profiles converging to that point by compactness. This also forces the individual normalized log sizes to converge to its first two entries, since both exponents are positive and the size bounds in Section 2 hold separately.

Already for one unary test, the possible limiting optimized rates when the formula varies are exactly the lower semicomputable numbers in $`[0,1]`$ **within the class of tests with multiplicative selected sets and positive maximum at every length**. For realization use $`D`$ consisting of $`(a,1-a)`$ for the rational lower approximations and take the first color. Conversely finite maxima are computable by finite enumeration and multiplicativity of selected sets makes them supermultiplicative after maximization. The rate is the supremum by concatenation. These arguments work with either range of codes.

## 4. Reoptimizing ordinary graph products

Instead of counting selected rows, give each color $`j`$ a nonempty graph $`F_j`$ and give idle positions a singleton. Also allow fixed nonempty graphs $`H_1,\dots,H_s`$ at nonnegative rational intensities $`u_l`$. For each accepted maximum code, form

```math
\bigboxtimes_j F_j^{m_j}\boxtimes
\bigboxtimes_l H_l^{\lfloor n u_l\rfloor}.
```

Let $`R_P(u)`$ be the limiting normalized log of the largest independence number of this graph as the original code varies. The same value holds with all accepted codes. Both optimizations are free within the stated construction.

A graph spectral point $`f`$ is normalized on edgeless graphs by their size, additive on disjoint unions, multiplicative on strong products and monotone for maps preserving distinct nonadjacent pairs. Use [Zuiddam's spectrum theorem](https://arxiv.org/abs/1807.00169), which gives $`\Theta(A)=\min_f f(A)`$. For any finite list of graphs let $`Z`$ be the closed convex hull of their simultaneous log values over these points. It is compact since each value before taking logs lies between one and the number of vertices. Use subscripts to denote the corresponding coordinate lists, and put $`h_P(v)=\max_{p\in P}p\cdot v`$. Then

```math
R_P(u)=\max_{p\in P}\min_{z\in Z}(p\cdot z_F+u\cdot z_H)
=\min_{z\in Z}\big(h_P(z_F)+u\cdot z_H\big).
\tag{3}
```

For the upper bound apply the spectral bound on independence number to each graph product. For the lower bound fix one accepted maximum code of length $`L`$ realizing a profile $`p`$. Repeat it to clear the denominators of the $`u_l`$ and obtain a block of length $`L'`$ with integral context counts. Repeat this entire block and pad any remainder with idle sites, fixing arbitrary letters on any unused context factors. Ordinary capacity of the block product gives the inner minimum by spectral duality. Density of such profiles and the uniform Lipschitz bound from finite graph sizes give the first equality, including existence of the limit. The second is finite-dimensional minimax for a continuous bilinear payoff on compact convex sets, equivalently by approximating both sets by finite convex hulls and applying finite matrix game duality.

## 5. Exact preservation in every product context

Fix a proposed replacement graph $`B`$. Compare (3) with the ordinary product in which the color factors are replaced by $`B^n`$. The following conditions are equivalent.

1. The two rates agree for every finite list of auxiliary graphs and every nonnegative rational intensity vector.
2. For each finite graph list containing $`F_1,\ldots,F_d,B`$, at every coordinatewise minimal point $`z`$ of its convexified log spectrum $`Z`$,

```math
h_P(z_F)=z_B.
\tag{4}
```

Thus the test uses only ordinary spectral data on the proposed graphs and the support function of the requested profiles. Importantly it tests the lower boundary **after convexification**.

For a fixed list, allow every graph in it as an auxiliary, so $`u`$ ranges over all nonnegative directions by continuity and rational approximation. If (4) holds, both minima agree since a coordinatewise increasing continuous function on $`Z`$ has a minimal point among its minimizers. Indeed one can further minimize the coordinate sum there. Here increasing allows equality.

Conversely for either $`g(z)=h_P(z_F)`$ or $`g(z)=z_B`$ form the closed convex upper set

```math
E_g=\{(z,t):z\in Z,\ t\ge g(z)\}+\mathbb R_{\ge0}^{\dim_{\rm amb} Z+1},
```

where the dimension means the length of the graph list. Closedness follows from compactness of $`Z`$ and continuity. Lower support values at $`(u,1)`$ are exactly the rates being compared. By homogeneity these determine them for every nonnegative direction with last component positive. At last component zero they are identical since both projections have the same upper closure. A closed convex upper set is determined by these values by separation, since a linear functional bounded below on it has nonnegative coefficients. Thus the two sets agree. At a coordinatewise minimal $`z`$ the lowest height over that exact point is $`g(z)`$, proving (4).

In particular for edgeless color graphs of sizes $`2^{w_j}`$ with nonnegative integer weights, every context has the additive shift $`h_P(w)`$ in bits. Formula (2) therefore persists after adding arbitrary product contexts. The observer still selects the color multiplicities. Neither the first-order predicate nor the choice of a color profile is part of ordinary Shannon capacity of the path itself.
