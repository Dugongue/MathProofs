# Recognizing elliptic evaluation codes from a matrix at every central rate

## The result

Let $k=\mathbb F_{2^m}$ be given in a power basis, and let $A$ be a full row rank $r\times n$ matrix over $k$, with

$$
\min(r,n-r)\ge5.
$$

Call $A$ elliptic if its columns are the evaluations of a basis of the complete space of sections of a degree-$r$ line bundle on a smooth projective genus-one curve, at distinct $k$-rational points, with arbitrary nonzero choices of fiber coordinates. Both column order and column scalings are part of the representation.

**Theorem.** There is a deterministic polynomial bit-time test for ellipticity from $A$ alone. On acceptance it recovers a smooth plane cubic, the ordered points and a divisor class for the code. For high rates one can give the evaluation basis and scalings on the dual code. The test includes $n=2r$, even if the point divisor is linearly equivalent to twice the bundle divisor. No curve, marked points, group law or promise of ellipticity are required as input.

For two accepted matrices $A,B$ of the same size, one can list at most $n^6$ permutations containing all those occurring in

$$
T a_i=m_i b_{\pi(i)},\qquad T\in\mathrm{GL}_r(k),\quad m_i\in k^\times .
$$

For each permutation the set of solutions is empty or a single scalar family, determined in polynomial time. Thus the algorithm returns a disjoint description of **all** solutions before constraints. Arbitrary lists of allowed destinations can be imposed. We give exact counting and witness consequences for coupled constraints on the determinant and multipliers below.

