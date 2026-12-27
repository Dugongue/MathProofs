# Iterated Frobenius flags for orientation of ternary local algebras

Let $A$ be a commutative local algebra over $k=\mathbb F_3$ with residue $k$, radical $J$, and $J^3=0$. Write $X=J/J^2$, $Z=J^2$, $V=X^*$ and $n=\dim V$. Dual multiplication gives an injection
$$
Z^*\longrightarrow \operatorname{Sym}^2 V
$$
with image $Q$. We use the usual polynomial identification by evaluation on the diagonal, valid since two is invertible.

**Theorem.** There is a polynomial-time intrinsic flag construction on $V$ whose maximum step dimension $w$ gives a deterministic $3^w\operatorname{poly}(\dim A)$ reduction of the full algebra-isomorphism determinant image to ordinary three-tensor isomorphism decision. The same bound works for any polynomial collection of sign products on the induced layers. In particular logarithmic steps suffice. There are arbitrarily large even-dimensional examples with steps at most two, no rank-one quadrics even over an algebraic closure, no common radical, and both the number of quadrics and their codimension unbounded.

## The intrinsic flag

Start at $L=0$. On $B=V/L$ let $Q_B$ be the image of $Q$ and form the linear map
$$
B\longrightarrow \operatorname{Sym}^3 B/(B Q_B),\qquad x\longmapsto x^3.
$$
It is linear over the ternary field. Enlarge $L$ by the full preimage of the kernel. If the kernel is zero take all of $V$ as the final step instead. Stop at $V$. Each step uses only linear algebra in degree at most three and is functorial. More generally one can choose a fixed finite list of powers $3^a$, using the smallest nonzero kernel dimension, breaking ties by exponent, with the corresponding homogeneous ideal component in the denominator. Every such fixed choice gives the theorem. The examples below use cubing alone.

## Why the flag suffices

A vector-space splitting identifies $A=k\oplus X\oplus Z$, where the only products inside $J$ come from the indicated bilinear multiplication. Thus all invertible $g:V\to V'$ carrying $Q$ onto $Q'$ lift by inverse duality and all further choices are shears $X\to Z'$. The sign on the algebra is the product of the signs on $V$ and $Q$, in frames induced by the chosen splittings. Relative to external ordered bases include the fixed source and target frame signs. If given only structure constants one finds $J$ as the kernel of the linear cube map on $A$, since it kills $J$ and fixes the scalar field.

Let $P$ be the group preserving the flag. The kernel of its action on the successive quotients is unitriangular in adapted bases, hence a three-group. Its intersection with the stabilizer of $Q$ acts with determinant one on every invariant subquotient. Thus it suffices to find one transporter and generators of the **projected** stabilizer on the successive quotients, with lifts. There is no need to generate the unitriangular kernel.

