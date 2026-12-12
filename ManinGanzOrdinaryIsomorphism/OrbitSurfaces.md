# Encoding systems of projective transformations by ordinary isomorphism

*Research draft. The geometric construction needs no arithmetic conjecture. Section 4 specifies the K3 input for the group applications.*

## 1. The construction

To combine restrictions on several K3 surfaces, we rule out permutations of the factors by using distinct fibres of an elliptic curve. We select even words in the deck involutions by making the action on a two-form detectable by a blowup center.

For each $i=1,\ldots,m$ take a K3 surface $S_i/\mathbb Q$ with disjoint parametrized curves $C_i,D_i$ isomorphic to $\mathbb P^1$. Write $H_i$ for the image in $\mathrm{PGL}_2^2$ of the automorphisms preserving the curves individually and preserving a nonzero global two-form $\omega_i$. We use the order $(C_i,D_i)$. For a field extension $k/\mathbb Q$ take the image of the actual $k$-automorphisms.

Take a finite list of directed edges between the $2m$ curve labels, allowing repetitions and loops. For every edge $e$ choose a projective transformation $u_e$ of the parametrizing line. Write $s(e),t(e)$ for the source and target labels.

**Theorem 1.** There is a smooth projective family over the product of copies of $\mathrm{PGL}_2$ indexed by the edges, of relative dimension $6m+1$, with geometrically integral fibres $X_u$ satisfying
$$
 X_u\simeq_k X_v
 \quad\Longleftrightarrow\quad
 \exists\, (g_{C_i},g_{D_i})\in H_i\ \text{for each }i,\qquad
 v_e=g_{t(e)}u_e g_{s(e)}^{-1}\quad\text{for all }e .
$$
The isomorphisms are ordinary variety isomorphisms. One may additionally prescribe, once for the entire family, that selected $g$'s are the identity. All fibres are birational to the same product and have diffeomorphic complex manifolds. For fixed geometric data the passage from rational matrix entries to varieties is effective.

An edge with both entries fixed at the identity enforces equality of the two transformations. A constant edge with value $a$ enforces conjugation by $a$. Many edges may meet the same label.

## 2. The centers

Take
$$
 B\colon y^2=x^3-x+1,\quad P=(1,1),\qquad
 Y=\prod_{i=1}^m S_i^3 .
$$
The point $P$ has infinite order by Nagell–Lutz applied to $[4]P=(3,-5)$, and the nonintegral $j$-invariant excludes complex multiplication. Work in $Y\times B$. All operations below are at distinct rational levels of $B$ except when a second blowup is expressly made at the same level. Unmentioned surface coordinates are unrestricted.

1. For each individual copy of a surface, mark each of its two curves by blowing up the locus where that coordinate belongs to that curve. Use one level per mark.
2. For each triple of equal surfaces blow up its small diagonal at a new level. At that level also perform the quadric blowup below.
3. To require an identity action on a given curve, blow up the three loci prescribing its points $0,1,\infty$ in the first copy, at three new levels.
4. For each edge use the first copy of the source surface and the second copy of the target surface. At a new level blow up the locus where those two coordinates lie in the graph of $u_e$ between the indicated curves. Even a loop uses distinct copies.

If $h$ levels are required, use the points with indices $0,1,\ldots,h-2,h$ among the multiples of $P$. The only geometric automorphism of $B$ preserving this set is the identity. Indeed such an automorphism acts on these indices by translation or translated negation. Translation preserving a finite set is trivial, and reflection about the midpoint of the extremes does not preserve this set for $h\ge4$.

At the small diagonal of $S_i^3$ the normal bundle of the center in $Y\times B$ is the pullback of
$$
 T_{S_i}\oplus T_{S_i}\oplus\mathcal O_{S_i},
$$
using differences with the first coordinate and a chosen tangent vector to $B$ at the level. Inside the exceptional divisor of normal lines blow up the relative quadric
$$
 \omega_i(v,w)=t^2,\qquad [v:w:t]\in\mathbb P(T_{S_i}\oplus T_{S_i}\oplus\mathcal O).
