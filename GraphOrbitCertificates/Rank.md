# Linear permutation rank gives polynomial ambiguity

Let $X$ be a finite graph and $G=\operatorname{Aut}(X)$. Vertex colors and an arbitrary table of colors on ordered pairs are allowed. For a vertex orbit $O$ and $x\in O$, write
$$
           r(O)=\#\{G_x\text{-orbits on }O\}.
$$
This is the permutation rank of the induced transitive action on $O$, equivalently the number of orbits on $O\times O$. We count the diagonal.

**Theorem 1.** Fix $\alpha>0$ and a positive integer $r$. On the source promise that $G$ has at most $r$ vertex orbits and
$$
                       r(O)\ \ge\ \alpha |O|
$$
for each of them, isomorphism has a FewP verifier. The target is arbitrary. No permutation, orbit, auxiliary relation or orbit count is part of the input. It is enough to take a rational lower bound for $\alpha$.

In particular this applies to vertex-transitive graphs of rank linear in their order. Large permutation rank means a point stabilizer has many orbits. Its order can nevertheless be exponential. The key is to preserve constraints between different parts even if their actions are coupled.

## 1. A sufficient group structure

Suppose the vertices are partitioned into at most $h$ parts $C_i$ and each part is partitioned into $m_i$ cells of size at most $b$. The whole group $G$ may permute the parts and transports their partitions accordingly. Write $F$ for the kernel of the action on parts. Denote by $P_i$ the action induced by $F$ on the cells of $C_i$. Suppose
$$
                         |P_i|\le L m_i
$$
for each $i$, with $h,b,L$ fixed. No independence of the $P_i$ is assumed. We first prove FewP under these assumptions and the bound $r$ on the number of vertex orbits. The partitions remain hidden.

**Verifier.** Guess a subgroup $J\le G$ with at most $r$ vertex orbits by its canonical table. For each input point and possible image store the least permutation of $J$ giving that image and fixing the earlier points, or a blank. These entries generate the group by successive cancellation. Check the nonblank entries as automorphisms, recompute the table from their group and require equality. Orbit traversal and successive point stabilization compute every entry and also minimize a map in a given coset. We use the standard [polynomial permutation group operations](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0). All choices have fixed unique encodings.

Enumerate all $J$-invariant partitions into at most $h$ parts. Here is a deterministic polynomial method. First find $k=O(\log(n+2))$ elements of $J$ generating a subgroup with the same vertex orbits. If the current subgroup has $s$ orbits and $J$ has $t$, a uniform element of $J$ has in expectation at most $t$ current orbits preserved setwise. Indeed, for each current orbit $B$ inside a true $J$-orbit $U$, tracking just one point gives probability at most $|B|/|U|$. Use as the objective the number of these tracked points sent back into their own $B$. Its conditional expectation in any coset is computable by orbit sizes. Successively fixing point images without increasing that expectation gives an element preserving at most $t$ current orbits. Adjoining it at least halves $s-t$, since nonpreserved orbits merge in groups of size at least two. Start with the identity subgroup.

Use at most $h$ part names. Try all assignments of a permutation of the names to each of these $k$ elements and a name to one representative of each vertex orbit. Propagation by the elements determines all names. Check consistency and invariance under all of $J$. This suffices in at most $h^r(h!)^k$ trials for a given number of names, with unused names fixed if necessary.

For each partition put $J_0$ equal to the kernel of its action by $J$. This subgroup has index at most $h!$ in $J$ and at most $r h!$ vertex orbits. Enumerate every $J_0$-invariant partition into cells of size at most $b$ refining the parts. Guessing is unnecessary. For a fixed point of each $J_0$-orbit, try all subsets of size at most $b$ containing the point. Propagate by generators, rejecting overlaps of unequal cells, and check the partition. Every cell arises because every point lies in the orbit of some chosen point. There are $n^{O(brh!)}$ trials for $n\ge2$.

