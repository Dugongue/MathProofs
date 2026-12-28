# Self-injective algebras and spinor comparison

Research proofs for review. TI is ordinary three-tensor isomorphism. SO denotes one special orthogonal mode and two general linear modes. SL requires all three maps to have determinant one. We use deterministic polynomial-time Turing reductions over $\mathbb F_3$ for the comparison results. The counting results have their own field hypotheses. An equivalence in these notes makes no claim that any of the three degrees are distinct.

## Three comparisons at the same radical bound

The [algebra classification](algebra.md) gives the following results on split finite-dimensional algebras, all with $J^4=0$ for the Jacobson radical $J$. The question is whether the algebra isomorphism can have positive determinant. Equivalently one can ask for three independent special-linear maps on its multiplication tensor.

| Input family | Equivalent comparison |
|---|---|
| Symmetric algebras | TI |
| Local Frobenius algebras | SO |
| Indecomposable self-injective algebras with quotient $k\times M_2(k)$ | SL |

In the middle row, the lower bound even allows a one-dimensional commutator ideal and $x^3=0$ for every $x\in J$. The last row needs only a pair of vertices exchanged by the Nakayama permutation. In the construction, taking the corresponding basic algebra instead makes the determinant automatic. For all split self-injective algebras with $J^3=0$, ordinary TI suffices.

The same note classifies the problem on every fixed split self-injective type with unrestricted radical length. For the multiplicities $m_i$ of the simple matrix factors and Nakayama permutation $\sigma$, take orbits of
$$
                      (i,j)\longmapsto(j,\sigma i)
$$
on ordered pairs. Weight each orbit by the sum of $m_i m_j$ modulo two. An even-length orbit of odd weight gives SL. Otherwise an odd-weight orbit gives SO. If all weights vanish one gets TI. The classification uses perfect pairings of the sections defined by radical powers and their annihilators.

## A rank threshold on a fixed multiplication law

On $M_d(k)\times k$, put an input metric on the first mode of multiplication and request a positive isometry there. Regard the restriction of that metric to the matrix block as a four-linear table in row, column, row, column coordinates. The multiplication is fixed for each $d$.

* For ordinary partition rank **at most two** of the metric block, ordinary TI suffices.
* For partition rank **exactly three**, the problem is equivalent to unrestricted SO. One balanced product and two terms with a single covector suffice. The block can be nonsingular and $d$ odd.

See [the fourth-order proof, Section 10](structure.md). In the other direction, allowing only the three partitions into two pairs gives an algorithm with ordinary TI decisions in
$$
                    3^{O((r+1)^2)}\operatorname{poly}(N)
$$
time for maximum individual balanced rank $r$ of simultaneous four-linear tables. No decompositions are supplied. The algorithm gives witnesses, attainable signs and exact comparison counts. It applies also to the determinant problem for standard graded Gorenstein algebras of socle degree four. The rank-three family has unbounded balanced rank.

## A second sign and exact counting

On the single algebra $M_d(k)$ in odd degree the positive determinant test on the first isometric map is TI-equivalent. Asking also for trivial spinor norm already gives [SL hardness](matrix.md), with both directions on the constructed family given its data. The proof tracks both signs through a paired isotropic subspace. On a matrix algebra and a line it transmits both characters of an orthogonal comparison with a known common number of lifts.

The [spinor counting theorem](circuits.md) extends [exact signed counting](https://hexagonmath.org/pdf/2612.09926v1) and the [unsigned list bound](../PowerCountsAndWitnessSeparation/structure.md) to simultaneous spinor constraints on dense tensor diagrams over explicitly presented finite fields of odd characteristic. The result is membership in $\mathsf{SPP}\cap\mathsf{ListP}$. A reference isometry constructed using only the metrics permits a calculation on the two-primary component of each completed graded section.

The [power-of-two criteria](counting.md) give $\mathsf{EP}$ under two separate stabilizer hypotheses. The first allows an unbounded permutation quotient and a polynomial residual index inside a centralizer after taking out the defining-characteristic core. The second includes any nilpotent Hall subgroup of odd order and power-of-two index. The proofs use unique subgroup and section codes, and distinguish positive witness counts from signed sums.

## Remaining questions

The rank-three family gives an equivalent target for reducing SO to TI. The two-vertex and local families give equivalent targets for reducing SL to SO. Neither reduction is proved here. In the [comparison framework](../UniversalEngineReductions/README.md), an even common lift factor preserves decision and can be accounted for in exact counts, but can destroy parity. The unrestricted unsigned bound still permits a known positive multiplier times a power of two. General EP membership for tensor isomorphism is left open.
