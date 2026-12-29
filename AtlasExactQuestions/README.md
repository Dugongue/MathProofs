# Piercing thresholds, hierarchical identification and hyperfinite exhaustions

These research notes address three questions in [ProofAtlas, edition 36, status 12](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). They give an exact planar range, a threshold comparison, a complexity classification for a specified causal model and an obstruction for one approach to the union problem. None is a full solution of its general Atlas question. Independent review and priority checks remain open.

## 457. Exact piercing numbers

* [Fourteen sets](Fourteen.md) proves $\mathrm{HD}_2(14,8)=7$ and, by induction, $\mathrm{HD}_2(2t,t+1)=t$ for every integer $t\ge7$. The proof converts disjoint pairs into binary words and uses restrictions on five- and nine-member subfamilies to control the possible words.
* [Boundary](Boundary.md) supplies the lexicographic induction and a separate shorter proof starting at $t=8$. Both arguments use [Lee's four-point bound](https://arxiv.org/pdf/2612.11695#page=1). [Keller's exact range](https://arxiv.org/pdf/2611.40068v2#page=2) already covers sufficiently large $t$.
* [Piercing](Piercing.md) relates the threshold $Q_d(p)$ for the exact formula $p-q+1$ to the inverse $u$ of the worst-case weak-net size. It gives $Q_d(p)=\Theta_d(pu(p))$ and a stability estimate. The proof uses fractional packing, Helly certificates, matching and central projection.
* [Transition](Transition.md) bounds the excess over $p-q+1$ from both sides by weak-net examples with a change of the intersection parameter. With the growth hypotheses in Section 5, it gives
$$
 Q_d(p)\sim \max_{1\le j\le p}j u(j).
$$
It also bounds the additive error and gives a rounding estimate for the threshold of the examples alone. Section 5 identifies which corollaries use recent weak-net preprints.

The general value of $\mathrm{HD}_d(p,q)$ below the transition is still unknown.

## 485. Complete identification in hierarchical causal models

[Hierarchy](Hierarchy.md) sends an infinite branch through a tree to a system of flow equations, then to a positive stochastic matrix and a pair of observationally indistinguishable models. In the specified effective model with countable subunit alphabets, deciding global identification is lightface $\Pi^1_1$-complete, even for a fixed five-node graph and fixed event. A single integer varies in the intervention. The hard examples use only four observation atoms, each describing a law on a countable alphabet.

For finite alphabets, simultaneous quadrature gives a terminating test under parent support and closure of the visible subunit nodes under subunit parents. Hidden unit variables are allowed. The note distinguishes the results from [Sun's separation theorem and bounded-support test](https://aixiv.online/html/2612.10717v1). The finite test does not cover arbitrary hidden subunit parents of visible subunit nodes.

## 478. Increasing unions of hyperfinite relations

[Borel](Borel.md) uses two dyadic interval systems and a nonintegral 2-adic offset to obstruct extension of a **prescribed** finite exhaustion even across an index-two inclusion. Arbitrarily slow uniform delays do not help on a nonmeager set. For each specified probability measure an exact extension exists on an invariant conull set. The larger relation in the example is itself hyperfinite, so the unrestricted union problem remains open.
