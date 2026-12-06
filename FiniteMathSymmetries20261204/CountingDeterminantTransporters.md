# Counting and constructing determinant-constrained diagram isomorphisms

Let $A,B$ be explicitly given finite-dimensional quiver representations over a presented finite field $F=\mathbb F_q$, with any fixed relations on arrows. Prescribe nonzero determinants in $F$ at any list of vertices. A diagram isomorphism is required to intertwine every arrow. Equivalently, in a tensor-slice comparison the slice change is specified and the endpoint maps are to be found.

**Theorem.** There is a deterministic polynomial-bit algorithm producing the exact number of constrained isomorphisms over $\mathbb F_{q^e}$ in a compressed product representation, even when $e$ is supplied in binary. A power $q^e$ in the representation is retained as a formal power, so the algorithm does not construct the extension or expand the answer. For a fixed number of determinant constraints and a presented field in which they are attainable, there is a Las Vegas polynomial-bit algorithm constructing an isomorphism with those determinants.

The geometric components of a nonempty determinant fiber are also determined by the same integer matrix as the counting algorithm. Its torsion invariants are the Smith factors of the determinant map, with the characteristic-primary parts removed. This is the multiplicative analogue of the cyclic torsion in a rotation quotient determined by an integer relation.

## Reduction to one automorphism algebra

Regard the vertex projections and the arrow matrices on the direct sum of the vertex spaces as simultaneous operators. Their intertwiners are precisely the diagram maps. The deterministic module-isomorphism algorithm constructs an unconstrained isomorphism $h:A\to B$ or proves that none exists. Nonisomorphism over the base field persists under extension by Noether–Deuring. If $h$ exists, divide the prescribed determinants by its determinants on the specified vertices to obtain a vector $\eta$. Put $E=\operatorname{End}(A)$, $J=\operatorname{Jac}(E)$, and

$$
E/J=\prod_i M_{t_i}(\mathbb F_{q^{d_i}}).
$$

Writing $V_v$ for the space at vertex $v$, let $C_{vi}$ be the multiplicity of the simple $E$-module from factor $i$ in $V_v$. On a composition series, a unit's determinant contribution from this factor is its matrix determinant followed by the field norm, raised to $C_{vi}$. A radical unit acts trivially on every factor. After base extension, a center field splits into finite fields, and the multiplicities for the split factors are copies of the same column. Each matrix determinant and each finite-field norm is surjective. Therefore over any finite $K/F$ the simultaneous determinant image of $\operatorname{Aut}(A_K)$ equals the monomial image of the integer matrix $C$ on copies of $K^\times$. Units lift across the nilpotent radical, so every such determinant vector is realized. [Chistov–Ivanyos–Karpinski](https://theory.cs.uni-bonn.de/marek/publications/85169-cs.pdf) · [Module isomorphism descent](https://arxiv.org/abs/0902.4528)

## Computing the finite-field data without factoring

