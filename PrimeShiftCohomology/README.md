# Lifting diagram shifts by multiplicative orders

AI-assisted informal proofs. We use the [orbital gluing diagram](../OrbitalGluing/README.md) with all bags of at most a fixed number $b\ge2$ of vertex orbits and a fixed bound on base size in each orbit. Let $K$ be the supplied exact group preserving phase labels, assumed nilpotent of order coprime to the prime $p$. A shift adds one to every phase. Include phases in the diagram data and translate all occurrences of these labels together.

**Theorem.** For the coefficient systems below, let $h_{\ell,j}$ be their first cohomology dimensions. Suppose

$$
h_{\ell,j}<\operatorname{ord}_p(\ell)
$$

for every prime $\ell$ dividing $|K|$ and every level $j$. Then a diagram shift exists if and only if a graph shift exists. In fact every diagram translation of $p$-power order lifts to a graph translation inducing that very diagram map.

This uses separate dimension bounds. It places no joint size bound on the product of the cohomology orders. It still requires deciding whether the diagram has a translation. The result alone does not decide general exclusion in UP.

## Coefficients on overlaps

For each union $U$ of vertex orbits inside a bag take the projected group $K^U$. Fix $\ell$ and take its unique Sylow $\ell$-subgroup $P(U)$. Use the series

$$
P_1(U)=P(U),\qquad
P_{j+1}(U)=P_j(U)^\ell [P_j(U),P(U)].
$$

The successive quotients $V_j(U)$ are elementary abelian and central modulo the next term even in $K^U$, since the other Sylow groups commute with $P(U)$. The construction commutes with restriction to smaller unions by surjectivity. For the empty set use zero spaces.

Choose an order on bags. Use the usual alternating cochains, with one entry per increasing list of distinct bags, taking values on their intersection. Thus in degrees zero, one and two the entries lie respectively in

$$
V_j(S),\quad V_j(S\cap T),\quad V_j(S\cap T\cap R).
$$

The differential deletes each bag in turn with alternating sign, restricting all terms to the common intersection. The square vanishes by cancellation. Write $h_{\ell,j}=\dim(\ker d^1/\operatorname{im}d^0)$.

These numbers are polynomially computable from the supplied generators. One can first form the series on $K$ and then project. Use polynomial [Sylow algorithms](https://doi.org/10.1016/0022-0000(85)90052-2) and ordinary permutation group operations. At each step take the normal closure in the Sylow group of powers of current generators and commutators of current generators with Sylow generators. This gives exactly the next term since the quotient makes the current term central of exponent dividing $\ell$. Every nontrivial term decreases strictly by nilpotence and the elementary abelian quotient construction, so there are polynomially many levels.

To coordinate an elementary abelian section, greedily keep projected generators independent modulo the next group by membership tests. For a given element, recover coordinates one by one by trying each scalar and testing membership in the remaining span times the next group. The primes are at most the permutation degree. This computes restriction matrices and reduces the test to linear algebra.

See [the lifting proof](Proof.md) for the role of the order condition and the necessity of keeping local maps compatible with restrictions.
