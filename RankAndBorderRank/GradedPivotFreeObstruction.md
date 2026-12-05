# A homogeneous obstruction to pivot-free row matrices

Fix $n\ge11$ over an algebraically closed field of any characteristic. Put $m=n-1$, $d=m-2$, $C=2^m$, $N=m^2$, $a=3m-2$, and $\Gamma=2+N(m-1)<C$. The latter inequality holds at $m=10$, and $2\Gamma(m)-\Gamma(m+1)=m^3-4m^2-m+2>0$ for $m\ge10$. Use $d$ admissible $2\times2$ row matrices in distinct rows per copy. Both diagonal covectors have nonzero coefficient on their own selected label and the upper-right covector has zero coefficient there. The matrices may be written in any compatible affine row chart. In particular their numerator determinants are nonzero homogeneous quadrics on their respective physical row spaces.

**Theorem.** For $k\ge2$ there are inclusion-minimal punctual standard-graded Gorenstein schemes for $P_n^{\otimes k}$ of length between $C^k$ and $C^k+O_n(\Gamma^{k-1})$ such that every such Kronecker image has dimension at least

$$
\left(2^d\frac a4\right)^{k-1}.
$$

The bound holds for every evaluating functional and is exponential relative to the length, since $C=4\cdot2^d$ and $a>16$. The canonical degree-$mk$ extraction leaves this evaluator unchanged. Replacing one copy's row coordinates by common coordinates yields the Boolean scheme of length $C^k$.

## Auxiliary factors in $k-1$ copies

In each of these copies use a graded algebra $G_b$ formed from $N$ copies of $K[t_\alpha]/(t_\alpha^{m+1})$. Take their fiber product over the residue field and identify all top elements $t_\alpha^m$. The algebra has length $\Gamma$ with a perfect top-coefficient pairing, and positive powers on different branches multiply to zero. Send the affine non-anchor coordinate $x_{r,h}$ in physical row $r$ to $\sum_\alpha c_{r,h,\alpha}t_\alpha$. Anchors have value one. The coefficients $c$ are generic with the following properties.

1. Evaluation of the span of the linear differences $x_{r,h}-x_{r_0,h}$, for one fixed physical row $r_0$ and all other rows and labels, maps onto $(G_b)_1$. There are $(n-1)m=N$ differences and the generic evaluation matrix on them is invertible.
2. In each physical row, the $N$ projective directions $[c_{r,1,\alpha}:\cdots:c_{r,m,\alpha}]$ are in linear general position. For any subset of $z<m$ of these directions, project the remaining points away from its span into a vector space of dimension $p=m-z$. A nonzero quadric in at most four linear forms on this quotient vanishes on at most $4(p-1)$ of the remaining points. The same bound for a nonzero linear form follows from linear general position.

For the quadric requirement, in dimension $p\ge4$ the projective family of quadrics in at most four linear forms has dimension at most $4(p-4)+9$, by choosing a four-dimensional subspace and then a quadric on it. For $p<4$ the full family has dimension $\binom{p+1}{2}-1$. Either dimension is at most $4(p-1)$. Each nonzero quadric gives a proper hypersurface, so the incidence with any specified $4(p-1)+1$ projected points has smaller dimension than the ambient configuration space. For fixed general center directions, the other projections can be chosen freely in an open chart of the quotient. Thus the generic requirements hold simultaneously for every specified subset and every row, by intersecting finitely many dense open conditions. Property 1 is also a dense open condition on the same coefficient arrays.

## An invisible factor for the remaining copy

In the last copy use the polynomial ring on its non-anchor row variables. Fix a set of $n-1$ physical rows, leaving one reference row outside it. Among degree-$m$ monomials mark those having at least two factors in a single row of the fixed set. Let $F_*$ be a functional supported on these marked monomials, zero in all degrees other than $m$, and chosen generically within this space. It is zero on every visible row word. Write $G_*$ for its associative radical quotient, which is finite and has a perfect pairing. Its length is bounded by a constant depending only on $n$.

For any $t\le d$ distinct rows, let $f$ be a nonzero product of $t$ nonzero homogeneous linear forms, one in each row. The generic $F_*$ can be chosen so that for every such $f$ there is a product $u$ of degree $m-t$ using a single row of the fixed set outside those $t$ rows, with $F_*(fu)\ne0$. Indeed there are at least two such outside rows. The candidate polynomials $fu$ from different rows lie in distinct row degrees, and multiplication by $f$ is injective in the polynomial ring. They span a subspace of marked polynomials of dimension at least $2\binom{m+1}{2}$ because $m-t\ge2$. For each fixed projective product $[f]$ they therefore impose at least that many independent linear conditions in the space of $F_*$. The projective product family has dimension at most $t(m-1)$, which is smaller. Incidence over this projective product gives a proper closed bad set. This applies to every set of rows and every $t$, including $t=0$ with $f=1$.

