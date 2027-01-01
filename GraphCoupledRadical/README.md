# Graph isomorphism with a coupled solvable radical

Let $X$ be a finite simple graph, $G=\operatorname{Aut}X$, $R=\operatorname{Rad}G$ its largest solvable normal subgroup and $P=\operatorname{Orb}(R)$. The graph is the entire input. No block system, group or action is supplied. A nontrivial invariant partition excludes equality and the one-part partition. A **link** is a nonconstant adjacency rectangle between two different cells of $P$.

## Main theorem

Let $\mathcal D$ consist of vertex-transitive graphs satisfying all three conditions.

1. The number of vertices is a prime power.
2. The full group has exactly one nontrivial invariant partition, and that partition is $P$.
3. The action induced by **the radical itself** on each of its orbits is primitive.

Let $\mathcal C$ consist of the members of $\mathcal D$ having at least one link.

**Theorem 1.** The following three ordinary languages belong to $\mathsf{UP}$.
$$
 \{X:X\in\mathcal C\},\qquad
 \{(X,Y)\in\mathcal C^2:X\cong Y\},\qquad
 \{(X,Y)\in\mathcal C^2:X\not\cong Y\}.
$$
On $\mathcal C$ the radical partition is deterministically recoverable in polynomial time. A unique successful polynomial-time transcript recovers the full group, and on pairs in $\mathcal C$ the full comparison coset, including the empty answer. The radical and the kernel on its orbits are both a single global flip. The induced group has a product of projective simple groups as socle, with no bound on the number of factors. Every member admits the description in [Grid](Grid.md), and every graph passing the model tests there belongs to $\mathcal C$.

**Theorem 2.** On all of $\mathcal D$, the partition $P$ is deterministically recoverable in polynomial time. Fix $b\ge1$. In the case of no links only, require the simple quotient on $P$ to belong to the class $\mathcal E_b$ of [GraphPrimePowerActions](../GraphPrimePowerActions/README.md). This allows every non-affine primitive quotient. For a primitive affine quotient every direct sum decomposition of its translation space permuted by a point stabilizer must have at most $b$ summands. On pairs in this enlarged domain containing $\mathcal C$, GI is in promise $\mathsf{UP}\cap\mathsf{coUP}$ with one successful transcript for the full comparison coset. Section 3 isolates the interface that would remove the remaining quotient restriction.

There are also two separate sufficient results at more general orders.

* [Certification, Section 3](Certification.md) gives two-sided promise unambiguity using the orbits of a normal $p$-subgroup. Its cells may be strictly smaller than the radical orbits. It tests the image by cosets and allows arbitrary interaction between cells.
* [Few](Few.md) gives a source-only promise FewP theorem without requiring a quotient comparison algorithm. If the induced point stabilizers have order at most $k$, the bound under its other hypotheses is $k\sum_{i=1}^k i(i!)^{\lfloor\log_2(kn)\rfloor}$. It becomes one for a regular induced action.

[Transfer](Transfer.md) gives a one-call equivalence for the **whole** promise of a nontrivial intransitive radical. Even connected twin-free graphs with kernel one global flip can encode arbitrary vertex-transitive comparisons. A result for all radical-free vertex-transitive comparisons transfers with exactly the path count on the expanded instance. The unconditional theorems here leave the unrestricted promise open.

These are informal proofs for review. The classification of finite simple groups enters through the cited permutation group results. No priority claim is made.

## 1. Recovering the pairs by eigenspaces

[Structure](Structure.md) starts on a member of $\mathcal C$. A link forces faithfulness of the radical on every cell. A nontrivial point stabilizer in the radical would define a second partition. The resulting prime-order kernel gives central extensions of the simple factors of the primitive cell action. The nonsplit possibilities force pairs over a product of projective lines with the determinant signs of [Grid, equation (1)](Grid.md).

Here is a way of finding the pairs before guessing any projective coordinates. It also works for a model passing the tests of Grid relative to a proposed partition. Write $A$ for the ordinary adjacency matrix, $h\in\{0,1\}$ for adjacency inside each pair, $m=q+1=2^e$ for the alphabet size and $a$ for the number of positions. In model coordinates the adjacency operator preserves the functions constant on each pair and the functions taking opposite values on each pair.

