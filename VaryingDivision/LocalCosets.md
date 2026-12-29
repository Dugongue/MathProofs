# A finite coset bound for moving division groups in vector extensions

We apply [the finite list of formal directions](FormalDirections.md) to logarithmic equations over local fields and to division points over number fields. The abelian quotient may have arbitrarily many simple factors.

### A consequence for curves

Let $A$ be any positive-dimensional abelian variety over a number field $K$, with dimension $g$. Let
$$
 0\longrightarrow V\longrightarrow G\xrightarrow{\pi}A\longrightarrow0
$$
be its universal vector extension. Fix $D\ge1$ and a closed family $X\subset S\times G$ of finite type over $K$. There is a single finite bound on
$$
 \#\pi\big(X_s(\overline K)\cap\Gamma^{\rm div}\big)
 \tag{1}
$$
for all $[F:K]\le D$, all $s\in S(F)$ such that $X_s$ is a geometrically irreducible curve whose projection lies in no translate of a proper abelian subvariety, and all finitely generated $\Gamma\subset G(F)$ of rank at most $2g-1$. Here $\Gamma^{\rm div}$ means all points with some positive multiple in $\Gamma$. There is also a uniform bound on the number of points themselves.

Neither the subgroup nor a containing finite-rank group is fixed. The proof gives a stronger concentration statement in higher dimension. The exceptional cosets come from a finite list independent of the local logarithmic equations.

## 1. A local theorem

Let $E$ be a finite extension of $\mathbb Q_p$. Let
$$
 0\to\mathcal V\to\mathcal G\xrightarrow{\pi}\mathcal A\to0
$$
be an extension of an abelian scheme by a vector group over a finite-type $E$-base $S$, and $\mathcal X\subset\mathcal G$ closed. We consider either of two situations.

* The group is fixed over $E$, pulled back to $S$, and the parameter is arbitrary in $S(E)$.
* The group varies and the parameters are in a fixed compact subanalytic subset of $S(E)$.

At $s$ abbreviate the data by $G,V,A,X$. Choose any $E$-linear subspace $U\subset\operatorname{Lie}G$ and any $a\in\operatorname{Lie}G$. Use the group logarithm, constructed below, and set
$$
 Z=\{x\in X(E):\log_G x\in a+U\}.
$$
Use the finite list of positive-dimensional $B\subset A$ from [Formal directions](FormalDirections.md). Include $B=0$ as a separate possibility. For $B\ne0$ the admissibility test at $x$ is
$$
 \dim_x(X\cap(x+\pi^{-1}B))
    >\dim C(B)-\dim(U\cap\operatorname{Lie}C(B)),
 \tag{2}
$$
with $C(B)$ the minimal connected lift in $G$ and dimensions taken geometrically. The zero subgroup is always allowed.

**Local theorem.** The set $Z$ can be covered using a uniformly bounded number of cosets $y+B$ in the abelian quotient, in the following sense. Each $x\in Z$ projects into one of the cosets for which $B$ is allowed at $x$. The bound is independent of $s,a,U$. The subgroups may be defined over a fixed finite extension of $E$.

For example if (2) fails for every positive-dimensional member at the points of a subset of $Z$, that subset has uniformly bounded projection cardinality. In the universal vector extension case the positive-dimensional groups used for a fibre of dimension $d=\dim X$ have
$$
 \dim B\le\left\lfloor (d+\dim U-1)/2\right\rfloor .
 \tag{3}
$$

## 2. Uniform analytic logarithms

In the varying case, on finitely many compact subanalytic parameter pieces one has a small open subgroup $\Omega_s$ near the identity in every fibre, with a restricted analytic logarithm varying subanalytically. Here are details. Relative étale coordinates near the identity give analytic coordinates on small parameter neighborhoods by the local inverse function theorem. One may work with restrictions of analytic functions from ambient affine coordinates if the base is singular.
 Indeed the relative étale chart is given locally by implicit equations with invertible relative Jacobian, whose coefficients can be lifted to ambient parameters. The formal logarithm is obtained by integrating the relative invariant differential with identity linear term. Its series converges on a smaller uniform ball over a compact parameter neighborhood, since division by positive integers in this integration costs at most a polynomial factor in the degree. On shrinking to a sufficiently small closed coordinate ball the group law and inverse preserve it by their linear parts and the uniform coefficient bounds. The identity for the logarithm holds by its formal identity. Compactness gives a finite cover, using small clopen parameter neighborhoods. In the fixed case make the same construction once, independently of $S$.

