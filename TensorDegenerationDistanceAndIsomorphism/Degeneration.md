# Rational tensor degeneration is undecidable, even to a fixed pencil

The question is whether a tensor can be obtained as the leading term of a curve **defined over the ground field**. This condition is stronger than membership in a geometric orbit closure.

## 1. Statement

Write $T\rightsquigarrow S$ if there are matrices $A(t),B(t),C(t)$ with rational polynomial entries and an integer $a\ge0$ such that

$$
 (A(t),B(t),C(t))T=t^a S+O(t^{a+1}).
$$

Equivalently use rational functions and require the transformed tensor to be regular at zero with value $S$. Denominators can be cleared with the nonzero leading scalar absorbed into one map. Formal Laurent series over $\mathbb Q$ give the same relation by truncation since the action is polynomial and only finitely many coefficients affect orders through zero. We may require square maps to be invertible over $\mathbb Q(t)$ whenever the formats agree. This does not impose invertibility at the special point, or a polynomial inverse over $\mathbb Q[t]$.

**Theorem.** There exist fixed $N,d,b$, with $0<b<N,\ d\ge2$, for which it is $\Sigma^0_1$-complete to decide if an integral $N\times N\times d$ tensor degenerates over $\mathbb Q$ to the fixed two-slice pencil

$$
 S(z,w)=\operatorname{diag}(z I_{N-b},w I_b).
$$

The result also holds for degeneration by three generically invertible square maps to this pencil padded by zero slices. One can take the input along a single fixed affine line of integral tensors. The source may be required to be concise.