Compute $E$ by linear equations and $J$ by the deterministic radical algorithm for finite fields. Compute its semisimple quotient $R=E/J$ and the center $Z$ by linear algebra. The center is finite étale. Let $z=\dim Z$. The zero representation has a trivial unit group, so assume $z>0$. [Cohen–Ivanyos–Wales](https://doi.org/10.1016/S0022-4049(97)00010-8)

Use the base field if it has at least $z^2+1$ elements. Otherwise construct the smallest extension $L$ of that size, using exhaustive testing of monic irreducibles of the required degree. There are at most $q(z^2+1)$ candidates, polynomially many in $z$ in this case. Over that field choose a separating element $\theta$ of $Z_L$ as follows. Add a scalar multiple of each basis element in succession. At a step, each pair of geometric points separated by either the current element or the new basis element has at most one bad scalar. Try $z^2+1$ scalars and choose an element with largest minimal-polynomial degree, computed by linear algebra. It separates every pair distinguishable at that step, as the degree is the number of distinct geometric values in an étale algebra. At the end the minimal polynomial $f$ is squarefree of degree $z$.

Compute the characteristic polynomial of multiplication by $\theta$ on $R_L$ and those of a lift to $E_L$ on the selected vertex spaces. At any root of $f$ corresponding to a geometric simple block of matrix size $t$, the first multiplicity is $t^2$ and each vertex multiplicity is $t C_{vi}$. These assertions follow by splitting into geometric simple factors and taking composition series of the vertex spaces. For any one of these characteristic polynomials, repeated gcd with $f$ and division of the result out of the characteristic polynomial detects each level of root multiplicity. Quotients of successive gcds isolate the exact levels. Intersect these partitions of the roots by gcd, with at most $z$ nonempty classes throughout. Taking the square root of the first multiplicity and dividing the other multiplicities by it gives all columns of $C$ up to repetitions. Repetitions leave its monomial image unchanged.

We also need the numbers $a_{t,d}$ of factors $M_t(\mathbb F_{q^d})$ over the original base. The same partition gives a polynomial projector in $\theta$ onto all geometric blocks of size $t$, by the Chinese remainder theorem for the factors of $f$ cut out by this size. This central idempotent descends to $F$ since the set of those blocks is invariant under Frobenius. Its coordinates in the original basis of $Z$ can be read directly in the auxiliary extension representation. Let $Z_t$ be the resulting summand of $Z$ and write $z_t=\dim_F Z_t$.

For $1\le j\le z_t$, compute by linear algebra the dimension of the elements of $Z_t$ fixed by $x\mapsto x^{q^j}$. This map is $F$-linear. The dimension is

$$
F_j=\sum_d a_{t,d}\gcd(d,j)
   =\sum_{h\mid j}\varphi(h)\sum_{h\mid d}a_{t,d}.
$$

The second equality uses $\sum_{h\mid k}\varphi(h)=k$. Solve the triangular divisor equations in increasing $j$ to obtain the sums $\sum_{j\mid d}a_{t,d}$. Descending subtraction along multiples then recovers each $a_{t,d}$. This computes the degree distribution with no factorization of $f$ or of the center.

## Exact counts for a binary extension degree

Let $D_1,\ldots,D_\ell$ be the nonzero positive Smith factors of $C$, and let $U$ be its left unimodular multiplier. Apply $U$ to $\eta$ by taking the indicated products of powers, obtaining $\xi$. Put $Q=q^e$. The zero Smith rows require $\xi_i=1$, and a positive row requires

$$
\xi_i^{(Q-1)/\gcd(Q-1,D_i)}=1.
$$

This is the power criterion in the cyclic group $K^\times$. To evaluate the exponent modulo $q-1$, compute $q^e-1$ modulo $(q-1)D_i$, take the gcd with $D_i$, and divide by it. The quotient residue modulo $q-1$ is unchanged. All tests thus take polynomially many bit operations even at binary-encoded $e$.

If the tests pass, every determinant fiber has size

$$
\frac{
 Q^{\dim_F J}
 \displaystyle\prod_{t,d}\prod_{i=0}^{t-1}
 \bigl(Q^{(d/g)t}-Q^{(d/g)i}\bigr)^{a_{t,d}g}
}{
 \displaystyle\prod_{i=1}^{\ell}
 \frac{Q-1}{\gcd(Q-1,D_i)}
},
\qquad g=\gcd(d,e)\text{ in each factor}.
$$

The numerator counts units of $E_K$. The center field of degree $d$ splits into $g$ factors of degree $d/g$ over $K$. Invertible lifts across $J_K$ give $Q^{\dim_F J}$ choices. The denominator is the size of the determinant image by Smith normal form, and the transporter is a torsor under the automorphism group. This proves the formula and shows that its compressed size is polynomial. In particular the weighted sum over all unconstrained isomorphisms for multiplicative characters $(\chi_v)_v$ is zero unless $\prod_v\chi_v^{C_{vi}}$ is trivial for every column $i$. When this condition holds the sum is the total isomorphism count times $\prod_v\chi_v(\det h_v)$. This follows by orthogonality on the determinant image, with constant fiber sizes as proved above.

## Geometric components

Over the algebraic closure, the map from $\operatorname{Aut}(A)$ onto the determinant torus of its semisimple factors has connected kernel. The kernel is an extension of a product of special linear groups by $1+J$, which is connected by its affine-space parametrization. More explicitly, the determinant torus has a section through one diagonal coordinate in each geometric matrix factor, and each fiber of the quotient by the radical is an affine-space torsor.

Thus the components of a nonempty determinant fiber are exactly the components of the corresponding monomial fiber on the torus. Smith form identifies the latter with a translate of a torus times the groups of $D_i$-th roots of unity. In characteristic $p$, on geometric points the root groups have orders the prime-to-$p$ parts of $D_i$. The component group for the identity fiber is dual to the prime-to-$p$ torsion of $\mathbb Z^{s}/C^{\mathsf T}\mathbb Z^r$ with the geometric column list of size $s$. Frobenius permutes only equal geometric columns, so its permutation action on this torsion lattice is trivial: a representative of any torsion class lies in the rational span of the row vectors of $C$, hence has equal coordinates on the identical columns. The Frobenius action on the component group is therefore the usual $q$-power action on roots of unity.

## Constructing a witness

Now work in a presented field $K$ where the tests pass. If the number of prescribed vertices is fixed, every Smith factor is numerically polynomially bounded in the dimensions, by the bound on fixed-size minors of $C$. Use randomized finite-field factorization of $X^{D_i}-\xi_i$ to find roots, then undo the Smith operations to solve for one scalar in $K^\times$ for every center factor. Extra repeated columns may be dropped or restored with scalar one. A decomposition of the center over $K$ can be obtained by factoring the separating polynomial over the auxiliary field. If that field is larger than $K$, group its primitive central idempotents under Frobenius acting on the auxiliary coefficients alone and sum over the orbits. The sums are the original primitive central idempotents, by the tensor product of finite fields. The corresponding geometric multiplicities computed by the characteristic polynomials identify the exponent column of each base factor.

For a center extension of degree $d$, a scalar of prescribed norm $u\in K^\times$ can be found in expected polynomial time. Sample a uniform nonzero element $z$ of the center field. The ratio $u/\mathrm N(z)$ is uniform in $K^\times$. It is a $d$-th power with probability $1/\gcd(d,|K^\times|)\ge1/d$. Find such a root $x$ by factoring a degree-$d$ polynomial over $K$, and use $zx$, whose norm is $u$.

For a factor $M_t(k)$ over its center field $k$, it remains to turn a prescribed $k$-determinant into a unit of the abstract algebra. A rank-one idempotent $e$ gives the unit $1+(\lambda-1)e$ of determinant $\lambda$. For $t=1$ take $e=1$. Otherwise sample a uniform element $T$ of the matrix factor. From the characteristic polynomial of left multiplication by $T$ on the algebra, detect a center-field eigenvalue of multiplicity exactly $t$. Such an eigenvalue is simple on the natural module, because the left regular action consists of $t$ copies of the natural representation. The primary projector at that eigenvalue is computed by Bézout in the characteristic polynomial and evaluated at $T$. It is a rank-one idempotent.

This sampling has constant success probability. If $|k|=Q_0$, for a fixed $\lambda\in k$ the number of matrices having $\lambda$ as a simple eigenvalue equals

$$
\frac{Q_0^t-1}{Q_0-1}\,Q_0^{t-1}\,|\mathrm{GL}_{t-1}(k)|.
$$

Choose the eigenline, its invariant complement, and an endomorphism of the complement whose difference from $\lambda I$ is invertible. The two spaces are then uniquely determined. After division by $Q_0^{t^2}$ this is between $1/(4Q_0)$ and $2/Q_0$. For two different eigenvalues the joint probability is at most $4/Q_0^2$, by choosing their two eigenlines, a complement to their span, and an arbitrary endomorphism on that complement. The number of simple eigenvalues in $k$ therefore has expectation at least $1/4$ and second moment at most $6$. Cauchy–Schwarz gives success probability at least $1/96$.

Combine the units, lift by linear algebra to a unit of $E_K$, and compose with $h$. All random proposals can be checked exactly, and the bounded probabilities give expected polynomial bit cost. The exponential field degree in a binary input is relevant only to the compressed count. Construction uses a presentation of the actual target field.
