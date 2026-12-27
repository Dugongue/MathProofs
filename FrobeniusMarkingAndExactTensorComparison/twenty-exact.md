# Exact transporter spans and moments in mixed comparison

Work over $k=\mathbb F_3$ with the setup of [mixed comparison](twenty-mixed.md). Pull the target back by the reference $r$ and write
$$
G=P\rtimes(T\times F),\qquad P=1+J,\qquad T=\prod_j E_j^\times ,
$$
where $F$ acts on the matrix factors. Let $H\le G$ be the stabilizer of the source data, and let $X$ be the set of comparisons to the pulled-back target. Include any prescribed determinant products among the data as described below. A nonempty $X$ is a right torsor for $H$. Write $\pi:G\to F$ for projection.

**Theorem.** Suppose given generators of $\pi(H)$ and one element $f_0\in\pi(X)$, as matrices on the original spaces. For any fixed $d$ one can compute deterministically in polynomial time the exact affine span of all simultaneous monomial evaluations through degree $d$ on $rX$, in forward and inverse entries and any polynomial list of determinant products. This includes every constant polynomial statistic of this degree, with its value. There is no restriction on the size of the fiber. No lift of a supplied projection is needed.

The small matrix group bound in mixed comparison is used only to obtain the projected information and detect emptiness. The theorem applies to arbitrary matrix factors once this information is available. With the mixed bound the entire procedure is unconditional, including the empty case.

## Fixed projections and signs

For a prescribed sign product $\chi$ and value $\epsilon$, append a line with source datum one and pulled-back target datum $\epsilon/\chi(r)$, acted on by $\chi$. On source self-comparisons the same constraint requires value one. Thus when imposing signs the supplied projections must be for these constrained data. Products whose values are merely being observed can be included as representations without imposing any equations.

For each specified feasible projection $f$, the [radical normalization](twenty-radical.md) applied after $f$ gives the entire fiber as
$$
u_y^{-1} Q\, C_f\, f u_x,\qquad
Q\le P,\quad C_f=t_0 A\subseteq T .
$$
Here $u_x,u_y\in P$ are known, $Q$ is the pure $P$-stabilizer of the normalized target with given generators, and $C_f$ is given by multiplicative field equations. The notation uses an existential $t_0$ only. The formula follows because all allowed diagonal maps already transport the normalized source to the normalized target. The source normalization after applying $f$ is conjugated by $f$ to obtain $u_x$ in the displayed order. The two choices in $Q$ and $C_f$ are independent.

A determinant product on $P$ is trivial. On $F$ it is known at specified matrices, and on $T$ it is a product of field norms with known multiplicities. Long norm products need no embeddings of the variable fields into $k$. In the [coprime block calculation](twenty-arithmetic.md) the norm on a degree-$e$ factor is the exponent $(3^e-1)/2$. On every block other than the block for two it is trivial. On the latter use that exponent times the variable parametrization exponent $M/m_i$, with multiplicities. The value lies in $\{1,-1\}$ and all Frobenius offsets give the same result. This also handles ratios involving norms and other weights in a local output field.

## Spanning a field coset without a witness

Let $V$ be the direct sum of a trivial line, the original representations and their duals, and the determinant lines to be observed. Write $\rho$ for the representation on $V^{\otimes d}$ for $d\ge1$. After diagonalizing $T$ over the algebraic closure, each diagonal entry of $\rho(t)$ is a weight $\lambda_i(t)$, a product of at most $d$ embedded field variables or their inverses, with possible norm products. The dual action is inverse transpose. We include the trivial weight.

Diagonalizing one field copy is just expanding by all its Frobenius embeddings. A change of basis and its inverse for any one tensor block use the compositum of the fields in its slots. Between two such blocks at most $2d$ field degrees enter, apart from norm terms. Use compatible standard fields throughout, as in the field calculation. These local degrees are polynomial for fixed $d$.

On the coset $C_f$ group indices $i,j$ together if $\lambda_i/\lambda_j$ is constant. This test and the value $c_{ij}$ when constant are given by the field calculation in the common local field. The diagonal span over the closure is cut out exactly by
$$
z_i=c_{ij}z_j\quad(i,j\text{ in the same class}).
$$
Indeed on translating by $t_0$, one representative per class is a nonzero constant times a distinct character of $A$. These characters are linearly independent. Multiplying a relation by an inverse character and summing over $A$ isolates its coefficient since $3\nmid |A|$ and a nontrivial character sums to zero.

