# Listing every primitive quotient of a transitive action

For a transitive permutation group $H$ on $\Omega$, a **maximal system** is an $H$-invariant partition with at least two classes for which the induced action on the classes is primitive. We include the discrete partition when $H$ itself is primitive. We call a partition **proper** when it is neither discrete nor universal. Write $n=|\Omega|$.

**Theorem 1.** From generators of any transitive permutation group one can list all its maximal systems deterministically in polynomial time.

[Lucchini, Moscatiello and Spiga, Theorem 1.2](https://arxiv.org/pdf/1907.08477#page=1) bound their number by $O(n^{3/2})$. We use this bound for a linear system below. The algorithmic question also appears in [Babai, Problem 17](https://people.cs.uchicago.edu/~laci/17groups/final.pdf#page=9). The proof here uses the classification of finite simple groups. Section 5 applies enumeration to hidden actions in graph comparison.

## 1. A list inside a simple group

**Lemma.** Let $T$ be a nonabelian simple permutation group and $k\ge2$. There is a list of at most $k^{O(1)}$ subgroups of $T$ containing every subgroup
$$
          P=B\cap T,\qquad [T:P]\le k,
$$
where $B$ is maximal in some $T\le A\le\operatorname{Aut}T$ with $T\not\le B$. The list is deterministic and polynomial in $k$ and the input length. Its cardinality bound is independent of the degree of the supplied representation of $T$.

**Proof.** Choose a sufficiently large absolute constant $C$. When $|T|\le k^C$, use all generating four-tuples, including identities for padding. This suffices by [Burness, Liebeck and Shalev, Theorem 2](https://seis.bristol.ac.uk/~tb13602/docs/maxgen28.pdf#page=2).

In the other case suppose a required $P$ exists. Then $T$ has a faithful primitive action of degree at most $k$, by enlarging $P$ to any maximal subgroup of $T$. By [Kantor, Luks and Mark, Theorem 6.2](https://darkwing.uoregon.edu/~kantor/PAPERS/klmFINAL.pdf#page=35), $T$ is alternating or classical. The natural letter count or number of projective points is polynomial in $k$, as that theorem outputs the action explicitly. Hence for a classical group of natural dimension $d$ over a field of size $Q$ also $Q^d=k^{O(1)}$. By increasing $C$ we may assume the letter count or dimension exceeds any required fixed constant. Use the symplectic model for odd orthogonal type in even characteristic.

To obtain the model algorithmically, take a nontrivial orbit in the supplied action, pass to a primitive quotient and use the same theorem, or use the [simple group comparison procedure](../GraphPrimitiveActions/README.md) to identify $T$ with its natural model. In detail, if the supplied representation has degree $s$ and $|T|\le s^8$, one can use the table, generate the possible natural models of order $|T|$ and identify by generating pairs. The models can be found by the simple group listing of [Almost Simple, Section 2](../GraphPrimitiveActions/AlmostSimple.md), with natural actions retained. For $|T|>s^8$ apply the cited recognition theorem directly to the primitive quotient. The coincidences of simple types or dimensions here are excluded by the chosen bound, with the even-characteristic convention just given. Use the fixed polynomial caps on natural sizes, abandoning a case if violated. All constructions of stabilizers in the model can be pulled back using the generator correspondence and straight-line programs.

In alternating type, $A$ acts on the natural letters. The subgroup $B$ cannot be primitive on these letters for large letter count $a$. By [Maróti's order bound](https://doi.org/10.1016/S0021-8693(02)00646-4), a primitive group missing $\operatorname{Alt}(a)$ has order $2^{O(\sqrt a\log a)}$, which would force $|T|\le k^2$. See [Almost Simple, Section 3](../GraphPrimitiveActions/AlmostSimple.md) for the estimate. Maximality now gives a subset stabilizer or an equal-partition stabilizer. For each size or factorization start with one sample, traverse its $T$-orbit up to length $k$ and list all stabilizers for completed orbits. The alternating group is transitive on each such family since the symmetric stabilizer contains an odd permutation.

For classical groups use [Alavi and Burness, Theorems 4 and 7, in particular Propositions 4.7, 4.17, 4.22 and 4.23](https://arxiv.org/pdf/1311.6733). The hypotheses hold since $A=BT$ and $|P|\ge |T|/k>|T|^{1-1/C}$. In sufficiently large dimension the possibilities at this order are the following.

* Stabilizers in $T$ of subspaces or totally singular flags, including the parabolics that need not be maximal in $T$.
* Stabilizers of a decomposition into two complementary spaces of different dimensions in linear type.
* Orthogonal groups inside symplectic groups in even characteristic.

Indeed the additional unbounded-dimensional entry of their Table 3 is exactly the complementary pair in linear type. Outside the displayed cases, the unbounded-dimensional geometric entries have order at most $|T|^{1/2+o(1)}$ by the classical order formulas. To see the estimate, in base $q$ logarithms use $d^2+O(d)$ for linear and unitary and $d^2/2+O(d)$ for symplectic and orthogonal, with $Q=q^2$ for unitary and $Q=q$ otherwise. Extension-field and proper subfield groups have at most half the leading term. Equal summands divide it by the number of summands, with permutation and scalar corrections of size $O(d\log d)$ in the logarithm. A pair of complementary maximal singular spaces has a general linear action on one member and the dual or conjugate dual on the other, again with at most half the leading term. The form subgroups of linear and unitary groups and the unitary subgroups of orthogonal groups also satisfy this estimate. The tensor cases in the lists have at most half the leading term by using the sum of the logarithms for the two factors of dimensions whose product is $d$. The almost simple exceptions in Table 7 have bounded dimension. The estimates are uniform in $q$.

Here are implementation details for the short-index entries. Use the natural structures in those tables, with all choices of sign. For flags, enumerate standard parabolics by subsets of simple roots, and take their conjugates under $T$ up to orbit length $k$. Equivalently use subflags of a standard complete singular flag, allowing both end types in split even orthogonal type. In the split space include also the two maximal extensions of the penultimate singular space together when both are specified. This is the usual classical description of parabolics by flags. There are $2^{O(d)}$ starting structures. In linear type use arbitrary flags and, separately, complementary pairs of each dimension pattern. For single subspaces use representatives of each dimension and form type from a Witt basis. Only totally singular and nondegenerate spaces, and nonsingular lines in orthogonal type, are needed. Witt extension gives transitivity for the full isometry group on each type. To allow splitting into $T$-orbits take orbit representatives also under the full projective isometry group modulo $T$ (projective general linear group in the linear case). This index is polynomial in $Q^d$ by the order formulas, so the cosets are found by traversal from standard generators. Alternatively these are the scalar, determinant and orthogonal corrections to the standard forms. In symplectic type of even characteristic simply list all quadratic refinements of the alternating form by adding arbitrary linear combinations of squared coordinates to one refinement. There are $Q^d$ choices. For each starting object traverse the $T$-orbit, dropping it if its length exceeds $k$, and take the stabilizers of all members otherwise. Standard basis reduction and generator constructions suffice, as in [Almost Simple, Section 4](../GraphPrimitiveActions/AlmostSimple.md).

Thus a polynomial in $k$ bounds the list length also in the classical case. Additional entries cause no problem. $\square$

## 2. Reducing to one minimal normal subgroup

Use left actions. Fix $x\in\Omega$ and set $D=H_x$. The desired systems correspond to maximal proper subgroups $U<H$ containing $D$, by taking translates of $Ux$. This remains valid when $U=D$. To check any candidate, verify partition invariance and primitivity of the resulting action. The latter uses the least invariant equivalence identifying each pair. It is obtained by closing under the generators and taking equivalence closure. Conversely a trial membership test for $U$ need only be run on a transversal of the $n$ cosets $hD$, since $D\le U$. Take the candidate class of $x$ to be the set of $hx$ for the passing representatives and verify its translates. This avoids general subgroup normalizer computations.

Use the usual polynomial algorithms on permutation groups, including [Kantor and Luks, P1–P2, P10–P11 and Section 12](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf) for presentations, composition and chief series. At degree one return the empty list. Otherwise take a minimal nontrivial normal subgroup $N$ of $H$. All systems with $N\le U$ are obtained recursively by passing to the action of $H$ on the $N$-orbits. Indeed these are exactly the systems coarser than or equal to that orbit partition, with the primitivity test unchanged. There is just one recursive call, and transitivity at least halves the degree.

For the other systems,
$$
              H=NU,\qquad P=N\cap U,\qquad [N:P]=[H:U]\le n.
$$
If $P\ne1$ then $U=N_H(P)$. Indeed $U$ normalizes $P$, which cannot be normal in $H$ by minimality of $N$. Thus the membership test above can just check conjugation on generators of $P$. Our aim in that case is to list possible $P$.

If $N$ is elementary abelian, $P=1$ since both $U$ and $N$ normalize it. In this case $|N|\le n$, so skip the case otherwise. List $N$ and take coordinates over its prime field. With $h\cdot v$ denoting conjugation, solve
$$
    z(gh)=z(g)+g\cdot z(h),\qquad z|_N=\mathrm{id},\qquad z|_D=0 .
$$
These are linear equations on generator values. Enforce the relators of a presentation of $H$ by lifting each generator $h$ to $(z(h),h)$ in $N\rtimes H$. Evaluate words for generators of $N,D$ to impose the restrictions. A solution gives a complement $U=\ker z$ containing $D$, since one subtracts $z(h)$ on the left to place $h$ in the kernel. Every such complement gives exactly one solution by $z(vu)=v$. Each complement is maximal, as $U$ acts irreducibly on $N$ by minimal normality and $N$ abelian. Consequently [the maximal system bound](https://arxiv.org/pdf/1907.08477#page=1) guarantees polynomially many solutions. Enumerate by a basis of the homogeneous solution space and apply the transversal test.

From now on $N=T_1\times\cdots\times T_r$ for isomorphic nonabelian simple groups. The factors are permuted transitively by $H$ and hence by $U$, since $N$ acts trivially on their index set. They can be obtained by taking the bottom simple term of a composition series of $N$ and traversing its conjugates in $H$. Indeed a subnormal simple subgroup of a direct product of nonabelian simple groups is a factor by successive normality. Equality tests use generator membership. The factor count is at most $\log_2(n!)$.

## 3. Nontrivial intersection in the nonabelian case

Suppose first that $P\ne1$ has proper projections $P_i$ to the factors. The product $\prod_i P_i$ is normalized by $U$, so adjoining it to $U$ still has proper intersection with $N$. Maximality gives
$$
                       P=\prod_iP_i .
$$
Also $N_{T_i}(P_i)=P_i$, by $N_N(P)=P$. Put $H_i=N_H(T_i)$ and $U_i=U\cap H_i$. Let $A_i,B_i$ be their respective conjugation images on $T_i$. Identify $T_i$ with its inner automorphism group. Since $H_i=NU_i$, we have $A_i=T_iB_i$, and $B_i\cap T_i=P_i$ since $B_i$ normalizes $P_i$.

In fact $B_i$ is maximal in $A_i$. An intermediate group strictly between them would intersect $T_i$ in a subgroup $R_i$ strictly between $P_i$ and $T_i$. The subgroup $R_i$ is normalized by $U_i$. Transport it to all factors by $U$. The transports are well defined as subgroups because two choices differ at the source by $U_i$. Their product is a proper $U$-invariant subgroup of $N$ strictly containing $P$, contradicting maximality as before. This argument only proves the needed property of $B_i$. The transports need not be known.

Put $k=\lfloor n^{1/r}\rfloor$. All indices $[T_i:P_i]$ agree, so each is at most $k$. Skip when $k<2$. Apply Section 1 independently in the factors and try products of list entries. Their count is at most $k^{O(r)}\le n^{O(1)}$. Test each by Section 2.

In the other nontrivial case $P$ projects onto every factor. By Scott's lemma, as recalled in [Lucchini, Moscatiello and Spiga, Section 2.1](https://arxiv.org/pdf/1907.08477#page=2), $P$ is a product of full diagonals on disjoint parts of the factor set. All parts have the same size, at least two, by transitivity and $P<N$. If there are $b$ parts then
$$
                  |T_1|^{r-b}=[N:P]\le n,\qquad |N|\le n^2 .
$$
The partition is invariant under the action of $H$ on factors, which is the same as the action induced by $U$. It admits no strictly finer invariant partition other than the discrete one. Indeed restricting the diagonals to the finer parts and allowing these restrictions to vary independently would give a larger proper $U$-invariant subgroup of $N$. Thus we obtain the partition among the least invariant equivalences identifying a single pair of factors. This includes the possibility of one part.

Try those partitions when $|N|\le n^2$. The tables of all factors are available. From a chosen pivot of each part to every other factor in that part try all isomorphisms, by images of a generating pair and propagation in the tables. Here we use two-generation of finite nonabelian simple groups, also recalled in [Burness, Liebeck and Shalev](https://seis.bristol.ac.uk/~tb13602/docs/maxgen28.pdf#page=2). At most $|T_1|^{2r}$ choices suffice per partition. This lists the needed $P$ and hence $U$.

## 4. Regular nonabelian case

Now $N\cap U=1$, so $|N|\le n$ and the projection $\pi:H\to U$ with kernel $N$ is a homomorphism. We do not know $\pi$. Denote conjugation on $N$ by $c$ and put $\rho=c\circ\pi$. Then
$$
                       h\in U\quad\Longleftrightarrow\quad
                       c(h)=\rho(h)
$$
because $h\pi(h)^{-1}$ belongs to the centerless $N$. The factor permutations of $c(h)$ and $\rho(h)$ agree.

The restriction $\rho_1:H_1\to\operatorname{Aut}(T_1)$ given by the action of $\rho$ on the first factor has image containing $\operatorname{Inn}(T_1)$. In the primitive coset action on $H/U$, $N$ acts faithfully and regularly and its image is minimal normal. If there are two minimal normal subgroups in the faithful image, the other is the full opposite regular group. Products of left and opposite right translations fixing the origin induce all inner automorphisms of $N$. If there is only one minimal normal subgroup, the action is twisted wreath by [Liebeck, Praeger and Saxl, O'Nan–Scott theorem, type III(c)](https://doi.org/10.1017/S144678870003216X). In their description the point stabilizer fixing one factor induces on it a group containing the inner automorphisms. In both cases the point stabilizer is the image of $U$, and $\pi(H_1)=U_1$.

Take a chief series of $H_1$ and try each step $L<K$ as the first at which the image under $\rho_1$ becomes nontrivial, starting at the identity. The image of $K$ must be the inner simple group. Indeed its image is a minimal normal subgroup of the image of $H_1$, and any nontrivial normal subgroup there contains the inner group since its centralizer is trivial. Also $K/L$ maps isomorphically onto this group by minimal normality. Whenever orders match, list the table of $K/L$ by coset traversal and try all isomorphisms $\alpha:K/L\to T_1$ by generating pairs. For the correct choice,
$$
       \rho_1(h)=\alpha\,c_{K/L}(h)\,\alpha^{-1}\quad(h\in H_1),
$$
where $c_{K/L}$ denotes conjugation on the section. This follows by conjugating inner automorphisms. There are polynomially many trials since $|T_1|\le n$.

Take fixed elements $g_i\in H$ sending factor $1$ to $i$, with $g_1=1$. Try the isomorphisms $\theta_i:T_1\to T_i$ induced by $\rho(g_i)$, allowing all choices and using the identity for $i=1$. Again $|T_1|^{2r}\le n^2$ bounds their number. If $h$ takes factor $i$ to $j$, the desired component of $\rho(h)$ is
$$
               \theta_j\,\rho_1(g_j^{-1}hg_i)\,\theta_i^{-1}.
$$
Thus we can test $c(h)=\rho(h)$ on the transversal without guessing an entire complement. As always check the resulting systems directly. All cases and the one recursive call of Section 2 are now accounted for, proving Theorem 1. $\square$

## 5. Hidden primitive quotients of graph groups

Use an isomorphism-invariant polynomial-time eligibility test on a graph $X$ and a partition $\Delta$ of its vertices. We require that for eligible pairs the strengthened restricted comparison of [Roots, Theorem 1](Roots.md) is available, with the set of cells as the root set. Regard the partition as part of the structure, with its cells permutable. In particular the following test works using the preprint inputs of [Ye, Theorem 1](Ye.md).

Mark each cell with its own color, retaining any original colors. Allow at most a fixed number of extra individualizations and require full $t$-closure as defined there. Use a fixed threshold rule $5\le t=2^{O(\sqrt{\log(n+2)})}$. One may simply use all partitions of width at most $t$, where width means the size of the largest cell.

The colors in this test simulate fixing the root set pointwise. To implement the root set, add cell markers in a separate named class and incidence with their members. Individualizing the markers induces the specified cell colors. Every partition-preserving isomorphism extends uniquely to the markers. The test is downward closed under refinement, since starting with a finer coloring can only refine each round of ordinary color refinement and splitting. The same extra individuals can be used.

**Theorem 2.** Given generators of any transitive $H\le G=\operatorname{Aut}X$, compute in deterministic polynomial time the full partition stabilizer in $G$ for every eligible maximal system of $H$. If at least one such system is preserved by $G$, recover $G$ itself. For two inputs satisfying this last hypothesis compute the full comparison coset, including emptiness. The supplied subgroups need not correspond.

**Proof.** List all maximal systems by Theorem 1. For each eligible $\Pi$ the group induced by $H$ on the cells is primitive. Apply Roots to $(X,\Pi)$ to recover $G_{\{\Pi\}}$, the group preserving the partition as a system. The join of the recovered groups lies in $G$ and equals $G$ under the hypothesis. For comparison list all eligible maximal systems again, now using the two full groups. Try every pair of systems having equal cell counts by Roots. A graph isomorphism carries any eligible maximal system of the full group to another. Such systems exist since the preserved one for $H$ stays primitive in the overgroup. One success and the full source group yield the entire coset. $\square$

**Theorem 3.** On each of the following graph promises, without supplied generators or partitions, full group recovery and full comparison have an unambiguous polynomial-time transducer. Consequently GI on pairs in the promise is in $\mathsf{UP}\cap\mathsf{coUP}$. In every case $G$ is transitive.

1. Some eligible maximal system $\Delta$ of $G$ has the property that **every transitive subgroup** of the group induced on its cells is primitive.
2. Eligibility is downward closed. Some proper eligible invariant partition exists, and every minimal proper $G$-invariant partition that is eligible is maximal. Here minimal means admitting no strictly finer proper invariant partition.

**Proof.** Use the unique subgroup encoding of [Primitive Actions, Section 1](../GraphPrimitiveActions/README.md), recording least representatives for successive point stabilizers and checking that regeneration gives the same table. Guess one transitive subgroup $H$ and check its generators on the graph. Compute the list and partition stabilizers of Theorem 2. Require at least one eligible maximal system and require every computed stabilizer to equal $H$.

In case 1 the true $\Delta$ is always a maximal system of $H$, since its induced action is transitive. Thus the check forces $H=G$. In case 2 also impose the condition on minimal eligible partitions on $H$. This takes polynomial time. Every minimal proper partition occurs among the least invariant equivalences identifying one pair, and minimality can be tested within this same list. For a true proper eligible invariant partition $\Delta$, take a minimal proper $H$-invariant refinement $\Pi$ of it, allowing equality. This is eligible, so the check makes it maximal. Since $\Delta$ is proper and $H$-invariant, $\Pi=\Delta$. Again its stabilizer forces $H=G$. In both cases $G$ passes. Comparison on two recovered groups is deterministic by Theorem 2, with one successful subgroup table on each side. $\square$

Case 1 includes any prime number of cells, with no primality condition on their sizes. There are also examples at composite cell counts. Consider actions of the alternating or symmetric group on $b$-subsets of $a$ letters, $a/3\le b<a/2$ with $a$ sufficiently large. Any transitive subgroup on these subsets is primitive on letters. Indeed it is transitive on unordered pairs by the pair-sum argument of [Almost Simple, Section 3](../GraphPrimitiveActions/AlmostSimple.md), so no nontrivial letter partition is invariant. Its order is at least $\binom ab\ge 2^b$, forcing it to contain the alternating group by Maróti's bound. The alternating action on the subsets is primitive. To see this, in a nontrivial invariant equivalence pick distinct equivalent sets $A,B$. An even permutation fixing $A$ setwise can send $B$ to a set differing from $B$ in one letter by a three-cycle on the complement of $A$, which meets $B$ and also has a point outside $B$. Thus some two sets differing in one letter are equivalent. The alternating group is transitive on these pairs, and single-letter replacements connect all sets. This proves the stated property.

For case 2 with a width cutoff, the hypothesis says that there is some proper system of width at most the cutoff and that no such system admits a strictly coarser proper invariant partition. In particular one can have several incomparable systems. For example, a sufficient condition is that a proper eligible system has primitive action both on its cells and within each cell by its setwise stabilizer, and every suborbit on the other cells has length greater than $t(t-1)$, with width cutoff $t$. Any other invariant partition of width at most $t$ crossing between cells would define a nonempty invariant graph on the first system. Join two cells when some part meets both. The valency is at most $t(t-1)$, contradicting the suborbit condition. Refinement inside a cell is excluded by the internal primitivity, except for the discrete partition.

**Theorem 4 (ordinary languages).** Fix any polynomial-time isomorphism-invariant coloring of ordered pairs of vertices, for example a fixed-dimensional refinement with canonical colors. Let $\mathcal D$ consist of graphs with transitive full group having an eligible maximal system whose equivalence relation is a union of color classes. Then $\mathcal D$ and both the isomorphic and the nonisomorphic pairs in $\mathcal D^2$ belong to $\mathsf{UP}$.

**Proof.** On the proposed $H$ list all maximal systems and require one eligible system whose equivalence is constant on each pair color. Test this directly without enumerating subsets of colors. Every such system is preserved by the full group, even off the claimed domain. Its recovered stabilizer must equal $H$. This forces $H=G$ and also certifies the domain condition, since the system has primitive induced action. Conversely the true group passes on the specified domain. Apply deterministic comparison after both unique recoveries. $\square$

Theorem 3 uses promises for establishing the existence of a maximal system shared with the true group. Theorem 4 checks preservation on the proposed system directly. Neither assumes that every maximal system of a transitive subgroup persists in an overgroup.
