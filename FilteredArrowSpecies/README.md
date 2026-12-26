# Canonical algebras from filtered arrows over residue fields

Let $A$ be a finite-dimensional associative unital algebra given **only by structure constants** over a coordinatized finite field $F$ of order $q$. We give polynomial-time classification results allowing nonsplit residue fields, arbitrary matrix sizes in the semisimple quotient and unbounded arrow multiplicities. Multiplicity is charged within a single intrinsic filtration layer and a single simple coefficient component.

## 1. Parameters and theorem

Write
$$
 A/J\simeq\prod_i M_{m_i}(K_i),\qquad [K_i:F]=s_i,\qquad J=\operatorname{rad} A .
$$
Choose matrix-unit lifts and field lifts. Take the first diagonal unit $e_i$ of each factor, $e=\sum_i e_i$, and write $C=eAe$, $L=eJe$, $E=\bigoplus_i K_i\subseteq C$. Use the vertices $i$ colored by $(m_i,s_i)$. The arrow bimodules are
$$
 X_{ij}=e_i(L/L^2)e_j,\qquad D_{ij}=K_i\otimes_F K_j .
$$
An arrow bimodule is a module over the commutative product of fields $D_{ij}$ by left and right multiplication. Draw a directed edge if $X_{ij}\ne0$. Let $\Delta$ be the maximum degree of the underlying simple undirected graph, ignoring loops.

The following deterministic intrinsic flag is one possible choice. Put $L^0=C$. For $0\le a,b\le\dim C+1$ take the images in $X_{ij}$ of
$$
 \{x\in e_i L e_j : L^a x L^b=0\}.
$$
Use lexicographic order of the pairs. Start with $0\subseteq X_{ij}$ and refine the first gap $U\subsetneq V$ in the current chain admitting a test space $T$ with
$$
 U\subsetneq U+(V\cap T)\subsetneq V .
$$
Insert this intermediate space for the first such $T$ and repeat until stable. For zero spaces take the empty list of layers. Every test and inserted subspace is a $D_{ij}$-submodule. Computing the products, kernels, sums and intersections takes polynomial time. Any fixed polynomial-time isomorphism-equivariant rule producing such bimodule flags can be substituted.

Each successive layer decomposes under $D_{ij}$ into vector spaces over its field factors $H$. Write $w$ for the maximum dimension of one of these spaces **over its own $H$**, with empty maximum zero. Set $s=\max_i s_i$. Treat the zero algebra directly.

**Theorem 1.** For bounded $s,\Delta,w$ over each fixed finite field there is deterministic polynomial-time canonization of $A$, with isomorphisms to the canonical form and generators of the full automorphism group. If $w\le1$ the time bound is polynomial in $q$ and the input length for fixed $s,\Delta$, uniformly in the field. No bound is required on the $m_i$, the dimensions of the $X_{ij}$, the number of filtration layers, the nilpotency index or the sizes of higher products.

The same conclusions hold for a bounded tuple passing the bounded-class closure condition of [bounded degree algebras, Section 6](../BoundedDegreeAlgebras/README.md) on each weak component, with the edge labels of Section 4 below. This includes components with a directed root and bounded outgoing degree but unrestricted incoming degree.

