# Strictly ergodic generators with independent names on sparse sets

Let $G$ be a countably infinite amenable group and $p$ a probability distribution on a finite alphabet $A$, with $H(p)>0$. Use standard probability spaces and discard zero-weight symbols. Take a uniformly sparse family $\mathcal S$ as in [Strict.md](Strict.md).

**Theorem.** For each $0<a<H(p)$, every Bernoulli action of entropy $a$ has a generating partition of law $p$ whose translates are independent on every member of $\mathcal S$. The support of the name process is minimal and uniquely ergodic with topological entropy $a$. One can include all subsets of any fixed bounded size among the tests.

For any $\xi>0$ we obtain a stationary coupling of the name $Y$ with an iid process $X$ of law $p$ satisfying

$$
\Pr(Y_e\ne X_e)\le 1-a/H(p)+\xi .
$$

The coupling can use randomness beyond $X$. Bernoulli refers to measurable isomorphism. If the whole name were iid, its entropy would be $H(p)$.

For instance, on $\mathbb Z$ a single binary generator of a Bernoulli shift of positive entropy below one bit can give independent fair bits simultaneously on every translate and integer dilation of the squares. On $\mathbb Z^2$ one can use all unions of at most a fixed number of affine lines. The intersection bounds are respectively $O(\sqrt n)$ in intervals of length $n$ and $O(n)$ in boxes of side $n$.

The entropy interval is sharp at its upper end. Entropy $H(p)$ with this marginal forces product law by the entropy infimum rule. The full shift on the support of $p$ has many invariant measures. At zero entropy the [strictly ergodic construction](Strict.md) works with a different measure-theoretic type. Existence at arbitrarily small positive entropies forces uniform sparsity by the lower bound in [Sparse.md](Sparse.md).

More generally let $X$ be a local observation of a finite-alphabet unique Gibbs source as in [Strict.md](Strict.md), with entropy $h>0$. We obtain a strictly ergodic match at each $0<a<h$, with the same coupling bound using $h$ in place of $H(p)$. It is a measurable factor of the source augmented by independent iid randomness. Its support is contained in the original support.

## A quantitative form of one step

Use natural logarithms and right Følner windows. Write $X_g=f(Z|_{gK})$ for the current process, where $K$ is finite, $e\in K$, and $Z$ includes all previous auxiliary layers. Fix a finite list of cylinder indicators, a uniformly sparse test family and $\varepsilon>0$.

Use [the one-step construction, §§4–5](Strict.md) with low filling probability $s=1-t$. Write $X^s$ for the output. In addition to its exact matching, support inclusion and uniform frequency constraints within $\varepsilon$, we may arrange simultaneously for $0\le s\le1$

$$
\Pr(X^s_e\ne X_e)\le s+\varepsilon,\qquad
 h(X^s)\le (1-s)h+\varepsilon,\qquad
 h(X^0)\ge h-\varepsilon. \tag{1}
$$

First choose finite $F$ containing $e$ with $H_X(F)/|F|$ as close to $h$ as desired. Enlarge the outer symmetric neighborhood $D$ to contain $F^{-1}$ and $K^{-1}K$. Require the good components $C$ to satisfy $|CD\setminus C|\le d|C|$ with $d$ arbitrarily small. Covering $C$ by its intersections with translates of $F$, with multiplicity $|F|$, gives

$$
H_X(C)\le |CF^{-1}|H_X(F)/|F|\le (1+d)|C|H_X(F)/|F|.
$$

The logarithmic size per site of the low lists given root and boundary, and the conditional total variation error $\tau$ of the high filling, can both be made arbitrarily small. Couple the entire high filling maximally to the original on $C$. The input window $gK$ meets at most one component outside the separator because $K^{-1}K\subset D$. This gives the first bound with error $\tau$. Common uniform switches give disagreement at most $|s-s'|$ between parameters. A stationary coupling with disagreement $u$ bounds the absolute entropy difference by $H_2(u)+u\log |A|$, by recording errors and corrections. This proves continuity in $s$ and the last bound for sufficiently small $\tau$.


For the middle bound record a large Følner window as follows.

* Record the separator and its hidden labels, and the observed values there. Record observed words on exceptional components directly. Their combined rate can be made arbitrarily small after $D,d$ are fixed, by the counting estimates in §5 of Strict.md. Pieces meeting the edge of the window cost a vanishing rate by the uniform size bound at this step.
* Read the complete components from the separator. Record their roots and switches. This costs arbitrarily little per site since a good component has at least $|D|/(1+d)$ sites. On each low component record the index in its small list. All inputs for centers in $C$ belong to $C$ or its recorded boundary.
* On each high component record the old **observed** word on $C$, a flag for coupling failure and, upon failure, the new observed word. Given the partition and switches alone the old word has entropy $H_X(C)$ by independence. Conditioning further only reduces the average entropy cost. The flags cost at most one bit per component. The extra words have expected cost at most $\tau |C|\log |A|$ per component.

