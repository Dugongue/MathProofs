# Canonical algebras with thin arrows over every finite field

Let $A$ be an associative unital split basic algebra over a coordinatized finite field $F$ of order $q$ and characteristic $\ell$. Write $J$ for its radical. The vertices are the simple factors of $A/J$ and the arrows are given by the dimensions of $e_i(J/J^2)e_j$ using the coordinate idempotents. Call the arrows thin when all these dimensions are at most one, including loops.

**Theorem 1.** For thin arrows and underlying simple undirected graph of maximum degree three, a canonical multiplication table, a witnessing isomorphism and generators of the full automorphism group can be obtained deterministically in time polynomial in $q$ and the written length $N$ of the multiplication table. There is no restriction on radical length or higher product ranks.

The graph hypothesis may be replaced componentwise by the existence of a directed root reaching every vertex with at most two outgoing neighbors per vertex other than itself. More generally the conclusion holds with a factor $(1+\dim A)^{O(k)}$ when a tuple of at most $k$ vertices suffices for the closure test in Section 4. Intrinsic vertex colors are allowed.

The [binary arrow theorem](../BinaryArrowCanonization/README.md) uses both uniqueness of a nonzero arrow vector and unipotence of the residual vertex permutations. Over larger fields there is an independent scalar on every occupied arrow. Their semidirect product with the vertex movements can even be nonnilpotent. We handle the resulting linear actions by separating scalar weights and using the nilpotent permutation action on them. We also avoid enumeration of a potentially exponential splitting field.

## 1. The group theorem

Consider a matrix group $G$ given faithfully by generators over $F$, with a normal series
$$
 P\ \trianglelefteq\ R\ \trianglelefteq\ G,
 \qquad P\trianglelefteq G,
$$
where $P$ is an $\ell$-group, $R/P$ is abelian and $G/R$ is nilpotent. Supply generators of $R$ and a permutation action of $G$ with kernel $R$. The group $P$ need not be supplied. Let $m\ge1$ be a supplied multiple of the prime-to-$\ell$ part of every element order, chosen coprime to $\ell$.

**Theorem 2.** For a fixed ordered generating list with these auxiliary data, affine vector canonization and linear subspace canonization on explicit auxiliary representations take deterministic time polynomial in $q,m$ and the written input length. One obtains transporters and full stabilizers. The same bound applies to simultaneous ordered constraints and to minimum realization of multilinear recursive systems under $G$ as the external group, with compressed operation trees as in [reachable image realizations](../ReachableImageRealizations/README.md).

The bound depends on the integer $m$ itself, not just its bit length. In Theorem 1 we can take $m$ at most $(q-1)\dim A$.

## 2. Working in the splitting field at polynomial cost

Find a field $E$ containing all $m$th roots of unity by factoring $X^m-1$ over $F$. The following direct procedure suffices. In $F[X]/(X^m-1)$ compute the subspace $z^q=z$ by linear equations. The polynomial is square-free and this subspace is a product of copies of $F$, one for each irreducible factor. Splitting by greatest common divisors with $z-a$ for basis members $z$ and $a\in F$ therefore separates every factor. Choose a factor where the class of $X$ has order $m$, tested by its first $m$ powers. Such a factor exists by cyclicity of the roots in a finite splitting field. Take its quotient field as $E$. Its degree $b$ over $F$ is at most $m$ and the $m$ powers give the entire root list. Write $Q=q^b$.

Use the isotypic flag construction of [optimal factor images, Theorem 1](../OptimalFactorImages/README.md) over $E$. It uses determinant coefficients on a succession of ideals to find the radical of the generated algebra, then separates the isotypic summands on its semisimple layers. The only enumeration of field elements there was for simultaneous eigenvalue splitting of central operators $z$ satisfying $z^Q=z$. It can be replaced as follows.

For a basis $\alpha_1,\ldots,\alpha_b$ of $E/F$ use instead all operators
$$
 T_i(z)=\sum_{j=0}^{b-1}(\alpha_i z)^{q^j}.
$$
On each eigenvalue $\lambda\in E$ these have eigenvalues in $F$ and their tuples separate the original eigenvalues. Indeed the trace polynomial $\sum_{j=0}^{b-1}X^{q^j}$ is nonzero of degree less than $Q$. For nonzero $\lambda-\lambda'$ multiplication by it is onto, so the trace pairing detects this difference on some basis element. The original $z$ is diagonalizable since $X^Q-X$ has simple roots. This proves equality of the simultaneous splittings. All powers use repeated squaring, and inverse Frobenius operations in the determinant procedure also have polynomial cost in $b$ and $\log q$. No step enumerates $E$.

