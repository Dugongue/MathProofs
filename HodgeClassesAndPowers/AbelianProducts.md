# Curve correspondences for mixed products of abelian varieties

Work over the complex numbers with rational cohomology. We use the rational Hodge theorem stated in the [preprint on CM abelian varieties](https://github.com/openai/math/tree/main/preprints/The-rational-Hodge-conjecture-for-CM-abelian-varieties-October-6-2026). The application to covers also uses the [preprint on abelian covers](https://github.com/openai/math/tree/main/preprints/Abelian-covers-Gale-correspondences-and-the-Hodge-conjecture-for-powers-October-6-2026). The conclusions depend on these inputs. For earlier work via domination see [Abdulali, Theorem 14](https://arxiv.org/abs/1203.4857).

## Statement

Form a product $X$ of an arbitrary CM abelian variety and any finite collection of the following factors with arbitrary multiplicities. Either part may be omitted.

1. A simple abelian variety $A$ with endomorphism algebra an imaginary quadratic field $K$, dimension $n\in\{3,4,5,6\}$ and multiplicities $\lceil n/2\rceil,\lfloor n/2\rfloor$ on holomorphic one-forms. For $n=6$ require a compatible polarization of Hermitian discriminant $-1$ modulo norms.
2. The Jacobian of a cyclic triple cover of the projective line at a tensor Hodge-generic point of its full marked family in the sense of the abelian covers preprint. Take the smooth model of $y^3=\prod_{i=1}^{u}(x-a_i)\prod_{j=1}^{v}(x-b_j)^2$ with distinct finite branch points. Use $(u,v)=(l+1,l+1)$ in genus $2l\ge4$ or $(l+3,l)$ in genus $2l+1\ge3$.

Genericity is required separately for each cover. There is no joint genericity assumption.

**Theorem.** For $0\le 2c\le m$, the largest rational sub-Hodge structure of $H^m(X)$ of types $(p,q)$ with $p,q\ge c$ equals the sum of images under algebraic correspondences of shift $c$ from

$$
H^1(C_1)\otimes\cdots\otimes H^1(C_{m-2c})
$$

for smooth projective curves. The empty product denotes a point. A correspondence of shift $c$ from $Y$ is a rational cycle of codimension $\dim Y+c$ on $Y\times X$.

These images have the stated types and are supported in codimension at least $c$ by projection of the cycle. Thus the theorem proves the generalized Hodge conjecture here, including the rational Hodge conjecture when $m=2c$.

## The two columns

Group isogenous factors together, since isogenies are invertible by algebraic correspondences on rational cohomology. Write $L=\mathbf Q(-1)$. Work with algebraic number coefficients to split endomorphisms. For each distinct non-CM factor choose the $K$-column $V$ of $H^1$ with holomorphic dimension $a=\lceil n/2\rceil$, and put $b=n-a$. A polarization identifies the opposite column with $\bar V=V^\vee\otimes L$. The Rosati involution on $K$ is conjugation. These identifications are algebraic in both directions. The pairing comes from cup product with a power of a polarization, and its inverse bivector comes from the polarization divisor under the exterior algebra description of cohomology, up to a nonzero scalar.

We first verify that the complexified derived Hodge group acts on $V$ as $\mathrm{SL}_n$. Here the Hodge group is the smallest rational group containing the Hodge circle. For item 2, the degree at infinity is divisible by three. Riemann–Hurwitz gives $n=u+v-2$. The polynomial multiples of $dx/y$ and $\prod_j(x-b_j)dx/y^2$ regular at infinity give dimensions $(u+2v)/3-1$ and $(2u+v)/3-1$. These exhaust the genus. Both columns are mixed, so Lemma 4.9 and Proposition 4.11 of the abelian covers preprint give the special linear projection for this order-three character. The standard and dual are inequivalent for $n\ge3$. Their commutant has dimension two, giving precisely $K=\mathbf Q(\zeta_3)$ as rational endomorphism algebra and proving simplicity.

For item 1, the Hodge endomorphism algebra of $H^1$ is $K$ by the description of morphisms of abelian varieties up to isogeny. Thus $V,\bar V$ are irreducible and inequivalent. The center acts by scalars on each. The derived Lie algebra acts faithfully and irreducibly on $V$, since the other action is dual. This derived representation cannot be self-dual. For odd $n$, the traceless part of the circle generator has two eigenvalues with unequal multiplicities, impossible for a self-dual action. For even $n$ the determinant on each column is trivial on the circle. The determinant over $K$ is defined over $\mathbf Q$ as a map to a restriction of scalars, so it is trivial on the Hodge group. The connected center is then trivial by Schur's lemma, and self-duality would contradict inequivalence.

For clarity, the small representation check follows from the Weyl dimension formula. Only types $A$, odd $D$ and $E_6$ can have non-self-dual simple modules by opposition on the Dynkin diagram. For odd $D$ of rank at least five a non-self-dual highest weight involves a half-spin node of dimension at least 16, and the smallest nontrivial $E_6$ module has dimension 27. In type $A_{k-1}$ the fundamental dimensions are $\binom{k}{j}$. Up to dimension six the only interior possibility is the self-dual middle exterior square for $k=4$. By strict monotonicity in the highest weight coefficients, a doubled end node costs $k(k+1)/2$, and both end nodes together cost $k^2-1$ for $k\ge3$. This leaves the standard or dual and the symmetric square for $k=3$ or its dual. A nonzero semisimple traceless generator on the standard has distinct eigenvalues $x,y$, producing three different weights $2x,x+y,2y$ on the square, impossible. For multiple simple ideals the dimensions must be $2\cdot2$ or $2\cdot3$. The first is self-dual. The second, if non-self-dual, uses $\mathfrak{sl}_2$ and $\mathfrak{sl}_3$. Each ideal is rational by its distinct dimension, and the circle must project nontrivially to both adjoint factors by minimality. The sum of two nonconstant circle weight sets has at least three weights. This proves the assertion.

For the whole product the derived action on distinct nonisogenous factors is the full product of these special linear groups. Indeed a subdirect product of simple Lie algebras can only identify equal factors diagonally up to automorphism. For a linked pair, the standard on one side agrees with the standard or dual on the other. Every nonzero derived intertwiner between columns identifies their traceless circle generators, and the two full generators then differ only by a scalar. Both have spectrum $\{i,-i\}$, forcing equality. Consequently the entire space of derived intertwiners between the two degree-one spaces commutes with the circle. This nonzero space is defined over $\mathbf Q$, giving a rational Hodge morphism and contradicting nonisogeny. Adding CM factors does not change this argument.

## Algebraic determinant comparisons

For each odd factor allow an auxiliary elliptic curve with CM by $K$ and holomorphic eigenline $U$. Write $D=\bigwedge^n V$. We have algebraic comparisons in both directions

$$
D\simeq L^b\quad(n=2b),\qquad
D\simeq L^b\otimes U\quad(n=2b+1).
$$

For even dimension the determinant and its opposite are the two Weil lines. For odd dimension use the balanced product with the elliptic curve, choosing the action so that the column is $V\oplus\bar U$. Its determinant is $D\otimes\bar U$. In dimension five we can arrange discriminant $-1$ on the product. The signature $(3,3)$ gives negative determinant, and scaling the elliptic polarization by a positive rational scales the determinant by the same factor. Clear denominators by a common scaling, whose sixth power is a norm.

For item 1 apply [Markman, Theorem 1.5.1 and Corollary 1.6.1](https://arxiv.org/pdf/2502.03415#page=9) in dimensions six and four respectively. For item 2 apply the first theorem of the abelian covers preprint with the auxiliary CM factor as needed. The rational Weil space is of Hodge type, so both its lines are algebraic over the coefficient field. Pairing with the opposite determinant and using $U\otimes\bar U=L$ gives the inverse maps after normalization.

Throughout, realization in tensor powers uses algebraic maps. On an abelian variety multiplication by an integer $>1$ separates degrees and gives algebraic degree projectors by interpolation. Cup product identifies the exterior algebra on $H^1$ with cohomology. Its inverse in degree $j$ comes from pullback by addition on $j$ copies and projection to multidegree $(1,\ldots,1)$, with factorial normalization. Column projectors come from endomorphisms. Tensor permutations carry the usual cohomological signs, which can be corrected on fixed degrees. Thus the determinant comparisons may be used inside any tensor expression. A negative power of $L$ records a downward shift of correspondences.

## Reducing a Hodge substructure to curve sources

Embed $H^m(X)$ as a summand of sums of degree-one tensors using the preceding maps. Split CM degree-one factors into eigenlines over a common finite Galois field, using a commutative semisimple endomorphism algebra of dimension twice the CM variety's dimension. For each non-CM factor replace $\bar V$ by $\bigwedge^{n-1}V\otimes D^{-1}\otimes L$. By Schur–Weyl duality decompose the resulting powers of $V$ into irreducible Schur modules. A module for a Young diagram is the highest-weight summand of the tensor product of the exterior powers for its columns. All these splittings use permutations and linear combinations of them, by the commutant theorem. For every column of height $h>n/2$ use

$$
\bigwedge^h V\simeq\bigwedge^{n-h}\bar V\otimes D\otimes L^{-(n-h)}.
$$

Apply the determinant comparisons and duality. Each resulting irreducible piece has the form

$$
R\otimes M\otimes L^t,\qquad m=r+d+2t.
$$

Here $R$ is the tensor over distinct special linear groups of the highest-weight summands of products of short exterior columns of $V,\bar V$ of heights at most $b$. Their heights sum to $r$. The line $M$ is a tensor of $d$ CM degree-one lines on a product $P$ of CM abelian varieties, using separate copies. The integer $t$ can have either sign. The derived group acts irreducibly on the indicated piece and the center acts by scalars.

Every coefficient conjugate of $R$ contains type $(r,0)$. For each factor order a basis of the standard column with holomorphic entries first. The highest vectors on short standard columns use the first entries, and those on dual columns use the last dual entries, holomorphic after the indicated twist by $L$. Their tensor belongs to the highest-weight summand. The argument survives exchange of the columns since both holomorphic dimensions are at least $b$.

Let $W$ be a rational sub-Hodge structure as in the theorem. Each nonzero projection of $W$ onto such a piece is surjective by irreducibility. The same holds for every coefficient conjugate by rationality, since the projection maps are defined over the coefficient field. Let $a_0$ be the minimum antiholomorphic degree among the conjugates of $M$. Taking the holomorphic vector of $R$ in the corresponding conjugate gives $a_0+t\ge c$.

The sum of the conjugates of $M$ descends to a rational CM sub-Hodge structure $M_0\subset H^d(P)$. Both Hodge indices are at least $a_0$ by complex conjugation. By [Abdulali, Theorem 3](https://arxiv.org/pdf/math/0601052#page=5), each simple constituent of $M_0(a_0)$ occurs in degree $d-2a_0$ of a CM abelian variety, allowing point sources in weight zero. Split these inclusions by semisimplicity and map back to $M_0$. Poincaré duality and the rational Hodge conjecture for CM products from the CM preprint realize the resulting maps by correspondences of shift $a_0$. Projecting to the desired line uses the CM eigenprojectors.

Tensor with the $r$ short-column degree-one inputs, apply the highest-weight projector and reverse the comparisons. This covers the chosen summand by correspondences of shift $a_0+t\ge c$ from degree-one tensors of total length $m-2(a_0+t)$. All maps can be composed before interpreting support. This accounts even for negative $t$. Replace each degree-one input from an abelian variety by one from a smooth generating complete intersection curve. The inclusion induces an injection on $H^1$ by weak Lefschetz, split by polarizability. The retraction is a divisor correspondence by the Lefschetz $(1,1)$ theorem on the curve times the abelian variety. Finally pad by $a_0+t-c$ pairs of elliptic curves, contracting each pair by the diagonal pairing, to obtain exactly shift $c$.

The images over the coefficient field lie in the scalar extension of the sum of images of rational cycles, by expanding coefficients. Summing the projections and descending proves the theorem.

**A special case avoiding the CM preprint.** When all auxiliary and original CM factors are products up to isogeny of elliptic curves with a single CM field, pair opposite eigenlines using the polarization. All elliptic curves with that field are isogenous. Each pair gives $L$, leaving lines of one sign. This realizes the shift $a_0$ directly, since one conjugate of the remaining tensor is holomorphic. If there are no CM factors or auxiliary lines, take $a_0=0$.
