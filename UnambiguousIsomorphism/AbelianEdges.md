# Rigid graph comparisons from abelian quotients of edge actions

Suppose we are given generators of both full graph automorphism groups. We give a polynomial-time reduction to isomorphism of two rigid graphs under local and global conditions. The local actions may themselves be nonabelian. On edges between different vertex orbits, we require the quotient that acts on the possible **edge tables** to be abelian. The global condition allows long dependencies between tables, including cases where projections onto every fixed number of edges lose information.

The proof combines [tuple orbits](SubdirectLifting.md) with an affine set of simultaneous choices. We recover this set without naming origins on the vertex orbits. Two ingredients are useful.

* A labeled finite abelian torsor with no nontrivial period has intrinsic cyclic coordinates. A comparison can permute the coordinates but acts by the identity on their value sets.
* An affine coset in a product of cyclic groups has a polynomial-size invariant list of points in each primary projection when the radical of its direction has bounded generator number at each prime. The ambient product can have exponential order.

We end with an application to [maximum orbits](MaximumOrbits.md) when the groups are initially unknown.

## 1. Which pair actions are needed

Use finite vertex-colored undirected graphs, optionally with symmetric edge labels, including a nonedge label. Write $H=\operatorname{Aut}(X)$ and let $\Omega_i$ be the orbits on the vertices. The induced transitive group on $\Omega_i$ is $G_i$. Assume each has a base of size at most a fixed $b\ge1$. Thus each $G_i$ has order at most $n^b$ on an $n$-vertex graph. There is no analogous bound on $H$.

For a pair $e=\{i,j\}$ of distinct orbits, take

$$
 P_e=G_i\times G_j,\qquad
 L_e=\{g\in P_e:g\text{ preserves the entire edge table on }\Omega_i\times\Omega_j\}.
$$

The simultaneous projection of $H$ lies in $L_e$, so $L_e$ projects onto both factors. Assume that $L_e$ contains the commutator subgroup of $P_e$. Then $L_e$ is normal and $A_e=P_e/L_e$ is abelian. This condition is automatic for abelian $H$. It can also hold when the simultaneous projection of $H$ on a pair is considerably smaller than $L_e$.

Write $T_e$ for the set of $L_e$-orbits on pairs of points, one from each side, with endpoints indexed by the two vertex orbits. The order used for writing the pair does not distinguish the sides. The induced action of $A_e$ on $T_e$ is regular. Indeed it is transitive, and any element acting trivially preserves the table labels and therefore already belongs to $L_e$ before passage to the quotient. A faithful transitive abelian action is regular. Thus $T_e$ is an affine copy, or torsor, of $A_e$. Its labeling $\ell_e$ inherited from the table has no nonzero period, since a period also lifts to a table symmetry. We have $|A_e|\le n$ by surjectivity of either individual factor onto the quotient.

Choose one point in each vertex orbit and simultaneously record their pair classes in all $T_e$. Write $\mathcal D$ for the set of all such records. It is a nonempty affine coset with direction

$$
 U=\operatorname{im}\left(\prod_i G_i\longrightarrow\prod_e A_e\right)
$$

using the two factor projections on every edge. Indeed any choice of points is obtained from any fixed one by the product of local groups. The kernel of this homomorphism is exactly $H$ in its product representation. Every local element preserves the table within its own orbit, and the pair conditions are exactly what is needed for a global automorphism.

## 2. Local data and the global test

Use one- and two-orbit tuple records as follows. For an ordered nonempty tuple of length at most $2b+1$ supported on one vertex orbit, use its $G_i$-orbit as a node. On two vertex orbits use its **$L_e$-orbit**. This last choice is important. The finer simultaneous projection of $H$ might retain information that an edge table does not require.

Record arity, orbit size, equality pattern, vertex colors, all pair labels and the vertex orbit of each entry. Record projections to nonempty subtuples. These are well-defined because the two projections of $L_e$ are full. For lengths up to $4b+1$ include all simultaneous lists of the recorded subtuple nodes arising from one tuple on at most two vertex orbits, in the fixed order of nonempty increasing subsequences of length at most $2b+1$. These bounded-arity relations can be formed by direct tuple enumeration. Include each distinct record once. The classes $T_e$ are available from the length-two nodes, identifying reversal and linking a class to both orders.

