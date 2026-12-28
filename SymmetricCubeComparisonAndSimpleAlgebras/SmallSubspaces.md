# Intrinsic small subspaces in symmetric cubes over arbitrary finite fields

**Theorem.** For every fixed $\varepsilon>0$, over every explicit finite field there is an invariant recognizable class of symmetric trilinear forms with scalar geometric pair adjoints admitting deterministic polynomial-time ordinary equivalence decision against arbitrary targets. For arbitrarily large $n$ it includes a family with at least $(1-\varepsilon)\binom{n+2}3$ freely variable entries in suitable linear coordinates. This is a dimension statement about a constructed family.

## Recognition and comparison

Fix an even $c\ge2$ and $k=c+2$. For a concise symmetric form $C$ on $V$ compute the annihilator of the degree-$k$ minors of $C(v,-,-)$ in the dual of the degree-$k$ homogeneous polynomial space on $V$. Embed the dual into $V^{\otimes k}$ by dualizing multiplication of linear forms. Take its first-factor support $P$. Use formal polynomials throughout. Recover
$$
H=\{v:C(v,P,P)=0\},\qquad E=\{v:C(v,P,V)=0\}.
$$
Require $V=P\oplus H$, $\dim E=3$, injectivity of $p\mapsto C(p,-,-)|_{H^2}$ on $P$, and scalar strict endomorphisms for the ordered three matrices $C(E,H,H)$ on $H$. Also require scalar centroid by a linear test. These constructions are equivariant and commute with field extension. All sizes are polynomial for fixed $k$.

As in *Generic symmetric comparison over growing fields of characteristic two*, apply the two linear target symmetrizations if necessary. This particular argument uses only symmetry and scalar pair adjoints and works over any field. Between symmetric targets it suffices to test proportional congruence. Let $g$ be a change on $E$ and $\lambda$ a nonzero multiplier. The equations on $E,H,H$ determine at most one projective change on $H$, since comparison of the three matrices with the first change fixed is an ordered intertwining problem with scalar strict endomorphisms. In detail, seek $F$ with
$$
F^{\mathsf T} C'(ge,-,-)|_{H'^2} F=\lambda C(e,-,-)|_{H^2}.
$$
The linear solution pair for the left and right intertwining matrices must span a line at an invertible match. Recover the projective $F$ from this line and normalize by $F|_E=g$, then test the displayed identities. The change on $P$ is forced by injectivity and the equations on $P,H,H$. Test its invertibility and all remaining identities.

To implement this over arbitrary finite fields, the polynomial cofactor charts of *Fixed numbers of matrix slices over every finite field* express the line in the entries of $g$ on the nullity-one locus. Use maximal-minor rank tests by monomial compression as in *Deterministic ordinary equivalence for a fixed number of slices*. All nonzero coefficient columns are proportional there. Normalization is by any nonzero entry of the restriction matching a nonzero entry of $g$. On success at least one such choice works and all defined choices must agree. Express this by requiring some nonzero pivot and imposing the cleared comparison tests for every applicable pivot. Equivalently require the rank condition, choose the first nonzero tested coefficient by disjoint charts, and retain the projected parameter set as their union. The forced change on $P$ uses a fixed left inverse of the target injection and a membership check. Degrees and chart counts are polynomial.

For precision about gluing, on the rank locus all solution columns come from the same line. Require that the recovered $F$-part restricted to $E$ be proportional to $g$ on every column, by two-row minors, and at least one restricted column be nonzero. Use the proportionality factor to homogenize each equality test per column, multiplying by the pivot to make it vacuous at a zero pivot. For each required inequality demand that at least one pivot times its cleared numerator be nonzero. Thus only equations and nonvanishing lists in boundedly many variables are needed. The successful pairs $(g,\lambda)$ are a transporter coset in $\mathrm{GL}_3\times\mathbf G_m$ by the projection homomorphism and the algebraic group image theorem. The auxiliary-line encoding, component computation and Lang argument of the cited decision proof give rational existence. Each rational pair lifts rationally by the unique normalized formulas. This proves the bound.

## Construction

Let $P$ have basis $p_1,\ldots,p_t$, take $H=E\oplus W$ with $\dim E=3$ and $W=\bigoplus_{i=1}^t W_i$ with $\dim W_i=c$. Set
$$
C(p_i,p_i,p_i)=1,\qquad C(p_i,w,w')=B_i(w_i,w'_i),
$$
using split hyperbolic pairings on $W_i$. Set other entries involving $P$ to zero apart from symmetric placements. This gives the desired annihilators and injection once the support test recovers $P$.