Recovering an embedded algebraic geometry code from quadrics in the strict degree range is an established technique. See [On the unique representation of very strong algebraic geometry codes](https://ruudp.win.tue.nl/paper/65.pdf) and [Computational aspects of retrieving a representation of an algebraic geometry code](https://doi.org/10.1016/j.jsc.2013.12.007). Here we use the formal expansion at one marked column to reduce the whole computation to a plane cubic. At the middle rate an additional linear test recovers the point lost in shortening. The use of coefficient evaluations with multiplicity is related to the confluent determinant argument in Kaiyi Zhang, *Elliptic Curve Discrete Logarithms in L[1/2] Time*, version 1, Section 3. The proof is independent of discrete logarithm algorithms on elliptic curves.

## 1. Three elementary facts

On a smooth genus-one curve, Riemann–Roch gives $h^0(L)=d$ in positive degree $d$. In degree zero a bundle has a section precisely when trivial, and then the dimension is one. Sections vanishing on an effective divisor $Z$ form $H^0(L(-Z))$. In particular degree at least three gives a closed embedding, by separation of all length-two divisors.

**Products.** If $\deg M=e\ge3$, products of sections span $H^0(M^2)$. To see this one can extend scalars to an algebraic closure, since the assertion is a rank equality. Choose a nonzero section $s$ with zero divisor $Z$ and another $t$ avoiding its support. In $F=H^0(\mathcal O_Z)$ the restrictions of $H^0(M)/t$ form a hyperplane $H$ containing 1. The kernel of restriction before division is the line spanned by $s$. If $\ell$ has kernel $H$, the pairing $\ell(ab)$ on $F$ is perfect. Its radical would otherwise be a nonzero ideal inside $H$. Any such ideal of the product of truncated local rings contains a nonzero vector supported in the highest local degree at one point $P$. A section realizing it would vanish on $Z-P$, although $H^0(M(-Z+P))$ is already spanned by $s$. This is impossible. Since $H^\perp$ is spanned by 1 and $\dim H=e-1\ge2$, some product in $H H$ lies outside $H$. Together with $1\cdot H$, products therefore span $F$. Restricting products after division by $t^2$ proves the claim because the restriction kernel is $s H^0(M)$.

**Duality.** For a point divisor $D$ of length $n>d$, the dual of the evaluation code of $L$ is, up to fiber coordinates, the code of $\mathcal O(D)\otimes L^{-1}$. Indeed the evaluation of $H^0(\mathcal O(D))$ on $D$ is a hyperplane, and a functional killing it has every coefficient nonzero by the same $D-P$ argument. Apply the functional to products of sections and use the complementary dimensions. Dualizing a monomial equivalence preserves its permutation with reciprocal scalings. It follows that when $n<2r$ we can work on a generator of the dual and convert its recovered divisor class back by subtraction from $D$.

**Scalar rigidity.** In degree $d\ge4$ at length $l>2d$, or $l=2d$, any linear endomorphism taking each column to a multiple of itself is scalar. A column basis diagonalizes the map. Two or more eigenvalues would partition the columns into two nonempty parts with ranks adding to $d$. Any $j<d$ columns have rank $j$, any $d$ have rank at least $d-1$, and more than $d$ have rank $d$ by Riemann–Roch. Thus neither part can have more than $d$ columns and two parts of size $d$ have rank sum at least $2d-2>d$.

In particular, for a fixed ordered comparison to a candidate evaluation matrix, solve the simultaneous linear equations for the entries of the matrix map and all scalars, allowing zeros at first. If an invertible solution with nonzero scalars exists, composing every solution with its inverse reduces to scalar rigidity. The linear solution space then has dimension one. Test that dimension and the invertibility and scalars of a generator. For comparisons of two original matrices at high rates one can instead apply the same argument to the dual equivalence to get uniqueness up to scalar among invertible solutions. In fact linear rigidity itself transfers to high rates. A diagonal scaling of the columns preserving the row space, even with zero entries, preserves its orthogonal complement by self-adjointness. Rigidity on the dual forces all diagonal entries equal, and full row rank determines the matrix map.

## 2. The strict case from a single formal expansion

Use $d$ for the current dimension and $l$ for its length. We first treat $d\ge4$ and $l>2d$. All tests below reject on failure. In proving that the steps succeed for a genuine code, write $L$ for its unknown bundle. The test ends with an independent comparison to an actual evaluation matrix, so computations on an arbitrary input need no geometric promise.

Require nonzero pairwise projectively distinct columns. Compute the vector space of homogeneous quadrics vanishing on the columns by linear algebra. On genuine inputs it consists exactly of the quadrics through the curve, since the restrictions have degree $2d<l$.

Fix one marked column $P$. The differentials of these quadrics in an affine chart at $P$ have rank $d-2$. Here is a proof that also applies in characteristic two. Write $V=H^0(L)$, let $U=H^0(L(-P))$, and take $s\in V$ nonzero at $P$. For every $v\in H^0(L(-2P))$, the section $sv$ is a sum of products of elements of $U$ by the product fact for $L(-P)$. The resulting quadratic relation has differential $d(v/s)$ in the chart $s=1$, as the products vanish to order two. These $d-2$ linear forms are independent in the ambient affine tangent space. The curve tangent lies in the kernel, giving equality.

Check the rank and choose an affine linear parameter $z$ vanishing at $P$ with nonzero derivative on the kernel line. Set $a=d-3$. Compute the column expansion in this chart through order $a+9$, with parameter $z$. At each positive degree the new affine coefficients enter the quadrics by their differentials at $P$. Add the equation fixing the parameter to be $z$. The system has full column rank, and we require consistency at every degree. On a genuine input the curve has this expansion by smoothness, so the solution is that expansion. This construction never divides by a factorial.

The linear forms on the original columns whose expansions vanish through orders $0,\ldots,a-1$ form a three-dimensional space, which we check. Choose a basis. On the curve this is the complete system of $L(-aP)$, of degree three. Evaluate the three forms at every column other than $P$. At $P$ divide the three series by $z^a$ and keep their first ten coefficients. The constant terms supply the projected point $P$ and the three series represent the plane embedding locally. Require the projected points to be defined and pairwise distinct.

Solve for the plane cubics vanishing through order nine on that projected expansion. The space must have dimension one. Indeed the restriction of a cubic to the embedded curve has degree nine, so ten vanishing coefficients force zero restriction. The plane image is an irreducible cubic, giving its unique equation up to scalar. Require the resulting plane cubic $C$ to be smooth over an algebraic closure and to contain all projected points. Smoothness is a constant-size test. In each projective chart test that the equation and all partial derivatives generate the unit ideal, for example by a Gröbner basis in a fixed number of variables and fixed degree. A smooth plane cubic is geometrically integral and has genus one.

Write $H$ for a hyperplane section on $C$. The proposed original bundle is now $\mathcal O_C(H+aP)$. Build its complete evaluation matrix by the next section and require ordered equivalence under a change of row basis and nonzero column scalings as in Section 1. This proves both directions of recognition in the strict case. In particular a spurious formal branch on an arbitrary input cannot lead to false acceptance.

## 3. Building the comparison matrices

We detail an elementary construction to keep the costs uniform in the field size. For $b=1$ or $2$ and an effective divisor $F$ supported on known rational points, we need evaluations of $\mathcal O_C(bH+F)$. For each point of $F$, with repetition, take a tangent line there and let $G$ be the product of its linear equations. Put $f=\deg F$. The divisor of the section $G$ on $C$ is $F+Z$ for an effective $Z$ supported on rational points. Each tangent meets its point at least twice, and the remaining point is rational by the cubic equation on the line, including the case of a flex.

Use plane forms of degree $b+f$ modulo multiples of the cubic equation. Their restrictions give the complete system of $(b+f)H$, as follows either by the plane restriction sequence or by the dimension $3(b+f)$ after quotienting. Require vanishing on $Z$ by linear equations on local coefficients. Dividing by $G$ identifies this space with the desired complete system. In evaluating at $Q$, use the numerator coefficient of order $\operatorname{ord}_Q Z$ in a fixed local frame. Division by the first nonzero coefficient of $G$ would only change the fiber coordinate. Use the same local choices for $b=1,2$, so multiplication by a linear form is ordinary pointwise multiplication by its value in the chosen frame. At a smooth plane point a parameter and all needed coefficients are obtained by solving the cubic successively using a nonzero partial derivative. All form dimensions, jet lengths and linear systems are polynomial in the input length.

## 4. The rate $1/2$ and recovery of the deleted point

Let $n=2r$. Fix one coordinate, impose value zero there and delete it. On a genuine input the shortened matrix is evaluation of $L'=L(-X)$ at the other points, where $X$ is the deleted point. Require dimension $r-1$. Section 2 applies because $2r-1>2(r-1)$ and $r-1\ge4$. It produces $C$, the remaining points, and $L'=\mathcal O_C(H+(r-4)P)$ on a genuine input, with equality of bundle classes understood.

By row operations write the original matrix with the shortened rows extended by zero and one extra row nonzero at the deleted position. Use the ordered comparison from Section 2 to transform the shortened rows to the constructed evaluation basis. Apply the same column scalings to the extra row. Write $w$ for its values on the remaining positions. The comparison scalings are unique up to a common scalar by rigidity. Hence on a genuine input $w$ represents, in these same fiber coordinates, a meromorphic section of $L'$ with a single simple pole at $X$. Indeed the inclusion $L'\subset L'(X)$ identifies the two bundles away from $X$, and the extra row is outside $H^0(L')$.