$$
This quadric is smooth because the pairing on the two tangent summands is nondegenerate and the last coefficient is nonzero. The simultaneous action of $f$ on the three copies, with trivial action on $B$, preserves this quadric exactly when $f^*\omega_i=\omega_i$. Indeed it scales the left side by the character on the space of two-forms and fixes the right side. There are directions satisfying the equation with $t=1$.

All centers are smooth over the parameter space. Relative blowups in these centers are smooth over the parameter space, as follows from local coordinates. They are projective, and fibrewise the composite is birational. The complex base is connected, giving the diffeomorphism assertion by proper smooth local triviality.

## 3. Recovering the data from the abstract variety

It suffices to check the following assertions geometrically. Every morphism $X_u\to B$ factors through the displayed projection. Indeed over unmarked levels the fibres are products of K3 surfaces, which have no nonconstant map to an elliptic curve by vanishing of global one-forms and characteristic zero. Evaluation at a fixed geometric point of the product gives a map on the unmarked open of $B$ which extends over the smooth curve by properness. Equality on the dense open gives the factorization. Thus an isomorphism of parameter fibres induces an automorphism of $B$, using the inverse as well. The reducible fibres over $B$ occur precisely at the selected levels, since every first center has codimension at least two in the total space and is properly contained in its level. Both the old fibre and the exceptional component have strict transforms after the second operation. Thus the induced automorphism is the identity.

Over all other levels our isomorphism is a family of automorphisms of $Y$. It is constant. Indeed each tangent direction of the base induces a section of the tangent bundle of $Y$ after identifying the fibre by the given automorphism. This section is zero since K3 surfaces have no vector fields, by contraction with a volume form and vanishing of one-forms. Evaluation at each point of $Y$ has zero differential, giving constancy in characteristic zero.

Every automorphism of $Y$ permutes the factors up to isomorphism. Its action on global two-forms permutes the lines of individual volume forms, since they are exactly the nonzero square-zero directions by the product formula for forms. Their kernels are the tangent bundles to the fibres of the individual projections. The differential therefore forces each projected map to depend on just one coordinate by connectedness and characteristic zero, and the inverse gives the assertion.

Write $a$ for the resulting product automorphism and $b_u$ for the composite blowdown. The given isomorphism $\Phi$ satisfies
$$
 b_v\Phi=(a\times\mathrm{id}_B)b_u
$$
everywhere by separatedness. The first centers are precisely the positive-dimensional fibre locus downstairs, level by level. Hence the individual curve marks exclude all permutations and force preservation of both curves on each copy. The small diagonals force identical automorphisms on the three copies. Lifting the base map through these first blowups, the same separatedness argument and fibre test now recover the quadric centers. This forces the symplectic condition. The point marks and graph centers give exactly the remaining equations of Theorem 1. Conversely every choice satisfying them lifts by functoriality. The product automorphism is defined over the original field by restriction at an unmarked rational level. This proves Theorem 1.

## 4. Groups generated by two pairs of matrices

