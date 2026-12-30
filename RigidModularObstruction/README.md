# Rigid graphs with many indistinguishable root images

AI-assisted informal proofs. This tests one possible way to complete an unambiguous graph isomorphism verifier. It shows why a short list of maps on distinguished vertices does not follow merely from rigidity, counting refinement and simultaneous linear intertwining of the resulting binary relations, even over every field.

## Theorem

For arbitrarily large $s$ there are connected colored graphs of order $N=O(s^2\log s)$ with $s$ distinguished roots of one common color. There is a pair $X,Y$ with the following properties.

* Both graphs are rigid and they are nonisomorphic.
* For every bijection of the roots, even after giving the matched roots individual colors, the graphs agree in the bijective pebble game with $\lfloor c s\rfloor$ pebbles, for an absolute $c>0$.
* For **each field** and **each** such prescribed bijection, one invertible linear map sends the root coordinate vectors as prescribed and simultaneously intertwines every pair relation definable with that many variables in counting logic. This includes adjacency, unary colors on the diagonal and the ordered-pair colors from fixed-dimensional Weisfeiler–Leman refinement for sufficiently large $s$.
* These assertions about the game and linear maps hold also in comparisons of $X$ with itself. In that case precisely one of the $s!$ root bijections extends to a graph map.

For the source matrices without individual root colors, every finite-field centralizer-module quotient separating even two root coordinates sees a simple matrix factor of size at least $s-2$. In particular the bounded factor test and its separate small product version cannot be made applicable by taking a family of such quotients with zero intersection. The [module proof](Modules.md) specifies the algebra and the precise limitation.

## Construction

Use the [seven-variable translation graphs](../PrimeShiftCertificates/Rigidity.md) for $q=2,3$ with right sides $b_q^0=0$ and $b_q^1$ outside the image of the incidence matrix. Write these four objects as $D_q^e$. The [pair analysis](Pairs.md) records the choice of rows and the color properties needed below. The general approach uses rigid translation gadgets and different characteristics, as in [Neuen and Schweitzer](https://arxiv.org/abs/1705.03283) and [Berkholz and Grohe](https://arxiv.org/abs/1607.04287).

For a binary word $w$ of length $a=\lceil\log_2(s+1)\rceil$ make a rooted block. At each position $j$ attach two slot vertices to its root. Slot colors specify $j$ but do not distinguish the two slots. In slot $e=0,1$ attach a copy of each of

$$
D_2^e,\qquad D_3^{e\oplus w_j}.
$$

Join the slot to every vertex of these copies. Use the original gadget colors tagged by $q$, distinct from the slot and root colors. There are no further edges in the block. Finish by joining a single uniquely colored hub to the roots of $s$ blocks with distinct words. Use different sets of $s$ words in $X$ and $Y$.

The two alternatives at each prime are nonisomorphic and rigid. The binary gadget forces the slot index under any isomorphism and the ternary gadget then forces the word. Every vertex is forced on a self-map, and the differing word sets rule out an isomorphism. Connectivity is immediate.

This is a lower bound on pruning by the stated conditions. The construction is deliberately recognizable by more specialized means. In particular it does not give a running-time lower bound for GI or a barrier to all possible UP verifiers.