Here are details of the ordinary queries. Encode the isomorphism of quadratic spaces of relations by the inclusion $Z^*\to V\otimes V$ using symmetric tensors. To prescribe partial maps on successive quotients, include each quotient $V/L_i$ with its natural projection from $V$ and pin specified vectors in it. The number of such quotients may grow. They can all be encoded at once by their direct sum $D$, the single map $V\to D$ given by all projections, and an action of the coordinate algebra $k^s$ on $D$ by its $s$ summand projections. Fix this coordinate space pointwise by marking the first basis vector and the shift taking each basis vector to the next and the last to zero. This forces block preservation without needing a distinct field element for each summand. Collect the pinned vectors, supported individually in their named summands, as columns of one map from another space fixed by a shift and a vector. Omit empty lists. This is a constant signature of tensors of order at most three, permitting a single ordinary tensor query by [Chen, Grochow, Qiao, Tang and Zhang, Theorem 4.1](https://arxiv.org/pdf/2306.03135).

Choose an ordered basis of each successive layer. A layer vector is pinned in the quotient by the previous flag term. Its image has at most $3^w$ candidates by functoriality. Comparing flag dimensions first, and successively retaining feasible pins, finds a full projected transporter if one exists. For the source stabilizer use the following procedure to avoid paying twice for the number of candidates. Work backwards from the pointwise stabilizer of the entire list. At each level, given generators of the next stabilizer, skip any candidate in the current orbit of the next vector. Test the others, completing a representative only on success and adjoining it to the generators. A failure remains a failure. When all are exhausted the subgroup has the full orbit and contains the point stabilizer, hence is the full prefix stabilizer. Each success at least doubles the generated subgroup, so over all levels there are at most $n^2\log_2 3$ such completions. Orbit traversal takes polynomial time per point with at most $3^w$ points. A completed projected representative can be lifted by pinning the actual vectors in adapted order. At each step the layer image is already fixed, and the lower coefficients can be recovered one at a time by adding a quotient killing only the still unknown previous basis directions other than the direction under test. Its target kills the corresponding already fixed images. Retain the known coefficients in each tested class. Three choices suffice per coefficient. All these queries fit the same signature. This proves the stated bound. The representative signs generate the stabilizer sign image, and translating by the transporter gives the answer.

## A family invisible to rank-one searches

Take $V$ with variables $t,x_i,y_i,z_i$ for $1\le i\le r$, and put $z_0=0$. Take as generators of $Q$ the three quadrics per block
$$
x_i^2-y_i z_i-t z_{i-1},\qquad
y_i^2-x_i z_i-t z_{i-1},\qquad
z_i^2+x_i y_i-t z_{i-1}.
$$
The squares give independence. There is no common radical. Indeed comparing the coefficients of $x_i,y_i,z_i$ in the respective polar contractions forces all block coordinates to vanish, and then the term involving $t z_1$ forces the last coordinate to vanish for $r\ge2$. No nonzero square belongs to $Q$ even after extending scalars. Its $t$ coefficient must vanish by the absence of $t^2$. Cross-block terms force support in a single block. Comparing a square with coefficients $a,b,c$ on that block gives $a^2=bc,b^2=ac,c^2=-ab$, impossible unless all vanish by multiplying the three identities.

For one undeformed block write $q_1=x^2-yz,q_2=y^2-xz,q_3=z^2+xy$. In degree three the nine products of these by $x,y,z$ are independent and the quotient has basis $xyz$. Indeed the cubes reduce to $xyz,xyz,-xyz$, and the six mixed monomials with a square vanish in two cycles, for example $x^2y=y^2z=xz^2=-x^2y$ after the appropriate substitutions. Independence follows because the relations give only those two signed cycles and the three cube relations. For several disjoint blocks the degree-three products are still independent, by multidegree and independence of the quadrics within a block.

Now set $t=0$ in any expression of a cube as a sum of linear multiples of the deformed quadrics. The multipliers modulo $t$ are unique. In block $i$ they must be $a_i x_i,b_i y_i,c_i z_i$ with $a_i+b_i-c_i=0$, where $a_i,b_i,c_i$ are the coefficients of the original linear form. Comparing terms linear in $t$, the mixed block products
$$
z_{i-1}(a_i x_i+b_i y_i+c_i z_i),\qquad i\ge2,
$$
cannot be canceled by constant multiples of the undeformed quadrics. Thus every later block vanishes, and the missing $t^3$ forces zero coefficient of $t$. The kernel is exactly the first block plane $a_1+b_1-c_1=0$.

Quotienting by that plane identifies $x_1=y_1=-z_1$ and supplies the relation $z_1^2=0$. At this stage the same argument applies with a single initial variable $z_1$ and its square relation replacing the first block. The degree-three products remain independent modulo $t$, and the mixed terms again force every later coefficient to vanish. Hence the next kernel is precisely this line. Removing it restarts the construction on the remaining blocks. Finally only $t$ remains. The widths are therefore two and one throughout. Dual multiplication defines the required algebra with $\dim A=6r+2$, and odd $r\ge3$ gives even tangent dimension, avoiding automatic sign reversal by negative scalar dilation.
