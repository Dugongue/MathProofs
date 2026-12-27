# Entire homotopy fibres of smooth six-manifolds

## The main theorems

Write $\mathcal C$ for closed smooth oriented simply connected stably parallelizable six-manifolds with torsion-free integral homology and $b_3=0$. Their cup forms are the integral symmetric trilinear forms
$$
C_M(x,y,z)=\langle xyz,[M]\rangle,\qquad x,y,z\in H^2(M;\mathbb Z).
$$

**Theorem 1.** For $M,N\in\mathcal C$ and any prime $p$, the following conditions are equivalent.

1. The homotopy $p$-completions of $M$ and $N$ are equivalent.
2. The graded cohomology rings over $\mathbb Z_p$ are isomorphic.
3. The cup forms are similar over $\mathbb Z_p$ by an invertible integral $p$-adic matrix and a unit multiplier.

The whole fibre of the tuple of completions of $M$, taken among **all simply connected finite CW complexes up to integral homotopy equivalence**, is in bijection with the integral similarity classes of symmetric trilinear forms locally similar to $C_M$ over $\mathbb Z_p$ for every prime. Every type in the fibre has a representative in $\mathcal C$, unique up to diffeomorphism within $\mathcal C$. Orientations are forgotten in this last statement.

The implication from cup forms to completions uses a different argument from adelic mixing. We construct maps to individual stages of the completion tower by surgery and compactness. Only integral surgery and Wall's ordinary integral classification enter the construction.

**Theorem 2.** Every nonzero finite abelian group $A$ indexes such an entire integral homotopy fibre. Its smooth representatives $M_a$ have pairwise incomparable domination types. No map between distinct representatives has nonzero degree. In particular all the integral types stay distinct up to rational homotopy. The family can have arbitrarily large $b_2$.

For every subgroup $D\le A$, one may arrange simultaneously that the least number field degree making the cohomology algebras of all members of $D$ isomorphic is $|D|$, the least Galois degree is $|D|\varphi(\exp D)$, and these divide all corresponding degrees. Fields attaining the ordinary minima realize the entire subgroup lattice by composita and intersections. More generally all the filtered costs of the subgroup splitting theorem cited in Section 4 apply, with exactly its extension-field tests. Here degrees of coefficient extensions are separate from degrees of continuous maps.

## 1. Integral realization

We use C. T. C. Wall, *Classification problems in differential topology. V. On certain 6-manifolds*, Inventiones Mathematicae **1** (1966), 355–374, Theorem 5. In the simply connected spin case with free homology, zero middle Betti number and first Pontryagin class zero, a symmetric integral trilinear form $C$ on a finite free group occurs precisely under the congruences
$$
 C(x,x,y)\equiv C(x,y,y)\pmod2,\qquad
 C(x,x,x)\equiv0\pmod6
$$
for every $x,y$. The oriented diffeomorphism class is determined by the form up to isometry. In this range spin and $p_1=0$ imply stable parallelizability. Indeed the map $B\mathrm{Spin}\to K(\mathbb Z,4)$ given by the half Pontryagin class is an isomorphism on homotopy through degree six by Bott periodicity and the degree-four generator computation, and $H^4$ has no two-torsion. The converse is immediate.

The graded ring of a member of $\mathcal C$ is determined by the form, by identifying degree four with the dual of degree two using the orientation. This works over the integers and the $p$-adic integers. The top generator can change by a unit, giving the similarity convention. Homotopy completion determines the finite prime-power cohomology rings and thus their inverse limit, proving the easy implications.

## 2. From a local similarity to a completion equivalence

Suppose $X,Y$ belong to $\mathcal C$, and write $L_X,L_Y$ for their integral degree-two cohomology groups. Assume
$$
 C_X=t\,U^*C_Y,\qquad U:L_X\otimes\mathbb Z_p\longrightarrow L_Y\otimes\mathbb Z_p
$$
with $U$ invertible and $t\in\mathbb Z_p^\times$.

First let $j:Y\to T$ be a based map to a connected space with $\pi_2T$ killed by $p^k$ for some $k\ge1$. Suppose $u\in H^6(T;\mathbb F_p)$ pulls back nontrivially. We claim there is a map $X\to T$ also pulling $u$ back nontrivially.

