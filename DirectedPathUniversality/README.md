# Directed paths under symmetry, weights and local equations

A simple path can be easy to find even when the collection of all paths is difficult to describe. These six notes use the same path length convention throughout. Length counts arcs. An oriented graph has no loops or opposite pairs.

## Main results

1. [A degree-sensitive path algorithm](algorithm.md) finds a path of length $2d$ in $O(n+m+d^4)$ time. The proof searches for a violation of an order condition before applying a two-start switch. A separate theorem classifies when visit budgets allow one more step under a Hall condition.
2. [Tour faces of cyclic tournaments](poly2.md) gives a fixed host on every odd $N\ge4r-1$ for the directed tour polynomial of order $r$. Its Hamilton path polytope has extension complexity $2^{\Theta(N)}$ and its path enumerator is VNP-complete over every field.
3. [Finite positive weights](positive.md) proves an exponential monotone circuit lower bound even with polynomial multiplicative distortion on a grid of just three positive values of polynomial dynamic range. The grid may depend on the host size and the permitted distortion.
4. [Universality at every long length](layers.md) embeds the tour construction in cyclic layers of any fixed directed girth. At lengths $2d$ and $2d+1$ the same transitive host has easy path search, exponential extension complexity and the finite-grid obstruction. Near Hamilton length the construction also carries arbitrary parameter schemes.
5. [Local equations](geo2.md) realizes finitely presented affine and projective schemes with bounded occurrences and arbitrary prescribed erasure tolerance. A separate real gap theorem allows only three tests per variable.
6. [Shattered sets and symmetry](sym2.md) determines the exact regular tournament completion cost for a prescribed shattered tournament and constructs abelian Cayley graphs with simultaneous shattering and arc-disjoint rainbow path packings.

## Scope

The notes give mathematical proofs. No claim of priority or formal verification is made. The lower bounds concern linear extended formulations and monotone arithmetic, with cancellation excluded in the latter. The geometric results allow labels on the graph. The outdegree promise is imposed before testing labels. The randomized existence argument in the last note is a counting proof.

The two length thresholds come from [Brukhman](https://arxiv.org/abs/2612.09406) and [Cheng and Folz](https://arxiv.org/abs/2612.21328). Each note identifies its other inputs. The additional arc in the second paper is used as an existence result.
