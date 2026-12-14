# Product vectors, the length of separable states and mixed-unitary rank

## 1. Counting product vectors with a partial conjugation constraint

[Joohan Na, pp. 2 and 6–10](https://arxiv.org/pdf/1309.4177) studies the number of projective solutions
$$
       x\otimes y\in D,\qquad \bar x\otimes y\in E
$$
for two complex linear subspaces of $\mathbb C^2\otimes\mathbb C^n$ of codimensions $k,l$ with $k+l=n$. The factors are nonzero and taken up to separate complex scalings. Na obtains the bound $k^2+l^2$ under a genericity hypothesis and suggests it could be sharp, citing the cases with one codimension equal to one in dimensions $n=2,3,4$.

**Theorem 1.** The bound holds for every pair with finitely many solutions. It is sharp for $k=l$. For $l=1$ and $k\ge2$ the exact maximum is instead
$$
                          5k-5 .
$$
It is attained on a Euclidean open set of pairs. The same holds with the roles exchanged. Thus the proposed general sharpness fails already at $(4,1)$, where the answer is 15 rather than 17. We leave other unbalanced positive codimensions undetermined.

### The bound including exceptional pencils

In homogeneous coordinates $x=(X_0,X_1)$ replace $\bar x$ temporarily by an independent $W$. The $n$ linear equations in $y$ form a square pencil with $k$ rows linear in $X$ and $l$ linear in $W$. Its determinant $F$ has bidegree $(k,l)$. A zero on the sphere $W=\bar X$ gives a solution. Under finiteness the kernel there has dimension one, so we need only count those zeros. In particular $F$ is not identically zero.

Write $F^\#(X,W)=\overline{F(\bar W,\bar X)}$. The gcd $G$ of $F,F^\#$ is invariant under this operation up to a scalar, with bidegree $(t,t)$. Away from $G=0$ the number of solutions is at most $(k-t)^2+(l-t)^2$ by intersection on $\mathbf P^1\times\mathbf P^1$ of the two coprime quotients. Here curves of bidegrees $(a,b),(c,d)$ without common components intersect in $ad+bc$ points counted with multiplicities, by the two ruling classes.

For $t>0$ let $H$ be the square-free part of $G$, of bidegree $(s,s)$ with $s\le t$. Every fixed point of the antiholomorphic swap on $H=0$ is singular. Otherwise its real locus locally contains a real arc, contradicting finiteness. Indeed normalize $H^\#=H$ by scaling. In conjugate affine charts $H(z,\bar z)$ is real, and at a smooth fixed zero its real differential is nonzero by the conjugacy of the two complex partials. The real implicit function theorem applies.

A general infinitesimal change of coordinates from the two projective linear groups gives a derivative of $H$ of bidegree $(s,s)$ vanishing at all singular points and sharing no component with $H$. For each component choose a smooth point off all others. An infinitesimal change moving this point transversely exists by transitivity, so failure at the chosen point is a proper linear condition. Avoid these finitely many conditions. Intersecting with the derivative bounds the singular point count by $2s^2$. Adding gives at most $(k-t)^2+(l-t)^2+2t^2\le k^2+l^2$.

### The lensing equation when $l=1$

Cancel the common factor of the two coefficients of $W$ in $F$. In homogeneous notation this leaves a degree-$d$ rational map $R$ of the projective line, $0\le d\le k$, with at most $k-d$ extra possible zeros from the common factor. The remaining equation is $\bar X=R(X)$. If $d\ge2$ there are at most $5d-5$ solutions by [Khavinson and Neumann](https://arxiv.org/abs/math/0401188). For the projective version choose a nonsolution to send to infinity, conjugating the antiholomorphic self-map by the same Möbius transformation on source and target. This preserves degree and reduces the count to finite zeros. A constant gives one fixed point. In degree one the square of the antiholomorphic map is Möbius, with at most two fixed points unless it is the identity. In the latter case any fixed point gives a real arc by local linearization of an involution (average a local coordinate with its conjugate pullback after phase adjustment). Thus in all finite cases the count is at most $5k-5$.

For attainment take a sharp degree-$k$ rational lens $R=P/Q$ with $5k-5$ zeros of $\bar z=R(z)$, as in [Rhie's construction](https://arxiv.org/abs/astro-ph/0305166) and the discussion in [Liesen and Zur, §1](https://arxiv.org/pdf/1702.07593). In the first $k$ rows impose $X_0y_{i+1}=X_1 y_i$ for $i=0,\ldots,k-1$. The unique kernel line is the degree-$k$ Veronese vector in $X$. The last row is $W_1 Q(y)-W_0 P(y)=0$, writing $P,Q$ as linear forms on these monomials. This realizes the equation exactly, also at infinity. Extremal rational lenses have regular zeros by [Luce, Sète and Liesen](https://arxiv.org/abs/1410.0134). Thus the zeros persist by the real implicit function theorem, with no new ones by compactness, under small pencil perturbations. Independence of each group of rows and the kernel condition persist as well.

### A balanced construction

Take $k=l=h\ge1$, $y=(u,v)$ with $h$ entries in each block. Choose distinct positive real $a_i$ and enumerate the $h$th roots of unity $\zeta_i$. Use cyclic subscripts. The first group of equations imposes $X_0v_i=X_1u_i$. In the second group impose
$$
 W_1v_i-a_i W_0u_i+b_i(W_0v_{i+1}-\zeta_i W_1u_{i+1})=0
$$
where all $b_i$ are nonzero with product $(-1)^{h-1}$. Both row groups are independent as forms on the corresponding tensor space (use the $X_0v$ and $W_1v$ coefficients). At infinity the equations force $u=v=0$. In the finite chart $z=X_1/X_0,w=W_1/W_0$, eliminate $v=zu$. The reduced determinant is
$$
             \prod_i(zw-a_i)+z^h-w^h
$$
by the two cyclic permutation terms, also valid by direct addition for $h=1$. At $w=\bar z$ the two summands are real and purely imaginary. The solutions are the $2h$ equally spaced rays of $z^h\in\mathbb R$ on each of $h$ circles. The radial and angular equations are transverse. Deleting the index of the unique vanishing diagonal term gives a triangular minor with nonzero determinant, including the empty minor. This proves the sharp count $2h^2$ with one kernel line at each point, again stable under small perturbations.

## 2. How long can a separable decomposition be?

[Chen and Đoković, Proposition 6 and Open problem 1](https://arxiv.org/pdf/1602.05278#page=9) distinguish maximum length from critical length. We study **maximum** length. For example, our result on square systems is
$$
                \lim_{n\to\infty} \frac{L_{\max}(n,n)}{n^4}=1 .
$$
This addresses asymptotic size. It does not compute the three small maxima they ask for, nor decide their Conjecture 7 on critical length. The key point is that projectors of product vectors in a generic section can span **all** Hermitian matrices on that section. The proof also applies to other pure-state varieties.

### A theorem for projective families

Let $X\subset\mathbf P(\mathbb C^D)$ be an irreducible nondegenerate complex projective variety of positive dimension $a$, degree $M$ and $r=D-a\ge2$. Form a convex body of states using the rank-one trace-one projectors $P_v=vv^*/\|v\|^2$ for $[v]\in X$. Length is the minimum number in a convex decomposition. A certificate supported on a subspace $U$ forces **every atom in every decomposition** to be supported on $U$, by testing against the orthogonal projection onto $U^\perp$. Thus the length of a matrix of rank $s$ is at most $s^2$ by Carathéodory in the real trace-one Hermitian space on its range.

**Theorem 2.** If $M\ge r^2+r-1$, there is a state of rank $r$ and length exactly $r^2$. For a general complex $r$-plane $U$ in the sense of an open dense set for the Euclidean topology, the section has just $M$ projective points, whose projectors span the Hermitian space on $U$. The states of smaller length on this face have relative Lebesgue measure zero in its affine hull.

**Proof.** We use Bertini's hyperplane theorem and the characteristic-zero sectional monodromy theorem for curves, see [Kadets](https://arxiv.org/abs/1809.07293). Cut by $a-1$ general hyperplanes to get an integral curve, then by one further general hyperplane. Nondegeneracy in the successive spans follows at each integral stage because any other linear form vanishing on the reduced hyperplane section is a multiple of the defining linear form on the variety. Indeed the section is an effective Cartier divisor and their quotient is a global regular function, hence constant. At the final step the general section consists of $M$ reduced points and spans its plane by the same argument.

The permutations of the points obtained by varying the final hyperplane already give the full symmetric group, hence so does the family over the open subset of the Grassmannian with transverse sections in the smooth locus. In particular the finite étale cover parametrizing **ordered** lists of the $M$ points is connected, hence irreducible since it is smooth. Every $r$ points are independent on a nonempty open subset of this cover. To see this, some $r$ points are independent by spanning, so any prescribed $r$ positions can be independent after relabeling. Intersect finitely many nonempty Zariski open subsets of the irreducible cover.

First use an ordered section $(v_i)$ and an **independent** ordered section $(w_i)$ of the conjugate variety $\bar X$, both satisfying that independence property. Vectors here are any nonzero representatives. Pair the two lists so that $r^2$ tensors $v_i\otimes w_{\sigma(i)}$ are independent. At any stage before $r^2$ pairs have been chosen, at least $r$ vectors remain on each side. Thus the products of the two remaining lists span the whole $r^2$-dimensional tensor product. Choose one outside the span of previously chosen tensors and continue. Extend the pairing to a permutation.

After reordering, some $r^2$-minor of the paired tensor list is therefore generically nonzero on the product of the ordered cover and its complex conjugate. Its vanishing is an algebraic condition independent of representative scalings. We now return to the **actual conjugate** of each point in the same position. The set $(z,\bar z)$ is Zariski dense in this product. Locally a holomorphic equation vanishing on all such pairs vanishes identically by substituting $z=u+iv$, $\bar z=u-iv$, then complexifying the real variables $u,v$. Irreducibility extends this to the product. The same argument works on any nonempty Euclidean open piece. This proves the claimed rank on an open dense set. Full rank of the list is invariant under simultaneous relabeling, so it descends to the base.

The tensors $v_i\otimes\bar v_i$ are vectorized Hermitian matrices. Their real span has dimension $r^2$ since real and complex ranks agree for Hermitian lists, by separating Hermitian and skew-Hermitian parts. Trace normalization makes the affine dimension $r^2-1$. The convex hulls of fewer than $r^2$ of these finitely many points form a finite union of lower-dimensional sets. A relative interior state outside them has full rank on $U$ and the required length. This proves the theorem.

### Product states and channels

For a bipartite $m$ by $n$ system the Segre variety has
$$
           D=mn,\quad a=m+n-2,\quad
           r=(m-1)(n-1)+1,\quad M=\binom{m+n-2}{m-1}.
$$
The degree follows by raising the hyperplane class, the sum of the two ruling classes, to the power $a$. Therefore
$$
           ((m-1)(n-1)+1)^2\le L_{\max}(m,n)\le (mn)^2
$$
whenever $M\ge r^2+r-1$. In particular this holds eventually as $\min(m,n)\to\infty$. For $4\le m\le n$ the degree is at least $\binom{n+1}{3}$, and for $m\ge6$ it is at least $\binom{n+3}{5}$, which eventually dominates $n^4+n^2$. This proves the asserted limiting constant, also for rectangular systems when both factors grow. The same argument for $b$ qubits has $D=2^b$, $a=b$, $M=b!$ and gives $L_{\max}/4^b\to1$.

These lower bounds persist for interior states. The states of length at most $r^2-1$ form a compact set by compactness of atoms and the weight simplex. Thus a sufficiently small mixture with the maximally mixed state preserves the lower bound. That state is interior, since averaging all product projectors over local unitary groups gives it, and product projectors span the Hermitian space. Any supporting functional there would be constant on all product projectors. The interior lower bound also holds on some rational inputs by density.

In a square system, filtering on one side by the inverse square root of the corresponding full-rank marginal and then normalizing gives marginal $I/n$. This preserves length by invertible local congruence, in both directions. Thus the maximum entanglement-breaking rank of a channel on $n$ levels is also $(1-o(1))n^4$, since rank-one Kraus summands correspond exactly to product projectors in the Choi matrix, with norms absorbed into weights.

### A quadratic lower bound even for qubit–qudit systems

Let $n=2h$, $h\ge1$, and work on $\mathbb C^2\otimes\mathbb C^n$. Impose the $n-1$ linear conditions $X_0y_{i+1}=X_1y_i$ as before, so the only product rays in the resulting subspace are parametrized in a finite chart by
$$
        v(z)=(1,z)\otimes(1,z,\ldots,z^{n-1})
$$
and the point at infinity. Quadratic Hermitian tests on these vectors include all real-valued polynomials in $z,\bar z$ of bidegrees at most $(n,n)$ since the entries include all powers through $n$. Use as a nonnegative test
$$
       \left|\prod_{i=1}^h(|z|^2-a_i)+z^h-\bar z^h\right|^2
$$
for distinct positive $a_i$. It has exactly the $2h^2$ balanced zeros above and is nonzero at infinity in homogeneous form. An equal mixture on these rays can only decompose on them by support and nonnegativity on this curve. The projectors are independent. Indeed interpolate the circles by polynomials in $|z|^2$ of degree $h-1$. On each circle use the powers $1,z,\ldots,z^h,\bar z,\ldots,\bar z^{h-1}$, forming the full Fourier basis on $2h$ angles up to row scaling. Products with the radial interpolants still have bidegree at most $(n,n)$, and complex tests are in the complexified span of Hermitian tests. Hence this mixture has length $2h^2$ and unique weights.

Padding by zero preserves length. Together with the general section construction this gives **uniform order**
$$
                     L_{\max}(m,n)=\Theta((mn)^2)
                     \qquad (m,n\ge2).
$$
Indeed when $m\le n$ and $m\ge6$ use the large-degree estimate above for large $n$, and when $m\le5$ use $2\lfloor n/2\rfloor^2$. Finitely many remaining dimensions only change the constants.

### Further consequences of Theorem 2

* For states of Schmidt number at most a fixed $s$ on $\mathbb C^n\otimes\mathbb C^n$, take the projectivized variety of matrices of rank at most $s$ as allowed rays. It is irreducible by factorization, nondegenerate by the matrix units and of dimension $2ns-s^2-1$ by a nonsingular $s$-row and $s$-column pivot chart. Its degree is at least $\binom{2(n-s)}{n-s}$. Indeed impose block diagonal form with first block $tI_{s-1}$ for a single scalar $t$ and trailing block $B$ of size $n-s+1$, for $s\ge2$. On $t=1$ the remaining condition is rank at most one on $B$. Impose $2(n-s)$ general linear homogeneous equations on $B$ and one equation fixing its scale to $t$ by a generic linear functional. This gives the stated number of isolated transverse solutions by the Segre degree. The resulting projective plane has dimension $(n-s)^2$, complementary to the rank variety. At the solutions the pivot on $tI_{s-1}$ identifies the remaining normal constraints with the rank-one condition on $B$, proving transversality in the ambient space. A small general perturbation retains those isolated intersections irrespective of other solutions at $t=0$. Thus the maximal length using Schmidt-rank-at-most-$s$ atoms lies between $((n-s)^2+1)^2$ and $n^4$ for all sufficiently large $n$.
* For mixtures of projectors on pure powers of degree $d\ge2$ in $n$ orbitals, the Veronese variety has $D=\binom{n+d-1}d$, $a=n-1$, $M=d^{n-1}$ by the hyperplane class. For mixtures of projectors on Slater determinants with $d\ge2$, the Grassmannian has $D=\binom nd$, $a=d(n-d)$ and degree
$$
        M=\frac{(d(n-d))!\prod_{i=0}^{d-1} i!}
                   {\prod_{i=0}^{d-1}(n-d+i)!}
$$
by [the Plücker degree formula](https://hirzebruch.mpim-bonn.mpg.de/id/eprint/260/1/hirzebruch_MFO_2009.pdf#page=13). In each case at fixed $d$ this grows exponentially in $n$ (use Stirling for the latter), while $D$ is polynomial and $a=o(D)$. Thus the maximal length in both models is $(1-o(1))D^2$.
* For rank-one product decompositions of bipartite states, ordinary order-four tensor **nuclear rank** of a separable density matrix, viewed with its four indices separate over $\mathbb C$, equals its length. Indeed the matrix trace functional is bounded by one on every unit product atom. The nuclear norm is therefore at least one and separability shows equality. Absorb all phases into the atoms. Every atom in a norm-minimizing decomposition must then attain real trace one. Reshaping it as $uv^*$ for unit product vectors $u,v$ forces $u=v$. This returns an actual separable decomposition.

## 3. Mixed-unitary rank at prescribed Choi rank

For a mixed-unitary channel write $N$ for the least number of unitary conjugations in a convex representation and $r$ for its Choi rank. [Girard, Leung, Levick, Li, Paulsen, Poon and Watrous](https://arxiv.org/abs/2003.14405) give bounds and examples with $N>r$. Their Corollary 14 bounds the corresponding toroidal rank of a correlation matrix $C$ by
$$
                    r^2-s+1,\qquad s=\operatorname{rank}(C\odot\bar C)
$$
where $\odot$ is entrywise multiplication and $r=\operatorname{rank}C$.

**Theorem 3.** For every $r\ge6$ there are Schur channels on $2r-1$ levels with
$$
                     s=2r-1,\qquad N=r^2-2r+2 .
$$
In particular the coefficient one in the general quadratic growth bound is asymptotically optimal, and the displayed refined bound is attained on this family. This is an extremal growth result. We do not assert that $r^2-2r+2$ is the exact maximum over all channels of Choi rank $r$.

A correlation matrix here has diagonal one and is positive semidefinite. A phase vector has every entry of modulus one. The Schur channel $X\mapsto C\odot X$ has Choi matrix supported on the span of $e_i\otimes e_i$, equal to $C$ in that basis. Thus every unitary used must be diagonal by positivity of the decomposition. Its mixed-unitary rank is exactly the fewest phase projectors $zz^*$ in a convex representation of $C$, and the Choi rank is $r$. The trace of these phase projectors is the number of levels, not one.

### Independent sections

Put $b=2r-1$, $K=r^2-2r+2$, and consider independent general complex $r$-planes $U,V\subset\mathbb C^b$. In $\mathbf P(U)\times\mathbf P(V)$ impose
$$
                       x_i y_i=x_b y_b\quad(1\le i<b).             \tag{1}
$$
These are $2r-2$ hyperplanes for the Segre embedding. There are no solutions where the common product is zero. Indeed for a general plane any $r$ coordinate restrictions are independent, so a nonzero vector has at least $r$ nonzero entries. Two such supports must meet. On the projective torus the equations say $y=[1/x_i]_i$. For fixed general $U$, the closure $Y$ of the reciprocal image of its nonvanishing-coordinate locus is an irreducible variety of dimension $r-1$ in $\mathbf P^{b-1}$. It is nondegenerate. A linear dependence among the reciprocal coordinate functions on $U$ would have an uncanceled pole at a general point of any coordinate hyperplane with nonzero coefficient, since the coordinate restrictions are pairwise nonproportional.

Thus a general $\mathbf P(V)$ gives a transverse finite intersection avoiding the boundary of $Y$, and these points identify with the solutions of (1) including their local schemes, by coordinatewise inversion. The monodromy is the full symmetric group on the points by the same curve-section argument as in Theorem 2, now varying $V$ with $U$ fixed. The number of points is $\binom{2r-2}{r-1}$ by the Segre degree.

The span of the solution tensors $x\otimes y$ has vector dimension $K$. Indeed a transverse complementary linear section of the Segre spans its cutting plane. Here the hyperplanes are special, so we justify that assertion. Write $m=2r-2$ and twist the Koszul resolution of the ideal sheaf of the finite intersection **on the product** by $\mathcal O(1,1)$. The term for exterior degree $j$ is a sum of $\mathcal O(1-j,1-j)$, $1\le j\le m$. Exactness follows since the cut is transverse. For $2\le j\le m$ the only possible nonzero cohomology of those bundles is in degree $m$, by the cohomology of negative line bundles on projective space and Künneth. Hence all bidegree-$(1,1)$ sections vanishing on the points are spanned by the cutting forms. More explicitly, the obstruction to lifting a global ideal section back to the $j=1$ term vanishes by successively using $H^{j-1}(\mathcal O(1-j,1-j))=0$ for $j=2,\ldots,m$. The forms themselves are independent since their differentials at a section point are independent. This gives $r^2-m=K$.

Full monodromy implies that **every** $K$ points give independent tensors for general $(U,V)$. Indeed, on the irreducible cover ordering the section points, independence of one prescribed $K$-tuple is open and nonempty since their total span has dimension $K$. Intersect all such open sets. Equivalently one can first do this for fixed general $U$ and then note that the bad condition is closed on the transverse open set of pairs, by projecting along the finite cover. As in Theorem 2 it follows that the same property holds on a Euclidean open dense set of pairs $(U,\bar U)$, by local complexification.

### Retaining enough real solutions

When $V=\bar U$ we want many of the points with $y=\bar x$ projectively. They correspond to phase vectors in $U$ modulo global phase. Consider the special plane
$$
 U_0=\big\{(z_0,z_1,\ldots,z_{r-1},
                 (z_0+z_1)/\sqrt 2,\ldots,(z_0+z_{r-1})/\sqrt 2)\big\}.
$$
Fix $z_0=1$. Each remaining $z_j$ can be $i$ or $-i$ independently. The equations on its real and imaginary parts are $|z_j|^2=1$ and $|1+z_j|^2=2$, with nonsingular Jacobian at either choice. Thus at least $2^{r-1}\ge K$ distinct phase rays persist on an entire Euclidean neighborhood by the implicit function theorem. Take a plane $U$ there satisfying all the preceding general-position requirements. The set of phase rays is finite and the projectors of any $K$ of them are independent. Furthermore the persisted phases span $U$ since the original sign choices span $U_0$.

Choose a generic positive convex combination $C$ of all these phase projectors. Its rank is $r$, and any other phase decomposition uses only these finitely many rays by positivity. Their affine span has dimension $K-1$ by the common diagonal and the computed vector span. As in Theorem 2, a generic combination has length exactly $K$.

Finally $s=b$. Write $C=AA^*$ with $A$ of full column rank and rows $a_i$. Then $C\odot\bar C$ is the Gram matrix of $a_i^*a_i$. Their $b-1$ differences from the last one are independent by independence of the forms in (1) with bases $A,\bar A$. No nontrivial linear relation among all $b$ is possible because their traces are one. This verifies saturation of the refined bound. The unrestricted growth upper bound $N\le r^2$ also follows directly by Carathéodory on the Choi support.

## Scope

The results use the real or complex fields as explicitly indicated. No independent priority claim is made. [Check.py](Check.py) checks finite algebraic identities and small section examples, without certifying genericity, monodromy or the cited lensing theorem.