Choose a positive integer $m$ and an integral matrix $B:L_X\to L_Y$ approximating $t,U$ respectively modulo $p^{3k+2}$. Then
$$
 C'=(C_X-mB^*C_Y)/p^{3k}
$$
is integral and satisfies Wall's two congruences. Indeed the numerator satisfies both by additivity. Dividing by $p^{3k}$ preserves their parts prime to $p$, and every coefficient of the quotient is still divisible by $p^2$. Choose $Z\in\mathcal C$ realizing $C'$ on $L_X$.

Form $V$ by connected sum of $m$ copies of $Y$ and one of $Z$, and map it to $T$ by pinching, using $j$ on each $Y$ and the constant map on $Z$. Retain in $H^2(V;\mathbb Z)$ the sublattice
$$
 x\longmapsto (Bx,\ldots,Bx,p^kx).
$$
It is primitive since the matrix has full column rank modulo every prime, by its first block at $p$ and its last block elsewhere. Its cup form is exactly $C_X$. The annihilator in $H_2(V;\mathbb Z)$ consists of vectors $(y_1,\ldots,y_m,z)$ satisfying
$$
 B^*(y_1+\cdots+y_m)+p^k z=0
$$
with $B^*$ now the dual matrix. Since $B$ is invertible modulo $p^k$, the sum of the $y_i$ is divisible by $p^k$. Hurewicz identifies these homology vectors with second homotopy vectors. The map to $T$ therefore kills the entire annihilator on second homotopy.

Represent an integral basis of the annihilator by disjoint embedded two-spheres by general position. Their oriented normal bundles are trivial since they are stably trivial of rank four over the two-sphere. Perform framed surgery. The stable framing extends over the handles since $\pi_2(SO)=0$, and the map to $T$ extends by the preceding vanishing. Equivalently one can work in the universal cover of $T$, lifting all pinch maps with the same chosen base point.

The trace has handles of index three from the original side and four from the new side. Thus on the new boundary degree-two cohomology identifies with precisely the retained sublattice, with free second homology by primitivity, and the triple products agree by bordism. Simple connectivity is preserved by codimension. Each surgery lowers the Euler characteristic by two, as well as decreasing $b_2$ by one. Hence $b_3$ stays zero, and duality and universal coefficients give torsion-free homology. By Wall the new boundary is oriented diffeomorphic to $X$. Its map to $T$ evaluates $u$ on the fundamental class as $m$ times the nonzero value on $Y$, a unit modulo $p$. This proves the claim.

Use the Bousfield–Kan $\mathbb F_p$-resolution of $Y$, with $T_s$ its partial totalizations in the component of the augmentation. The homotopy inverse limit gives the completion in that component. We recall the properties needed here.

* Each $T_s$ has finite homotopy groups that are $p$-groups in positive degrees. Indeed use a pointed finite simplicial model, available by triangulation. In each cosimplicial degree the iterated reduced free $\mathbb F_p$-module is a simplicial vector space finite in each simplicial degree, as are the normalized kernels of the codegeneracies. The codegeneracies are linear and the positive cofaces are linear, giving the usual matching surjections by successive correction with the sections $d^{i+1}$ of $s^i$. Hence the resolution is Reedy fibrant. The partial totalization tower has fibres at the base point the iterated loop spaces of those normalized kernels. The assertion follows by the exact sequences. In particular maps from a fixed finite CW complex to each stage have finitely many based homotopy classes, by obstruction theory.
* At stage zero the unit into the reduced free simplicial module detects every reduced mod-$p$ cohomology class. A representing map into a simplicial Eilenberg–Mac Lane vector space extends linearly. Fix a class $u$ there restricting to a fundamental cohomology class of $Y$, and use its pullback at every stage.