Let $C$ be the $m$ by $m$ matrix with zero diagonal and entries $(-1)^{s(x,y)}$ off the diagonal in the notation of Grid. Then
$$
 C^{\mathsf T}=-C,\qquad CC^{\mathsf T}=qI,\qquad C^2=-qI .
$$
Indeed each row has squared norm $q$. For different lines $x,y$, as $z$ runs over the other lines the ratio of $\det(v_x,v_z)$ to $\det(v_y,v_z)$ runs once through $\mathbb F_q^\times$ by independence of the two linear forms. Its quadratic signs sum to zero, giving orthogonality.

On the opposite-value space the matrix in the model labeling is
$$
   -hI+\sum_{J\ \mathrm{matching}}(-1)^{c_J}
                 \bigotimes_{i=1}^a C_i(J),
 \qquad C_i(J)=
 \begin{cases}C&i\in J,\\ I&i\notin J.\end{cases}
$$
Complete rectangles cancel here and a matching acts by its sign. Use a tensor basis of complex eigenvectors of $C$. Every nonempty matching support has even size, so its contribution is an integer divisible by $q$. Every eigenvalue on this space is congruent to $-h$ modulo $q$.

On the pair-constant space, put $b_J=0,1,2$ according as the rectangle on support $J$ is empty, a matching, or complete. The corresponding formula uses $hI$ and coefficients $b_J$ with $C$ replaced by the all-ones matrix minus the identity. For a subset $S$ of positions use the zero-sum space in those positions and constants elsewhere. The eigenvalue is
$$
 \lambda_S=h+\sum_{\varnothing\ne J\subseteq [a]} b_J
                (-1)^{|J\cap S|}q^{|J\setminus S|}.
$$
Some **nonempty** $S$ has $\lambda_S\not\equiv-h\bmod q$. Otherwise
$$
  2h+\sum_{\varnothing\ne J\subseteq S}(-1)^{|J|}b_J\equiv0\bmod q
$$
for every nonempty $S$. Induction on $|S|$ using the binomial sum gives $b_S\equiv 2h$ and hence $b_S=2h$ since $q\ge7$. This contradicts the existence of a matching.

Take the sum of the eigenspaces of $A$ with integer eigenvalue not congruent to $-h$ modulo $q$. It consists of pair-constant functions and contains a nonconstant function. Equality of evaluation on that space defines an invariant equivalence containing the pairs. The induced group on pairs is primitive, so this is exactly the pair partition. For a model given relative to a proposal, primitivity of the partition stabilizer on the pairs already suffices. The spectral equivalence is invariant under **all** graph automorphisms.

Try the parameter possibilities from $n=2(q+1)^a$ and both bits deterministically. On arbitrary inputs use the integer eigenvalues in $[-n,n]$, found by rational nullspaces of $A-jI$ for the integers $j$ in that interval. Standard minor bounds give polynomial bit cost. Compare rows of bases for equality of evaluation. Every partition obtained this way is intrinsic even for wrong parameters. On $\mathcal C$ any nontrivial one is $P$ by uniqueness, and at least one occurs. On arbitrary inputs one can require exactly one distinct nontrivial result, made of pairs, in order to proceed to the model test.

## 2. Certifying the action and lifting comparisons

On any surviving proposal use the certificate of [Grid, Sections 2–5](Grid.md). The only nondeterministic information needed is the sorted family of coordinate partitions of the pairs with normalized letter names. Check bijectivity, the rectangle types, and all sign equations. Triangles determine each matching constant. A single initial bit and propagation determine the switching function, with the initial bit fixed to zero. Position transitivity is tested by the signed support comparison algorithm.

On a true input the classification in Structure gives these data. Its actual quotient normalizes its socle, so it permutes the positions with projective letter maps by Grid, Section 3. Those maps satisfy the determinant equations, giving the required transitivity test. Conversely Grid proves that on any passing proposal the computed group is the full partition stabilizer, with radical equal to the kernel of order two and just one nontrivial invariant partition. The spectral criterion makes this partition invariant in the full graph group, so the two groups agree. Alternatively [Certification, Section 2](Certification.md) proves this last step directly from the subgroup conditions without any spectral construction. All passing models have $n\ge128$ and are neither complete nor empty.

