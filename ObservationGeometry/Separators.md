# Constant support and a full cycle force exponentially large determinant separators

Let $K$ be an algebraically closed field of arbitrary characteristic and $X_d$ the affine orbit closure of the determinant of size $d$ under linear substitutions on $d^2$ variables. We count binary additions, subtractions and multiplications, allowing arbitrary scalar constants and **individual monomial coefficients** as inputs. Border size is defined by Zariski closure at bounded size.

**Theorem.** For every $d\ge10000$ there is an explicit homogeneous multilinear form $F_d$ of degree $d$ with at most $2^{201}$ monomials, all coefficients in $\{1,-1\}$, such that

* $F_d\notin X_d$,
* every polynomial vanishing on $X_d$ and nonzero at $F_d$ has border circuit size at least $2^{d-1}-1$, with no degree condition.

The monomial lists can be written deterministically in polynomial time and work simultaneously over all fields after base change. The proof uses the orientation idea of [Cycle separators](../CycleSeparators/Proof.md). The construction below allows the *entire* cycle to carry independent orientation choices while keeping the matching polynomial at constant support. We prove the required bound on the singular scheme by counting short intervals with a parity condition.

The gate bound comes from how many different inputs have to be read. It does not cover free arbitrary linear combinations at the input, or imply a superpolynomial bound measured in the dense input length.

## 1. Construction

Write $t=200$ if $d$ is even and $t=201$ otherwise. Around a cycle of $d$ vertices mark $t$ vertices called anchors. Let the edge distances between successive anchors be odd and differ by at most two. Explicitly start each distance at one and distribute $(d-t)/2$ increments of two as evenly as possible, assigning any extras to the first gaps. The largest distance $L$ satisfies $L\le d/200+2$.

Use one independent variable $x_i$ at each anchor and label the remaining vertices by zero. Give each edge $e$ two independent variables $y_e,z_e$ and weight $-w_e=-y_ez_e$. Take $F_d$ to be the sum over matchings of the product of the selected weights and the labels of uncovered vertices. Add unused variables to reach $d^2$.

On each gap the unmarked vertices must be covered. There are just two alternating patterns, covering either both ends of the gap or neither. Thus the surviving matchings correspond to the matchings on a cycle of length $t$, by selecting the gaps covering both ends. Distinct matchings give distinct monomials. There are at most $2^t$ choices.

## 2. The singularity test

Use the projective singular scheme cut out by a form **and** its first derivatives. The form is included even when the characteristic divides the degree. We show that the singular scheme of $F_d$ has codimension at least four in the ambient projective space and that its codimension-four part is generically reduced of degree strictly less than
$$
 D_d=\frac{d^2(d^2-1)}{12}.
$$
These conditions exclude membership in $X_d$.

Indeed the projective locus of matrices of corank at least two has codimension four and degree $D_d$, by the Thom–Porteous formula for $\mathcal O^d\to\mathcal O(1)^d$ (the determinant of Chern classes gives $\binom d2^2-d\binom d3$). All cofactors and the determinant vanish there. A general projective four-plane meets it transversely in $D_d$ distinct points, since the corank at least three stratum has codimension nine and the corank two locus is smooth by block elimination. Consequently on any fixed four-plane a dense open set of invertible substitutions gives restricted determinants with at least $D_d$ distinct singular points. In every degree $s\ge D_d$ the quotient by the restricted singular ideal has dimension at least $D_d$ in degree $s$ by interpolation on those points. This persists on the orbit closure by the rank condition on the matrix of monomial multiples of the generators.

For clarity about restriction, a general four-plane avoids any closed locus of codimension greater than four and cuts the smooth open parts of codimension-four components transversely. It produces no new singularities on the smooth hypersurface locus. Indeed at a fixed smooth point the four-planes through it lying in its tangent hyperplane have codimension four among those through it. The smooth hypersurface has dimension one less than ambient, so the incidence has dimension strictly less than the Grassmannian. A similar count using nontransverse directions gives the stated transversality. In our application the normal quadratic terms at the general points have nonsingular polar form. Transverse restriction therefore has reduced singular points there, including in characteristic two. Its singular quotient in all sufficiently large degrees has dimension equal to their count by the Hilbert polynomial for a finite projective scheme. A count below $D_d$ contradicts the preceding rank condition.

