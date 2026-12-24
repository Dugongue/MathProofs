# Simultaneous activation with prescribed graph factors

Let $`G`$ range over nonempty finite simple graphs. Denote the edgeless graph on $`h`$ vertices by $`E_h`$ and the strong power by $`G^n`$. Write $`X\preceq Y`$ for a map taking distinct nonadjacent pairs in $`X`$ to distinct nonadjacent pairs in $`Y`$. Such maps preserve codes, compose, and respect strong products and disjoint unions. In particular they imply inequalities for independence numbers $`\alpha`$ and Shannon capacities

```math
\Theta(G)=\sup_{n\ge1}\alpha(G^n)^{1/n}=\lim_{n\to\infty}\alpha(G^n)^{1/n}.
```

The limit follows from concatenation. A code in a product is an independent set, with no conditions on the letters or their frequencies.

We show how to approximate arbitrary graph factors by families of channels with elementary exact behavior on every small subfamily. The modular intersection idea goes back to [Alon](https://web.math.princeton.edu/~nalon/PDFS/shann3.pdf). The assignment of different characteristics to different groups of users is related to [Alon and Lubetzky](https://arxiv.org/abs/math/0608083). The feature needed here is a pair of maps in opposite directions with controlled loss, retaining an arbitrary graph through both maps.

## Theorem

Fix $`k>t\ge 1`$ and $`g\ge 2`$. For every sufficiently large integer $`r`$ there are integers $`U,T`$ with

```math
g^{2r}<U<2g^{2r},\qquad T\le U,
```

and for every graph $`G`$ on at most $`g`$ vertices there are $`k`$ connected graphs $`Y_i(G)`$ of diameter two. Each has a specified independent set of size $`T`$, called the baseline. The choices are effective. They have the following properties.

* In a product of any length $`n`$ using at most $`t`$ distinct indices $`i`$, the product of the baselines is the unique maximum code. A code containing a word outside the baseline in $`j\ge 1`$ positions has size at most $`T^n-(T/2)^j`$. The graph $`G`$ may differ at every position.
* Put $`S(G)=\boxtimes_{i=1}^k Y_i(G)`$. Then

```math
E_{U^{k-t}}\boxtimes G^{rk}
\preceq S(G)
\preceq E_{U^k}\boxtimes G^{rk}.
\tag{1}
```

In particular for **every** auxiliary graph $`B`$ and every $`n\ge1`$,

```math
U^{(k-t)n}\alpha(G^{rkn}\boxtimes B)
\le \alpha(S(G)^n\boxtimes B)
\le U^{kn}\alpha(G^{rkn}\boxtimes B).
\tag{2}
```

This follows by taking products in (1), since $`E_h\boxtimes X`$ is a disjoint union of $`h`$ copies of $`X`$. The ratio of the outside bounds, per simulated copy of $`G`$, is $`U^{t/(rk)}<(2^{1/r}g^2)^{t/k}`$. Choosing $`k`$ large compared to $`t`$ makes this arbitrarily close to one.

## The construction

Choose a prime $`U`$ in the stated interval by Bertrand's postulate and take $`r`$ large enough that $`U\ge k`$. Let $`C\subseteq\mathbb F_U^k`$ be the set of evaluations at $`k`$ fixed distinct points of polynomials of degree below $`k-t`$. There are $`U^{k-t}`$ words in $`C`$, and every two distinct words differ in at least $`t+1`$ positions by the root bound.

Put $`b=k\lceil\log_2 U\rceil`$. Assign each word $`x\in C`$ a different $`b`$-element subset $`D_x`$ of a $`2b`$-element ground set. We may choose one element from each of $`b`$ disjoint pairs. For every $`t`$-subset $`A\subseteq[k]`$ choose a distinct prime $`p_A>\sqrt b`$. Repeated use of Bertrand's postulate allows the largest prime $`p_*`$ to be $`O_k(\sqrt b)`$.

Use over $`\mathbb F_{p_A}`$ the matrix on $`C`$ given by

```math
M_A(x,y)=1-(|D_x\cap D_y|-b)^{p_A-1}.
```

It has diagonal one. For $`x\ne y`$, at most one of these matrices has a nonzero entry there. Indeed $`b-|D_x\cap D_y|`$ is between one and $`b`$, so cannot be divisible by two of the primes. Each matrix has rank at most

```math
R=\sum_{h=0}^{p_*-1}\binom{2b}{h}.
```

For fixed $`x`$, the row is a polynomial in the indicator coordinates of $`D_y`$ of degree below $`p_*`$. Reducing powers of binary coordinates gives the stated spanning set of monomials. Since $`b=O_{k,g}(r)`$, we have $`\log R=O_{k,g}(\sqrt r\log r)`$. Thus we may take $`T=2Rg^r\le U`$ for all sufficiently large $`r`$. The elementary inequalities on the chosen integers can themselves be used to select $`r`$.

Let $`X_i`$ be the graph on $`C`$ in which distinct $`x,y`$ are adjacent if $`x_i=y_i`$ or $`M_A(x,y)\ne0`$ for some $`A`$ containing $`i`$. The $`i`$th coordinate gives $`X_i\preceq E_U`$. The diagonal map $`x\mapsto(x,\ldots,x)`$ gives an independent set of size $`U^{k-t}`$ in $`\boxtimes_i X_i`$. Indeed for each distinct pair at least one of its $`t+1`$ or more differing positions lies outside the sole possible exceptional set $`A`$.

Define

```math
Y_i(G)=E_T\vee(X_i\boxtimes G^r),
```

where the join adds all edges between parts. These graphs are connected with diameter two. Taking all the second parts and using the diagonal map proves the lower map in (1). For the upper map send the second part to $`E_U\boxtimes G^r`$ by retaining the $`G^r`$ factor and the $`i`$th label. Send the $`T`$ baseline letters to different labels with a fixed $`G^r`$ letter. Cross pairs in the join need no separation. This proves (1).

## Exact behavior on small subfamilies

Consider an arbitrary product using indices from a single $`t`$-subset $`A`$. A matrix fits a graph if its diagonal is one and its entries on distinct nonadjacent pairs are zero. For each position the matrix $`M_A`$ fits $`X_i`$. Tensor it with the identity on the vertices of $`G^r`$ at that position. The result fits the second part of $`Y_i(G)`$ and has rank at most $`Rg^r=T/2`$ over the same field in all positions.

Write such a fitting matrix as pairings of row vectors with column vectors in dimension $`T/2`$ by a rank factorization. Extend the representation to dimension $`T`$, using the first $`T/2`$ coordinates for both vectors of every second-part letter, and the same standard unit vector for both vectors of each baseline letter, with a different vector for each baseline letter. The resulting matrix fits the join. Taking products of the vectors fits the product graph. The row vectors of any code are linearly independent, since their pairings with the corresponding columns form an identity matrix.

Suppose the code contains a word using the second part at $`j\ge1`$ positions. Consider the $`(T/2)^j`$ basis indices that agree with its baseline letters where present, and use only the last $`T/2`$ basis indices elsewhere. We may order the baseline letters separately in every position so that each baseline letter of the specified word also lies in the last half. Every row with any second-part position vanishes on these indices. A pure baseline word at any of these indices is forbidden by the specified word, since the two cannot be distinguished in any position. All code rows therefore vanish on the displayed set of indices. The dimension bound proves the stated loss. Pure baseline words are pairwise distinguishable, giving uniqueness and the exact maximum.

The same proof gives a unique maximum for any disjoint union of such products, with the baseline sets taken summand by summand. In particular every disjoint union of $`h`$ of the channels with at most $`t`$ different indices has independence number $`(hT)^n`$ in power $`n`$, with a unique maximum code. In the union of all $`k`$ channels this conclusion still holds for $`n\le t`$, because each summand in the power uses at most $`n`$ indices.

## Simultaneous estimates and uniform reductions

The maps in (1) extend simultaneously through arbitrary expressions using strong product and disjoint union, with arbitrary other graphs left unchanged. For example, fix $`G_1,\ldots,G_m`$ of order at most $`g`$, and put

```math
H_j=E_{U^k}\boxtimes G_j^{rk},\qquad S_j=S(G_j).
```

Let $`P`$ be any nonzero polynomial with nonnegative integer coefficients in the indicated graph variables, of total degree at most $`d`$. The coefficients may even be fixed graph factors, one per term. Then

```math
P(S_1,\ldots,S_m)\preceq P(H_1,\ldots,H_m)
\preceq E_{U^{td}}\boxtimes P(S_1,\ldots,S_m).
```

Indeed each variable in each monomial costs at most $`U^t`$ copies for the second comparison. Pad to the largest copy count and retain summand labels. These comparisons hold before taking any capacity limit and so remain valid after adjoining any side graph.

**Uniform approximation.** Fix any integer $`t\ge1`$ and rational $`D>1`$. Uniform approximation of ordinary Shannon capacity to prescribed absolute precision is equivalent to approximation within a factor $`D`$ on either of the following restricted families, supplied with their decompositions.

1. The full product $`S(G)`$ of the constructed graphs.
2. The single graph $`J(G)=\bigsqcup_{i=1}^k Y_i(G)`$.

Every group of at most $`t`$ components in the second problem has its full independence sequence and unique maximum codes specified by the construction. In the first problem the corresponding statement holds for subproducts, including arbitrary repetitions.

The bounds for $`S(G)`$ follow directly from (1). For the disjoint union one has

```math
k U^{1-t/k}\Theta(G)^r\le\Theta(J(G))\le k U\Theta(G)^r.
```

The upper bound uses the separate maps to $`E_U\boxtimes G^r`$ with the summand label retained. For the lower bound expand $`J(G)^{kn}`$ and retain the summands using each channel $`n`$ times. They are disjoint copies of $`S(G)^n`$, numbering at least $`k^{kn}/(kn+1)^k`$ since the balanced multinomial coefficient is largest. Take roots and limits.

If a reported value $`z`$ is between $`1/D`$ and $`D`$ times the true capacity, then

```math
(z/U^k)^{1/(rk)}
\quad\text{or}\quad
(z/(kU))^{1/r}
```

respectively estimates $`\Theta(G)`$ within a multiplicative factor at most $`D^{1/r}(2^{1/r}g^2)^{t/k}`$ in both directions. Since $`\Theta(G)\le g`$, first choosing $`k`$ large and then $`r`$ large gives any prescribed absolute precision, allowing slack for approximate roots. The reverse direction follows from $`\Theta\ge1`$ on nonempty graphs.

The reduction changes the constructed graph with the requested precision. Even if a noncomputable capacity occurs, this argument alone does not show that a particular one of these products or unions has that degree. It also leaves open whether a finite graph of halting degree exists.
