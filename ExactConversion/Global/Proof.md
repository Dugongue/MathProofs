# Sparse failures of rational surjectivity and maximum tensor rank

## 1. Results and arithmetic inputs

Let $W\subseteq\mathbf N$ be any computably enumerable set, with $0\in\mathbf N$. The index is $e\in\mathbf N$. All formats and formulas below can be fixed once $W$ and a representation have been chosen. In particular choose $W$ complete among computably enumerable sets to get the decision results.

**The projective result.** Subject to [Sun, Theorem 1.1](https://hexagonmath.org/2612.01987v1) and [Sun–Xie, Theorem 1.1](https://hexagonmath.org/2612.00568v1), there is a smooth projective morphism over an open of $\mathbf A^1_e\times\mathbf A^4_x$ containing every rational point of that base. Every geometric fiber is a disjoint union of 31 smooth integral surfaces. At rational parameters these consist of four K3 surfaces, 26 quadrics and a Châtelet surface. Every rational fiber has points over all completions of $\mathbf Q$. Yet
$$
 e\in W\quad\Longleftrightarrow\quad
 \text{some }x\in\mathbf Q^4\text{ has a fiber without rational points}.
$$
There is also a flat projective realization with geometrically integral threefold fibers, all rational points in their smooth loci, and the same rational image. These threefolds may be singular. A separate smooth affine realization has geometrically integral threefold fibers.

**The tensor result.** Without any recent preprint assumption there is an affine family of order-three integral tensors
$$
 T(e,x)=T_0+eD_0+\sum_{i=1}^{d}x_i D_i,\qquad d=9,
$$
whose coefficient matrices in one specified slice vary in just one row, by one separate coordinate per parameter. The family has the following properties for an integer $r>1$.

* Every specialization has flattening rank $r$. The tensor rank is $r$ or $r+1$. Over every completion of $\mathbf Q$ it is $r$ everywhere, even for local parameters. The same holds over $\mathbf Z_p$ and every $\mathbf Z/m$ with $m>1$ for parameters in those rings.
* At rational $(e,x)$ in this arithmetic construction the higher rank is a polynomial-time predicate in the input bit length. For $e\in\mathbf N$ it occurs only on an explicitly prescribed subset of $\mathbf Z^d$. Its occurrence **somewhere** at fixed $e$ is equivalent to $e\in W$. The maximum is unchanged if the affine flat is replaced by its linear span.
* In the integral realization the pointwise ranks over $\mathbf Z$ and $\mathbf Q$ agree on all integral inputs, and the maximum over integral parameters agrees with the rational maximum.

Assuming Sun–Xie one can take $d=4$. Assuming also Sun, a rational-rank construction needs just three original witness coordinates in the normalized rank-one chart, with other coordinates determined by polynomial evaluation. The integral synchronization is a separate construction with extra witnesses. Under a different hypothesis, [Bhargava–Burungale on existential definability of the integers](https://arxiv.org/abs/2611.16130v2), even maximum rank on an affine **line** with a single free tensor entry reaches the second level of the arithmetical hierarchy (§7).

These are deductions from specified inputs. Neither the general four-parameter rational sentence of Sun's Corollary 1.1 nor the basic tensor conversion is claimed here as a new result. For related antecedents see [Poonen on deciding rational surjectivity in families](https://arxiv.org/abs/math/0703907), [Shitov on tensor rank](https://arxiv.org/abs/1611.01559) and [Schaefer–Štefankovič on field complexity](https://arxiv.org/abs/1612.04338). The simultaneous restrictions on geometry, local behavior and the varying tensor entries are important.

## 2. The arithmetic exceptional set

Use a fixed integral polynomial $F$ with
$$
 e\in W\iff\exists x\in\mathbf Z^{d-1}\times\mathbf N,\quad F(e,x)=0.
$$
For $d=9$ this is the Davis–Putnam–Robinson–Matiyasevich theorem and the nine-unknown theorem, including its [mixed-sign form](https://isa-afp.org/browser_info/current/AFP/Diophantine_Universal_Pairs/Nine_Unknowns_N_Z.html). For $d=4$ use Sun–Xie, equation (1.1). The exact mixed-domain statement is spelled out in [their proof on page 64](https://hexagonmath.org/pdf/2612.00568v1#page=64).

Write $B_e$ for the subset of $\mathbf Q^d$ given by those exact exceptional conditions. At arbitrary rational inputs one tests membership by checking integrality and the last sign and evaluating the fixed polynomial. Arithmetic on a bounded number of products of fixed degree has polynomial bit cost.

For the three-witness version use Sun's factors. Write
$$
 \begin{aligned}
 M&=31255,\qquad A=95/48+6(u^2-M^2t^2),\qquad B=-7+114v^2,\\
 P&=48^2(w^2+A(A-1)B(B-1)),\\
 L_2&=u^2+v^2+w^2-7-8t^2,\\
 L_q&=l_qu^2+qv^2+l_qqw^2-(q-1+qt^2),\\
 H&=P L_2\prod_{q=3,5,7,19,47}L_q ,
 \end{aligned}
$$
where $l_5=2$ and the others equal one. Assume the assertion that a rational $t$ admits a rational zero of $H$ precisely off $\mathbf Z$. Set $D=u^2+v^2+w^2$ and $s(t)=2t^3+1$. Then
$$
 G=(F(e,x)u-1)(D+s(x_d))(D+2s(x_d))\prod_{i=1}^d H(x_i,u,v,w).
$$
Its degree in $(u,v,w)$ is at most $20d+5$. Its rational zero set projects exactly to the complement of $B_e$. Indeed on integral last coordinates $s$ is negative exactly for negative inputs. One of any positive rational number and its double is a sum of three rational squares by clearing square denominators and using Legendre's theorem. The sign shift ensures $s(t)\ne0$ at every rational $t$, which will keep the projective quadrics smooth.

**Local coverage.** Independently of Sun's assertion, $G$ has a solution at every tuple over each completion, and over each $\mathbf Z_p$ for integral parameters. Over the reals use $L_2$. At odd $p$, the sum of three squares represents every $p$-adic integer primitively. Modulo $p$ every element is a sum of two squares by intersecting two sets of size $(p+1)/2$, so prescribe the third coordinate to be one and lift. At 2 use $L_3$. The form $u^2+3v^2+3w^2$ represents every residue modulo eight with at least one odd coordinate, as is seen from $0,1,4$ for the squares. Adjust the odd coordinate by $2^{n-1}$ to lift from $2^n$ to $2^{n+1}$ for $n\ge3$. Scaling by square denominators gives all local field values. Over $\mathbf Q(\sqrt{-1})$ the split sum of two squares even gives a polynomial solution of $L_2$ in $t$.

For the unconditional larger-witness tensor realization use [Koenigsmann](https://arxiv.org/abs/1011.3424) for the existential test of nonintegrality. Replace inequalities $f\ne0$ by $fz=1$, disjunctions by products and conjunctions by sums of squares over $\mathbf Q$. The same sign and $F$ factors work. Multiply the resulting equation by
$$
 E(z)=(z^2-13)(z^2-17)(z^2-221)
$$
in a fresh variable. It has no rational root, but has an integral root at every prime. At 2 use 17. At 13 use 17, at 17 use 13, and at the other odd primes one of the three units is a square. There is also a real root. This ensures the same local coverage with no preprint assumption.

## 3. Making this a projective surface test

Here and in §4 take $d=4$ with both Sun inputs. The six factors $L_q$ per coordinate homogenize to smooth projective quadrics at all rational parameters. No rational points are added at infinity since their ternary parts are positive definite. The same statements hold for the two sign quadrics. The local argument of §2 already uses only these projective components.

For $P$ take the double cover of $\mathbf P^1_u\times\mathbf P^1_v$ given by
$$
 w^2=A(A-1)B(1-B),
$$
using the degree-four homogenizations in each coordinate and $w$ in $\mathcal O(2,2)$. At rational $t$ both quartics have four distinct roots. Indeed a repeated root of the first requires $M^2t^2=95/288$ or $47/288$, impossible by the 2-adic valuation $-5$. The second has roots at $v^2=7/114,4/57$, neither a rational square. The branch lines meet in a grid of sixteen ordinary crossings. Blow up the base at the grid, and subtract twice the exceptional divisor from the pulled-back branch divisor. The strict branch lines are now smooth and disjoint. Taking the double cover with half-branch bundle the pullback of $\mathcal O(2,2)$ minus the exceptional divisor gives a smooth projective K3 surface. Indeed the half-branch bundle is the anticanonical bundle of the blown-up base, so the canonical bundle upstairs is trivial. The pushforward of the structure sheaf is the sum of the structure and canonical sheaves downstairs, giving zero first cohomology by rationality and duality. The branch has multiplicity one, giving geometric integrality. These operations work relatively on the open of simple roots. The grid has no rational points, so the blowup introduces no rational witnesses there.

**Boundary audit.** For the desired image we only need to exclude boundary points when $t$ is an integer. At $v=\infty$ and $u$ finite we would need $-A(A-1)$ square. At 3 the valuation of $A$ is always negative and odd. Indeed the constant term in $u$ has valuation $-1$, while $6u^2$ has odd valuation when nonzero. In the tie, $3A\equiv 2+2(3u)^2\equiv1\bmod 3$. Hence $A(A-1)$ is a nonzero local square and its negative is not. At the double infinity the leading coefficient is a negative square.

At $u=\infty$ and $v$ finite we would need $B(1-B)$ square. This is impossible even independently of $t$. Here are details using Hilbert reciprocity for $(6,B)$, with the standard [local symbol rules](https://www.imo.universite-paris-saclay.fr/~jean-louis.colliot-thelene/07Poonen.pdf#page=3). Neither $B$ nor $1-B$ vanishes rationally.

* At 3, a pole of $v$ gives a pole of $B$ and $B(1-B)$ has class $-1$, impossible. Otherwise $B\equiv2\bmod 3$, giving symbol $-1$.
* At 2, valuation of $v$ at most $-2$ makes $B^{-1}$ divisible by eight and the product has class $-1$. At valuation $-1$, $2B\equiv3\bmod 8$ and $4B(1-B)\equiv5\bmod 8$. At valuation zero, $1-B$ has valuation one and $B$ is odd. All three cases are impossible. Otherwise $B\equiv1\bmod 8$ is a square.
* At 19, $6\equiv5^2\bmod 19$. At other odd primes away from 3 and 19, a pole of $B$ has even order and a zero of odd order contradicts the square condition. The symbol is one in each case. The real symbol is one.

The unique negative symbol contradicts reciprocity. Thus compactification introduces no failure of the required test.

Finally replace $F(e,x)u=1$ by the family in [Poonen, Proposition 7.2 and its proof](https://www.imo.universite-paris-saclay.fr/~jean-louis.colliot-thelene/07Poonen.pdf#page=9), pulled back by the projective parameter $[1:F(e,x)]$. Its Châtelet fibers are smooth and geometrically integral over all rational parameters, with rational points precisely away from $\infty=[1:0]$. The construction by a pencil of binary quartics also permits deleting the closed locus of nonsmooth quartics. This deletes no rational parameters by the choice of the base change in that proof. In particular we use the family of surfaces itself, without resolving unrelated singular fibers.

Take the disjoint union of the $4(6+1)+2+1$ families, on the common open. The image over $\mathbf Q$ is exactly the complement of $B_e$ and all rational fibers are locally soluble. This proves the projective surface assertion. The same proof with $d=9$ needs only Sun's three-witness input among the two recent inputs.

## 4. A geometrically integral projective test in relative dimension three

We show that the disjunction can be implemented without disconnected fibers. The argument permits singularities away from the rational points. Work on a possibly smaller open of parameters, still containing **all** rational parameters.

### One common ambient threefold for the tests

Let $Y=\mathbf P^1\times S$, with $S$ the blowup of $\mathbf P^2$ at $[1:0:0]$ and $[0:1:0]$. It maps both to $\mathbf P^1\times\mathbf P^2$ and to $(\mathbf P^1)^3$, by using $[a:b:c]\mapsto([a:c],[b:c])$ on $S$ in the latter case. Both maps are surjective on field points over every extension. For the latter map use the affine chart, the exceptional lines at a single infinity or the strict transform of $c=0$ at the double infinity.

Each of the 31 tests can be given by one nonzero section of a fixed line bundle on a common smooth model of $Y$, varying algebraically with the parameters, with the correct rational existence test. Here and below we only need the union of the tests to have the asserted image.

* For the double cover use $(\mathbf P^1)^3$, with coordinates $U,V,[a:b]$. Use the equation
$$
 a^2(U_0^2+U_1^2)^2(V_0^2+V_1^2)^2=b^2 f_t(U)g(V),
$$
where $f_t,g$ are the homogenized quartics. This just trivializes the square-root coordinate at every rational point. No denominator vanishes there, and the boundary audit applies.
* For each quadric we will use its defining homogeneous equation on $\mathbf P^3$ via one further fixed blowup construction below.
* For the Châtelet test the binary quartic $Q$ and norm coefficient $a_0$ from Poonen's construction give on $\mathbf P^1\times\mathbf P^2$ the equation
$$
 (s^2+t^2)^2(y^2-a_0 z^2)=Q(s,t)c^2.
$$
The square factor trivializes the twisted projective bundle at rational points. The coefficients of the pencil after pullback can be taken as polynomials by taking homogeneous coordinates for the parameter map of $\mathbf P^1$, evaluated at $[1:F]$.

For the common blowup used for the quadrics, resolve the birational map $\mathbf P^1\times\mathbf P^2\dashrightarrow\mathbf P^3$ given by $[s:t],[a:b:c]\mapsto[sc:ta:tb:tc]$, and its composition with $Y\to\mathbf P^1\times\mathbf P^2$, by a projective smooth resolution in characteristic zero. Call the resulting smooth projective threefold $Y'$ and pull all sections back there. All the relevant proper birational morphisms onto smooth targets are surjective on points over every infinite extension field. For a direct proof, at a given field point of the smooth target take a formal arc through it with generic point in the isomorphism open. In formal parameters take a line avoiding the initial form of a nonzero equation vanishing on the complement. Lift the generic point and use properness. This applies to $Y'\to\mathbf P^3$ and $Y'\to Y$. In particular the original quadric test works over every completion, which will matter below.

### Interpolation over a curve

Choose a fixed smooth projective geometrically integral curve $C$ with at least 31 rational points, all known and finite in number. For example take a smooth complete intersection through 31 chosen rational points of $E^3$ for $E:y^2=x^3-x$, avoiding the remaining rational points. The curve $E$ has just the point at infinity and the three points at $y=0$, by [Fermat's theorem on the area of a rational right triangle](https://math.berkeley.edu/~ltomczak/notes/Lent2023/EC_Notes.pdf). A point with $y\ne0$ would give legs $|(x^2-1)/y|,|2x/y|$ and area one. For the complete intersection use two sufficiently high very ample multiples. Each linear system through the finite set separates first derivatives there and has no other base points. Bertini gives smoothness away from the set, and independent differentials there are an open condition. Successive smooth ample divisors are geometrically connected by the connectedness theorem, hence geometrically integral. The choices are possible over $\mathbf Q$ by density in the parameter spaces.

Associate one test to each rational label of $C$. Denote its section on $Y'$ by $\sigma_i$ in the line bundle $M_i$. For a fixed very ample $L$ and sufficiently large $n$, take rational generators $\tau_{ij}$ of $L^n\otimes M_i^{-1}$ and generators $\eta_j$ of $L^n$. Use sections of $L^{2n}$
$$
 A_i=\sigma_i^2\sum_j\tau_{ij}^2,\qquad A_*=\sum_j\eta_j^2.
$$
At rational points the first has the same zeros as the test and the second never vanishes. Each $A_i$ is a nonzero section on every geometric parameter fiber, after deleting the closed coefficient-vanishing loci if necessary. The sum of squares of a generating system is not identically zero since $Y'$ has rational points. The linear span of all parameter values of the $A_i$ has bounded dimension independent of $n$, since each $\sigma_i$ belongs to a fixed finite dimensional space and multiplication by its chosen sum of squares is linear on the span of its squares.

Fix also one nonrational closed point of $C$. Interpolate a section of $N\boxtimes L^{2n}$ on $C\times Y'$, where $N$ is sufficiently ample. Prescribe value $A_i$ and first derivative $A_*$ at each rational label in fixed local coordinates and trivializations. At the extra point prescribe a fixed smooth geometrically integral divisor section by Bertini. Interpolation uses the surjectivity of evaluation at a fixed finite subscheme for sufficiently positive $N$, so it can be linear in the given data. Ensure the section is never identically zero on a slice over $C$ as follows. Choose two independent directions modulo the span of all prescribed coefficient vectors, possible for large $n$ by the bound above. Add in these directions two sections of $N$ vanishing on the prescribed jets and with no other common zero. Indeed after subtracting that finite divisor the bundle is globally generated and a second section can avoid the finite zero set of a first one.

The zero locus is projective and flat over the parameters, by the fiberwise effective Cartier divisor criterion. Each geometric parameter fiber is itself flat over the curve by the same criterion. Its geometric generic fiber over the curve is integral by openness of geometric integrality in proper flat families and the extra smooth integral slice. The entire threefold is geometrically integral since flatness over the smooth integral curve embeds its affine coordinate rings over affine opens of the curve into their generic localizations. Every rational point lies over one of the rational labels. There the prescribed derivative is nonzero, so every rational point is smooth in its fiber. Conversely every rational test solution supplies a rational point. Local points at all completions come from the quadric labels, since $\sigma_i=0$ always implies $A_i=0$.

Each individual resolution that is an isomorphism on the smooth locus therefore has the same rational existence test. There are also local points in the smooth locus at every completion for rational parameters. Indeed use the explicit $L_2$ or $L_3$ quadric of §2. On the open where the birational morphism to $\mathbf P^3$ is an isomorphism, the smooth quadric has real points, and these are Zariski dense. Here we use that the exceptional image has codimension at least two since the target is smooth. Hence $A_*$ is not identically zero on the strict transform, by real positivity. At any completion where the quadric has a point, it is rational over that field by projection from a smooth point, so one can choose a local point in that open with $A_*\ne0$. The derivative test applies again.

### A direct smooth affine alternative

For the three-witness polynomial $G$ of §2 take the hypersurface
$$
 s^3-s=G^2,\qquad (3s^2-1)(s-1)(s+1)\ne0 .
$$
This is smooth over the base by the partial derivative in $s$. Its rational witnesses correspond exactly to $G=0$ with $s=0$ by the same elliptic curve $E$. Every geometric fiber is integral. Indeed $G$ stays nonconstant at each specialization by its $L_2$ factor and the other factors are nonzero polynomials. A root of the cubic over the rational function field of the witness coordinates would give a nonconstant rational map from affine space to $E$ by the $G$ coordinate. Restrict to a general line in characteristic zero, extend by properness and contradict Riemann–Hurwitz. Irreducibility over the fraction field implies irreducibility over the polynomial ring by monicity. The principal open is nonempty since $G$ takes value zero geometrically. With the three-witness polynomial this gives the asserted smooth threefolds. Local points likewise use $s=0$.

## 5. A tensor with just one varying row

We give the construction so that the arithmetic comparison can be checked independently. Quadraticize any fixed integral system by introducing one variable per gate of a polynomial evaluation circuit. Include $e,x_1,\ldots,x_d$ as separate gate variables tied to their parameter values by separate linear equations $z_i-p_i=0$. Thus each parameter occurs in exactly one constant coefficient. The gate scheme is isomorphic to the initial scheme over the parameter ring, as all new coordinates are forced by polynomial substitution.

With $n$ variables use $I=\{b,1,\ldots,n\}$, where $b$ is the unit coordinate. Form bilinear equations $B_h$ by replacing $1,z_i,z_i z_j$ by $X_bY_b,X_iY_b,X_iY_j$, and include the $n$ ties $X_iY_b-X_bY_i$. Write $b_{hij}$ for their coefficients and $m$ for the total number of equations. Add distinguished index $0$ and slack indices $s_h$ on both sides. In the square matrices of size $n+m+2$ impose
$$
 M_{0b}=M_{b0}=M_{00},\quad M_{s_h0}=M_{0s_h}=0,\quad
 M_{s_hs_h}=-\sum_{i,j\in I} b_{hij}M_{ij}.
$$
These equations give a split free space $K$ over any coefficient ring. On the rank-one chart $M_{00}=1$ the minors through that position give $M_{ij}=M_{i0}M_{0j}$, the slack factors vanish and the ties identify the variable coordinates. This is precisely the original solution scheme, including the unique gate values.

Use the following matrices as slices of a tensor. For $K_0$ cut by $M_{00}=0$ take the units $E_{0i},E_{i0}$ for $1\le i\le n$, all units on the block away from 0 with at least one slack index except the slack diagonals, and
$$
 P_{ij}=\left(e_i+\sum_h e_{s_h}\right)
 \left(e_j-\sum_h b_{hij}e_{s_h}\right)^{T}\qquad(i,j\in I).
$$
These outer products form a basis by first clearing the ordinary $I$-block and then the remaining free entries. Finally take $D=E_{00}+E_{0b}+E_{b0}$ of rank two. This is a basis of $K$ of size
$$
 r=1+2n+(n+1+m)^2-m.
$$
The flattened slice columns have a left inverse. This gives the rank lower bound $r$ over fields and, by reduction to a residue field, every nonzero commutative ring with identity. The upper bound $r+1$ follows by splitting $D$. A solution of the original system gives a replacement of $D$ by an outer product differing by an element of $K_0$. This gives tensor rank $r$ over that ring. Conversely over a field a decomposition of length $r$ forces the $r$ products to span $K$, so at least one normalizes to the chart and recovers a solution.

All parameters vary only in $P_{bb}$, with identical left factor $e_b+\sum_h e_{s_h}$ and different slack entries of the right factor. A fixed integral elementary row change subtracts row $b$ from every slack row. The variable entries are now single, distinct coordinates in one row of one slice, with coefficient one. The chart is read before this change of basis. Any nonzero linear combination of the parameter directions is pure. Therefore on the linear span of an affine flat at fixed $e$ all new directions at infinity have rank one. Everywhere else divide by the nonzero coefficient of $T(e,0)$ to recover the original affine test over the field.

Applying this to §2 proves the rational-rank statements with the stated parameter dimensions. The local solutions supplied there give the full local-rank assertions by the gate construction, reduction and the Chinese remainder theorem, assembling corresponding factors of the $r$ summands. The rank at a rational input is $r+1$ exactly on $B_e$, including when the tests are viewed on the full affine parameter family. There can be no computable bound in the bit length of $e$ on the least height of a higher-rank point whenever one exists for a nonrecursive $W$. Otherwise finite search with the pointwise test would decide $W$.

## 6. Synchronizing rational and integral rank

This strengthening uses an extra equation with the intersective polynomial $E$ from §2. It works for **any** integral polynomial system with parameters, not just the preceding one. Homogenize in the witness variables using common denominator $q$ and numerators $p_i$. Add
$$
 qv=E(z).
$$
Retain the original parameters as coefficients, and only then introduce the gates and parameter equations of §5.

For rational inputs a rational solution exists exactly when it did originally. Indeed $E$ has no rational root, forcing $q\ne0$, and conversely take $q=1$. At integral inputs any rational solution now has an **integral** representative in the enlarged system. Write it with positive common denominator $q$ and integer numerators, choose an integer $z$ with $E(z)\equiv0\bmod q$ using local roots and the Chinese remainder theorem, and set $v=E(z)/q$. Conversely an integral solution gives a rational one. Over every completion or $\mathbf Z_p$ that already had a witness, take $q=1$. Therefore the tensor of the enlarged system has equal integral and rational ranks at all integral parameters, by the one-term gap and scalar extension. This does not require extracting a unit coordinate from a general integral decomposition.

The high-rank set for fixed $e\in\mathbf N$ is contained in the integral lattice, so both maxima agree. Here the comparison over $\mathbf Z$ concerns affine parameters. The linear-span assertion of §5 concerns fields.

## 7. A universal rank table on lines under a separate arithmetic hypothesis

Assume the Diophantine definition of $\mathbf Z$ in $\mathbf Q$ in [Bhargava–Burungale](https://arxiv.org/abs/2611.16130v2). Then there are fixed tensors $T_0,D_0,D_1$ with $D_0,D_1$ two coordinate units sharing two factors for which
$$
 \{t\in\mathbf Q : \operatorname{rank}_{\mathbf Q}(T_0+eD_0+tD_1)=r\}
$$
as $e$ ranges over $\mathbf N$ enumerates **exactly all computably enumerable subsets of $\mathbf Q$**. All ranks are $r$ or $r+1$ and the full local conclusions of §1 hold. Consequently the property that the maximum on this rational line is $r$ is $\Pi^0_2$-complete. The property that it is $r+1$ is $\Sigma^0_2$-complete. The same applies on the two-dimensional rational linear span. The decidable pointwise assertion of §2 belongs to the earlier construction and is not imposed here.

Indeed use a universal computably enumerable relation for rational outputs of enumerating machines, encoded by signed integer numerators and positive denominators. By the Davis–Putnam–Robinson–Matiyasevich theorem it is Diophantine over the integers, using sums of four squares to express nonnegativity. Impose the assumed existential definition on the integer variables and tie the output $t$ by cross multiplication. Multiply the combined rational test by the factor $E$ as in §2 to guarantee all local points without changing rational feasibility. Apply §§5–6. Conversely a rank upper bound has enumerable rational decomposition certificates. The universal upper-bound condition has one universal quantifier over rational inputs and one existential certificate block. For hardness, from any decidable relation $R(e,n,k)$ produce a program enumerating the $n$th rational in a fixed computable bijective list as soon as some $k$ satisfies $R(e,n,k)$. The list is exhausted exactly for $\forall n\,\exists k\,R(e,n,k)$. Complementing gives the other claim.

The integral affine-line maximum has the same completeness under this assumption, by the same proof enumerating integer outputs. The synchronization ensures equality at each integral specialization. These are maximum-rank problems with a fixed gap. They imply no corresponding hardness for ranks over algebraically closed fields.
