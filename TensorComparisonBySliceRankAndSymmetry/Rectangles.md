# Arbitrarily large matrix spaces of bounded upper rank

**Theorem.** Fix $r$. Let a finite-field three-tensor have a slot in which every **rational** contraction has matrix rank at most $r$. Neither a small spanning set nor a decomposition is required. All three tensor dimensions can grow.

1. Ordinary and special-linear isomorphism against any target, including any three specified nonzero determinant values, have deterministic polynomial-time decision in the dense input length and field bit length. This includes the full extension-degree test with binary extension degree.
2. The entire rational determinant image and the exact comparison count subject to any simultaneous monomial determinant equations with signed binary exponents are in total $\mathsf{FUP}$. At polynomially bounded characteristic the algorithms are deterministic polynomial time.

The hypothesis is tested deterministically. Use zero on failed source tests for counts. A geometric version for upper rank $r$ also holds. For the extension-degree statement the hypothesis is tested just once on the input over the ground field.

## 1. A quiver on the quotient of a tensor product

Write the tensor as $T:U\times V\to W$, with the bounded-rank contractions by $W^*$. This notation may require dualizing slots, which reciprocates the corresponding determinant characters. The [bounded-rank construction and Lemma 2](Subspaces.md) give intrinsic $U_0\le U,V_0\le V$ of bounded codimensions with $T(U_0,V_0)=0$. They use the geometric rank bound $2r$ and are preserved by all comparisons over the algebraic closure. Apply the same geometric test and construction to the target, rejecting a failed geometric test or mismatched ranks or dimensions. If the geometric rank is zero handle the zero tensor directly. Write
$$
      A=U/U_0,\quad B=V/V_0,\qquad
      R=(U\otimes V)/(U_0\otimes V_0).
$$
Identify quotient spaces with fixed coordinate spaces of matching dimensions. Use quotient maps $p:U\to A$ and $s:V\to B$. The two natural maps
$$
       j:R\to U\otimes B,\qquad l:R\to A\otimes V
$$
given by $1\otimes s,p\otimes1$ are jointly injective, since the kernels before quotienting intersect in $U_0\otimes V_0$. There is a linear map $t:R\to W$ induced by $T$.

Make a quiver with vertices $U,V,R,W,k$. Use the coordinate lists of $p,s$ as arrows into $k$, the component lists of $j,l$ as arrows into $U,V$ respectively, and the single arrow $t$. Take the external group $\mathrm{GL}(A)\times\mathrm{GL}(B)$ with variables $(a,b)$ acting on arrow lists. For vertex maps $(P,Q,D,C,\lambda)$ impose
$$
\begin{aligned}
       p'P&=\lambda a p,&s'Q&=\lambda b s,\\
       j'D&=(P\otimes b)j,&l'D&=(a\otimes Q)l,\\
       t'D&=Ct. &&
\end{aligned}
$$
These are exactly external substitutions on parallel arrow lists commuting with changes of vertex bases. Empty lists are permitted.

The first line forces preservation of $U_0,V_0$. The second line uniquely determines $D$ as the map induced on the quotient by $\lambda^{-1}(P\otimes Q)$. Thus
$$
                          T'(P x,Q y)=\lambda C T(x,y).
$$
Conversely every tensor comparison $(P,Q,G)$ gives exactly one such quiver comparison for **each** $\lambda\ne0$. Set $C=\lambda^{-1}G$ and take $a,b$ equal to the induced quotient maps divided by $\lambda$. These constructions commute with field extension and composition. In particular imposing $\lambda=1$ and the desired determinants gives assertion 1 by [Determinants, Theorem 2](../DeterminantsAndCountsForTensorIsomorphism/Determinants.md). No search over a growing set of shears or a choice of compatible complements is involved.

## 2. Counts and the determinant image

First use [Counts, Sections 1–5](../DeterminantsAndCountsForTensorIsomorphism/Counts.md) on the ordinary quiver. Its projected geometric stabilizer in the product of the two external groups is a closed subgroup in bounded matrix size, using the block diagonal embedding. Its presentation comes from the ordinary rank construction for diagrams. Strict lifts form a torsor for the units of the strict endomorphism algebra. These are precisely the hypotheses used in that count. Divide the ordinary count by $q-1$.

For the image use the three characters
$$
               \det P,\qquad \det Q,\qquad \lambda^{\dim W}\det C .
$$
Here are details on why the argument of [Images, Sections 2–4](../DeterminantsAndCountsForTensorIsomorphism/Images.md) still applies. The geometric comparison image for these characters is precisely the tensor determinant image, including on rational points. The same holds for the identity-component images by the product parametrization with the free scalar. After inverting the third coordinate the central scalings contain the two-dimensional scalar torus in that argument, with exponents the three original dimensions. The fixed-variable geometric presentation with three variable target values is available by the determinant construction for diagrams. Hence in the finite-character case the same univariate elimination and scalar transversals work. In the full-dimensional case the kernel of the three characters on the quiver stabilizer is the tensor kernel times a free multiplicative group. Its number of geometric components is polynomial and obtained by the prescribed-character cycle computation. The same Lang argument therefore supplies the subgroup of powers. The final membership tests are exactly assertion 1. This recovers the full rational determinant image. The constant-fiber calculation of Counts, Section 5, now gives the exact constrained counts.

One may also use this theorem as an additional terminal case of [recursive comparison](../DeterminantsAndCountsForTensorIsomorphism/Images.md). Use the geometric test there if comparison is to commute with extension of the field. The property and all data are invariant under field identifications. The count, determinant image, twist and permutation rules in that recursion need no change. A terminal test on a small **slice dimension** and the present test on small **matrix ranks** make different cuts.

## 3. Balanced examples

Take any field, $n\ge3$, and $U=V=W=k^n$. Write the inputs as $(x_0,x)$ and $(y_0,y)$ with $x,y\in k^{n-1}$. The bilinear map
$$
               ((x_0,x),(y_0,y))\longmapsto
                            (x_0y_0,x_0y+y_0x)
$$
is concise, as substitution of the unit element on either side gives the identity. Its contractions by the output dual have rank at most two, since all entries off the first row and column vanish. No mode is small. The tensor is geometrically indecomposable. Indeed it is multiplication in the commutative algebra with square-zero ideal $k^{n-1}$ and scalar quotient. A centroid element must act by the same multiplication in the three spaces, as seen by substituting the unit in either slot. There are no idempotents besides zero and one even after extension, so no direct sum decomposition is possible.

More generally either of the two families of cross terms from a fixed-dimensional quotient to the unrestricted output may be arbitrary. The proof uses only simultaneous vanishing on the large rectangle. It places no commutativity or associativity condition on the tensor.