Every actual isomorphism conjugates the full groups, their local projections and the edge-table stabilizers. It therefore preserves these data. Conversely, an isomorphism $\theta$ of the local data has actual realizations on each individual orbit and on each pair. On a single orbit all realizations are one coset of $G_i$, and on a pair one coset of $L_e$. To see this, use a base tuple $t$ of length at most $2b$ for the one- or two-orbit action, taking at least one point in each orbit. Its tuple orbit has maximum possible size, the group order. The corresponding maximum agrees on the two sides by the recorded sizes and the base bound. Choose a representative $t'$ of its target orbit. The recorded orbit of each $(t,x)$ now forces one image point $x'$ over $t'$, since $t'$ is a base. The inverse construction gives bijectivity. For any recorded tuple $s$ in the same one or two orbits, the simultaneous record for $(t,s)$ realizes all images together after aligning the prefix with $t'$. Thus the map realizes the prescribed node correspondence. A permutation fixing all nodes on these orbits belongs to the local group by aligning its image of the base and using the same one-entry argument. This proves the coset claim and conjugation of the corresponding groups.

After identifying the orbit indices by $\theta$, write $\phi_e:T_e\to T'_e$ for the induced maps. They are affine maps. Indeed a realizing pair map conjugates $P_e,L_e$ to their target counterparts. The induced isomorphism $\alpha_e:A_e\to A'_e$ is the same if we use any two separate single-orbit realizations, since these differ from the pair realization by an element of $P_e$, which acts by inner conjugation trivially on its abelian quotient. In particular the separate realizations also conjugate $L_e$ to $L'_e$, by normality. The product of the $\alpha_e$ takes $U$ onto $U'$.

**Lifting criterion.** The correspondence $\theta$ is induced by an actual graph isomorphism if and only if
$$
 (\phi_e)_e(\mathcal D)=\mathcal D'.
$$

Necessity follows by transporting the chosen points. For sufficiency take one record in $\mathcal D$ and points $x_i$ realizing it. Take target points $y_i$ realizing its image. Adjust each single-orbit realization to send $x_i$ to $y_i$, possible by transitivity. On every pair this induces an affine map with linear part $\alpha_e$ agreeing with $\phi_e$ at one class, hence on all classes. The difference from a pair realization acts trivially on the classes and therefore belongs to $L_e$. Thus the adjusted maps realize every prescribed tuple node and preserve the graph. This proves the criterion.

## 3. Cyclic coordinates without choosing origins

Let $T$ be a torsor of a finite abelian group $A$ with a labeling $\ell$ of zero period subgroup. For each surjection $\lambda:A\to\mathbb Z/q$ with $q\ge2$, and each $z\in T$, form the sequence indexed by $i\in\mathbb Z/q$ whose entry at $i$ is the histogram of labels on the points $x$ satisfying $\lambda(x-z)=i$. Use the input order of the labels, or any fixed order of their names. Changing $z$ rotates the sequence.

Keep $\lambda$ precisely when the sequence has no nonidentity rotational symmetry. The lexicographically least rotation determines a unique origin on $T/\ker\lambda$. Write $j_\lambda(z)$ for the value of $\lambda(z-z_0)$ with $z_0$ over that origin. The map is affine with linear part $\lambda$. A label-preserving affine comparison transports active maps by $\lambda\mapsto\lambda\alpha^{-1}$ for its linear part $\alpha$ and leaves the corresponding scalar values unchanged.

These coordinates separate the points of $T$. Identify $T$ temporarily with $A$. For any nontrivial complex character $\chi$ with a nonzero Fourier coefficient of a label indicator, write $\chi(x)=\exp(2\pi i\lambda(x)/q)$ with $\lambda$ surjective. A nonzero period of the histogram sequence would multiply its first Fourier coefficient by a nonidentity $q$-th root of unity while leaving the coefficient unchanged. Thus $\lambda$ is active. An element killed by all active maps lies in the kernel of every character occurring in every label indicator. The characters form a basis by the cyclic decomposition of $A$ and orthogonality of finite geometric sums. Hence this element preserves all indicators and is zero by hypothesis. This proves injectivity without any need to evaluate Fourier coefficients.

