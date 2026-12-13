# Identity, group and semigroup freeness problems for Artin groups

**Classification.** For an Artin group on a finite labelled graph, each of the following problems is decidable exactly when rational subset membership is decidable.

* Does some nonempty product of the input elements equal the identity?
* Is the semigroup of nonempty products a subgroup?
* Do the input elements freely generate a semigroup?
* Is their semigroup abstractly free?

Equivalently, the graph must avoid the induced labelled configurations in [Gray and Nyberg-Brodda, Theorem 4.4](https://arxiv.org/abs/2409.11335). In the right-angled case one must avoid both the four-vertex path and the four-cycle. This answers the classification questions for the identity and group problems following their Corollary 4.6.

[Full written proof](Proof.md) · Awaiting independent verification.

The key case is the right-angled Artin group of the four-vertex path. Orienting [Kazachkov's progression construction](https://arxiv.org/abs/2611.37215) makes each accepting computation give a positive word in a fixed free basis. A finite directed graph turns that word into a closed path visiting every edge. Another construction turns it into two distinct paths with matching values. These give the same undecidability threshold for the four problems.

The proof allows the accepted inputs to be precisely the solvable parameters of a fixed bilinear family as in [Ganz, Theorem D(1)](https://hexagonmath.org/abs/2612.00484v2). It does not classify subgroup membership or free generation **as a group**.
