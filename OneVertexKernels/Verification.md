# Polynomial verification rules

The group theorems specify when the proposed group is the whole graph group. We describe explicit cases in which the tests can be performed, including a case with no rank bound on the first elementary abelian quotient.

## Convention for total languages

Fix all rules for color refinement, auxiliary sets and actions, labels, signatures, homomorphisms and other choices in advance. They must run in deterministic polynomial time with polynomial total representation size, including evaluation on supplied permutations. None may call a procedure for finding the unknown graph group.

Let $K=\operatorname{Aut}(X)$ for an input graph on $n$ vertices. Vertex colors are optional. Fix a deterministic invariant color refinement, allowing the original colors. All actions preserve these refined colors. Use the [canonical table](../NilpotentGroupRecognition/Recognition.md#the-table-and-its-cost) as the only guessed word for a subgroup $H$. Check that the table regenerates itself, preserves the graph, and gives a nontrivial nilpotent group. All procedures and tie choices after this guess are deterministic. Permutation group operations on supplied generators and the computations on elementary abelian sections use the algorithms in [the earlier graded construction](../NilpotentGroupRecognition/Graded.md).

For each fixed collection of sufficient tests below the language consists of graphs whose true group is nontrivial nilpotent and satisfies the stated structural conditions and budgets on the true table. Those conditions are part of the language. Each proof rejects **all** graphs with nonnilpotent group. It does not require a promise on the rejecting side.

## Direct calculations

The following operations are polynomial with the stated bounds, for fixed $c$. They give several ways to implement [the extension theorem](Extension.md), [the Sylow test](Fusion.md) and [the abelian criterion](Abelian.md).

* **Normalizer.** To require $N_K(H)=H$, use the [graded comparison](../NilpotentGroupRecognition/Graded.md) on $X$ against itself with the proposed subgroup on both sides. Require the stated projective and factorial bounds. This gives a group inside $K$ containing the normalizer. Require it to be contained in $H$. For the Sylow version apply the comparison to each $P$ instead of $H$ and still require containment in $H$. In this case $H$ normalizes every $P$. The [local tree procedure](../NilpotentGroupRecognition/Local.md) can also be used on its admissible inputs.
* **Centralizer.** For each listed subgroup $L$ bucket its orbits by color and isomorphism as $L$-sets, holding the group elements fixed. Require $r!\le n^c$ for every bucket size $r$. Use [equivariant transport](../NilpotentGroupRecognition/Kernels.md#a-polynomial-rule-on-the-original-graph) to compute $C_K(L)$ exactly. A map between transitive $L$-sets is fixed by one point image. Enumerate the bucket action only for the two buckets of the current adjacency test, then the local actions for one orbit pair at a time. The respective image orders are at most $n^{2c}$ and $n^2$. This works for the point stabilizers, the enlarged lists, and the cyclic kernels. Test subgroup containment by generators, or orbit preservation where [the stronger conclusion](Fusion.md) applies.
* **Fusion.** If $|P|\le n^c$ on each nonabelian Sylow factor, one option is to enumerate elements of $P$ and compare their signatures as defined below. A different, linear calculation below does not impose the order bound.

These rules are applied only where the chosen theorem needs the corresponding tests. For example the abelian criterion has no fusion requirement and uses only the normalizer of $H$, even with multiple primes. When the group is a single $p$-group and transitive on each refined color, no centralizer computation is needed after the Sylow and fusion checks of [Theorem 1](Fusion.md). Where a centralizer test is necessary, the bucket restriction concerns the actual listed subgroups. The polynomial size of a list on its own gives no algorithm for those tests.

## Seeing the Frattini quotient

For $h\in P$ write $\eta(h)\in P/\Phi(P)$ in a computed basis. The following is a sufficient test for every pair of elements of $P$ conjugate in $K$ to agree under $\eta$. This is slightly stronger than the restricted conjugacy requirement in [the extension theorem](Extension.md).

Take a fixed polynomial family of graph-defined sets with explicit permutation actions and invariant integer labels on ordered pairs in each set. Examples include tuples of bounded length grouped by colors, equality and adjacency pattern, and graph-defined incidences. The rules are equivariant for the whole graph group. In particular one may count, on each set, how often a pair $(u,hu)$ has a given label. These counts are unchanged when $h$ is conjugated by a graph automorphism. They are linear functions of the permutation matrices of $h$. The complete signature may also include cycle lengths on each set. With the explicit order bound it suffices to require that equal signatures imply equal $\eta$ throughout $P$.

Here is an alternative using homomorphisms $K\to\mathbb F_p$ evaluated only on supplied permutations. Their definitions must guarantee extension to the whole graph group. Examples include the following.

1. At $p=2$ use the signs on any of the invariant sets, writing even as zero and odd as one.
2. At any $p$, take a graph-defined family of disjoint oriented $p$-cycles on an invariant set, with every graph automorphism permuting cycles and respecting the given directions. Number each cycle from an arbitrary origin. Each map acts by a permutation of cycles and an offset on each cycle. The sum of offsets modulo $p$ is additive by composition and independent of the origins by cancellation. One can use several such families. A concrete rule uses a fixed ordered-pair color defining the successor relation, checking that it is a permutation with all cycles of length $p$. Otherwise return the zero homomorphism.

One can restrict to any fixed list of these rules. If the restrictions to $P$ span the dual of $P/\Phi(P)$, ordinary rank on generators suffices. This already verifies the transfer hypothesis with no element enumeration.

More generally let $M(h)$ be the block diagonal permutation action on the chosen sets over $\mathbb F_p$, including a trivial one-point block, and let $\tau(h)$ be the vector of chosen additive homomorphisms. Form the linear span of

$$
                    (M(h),\tau(h),\eta(h))\qquad(h\in P).
$$

It is found in polynomial time. Start with the identity triple and close under left multiplication by generators $g$, applying the linear maps

$$
 (D,t,e)\longmapsto
 (M(g)D,\ t+d_0\tau(g),\ e+d_0\eta(g)),
$$

where $d_0$ is the entry in the trivial block of $D$. Generator words reach every group element and each enlargement increases dimension. Let $F(D)$ consist of the invariant linear counts above, reduced modulo $p$. On this span require

$$
              F(D)=0,\quad t=0\quad\Longrightarrow\quad e=0 .
$$

This is a linear kernel inclusion. Subtracting the triples of conjugate elements proves the required implication. The test is sufficient only. In particular, a failure to span through these invariants is not evidence of a larger graph group.

## No projective enumeration when all factors are seen

Suppose the fusion test just given succeeds on **all** Sylow factors, including abelian ones. Every $g\in N_K(H)$ acts trivially on every $P/\Phi(P)$ by conjugation. There is a polynomial normalizer test with a bucket bound alone, as follows.

Give $H$ a characteristic descending series $F_1=H,\ldots,F_{m+1}=1$. Process the primes in increasing order. Reduce the current Sylow factor from $P_1=P$ to one by

$$
                         P_{j+1}=P_j^p[P_j,P],
$$

leaving the other remaining factors unchanged. Each $V_i=F_i/F_{i+1}$ is a central elementary abelian section, meaning $[F_i,H]\le F_{i+1}$. Every $g$ under consideration acts identically on every $V_i$. Indeed powers and commutators of the preceding terms generate the next one. Modulo $P_{j+2}$ the perturbations of a lift in $P_j$ by $P_{j+1}$ are central of exponent dividing $p$. The commutator pairing there factors through $P_j/P_{j+1}$ and $P/\Phi(P)$. Consequently fixing the first and the current sections fixes each generating power and commutator of the next section. This is also the naturality argument of [the graded proof, Section 2](../NilpotentGroupRecognition/Graded.md#2-central-layers-and-their-affine-actions).

For each $H$-orbit $O$ set

$$
             D_i(O)=((F_i\cap H_x)F_{i+1})/F_{i+1}\le V_i,\qquad x\in O .
$$

Centrality makes this independent of $x$. Bucket the orbits by invariant vertex color and the list of **actual subspaces** $D_i(O)$ in the common sections, using the same bases for all orbits. Require each bucket factorial to be at most $n^c$. Each normalizer element preserves these buckets.

Within $O$ take the tree of partitions into $F_i$-orbits. The children in an $F_i$-orbit form a torsor for $V_i/D_i(O)$ since the stabilizer of a child in $F_i$ is $(F_i\cap H_x)F_{i+1}$. A normalizer element acts between corresponding child sets by a translation in any chosen origins, because its linear part is identity. Permit independent translations on every child set and all permutations of roots within their buckets. Lifting translation generators with unchanged coordinates below their nodes, and exchanging roots with corresponding coordinates, generates this group of allowed maps. It contains every normalizer element of $K$.

The product of local translation orders on a path in an orbit is exactly its size, since the numbers of children telescope. Use the [elementary tree intersection](../NilpotentGroupRecognition/Recognition.md#the-basic-forest-test) on ordered pairs of buckets. Its path product is at most $n^{2c+2}$. Thus intersection with graph colors and adjacency is polynomial, regardless of the dimensions of the sections. Require this intersection to be contained in $H$. At equality this always passes, and on arbitrary candidates it proves $N_K(H)=H$.

## Recognition theorems

**Theorem 1.** Fix the tests above, their invariant rules and constant $c$. Suppose that on the true group the fusion test succeeds on every nonabelian Sylow factor, the normalizer calculation meets the graded budgets or the alternative just proved, and the centralizer buckets meet their bounds for the point tests of [the extension theorem](Extension.md), or for its prescribed enlarged lists. The language of graphs with nontrivial nilpotent full group satisfying these conditions belongs to UP.

Require those same conditions and successful containment checks on the single guessed table. The extension theorem proves equality on every acceptance. At equality all containment checks hold. The choice of alternative can be made deterministically. The corresponding claim with the [abelian list](Abelian.md) follows with no fusion requirement. With at least two primes and the Sylow normalizer calculations in [Fusion](Fusion.md), one may also dispense with fusion signatures and use just the point tests in colors with multiple orbits.

**Theorem 2.** For each fixed family of the signatures above, the following language belongs to UP. The full group is a nontrivial $p$-group for some prime $p$, it acts transitively on every refined vertex color, and the signature test sees its Frattini quotient.

In this case each root bucket is a singleton. The translation calculation certifies the normalizer equality and [the single-prime theorem](Fusion.md) needs no centralizer tests because the colors are transitive. The unique table suffices. There is no order, class or generator bound in this theorem.

### Example with unbounded first quotient

Use one main color on the $4^d$ words in $\{0,1,2,3\}^d$. For each position add a separately colored four-cycle. Join a word to the vertex of the corresponding cycle indexed by its letter in each position. The cycles have independent dihedral actions. Every word is forced by its neighborhood on the cycles and all choices of cycle automorphisms work. The full group is $D_8^d$, where $D_8$ has order eight. It is transitive on every color.

On each cycle the vertex sign and edge sign give independent homomorphisms to $\mathbb F_2$. A reflection fixing two opposite vertices is odd on the vertices and even on edges. A reflection fixing two opposite edges has the reverse signs. Since two reflections generate the dihedral group when their axes meet at angle $\pi/4$, these signs span its Frattini dual. All cycles together give dimension $2d$. The signature rule taking signs on each color and its induced edges is fixed for every graph. The theorem therefore covers this family. On the main orbit the faithful action has a single initial height jump of dimension $2d$, so an unrestricted projective list on that jump would have size $2^{\Theta(d^2)}$ while the graph size is $4^d+4d$.
