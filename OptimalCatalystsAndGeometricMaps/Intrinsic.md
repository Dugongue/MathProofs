# Tensor isomorphism and stabilizer components inside unique shortest cubic schemes

For each rational three-tensor we construct a concise rational cubic with a unique shortest complex spanning scheme. Its border rank and that scheme are supplied. The Artin algebra parametrizing shortest schemes has radical cube zero. Isomorphism of these abstract algebras is as hard as tensor isomorphism. Moreover the full input transporter is recoverable, every transporter lifts, and over an algebraic closure the stabilizer component groups agree.

Compare the tensor isomorphism reductions of [Grochow and Qiao](https://arxiv.org/abs/1907.00309), the [seven object types](../TensorTransportRecovery/SevenTypes.md), [Ganz on cubic rank](https://hexagonmath.org/2612.05202v1) and the [intrinsic quadratic decoder](../CatalystBoundsAndGeometricRealizations/Cubics.md). The paired variables in the latter construction single out separate equations. Here we make arbitrary changes of equation basis lift, and determine the additional symmetries.

We use finite-dimensional spaces over the rationals and allow arbitrary characteristic-zero field extensions in all isomorphism tests. Automorphism groups are linear algebraic groups. A transporter from a bilinear map $T:X\times Y\to Z$ to $T'$ is an invertible triple satisfying $T'(ax,by)=cT(x,y)$. In the symmetric case use the same input change twice. Comparisons are for matching formats.

## 1. A basis-independent realization

Let $B:E\times E\to D$ be symmetric with zero common radical. Write $e=\dim E$, $d=\dim D$, and suppose $d>2$ and $E$ is spanned by vectors whose multiplication under $B$ has rank below $d$ (automatic if $d>e$). Take $U$ of dimension two and $W=\operatorname{Hom}(U,D)$. Define
$$
 V=U\oplus E\oplus W,\qquad A(B)=k\oplus V\oplus D.
$$
Use the usual unit, let $D$ annihilate all positive degrees, and prescribe the symmetric product
$$
 \mu((u,x,w),(u',x',w'))=B(x,x')+w(u')+w'(u).
$$
The image spans $D$ by evaluation, and associativity follows from vanishing triple products.

**Theorem 1.** The graded algebra $A(B)$ is presented entirely by squares of linear forms. It occurs as the local algebra of the shortest-scheme incidence of one concise rational cubic, in both symmetric and independent slots. There is only one geometric shortest scheme. The construction, table, common border rank and witness have polynomial bit complexity.

**Proof.** In the symmetric algebra on $V$ impose squares of vectors with zero product. Products within $U$ and within $W$ vanish by polarization. Also $uw=0$ when $w(u)=0$. With basis $u_1,u_2$ of $U$ write $w_i(a)$ for the map sending $u_i$ to $a$ and the other basis element to zero. Applying the last relation to $u_1+u_2$ and $w_1(a)-w_2(a)$ identifies the products $u_i w_i(a)$ for both indices. Denote their common value by $[a]$.

For $i\ne j$ the vector
$$
 x+t u_i-(2t)^{-1} w_i(B(x,x))
$$
has zero product for any nonzero $t$, and so does its sum with $w_j(a)$. Subtracting squares gives $xw_j(a)=0$. Expanding the original square at $t=1,-1$ now gives $xu_i=0$ and $x^2=[B(x,x)]$. Thus all quadratics reduce to $[a]$, and these kill every generator by the relations just proved. Their independence for basis elements follows in $A(B)$. It suffices to take basis elements and pairwise sums for polarization, basis elements for $a$ and the two displayed values of $t$. All relations used arise from polynomially many squares of polynomial bit length.

As in [Cubics, Theorem 2](../CatalystBoundsAndGeometricRealizations/Cubics.md), the linear forms being squared span $V$, since otherwise the quotient would surject onto a polynomial algebra in a positive number of variables. Name them by variables, impose their linear dependencies by rational elimination, and impose the individual squares. This is exactly the input of [Infinitesimal, Theorems 2 and 3](../IncidenceAndCatalystLaws/Infinitesimal.md). Those theorems realize the entire algebra by the diagonal completion construction and identify it with both spanning incidences, with the stated rank, witness and polynomial bounds. The algebra is local with nilpotent maximal ideal, giving uniqueness. $\square$

**Theorem 2.** Every abstract algebra isomorphism $A(B)\to A(B')$ induces a transporter of the symmetric maps. This projection has a section compatible with composition. On automorphism groups the kernel is connected. More precisely the transporter, as a variety, is the product of the original transporter with
$$
 \mathrm{GL}(U)\times\mathbb A^{(\dim V)d+2e+d}.
$$

**Proof.** Recover $V$ and $D$ as the first two radical quotients. Multiplication by an element of $V$ has rank $d$ when $u\ne0$ by evaluation. The span of elements of smaller rank is exactly $H=E\oplus W$, because a spanning set of $E$ has rank below $d$ and pure $W$ vectors at most two. The radical of the restriction to $H$ is $W$ by hypothesis. Hence the induced pairing on $H/W$ is precisely $B$. A transporter $(a,c)$ lifts by fixing $U$, acting by $a$ on $E$, by $c$ on $D$ and by postcomposition with $c$ on $W$.

In the kernel we may first remove any change $g$ of $U$ by lifting it with $w\mapsto wg^{-1}$. With $U,E,D$ fixed on the indicated quotients, $W$ is fixed pointwise by its evaluation pairing. A graded map left over has the form
$$
 x\mapsto x+\phi(x),\qquad u\mapsto u+f(u)+h(u)
$$
with $\phi,h$ valued in $W$ and $f$ valued in $E$. The mixed products force $\phi(x)(u)=-B(x,f(u))$. The remaining condition is
$$
 h(u)(v)+h(v)(u)=-B(f(u),f(v)).
$$
Thus $f$ is free and $h$ is determined up to an alternating $D$-valued form on $U$. Conversely these equations preserve all products. Arbitrary ungraded lifts add a free map $V\to D$. These decompositions and inverses are regular by block extraction and invertible matrix operations, giving the product assertion. $\square$

## 2. Three independent slots with no marked subspaces

**Theorem 3.** For positive-dimensional slots, arbitrary three-tensor transporters reduce to the symmetric transporters of Theorem 2 with a composition-preserving section and connected kernel.

**Proof.** Write $p=\dim X$, $q=\dim Y$. Choose auxiliary spaces $L,R$ of distinct dimensions $l,r$ both greater than $p+q$. Use
$$
 E=X\oplus Y\oplus L\oplus R,\qquad
 D=Z\oplus(X\otimes L)\oplus(Y\otimes R)
$$
with no further output coordinates. Specify the symmetric map by its only nonzero types of pairings
$$
 B(x,y)=T(x,y),\quad B(x,a)=x\otimes a,\quad B(y,b)=y\otimes b
 \quad(a\in L,\ b\in R).
$$
The two full tensor products force zero common radical by testing against each summand. The subspace $N=L\oplus R$ consists exactly of vectors of multiplication rank at most $p+q$. Indeed a nonzero $X$ or $Y$ coordinate contributes at least $l$ or $r$ by testing against its auxiliary space. In $E/N$ multiplication against $N$ has ranks $0,l,r,l+r$ according as neither, only the first, only the second or both coordinates are nonzero. This recovers $X,Y$ in the quotient and then $L,R$ as annihilators inside $N$. The image $B(E,N)$ spans the two auxiliary output blocks, and the cross pairing modulo them is $T$ with its original output $Z$.

Each pure summand of $E$ has rank below $d$, since at least one whole auxiliary output block is missed. Thus Theorem 2 applies even for one-dimensional original slots. Every input transporter lifts by the indicated maps on the three original spaces, identity on auxiliary input spaces, and induced maps on the tensor products. For the kernel remove changes on $L,R$ by their natural lifts. The remaining input shears are maps $X\oplus Y\to N$. Vanishing of squares on $X,Y$ forces the $X\to L$ and $Y\to R$ components to vanish. The remaining pair $s:X\to R$, $t:Y\to L$ must satisfy
$$
 x\otimes t(y)+y\otimes s(x)=j(T(x,y))
$$
in the auxiliary output for some $j:Z\to B(E,N)$, precisely the allowed shear on $Z$. These are linear constraints. They suffice because the auxiliary output is fixed by the mixed products with $N$. Keeping $j$ as a linear unknown also accounts for any unused output coordinates. Thus the kernel is a product as a variety of general linear groups and an affine space. $\square$

**Theorem 4.** Isomorphism of supplied incidence algebras of unique shortest cubic schemes is tensor-isomorphism hard by a polynomial-time many-one reduction, even with radical cube zero and Hilbert function fixed at each input format. On the constructed family a transporter can be recovered by linear algebra from any algebra isomorphism in the constructed coordinates. Over an algebraic closure the component group of the algebra automorphism group is that of the input tensor stabilizer.

**Proof.** Take $l=p+q+1,r=l+1$ in Theorem 3. All dimensions depend only on the input format, and the Hilbert function is $(1,2+e+2d,d)$. Compose with Theorems 1 and 2. The triangular filtrations used in both projections have known coordinate bases in these presentations. Reading off their quotient maps therefore needs no solution of a rank minimization problem. The sections and product descriptions give a connected extra factor in the variety of automorphisms. Each component consequently projects onto exactly one component with connected fibres, inducing the group isomorphism on components. This argument concerns abstract algebras, with no requirement that the isomorphism come from a linear substitution on the cubic. $\square$

## 3. Keeping every embedded symmetry

**Theorem 5.** Suppose a projective scheme $S\subseteq\mathbf P(E)$ over the rationals is cut out as a scheme by quadrics, and their common polar radical is zero. There is a unique-shortest-scheme cubic as above such that its incidence algebra intrinsically recovers the embedded scheme and the full group of projective linear transformations preserving it. More precisely this group is a quotient of the algebra automorphism group with connected kernel, with surjectivity on points over every extension field. Thus their geometric component groups agree.

**Proof.** Take the entire space $I_2$ of quadrics vanishing on the scheme. Polarization gives a surjection $\operatorname{Sym}^2 E\to I_2^*$ by duality. Use this as $B$, enlarging the output by a zero summand until $d>\max(e,2)$. Theorem 2 gives the map intrinsically on the quotient $H/W$. The equations $B(x,x)=0$ there recover the original projective scheme with its full structure.

The image on $E$ of the symmetric transporter group is precisely the linear stabilizer of $I_2$. Indeed preserving the kernel of the displayed surjection is necessary and sufficient to induce an invertible map on its image, which extends by the identity on the added summand. The kernel on $E$ is an invertible change on the added summand and an arbitrary shear into the image. Projectivizing adds a scalar kernel, also connected. A projective linear transformation over a field admits an invertible matrix representative over that field. Preserving the scheme is equivalent to preserving its full space of quadrics, which commutes with field extension by flat base change. Together with the lifts in Theorem 2 this proves surjectivity. Connectedness follows also by parametrizing the kernel using the scalar, its induced square on the image, the extra invertible block, the shear and the kernel in Theorem 2. $\square$

**Theorem 6.** Every nonempty projective scheme over the rationals admits such a realization after an embedding, including recovery of the projective stabilizer for that embedding.


**Proof.** Use the quadratic presentation argument in [Cubics, Theorem 2](../CatalystBoundsAndGeometricRealizations/Cubics.md). Embed the resulting projective space as a hyperplane in one extra coordinate $z$. Add all products of $z$ with every coordinate including itself. On each projective chart these impose precisely the hyperplane equation, hence preserve the full scheme. Their common polar radical is zero, since $z^2$ first forces the last coordinate of a radical vector to vanish and the mixed products then force every other coordinate to vanish. Theorem 5 applies to this embedding. The group recovered is the ambient projective stabilizer, which may have elements acting trivially on the scheme. $\square$