To descend, take an unknown matrix with ground-field entries in the original bases. Impose the diagonal condition and the displayed relations in eigenbases. Expand each separate linear equation over a ground-field basis of its own local field. Off-diagonal conditions also use at most two tensor blocks. Every actual matrix satisfies all resulting equations. Conversely after scalar extension the expanded equations imply the original equations, by recombining their coefficients. Their solution space therefore lies in the closure span just proved. It also contains the extension of the ground-field span of the actual matrices, which is precisely that closure span. Equality of dimensions proves descent. In particular a pairwise test in different local fields introduces no spurious global degrees of freedom.

## From fibers to exact moments

For $Q$ start with the identity and close its linear span under multiplication by the matrices of the generators. This gives the exact span of $\rho(Q)$ because the group is finite. Multiplying basis elements of this space and the field-coset span in the specified order, with the fixed outside matrices included, gives the exact span of the fiber by bilinearity and independence of the choices.

For source self-comparisons take these spans above identity and above each projected generator, and close their sum under multiplication. The corresponding fibers generate $H$ since they include the whole projection kernel and map onto generators. The result is exactly the span of $\rho(H)$. Multiplying on the left by the span of the cross-fiber at $f_0$ gives the span on $X$, since any one genuine comparison times $H$ exhausts $X$. Undo the reference on the left, including its inverse transpose and its determinant corrections.

Entries of this tensor power include every simultaneous monomial of degree at most $d$ by padding with trivial coordinates. Project to the desired entries and slice the constant coordinate at one to get their affine hull. Indeed that slice requires precisely that linear combination coefficients sum to one. Degree zero is immediate. Arbitrary linear systems on the resulting span give all polynomial identities up to this degree. A proposed scalar statistic is constant exactly when its linear functional kills the direction space of the hull. This recovers its value even if no individual comparison has been identified. For observed signs the hull is over $k$, so separate prescribed sign fibers must still be imposed when conditioning on them.

## Partial diagrams

One can omit arrows or pins and solve only a subsystem having the projected data above. Every comparison of the full diagram inside the same reference coset belongs to that larger fiber. Its exact moment identities are consequently valid extra equations for the full comparison. They can be added to a bounded-degree linear relaxation or used to force common images and sign values. For several subsystems one can intersect their affine moment spaces as an outer approximation. Equality with the moments of the intersection is not asserted. A nonconstant statistic on a relaxed fiber may still be constant after all constraints are restored.

## Independent extension to circuits of unbounded degree

Under the same projected hypotheses, consider an arithmetic circuit over $k$ on the forward and inverse entries and observed determinant products. The variables refer to the original matrices, so absorb the known reference into fixed input linear combinations. The following result needs no bound on the formal degree.

**Circuit theorem.** At each binary gate of [gate compression](twenty-algebra.md) one can compute the minimal representation rank on the category spanned by the genuine maps. Constancy of the output on the comparison fiber and its value when constant can be determined in time polynomial in the input, circuit size and maximum compressed rank attained. A specified rank cap can be tested up to the first failure. There is no logarithmic final rank requirement for this constancy test.

### The required information

Use all four corners of the comparison category on the two objects, retaining the prescribed signs as data. The projected stabilizer of the target is $f_0\pi(H)f_0^{-1}$ and the reverse comparison can use $f_0^{-1}$. Fix once and for all the self-fibers above identity and projected generators on each object, and one cross-fiber in each direction.

For each such family retain the matrices of its translation generators in actual target coordinates, namely $u_y^{-1}q u_y$ for generators $q$ of $Q$. Also retain the matrix-valued function on $C_f$ induced by the maps
$$
b(t)=u_y^{-1}t f u_x .
$$
These maps and translation generators are genuine. They respect every forced subquotient constructed by compression. The separate normalizing factors need not do so. The original fiber consists of independent products of the translation group with the family $b(t)$. Computing the span of the latter, then closing spans under multiplication and composing fibers as above, gives the entire linear category. This works simultaneously on any list of current representations by using their direct sum.

For clarity, a gate realized on a vertex $V$ has coefficient $\ell V(g)v$ for a source vector $v$ and target covector $\ell$. For each intermediate object $Z$ in the two-object category take the span of $V(x)v$ for genuine $x$ from the source to $Z$. Quotient that span by its intersection with the kernels of all $\ell V(y)$ for genuine $y$ from $Z$ to the target. Both operations use only the matrix spans. Composition makes the subquotients invariant under all genuine maps, and evaluation at identities gives the descended coefficient. The dimension is the rank of the pairing $(y,x)\mapsto \ell V(yx)v$ on the two spans. Every realization on genuine maps factors this same pairing, viewed first on the free spaces on those maps, through its intermediate space. Passing to the matrix spans preserves its rank by surjectivity. Thus the realization is minimal. Addition uses direct sums and multiplication uses tensor products before compression. A zero coefficient can be represented on the zero space.

### Keeping the weight list short

