# Orbit characters and actual tensor stabilizers

**Theorem.** Over every finite field two concise indecomposable three-tensors of the same rectangular format can have nonisomorphic GL stabilizers meeting every conjugacy class in equal numbers. The same pair works for SL. There are also concise cubic examples for both actions. Over the field of two elements the rectangular stabilizers can be taken to be exactly the elementary abelian and nonabelian groups of order 27 and exponent 3.

The factors are ordered. GL and SL denote products over the three modes. The scalar kernel consists of scalar triples with product one, intersected with the acting group.

## What the character determines

For $H\le G$ finite, the permutation character on $G/H$ is

$$
\pi_H(g)=|C_G(g)|\,|g^G\cap H|/|H|.
$$

Indeed each element in the intersection has exactly the indicated centralizer size of conjugators. The degree determines $|H|$. Thus equality of complex permutation modules up to isomorphism, equality of irreducible multiplicities and equality of all class intersection counts (Gassmann equivalence) are equivalent by complex character theory. The multiplicity of an irreducible $V$ is $\dim V^H$ by Frobenius reciprocity. This concerns the representation alone. An equivariant isomorphism of the pointwise function **algebras** would have to permute their primitive idempotents, recovering the transitive sets.

For products of GL groups the joint rational canonical forms index the classes. Within a GL class in SL the SL classes are indexed, after choosing a basepoint $A$, by determinants of conjugators modulo $\det C_{\rm GL}(A)$, by comparison of conjugators. For a single unipotent Jordan block of size two in odd characteristic the centralizer consists of invertible $aI+bN$ with $N$ its nilpotent part, so the determinant image is the squares. Even for subgroups the distinction matters. Over $\mathbb F_{p^2}$ for odd $p$ take $\{I+tN:t\in\mathbb F_p\}$ and its conjugate by a diagonal matrix of nonsquare determinant. All nonzero $t$ in the prime field are squares in the extension, so the two nonidentity sets occupy different SL classes.

## Small identical-stabilizer examples

Choose $m\ge5$ distinct labeled points $[v_i]$ of the projective line over $K=\mathbb F_q$ with trivial setwise projective stabilizer. Use

$$
P=\sum_i e_i\otimes e_i\otimes v_i
$$

in format $(m,m,2)$, optionally padding the last space to dimension $m$. The third support plane must map to itself. The determinant on its dual is a product of the distinct linear factors given by the points. Equivalence implies projective equivalence of the sets, and a stabilizer acts on the plane by a scalar $\gamma$. At the root corresponding to $v_i$ both null lines are the $i$th coordinate line. Preserving all these lines forces the first two maps to be diagonal, necessarily $\gamma^{-1}D^{-1}$ and $D$. These conditions suffice. Padding allows an arbitrary invertible complementary diagonal block and arbitrary upper off-diagonal block in the last matrix. All stabilizers are literally identical, also after intersection with SL.

For five points normalize the first three to $\infty,0,1$. There are $(q-2)(q-3)$ lists. A nontrivial stabilizer contains a prime order subgroup of $S_5$, and no nonidentity element fixes three points. There are at most $15+10+6=31$ such subgroups from double transpositions, 3-cycles and 5-cycles. Fix a generator and a label $i$ moved by it. Normalize three labels other than $i$ instead, a bijective change of parameters. Once the four other points are chosen, three of them have prescribed images among those same four. They determine the projectivity, hence the point at $i$. Each subgroup accounts for at most $q-2$ lists. Dividing by $120$ gives at least

$$
(q-2)(q-34)/120
$$

inequivalent examples, in particular at least two for $q\ge41$. This avoids undercounting exclusions on the two varying coordinates. For fixed $m$ the same argument gives $\sim q^{m-3}/m!$ asymmetric classes. After omitting a moved point there remain at least three prescribed matches, so each nonidentity permutation costs $O_m(q^{m-4})$ lists, and each asymmetric class gives exactly $m!$ lists.

## Encoding graphs with only scalar ambiguity

Let $X$ be a connected simple graph with $v$ vertices and $m$ edges, minimum degree at least three, no universal vertex and remaining connected after deletion of any one vertex. Orient the edges. In $K^m$ take the list $z_j$ of standard edge vectors $e_f$ and signed incidence rows $s_i$ at vertices (opposite signs at the ends). Set

$$
T_X=\sum_{j=1}^{m+v} z_j\otimes z_j\otimes u_j
$$

with $u_j$ the standard basis of a third space.

**Claim.** The tensor is concise and indecomposable even after field extension. The GL transporters between two such tensors are precisely graph isomorphisms lifted by signed edge permutations in the first two modes and the ordinary edge-and-vertex permutation in the last, times the scalar kernel.

**Proof.** The matrices $z_jz_j^t$ are independent. An off-diagonal position belonging to two incident edges reads off the coefficient of their unique common vertex up to sign. The diagonal then recovers the other coefficients. The edge vectors span, proving concision.

The only rank-one lines in the span are the displayed lines. A symmetric rank-one matrix is a scalar times $xx^t$. A nonzero vertex coefficient forces every incident edge into the support of $x$. All edges in this support must be pairwise incident by the off-diagonal zero pattern. An edge outside a star cannot meet three distinct edges of that star, so the support is the star. Comparing products on three or more distinct coordinates forces $x$ proportional to the incidence row, in every characteristic. With no vertex coefficient the matrix is diagonal.