The old observed words on different components need no independence for these upper bounds. In expectation a fraction $1-s$ of the complete good sites use the high branch. Choosing all errors as above proves (1).

## A summable sequence of changes

Choose $h_0=h$, $h_j\downarrow a$ strictly, with $(h_1-a)/a<\xi/2$. At step $j$ starting at $j=0$, use an error $\varepsilon_j$ less than both $a$ and $h_j-h_{j+1}$, with $\sum_j (1+1/a)\varepsilon_j<\xi/2$. By continuity and (1) one attains $h_{j+1}$ with

$$
s_j\le (h_j-h_{j+1}+\varepsilon_j)/h_j .
$$

Indeed the rate starts above the target and is at most the target at the displayed bound. The sum of the disagreement probabilities is at most

$$
(h-h_1)/h+(h_1-a)/a+\sum_j(1+1/a)\varepsilon_j
<1-a/h+\xi .
$$

Use fresh independent layers at each step. Each stage is a local observation of the original source and finitely many independent coloring and iid layers, so one can work on a common product space. Almost surely every coordinate eventually stabilizes by Borel–Cantelli. The resulting equivariant limit has the asserted coupling and retains all prescribed laws. The entropy continuity bound applied to the tail of the sum gives entropy exactly $a$.

Test the first $j+1$ cylinder indicators of an enumeration at step $j$. Include all sets no larger than their biggest window in the family from that step on. The old means in the frequency bounds are then the final means. Supports are nested. Every point of the limiting support therefore has the prescribed uniform limiting frequencies for every cylinder. Integrating against any invariant measure proves uniqueness. Every nonempty closed invariant subset supports such a measure by Følner averaging, hence minimality. The variational principle gives topological entropy $a$. As in Strict.md, include all sets of size at most $j$ from step $j$ onwards. This transfers all fixed-order mixing estimates from finite stages.


## Realizing the limit on a Bernoulli shift

Every auxiliary proper coloring in §3 of Strict.md is an iid factor. Here is a direct construction. On its graph of degree $L$ use $q>3L+1$ colors. At each integer time independently give each vertex an iid continuous priority and a uniform random permutation of the colors, independently across vertices. Update vertices of strictly smallest priority in their closed neighborhoods. At each selected vertex use the first color in its permutation absent from the current neighbors. This preserves the Gibbs law because the selected set is independent in the graph and the conditional updates are uniform. Equivalently, for a finite output test one need only perform the finitely many selected updates in that test.

For two chains driven by the same randomness, if $k$ neighbors disagree, the two allowed lists differ in at most $2k$ entries in symmetric difference. The first color in their union is uniform there, so the probability of disagreement upon updating is at most $2k/(q-L)$. Thus the supremum of the one-site disagreement probabilities contracts each step by a factor at most

$$
1-\frac{1}{L+1}\left(1-\frac{2L}{q-L}\right)<1 .
$$

This estimate even allows improper starting states. Start from the constant color at time $-n$ and run to zero. Consecutive starting horizons give summable disagreement probabilities at each site by the contraction. The pointwise limit is an equivariant function of iid labels. Comparing to a chain started in the Gibbs law proves it has that law. This proves the factor assertion for the general source.

For iid $X$, include all pairs in the tests. The resulting action on names is essentially free. Fix $g\ne e$. If its conjugacy class is finite choose arbitrarily many mutually distant pairs $(x,gx)$ with the same relative displacement $x^{-1}gx$. Mixing of all orders applied to these two-site windows bounds the probability of being fixed by $g$ by $(\sum_b p_b^2)^k$ for each number $k$ of pairs, by taking the separations to infinity. If the class is infinite, one can instead take all $2k$ sites mutually distant. At each choice avoid finitely many forbidden positions for $x,gx$ and require $x^{-1}gx$ outside a finite set. Apply mixing to the singletons to get the same bound. It tends to zero.

We now have a free factor of a Bernoulli shift over a countably infinite amenable group. By [Ornstein and Weiss, *Entropy and isomorphism theorems for actions of amenable groups*](https://doi.org/10.1007/BF02790325) the action is Bernoulli and is classified by its entropy. For the factor implication see also the precise references in [Hayes, §4](https://arxiv.org/pdf/1904.03528#page=17). Pull the coordinate partition back through a measure isomorphism from the prescribed action. It generates since all translates of the coordinate generate the name space. This proves the theorem.
