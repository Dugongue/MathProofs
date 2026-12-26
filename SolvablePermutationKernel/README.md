# Linear actions with a solvable permutation kernel

Let $F$ be a coordinatized finite field of order $q$ and characteristic $\ell$. For fixed $k$ write $\mathcal C_k$ for groups whose nonabelian simple composition factors all have order at most $k$. This class is closed under subgroups, quotients and extensions by refining intersections with a composition series. A solvable group belongs to every such class.

**Theorem 1.** Suppose $G\in\mathcal C_k$ is given faithfully by matrices and on the same ordered generators by a permutation action with **solvable kernel**. No generators of that kernel are required. Let $m$ be a supplied positive integer prime to $\ell$ divisible by the prime-to-$\ell$ part of every element order. In deterministic time
$$
 (qmN)^{O_k(1)}
$$
for written length $N$, one can construct a faithful matrix action with an invariant flag and a new polynomial-degree permutation representation whose kernel acts trivially on all the flag factors. Membership of arbitrary candidate matrices, with product lifts, has the same bound.

**Theorem 2.** The same conclusion holds given, in place of the permutation action, an explicit normal series
$$
 G=G_0\ge G_1\ge\cdots\ge G_t=1,\qquad G_i\trianglelefteq G
$$
in which every factor is abelian or a direct product of nonabelian simple groups. Supply generators for every term and, in the latter case, representatives for all the elements of each individual simple factor in the quotient. No coordinate map for arbitrary group elements is required.

Both conclusions imply deterministic canonization of affine vectors, linear subspaces and multilinear recursive tensor systems in the same bound, with witnesses and full stabilizers, by [bounded degree algebras, Theorem 2](../BoundedDegreeAlgebras/README.md). The order restriction is charged by the value of $m$. For a fixed set of possible prime divisors away from $\ell$, a polynomial $m$ can be obtained from the matrix dimension and field size as in [solvable matrix generators, Section 6](../SolvableMatrixGenerators/README.md), an estimate independent of solvability.

## 1. Obtaining the kernel generators

Use the algorithm of [solvable matrix generators](../SolvableMatrixGenerators/README.md) for membership in a solvable matrix group with the order bound $m$, from its matrices alone. The same applies to any subgroup of such a group. To compute the normal closure of a supplied list in an ambient matrix group, **when the closure is known to be solvable**, keep a generated subgroup and adjoin a conjugate of a generator by an ambient generator or inverse whenever it fails membership. Each membership test is in a solvable subgroup, and there are at most the logarithm of the ambient order in strict enlargements. At termination the result is normal by the conjugation tests. The ambient group itself need not be solvable.

Apply this to the kernel of the supplied permutation representation $\pi$. The defects of the permutation stabilizer-chain rewriting relations on matrix lifts normally generate the kernel. Indeed rewriting a generator times a transversal as another transversal times a word in deeper stabilizer generators gives the transversal normal forms modulo the defects. Include the discrepancies of original generators from their sifted expressions. The quotient then has order at most the permutation image order and maps onto that image. This is the lifted relation argument of [small-image matrix actions, Lemma 1](../LocalAlgebrasWithoutIndex/README.md), using only permutation algorithms. Thus we obtain generators of the entire solvable kernel $K$.

Compute its actual derived series $K_i=K^{(i)}$ using normal closure of generator commutators at each stage. Every term is normal in $G$ by characteristicity. Keep lists short by solvable membership. The series length is at most $1+\log_2 |K|$ and hence polynomial in the faithful matrix input.

## 2. An isotypic factor of the full group

Use an extension field $E/F$ splitting $X^m-1$ of degree at most $m$, and the explicit isotypic flag algorithms of [thin arrow algebras, Section 2](../ThinArrowAlgebras/README.md) and [optimal factor images, Theorem 1](../OptimalFactorImages/README.md). Their cost is polynomial in $q,m,N$ even if the extension field is large, by trace splittings. We need a faithful permutation action on each resulting matrix image.

