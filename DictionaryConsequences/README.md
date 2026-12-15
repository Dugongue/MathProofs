# Short hard inputs for dynamic dictionaries

How few insertions suffice to make a deterministic dictionary expensive? How reliable can a randomized dictionary be when the probe deadline is fixed? A short witness for the first question restricts the answer to the second, even if the algorithm has unlimited random bits.

These written proofs use the game theorem of Sorrachai Yingchareonthawornchai and Goran Zuzic, [Constant-Time Dynamic Dictionaries Need Randomness](https://arxiv.org/abs/2612.15100v1), Theorem 5.1, and the upper construction of William Kuszmaul, [A Hash Table Without Hash Functions, and How to Get the Most Out of Your Random Bits](https://arxiv.org/abs/2209.06038), Theorem 2. All logarithms are binary unless a base is displayed.

## Main results

**The failure exponent has a supremum.** For $N$ keys, $2\lceil\log N\rceil$-bit words and linear space, every fixed constant probe deadline $d\ge1$ has an input of at most $2N$ operations with failure probability at least

$$
N^{-O_d(N^{1-\gamma_d})},\qquad \gamma_d=20/160^{2^d}.
$$

The hidden constant may also depend on the space constant. For every sufficiently small fixed $\varepsilon>0$, a different constant deadline can achieve failure at most $N^{-N^{1-\varepsilon}}$. Thus even unlimited coins cannot remove the positive exponent loss at a fixed deadline. See [Theorems 16–18](Reliability.md).

**The seed coefficient has an infimum.** At whole-input failure at most $N^{-c}$ for fixed $c>0$, the infimum coefficient of $\log N$ random bits over nonuniform constant-probe dictionaries is $c$. Every fixed deadline requires a strictly larger coefficient. This concerns a worst-case bit budget on a horizon of $2N$ operations with all private initialization randomness counted. See [Theorem 5](Randomness.md) and [Theorem 20](Reliability.md).

**A sharper deterministic rate.** In the same quadratic universe an input of $N+o(N)$ operations forces at least $\log\log\log N-O(1)$ probes per operation on average. The proof changes the cleaning argument by choosing the numbers of insertions and test lookups separately. It also gives a polynomial insertion bound indexed by the floor of the amortized lookup charge. See [Theorems 1–3](Frontier.md).

**Stored and fresh randomness.** One fixed trace can test many starting states and random prefixes. Over repeated returns to a canonical empty state, always correct dictionaries with a fixed lookup deadline and expected linear insertion work per block require $\Omega(\log N)$ expected fresh bits per block on average on some fixed input. The entropy inequality accounts for noncanonical states. See [Theorems 5–8](Randomness.md).

**Sparse graphs and approximate distances.** The reductions use shallow directed acyclic graphs with unique paths, sparse triangular inverse entries and matching sensitivity. A separate high-girth construction excludes constant amortized probes at stretch $o(\log N/\log\log N)$ even for connected weighted graphs of maximum degree three. See [Theorems 9–11](Networks.md).

**Determinant constraints inside one orbit.** Sparse multiplication tensors, symmetric trilinear forms, cubics and alternating forms can encode a membership bit in the determinant of a proposed transporter. Even with the ordinary equivalence map supplied as maintained data, testing special-linear equivalence after one proposed edit inherits the dynamic lower bound. The determinant classifications and descent arguments are proved directly in [Theorems 12–15](Orbits.md).

## Scope

The model charges persistent storage and probes. Preprocessing of the empty object and nonuniform computation are free. Randomized guarantees refer to each fixed input chosen independently of the private coins, except for the explicitly stated public-signal variant. The probability bounds distinguish a single operation from an entire sequence.

The exact fixed-deadline exponent, the optimal deterministic amortized order and the polynomial-space question remain open here. No claim of priority is made for individual consequences.