An equivalence therefore induces a permutation of the projective lines, the same in both modes. The relations between the $z_j$ are parametrized by vertex potentials $a_i$, with coefficients $a_i$ at vertices and signed differences at edges. Consequently the coordinate functionals on the relation space represent projectively the edges of the cone on $X$ by endpoint differences, with potential at the apex set to zero. Rescaling or permuting the list only rescales or permutes this dual configuration. Its minimal dependent subsets are simple cycles, by telescoping and independence on forests (remove leaves).

The cone remains connected after deleting any two vertices. Its vertex stars are exactly the minimal edge cuts whose deletion leaves all remaining edges in one equivalence class under chains of cycles sharing edges. Both tests are determined by the cycles. Indeed minimal cuts are minimal sets meeting every spanning tree, and spanning trees are maximal cycle-free sets. Removing a vertex leaves a graph connected after any further single vertex deletion, so any two incident remaining edges lie on a common cycle by joining their other endpoints away from the shared vertex. For a minimal cut with both shores of size at least two, each shore is connected and has an edge, and no remaining cycle crosses. This proves the characterization. The stars recover the endpoints of each edge, and the apex is the unique universal vertex. Thus the permutation comes from a graph isomorphism.

Conversely a graph isomorphism lifts as claimed, with a sign for each reversed edge orientation. After undoing this lift, each of the first two maps fixes every listed line. It is diagonal on the edge basis and constant on each star, hence scalar by connectivity. Independence determines the last map. Finally in a concise direct sum every rank-one slice lies in a single diagonal block, since ranks add. The edge lines would partition among the first-mode blocks, and each star vector forces its incident edges into one block. Connectivity and concision rule out a split. $\square$

This transfers arbitrary graph isomorphism with exactly the scalar ambiguity. Attach three pendant paths of lengths one, two and three to every original vertex. The vertices of degree at least three recover the originals and every isomorphism extends uniquely. Take the disjoint union with a larger asymmetric tree consisting of a center with three paths of distinct positive lengths, then take the complement. The tree is distinguished by size. For nonempty inputs the complement has the required connectivity and degrees by the complete join between the parts, and there is no universal vertex since the union has no isolates. All choices can be made uniformly for inputs of equal size. In particular for $q=2$ the lift is parsimonious. This also gives arbitrarily large families of identical scalar stabilizers at fixed field and common format by starting with different asymmetric trees on the same number of vertices, varying the three distinct arm lengths.

## Realizing different groups with equal characters

Let $H$ be any group of odd order $h\ge5$. Make a graph with core vertices $g\in H$. For each $a\ne1$ and each $g$ join $g$ to $ga$ by its own path with $\ell_a$ internal vertices, where the lengths $\ell_a$ are distinct integers from $2$ to $h$. Attach one leaf to the first internal vertex at the source end. All added vertices are private to their paths. The core vertices have degree $2(h-1)$ and all others have degree at most three. The marked ends determine the directions and the lengths recover the labels. Automorphisms satisfy $\phi(ga)=\phi(g)a$ and hence are precisely left translations, extending uniquely. Take the complement $X_H$. It has no universal vertex, and its minimum degree is greater than half its vertex count since the maximum degree before complementation is $2(h-1)$ and there are at least $h+3h(h-1)$ vertices. Thus it satisfies the hypotheses above. Its vertex and edge counts depend only on $h$.

Left translations act freely on vertices, and also on edges since an odd order element preserving an edge cannot swap its ends. Choose orientations consistently on edge orbits. All three lifted actions are now permutation actions, consisting of copies of the regular action. Every element has determinant one in every mode since its order is odd. In particular

$$
\operatorname{Stab}_{\rm GL}(T_{X_H})=Z_{\rm GL}\times H,\qquad
\operatorname{Stab}_{\rm SL}(T_{X_H})=Z_{\rm SL}\times H,
$$

where $Z$ denotes the corresponding scalar kernel. The intersection of the factors is trivial by the faithful permutation action.

Now use two groups with equal numbers of elements of each order. Match elements by order. In every mode the permutations have identical cycle type, consisting of cycles of that order. They are conjugate even by determinant-one matrices. To correct an odd permutation conjugator one can interchange two equal odd cycles in the target centralizer (there are at least two copies here), or use the fact that signs coincide in characteristic two. Matching the same scalar on each side gives class-by-class equality for both stabilizer pairs. This also proves the smaller abstract subgroup assertion using the regular actions alone for $C_3^3$ and $\mathrm{UT}_3(\mathbb F_3)$ in degree 27, with nine cycles for each nonidentity element. Both groups have exponent three by $(I+N)^3=I+N^3$ for strictly upper triangular $N$ in dimension three. Only the first group is abelian, so even adjoining the central factors leaves the stabilizers nonisomorphic.

For a concise cubic pair take the direct sum of all three cyclic rotations of each tensor, of common side $3m+v$. The summands are indecomposable with distinct ordered formats, hence fixed individually by every stabilizer element by [direct-sum uniqueness](Tensor.md). The GL stabilizer is the product of the three block stabilizers. The SL constraints on that product involve only the scalar parameters, identically for both groups. Match the three group elements independently, keeping all scalars unchanged. Blockwise determinant-one conjugators combine to give determinant-one conjugators in each full mode. Again one stabilizer is abelian and the other is not. Nonisomorphic stabilizers preclude isomorphism of the objects.

The construction also gives graph examples by the free vertex actions on $X_H$. In all these examples the failure is specifically that of invariants factoring through the individual orbit modules. It places no restriction on a verifier allowed to inspect the input objects directly.
