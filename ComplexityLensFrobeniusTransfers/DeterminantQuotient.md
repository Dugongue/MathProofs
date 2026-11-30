# An exact determinant quotient for marked unitary tensor transport

The marked phase reduction in the Ramanujan–Petersson transfer turns an ordinary witness into a set of scalar equations. The determinant quotient can be computed from their integer row lattice, with no need to construct an ordinary witness or its root extensions. This also gives the continuum of special-unitary orbits when the determinant condition does split an ordinary orbit. [Axiom technical report](https://github.com/AxiomMath/RamanujanPetersson/blob/dd91d581966c5c49e9b1221afe2530e326718dba/TechnicalReport.pdf) · [Exact arithmetic conventions](Phase.md)

## The complete determinant invariant

**Theorem.** Use the joint-simple diagonal mark setting of [Theorem 1](Phase.md#1-polynomial-time-exact-transport-with-an-arbitrary-algebraic-alphabet). There are \(k\) nonempty modes and \(N\) marked lines in total. After matching the line labels, let \(A\) be the integer matrix of the nonzero aligned tensor coordinates, with a row for each signed slot-incidence vector. Let \(D\) be the \(k\times N\) matrix whose row for a mode has a \(1\) on every line in that mode and zeros elsewhere. Let \(\kappa_m=\det C_m/\det B_m\), where \(B_m,C_m\) are the source and target basis matrices in their matched orders. Assume ordinary unitary transport exists. The scalar equations before making each scalar a unit phase are \(z^A=b\), with coefficient ratios \(b_i\in K^\times\).

Define the lattice
\[
\Lambda=\{w\in\mathbb Z^k:wD\in\operatorname{row}_{\mathbb Z}A\}.
\]
In deterministic polynomial bit time one can compute a basis of \(\Lambda\) and an integer lift \(v\) with \(wD=vA\) for each basis vector \(w\). Then a prescribed determinant tuple \(\delta\in (K\cap U(1))^k\) occurs if and only if
\[
\delta^w=\kappa^w b^v
\]
for every such lifted basis vector. These are equality tests for power products in \(K\) with binary exponents. In particular they require no ordinary transporter as an input.

The special-unitary orbits inside an ordinary orbit are parametrized by the torus \(U(1)^d\), where
\[
d=\operatorname{rank}_{\mathbb Q} A+k-
          \operatorname{rank}_{\mathbb Q}\begin{pmatrix}A\\D\end{pmatrix}.
\]
Thus this partition collapses to one orbit exactly when \(d=0\), and otherwise has continuum cardinality. For each realized determinant tuple, the transporter fiber has real dimension \(N-r'\), where \(r'=\operatorname{rank}_{\mathbb Q}\left(\begin{smallmatrix}A\\D\end{smallmatrix}\right)\). Its number of connected components is the product of the positive Smith entries of that stacked matrix, and this is its exact witness count when \(r'=N\).

**Proof.** Write \(\mathbb T=U(1)\). In the fixed source eigenframe, every simultaneous unitary stabilizer of the marked system is diagonal. Its scalars \(x\in\mathbb T^N\) satisfy \(x^A=1\), and its determinant image is
\[
H=\{x^D:x\in\mathbb T^N,\ x^A=1\}\le \mathbb T^k .
\]
For \(\delta\in\mathbb T^k\), the monomial system \(x^A=1,\ x^D=\delta\) is solvable exactly when its right sides satisfy the monomial identity associated to every integral row relation of the stacked matrix. This follows by Smith normal form, since nonzero diagonal power maps on \(\mathbb T\) are onto and the zero rows are the only remaining equations. An integral row relation is precisely a pair \((v,w)\) satisfying \(wD=vA\), with the sign on \(v\) reversed in the relation if required. Its right-side identity is \(\delta^w=1\). Therefore \(H\) is the common kernel of the characters of any basis of \(\Lambda\).

An ordinary transporter in the actual unnormalized frames has determinant tuple \(\kappa z^D\). For \(wD=vA\), the value of its \(w\)-character is \(\kappa^w z^{vA}=\kappa^w b^v\). This calculation uses the actual scalars \(z\), so all comparisons stay in \(K\) even if some of those scalars and frame normalizations require a larger field. Changing the lift \(v\) multiplies the expression by \(b^{v-v'}=z^{(v-v')A}=1\). The set of all possible determinant tuples is a coset of \(H\), since the ordinary witness set is a torsor under the simultaneous stabilizer. This proves necessity and sufficiency of the character tests.

The matrix of a basis of \(\Lambda\) has full row rank \(d\), so its monomial map \(\mathbb T^k\to\mathbb T^d\) is onto, again by Smith normal form. Its kernel is \(H\). Two elements of the ordinary complex orbit are in the same special-unitary orbit exactly when the determinants of their transporters from a common base point differ by \(H\). Indeed, multiplying one transporter on the right by an element of the base-point stabilizer changes its determinant by exactly that subgroup, and the quotient of the resulting transporters is special unitary precisely when their determinants agree. The determinant map on the full unitary product is onto. This identifies the space of special-unitary classes topologically with the quotient \(\mathbb T^k/H\cong\mathbb T^d\). The map is continuous and the spaces are compact Hausdorff. The rank of \(\Lambda\) is the dimension of the kernel of the map \(w\mapsto wD+\operatorname{row}_{\mathbb Q}A\) over \(\mathbb Q\), because rational relations can be cleared of denominators. This gives the displayed formula for \(d\).

A realizing transporter with prescribed determinants identifies its fiber with the kernel of the stacked phase matrix. In Smith coordinates this kernel is a product of \(\mathbb T^{N-r'}\) and finite root-of-unity groups at the positive Smith entries. This proves the dimension and component count.

For the algorithm, compute the integer row relation lattice of \(\left(\begin{smallmatrix}-A\\D\end{smallmatrix}\right)\) from the zero rows of a Smith transform with multipliers. Project its generators \((v,w)\) onto \(w\). If \(P\) is the resulting generator matrix, a second Smith form \(UPV=S\) gives a basis of the projected row lattice from the nonzero rows of \(UP\). Apply the same row combinations to the stored \(v\)-parts to obtain the lifts. Both Smith reductions and the matrix products have polynomial bit complexity. Ge's power-product equality algorithm then tests each displayed invariant in polynomial bit time. [Kannan–Bachem, Smith multipliers](https://doi.org/10.1137/0208040) · [Ge, power-product equality](https://doi.org/10.1109/SFCS.1993.366845)

## Full tensor support gives one circle and an explicit finite count

Consider one fully supported covariant tensor whose \(k\) slots use the distinct \(k\) named modes, each exactly once, together with the joint-simple marks. Write the mode dimensions as \(n_1,\ldots,n_k\) and let \(l=\operatorname{lcm}(n_1,\ldots,n_k)\). The ordinary stabilizer phases are constant on each mode. To see this, divide two tensor equations with all slots equal except one. If the common phases are \(\alpha_m\), their only relation is \(\prod_m\alpha_m=1\).

The determinant character \(w\) is trivial on this stabilizer exactly when all \(w_m n_m\) are equal. Testing \(\alpha_m=u,\alpha_j=u^{-1}\) proves necessity for every pair of modes, and the common-product relation gives sufficiency. Therefore \(\Lambda=\mathbb Z w\) with \(w_m=l/n_m\), the ordinary orbit splits into a circle of special-unitary orbits, and a realized determinant tuple has exactly
\[
\frac{\prod_m n_m}{l}
\]
witnesses. In fact the kernel of all determinants consists of the tuples \(\alpha_m\in\mu_{n_m}\) with product one. The product map from \(\prod_m\mu_{n_m}\) onto \(\mu_l\) is onto because its image contains each \(\mu_{n_m}\).

The complete invariant in this dense case can be read from \(1+\sum_m(n_m-1)\) coordinates. Let \(b_0\) be the ratio at the all-first-coordinate tuple and \(b_{m,j}\) the ratio with only slot \(m\) changed to \(j\). In the row lattice,
\[
wD=l a_0+\sum_m w_m\sum_{j=2}^{n_m}(a_{m,j}-a_0).
\]
Comparing coefficients of each line verifies the identity. Thus for ordinary equivalent endpoints and any proposed determinant tuple \(\delta\), the single required equality is
\[
\delta^w=\kappa^w b_0^l\prod_m\prod_{j=2}^{n_m}(b_{m,j}/b_0)^{w_m}.
\]
The exponents have polynomial binary lengths even when \(l\) is large.

This is a written proof. Earlier finite-field work computes determinant indices and prescribed lifts by Smith form. Here the result is the complete complex orbit quotient, an exact invariant in the original arithmetic field, and an explicit dense-support formula. [Earlier split-spectrum finite-field result](https://github.com/Dugongue/MathProofs/blob/main/GrochowCatalogueProofsVI/SpecialUnitarySimpleSpectra.md)
