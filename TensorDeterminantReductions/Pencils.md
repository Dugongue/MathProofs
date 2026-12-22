# One ordinary tensor test for split pencils with arbitrary singular summands

**Theorem.** Over any field $K$, special-linear equivalence of $2\times a\times b$ tensors with split regular Kronecker parts reduces deterministically to one ordinary three-tensor isomorphism test. The field-operation cost is polynomial with the distinct regular projective points supplied, without bases, block sizes or extracted roots. Over the rationals the reduction on split pencils needs no supplied points and has polynomial bit complexity. Purely singular pencils need no extra data over any field.

Split means that the regular elementary divisors are powers of linear forms over the ground field. We use the classical Kronecker canonical form and Krull-Schmidt theorem. For the rational bit bound we also use the polynomial-time rational polynomial factorization theorem of Lenstra, Lenstra and Lovász.

## Frames

Write the slices as a matrix $M$ of linear forms in the space with basis $X,Y$. The action is $P(gM)Q$ where $g$ acts on the linear forms and $Q$ is the transpose of the third tensor map. The three determinants must each be one.

Use the following indecomposable blocks.

* $L_e$ has shape $(e+1)\times e$. Its coefficient matrices multiply degree $e-1$ binary forms by the two variables in monomial bases. Include transposes and allow $e=0$ with zero-dimensional domain.
* $R_r(u)=uI_r+wJ_r$ for $r\ge1$, with $J_r$ the upper nilpotent Jordan block. Fix one representative $u$ per projective point of linear forms, completing it by $w$ to a basis of determinant one.

An endomorphism of $L_e$ as a two-arrow representation must be scalar. Equating the overlapping columns of the two shifted copies of its domain matrix forces constant diagonals and zero off the main diagonal by the boundary columns. The transpose follows by duality. The regular block has endomorphism ring $K[J_r]$ with residue the constant term, by cyclicity.

List all possible blocks $D$ within the dimensions using the given points. Compute by linear systems the two spaces of quiver maps between $D$ and $M$. Pair them by composition back to $D$ followed by residue. In a Kronecker decomposition this pairing has rank the multiplicity of $D$. A composite through a different indecomposable cannot be a unit, since otherwise $D$ splits off it. On copies of $D$ the pairing is ordinary row times column over the residue field. Select maps $D\to M$ giving a basis modulo the kernel on that side. Their direct sum over all blocks is an isomorphism. Indeed relative to any decomposition it is invertible on every multiplicity space and hence modulo the radical of the endomorphism algebra.

To recall the radical argument, in the semisimple quotient the summand idempotents remain primitive because their corners are local. Two belong to the same simple factor exactly when the summands are isomorphic, since inverse maps modulo the radical lift to maps with invertible composites. Their residue corners are $K$, giving precisely the multiplicity matrix factors. The radical is nilpotent, so units lift.

Over $\mathbb Q$ find the generic rank by evaluating at more than $\min(a,b)$ distinct small integer values of $X$ with $Y=1$. Some evaluation attains it by the degree bound. Factor one corresponding nonzero maximal homogeneous minor, including any factor at infinity, using 1 for rank zero. Every nonzero maximal minor in block form uses the full regular part, and constant row and column operations preserve common divisors of the minors. Spurious points have multiplicity zero in the pairing test.

Write $A=P_A M_A Q_A$, $B=P_B M_B Q_B$ in these frames. Substitution into $B=P(gA)Q$ shows that between normal forms the required row and right determinants are
$$
\alpha=\det P_A/\det P_B,\qquad \beta=\det Q_A/\det Q_B.
$$

## Slice mixing

Require matching singular multiplicities. Any determinant-one $g$ preserves each singular type with determinant-one row and right maps. Indeed for the two coefficient matrices $C_i$ the transformed matrices $\sum_j g_{ij}C_j$ are obtained by acting on multiplication by the symmetric powers of $g^t$ in degrees $e,e-1$, using the inverse on the right. Both determinants are one by triangularization over an algebraic closure. The maps themselves are defined over $K$. Transposition preserves this conclusion.

Match regular points with their partitions of block sizes. Unequal point counts reject. With at least three points fix three distinct source points and try all ordered triples of distinct target points. There is a unique projectivity for each, found over $K$ by taking the first two lines as a basis and rescaling to put the third at $(1,1)$. Retain only matches of the entire decorated sets. For each representative $G$ use $g=zG$ with $z^2=(\det G)^{-1}$.

For two points try both matchings respecting partitions. In the ordered bases of the two representatives on each side use a diagonal map with entries $z_1,z_2$, requiring $z_1z_2$ to equal the determinant of the source basis divided by that of the target basis. For one point in the determinant-one frames use an upper triangular matrix with diagonal $z,z^{-1}$ and arbitrary upper entry. With no regular point take the identity by the singular argument.

