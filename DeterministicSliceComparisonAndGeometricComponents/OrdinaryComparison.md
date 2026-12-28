# Deterministic ordinary equivalence for a fixed number of slices

**Theorem.** Fix $m$. For arbitrary two lists of $m$ rectangular matrices of the same size over $\mathbf F_q$, equivalence under independent invertible row, column and slice changes is decidable deterministically in polynomial time in the dimensions and $\log q$. In the same bound one obtains the cycle lengths of Frobenius on the geometric connected components of the transporter and of its projection to the slice group. Thus one obtains the complete list of extension degrees admitting equivalence, as a union of sets of multiples.

This is a decision theorem. It allows dependent slices, zero lists, arbitrary endomorphism rings and positive-dimensional stabilizers. It does not give deterministic witnesses or special-linear comparison. It combines the endomorphism approach of *Unconditional Worst-Case Constant-Slice Tensor Isomorphism* with polynomial kernel generators and the component algebra theorem accompanying this note. The change from the earlier Las Vegas bound is in rational descent and its deterministic implementation.

## A constant endomorphism algebra

If either matrix dimension is zero the lists are zero and the transporter is connected. Otherwise regard a list as two vector spaces with $m$ labeled arrows between them. Write $S(P)$ for the first list after invertible slice substitution $P$, and $T$ for the second. Homomorphisms are pairs intertwining all arrows. The algebra $E=\operatorname{End} S(P)$ in the ambient space of matrix pairs is literally constant, because the slice substitution is invertible. Compute it and $E'=\operatorname{End} T$ by linear equations. Unequal dimensions rule out equivalence. Otherwise denote their dimension by $d$.

Here are details of a deterministic radical calculation so that modular trace degeneracies cause no exception. For either finite-dimensional algebra use the left regular module of dimension $h$. Over the algebraic closure write its simple composition multiplicities as $a_i$, all positive, and denote matrix images in the simple factors by subscripts. The determinant of $1+tL_{xy}$ is
$$
\prod_i\det(1+t x_i y_i)^{a_i}
$$
by a composition series. Begin with the entire algebra. At stage $j=0,1,\ldots$ the current space is characterized geometrically by $x_i=0$ whenever $p^j$ does not divide $a_i$. The coefficient of $t^{p^j}$ on this space is
$$
\left(\sum_{p^j\mid a_i}(a_i/p^j)\operatorname{tr}(x_i y_i)\right)^{p^j}.
$$
Take its inverse Frobenius root on pairs of basis elements of the current space and the whole algebra. This yields the matrix of a bilinear form by the displayed identity. Its left kernel gives the next space, by surjectivity onto the semisimple quotient and nondegeneracy of the matrix trace pairing. Stop when the next power exceeds $h$. This computes the geometric radical by base-field equations. Determinants of polynomial matrices here and below can use division-free characteristic polynomials.

