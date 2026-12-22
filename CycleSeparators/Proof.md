# Exponential circuit size for every equation separating a sparse form from the determinant orbit closure

**Theorem.** Let $d=102k$ with $k\ge1$ and let $X_d$ be the complex orbit closure of the determinant in the space of degree $d$ forms in $d^2$ variables. There exists an integral form $f$ with polynomial total sparse bit length outside $X_d$ such that every polynomial $H$ in the monomial coefficients satisfying

$$
 H|_{X_d}=0,\qquad H(f)\ne0
$$

has border arithmetic circuit size at least $2^{2k}-1$. There is no degree restriction on $H$.

We count binary additions, subtractions and multiplications, with individual coefficient variables and arbitrary complex constants as inputs. Border size uses coefficientwise limits at fixed size. The bound depends on this input convention. It does not give the same bound if arbitrary linear forms are free inputs. The choice of small integer parameters below is existential.

The idea is to find many ways of changing the form into a determinant, using disjoint sets of coefficient positions. A cycle gives these changes. A degree comparison for singular schemes keeps the original form outside the orbit closure even after making it sparse.

## 1. A five-variable test

Write $J(g)$ for the homogeneous ideal of first derivatives of a form in five variables, and put $T=5d$. If $g$ is a limit of determinants of size $d$ of linear forms in these variables, then

$$
 \dim_{\mathbb C}(\mathbb C[t_0,\ldots,t_4]/J(g))_T
 \ \ge\ D_d=\frac{d^2(d^2-1)}{12}.
$$

Indeed, for a general pencil the corank at least two locus in projective four-space consists of $D_d$ reduced points. This is the general linear section of the matrix rank locus, transverse on the smooth corank two stratum and missing the corank at least three stratum of codimension nine. By the Thom–Porteous formula for the map from the trivial rank $d$ bundle to $\mathcal O(1)^d$, the degree is
$\binom d2^2-d\binom d3=D_d$.
All cofactors vanish there.

Here is the Hilbert function detail, also used for the converse test. Whenever the projective gradient scheme is finite or empty, its length equals the displayed Hilbert function at $T$. Choose four general linear combinations of the derivatives. They cut a zero-dimensional projective complete intersection, by successively avoiding the positive-dimensional components outside the finite base locus. In its graded coordinate ring a linear form avoiding these points is regular. Modulo that form the Hilbert series is $(1+z+\cdots+z^{d-2})^4$ by the regular sequence formula. Thus from degree $4(d-2)$ onwards the graded pieces identify by dehomogenization with the full finite affine algebra in this chart. Since $T-(d-1)\ge4(d-2)$, quotienting in degree $T$ by the other derivatives gives exactly the quotient of this algebra by their dehomogenizations.

For the general pencil the gradient scheme is finite by Bertini on the smooth determinant hypersurface and the preceding rank count. Its length is at least $D_d$. The inequality persists in the closure since it bounds above the rank of the matrix of all degree $T$ monomial multiples of the derivatives (multipliers of degree $T-d+1$). Every linear restriction to five variables of a member of $X_d$ therefore satisfies the inequality.

## 2. A cycle with a gap

Start with a cycle on $d$ vertices. On a consecutive path of $m=100k$ vertices use independent vertex variables $x_1,\ldots,x_m$. Set the other $2k$ vertex labels to zero. On every edge $e$ put two independent variables $y_e,z_e$ and write $w_e=y_ez_e$. The matching polynomial here sums over matchings, giving each chosen edge weight $-w_e$ and each uncovered vertex its vertex label.

Let $P$ be the matching polynomial of the active path and $Q$ that of its interior, vertices $2,\ldots,m-1$. Along the remaining $2k+1$ edges from vertex $m$ back to vertex 1, number the edges starting at 1. Let $A$ and $B$ be the products of $-w_e$ over even and odd positions respectively. The cycle polynomial is

$$
 F=A P+B Q.
$$

Indeed the zero vertices must all be covered, leaving precisely those two alternating possibilities. The monomials $A,B$ involve disjoint sets of $a=2k$ and $b=2k+2$ distinct variables, called the gap variables.

## 3. The singular scheme before restriction

We work in the full space of active and gap variables. We show that the singular locus has codimension at least four, with generically reduced gradient scheme on every codimension four component.

For a path, write $K_{i,j}$ for its matching polynomial, with empty path value 1. At an endpoint the recurrence is
$K_{i,j}=x_i K_{i+1,j}-w_i K_{i+2,j}$
for $i<j$, where edge $i$ joins $i$ to $i+1$. With all internal weights nonzero, a zero of the path polynomial has both endpoint derivatives nonzero, since consecutive zero continuants would propagate to the empty path.

In particular a path with independent labels and paired edge variables has singular locus of codimension at least four. Cut at every edge of weight zero. The polynomial becomes a product of the path factors, and singularity requires two or more vanishing factors by the endpoint assertion. These give independent conditions in addition to the cuts. Two cuts already suffice for the count. With one cut and both factors zero, the derivative in the cut weight is minus the product of the two endpoint-deleted continuants, hence nonzero. Both variables of the cut edge must then vanish, giving four conditions in total.

We also need the corresponding cycle statement with independent vertex labels, paired edge variables except for one closing edge of independently variable **nonzero** weight. With no cuts the polynomial is the trace of the cyclic product of matrices

$$
 \begin{pmatrix}x_i&-w_i\\1&0\end{pmatrix}.