There are polynomially many maps to examine for each $T_e$. Indeed for each divisor $q$ of $|A_e|$ there are at most $|A_e|$ homomorphisms into $\mathbb Z/q$. One can list them directly along a chain adding one generator at a time. For each partial map and each possible value of the next generator, propagate along products in the explicit table and check consistency. The same cardinality bound holds for partial groups by cyclic decomposition. Keep the surjections and apply the histogram test. Finally split each cyclic coordinate into its prime-power coordinates by the Chinese remainder theorem.

## 4. A short invariant list for a large affine coset

For one nonempty set of cyclic coordinates let
$$
 B=\prod_j\mathbb Z/p^{a_j},\qquad
 m=\max_j a_j,\qquad
 \langle x,y\rangle=\sum_j p^{m-a_j}x_j y_j\pmod {p^m}.
$$

All cyclic orders are at most $n$ and the coordinate count is polynomial. This perfect pairing is invariant under every permutation respecting cyclic orders. For an affine coset $D=d+W$ in $B$, put $R=W\cap W^\perp$. Fix a constant $r\ge0$ and assume that $R$ has at most $r$ generators. Then $|R|\le n^r$.

**List lemma.** The following subset of $D$ is nonempty, has polynomial size, is deterministically available in polynomial time and commutes with coordinate permutations preserving cyclic orders.
$$
 \Sigma(D)=
 \bigcup_{\substack{s\in B\\|\operatorname{supp}s|\le r}}
       \bigl(D\cap(s+W^\perp)\bigr).
$$

Each nonempty intersection is a coset of $R$, so the size bound follows by enumerating the sparse $s$. To prove nonemptiness, the pairing gives a surjection
$$
 B\longrightarrow\operatorname{Hom}(R,\mathbb Z/p^m).
$$
Indeed the kernel is $R^\perp$, and $|R^\perp|=|B|/|R|$. For the size identity sum $\exp(2\pi i\langle x,y\rangle/p^m)$ over $x\in B,y\in R$ in the two orders. The group on the right has order $|R|$ by cyclic decomposition and has the same generator number as $R$. The images of the coordinate generators span it. Choose at most $r$ of them by taking a basis modulo $p$ and lifting, which generates since a finite abelian $p$-group $F$ with $pF=F$ is zero. Thus some sparse $s$ has the same pairing with $R$ as $d$. It follows that
$$
 d-s\in R^\perp=W+W^\perp,
$$
where the equality follows by taking perpendiculars and using the size identity twice. This proves the required intersection is nonempty. The choices in the existence proof are never recorded. The list uses all sparse supports and removes duplicates.

For the polynomial-time assertions here and below represent a product of small abelian groups by translation on the disjoint union of its factors. The permutation degree is the sum of their orders. Given a homomorphism on generators into another such product, use the joint action on both domains. The pointwise stabilizer on the target projects to the kernel, and a prescribed image can be lifted, or proved impossible, by successive point constraints. These are [standard permutation group operations](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0). In particular $W^\perp$ is a kernel using pairings with generators of $W$. For two subgroups $U_1,U_2$ use the map $(u_1,u_2)\mapsto u_1-u_2$ on $U_1\times U_2$ to compute intersections and solve affine intersection tests. The generator number of $R$ is $\log_p[R:pR]$. A nonempty intersection in the list lemma can be enumerated from one point and generators of $R$. All computations have polynomial permutation degrees, with no ambient product enumerated.

For products of different primary components, split the affine coset into its primary projections. It is their product by coprimality. Store one list for each prime separately. There is no restriction on the number of primes or on the product of the list lengths.

## 5. The joint sufficient condition

Partition the set of all distinct orbit pairs into $E_0,E_1$ by an isomorphism-invariant polynomial rule. Either part may be empty. For example take everything in $E_0$, or everything in $E_1$. Fix constants $k,r\ge0$. Use the following two tests.

