# Exact contraction by two local indices in tensor comparison

A wire in a counting problem can carry an invertible matrix. We give a replacement in which the cost of adjoining a tensor equation depends on two indices. One measures how many different local problems the previous choices can produce. The other measures how many **new shared** projective choices remain after fixing the old ones. Entire matrix groups confined to the local problem incur neither cost.

This is an independent argument motivated by the distinction between local replacement and global contraction in [Cheraghchi and Lyu, preliminary manuscript, Sections 3–5 and 11](https://hexagonmath.org/pdf/2612.12960v1). We use no simulation bound or spectral comparison from that manuscript. Related coset techniques include [the algorithm of Bulatov and Dalmau](https://doi.org/10.1137/050628957) and [local transport by projection](../LocalCosetTransport/README.md).

## 1. Network and result

Work over an explicit finite field $k=\mathbb F_q$. Split each of the three named spaces into based blocks. For now their correspondences are specified, with corresponding dimensions equal. Comparisons act by one invertible map $g_v$ per block $v$. Denote the projected tensors by $X_e,Y_e$ where $e$ runs over triples of blocks, one in each slot. Reject a zero pattern discrepancy and omit simultaneous zeros. In covariant notation the count is the integer sum
$$
   \sum_{(g_v)} \ \prod_e
       {\bf1}\!\left[(\bigotimes_{v\in e}g_v)X_e=Y_e\right]\,
                       {\bf1}[\Delta(g)=\delta].
$$
Here $\Delta$ is any list of products of powers of block determinants, with signed binary exponents. Dualizing a slot reciprocates its determinant. Changes from the original bases and block orderings are known constants that go into $\delta$. This sum is a tensor network by using equality at repeated occurrences of each map.

Partition the cells into ordered groups called packets. A private vertex appears in only one packet. Other vertices are called shared, and one may designate any vertex as shared. Ignore isolated vertices for now. A shared vertex may be introduced freely at a specified step, or on its first occurrence. At a packet, call the private and previously unintroduced vertices new. Require the **same set of new vertices** in every cell of the packet. The other endpoints may vary arbitrarily.

Use one of these operations.

* Introduce a free shared vertex, at cost $|\mathrm{PGL}(V_v)|$.
* Adjoin a packet with at most two new vertices.
* As an optional starting operation, adjoin a single cell with all three vertices new, at least one shared, and one dimension at most a fixed constant. The operation can be repeated on fresh vertices.

The last two operations have the following costs. First work projectively, allowing each cell its own nonzero multiplier. Let $G$ be the group of old shared projective self-maps extending over the processed source packets. Initially $G=1$. The next packet of source **lines** has an equivalence class $x$ under the full groups on its new vertices. The old variables act on these classes because their action commutes with the new groups. Define
$$
 I=|Gx|,\qquad
 L=\big|\operatorname{im}\big(
          \operatorname{Stab}_{\rm new}(X_e\text{ lines in the packet})
          \longrightarrow\prod_{v\ {\rm new,\ shared}}\mathrm{PGL}(V_v)
                         \big)\big|.                               \tag{1}
$$
In $L$ the old variables act as identities. In particular $L=1$ if all new variables are private. Equivalently $L$ counts the new shared projective options above **one fixed feasible choice** on the old vertices.

**Theorem.** Fix a polynomial bound $B$ in dense input length. Require every free cost and both indices in (1) to be at most $B$. These are testable conditions on the source. The exact contraction, including zero, belongs to total $\mathsf{FUP}$ with zero on failed tests. No bound is imposed on the number of shared vertices simultaneously present, the sizes of the private groups, the total number of projective assignments, or the incidence graph. Section 5 gives an intrinsic test for unmarked tensors and an example of unbounded width.

The replacement of the old group has the exact size rule
$$
                              |G'|=|G|\,L/I.                        \tag{2}
$$
An old group can have exponentially many elements throughout. Two equal group sizes in (2) need not make the step inexpensive, since the two indices are used separately.

## 2. Local computation

With the old maps specified by projective matrices, normalize their representatives by the first nonzero entry. Membership in a new-variable orbit is just local comparison of the lines. With no new vertices it is immediate. With two, slice each cell at all basis covectors on its old slot. After moving the old map to the desired side, write the equations as
$$
                    P A_{ei} Q^{-1}=\lambda_e B_{ei} .             \tag{3}
$$
Transpose inverse converts the second matrix mode to this convention. Use one common $\lambda_e$ per cell. With one new vertex slice at all pairs of old covectors, giving vectors in place of matrices. One can use a dummy one-dimensional right mode in (3), setting its determinant to one.

We specify the input from [Projective slices, Sections 2–6](../TensorComparisonBySliceRankAndSymmetry/Projective.md). The split transport argument there solves arbitrary tuples (3), with prior monomial conditions such as equality of several slot multipliers. Linear independence of the slices is unnecessary for this step. It was used to recover an additional map on a whole pencil, which we do not request. Simultaneously zero slots can be removed, and a zero mismatch rejects. Every cell retains at least one slot. Thus its multiplier is determined by the maps.

In particular this gives counts, and the possible tuples of multipliers and determinants are the projection of a polynomial-size monomial system over $k^\times$. To recall why, the small-prime parameters in that calculation have cyclic coordinates with explicit generators. Encode each coordinate by a root of unity of its specified order. For a generator lift one first projects its matrix order to the small primes by powering, preserving its projected parameter. Then its determinant is given by powers in those same cyclic groups, enlarging the coordinate period to include its determinant order. The large-prime representative is a constant matrix times a weight representation, so its determinant is a monomial times a constant. The remaining right kernel is an algebra unit group. On its semisimple factors the norm determinants range independently over $k^\times$ and contribute their powers with the module multiplicities. Radical units have determinant one. Section 6 there accounts for the uniform repetitions in this description when computing a count. Thus local counts can be requested with additional monomial conditions, and every character constant on the output projection can be evaluated by integer normal forms. Setting the dummy determinant to one, when used, gives precisely the vector version.

For the optional fresh three-vertex cell use [fixed slice counts](../DeterminantsAndCountsForTensorIsomorphism/Counts.md). Its count for lines is $q-1$ times the comparison count for the actual tensors, by scaling one slot. Once the shared maps have been fixed projectively there are at most two private vertices, so all subsequent calculations use (3).

Here is how to compute $L$ and list lifts without searching a large matrix space. Take the local homogeneous line count with old maps set to the identity. Divide by the local count with the new shared vertices **also** set to the identity and by $(q-1)^s$, where $s$ is the number of new shared vertices. The denominator is exactly the kernel order for the projection in (1), since each choice of shared scalar representatives has the same number of private lifts. Reject if the ratio exceeds $B$. Above any feasible fixed old tuple, including a cross comparison, the number of new shared projective tuples is exactly $L$ by composition. Guess the sorted list of $L$ distinct normalized tuples. Test each by local comparison on the private variables alone. The size computation forces the entire list. Feasibility of the old tuple is tested first by the unrestricted local computation, so the empty case also has a unique transcript. The list certificate is an unambiguous search even when the subsequent arithmetic is deterministic.


## 3. Contracting without a boundary table

Maintain generators of $G$ by tuples of normalized projective matrices. For comparison maintain either emptiness or one base tuple $g_0$ giving all surviving shared tuples as $g_0G$. No private matrices are stored.

Traverse $Gx$ by generators and inverses, retaining a representative and a word value for each class. Equality is the local test of Section 2 on the new variables, so exceeding the cutoff is detected after at most $B+1$ discoveries. Schreier generators give $G_x$. Explicitly, if a traversal edge by $u$ goes from $v x$ to $w x$, then $w^{-1}uv$ fixes $x$. These elements generate by telescoping paths. For cross comparison pull the target packet back on its old vertices by $g_0$. Its class must occur in this orbit. On a match use the corresponding $v$ to replace $g_0$ by $g_0v$.

The new source group $G'$ projects onto $G_x$, since precisely the stabilizing tuples admit new maps. Its kernel has order $L$, proving (2). Use Section 2 to lift each generator of $G_x$ once, taking the first listed choice, and include the full kernel list. These generate $G'$. Similarly extend the updated comparison base by its first choice. All previous packets remain satisfied since the old assignments there are unchanged and no private variable occurs again. On a negative comparison the source tests may still be completed alone. A free introduction just adjoins a direct factor, enumerable under its cutoff, with identity comparison in the chosen coordinates. For enumeration in dimension at least two, the number of matrices to test is polynomial in the projective group size by the usual ordered basis formula. In dimension one use the identity.

We give the generator size argument since repeated Schreier expansions could otherwise be costly. Bundle the shared variables introduced in one operation into one coordinate. In the current group the subgroup fixing all preceding coordinates has an image of size at most $B$ on the next coordinate. This holds at introduction by the tests. Subsequently the projection to the old coordinates can only shrink. The property holds also in every subgroup used in the update. In particular all primes of the current order are at most $B$.

For completeness, maintain lists of generators fixing the first $i$ coordinates, nested as $i$ increases. Start with the supplied list at level zero and empty lower lists. On each next coordinate traverse the image using its level generators, obtaining representatives fixing all preceding coordinates. Sift the Schreier generators of the image kernel through lower levels by removing a matching representative at each coordinate. On a missing value add the remainder at the failing level and all earlier levels and recompute. The remainder belongs to the original group, fixes preceding coordinates, and increases a recorded image size. At most $B$ increases per coordinate are possible. If there is no failure, each level kernel equals the subgroup generated by the next level list, since the last kernel is trivial and all its proposed Schreier generators sift through. The union of the representative lists now generates and has polynomial size. This is the stabilizer-chain method of [Furst, Hopcroft and Luks](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0) with bounded conditional images. Only multiplication, inversion and equality of projective matrices are needed. Applying it after every update gives polynomial total work.

## 4. Restoring the cell equations and determinants

At termination let $G$ be the final group and $g_0$ the comparison base. Consider actual matrix lifts of these projective shared tuples allowing a multiplier on every cell. For self-comparison they form a group $\widetilde G$ surjecting onto $G$, with kernel $K$ consisting of lifts scalar at every shared vertex. Define
$$
         \Theta(g)=\big((\lambda_e(g))_e,\Delta(g)\big)
                   \in T=(k^\times)^m ,
         \qquad \theta_*=\big((1)_e,\delta\big).
$$
The multipliers are taken from $(\bigotimes g_v)X_e=\lambda_e(g)Y_e$. They multiply under composition since every cell is nonzero. The same holds for determinants.

Over one fixed shared projective tuple all private blocks are now independent. Use Section 2 on each packet, initially with normalized shared representatives. Restore a variable $z_v\in k^\times$ for every shared scalar. It contributes $z_v$ to each incident cell multiplier and $z_v^{\dim V_v}$ to that block determinant. Include the actual determinant of the normalized representative. Isolated vertices may be handled by a free determinant variable with $|\mathrm{GL}(V_v)|/(q-1)$ lifts each. This gives a monomial presentation of the possible values of $\Theta$ over that tuple. It also gives counts with any additional monomial tests. Indeed the product of local multiplicity corrections from Section 2 remains valid when the parameter sets are joined by equations on outputs. Thus over the identity tuple compute
$$
                     h_0=|K\cap\ker\Theta|
$$
by setting all outputs to one.

To compare different tuples without choosing actual matrix lifts, consider the quotient by $D=\Theta(K)$. Compute a list of characters $\psi_1,\ldots,\psi_s$ of $T$ whose common kernel is $D$. Explicitly take the monomial presentation at the identity, using homogeneous equations on all its variables. If the presentation used a translate, divide two solutions in the proof, yielding the same output subgroup. Given the exponent rows of the equations and all variable order rows, take all output exponent rows which pull back into this row lattice. An integer generating set is obtained by [Smith normal form](https://doi.org/10.1137/0208040). This is the annihilator because diagonalization gives precisely the powers constant on the solution group. Its common kernel is the original output subgroup, by cyclicity of $k^\times$ and the same diagonal form for subgroups of a product of cyclic groups. Write $\psi$ for the tuple of characters.

Above each generator of $G$, and above $g_0$, the output is one coset of $D$. Hence $\psi\Theta$ is constant there and is evaluated by the forced monomial rule. On $G$ this defines a homomorphism with image $J$, generated by the computed values. Test membership of
$$
                   \psi(\theta_*)/(\psi\Theta)(g_0)
                     \quad\text{in }J .
$$
Every prime of $|J|$ is at most $B$ by Section 3. Project to the part of $k^\times$ supported on those small primes, rejecting a proposed member with any other component. Trial division to $B$ suffices. Generators of the prime-power subgroups can be constructed by factoring the prime cyclotomic polynomials and taking successive roots of those prime degrees. Read exponents one prime-order digit at a time by powering and testing all values for that digit. Membership and $|J|$ now use linear congruences.

Failure gives zero. On success the count is
$$
                              h_0\, |G|/|J| .
$$
Indeed exactly $|G|/|J|$ projective shared tuples have the required output class, and each has $h_0$ lifts with that precise output. This restores the scalar couplings even on networks with many cycles.

All constructions have fixed choices of bases, orderings and padding. A complete sorted factorization of a finite-field polynomial is uniquely verified by multiplication and irreducibility tests. Together with the forced projective lists these give one accepting transcript for counts and for failed tests. This proves the theorem.


## 5. An unmarked test and unbounded width

Here is one family of ordinary input tests. Choose in advance which modes to split, possibly leaving one whole. Solve the linear equations for the infinitesimal stabilizer
$$
       (A\otimes 1\otimes 1+1\otimes B'\otimes 1+
                         1\otimes 1\otimes C)X=0 .
$$
On each selected mode take the unital associative algebra generated by the corresponding projection and use the primitive idempotents of its center to split that mode. The center is a commutative finite algebra. A sufficiently high $q$-power with exponent at least its dimension kills its radical and maps onto a reduced subalgebra containing all its idempotents. Split that algebra into fields by factoring successive minimal polynomials. These steps have unique transcripts. Conjugation by an ordinary comparison carries all the projections, algebras and unordered decompositions to the target.

Color vertices initially by mode and dimension. Refine by the multiset, over incident cells, of the current colors of their three vertices in slot order and their three flattening ranks. Retain the previous color at each step. Require distinct colors within each mode at stability, with agreement of the signatures on the two sides. This forces the correspondence of blocks.

For example take all vertices on an unsplit third mode as private and the others as shared, or use degree-one vertices as private and all others as shared. Group cells with the same nonempty private set into one packet, keeping the other cells separate. Freely introduce shared vertices whose cost passes. Then in the fixed color order try the remaining packets, repeatedly taking the first structurally eligible one passing (1). Stop with failure if none passes and packets remain. Each trial is polynomial with a unique outcome. This particular test need not find every successful schedule. Any fixed polynomial list of intrinsic scheduling rules works by taking the first successful one. All tests can be run on the source alone before comparison. The corresponding target blocks are intrinsic and no actual comparison is lost. Returning zero on failed tests gives total $\mathsf{FUP}$ for the counts on this test domain, hence $\mathsf{UP}\cap\mathsf{coUP}$ for both ordinary and special-linear decisions with rejection outside it.

**Example.** Let $m\ge5$. From the complete bipartite graph with $m$ vertices on each side delete the edges of a Hamiltonian cycle. At each vertex use a two-dimensional space $U_i$ or $V_j$, except at two vertices adjacent on the deleted cycle where the spaces have dimension three. Let
$$
        W=\bigoplus_{ij\ \mathrm{present}} U_i\otimes V_j .
$$
Use the tensor in $(\bigoplus_i U_i)\otimes(\bigoplus_j V_j)\otimes W^*$ given by the inclusion of $W$. Split only the first two modes. Their projected infinitesimal algebras are exactly the full block diagonal algebras. Indeed their joint condition is preservation of $W$ by $A\otimes1+1\otimes B'$, since an action on the last slot can then cancel the restriction. For an off-diagonal block from $i$ to $i'$, choose a neighbor $j$ of $i$ absent from the neighbors of $i'$. This is possible since the neighborhoods are distinct and equicardinal. Projection from the $ij$ summand to the missing $i'j$ position forces that block to vanish. The other side is identical and all block diagonal choices work.

The colors distinguish the vertices. Counts on the missing edges follow by subtracting the present counts from each side's full color counts. Thus refinement also sees the deleted cycle. Starting at the two adjacent distinguished vertices it distinguishes successive neighbors around that cycle. Use any fixed field and a sufficiently large polynomial cutoff. All first and second mode vertices are free introductions. The one packet with private vertex $W^*$ has $I=L=1$, since all the old maps extend by the inverse transpose of their product action on $W$.

The projective image on the last block alone has at least the product of all the first and second mode projective group orders. Indeed the displayed extensions give this many distinct projective maps on the last block upon choosing one lift per old projective tuple. Proportionality on an edge forces proportionality on each factor, and every vertex has an edge. This is exponential in $m$. The incidence graph on block vertices and cell nodes contains a subdivision of the dense bipartite graph. The latter even contains complete bipartite subgraphs of both part sizes at least $\lfloor m/3\rfloor$, by taking consecutive left vertices around the cycle and excluding their missing neighbors. The example uses no one-dimensional blocks. The proof controls the cost of the two local indices without a bounded-width ordering of this graph.


**Corollary.** In the unmarked test, suppose every first- and second-mode block satisfies $|\mathrm{PGL}(V_v)|\le B$ for a polynomial $B$. Third-mode blocks may have arbitrary dimensions. It suffices that the cells incident with each third-mode block together use at most a fixed number $s$ of distinct first- and second-mode blocks. There is no bound on how many third-mode blocks use the same first- or second-mode block. Alternatively if the same projective size bound holds on all three modes, all incidence restrictions can be dropped.

Indeed in the first case introduce the first two modes freely and take one private packet per third-mode block. Its orbit size is at most $B^s$ by restriction to the active old coordinates. In the second case introduce all blocks freely and use single cells, each with orbit size at most $B^3$. In both cases $L=1$. The theorem applies with the enlarged cutoff. In particular all three modes can have growing block dimensions of order $\sqrt{\log N/\log q}$ when this quantity grows, alongside an unrestricted number of blocks and unrestricted incidence in the second case.

