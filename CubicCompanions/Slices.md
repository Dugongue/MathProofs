# Marked slices and singularities of minimal secants

Work in characteristic zero. Use affine cones, and give secant varieties their reduced structures. Let $V$ have dimension $n$ and fix $0\ne e\in V$. For a symmetric trilinear form $T$ assume $B=T(e,-,-)$ is invertible. Define

$$
B(x*y,z)=T(x,y,z),\qquad \lambda(x)=B(e,x).
$$

This gives a commutative product with identity $e$.

## The incidence is a closed immersion on this open set

A witness of length $n$ is a finite flat subscheme $Z$ of the projective space of lines in $V^*$ such that $T$ factors as restriction of cubics followed by a functional on sections of $\mathcal O_Z(3)$. In families we require this factorization locally on the base. The incidence of witnesses projects isomorphically onto the closed subscheme defined by associativity of $*$ inside the slice open set.

Indeed on every fiber restriction of $V$ to sections of $\mathcal O_Z(1)$ is injective by the invertible slice. This also excludes shorter witnesses. At length $n$ it is an isomorphism, including over the base by the vector bundle criterion. Multiplication by $e$ from degree one to degree two is likewise an isomorphism by the same pairing on fibers. Thus $e$ trivializes the line bundle, since on a finite scheme surjectivity on sections detects surjectivity of sheaves. Dividing sections by $e$ identifies $V$ with the algebra of functions on $Z$. The spanning functional becomes $T(e,e,-)=\lambda$ and the product is forced by $B$.

Conversely associativity gives $T(x,y,z)=\lambda(x*y*z)$ by invariance of $B$. The spectrum of this algebra embeds in the chart $e\ne0$ by the coordinate functions $x/e\mapsto x$. They span the algebra, so this is a closed immersion there and properness makes it closed in projective space. These constructions are inverse over arbitrary bases. In particular a fixed tensor in this locus has a reduced singleton witness fiber.

## From Hilbert schemes to both secants

The associative locus is the open set of perfect functionals in a rank $n$ vector bundle over the basis chart of the Hilbert scheme of $n$ points in affine $(n-1)$-space. The basis chart requires the constant and the affine coordinates to form a section basis. The preceding maps prove this directly.

Over an algebraic closure the reduced symmetric $n$-th secant on this open is the restriction of that bundle open to the reduced closure of distinct points in the chart. Indeed any sum of $n$ cubes on the open must use a basis of covectors all nonzero on $e$, giving distinct points. Conversely split étale algebras with perfect functional give weighted sums of independent cubes. Closure commutes with the bundle projection pullback because this projection is open. Hence on this chart the completed local rings of the symmetric secant are those of the smoothable component with $n$ formal variables adjoined.

Now let $S$ be an ordinary trilinear form with each of the three slices at $e$ invertible. Define invertible maps $f,g$ by

$$
S(e,y,z)=S(fy,e,z)=S(gz,y,e).
$$

Both fix $e$. On the reduced ordinary $n$-th secant the form $T(x,y,z)=S(x,f^{-1}y,g^{-1}z)$ belongs to the symmetric secant. Indeed on the dense rank $n$ locus write $S=\sum_i a_i\otimes b_i\otimes c_i$. Each list is a basis and every evaluation at $e$ is nonzero. Comparing coefficients gives $a_i f=a_i(e)b_i/b_i(e)$ and $a_i g=a_i(e)c_i/c_i(e)$. Thus $T$ is a sum of weighted cubes of the $a_i$. Closedness gives the assertion everywhere. Conversely $S(x,y,z)=T(x,fy,gz)$ recovers exactly these maps for arbitrary invertible $f,g$ fixing $e$. All formulas are regular on the stated opens. This identifies the ordinary secant open with the symmetric one times two copies of the stabilizer of $e$ in $\mathrm{GL}(V)$, adding $2n(n-1)$ smooth parameters.

## Direct sums preserve the formal singularities of the factors

Over an algebraically closed field, suppose $T=\bigoplus T_i$ and $e=\sum e_i$ are direct sums of marked symmetric secant points as above of sizes $n_i$. The completed local ring at $T$ is the completed tensor product over the field of the corresponding symmetric secant rings at $T_i$, with

$$
n^2-\sum_i n_i^2
$$

formal variables adjoined.

To prove this first work on the associative locus. Adjoin an ordered decomposition of the identity into orthogonal idempotents with summands of the specified ranks. Forgetting the decomposition is étale. Indeed idempotents lift uniquely over nilpotent extensions in a commutative algebra by the invertible derivative $2p-1$, and orthogonality and the sum condition follow by uniqueness. The construction is of finite presentation. The marked space projects to the open of direct decompositions in the product of Grassmannians where all projections of $e$ are nonzero. Locally choose frames carrying each $e_i$ to the corresponding projection. Multiplication and functional split independently on the summands, so this is locally a product with the smaller associative loci. The base dimension is $\sum n_i(n-n_i)$.

The inverse image of the reduced secant is reduced by étaleness and is the closure of the split étale locus by openness of the forgetful map. In the product chart this is precisely the product of the smaller reduced secants with the base, since étaleness of an algebra product is factorwise and products of reduced varieties here are reduced. Completion at the chosen lift gives the formula by étaleness and equality of residue fields. In particular adjoining independent pure cubes preserves the formal singularity up to smooth factors. This comparison does not assert that all singularities occur on the smoothable component.