It follows that the last copy's row-matrix Kronecker map has a nonzero pairing with some input and test. Its entry formed from all upper-left entries is a product of $d$ nonzero affine linear forms in distinct rows before division by chart units. Its initial homogeneous term is a product of $t\le d$ nonzero homogeneous linear forms in distinct rows, using only the factors with zero constant. Use the preceding test $u$ to give this initial product nonzero evaluation. Higher-degree parts disappear under $F_*$. This supplies rank at least one on the last copy.

## Forming the apolar scheme

Let $B$ be the Boolean algebra with one generator per non-anchor label in every copy, assigning the same generator in every row of its copy. Use the polynomial ring $R$ on all non-anchor coordinates and its two maps to $B$ and to $G=(\bigotimes_{b<k}G_b)\otimes G_*$. Define $F$ as the sum of the Boolean top functional and the auxiliary top functionals' product, composed with their respective maps. The auxiliary functional vanishes on all visible words because its last-copy factor does. Thus $F$ evaluates the permanent. Both terms are supported in total degree $mk$. The quotient $A$ by the associative radical of $F$ is standard graded, local and Gorenstein, with socle the degree-$mk$ line. A genuine permutation word spans this line and has required value one, so $A$ is inclusion-minimal and every evaluating functional is nonzero on its socle. Changing row charts only scales such a top word by a nonzero scalar. Thus the pairings are perfect for all these evaluations.

The length is at most $C^k+\Gamma^{k-1}\dim_K G_*$. For a lower bound, retain one coordinate per label in each copy, using only the outside reference row in the last copy. On the polynomial subalgebra these coordinates generate, the auxiliary functional vanishes. Its last-copy moments cannot contain a repeated row of the fixed set. The Boolean factor still gives a surjective evaluation onto its full algebra with perfect pairing. Consequently $r\ge C^k$. Reassigning every last-copy row to the coordinates of the reference row gives exactly this Boolean evaluator on the generated quotient, proving the replacement claim.

## The image estimate in each auxiliary factor

Work in one copy $b<k$, and use matrix numerators without dividing by the chart units. On branch $\alpha$ each entry is affine linear in $t_\alpha$. For the $i$th matrix let $z_i$ count the branches on which the whole matrix vanishes identically as a polynomial matrix. Then $z_i\le m-1$. Indeed if a matrix vanishes identically anywhere its constants are zero, and some nonzero linear form among its entries must vanish on all those $z_i$ directions.

On branches where this matrix is nonzero, at most $4(m-1-z_i)$ can have an identically zero determinant. If $z_i=0$, take any nonzero homogeneous component of that determinant after dehomogenizing. It has degree at most two, and a quadratic component involves at most four linear forms. If $z_i>0$, all entries are homogeneous linear in the row variables and vanish at the zero directions. The determinant is a nonzero quadric involving at most four linear forms on the quotient by their span. Apply property 2 in dimension $m-z_i$ to obtain the bound.

Let $Z=d(m-1)$, let $z$ count the branches where at least one matrix is identically zero, and put $\nu=N-z$. On each of the $\nu$ remaining branches let $b_\alpha$ count the matrices with identically zero determinant. Then

$$
\sum_\alpha b_\alpha\le 4\left(Z-\sum_i z_i\right)\le4(Z-z)=4(\nu-a).
$$

Over $K[[t_\alpha]]$ a matrix with nonzero determinant has two finite Smith exponents with sum at most two. A nonzero matrix with determinant zero has one finite exponent at most one. Thus the product map on this branch has $2^{d-b_\alpha}$ finite exponents with average at most $d$. Restrict both the inputs and the top-coefficient tests to positive powers of $t_\alpha$. Its scalar block is the multiplication pairing of that matrix over $K[t]/t^{m-1}$, by factoring out one power of $t$ on each side. A finite Smith exponent $e$ contributes $\max(m-1-e,0)$ to the image dimension. The branch therefore contributes at least $2^{d-b_\alpha}(m-1-d)=2^{d-b_\alpha}$.

Convexity gives $\sum_\alpha 2^{-b_\alpha}\ge\nu 2^{-4+4a/\nu}\ge a/4$. For the last inequality apply $2^y\ge y$ to $y=4a/\nu$. This gives the bound $2^d a/4$ per copy. Each positive test and input power has a representative in $R$ with Boolean image zero, by property 1 and multiplication on its isolated branch. Hence on $A$ the pairings on their tensor products receive no Boolean contribution, and the auxiliary branch blocks pair independently. The ranks multiply across the $k-1$ copies and with the nonzero last-copy block. These pairings factor through the Kronecker image on $A$, proving the claimed lower bound. Dividing each row numerator by its chart anchor scales the whole matrix by a unit and preserves image dimension. $\square$
