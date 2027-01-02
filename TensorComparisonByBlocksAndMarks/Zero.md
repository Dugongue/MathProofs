# Zero codimension over arbitrary explicit fields

**Theorem.** With either raw choice of $R$ in [the dimension estimate](Geometry.md), the test $z=0$ on the source suffices for the exact ordinary and prescribed-determinant comparison counts in polynomial time with one uniquely verified transcript, over **all** explicit finite fields. In particular both ordinary and special-linear comparison on this domain are in $\mathsf{UP}\cap\mathsf{coUP}$. The test itself uses only polynomial-time linear and jet calculations. This proof uses the [maximal torus theorem](../UnambiguousTensorIsomorphismAndStabilizerCertificates/Tori.md), with its smoothness hypothesis verified below. It does not extend the fixed-field basic label algorithm to growing fields.

## 1. Why one label suffices

From the interval, $z=0$ gives $h=0$. The ordinary projected identity component is a closed subgroup of full dimension in the irreducible open set $R^\times$, so is all of it. The full geometric stabilizer $C$ is connected. Indeed for every point there is a point of the identity component with the same label, and their quotient is in the connected kernel $E^\times$. It is also smooth: its scheme tangent space has dimension at most $\dim R+e$ by the linear label restriction and the tangent kernel. This upper bound equals its dimension. Translation and perfection of the ground field give smoothness everywhere.

Lang's theorem for the connected fixed-label kernel implies that the rational label image is exactly $R^\times(k)$. Thus the ordinary stabilizer order is
$$
                         |R^\times(k)|\,|E^\times(k)|.
$$
Both factors are computed as $q^{\dim J}$ times the product of the general linear orders in the semisimple quotient, using the respective radicals $J$.

Obtain $f_0$ by [the reference construction](Geometry.md), rejecting on failure. Every actual label belongs to $f_0R^\times(k)$, so if a comparison exists there is one with label **exactly** $f_0$. Find it or reject by isomorphism of the ordered pencils $X(v)$ and $Y(f_0v)$. Explicitly compute the endomorphism algebra of their direct sum by linear equations on the input and output matrices intertwining the ordered arrows. Test equivalence of the two summand idempotents by their ranks in each simple factor and lift an exchange as in the reference construction. Conversely an isomorphism gives such an exchange by using its inverse on the second summand. This gives one actual comparison and its determinant tuple. The finite algebra operations use the arithmetic convention in [the block proof](Blocks.md).

## 2. Recovering the simultaneous determinant image

For any smooth connected affine group $C$ over $k$, any rational maximal torus $T$ and any list $\chi$ of rational characters,
$$
                           \chi(C(k))=\chi(T(k)).
$$
Indeed pass to the reductive quotient by the unipotent radical, then to the torus quotient by its derived group. All characters factor through these quotients. The torus maps onto the latter quotient with connected kernel, since its image in the reductive group is maximal and intersection with the derived group is a maximal torus of the derived group. Lang therefore gives surjectivity on rational points for this last torus map. These are standard maximal torus facts, see [Milne](https://www.jmilne.org/math/Books/iAG2022.pdf). No connectedness of the kernel of the **given** determinant characters is assumed.

Compute the integral character lattice $X^*(T)$ and the Frobenius permutation of its weight spaces using the cited torus theorem. Let $F$ act on weights by carrying a weight to that of the Frobenius-translated weight space. The characters of the finite group $T(k)$ with values in the multiplicative group of the algebraic closure are
$$
                         X^*(T)/(qI-F)X^*(T).
$$
In fact a point is a homomorphism on the lattice and is rational exactly when its value on $F\lambda$ is the $q$-th power of its value on $\lambda$. The index is prime to the characteristic since $F$ is unimodular. Finite abelian duality gives the formula.

Write $\theta_i$ for the sum of the weights on mode $i$ with their multiplicities, inverting signs for dual conventions. For the $t$ prescribed determinants compute
$$
     K=\left\{a\in(\mathbb Z/(q-1))^t:
                      \sum_i a_i\theta_i\in(qI-F)X^*(T)\right\}.
$$
These are ordinary integer lattice operations. The simultaneous determinant image has order $(q-1)^t/|K|$ and consists exactly of those tuples $y$ satisfying $\prod_i y_i^{a_i}=1$ for generators of $K$, by duality. Evaluate on the requested tuple divided by the determinant tuple of the actual comparison. On failure return zero. Otherwise divide the ordinary order by the image order. Restore slack factors as in [Section 4](Blocks.md). This computes the count and handles negative instances too. The character calculation remains valid for any other smooth connected base where a reference comparison and the ordinary order are available.
