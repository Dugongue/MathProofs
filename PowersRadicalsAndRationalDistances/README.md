# Arithmetic progressions, radical bounds and rational distances

Six written proofs, December 12, 2026. The [Wikipedia list](https://en.wikipedia.org/wiki/List_of_unsolved_problems_in_mathematics) supplies the questions. The [41 statements announced by Alpöge and a collaborator](https://www.math.uwaterloo.ca/~mrubinst/alpoge_41_statements/) are used as hypotheses wherever specified. The statement archive contains proof placeholders. These notes have no formal verification. No full resolution of a previously open list entry is claimed.

| Question | What the proof establishes | What remains |
|---|---|---|
| [Rudin and higher powers](Rudin.md) | For every sufficiently large length, the exact square maximum occurs at $24i+1$, with uniqueness at the predicted jump lengths. The paper gives an exact eventual formula for every fixed exponent and a maximum for mixed powers in primitive positive progressions. | The threshold is explicit for squares but much too large to bridge the gap from 53. |
| [The $n$-conjecture](Radicals.md) | A weighted radical estimate in every length. For pairwise coprime tuples the quality is at most $\max(n-2,\binom{n-2}2)$ in the limit. For five or six summands the predicted upper bound holds when no prime divides three entries. | The sharp unrestricted exponent for $n\ge5$. |
| [Lander–Parkin–Selfridge](Effective.md) | One finite enumeration covers all primitive nondegenerate equal-power relations at each fixed length $n$ for every $k>n\max(n-2,\binom{n-2}2)$ together. | Enumeration is infeasible and the remaining range is outside the theorem. |
| [Lucas and Wieferich primes](Lucas.md) | Every sufficiently large index has a simple primitive prime divisor, uniformly across nondegenerate Lucas sequences with coprime parameters. | This controls non-Wieferich primes. Existence of Wall–Sun–Sun primes and infinitude of Wieferich primes stay open. |
| [Unit-square rational distances](Geometry.md) | Classical arguments give finiteness on every real conic and exclude rational parametrizations of degree below six. Bombieri–Lang gives $O(T^{1/3})$ points of plane height at most $T$. | Existence of even one point. |
| [Perfect cuboids](Geometry.md) and [magic squares of squares](Magic.md) | Explicit height limits from smaller systems of equations, assuming also the classifications of [Sato](https://aixiv.online/abs/2612.03292) and [Carlson](https://aixiv.online/abs/2612.02329), respectively. | The bounds are infeasible. Neither existence question is settled. |

## Distinctions that affect priority

* [Kravatskiy](https://arxiv.org/abs/2611.37753) already obtained Rudin's order bound under rational $abc$. The exact eventual maximum here uses effective Mordell.
* The finiteness assertion in [Browkin's strong conjecture](https://www.cambridge.org/core/journals/journal-of-the-australian-mathematical-society/article/improved-lower-bounds-for-strong-nconjectures/881532D8B69924BBFA5C76A32A52063A) also follows from a linear height bound for unit equations. Section 1 of [Effective](Effective.md) includes the argument. The sharper dependence on multiplicities of primes is the point of [Radicals](Radicals.md).
* [Riasat](https://arxiv.org/abs/2611.20650) obtained the density-one Lucas conclusion from rational $abc$. The all-index statement here requires the stronger degree-uniform version.
* The conditional finiteness arguments for the two projective surfaces belong to the cited classification preprints. Their computational or geometric classifications have not been independently verified here.

All logarithmic heights are natural unless a base is specified. A finite enumeration in these notes gives a stopping rule, with no implication that the corresponding search has been completed.