Write $A_i$ for the image of $J_0$ on the cells of part $i$. Skip this trial if some $|A_i|>L m_i$. Otherwise list all tuples in $\prod_i A_i$. For each tuple compute all graph automorphisms fixing the parts setwise and inducing that tuple on cells. This is a bounded color multiplicity comparison, giving each cell a separate color and matching the colors as prescribed. Use [Babai, Corollary 1.1.4](https://arxiv.org/pdf/1512.03547#page=5) or the bounded degree of the symmetric factors in [Luks's algorithm](https://doi.org/10.1016/0022-0000%2882%2990009-5). A coset is recovered by successively prescribing one point image at a time, repeating the test for the source stabilizers. Ordered tables are handled by string comparison on pairs under the product of the within-cell symmetric groups.

Require all returned cosets to lie in $J$ by testing representatives and generators. The full table $J=G$ passes every trial. For comparison guess one isomorphism and require it to be the lexicographically least in its right coset modulo $J$. Reject invalid maps. This gives exactly $[G:J]$ accepting paths per successful table on a positive input.

**Counting the tables.** Fix one true system of parts and cells as in the hypothesis. It is inspected for every surviving $J$, with $J_0=J\cap F$ and $A_i\le P_i$. The checks force
$$
       J_0=\{g\in F : \ \text{the induced action of }g
                         \text{ belongs to }\prod_i A_i\}.
$$
The reverse inclusion here is crucial. Every tuple of projected choices is tested jointly on the original graph. Thus the groups $A_i$ determine $J_0$ even if arbitrary combinations of their elements fail to lift.

The permutation group $A_i$ has at most $r h!$ orbits on its $m_i$ cells, so $|A_i|\ge m_i/(rh!)$. It follows that
$$
              [P_i:A_i]\le Lrh! =: u.
$$
A group $P_i$ of order at most $Ln$ has polynomially many subgroups of index at most $u$ for fixed $u$. Indeed every index-$j$ subgroup is a point stabilizer in a homomorphism to $S_j$, and a generating tuple of length at most $\lfloor\log_2 |P_i|\rfloor$ bounds the number of such homomorphisms by $(j!)^{\lfloor\log_2 |P_i|\rfloor}$. Multiplying over at most $h$ parts gives polynomially many $J_0$.

In fact
$$
                  [G:J]\le [G:J_0]\le h!\,u^h.
$$
The index inside $F$ is bounded by the index of $\prod_i A_i$ in $\prod_i P_i$, by the forced equality. Each $J$ is a union of at most $h!$ cosets of its $J_0$. Hence there are only constantly many possible $J$ for fixed $J_0$ and only constantly many comparisons per table. This proves the sufficient result. In particular the table part by itself certifies an automorphism subgroup of constant index with polynomial ambiguity.

## 2. Obtaining the system from rank

Work first on one orbit $O$ of size $m$, in its induced permutation group $P$. Put $d=\lceil 2/\alpha\rceil$. For every $x$ at least $\alpha m/2$ vertices belong to $P_x$-orbits of size at most $d$, since there are at most $m/(d+1)$ larger orbits. Include $x$ itself in this count.

Join distinct $x,y$ if $|P_x y|\le d$. This is symmetric, since
$$
        |P_x y|=[P_x:P_x\cap P_y]=[P_y:P_x\cap P_y]
$$
by transitivity. The graph is invariant. Each closed neighborhood has size at least $\alpha m/2$, so there are at most $2/\alpha$ components and each has diameter at most $\lceil6/\alpha\rceil$. Indeed every third vertex on a shortest path has a closed neighborhood disjoint from those of the other selected vertices.

For three points,
$$
                   |P_x z|\le |P_x y|\,|P_y z|,
$$
by inserting $P_x\cap P_y$ and restricting its orbit at $z$. Consequently all subdegrees inside one component are bounded by $D=d^{\lceil6/\alpha\rceil}$. More precisely the setwise stabilizer of the component acts transitively there and the same bound holds in this induced action.

Let $R$ denote the induced transitive group on such a component $C$, with point stabilizer $H$. Apply [Bergman and Lenstra, Subgroups close to normal subgroups](https://doi.org/10.1016/0021-8693%2889%2990275-5). The indices $[H:H\cap gHg^{-1}]$ for all $g\in R$ are at most $D$, so there is $N\trianglelefteq R$ with both
$$
                    [N:N\cap H],\quad [H:N\cap H]
$$
bounded by constants depending only on $D$. This is the only structural existence theorem required here.

Use the $N$-orbits as cells. Each has size $[N:N\cap H]$. If there are $m_C$ cells, the order of the action on them is at most
$$
             [R:N]=[R:NH][NH:N]=m_C[H:N\cap H].
$$
Since the partition is $R$-invariant we can transport it to the other components in $O$ using elements of $P$, independently of the chosen transports. Do this for each vertex orbit. Taking these components as parts gives Section 1 with $h\le r\lceil2/\alpha\rceil$ and fixed $b,L$. The normal subgroups are used for existence only. The verifier needs no procedure to find them in the unknown group.

This proves Theorem 1.

There is a converse to the structural step if each part is inside a vertex orbit, as in the construction. The setwise stabilizer of a part acts transitively there, hence transitively on its cells. Its normal subgroup $F$ has index at most $h!$, so each cell orbit has size at least $m_i/h!$. For $x$ in the part the image of $F_x$ on the cells has order at most $L h!$. Each of its vertex orbits inside the part therefore has size at most $b L h!$. All parts inside the same vertex orbit $O$ have equal size by transitivity. Passing to $G_x$, of index over $F_x$ at most $h!$, gives at least $|O|/(h b L (h!)^2)$ orbits on $O$. Thus for boundedly many vertex orbits the structural description with parts inside orbits characterizes linear rank up to constants.

For example, replace every vertex of a cycle of length $m\ge5$ by a fixed number $b>1$ of independent vertices and each edge by all corresponding edges. The identical open neighborhoods give the cells. The quotient is dihedral of order $2m$ in its action on the cells, and the kernel has order $(b!)^m$. This elementary example illustrates why linear rank does not bound the number of plain isomorphism certificates by a polynomial.

## 3. When the table becomes unique

**Theorem 2.** In Section 1 suppose additionally that each $P_i$ can be generated by at most $e$ elements, for a fixed $e$. Then the full group is unambiguously computable. Comparison is in promise UP on the source condition, and in promise UP intersect coUP on the two-input condition. In particular this applies in Theorem 1 if the full automorphism group has bounded generator number, since $F$ has bounded index and the images of its generating set generate the $P_i$. The bound on the projected groups alone also permits groups of unbounded generator number.

**Proof.** In each trial of Section 1 add the following deterministic enlargement test. For each projected $A=A_i$ list a polynomial set of permutations containing every element of the true $P_i$ when the trial is the true one. For that trial $A\le P_i$ has index at most $u$. An index-$j$ subgroup of an $e$-generated group has at most $2ej$ generators, by following generators and inverses between coset representatives and canceling along closed walks. Hence $A$ has a generating tuple of length at most $2eu$. Find such a tuple by enumeration in its polynomial-size list of elements. If absent skip the extra test on this trial.

Enumerate all homomorphisms from $A$ to $S_j$, $1\le j\le u$, by assigning generator images and checking propagation in the multiplication table. One kernel $M$ is the core of $A$ in $P_i$, by restricting the coset action of $P_i$ to $A$. Every listed kernel has index at most $u!$ in $A$, hence bounded generator number and at most $rh!u!$ cell orbits.

List the full normalizer of each such $M$ in the symmetric group on the cells. Find a bounded generating tuple by enumeration. Try the conjugated images of all its generators in $M$ and the image of a representative of each of its orbits. Propagation forces the permutation. Retain the bijections normalizing $M$. This list has polynomial size and for the core it includes $P_i$. Take the union of the lists. Test all tuples of the resulting permutations as in Section 1, imposing the graph constraints and requiring every resulting automorphism to lie in $J$. Thus $F\le J$ on every successful table, and $J_0=F$ at the true system.

Still using only trials passing the generator cutoffs, for each part permutation, try every tuple of bijections on the cell sets conjugating each $A_i$ to the corresponding $A_j$. Use the same bounded generator and bounded orbit propagation, trying the images in $A_j$. Check the resulting maps by the bounded color multiplicity method, requiring containment in $J$ as before. On the true trial we now have $A_i=P_i$ for all $i$, and every element of $G$ transports the partitions and conjugates the projections of the normal subgroup $F$. This forces $G\le J$. All the additional tests use actual automorphisms, so $J=G$ always passes.

For one promised source append the least comparison as in Section 1. For two promised graphs recover the full groups on the unique branches, then enumerate the pairs of trial systems, trying all part bijections and all cell bijections conjugating the corresponding projected groups as in the last test. Impose the same size, orbit and generator cutoffs. A comparison transports a true system of the source to an enumerated system on the target, preserving those bounds. Any successful comparison with the recovered source group describes the entire coset. Failure of all trials gives the empty answer.

## 4. Group-table transport in place of bounded generation

Here is a further version using [Qiao and Zhang, Theorem 9.1](https://arxiv.org/pdf/2612.33273#page=97) as an external preprint theorem. It gives the full isomorphism coset between two groups of polynomial order given by multiplication tables, in polynomial time. Only this section requires that theorem.

Use the structure of Section 1 with each part contained in a vertex orbit. In place of the generator bound in Theorem 2 suppose the following. For every $i$ and every $M\trianglelefteq P_i$ of index at most $u!$, including $P_i$ itself, at least one of the following holds for fixed constants $a,c$.

* The abstract group $\operatorname{Aut}(M)$ has order at most $(n+1)^a$.
* Every nonabelian composition factor of $\operatorname{Aut}(M)$ has order at most $c$.

Then all conclusions of Theorem 2 still hold. The first bound includes some groups of unbounded generator number. For example $C_2^k\times C_q$ in its regular action for odd primes $q>2^{k^2}$ has this property even for all subgroups. Each is a product of a binary subspace and a cyclic group of order one or $q$, so its automorphism order is at most $2^{k^2}q$.

**Proof.** Still enumerate homomorphisms $A_i\to S_j$ for $j\le u$. This takes polynomial time even using $\lfloor\log_2|A_i|\rfloor$ generators. For the true trial the core $M$ has index at most $u!$ in $P_i$. It has boundedly many cell orbits, and each point stabilizer on the cell domain has order at most $Lh!$ because the same was proved for $P_i$ in Section 2. Impose these cutoffs on the candidate kernels, allowing at most $u!h!$ orbits.

We need all bijections conjugating one such permutation group $M$ to another $M'$ on a cell set of the same size. This includes the normalizer by taking $M'=M$. Label their elements by the multiplication tables, formed from lists of polynomial size. Obtain the abstract isomorphism coset by the stated preprint theorem. For each orbit representative $x$ try its cell image $y$, requiring matching orbit sizes and a bijection on orbits. Try all bijections between the stabilizers $M_x$ and $M'_y$ on their elements. These lists have constant size. Impose these point images on the abstract isomorphism coset for all representatives together by successive point stabilizers.

For every remaining abstract isomorphism $\phi$ the formula
$$
                              gx\longmapsto \phi(g)y
$$
defines a bijection on each orbit, by the stabilizer equalities. Conversely this is necessary for conjugation. Thus each successful trial supplies a coset of cell bijections. Obtain one map from a representative and the right subgroup by the same formula for abstract subgroup generators fixing the prescribed stabilizer elements, with each $x$ now kept at $x$. The latter construction is a homomorphism, since all the origins are fixed.

If the abstract group of automorphisms has polynomial order as in the first alternative, split into individual bijections. Otherwise retain the cell coset. When the second alternative holds, the right group has bounded nonabelian composition factor orders up to a change of constant. Indeed a subgroup of a group with factors of this kind inherits the bound by intersecting a composition series and refining the intersections. Quotients likewise inherit it.

All cells of a true part have equal sizes by transitivity of its setwise stabilizer. Restrict this extra argument to such trials. Each coset on cells therefore lifts to a coset on the vertices allowing arbitrary internal bijections. Its kernel is a product of symmetric groups of degree at most $b$. Take the product over the bounded number of parts, and impose every vertex and pair color by Luks's string isomorphism algorithm for bounded nonabelian composition factors. For the classical bound see [Luks](https://doi.org/10.1016/0022-0000%2882%2990009-5). This handles all the surviving tuples in the coset together. Use a fixed polynomial time limit for these additional comparisons, skipping any timed-out trials. Check output representatives and subgroup generators directly against the input. This suffices even on extraneous trials, since the promised trials are within the polynomial bound.

Use these cosets first for normalizers of the kernels and then for conjugating the resulting projected groups across part permutations, exactly as in Section 3. The first stage includes the true cores. After its containment checks $J_0=F$ for the true trial, so in the second stage $A_i=P_i$ and the assumption with index one applies. The two-input argument also uses just the index-one case after exact recovery. This proves the extension.

## 5. Arbitrary colors, additional relations and substitutions

**Theorem 3.** Apply any of the preceding criteria to a specified base graph. Now add arbitrary named colors to vertices and to tuples of any fixed bounded arity, retaining the base. All conclusions about the ambiguity of comparison continue to hold, even when the new full group has arbitrarily many orbits. The full group and two-sided coset conclusions of Sections 3 and 4 also persist under the respective assumptions on the base alone.

**Proof.** For every passing base table $J$ we can impose the additional tables within $J$ or any coset $fJ$ in polynomial time. Indeed at least one trial partition has bounded cell sizes, at most $h$ parts and all $|A_i|\le Lm_i$. Pick the first such trial. It need not be the true system. The kernel $T$ of the action of $J_0$ on all its cells has index at most
$$
                     h!\prod_i |A_i|\le h!(Ln)^h
$$
in $J$. It and a transversal are computable by the two successive actions, first on parts, then on cells. $T$ embeds in a product of symmetric groups of degree at most $b$. Thus for each coset of $T$ use the string comparison algorithm for bounded composition factors on the disjoint union of the tuple domains, pulling back target colors by the representative. Include the vertex set so that the action is faithful. The answer inside the original coset is empty or a coset. If nonempty take a surviving representative $v$, and generate its right group from the individual right groups and the differences $v^{-1}v_i$ of surviving representatives. All these differences preserve the imposed tables, and conversely each surviving coset is included. This proves the procedure.

In Section 1, now use $J^+$, the subgroup of $J$ preserving the additions. Compute it deterministically as just described. Guess an expanded comparison and minimize modulo $J^+$. Writing $G^+$ for the true expanded group, the number of paths for this table is at most $[G^+:J^+]\le [G:J]$, by injection of coset sets. The true base table works. For Sections 3 and 4 the base group is recovered exactly, so applying the procedure to the base group or the full base comparison coset proves all assertions.

This gives a modular decomposition consequence. Suppose every prime quotient of a graph, before assigning its children their isomorphism types, satisfies Section 3 with uniform constants. Then full group recovery is unambiguous and comparison on two promised inputs is in promise UP intersect coUP. There is no restriction on the number or multiplicities of the child types or on tree depth. Run the unique base recovery on every prime quotient once. Classify nodes bottom up across both trees by pairwise comparisons of their quotients colored by the child types. Compute each colored comparison from the recovered base tables by Section 3 and this section. For complete and empty nodes compare multisets. The types are then exact by induction since a quotient map respecting child types lifts by arbitrary child comparisons. Store those comparisons and lift generators, adjoining the individual child groups. This gives the whole group by cancellation on the quotient. There are polynomially many node pairs and all choices after the unique recoveries are deterministic. See [the modular argument](../GraphActionsBeyondPrimitivity/Blocks.md) for the tree definition and the distinction between comparison before and after assigning colors.

## 6. A FewP language with no promise

Take any fixed polynomial-time isomorphism-invariant coloring of vertices and ordered pairs of the base. For instance refine pair colors, starting with equality, adjacency and vertex colors, by retaining the color and adjoining the multiset of the two colors through each intermediate vertex. Stop at stability. There are at most $n^2$ rounds, and the diagonal gives vertex classes. Only invariance of each class under automorphisms is needed.

Consider the language requiring the following conditions.

1. There are at most $r$ vertex classes and on $O\times O$ at least $\alpha |O|$ distinct pair colors occur for every vertex class $O$.
2. The full base automorphism group is transitive within each vertex class.
3. In the comparison version the two inputs, possibly with arbitrary extra tuple tables, are isomorphic with all data respected.

Both recognition by the first two conditions and comparison with all three are in FewP. Check condition 1 directly. Require a Section 1 table transitive on each indicated vertex class. Any such subgroup proves condition 2 since the classes are invariant. Hence on every input admitting this table each class is a true vertex orbit and its rank is at least the number of distinct pair colors there. Theorem 1 now bounds the number of tables on every such input. Conversely the true table passes if the first two conditions hold. Apply Section 5 for the last test. The base can also be a deterministically extracted isomorphism-invariant structure on the same vertices, so long as all original data are retained for the last test.

This criterion does not use a bound on the number of colors on the expanded graph. When the known invariant coloring has few pair colors, high permutation rank alone need not be detected by this last argument.
