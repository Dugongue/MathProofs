# Canonical linear actions of solvable groups and quivers of degree five

We give a deterministic polynomial-time canonization algorithm for a class of solvable matrix actions. The group on any auxiliary space may have superpolynomial image order even on an absolutely irreducible module. The key dichotomy is to find an abelian normal subgroup giving a useful decomposition, or prove a polynomial order bound on the image. This uses only explicit small normal subgroups and linear algebra on their commutator pairings. We include the group order estimates and do not assume an oracle for primitive linear groups.

## 1. Results

Work over a coordinatized finite field $F$ of order $q$ and characteristic $\ell$.

**Theorem 1.** Let $A$ be a split basic associative unital algebra given by structure constants. Suppose all arrow multiplicities $\dim e_i(J/J^2)e_j$ are at most one, where $J$ is the radical and $e_i$ are the coordinate idempotents in $A/J$. If the underlying simple undirected arrow graph has maximum degree **five**, a canonical multiplication table with witnesses and generators of the full automorphism group takes deterministic time polynomial in $q$ and the input length $N$.

The same holds if each weak component has a directed root reaching every vertex with at most four outgoing neighbors other than itself per vertex. More generally a bounded ordered tuple passing the four-at-a-time closure condition in Section 6 suffices. The radical length and dimensions of higher products are unrestricted.

Here is the group input convention. A solvable group $G$ is given by an ordered generator list. We allow either a faithful permutation representation or the following data.

- A faithful matrix representation over $F$ with an explicit invariant flag.
- A permutation representation supplied on the same generators whose kernel acts trivially on every successive quotient of that flag.

Include a positive integer $m$ coprime to $\ell$ divisible by the prime-to-$\ell$ part of every element order. All representations used as auxiliary actions are explicit on the given generators. The algorithm is relative to these common group data.

**Theorem 2.** For this input, canonical vectors under affine actions, canonical subspaces under linear actions and simultaneous ordered lists of these constraints are obtainable with witnesses and full stabilizers in deterministic time
$$
 (q m N)^{O(1)}.
$$
The same bound applies to canonical minimum realizations of multilinear recursive systems under this external group, with explicit binary tree networks for operations of arbitrary arity. The polynomial exponent is absolute. In particular $m$ is charged by its value and must be controlled in applications.

We build on the balanced branching method of [nilpotent linear canonization](../NilpotentLinearCanonization/README.md) and the splitting field procedures of [thin arrow algebras](../ThinArrowAlgebras/README.md). We replace the special normal series used there by solvability and the stated input convention.

## 2. Order estimates