**Projection test.** Write $\pi_S$ for projection onto $E_0\cup S$. Require
$$
 U=\bigcap_{S\subseteq E_1,\ |S|\le k} \pi_S^{-1}\pi_S(U).
$$
This test uses subgroup intersections as above since each displayed preimage is $U+\ker\pi_S$. Equivalently the characters trivial on $U$ must be generated by those supported on $E_0$ and at most $k$ other edges. This follows by taking annihilators in a finite abelian group using the same orthogonality argument. The test includes $S=\varnothing$.

**Radical test.** On $E_0$ use all the cyclic coordinates of Section 3. For each $S$ as above, vary the records in $\mathcal D$ while holding their $S$ coordinates fixed. The direction of the remaining $E_0$ records in cyclic coordinates is a subgroup $W_S$ independent of the fixed values, provided they are attainable. Explicitly it is the image of the subgroup of $U$ zero on $S$, by restriction to $E_0$ and the linear parts of the cyclic coordinates. Require on each primary projection of $W_S$ that the radical from Section 4 need at most $r$ generators.

**Theorem.** With the local base bound, abelian edge quotients and the two tests, there is a deterministic polynomial-time construction of a rigid colored graph from $X$ and the generators of its full automorphism group. Two such graphs are isomorphic exactly when their originals are. One can recover an original isomorphism from any comparison of the constructed graphs.

**Proof.** Augment the local data of Section 2 as follows. All records are sets with one node per distinct record. Record which edges belong to each part of the partition. Add the groups $A_e$ with their actions on $T_e$, and the active homomorphisms on $E_0$ with their values on these groups. The actions determine each group element uniquely since they are regular. The homomorphisms are determined by their values and their cyclic orders. Thus these nodes add no independent choices to an isomorphism. Scalar names, including residue labels, are fixed.

For every $S$ and each attainable value $t$ of the $S$ coordinates in $\mathcal D$, add a record of the assignment $t$. Use the unordered set of its class nodes, retaining the edge links. There are polynomially many assignments to test because $|S|\le k$ and $|T_e|\le n$. Starting with any one simultaneous record, attainability and a lift are obtained by the homomorphism tests of Section 4. In cyclic coordinates the compatible $E_0$ values form a coset of $W_S$. Attach to $t$ the lists of Section 4 of this coset, one per prime. Each vector has one node with its prime and with the residue on each relevant coordinate indicated by labeled incidence. In particular no arbitrary ordering of the orbits, assignments or lists appears in the data.

Encode bounded-arity relations by a node for each record and position-colored links to its arguments. Use separately colored links for the unordered incidences and for vector entries. These links can be subdivided by typed vertices. All auxiliary vertices have forced images once their defining data are mapped, so encoding introduces no automorphisms.

An original isomorphism preserves the additional data by equivariance. Conversely suppose the augmented data are isomorphic. The maps $\phi_e$ of Section 2 act on the $E_0$ coordinates solely by permuting active scalar coordinates with identical cyclic orders. They take each direction $W_S$ onto the corresponding target direction, since their linear parts carry $U$ onto $U'$. For any attainable $t$, on each primary projection its nonempty list is carried to the target list. Two cosets of the same direction sharing one point coincide. Thus the full compatible primary cosets match, and hence so do their products. The cyclic coordinates are injective, so the projections of $\mathcal D$ onto $E_0\cup S$ match for every $S$. By the projection test these projections determine the entire affine coset, since intersection of their preimages is a translate of the corresponding intersection for $U$. Section 2 now gives a lift.

To obtain the lift, take any origin record and solve the target homomorphism equations for a product of local group elements giving the required target record. Here the image is abelian but the source factors may be nonabelian. Adjoin the translation action of the image on the disjoint union of the factors $A_e$ to the product action on the disjoint vertex orbits and impose the prescribed images of the identity points on the added factors. This yields actual lifts by permutation stabilizers. The local tuple construction and point adjustments then give the comparison.

For a self-comparison every lift belongs to $H$, so it fixes all local tuple nodes, including the coarser pair nodes based on $L_e$. All auxiliary records have forced images. The constructed graph is therefore rigid. This proves the theorem.