To allow recursion take a source subgroup $H$ with the representation $\pi$ restricted to it. Supply its generators, together with a series $K_0\ge K_1\ge\cdots\ge1$ of subgroups normal in $H$ with abelian successive quotients and $K_0=H\cap\ker\pi$. They need not now be derived terms. Let $D$ be a matrix image of $H$ on an isotypic space $V$ over $E$ of dimension $n>0$. Thus $V$ is a direct sum of copies of one simple module. All central elements of $D$ are scalar. Indeed normal $\ell$-subgroups act trivially by the fixed-vector argument on simple modules, so abelian normal groups have order prime to $\ell$ and diagonalize over $E$.

**Lemma 3.** Without assuming membership in $H$ or $D$, one can either find an equal-dimensional direct sum decomposition of $V$ into at least two spaces permuted transitively by $H$, or certify $|D|\le m n^{O_k(1)}$. The decomposition, when found, is into isotypic components for a normal subgroup or weight spaces of an abelian subgroup normalized by $D$ inside $D Z_m$, where $Z_m$ denotes the scalar group of order $m$.

*Proof.* We give the modifications to [bounded degree algebras, Lemma 5](../BoundedDegreeAlgebras/README.md). Maintain commuting groups $B,L$ normalized by $D$, with $B\le D Z_m$ and $L\le D$. Require $Z(B)=Z_m$, $[B,B]\le Z_m$ and $L$ a product of commuting perfect central extensions of nonabelian simple groups, with scalar centers. Initially $B=Z_m$, $L=1$.

Every enlargement of $L$ is followed immediately by the isotypic test on restriction to $L$. Restriction is semisimple since translates of a simple submodule span each simple $D$-copy. If several types occur they give the stated decomposition by transitivity. Otherwise the number of perfect factors is at most $\log_2 n$. Indeed each still acts nontrivially on an absolutely simple constituent after extension, since the original simple algebra on one copy acts faithfully on that constituent. A simple representation of a direct product over an algebraically closed field is a tensor product of simple representations, and each nontrivial perfect factor requires dimension at least two. Also $|B/Z_m|\le n^2$ by the independent conjugation weights of representatives modulo the scalar center. Therefore $BL$ may be enumerated in the claimed bound after every successful test.

Write $C=C_D(BL)$, and let $H_C$ be its preimage in $H$. The difficulty is that $H_C$ itself may have an unknown nonsolvable part. We avoid computing its generators.

### Case 1. The permutation kernel supplies a nonscalar matrix

For every $K_i$ take its matrix image on $V$ acting also by conjugation on the explicit list $BL$. By [solvable matrix generators, Lemma 3](../SolvableMatrixGenerators/README.md) compute a basis of the algebra spanned by
$$
 T_i=\operatorname{im}(K_i\to D)\cap C
$$
consisting of actual elements of $T_i$. Specifically, take lifted permutation relation defects and close their span together with the identity under products and conjugations by the matrix generators and inverses. All retained vectors can be chosen as actual monomials. The resulting span contains the normal closure of the defects and is contained in its group algebra.

If $T_0$ is nonscalar take the last nonscalar $T_i$. This is normal in $D$ and has scalar commutators by the abelian series. Use its algebra for the isotypic test. Multiple components give the required decomposition. Otherwise its center is scalar. The retained basis then meets every scalar coset of $T_i$, since representatives have distinct conjugation weights and are linearly independent. Adjoin these basis members to $B$, giving exactly $BT_i$ since all scalars of $T_i$ are in $Z_m$. The two groups commute, their product has scalar center, and it grows strictly modulo scalars.

### Case 2. The permutation kernel is scalar on the centralizer

Suppose $T_0$ is scalar. Form the permutation image of $H$ on the disjoint union of the supplied $\pi$ domain and the list $BL$ under conjugation. Compute, by permutation stabilizer chains with lifts, the kernel of its action on the second domain. This permutation subgroup is naturally $\pi(H_C)$ on the first domain. Any lifted generator belongs to $H_C$. Lifts of the same permutation there differ by an element acting by a scalar on $V$, by the hypothesis on $T_0$. Thus there is a well-defined surjection
$$
 \pi(H_C)\longrightarrow C/(C\cap Z_m).