Apply the claim at every stage. The sets of based homotopy classes from $X$ pulling this class back nontrivially are finite, nonempty and compatible under the bonding maps. They have a nonempty inverse limit by compactness, without surjectivity of the bonding maps. Choosing representatives and homotopies between successive projections gives a map $X\to Y^\wedge_p$ nonzero on top mod-$p$ cohomology. For simply connected finite complexes completion preserves this cohomology ring, which satisfies Poincaré duality. Nonzero top pullback gives injectivity in every degree by duality, hence an isomorphism by the common dimensions. Completion gives the required equivalence. This proof includes $p=2,3$.

## 3. Exhaustion among finite complexes

Let $P$ be a simply connected finite CW complex with the same tuple of homotopy completions as $M\in\mathcal C$. Finite coefficient calculations and finite generation give the same free integral homology. In more detail, integral homology tensored with $\mathbb Z_p$ is recovered degreewise by inverse limits of homology modulo $p^a$ for finite complexes. This detects all ranks and torsion. The integral generator in dimension six gives perfect duality modulo every prime by the given equivalences. Thus cap product is an integral isomorphism by finite generation, making $P$ a simply connected Poincaré complex. It admits a finite model of dimension six. Take the five-skeleton and add six-cells representing a basis of relative sixth homology, which is free by the long exact sequence since the fifth homology of the skeleton is free. Relative Hurewicz applies to the five-connected pair and supplies the attaching maps and extensions to $P$. This gives a homology equivalence and hence a homotopy equivalence.

The stable Hurewicz image in $H_6(P;\mathbb Z)$ is the whole group. Indeed the maps to each common completion are mod-$p$ equivalences and give equivalences of $p$-completed suspension spectra with disjoint base points. On finite spectra the stable homotopy groups in each degree are finitely generated and completion tensors them with $\mathbb Z_p$. By Pontryagin–Thom the stably framed $M$ has a stable fundamental class, so the completed Hurewicz map for $P$ hits a $p$-adic generator for every prime. Compatibility follows by using natural maps of suspension spectra to integral homology spectra and completing. The integral image therefore has index one.

We detail the standard surgery step to make explicit why no smoothness hypothesis on $P$ enters the count. A stable fundamental class $S^{6+r}\to\Sigma^r P_+$ of degree one gives the trivial stable spherical normal fibration by the Spivak characterization, since $\Sigma^r P_+$ is the Thom space of the trivial rank-$r$ bundle. By transverse inverse image in the sphere coordinate it gives a degree-one normal map from a framed smooth manifold with this trivial target bundle. The simply connected surgery obstruction lies in $L_6(\mathbb Z)=\mathbb Z/2$ and is additive under adding a framed component mapped constantly. If necessary add $S^3\times S^3$ with the product quaternionic framing, of Kervaire invariant one. This changes the obstruction by the generator, by the framed Arf formula (the additional middle kernel is the framed middle form of that component). Surgery relative to the fixed trivial bundle now gives a homotopy equivalence from a stably parallelizable smooth manifold, necessarily in $\mathcal C$.

Its form belongs to the prescribed integral genus. Conversely any integral form in that genus satisfies Wall's congruences by testing at 2 and 3. Wall realizes it, and Section 2 gives every required equivalence of completions. Distinct integral similarity classes give different rings. Equal ones give diffeomorphic representatives in $\mathcal C$ by Wall, allowing orientation reversal. This proves Theorem 1.

## 4. Passing from symmetric pairings to six-dimensional cup products

Here is the precise earlier arithmetic input. In *Prescribing the splitting of every subgroup of a local–global genus*, Sections 3–5 and 7, and *Prescribed integral profinite fibres in dimension four and nilpotency class two*, Sections 2–3, take the lattice pairings
$$
 \mu_a : \operatorname{Sym}^2 L_a\longrightarrow W_a .
$$
They are surjective and have zero radical. They represent exactly the integral equivalence classes locally equivalent over $\mathbb Z_p$ for every $p$, with one class per rational label $a\in A$. Over an extension, equivalence of two pairings amounts to vanishing of the prescribed difference of labels in Galois cohomology. We recall the relevant features so that the scope of this input is clear.

