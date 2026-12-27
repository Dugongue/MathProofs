# Local genera of cubic forms, tensors and rational homotopy types

Informal research note. The [finite checks](check.py) require Python 3 and SymPy. They verify selected identities and finite group computations. The proofs below use additional mathematical arguments.

For smooth plane cubics of $j\ne0,1728$ we prove a sharp bound of two
on the projective genus. Both classes survive independent changes of
basis in the polar tensor, even with smooth determinant. We determine
the local-to-global boundary for ordinary three-tensors and for simply
connected four-complexes with $H^3=0$. Six positive-dimensional cells
suffice for failure and are necessary. Already at $(b_2,b_4)=(4,2)$
we obtain unbounded genera with an exact count. For spin six-manifolds
the first failure occurs at $b_2=3$. Among genera based at abelian
trace cubics the logarithm of the maximum size is
$\frac14 n\log n+O(n)$ in second Betti number $n$.

## 1. A sign that varies with the place

The genus over $\mathbb{Q}$ consists of all rational isomorphism classes
isomorphic to a given object over every completion, including $\mathbb R$.
For forms we allow substitution and a nonzero scalar. For tensors the
factors are ordered and change basis independently. For spaces we extend
the rational Sullivan model to each completion. Complexes are finite
and cohomology is rational unless otherwise specified.

**Theorem 1.1.**
A smooth plane cubic of $j\ne0,1728$ has projective genus of size at
most two. Infinitely many distinct genera attain two at one fixed $j$.
The same bound and examples hold for the full $\mathrm{GL}_3^3$ genus of the
polar tensor. All three mode determinants are smooth.

### Descent and the bound.

Use the Jacobian $E$ with its embedding by $3O$. Over the algebraic
closure any degree-three embedding is obtained this way up to translation,
by surjectivity of multiplication by three. The projective stabilizer is
$V\rtimes\{\pm1\}$ with $V=E[3]$. Indeed translations preserving $3O$
up to linear equivalence are exactly $V$, the linear system is complete,
and the origin stabilizer is $\{\pm1\}$. Forms of the embedded pair
(plane and curve) are classified by cocycles in this stabilizer.
The projection to the sign group describes the twist of the Jacobian,
since translations act trivially on $\mathrm{Pic}^0$. Thus the starting
cubic has trivial projection, and so does every member of its genus
by local detection of quadratic characters. Here geometric equivalence
already follows from one local equivalence by the Nullstellensatz.
Writing a geometric isomorphism as a translation times a sign shows
that translation classes in $H^1(\mathbb{Q},V)$ are identified exactly up
to sign, and likewise locally.

Write $L=\mathbb{Q}(V)$ and $G=\operatorname{Gal}(L/\mathbb{Q})$. For two classes $c,d$ in the
genus and any $g$ in the absolute Galois group,

$$
 d(g)\equiv\pm c(g)\pmod{(g-1)V}.
$$

Indeed pass to a common finite Galois quotient carrying the action and
cocycles, and choose an unramified prime above a rational prime with
Frobenius $g$ in that quotient by Chebotarev.
On the absolute group of $L$ the restrictions are homomorphisms
agreeing up to pointwise sign. One sign works there since a group
cannot be the union of two proper subgroups (use the kernels of sum
and difference). After that choice $d-c$ inflates from $H^1(G,V)$.
Restriction to a Sylow three-subgroup is injective by transfer.
Since $|\mathrm{GL}_2(\mathbb{F}_3)|=48$, the only nontrivial case is an order-three
subgroup with generator $\sigma$. Its cohomology injects by evaluation
into $V/(\sigma-1)V$. At one fixed lift of $\sigma$ the displayed
condition leaves at most two residues, proving the bound.

### A sharp example.

Take $E:y^2-5xy-4y=x^3$, $P=(0,0)$. The tangent $y=0$ gives order
three. Here $c_4=145$, $\Delta=1088$, $j=145^3/1088$.
The other pairs of opposite nonzero three-torsion points have abscissae
satisfying $3x^3+25x^2+60x+48=0$ by the division polynomial.
With $z=9x+25$ this becomes $z^3-255z+2414=0$, whose roots are
$-r^2-5r$ for $r^3=17$. These are distinct conjugates of degree three.
Thus the splitting field is $L=\mathbb{Q}(\zeta_3,\sqrt[3]{17})$ with group
$S_3$. Indeed the kernel on the four lines in $V$ is scalar and fixes
$P$, hence trivial.

