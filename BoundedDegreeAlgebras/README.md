# Canonical algebras of arbitrary bounded quiver degree

We prove two polynomial-time results for finite-dimensional associative unital split basic algebras. The field is coordinatized and isomorphisms are linear over it. Let $J$ denote the Jacobson radical. Use the directed quiver with multiplicities
$$
 b_{ij}=\dim_F e_i(J/J^2)e_j,
$$
where the $e_i$ are coordinate idempotents of $A/J$. Degree refers to the underlying simple undirected graph, ignoring loops. The table length is $N$.

**Theorem 1.**

1. Over each fixed finite field, bounded degree and bounded $b_{ij}$ suffice for deterministic polynomial-time canonization of the multiplication table, with a witnessing isomorphism and generators of the full automorphism group.
2. For thin arrows, meaning $b_{ij}\le1$, every fixed degree bound gives deterministic time polynomial in $N$ and the field size $q$, uniformly over the field.

The bounds may depend in their exponents on the fixed parameters. They impose no restriction on radical length or the dimensions of the higher products. The degree condition also admits a directed and an incidence-based version in Section 7.

The [solvable linear action argument](../SolvableLinearActions/README.md) handles degree five for thin arrows by adjoining indistinguishable classes of size at most four. The next symmetric group is nonsolvable. We allow classes of arbitrary fixed size and handle simultaneous movements of multidimensional arrow spaces. The key is a linear action theorem for groups with bounded nonabelian composition factors.

## 1. Group theorem

For $k\ge1$ write $\mathcal C_k$ for the finite groups in which every nonabelian simple composition factor has order at most $k$. This class is closed under subgroups, quotients and extensions. For subgroups intersect with a composition series and refine. Subgroups of a cyclic prime factor are cyclic or trivial, and a subgroup of a factor of order at most $k$ again has order at most $k$.

Let $F$ have characteristic $\ell$. Use the following input convention from [solvable linear actions](../SolvableLinearActions/README.md). A group $G$ is given by ordered generators, either as a faithful permutation group, or by faithful matrices over $F$ with an invariant flag and a simultaneous permutation representation whose kernel acts trivially on all successive factors. Provide a positive integer $m$, coprime to $\ell$, divisible by the prime-to-$\ell$ part of each element order. Auxiliary actions are explicit on the generators. All group data are common to the comparison.

**Theorem 2.** If $G\in\mathcal C_k$, affine vector canonization and linear subspace canonization take deterministic time
$$
 (q m N)^{O_k(1)}
$$
with transporters and full stabilizers. The same bound holds for ordered lists and for canonical minimum realization of multilinear recursive tensor systems under the given external action, with arbitrary arities, compressed tree layouts and unrestricted state dimensions. Here $N$ denotes the total written input length for the group problem.

