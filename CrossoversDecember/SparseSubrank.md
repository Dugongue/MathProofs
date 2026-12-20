# A sharp sparsity law for the gap between border and asymptotic subrank

Let $T$ be a nonzero order-$d$ tensor over any field, $d\ge3$. In fixed bases write $S$ for its support and $N=|S|$. Let $B(T)$ be the geometric border subrank, the largest diagonal size in the Zariski closure of linear images over an algebraic closure. Write $Q(T)$ for the largest size achievable by linear maps over the original field.

**Theorem.** One has

$$
\widetilde Q(T)^d\le B(T)\, N^{d-1},\qquad
\widetilde Q(T)=\lim_{k\to\infty}Q(T^{\boxtimes k})^{1/k}.
$$

Here powers group factors mode by mode. The limit exists by supermultiplicativity. In particular $N$ may be replaced by the minimum support size over changes of bases.

Equality occurs exactly on the following supports, up to ignoring unused indices.

* A matching.
* A disjoint union of equal-size stars, with equally many stars centred in each mode. A star consists of entries sharing a single coordinate and having pairwise distinct coordinates in every other mode. Disjointness means that distinct stars use disjoint indices in every mode.

The upper bound is constructive. A polynomial-time algorithm on $S$ alone produces a diagonal degeneration of size at least $\widetilde Q(T)^d/N^{d-1}$. It uses coordinate deletion, scaling by integer powers of a parameter, and a final normalization of the nonzero entries. Neither the asymptotic subrank nor an optimizing distribution is needed by the algorithm.

