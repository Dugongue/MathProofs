# A small loss of dimension in a large label algebra

Use a concise trilinear form over $k=\mathbb F_q$ of characteristic $p$. The label space has dimension $r$, the sum of the three dimensions is $n$, and a comparison in pencil notation is
$$
                   Y(fv)u=w X(v).
$$
The three maps of the trilinear forms are $f,u,w^{-t}$. Work first with the ordinary stabilizer scheme $\mathcal G$ of $X$, of dimension $g$. Its kernel at $f=1$ is the unit group of the ordered pencil endomorphism algebra $E$, of dimension $e$. This kernel is smooth connected and formation of the endomorphism space commutes with coefficient extension, by linear equations.

## 1. A computable interval

Take a unital label algebra $R\subseteq M_r(k)$ containing every first map of the stabilizer **scheme**, over every coefficient algebra. We give a choice below. Put
$$
 b=\dim R,\qquad h=b+e-g,\qquad M=(n+2)^{30}.
$$
Geometrically, $h$ is the codimension in $R^\times$ of the reduced projected identity component $P$. The image is closed, and every nonempty geometric fiber of the projection is a translate of $E^\times$. In particular $h\ge0$.

Write $c$ for the number of geometric components of $\mathcal G$ and $c'$ for the corresponding number after imposing determinant one on any subset of the three maps. If $r_i$ is the dimension of the first coefficients of identity-based jets through degree $p^i-1$, then
$$
 c\,p^{\sum_{i=1}^s(r_i-g)}\le M^h,\qquad
 c'\le n^3 M^{h+1}.
$$

Indeed, in the [two-matrix elimination proof, Sections 2–4](../TensorWitnessesAndEntropy/Slice.md) take the first coordinates in $R$, imposing its linear equations. The first pair algebra $A$ there lies in $R$ since its geometric units occur as labels and span it. With $a=\dim A$ the normalized section has $b-a$ parameters and pure dimension $v=g-a-e$. The same square solve for the remaining two matrices works after this linear restriction, with the same degree bounds and the same local rings. The difference of parameter count and dimension is $h$. Thus the generic cut and local length argument gives the first inequality. For the second, on the section a determinant correction by the two pair groups is possible either everywhere or on the zero set of a single polynomial of degree below $M$, as proved there. On each component this cuts dimension by at most one when the intersection is nonempty. Ordinary degree is at most $M^h$ in total by the same generic cut. Hypersurface Bézout, retaining components contained in the hypersurface, bounds the total number of admissible irreducible pieces by $M^{h+1}$. The component factor of the correction kernel is at most $n^3$ by the signed multiplicity calculation there. The same fiber argument applies over locally closed pieces.

Let $s$ be least positive with $p^s\ge M^2$ and define
$$
                        z=b+e-r_s .
$$
Then
$$
                       0\le z\le h\le 2z.
$$
Indeed $r_i\ge g$ by smooth arcs in the reduced group. The section and the linear label restriction give $r_i\le b+e$. Nestedness and the first inequality imply $M^{2(h-z)}\le M^h$. These are polynomial-time data by the [jet rank calculation](../PrimeFieldsAndTensorStabilizerOrders/Dimension.md). When $p>M^2$, use the ordinary tangent rank since the truncated exponential lifts tangents through $p-1$. Otherwise $p^s\le M^4$.

## 2. Choices on raw inputs

$R=M_r(k)$ always works. To get smaller algebras and a reference map on a pair, take the following variant of [bounded degree transport equations](../DeterminantTransportCharts/Moments.md). Use both objects, all four ordered directions, inverse equations and trilinear equations, **omit field equations**, and use a fixed degree cutoff at least three. In each corner retain the space of first matrices obtained by applying linear functionals to the variables, annihilating the equations and all their monomial multiples up to the cutoff. Include the two object projections and close the four spaces under linear combinations and composition in the two-label direct sum. Take the source corner as $R$. Over any commutative coefficient algebra a true transport defines such a functional with values in that algebra. Linear kernels commute with base change from $k$. This proves the scheme containment, even for nonsmooth stabilizers.

A genuine rational transport and its inverse would exchange the object projections. As in Section 2 of the cited construction compare their ranks modulo the radical in each simple factor. A mismatch rejects. Otherwise exchange the two idempotents by an invertible matrix in the semisimple quotient, lift it to a unit, and correct the resulting idempotent $d$ to the target projection $e_1$ by left multiplication by $e_1d+(1-e_1)(1-d)$. This is one modulo the radical and intertwines the idempotents. The corrected exchange gives a fixed reference $f_0$, so all possible labels belong to $f_0R^\times$. Pull the target back by $f_0$. On positives the two projected groups are now conjugate inside $R^\times$. No transport is inferred from the exchange alone.

## 3. Consequences of the interval

The following two applications use the earlier verifier results, including their group-theoretic and arithmetic dependencies.

* With a uniquely verified geometric dimension on positives, in particular for smooth ordinary stabilizers, the [component verifier](../TensorAmbiguityAndWidths/Certificates.md) gives at most $n^3 M^{2z+1}$ accepting words. The same conclusion applies without a promise if $p>M^{2z}$, since the length estimate then forces smoothness. The qualifier about a verified dimension matters in the other characteristics.
* The [one-extension smart-query proof](../TensorWitnessesAndEntropy/Bounds.md) gives $O((1+z)(1+z\log(n+2)))$ smart Unique-SAT queries for either decision, for **arbitrary fields and arbitrary schemes**. Indeed $g$ has at most $z+1$ candidate values and for each the extension order lies between $Q^g/2$ and $2M^{2z}Q^g$ at the extension size $Q$ there. Use the union of the resulting logarithm floors in decreasing order, requiring the ground-field comparison in every test. The original proof of uniqueness at the first successful level is unchanged.

For these two applications the moment algebra needs only linear equations, without constructing $f_0$. The [fixed-field result](Bruhat.md) dispenses with both the smoothness and dimension assumptions for the ambiguity estimate.