Compute the space of linear forms $h$ on the plane for which

$$
\big(h(Q)w_Q\big)_{Q\ne X}
\quad\text{belongs to the evaluation of}\quad
H^0(C,L'\otimes\mathcal O_C(H))
$$

on the known positions. Use Section 3 with the same local frames. This is a linear test with three unknown coefficients. On a genuine input the space consists exactly of the lines through $X$. Such lines cancel the pole. Conversely, if the test succeeds, subtract a matching regular section from $hw$. The difference is a section of $L'(H+X)$ of degree $r+3$ vanishing at $2r-1>r+3$ points. It vanishes identically, so $h$ cancels the pole.

Require dimension two, intersect the two independent lines, and require the resulting point $X$ to lie on $C$ and be distinct from all known points. Build and check the original ordered evaluation matrix of $\mathcal O_C(H+(r-4)P+X)$ by Sections 1 and 3. This last test also suffices for soundness on an arbitrary input. The procedure makes no assumption on whether the original length-$2r$ divisor is a quadric section.

## 5. Listing permutations without a supplied curve

After duality if necessary, choose a source shortening position only at rate $1/2$, and then a source anchor $P$ in the strict instance. Enumerate images of these at most two positions, applying the corresponding operations on the target. An actual monomial equivalence induces the prescribed equivalence on the shortened codes. The three-dimensional spaces in Section 2 correspond under this equivalence. Indeed the quadrics and their formal branch at the anchor are carried to one another by the projective map, and an invertible change of local parameter preserves order of vanishing. Thus the two projected lists away from the anchor are related by a projective plane transformation with the same permutation.

There are at least eight remaining points on the smooth cubic. Choose a projective frame of four of them. Three noncollinear points exist since a line meets the cubic in at most three points. The three sides of their triangle cover at most six distinct points of the cubic, so a fourth point avoids them. Enumerate the ordered images of this frame. Each target frame determines one projectivity, found by rescaling the first three basis vectors using the fourth. Read off and check the permutation on the remaining distinct points, then restore the anchor and any deleted position. This gives at most $n^6$ candidates. Deduplicate, check the destination lists, and test the original matrices for each candidate by scalar rigidity. Each nonempty family has the form

$$
(T,m)=(sT_0,s m^0),\qquad s\in k^\times.
$$

There are no repetitions between families because their permutations differ.

## 6. Coupled counts

The tuple $(\det T,m)$ varies in each family as $(s^r\det T_0,s m^0)$. For signed integer monomial constraints this yields equations $s^{u_j}=v_j$. Set $N=|k|-1$ and $g=\gcd(N,u_1,\ldots)$. Use Bézout coefficients $g=c_0N+\sum_j c_j u_j$ to put $v=\prod_j v_j^{c_j}$. The family contributes exactly $g$ if

$$
v^{N/g}=1,\qquad v^{u_j/g}=v_j\quad\text{for every }j,
$$

and zero otherwise. Indeed every solution has $s^g=v$, and the tests are sufficient by cyclicity. This gives unconditional polynomial bit-time counting, including arbitrary prescribed determinants and multipliers. If $g$ is polynomially bounded, a root of the split squarefree polynomial $X^g-v$ can be found deterministically by splitting with the binary traces of $\alpha X$ for a binary basis of $\alpha$. Those traces separate distinct field elements by nondegeneracy of trace. If all $u_j$ vanish any scalar works after the tests.

For membership in a coset of an arbitrary generator-defined subgroup of $(k^\times)^{n+1}$, counting and witnesses take deterministic polynomial bit time relative to binary-field order and logarithm queries. Use [Shoup's candidate list](https://www.shoup.net/papers/primroots.pdf#page=3) with order tests to obtain a primitive element. Take logs and solve the resulting linear congruences modulo $N$ in the scalar log and subgroup coefficients by [integer Smith form](https://doi.org/10.1137/0208040). Appending $N$ times the identity accounts for the moduli. Project the homogeneous solution generators onto the scalar coordinate. If consistent, the scalar logs form a coset of this projected subgroup, whose size is $N$ divided by the gcd of $N$ with the projected generators. A particular solution supplies a witness. Projection avoids overcounting redundant subgroup expressions. The oracle is confined to this last constraint model.

## 7. Allowing field automorphisms

For a common automorphism applied to the source entries, run the comparison for the $m$ matrices obtained by applying $x\mapsto x^{2^j}$ entrywise for $0\le j<m$. Conjugation preserves the recognition property by applying the same automorphism to the cubic, points and sections. There are at most $m n^6$ candidate pairs of automorphism and permutation. Count the solutions for each and sum if the automorphism is included in the witness. For the number of distinct permissible permutations alone, discard unsuccessful candidates and deduplicate the permutations across all lists. The same distinction applies when the input matrix descends to a proper subfield.