For each match write
$$
gu=t u',\qquad gw=d u'+t^{-1}w'.
$$
Here $t$ is a known nonzero constant times a single unknown nonzero scalar. Put $U_0=tI+dJ_r$. Left multiplication by $U_0^{-1}$ gives normalized nilpotent part $F=t^{-1}U_0^{-1}J_r$. The columns $F^{r-i}e_r$ for $1\le i\le r$ give a triangular matrix $S$ with $S^{-1}FS=J_r$ and determinant $t^{-r(r-1)}$, since the first term of $F$ is $t^{-2}J_r$. Thus the left and right maps $S^{-1}U_0^{-1},S$ have determinants
$$
t^{r(r-1)-r},\qquad t^{-r(r-1)}.
$$
These formulas include $r=1$ and are independent of the upper entry, which may therefore be set to zero in the one-point case.

Multiply these contributions, including signs of row and column permutations putting matched blocks in target order. Call the resulting monomials $p,q$. All remaining freedom is a fixed-slice automorphism of the target. Its determinant pairs are exactly
$$
\left(\prod_D h_D^{a_D},\ \prod_D h_D^{-b_D}\right)
$$
with one arbitrary nonzero $h_D$ per occurring block type of shape $a_D\times b_D$. Multiplicity matrices lift by mixing copies, the right map is inverse to the domain automorphism, and units congruent to one modulo the radical act unipotently on both vertices.

Consequently a match works exactly when this pair equals $(\alpha/p,\beta/q)$ and the slice determinant equation holds. These are at most three monomial equations. This accounts for arbitrary inter-block maps and all characteristics.

## Compiling one match

Write the exponent matrix with one row per equation and one column per unknown. The image on multiplicative groups depends only on the integer column lattice, since integer combinations correspond to products and inverses. By unimodular row operations move the rational column span onto the first $s$ coordinates. In at most three dimensions this needs only a bounded number of Bézout operations on a primitive direction for a line, or on a primitive normal from a cross product for a plane. All entries have polynomial magnitude. Apply the row operations multiplicatively to the constants. Zero rows require constant one.

Now the lattice $L$ in $\mathbb Z^s$ has full rank. Its index is polynomially bounded by any nonzero maximal minor. Use a column Hermite basis $H$ for $L$, available by polynomial-time integer Hermite normal form. The entries have polynomial magnitude by triangular reduction and the index bound. Let $c$ be the remaining vector of constants. The equations with matrix $H$ ask for a multiplicative character on $\mathbb Z^s$ extending the character $\lambda$ on $H^t\mathbb Z^s$ given by $\lambda(H^t v)=\prod_i c_i^{v_i}$.

Take the group algebra of $\mathbb Z^s$ and impose $X^w=\lambda(w)$ for this sublattice. A basis consists of one monomial per coset. Indeed reduction sends each monomial to the chosen representative times its unique character factor, and this linear reduction kills all multiples of the defining relations. Compare with the algebra for trivial character. An extension gives an isomorphism by scaling monomials. Conversely an isomorphism followed by evaluation at one on the trivial algebra gives an extension since monomials are units. Representatives can be taken in a box bounded by the index, which annihilates the quotient. Testing differences and obtaining character exponents by solving with $H^t$ therefore uses only polynomial magnitudes. Rank zero gives $K$ on both sides on success. For failure use $K\times K$ versus the dual numbers.

## Combining the matches

For nonzero finite unital associative algebras define
$$
L(A,B)=\begin{pmatrix}K&A\oplus B\oplus B\\0&A\times B\end{pmatrix}
$$
with the evident right action. It determines both factors in order. The upper idempotent is the unique primitive idempotent up to conjugacy with largest right ideal dimension. Indeed any idempotent is conjugate to its diagonal part by a unit congruent to one modulo the square-zero off-diagonal ideal. For idempotents $e,f$ agreeing modulo this ideal, $fe+(1-f)(1-e)$ is such an intertwining unit. The upper right ideal has dimension $1+\dim A+2\dim B$, and every lower primitive has dimension at most $\dim A+\dim B$. After aligning the upper idempotent recover the lower corner and its module in the upper right. Each primitive central factor of the lower corner acts on a summand of dimension once or twice its own dimension, separating $A$ from $B$. Also $L$ has no nontrivial central idempotent by faithfulness of that module.

To disjoin tests $A\simeq B$ and $C\simeq D$ compare
$$
L(A,C)\times L(B,D),\qquad L(A,D)\times L(B,C).
$$
Matching centrally indecomposable factors in the two possible ways proves the disjunction. Use a balanced binary tree, padding by false tests. Dimension grows by at most a constant factor per level and there are polynomially many alternatives. An empty list rejects.

Finally take multiplication tensors. An isotopy $h(xy)=f(x)g(y)$ of unital associative algebras has $a=f(1),b=g(1)$ units by bijectivity of left and right multiplication. Then $h(x)(ab)^{-1}$ defines an algebra isomorphism since $h(xy)=h(x)b^{-1}a^{-1}h(y)$. Independent tensor maps are precisely isotopies after taking inverse duals in the input modes. This gives one ordinary TI pair.

All frame systems and minors have polynomial orders. Rational linear algebra by minors gives polynomial bit lengths, with only a bounded succession of such stages before forming the monomials. All powers used on constants have polynomial magnitude. The triangular algebras merely copy structure constants and insert zeros and ones. This establishes both cost claims.