Scalar extension preserves the original group action on $F$-data. Final vectors and subspaces descend since they were obtained by group movements, and the original subspace is recovered by intersection with $F$-coordinates.

## 3. Balanced block decompositions and the group algorithms

We give the changes to [nilpotent linear canonization](../NilpotentLinearCanonization/README.md) in detail. On an isotypic factor of a linear representation, the normal $\ell$-subgroup $P$ acts trivially by the fixed-vector argument on simples. Thus the image of $R$ is abelian. Its $\ell$-elements form a characteristic subgroup of this image and are likewise trivial there by normality. The image is diagonalizable over $E$ with eigenvalues among the $m$th roots.

Split the factor into weight spaces for $R$ by the generator list and root list. These spaces are permuted transitively by $G$. On a simple module the sum over each orbit is invariant, and all copies have the same weights. The permutation action factors through $G/R$ and is nilpotent. If the weight is unique, $R$ acts by scalars, so the whole image is nilpotent as a central extension of a nilpotent group. It has order prime to $\ell$ since otherwise its normal Sylow $\ell$-subgroup acts trivially on the simple copies. In this case use the following scalar or balanced alternative from the cited argument. A central element is scalar by diagonalizability and simplicity. If there is a nonscalar generator, replace it by a nonscalar commutator with a generator while possible. Nilpotence bounds the number of steps by the logarithm of the group order. The final nonscalar matrix has all conjugates scalar multiples of itself. Its eigenspaces form a single orbit under the nontrivial character of these scalar multiples, by simplicity. The character kernel has index $a$ equal to the number of eigenspaces and preserves all $a$ equal-dimensional blocks. All eigenvalues are again on the root list.

Suppose instead there are several weights. We need a subgroup preserving an ordered decomposition into $a$ equal blocks with **index exactly $a$**. The full kernel on the weight set could have much larger index. Use the following elementary observation.

**Lemma 3.** Every nontrivial transitive nilpotent permutation group on $t$ points admits an invariant partition into $a\ge2$ blocks with cyclic regular action of prime order $a$ on them. One can find the partition in polynomial time.

*Proof.* Find a nonidentity central element by starting with a nonidentity generator and taking nonidentity commutators with generators until all such commutators vanish. Take a power of prime order $p$, which can be found from the permutation cycles. A nonidentity central permutation is fixed-point-free by transitivity. The orbits of this order-$p$ element give equal invariant blocks. If there is more than one block, apply the construction recursively to the induced transitive nilpotent action and pull its partition back. Otherwise the central element is a full $p$-cycle and the group is contained in its cyclic centralizer. Use singleton blocks. $\square$

Apply the lemma to the weights. Sum their spaces within blocks and use the preimage of the kernel on these blocks. Equal dimensions follow by transitivity. Cosets are given by the cyclic quotient. Thus the same balanced splitting is available in both nonscalar cases.

### Membership before recursive stabilizations

First produce a monomial basis of each isotypic factor of the faithful representation. For several weights pick one weight space and its stabilizer by an orbit search, retaining Schreier generators. This stabilizer acts on the weight space as a sum of isomorphic simples. Indeed in a single simple copy, a proper nonzero invariant subspace of the weight space would transport to a proper nonzero invariant direct sum over all weights. The other copies give identical restrictions. Since the stabilizer contains $R$ acting by scalars there, its image is nilpotent and of order prime to $\ell$ by the same argument as before.

For this nilpotent image, or from the outset when the weight is unique, use the scalar-commutator eigenspace splitting above until scalar spaces are reached. The stabilizer of a single eigenspace acts isotypically on it by the same transport argument. Carry a basis found recursively on one space to its translates by chosen representatives. The result is monomial since any movement between translates reduces to a stabilizer movement in the representative basis. At each recursion the index is the ratio of dimensions and Schreier generation multiplies list length by at most twice that ratio. The cumulative increase is at most the square of the initial dimension.