$$

Compute a lifted composition series of $\pi(H_C)$ by [bounded degree algebras, Section 4](../BoundedDegreeAlgebras/README.md). Briefly, split over orbits and invariant block systems using images and kernels. At a primitive action the order bound there is polynomial for fixed $k$, so enumeration suffices. If the lifted generators of $\pi(H_C)$ act by scalars on $V$, then $C$ is scalar and the enlargement procedure stops. Otherwise take the last series term with nonscalar lift. Its projective image $S$ is simple and subnormal in $D/(D\cap Z_m)$, because $C$ is normal in $D$.

If $S$ is cyclic of prime order $p$, its normal closure in the projective group is a $p$-group. Indeed a subnormal $p$-subgroup lies in the largest normal $p$-subgroup by characteristicity of that largest subgroup at each step of the subnormal chain. Therefore the normal closure $Y$ **in $D$** of the selected lift matrices is solvable, a central extension of a $p$-group. Compute it by Section 1, then take its last nonscalar derived term by actual derived operations. This is a normal subgroup of $D$ with scalar commutators, centralizing $BL$. Repeat the isotypic test and enlargement of Case 1, now using the computed generators directly.

If $S$ is nonabelian, the selected lift matrices generate a group of order at most $mk$. Take its derived group, a perfect central extension of $S$. In fact the chosen lift group is the product of its derived group with its scalar kernel since $S$ is perfect, so taking the derived group again has no effect. Distinct conjugates of a subnormal nonabelian simple subgroup commute unless equal, as proved in [bounded degree algebras, Lemma 5](../BoundedDegreeAlgebras/README.md). Thus distinct projective conjugates here lift to commuting perfect groups, since central mutual commutators vanish by perfection. Equal projective conjugates give equal perfect lifts by taking derived groups after adjoining scalars. Enumerate the conjugate groups under $D$ by generator search. There are at most $n^2$ even before an isotypic test, since choosing one noncentral matrix per group gives linearly independent matrices by taking additive commutators with members of individual groups. Adjoin all conjugates to $L$. These groups centralize the previous $BL$ since their initial lifts were in $C$ and $C$ is normal. Use the generators for the isotypic test before listing the enlarged group.

Every continuing round strictly increases the projective order of $BL$, with the earlier polynomial bound. Thus there are only polynomially many rounds.


### Final test

When $C$ is scalar apply the commutator pairing test of [bounded degree algebras, Lemma 5](../BoundedDegreeAlgebras/README.md) to $W=B/Z_m$. We recall why the enlargement by $Z_m$ is harmless. The nondegenerate pairing takes values in $Z_m$, so $W$ has no $\ell$-part. Every invariant subgroup of $W$ with trivial pairing lifts to an abelian subgroup of $B$ normalized by $D$, diagonalizable over $E$. If nonzero it gives a nonscalar weight decomposition as in the statement. For a primary component of exponent $p^j$, $j\ge2$, the $p^{\lceil j/2\rceil}$ multiples give such a subgroup. For an elementary abelian component $U$ compute the radical $I$ of the algebra of the induced action on it. If $IU\ne0$, its last nonzero radical power image $R$ is degenerate, since an invariant splitting $U=R\oplus R^\perp$ contradicts $I^j U=R$ and $I^jR=0$ for that last index $j$. The nonzero $R\cap R^\perp$ gives the decomposition.

Otherwise all elementary component actions are completely reducible, so the image on $W$ has order $|W|^{O_k(1)}$ by [bounded degree algebras, Lemma 4](../BoundedDegreeAlgebras/README.md). The kernel acts on $B$ by homomorphisms $W\to Z_m$, at most $|W|$ choices. On $L$ the action is determined modulo scalars by perfection. The permutation of its at most $\log_2 n$ simple projective factors has order at most a constant depending on $k$ raised to their number, by the permutation bound of the same lemma. The individual automorphisms add at most $k!$ choices per factor. The common kernel is the scalar group $C$ of order at most $m$. Hence $|D|\le m n^{O_k(1)}$. This proves Lemma 3. $\square$

