# Quotients retaining one full mode

**Theorem.** Suppose a polynomial-time equivariant construction, compatible with geometric extension, extracts a three-tensor by restrictions or quotients on two modes and leaves the third mode intact. Suppose one of the modified modes has fixed bounded dimension $m$, and the strict endomorphism algebra with this mode as the slice index has dimension $d$ at most a fixed constant. Use the actual dimension $d$, computed by linear equations, throughout. Ordinary equivalence of the original tensor to any target is decidable deterministically in polynomial time over explicit finite fields, with a polynomial-size union of multiples describing the successful extension degrees. We require the construction to induce ordinary changes on the extracted tensors under comparison, with exactly the original action on the intact mode. Use invariant tests and reject incompatible target data.

Neither the original nor the extracted tensor must have a finite projective stabilizer. The extraction can discard most slices. Below we give an intrinsic extraction using quadrics, and show that it reaches scalar-centroid balanced cubes even with zero projective Lie stabilizer.

## Keeping the parameter space small

Call the extracted tensor the quotient for brevity. Use an ordinary slice matrix $P$ of size at most $m$, and write $H(P)$ for the linear intertwiner system for the other two quotient changes, using an inverse transpose on one side. Require nullity exactly $d$, necessary at every invertible lift by strict endomorphism invariance. Use the polynomial coefficient rank tests of *Deterministic ordinary equivalence for a fixed number of slices*. At rank $r$ the same proof supplies a polynomial list of polynomial columns spanning the kernel at every such specialization, by taking coefficients of
$$
\det(UHV)I-V\operatorname{adj}(UHV)UH
$$
for the two monomial compression matrices of inner size $r$. At rank zero use the identity. Write the columns as $v_i(P)$.

Use $d$ extra variables $t_j$ and form $w_j=\sum_i t_j^i v_i(P)$. Impose rank $d$ on these $d$ columns and use $d$ more variables for the coefficients of a linear combination representing the chosen intertwiner. Require both matrices invertible. Above any fixed geometric $P$ with the required nullity, the choices of $t_j$ giving a basis form a nonempty open of affine $d$-space. Indeed the single-parameter curve spans the kernel by the polynomial identity principle, so one may successively choose independent values. For any actual intertwiner the coefficients in the selected basis are unique and vary regularly by the local minor formulas.

Now impose just one additional condition. The change on the intact mode coming from this intertwiner must extend to a comparison of the original tensors. With this mode taken as ordered slices, this is exactly the ordered Hom and composition-rank test of the cited proof. Its number of equations may grow, but its entries depend only on the variables already present. Any inverse entries needed here are adjugates divided by determinants already required nonzero. The source strict endomorphism algebra for this new orientation is constant under invertible substitution and may have arbitrary dimension. Clear denominators. Use the same single auxiliary line and inverse variable for nonvanishing lists as in the cited proof. All matrices and polynomial degrees stay polynomial since there are only two stages of compression and a fixed number of variables.

## Descent without compatibility equations on discarded modes

The geometric set of successful quotient triples is the intersection of the quotient transporter with the inverse image, under projection to the intact mode, of the projected original transporter. Each is a coset of a closed subgroup when nonempty, so their intersection is empty or a coset of their intersection groups. Every original equivalence induces a successful quotient triple. Conversely, a successful triple by definition has an original lift agreeing on the intact mode. There is no requirement that the chosen quotient changes on the two other modes equal the ones induced by that lift.

Above each irreducible component of this coset the choices of the $t_j$ form a nonempty open in its product with affine space, with coefficient variables determined regularly. The auxiliary line construction again gives a nonempty open in a product with a line. Thus the affine scheme used for elimination has the same geometric connected components with Frobenius action as the successful coset. No rational auxiliary parameters need exist. Apply *Computing the geometric component algebra without factoring* and Lang's theorem to the coset. A rational successful triple has a rational original lift since its ordered lifts form a torsor under the connected unit group of the original strict endomorphism algebra. This proves the decision and extension assertions. We do not identify the full component count of the original transporter with that of this auxiliary coset.

## A quadratic extraction

