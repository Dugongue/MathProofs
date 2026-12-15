# Exact operator tests and recovery of observation patterns

## A uniform threshold for every multiplicity

Let $A$ act on $\mathbb C^d\otimes\mathbb C^n$. For each test subspace one may choose the best approximating operator of the form $T\otimes I_n$. For all $d\ge1$ and $n\ge2$, the least $k$ for which
$$
 \min_T\|A-T\otimes I_n\|_{\rm op}
 =\sup_{\dim U\le k}\min_T\|(A-T\otimes I_n)|_U\|_{\rm op}
$$
holds for every $A$ is exactly $\lfloor\sqrt{2d^2+1}\rfloor$.

[Two copies attain the dimension bound](TwoCopies.md) proves the remaining two-copy case. The supporting arguments are *Two copies in dimension two* and *Two copies by coupled chains*. To pass from two to any larger multiplicity, pad both isometries of a two-copy extreme witness with zero components. Their isometry identities and the partial trace on every middle matrix stay unchanged. The same extremality criterion therefore gives the lower bound at every multiplicity. The dimension upper bound is independent of multiplicity. For $n=1$ the distance is identically zero.

## What information determines a strategy?

* [Row counts](Rows.md) identifies the fewest additional rows realizing a prescribed erasure pattern. In the graph case it reduces to edge clique covering, with a correction for isolated vertices.
* [Recovering a fixed strategy](Stars.md) describes the four-uniform equality cases by triple systems and bounds the number of decisions lost when predicting from one vertex.
* [Consistency across addresses](Rigidity.md) proves a stability bound for the entire family of observations indexed by visible strings. It also exhibits the sharp order of the loss.

The latter two proofs use *Exact finite encoding of extremal hypergraph numbers*. The four-uniform examples use the construction in *Three answers, four erasures and one flip*. These are written mathematical arguments for independent review.
