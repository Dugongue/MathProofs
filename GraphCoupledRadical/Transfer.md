# What a radical-free interface would imply

Let $\mathcal V$ be the nonempty vertex-transitive simple graphs, $\mathcal F$ those with trivial solvable radical and $\mathcal I$ those with nontrivial intransitive solvable radical. The last two are subclasses of $\mathcal V$. All transformations give plain graphs without distinguished sets or generators.

**Transfer theorem.** With both graphs promised in the indicated class, GI on $\mathcal V$, $\mathcal F$ and $\mathcal I$ has the same status in promise FewP, promise UP and promise $\mathsf{UP}\cap\mathsf{coUP}$. This holds even on narrowing $\mathcal I$ to connected twin-free graphs with radical one central free flip, kernel on its pairs exactly the flip group, and radical-free action on the pairs. Each reduction uses one instance. The path count is exactly the count for that instance. A nondecreasing bound $B(n)$ in the maximum graph order transfers from $\mathcal F$ as $B(5n)$ and from the narrowed class as $B(20n)$.

Both transformations also preserve membership in the sense that an arbitrary source belongs to $\mathcal V$ exactly when its image belongs to the stated target class. Thus both ordinary pair languages requiring two members and a specified comparison outcome reduce from $\mathcal V$ to their counterparts on each target class. Restricting a promise algorithm in the opposite direction does not by itself recognize an ordinary domain.

## 1. Making the radical trivial

Replace each vertex of $X$ by five independent vertices, using complete or empty rectangles according to adjacency. Denote the result by $B(X)$. Partition a graph by equality of open neighborhoods. Each class is independent and cross rectangles are constant. The full group maps onto the automorphisms of the quotient preserving the class sizes, with kernel the product of symmetric groups on the classes. Indeed any size-preserving quotient map lifts by arbitrary bijections within matched classes.

In $B(X)$ the classes are exactly the expansions of the classes of $X$. Dividing their sizes by five recovers $X$ up to isomorphism. Thus isomorphism is preserved and reflected. The induced group on classes is unchanged and transitivity is equivalent to transitivity there, proving the assertion about $\mathcal V$.

The product of the alternating groups on the expanded classes is normal. Every solvable normal subgroup meets it trivially since each projection of the intersection is solvable and normal in a nonabelian simple factor. It must therefore centralize the product. The centralizer is trivial. A centralizing permutation preserves the support of each factor, and there each point is the unique fixed point of its alternating point stabilizer. Hence $\operatorname{Rad}\operatorname{Aut}B(X)=1$ even on nontransitive inputs.

If an interface on $\mathcal F$ also gives generators, project them to the classes, lift by fixed identifications of the original classes and add the internal symmetric groups. This recovers $\operatorname{Aut}X$ and then its actual radical and radical orbits. With an exact-domain unambiguous recovery interface the domain test on $B(X)$ certifies vertex transitivity. Testing the recovered radical then gives an ordinary UP test for $\mathcal I$. An exact comparison interface in addition gives the two corresponding ordinary in-domain pair languages in UP. These implications need the indicated stronger interfaces. [GraphSimpleFactors](../GraphSimpleFactors/README.md) supplies sufficient cases and makes no unqualified recovery assertion.

## 2. Making the kernel a single coupled flip

Put $Z=X\vee X$, the join of two copies, and set
$$
 H=B(Z),\qquad Y=H\square K_2 .
$$
There are two sheets joined by the matching of corresponding vertices. The join is connected. Complementation turns it into two disjoint copies of the complement of $X$. Halving component multiplicities there recovers $X$ up to isomorphism. A disjoint union is vertex-transitive exactly when its components are mutually isomorphic vertex-transitive graphs. This proves the required transitivity equivalence through the join.

In $Y$, the relation $|N(u)\mathbin{\triangle}N(v)|\le 2$ is exactly equality of the open-neighborhood classes of $H$ **within the same sheet**. For distinct vertices in one such class only the matching neighbors differ. For different classes at least five within-sheet neighbors differ. Across sheets there are at most two common neighbors and each degree is at least six. Thus open twins do not occur. Closed twins would be adjacent with open-neighborhood difference two, whereas the displayed classes are independent.

Between different displayed classes the only edges in nonconstant rectangles are the matching edges, since the classes have size at least five. Removing these edges recovers the two connected sheets. The matching forces the same permutation in both. Thus
$$
 \operatorname{Aut}Y=\operatorname{Aut}H\times C_2,
 \qquad \operatorname{Rad}\operatorname{Aut}Y=1\times C_2.
$$
The radical orbits are the matching pairs. The induced action is $\operatorname{Aut}H$ and the kernel is exactly the global flip. The same reconstruction proves comparison equivalence. This construction builds on the Cartesian products for diagonal kernels in [GraphRadicalOrbits](../GraphRadicalOrbits/Examples.md).

Applying either transformation separately to the two inputs introduces no guesses. In the reverse direction a promised instance in any subclass is already a promised instance in $\mathcal V$. This proves the theorem.

## 3. Why relative maximality is insufficient

For even $m\ge10$ take the complete multipartite graph with $m$ independent pairs. The true group is $C_2^m\rtimes S_m$ with radical $C_2^m$. Group the pairs into quartets by any perfect matching of the $m$ parts. Its **full** partition stabilizer is the inverse image of $S_2\wr S_{m/2}$ in $S_m$. It is transitive. Its radical is the preimage of the base $S_2^{m/2}$, a solvable group transitive within each quartet, since $S_{m/2}$ has trivial radical. These tests would accept all
$$
                      (m-1)!!=\frac{m!}{2^{m/2}(m/2)!}
$$
wrong partitions. The original pairs give a second invariant partition for every such stabilizer. This violates the uniqueness hypothesis in [Certification, Section 2](Certification.md).