For a current vertex of dimension $n$ the induced matrix function of $b(t)$ has an expansion
$$
\sum_i \phi_i(t) M_i
$$
of at most $n$ nonzero terms with distinct weights modulo constant ratios on $C_f$. Indeed $b(t_0)^{-1}b(t_0 a)$ for $a\in A$ is the conjugate of $a$ by a fixed matrix and belongs to the source stabilizer. Its action on the vertex is a representation of the abelian group $A$ of order prime to three, hence simultaneously diagonalizable over the closure. Each term corresponds to one character. Distinct characters are independent, as proved above. Starting on the original spaces, weights are monomials in embedded field variables times constants. Direct sums, tensor products and fixed linear restriction and quotient maps preserve such expansions. The character argument bounds the number of surviving terms after collecting proportional functions.

Normalize the first nonzero entry of $M_i$ in a fixed order to one by absorbing its former value into $\phi_i$. This makes the expansion unique as a list of functions and matrices up to reordering. Cubing all entries and functions permutes the normalized terms because the original matrix values are ternary. Along an orbit of length $a\le n$ the entries of $M_i$ and all values of $\phi_i$ therefore belong to the standard field $K_a$ of degree $a$. The bound applies to the values on $C_f$ even when the formal monomial has very long support.

Each $\phi_i$ is stored as a monomial in the original field variables times a product of nonzero constants from standard fields. All embeddings are encoded as Frobenius powers. Reduce exponents modulo the individual multiplicative orders, and combine constants of each degree into one. Keep also the bound $a$ specifying a field for its values. Extend the compatible prime-power degree towers as needed while retaining all earlier inclusions.

### Arithmetic without a large common field

Ratio tests on such formal monomials use the same coprime blocks as in the field calculation. Include the orders of all constant fields as well. Within each block move every projected constant to the common block field and test the exponent row on the homogeneous kernel. If constant, compute the value there from the right sides and the projected constants. This procedure uses only multiplication, inversion and known powers inside the block group. When the ratio is known to take values in $K_b$, include that field order and move the block answer back through its intersection with $K_b$. No assumption that every input embeds in $K_b$ is needed. Equality to one can also be tested separately in the block fields.

Direct sums concatenate terms with the appropriate zero padding. Tensor products take pairwise products. Passing to a forced subquotient uses fixed linear sections and projections over $k$. Before merging, every new term has coefficients and function values in a standard field of polynomial degree, at most a product of two previous degrees for a binary product. The initial functions have this property by field-copy diagonalization and the fixed outside matrices.

In a proportionality class choose one function $\psi$ with values in $K_b$. Divide each term's function by $\psi$ and multiply its matrix by the constant ratio, computed in the compositum of its field and $K_b$. The sum of these matrices belongs to $K_b$. Indeed the original matrix function is ternary, and raising to $3^b$ fixes $\psi$ pointwise. This power permutes the distinct character classes, fixing the class of $\psi$. Independence forces its coefficient to be fixed as well.

To add these matrices without a large common field, use compatible $k$-linear retractions onto $K_b$. In each prime-power degree tower choose a linear retraction at each step splitting the inclusion. In a hypothetical compositum containing all fields, tensor their successive retractions down to the prime-power levels of $b$, using degree one for primes absent from $b$. This is a retraction since different prime-power degree fields are linearly disjoint in the tensor product construction. On each individual term this map is computed solely in its own compositum with $K_b$, since the extra tower steps fix the smaller fields. The global map fixes $K_b$, so summing the locally retracted terms gives the exact coefficient.

Drop zero sums and normalize the first nonzero entry as above. The least positive $a$ fixing the normalized function and matrix by $3^a$ exists with $a\le n$ by the orbit argument. Test it by the ratio rule and matrix equality. Descend the matrix entries through the field intersection to $K_a$. Keep the normalized function formally with this new value-field bound. Constants accumulated at normalization are in fields of polynomial degree. Combining them by degree keeps the representation polynomial even over circuits with repeated squaring.

### Exact extraction

The ground-field span of a family $b(t)$ is obtained by testing a ground-field linear functional against each coefficient matrix $M_i$ separately, expanding these equations over its local field. Independence proves that this is exactly the annihilator of the desired span. For a direct sum of representations merge terms across the summands before this test, retaining all correlations. Translation generators are propagated by ordinary matrix operations. Thus all required spans for the two-sided minimal realization at a gate are available. Raw direct sums and tensor products before compression have dimension at most twice the larger input dimension or its square. The compressed subquotient is propagated to all fixed families by the same rules. This proves the cost claim. At the last gate evaluate constancy on the exact cross-span with its constant coordinate retained.

The circuit result tests constancy on the given fiber. It gives no general polynomial bound on the intermediate ranks and does not find the projected information for unrestricted matrix groups.
