# One ordinary comparison with all three dimensions unbounded

Use the [operator notation](Operators.md). Let $k$ have characteristic zero. Consider concise tensors and prescribe all three determinants. Suppose an indicated operator space $S$ has bounded dimension and either

* $D=\operatorname{Cent}(S)$ has bounded dimension, or
* $D\subseteq A$, and $D/J(D)$ is a product of matrix algebras over $k$.

In both cases assume $E_{23}/J(E_{23})$ is a product of matrix algebras over $k$. Then the decision problem reduces by polynomially many field operations to **one ordinary three-tensor comparison over $k$**. The polynomial-multiplication and amplified families of [Operators](Operators.md) satisfy these hypotheses, since their relevant pair algebras are scalar or full matrices. The split conditions are promises. A decomposition is unnecessary. This statement uses the field-operation model.

We give the proof using the [truncated algebra construction](../TensorIsomorphismBySmallCommutants/Descent.md), specifying how to retain rational information in two large paired actions.

## Base coordinates and the freedom above them

Write $X$ for the comparison variety, $G$ for the determinant-one source stabilizer and $H$ for the determinant-one target stabilizer. Use reduced geometric varieties. The same constructions will be applied to all three. In the first case keep as base coordinate $p(g)$ the first matrix of the comparison. In the second keep its conjugation map on $S$. In each case include the inverse base matrix as a coordinate. The base image of $X$ is closed in this affine space. For nonempty $X$ it is a translate of the image of an algebraic group homomorphism in GL, which is closed there, with matrix inversion included in the embedding.

In the first case represent the possible first matrices by first choosing $\alpha$ on $S$, then solving the linear intertwiner equations of [Operators](Operators.md). Use the seven-parameter family to get $P_0$, and allow $P=P_0 d$ with arbitrary invertible $d\in D$ in boundedly many coordinates. This covers every eligible first matrix geometrically. For fixed actual $g$, $d$ is forced once the successful parameters are chosen. In the second case use $P=P_0$ and correct on the right by paired units from $D$. The remaining pair is solved by the second seven-parameter family in both cases.

For clarity, let $L$ denote the product of $E_{23}^\times$ and, in the second case, $D^\times$ acting through the paired embeddings. It is exactly the group of ordinary source automorphisms fixing the base coordinate. In the second case, removing the paired unit determined by the first matrix leaves only a $23$ action. The two subgroups have trivial intersection and commute. Indeed operators on site 2 transferable respectively to sites 1 and 3 commute on the tensor by moving them to those distinct sites, and then commute on the full site by concision. The extraction of the two factors from a member of $L$ is regular, using first its site 1 matrix, the linear transfer maps and matrix inversion. In the first case only $E_{23}^\times$ occurs.

Use the determinant coordinates of [Sections, Section 4](../TensorIsomorphismBySmallCommutants/Sections.md) **separately** on each paired group. Write $\rho$ for their product, and $W$ for the monomial map to the three actual determinants, inverting the appropriate paired coordinates. By splitness $\rho$ is surjective on $k$-points. The same lattice bases may be used for isomorphic pairs of data, since conjugation by a comparison respects the paired embeddings, the commutant and both module multiplicities. In particular it preserves these $\rho$ coordinates. Before using this identification, reject if the small chart for $X$ is geometrically empty. Its construction uses only the source data. If it is nonempty the geometric identifications give the claimed agreement of integer lattices. The chart on the target side uses the same formulas over $k$ regardless of rational splitness there.

For a fixed base value $p$ from an actual comparison, let $Y(p,t)$ be the selected **ordinary** comparison, where $t$ denotes the parameters making the selections above the base. Thus when $p$ already specifies the first matrix we use just the second family here. It is defined and invertible on a nonempty open in $t$. The chart uses $p$, the selection parameters and torus coordinates $z$ with
$$
\operatorname{dettuple}(Y(p,t)) W(z)=\delta
$$
for the prescribed triple $\delta$. In the first case the large matrix $p$ is represented by the bounded parameter construction $P_0d$ just described, and is a polynomial or regular rational expression in those parameters. Extra inversions are represented by variables. Geometrically the chart with unit lifts of $z$ is an open subset of the actual transporter times its selection parameters, meeting each fiber. The product description of the unit projection proves equidimensionality of the chart. The parameter count is bounded and degrees are polynomial. Emptiness and the linear calculations on reduced functions below consequently use the fixed-variable bounds of [Descent, Section 4](../TensorIsomorphismBySmallCommutants/Descent.md).

## Coordinates that lift over the original field

