# From proofs about witnesses to arithmetic and geometric bijections

Suppose two verifiers have at most $K$ accepting witnesses per instance, for a fixed polynomial bound $K$. If Cook's first-order PV proves uniformly that the two sides have at least $j$ witnesses under exactly the same circumstances, for $1\le j\le K$, **one supplied witness suffices to compute its mate in a polynomial-time bijection**. No count or enumeration oracle is needed. The two translations compose to the identity. If PV also proves the bounds, the inverse identities are provable in PV and this criterion is an equivalence.

For $K=1$ the hypothesis reduces to provable equivalence of acceptance. For larger $K$, mere equivalence of acceptance would allow different numbers of witnesses. Even agreement of all thresholds on standard inputs does not supply the uniform proofs used here.

## One theorem across presentations

Let $R(x,a,u)$ be a polynomial-time verifier with polynomial witness and tag lengths, with unique encodings. Suppose the threshold hypothesis holds between every tag $a$ and tag zero by one proof with $a$ free. For each tag, choose any of the presentations below, uniformly in the input and tag. Use the indicated finite objects as labels.

| Presentation | One label for each accepting witness |
| --- | --- |
| [Arithmetic](Arithmetic.md) | A positive integral point on a quartic graph, or a signed integral point in a prescribed box on a quadratic graph |
| [Rational curves](Surface.md) | A rational incidence point reachable from the anchor in a power of one smooth projective surface with ample canonical bundle |
| [Stable maps](Components.md) | A connected component of the reduced minimal-degree locus, specified by its second endpoint |
| [Tensor rank](Gap.md) | A parameter attaining the matrix-size threshold for rank or border rank in a three-slice affine family |

**Transport theorem.** Given any one label, one can translate it in polynomial time to a label for any other tag and presentation. The translations can be chosen to satisfy the composition law for every triple of choices. In particular translating back recovers the given label, and each bit of an output label can be obtained from the same input. This works for exponentially many tags without listing them.

**Proof.** PV witnessing gives translations on lists of distinct witnesses, preserving length in both directions. A list translation can discard all information about the correspondence between its input and output positions. The [matching theorem](Matching.md) recovers an individual correspondence nonetheless. It grows sets from a single witness until the sets are closed under the two translations and under the sets of their own members. Each closed row has equal counts on the two sides. Subtracting the smaller rows in disjoint groups shows that the vertices with any one identical row are themselves balanced. Matching by sorted position in these groups gives inverse maps, because searches from two different seeds agree on all shared rows.

For a presentation $i$ at tag $a$, let $d_i$ decode its label to a witness and $e_i$ be the inverse encoding. The linked constructions prove these are inverse on the stated sets, including the auxiliary coordinates. In the stable-map case the endpoint determines a whole component. There is no choice of a parametrized curve to decode. Let $p_a$ be the matching to tag zero, and $q_a$ its inverse. For $i$ at tag $a$ and $j$ at tag $b$ use
$$
 T_{ij}=e_j q_b p_a d_i .
$$
Then $T_{ii}=1$ and $T_{jk}T_{ij}=T_{ik}$ by cancellation. A bit projection after this fixed map gives the claimed bit access. These are external polynomial-time conclusions. An internal PV conclusion about additional encodings also requires proofs of their correctness in that theory.

## Further consequences

* [Cancellation](Matching.md) applies even when the list translations are given only for polynomial expressions in the two witness sets. This covers fixed powers and sums with unknown-size common summands. For a common nonempty singleton factor, dispensing with a supplied or recoverable member in full generality is equivalent to $\mathsf P=\mathsf{UP}\cap\mathsf{coUP}$.
* [Actions and canonical forms](Actions.md) give a polynomial-time group action and a least representative from a supplied member. Finding a first member from the instance alone for all unambiguous families is equivalent to $\mathsf P=\mathsf{UP}$. The same distinction applies to each row of the table, by the inverse encodings and the case of identical tags.
* [Arithmetic normalization](Arithmetic.md) separates an application conditional on a specific bounded-arithmetic representation from the unconditional integer-point bijections. Keeping the original witness coordinate gives a section and an idempotent normalization even when auxiliary roots are nonunique. A provable existence equivalence alone gives no uniqueness of those auxiliary roots.
* [Components](Components.md) gives a geometric count. With $s$ accepting witnesses and $h$ changed coordinates the locus has $s$ mutually isomorphic irreducible rational components. Its class is $s$ times the Eulerian polynomial evaluated at the affine-line class. After padding, witness transport lifts to isomorphisms of the reduced loci.
* [Polynomial actions and tensors](Tensors.md) lift the tag action to automorphisms of affine space over the integers and realize a two-tag exchange by one matrix permutation. [Exact rank gaps](Gap.md) give families with at most two simultaneous left-right orbits. At every incorrect parameter the rank rises by $k$ and the border rank by $\lceil k/2\rceil$, for matrix size $3k+3m-3$ with $m$ interpolation nodes. An integral version works in all characteristics.
* [Oracle separation](Oracle.md) quantifies the cost of using only list access for large fibers. Its negative conclusion is confined to the indicated access model and relativization.

The counting statements use the input formats specified in each proof. The rank gaps concern minimization over a supplied family, with no hardness claim for testing an individual tensor. The arguments are written mathematical proofs. They do not provide automatic program extraction from arbitrary classical proofs or a machine verification of the cited preprints.