## 3. Paths on the nonzero-weight locus

For a path use the same matching polynomial, with value one for the empty path. Throughout this section all edge weights on the path are nonzero. Call a path *free* if its number of vertices is odd and none of the vertices in odd positions along it is an anchor. Its matching polynomial is identically zero because a matching must leave some vertex in an odd position uncovered. Conversely an even path admits its perfect matching, and on an odd path with an odd-position anchor we can cover everything except that anchor. In both cases the polynomial is nonzero since its terms are distinct.

At a zero of any path polynomial, each of the two endpoint-deleted path polynomials is nonzero. This follows by propagation to the empty path using the recurrence at a terminal vertex
$$
 P_j=x_jP_{j-1}-w_{j-1}P_{j-2},
$$
where $x_j$ can be zero. Furthermore every zero of a nonfree path polynomial is smooth in the available variables. To check this, take the first anchor in an odd position $i$. The prefix before it has nonzero polynomial value, since there is only the perfect matching there. The derivative in $x_i$ is this prefix times the suffix after $i$. If that suffix vanishes, it is nonempty and deleting its first vertex gives a nonzero value. The derivative in the weight joining $i$ to $i+1$ is then nonzero. Weight derivatives can be read from edge-variable derivatives on the nonzero locus. If no such anchor exists and the path is nonfree, its length in vertices is even and its sole surviving matching is perfect, so it has no zero on the locus.

Every free path has at most one anchor, since successive anchors have odd distance. A path with at most one anchor has at most $2L-1$ vertices when bounded by consecutive omitted anchors or by cuts within those gaps. Thus there are at most $L$ possible odd lengths for a free path starting after any fixed edge.

For any path $R$ let $R_L,R_R,R_{LR}$ indicate removing the left, right, or both endpoints, writing the same symbol for a path and its polynomial. Take $R_{LR}=0$ for a singleton, since one cannot cover that vertex twice. The recurrence, or multiplication of the transfer matrices below, gives
$$
 R_LR_R-R R_{LR}=\prod_{e\ \mathrm{in}\ R} w_e.
$$
Here the product on the left means $R_L$ times $R_R$ minus $R$ times $R_{LR}$.

We record a transversality fact for any long path (at least nine anchors). With weights nonzero, the matrix
$$
 \begin{pmatrix}R&-R_R\\ R_L&-R_{LR}\end{pmatrix}
$$
is the ordered product of $\left(\begin{smallmatrix}x_i&-w_i\\1&0\end{smallmatrix}\right)$ along the path using an extra terminal $w_i=1$. Its determinant is the nonzero product above. For fixed weights the differential in the labels surjects onto the tangent space of this determinant level except possibly in codimension at least three. In fact take three disjoint triples of consecutive anchors. Each matrix is the product of an upper unitriangular shear of parameter $x_i$ and an invertible antidiagonal matrix. For a triple, moving the antidiagonal matrices to the right gives three alternating upper, lower and upper shears, because the anchor distances are odd. Their parameters are the three labels times nonzero constants. The product
$$
 \begin{pmatrix}1+uv&u+w+uvw\\v&1+vw\end{pmatrix}
$$
has a regular inverse to the parameter map when $v\ne0$, by reading its lower left and diagonal entries. The surrounding factors are invertible and independent of these three parameters. Failure therefore requires all three middle labels zero.

Consequently $R_L=R_R=0$ costs at least two conditions and is transverse in codimension two, since on the determinant level these are the two off-diagonal coordinates at a diagonal matrix. Also the matrix ranges densely over the level, so the ratio $R_L R_R/(R R_{LR})$ is nonconstant on its domain.

## 4. Classification in codimension four

