# Rigid comparison by orbital flows and matroid circuits

AI-assisted informal proofs for review. We give a deterministic polynomial reduction to rigid graph comparison for a class with no fixed bound on how many orbits a consistency obstruction can involve. Rigid nonisomorphism still needs a negative certificate.

## Theorem

Consider colored graphs with generators of their exact elementary abelian automorphism groups $K$ supplied. Use the following two assumptions.

* The permutation action is binary. Two ordered tuples of the same length are in the same orbit whenever their corresponding ordered pairs, including repetitions, are in the same orbit. The term refers to relational complexity as in [Wiscons](https://arxiv.org/abs/1506.04187), independently of the group prime.
* Between any two different vertex orbits there are at most $p$ orbits on ordered pairs in that direction, where $K$ is elementary abelian of exponent $p$.

Then isomorphism reduces by a polynomial many-one reduction to isomorphism of two rigid graphs. No bound on $p$, the group rank or the number of orbits is needed. The [complete-graph parity examples](../OrbitalGluing/Parity.md) satisfy the hypotheses for $p=2$. Indeed the extension argument there works on every proper subset of colors, and pair data within a color determine all translations once the first image is fixed. On all colors the pair constraints are exactly the full group equations.

## Linear description

Handle two trivial groups by the original rigid comparison and incompatible groups by a fixed negative pair. For the rest put $F=\mathbb F_p$. Use additive notation. Each orbit $i$ is a torsor for $K/H_i$ where $H_i$ is its point stabilizer. Let $V_i=H_i^\perp\subseteq K^*$, so that $K/H_i=V_i^*$. The action is faithful and the $V_i$ span $K^*$. These spaces are accessible by linear algebra. For instance choose independent group generators by membership tests, recover generator coordinates by testing each scalar modulo the remaining span, and compute point stabilizers by orbit traversal. The prime is at most the vertex count for a nontrivial action.

Choose temporary origins. The orbital of $(x_i,x_j)$ has label

$$
L_{ij}=(x_j-x_i)|_{W_{ij}},\qquad W_{ij}=V_i\cap V_j,
$$

where subtraction means restriction of both functionals before subtraction. Indeed compatible values on two subspaces extend to a common linear functional. Thus every nonzero $W_{ij}$ for distinct indices is a line. Inside one orbit the labels are ordinary differences.

For a set of indices $S$, let $Z(S)$ consist of skew assignments $z_{ij}\in W_{ij}$ on distinct pairs with $\sum_{j\ne i}z_{ij}=0$ at each index. Regard them as zero off $S$. These flows annihilate simultaneous changes of origins. Conversely they give all linear tests for whether a family of edge offsets comes from vertex translations, by transposing the map

$$
(t_i)_i\longmapsto ((t_j-t_i)|_{W_{ij}})_{i<j}.
$$

* [The circuit proof](Circuits.md) gives a polynomial list of intrinsically specified flows spanning this test space. Each listed support has size at most $2+\log_p n$.
* [The rigid encoding](Encoding.md) enforces each flow test using subset sums, with all auxiliary images determined by the orbital map. It uses no distinguished ordering of the vertex orbits.
