# Projected Sylow subgroups outside the field characteristic

Let $k=\mathbb F_3$. Work with dense diagrams of named spaces and bounded-arity tensors, with pins and arrows permitted. Ordinary comparison has no sign constraints and reduces to ordinary tensor isomorphism (TI) by [the typed table construction](../DisconnectedStabilizersAndTensorComparison/matrix.md). Keep every diagram constraint in force. Call a subset of the vertices measured, and let
$$
 G\le\prod_i\mathrm{GL}(V_i)
$$
be the image of the ordinary self group on those vertices. We never need the kernel of this projection. Use the analogous projected comparison sets between inputs. On each measured vertex take the determinant in the given bases and identify $1,-1$ with bits $0,1$.

We prove three facts.

* Every finite matrix $\ell$-group for a fixed prime $\ell\ne3$ admits a polynomial-size equivariant set of operators spanning its represented algebra. This statement has no bound on multiplicities or irreducible degrees.
* In the [projected Sylow procedure](../ExteriorSquaresAndTensorOrientation/matrix.md) one may start outside the field characteristic with a small multiplicity condition. A bound at the start protects all subsequent steps. Over the prime two this covers a diagonal sign subgroup as soon as each coordinate character is repeated only logarithmically often.
* Given projected Sylow $2$-subgroups on both sides, the sign problem reduces to fixed-sign questions with **central Sylow $2$-subgroup in the measured image**. Only the subspaces fixed by the commutator subgroups of the supplied Sylows can still require sign queries. Nonlinear constituents contribute a computable comparison sign even at arbitrarily large multiplicity.

These are sufficient conditions and reductions. They leave open how to obtain useful subgroups in general and how to handle arbitrary rigid comparisons.

## 1. Equivariant spanning sets

**Theorem 1.** Fix a prime $\ell\ne3$. Given generators of a finite $\ell$-subgroup $D\le\mathrm{GL}(V)$, one can construct in deterministic polynomial time a set $\mathcal L(D)\subseteq k[D]\subseteq\operatorname{End}(V)$ such that
$$
 \langle\mathcal L(D)\rangle_k=k[D],\qquad
 \mathcal L(g D g^{-1})=g\mathcal L(D)g^{-1}.
$$
Here $k[D]$ denotes the image algebra, and comparison of the sets uses the same field choices in equal dimensions. In particular the normalizer modulo the centralizer acts faithfully on a set of polynomial size. No permutation representation of $D$ is required as input.

**Field choices.** Let $n=\dim V>0$, omitting zero spaces. Put $e=2$ for $\ell=2$ and $e=\operatorname{ord}_{\ell}(3)$ otherwise. Let $s$ be least with $\ell^s\ge n$ and use $F=\mathbb F_{3^{e\ell^s}}$ with a fixed $k$-basis. All $\ell$-power roots appearing as eigenvalues of elements of $D$ are in $F$, and the total number of $\ell$-power roots in $F$ is $O_\ell(n)$. Indeed if $a=v_\ell(3^e-1)$ then
$$
 v_\ell(3^{e j}-1)=a+v_\ell(j).
$$
This follows by binomial expansion, with $a\ge 2$ in the even case. For odd $\ell$ a nontrivial root of $\ell$-power order in $\mathbb F_{3^u}$ requires $e\mid u$, and for $\ell=2$ odd $u$ gives only the signs. Each eigenvalue has degree at most $n$. The field can be built by adjoining successive $\ell$-th roots of a generator of the $\ell$-part of the multiplicative group, starting in the fixed field of degree $e$. The same valuation formula gives degree $\ell$ at every step. We never enumerate the large field.

For matrix algebras we use the deterministic fixed-characteristic decomposition with explicit coordinates and lifts given in [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18). All represented group algebras here are semisimple by averaging. Start with the absolute isotypic spaces of $D$, meaning the sums of all simple summands of each type over an algebraic closure. The corresponding projectors belong to $F[D]$. Indeed Frobenius over $F$ fixes every simple type present, since the traces on group elements are fixed. To see that traces distinguish these types even in positive characteristic, extend linearly to the full represented algebra over the closure and take a matrix unit with trace one in just one simple factor. Consequently the simple factors of $F[D]$ are split matrix algebras. This also follows by observing that an extension-field factor would split into factors permuted nontrivially by Frobenius.