Although the basis may use $E$, the orbit of each coordinate vector under this monomial image has size at most $m$ times the factor dimension. Indeed all movements taking its line to a given line differ on the source by a line stabilizer whose scalars have order dividing $m$. Use generator search on the union of these vector orbits for all coordinate vectors. This yields a polynomial permutation domain faithful on the simultaneous factor image. The kernel on the original faithful matrices is unitriangular.

Consequently Section 2 of [nilpotent linear canonization](../NilpotentLinearCanonization/README.md) supplies membership, generator reduction and normal closure with lifts, using the permutation domain and unitriangular kernel. In particular for any subsequent subgroup $S$ one can generate $S\cap R$ by the kernel of its given permutation action on $G/R$ in the following sense. Use the supplied permutation representation with kernel $R$, restricted to $S$. Permutation stabilizer-chain relations with lifts normally generate the kernel, and normal closure inside $S$ uses the just established full membership test. There is no need to list the cosets of $R$ in $G$. All new calls use $S\cap R$ and the same permutation domain. The required normal series passes to $S$ by intersection.

### Canonization

With membership available, use the vector and subspace recursions of Sections 3–5 of the same reference. We recall the rules to specify their costs here.

1. On a proper isotypic flag process the successive quotient coordinates in order starting at the top quotient. For a vector, earlier normalized coordinates induce translations on the next layer, giving another affine problem. For a subspace, knowing the earlier projection $U$, normalize its kernel $L$ on the new layer $B$ and then the graph map $U\to B/L$ by affine vector canonization. In fixed coordinates a block movement $(x,y)\mapsto(a x,b y+c x)$ acts on the graph by $f\mapsto(\bar b f+\bar c)a^{-1}$. This accounts for all subspaces with the prescribed previous projection and kernel.
2. For a scalar isotypic action the subspace is fixed. For affine vectors enumerate the linear image of order at most $m$ with lifts, and reduce modulo the translations from its kernel by prime-field elimination. This finds the least reduced value and all winning cosets. The zero-translation subgroup is obtained by normal closure of generator discrepancies with translation basis lifts and the commutators and characteristic powers of those lifts. The quotient has order at most that of the translation space and maps onto it, proving exactness.
3. For a nonscalar isotypic action use the index-$a$ subgroup above. In each coset move by the representative, then normalize under the subgroup preserving the $a$ equal blocks, using the quotient-coordinate rules on this ordered decomposition. Choose the least result among the branches. The orbit is a union of the subgroup orbits tested, so this is canonical. For the full target stabilizer adjoin to the winning subgroup stabilizer the differences of all winning transporters with one chosen winner. As in the cited algorithm rerun the branch operation once on its target to fix the stabilizer generating list independently of the source. Use the same convention at scalar leaves. Proper flag passes inherit the deterministic target lists and need no rerun.

A vector call in dimension $n$ thus has recursive children either in proper dimensions summing to $n$ or at most $2a^2$ calls in dimension $n/a$. The fourth-power bound on the number of calls follows by induction. Subspace calls obey the same bound for their subspace descendants and use only additional polynomially many affine vector procedures in dimensions at most $n^2$. All generator reductions work in the original faithful group. The costs in Section 2, the root list, the permutation domains and the scalar enumeration are polynomial in $q,m$ and written size. This proves the group operations of Theorem 2.

The recursive system application now uses the same substitution as in Section 5 of the cited nilpotent algorithm. Normalize the support spaces of each restricted transition bottom up along its tree. Normalize its dual row space jointly with the previously reached target, and take the dual of that row space as the enlarged reachable model. The actions on all normalized spaces are forced by the residual group. These are precisely subspace operations in explicit polynomial dimensions. After reachability stabilizes, observations use vector operations. The minimum realization and full stabilizer follow from [the reachable image construction](../ReachableImageRealizations/README.md). This finishes Theorem 2. $\square$

## 4. From arrow quivers to algebras

Use the following purely combinatorial part of [binary arrow canonization, Section 1](../BinaryArrowCanonization/README.md). Start in each weak component with an ordered tuple of distinct marked vertices. While possible, adjoin all classes of at most two remaining vertices having identical colors, loop bits and directed incidences to and from the set already present. A tuple passes if all vertices enter. A passing marked quiver has a polynomial-time canonical labeling with its full tuple-preserving permutation group $B$, a $2$-group. This lemma concerns binary adjacency data alone and is independent of the algebra field. Briefly, during each round canonize the colored multisets of incidence vectors under the existing permutation $2$-group, retain their stabilizer, and allow independent swaps inside each new pair. Normalize the directed edges among the new vertices under this extension. The incidence multiset operation is the binary tensor encoding proved in the cited lemma. The group retains only $2$-group extensions and subgroups.