The support perspective is related to [The complexity of tensor subrank and border subrank](https://hexagonmath.org/2612.02495), Chapter 12. The key step here is a one-copy extraction from arbitrary supports, without any tightness or freeness assumptions.

## Finding the diagonal

Write $D(v)$ for the number of support entries using vertex $v$, where vertices in different modes are distinct. Distinguish the last mode. For each of its used indices $z$, choose a single entry $e(z)$ ending there that minimizes

$$
P(x)=\prod_{i<d}D(x_i).
$$

Break ties lexicographically. There exist integer weights on the vertices in the first $d-1$ modes whose sum has exactly these unique minimizers on all fibres. Indeed use $\log D(v)$ as weights, followed by a small lexicographic perturbation.

For explicit polynomial bit complexity, give each vertex in a mode an index from $0$ to $N-1$. Let $J(x)$ encode the first $d-1$ indices in base $N+1$, and put $K=(N+1)^d$. Use costs $K\sum_{i<d} w(x_i)+J(x)$, with integer $w(v)$ within one of $8dN^d\log D(v)$. Distinct products have logarithms differing by at least $1/N^{d-1}$ by the mean value theorem. This scaling preserves strict comparisons. Logarithms to the required accuracy can be computed by dividing by a power of two into $[1,2]$ and using the series $\log t=2\sum_{j\ge0}((t-1)/(t+1))^{2j+1}/(2j+1)$, also for $\log 2$. The ratio inside the powers has absolute value at most $1/3$, so polynomially many bits and terms suffice.

Place the negative minimum cost on $z$. Scaling basis vectors by the corresponding powers of a parameter leaves exactly the chosen entries at exponent zero, all others at positive exponent. In the first $d-1$ modes independently let each used vertex choose a uniformly random incident entry of the **original** support. Keep a selected entry $e(z)$ if every one of its first $d-1$ vertices chooses it. The kept set is a matching of expected size

$$
M=\sum_z \frac1{P(e(z))}.
$$

The conditional expectation can be maintained by summing the remaining probabilities for the selected entries. Fix each choice in turn to maximize it, obtaining at least $M$ entries deterministically with polynomially many rational operations of polynomial bit size. Delete all other last-mode vertices. The exponent-zero tensor is now a matching and can be normalized to a diagonal. In particular $B(T)\ge M$.

## Entropy bound

For any distribution on $S$ let $X$ be its random entry, $p_i$ its marginals, and $H_i$ their entropies using natural logarithms. The logarithmic sum inequality, fibrewise minimization, and nonnegativity of relative entropy give

$$
\begin{aligned}
\log M
&\ge H_d-\mathbb E\log P(e(X_d))\\
&\ge H_d-\sum_{i<d}\mathbb E\log D(X_i)\\
&\ge \sum_i H_i-(d-1)\log N.
\end{aligned}
$$

Indeed the last inequality uses the comparison distributions $D(v)/N$ in each of the first $d-1$ modes.

For clarity, $\log\widetilde Q(T)\le\max_p\min_i H_i$. Partition the support of the $k$-th power into at most $(k+1)^N$ empirical types. In a type of distribution $p$, the least-entropy mode admits at most $\exp(k\min_i H_i)$ words, since each has probability $\exp(-k\min_i H_i)$ under its marginal product law. Grouping by this word decomposes the type into that many slices, each a single vector times a tensor in the remaining modes.

A diagonal of size $r$ needs at least $r$ slices. This is matrix rank in order two. In higher orders contract the first mode by a covector killing all $s$ first-mode slice vectors and nonzero on at least $r-s$ coordinates, possible by dimension after scalar extension to an infinite field. Induct on the surviving diagonal. Since linear images preserve slice decompositions, taking roots of the type bound proves the assertion. The displayed inequalities now prove the theorem's bound.

## Rigidity of equality

Assume equality and fix a maximizing distribution for $\min_i H_i$, which exists by compactness. Every inequality above is an equality, for every choice of distinguished mode and every additive tie breaking giving unique minimizers. In particular all $H_i$ are equal and all marginals are $D(v)/N$, by equality in relative entropy with the distinguished mode varied. Every positive-probability entry minimizes the product on its fibre.

The matching count in the random procedure is constant for every outcome. Indeed its expectation equals $B(T)$ and no outcome can exceed that integer. No selected entry can therefore use two vertices $v,w$ of degree greater than one among the nondistinguished modes. To see this, arrange the choices so that the selected entry is kept. Change just the choice at $v$ to a different incident entry $f$. Constancy forces $f$ to become kept, so $f$ cannot use $w$. Revert $v$ and change the choice at $w$ away from the original entry. Now changing $v$ to $f$ gains $f$ without losing any entry, a contradiction.

Given a positive-probability entry and two of its vertices, distinguish a third mode and break minimum ties in favour of that entry by putting its indices first in the relevant orders. Thus every positive-probability entry has at most one vertex of degree greater than one. At a degree-one vertex its marginal forces the entry to have mass $1/N$. All $N$ entries must therefore be positive. The support is a disjoint union of stars and isolated entries.

Write $b$ for the number of these components and $L_j$ for their sizes. Selecting one entry per component gives $Q(T)\ge b$. Grouping each component as a slice gives $B(T)\le b$. Indeed slice rank at most $b$ is closed over the algebraic closure. For each distribution of at most $b$ slice vectors among the modes, take subspaces of the indicated dimensions such that the tensor vanishes in the product of the quotient spaces. This is a closed incidence condition projecting from a product of projective Grassmannians, and expansion in adapted bases proves its equivalence to the slice decomposition.

For the uniform distribution the entropy sum equals $d\log N-\sum_j(L_j/N)\log L_j$. Equality now gives

$$
-\sum_j (L_j/N)\log(L_j/N)=\log b.
$$

Thus all component sizes are equal. If that size exceeds one, equality of the mode entropies forces the counts of centres in each mode to be equal as well.

## Attaining equality

Matchings are immediate. Suppose $b$ stars each have size $L>1$ with balanced centres. Coefficients can be set to one by scaling degree-one vertices. In a power $k$ divisible by $b$, take all star-name strings using every star $k/b$ times. There are at least $b^k/(k+1)^b$ such strings by maximality of the balanced multinomial coefficient. Every mode sees the entire string, so different strings contribute disjoint summands.

For one string, group the choices within stars by the mode of their centre. Each group has $R=L^{k/d}$ possibilities, identified with $\mathbb Z/R\mathbb Z$. The support now consists of all tuples $x$ in this cyclic group to the $d$-th power, with mode $i$ seeing every coordinate except $x_i$.

Choose $A\subset\mathbb Z/R\mathbb Z$ of size $R^{1-o(1)}$ avoiding $z,z+\delta,z+2\delta$ for every $\delta\ne0$. Keep in every mode the projections of the tuples satisfying

$$
\sum_i x_i=0,\qquad x_1+2x_2\in A.
$$

Each projection is injective on this code of size $R^{d-2}|A|$. If a tuple $y$ survives, set $\delta=-\sum_i y_i$. The only completion in mode $i$ is $y+\delta e_i$. Taking $i=3,1,2$ shows that three labels in progression with step $\delta$ belong to $A$, forcing $\delta=0$. Hence the code gives an actual diagonal.

For completeness, Behrend's sphere construction supplies $A$. Use $h=\lfloor\sqrt{\log R}\rfloor$ digits from $0$ through $t-1$ in base $2t$, with $t=\lfloor(R/3)^{1/h}/2\rfloor$. For large $R$, retaining a common squared digit norm leaves at least $t^h/(1+ht^2)=R^{1-o(1)}$ vectors. Values are below $R/3$ and digit sums have no carries, so the progression equation holds on the integer digit vectors themselves, where strict convexity forces equality. This is the argument of F. A. Behrend, *On sets of integers which contain no three terms in arithmetical progression* (1946).

Combining the strings and taking roots yields $\widetilde Q(T)\ge b L^{(d-1)/d}=(bN^{d-1})^{1/d}$ as desired. $\square$
