# Certifying Sylow orders inside an unknown automorphism group

Write $K=\operatorname{Aut}(X)$ for the color-preserving automorphism group on $n\ge 2$ vertices. The one-vertex and empty cases are immediate. Fix an integer $c\ge 1$. We first construct, from a generated $p$-subgroup $P\le K$, an overgroup of its normalizer. A size condition makes the intersection of that overgroup with $K$ accessible. We then use it both at individual primes and to certify a proposed full group.

## Orbit trees

Use the [Frattini tree construction](../IsomorphismWithFewWitnesses/Nilpotent.md) on $P$. Here the group on which we build trees need only be a subgroup of the unknown full group.

Start a tree at each $P$-orbit. At a nonsingleton node $T$ with transitive induced group $A$ take the orbits of

$$
\Phi(A)=A^p[A,A]
$$

as children. On a child continue with the group induced there by its setwise stabilizer in $A$. This is transitive because it contains the action of $\Phi(A)$. For a point $v\in T$, the subgroup $\Phi(A)A_v$ is proper, since $A_v$ is contained in a maximal subgroup of the finite $p$-group and every such subgroup contains $\Phi(A)$. The quotient by $\Phi(A)$ is elementary abelian. Hence the action on children is regular elementary abelian, with translation group $A/(\Phi(A)A_v)$ of order $p^{d(T)}$. All children have identical profiles of successive branching numbers, by transitivity. Recursion ends at singletons.

Put roots into buckets by vertex color, size and branching profile. Allow arbitrary permutations of roots within a bucket and independent affine bijections on the child sets at corresponding internal nodes. These choices define a permutation group $E(P)$ on the leaves. Choosing affine coordinates on each child set only describes this group. Changing origins and bases does not change it.

The construction commutes with conjugation by $K$. Indeed the Frattini subgroup is characteristic, and each induced identification conjugates the two regular translation groups. A bijection doing this is affine, since subtracting the image of the origin makes it additive. In particular

$$
P\le N_K(P)\le M(P):=K\cap E(P).
$$

Use the following bounds, called the tree bounds below.

* Each bucket with $r$ roots satisfies $r!\le n^c$.
* On each path in a single orbit tree, $\prod_T|\operatorname{AGL}_{d(T)}(p)|\le n^c$, over its internal nodes.

Fixed bounds on the multiplicities and the local dimensions suffice for some fixed $c$. Indeed $|\operatorname{AGL}_d(p)|\le (p^d)^{d+1}$ and the child counts multiply to the orbit size. Depth and the prime can vary.

## Why the intersection takes polynomial time