The main algebraic reduction, independent of undecidability results, maps a system of homogeneous quadratics to a tensor and such a pencil in polynomial size. A **nonzero rational common zero** is equivalent to the displayed degeneration. The arithmetic conclusion uses [Poonen, Proposition 7.2](https://math.mit.edu/~poonen/papers/chatelet.pdf#page=8) and the [Bhargava–Burungale preprint on $\mathbb Z$ in $\mathbb Q$](https://arxiv.org/abs/2611.16130v2), as detailed below.

## 2. A determinant obstruction to rational curves

Regard an $N\times N\times d$ tensor as a linear matrix $M(x)$ in $d$ parameters. Put $\Delta(x)=\det M(x)$. Suppose $\Delta$ has no nonzero rational zero. A degeneration to a regular pencil with determinant $z^{N-b}w^b,\ 0<b<N$, is impossible.

Indeed a transformed pencil has the form

$$
 U(t) M(v(t)z+u(t)w) V(t)
$$

with entries in $\mathbb Q((t))$. A regular limit requires nonzero determinants of both outer matrices and at least one parameter column nonzero. Extract the common lowest power of $t$ of the two columns, absorbing it into an outer matrix. The integral series columns now have residues $\bar v,\bar u$ which are not both zero. Thus $\Delta(\bar v z+\bar u w)$ is not the zero polynomial, by testing the two coordinate points. The determinant of the transformed pencil is the product of this parameter determinant before reduction and a Laurent scalar. The parameter determinant has order zero, and the prescribed limit has nonzero determinant polynomial. Hence the scalar has order zero too. The limit determinant is a nonzero scalar multiple of $\Delta(\bar v z+\bar u w)$. It vanishes at **both** coordinate points, forcing both residues to be zero. This contradiction is unaffected by arbitrarily large poles or by linearly dependent residue columns.

## 3. Making the required determinant with linear entries

Let $q_1,\ldots,q_s$ be homogeneous quadratic forms over $\mathbb Q$ in $x_1,\ldots,x_{d-1}$. Add a coordinate $h$, denote the full tuple by $X=(x,h)$, and put

$$
 F(X)=\sum_i q_i(x)^2 + h^2\left(\sum_j x_j^2+h^2\right).
$$

Its nonzero rational zeros are exactly $(x,0)$ with $x\ne0$ solving the system. Along $X=z(x,0)+w(0,1)$ at a solution, $F=w^2(z^2\sum x_j^2+w^2)$, of exact order two at $w=0,z=1$.

Let $L(X)$ be multiplication by the element with coordinates $X$ in the power basis of $\mathbb Q[\alpha]$ with $\alpha^d=2$. Eisenstein gives a field, so $L(X)$ is invertible at every nonzero rational tuple. Its entries are integral linear forms.

Write $F=\sum_{\nu=1}^r a_\nu b_\nu c_\nu d_\nu$ as a sum of products of four rational linear forms, absorbing coefficients in one factor. Allow zero terms and pad to $r\ge 3$. For each term use the block

$$
 D_\nu=\begin{pmatrix}
 L&-b_\nu I&0\\
 0&L&-c_\nu I\\
 0&0&L
 \end{pmatrix}.
$$

Let $D$ be their block sum. Let $R$ be the block row with pieces $(a_\nu I,0,0)$, and $C$ the block column with pieces $(0,0,-d_\nu I)^t$, where all identities have size $d$. Define

$$
 M(X)=\begin{pmatrix}D&C\\R&0\end{pmatrix},
 \qquad N=(3r+1)d.
$$

The top-right block of $D_\nu^{-1}$ is $b_\nu c_\nu L^{-3}$. Consequently the Schur complement is $F L^{-3}$, and

$$
 \boxed{\det M(X)=(\det L(X))^{3r-3}F(X)^d.}
$$

This is a polynomial identity, obtained where $L$ is invertible. In particular the auxiliary determinant introduces no nonzero rational zero. The pencil space is concise in the parameter mode because it contains $L(X)$ as a subblock, and in both large modes because $X=(0,1)$ gives an invertible matrix. By §2 a degeneration to the indicated target implies a rational solution.

## 4. Producing the curve over $\mathbb Q$

Take a rational solution $x\ne0$, put $v=(x,0)$ and $u=(0,1)$. Select the two slices $M(v),M(u)$. Normalize by left multiplication by $M(u)^{-1}$, obtaining $zH+wI$. By §3 the order of $\det(H+wI)$ at zero is precisely $b=2d$, since $\det L(v)\ne0$.

Over $\mathbb Q$, Fitting decomposition gives $H=H_1\oplus H_0$ in a suitable basis, with $H_1$ invertible and $H_0$ nilpotent of size $b$. Indeed use the image and kernel of $H^N$, and read the dimension of the latter from the determinant order. Put $H_0$ in nilpotent Jordan form with ones above the diagonal.

Replace $w$ by $tw$. On the invertible summand left multiply by $H_1^{-1}$, obtaining $zI+twH_1^{-1}$. On each nilpotent block of size $j$, conjugate by $\operatorname{diag}(t^{2(j-1)},t^{2(j-2)},\ldots,1)$, so its superdiagonal acquires $t^2$. Left multiply this block by $t^{-1}$. It becomes $tzH_0^{\rm block}+wI$. All these operations together are one pair of invertible Laurent matrices acting on the two large modes. Their limit gives exactly $S(z,w)$. This proves sufficiency with no field extension and no iterated-limit argument.

For a square third map, extend $v,u$ to a rational basis of the parameter space. Send the remaining parameter directions to their basis vectors multiplied by a sufficiently high common power of $t$ to overcome all outer poles. This gives an invertible substitution over $\mathbb Q(t)$ and zero extra slices in the limit. Conversely any such square degeneration restricts to the first two output coordinates, so §2 still applies. Thus on these instances the result is the same with arbitrary maps, with either or both large maps generically invertible, or with all three generically invertible after padding.

## 5. Fixed dimensions and a single varying parameter

Here are the details behind the arithmetic input. By the universal Diophantine equation over the integers and the cited Diophantine definition of $\mathbb Z$ in $\mathbb Q$, there is a fixed rational polynomial system with an integer parameter $n$ for which rational feasibility is $\Sigma^0_1$-complete. Treat the parameter as a variable with a separate equation setting it equal to $n$. Homogenize the entire system in a new coordinate $x_0$, giving a projective zero locus in a fixed space. We must exclude points at infinity.

One option is [Poonen, Lemma 8.1](https://math.mit.edu/~poonen/papers/chatelet.pdf#page=9), which gives a fixed projective variety mapping to this projective space with image on rational points exactly the affine chart. Use the graph of this morphism, a closed subvariety of a product of two fixed projective spaces, and impose the homogenized equations on the second factor. Equivalently one can use a copy of Poonen's Proposition 7.2 for each affine variable as in §7 of [the distance note](Distance.md). The equations are multihomogeneous, fixed in number and degree, with coefficients affine in $n$.

To see directly that homogeneous quadratics suffice, map each projective factor by a common sufficiently high degree Veronese and the product by Segre. In detail choose a multidegree $D$ positive in every factor and at least the multidegree of every equation in every factor. Multiply each equation by all monomials completing its multidegree to $D$. This preserves the projective zero condition since some completing monomial is nonzero. In the coordinates $Y$ for all monomials of multidegree $D$, the resulting equations are linear. Enforce them by multiplying each by every $Y_j$, and impose all quadrics $Y_iY_j=Y_kY_l$ with equal combined exponent vectors.

For clarity these latter quadrics cut out precisely the required points. They allow swapping any one same-factor variable between two monomials. Products of equally many coordinates having the same total exponents can be converted into one another by such swaps, by filling the factors of one monomial at a time. From any nonzero $Y_i$, take a power whose exponent is divisible by every degree in $D$. By redistributing its variables one obtains a product of coordinates pure in every factor, so some such pure coordinate is nonzero. Normalize it to one. Reading coordinates obtained by replacing a single variable in that pure monomial gives affine coordinates on each factor. Swapping with additional copies of the pure monomial shows every other coordinate is the prescribed product of these affine values. All recoveries are rational. This proves equivalence without requiring any extraction of roots.

This fixed quadratic system has coefficients affine in $n$. In §3 write each $q_i$ as a sum of products of two linear forms with the coefficient of each monomial assigned to the first form. Expand its square as products of four forms **keeping the two coefficients on separate factors**. The entries of $M$ then depend only affinely on $n$. Clear fixed rational denominators by one constant rescaling, which preserves degeneration. This proves the claimed hardness on an integral affine line. Membership follows by enumerating degrees and rational polynomial matrices and checking coefficients, and, when imposed, nonzero determinants as polynomials. The algebraic reduction in §§2–4 does not depend on the arithmetic preprint.

## 6. Consequences

* For this family there is an exact criterion. A rational degeneration exists if and only if the source determinant has a nonzero rational zero. The target itself is fixed and has a split semisimple pencil.
* After padding this is a fixed-format problem for three generically invertible maps. It does not contradict decidability of ordinary isomorphism or geometric orbit closure. Passing to an algebraic closure in the obstruction of §2 loses the rational-point condition.
* The exhibited successful curves even have a degree bound depending only on the format, after clearing poles. In §4 each diagonal conjugator has exponents between $0$ and $2(b-1)$, and there is just one extra inverse power on the left. The unused directions may be multiplied by $t^{2b+2}$. Clearing negative powers on the two outside maps separately yields degrees at most $4b+4$ per map. Thus the undecidability persists with a fixed degree cap. On the hard family there is no computable bound on the necessary rational coefficient heights at that cap, or finite search would decide the problem.

## 7. Fixed weights, degree four and local solubility everywhere

We strengthen the theorem in three ways simultaneously. Every constructed instance is a yes instance over the reals, over **each** $\mathbb Q_p$, and over the algebraic closure. The rational question remains complete even when one prescribes a single fixed diagonal one-parameter subgroup after an unknown constant change of bases. Polynomial matrices of degree at most four and leading order exactly three suffice.

**Local witnesses.** Adjoin to $x$ three separate pairs $a_j,b_j$ and to the quadratic list the three equations

$$
 a_j^2-D_j b_j^2=0,\qquad (D_1,D_2,D_3)=(13,17,221).
$$

All original quadratics ignore these coordinates. No new nonzero rational solution arises, since none of the $D_j$ is a square. In every completion at least one of them is a square. For odd primes outside $13,17$, two nonsquare units have square product by reduction modulo the prime and Hensel lifting. At 13 use $17\equiv4$, at 17 use $13\equiv8^2$, and at 2 use $17\equiv1\bmod 8$. At the real place all three are positive.

Set the chosen pair to $(\sqrt{D_j},1)$ and every other coordinate to zero. Then $\sum x_i^2=D_j+1\ne0$. Also $L(x,0)$ is invertible over the completion. Indeed for every conjugate $\beta$ of $\alpha$ we need $\sqrt{D_j}\beta^i+\beta^l\ne0$ for the two assigned power indices. Equality would imply $D_j^d=2^{2(l-i)}$, impossible. Thus §4 works over the completion, including the determinant order. The same argument works over the algebraic closure. This gives a uniform local promise, with no hypothesis about local points of the initial system.

**Fixed weights.** For every solution used in §4 or above, the matrix $D$ of §3 is invertible at $v$. Near $w=0$ the matrix $M(v+wu)$ is equivalent by block elimination over the power series ring to an invertible block and $w^2$ times an invertible block of size $d$. The latter follows from the exact order of $F$. Therefore in §4 every nilpotent Jordan block has size two, with exactly $d$ such blocks. For example the cokernel of $wI+J_j$ for a nilpotent Jordan block is cyclic of length $j$ by eliminating the successive coordinates, whereas the cokernel here is the sum of $d$ cyclic modules of length two.

Use the constant changes of bases in §4, extending $v,u$ to a full basis before any powers of $t$ are applied. With the nilpotent blocks upper triangular and the regular block first, take these fixed weights.

| Coordinates | Row powers | Column powers |
|---|---|---|
| Invertible summand | $2$ | $1$ |
| Each ordered nilpotent pair | $2,0$ | $0,2$ |

Use parameter powers $0,1,4,\ldots,4$ in the chosen order. An entry with power $j$ is multiplied by $t^j$. In the regular block the $z$ term has order three and the $w$ term order four. In each nilpotent block the superdiagonal $z$ term has order four and both diagonal $w$ terms order three. Every unused parameter has order at least four. Hence the leading coefficient at order three is exactly the padded target. Dropping unused parameters gives the rectangular version. Subtracting three from all row weights gives the Laurent one-parameter subgroup for the unscaled limit.

The converse holds even for arbitrary Laurent maps by §2. Consequently a **fixed** choice of weights works for the entire hard family. In particular the local certificates satisfy precisely the same prescribed weights. This is a failure of local-to-global decision for rational degenerations within one fixed format and one fixed target.

## 8. Alternating maps, symmetric maps and algebra laws

The same undecidability with the everywhere-local promise holds for simultaneous congruence of alternating matrix tuples and of symmetric matrix tuples, allowing a separate change in the parameter space. It also holds for rational degeneration under ordinary basis change of two-step nilpotent Lie algebras and of commutative associative algebras with all triple products zero.

**Congruence.** Replace each matrix $M$ by

$$
 B_\epsilon(M)=\begin{pmatrix}0&M\\\epsilon M^{\mathsf T}&0\end{pmatrix},
 \qquad \epsilon=\pm1.
$$

Independent row and column operations $UMV$ lift to congruence by $\operatorname{diag}(U^{\mathsf T},V)$, using the convention $P^{\mathsf T}BP$. The weights from §7 are just concatenated on the two halves. Conversely the determinant is a fixed nonzero sign times $\det(M)^2$. Its nonzero rational zeros are unchanged, so the obstruction of §2 applies even allowing arbitrary mixing of the halves. Use the fixed padded target.

**Algebras.** Regard the tuple as a bilinear map $B:E\times E\to Z$, where $E=\mathbb Q^{2N}$, $Z=\mathbb Q^d$, with entries the coordinate forms. Give $E\oplus Z$ this product on $E$ and all products involving $Z$ zero. The negative sign gives a Lie algebra by alternation and the vanishing of triple products. The positive sign gives a commutative associative algebra without an imposed unit. The two-sided annihilator (the centre for the Lie bracket) is exactly $Z$ for both source and target. This follows from the presence of an invertible matrix in each slice space, even though the padded target has smaller derived space.

A tuple degeneration lifts to a block diagonal basis change of the algebra law using inverse input maps on $E$ and the output change on $Z$, with action $g\cdot\mu=g\mu(g^{-1}-,g^{-1}-)$. For the reverse implication let $g(t)$ be any Laurent basis change giving a regular family of laws with the required special value. Work over $\mathcal O=\mathbb Q[[t]]$ with fraction field $K=\mathbb Q((t))$. The subspace $g(t)Z_K$ intersects the standard lattice in a saturated direct summand of rank $d$, by elementary divisors over the discrete valuation ring. Its reduction lies in the annihilator of the limit law by reducing the zero product identities. Equality of dimensions forces this reduction to be exactly $Z$.

Projection of this summand to the standard $Z_{\mathcal O}$ is an isomorphism because its determinant is a unit modulo $t$. The summand is thus the graph of a map $Z_{\mathcal O}\to E_{\mathcal O}$ divisible by $t$. Subtract that graph map by a shear specializing to the identity. The new basis change preserves $Z_K$ and has the same limiting law. Its action on the bilinear product is exactly that of its induced maps on the quotient and the annihilator, because any additional central components multiply to zero. This supplies a tuple degeneration, and §2 proves the required converse.

Truncating Laurent matrices sufficiently far retains the leading nonzero determinant term and the limit of the transformed law, by the adjugate formula. Thus rational curves suffice here too, and enumeration gives the same computably enumerable upper bound. All dimensions and the target algebra are fixed and the structure constants still depend affinely on one integer.

## 9. A concise target and homogeneous cubic forms

**Theorem.** Rational curve degeneration under one invertible change of variables on homogeneous cubic forms is $\Sigma^0_1$-complete in some fixed dimension, for a fixed target and a source on an integral affine line. This holds even with degenerations promised over every completion. The tensor version can simultaneously have **both tensors concise** and equal formats. The same improvement applies to the tuples of §8.

The difficulty with simply encoding the padded tensor by a cubic is that unused directions make the intended subspace hard to recover in a limit. We first arrange that every nonzero target slice has large rank, without introducing any new rational singular direction in the source on no instances.

### 9.1. An extra linear matrix

Use §7 and retain all $d$ variables. Take the Clifford algebra of the standard dot product on $\mathbb Q^d$ with $v^2=v\cdot v$. Let $P(X)$ be the matrix of left multiplication by the vector $X$ on this algebra of dimension $2^d$. Its entries are integral linear forms in the standard ordered monomial basis. To recall why that basis works, distinct basis generators anticommute and each squares to one, so ordered squarefree words span. Their actions on the unit in the exterior algebra, using wedge plus contraction for each generator, give the distinct exterior basis elements. Thus they are independent. We have $P(X)^2=(\sum X_i^2)I$, so every nonzero rational parameter gives an invertible matrix.

Add $d+1$ copies of $P(X)$ by block direct sum to $M(X)$. This larger source remains concise. Its determinant has no nonzero rational zero on no instances. We describe a **fixed** extra target block on the full parameter list $(z,w,s_1,\ldots,s_{d-2})$.

For each yes witness from §7, rational or local, use $v=(x,0)$, $u=(0,1)$ as above, with $v\cdot v\ne0$. Complete them to an orthogonal basis $v,u,y_1,\ldots,y_{d-2}$. This is possible by diagonalizing their nonsingular orthogonal complement in characteristic zero. Use the parameter substitution

$$
 X=zv+twu+t^4\sum_j s_j y_j.
$$

The core still has the padded limit of §7 after dividing by the common leading power. On each extra block normalize on the left by $P(v)^{-1}$. Write $J=v^{-1}u,\ R_j=v^{-1}y_j$ in the algebra. The resulting operator is left multiplication by
$z+t w J+t^4\sum s_jR_j$.
The plane $H=\langle1,J\rangle$ is invariant under multiplication by $J$ since $J^2=-1/(v\cdot v)$. The list

$$
 1,\ J,\ R_1,\ R_1J,\ldots,R_{d-2},R_{d-2}J
$$

is independent. Multiplication on the left by $v$ turns it into the vectors $v,u,y_j$ and the distinct degree-three words $y_jvu/(v\cdot v)$ in the orthogonal basis. The same ordered-word basis proof applies to that basis with nonzero diagonal squares.

Choose this list at the start of a basis and write the underlying space as $H\oplus H'$ with the indicated remaining vectors in $H'$. Conjugate by the operator acting as $t^4 I$ on $H$ and $I$ on $H'$. Only the block from $H$ to $H'$ is magnified, by $t^{-4}$. The $twJ$ contribution there vanishes identically. The regular limit in these coordinates is

$$
 P_*(z,w,s)=zI+\sum_j s_j N_j,
$$

where $N_j$ sends the first two basis vectors to the prescribed $j$-th pair of later basis vectors, and vanishes on all others. In particular these are the same matrices for every witness. We use Laurent operations on the individual blocks and clear poles on the full maps at the end.

The fixed enlarged target is the block sum of the earlier padded pencil and $d+1$ copies of $P_*$. Its determinant is a monomial involving both $z$ and $w$ with positive powers. If a Laurent degeneration exists on a no instance, restrict it to the two output directions $z,w$. The proof of §2 gives a contradiction. This works also for either doubling in §8.

For any nonzero target direction with $z\ne0$, every extra block is invertible. With $z=0,\ w\ne0$, the core has rank $2d$. If both vanish, a nonzero combination of the $N_j$ has rank two in each copy. Thus every nonzero target slice has rank at least $2d$, and the target is concise since it also has an invertible slice. After symmetric doubling every nonzero target slice has rank at least $4d$. On the source side the parameter map is injective and the direction $u$ supplies an invertible slice. This proves the claimed equal-format tensor and tuple assertions. The dimension increase is constant for this fixed-format theorem.

### 9.2. Recovering the variables in a limit

Write $B(X)$ for the symmetric doubling of the enlarged matrix, on a space $E$ of dimension $m$, and let $Z$ be the $d$-dimensional parameter space. Form the homogeneous cubic

$$
 f(e,X)=e^{\mathsf T} B(X)e\quad\text{on }E\oplus Z.
$$

A simultaneous congruence and parameter degeneration gives a cubic degeneration by block substitution. In either the rational or the local yes construction this is defined over the indicated field.

The target cubic vanishes on exactly one linear subspace of dimension $m$, namely $E$. Indeed, if such a subspace $A$ projects onto a nonzero $X$ in $Z$, take $(a,X)\in A$. Varying $(a,X)$ by $(r,0)$ for $r\in A\cap E$ shows by the quadratic coefficient that $A\cap E$ is totally isotropic for $B_*(X)$. Its dimension is at least $m-d$. A symmetric form vanishing on such a space has rank at most $2d$ by inspecting its matrix in an adapted basis. This contradicts the bound $4d$.

Now suppose $f_{\rm source}(g(t)(e,X))$ has the target as regular limit. The preimage $g(t)^{-1} E_K$, for $K=\mathbb Q((t))$, specializes to a dimension $m$ subspace on which the target vanishes, by the saturated-lattice argument of §8. Hence it specializes to $E$. Precompose $g(t)$ with a shear tending to the identity that sends $E$ onto this graph. The resulting matrix preserves $E_K$, so it has form

$$
 (e,X)\longmapsto (A(t)e+C(t)X,\ D(t)X)
$$

with invertible diagonal blocks. Extracting the component of degree two in $e$ and one in $X$ removes $C(t)$ entirely. Its limit is the target cubic, and in characteristic zero it recovers exactly the symmetric tuple comparison $A(t)^{\mathsf T}B(D(t)X)A(t)$. This is impossible on a no instance. The same argument permits an overall Laurent scalar on the transformed form, since it can be absorbed into $D(t)$ in the extracted component. Enumeration and truncation as in §8 finish the proof.

### 9.3. Every higher degree and the centres of the algebra examples

For each fixed $k>3$ adjoin a variable $y$ and replace both cubics by $y^{k-3}f$. This preserves the yes construction. The target cubic has no linear factor. In fact it is irreducible: it is linear in the parameter variables and the coefficients in the $e$ variables have no common nonconstant factor. Two independent coefficient quadrics already suffice here since each has rank at least $4d$ and is absolutely irreducible.

In a Laurent substitution, write the transformed $y$ as $t^j L(t)$ with a primitive integral-series linear form $L(t)$. The lowest coefficient of a product is the product of the lowest coefficients, so the nonzero reduction of $L(t)$ must divide the target $y^{k-3}f_*$, hence is proportional to $y$. By a regular linear substitution reducing to the identity we can arrange $L(t)=c y$ with $c$ a nonzero constant, by solving for the last coordinate. The substituted old variables restricted to $y=0$ now have an invertible matrix over the Laurent field by block triangularity. Divide by $y^{k-3}$ and restrict to $y=0$. This yields the cubic degeneration with an allowed Laurent scalar. By §9.2 it forces the rational solution. Thus the same undecidability statement holds separately in each degree $k\ge3$.

Finally, applying §8 to the enlarged concise tuples gives the Lie algebra examples with **centre equal to derived algebra on both sides**, and the commutative associative examples with **annihilator equal to the square on both sides**. Indeed linear independence of the coordinate forms means the product spans the whole indicated central space. There is no dimension drop in that space.
