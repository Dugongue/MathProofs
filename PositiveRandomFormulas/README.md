# Randomness and one division in positive arithmetic

## Main separation

Fix $B>1$. Give every input weight one of the values $1,B$, or allow the whole interval $[1,B]$. For the permanent, hafnian, and directed Hamilton path and cycle polynomials on complete hosts, the following bounds hold at any fixed multiplicative tolerance $K>1$.

| Model | Size | Guarantee |
|---|---|---|
| Nonnegative addition and multiplication | Exponential lower bound | One circuit correct everywhere, already on two values |
| Random nonnegative formulas | Polynomial | Exact mean and high success probability at each fixed input |
| A uniform choice from a short hardwired list | Polynomial | High success probability at each input using logarithmically many bits |
| Nonnegative arithmetic with one final division | Polynomial | One nonuniform quotient correct throughout the box |

The last three upper bounds also allow inverse-polynomial relative error. Constants in the polynomial exponents can depend on $B$. The separation concerns the operations available in the circuit. It makes no lower-bound claim about unrestricted signed algorithms.

**The key distinction is the order of quantifiers.** A random formula succeeds at each fixed input with high probability. A deterministic quotient succeeds simultaneously at all inputs. The short list can have a high fraction of good formulas at every input even though its mean overshoots exponentially somewhere. A ratio of adjacent elementary symmetric polynomials prevents that failure.

## Proof guide

* [Random formulas for perfect matchings](RandomFormulas.md) gives the main construction. A balanced split has bounded relative second moment because a weighted matching can be exposed as frozen edges followed by a uniform completion. The permanent proof needs only the bipartite portions of Sections 1–4.
* [One circuit for every matching size](AllSizes.md) gives simultaneous estimates of all coefficients and the monomer–dimer polynomial by nonnegative convolution.
* [One output division](OneDivision.md) uses a finite list and a ratio of positive polynomials. The list is selected by an existence proof. There is no claimed deterministic polynomial-time algorithm for finding it.
* [Directed orders near one](Tours.md) gives a second-moment argument on a small fixed interval.
* [Directed orders over any fixed range](WideTours.md) proves a fractional-moment bound by separating the large spectral directions and controlling the change of measure. It uses the recent permanent estimate in [Divoux and Wang, Proposition 3.1](https://arxiv.org/pdf/2610.23755#page=8).
* [The separation and the cost of controlling the mean](Separation.md) assembles the bounds, proves an overshoot result for small mixtures, and bounds the necessary variation and degree of a denominator.
* [Near-quadratic formulas](Multiway.md) gives a multiway split. For each $\gamma>0$ some fixed interval $[1,1+\eta_\gamma]$ admits random permanent formulas of size $O_\gamma(n^{2+\gamma})$. A separate query argument gives a quadratic lower bound there.

The [two-weight lower bound](TwoWeights.md) and [partial matching extension](Partial.md) are included as proof appendices, so the separation can be read independently. The upper-bound arguments do not require these appendices.

## Context and status

The classical [randomized approximation scheme of Jerrum, Sinclair and Vigoda](https://people.eecs.berkeley.edu/~sinclair/perm2.pdf) covers nonnegative permanents in a more general computational model. [Barvinok](https://math.lsa.umich.edu/~barvinok/noze.pdf) studies approximation of permanents and hafnians with bounded positive weights. [Fomin, Grigoriev and Koshevoy](https://arxiv.org/abs/1307.8425) investigate the role of division in subtraction-free computation. The question here is how far input-independent nonnegative formulas and a single output division can go on bounded positive weights.

These are mathematical research notes. The proofs have not received independent peer review or formal verification, and no priority claim is made. The interval excludes zero. Exact matching estimation in expectation and deterministic approximation by a quotient are different results.