The finite module in that construction is $M=\mu_n^S/\mu_n$ for a finite Galois set $S$ with sufficiently many elements. Label them by a Galois-compatible list of scalars $b_i$ with trivial projective stabilizer on the line. Use the smooth intersection of the two diagonal equations $\sum z_i^n=\sum b_i z_i^n=0$ in permutation coordinates and embed by the complete linear system $\mathcal O(2n)$. The equations of degree $n$ in the original embedding form a pencil whose singular members identify the vertices. Lefschetz gives the ample Picard generator and the trivial marked-line stabilizer forces diagonal automorphisms. Thus the full automorphism group is $M$. The new embedding has ideal generated by quadrics, since the Veronese relations are quadratic monomial exchanges and the two equations generate their intersected ideal in degrees divisible by $2n$ from the part in degree $2n$. Dualize the inclusion of these quadrics to obtain $\mu$ over the rationals. Its linear stabilizer is $\mathbb G_m\times M$ because degree $2n$ removes the diagonal root-of-unity ambiguity. Hilbert 90 leaves the arithmetic kernel for $M$ as the complete rational genus. Testing only finite places suffices by Chebotarev on cyclic subgroups. For integral uniqueness one takes source lattices stable under $M(\mathbb Q_p)$ everywhere, transports them by local isomorphisms and takes their images as target lattices. All geometric projective isomorphisms belong to a finite set, hence admit integral invertible local representatives almost everywhere. In each rational label any locally equivalent lattice pair therefore differs on the source only by local homotheties, whose valuations come from one rational scalar. These are the mechanisms of the cited input. The argument below uses that arithmetic construction as input and is independent of smooth realization claims from earlier notes.

In particular the following extra geometric properties hold after extension to an algebraic closure.

* The projective zero locus of $\mu(v,v)$ has no lines, since the embedding has hyperplane bundle divisible by $2n$.
* For $v\ne0$ with $\mu(v,v)=0$, the rank of $\mu(v,-)$ is at least two. It is the codimension by smoothness and the Jacobian criterion. The codimension is at least two, since the original intersection already has codimension two and the complete embedding by $\mathcal O(2n)$ has at least as many coordinates (multiply degree-one sections by a fixed nonzero section).

Use the symmetric trilinear form on $L_a\oplus W_a^*$ given by
$$
 C_a((x,\lambda),(y,\rho),(z,\sigma))=
 6\bigl(\lambda\mu_a(y,z)+\rho\mu_a(x,z)+\sigma\mu_a(x,y)\bigr).
$$
Its radical is zero by surjectivity and zero radical of $\mu_a$. It satisfies the congruences of Section 1. Denote $W_a^*$ inside this lattice by $U_a$.

The subspace $U_a$ is intrinsically the unique largest subspace on which the product of any two elements is zero, meaning that $C_a$ vanishes on these elements against every third argument. Indeed any such subspace projects into $L_a$ with dimension at most one by the no-lines property. For a nonzero projected vector $v$, the intersection with $U_a$ annihilates $\mu_a(v,-)$, so has codimension at least two there. This makes the competing dimension strictly smaller than $\dim U_a$ unless the subspace is $U_a$ itself. The intrinsic subspace recovers $6\mu_a$ on the quotient with values in its dual, so all field equivalence tests, even allowing similarity, are preserved. Conversely a pairing equivalence gives a trilinear isometry by using the inverse dual on $U_a$.

There are no extra integral forms. Let $C$ be locally similar to this one. It is geometrically equivalent by the polynomial equations for an isomorphism and the Nullstellensatz. Thus the unique subspace descends over $\mathbb Q$ and gives a primitive integral sublattice $U$ by intersection. Its formation commutes with passing to $\mathbb Z_p$ by primitivity. Split the lattice as $L\oplus U$. The part on $L,L,U$ is divisible by six by local testing, giving a locally equivalent pairing after dividing by six, since units can be absorbed into the target. The remaining restriction $C|_{L^3}$ can be killed by changing the splitting. Indeed a change by $f:L\to U$ adds
$$
 C(fx,y,z)+C(x,fy,z)+C(x,y,fz).