We prove the necessary group estimates below. The bounded-factor permutation-group method originates in [Luks, Isomorphism of graphs of bounded valence can be tested in polynomial time](https://www.sciencedirect.com/science/article/pii/0022000082900095). Our use of primitive groups is through an order bound and an explicit extraction of normal subgroups of auxiliary **linear** images.

## 2. Preliminary facts about products of simple groups

A minimal nontrivial normal subgroup of a finite group is elementary abelian or a direct product of isomorphic nonabelian simple groups. To recall the proof, it is characteristically simple. In the abelian case use primary components and elements killed by a prime. Otherwise choose a minimal nontrivial normal subgroup inside the characteristically simple group and take its automorphic images. Distinct such minimal normal subgroups commute and generate the whole group by characteristic simplicity. They cannot be abelian, hence have trivial centers, so their product is direct. Each is now simple since its own normal subgroups are normal in the direct product.

In a direct product of nonabelian simple groups each normal subgroup is a product of factors. Commuting with a single factor detects any nontrivial projection and forces that whole factor into the normal subgroup.

**Lemma 3.** For a nonabelian simple group $T$, a subgroup $U\le T^r$ containing no coordinate factor has index at least $2^r$.

*Proof.* Separate the $s$ coordinates on which $U$ projects onto $T$ from the others. On these $s$ coordinates the projection $D$ is a product of diagonal copies of $T$ on disjoint parts, allowing automorphisms in the identifications. This follows by adding one coordinate at a time. The kernel over the old projection is either the entire last factor or trivial by normality in $T$. In the latter case a surjection from the old product to $T$ comes from one factor since the images of the factors commute and are normal.

Let $H$ be the projection on the remaining coordinates. It has no composition factor isomorphic to $T$, by successively projecting onto the proper coordinate images of size less than $|T|$. The subgroup $\{x\in D:(x,1)\in U\}$ is normal in $D$, and the corresponding quotient of $D$ is an image of $H$ by lifting elements through $U$. The quotient must be trivial. Thus $U$ contains $D\times1$ and none of the diagonal parts is a singleton. It follows that
$$
 |U|\le |T|^{s/2}(|T|/2)^{r-s},
$$
which proves the claim. $\square$

We also use a dimension bound. Suppose a group $L$ is a product of pairwise commuting perfect groups $L_i$, each a central extension of a nonabelian simple group and with its center acting by scalars. Suppose the restriction of a faithful representation to $L$ is isotypic, a sum of copies of one simple module. If there are $r$ nontrivial such factors, the dimension is at least $2^r$. In fact this holds even without assuming the scalar condition.

Indeed on a simple copy the algebra generated by $L$ is a simple algebra by faithfulness on that copy and Artin–Wedderburn. After scalar extension to an algebraic closure take a simple constituent. The original simple algebra acts faithfully there, since its annihilator is a proper two-sided ideal. Thus every $L_i$ is still nontrivial. Over an algebraically closed field a simple module for a direct product is a tensor product of simple modules for the factors, also in modular characteristic. For a proof take one simple submodule for the first factor. Its translates by the others span the whole space and give a sum of isomorphic simple modules. The multiplicity space is a simple module for the remaining factors by the evaluation isomorphism and Schur's lemma. Induct and pull back along the direct product surjection onto $L$. Each nontrivial perfect factor requires dimension at least two.

## 3. Group order bounds

**Lemma 4.** With constants depending only on $k$, the following bounds hold for groups in $\mathcal C_k$.

- A permutation group of degree $t\ge1$ has order at most $C^{t-1}$.
- A completely reducible subgroup of $\mathrm{GL}_d(\mathbb F_p)$ has order at most $p^{a d}$ for every prime $p$.
- A primitive permutation group of degree $t\ge2$ has order at most $t^b$.

*Proof.* For the first assertion consider a primitive group with a minimal nontrivial normal subgroup $M$. It is transitive by primitivity. If abelian it is regular, of order $t=p^f$, and the point stabilizer acts faithfully and irreducibly by conjugation on this vector space. Indeed the centralizer of a transitive group is semiregular, and an invariant subspace would give a block system by cosets. The order is at most $t^{1+\log_2 t}$. Otherwise $M=T^r$ with $|T|\le k$, and its point stabilizer contains no full factor by faithfulness and normality of that factor in $M$. Lemma 3 gives $r\le\log_2 t$. The centralizer of $M$ has order at most $t$. Conjugation embeds the quotient by this centralizer into $\operatorname{Aut}(M)$, of order at most $(k!)^r r!$ since the simple factors are permuted. These estimates are at most $C^{t-1}$ with $C$ depending only on $k$. For intransitive groups multiply the estimates on the orbits. For an imprimitive transitive group on $v$ blocks of size $u$, induction gives at most $C^{v-1}$ on the blocks times $C^{v(u-1)}$ on the kernel. This proves the first bound.

For the second assertion first consider an irreducible linearly primitive $D\le\mathrm{GL}_d(\mathbb F_p)$, so there is no nontrivial permuted direct sum decomposition. Choose a maximal abelian normal subgroup $A$. Its $p$-part is trivial by the normal fixed-vector argument. Its isotypic decomposition must be homogeneous by primitivity. Thus $A$ generates a field $K$ of order $p^f$ with $f\mid d$, by semisimplicity and commutativity. The group $D$ normalizes $K$, hence $D_0=C_D(A)$ has index at most $f$. Within $D_0$ all abelian subgroups normal in $D$ are contained in $A$, since their products with $A$ are abelian normal. The $K$-scalars of $D_0$ are exactly $A$.

Starting with $B=A$ and $L=1$ construct commuting normal subgroups of $D$ within $D_0$ as follows. Require $[B,B]\le A$, $Z(B)=A$, and $L$ a product of commuting perfect central extensions of nonabelian simple groups, with their centers contained in $A$. If $C_{D_0}(BL)$ is larger than $A$, take a minimal nontrivial normal subgroup of $D/A$ inside $C_{D_0}(BL)/A$, and let $U$ be its preimage in $D$.

If $U/A$ is abelian adjoin $U$ to $B$. Its center is $A$ by the maximality property just proved. Since $B,U$ commute the center of the new product is still $A$. Otherwise $U/A$ is a direct product of nonabelian simple groups. Take the preimages $U_i$ of the simple factors in $U$. They commute modulo $A$ and $A$ is central in $D_0$. Each $U_i'$ maps onto the simple factor, giving $U_i=U_i'A$ and $U_i'=U_i''$. Distinct $U_i'$ commute since their mutual commutators are central and the factors are perfect. Each has center contained in $A$. Adjoin $U'$ to $L$, which preserves normality in $D$ and the required commuting structure.

At each step $BL/A$ grows strictly since the center of $BL$ is $A$. Thus the process ends with $C_{D_0}(BL)=A$. Representatives in $B$ modulo $A$ have distinct conjugation weights on $\operatorname{End}_K(K^{d/f})$, as commutators are scalars and $Z(B)=A$. These representatives are therefore linearly independent and give $|B/A|\le(d/f)^2$. Restriction of the original module to $L$ is semisimple by translating a simple submodule under $D$ and using irreducibility. Its isotypic pieces are permuted, so primitivity gives a single type. The dimension bound of Section 2 gives at most $\log_2 d$ perfect factors. Thus
$$
 |W|=|BL/A|\le d^2 k^{\log_2 d}.
$$
The action of $D_0$ on $W$ has order at most $|W|^{\log_2|W|}$ by the generating set size. Its kernel acts on $BL$ via $x\mapsto x\lambda(xA)$ for homomorphisms $\lambda:W\to A$, since $D_0$ centralizes $A$. There are at most $|W|$ such maps by abelianization and cyclicity of $A$. The remaining centralizer is $A$. Thus
$$
 |D|\le f p^f |W|^{1+\log_2|W|}\le p^{O_k(d)}
$$
using $(\log(2d))^2=O(d)$.

For general irreducible $D$, choose a permuted direct sum with smallest possible summand dimension. The summand stabilizers are irreducible and primitive on their summands by transporting any invariant proper subspace or finer decomposition. Use the first bound on the permutation of summands and multiply the primitive bounds on the kernel, giving $p^{O_k(d)}$. Products over irreducible summands give the same for completely reducible groups.

Finally return to primitive permutations. In the abelian minimal normal case the point stabilizer now has order at most $p^{a f}=t^a$. In the nonabelian case replace $r!$ in the earlier estimate by $C^{r-1}$, using the first bound on the induced permutation of the factors. This proves the polynomial bound. $\square$


## 4. Extracting normal subgroups effectively

The following details explain how we avoid computing arbitrary subgroup intersections or assuming access to membership in auxiliary matrix images.

**Source operations.** In the faithful group use permutation membership with lifts. In the flag convention its permutation kernel is unitriangular, and the stabilizer-chain relations with lifts normally generate that kernel. Indeed the transversal relations reduce words to normal forms numbering at most the order of the permutation image. Compute this normal closure by entry pivots in increasing superdiagonals and prime-field coordinates inside the unitriangular group, as in [small-image linear actions, Lemma 1](../LocalAlgebrasWithoutIndex/README.md). This supplies full membership, generator reduction and normal closures. In particular one may take the kernel of any auxiliary permutation action of polynomial degree by taking the normal closure of the lifted permutation relations in the faithful group. Every subsequent subgroup inherits the same operations.

**Permutation composition series.** For a permutation group in $\mathcal C_k$ a composition series with generator lifts takes polynomial time for fixed $k$. In an intransitive problem recurse on the action on one orbit and on its kernel acting faithfully on the complement. In a transitive imprimitive problem recurse on the block action and on the kernel, the latter treated successively on the individual blocks. A block system can be found by testing pairs of distinct points. Close each identification to an invariant equivalence relation by joining equivalent translates. A nontrivial block gives a pair for which the closure is proper. For a primitive action enumerate the polynomially bounded group by Lemma 4 and find a composition series directly. In an explicit group a proper nontrivial normal subgroup, if one exists, can be found by testing normal closures of nonidentity elements, and one recurses on the subgroup and quotient. In all cases use preimages of the quotient series followed by the kernel series. Keep generator lists reduced by the faithful operations. The permutation recursion has polynomial size, since splitting $t=uv$ in the imprimitive case gives one problem on $v$ blocks and at most $v$ problems of size $u$, with $v^2+vu^2<t^2$ for $u,v\ge2$.

Work over a field $E$ splitting $X^m-1$ of degree at most $m$ over $F$, constructed in time polynomial in $q,m$. Use the explicit construction and trace splittings of [thin arrow algebras, Section 2](../ThinArrowAlgebras/README.md). Briefly, factor $X^m-1$ via the $q$-Frobenius fixed algebra and take a factor with a root of order $m$. For eigenvalue splitting in $E$ test the traces of eigenvalues after multiplying by each field basis vector. The trace pairing separates values and uses only $q$ candidates for each test. This implements the radical and isotypic flags of [optimal factor images, Theorem 1](../OptimalFactorImages/README.md) without enumeration of $E$.

Consider an isotypic flag factor of dimension $n>0$ for a linear representation of the current source subgroup, and let $D$ be its matrix image over $E$. It is a sum of copies of a simple module. Every normal $\ell$-subgroup acts trivially since its fixed vectors on a simple module are nonzero by orbit counting and invariant by normality. In particular the action factors through the source permutation image, also on further restrictions with the same kernel. Abelian normal subgroups of $D$ have order prime to $\ell$, hence split into weights over $E$. In particular the center of $D$ is scalar. Let $Z$ denote this center.

**Lemma 5.** In time $(q m N)^{O_k(1)}$ one can obtain one of the following.

1. A direct sum of at least two nonzero subspaces of equal dimension, transitively permuted by $D$.
2. A bound $|D|\le m n^{O_k(1)}$, enabling generator enumeration of the full image.

*Proof.* A nonscalar abelian normal subgroup immediately gives the first outcome by its simultaneous weight spaces. The spaces are transitively permuted because each orbit sum is invariant and the simple copies are isomorphic.

Maintain commuting normal subgroups $B,L$ of $D$ starting at the identity. The commutators and center of $B$ are scalar. The group $L$ is a product of commuting perfect central extensions of nonabelian simple groups of orders at most $k$ modulo their scalar centers. Whenever $L$ changes, split into isotypic components for $L$. This is a semisimple restriction by translating a simple submodule of one simple copy under $D$ and using normality. Several components give the first outcome by transitivity. Otherwise Section 2 bounds the number of perfect factors by $\log_2 n$. By the weight argument of Lemma 4, $|B/Z(B)|\le n^2$. Hence the groups already maintained satisfy
$$
 |BL|\le m n^2 k^{\log_2 n}
$$
and can be enumerated.

Obtain the preimage of $C=C_D(BL)$ by the kernel of conjugation on the explicit list $BL$. If $C$ is nonscalar we describe how to enlarge the maintained groups or give the first outcome. Take a lifted composition series of the **source permutation image** of this preimage subgroup. Its successive terms map onto a subnormal chain in $C$ since the permutation kernel acts trivially here. Take the last term with nonscalar image. Its image in $D/Z$ is a nontrivial simple group $S$, since the next term dies there. It is subnormal in $D/Z$ since $C$ is normal in $D$.

**Cyclic case.** If $S$ has prime order $p$, the normal closure of $S$ in $D/Z$ is a $p$-group. In fact a subnormal $p$-subgroup is contained in the largest normal $p$-subgroup by induction along the chain, since the latter subgroup is characteristic in each normal overgroup where it is taken. Take the normal closure in the original source of the lifted generators of this term. Its image $Y$ lies in $C$ and is solvable, being a central extension of a $p$-group. Take its last nonscalar derived term $T$. These terms are computed on the lifts by normal closure of generator commutators and testing scalarity of the resulting images. There are at most $1+\log_2|D|$ steps, a polynomial bound from the matrix dimensions and field degree.

The group $T$ is normal in $D$ with scalar commutators. Find its center by the map sending an element to the tuple of commutators with generators. This is a homomorphism with kernel $Z(T)$. Its image has size at most $n^2$ by independent conjugation weights on the endomorphism space. Enumerate that tuple image and use Schreier generators for the kernel. A nonscalar center gives the first outcome. Otherwise adjoin $T$ to $B$. Since $T$ commutes with $BL$, the new center of the product $BT$ is still scalar. Its image modulo scalars strictly enlarges that of $B$, as any element of $T$ which is scalar times a member of $B$ must centralize $B$.

**Nonabelian case.** Distinct conjugates of the subnormal nonabelian simple $S$ commute. Here is a proof of the group fact used. A perfect subnormal subgroup $H$ disjoint from a normal subgroup $U$ centralizes $U$. Induct down a subnormal chain through a proper normal overgroup $M$ of $H$, with the normal case immediate. Then $[H,U]\le M\cap U$ and $H$ centralizes $M\cap U$ by induction. For fixed $u\in U$ both $H$ and $uHu^{-1}$ centralize $M\cap U$ since the intersection is normal. Thus the discrepancies $u h u^{-1}h^{-1}$ for $h\in H$ lie in the center of $M\cap U$. They define a homomorphism from $H$ to this abelian group, since they centralize $H$. It is trivial by perfection. Now for two subnormal simple groups, take a proper normal overgroup of the second if it is not normal. If the first lies inside, use induction in that overgroup. Otherwise it is disjoint by simplicity, and the assertion just proved applies. When the second is normal the same argument applies directly, using that a nontrivial subnormal subgroup of a simple group is the whole group.

Lift $S$ by taking the matrix image $T$ of the selected series term. It has size at most $m k$ since its projective image is $S$. Its derived group $T'$ is perfect because $T=T' Z(T)$, and has scalar center. Two conjugates of $T'$ with identical projective image coincide by taking derived groups after adjoining the scalars. Distinct ones commute since their commutators are scalar and the groups are perfect. Enumerate these conjugate subgroups by generator search on their lists of matrices. There are at most $n^2$ distinct conjugates even before the isotypic test. Indeed choose one noncentral matrix in each. In any linear dependence, taking the additive commutator with a suitable member of one group detects just its own coefficient.

Adjoin all the conjugates to $L$. They centralize $BL$ and have independent simple projective factors, since each simple factor has trivial center and commutes with the others. Use their generators directly for the isotypic test before listing the enlarged product. If the test does not already yield the first outcome, the polynomial order bound on $BL$ is restored.

Both cases strictly enlarge the projective image of $BL$ when continuing, so the number of rounds is polynomial. We eventually have $C$ scalar if no decomposition has been returned.

**Final order test.** Write $W=B/Z(B)$. Commutators induce a nondegenerate alternating pairing into the scalar roots. A nonzero $D$-invariant subgroup on which the pairing is trivial lifts to a nonscalar abelian normal subgroup and gives the first outcome. On a primary component $W_p$ of exponent $p^j$ with $j\ge2$, take $p^{\lceil j/2\rceil}W_p$ for such a subgroup. We may therefore assume all components elementary abelian, each with its own nondegenerate alternating form since distinct components pair trivially.

Compute the radical $I$ of the algebra generated on $V=W_p$ by the conjugation action using [the determinant coefficient procedure](../OptimalFactorImages/README.md). The group $W$ is explicitly listed and $p\le n^2$ on each nonzero component. If $IV\ne0$, take the last nonzero $U=I^j V$ with $j\ge1$. The space $U$ cannot be nondegenerate. Otherwise $V=U\oplus U^\perp$ invariantly, while $I^j U=0$ and $I^j U^\perp\subseteq U^\perp$, contradicting $I^j V=U$. Hence $U\cap U^\perp$ gives the required nonzero invariant isotropic subgroup. If none is found, all the component actions are completely reducible by the radical test. By Lemma 4 the image on $W$ has order at most $|W|^a$. The kernel acts on $B$ by homomorphisms $W\to Z(B)$ as in Lemma 4. Thus the image on $B$ has order at most $|W|^{a+1}$.

On $L$ the conjugation action is determined by the action modulo its scalar center. An automorphism coming from conjugation and acting trivially there gives a homomorphism from the perfect group $L$ to scalars, necessarily trivial. The induced action on the $r\le\log_2 n$ simple factors has order at most $C_k^r$ by the first estimate of Lemma 4, using $C_k$ for its constant. With those permutations fixed, there are at most $(k!)^r$ choices inside the factors. Thus the image on $L$ has order $n^{O_k(1)}$. The joint kernel on $B,L$ is $C$, of order at most $m$. This proves the second outcome and Lemma 5. $\square$

## 5. Canonization under the group

For completeness we describe the reduction of Theorem 2 to this dichotomy. The recursion is the one in [solvable linear actions, Sections 4–5](../SolvableLinearActions/README.md). All choices are deterministic with fixed input generators. At each call ensure that the list of generators returned for the target stabilizer depends only on the fixed call data and normalized target. This permits subsequent calls under a common group presentation even when transporting movements differ.

On a proper isotypic flag process quotients starting at the top. For vectors, after a suffix is normalized under an affine action, its stabilizer acts affinely on the next coordinates. For a subspace let $U$ be its normalized previous projection and $B$ the new kernel layer. Normalize its intersection $L$ with $B$ in the new projection, then the graph map $f:U\to B/L$. Its transformation under $(x,y)\mapsto(a x,b y+c x)$ is $f\mapsto(\bar b f+\bar c)a^{-1}$, an affine vector operation. Always move the pending data and pass to the entire target stabilizer.

When there is just one isotypic factor, use Lemma 5. In the small image case enumerate the linear image with lifts. For a subspace use the least translate and recover all winners via the linear kernel. For affine vectors also account for translations of the linear kernel, obtained as the prime-field span of displacements of Schreier generators. Reduce by this translation subspace after each representative, recording lifts. The zero-translation kernel inside the linear kernel is normally generated there by discrepancies between generators and products of translation basis lifts, together with their commutators and $\ell$th powers. The resulting quotient has order at most that of the translation space and maps onto it. This gives all winning cosets. Repeat the terminal operation on its target once to fix the returned generator choices.

In the decomposition outcome of Lemma 5 pass to a primitive action on blocks of the transitive set of summands by repeatedly taking invariant partitions until the action is primitive. Sum the spaces inside each of the resulting $r\ge2$ blocks. These have equal dimension. The subgroup fixing all blocks has index at most $r^b$ by Lemma 4. Branch over its cosets, moving by a representative first and then applying the quotient rules to the $r$ ordered summands under this subgroup. Take the least of the normalized results. The set of subgroup orbits tested depends only on the whole orbit. Given winning transporters $u_i$, adjoin their differences $u_i u_1^{-1}$ to the block-fixing target stabilizer. This generates the whole stabilizer since every winning movement belongs to one of those cosets. Rerun this branch pass once on the chosen target to fix the output list, with no further rerun at that level. Proper flag passes inherit the fixed-list convention and need no repeat.

For vector calls the recursive dimensions either form a proper split summing to $n$ or comprise at most $2r^{b+1}$ calls of dimension $n/r$. The number of calls is bounded by $n^h$ for an integer $h\ge b+3$ by the sum of $h$th powers, treating dimension zero directly. Subspace calls have the same bound on their subspace descendants, with additional polynomially many vector procedures of polynomial dimension. Reduce generator lists by faithful membership. All movements of original $F$-data over the splitting field descend since they arise from the original matrices. This proves the linear assertions.

For the recursive case use [canonical recursive tensors through reachable images, Sections 2–4](../ReachableImageRealizations/README.md). After context and reachability reduction, enlarge the reached state models by successive operations. The new target is presented by the sum map from the old target plus the argument tensor product. Normalize its dual image by first normalizing the contraction support subspaces along the argument tree and then the whole image in the sum of the old target dual and the root support. These are subspace calls in explicit polynomial dimensions by the local tree network bounds. Their stabilizers have forced actions on the new models. After a full pass without growth, normalize observations as vectors. This is a polynomial number of calls with the faithful source retained. The cited construction gives exactness for all finite trees and simultaneous minimum state and prescribed-layout bond dimensions. This proves Theorem 2. $\square$

## 6. Marked quivers

Work in one weak component on $v$ vertices. Mark an ordered tuple of distinct vertices. With $S$ the present set, initially the tuple, record the vertex color, loop multiplicity and the two directed incidence vectors with multiplicities to and from $S$ for each remaining vertex. Adjoin every class of identical records having size at most $d$, simultaneously. Repeat until stable. Call the tuple passing if all vertices enter. Here $d\ge2$ is any fixed integer and any initial colors are intrinsic or part of the comparison.

**Lemma 6.** A quiver with a passing tuple has deterministic polynomial-time canonical labeling and generators of its entire tuple-preserving group for fixed $d$ and bounded multiplicities. The group belongs to $\mathcal C_{d!}$ with all prime divisors at most $d$.

*Proof.* Induct on the rounds retaining the normalized induced quiver with its tuple and insertion rounds, together with its full group. Initially the group is trivial. For each new round normalize the multiset of the entering records under the old group. Here is an explicit reduction to Theorem 2, extending the binary encoding of [binary arrow canonization, Lemma 2](../BinaryArrowCanonization/README.md).

Separate fixed labels for colors, loops and class sizes. Encode the incidence multiplicities by fixed binary bits in $j$ positions, with the induced coordinate permutation. For each label use the tensor over $\mathbb F_2$
$$
 \sum_{z}(1,z)^{\otimes j}
$$
over the distinct encoded records with that label. For $j=0$ use the presence bit. The encoding is injective since it contains sums of all square-free monomials by padding with ones, and point indicators expand in these monomials. Each tensor is a sum of polynomially many pure tensors and has a polynomial-size tree network by direct sums along the bonds. Apply Theorem 2 with one-dimensional target, identity observation and one operation on external dual arguments per tensor. Its witness normalizes the original multiset by injectivity. The stabilizer is exact.

Order the resulting classes by their records and number the members temporarily. Lift the residual generators by matching equal positions inside the corresponding classes, and include all permutations within each new class. This gives the entire group compatible with the previous data and new incidences. The kernel is a product of symmetric groups of degrees at most $d$, so the required prime and composition factor bounds persist. Normalize the remaining adjacency data among new vertices as an explicit vector of binary coordinates under this extension and retain the full stabilizer. This removes all temporary numbering choices. The insertion rounds are intrinsic to the tuple, so the final group is complete.

All calls here have explicit faithful permutation actions on at most $v$ vertices. Any permutation with prime divisors at most $d$ has order dividing
$$
 D_v=\prod_{p\le d,\ p\ {\rm prime}} p^{\lfloor\log_p v\rfloor}\le v^{d}
$$
by its cycles. Take the odd part of this integer for $m$ over $\mathbb F_2$. Thus the costs are polynomial for fixed $d$. $\square$

## 7. Lifting the marked result

Suppose a tuple of length at most $s$ passes for each weak component for fixed $d$. All the conclusions of Theorem 1 hold with the additional factor $(1+\dim A)^{O(s)}$. For underlying degree at most $\Delta$ use $d=\max(2,\Delta-1)$ and the endpoints of one edge per nonsingleton component. Even if only classes adjacent to the present set are inserted, each present vertex already has a present neighbor and hence at most $d$ outside neighbors. Each such neighbor belongs to a class of size at most $d$. Connectedness gives success. Adding extra vertices earlier only refines the remaining records. A singleton can be marked directly. For a directed root reaching every vertex and outdegree at most $d$ apart from loops, mark just the root and use the outgoing incidences in this argument. Incoming degree is unrestricted.

Recover the quotient characters, $J$ and a complete lifted vertex system as in [thin arrow algebras, Section 4](../ThinArrowAlgebras/README.md). This takes polynomial time in $qN$. Two systems above the same quotient vertices are conjugate by $\sum_i e_i'e_i$, a unit congruent to one modulo $J$. Thus isomorphisms may first be adjusted to respect the systems.

Use the marked canonical quiver and its group $B$ from Lemma 6. Choose a deterministic generating list on that canonical model. In the aligned arrow coordinates the ambient group is
$$
 G=\left(\prod_{i,j: \ b_{ij}>0}\mathrm{GL}_{b_{ij}}(F)\right)\rtimes B
$$
on vertices and arrows. Use its faithful permutation representation on the disjoint union of the vertices and all nonzero vectors in individual arrow spaces. Let $w$ bound the arrow multiplicities, and put
$$
 M_0=\prod_{j=1}^w |\mathrm{GL}_j(F)|,\qquad
 m=(D_v M_0)_{\ell'},
$$
where the subscript removes factors of $\ell$. Raising an element to the order of its vertex permutation leaves only the block maps, so this $m$ suffices. For fixed $q,w,d$ all nonabelian composition factors have bounded order by the extension property. For thin arrows the block groups are abelian, so the composition factor bound depends only on $d$ even with variable $q$, and $M_0=q-1$. In both regimes Theorem 2 is polynomial in the claimed parameters.

Start with $X_1=J/J^2$ and normalize the kernels of the successive surjections
$$
 X_{a-1}\otimes_F X_1\longrightarrow X_a=J^a/J^{a+1}
$$
under the residual group, using Theorem 2. Take the normalized quotient as the model of $X_a$. Its action is forced by the previous layers. Its endpoints are inherited from the outer endpoints since multiplication respects the idempotents. Keep the faithful permutation action on the vertices and arrow vectors.

Use endpoint sections and the fixed idempotents to split the total algebra linearly. Adjoin all unitriangular corrections adding later positive layers inside each endpoint pair and fixing the idempotents. Their group is a normal $\ell$-group generated by elementary shears over a prime-field basis. Thus both the bound on nonabelian composition factors and the chosen $m$ persist. The total matrices are faithful and the kernel of the permutation action is trivial on each layer quotient by the forced actions. This is the second input convention of Theorem 2.

Normalize the entire multiplication tensor as a vector. Every marked system-preserving comparison has the allowed vertex and arrow movements, respects all the kernels and therefore has precisely the prescribed higher layer actions. The residual discrepancy is an allowed unitriangular movement. Conversely any transporter of the full multiplication gives the required algebra isomorphism. Hence the canonical table and stabilizer are exact.

Minimize the marked quiver and normalized table over passing tuples of length at most $s$ separately in each component. The successful cosets exhaust the isomorphisms to the selected model respecting the idempotent systems, since its marks pull back to a passing tuple. Translate by one winner to obtain generators. Include inner conjugations by $1+x$ for lifts of prime-field bases of successive positive powers modulo the next, which generate $1+J$ by successive cancellation. The intertwiner above proves completeness. No crossing corner between weak components survives because each radical quotient is spanned by paths. Thus sort the component tables and include swaps of equal components. The tuple searches are separate and introduce only the asserted factor. This proves Theorem 1. $\square$
