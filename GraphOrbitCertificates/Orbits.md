# Hidden alternating actions and tuple orbits

Here $X,Y$ are explicitly listed finite simple graphs with $n$ vertices, $G=\operatorname{Aut}(X)$ and $G'=\operatorname{Aut}(Y)$. Logarithms are binary. In the tuple arguments the graphs may also have arbitrary named colors on vertices and ordered pairs. Ambiguity counts accepting paths of a polynomial-time comparison verifier.

## 1. A large alternating action on small cells

**Theorem 1.** Write $n=mb$ with $m>2b+2$ and $m\ge7$. The following two properties are equivalent.

1. Some subgroup of $G$ permutes the cells of some partition into $m$ cells of size $b$, inducing a group containing $A_m$.
2. For some ordering of the vertices the graph has $m$ identical diagonal blocks $D$ and identical off-diagonal blocks $P$, both symmetric binary matrices of order $b$. The diagonal of $D$ vanishes. The diagonal of $P$ is unrestricted.

There is no transitivity requirement on vertices. The partition can be moved by automorphisms outside the subgroup.

For $b\le(\log(n+2))^a$ with fixed $a$, recognition, comparison and computation of full automorphism groups on this domain take deterministic polynomial time. Neither a partition nor a subgroup is supplied. One can allow all such factorizations simultaneously. All conclusions about time also hold when $b$ is bounded by any polynomial-time computable width bound for which colored graph isomorphism on $O(b)$ vertices takes polynomial time in $n$.

The argument uses rows restricted to **two** outside cells. Restrictions to individual cells alone would allow the row match to change from one comparison to another.

### From the action to the two matrices

Write $H$ for the subgroup in property 1. For any one or two prescribed cells the subgroup of $H$ fixing their vertices pointwise still induces at least the alternating group on all remaining cells. Indeed the setwise stabilizer fixing each prescribed cell induces a group containing $A_{m-i}$ on the rest, with $i$ the number of prescribed cells. The projection of the pointwise stabilizer is normal there, and the quotient is a homomorphic image of a subgroup of $(S_b)^i$. No such image has $A_{m-i}$ as a composition factor. Filter the subgroup by successive coordinate kernels and use $(m-i)!/2>b!$. By simplicity, the projected pointwise stabilizer must contain $A_{m-i}$.

Within a cell $U$, if two vertices have the same adjacency row on one other cell $W$, they agree on **all** cells other than $U$. This follows by transporting $W$ with the pointwise stabilizer of $U$.

Take distinct cells $U,V$ and a third cell $W$. Choose a graph automorphism in $H$ fixing $W$ pointwise and taking $U$ to $V$. Its restriction $\phi:U\to V$ preserves the internal graph. It also has the following property for every vertex $x$ of $U$:
$$
          A(x,z)=A(\phi(x),z)\qquad (z\notin U\cup V),
$$
where $A$ denotes adjacency. Indeed for any further cell $Z$, choose a second automorphism sending $U$ to $V$ and fixing both $W$ and $Z$ pointwise. The two images of $x$ in $V$ agree on $W$ and therefore on $Z$. The second image agrees with $x$ on $Z$. This proves the property.

Order the first cell arbitrarily, and every other cell by one such bijection from the first. Write $x_i$ for the copy in cell $i$ of a letter $x$ in the first cell. For distinct $i,j>1$,
$$
          A(x_i,y_j)=A(x_1,y_j)=A(x_i,y_1).
$$
In particular $A(x_1,y_j)$ is independent of $j>1$ by using a common $i$ distinct from any two proposed indices and from $1$. Thus every ordered off-diagonal block is the same, and symmetry gives $P=P^\mathsf{T}$. The internal graphs coincide by construction. Conversely permuting the cell index identically for all letters realizes $S_m$ in property 2.

### Intrinsic recognition and compression