The images $\pi\Omega_s$ then form a relatively open neighborhood of the identity in the family of abelian groups of local points, by openness of the smooth projection. Each fibre is an open subgroup of a compact group. There is a single integer $N>0$ taking every point of every $A(E)$ into the corresponding image. Indeed over a compact parameter piece the union of the abelian fibres is compact by properness. The open sets where the $j$-th multiple belongs to the indicated image, $j\ge1$, cover this union. Take the least common multiple from a finite subcover. The fixed case uses compactness of just one abelian group.

Consequently every $z\in G(E)$ can be written after multiplication as $Nz=\omega+v$ with $\omega\in\Omega_s$ and $v\in V(E)$. Put
$$
 \log_G z=(\log_{\Omega_s}\omega+v)/N,
$$
identifying the vector group with its Lie algebra. The local logarithm agrees with this identification on $\Omega_s\cap V(E)$, by agreement near zero and multiplication by powers of $p$. Hence this is a well-defined homomorphism extending the local logarithm. Its graph is subanalytic in the indicated families by existentially quantifying the decomposition. In particular $Z$ is a subanalytic family with $U$ parametrized in Grassmannian charts.

## 3. From germs to finitely many cosets

We first specify the data of the finite list for the definability argument. The construction in Sections 3–5 of [Formal directions](FormalDirections.md) supplies finitely many families over finite covers of locally closed parts of $S$. Each member $B$ comes with a connected lift $C$ projecting onto it. We may test (2) using this $C$ in place of the minimal lift. In fact the proof gives the formal containment with that stronger test for the witnesses on each parameter piece. The stronger test implies the stated one by inclusion $C(B)\subset C$.

The degrees of the fields needed for the list over an $E$-point are uniformly bounded by the finite covers. Finitely many extensions of $E$ of bounded degree occur in a fixed algebraic closure by the local finiteness theorem for $p$-adic fields. Thus a fixed finite extension $E'/E$ contains all members. One can treat the tuples of list parameters as additional variables and work over $E$ by writing $E'$ in an $E$-basis. The tests with $C$ are algebraically constructible by the local fibre dimension theorem and linear algebra. Also the quotient maps $A\to A/B$ may be used in subanalytic families. For instance take the algebraic quotient over each generic point of a parameter variety for $B$ and spread the map, group structure and equality of its kernel with $B$ over a dense open. Noetherian induction gives finitely many pieces. All operations then use just algebraic charts.

At $x\in Z$ the completed germ of the local equations in logarithmic coordinates is given by (1) in [Formal directions](FormalDirections.md). Indeed translation by $-x$ takes the logarithm condition to $U$, and the analytic exponential at zero is inverse to the logarithm. The product-ideal assertion of that theorem implies on a neighborhood of $x$ that
$$
 Z\ \subseteq\ \bigcup_B \pi^{-1}(\pi x+B),
 \tag{4}
$$
using only the allowed list at $x$, including zero.

To justify (4), extend scalars to $E'$ and use the linear equations in the formal theorem. Formal ideal membership descends from an algebraic closure by linear projection of coefficients and then to convergent germs by faithful flatness of completion of the Noetherian local analytic ring. Thus a power of the product ideal vanishes on the analytic solution germ. There are only finitely many generators to consider at each point. In small logarithmic coordinates membership in the Lie algebra of $B$ means that the projected point lies in $B$, by the local inverse function theorem for the subgroup. This proves (4).

