# Independent observations in strictly ergodic systems

Can observations on an infinite set look exactly like iid coin tosses if every point in the underlying subshift has the same limiting word frequencies and the subshift has zero entropy?

Take the set of nonnegative squares together with those squares shifted by two. It has zero upper Banach density, yet its difference set is all of $\mathbb Z$. Odd numbers are differences of consecutive squares, multiples of four come from $(m+1)^2-(m-1)^2$, and adding two supplies the missing even numbers. A single strictly ergodic, mixing system of zero topological entropy gives independent fair bits on this whole set, hence on every translate. In particular every pair of distinct times is independent.

The statements below are written proofs. Each concerns equality of entire restriction laws, including all their finite-dimensional distributions.

## Main result

Let $G$ be a countably infinite amenable group. Let $p$ be a nonconstant law on a finite alphabet and let $\mathcal S$ be a nonempty family of subsets. Put

$$
\delta=\inf_{\varnothing\ne F\subset G,\ |F|<\infty}
\sup_{S\in\mathcal S,\ g\in G}|S\cap gF|/|F|.
$$

The following are equivalent.

* $\delta=0$.
* At **every** entropy $0\le a<H(p)$ there is a minimal, uniquely ergodic subshift of topological entropy $a$ whose invariant probability has one-site marginal $p$ and gives iid law $p$ on each $S\in\mathcal S$. One may require mixing of all orders and, for any fixed proper left-invariant metric and prescribed exponential rate, an exponential separation bound with constants depending on the total number of sites.

For $a>0$ the coordinate partition can be realized as a generator of any Bernoulli action of that entropy. At zero entropy for fair bits the mean-zero Koopman representation can be a countably infinite sum of the regular representation.

The zero endpoint and necessity are proved in [Sparse observations in a strictly ergodic system](Strict.md). The [positive-entropy proof](Positive.md) couples successive processes with summable disagreement. For the separation bound choose the palette sizes at every stage as in §3 of Strict.md, also requiring $q>3L+1$ as in Positive.md. The stabilization of all bounded-cardinality laws transfers these estimates. The upper endpoint is impossible since a process of entropy $H(p)$ with marginal $p$ must be iid.

## What changes at positive density?

Identify sets with their indicators. The mask space is the closure of all translates of the family. If this space has zero topological entropy, even a **single** uniquely ergodic support with the required iid laws forces $\delta=0$. On the other hand, allowing general stationary supports, the exact minimum rate is $\delta H(p)$ and every intermediate rate up to $H(p)$ occurs with full support on the source alphabet.

| Question | Proof |
|---|---|
| What replaces density for a correlated source? | [The least entropy compatible with exact observations](Rates.md) uses finite-window projection entropies under an explicit joining hypothesis. It also gives a finite-volume formula for arbitrary masks with iid data. |
| How much can the shapes of the observations cost? | [Information in the observing sets](Masks.md) proves the unique ergodicity obstruction and the sharp worst-case order $\delta\log(1/\delta)$ at small density for fair bits on the integers. |
| What if the observation reads a random number of input symbols? | [Finitary observations](Finitary.md) proves interpolation with finitely many readers per input, and constructs an invertible coding of fair bits whose entire stationary law is forced by a sparse restriction even after any finite deletion. Any one prescribed sublinear radius moment can be finite in the example. |

## Relation to earlier results

[Pavlov](https://arxiv.org/abs/2308.08013) and [Koutsogiannis, Le, Moreira, Pavlov and Richter](https://arxiv.org/abs/2401.15339) study interpolation of assignments along sets of times. [Flaminio](https://doi.org/10.1090/S0002-9939-1993-1154245-2) treats mixing and fixed-order independence at zero entropy. [Pouly](https://hexagonmath.org/2612.02291v1) studies prescribed joinings in strictly ergodic models. Here one invariant measure realizes all prescribed infinite restriction laws simultaneously. These comparisons do not establish priority.

The earlier [full-support construction](Sparse.md) allows arbitrary finite-range Markov random fields. In the fair-bit case it retains the full shift, so its topological entropy stays positive. Strict.md uses uniformly sparse separators and a correction of the conditional law after removing all atypical fillings. The [one-dimensional word-growth results](Mixing.md) address a separate fixed-order problem.