Take $h=3+ct$ with $3\nmid h+1$, possible for infinitely many $t$. On $H$ with $E$ first, let $D$ be the adjacency matrix of the path on $h$ vertices. Use the three $E$ slices
$$
I,\qquad D,\qquad D^2-I+E_{33}.
$$
Their overlaps agree by the first three path rows. Strict endomorphisms reduce to commuting with $D$ and $E_{33}$. The first path vector is cyclic by the unit subdiagonal and $e_3=(D^2-I)e_1$. The path characteristic polynomials obey $f_0=1,f_1=x,f_j=xf_{j-1}-f_{j-2}$. At $1,-1$ they vanish exactly for $3\mid j+1$, including characteristic two. Thus $D^2-I$ is invertible and $e_3$ is cyclic. Commuting with its coordinate projector and $D$ forces scalarity. Conciseness follows from the first slice on $H$ together with the diagonal entries on $P$.

## Certifying the support test

Write $n=3+(c+1)t$. We specify only $O_c(n^2)$ additional coefficients in the symmetric $W$ block. Reserve $2k+1$ disjoint collections of whole $W_i$ blocks, each of total size $O_c(\sqrt n)$. In each collection use coordinates from a single totally isotropic half of the hyperbolic blocks. Order the path so these selected halves are consecutive within each collection. In these halves choose $k$ pairs of row and column spaces, each of dimensions $O(\sqrt n)$, all in mutually disjoint path intervals separated by more than two sites between different pairs. Within a pair the row and column spaces themselves have zero intersection. Arrange that:

* The rectangle of the contraction on each pair spans all linear coordinate functions of $H$ outside the collection, and has no other variables.
* Cross rectangles from different pairs within a collection vanish.

Here are details of feasibility. For the three prescribed slices allocate three separated positions in each interval. Use row and column vectors $(e_s,e_s+e_u)$ with $u$ distant, $(e_v,e_{v+1})$, $(e_w,e_{w+2})$, all far from the path endpoints and from each other. Evaluations on $I,D,D^2-I+E_{33}$ give three independent rows by the distances zero, one and two. Add disjoint row and column coordinates separated from the special positions and from the opposite set by more than two sites, with product of the two new counts at least $n$. There all prescribed slices vanish. The $P$ slices vanish throughout by total isotropy. In adapted bases prescribe distinct outside $W$ coordinates as the entries on these new pairs, one per required variable, and set all other free rectangle entries to zero. Set the within-collection third arguments and cross rectangles to zero on $W$. Symmetric prescriptions are consistent since row and column spaces in an interval are independent, and triples constrained in one collection have two arguments in that collection, so cannot be constrained in another. The number of prescribed coordinates is bounded by a constant times the square of the collection size times $n$.

Every degree-$k$ monomial solely in $H$ variables avoids a collection, so is in the span of the minors by choosing one entry from each of its $k$ rectangles and using determinant multilinearity. Minors in changed row and column bases are linear combinations of the original minors. Induct on the number $j$ of marker factors $p_i^*$ in a monomial. Provided no marker occurs more than $c+1$ times, realize those factors by the corresponding number of independent pivots in each $\langle p_i\rangle\oplus W_i$ block. The marker coefficient matrix on this block is invertible. Use a collection avoiding the pivot blocks and the remaining variables for the other $k-j$ factors. Mixed rectangles have no marker terms. The leading marker-degree part is the desired product up to a nonzero factor, with lower parts already in the span. This argument permits linear combinations of determinants when selecting a linear coordinate from a rectangle. The sole missing monomials are the pure marker powers of degree $k$, whose coefficients vanish in all minors since $C(p_i,-,-)$ has rank $c+1$. Therefore the annihilator is exactly the span of $p_i^{\otimes k}$, recovering $P$.

Every centroid map preserves $P$ since it cannot increase contraction rank, the marker generators have rank below $k$, and every vector of rank below $k$ lies in $P$ by evaluation of minors. Sliding the map then preserves $H,E$. The strict test on $H$ forces scalar action there and injectivity forces the same scalar on $P$. This proves the last recognition requirement for the whole family. The free dimension is at least $\binom{ct+2}3-O_c(n^2)$. Choose $c$ large enough that $(c/(c+1))^3>1-\varepsilon$, then take $t$ sufficiently large in the indicated subsequence.
