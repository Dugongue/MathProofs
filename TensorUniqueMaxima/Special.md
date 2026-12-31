# Solving the order-two descent equation for the Suzuki and Ree endomorphisms

Let $p=2$ in types $B_2$ and $F_4$, and $p=3$ in type $G_2$. Let $G$ be the split simply connected simple group of the indicated type over $k=\overline{\mathbb F}_p$, with split Chevalley coordinates. All arguments with subgroups use geometric points and reduced closed subgroups. In type $B_2$ the central isogeny to the adjoint group is bijective on these points and on finite-field points in characteristic two. Its inverse in coordinates can also be obtained by the unique geometric preimage. In the other two types the groups are already adjoint.

Let $\tau$ be the pinned exceptional endomorphism with $\tau^2=\operatorname{Fr}_p$. For $q=p^{2m+1}$, $m\ge0$, put
$$
F=\tau\operatorname{Fr}_{p^m},\qquad
F^2=\sigma=\operatorname{Fr}_q,\qquad G(q)=G^\sigma .
$$
We use the standard description of the special isogeny, for example [Sin, §1.2](https://people.clas.ufl.edu/sin/files/extensions-of-simple-modules-for-special-algebraic-groups.pdf). The root permutation $\alpha\mapsto\alpha^*$ preserves positive roots and interchanges long and short roots. It matches the coroot system to the root system. On a long or short root subgroup the parameter map for $F$ is respectively the $p^m$ or $p^{m+1}$ power with the fixed pinning sign. In particular $F$ and its inverse on points preserve subgroup incidences. We allow the same formulas in transported split coordinates.

**Theorem.** Given $c\in G(q)$ with $cF(c)=1$, one can produce a solution
$$
y\in G(q),\qquad y^{-1}F(y)=c
$$
in polynomial time in the explicit field description and $\log q$, using the bounded-dimensional algebraic-closure algorithm in [Frames](Frames.md). In its unique-transcript formulation this gives a total unambiguous search on the stated inputs. With deterministic finite-field polynomial factorization the algorithm is deterministic. The characteristics here are fixed, so the latter operation itself admits deterministic polynomial time. The result applies also to given inner modifications of the pinned endomorphism whose square is $\sigma$.

The assertion concerns finding one solution. Given one solution $y$, the set of solutions is $G^F y$. Existence over the closure follows also from the Lang–Steinberg theorem, but using $F$ directly in equations over the closure could introduce degrees of order $\sqrt q$. The steps below avoid that cost.

## 1. Operations and reductions

The interface to [Frames](Frames.md) used here is point selection and truth testing over the algebraic closure in a fixed number of variables with bounded quantifier pattern and polynomially many polynomial-degree atoms. The coordinates of a selected point are supplied in an explicit extension of polynomial degree. The dimension, number of roots and all Weyl groups below are bounded absolutely. Bruhat coordinates give finitely many fixed-size charts, and group multiplication, inversion, root subgroups, standard parabolics and their radicals have bounded-degree descriptions there. These descriptions can equally be tested by equality in a fixed representation faithful on points. Quantifying over group elements takes only a fixed number of variables. We apply field powers with large exponents only to known elements by repeated powering or as linear maps on explicit finite fields.

For clarity, in fixed characteristic the factorization assertion follows by elementary linear algebra. For a monic $f$ over a finite extension $E$ of $\mathbb F_p$, solve $b^p=b$ in $E[X]/(f)$ by $\mathbb F_p$-linear equations. By the Chinese remainder theorem this solution space is a product of copies of $\mathbb F_p$, one per distinct irreducible factor. On each primary quotient a solution reduces to a prime-field element, and its difference from this element is nilpotent and fixed by the $p$-power map, hence zero. For each vector of a basis separate the current factors by taking gcds with $b-j$ for all $j\in\mathbb F_p$. The basis separates all distinct primary factors. A primary factor can be reduced to its irreducible base by taking $p$-th roots when its derivative vanishes, and otherwise dividing by the gcd with its derivative. This includes inseparable multiplicities.

We use two elementary reductions.

* If $y^{-1}F(y)=c$ over the closure, then $\sigma(y)=y c F(c)=y$. Thus no further rationality test is needed for existence. In computations the resulting point can be read back over $\mathbb F_q$ by linear algebra.
* Suppose $a\in G(q)$ solves the equation modulo an $F$-stable normal subgroup of a group in which we are working. Set $d=a c F(a)^{-1}$. Then $d$ belongs to that subgroup and $dF(d)=1$. If $b^{-1}F(b)=d$, take $y=ba$. For a product of two groups with $F(u,v)=(\phi(v),\psi(u))$, a cocycle $(d_1,d_2)$ is solved by $(1,d_2^{-1})$, since $\phi(d_2)=d_1^{-1}$. This rule works also for tori and additive groups.

An odd-order cocycle can be solved by a power. In a fixed faithful-on-points matrix realization of degree $D$ over $\mathbb F_q$, take the odd part $M$ of $|\mathrm{GL}_D(q)|$. It has polynomial bit length and is obtained by removing powers of two. If $c^M=1$, then $y=c^{(M-1)/2}$ works since $F$ inverts $c$. Otherwise repeatedly square $c^M$ to obtain its last nonidentity power $t$ before reaching one. This is an involution centralized by $c$ and fixed by $F$. No exact element order is required.

## 2. A stable parabolic in characteristic two

Now $t$ is unipotent. We construct a proper $F$-stable parabolic containing $c$ by operations of bounded complexity over the closure. We give the iteration because equivariance and a bound on its length are useful here.

For a nontrivial closed unipotent subgroup $V$, write $N=N_G(V)$. The Borel–Tits theorem gives a proper parabolic $P$ with
$$
V\le R_u(P),\qquad N\le P.
$$
See [Borel and Tits, Inventiones 12 (1971), 95–104](https://www.mathnet.ru/php/archive.phtml?jrnid=mat&option_lang=eng&paperid=641&wshow=paper) and [Tits, Théorème 1](https://www.college-de-france.fr/sites/default/files/media/document/2023-05/1998-1999_tits.pdf). In the latter formulation every $V$ here is contained in the unipotent radical of some Borel. Indeed every finite list of its elements generates a finite $p$-group inside some split finite group $G(p^a)$, hence lies in a conjugate of the standard maximal unipotent subgroup by the Sylow theorem and the split group order formula. In the flag variety the sets of Borels whose unipotent radical contains each specified element are closed, since unipotents in a Borel lie in its radical. The finite intersection property gives the assertion for all of $V$.

Use as next subgroup $V'$ the largest normal unipotent subgroup of $N$, allowing disconnected subgroups. On points it has the bounded formula
$$
x\in N,\qquad
\exists B\in\mathrm{GL}_D(k)\ \forall h\in N,\quad
B^{-1} hxh^{-1} B\ \text{is upper unitriangular}.
$$
Indeed this says that the normal subgroup generated by $x$ is unipotent. A group of unipotent matrices over $k$ is simultaneously unitriangularizable. Each finitely generated subgroup is a finite $p$-group and has a common fixed vector, and the intersection of all fixed spaces equals a finite subintersection by finite dimensionality. Induction on the quotient gives the flag. Conversely a subgroup of the unitriangular group is unipotent. Products of two normal unipotent subgroups are unipotent, since every element has $p$-power order modulo the first and then a further $p$-power kills it. This proves the formula defines the largest such subgroup. Its closure is still normal and unipotent, hence it is closed. In particular $V\le V'$.

Write $U=R_u(P)$. Then $N\cap U=N_U(V)$ is normal unipotent in $N$. If $V\ne U$, then $\dim N_U(V)>\dim V$. To see this, take a central series of $U$ by connected closed subgroups, ascending from one, and let $Z$ be the first term not contained in $V$. Such a series is obtained, in standard coordinates, by adding root groups in decreasing positive height, since commutators have greater height. Now $[U,Z]\le V$, so $Z$ normalizes $V$. The proper closed subgroup $Z\cap V$ has smaller dimension than the connected group $Z$, giving the strict increase via $VZ$. If $V=U$ then $N_G(V)=P$ and the largest normal unipotent subgroup of $P$ is $U$. Here the absence of normal unipotent subgroups in a connected reductive Levi follows by first taking the identity component. A remaining finite normal subgroup would be central and the center is of multiplicative type.

For the normalizer identity, put $P$ in standard position of type $I$. By Bruhat decomposition and normalization by $P$, any further normalizer would yield a Weyl element preserving the positive roots outside the Levi. The sum of those roots is $2\rho-2\rho_I$, using the half sums of positive roots in the whole group and in the Levi. Its simple coroot pairings are zero on $I$ and strictly positive outside $I$. Its Weyl stabilizer is exactly $W_I$ by the fundamental chamber description. Thus the Weyl element already has its representative in $P$. This also gives self-normalization of $P$, since its radical is characteristic.

Start with $V=\langle t\rangle$ and iterate. Either the normalizer is already a parabolic as above or dimension strictly increases. After at most $\dim G+1$ steps the normalizer is a proper parabolic. At each step the old normalizer normalizes $V'$, so $c$ belongs to the final parabolic. The whole construction is $F$-stable. Indeed $F$ is bijective on points, preserves closed sets in both directions since $F^2$ is Frobenius, and preserves unipotence by the $p$-power order criterion. Thus no arbitrary choice of $P$ from Borel–Tits is needed in the algorithm. All formulas for the iteration have bounded length and quantifier pattern, since $\dim G$ is an absolute constant. The normalizer condition itself is just invariance under conjugation in both directions.


## 3. Solving inside the parabolic

Let the parabolic just found be $P$. Its type $I$ is stable under the diagram permutation since $F(P)=P$. To identify a representative, use the Bruhat cells of $G/P_I$ for the standard parabolic $P_I$. For each shortest representative $w$ of a coset modulo $W_I$, the points of that cell have the unique form
$$
u\dot w P_I,\qquad u\in U^+\cap \dot w U^- \dot w^{-1}.
$$
Here $U^\pm$ are the opposite maximal unipotent subgroups. The minimal length condition means $w$ takes positive Levi roots to positive roots, so the inversion subgroup displayed is also the one obtained using the opposite parabolic radical. Check the equality $P=(u\dot w)P_I(u\dot w)^{-1}$ by bounded formulas, enumerating the finitely many types and cells. Self-normalization of $P_I$ makes the coset unique.

The cell index $w$ is fixed by the diagram permutation because $F$ preserves the coset. Use the standard simple reflection representatives from the pinning. In characteristic two their image under $F$ is the representative of the permuted simple reflection. Braid relations make $\dot w$ independent of a reduced expression, hence $F(\dot w)=\dot w$. The displayed subgroup for $u$ is stable and uniqueness gives $F(u)=u$. Thus $g=u\dot w$ is $F$-fixed, in particular rational. Conjugate $c$ by $g^{-1}$, solve inside $P_I$ and conjugate back. This step uses any Bruhat cell containing the desired point, with no open-cell assumption.

Write $P_I=L_I U_I$ with standard Levi and radical. Both are $F$-stable. The simply connected root datum makes the simple coroots a basis of the cocharacter lattice. Modulo the derived group $L_I'$ the coordinates on $L_I$ are the fundamental weights outside $I$ on the torus, extended trivially on the Levi root groups. Indeed $T\cap L_I'$ has precisely the coordinates generated by the coroots in $I$, and the Levi is generated by its torus and these root subgroups. In particular the quotient is split and representatives are given by the product of the outside coroots at the prescribed coordinates. The same coordinates apply to $P_I/(L_I' U_I)$.

The map $F$ pairs off these outside coroots with the specified powers on parameters, by the rank-one root formulas. Solve the quotient equations pair by pair by Section 1 and lift to a rational torus element. The new cocycle lies in $L_I' U_I$. Project to $L_I'$. For type $B_2$ only the empty proper stable subset occurs. In type $F_4$ the nonempty proper options are the two end nodes together, of type $A_1\times A_1$, and the middle pair, of type $B_2$. The derived Levi has the simply connected root datum on the chosen nodes. In the first case its two $\mathrm{SL}_2$ groups are interchanged, so Section 1 applies. In the second the induced map on $B_2$ is the pinned special map with square $\sigma$, and the argument recurses once. All projections and lifts use rational elements. They can be read from the unique Levi decomposition and the split coordinates, or selected by solving the corresponding bounded equations when the answer is unique. After correcting by this derived-group solution we are left with a cocycle in $U_I(q)$.

### A filtration that respects the special isogeny

Ordinary root height need not be constant on a pair of roots exchanged by $F$. We construct an invariant filtration using just the commutators that actually occur in the given characteristic.

Let $\mathcal R$ be the positive roots outside the Levi. Each ordering of the corresponding root groups gives unique product coordinates on $U_I$, by collecting in increasing height and using the triangular change of ordering. Draw arrows from $\alpha$ and $\beta$ to $\gamma$ whenever a commutator of elements of the root groups for $\alpha,\beta$ has a nonzero $\gamma$ coordinate in some such ordering. Only roots $i\alpha+j\beta$ with positive integers $i,j$ can occur. This follows from the Chevalley commutator formula and remains true on reordering since new terms again have weights which are positive combinations of the previous ones. Equivalently the polynomial coordinate of the commutator is torus homogeneous and vanishes when either argument is zero.

Thus the arrows strictly increase ordinary height, and the graph is acyclic. Applying $F$ to a product expression permutes its ordering and sends nonzero parameters to nonzero parameters. Bijectivity on points shows that $\alpha\mapsto\alpha^*$ preserves the directed graph. These finite data may be obtained by the bounded tests above, without presuming any commutator constant survives reduction modulo two.

Give each root level equal to the longest directed path ending there, counted in edges. For $j\ge0$ let $U_j$ be generated by the root groups of level at least $j$, so $U_0=U_I$. They are normal in $U_I$ and $F$-stable. Indeed a commutator involving one such root has all terms at level at least $j+1$. Collection therefore stays within the specified roots, and unique product coordinates give
$$
[U_I,U_j]\le U_{j+1},\qquad
U_j/U_{j+1}\simeq\prod_{\text{level }j} \mathbb G_a .
$$
On rational points all the displayed coordinates and the product lifts are available over $\mathbb F_q$. In each quotient the action pairs off the factors, since $*$ interchanges lengths. Solve by the additive version of Section 1, lift in a fixed order, and correct the cocycle. The filtration terminates after at most $|\mathcal R|$ layers. This completes the characteristic-two cases.


## 4. Characteristic three

Let $\alpha,\beta$ be the short and long simple roots of $G_2$ respectively. In this type the simple roots form a basis of the character lattice. Let $t_0$ be the torus element satisfying
$$
\alpha(t_0)=\beta(t_0)=-1 .
$$
Then $F(t_0)=t_0$ by the formulas on simple root groups, since all parameter powers are odd. Every involution is conjugate to $t_0$ over the closure. Indeed an involution is semisimple and hence lies in a maximal torus. On the three nonidentity sign pairs in the split torus the two simple reflections act transitively, as the two off-diagonal Cartan entries are odd.

### The centralizer on points

A positive root is trivial on $t_0$ exactly when its height is even. The two such roots are
$$
\gamma=\alpha+\beta,\qquad \eta=3\alpha+\beta .
$$
They are orthogonal, the first short and the second long. Their rank-one subgroups commute by the root relations, and $F$ interchanges them. They generate $C_G(t_0)$, as can be seen directly in Bruhat coordinates. Write an element as $u\dot w a v$ with $a\in T$, $v\in U^+$ and $u$ in the inversion subgroup of $w$. Conjugation by $t_0$ preserves both unipotent coordinate groups and changes the torus coordinate by $w^{-1}(t_0)t_0^{-1}$. Uniqueness requires $w(t_0)=t_0$ and only roots trivial on $t_0$ in the two unipotent parts. The Weyl stabilizer has order $12/3=4$ and is generated by the two orthogonal reflections. The two coroots span the torus on geometric points, since
$$
\gamma^\vee=\alpha^\vee+3\beta^\vee,\qquad
\eta^\vee=\alpha^\vee+\beta^\vee
$$
have lattice index two. This proves the generation statement.

The two root homomorphisms therefore give a surjection
$$
\pi\colon\mathrm{SL}_2(k)\times\mathrm{SL}_2(k)\longrightarrow C_G(t_0).
$$
Each rank-one map is injective since its coroot is primitive and the two root groups have the usual injective parametrizations. The intersection is central in both factors by commutation. Their central involutions are equal since both coroots evaluated at $-1$ give $t_0$. Consequently
$$
\ker\pi=\{(I,I),(-I,-I)\},\qquad
t_0=\pi(-I,I)=\pi(I,-I).
$$
The two minus signs in the definition of $t_0$ refer to its simple-root values. The simultaneous central minus signs in the covering product give the identity.

In these coordinates $F$ lifts to $(u,v)\mapsto(\phi(v),\psi(u))$, where the two maps are given by the root parameter formulas on the respective rank-one subgroups. In particular
$$
\phi\psi=\psi\phi=\sigma
$$
in the standard coordinates of the appropriate factor, by injectivity on each and $F^2=\sigma$. They commute with $\sigma$ and carry $-I$ to $-I$. All maps are evaluated on known points, allowing the pinning signs.

### Conjugating without assuming rational lifts

Choose $a$ over the closure with $t=a t_0 a^{-1}$ by the bounded-degree selection procedure. It need not be $F$-fixed. Put
$$
d=a^{-1}cF(a).
$$
This belongs to $C_G(t_0)$ because $t$ is $F$-fixed and commutes with $c$. If $z^{-1}F(z)=d$, then $y=z a^{-1}$ solves the original equation. Crucially
$$
d F(d)=a^{-1}\sigma(a), \tag{1}
$$
which need not be one.

Choose a lift $(A,B)$ of $d$ by $\pi$ over the closure. Take a common explicit finite field $E=\mathbb F_{q^e}$ containing the entries of $a,A,B$ and the fixed data. Use successive bounded extension selections, so $e$ is polynomially bounded. Neither a rational lift nor any section of $\pi$ on rational points is presumed.

Seek $z=\pi(u,v)$ by imposing the stronger equations upstairs
$$
\phi(v)=uA,\qquad \psi(u)=vB.
$$
Eliminating $v$ gives
$$
\sigma(u)=uD,\qquad D=A\phi(B),\qquad v=\psi(u)B^{-1}. \tag{2}
$$
The first component of $(A,B)(\phi(B),\psi(A))$ is $D$. By (1) the product of this pair and its successive $\sigma$-transforms, in order from exponent zero through $e-1$, projects to
$$
a^{-1}\sigma^e(a)=1.
$$
The pair product thus lies in the kernel of $\pi$. It follows that $D\sigma(D)\cdots\sigma^{e-1}(D)=\pm I$. Over the quadratic extension $E'=\mathbb F_{q^{2e}}$ the corresponding ordered product of length $2e$ is exactly $I$. We may form this extension by a quadratic nonsquare. For instance start at $-1$ and successively take a square root in $E$ while possible by factoring and choosing the first root in a fixed encoding. The order doubles at each step through powers of two, so a nonsquare is reached in at most $\log_2|E|$ steps.

### The ordinary semilinear equation

On row vectors in $(E')^2$ let $T(w)=\sigma(w)D^{-1}$. The ordered product just computed gives $T^{2e}=1$. Find fixed rows by linear algebra over $\mathbb F_q$. They span $(E')^2$ over $E'$. To prove this, suppose a nonzero $E'$-linear functional $\lambda$ kills them all. For every row $w$ and every $x\in E'$ the sum of the $2e$ successive $T$-iterates of $xw$ is fixed. Applying $\lambda$ yields
$$
\sum_{i=0}^{2e-1} x^{q^i}\lambda(T^i w)=0 .
$$
This polynomial has degree less than $|E'|$, so each coefficient is zero. In particular $\lambda(w)=0$ for every $w$, a contradiction. This use of a trace sum does not divide by the extension degree.

Choose two independent fixed rows deterministically from a row-reduced basis. The resulting matrix satisfies $\sigma(u)=uD$, with nonzero determinant fixed by $\sigma$ since $\det D=1$. Rescale one row by the inverse determinant in $\mathbb F_q$, obtaining $u\in\mathrm{SL}_2(E')$. Equations (2) now yield $v$ and $z$, and hence $y=z a^{-1}$. As noted in Section 1, this final element lies in $G(q)$.

## 5. Inner modifications and complexity

Write $F_0$ for the pinned map and suppose $F=\operatorname{Int}(g)F_0$ with $g$ given and $F^2=\sigma$. On geometric points the center is trivial in all three cases. Hence $g F_0(g)=1$, so $g$ is rational. Also $cF(c)=1$ implies $(cg)F_0(cg)=1$. Solve the pinned equations for $g$ and $cg$, obtaining respectively $z_0,z_1$ with $F_0(z_0)=z_0 g$ and $F_0(z_1)=z_1 c g$. Then $y=z_0^{-1}z_1$ satisfies $F(y)=yc$.

The closure operations above have a fixed bound on their number and dimensions. In particular, the parabolic search uses the involution and conjugation formulas, and the characteristic-three alignment and lift use ordinary algebraic group operations. None asks for a solution to a polynomial of degree $q$ by dense expansion. Frobenius powers at known inputs take polynomial time in explicit fields of polynomially bounded degree. The high-degree polynomial in the spanning proof is used only as an identity. All remaining choices use fixed orderings, linear algebra or the specified unique-transcript selections. These facts prove the complexity and unambiguity assertions.


## 6. Arbitrary polynomial periods over extensions

**Corollary.** For the pinned exceptional map, let $c$ be given in an explicit extension and suppose that
$$
c F(c)\cdots F^{D-1}(c)=1
$$
for a known polynomially bounded positive integer $D$. There is a polynomial-time unique-transcript solution $y$ of $F(y)=yc$, and it satisfies $F^D(y)=y$.

Indeed $C=cF(c)$ has ordered norm one over $D$ iterates of the ordinary split Frobenius $\sigma=F^2$. The norm is just two consecutive products of length $D$ for $c$. By the [ordinary Frobenius solver](Lang.md) find $a$ with $a^{-1}\sigma(a)=C$. The element
$$
d=a c F(a)^{-1}
$$
satisfies $dF(d)=a C\sigma(a)^{-1}=1$, which forces $F(d)=d^{-1}$ and $\sigma(d)=d$. Thus $d$ lies in $G(q)$ and the main theorem gives $b$ with $b^{-1}F(b)=d$. Take $y=ba$ and iterate its equation for the period assertion. All elements can be placed in a common extension of polynomial degree by the field conventions of the ordinary solver. This corollary uses the ordinary theorem only for the split map.

