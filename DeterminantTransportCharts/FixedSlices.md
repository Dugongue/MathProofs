# Deterministic special-linear tensor isomorphism with a bounded slice dimension over variable finite fields

Fix $k$. Over an explicitly presented finite field $F=\mathbb F_q$, given two dense $n\times m\times k$ tensors and three nonzero prescribed determinants, one can decide existence of a **single** transporter having these determinants in deterministic time polynomial in $n,m,\log q$. The characteristic and field degree may vary. This is exact orbit membership. The algorithm does not presume deterministic extraction of a rational point.

This gives a polynomial many-one reduction to ordinary tensor isomorphism over the same field for this family, by returning a fixed yes or no pair. The unrestricted problem in [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/abs/2306.03135) has no fixed slice bound.

We use the ordinary [fixed-slice rank charts](../FixedSliceTransporterTransfers/DETERMINISTIC.md). The issue is that both large determinants can be constrained. Passing to a splitting field and testing there can lose rational power classes. We descend a pair of determinant values modulo the **exact common ambiguity**, without descending a basis of isomorphisms.

## 1. Strict comparisons

Write $A(S)_i=\sum_j S_{ij}A_j$ for the slices after the small change $S$. Let $H(S)$ be the space of pairs $h=(h_1,h_2)$ satisfying
$$
 h_1 A(S)_i=B_i h_2 .
$$
We seek invertible $h$ of given determinants together with the prescribed determinant of $S$. For the action on three covariant factors the right endpoint acts by inverse transpose, so invert its prescribed determinant in these coordinates. Assume positive dimensions, since zero-dimensional modes give zero arrays with elementary determinant conventions.

The strict endomorphism algebra $E$ of $A(S)$ is constant for invertible $S$. Put $J=\operatorname{rad}E$ and $R=E/J$. Use the analogous fixed objects on the target. On the strict isomorphism locus choose, **for the proof only**, an invertible $h^0\in H(S)$ over the ground field of the point. Then
$$
 H(S)=h^0 E,\qquad H(S)^\times=h^0 E^\times.
$$
On each vertex space use the filtration by $J^a V$, and on the target the analogous radical filtration. Fix field bases adapted to these flags, recording their determinants. Every $h$ preserves the filtrations since $h^0$ identifies the endomorphism algebras and $E$ preserves the source flag. On associated gradeds the action factors through $R$. Its representation on the sum of the two gradeds is faithful: the endomorphisms inducing zero form an ideal lowering the filtration, hence nilpotent, and this ideal contains $J$.

Abstractly $R$ is a product of matrix algebras over finite extensions, by Artin–Wedderburn and Wedderburn's finite division ring theorem. Over a geometric point $c$ of its center let $r$ be the matrix size and $r m_v$ the dimension of its summand in the total graded vertex $v$, $v=1,2$. The vector $(m_1,m_2)$ is nonzero. The determinant of a matrix $u_c$ on this summand is $\det(u_c)^{m_v}$. Thus the strict determinant ambiguity over $F$ is exactly
$$
 \mathcal D=\left\langle (z^{m_1},z^{m_2}): z\in F^\times,\ (m_1,m_2)\text{ occurs}\right\rangle .
$$
Indeed over a center field the matrix determinant is arbitrary, and restriction of scalars takes its norm, surjective for finite fields. Units lift across a nilpotent ideal. Conjugate components have the same vector, so repetitions are harmless.

## 2. Constant preprocessing without irreducible factorization