Choose a transposition $\tau$, a nonzero negative eigenvector $Q$,
and the three-cycle $\sigma$ with $\sigma Q=Q+P$.
Put $h(\sigma)=Q-P$, $h(\tau)=0$. This defines a crossed homomorphism
since $1+\sigma+\sigma^2=0$ on $V$ and
$\tau(Q-P)=-\sigma^{-1}(Q-P)$. On $\langle\sigma\rangle$ its class is
nonzero since $(\sigma-1)V=\mathbb{F}_3P$.
Let $\chi$ cut out the cyclic cubic subfield $K$ of $\mathbb{Q}(\zeta_{307})$
with values in $\mathbb{F}_3$. The prime $307$ splits in $L$, and $2,3,17$
split in $K$, since $307\equiv1\bmod3$ and the cubes of $52,192,46$
are respectively $2,3,17$ modulo $307$. The fields are disjoint since
$S_3$ has no quotient of order three. Put

$$
 c_+=h+\chi P,\qquad c_-=h-\chi P .
$$

Equality of classes is impossible on the $K$ factor and opposite
equality is impossible on $\langle\sigma\rangle$. Inflation is injective.
At $2,3,17$ they coincide and at $307$ they are negatives.
Elsewhere the decomposition group is cyclic. If a generator projects
to a three-cycle the difference on it lies in $(\sigma-1)V$ and is
a coboundary. Otherwise $h$ factors locally through a group of order
at most two and is a coboundary, giving opposite equality.

### Splitting the ambient planes.

The obstruction belongs to $\operatorname{Br}(\mathbb{Q})[3]$ by the extension
of $\mathrm{PGL}_3$ by $\mu_3$ with total group $\mathrm{SL}_3$.
For each $T\in V$ translation has a unique determinant-one lift $A_T$
such that $J A_T J^{-1}=A_T^{-1}$, where $J$ represents inversion.
For any such lift before normalization the discrepancy is in $\mu_3$,
and rescaling changes it by a square in $\mu_3$. Uniqueness gives
Galois equivariance. Also $A_T^3$ is scalar in $\mu_3$ and equals its
inverse by conjugation, hence is the identity.

Outside $3,17,307$ at finite places the boundary of the lifted cochain
$A_{c_\pm(g)}$ inflates from the unramified quotient by equivariance
and absence of ramification in $LK$ and $\mu_3$.
This quotient $\widehat{\mathbb Z}$ has cohomological dimension one.
At $307$ use powers of the rational lift $A_P$. At $3$, $17$ is a
cube since $17\equiv-1\bmod9$ and cubing maps $1+3\mathbb Z_3$ onto
$1+9\mathbb Z_3$ by the logarithm. The local group in $LK$ thus has
order at most two. At infinity there is no three-primary Brauer group.
Reciprocity forces the invariant at $17$ to vanish too. Brauer
injectivity and Hilbert 90 split the planes, giving rational cubic
equations by descent.

Replace $307$ by any prime outside $2,3,17$ splitting completely in
$\mathbb{Q}(\zeta_3,\sqrt[3]2,\sqrt[3]3,\sqrt[3]{17})$.
Chebotarev gives infinitely many. Inertia at that conductor distinguishes
the genera since $V$ is unramified and only the corresponding pair has
nonzero restriction.

### Polarization.

For $T(x,x,x)=F(x)$ with $T$ symmetric, use geometrically the short
equation $F=y^2z-x^3-Axz^2-Bz^3$, $A(4A^3+27B^2)\ne0$.
Its Hessian matrix and determinant divided by $24$ are

$$
 H=\begin{pmatrix}-6x&0&-2Az\\0&2z&2y\\-2Az&2y&-2Ax-6Bz\end{pmatrix},
\qquad xy^2+Ax^2z+3Bxz^2-A^2z^3/3 .
$$