Partition $Z$ by which list members pass the stronger tests at $x$, treating repeated members with their particular lifts separately. On any such piece $Y$ the list in (4) is fixed. For each allowed $B$ let $Y_B$ be the locus where
$$
 Y\longrightarrow (A/B)(E'),\qquad z\longmapsto \pi z\bmod B
$$
is locally constant on $Y$. For $B=0$ use the projection itself. The union of the $Y_B$ is dense in $Y$. Indeed every nonempty relatively open subset can be shrunk to a nonempty one covered by the finitely many closed coset conditions of (4) at one of its points. At least one of them has nonempty relative interior there.

The image of $Y_B$ in the quotient is countable, since a locally constant map on a second countable space has countable image. It is subanalytic in families, as local constancy is expressed by quantification over balls. Hence these images are finite with a common bound by [Cluckers, analytic $p$-adic cell decomposition](https://arxiv.org/abs/math/0206161). Indeed in one output coordinate any infinite subanalytic fibre contains an open set, and the cardinalities of finite fibres are uniformly bounded by the number of cells using the parameters first. Apply this to each coordinate in finitely many charts.

The corresponding finitely many cosets are closed, so by density they cover the projection of all of $Y$. Their directions are allowed everywhere on that piece. Summing over the bounded number of possible lists and pieces proves the local theorem. $\square$

## 4. Application over number fields

First take $\mathcal G$ fixed over $K$ and a closed finite-type family as at the start, allowing any vector extension of $A$. Fix $D$ and an embedding into an algebraic closure of a finite completion of $K$. Take $[F:K]\le D$ and $\Gamma\subset G(F)$ as before. Among points of $X_s\cap\Gamma^{\rm div}$ restrict to those not lying on a translate in $X_s$ of a connected subgroup with positive-dimensional image in $A$.

**Corollary.** These points satisfy the uniform coset conclusion of Section 1 with $U$ the local linear span of the logarithms of $\Gamma$. The dimension of $U$ is at most $\operatorname{rank}\Gamma$. In the fixed group the list of directions may be taken constant, independent of the parameter $s$.

Indeed such points have uniformly bounded absolute degree. To recall why, [Serre's homothety theorem as stated by Baldi, Richard and Ullmo, Theorem 2.1.1](https://ullmo.ihes.fr/publications/maninmumford.pdf#page=7) supplies a fixed power subgroup of adelic units acting as scalars on $A_{\rm tors}$. After multiplying the exponent by $D!$ the assertion holds over every $F$, by taking powers in the action on cosets of the subgroup fixing $F$. If needed take $A$ times a fixed elliptic curve and use its Weil pairing to obtain the corresponding square action on roots of unity. Thus the scalar argument of [Uniform division descent, Sections 3 and 4](VaryingDivision.md) applies directly with the full $A$ in place of the CM part and with $m_0=1$. All differences already project to $A_{\rm tors}$ and there is no torus kernel. It gives a fixed positive $m$ with $mx\in G(F)$. The fibre of multiplication by $m$ has $m^{2\dim A}$ geometric points, since the vector kernel contributes none to torsion. This proves the degree bound.

One local field $E$ therefore contains the images of all these point fields and parameter fields, by local finiteness. Division points in $G(E)$ satisfy the local equations with $a=0$. Apply the local theorem and restrict to the points under consideration. In the fixed group the direction list comes from [Formal directions](FormalDirections.md) applied over the number field. Each direction at a geometric generic parameter descends to the algebraic closure of $K$ by the rigidity in Section 1 there. It can therefore be spread as a constant subgroup after a finite extension, giving a fixed finite list. If desired take a point from the projected global solution set in each coset that meets it as the translating point, retaining the direction. $\square$

For varying groups over a proper parameter base over $K$, the same coset conclusion holds whenever the absolute degrees of the indicated points are uniformly bounded. Indeed the local parameters lie in a compact space by properness. The degree hypothesis holds unconditionally on fibres with CM abelian quotient by [Uniform division descent](VaryingDivision.md). In general it also follows under either the [small-isogeny hypothesis](IsogenyTransfer.md) or [polynomial growth of rational torsion](PolynomialDivision.md), each taken as a separate arithmetic assumption. No such input is required for the fixed group.

## 5. Proof for curves

In the setting of (1), if a connected subgroup with positive-dimensional projection had a translate in the curve, its projection would be a translate of an abelian subvariety $B$. Irreducibility would force the curve to equal that translate upstairs. The nondegeneracy condition would force $B=A$. But the minimal lift of $A$ is all of $G$ of dimension $2g\ge2$, impossible. Thus every division point on the curve is among those counted by Section 4.

For $B=A$ the right side of (2) is at least one, so strict inequality fails. For any proper $B$, the intersection on the left is zero dimensional at the point, since the irreducible curve is not contained in that inverse image. Again (2) fails. Only the zero direction remains, bounding (1). The projection has finite fibres on these curves by the same argument. Their sizes are uniformly bounded by restricting the finite-type projection of the family to its quasi-finite locus. This proves both claims.

In higher dimension (3) still bounds the possible dimensions of concentration. For example if $d+\operatorname{rank}\Gamma\le2g$, all directions used are proper. If also $A$ is geometrically simple, the zero direction is the only one possible. Vertical fibres can contain infinitely many points, so in higher dimension projection is important. One can count points directly if $\Gamma\cap V=0$, since a vertical difference in the division hull then vanishes.

This is an informal proof. The local theorem concerns genuine local logarithmic constraints on rational points of a fixed finite extension of a local field. It does not identify the global division hull with all algebraic solutions of those constraints.
