# Subgroup membership in Artin groups is decidable exactly in the coherent case

For every Artin group on a finite labelled graph, the following conditions are equivalent.

1. Membership in finitely generated subgroups is decidable, with the subgroup generators part of the input.
2. The group is coherent, meaning that every finitely generated subgroup is finitely presented.
3. The group is effectively coherent, so a finite presentation of the subgroup can be computed.
4. Its finite-label graph is chordal, each maximal clique has at most one edge labelled above two, and each such edge belongs to a unique maximal clique.

In every other case **one fixed finitely generated subgroup has c.e.-complete membership**. In particular the spherical type $H_3$ contains the pentagon right-angled Artin group and falls on the undecidable side. The four-vertex right-angled path lies on the decidable side.

[Written proof](Proof.md) · Awaiting independent verification.

This extends [Kazachkov's right-angled and large-type results](https://arxiv.org/abs/2611.37215) to the general finite-graph case, addressing the subgroup question following [Gray and Nyberg-Brodda, Corollary 4.6](https://arxiv.org/abs/2409.11335). The main inputs are the embeddings of [Jankiewicz and Schreve](https://arxiv.org/abs/2010.06046) and the folding algorithm of [Kapovich, Weidmann and Myasnikov](https://www.math.uni-kiel.de/algebra/de/weidmann/research/material-research/fold-pdf).

Two further results concern twisted right-angled Artin groups, where chordality alone is the criterion, and $F_2\times F_2$, where two exponents in a conjugating word can encode any c.e. relation with no change of parameters. In particular the latter gives a direct membership representation of the fixed bilinear families in [Ganz, Theorem D(1)](https://hexagonmath.org/abs/2612.00484v2).