Call an edge a cut when its weight is zero, and double when both its variables vanish. A stratum with $c$ cuts and $b$ double cuts imposes $c+b$ coordinate conditions. Without cuts there are no singularities. In fact the polynomial is the trace of the cyclic product of
$$
 \begin{pmatrix}x_i&-w_i\\1&0\end{pmatrix}
$$
with edge $i$ leading to vertex $i+1$, by expanding the trace. The derivatives at any anchor in its label and outgoing weight read, up to sign, the first column of the complementary product, which is invertible.

With cuts the polynomial restricts to the product of the $c$ path factors between cuts. The vanishing of any nonfree factor costs at least one more codimension, independently for different paths. At least one factor must vanish. If just one does, it must be free, since a nonfree zero is smooth. The case $c=1$ is thus excluded because all anchors lie on the one path.

Opening a cut means taking the coefficient of its weight when all other cut weights are set to zero. Up to sign this deletes the adjacent endpoints and multiplies the resulting path polynomials together. Opening two cuts uses the same rule with both pairs of endpoints deleted, giving zero for repeated deletion of the same vertex. For a simple cut its weight is a local coordinate. For a double cut the weight is a product of two local coordinates. All counts below are for nonzero weights away from the cuts. At a general point of any stratum we only need to consider $c\le4$. At least one of these paths is long because there are at least 200 anchors.

### One vanishing factor

Call it $A$. At each of its ends either the cut must be double or the neighbouring path with its adjacent endpoint deleted must vanish, since both endpoint deletions of $A$ have nonzero value. An endpoint-deleted path can vanish identically only when free, in which case the original path has even order at most $2L$ and at most two anchors. In particular a long path cannot give this automatic vanishing.

* For $c=2$ the other path $R$ is long. Each end thus costs at least one condition in addition to the cuts. If both cuts are simple the two deletion conditions are independent in codimension two by the transfer calculation. In total codimension four, each double cut contributes a nonzero scalar times the product of its two coordinates in the normal quadratic form. Each simple cut contributes its coordinate times the corresponding transverse deletion coordinate, up to nonzero scalars. Extra quadratic terms involving just the simple cuts do not impair nonsingularity. Indeed the two derivatives for a double cut detect its two variables, and the derivative in each deletion coordinate detects the corresponding simple cut.
* For $c=3$ one neighbour must have automatic vanishing to stay in codimension four. Call this neighbour $B$, the other $R$, necessarily long. At the $A,R$ cut there is one further condition as above. The $A,B$ and $B,R$ cuts are simple and have a nonzero mixed coefficient. Indeed $B_{LR}$ is nonzero by the product identity since an endpoint deletion vanishes, and the far endpoint deletion on $R$ is generically nonzero even when the near one vanishes by the transfer calculation. Thus these two cut coordinates pair nonsingularly, and the $A,R$ cut pairs with its deletion coordinate or contributes its own double product. The linear coefficients of the $A,B$ and $B,R$ weights vanish identically along the cut stratum by automatic vanishing and the free factor respectively. This verifies the normal calculation.
* For $c=4$ all cuts are simple and both neighbours $B,D$ have automatic vanishing. In cyclic order $A,B,R,D$ the opposite path $R$ is long. The cuts $AB,BR$ pair with nonzero coefficient by the preceding two-deletion argument, as do $AD,DR$. The term $BR,DR$ leaves $A$ untouched. The terms $AB,DR$ and $AD,BR$ leave an automatically vanishing deletion. The possible term $AB,AD$ does not affect nonsingularity.

### At least two vanishing factors

Two adjacent vanishing factors with all others nonzero force their intervening cut to be double by the endpoint assertion. With $c=2$ both cuts would be double and the long factor costs an additional condition. With $c=3$ three vanishing factors require a nonfree zero, hence codimension at least four. In codimension four there are two free paths and one long path $R$ at a smooth zero, and all three cuts are simple. The cut between the free paths pairs with the coordinate $R$ by opening it. The other two cuts pair with each other since $R_{LR}$ is generically nonzero on $R=0$ by the transfer calculation. If instead exactly two factors vanish when $c=3$, both must be free and their separating cut double. Its product has nonzero coefficient, and the two other cuts pair since deleting both ends of the remaining long path has generically nonzero value.