$$
There are no higher terms. This integral linear system is solvable locally by taking the complements supplied by local similarities. Hence it is solvable integrally by Smith normal form. This proves exhaustion and shows in fact that all integral forms in the genus are mutually **isometric** locally. Theorems 1 and 2 follow for these forms. A nonzero-degree map induces an injection in rational cohomology by duality, hence an isomorphism by equality of dimensions. This is impossible between different labels.

## 5. All sufficiently large second Betti numbers and every even third Betti number

There is a uniform strengthening. Given the arithmetic data, write $b=\operatorname{rank} L_a+\operatorname{rank}W_a$. For **every** $b_2\ge b$ and **every** even $b_3\ge0$ the exact conclusion of Theorem 2 holds with these Betti numbers.

First extend $C_a$ by a zero summand of rank $b_2-b$. This is exactly its radical, a primitive direct summand, so a local companion can be reduced by its radical and recovered uniquely by adjoining that summand. Use connected sums with copies of $S^2\times S^4$ and $S^3\times S^3$ to realize both changes. The ring with the new middle degree is specified by the cup form and the unimodular alternating middle pairing, which is unique up to isometry and admits every unit multiplier by rescaling one side of a symplectic basis.

The local isometries on the extended cup forms allow the proof in Section 2 with $t=m=1$. Use $Y$ with the chosen middle Betti number, and the correcting manifold $Z$ still with zero middle Betti number. The initial sum now has exactly the desired middle rank, unchanged by the surgeries as in Section 2. Wall's classification includes the free middle rank as an additional invariant. Section 3 applies without change to the smooth realization step. For exhaustion, every competitor has the same free homology and a locally similar form, which we have just shown is locally isometric in this family. This proves the strengthening.

## 6. Whole genera over a prescribed field lattice

**Theorem 3.** There is a second version of Theorem 2 using [the field lattice construction](README.md) in place of the minimum-degree construction. Given any increasing assignment $I\mapsto D_I\le A$ on subsets of a finite index set with $D_\varnothing=0$, choose the fields $K_i$ there. For every sufficiently large $b_2$ and every even $b_3$, a single tuple of homotopy completions has precisely the integral homotopy classes $M_a$ as above. The **entire genus of the graded cohomology algebra** of $M_0$ over the compositum $K_I$, taken with respect to isomorphism over all completions of that number field, is $A/D_I$. Each class is represented by the cohomology of some $M_a$ with these coefficients. Base change is the quotient map, and no new classes arise at any intermediate field of the full compositum. The genus over a number field in this assertion concerns graded algebras, without requiring that competitors already come from spaces.

Indeed the module in the field lattice construction has precisely the diagonal-quotient shape used in Section 4. Extra copies of a coordinate orbit ensure sufficiently many coordinates. Its kernel at the finite places of the rationals is the same as the kernel at all places, since after factoring through a finite Galois group vanishing on cyclic subgroups follows from Chebotarev. Thus Sections 4–5 apply integrally at the base.

Over any intermediate field the full local genus of the original symmetric pairing is the kernel computed in the field lattice construction by the same stabilizer argument. For the trilinear form, any competitor is geometrically equivalent, so the radical and then the unique subspace of Section 4 on the quotient descend. The complementary splitting can again be corrected because the linear system is solvable after field extension and therefore over the field itself. Thus the pairing genus and trilinear genus agree functorially. Finally any locally isomorphic graded algebra has the required perfect duality pairings by scalar extension, and its middle form is a split alternating pairing of the required rank. These data and the trilinear form determine multiplication, so there are no extra algebra classes. This proves the assertion.

## Topological references

* A. K. Bousfield and D. M. Kan, *Homotopy Limits, Completions and Localizations*, Lecture Notes in Mathematics 304, on the cosimplicial completion tower and simply connected completion theorem.
* C. T. C. Wall, *Surgery on Compact Manifolds*, Chapters 1–5, on normal maps and simply connected surgery.
* J. D. S. Jones, [The Kervaire invariant](https://people.math.rochester.edu/faculty/doug/otherpapers/Jones-KerInv.pdf), on the product framing in dimension six.
* M. Spivak, *Spaces satisfying Poincaré duality*, Topology **6** (1967), 77–101, on spherical normal fibrations.