## 3. Recursive construction and arbitrary membership queries

At the small image conclusion enumerate $D$ by its generators and use its regular permutation action. In the decomposition case let $r$ be the number of summands. Compute generators for the stabilizer $H_*$ of the first summand by Schreier's lemma on the orbit of size $r$. Carry along its action on the originally supplied permutation domain. The kernel there has the normal series $K_i\cap H_*$ with abelian successive quotients. Generate each intersection by Schreier generators for the stabilizer of the same summand in $K_i$, using its orbit of size at most $r$. This uses no membership in the ambient matrix group.

The restriction to the first summand is isotypic for $H_*$. Indeed every decomposition in Lemma 3 restricts identically on each simple $D$-copy. In a simple copy a proper invariant nonzero subspace of the first summand would transport by coset representatives to a proper invariant direct sum for $D$. The restrictions on the other copies are identical. We can therefore recurse on just this one restricted image.

Transport the resulting faithful permutation representation of the restricted image to $r$ copies via representatives $t_i$ taking the first summand to the others. A generator $g$ moving summand $i$ to $j$ acts between these copies by the permutation for the first-summand restriction of $t_j^{-1}g t_i$, one of the chosen Schreier generators. This defines an action by cancellation of the middle representatives. Its kernel consists exactly of elements acting trivially on every summand. The product of indices along the single recursive branch is at most $n$. Each generator list, including the supplied kernel series lists, grows by a factor at most $2r$ at a step. Thus all lengths and the final permutation degree are polynomial for fixed $k$.

Combine the factor actions on a disjoint union and restrict scalars on the extended original space back to $F$. Its dimension increases by at most $m$. The permutation kernel acts trivially on the resulting flag factors. To handle a candidate matrix first check the flag and decode the action on each factor. Check the permutation of summands, recursively decode the transported matrices on the first summand, and at terminal groups check the actual matrix against the explicit list. Failure excludes membership. Sift the resulting permutation in the simultaneous image with lifts and require the lifted discrepancy to be trivial on all flag quotients. Finally use unitriangular kernel membership as in [small-image matrix actions, Lemma 1](../LocalAlgebrasWithoutIndex/README.md). This supplies product lifts and rejects every nongroup candidate. It proves Theorem 1. $\square$

## 4. Replacing permutation input by a normal series

*Proof of Theorem 2.* Build the membership structures for $G_j$ in descending order of $j$, starting with the identity. Keep the structures after each stage so that subsequent membership tests are queries to them, without rebuilding earlier stages.

For $G_j$ take all the nonabelian direct-product factors $G_i/G_{i+1}$ with $i\ge j$. Use as a permutation domain the disjoint union of the nonidentity elements of their individual simple factors, tagged by the layer. Conjugation by $G_j$ permutes this set because each term is normal throughout and the direct factors of a product of nonabelian simple groups are its minimal nontrivial normal subgroups. For each generator $g$ and representative $x$ of layer $i$, identify the image by testing
$$
  g x g^{-1} y^{-1}\in G_{i+1}
$$
against the representatives $y$ in that layer. These membership structures already exist since $i+1>j$. The size of the domain is at most $k$ times a logarithm of $|G|$ since every simple factor has at least two elements. Repeated trivial sections may be skipped.

The kernel of this permutation action is solvable. Intersect its elements with the given series. On a nonabelian layer an element of the kernel in $G_i$ induces the identity conjugation on $G_i/G_{i+1}$, so its own image lies in the trivial center. Thus that layer of the kernel vanishes. All other layers are abelian. Apply Theorem 1 to $G_j$ with this permutation action, and store the resulting membership structure.

There are only the written number of stages and polynomially many earlier-structure queries per stage. Importantly the final membership procedure of Section 3 uses the constructed actions directly. It does not invoke earlier membership queries recursively. This proves the claimed time bound and Theorem 2. $\square$