Use [the companion fixed-conic result](OrbitLattice.md) in the following precise form. For two triples of rational involutions of the projective line, each triple having independent reflection normals on the Veronese conic, a K3 surface with two marked curves as above can be chosen over $\mathbb Q$ with the full geometric stabilizer of the ordered curves generated by three rational deck involutions acting on those curves as the prescribed triples. For the meaning of the normals see [the triquadric construction, §4](https://github.com/Dugongue/MathProofs/blob/2c146951dbace5a1f57dcb38ebdf4e86eeda1e39/ManinGanzProjectiveOrbits/NextStabilizer.md). The rest of this paper uses exactly this geometric input.

**Theorem 2.** Each vertex $H_i$ may be chosen to be the group generated by
$$
 (A_1,A_2),\qquad (B_1,B_2)
$$
for arbitrary rational projective matrices such that $A_j,B_j$ have no common geometric fixed point for $j=1,2$. No new transformations occur over extension fields.

For one pair $A,B$ choose invertible matrix lifts and put $R=AB-BA$ in the matrix algebra. The trace-zero matrix $R$ is invertible. Indeed over the algebraic closure, if $A$ has distinct eigenvalues the off-diagonal entries of $B$ are both nonzero in the eigenbasis and those of $R$ remain nonzero, with zero diagonal. For a single Jordan block the lower-left entry of $B$ is nonzero and $R$ is upper triangular with nonzero opposite diagonal entries. A scalar $A$ is excluded.

All three matrices $R,AR,BR$ are traceless by cyclicity, hence give projective involutions, and are independent since $I,A,B$ are independent by noncommutation. The conic in the projective space of traceless matrices given by determinant zero identifies equivariantly with the line, sending a nilpotent direction to its kernel. In this model the isolated eigendirection of conjugation by a traceless invertible matrix is the matrix itself, as is seen by diagonalizing it. Thus the independent-normal hypothesis is satisfied.

Use this triple on each side in the matching order. Each deck involution acts by minus one on the two-form. On the smooth affine piece of the triquadric the residue form for equation $F=0$ is, up to sign, $dy\wedge dz/F_x$ for the involution changing $x$. It generates the canonical bundle by adjunction and crepant resolution, and exchanging the two roots negates $F_x$. The other coordinates give the same argument. Thus the symplectic subgroup consists exactly of even words. These are generated by the products of the second and third involutions respectively with the first, because any adjacent pair factors through the first. The projective products on one side are precisely $A,B$ since $R^2$ is scalar. This proves Theorem 2.

An unconstrained second curve allows the first label to range over any such two-generator group. Two vertices joined at labels by an identity edge give composition of the corresponding binary relations by existential quantification of the shared transformation. Further edges can require membership of a common transformation in several groups. In particular any change between free bases of two nonabelian rank-two free matrix groups is available. Such pairs have no common fixed point since triangular groups are solvable.

## 5. Killing one free generator and comparing endpoints

Let $F=\langle a,b\rangle$ be any fixed nonabelian free group of rank two in $\mathrm{PGL}_2(\mathbb Q)$. Put $L=\ker(F\to\mathbb Z/2)$ with $a\mapsto 1,b\mapsto 0$. By Schreier's rule $L$ is free on
$$
 x=b,\qquad y=aba^{-1},\qquad z=a^2 .
$$

**Corollary.** A fixed configuration from Theorems 1 and 2 realizes the graph, with domain exactly $L$ inside $F$, of the quotient
$$
 q:L\to F,\qquad x\mapsto a,\quad y\mapsto b,\quad z\mapsto1 .
$$

Use the vertex implementing the homomorphism $\phi$ from $F$ sending $a,b$ respectively to
$$
 A=\begin{pmatrix}0&-1\\1&0\end{pmatrix},
 \qquad B=\begin{pmatrix}1&4\\0&1\end{pmatrix}.
$$
The two matrices have no common fixed point. The image of $L$ is $K=\langle B,ABA^{-1}\rangle$, a free group of rank two. Indeed nonzero powers of the upper and lower unipotents respectively take $|t|<1$ into $|t|>1$ and $|t|>1$ into $|t|<1$ on the real projective line. The pair has distinct fixed points. Moreover $A\notin K$ by reduction modulo four, allowing either sign for determinant-one lifts. Since $L$ has index two, $\phi^{-1}(K)=L$. Join the output to the input of the vertex giving the isomorphism $K\to F$ on the indicated ordered generators. This realizes exactly $q$.

Reading the configuration in either direction is allowed, since the transformations at all labels are existentially quantified. In particular two copies joined at their outputs impose equality modulo the normal closure of $z$ in $L$.

Suppose a fixed system has two distinguished labels with joint image $J\subseteq F^2$, ordered as target and source. Adding one variable edge realizes exactly
$$
 X_u\simeq X_v\quad\Longleftrightarrow\quad
 v=guh^{-1}\quad\text{for some }(g,h)\in J .
$$
If $J$ is the fibre product of $F$ over a quotient, comparison with $X_1$ tests membership in its kernel. The use of several surfaces permits relations with many generators even though each surface only supplies two paired generators. The corollary alone kills one primitive generator. The [group construction](OrbitGroups.md) and [main paper](Ordinary.md) give the additional operations for a quotient with a universal word problem.
