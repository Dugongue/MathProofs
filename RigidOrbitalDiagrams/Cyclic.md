# Cyclic constituents and ordered elimination

For background, Hirasaka, Kim and Ponomarenko proved separability under distributivity hypotheses for [quasiregular coherent configurations](https://arxiv.org/abs/1801.01328). The [diagram argument](README.md) uses only nonemptiness of triangle relations and the supplied exact group.

Maintain a set of remaining vertex orbits. Remove any orbit $O$ for which the Helly test on $O$ passes when the first endpoints range only over remaining orbits, including $O$. Continue until empty or stuck. Eligibility persists upon deletion of other orbits, so any choice works if a successful order exists.

Use the reverse deletion order of the target in the lifting proof, pulling it back along the proposed diagram map. Within each orbit use any vertex order. Every earlier vertex lies in an orbit still present when that target orbit was deleted. Thus the restricted test suffices. No order is encoded in the diagram.

A slice $R(x)$ is an orbit of $K_x$. For cyclic transitive constituents these are residue classes modulo divisors of $|O|$, since the induced cyclic group acts regularly. Pairwise compatibility implies joint compatibility by the generalized Chinese remainder theorem. For each prime take the congruence of greatest prime-power precision and combine the resulting congruences at different primes.

Thus graphs with supplied exact groups inducing cyclic groups on every orbit reduce to rigid graphs. This property persists under arbitrary vertex pinning since the new actions are induced by subgroups. Arbitrarily many disjoint edges distinguished by one color per edge need arbitrarily many pins to kill the full group but satisfy this condition.

## A limitation on four orbits

Take four vertex colors. In color $i$ the vertices are the even binary vectors on the other three indices. Join different colors $i,j$ when $x_j+y_i=b_{ij}$ for a fixed bit per unordered pair. The two coordinate classes of $x_j$ are recognized by equality of neighborhoods in color $j$. Hence every color-preserving isomorphism translates each coordinate by a fixed bit, with the three flips at each color summing to zero. The sum of the six edge parameters is therefore invariant.

For any parameters the exact group consists of flips agreeing at both ends of each pair with even degree at each color, the binary cycle space of the complete graph on four points. Every local even flip is realized by a triangle or the identity, so the four colors are the orbits. Within a color the pair orbitals are differences. Across two colors they are the two values of $x_j+y_i$, since the order-eight group acts freely on such pairs and each value occurs eight times.

Change just one parameter. Match within-color differences identically and toggle the cross-pair value on the changed pair in both orientations. This preserves adjacency flags and every realized triangle. Indeed on any at most three colors the required flips on internal pairs can be made at one endpoint each and the parity at each color repaired independently using an omitted index. These translations realize all required pair labels on that subset. Thus the two diagrams are isomorphic even though the graphs are not.