The latter is smooth. A singular point has $xy=0$. On $x=0$ the only
candidate $[0:1:0]$ is smooth, and on $y=0$ the binary restriction has
distinct roots. Mode determinants are proportional to this cubic.
If $D^tH=HD$ identically, the coefficient of $y$ gives
$D_{21}=D_{31}=0$, $D_{22}=D_{33}$, that of $x$ gives
$D_{12}=D_{13}=D_{32}=0$, and $z$ gives $D_{23}=0$, $D_{11}=D_{33}$.
Thus whenever $T(Ux,V'y,Wz)$ is symmetric, swapping slots shows
$V'U^{-1},WU^{-1}$ are scalar. In particular projective equivalence
is recovered from tensor equivalence. The same holds for the space
of first derivatives under substitution, since contraction is injective
and a change of basis of its image lifts to the remaining tensor slot.

Finally if $T(Ux,V'y,Wz)$ is rational with geometric matrices, applying
any Galois element $g$ shows that $g(U)U^{-1},g(V')V'^{-1},g(W)W^{-1}$
stabilize $T$ and hence are proportional. Thus $U^{-1}V',U^{-1}W$
are projectively rational (normalize one nonzero entry). Rational
changes in slots two and three make the tensor symmetric. This proves
the assertion about the full tensor genus and completes Theorem 1.1.

## 2. The ordinary tensor boundary

**Theorem 2.1.**
For sorted positive dimensions $p\le q\le r$ the Hasse principle for
$\mathrm{GL}_p\times\mathrm{GL}_q\times\mathrm{GL}_r$ holds exactly when $p=1$ or
$p=2,\ q\le3$.

**Proof.**
One slice is classified by rank. For two slices use the Kronecker
canonical form over the ground field. The left and right minimal indices
are unchanged by parameter substitution (homogeneous polynomial
syzygies transform with their degrees). The remaining invariant is a
finite set on $\mathbb{P}^1$ decorated by the elementary-divisor partitions,
including at infinity. Over a perfect field the geometric partitions
on conjugate points recover the powers of the irreducible factors.
Their total size is at most $q$. For at most three support points,
every local equivalence gives a local bijection preserving decorations.
For each decoration the finite Galois sets have equal permutation
characters by Chebotarev. In degree at most three this gives an
isomorphism, as detailed below in Section 4. Any equivariant
bijection on three points descends by uniqueness of the projectivity.
For two points add a rational point on each side, and for one use
rational transitivity. This proves the positive cases.

For the first negative pencil take the binary quartic

$$
 f=X^4+13X^3Y+39X^2Y^2+507XY^3+1521Y^4
$$

and its Hessian determinant $g$. Its invariant $12ae-3bd+c^2$
in ordinary coefficient order is zero. This vanishing is coordinate
independent by substitution on diagonal, shear and swap generators.
Thus the cross-ratio satisfies $\lambda^2-\lambda+1=0$ by using
$XY(X-Y)(X-\lambda Y)$. The stabilizer acts as $A_4$, since the
six cross-ratio transforms give two values and the kernel on generic
cross-ratios is the Klein four-group. We can therefore use the
geometrically equivalent model $X(X^3+Y^3)$, whose Hessian is
$9Y(8X^3-Y^3)$. Hessians transform covariantly by the chain rule.

Label the Hessian roots by the original roots using the second fixed
point of each cyclic order-three point stabilizer. In the model the
pairing is $0\leftrightarrow\infty$, $-\zeta_3^i\leftrightarrow \zeta_3^i/2$, as seen by rotation and $(x+1)/(2x-1)$.
It is intrinsic and Galois equivariant. The projectivity $-1/(2x)$
induces a transposition on labels, so precisely the odd permutations
occur between the two divisors. Descent is thus equivalent to the
Galois image centralizing some odd permutation.

The two quadratic factors of $f(x,1)$ are $x^2-w_\pm x+39$ with
$w_\pm=(-13\pm5\sqrt{13})/2$. Their discriminants are
$-65(1\pm\sqrt{13})/2$ with product $-3\cdot65^2$.
The pair exchange and permutation sign characters are therefore
$13,-3$ in square classes. Their independence gives the full group
of order eight preserving the pair partition (no proper subgroup
surjects onto both characters jointly, by the Frattini quotient).
Its centralizer consists of the identity and simultaneous within-pair
swap, both even. Every cyclic subgroup centralizes an odd permutation
(use a constituent transposition for a double swap). At $2,5$ the
two characters coincide locally, giving a subgroup of the cyclic
rotation group of order four. At $3$ the pairs are fixed individually.
At $13$ the discriminants divided by $13$ are square units in
$\mathbb{Q}_{13}(\sqrt{13})$ by residue $4$, so the local group has order
at most two. Elsewhere the extension is unramified at finite primes
by the displayed radicals. This proves local but not global equivalence.
Taking $XI-YC$ for a companion matrix $C$ of each dehomogenized
monic normalization gives the desired pencils by simple spectrum.
Both leading coefficients are nonzero (for the Hessian use
$24ac-9b^2$). Theorem 1.1 handles $(3,3,3)$.
Padding with zeros preserves and reflects equivalence, since the
minimal factor supports are intrinsic contraction images and basis
changes on them extend.

∎

## 3. Unbounded special-linear genera

**Theorem 3.1.**
For every $k\ge1$ there is a single $\mathrm{SL}_2\times\mathrm{SL}_2\times\mathrm{SL}_3$
genus containing at least $2^{2k-2}$ rational orbits in format
$(2,2,3)$. The same lower bound holds in format $(2,3,4)$ with
all three supports full.

**Proof.**
Take $D$ a product of $2k$ distinct primes $3\bmod4$ and
$E=\mathbb{Q}(\sqrt D)$. Regard $E$ as its plane of multiplication matrices
in $M_2$. Write $A_a=\operatorname{diag}(a,1)$.
Use the two basis matrices of $W_a=A_a E A_a$ from $1,\sqrt D$ as
slices and zero as third slice. Since the kernel line permits arbitrary
determinant correction, equivalence amounts exactly to taking $W_a$
to $W_b$ by left and right determinant-one matrices.

Over any completion or the ground field, $U E V=E$ for invertible
$U,V$ implies $UV\in E^*$ and $U$ normalizes $E$. Thus $U$ is
multiplication by a unit followed by an algebra automorphism
(apply the intertwining relation to $1$). The same holds for $V$
with inverse automorphism. Conversely such pairs work with independent
unit choices. Conjugation of the quadratic algebra has determinant
$-1$, so the two determinants lie in the same one of the sets
$N,-N$, with $N$ the norm group, and any such pair is possible.
Absorbing the diagonal factors into $U,V$ shows that the criterion
is $a/b\in N\cup(-N)$.

For each even subset $S$ of the primes choose a prime $a_S\equiv1\bmod4$
which is a quadratic nonresidue exactly at the primes in $S$ among
those dividing $D$, by the Chinese remainder theorem and Dirichlet.
By reciprocity $D$ is square modulo $a_S$. Thus $a_S$ is a local norm
away from $S$. Indeed at odd ramified primes a unit is a norm precisely
for square residue (reduce the norm and lift squares), at two the
extension is split or unramified since $D\equiv1\bmod4$, and elsewhere
use unramified units or splitting. Similarly $-1$ fails exactly at all
the prime divisors of $D$. Hence all these planes are locally equivalent.
Global equivalence requires equal or complementary subsets, proving
the bound.

Reorder as $(2,3,2)$ and let $W$ be the two-dimensional image in
$B=\mathbb{Q}^2\otimes\mathbb{Q}^3$ of the last dual factor. It lies in the first
two columns. Give it the volume vector obtained from the ordered
slices. Contract this bivector into a fixed volume form on $B$ to
obtain a decomposable four-vector in $B^*$ spanning the volume line
of $W^\perp$. Choose four slices with precisely this wedge.
The contraction is invertible and equivariant under the first two
special-linear groups, which preserve volume. Equal nonzero wedges
are exactly ordered bases differing by determinant one. Thus this
operation reflects and preserves equivalence over every field in
question, with dual actions on the first two factors.
The annihilator contains the full two-dimensional last column, so
has full first support. If it missed a direction of the second factor,
$W$ would contain and hence equal $\mathbb{Q}^2\otimes v$ for some $v$.
This would give second support one before taking annihilators,
whereas the two original slices were independent. The last support
dimension is full by construction.

∎

## 4. Four-complexes

**Theorem 4.1.**
For simply connected four-complexes with $H^3=0$, failure occurs
at precisely the Betti pairs

$$
 (b_2\ge4,\ b_4\ge2)\qquad\text{or}\qquad(b_2=3,\ b_4\ge3).
$$

Six positive-dimensional cells are necessary and sufficient. At
$(4,2)$ genera of size exactly $2^{2k-2}$ occur for every $k\ge1$.

### Reduction.

These spaces are formal. In a minimal Sullivan model send degree-two
generators to their classes, degree-three generators to zero and a
basis of closed degree-four generators to their classes. Extend by
zero on a complement and in higher degrees. The only differential
to check lands in degree four and represents a relation. Every
degree-four cycle is a sum of a quadratic and a closed generator
combination. This gives a quasi-isomorphism. Hence it suffices to
classify the image of $(H^4)^*$ in $\operatorname{Sym}^2(H^2)^*$
under substitution, since the kernel dimension is known.
Every rational list of quadrics is realizable after clearing denominators.
Attach one four-cell per form to a wedge of two-spheres, using Hopf maps
for diagonal cup entries and Whitehead products for mixed entries
by the cellular cup formula (the basic models are $\mathbb{CP}^2$
and $S^2\times S^2$). Adding spheres adds a common radical or unused
outputs, both intrinsically removable. The derivative spaces in
Theorem 1.1 give the $(3,3)$ failure.

### Exact genus at $(4,2)$.

Let $P$ be a product of $2k$ distinct primes $3\bmod4$.
For $a\in\mathbb{Q}^*$ use

$$
 a s(x^2+y^2)+(t+s)z^2-P(t-s)w^2 .
$$

Over any completion or $\mathbb{Q}$, the determinant divisor has one double
and two simple points. Its only parameter symmetries are identity and
$s\mapsto-s$ projectively. The three kernels force the indicated
blocks. Write $N$ for the nonzero values of $x^2+y^2$, the norm group
of the quadratic algebra obtained by adjoining $i$. Comparing the
$z,w$ lines forces the common multiplier to be a square for identity,
or $-P$ times a square for interchange. The latter also negates $s$.
Thus parameters $a,b$ are equivalent exactly when
$b/a\in N$ or $b/(Pa)\in N$, since binary norm similitudes have
precisely the norm multipliers.

There are no additional shapes in the genus. The simple points split
globally by local splitting of their quadratic algebra. Normalize all
three points rationally. Their kernels sum directly by local testing
and are mutually orthogonal for both forms since distinct vanishing
parameters are independent. Normalize the $z$ coefficient to one.
The other line coefficient is $-P$ modulo squares everywhere, since
inverting the ratio preserves its square class, hence globally.
The binary determinant is a square by the same test, so diagonalization
gives the stated binary block up to a scalar.

At odd inert primes local norms have even valuation, at split primes
there is no constraint, and at infinity norms are positive. At two
an odd unit is a norm exactly when it is $1\bmod4$ (reduce squares
modulo four, and use that $5$ is a norm and units $1\bmod8$ are squares).
Two itself is a norm. Thus $P$ fails to be a norm exactly at its
prime divisors. Modulo rational norms any positive $a$ reduces to the
product of its odd-valuation inert primes by the two-squares theorem.
For membership in the genus of $1$ these form an even subset of
the divisors of $P$, and every such subset works. Global equivalence
identifies exactly complementary subsets in addition to equality.
This proves the count.

### Small positive cases.

Remove the common radical. A single form is classified up to similarity.
In odd rank the determinant ratio fixes the scale modulo squares, so
Hasse–Minkowski applies. In even rank $r$ the determinant classes
agree. Scaling by $u$ changes the Hasse sign by $(u,D)_v$ where
$D=(-1)^{r/2}\det$. The required sign ratios have finite support
and product one by reciprocity. If $D$ is square they are trivial.
Otherwise the quaternion algebra with those ramified places splits
over $\mathbb{Q}(\sqrt D)$ since every ramified place is nonsplit there.
The quadratic relative Brauer group therefore supplies a single $u$
giving these signs, and Hasse–Minkowski finishes.
In two variables a two-dimensional space is classified by the
annihilator binary form up to similarity, and the full space is unique.

It remains to treat two independent ternary forms. With three distinct
determinant roots, simultaneously diagonalize geometrically using a
nonsingular member and its self-adjoint ratio operator. The equations
on the three squared coordinates have a one-dimensional kernel with
no zero entry, giving four sign points in $\mathbb{P}^2$, any three independent.
They determine the pencil since a projective frame imposes four
independent linear conditions on conics, as seen in standard coordinates.
An equivariant bijection descends by uniqueness of the frame projectivity.

For clarity, local isomorphism of sets of at most four geometric points
gives equal permutation characters on a common finite Galois quotient
by Chebotarev. These recover the kernel and number of orbits.
Orbits of size at most two are recovered by the nontrivial linear
constituents and total degree. A three-orbit is detected by divisibility
of the faithful image order by three, and its stabilizers are conjugate
in $C_3$ or $S_3$ after discarding any fixed point. In the transitive
degree-four case the faithful image has order $4,8,12$ or $24$.
Stabilizers are respectively trivial, generated by a transposition
(the two in a Sylow two-subgroup of $S_4$ are conjugate there), Sylow
three-subgroups in $A_4$, or point stabilizers in $S_4$ (an order-six
subgroup normalizes its unique Sylow three-subgroup). In the order-eight
case equality of characters ensures the same transposition class by
positive fixed-point count. This proves the needed assertion.

If the determinant vanishes identically choose a rank-two member
$A$ (two independent rank-one forms have rank-two sum).
Write $A=A_2\oplus0$. The other member has blocks $(C,r;r^t,0)$
by the linear determinant coefficient, with $r\ne0$ by essentiality.
Then $r^t\operatorname{adj}(A_2)r=0$, so choose coordinates giving
$xy$ and $xz+a x^2+bxy+c y^2$. The determinant forces $c=0$ and
changing $z$ removes $a,b$.

In the remaining regular cases the repeated root and any other root
are rational. Write the pencil as $Q,QT$ with $Q$ invertible and
$T$ self-adjoint, normalizing the repeated eigenvalue to zero and
the other, if present, to one. On each primary component use orthogonal
blocks $Q=cH_j$, $T=J_j(\lambda)$ with $H_j$ reversal and $J_j$ upper
Jordan. Indeed for $N=T-\lambda$ of nilpotence index $j$ choose $v$
with $Q(v,N^{j-1}v)\ne0$ by polarization. Replacing $v$ by $u(N)v$
with $u(0)=1$ kills lower moments successively in decreasing order,
each new coefficient entering with twice that nonzero moment.
Split off the resulting nonsingular chain and repeat.
Block lengths are unchanged by fractional linear parameter changes
regular at the eigenvalues, whose derivatives are nonzero.

For two eigenvalues the semisimple case separates into independently
scaled binary and unary forms. Otherwise the length-two coefficient
$c$ at zero and unary coefficient $d$ at one are individually defined
modulo squares for the fixed pair by the chain pairing and the unary
restriction. Every parameter change preserving the normalization is
$Q'=aQ+(b-a)QT$, $Q'T'=bQT$, $ab\ne0$. The chain pairing and unary
coefficient both scale by $b$, so $c/d$ modulo squares is complete
and locally detected. For a triple root a single length-three block
is unique by scaling. With lengths two and one, independently scaling
$Q,QT$ by $a,b$ scales the chain pairing by $b$ and the orthogonal
unary coefficient by $a$, giving one class. A scalar operator is excluded.
This exhausts the cases. The cell count follows from the Betti lower
bound and the indicated attachments.

## 5. Six-manifolds and large genera

**Theorem 5.1.**
For closed simply connected smooth spin six-manifolds and any fixed
even $b_3$, the Hasse principle for rational homotopy type holds for
$b_2\le2$ and fails for every $b_2\ge3$. At $b_2=3$ infinitely many
genera have size two. Distinct types within each of the genera
constructed here admit no nonzero-degree rational map in either direction.

**Proof.**
Miller's formality theorem [M] applies. By Poincaré duality
the cohomology ring is determined by $b_3$ and the triple product on
$H^2$ up to linear substitution and scalar. Indeed $H^4$ is dual to
$H^2$ after fixing orientation, and the alternating form on $H^3$
admits every nonzero similitude factor by scaling one half of a
symplectic basis. A rational map of nonzero degree induces an injection
by duality and hence an isomorphism for equal Betti numbers.
Conversely an isomorphism of rings gives a rational equivalence by
formality and Sullivan theory [S].

Every rational symmetric triple product is realizable up to scalar.
Clear denominators and multiply by six. Wall's realization theorem
[W] with free integral cohomology and $p_1=0$ applies since
$\mu(x,x,y)\equiv\mu(x,y,y)\bmod2$ and
$4\mu(x,x,x)\equiv0\bmod24$. The middle rank is arbitrary even.
For binary cubics use the decorated divisor argument for three points
in Section 2, including repeated roots. Zero and unary cases are
immediate. Theorem 1.1 gives the assertion in rank three and
adding unused variables preserves failure by the intrinsic radical.

∎

For a degree-$n$ finite étale algebra $A$ put $F_A(x)=\operatorname{Tr}_{A/\mathbb{Q}}(x^3)$.
Call $A$ abelian if its splitting field is abelian over $\mathbb{Q}$.
Let $M(n)$ be the maximum size of the *full* projective genus
based at such an $F_A$. By the preceding argument this also counts
the largest rational homotopy genus based at these cubics at fixed
even middle rank.

**Theorem 5.2.**
For abelian $A$, the map $B\mapsto F_B$ identifies its étale algebra
genus with the full projective genus of $F_A$. Moreover

$$
 \log M(n)=\tfrac14 n\log n+O(n).
$$

The lower bound can be realized with locally isomorphic integral
cohomology rings over every $\mathbb Z_p$.

**Proof.**
In embedding coordinates the Hessian determinant of $F_A$ is a
nonzero constant times the product of the coordinates. Its hyperplanes
recover the Galois set of embeddings, hence the algebra. Any member
of the genus is geometrically equivalent to the Fermat cubic.
Its Hessian hyperplanes give an algebra $B$ locally isomorphic to $A$.
Choose a defining linear form over the field of definition of one
hyperplane per orbit and take all conjugates. These independent
coordinates identify the rational vector space with $B$ by descent.
As any two such coordinate systems are monomially related, the cubic
is $\operatorname{Tr}_{B/\mathbb{Q}}(c x^3)$ with $c\in B^*$. Local equivalence means
$c=\lambda_v u_v^3$ in $B_v^*$ with $\lambda_v\in\mathbb{Q}_v^*$, since
permutation preserves the unweighted sum.

Local isomorphism gives equal permutation characters by Chebotarev,
hence identical kernels and a common abelian splitting field $L$.
For any field factor $D$ of $B$, each conjugate of $c_D$ divided by
$c_D$ is locally a cube everywhere, hence a cube in $D$. Indeed
an irreducible cubic has a three-cycle in its Galois group and thus
a prime without a root. We show that the invariant class of $c_D$
comes from $\mathbb{Q}$. If $D$ is nonreal replace $c_D$ by
$N_{D/D^+}(c_D)^2$, which has the same cube class by invariance.
Here $D^+$ is the real subfield, Galois over $\mathbb{Q}$ since $D$ is abelian.
Cube classes inject under a quadratic extension by the norm, so we
have an invariant class in a real Galois field in either case.
The unique cube roots of the conjugate ratios there form a multiplicative
cocycle. Hilbert 90 gives a rational scalar times a cube.
The rational scalars for any two factors have ratio locally a cube
in $L$ everywhere, hence a cube in $L$ and therefore in $\mathbb{Q}$,
since an abelian extension contains no nonnormal pure cubic field.
This proves the genus identification.

### Upper bound.

Let $G=\operatorname{Gal}(L/\mathbb{Q})$. The common permutation character has support
$S\subset\widehat G$ of size at most $n$. A transitive orbit of size
$d$ is specified by the annihilator of its stabilizer, a subgroup of
order $d$ contained in $S$ by character decomposition. It has at most
$r_d=\lfloor\log_2 d\rfloor$ generators by successive doubling,
so there are at most $n^{r_d}$ possibilities. For multiplicities
$m_d$ with $\sum d m_d=n$, multisets therefore give the bound

$$
 \prod_{d\ge2}\binom{n^{r_d}+m_d-1}{m_d}.
$$

Its logarithm is at most
$\sum_{m_d>0,d\ge2} m_d((r_d-1)\log n+\log(n/m_d)+\log(2e))$.
Now $r_d-1\le d/4$ by checking powers of two, and
$t\log(1/t)\le dt+e^{-d-1}$ applied to $t=m_d/n$ bounds the entropy
sum by $O(n)$. There are at most $2^n$ profiles. This proves the
upper estimate uniformly and also ensures the maximum exists.

### Lower bound.

Let $U=\mathbb{F}_2^t$ with $m=2^t$, $t\ge2$, and embed
$U\oplus\langle a,b\rangle$ in rational square classes using distinct
primes congruent to one modulo eight and quadratic residues of one
another. Choose successive primes congruent to one modulo eight times
the product of previous primes by Dirichlet and use reciprocity.
All decomposition groups in the multiquadratic extension are cyclic.
At a chosen prime all other generators are squares, at two and infinity
all split, and elsewhere use absence of ramification.
Write $d_v$ for a positive representative of class $v$.

For each permutation $\pi$ of $U$ such that $x\mapsto x+\pi(x)$
also permutes $U$, take the degree-$4m$ algebra

$$
 \prod_{x\in U}\mathbb{Q}\big(\sqrt{d_{a+x}},\sqrt{d_{b+\pi(x)}}\big).
$$

Its permutation character is independent of $\pi$. Besides $m$ trivial
copies the quadratic characters are precisely the three cosets
$a+U,b+U,a+b+U$, each once, by the biquadratic character formula.
On cyclic decomposition groups equality of characters gives identical
sets (here orders are at most two), hence local isomorphism.
Globally each field factor recovers its three quadratic subfields
and the cosets distinguish their roles, recovering $\pi$.

Eberhard's count [E, Theorem 1.2], fixing the first bijection
by reindexing and using $\sum_{x\in U}x=0$, gives
$(e^{-1/2}+o(1))(m!)^2/m^{m-1}$ choices. The logarithm is
$m\log m-O(m)$ by Stirling. For arbitrary $n$ expand
$\lfloor n/4\rfloor$ into distinct powers of two, use disjoint prime
sets per power at least four and pad the remaining bounded dimension
with rational factors. Field factors distinguish blocks. The sum of
$m\log(n/m)$ over the powers is $O(n)$ by the geometric series
$\sum_{j\ge0}(j+1)2^{-j}$. This gives the claimed coefficient.
Finally use maximal orders with the integral triple product
$6\operatorname{Tr}(xyz)$ in Wall's theorem. Local algebra isomorphisms preserve
maximal orders and traces. Duality and the standard unimodular alternating
middle pairing then give the integral local ring assertion.

∎

### Special-linear consequence.

In format $(n,n,n)$ there are also special-linear genera with at least
$\exp(\tfrac14 n\log n-O(n))$ classes. Apply the lower construction
in degree $n-2$ and add two rational factors. In integral bases the
trace pairings have equal determinant, since the local integral
isomorphisms give identical valuations and all fields are totally real.
Consequently each local algebra isomorphism has determinant $\pm1$.
Swapping the added factors if needed gives determinant one in all three
slots for the trace tensor $\operatorname{Tr}(xyz)$. Global tensor equivalence would
recover the algebra from the mode determinant, the product of embedding
coordinates up to scalar. Cancellation of the two added factors
preserves the distinction.

## References

**[E]** S. Eberhard, *More on additive triples of bijections*,
arXiv:1704.02407.

**[M]** T. J. Miller, *On the formality of $(k-1)$-connected
compact manifolds of dimension less than or equal to $4k-2$*,
Illinois J. Math. 23 (1979), 253–258.

**[S]** D. Sullivan, *Infinitesimal computations in topology*,
Publ. Math. IHES 47 (1977), 269–331.

**[W]** C. T. C. Wall, *Classification problems in differential
topology. V. On certain 6-manifolds*, Invent. Math. 1 (1966), 355–374.