For an actual $g$ form the Laurent character values
$$
r(g,t)=\rho\big(Y(p(g),t)^{-1}g\big).
$$
Retain both these coordinates and their reciprocals. There is a common polynomial $B(p,t)$ such that the entries of $B r$ and $B/r$ are polynomial functions of $g,g^{-1},p,p^{-1},t$, and $B(p,\cdot)$ is nonzero at every admissible base value. To see this, include in the denominators the rank and invertibility tests of the selections. To extract the first unit and its inverse use $P^{-1}g_1$ and $g_1^{-1}P$. Applying the paired transfer and its inverse then gives the second unit and its inverse by composition with $Y$ and $g$. Thus the only variable denominators needed come from the selection, since the matrices of $g$ and their inverses are available. Each character or its inverse can be written polynomially in the unit and its inverse. Split the integer exponents into their positive and negative parts and use the corresponding simple determinant products. This proves the assertion, choosing $B$ to include sufficient powers of all denominators and all open tests. These powers and all degrees are polynomial by the two-dimensional lattice bounds and the matrix sizes. There is no need to expand a polynomial in the entries of an unrestricted $g$.

Let $W_X$ be the span of one, the base coordinates with inverses and the coefficients in $t$ of the cleared functions $Br$ and $B/r$. Every $k$-point of the closure of the coordinate image lifts to a $k$-comparison. Indeed its base value belongs to the closed geometric base image. Choose $t_0$ in the infinite ground field with $B(p,t_0)\ne0$. The two sets of coefficients evaluated there and divided by $B$ give mutually inverse coordinates $r_0$ and $r_0^{-1}$. They satisfy
$$
\operatorname{dettuple}(Y(p,t_0))W(r_0)=\delta.
$$
These identities extend from the image to its closure on the open in question after clearing denominators. Lift $r_0$ by surjectivity of $\rho$ on ground-field points and multiply $Y(p,t_0)$ by that lift. This proves rational existence without a matrix-unit construction.

## Products and truncation

For composable $h,x$ use their chart representatives $Y_h,Y_x$ and torus coordinates $z_h,z_x$. The base composes by matrix multiplication. On the selection open,
$$
r(hx,t)=\rho\big(Y(p(hx),t)^{-1}Y_h Y_x\big)\,z_h z_x .
$$
This follows by conjugating the first unit through $Y_x$, using preservation of $\rho$. The analogous formula holds for the reciprocal. In the two products needed here, $H\times X$ and $X\times G$, the inside element is in the source paired group. Evaluate the cleared expressions by the extraction formulas above with $Y_hY_x$ in place of $g$. The expressions are polynomial in $t$ after clearing, and equality on the dense selection open gives equality of coefficients.

Only boundedly many variables occur on a product of charts. The grouped simple determinant products can be evaluated there without splitting by the characteristic-zero trace and radical-layer calculation of [Descent, Section 2](../TensorIsomorphismBySmallCommutants/Descent.md). In brief, project the matrix family onto the algebra by a fixed linear projection, group factors of equal multiplicity pair, and take determinants on their summed radical layers for one positive multiplicity $a$. On $1+sM$ the result is an $a$-th power with constant coefficient one. Coefficient recursion dividing by $a$ recovers the product of simple determinants. Use the same procedure for inverse units. Consequently the coefficient spans in the second argument of $f(hx)$ and $f(xg)$ for $f\in W_X$ are computable in polynomially many operations. Denote them by $V_X,V_G$. They are pullbacks of function spaces on the actual varieties, since evaluation at geometric points spans the dual on each finite-dimensional space of reduced functions. The identity of $H$ shows $W_X\subseteq V_X$.

For completeness the final comparison uses the algebras $\bigoplus_{i=0}^N s^i V_Z^i$ for $Z=X,G$, with products above degree $N$ zero, degree-zero part $k$, and marked $s\cdot1$ and degree operator. Choose $N$ bounding the degree of the closure of the $W_X$ image. Such a polynomial bound follows from the fixed-dimensional chart by Bézout and the polynomial degrees of the coordinate functions, as in [Descent, Section 3](../TensorIsomorphismBySmallCommutants/Descent.md). Products through this degree have polynomial-size spans on the charts. A rational $x_0$ identifies the systems by translation $g\mapsto x_0g$. Conversely a marked isomorphism preserves degrees in characteristic zero. Evaluating its degree-one map at the identity of $G$ gives values on $W_X$ satisfying all equations through degree $N$ by homogenization with $s\cdot1$. These equations cut out the image closure set-theoretically by linear projection. The lifting argument gives a rational comparison. The two marked systems have constant signature of order at most three, so [Theorem 4.1 of Chen, Grochow, Qiao, Tang and Zhang](https://arxiv.org/pdf/2306.03135) gives one ordinary TI instance.