Form the relation on vertices of having adjacency rows at Hamming distance at most $2b$. In the displayed model this is precisely equality of the $P$-rows of their letters. Equal rows can differ in the graph only on the two cells of the compared vertices. Distinct rows differ on at least $m-2>2b$ entries. Call the resulting classes types. Each type meets each cell in the same positive number of letters. For any two types, including the case of equal types, the off-diagonal entries between them are constant by symmetry of $P$. They form a fraction $1-1/m$ of the ordered pairs between the two types. Thus strict majority recovers the matrix on types, denoted $T$, using all pairs including loops.

On arbitrary input require the relation to be an equivalence with at most $b$ classes and check that these majorities exist. Let $c(v)$ be the type of a vertex. Form the residual symmetric table
$$
                      R(u,v)=A(u,v)\mathbin{\mathrm{xor}}T(c(u),c(v)).
$$
Keep diagonal bits as loop labels. Use the off-diagonal ones as edges and give vertices their named types. Under property 2 this is a disjoint union of $m$ copies of a single typed graph of size $b$.

Reject any component with more than $b$ vertices. Group the components of $R$ by isomorphism respecting types and loop labels. Require each multiplicity to be divisible by $m$. These tests suffice. One can divide the components into $m$ identical lists by taking the same number of copies of each type of component in each list. Each list has $b$ vertices. Transport a common ordering along type-preserving isomorphisms. Reversing the binary sum with $T$ gives property 2.

For comparison, recognize both graphs and **divide** each multiplicity by $m$. Keep the resulting typed residual graph of order $b$ together with the type matrix $T$, now allowing a simultaneous permutation of the type names. This object has at most $2b$ points and a fixed number of binary relations and unary labels, including incidences of vertices with types. Any original isomorphism transports the row equivalence, $T$ and residual component multiplicities, so it gives an isomorphism of these reduced objects. In the other direction repeat a reduced isomorphism on the $m$ lists and restore the type matrix to get a graph isomorphism.

For the full group, compute generators on the reduced object and lift each one by repetition. Every original automorphism induces the same permutation on types as some such lift of a reduced automorphism. The kernel on types is exactly the group of automorphisms of the typed residual graph fixing the type names. It is generated by the individual component automorphism groups and swaps of isomorphic components through fixed identifications, because every component permutation so allowed can be canceled before acting inside individual components. These generators together with the lifts suffice, even if the original partition is not preserved.