## 6. Examples and range

For $E_0=\varnothing$ the radical test disappears. This recovers a bounded-support criterion for compatibility of local choices. For $E_1=\varnothing$ the projection test is automatic. The radical test then treats global dependencies directly.

Consider a simple graph with distinct named vertex colors for fibers of size two. For each edge of an auxiliary simple graph on the fibers, put a perfect matching between the two fibers, with either choice of matching. Use no other edges. The group consists of independent simultaneous bit flips, one per connected component of the auxiliary graph. Indeed each matching requires equality of the flip bits at its ends. The local groups are regular of order two. Nontrivial $A_e$ occur exactly at the auxiliary edges. They are of order two with one active cyclic coordinate, since the two classes have different edge labels. In these coordinates $\mathcal D$ is a translate of the binary cut space $U$ of the auxiliary graph. Its direction consists of sums of the endpoint bits. Its perpendicular is the space of even-degree edge sets, by testing against the cut of each vertex.

For an auxiliary graph made of disjoint odd cycles with lengths growing, $U^\perp$ is generated by the cycle indicators. A nonzero sum of them has odd weight on at least one cycle and cannot belong to the cut space. Hence the radical is zero, though no fixed support size generates the perpendiculars in this family. Taking both the number of cycles and their lengths unbounded also gives unbounded global base size. All possible twists of the matchings work.

Conversely for disjoint copies of $K_4$ the triangles generate the even-degree edge sets. For example subtract the triangles through one fixed vertex to eliminate all edges missing that vertex. The remaining even-degree subset of a star is empty. The cuts of two-element subsets have even degree at every point, and on each component two of them are independent. Thus the projection test with $E_0=\varnothing$ and $k=3$ works while the radical rank for all edges together is unbounded. The two rules can be combined by putting cycle edges in $E_0$ and complete four-point component edges in $E_1$, leaving trivial edge factors in either part. These examples distinguish the hypotheses. They do not assert difficulty of comparing these particular graphs.

## 7. Unambiguous use without supplied groups

Fix the parameters and rules. For a proposed subgroup $H\le\operatorname{Aut}(X)$ form the [maximum-orbit comparisons](MaximumOrbits.md). At each step fix the earlier pins and choose $x$ in a largest remaining orbit of the current subgroup, using the input order to break ties. Compare the two rooted versions obtained by additionally marking $x$ or a point $y$ on another orbit of the same size. Supply their respective point stabilizers in the current subgroup. Require the local assumptions and the two tests on each side of every comparison. These checks use only the orbit and table data of the supplied groups. For a proper supplied subgroup the kernel in Section 1 can be larger than that subgroup, but the criteria and construction remain polynomial and do not require testing fullness.

If rigidity is in UP, then the total predicate that the true group meets these checks belongs to UP. Its conjunction with isomorphism to a target also belongs to UP. Guess a canonical stabilizer-chain code for $H$, recompute it from its entries and test its generators. For each required comparison construct the two auxiliary graphs and verify their nonisomorphism using the rigid-graph promise. This promise verifier follows from the rigidity hypothesis by joining two rooted copies as explained in the maximum-orbit proof. With the true group all tests are on rigid, nonisomorphic pairs and contribute unique words.

For a false candidate, let $H_i<G_i$ be the last strict inclusion of the stabilizers fixing the preceding pins, writing $G_i$ here for the true stabilizer. After $x$ is pinned the groups agree. Hence there is a $y\in G_i x$ outside $H_i x$, and
$$
 |(H_i)_y|\le |(G_i)_y|=|(G_i)_x|=|(H_i)_x|.
$$
Maximality forces equality. Thus both supplied groups in this comparison are full, so if the checks pass this pair of auxiliary graphs is rigid and isomorphic. No certificate for the candidate survives. For the target comparison guess one isomorphism and require the least element of its coset modulo the certified source group.

Unconditionally one can instead require a fixed polynomial-time graph invariant to distinguish the auxiliary graphs of each rooted pair, using this stronger condition in the source predicate. The decisive pair rules out any false candidate exactly as above. The structural conditions and the extra distinction test have not been established for arbitrary graphs.