**A canonical subdivision.** Work first over the algebraic closure. A node of the construction is an isotypic space $W$ for the image $P$ of its setwise stabilizer in $D$, initially an absolute isotypic space for $D$. Thus
$$
 W=S\otimes M,\qquad A=\bar k[P]|_W=\operatorname{End}(S)\otimes 1_M
$$
with $S$ absolutely irreducible. The group $P$ denotes the restricted matrix group, so it acts faithfully on $S$. The tensor display is for the proof. No choice of decomposition into individual simple summands will be marked.

Inside $A$ take the span $T$ of all common eigenvectors for conjugation by the elements of $P$. A nonzero common eigenvector $X$ belongs to a character $\chi$,
$$
 gXg^{-1}=\chi(g)X \quad(g\in P).
$$
It is invertible, by invariance of its kernel on $S$, and each such eigenspace is a line since the centralizer on $S$ is scalar. Products of these lines multiply their characters. Inverses give inverse characters. Their span $T$ is a semisimple algebra. For example choose representatives over a finite splitting field for the lines, and include all their nonzero scalar multiples over that field. These matrices form a group with scalar kernel and an $\ell$-group of characters as quotient. Its order is prime to three, and its span after scalar extension is $T$.

If the nilpotency class of $P$ is at most two, every group element is a common eigenvector since commutators are central, hence scalar. Thus $T=A$. Conversely if the class is $c\ge3$, let $\gamma_j(P)$ denote the lower central series starting at $\gamma_1(P)=P$. Choose a noncentral $h\in\gamma_{c-1}(P)$, which exists because $\gamma_c(P)\ne1$. Its commutators are central, so $h\in T$. But $h$ belongs to the derived subgroup, hence every character just used kills it. It commutes with all of $T$. As $h$ is nonscalar, $Z(T)$ has dimension greater than one.

If $Z(T)$ is scalar, stop at this node. Otherwise split $W$ by the primitive idempotents of $Z(T)$. This is intrinsic under conjugation. The group $P$ permutes the idempotents transitively since a sum on any orbit commutes with $P$ in $A$. Each child is again isotypic for the restricted stabilizer. In fact on $S$ the corresponding subspace is irreducible for its stabilizer. A proper nonzero invariant subspace would have translates forming a proper nonzero invariant direct sum in $S$. The multiplicity space $M$ is unchanged. Each child projector, regarded as zero off its parent, belongs to $\bar k[D]$, by taking corners using the parent projector and the matrices of the parent stabilizer. The setwise stabilizer in $D$ of a child preserves its ancestor chain because all subdivisions are equivariant and disjoint.

**Descent and cost.** All child projectors lie in the same field $F$. The construction over the closure commutes with the ternary Frobenius $\sigma$, since $D$ consists of ternary matrices. For a parent whose orbit under $\sigma$ has length $f$, the permutation $\sigma^f$ on its children commutes with the transitive action of an $\ell$-group. The centralizer of a transitive permutation group acts freely, since a commuting permutation fixing one point fixes all points. Its order therefore divides the degree, an $\ell$-power. A child's orbit length is $f$ times an $\ell$-power. It is at most $n$ because projectors in the same orbit have disjoint images at the same depth. The initial lengths divide $e\ell^s$. By induction all lengths divide $e\ell^s$, using $\ell^s\ge n$. This proves descent, including for the projectors as operators with the other components as kernel.

At each node form its represented algebra by closing the identity and generators under linear span and products. Find the simultaneous eigenlines in it by successively intersecting with the eigenspaces of conjugation by the generators, retaining only nonzero intersections. The intermediate spaces are in direct sum, so at most $\dim A$ survive at a time. The possible eigenvalues are among the indicated $\ell$-power roots, since they are ratios of eigenvalues of restrictions of original group elements. Compute the center and its primitive idempotents by algebra decomposition. Schreier generators for the stabilizer of a child are obtained from the orbit on siblings. With a list of $h$ generators and orbit length $t$ one needs at most $th$ generators, taking one Schreier element per point and positive generator. Inverse edges give their inverses. The product of the orbit lengths on any path is at most $n$, by transitivity at each subdivision and equal dimensions of siblings. Thus the lists, depth and total node count are polynomial. One may keep the corresponding elements in the original $D$ throughout.