Put $R_S=\dim E/\operatorname{rad} E$ and define $R_T$ likewise. For a geometric $P$ write $W=\operatorname{Hom}(S(P),T)$ and $W'=\operatorname{Hom}(T,S(P))$. Use the rank $\rho$ of
$$
W\longrightarrow \operatorname{Hom}(W',E/\operatorname{rad}E),
\qquad x\longmapsto(y\mapsto yx\bmod\operatorname{rad} E).
$$
With Krull–Schmidt multiplicities $s_i,t_i$ of all indecomposable types over the algebraic closure,
$$
R_S=\sum_i s_i^2,\quad R_T=\sum_i t_i^2,\quad \rho=\sum_i s_i t_i.
$$
Indeed in the endomorphism algebra of the direct sum, the semisimple quotient is the product of matrices of sizes $s_i+t_i$. This follows from the local endomorphism rings of indecomposables with scalar residue fields, or by grouping equivalent primitive idempotents. Corners surject onto the corresponding rectangular blocks and the radical in a diagonal corner is its own radical. On the rectangular blocks any nonzero $x$ is detected by composing with a reverse matrix unit. This proves the formulas.

Reject unequal $R_S,R_T$. Otherwise geometric isomorphism is equivalent to $\rho\ge R_S$ by the sum of squared multiplicity differences over the integers. We may also require $\dim W=\dim W'=d$ since every isomorphism forces both equalities.

## Keeping the number of variables fixed

Let $H$ be either Hom equation matrix in the entries of $P$, with $c$ columns. The required rank is $r=c-d$. For a test of rank at least $l$, compress on the left by $U_{ij}=t^{ij}$ with $l$ rows, and on the right by $V_{ij}=s^{ij}$ with $l$ columns, indices starting at one. Use all coefficients in $t,s$ of $\det(UHV)$. Some coefficient is nonzero exactly when the rank is at least $l$. For $l=0$ use one and for impossible sizes use zero.

To see this, first take any $l$ independent columns. Among independent row sets for these columns the greedy choice scanning from largest index down dominates every other set coordinatewise in sorted order, by the ranks of suffixes. In Cauchy–Binet its compression minor has unique highest exponent by strict rearrangement and this dominance. Consequently the left compression has rank $l$ over the rational function field. Apply the same argument to its transpose with the second variable. The argument holds after every geometric specialization.

Enforce rank $r$ by requiring the rank-$r$ test to succeed and all rank-$(r+1)$ coefficients to vanish. On that locus, with $D=UHV$ at size $r$, all columns of all coefficient matrices of
$$
\det(D)I_c-V\operatorname{adj}(D)UH
$$
span the kernel. Indeed the expression maps into the kernel over the rational function field because the compressed map is invertible on a complement. On the kernel it acts by the nonzero determinant. Comparing coefficients proves both assertions over the specialized field. Use $I_c$ at rank zero.

Take these spanning families for both Hom spaces. Form the matrix with columns indexed by forward generators and rows indexed by reverse generators and quotient coordinates, with entries the corresponding coordinates of composition. Extend the fixed quotient map linearly to all ambient pairs. Redundancy of either spanning family leaves the rank unchanged. Use the same compression test for rank at least $R_S$. Sizes, auxiliary exponents and degrees are polynomial since the number of compression stages is constant. Coefficient extraction is formal, with no evaluation over a small field.

We now have equations and a fixed number of conditions that at least one polynomial in a list be nonzero, including invertibility of $P$. Encode each list $(f_i)$ by $\sum_i f_i(P)z^i$, using the same new variable for all lists. Denote their product by $G(P,z)$. Impose the one extra equation
$$
uG(P,z)=1.
$$
This gives an affine scheme in $m^2+2$ variables with polynomial-size dense description for fixed $m$.

## Descent

Over the algebraic closure the allowed $P$ form the empty set or a coset of the image of the stabilizer under projection to $\mathrm{GL}_m$. This image is closed in the group by the algebraic group image theorem (a constructible subgroup contains an open subset of its closure and translates cover the closure). Take reduced structures. Its connected components are disjoint irreducible translates of the identity component. The auxiliary scheme over each such component is, on reduced varieties, the nonempty open $G\ne0$ in its product with the affine line, with $u$ determined. Every geometric fiber is nonempty. Hence geometric components correspond bijectively and Frobenius-equivariantly. This argument does **not** require a rational point of the auxiliary fiber.

Apply the companion component theorem. A component fixed by the $j$th Frobenius power contains a slice change over $\mathbf F_{q^j}$. Indeed it is a torsor for the reduced connected identity subgroup, defined over that field, and Lang's theorem applies. Explicitly if $F^j(x)=xh$, choose $a$ with $aF^j(a)^{-1}=h$ in the connected subgroup. Then $xa$ is fixed. Conversely a rational slice change lies on a fixed component. Finally the strict lifts of a rational slice change form a torsor under $E^\times$, a connected group since it is a principal open of a vector space. Lang again supplies a rational lift. This completes the decision proof and the extension-degree assertion. A cycle of length $e$ contributes exactly the multiples of $e$.

**Full transporter.** Projection induces a Frobenius-equivariant bijection on geometric components. Indeed for the reduced geometric stabilizer the image of its identity component is closed, connected and of finite index in the projected group, hence is the projected identity component. The connected kernel $E^\times$ lies in the original identity component. Therefore no two components have the same image. Translate to the transporter when nonempty. This proof does not require separability of the projection.

The descent input is S. Lang, *Algebraic groups over finite fields*, American Journal of Mathematics 78 (1956), 555–563. All polynomial bounds are for fixed $m$ and can have very large exponents.
