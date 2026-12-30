# Dimension four over every number field

For a field $k$ of characteristic zero, let $d(k)$ be the least dimension of an abelian variety whose $k$-endomorphism ring admits a stably free nonfree module of rank one. We use the terminology of [Ganz, *The Grothendieck ring of varieties is not reduced in characteristic zero*](https://hexagonmath.org/pdf/2612.01162v1), Questions 4.21 and 12.6.

**Theorem.** If $k$ admits a Galois extension with group $Q_8$, then $d(k)\le4$. Equality holds when $k$ is orderable. In particular $d(k)\le4$ for **every number field**, with equality for every number field with a real embedding.

The last assertion uses Shafarevich's solvable inverse Galois theorem over number fields, applied to the quaternion group. For the lower bound over ordered fields use Proposition 4.4 of the linked work. We construct the witness directly.

## The twist and its quotients

Let
$$
O=\mathbb Z+\mathbb Z I+\mathbb Z J+\mathbb Z IJ,\qquad I^2=J^2=-1,\quad IJ=-JI
$$
be the Lipschitz order. Its units are the eight signed basis elements, by the sum of four squares norm. Let $E$ be the elliptic curve
$$
y^2+y=x^3-x^2 .
$$
It has discriminant $-11$ and $j=-2^{12}/11$. Its geometric endomorphism ring is $\mathbb Z$, since a CM $j$-invariant is an algebraic integer. The point $(0,0)$ generates a rational subgroup $C$ of order five. Indeed the tangent $y=0$ gives $2(0,0)=(1,-1)$ and the line $y=-x$ is tangent at $(1,-1)$ and passes through $(0,0)$.

Twist $E^4$ by the given quotient of the absolute Galois group onto $Q_8$, acting on the multiplicity lattice $O$ by left multiplication. This is descent by group automorphisms, effective for example because the signed permutation action preserves the product polarization. Denote the resulting variety by $X$. Its endomorphisms over $k$ are exactly right multiplications by $O$, since the geometric endomorphisms are integral matrices and the left action spans $O$.

Modulo five, $O/5O=M_2(\mathbb F_5)$ by sending $I$ to $\operatorname{diag}(2,-2)$ and $J$ to the matrix with rows $(0,1)$ and $(-1,0)$. For a line $v$ in the two-dimensional row space, let $L_v$ be the subspace of matrices with both rows in $v$. It is stable by left multiplication. Therefore
$$
H_v=L_v\otimes C\ \subset X[5],\qquad B_v=X/H_v
$$
are defined over $k$, using the geometric identification $X[5]=(O/5O)\otimes E[5]$ with its twisted Galois action.

## Isomorphisms of the quotients

Transporting a $k$-isomorphism $B_v\to B_w$ through the two quotient isogenies gives a rational right multiplication $a$ on $X$. Both $a$ and its inverse are integral away from five, since the kernels are killed by five. They are also integral at five. Indeed take a basis $c,d$ of $T_5 E$ with $c$ reducing to a generator of $C$. The quotient lattice inside the common rational Tate module is
$$
(O_5+5^{-1}\widetilde L_v)c\ \oplus\ O_5d,
$$
where $O_5=O\otimes\mathbb Z_5$ and $\widetilde L_v$ is the inverse image of $L_v$ in $O_5$. This follows by taking the inverse image of the kernel under the map from the rational Tate module to the group of five-primary torsion points. Right multiplication acts separately and identically in the two coordinates, so the unchanged $d$ coordinate gives $O_5a=O_5$. Thus $a$ is a unit of $O$ carrying $L_v$ onto $L_w$. On lines the central signs act trivially. Every orbit has size at most four and there are six lines. In particular some $B_v,B_w$ are nonisomorphic.

On two copies of $X$ the elementary shears by right multiplications reduce to all off-diagonal block shears with arbitrary two-by-two blocks over $\mathbb F_5$. On the combined row space they generate $\mathrm{SL}_4(\mathbb F_5)$. Indeed they include the elementary matrices across the blocks and commutators through an index in the other block give the remaining elementary matrices. This group carries any plane $v_1\oplus v_2$ to any other such plane, by extending bases and adjusting determinant on the complement. Lifting a word in the shears gives an automorphism over $k$ carrying the corresponding product kernels onto one another. Thus **all** products $B_{v_1}\times B_{v_2}$ are isomorphic.

For a nonisomorphic pair this yields a stably free nonfree rank-one module $\operatorname{Hom}_k(B_v,B_w)$ over $\operatorname{End}_k(B_v)$. Indeed $B_w$ is a summand of $B_v^2$ and the Hom functor is fully faithful on such summands by the matrix description. It also gives a square-zero difference in the ring of varieties, nonzero even modulo the affine line by the stable birational measure and Albanese. This last conclusion concerns the ground field. The twist argument does not assert persistence under arbitrary field extensions.