**Keeping the maps between leaves.** For a leaf $U$ with irreducible degree $d$ its restricted stabilizer has order $O_\ell(nd^2)$. Its class is at most two, its center consists of scalar matrices with at most $O_\ell(n)$ possibilities, and distinct cosets of the center give distinct conjugation eigenlines in an algebra of dimension $d^2$. Thus the restricted group can be listed by closing generators.

For each leaf $U$ with projector $e_U$ and each leaf $U'$ in its orbit, take every operator
$$
                     e_{U'}g e_U,\qquad g\in D,\quad gU=U'.
$$
One representative of the transport and the restricted stabilizer list suffice. Keep all $k$-coordinate matrices of these operators in the fixed basis of $F$, removing duplicates. This is $\mathcal L(D)$. All operators before taking coordinates lie in $F[D]$, so all coordinates belong to $k[D]$. Conversely every $g\in D$ is the sum over $U$ of the corresponding operators to $gU$. Taking a $k$-linear functional on $F$ sending one to one shows that $g$ belongs to the span of the coordinates. The construction is equivariant under every ternary conjugation because it takes all transports and uses no distinguished basis on a simple module. This proves the theorem.

The maps between different leaves matter. Keeping just their projectors and their internal group actions can enlarge the commutant and produce large extension fields even when the original commutant was scalar.

## 2. A monotone criterion for constructing projected Sylows

Fix $\ell\ne3$ as above. For a projected $\ell$-subgroup $D\le G$ put
$$
 E_i(D)=\operatorname{End}_{k[D]}(V_i),\qquad
 b_i(D)=\max\{\dim_k U: U\text{ a simple } E_i(D)\text{-module}\}.
$$
Take the bound zero on zero spaces. If the distinct simple $k[D]$-summands on a vertex have multiplicities $m_j$ and endomorphism fields of degrees $f_j$ over $k$, then
$$
 E_i(D)\cong\prod_j M_{m_j}(\mathbb F_{3^{f_j}}),\qquad b_i(D)=\max_j m_j f_j .
$$
In particular the degrees of the irreducible representations over their endomorphism fields need not be small.

**Monotonicity.** If $D\le S$ are $\ell$-subgroups then $b_i(S)\le b_i(D)$. Indeed the semisimple algebra $E_i(S)$ is a unital subalgebra of $E_i(D)$. The sum of one copy of every simple module for the larger algebra is faithful on the smaller algebra. Thus every simple type for the smaller algebra occurs in the restriction of some one summand, giving the bound. Conjugation leaves the parameters unchanged.

**Theorem 2.** On each side suppose a subgroup $D$ of the projected group is supplied or obtainable by ordinary TI decisions and is an $\ell$-group with every $b_i(D)\le b$. For explicit input size $N$ including any supplied generators, in deterministic time polynomial in $N+3^b$ with ordinary TI decisions one can find a projected Sylow $\ell$-subgroup on each side, the affine set of all attainable joint signs or its emptiness, and a projected comparison for any attainable vector. The seed choices need not correspond under any comparison. With $b=O(\log N)$ this gives polynomial-time Turing reductions for reversal, fixed sign, single-mode special orthogonal comparison and simultaneous special-linear comparison under the stated hypothesis.

**Recovering a subgroup containing the normalizer.** Apply Theorem 1 separately on each measured vertex to the image of $D$. Use these separate operator sets as labels. Let $K\le G$ be their setwise stabilizer, with no permutation of different vertices. Then
$$
 N_G(D)\le K,\qquad B=\ker(K\to\operatorname{Sym}(\text{labels}))
                 = G\cap\prod_i E_i(D)^\times = C_G(D).
$$
The first inclusion is enough. The algorithm does not have to enforce a common automorphism of $D$ on all vertices when matching labels.

As in [the operator-set construction, Section 3](../ExteriorSquaresAndTensorOrientation/matrix.md), make each finite label set $L$ the primitive coordinates of the algebra $k^L$ with coordinatewise multiplication. Use the bilinear map $(a,v)\mapsto\sum_{\lambda\in L}a_\lambda\lambda v$, and pin individual coordinate idempotents to prescribe partial matchings. For the self image, fix a prefix of labels pointwise and try each possible next image. Complete each feasible choice to a full permutation by extending one image at a time. The resulting polynomial list generates the whole label image by the point stabilizer chain. Cross comparisons require only one successful completion. No sign is imposed in these tests.

**Lifting a feasible label matching.** On each vertex let $\mathcal I$ be the linear space of all intertwiners of the paired lists. A positive TI answer guarantees an invertible $h\in\mathcal I$. Therefore $\mathcal I=h E_i(D)$, without requiring a known $h$. Choose a basis of $V_i$ consisting of vectors $v$ with $\dim E_i(D)v\le b$. Indeed take a complete family of orthogonal primitive diagonal idempotents of $E_i(D)$ and take a basis in each image. If $v=e v$ then $E_i(D)v$ is a quotient of the simple left ideal $E_i(D)e$.

The possible images of $v$ lie in $\mathcal I v$, of size at most $3^b$. Pin one such image after another, retaining feasibility by ordinary TI queries with the chosen full label matching and all earlier pins. This gives simultaneous measured lifts of the permutation generators and any required cross representative. To recover $B$, use the point stabilizer procedure again on the disjoint union of the vector sets $E_i(D)v$, tagged by the chosen vectors. Each is preserved under $B$ and their union contains bases. One obtains faithful permutation and matrix generators for $B$. These operations give $K$ by matrix generators, although no generators on the unmeasured vertices have been recovered.

**A permutation image with abelian kernel.** Conjugation by $K$ preserves each $E_i(D)$ since it preserves the span of the labels. In addition to the labels, act on the disjoint union of all rank-one elements in each simple factor of these algebras, embedded with zeros elsewhere. The definition is intrinsic because these elements generate minimal nonzero left ideals. In $M_m(\mathbb F_{3^f})$ the list is obtained from outer products of nonzero columns and rows and has size at most $3^{2mf}$. The elements span the whole factor over $k$. Write $\rho$ for this joint permutation action. Then
$$
 C=\ker\rho = B\cap\prod_i Z(E_i(D))^\times .
$$
In particular $C$ is abelian. To obtain generators use the faithful permutation action of $B$ above together with the action on the new lists, and take the pointwise stabilizer of the new lists. The vector action recovers the matrices. All permutation chains here have degree polynomial in $N+3^b$.

**Finding a Sylow subgroup.** Take a Sylow $\ell$-subgroup $R$ of $\rho(K)$ by [Kantor's theorem](https://www.sciencedirect.com/science/article/pii/0022000085900522). Lift it through $C$ as follows. The ambient cyclic field-unit coordinates for $C$ have individual orders at most $3^b$, so generators, coordinates and prime-power decompositions in each field can even be found by listing its units. Split $C=C_\ell\times C_{\ell'}$ by powering the generators. One may use the least common multiple of the coordinate orders for this purpose, whose bit length is polynomial.

Modulo $C_\ell$ a section over $R$ exists, since a Sylow $\ell$-subgroup of the preimage maps isomorphically onto $R$ in this quotient. To construct it take generators from the orbit transversals of a point stabilizer chain of $R$, with matrix lifts in $K$. Sifting in $\rho(K)$ with straight-line programs gives these lifts. Use the presentation by rewriting a generator from the current or a deeper level, or its inverse, times a current transversal representative into a representative followed by a sifted word at deeper levels. These polynomially many relations present $R$, since they reduce every word to one representative per level and the resulting order bound is exact.

Correct each lift on the left by an unknown product of generators of $C_{\ell'}$. The relations modulo $C_\ell$ become linear congruences on the exponents. Indeed the uncorrected relator evaluates in $C$ and its complementary projection gives the constant term. Each correction enters conjugated by an uncorrected prefix, with inverses handled by moving the correction through the inverse lift. Other corrections do not affect conjugation on the abelian kernel. Evaluate coefficients in the cyclic coordinates above. Solve the system by prime powers, scaling lower-modulus rows to a common prime power, using least-valuation pivots to diagonalize and combining solutions by the Chinese remainder theorem. This is polynomial even when the product of the individual orders is large. The corrected lifts together with $C_\ell$ generate a Sylow $\ell$-subgroup $S$ of $K$, of order $|R||C_\ell|$. This is the abelian-kernel case of [the lifting argument in Sections 4 and 6](../ExteriorSquaresAndTensorOrientation/matrix.md).

**Growth and termination.** Compare $|S|$ with $|D|$. At the initial step an exact order of $D$ need not be given. The restriction of $\rho$ to the known generators gives $|\rho(D)|$. To find the kernel $D\cap C$ take lifts of transversal generators of $\rho(D)$ as words in the given generators of $D$. Evaluate the above presentation relators on these lifts and adjoin the discrepancies between each original generator and the lift of its sifted image word. Their normal closure in $D$ is the kernel, by the presentation. They lie in $C\cap D\subseteq Z(D)$, so already generate that kernel without further conjugation. The order of this subgroup of a product of cyclic $\ell$-groups is obtained by the same elementary divisor operations, embedding the coordinates into cyclic groups of a common maximum $\ell$-power order. For subsequent steps the previous value of $|S|$ is available.

If $|S|=|D|$, then $D$ is Sylow in $G$. Otherwise a larger $\ell$-subgroup containing $D$ would have a strictly larger normalizer of $D$ inside it, hence inside $K$. This normalizer property follows by counting fixed cosets of $D$ modulo $\ell$. If $|S|>|D|$, replace $D$ by $S$. Because $S$ contains a $K$-conjugate of $D$, monotonicity protects the initial bound on every later commutant. Strict growth can occur only polynomially many times by the logarithm of the ambient group order.

**Comparison.** At termination align the two final sets of labels by the same TI procedure. For a projected comparison $g$ the source Sylow transported by $g$ and the chosen target Sylow $Q$ have the same image under the joint sign map $\delta$, since a Sylow maps onto a Sylow of the image and the image is abelian. Thus both are Sylow in $(\ker\delta)Q$ inside the target self group. Conjugate in that group and discard a left factor in $Q$. This matches the two Sylows without changing any sign. In particular matching the labels retains all attainable signs. The sign bits of a lifted label comparison plus the span of the bits of generators of the final source $K$ therefore give the whole answer. Products realizing each bit vector are determined by binary linear algebra. This proves Theorem 2.

### Seeds from the input

On each measured vertex choose a direct-sum decomposition into blocks of dimension at most $c$. Mark the set of block projectors on each vertex by the coordinate algebra construction. The projected block-permuting subgroup acts faithfully on the tagged union of all vectors in the blocks, allowing blocks of equal size to be permuted. Require a particular block match by pinning the corresponding algebra idempotent, and a vector match by a pin on the original vertex. Equivalently use the disjoint union of the nonzero vectors, since each determines its own block. The point stabilizer procedure obtains the projected subgroup as a permutation group with matrix generators in time polynomial in $N+3^c$. A Sylow subgroup of this group is a valid seed. This method does not impose block requirements on unmeasured vertices.

At $\ell=2$ one may more simply fix every basis line separately. This yields the projected diagonal signs, computable by the same tests. For this seed the parameter $b_i$ is the largest number of basis vectors carrying identical sign characters, tested on the generator list. Independent signs are unnecessary. For example, on $m$ coordinates the even diagonal sign group already has distinct coordinate characters for $m\ge3$. A larger seed from the block procedure can only improve this sufficient condition if the decompositions use those coordinates. Indeed the larger subgroup contains the diagonal signs, and a Sylow $2$-subgroup of it contains a conjugate of those signs.

As a concrete family take the three copies of a vertex set used in [the graph construction, Section 7](../ExteriorSquaresAndTensorOrientation/matrix.md). The independent triples of signs constrained to product one have distinct characters, so $b=1$ works without separately finding labels from tensor-product multiplicity spaces. The same bound survives arbitrary extra constraints preserving that diagonal subgroup.

## 3. Arbitrary multiplicities with supplied Sylow subgroups

Here the projected Sylow $2$-subgroups $P,Q$ on the two sides are supplied by generators or otherwise accessible. Drop all multiplicity bounds. In the self problem the answer is already given by $\delta(P)$, since a $2$-group image is covered by every Sylow $2$-subgroup. The issue in the cross problem is locating the affine translate.

**Theorem 3.** With ordinary TI decisions one can reduce the remaining sign problem to polynomially many fixed-sign questions with central projected Sylow $2$-subgroup. On each measured vertex only
$$
                  U_i=V_i^{[P,P]}
$$
on the source, and the corresponding target space, need be measured in those questions. For a measured vertex carrying a preserved nonsingular symmetric form one can instead take
$$
                  U_i=V_i^{\Phi(P)},\qquad
                  \Phi(P)=P^2[P,P],
$$
where $P^2$ is generated by squares. Equivalently retain only the sum of the one-dimensional ternary sign spaces, including the trivial character, with their full multiplicities. If their multiplicities on each such orthogonal vertex are logarithmic, and $m_j f_j$ is logarithmic on every remaining linear type on other measured vertices, ordinary TI alone suffices. There are no restrictions on the other multiplicities.

**Proof.** First obtain any feasible complete matching of the individual label sets from Theorem 1 by ordinary TI. Failure proves emptiness by Sylow alignment. Freeze this matching by naming the individual matched operators. It need not align the groups themselves. The new projected source self group is
$$
                        B=C_G(P).
$$
Every $2$-subgroup of $B$ commutes with $P$ and therefore generates a $2$-group together with $P$. By maximality it lies in $P$. Consequently $Z(P)$ is the unique Sylow $2$-subgroup of $B$ and is central there. The same conclusion holds on the target. This argument concerns the image, with no claim on unmeasured automorphisms.

A fixed matching can discard some signs, so we do not use the sign image of the restricted comparisons as the answer. Write $S=\delta(P)$, known from the supplied generators. For any one comparison $g$ with the frozen matching the original answer is $\delta(g)+S$. It suffices to evaluate the functionals in a binary basis of $S^\perp$ on that matching. Each requested product is constant across all of its comparisons. Each such product is itself a single determinant on a direct sum of the indicated spaces.

### Computing the contribution of nonlinear types

At a measured vertex put $A=k[P]$ for the represented algebra. The frozen labels span $A$ and their matching gives an algebra isomorphism $\alpha$ to the target algebra by linear extension. This is well defined since an actual comparison exists. Write its source factors as $M_{d_j}(F_j)$ with $F_j$ a finite extension of $k$. Separate the factors with $d_j=1$ from those with $d_j>1$. This split is transported by $\alpha$. The first part is exactly the space fixed by $[P,P]$. Indeed the linear characters are exactly the absolute irreducibles factoring through the abelianization. The description by simple factors computes this space without requiring a group presentation.

Every $d_j>1$ is even. On the corresponding absolute simple the image is a nonabelian $2$-group. The last nontrivial term of its lower central series supplies a nonidentity central commutator-subgroup element. It is a scalar of even order on the simple, and has determinant one there. Thus the dimension is even. On the isotypic block with multiplicity $m_j$, an invertible linear map commuting with $A$ has determinant
$$
              \operatorname{Norm}_{F_j/k}(\det_{F_j} h_j)^{d_j},
              \qquad h_j\in\mathrm{GL}_{m_j}(F_j).
$$
This is one for every nonlinear factor. Therefore every invertible $\alpha$-intertwiner on the sum of nonlinear factors has the same determinant in any chosen source and target frames.

Construct a reference intertwiner there by taking matrix units of each factor, transporting them and their center coordinates by $\alpha$, and choosing bases over the matching centers on the two images of the first diagonal unit. Extend the matched bases by the matrix units in the first column. The resulting map intertwines the whole factor. Its determinant gives the contribution even though this auxiliary linear map need not respect the remaining tensor data.

### Further cancellation for a symmetric form

Let $\ast$ be the adjoint involution. The algebra $A$ is stable under it since group elements have adjoints equal to their inverses. The isomorphism $\alpha$ respects adjoints by feasibility. The nonlinear sum is preserved by the involution on central idempotents, hence is nonsingular and orthogonal to its complement. On the linear factors retain just the factors with $F_j=k$. They give the sign spaces, since $k^\times=\{1,-1\}$. Their sum is the fixed space of $\Phi(P)$ by the elementary abelian quotient. Its complementary sum $W$ within the linear factors is nonsingular.

On $W$ one can find an invertible skew-adjoint central element $z$ of the restricted algebra. On a pair of exchanged field factors use the difference of their identity idempotents. On a fixed field factor of degree greater than one the involution is nonidentity, since otherwise each image of a group element would equal its inverse, and these signs could not span the field. Choose an element $a$ with $a\ne a^\ast$ by inspecting a basis and use $a-a^\ast$. Sum these choices. The alternating forms
$$
        (v,w)\mapsto\langle zv,w\rangle,\qquad
        (v',w')\mapsto\langle\alpha(z)v',w'\rangle'
$$
are nonsingular on the corresponding spaces and matched by every frozen comparison. Thus in chosen frames the determinant contribution is the source Pfaffian divided by the target Pfaffian. This uses the integral Pfaffian congruence identity, valid in odd characteristic. For a zero summand take contribution one.

### Remaining queries

Mark the remaining summands by inclusions and use their actual restricted maps. In adapted frames the determinant of the original map is the product of the calculated contributions and the remaining determinants, multiplied by $\det S_y/\det S_x$ for the target and source adapted basis matrices in the input coordinates. All prescribed bits for the remaining products are consequently known. The fixed-sign promise holds by construction. Images of a central Sylow subgroup under any further projection remain central Sylow subgroups. For a product measured on a direct sum, preserve its full summand data.

Under the logarithmic condition, each remaining block has dimension $m_j f_j=O(\log N)$ since $d_j=1$. The frozen matching identifies these individual blocks. Obtain one simultaneous choice of all their maps by successively pinning vector images as in Section 2, keeping every original constraint. This evaluates all the requested signs without any fixed-sign oracle. This proves Theorem 3.

**Odd primes and orthogonal comparison.** There is a related conclusion for a fixed odd $\ell\ne3$ with accessible projected Sylow $\ell$-subgroups. On an orthogonal vertex only $V^P$ remains. For each nontrivial absolute simple, its image is an $\ell$-group with a nonidentity central scalar of odd order. The simple cannot be self-dual, since this scalar differs from its inverse. Thus on every nontrivial rational central factor either its identity idempotent is exchanged with another or the adjoint acts nontrivially on its center. Indeed an involution fixing the center pointwise would fix each absolute central idempotent after scalar extension and would identify its simple type with the dual. The same skew-adjoint construction yields the Pfaffian contribution on the entire nontrivial sum.

Here one must keep the setwise matching permutations in the sign calculation because an odd Sylow does not realize the self signs. Obtain generators of the label image by prefix tests. For each generator and one cross matching, the nontrivial contribution is known as above. If every fixed space has logarithmic dimension, complete one feasible map there by ordinary TI pins for each of these matchings. For the pointwise label kernel recover its permutation image on the union of vectors of the fixed spaces by the same prefix tests. Its nontrivial summands contribute one in the self case with identical frames. These data give the full sign image of the setwise subgroup and one cross translate. Sylow alignment proves completeness. This applies when every measured vertex is orthogonal, with no assumption on unmeasured vertices.

## 4. Boundaries and examples

An arbitrary number of copies of the two-dimensional signed permutation representation of the dihedral group of order eight has zero commutator-fixed space. Indeed the central commutator acts as $-1$. If the projected Sylow $2$-action is this repeated representation, Section 3 recovers the comparison sign with no multiplicity bound. The centralizing group on the multiplicity space could be very large, but its action on the full measured space has determinant one. Likewise for an orthogonal vertex with a cyclic Sylow action through repeated irreducible order-four rotations, the commutator-fixed space is the entire vertex while the Frattini-fixed space is zero. In this case the skew-adjoint operator gives the missing sign directly.

In contrast, on a large rigid measured vertex the only seed is trivial. Its multiplicity bound is the entire dimension and the reduced space in Theorem 3 is the same vertex. More generally an odd-order projected self group already has central trivial Sylow $2$-subgroup. The existence of the operator sets in Theorem 1 supplies neither a nontrivial starting subgroup nor a way of choosing an unrestricted rigid transporter. The general SL-to-GL reduction remains open.