We use standard [permutation group algorithms](https://hdl.handle.net/1813/6282) for membership, orders, stabilizers, images, kernels and shortening generators. In a group given by generators one can form $\Phi(A)$ by normally closing their $p$th powers and pairwise commutators. The resulting quotient is elementary abelian. Repeatedly adjoin missing conjugates by generators and their inverses, with at most $\log_2(n!)$ strict enlargements. The child stabilizers are point stabilizers in the action on children. Choose affine coordinates by selecting independent translations successively and listing their orbit of an origin. These constructions and testing the bounds take polynomial time. After the tests, list the local affine maps by their linear parts and translations, or enumerate from generators. Lift local generators using the chosen coordinates below each node.

To find $M(P)$, impose adjacency on ordered pairs, one ordered pair of buckets at a time. On each such domain, take a tree with a top node permuting the roots of the first bucket. Below each leaf of its forest graft the corresponding whole tree for the second bucket. This also works for two copies of the same bucket. The leaves are the ordered pairs and the current group acts by tree maps. Preserve the original action on vertices throughout, including kernels invisible on the chosen domain.

Here are details for restricting a coset on a subtree to preserve its leaf labels. The source subgroup fixes the source node and the representative specifies its target. Enumerate the image of the subgroup on the children and split the coset into cosets of the kernel. In each branch all child targets are fixed. Impose the conditions for the children successively by recursion, passing the whole surviving coset to the next child. At a leaf simply compare the labels. Within any call the union of successful branches is empty or a coset, since any two solutions differ on the source side by a label stabilizer. Given one successful representative, generate that subgroup from all successful branch subgroups and the differences from this representative to the other representatives. This recovers the union, since the differences and all those subgroups preserve the source labels, and their cosets cover the solutions.

A node is visited at most the product of the local permutation bounds along its ancestor path. The two bucket levels and two orbit paths give at most $n^{4c}$. There are polynomially many nodes, and shortening the generators keeps all group operations polynomial. In particular the construction uses no general oracle for intersecting permutation groups.

## Detecting a Sylow subgroup

**Lemma.** For a $p$-subgroup $P\le K$ passing the tree bounds, one can test whether it is Sylow in $K$ by checking

$$
v_p(|M(P)|)=v_p(|P|).
$$

If $P$ is Sylow the equality is immediate. Otherwise put $P$ in a larger $p$-subgroup $S\le K$. A proper subgroup of a finite $p$-group is properly contained in its normalizer. For example, the action of $P$ on the cosets $S/P$ has a multiple of $p$ fixed points including the identity coset. Thus $P<N_S(P)\le M(P)$, contradicting equality.

## Unique recovery at several primes

**Theorem 3.** Let $B$ be any deterministically constructed permutation group given by generators with $K\le B$, for example the product of the symmetric groups on the color classes. Suppose the Sylow $p$-subgroups of $K$ satisfy the tree bounds at every prime dividing $[B:K]$. Then a polynomial verifier uniquely certifies the entire group $K$. It gives unique certificates for either value of the order bit and either answer to a common vertex orbit question on this promise.

Use one encoding per proposed subgroup $H\le K$. In vertex order, row $i$ lists the possible images of $i$ under the pointwise stabilizer of earlier vertices, in order, each with the lexicographically least representative in that stabilizer. The representatives generate the group by successive cancellation. Verify the automorphisms, generate their subgroup, recompute its canonical table by stabilizer chains and require exact equality. All entries and lengths have fixed encodings. The table has polynomial size.

For every prime dividing $[B:H]$ take a Sylow $p$-subgroup of $H$ by a fixed [deterministic polynomial-time algorithm of Kantor](https://doi.org/10.1016/0022-0000(85)90052-2). All primes are at most $n$. Require the tree bounds and the Sylow test in $K$. If $H<K$, a prime dividing $[K:H]$ is tested and its Sylow subgroup in $H$ cannot be Sylow in $K$. This proves soundness on every input. The true table passes under the promise by conjugacy, proving uniqueness. The promise concerns the primes in the **index**, which can be much fewer than those in $|K|$.

## A single prime and invariant sets

If a Sylow $p$-subgroup of $K$ is normal and satisfies the bounds, simply guess its canonical table and apply the lemma. Normality gives uniqueness. The [intersection theorem](Intersections.md) removes normality in a different way.

More generally let $D$ be a polynomially enumerable $K$-invariant family of ordered vertex tuples whose cardinality is prime to $p$. Give the entries of each tuple distinct marks in addition to their old colors, respecting repeated entries. This realizes its stabilizer $K_z$. Suppose on every marked instance there is a unique certificate for the exact exponent at $p$, for example by the preceding normal Sylow test or the intersection theorem. Concatenate them in fixed order. Then

$$
v_p(|K|)=\max_{z\in D}v_p(|K_z|).
$$

Indeed at least one orbit on $D$ has size prime to $p$, and equality follows by orbit-stabilizer. An odd color class suffices at $p=2$ if the marked instances meet the hypothesis. Even the natural action of $S_3$ on three points illustrates why the unmarked Sylow need not be normal.

For the full table test one can likewise use a separate such family for each prime tested. For each tuple test a deterministically selected Sylow of $H_z$ inside $K_z$. No normality of the marked Sylows is needed. If $p$ divides $[K:H]$, on a tuple of prime-to-$p$ orbit size the $p$-part of $|H_z|$ is strictly too small. For completeness the tree bounds need to hold for the true marked Sylows at the primes dividing $[B:K]$.