We give the elementary algebra preparation in some detail to specify the input model. For general background on structure algorithms see [Rónyai, Computing the structure of finite algebras](https://www.sciencedirect.com/science/article/pii/S074771710880017X).

## 2. Obtaining a quotient presentation

**Lemma 2.** From a table over $F$ one may obtain explicit matrix factors over based finite extensions for the quotient by the radical in deterministic time polynomial in $q$ and the written input length. The resulting bases need not be canonical.

*Proof.* Act by the left regular representation, faithful by the identity. Apply the determinant-coefficient radical extraction of [optimal factor images, Theorem 1](../OptimalFactorImages/README.md) to this algebra of matrices. That argument starts with a unital matrix algebra and needs no group for the radical step. Take the quotient, then split its center by $z^q=z$. This subspace is a product of independent copies of $F$, one per field factor of the center. Successive eigenspace splitting for a basis on the quotient gives the individual simple ideals. Use Artin–Wedderburn and the finite division ring theorem. Each simple ideal $B$ is a full matrix algebra over its computed center $K$. We explain how to obtain the matrices.

We will use deterministic factorization of polynomials over any explicitly based extension $M$ of $F$ at cost polynomial in $q,[M:F]$ and the polynomial degree. For a square-free polynomial the quotient algebra is a product of finite fields. Compute its $q$-Frobenius fixed space by $F$-linear equations and split by greatest common divisors with $z-a$ for a basis of that space and $a\in F$. This separates every irreducible factor because the fixed space gives all tuples from $F$. For repeated factors first split off a proper nonconstant greatest common divisor with the derivative when available, recurring on it and the complementary quotient. If the derivative vanishes take a characteristic root of the polynomial using inverse Frobenius on coefficients. This proves the required bound by degree decrease and additivity at splits.

We record a field operation required below. Given a finite field tower $F\subseteq K\subseteq T$ in based coordinates, one can find a preimage of any nonzero $b\in K$ under the norm $T^\times\to K^\times$ in time polynomial in $q$ and the degrees. Factor $[T:K]$ by trial division and take a tower of prime-degree steps using Frobenius fixed spaces for intermediate fields. By norm transitivity it suffices to handle $T/M$ of prime degree $r$, with target $b\in M^\times$. If $r$ does not divide $|M|-1$, take an $r$th root in $M$ by polynomial factorization. Otherwise find a nonidentity $r$th root of unity in $T$ and repeatedly take $r$th roots there while possible. The final element $u$ has maximal $r$-power order in $T^\times$ by cyclicity. There are at most $\log_2 |T|$ steps. Its norm has maximal $r$-power order in $M^\times$ since the norm exponent is $(|T|-1)/(|M|-1)$. Thus one of
$$
 b/\operatorname{Norm}(u)^i,\qquad 0\le i<r,
$$
has an $r$th root $v$ in $M$. Then $v u^i$ has norm $b$. All powers here use repeated squaring.

Now let $B\simeq M_n(K)$ in unknown coordinates. If $n=1$ it is already the center. Otherwise find a nonzero singular element as follows. Start with the subfield $T=K$ of $B$. While its centralizer in $B$ is larger than $T$, choose a commuting element $x$ outside $T$ and compute its minimal polynomial over $T$ by linear dependence. If this polynomial is reducible, a proper factor evaluated at $x$ is nonzero and is killed by the nonzero complementary factor, giving the desired singular element. If irreducible, replace $T$ by $T[x]$, strictly increasing the degree.

If the centralizer becomes $T$ itself, the abstract natural $K$-space of dimension $n$ is one-dimensional over $T$, since the centralizer is its algebra of $T$-linear endomorphisms. Hence $[T:K]=n$. For $\sigma(z)=z^{|K|}$ solve
$$
 y z=\sigma(z)y\qquad(z\in T)
$$
for nonzero $y\in B$ by testing a basis. In the abstract natural module identified with $T$, these maps are precisely $z\mapsto c\,\sigma(z)$, so nonzero solutions exist and are invertible. In particular $y^n=a\in K^\times$. Multiply $y$ on the left by an element of norm $a^{-1}$ to get $y'$ with $(y')^n=1$. The matrix $y'-1$ is nonzero and singular. Indeed $1,y',\ldots,(y')^{n-1}$ are independent over $T$ since a dependence would give a nonzero polynomial $\sum_{i<n}c_i z^{|K|^i}$ vanishing on $T$ despite having smaller degree than $|T|$. Thus the geometric sum of these powers is nonzero and killed by $y'-1$.

For a nonzero singular $x$ solve $xyx=x$ by linear equations. A solution exists by taking an inverse on a complement of the kernel and extending from the image. Then $xy$ is a nonzero proper idempotent. Continue in its corner until reaching a primitive idempotent $f$, decreasing the matrix degree at each step. Identify the center in each corner by scalar restriction. The left action of the original $B$ on $Bf$ over $K$ now gives the required full matrix presentation by choosing a $K$-basis. Every operation above has polynomial cost in the stated parameters. $\square$

## 3. Systems of lifts

Use the reduction in [radical corner canonization, Section 2](../RadicalCornerCanonization/README.md). For bounded $s$ fix a field model of every required degree, using enumeration in time polynomial in $q$ for these degrees. Convert the quotient centers to the common models by finding roots of their defining polynomials.

For clarity, lift complementary diagonal idempotents by repeated application of $x\mapsto3x^2-2x^3$ in complementary corners, which squares the ideal order of the idempotence error while keeping the residue. For each vertex lift opposite matrix units $u_{ia},v_{ia}$ between the first and the $a$th diagonal corner. Correct $v_{ia}$ on the left by $(v_{ia}u_{ia})^{-1}$ in the first corner so $v_{ia}u_{ia}=e_i$. The opposite product is then an idempotent invertible in its own corner and equals that corner's identity. The products $u_{ia}v_{ib}$ form the required matrix units. Lift a generator of $K_i$ inside the first corner by Newton correction for its separable minimal polynomial. Its derivative is a unit and all expressions commute as functions of one element.

Two such systems over identical quotient choices are conjugate by a unit in $1+J$. For two field embeddings $\phi_i,\phi_i'$ in the two first corners, the average
$$
 t_i=|K_i^\times|^{-1}\sum_{z\in K_i^\times}
             \phi_i'(z)\phi_i(z^{-1})
$$
reduces to the first diagonal idempotent and intertwines the field actions by reindexing. Then $\sum_{i,a}u'_{ia}t_i v_{ia}$ reduces to one and intertwines the systems. The sum costs polynomial time in $q$ for bounded $s$.

A quotient isomorphism consists of permutations preserving $(m_i,s_i)$, field identifications by Frobenius powers and inner matrix changes. Indeed after the center is identified, any transported matrix units can be put in standard form by transporting a basis of the first diagonal line by the first-column units. Quotient units lift to units of $A$. Thus, up to inner adjustments, it suffices to compare the corners $C$ with the named field system, allowing the indicated permutations and field powers. Recover $A$ by $m_i$ by $m_j$ rectangular copies of each $e_iCe_j$ with contraction of matrix indices. Products, radical powers and their endpoint decompositions correspond. This also proves invariance of the flags and the stated parameters under changes of lifts.

## 4. Encoding the permitted actions on the arrow layers

Since $D_{ij}$ is a tensor product of finite separable fields, it is a product of fields. Explicitly write one field by a separable polynomial and factor over the other. Its total dimension is at most $s^2$ over $F$. For every arrow layer use the sorted list of pairs
$$
 ([H:F],\ \dim_H U_H)
$$
for its nonzero components $U_H$ over the individual field factors $H$. The ordered sequence of these lists is the label of the directed edge, empty for an absent arrow. Include loops. A vertex and field movement induces an $F$-algebra isomorphism between the corresponding $D_{ij}$. It permutes their primitive idempotents and gives a field isomorphism on matched factors. Hence it preserves these labels, and on each matched layer component acts semilinearly over its field.

Use the marked quiver procedure of [bounded degree algebras, Lemma 6](../BoundedDegreeAlgebras/README.md) with these labels. The proof there uses the incidence labels only by writing them in binary in fixed coordinates. Here one can sort the list of distinct labels appearing in the input, keep the sorted list itself in the code and use binary indices in the incidence vectors. This is equivariant, and the written length is polynomial even with unbounded flag lengths. The empty label is distinguished. With a passing tuple and class bound $d\ge2$ the full residual vertex group $B$ has all its nonabelian simple composition factors of order at most $d!$ and every prime divisor at most $d$. For maximum degree $\Delta$ it suffices to take $d=\max(2,\Delta-1)$ and an ordered edge in each nonsingleton component, as proved there. For directed reachability one takes the root and a class bound at least the outgoing degree. Fix generators deterministically on the canonical marked quiver.

Choose model coordinates on the vertex fields, and within every layer identify each $H$ with the fixed field model of its degree. Split the arrow flags linearly within the endpoints. Let $X=L/L^2$. On $E\oplus X$ use the following ambient group.

- The vertex permutations come from $B$ and are simultaneous everywhere. Match equal positions in the sorted layer lists for the basic lifts.
- On the fields in $E$ allow arbitrary powers of the $q$-Frobenius within each vertex.
- In each arrow layer independently permit permutations among components of identical displayed pair, and arbitrary semilinear maps on these components in the respective field models.
- On the full $X$ allow all endpoint-preserving flag shears acting trivially on the individual layers.

The last transformations are generated by elementary off-diagonal additions over a prime-field basis. All the other generators are available explicitly. In particular $\Gamma\mathrm L_u(H)$ is generated by $\mathrm{GL}_u(H)$ and the coordinatewise $q$-Frobenius. There are at most $s^2$ components in a single layer.

The independence of the field twists in different places enlarges the ambient group. All genuine isomorphisms of the corner with its field system are included. The final multiplication comparison imposes the required compatibility with the field actions, including any correlations lost in forming the sorted layer lists.

### Group estimates

Let $v$ denote the vertex count of the component under consideration. Set
$$
 D_v=\prod_{p\le d,\ p\ {\rm prime}} p^{\lfloor\log_p v\rfloor}.
$$
Each vertex permutation has order dividing $D_v$ by its cycles. Choose an integer $M$ divisible by all integers $1,\ldots,s$, by $(s^2)!$ and by the orders
$$
 |\Gamma\mathrm L_u(\mathbb F_{q^a})|,\qquad
                 1\le a\le s^2,\quad 1\le u\le w.
$$
For example take the product of the listed positive integers and orders. After raising a group element to $D_v$ the endpoints are fixed. A further power $M$ fixes the field system pointwise and kills all component permutations. Raising by $M$ again kills the remaining diagonal component maps. The kernel on these data is a flag shear group of $\ell$-power order, where $\ell$ is the characteristic. Thus
$$
 m=(D_v M^2)_{\ell'}
$$
is divisible by the prime-to-$\ell$ part of every element order. Here the subscript removes all factors of $\ell$. In the fixed-field regime $M$ is bounded. For $w\le1$ the semilinear orders in the list are $a(q^a-1)$, so $M$ is polynomial in $q$ for bounded $s$.

All nonabelian composition factors have bounded order by the extension and subgroup properties of [bounded degree algebras, Section 1](../BoundedDegreeAlgebras/README.md). For fixed $q,s,w,d$ this follows from the component orders, the bounded within-layer symmetric groups, the vertex bound and the shear kernel. For $w\le1$ each semilinear component group is solvable, being a scalar group extended by a cyclic group. Thus the composition factor bound is independent of $q$ in that case.

Use the permutation action on the vertices and all the individual vertex-field and layer-component nonzero vector sets, as a disjoint union with occurrence labels. Its size is polynomial in the claimed bounds and its kernel acts trivially on every layer. In forming an invariant flag on $X$ combine equal layer positions over endpoint pairs with the same edge label, choosing an order of labels, so vertex movements preserve every step. Within a layer take the entire sum over the matching pairs and components. This gives the faithful matrix and auxiliary permutation data required by [bounded degree algebras, Theorem 2](../BoundedDegreeAlgebras/README.md).

## 5. Recovering the multiplication

Write $X_a=L^a/L^{a+1}$ for $a\ge1$. Align $E,X_1$ as in Section 4. For each $a\ge2$ normalize the kernel of the surjective product
$$
 X_{a-1}\otimes_F X_1\longrightarrow X_a
$$
by the group theorem just cited and retain the full target stabilizer. Model the new layer by the normalized quotient. These are $F$-tensor products, so no field action agreement between the two multipliers is assumed during the normalization. The maps are well defined by the radical powers, and the model inherits its endpoints from the outer endpoints. Every remaining equivalence acts on the new space by the forced quotient action.

Use endpoint sections and the named field summand to identify $C$ with $E\oplus\bigoplus_{a\ge1}X_a$ linearly. Add to the residual diagonal group all strictly power-raising corrections within endpoint pairs, taking the identity on $E$. They form a normal $\ell$-group, so the earlier prime-to-$\ell$ order bound and composition factor bound persist. To check the faithful group input convention, keep the same auxiliary permutation action and refine the radical power flag. On $X_1$ use the flags of Section 4. On $X_a$ use the flag induced from the lexicographic tensor flag of $X_{a-1}\otimes_F X_1$ by projection. The permutation kernel acts trivially on all successive factors by induction. These flags can be written with polynomially many nonrepeated subspaces since the two spaces at each step have dimension at most $\dim C$. On the whole algebra the strictly power-raising corrections are trivial on the power quotients. This verifies the group convention even when the arrow shear kernel acts nontrivially on the higher layers themselves.

Apply vector canonization to the full multiplication tensor over $F$. Every genuine comparison after the system adjustment has an allowed vertex and field movement and an allowed arrow movement. Its higher actions respect all the normalized kernels, and the discrepancy is one of the permitted corrections. Conversely a movement transporting the multiplication is a corner isomorphism carrying the vertex fields by the recorded identifications. This tests all the field compatibilities. Thus the returned table, witness and system stabilizer classify the marked corner exactly.

Minimize over the bounded passing tuples per weak component and take the winning cosets to restore all system-preserving symmetries. Every isomorphism pulls the selected tuple back to a passing tuple. The components are direct factors since successive radical quotients are spanned by products of arrows and no path crosses components. Sort the components and include swaps of identical canonical copies. Reassemble the rectangular matrix indices as in Section 3, lifting the system generators by the same rule. Finally include inner actions from general linear generators of the quotient matrix factors and $1+x$ on lifts of prime-field bases of all positive radical powers modulo the next. The latter generate $1+J$ by successive cancellation. The system comparison of Section 3 now proves completeness for the unmarked table. All steps satisfy the stated bound. $\square$

## 6. A family with unbounded arrow multiplicity

Let $K/F$ have fixed degree and use the local $K$-algebra with basis $1$ and $x_i^j$ for $1\le i\le r$, $1\le j\le i$. Use truncated polynomial multiplication on each branch and zero products between different branches. The radical consists of the positive powers. The arrow space has $K$-basis given by all $x_i$ modulo the square, so its dimension over $F$ grows without bound.

For each test $(a,b)$ the surviving classes in the annihilator image are exactly the span of the $x_i$ with $i\le a+b$. Indeed multiplying on either side within branch $i$ by the indicated powers detects the linear coefficient whenever $1+a+b\le i$. Higher terms cannot cancel this coefficient. All these nested spaces occur, so every flag layer is a single $K$-line, with $K\otimes_F K$ acting through multiplication into $K$. Thus $w=1$. Arbitrarily large full matrix algebras over these examples still have the same measured width. Both the matrix size and total tangent dimension can therefore increase at fixed width.