We recall the role of the solvable primitive permutation group bound in the method of [Luks](https://www.sciencedirect.com/science/article/pii/0022000082900095). We give elementary bounds sufficient here, without optimizing constants.

**Lemma 3.** There exist absolute constants $a,b$ with the following properties for primes $p$.

1. A completely reducible solvable subgroup of $\mathrm{GL}_d(\mathbb F_p)$ has order at most $p^{a d}$.
2. A solvable primitive permutation group of degree $t\ge2$ has order at most $t^b$.

*Proof.* First establish a coarse bound $C^{t-1}$ on the order of every solvable permutation group of degree $t\ge1$, for some absolute constant $C$. A primitive solvable group has a minimal nontrivial normal subgroup which is elementary abelian, by solvability and characteristic subgroups. This subgroup is transitive because its orbits are blocks, and regular because it is abelian and the action is faithful. Identifying the points with this additive group gives $t=p^r$ and an embedding of the point stabilizer in $\mathrm{GL}_r(\mathbb F_p)$ via conjugation. Its action is irreducible, since any proper nonzero invariant subspace gives a block system by cosets. The crude order bound $t^{1+\log_2 t}$ is at most $C^{t-1}$ for an absolute $C$. For an intransitive action multiply the bounds on orbits. For a transitive imprimitive action on $s$ blocks of size $u$, multiply the bound $C^{s-1}$ on the induced action by at most $C^{s(u-1)}$ on the kernel. Induction proves the coarse estimate.

Now consider an irreducible solvable group $D\le\mathrm{GL}_d(\mathbb F_p)$ which is linearly primitive, meaning there is no direct sum of more than one nonzero proper subspace permuted by $D$. Choose a maximal abelian normal subgroup $A$. Its $p$-part is trivial, since a normal $p$-subgroup fixes a nonzero vector in characteristic $p$ and then fixes the full irreducible module. The isotypic decomposition for $A$ consists of a single component by primitivity. Hence the algebra generated by $A$ is a field $K$ of size $p^f$ with $f\mid d$, by semisimplicity and commutativity. The group $D$ normalizes $K$, so $D_0=C_D(A)$ has index at most $f$ by the finite field automorphism group. It acts $K$-linearly on a space of dimension $u=d/f$. Within $D_0$ the $K$-scalar elements are exactly $A$, by maximality. More generally every abelian subgroup of $D_0$ normal in $D$ is contained in $A$, by taking its product with $A$.

Construct a normal subgroup $B$ of $D$ inside $D_0$, with $A\le B$, $[B,B]\le A$ and $Z(B)=A$, starting with $B=A$. If $C_{D_0}(B)$ is larger than $A$, take the last term $T$ of its derived series not contained in $A$. It is normal in $D$ and $[T,T]\le A$. Its center is abelian normal in $D$ and contained in $D_0$, hence lies in $A$. Adjoin $T$ to $B$. They commute, so the new subgroup has the same properties. For the center assertion, an element $bt$ centralizing both subgroups must have $b\in Z(B)$ and $t\in Z(T)$. The enlargement is strict since $B\cap C_{D_0}(B)=A$. Eventually $C_{D_0}(B)=A$.

Put $W=B/A$. Its order is at most $u^2$. Indeed representatives of distinct cosets in $B$ are simultaneous eigenvectors with distinct eigenvalue tuples for conjugation by $B$ on $\operatorname{End}_K(K^u)$. The eigenvalues are in $A$ and equality of tuples means the representatives differ by a central element. Distinct common weights give linearly independent vectors. Conjugation on $W$ has image order at most $|W|^{\log_2|W|}$ because $W$ has a generating set of size at most $\log_2|W|$. An element of $D_0$ in the kernel acts on $B$ by $x\mapsto x\lambda(xA)$ for a homomorphism $\lambda:W\to A$. The kernel of this latter action on $B$ is $A$. There are at most $|W|$ such homomorphisms since $A$ is cyclic and $W$ finite abelian. Thus
$$
 |D|\le f\,p^f\,|W|^{1+\log_2|W|}\le p^{a_0 d}
$$
for an absolute $a_0$, using $(\log(2u))^2=O(u)$.

For a general irreducible group, take a decomposition into permuted equal summands of minimal positive summand dimension. The group is transitive on the summands, and each summand stabilizer acts irreducibly and primitively on its summand. A proper invariant subspace would transport to a proper invariant direct sum. A permuted decomposition on a summand would transport to a finer one. The action on the set of summands costs at most $C^{d-1}$. The kernel embeds in the product of the primitive actions above, costing at most $p^{a_0 d}$. This proves the first bound for irreducible groups with a larger absolute constant, and taking products over simple summands proves it for completely reducible actions. Finally return to the primitive permutation case and use the first bound on the irreducible point stabilizer. This gives $t^{1+a}$ and proves the lemma. $\square$

## 3. Preparation and the effective dichotomy

The faithful input allows membership with lifts, normal closures and generator reduction in polynomial time. For the flag convention, use the given permutation action in [the unitriangular kernel argument](../LocalAlgebrasWithoutIndex/README.md), Lemma 1. In brief, permutation stabilizer-chain relations with lifts normally generate its kernel, by the transversal normal forms. Compute that normal closure by matrix pivots in the unitriangular group, in order of increasing superdiagonal and then prime-field coordinates. This gives membership by first sifting the permutation and then the kernel. Close a general normal generation list by adjoining missing conjugates, with at most a logarithm of the ambient order in strict enlargements. These operations work for every subsequent subgroup.

Use a field $E$ containing all $m$th roots, of degree at most $m$ over $F$. Section 2 of [thin arrow algebras](../ThinArrowAlgebras/README.md) constructs it from $X^m-1$ and implements isotypic flags in time polynomial in $q,m,N$. Specifically, split the square-free algebra by its $q$-Frobenius fixed space and choose a factor supplying a root of order $m$. To split a diagonalizable operator over $E$ with eigenvalues in $E$, take traces of its eigenvalues after multiplying by a field basis. These traces are obtained by sums of Frobenius powers of the operator. Their tuples distinguish eigenvalues, using only eigenspace tests over the $q$ available values in $F$. Thus enumeration of $E$ is unnecessary. For an arbitrary linear action use the radical and isotypic flag of [optimal factor images, Theorem 1](../OptimalFactorImages/README.md), with these trace splittings.

Work on one resulting isotypic factor of dimension $n>0$ over $E$. Let $D$ be the matrix image of the current subgroup. The representation is a direct sum of copies of a single simple module. A normal $\ell$-subgroup acts trivially by the fixed-vector argument, so every abelian normal subgroup has order prime to $\ell$ and splits into weights over $E$. In particular every central element of $D$ is scalar. Let $Z$ denote the scalar subgroup of $D$.

**Lemma 4.** In time polynomial in $q,m,N$ one can either exhibit a nonscalar abelian normal subgroup of $D$ or certify that $|D|\le m n^{O(1)}$ with an absolute exponent. The algorithm operates through the original faithful group and needs no membership procedure in an arbitrary auxiliary matrix image.

*Proof.* We construct a normal subgroup $B$ with $[B,B]\le Z$, all of whose central elements are scalar. Begin with the identity. At every stage
$$
 |B/Z(B)|\le n^2,\qquad |B|\le m n^2
$$
by the conjugation weights of Lemma 3 and the scalar root bound. Thus we may list all of $B$.

Let $C=C_D(B)$. Obtain generators of a group mapping onto $C$ by taking the kernel of the permutation action by conjugation on the explicit list $B$. Permutation stabilizer-chain relations normally generate this kernel in the current faithful group. Use the membership and normal closure operations already available. If $C$ contains a nonscalar element, take the last nonscalar term $T$ in its derived series, so $[T,T]\le Z$. Compute each derived step on the lifted subgroup by taking the normal closure of commutators of generators, then test its image for scalarity. These images are exactly the derived terms. There are at most $\log_2 |D|+1$ steps by solvability, a polynomial bound even before the sharper estimate.

To find $Z(T)$, use the tuple of scalar commutators with a generating list of $T$. The map on $T$ is a homomorphism because all the commutators are central. Its kernel is $Z(T)$ and its image has order at most $n^2$, again by independent conjugation weights in the endomorphism space. Thus elementary orbit search and Schreier generators give the center. If it is nonscalar we have found the required abelian normal subgroup since $T$ is normal in $D$. Otherwise replace $B$ by $BT$. The two subgroups commute, so the asserted properties persist as in Lemma 3. The projective image strictly enlarges since an element of $T$ which is scalar times a member of $B$ must be scalar by centralizing $B$. There are at most $\log_2(n^2)$ strict such enlargements.

At termination $C$ is scalar. Write $W=B/Z(B)$. The commutator gives a nondegenerate alternating pairing of this finite abelian group into the scalar roots. Nondegeneracy follows directly from the definition of the center. Every $D$-invariant subgroup of $W$ on which the pairing is trivial lifts to an abelian normal subgroup in $B$. This supplies the desired outcome if the subgroup is nonzero.

If a primary component $W_p$ has exponent $p^j$ with $j\ge2$, the nonzero characteristic subgroup $p^{\lceil j/2\rceil}W_p$ has trivial pairing by bilinearity. Otherwise each primary component is elementary abelian. Distinct primary components pair trivially by coprimality, so each carries a nondegenerate alternating form, with values identified with the order-$p$ scalars. These components and forms are explicit by enumeration of $W$ and its commutators. In particular $p\le n^2$ for each nonzero component.

For each component $V=W_p$ form the algebra over $\mathbb F_p$ spanned by the induced conjugation matrices of $D$ on $V$. Compute its Jacobson radical $I$ by the determinant procedure of [optimal factor images](../OptimalFactorImages/README.md). If $IV\ne0$, take the last nonzero $U=I^j V$, $j\ge1$. This invariant subspace cannot be nondegenerate. Otherwise $V=U\oplus U^\perp$ invariantly, while $I^jU=0$ and $I^j U^\perp\subseteq U^\perp$, contradicting $I^jV=U$. Thus $U\cap U^\perp$ gives a nonzero invariant subgroup with trivial pairing.

If no such subgroup has been returned, each component action is completely reducible since the radical kills the module. By Lemma 3 the image order of $D$ on the entire $W$ is at most
$$
 \prod_p p^{a\dim_{\mathbb F_p} W_p}=|W|^a .
$$
The kernel acts on $B$ by homomorphisms $W\to Z(B)$ exactly as in Lemma 3, since the center consists of scalars fixed under conjugation. Its kernel on $B$ is $C$, of order at most $m$. Hence $|D|\le m|W|^{a+1}\le m n^{2a+2}$. This proves the dichotomy. $\square$


## 4. A balanced subdivision with polynomial index

In the nonscalar abelian normal case, take simultaneous weight spaces using the root list. These are permuted transitively by $D$. Indeed each orbit sum is invariant, and all simple copies have the same weights. There are at least two weights since the subgroup is nonscalar.

Obtain a primitive action on blocks of these weights. For clarity, a nontrivial block system in a transitive permutation group can be found by testing pairs of distinct points. Start with one pair identified, close the equivalence relation under the permutations by joining equivalent translates, and test whether more than one class remains. A proper nonsingleton block would give a successful pair. Whenever successful, pass to the new set of classes and repeat. The final action is primitive on some $r\ge2$ blocks. Summing the original spaces in each block gives an ordered decomposition into $r$ equal subspaces of dimension $n/r$.

The subgroup in the faithful group fixing every block has index at most $r^b$ by Lemma 3. Enumerate its cosets with representatives in the induced action and use Schreier generators for the subgroup. The polynomial index bound is in terms of the **number of blocks**, which is essential when the subdivision is repeated.

## 5. Vector and subspace operations

We specify the recursive argument. As in [the nilpotent case, Sections 3–5](../NilpotentLinearCanonization/README.md), every call returns a canonical value, one successful movement and generators of its full target stabilizer. The target generating list must depend only on the target and the fixed call data, so the next call sees the same group presentation for equivalent inputs. Use fixed basis orders and deterministic choices. Affine vector calls use the isotypic flag of their linear part.

**Proper flag.** When there is more than one factor, process the successive quotient coordinates starting at the top quotient. For vectors the next layer acts affinely once the preceding coordinates have been fixed. For a subspace, let $U$ be its already normalized projection. In a splitting with new kernel layer $B$, first normalize the intersection $L$ of the next projection with $B$ by a subspace call on $B$. The remaining projection is specified by the graph of a linear map $f:U\to B/L$ modulo $L$. Its movement under $(x,y)\mapsto(a x,b y+c x)$ is $f\mapsto(\bar b f+\bar c)a^{-1}$ with bars denoting projection modulo $L$. This is an affine vector call in dimension at most the square of the current ambient dimension. After each normalization transport pending data and pass to the whole target stabilizer.

**One isotypic factor, small image.** In the order-bound outcome of Lemma 4 enumerate the full linear image from its generators with lifts. For a subspace choose the least translate and obtain the stabilizer from the successful representatives and the linear kernel, using Schreier generators for that kernel. For an affine vector the linear kernel may still translate. Its translation image is a prime-field subspace spanned by the displacements of kernel generators. Take basis lifts and reduce each linear representative's answer modulo the translation subspace by fixed elimination. Every reduction is realized. The kernel of translation inside the linear kernel is normally generated there by discrepancies of its generators with products of these basis lifts, together with commutators and $\ell$th powers of the lifts. Indeed the resulting quotient is elementary abelian on at most the dimension of the displacement space in generators and maps onto that space. This gives all winning cosets and hence the full stabilizer. For fixed generator choices rerun this terminal operation once on its target.

**One isotypic factor, subdivision.** For each of the at most $r^b$ cosets in Section 4 apply a representative first. Under the subgroup fixing the blocks use the proper flag rule on the $r$ ordered summands. This gives one canonical value for each subgroup orbit. Choose the least among all these values. The collection of subgroup orbits depends only on the original orbit, so this choice is canonical. For vector problems the subgroup refers to the linear action. Translations still project to the indicated blocks and require no restriction.

For every winning branch let $u_i$ be its transporter to the selected value. The transporters within that branch comprise the coset of the block-fixing target stabilizer times $u_i$. Hence adjoining $u_i u_1^{-1}$ over the winning branches to that stabilizer generates the whole target stabilizer. Fix its generator choices by one more branch pass on the selected value, without another rerun at the same level. Child calls retain their ordinary rule. Proper flag passes inherit the target generator convention without any repeat of the whole flag.

**Cost.** On vector calls the recursive children either have positive dimensions summing to $n$ in a proper split, or number at most $2r^{b+1}$ in dimension $n/r$. With an integer $h\ge b+3$, $h\ge2$, a bound of $n^h$ on the number of calls including the root follows by induction. A proper split strictly reduces the sum of $h$th powers, and $2r^{b+1}(n/r)^h\le n^h/2$. Handle dimension zero directly. The same bound holds for subspace descendants of subspace calls. These use only polynomially many additional vector procedures in polynomial dimensions, and vector procedures never require recursive subspace canonization. Keep generator lists reduced by faithful membership and track auxiliary actions through the same products. These operations prove the vector, subspace and ordered-list assertions of Theorem 2. Scalar extension to $E$ does not change the actual group. Outputs of movements on $F$-vectors and extended $F$-subspaces therefore recover the original field data.

**Recursive systems.** Substitute these operations into [canonical recursive tensors through reachable images, Sections 2–4](../ReachableImageRealizations/README.md). To recall the scope, systems have finite-dimensional state spaces, multilinear operations with child states and external arguments or covectors, and linear observations on finite ground trees. After reachability and context reduction, present an enlarged reachable target by the sum of the old target inclusion and the operation on the currently reached arguments. Normalize its dual row space, first normalizing the contraction supports on the argument tree from the leaves up and then the row space in the sum of the old dual target and the root support. All are explicitly based subspaces of polynomial dimension because the local support inclusions are into products of only two child supports. Their stabilizers induce the forced movements on the new spaces. A full pass without growth presents all operations on the reduced states. Finally normalize the observations as vectors. This uses polynomially many of the preceding operations and only subgroups of the given faithful group. The cited construction proves completeness for all finite ground trees and simultaneous attainment of minimum state and prescribed tree bond dimensions. This finishes Theorem 2. $\square$

## 6. Quivers with classes of size at most four

In one weak component mark an ordered tuple of distinct vertices. Starting with the marked set $S$, group the remaining vertices by their colors, loop bits and two directed incidence vectors to and from $S$. Simultaneously adjoin all classes of size at most four, then repeat. A tuple passes if all vertices enter.

In a connected graph of degree at most five with at least two vertices, mark both endpoints of one edge. Even if one adjoins only small classes adjacent to the present set, every present vertex has an already present neighbor and at most four outside. Each outside neighbor of that vertex is therefore in a class of size at most four. Connectedness proves success. Adjoining additional classes can only refine remaining records. A directed root and outdegree at most four other than loops gives success by the same reasoning for outgoing incidences. A singleton can simply be marked.

**Lemma 5.** For a specified passing tuple the marked quiver has a polynomial-time canonical labeling with generators of the full tuple-preserving group. This group is solvable and its only possible prime divisors are two and three.

*Proof.* Use the induction in [binary arrow canonization, Lemma 2](../BinaryArrowCanonization/README.md) with the larger classes. Initially the ordered tuple has trivial group. Suppose the current induced quiver is canonically numbered with its insertion rounds and its entire residual group on $S$. Normalize the multiset of the next classes' incidence records, including their multiplicities.

Here is the multiset step explicitly. Treat distinct colors, loop bits and multiplicities as separate fixed labels. For the records of one label write $z$ for the binary vector of length $j=2|S|$ and $\widehat z=(1,z)$. Encode the set of distinct records with this label by
$$
 \sum_z \widehat z^{\otimes j}
$$
over $\mathbb F_2$. The case $j=0$ uses a scalar presence bit. This encoding is injective since entries give sums of every square-free monomial padded by the first coordinate, and these span all point indicators by expanding products of coordinates and their complements. Each tensor has a polynomial tree presentation by direct sums of pure terms along the bonds. Normalize the list by Theorem 2. One may use one output state of dimension one with identity observation and one external-only operation per tensor, evaluating the tensor on dual arguments. The common permutation group acts simultaneously on the two copies of $S$. The movement returned on the compressed behavior transports the original records to their canonical set by injectivity. Its stabilizer is exact.

Number the new classes by the normalized records and their vertices temporarily in any order. The group compatible with the previous quiver and the new incidences is generated by lifting the residual movements by matching equal positions within classes, and by all within-class symmetric groups. These have degree at most four and are solvable with prime divisors in $\{2,3\}$, as follows for degree four from the normal series through the Klein four group and the alternating group. The extension is solvable with the same prime restriction. Normalize the adjacency array among newly added vertices as a vector under this extension using Theorem 2 and keep its full stabilizer. This proves the induction. Initial class numberings differed only by available within-class permutations.

For these calls use the explicit vertex permutation representation. In any such group on at most $v$ vertices every element order divides
$$
 2^{\lfloor\log_2 v\rfloor}3^{\lfloor\log_3 v\rfloor}\le v^2
$$
by the prime restriction and the cycle decomposition. Take the odd part of this bound's displayed product over $\mathbb F_2$. Thus all the costs are polynomial. The insertion rounds are intrinsic to the marked quiver and so impose no additional constraint on its final group. $\square$

## 7. Lifting through arbitrary radical length

Perform the split basic reduction of [thin arrow algebras, Section 4](../ThinArrowAlgebras/README.md). Identify the coordinate characters by simultaneous dual regular eigenspaces and lift the vertex idempotents to a complete orthogonal system. Two systems above the same coordinates are conjugate by $\sum_i e_i'e_i$, a unit congruent to one modulo $J$. We can therefore compare vertex systems first, restoring the inner adjustments at the end.

For a marked component with $v$ vertices choose the canonical quiver of Lemma 5 and its group $B$, with a deterministic generator list obtained from the canonical model itself. On the vertices and the occupied arrow lines the ambient group is
$$
 G=(F^\times)^{\{\text{occupied arrows}\}}\rtimes B.
$$
This solvable group has a faithful permutation representation on the vertices and the nonzero vectors of the arrow lines, of polynomial size in $qN$. Take
$$
 m=(q-1)
 \left(2^{\lfloor\log_2 v\rfloor}3^{\lfloor\log_3 v\rfloor}\right)_{\ell'},
$$
where the subscript removes the factors of $\ell$. Raising any element to its vertex order leaves scalars, so this choice suffices.

Starting with $X_1=J/J^2$, use Theorem 2 to normalize consecutively the kernels of
$$
 X_{i-1}\otimes_F X_1\longrightarrow X_i=J^i/J^{i+1}
$$
under the current group. These maps are onto by the definition of radical powers. Use the normalized quotients as models of the layers. Their actions are forced, and their endpoint decompositions are inherited from the outer endpoints by compatibility of multiplication. Retain the original faithful permutation domain through all the restrictions.

Split the filtration within endpoints. Adjoin to the residual diagonal movements all unitriangular corrections adding later powers inside each endpoint pair and fixing the idempotents. This is an extension by a normal $\ell$-group generated by elementary shears over a prime-field basis, so solvability and the bound on prime-to-$\ell$ orders persist. Use the faithful matrices on the entire algebra and the same permutation action on vertices and nonzero arrow vectors. Its kernel acts trivially on all layer quotients, since all higher actions were forced. This is exactly the second faithful input convention of Theorem 2.

Normalize the multiplication tensor as a vector. Every comparison preserving the system has the permitted vertex and arrow actions and respects each kernel. The resulting actions on all layers leave precisely the allowed type of unitriangular discrepancy. Conversely transporting the multiplication gives an algebra isomorphism. Thus the normalization and stabilizer are exact.

Minimize the marked quiver and normalized table over passing tuples separately in each component. All system-preserving isomorphisms to the chosen model pull back its marks to a passing tuple, so the winning cosets generate the entire system-preserving group after translating by one winner. Include conjugations by $1+x$ for lifts of prime-field bases of all positive radical quotients. These generate the inner adjustments by successive cancellation. Finally no product path crosses distinct weak components, so the successive radical quotients have no crossing corner and neither does the algebra. Sort the component tables and include swaps of equal factors. This recovers the full group. Searching tuples of length at most $k$ costs $(1+\dim A)^{O(k)}$ times the polynomial per trial. This proves Theorem 1. $\square$
