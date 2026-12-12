# A second route to finite generation for point orbits

*Research draft. This proof uses the elementary geometry in [the point paper, §§2–3](https://github.com/Dugongue/MathProofs/blob/5beae12eb59103a5403d653d1a71af0588a0e282/ManinGanzPointOrbits/Points.md) and the [group paper](AlgebraFurther.md). It avoids both Picard number specialization arguments.*

## 1. Goal

The [rank-seven approach](OrbitFurther.md) proposes a simply connected projective example of Kodaira dimension zero with finitely generated full automorphism group and universal point orbits. Here we recover the finite generation, point orbits, point blowup and point deletion results without determining the Picard number. The price is that in the higher-rank case the variety is uniruled.

The earlier bundle method allowed a positive-dimensional group of vertical automorphisms. We arrange instead that distinct line summands have no maps between them and that one point in one fibre eliminates the remaining torus.

## 2. The unpinned system

Use the surfaces with two ordinary nodes and an $A_2$ point from the point paper. Choose the residual rank-one quadratic to be minus a square. These rational choices are Zariski dense in the rank-one cone. The two exceptional lines $E_+,E_-$ then split over $\mathbb Q$ and meet in the rational point $o$ fixed by the deck group. Each deck involution exchanges the two lines, since the derivative of a root exchange induces a reflection on the nondegenerate binary quotient of the tangent cone. The pure-square coefficients are nonzero. Even words preserve both lines individually.

Let $M$ denote the span of the coordinate classes, $C,D$ the two ordinary exceptional conics and $H_S$ the sum of the three coordinate classes on a surface $S$. The coordinate descent in [§3 of the point paper](https://github.com/Dugongue/MathProofs/blob/5beae12eb59103a5403d653d1a71af0588a0e282/ManinGanzPointOrbits/Points.md) shows that the subgroup preserving $M_{\mathbb Q}$ and each of the four exceptional curves is exactly the even deck words, in arbitrary Picard rank.

Form $W$ as in [the rank-seven paper, §7](OrbitFurther.md) using these surfaces of unspecified rank, the unpinned system including both extra endpoint vertices, four individual curve marks per surface copy, small diagonals and graph constraints at distinct rational levels of the auxiliary K3 surface $T$. Product descent and recovery of the centers there do not use the rank. Let $G$ be the subgroup of automorphisms of $W$ preserving $M_{\mathbb Q}$ on each nonlevel factor. Then $G$ is precisely the solution group of [§3 of the group paper](AlgebraFurther.md), by the coordinate descent and faithfulness of the first conic actions. In particular $G$ is finitely generated, and all its elements are rational.

At one unused level put the points $1,s$ on the output conics of the two extra vertices, using one copy each, and use $o$ in every other surface coordinate. Write $p_0(s)$ for this embedded line. At another unused level take the point $b$ with every coordinate equal to its $o$. Every member of $G$ fixes $b$. The orbit relation of $G$ on the points of the line is exactly $t\in N(s)$, because the endpoint pair runs over $K\times_{K/N} K$ and the first endpoint must fix $1$, which has trivial stabilizer in $K$.

## 3. A bundle without off-diagonal maps

On each nonlevel surface take the geometric integral lattice
$$
 U_S=\left(M+\langle C,D,E_+,E_-\rangle\right)^\perp .
$$
It is negative definite by the Hodge index theorem, since $H_S$ has positive square. No nonzero element is effective. Indeed an effective representative would have intersection zero with $H_S$, hence be supported on the four exceptional curves since this class is pulled back from an ample class downstairs. Their intersection matrix is negative definite and the representative is orthogonal to all of them.

If every $U_S$ is zero, $G$ is already the full group by orthogonality and one may take $V=W$ with the proof in §7 of the rank-seven paper. Otherwise choose on each copy a finite spanning set of nonzero classes of $U_S$, closed under Galois and deck actions by taking orbits of a basis. This is finite by negative definiteness. Pull these classes to $W$, take their union with zero and use each distinct class exactly once. Pullback is independent across the factors, by restriction to slices on the product and injectivity through blowups. The difference of two distinct selected classes is never effective. Indeed on at least one surface its component is a nonzero member of $U_S$, and global sections of an external tensor product are the tensor product of global sections. Pullback to $W$ preserves this space by normality downstairs and proper birationality.

For each selected class take the geometric line bundle representing it and trivialize its fibre at $b$. The class determines the bundle since the underlying K3 surfaces have trivial Picard variety and the classes were pulled back. Two such rigidified representatives of the same line bundle are uniquely isomorphic respecting the trivializations, because global units are constant. Consequently the direct sum descends to a bundle $\mathcal E$ over $\mathbb Q$. More explicitly one may first define all representatives and trivializations over a finite Galois extension, then match the conjugates by their unique normalized isomorphisms. Geometrically isomorphic lines over that extension are isomorphic there by base change for sections of their quotient, and uniqueness gives the descent cocycle. The zero class gives a distinguished trivial summand.

Put $P=\mathbb P_W(\mathcal E)$ with the quotient convention. Let $c$ over $b$ be the sum of the normalized fibre functionals, viewed as a one-dimensional quotient. It is rational by construction. Every member of $G$ permutes the selected classes and fixes $b$, so has a normalized lift preserving $c$ and the section from the distinguished trivial quotient. Define
$$
 V=\operatorname{Bl}_c P,\qquad p(s)=\text{the distinguished section over }p_0(s)
$$
using the unmodified open. This is a fixed smooth projective simply connected variety, by the projective bundle and smooth blowup constructions.

## 4. No extra automorphisms

Work geometrically. Every automorphism of $P$ projects to an automorphism of $W$. Indeed for $d=\dim W$ the space of global $d$-forms on $P$ is the pullback of the one-dimensional space on $W$, by local triviality and vanishing of positive-degree forms on projective space. On $W$ this dimension follows by birational invariance from the product of K3 surfaces. At a general point the kernel of the form is exactly the vertical tangent space, so the projection of the image is constant along the geometric generic fibre in characteristic zero. The induced base map is regular everywhere by local sections, and the same holds for the inverse.

A base automorphism $g$ admitting a lift must satisfy $g^*\mathcal E\simeq\mathcal E\otimes L$ for a line bundle $L$, by the projective bundle formula for the Picard group and pushforward of the relative hyperplane bundle. The multiset of line summands is intrinsic. Indeed composing an isomorphism and its inverse on one line writes its identity as a sum of scalars. A nonzero term matches that line isomorphically to a line on the other side, which can then be cancelled by block elimination. Thus differences of summands recover the direct sum of the rational spans of the $U_S$, since zero was included. Product descent on $W$ already singles out each copy and the four exceptional curves on it. Intersecting with each copy's Picard subspace recovers its own $U_S$ rationally. Taking the orthogonal complement on that K3 of this space together with the four exceptional classes recovers $M_{\mathbb Q}$. Hence $g\in G$.

Compare a lift with the normalized one. For a vertical automorphism the twist above translates a finite set of classes to itself, hence is torsion. The Picard group of $W$ is torsion-free by the blowup formula and the corresponding fact on a product of K3 surfaces, also immediate from simple connectivity and the exponential sequence over $\mathbb C$. Thus the vertical automorphism is induced by a bundle automorphism up to scalars. All off-diagonal maps vanish by §3. A diagonal automorphism preserving $c$ has equal entries since all the fibre functionals are nonzero. Consequently the stabilizer of $c$ is precisely the normalized copy of $G$.

## 5. Extending across the missing fibres

An automorphism of $V$, an isomorphism after one further blowup at the points $p(s),p(t)$, or an isomorphism of the corresponding complements induces a birational self-map of $P$. The same $d$-form argument applies birationally by extension across codimension two. The induced base map extends everywhere by taking local sections avoiding all the finitely many exceptional or deleted points and using the target blowdown. Such local sections exist since the projective fibres have positive dimension. The inverse extends too.

Outside the projections of the source points and the inverse images of the projections of the target points the map is an isomorphism of projective bundles. It extends uniquely to an automorphism of $P$. In local trivializations over the identified bases it is a map to the affine group $\mathrm{PGL}_{\operatorname{rank}\mathcal E}$, and regular functions extend across the omitted codimension at least two on the smooth base. Thus the extended map commutes with the blowdowns by separatedness. The center $c$ and the moving point cannot be exchanged since the automorphism downstairs fixes $T$ and their levels differ. With a deleted point one can also distinguish the missing image from the positive-dimensional fibre directly.

It follows that $\operatorname{Aut}(V)=G$ and that both unmarked isomorphism tests recover exactly the orbit comparison $t\in N(s)$. Conversely the normalized lifts give all required witnesses over $\mathbb Q$ for rational parameters. The finite generation and universal conjugacy of the full group follow from [the group proof](AlgebraFurther.md). The orbit complexity follows by using $s=u_i(1)$ as in [the finite-precision paper](FinitePrecision.md) and enumerating words for the upper bound.

One can also apply the finite-precision argument directly to these individual points. Spread out the variety, the parametrization, the two varying conic coordinates at their common level and the normalized lifts of a finite generating list, including their actions on this product of conics. After inverting one integer the same words act on every reduction. At each modulus a lift with endpoint pair $(1,n)$ for $n\in N$ congruent to $u_i$ carries the reference point to the desired reduction. Thus all the one-point blowups on the hard sequence become isomorphic at every finite precision as well. This argument has no dependence on a generic rank calculation.