Compute the two radicals by the [characteristic-coefficient algorithm](https://doi.org/10.1016/S0022-4049(97)00010-8), also detailed in the [rank charts](../FixedSliceTransporterTransfers/DETERMINISTIC.md), and the center by linear equations. We explain how to work with the simple matrices without obtaining explicit field factors.

A finite étale algebra is a product of fields. For a zero-divisor pivot, split the ring by the image and kernel of multiplication by that pivot; these are complementary ideals and their identities come from decomposing one. Otherwise a nonzero pivot is invertible. Thus ordinary elimination, including finding module bases, works with at most the original dimension many final nonempty pieces. For instance one can use a field spanning list as generators over the étale algebra, and test membership in a span by linear equations over the ground field. Equivalently present the module by generators and the kernel of the map from a free module, found over the ground field, and eliminate on this presentation. Apply this to $R$ and the graded spaces over the center, refining until $r,m_1,m_2$ are constant on each piece $C$. All this precedes the introduction of $S$ as variables.

On such a piece write $R_C$ for the algebra. Construct a maximal commutative étale subalgebra $D$ containing $C$ as follows. Starting with $C$, take its current centralizer inside $R_C$. Over an algebraic closure this centralizer is a product of full matrix blocks on the simultaneous eigenspaces, so is semisimple. If it is commutative, use it as $D$. Otherwise choose a noncentral element $x$ in it by basis tests. A sufficiently large $q$-power of $x$ is semisimple, by Jordan form in the regular representation. If noncentral, adjoin it. Otherwise recover the semisimple part of $x$ in the center of the centralizer by inverse Frobenius. The difference $b$ is nonzero nilpotent. Solve $byb=b$ in the centralizer, possible blockwise by generalized inverses and hence by linear descent. Then $by$ is a noncentral idempotent: it is a projection onto the image of $b$, which in some matrix block is proper and nonzero. Adjoin it. Each adjunction commutes with the previous étale algebra and enlarges it by a semisimple element, so the procedure terminates in polynomially many steps. Here the powering exponent $q^a$ need only exceed the matrix dimension and has polynomial bit length.

Over every geometric $c$ the resulting algebra is a diagonal algebra on $r$ lines. Over $D$ one line is distinguished: take the idempotent $e\in D\otimes_C D$ of the diagonal, equal to one on matching pairs of points and zero elsewhere. Compute it by solving $(x\otimes1)e=(1\otimes x)e$ on a basis and requiring its image under multiplication to be one. In $R_C\otimes_C D$ this is a rank-one projector on each fiber. The left action on $(R_C\otimes_C D)e$ identifies the algebra with $r$ by $r$ matrices over $D$, since this is true at every geometric point. Choose a basis with $e$ acting as $E_{11}$ by taking bases of its image and kernel. Pull back the matrix units $E_{ij}$, using elimination and the preceding splitting rule. Any subdivisions of $D$ can be recombined as product coordinates. Transformations on associated gradeds use the representation of $R$ directly.

## 3. Polynomial charts and simultaneous choices

We recall why ordinary eligibility and a spanning list of $H(S)$ can be imposed in constantly many variables. Form the endomorphism algebra of the direct sum of the two representations. Its diagonal corners are the two fixed endomorphism algebras and its off-diagonal corners are the two Hom spaces. Pair opposite Hom spaces by composition followed by projection to the target semisimple quotient. Its left kernel on the forward space is precisely the corresponding radical corner: modulo the radical any nonzero rectangular block can be multiplied on the right into a nonzero diagonal block. Here we use the corner identity for radicals, which follows since restriction of the radical is nilpotent and the quotient corner semisimple.

If the diagonal semisimple dimensions are $a,b$ and the forward dimension modulo this kernel is $w$, then $a+b-2w$ is the sum of squared differences of the two idempotent ranks in the geometric simple blocks. Vanishing is equivalent to isomorphism, also over the finite ground field: equal ranks give inverse corner maps in each matrix factor over its center field, lifting to maps whose compositions are units. In particular the $h^0$ used above exists over $F$ on every eligible rational point.

For any polynomial matrix $M$ of rank $s$ use compressions $L$ of size $s$ by number of rows and $U$ of size number of columns by $s$, with $LMU$ invertible. Then
$$
 I-U(LMU)^{-1}LM
$$
projects onto the kernel. Use this in both Hom directions to obtain polynomially many spanning vectors. To compute $w$, stack for each forward vector its products with all reverse vectors modulo the target radical, giving a single column. Take the rank of the resulting column list. All operations are on matrices of polynomial size.

All rank conditions and choices of spanning columns here and below can be made with constantly many scalar variables. To extract $s$ independent combinations of a list of rank at least $s$, multiply the list on the right by the transpose of
$$
 L_{ij}=(t z^i)^j,\qquad 0\le i<s,\quad 0\le j<\text{list length}.
$$
Indeed take $s$ independent rows and echelonize them as coefficient vectors of polynomials with distinct initial exponents. The lowest total $t$ coefficient in the evaluation determinant is a nonzero scalar times the Vandermonde in the corresponding distinct powers of $z$. The transpose argument compresses rows. Hence rank at least $s$ is nonvanishing of a compressed determinant with independent row and column parameters, and rank below $s$ is identical vanishing in fresh formal parameters, tested by all coefficients. Size zero uses the empty determinant. Enumerate the polynomially many possibilities for the two Hom equation ranks; $w$ is determined by the diagonal dimensions on successful charts.

The same pair of variables can be reused across arbitrarily many **parallel** selections, since finitely many nonzero polynomials have nonzero product over an algebraic closure. Use fresh parameters at each of a constant number of successive stages. We handle specialization to small fields in Section 5.

## 4. Descending the two determinants together

Fix an eligible $S$ and write $h_i$ for the spanning list on associated gradeds. We describe formulas by geometric components and then specify the ground-field arithmetic. Suppress the bar for scalar extension.

For each geometric center point $c$ denote the source summands by $V_{cv}$ and put $W_{cv}=h^0_v V_{cv}$. These latter spaces are computed as the spans of all $h_{iv} V_{cv}$, since the identity belongs to $R$ and all $h_i$ are in $h^0 R$ on gradeds. Choose ordered source bases over $C$. By the condenser choose $r m_v$ basis columns of $W_{cv}$ as combinations of the spanning list. Mapping the source basis to this frame gives $B_{cv}$. These maps together give an invertible $F$-linear map $B_v$ on total graded spaces when parameters lie in $F$. Let $\beta_v$ be its determinant with the original frame correction: multiply the determinant in the adapted bases by the determinant of the target adapted basis matrix divided by that of the source. Coordinate changes from the source component frames are included in $B_v$.

For each point $e$ of $D$ above $c$ use its matrix units from Section 2. Work on the two vertices together. Choose $r$ combinations $b_1,\ldots,b_r$ of the restricted $h_i$ by condensing the list $h_i E_{11}$ to a basis $b_i E_{11}$ of its span (indices on the new combinations restart at one). That span has dimension $r$ since it is the faithful image of $h^0_c\operatorname{Mat}_r E_{11}$. Then
$$
 H_e=\sum_{i=1}^r b_i E_{1i}=h^0_c u_e
$$
for an invertible matrix $u_e$. Indeed, after stripping off $h^0_c$ the selected first columns are independent and become the successive columns of $u_e$. Here $h^0_c$ denotes the pair of restricted graded maps and the same $u_e$ acts on both vertices.

For two points $e,f$ above $c$ compute the scalar
$$
 a_{ef}=\det_{\rm red}(H_e^{-1} H_f)
       =\det(u_e)^{-1}\det(u_f).
$$
The inverse here is from the common images back to the source, using the $B_{cv}$ frames. Recover the element of $R_c$ by its faithful action on the two graded spaces, then take its determinant in the $e$ splitting of size $r$. This determinant is independent of the matrix units since simple matrix representations are conjugate. It is essential to take this determinant before the multiplicity powers.

Choose weights $w_f$ as the components of an element of $D$ and set
$$
 t_e=\sum_{f\mid c} a_{ef} w_f,\qquad
 b_c=\sum_{f\mid c}\det(u_f)w_f .
$$
One may take the element $\sum_i z^i d_i$ on an $F$-basis of $D$ with one new scalar parameter $z$. Each $t_e$ is generically nonzero since the linear functional is nonzero on the split algebra. Require simultaneous nonvanishing. Now $t_e=b_c/\det(u_e)$, so the quantities
$$
 d_{cv}=\det(B_{cv}^{-1} H_{ev})\, t_e^{m_v}
     =\det(B_{cv}^{-1} h^0_{cv})\, b_c^{m_v}
$$
are independent of $e$. Empty spaces give determinant one. For rational parameters the $b_c$ are themselves conjugate over $F$: $u_e$ is determined as an element of the simple algebra by $h^0_c$ and $H_e$, and reduced determinant commutes with conjugation. Thus $b_c$ descends to a unit of the center, even though no $h^0$ is computed.

Consequently
$$
 D_v=\beta_v\prod_c d_{cv}
$$
is an explicit representative of the determinant pair modulo $\mathcal D$. Indeed the determinants of the restrictions of $B_v^{-1}h^0_v$ multiply to its full graded determinant, and a filtration-preserving isomorphism has determinant equal to that graded determinant of its maps in adapted bases with the stated frame correction. The extra factors are products of norm powers in $\mathcal D$. This proves both necessity and sufficiency of testing membership of the requested pair in $(D_1,D_2)\mathcal D$.

Here are implementation details to make this descent explicit.

* The decomposition at $c$ uses the diagonal idempotent of $C\otimes_F C$ on each center piece as in Section 2. Thus from a $C$-basis of the source summand the projection to the geometric $c$ summand, in coordinates over $C$, is fixed. Image frames are rectangular matrices over $C$. To assemble $B_v$, express an input of that summand in its $C$-basis, multiply by the image frame, take coordinatewise trace $C/F$ and sum over center pieces. After splitting, trace simply adds the vectors from all components. Require the resulting matrices invertible.
* To express $H_{ev}$ in the image frame, left-compress the frame to a nonsingular square matrix with a fresh condenser, applying the same compression to $H_{ev}$. All vectors being expressed are already in that span. Check invertibility on every nonempty block. The inverse of the faithful representation on its image is a fixed linear operation. Compute the pair determinant $a_{ef}$ over $D\otimes_C D$, using the matrix units from the first copy. The sum defining $t_e$ is the relative trace over the second copy, with no division by the rank. Recover $d_{cv}$ from $D$ via any precomputed $C$-linear retraction onto $C$, since it is constant over the fibers. The product over $c$ is a product of norms to $F$. These traces and norms are those of multiplication matrices.
* All inversions over étale algebras require a unit, imposed by nonvanishing of its ground-field norm. Nonzero tests over $F$ can all be combined by requiring the product to have an inverse. The choice of parameters does not label or factor any individual field.

## 5. Decision and size

Compute a column Hermite basis of the integer lattice generated by the multiplicity pairs. Replacing the generating columns by that basis leaves the image on $F^\times$ unchanged, by taking integral products and inverses in both directions. There are at most two columns, of polynomial magnitude by the two-row minor bounds (in rank one use a generator on the common line). For each column introduce one nonzero scalar and multiply the $D_v$ by its corresponding powers. Equate to the prescribed determinants, clearing negative powers. This enforces the two equations on the same choice.

The number of scalar variables is bounded in terms of $k$ alone. In particular there is no parameter per center factor or basis vector. The rational computations use a constant number of successive rounds of polynomial-size linear operations, products, determinants, adjugates and powers of polynomial magnitude. With common denominators at each round the degrees stay polynomial: a determinant of size $a$ on entries of degree $b$ has degree at most $ab$ after a common clearing, and the denominators merged in any round number at most polynomially many. Fixed-variable dense polynomial arithmetic and division-free determinant computation therefore cost polynomial bit time. Testing identities in auxiliary rank variables uses the same bounds.

For each eligible $S$ the successive generic choices succeed over the algebraic closure. Their simultaneous nonvanishing conditions, after clearing denominators, have polynomial total degree with a bound computable from the displayed operations. This concerns only the frame and rank choices, before solving the final power equations. If $q$ exceeds this bound, a ground-field choice exists by the grid bound. The determinant coset is correct for **every** successful ground-field choice. Apply [Kayal, Theorem 6.1.1](https://www.microsoft.com/en-us/research/wp-content/uploads/2016/02/thesis-3.pdf#page=93) to the resulting polynomial systems with bounded variable count. This is deterministic feasibility over the specified finite field.

For $q$ at most the degree bound, enumerate all $q^{k^2}$ slice matrices. At each invertible one of the right determinant, use [Brooksbank and Luks](https://ix.cs.uoregon.edu/~luks/ModIso.pdf) to obtain a strict comparison or reject that matrix. Use vertex projections on the sum of the two vertex spaces and each slice in the block from the second vertex to the first as the module generators. Intertwining these generators is exactly strict comparison. The acting algebra can be computed on the direct sum of both instances by closing their simultaneous generators under linear span and products. Enumerate the at most two scalar parameters of the determinant subgroup and test the requested pair against this actual comparison. These loops are polynomial in this range. This finishes the proof.

## 6. Many simultaneous spaces

Here is a more general consequence. Take two finite quiver representations over $F$, including any number of vertices, loops and parallel arrows. Allow the source arrow matrices to be mixed within each parallel family by invertible matrices polynomial in a **fixed** number of shared parameters. Allow polynomial equations and inequations on these parameters. Use explicit dense polynomials of polynomial degree, and require a fixed number $h$ of character values
$$
 \prod_v \det(h_v)^{a_{iv}}=\gamma_i,\qquad 1\le i\le h,
$$
where the integer weights have polynomial magnitude. Then feasibility is deterministic polynomial time. For instance a common change of two colors on every pair of arrows in a network of arbitrary size can be tested together with prescribed products of vertex determinants.

Indeed enforce every mixing determinant to be nonzero. The generated arrow spans per ordered pair are unchanged, hence so is the source endomorphism algebra. The direct-sum corner test uses all arrows and vertex projections. In the descent use the direct sum over **all** vertices for the faithful representation and the same weights $w_f$ on every vertex. Condensers remain parallel. Map each multiplicity column to the $h$ integers $\sum_v a_{iv}m_v$, and likewise take the indicated products of the representatives. A lattice basis has at most $h$ columns of polynomial magnitude. To see the bound, project injectively on the rational column span to a maximal set of independent rows. The full-rank projected lattice has index bounded by a maximal minor, so its Hermite entries are polynomially bounded. Lift back using the inverse of a nonsingular minor on independent columns, again of bounded order. The same fixed-variable argument and small-field enumeration now apply. This extension requires neither a bound on the number of arrows nor a bound on simple matrix sizes. Independent general changes on a growing slice space would violate the parameter bound.