$$

Expanding the trace pairs each visit to the second state with a return, giving exactly the matching expansion. Differentiating in one vertex and its outgoing weight reads, up to sign, the two entries of the first column of the complementary product, which is invertible. At nonzero weights the weight derivatives are detected by the paired variables. With cuts the same path argument applies. At least two factors must vanish. Three cuts cost at least five conditions in total, and with two cuts both cut weights have nonzero weight derivative, forcing both pairs to vanish. Thus the cycle singular locus has codimension at least five.

On $AB\ne0$, divide $F$ by $A$ and take the closing weight to be $-B/A$. It is a smooth coordinate there, by varying any one variable of $B$. The cycle statement applies. If just one of $A,B$ vanishes, derivatives in the active variables force the path multiplying the nonzero monomial to be singular. This gives codimension at least five including the gap condition.

For use when both vanish, $P,Q$ intersect transversely in codimension two away from a subset of ambient codimension at least three. With all active weights nonzero, use the derivatives in $x_1,x_2$ and the endpoint assertion. To check the exceptional sets, every nonempty path continuant is irreducible. Induct on length using the linear recurrence in its first variable, whose two coefficients are coprime by the shorter recurrence and independence of the first edge variables. Distinct intervals give nonassociate factors by their vertex variables. On setting one active edge variable to zero, $P$ splits at that edge and $Q$ either splits there or stays unchanged. No nonempty resulting interval is common to the two lists. Hence the common zeros on that hyperplane have ambient codimension at least three.

Suppose exactly $r$ variables of $A$ and $s$ of $B$ vanish, with $r,s\ge1$. A single zero on either side forces the corresponding path polynomial to vanish by differentiation. The cases of codimension four are therefore as follows.

| $(r,s)$ | Further equations | Upper bound on degree |
|---|---|---|
| $(1,1)$ | $P=Q=0$ | $abm(m-2)$ |
| $(2,1)$ | $Q=0$ | $\binom a2 b(m-2)$ |
| $(1,2)$ | $P=0$ | $a\binom b2 m$ |
| $(2,2)$ | none | $\binom a2\binom b2$ |

All other strata have codimension at least five. The degree bounds count choices of zero coordinates and apply Bézout. At a general point of each listed component the quadratic term in four normal coordinates is a sum of two products of disjoint pairs, with nonzero scalars. For example in case $(2,1)$ these are the two vanishing variables of $A$ paired together, and the vanishing variable of $B$ paired with $Q$, since $P$ is generically nonzero. The other rows follow directly from the indicated independent local coordinates. Thus the normal Hessian is nonsingular.

The sum of the bounds is less than $100000 k^4$, using $a=2k$, $b\le4k$, $m=100k$. This is strictly less than $D_{102k}$.

## 4. Small integer parameters and sparse support

Restrict all variables of $F$ to general linear forms in five variables. The resulting projective four-plane misses the strata of codimension at least five and the exceptional subsets of the codimension four components. It meets the latter components transversely at their general points. By Bertini it creates no singularities on the smooth part of the hypersurface. At each intersection point the restricted Hessian in four local coordinates is invertible by transversality and the normal calculation. Thus the projective gradient scheme of the restriction is reduced and has length less than $D_d$.

We can make this choice with small integers. Let $N=\binom{T+4}{4}$. In the matrix from Section 1 a minor of order $N-D_d+1$ is nonzero as a polynomial in the substitution entries. Its degree is at most $dN$. By univariate interpolation in successive variables, some choice from $\{0,\ldots,dN\}$ for each entry keeps it nonzero. Fix such a substitution.

Now perform **only the active part** of the substitution, leaving the gap variables independent. Call the resulting form $f$ and append unused variables to reach $d^2$. Applying the remaining substitution would give the five-variable form violating Section 1, so $f\notin X_d$. Each of its two terms is a fixed gap monomial times a form of degree at most $d$ in five variables. Hence at most $2\binom{d+4}{4}$ monomials occur. There are at most $2^d$ matchings and each substituted linear form has coefficient norm in $\ell_1$ at most $5dN$. Thus the coefficients have $O(d\log d)$ bits, giving polynomial total sparse bit length.

## 5. Disjoint changes

Use the cycle matrix with the vertex labels on the diagonal, the two edge variables in the opposite off-diagonal positions for each edge, and zeros elsewhere. Apply the same active substitution as for $f$. Each permutation contributing to its determinant consists of disjoint transpositions and fixed points, or is one of the two full oriented cycles. Consequently the determinant equals $f$ plus the two oriented products with sign $(-1)^{d-1}$. Any such linear determinant belongs to $X_d$, since invertible linear substitutions are dense among all substitutions.

Swap the two entries independently at each of the $2k+1$ gap edges. The matching part stays fixed. The two oriented products use complementary choices of one variable at each gap edge. Up to complementation there are $2^{2k}$ patterns. Different patterns change disjoint sets of coefficient positions, since the active substitution uses only the five other variables. Each change is nonzero since otherwise $f$ itself would be a determinant.

A separator must depend on at least one coefficient in each of these disjoint sets. A binary circuit with $s$ gates reads at most $s+1$ distinct input variables, by counting edges in the connected ancestor graph of its output. This remains true in the border model. For each fixed subset of inputs the polynomials using only those inputs form a closed linear subspace in the bounded degree space of circuits of this size, and there are only finitely many subsets. Hence $s+1\ge2^{2k}$, as claimed.