With $c=4$ all cuts are simple and every vanishing factor is free. There are at most three, as one path is long. For three, in cyclic order $A,B,C,R$ with $R$ long, the disjoint cut pairs $AB,CR$ and $BC,RA$ have nonzero coefficients by the endpoint assertion and genericity on $R$. Only $AB,BC$ can contribute additionally, so the polar matrix is invertible. For exactly two they must be opposite. Write the cyclic order $A,B,C,D$ with $A,C$ free and $D$ long. Quadratic terms must use one cut incident to each free path. The determinant of this two-by-two pairing, up to sign and nonzero endpoint factors on $A,C$, is
$$
 (B B_{LR})(D D_{LR})-(B_L B_R)(D_L D_R).
$$
The two coefficients from $B$ cannot both vanish by the product identity. The ratio for $D$ is nonconstant and uses independent variables, proving generic nonsingularity.

In each surviving case the four transverse equations (cut variables and any extra path equations) give local coordinates normal to the stratum at a general point. The computed quadratic terms have nonsingular polar form in these coordinates. Thus the singular scheme is reduced there by the Jacobian criterion. This argument works in characteristic two as well.

## 5. Counting degrees

For $c=2$ there are at most $dL$ possibilities, starting at the cut before a free path and choosing its length. Each cut allows three coordinate choices (either single zero or both). Additional path equations cost degree at most $d^2$ together. For $c=3$ either two paths are free or a free path adjoins a path with automatic vanishing. Starting before the free path, choose its length and the side and length of the other short path. Even lengths at most $2L$ give at most $L$ choices as well. There are at most $2dL^2$ possibilities and at most one extra equation of degree at most $d$. For $c=4$ with two or more free paths choose the starting cut and length of each of two free paths. If they are adjacent there may be one additional cut to choose, yielding $d^2 L^2$ possibilities for adjacent paths by recording the first cut, the two lengths and that extra cut. Opposite paths likewise give at most $d^2 L^2$ possibilities. With only one free path and two automatic neighbours, at most $dL^3$ choices suffice. All four cuts are simple.

Thus by Bézout the total degree in codimension four is at most
$$
 9d^3 L+54d^2 L^2+16(2d^2 L^2+dL^3)<D_d,
$$
using $L/d\le0.0052$. Here equations imposed on open strata are counted by the degrees of their proper intersection components there. Equivalently one may intersect successively, discarding components outside the open stratum at each step. The singularity test proves the desired nonmembership.

## 6. All orientations

Use the matrix with the given vertex labels on its diagonal, $y_e,z_e$ in opposite off-diagonal positions for each edge, and zero elsewhere. The determinant is $F_d$ plus the two full directed cycle products with sign $(-1)^{d-1}$, by permutation expansion. This linear determinant belongs to $X_d$ since invertible substitutions are dense. Swapping opposite entries on arbitrary subsets of edges preserves $F_d$ and produces all $2^{d-1}$ complementary pairs of directed products. These pairs are disjoint sets of monomial positions.

A polynomial separating $F_d$ must read at least one coordinate in every pair. A binary circuit of size $s$ uses at most $s+1$ inputs by connectedness of the output ancestor graph. The same holds in its closure since the union of polynomials supported on at most $s+1$ input variables is a finite union of closed subspaces in degree at most $2^s$. This proves the lower bound.

Since all the changed coordinates vanish on $F_d$, the same count applies to a deterministic adaptive coefficient-query algorithm deciding membership on the promise of this form and the corrected determinants. For a randomized algorithm with error at most one third on every promised input, couple the runs on $F_d$ and one correction using the same random bits. The chance of querying that pair on $F_d$ is at least one third by the difference of acceptance probabilities. Summing gives expected cost at least $2^{d-1}/3$ on $F_d$.