For degree at most three the two endpoints of an edge suffice in a nonsingleton component. Even if one adjoins only small classes adjacent to the present set, each present vertex has a neighbor already present and at most two outside. Thus an outside neighbor lies in a class of size at most two. The unrestricted rule can only refine the remaining classes as it adds more vertices. For a directed root with at most two outgoing neighbors per vertex, the same argument uses the outgoing incidences. A singleton can be marked directly.

Recover $J$ and lift the quotient idempotents as in [the split basic corner argument](../RadicalCornerCanonization/README.md). This takes polynomial time in $qN$. For example the quotient characters are obtained by successive intersections of eigenspaces on the dual regular module, and idempotents can be lifted by taking a large enough $\ell$-power to kill their nilpotent error, continuing in complementary corners. Two systems above the same quotient coordinates are conjugate by a unit congruent to one modulo $J$, by the intertwiner $\sum_i e_i'e_i$. Thus one may first compare systems of vertex idempotents up to the allowed permutations.

For a component with $v$ vertices align the marked quiver and choose a basis in each occupied arrow line. Run the marked labeling algorithm deterministically on the canonical marked quiver and transport its group back to these fixed coordinates, so the generating list for $B$ is independent of the initial labeling witness. The full group on the vertices and arrows to be used initially is
$$
 G=(F^\times)^{\{\text{occupied arrows}\}}\rtimes B.
$$
The same permutation acts on vertices and on the arrow labels. This group has the normal series of Theorem 2 with trivial $P$, scalar subgroup $R$ and quotient $B$ on the vertices. Every permutation in $B$ has order dividing $2^{\lfloor\log_2 v\rfloor}$ by its cycles. Therefore one may take
$$
 m=(q-1)\,\big(2^{\lfloor\log_2 v\rfloor}\big)_{\ell'},
$$
where the subscript removes all factors of $\ell$. Indeed raising a movement to its vertex order leaves scalars of order dividing $q-1$. Thus $m\le(q-1)v$ even though the number of independent scalar choices may be exponential.

Use the radical layer construction of [commutator image flags, Section 2](../CommutatorImageFlags/README.md). Starting with $X_1=J/J^2$, normalize successively the kernels of the surjections
$$
 X_{a-1}\otimes_F X_1\longrightarrow X_a=J^a/J^{a+1}
$$
under the residual group. Choose the normalized quotient as the model of $X_a$. Its action is forced and the group remains faithful on vertices and arrows. All these steps use Theorem 2 with the same bound on $m$. The vertex endpoints on the quotients are inherited from the outer endpoints, since the product kernels respect the vertex decompositions.

Choose endpoint sections of all layers, use the lifted idempotents in degree zero and adjoin to the diagonal group all unitriangular corrections adding higher powers within each endpoint pair, fixing the idempotents. The corrections form a normal $\ell$-group generated by elementary shears over a prime-field basis. The preimage of the residual scalar subgroup is now $R$ in Theorem 2, with $P$ the correction group. Generate this preimage by the shears and diagonal lifts of the kernel of the residual vertex action, available by Section 3. The vertex permutation representation still has kernel $R$ and the same $m$ suffices.

Normalize the full multiplication tensor as a vector under this enlarged group. Every comparison preserving the marked vertex system induces one of the initial movements and respects each successive kernel, so its actions on the layers are exactly the prescribed ones. Its discrepancy is one of the allowed corrections. Conversely any movement taking one multiplication tensor to the other is an algebra isomorphism respecting the marked system. This proves completeness, including the generated stabilizer.

Finally minimize the marked quiver and algebra pair over all passing tuples of length at most $k$ in the component. All isomorphisms to the selected model pull back the selected tuple to a passing tuple. Thus the winning cosets yield all system-preserving automorphisms by translating by one winner. Adjoin inner actions of $1+x$ for lifts of prime-field bases of $J^a/J^{a+1}$ over all positive powers, which generate $1+J$ by successive cancellation. The intertwining argument gives all automorphisms. No corner between different weak components survives, since each radical quotient is spanned by products on paths. Hence one sorts the component tables and includes swaps of equal components. Tuple choices are made separately per component. This proves Theorem 1. $\square$