View a concise cube as a space $S\subset X\otimes Y$ of matrices indexed by the third mode. Let $K$ be the annihilator in $(\operatorname{Sym}^2 S^*)^*$ of all restricted two-row two-column minors. Embed this dual symmetric power in $S\otimes S$ by dualizing the multiplication map. Let $L\subset S$ be its first-factor support and $U\subset X$ the first-factor support of $L$. Project $S$ to $(X/U)\otimes Y$ and use a basis of its image as slices. The result retains the entire $Y$ action. These operations are intrinsic linear algebra, including in characteristic two. For a fixed tensor they commute also with scalar extension to dual numbers, by exactness of extension from the field. Thus infinitesimal automorphisms preserve the recovered spaces.

## Examples with no projective Lie direction

Let $m=8$, take $n$ large, $s=\lceil(n-m)/2\rceil$ and choose $X=U\oplus X'$ with $\dim U=s$, $\dim X=n=\dim Y$. In a basis $u_j$ of $U$ take
$$
L_0=\bigoplus_{j=1}^s u_j\otimes W_j,
$$
where $W_j$ are disjoint coordinate blocks of $Y$ of dimension one or two totaling $n-m$. Let $S$ be spanned by $L_0$ and $m$ matrices $M_i$ with bottom parts $A_i\in X'\otimes Y$ and arbitrary top parts subject to the condition below.

Choose $A$ with zero projective Lie stabilizer and every nonzero geometric combination of rank greater than $m$. Such choices exist uniformly over finite fields for large $n$. The first test holds with probability tending to one by the rectangular theorem in *Fixed numbers of matrix slices over every finite field*, since the aspect ratio tends to two. A geometric combination of rank at most $m$ would yield a rational combination of rank at most $m^2$ by spanning its Frobenius conjugates, taking a basis of at most $m$ and descending their span. The rational exception has probability tending to zero by a union bound over $q^m$ combinations and at most $q^{m^2(\dim X'+n)}$ matrices of rank at most $m^2$ by rank factorization.

Require in addition for each $j$ that
$$
(X')^*\longrightarrow (Y/W_j)^m,\qquad
l\longmapsto (A_i(l)\bmod W_j)_i
$$
be injective. For a fixed rational nonzero $l$ the failure event costs $m(n-\dim W_j)$ scalar equations on independent uniform matrices. Union over $j,l$ gives the assertion simultaneously with the other requirements. Choose the tuple of top rows at each $j$, modulo $W_j$, outside this map's image. This is possible by dimension.

**Recovery.** All the elementary rank-one generators of $L_0$ have squares in $K$. We prove $K\subset L_0\otimes L_0$. First the bottom minors detect every quadratic coefficient among the $m$ quotient coordinates. Indeed there is a geometric $l$ for which the $A_i(l)$ are independent. The incidence of a projective combination and a vector in its kernel has dimension at most $(m-1)+\dim X'-(m+1)<\dim X'$. For an annihilating tensor with symmetric coefficient matrix $(c_{ij})$, testing minors with row functionals $l,l'$ gives
$$
\sum_{i,j}c_{ij} A_i(l)\wedge A_j(l')=0.
$$
Project the second factor modulo the span of the $A_i(l)$, interpreting the equation in the tensor product via $v\wedge w\mapsto v\otimes w-w\otimes v$. Independence forces each row combination $\sum_j c_{ij}A_j(l')$ into that span for every $l'$, impossible for a nonzero row by the rank hypothesis.

For a mixed term, fix any top row. The top-bottom minors now give $\sum_i w_i\wedge A_i(l')=0$ for all $l'$, where $w_i$ are that row of the corresponding $L_0$ coefficients. If some $w_i$ is nonzero, projecting modulo their span on the second factor and applying a functional on the first gives a nonzero combination of the $A_i$ of rank at most $m$. Thus all mixed terms vanish. This proves $L=L_0$ and recovers $U$.

**Rigidity.** The tensor is concise by the supports of $L_0$ and the quotient. In an infinitesimal projective symmetry the action on $X$ preserves $U$ and induces, together with the $Y$ action, a symmetry of the quotient matrix space. By the Lie test both induced actions are scalar. Subtract these scalars so the $Y$ action and the action on $X/U$ vanish. The action on $U$ must be diagonal by the disjoint $W_j$. The residual change of each $M_i$ must land in $L_0$. On row $j$ it consists of the diagonal scalar times its chosen row tuple plus the image of the shear functional $l_j\in(X')^*$. The outside-image condition forces that scalar to vanish, and injectivity forces $l_j=0$. Thus the two large actions vanish after scalar normalization and independence forces the slice action to be scalar. The projective Lie algebra is zero. In particular every pair adjoint and the centroid are scalar. These examples therefore have no grading direction to recover.