The reduced object is an ordinary graph with two vertex roles and loop labels. Use edges within roles for $T,R$ and edges between roles for incidence. Colored comparisons here and on components use [Babai's isomorphism theorem](https://arxiv.org/abs/1512.03547). Search and generators follow by successively specifying point images with shared colors, taking representatives for each possible next image under the stabilizer of all earlier points. For polylogarithmic $b$, even a quasipolynomial bound on polynomially many points in $b$ gives polynomial time in $n$. More generally one may just assume this time bound for colored problems on at most $2b$ vertices, including individualizations. Enumerate possible $m$ deterministically. Isomorphic graphs have the same successful factorizations, so one may use the first successful one on the source.

**Beyond the time threshold.** Suppose $b$ is arbitrary subject to the numerical hypotheses and there are exactly $m$ connected components of the residual graph in the promised model. Each is a full cell. Taking any one component and the type matrix then gives a deterministic polynomial-time comparison reduction to at most $2b$ colored vertices, with no component comparisons needed. Any ambiguity estimate at that scale transfers by deterministic preprocessing.

## 2. A second method for large prime widths

**Theorem 2.** Suppose $G$ is transitive on vertices and preserves a system of $m\ge7$ cells of the same prime width $b$, with action on cells containing $A_m$. For specified parameters $m,b$ with $b\ne m$, the full group is computable by a polynomial-time transducer with one accepting path on this promise. Comparison on two such inputs is in promise UP intersect coUP. When $b=m$, [the semiprime theorem](../GraphActionsBeyondPrimitivity/Blocks.md) already gives the conclusion. The first theorem did not require transitivity or invariance under the full group.

We use two facts from [Blocks, Sections 1–2](../GraphActionsBeyondPrimitivity/Blocks.md). Given generators of a transitive subgroup $J\le G$, one can list all its prime-width systems by closing single pair orbits under equivalence. For any listed system $\Theta$ one can compute the entire kernel $K$ fixing every cell setwise inside $G$, even if $G$ does not preserve the system. These facts use ordinary permutation group algorithms and the classification of groups of prime degree.

Guess just a canonical table of a transitive subgroup $J\le G$, checking the table as in Blocks. Require at least one listed system $\Delta$ of the specified parameters on which $J$ induces at least $A_m$. For **every** listed system $\Theta$ with that induced action require that $J$ contain the full subgroup $G_\Theta$ of $G$ preserving $\Theta$. The true table passes.

### Why a true system is tested

Let $\Theta_*$ be a promised $G$-system. It occurs in the list for $J$. Write $B$ for the kernel of $J$ on $\Delta$. If $B=1$, then $J$ is isomorphic to $A_m$ or $S_m$. Its image on $\Theta_*$ is transitive, so the kernel of this image cannot contain the simple alternating group. The only possible kernel is trivial, by the normal subgroups of these groups. The image therefore contains $A_m$.

Otherwise $B$ is transitive inside every cell of $\Delta$. Its orbits have common size dividing the prime $b$ by transitivity of $J$ and normality. Consider the incidence graph of the two partitions, joining cells that meet. The neighbors of each $\Delta$-cell form one $B$-orbit on the other side. The neighbor sets are thus equal or disjoint. Equality of these sets is a $J$-invariant equivalence on $\Delta$, hence equality or universal by primitivity of $A_m$.

In the first case we have $m$ disjoint nonempty neighbor sets on $m$ cells, forcing identical partitions. In the universal case the incidence graph is complete. All intersections with a given $\Delta$-cell have equal sizes by $B$-transitivity, forcing $m\mid b$, impossible since $b$ is prime and $m\ne b$. This proves the claim. Thus the test for $\Theta_*$ forces $J=G$.

### Testing the full lifts

For a system under test compute $K$ as above. The cell action already contains $A_m$, so it suffices to obtain $K$ and try one fixed transposition of cells. Indeed if any odd permutation lifts then all of $S_m$ acts, and a single odd lift together with $J,K$ generates $G_\Theta$.

If $K\ne1$, the same prime-width argument gives transitivity inside every cell. Choose one Sylow $b$-subgroup of $K$, whose projection on each cell is generated by a $b$-cycle. Use its cycle coordinates separately on each cell. For a prescribed cell permutation any lift can be postcomposed with a member of $K$ to normalize this chosen Sylow subgroup, since $K$ is normal in $G_\Theta$ and Sylow subgroups at the same prime are conjugate in $K$. The adjusted lift is affine in every pair of corresponding cell coordinates, since it conjugates the cyclic translation groups. This is the common Sylow choice of [Affine, Section 5](../GraphActionsBeyondPrimitivity/Affine.md).

The resulting lift test is polynomial. Start with all independent affine maps to the prescribed target cells. For each ordered pair of cells impose the adjacency rectangle, projecting the residual coset onto the maps on this pair. There are at most $b^4$ possibilities, including when the two cells coincide. Traverse the projected group and retain exactly the allowed coset, lifting it via representatives and the pointwise kernel. Each step is exact since any two solutions differ by a permutation preserving the tested table.

If $K=1$, the projection on cells is faithful. For $b=2$ simply use deterministic bounded-color-multiplicity comparison with individual cell colors. Otherwise $b$ is odd. The lifted $A_m$ inside $J$ is transitive. It has index at most two, and if it had two orbits of equal size each orbit would meet all cells equally, forcing $2\mid b$. Every lift of the prescribed action must intertwine this lifted $A_m$ with itself by the conjugation specified on cells, since the projection is faithful. Thus a single vertex image determines the lift by propagation along generators. Try all images and check the maps directly.

After recovering the full groups, compare every pair of listed systems of the required size with alternating or symmetric cell action. Try one bijection of cells of each parity relative to their chosen orders, since all even target cell permutations lift. A genuine comparison carries a true system to one in the target list, and conjugates their full kernels. Use the same lift tests, discarding unequal triviality of kernels, aligning chosen Sylow subgroups by target kernel correction in the nontrivial case and intertwining the lifted alternating groups on the two sides in the faithful odd-width case. This computes the existence of a comparison deterministically after the unique table recoveries, completing the proof.

## 3. A bound from two tuple orbit partitions

For any fixed $k\ge2$ write $r_k(U)$ for the number of orbits of $U$ on ordered $k$-tuples, including repeated entries. The $k$-closure $U^{(k)}$ is the group preserving every such orbit individually. For $U\le G$ this closure lies in $G$ by the colors on ordered pairs. Given generators of $U$ the orbit partition is easy to find. The full closure can be more expensive.

Let $A\le G$ and $B\le G'$ be any deterministically available subgroups, independently chosen. On a positive instance put
$$
   e_X=r_k(A)-r_k(G),\qquad e_Y=r_k(B)-r_k(G').
$$
Consider a proposed comparison $f$, checked directly, with
$$
   J_f=\langle A,f^{-1}Bf\rangle,\qquad C_f=J_f^{(k)} .
$$

**Theorem 3.** If $C_f$ can be computed in polynomial time for these joins, comparison has a polynomial-time verifier with at most
$$
           (1+2\min(e_X,e_Y))^{2(e_X+e_Y)}
$$
accepting paths. In particular total excess $O(\log n/\log\log n)$ gives polynomial ambiguity, polylogarithmic excess gives quasipolynomial ambiguity and zero excess on either side gives unambiguity. No normality, degree, connectivity or transitivity assumption is used.

More generally any deterministic polynomial-time rule depending only on the two inputs and the tuple orbit partition of $J_f$, giving
$J_f\le L_f\le C_f$ gives this bound multiplied by $\max_f[C_f:L_f]$. The maximum is over comparisons on this pair. The verifier using $L_f$ is simply the test that $f$ is the least element of $fL_f$, after the comparison check. The globally least comparison passes. All guesses have unique encodings. Least representatives and all elementary group operations here use [permutation group algorithms](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0).

**Proof.** The counting argument extends [the split orbit estimate for sparse relations](../GraphActionsBeyondPrimitivity/Relations.md). A $G$-orbit of tuples split into $a\ge2$ orbits of $A$ contributes $a-1$ to $e_X$. Thus at most $2e_X$ orbits of $A$ are pieces of split orbits. The same holds on the target.

Record the correspondence between $J_f$-orbits and their images under $f$. For each full $G$-orbit remaining whole, its target image is fixed independently of the comparison. The remaining $J_f$-orbits are unions of exceptional $A$-pieces, and their targets are unions of exceptional $B$-pieces. Label these remaining orbits consecutively in source order, with labels at most $2\min(e_X,e_Y)$. Record for each exceptional piece on both sides its label or zero if in an intact orbit. Knowing the true orbits for this counting argument, the two records recover the entire correspondence. This gives the claimed number of possibilities.

For fixed correspondence, two comparisons differ on the right by a member of $C_f$, and the group $L_f$ used for the minimum is fixed throughout the correspondence. There are at most $[C_f:L_f]$ surviving maps. This proves the result.

**Applications.** For $k\ge4$ and $G$ having no section isomorphic to $A_d$ for fixed $d\ge25$, use [Ponomarenko and Vasil'ev, Theorem 1.1](https://arxiv.org/pdf/2612.38479#page=2). A section is a quotient of a subgroup, so every join satisfies the same hypothesis. For solvable $G$ take $k=3$ by Theorem 2.2 there, and for supersolvable $G$ take $k=2$ by [Ponomarenko and Vasil'ev](https://arxiv.org/abs/1912.10217).

For any of these closure algorithms under a promise, use a polynomial cutoff valid on the promise and check all proposed extra generators directly for preservation of tuple orbits. On failure use just $J_f$. This gives comparison correct on arbitrary pairs, with the sharper path bound on the stated domains.

### Allowing large alternating sections above the cells

For a further application suppose every join $J=J_f$ preserves a specified or deterministically recoverable partition into $m$ cells. Write $P$ for its induced action on the cells. Suppose
$$
                         [S_m:P]\le n^c
$$
for a fixed $c$. We allow large alternating sections in $P$. Assume either all widths are polylogarithmic, or on every cell $U$ the group induced by the setwise stabilizer $J_U$ on $U$ is a 2-group. Then the full conclusion of Theorem 3 holds at $k=2$, or at any larger fixed arity.

Every element of $J^{(k)}$ preserves the cell system because the cell equivalence is a union of pair orbits. Enumerate representatives for cosets of $P$ in $S_m$ by walking with generators and using membership tests. For the identity compute the full kernel of the closure on cells. For each other representative test and find a lift. This suffices since the actual lifts of $P$ are already available in $J$.

For any test of a prescribed cell permutation first handle the small-width option. Start with all bijections between corresponding cells and impose one rectangle of the $k$-tuple orbit colors at a time, on a product of $k$ prescribed cells. As in Section 2 project the current coset onto that product, solve the color comparison in its image, and lift. On a product of polylogarithmic size the [string isomorphism bound](https://arxiv.org/abs/1512.03547) gives polynomial cost. Repeated cells cause no difficulty since the projection uses their actual diagonal action.

In the 2-group case a proposed cell image $U'$ must first be reachable from $U$ under $J$, by the orbit of a point in $U$. Choose a transporter separately for each cell. After undoing these transporters, every valid restriction to $U$ preserves all pair orbits of the induced $J_U$. Indeed agreement on a tuple in $U$ forces the agreeing group element to have the same cell image. Thus each point orbit in $U$ is preserved, as is every invariant partition within that orbit.

A transitive 2-group on a nonsingleton set admits an invariant split into two equal parts. A maximal subgroup containing a point stabilizer has index two, and its cosets supply the split. One can find such a split by successively adjoining pair orbits and closing under equivalence, stopping with a maximal proper equivalence. Recurse with the induced stabilizer on a part, transporting the same refinement to the other part. Every level is invariant under the original action on that orbit. We obtain binary trees whose full automorphism groups are 2-groups, since at each node one may exchange the two subtrees. Therefore after the prescribed transporters, the product of all these tree groups contains every candidate. Tree generators are supplied by interchanging subtrees in fixed coordinates.

Impose the tuple colors under this product on the domain of $n^k$ tuples. The [Luks color comparison recursion](https://doi.org/10.1016/0022-0000%2882%2990009-5) here has at most $n^{2k}$ leaves. This uses the squared domain-size estimate highlighted in the exposition by Josh Liebow-Feeser. To see the bound, process disjoint invariant parts successively in the current residual coset. For a transitive action on $s>1$ points split into two parts as above and try the two cosets of the kernel on these parts. Each branch has two successive calls on $s/2$ points, for at most $4(s/2)^2=s^2$ leaves. On intransitive parts the separate squares sum to at most the square of the total size.

At a merge the successful maps form an empty set or a coset of the source color stabilizer. One successful representative, the branch stabilizers and differences from this representative to the other successful representatives suffice, since any two color matches differ by a source color symmetry. All group operations have polynomial cost. This proves the claimed closure computation. The numerical leaf estimate is the one in Liebow-Feeser's *Luks 82 Bounded Degree Color Iso Core*, the two-group color isomorphism theorem in the December 2026 snapshot, and the argument above supplies the needed proof.

## 4. An estimate from one side only

**Theorem 4.** For $U\le G$ write $e=r_k(U)-r_k(G)$. If $U$ is normal in $G$, then
$$
                         [G:U^{(k)}]\le (2e)! .
$$
More generally, for any $U\le G$,
$$
    [G:N_G(U)\cap U^{(k)}]\le [G:N_G(U)]\,(2e)! .
$$
Indeed $N_G(U)$ acts on the $U$-orbits of $k$-tuples, with kernel $N_G(U)\cap U^{(k)}$. A moved orbit has to be one of the at most $2e$ pieces of split orbits. This proves both inequalities.

If $U$ is given, any polynomial-time computation of its closure therefore gives a one-sided positive comparison verifier with ambiguity at most the right-hand side by taking the least map modulo that closure. No generators on the target are needed. If $G$ is solvable or excludes a fixed alternating section, the factorial can even be replaced by $2^{O(e)}$. In fact the quotient acting on at most $2e$ points still excludes the same section.

Here and below use the primitive order bound for groups excluding a fixed alternating section, $|P|\le t^D$ for primitive degree $t$ with a fixed integer $D$, as in [Ponomarenko and Vasil'ev, equation (2)](https://arxiv.org/pdf/2612.38479#page=3). On $u$ points an arbitrary such group has order at most $2^{D(u-1)}$. For intransitive groups multiply the bounds over point orbits. In the transitive imprimitive case use a partition with primitive action on $t$ cells and multiply $t^D$ by the bounds on the kernel restrictions to the cells. The inequality $\log t\le t-1$ finishes induction, including the primitive case. This proves the exponential estimate. In particular $e=O(\log n)$ suffices for polynomial ambiguity when $U$ is normal and the closure computation applies.

### Normality without a restriction on composition factors

There is a further application of [Yan Kaled's preprint on nonadaptive graph search](https://hexagonmath.org/pdf/2612.12758v1#page=1). The following conclusion relies on the preprint's Proposition 2 on orbit correspondence. Let $k\ge1520$. Given $U$, one can compute in polynomial time a group $L$ with
$$
          N_G(U)\cap U^{(k)} \ \le\ L\ \le\ U^{(k)} .
$$
Consequently the one-sided path estimate of Theorem 4 holds with no restriction on $G$. In particular normal $U$ gives its full $k$-closure and contributes at most $(2e)!$ paths, polynomial for $e=O(\log n/\log\log n)$ and quasipolynomial for polylogarithmic $e$.

To prove the sandwich, give the preprint's deterministic construction identical source and target groups $U$, with the identity correspondence on tuple orbits through arity 1520. For **every** $p\in N_G(U)\cap U^{(k)}$, this is the prescribed input associated to $pU$. Thus a single output solvable coset $E$ meets every such $pU$, since the input is independent of $p$. Impose all $k$-tuple orbit colors on $E$ by solvable group string comparison, as in Section 3 of that preprint. This computes $E\cap U^{(k)}$ as a coset. Generate $L$ by $U$ together with the returned coset, using its representative and right subgroup. Every specified $p$ belongs to $L$ by cancellation of a member of $U$, as claimed.

One can also use this operation for each $J_f$ in Section 3, minimizing modulo this particular $L$ rather than needing the full closure. For any fixed tuple correspondence let $u,v$ count intermediate groups on the two sides, above $A,B$ respectively and below the full groups, having exactly the corresponding orbit partitions. The correspondence then contributes at most $uv$ accepted maps. Indeed for fixed source join $J_f$ and target join $fJ_f f^{-1}$, two comparisons with this same correspondence differ on the right by an element of $N_G(J_f)\cap J_f^{(k)}$. Use deterministic generator tables for $J_f$ so that the same $L$ is obtained for fixed $J_f$. This is especially useful when there are few intermediate groups with identical orbits, even if there are many overgroups in total.

## 5. Amplification by adding tuple positions

For any $U\le G$ and positive $k,s$ one has
$$
 r_{k+s}(U)-r_{k+s}(G)
       \ \ge\ (r_k(U)-r_k(G))\,r_s(U).
$$
Fix a $G$-orbit of $k$-tuples with $a$ pieces under $U$. Every $G$-orbit of extensions with $s$ more entries meets the extensions over the first piece, by moving the initial tuple there. So the $U$-orbits over that piece account for at least the number of extending $G$-orbits. Each remaining piece supplies at least $r_s(U)$ further orbits, by projection to the final entries. Sum over all initial orbits. This argument uses ordered tuples with unrestricted repetitions.

Consequently if $k\ge2$ and the left hand side is strictly less than $r_s(U)$, then $r_k(U)=r_k(G)$ and $U^{(k)}=G$. In particular one can obtain full unambiguous group recovery from a single upper estimate. Suppose that $G$ excludes a fixed alternating section, $k\ge4$ is fixed and an integer $T$ satisfies
$$
                 r_{k+s}(G)\le T < r_{k+s}(G)+r_s(G)
$$
for fixed $s$. Guess a canonical subgroup table $U\le G$, check $r_{k+s}(U)\le T$, compute its closure and require $U=U^{(k)}$. Since $r_s(U)\ge r_s(G)$, the inequality forces equality with $G$. The true table passes since the automorphism group of a binary table is $k$-closed for $k\ge2$. Thus positive comparison is in promise UP with that estimate, which may also be computed by a separate unambiguous transducer on its own promise.

The allowed additive error admits a uniform lower bound. For groups excluding a fixed alternating section take $s_0=D+1$ with $D$ as in Section 4. Then
$$
                          r_{s_0}(G)\ge\log n.
$$
First suppose the action is transitive. Choose a maximal chain of invariant partitions from the whole set to singletons. On the children of a node the induced stabilizer acts primitively, since an intermediate partition could be transported throughout that level. If there are $t$ children, the number of orbits on tuples of children of length $s_0$ is at least $t^{s_0}/t^D=t$. Exclude the one constant-tuple orbit and lift all the other tuples to points below their chosen children. Their least common ancestor is exactly the chosen node, so distinct child orbits give distinct orbits globally. Contributions on different levels are disjoint. The child counts along the path multiply to $n$, and $t-1\ge\log t$ at each level. For arbitrary actions apply the same argument to each point orbit of size $n_i$, keeping its constant tuples as well. The sum of $1+\log n_i$ is at least $\log n$, for instance by comparing with the number of orbits and the largest orbit size.

Finally $r_{as_0}(G)\ge r_{s_0}(G)^a$ for each fixed positive integer $a$ by projection to consecutive groups of positions. Thus for $s=as_0$ an additive error strictly below $(\log n)^a$ suffices, even with unknown orbit sizes and unknown systems of imprimitivity. For a deterministically given $U$ with the analogous excess bound relative to the true group, simply compute $U^{(k)}$ to recover $G$ on the promise. These estimates do not give a uniformly accurate statistic for arbitrary input graphs.

## 6. Quantitative widths from ordinary GI

The compression of Theorem 1 can use an ordinary graph running time directly. Suppose on $N$ vertices the bound is
$$
         2^{O((\log(N+2))^2/(\log\log(N+4))^\gamma)}
$$
for a fixed $\gamma\ge0$. Then the same deterministic conclusions hold for
$$
            b\le 2^{C\sqrt{\log(n+2)}\,(\log\log(n+4))^{\gamma/2}}
$$
for fixed $C$, subject to $m>2b+2$ and $m\ge7$. Effective integer cutoffs differing by a constant in the exponent factor suffice.

Indeed the compressed instances have a fixed number of binary relations and at most polynomially many vertex labels in $b$ after renaming, also when individualizing points. Encode each ordered colored pair by a path with two internal vertices carrying its source and target roles and its color, using a separate vertex type for original points. Diagonal information can be put on the vertex. Encode vertex labels by private pendant paths and three leaves as in [Sparse, Section 1](Sparse.md). The graph size is polynomial in $b+2$. In the exponent, writing $z=\log(b+2)$, one needs $O(1+z^2/(\log(z+2))^\gamma)$. If $z\le(\log(n+2))^{1/4}$ this is $O(\log(n+2))$ directly. Otherwise the denominator absorbs the factor $(\log\log(n+4))^\gamma$ in the squared width bound. Search and group generators use successively pinned decisions on the same scale.

For example the [December 23 preprint of Hajiaghayi and JafariRaviz](https://arxiv.org/abs/2612.39483) gives $\gamma=1/6$ as an external input. The research draft *A Faster Deterministic Algorithm for Graph Isomorphism* by Xuda Ye, Theorem 1, states $\gamma=1/4$. This would give $1/8$ in the width exponent. These wider ranges rely on the respective manuscripts. The polylogarithmic width result in Section 1 is independent of these improvements.