In particular even a certificate beginning with a guess of the pairs would have to use the true pairs. In each position the first three classes have fixed names. Grid proves that every other permissible naming is related by a projective permutation, which is uniquely determined by its values on those three letters. Thus there is exactly one accepted record per member, using fixed lengths, sorted sets and unique padding, and none on every other input. Malformed encodings are rejected.

On pairs of members, perform both recoveries and the deterministic comparison in Grid. Incompatible parameters give the empty answer. For compatible parameters there are $2^a$ determinant vectors to try deterministically. A successful permutation of the cells has precisely two lifts. A single lift times the recovered source group gives the entire nonempty comparison coset. Multiple successful maps and both lifts introduce **zero additional guessed bits**. Retain the joint record for exactly the indicated comparison outcome. This proves Theorem 1. The two ordinary pair languages both reject pairs outside $\mathcal C^2$ and are not complements there.

**Example.** Take $q=7$, any $a\ge2$, no internal edges, all two-position supports matching with constant zero, and every other support empty. All permutations of positions lift. Two words differing in one position can be joined by two matching steps by using a third value in that position and changing and restoring a second position. This gives link connectivity. The model tests and hence the theorem apply for every $a$. The kernel flips all $8^a$ pairs together.

## 3. Including the case of constant rectangles

A module is a set whose vertices all have the same neighbors outside the set. On $\mathcal D$ we can deterministically distinguish the linked and unlinked cases. Use the top partition in the [modular decomposition](../GraphPrimePowerActions/Substitution.md). For a disconnected graph take components, for a disconnected complement take complement-components, and otherwise take maximal proper modules. In the last case they partition the vertices. Indeed intersecting modules have modular union. Two overlapping maximal proper modules would cover the graph, and the two differences and intersection would have all mutual rectangles constant with the same bit, disconnecting the graph or complement. The smallest module containing a pair is found by adjoining outside vertices which distinguish two current members until none remain. This locates the maximal classes by testing whether the closure is proper.

The top partition is invariant with constant cross rectangles. If nontrivial it must be $P$ and there are no links. Conversely if there are no links, every cell of $P$ is a proper nonsingleton module. In the connected and co-connected case this gives a nontrivial top partition. In the disconnected cases the only way the component partition used could be equality is for the original graph to be empty or complete, impossible in $\mathcal D$. Thus on the promise the top test separates the two cases and in the linked case Section 1 finishes deterministic recovery of $P$.

In the unlinked case all induced cell graphs are isomorphic by transitivity. Every automorphism of their simple quotient lifts by arbitrary internal isomorphisms, and the kernel is the full product of the individual graph groups. The radical of this product is precisely $R$, since the kernel is normal and contains $R$. It is the product of the local radicals. Thus the local graph groups have primitive solvable radicals in their actions on vertices. The quotient graph has primitive full group by uniqueness of $P$.

For the quotient use the exact-domain comparison and recovery of [GraphPrimePowerActions](../GraphPrimePowerActions/README.md). For every induced cell graph use [GraphTranslationRecovery, Recovery](../GraphTranslationRecovery/Recovery.md). Its radical is primitive, so it has only the chain with the two endpoints, and the charge on imprimitive steps vanishes. There is no local width bound. In input order recover all cell groups, and identify corresponding cell graphs with one representative by their unique comparison transcripts. Lift quotient generators using these identifications and include generators of each cell group independently. This gives the full group.

Two promised inputs with different top cases cannot be isomorphic. In the unlinked case compare the two quotients and a representative cell from each side, first screening for unequal sizes. Both comparisons must succeed for isomorphism, and then any quotient comparison lifts using the local identifications. Use a fixed order of calls and a unique encoding throughout. All local calls are within their promises. The concatenation has one successful word, including when the final coset is empty. This proves Theorem 2. The promise on the cell graphs is why this extension does not claim ordinary recognition of the enlarged domain.

For arbitrary members of $\mathcal D$ without links the quotient is still vertex-primitive of prime-power degree. A full unambiguous recovery and comparison interface for primitive graphs of this degree would therefore suffice. Equivalently one can combine the existing exact non-affine result with an **exact-domain** affine result. On a single graph the two domains would be disjoint, and on two graphs different types preclude comparison. A promised affine procedure with no guarantee on non-affine graphs cannot simply be tried as a second nondeterministic branch. In particular we do not infer trivial radical for a quotient from normality of the kernel when the kernel need not be solvable.
