# Polynomial-time extension for primitive Postnikov data and an exact cup-power dichotomy

A torsion Postnikov invariant can make a rationally split extension problem NP-complete, even for a finite rationally contractible target. In an explicit family the distinction is exactly whether the invariant is primitive under addition. The tractability theorem applies more generally to simultaneous primitive invariants over a product of Eilenberg–Mac Lane spaces.

## 1. A polynomial-time relative algorithm

**Theorem 1.** Fix $D$, finite collections of finitely generated abelian groups $A_j,C_\ell$, integers $n_j\ge2$ and $t_\ell\ge 2$, and
$$
B=\prod_j K(A_j,n_j),\qquad
P=\operatorname{hofib}\!\left(B\xrightarrow{\kappa}
                           \prod_\ell K(C_\ell,t_\ell)\right).
$$
Suppose each class $\kappa_\ell\in H^{t_\ell}(B;C_\ell)$ is primitive under addition on $B$, and its component in cohomology with coefficients in the free summand of $C_\ell$ is torsion. Let $Y$ be a fixed finite simplicial complex admitting a $D$-connected map to $P$. For finite simplicial pairs $(X,A)$ with $\dim X\le D$, deciding whether a prescribed simplicial map $f:A\to Y$ extends has a deterministic polynomial-time algorithm. The algorithm also produces a cochain description of an extension into the displayed homotopy fiber on positive inputs.

The assertion is for fixed target data. It includes any two-stage target with finitely generated first homotopy group and a finite second homotopy group whose sole Postnikov class is primitive. It also covers presentations with simultaneous invariants in different degrees. A fixed bound on the source dimension suffices because only the finite data through that degree enter. For example, degree-two cup powers $u\mapsto u^{p^e}$ with mod-$p$ coefficients are primitive by Frobenius, even when the obstruction dimension is arbitrarily far outside the stable range for simply connected targets. [Standard stable range, Čadek–Krčál–Matoušek–Vokřínek–Wagner](https://arxiv.org/abs/1211.3093) · [Manin, §1.3](https://arxiv.org/html/2007.10632v3#S1.SS3)

### Finite evaluation of the classes

Write $A_j=L_j\oplus T_j$ with $L_j$ free and $T_j$ finite. The finite-coefficient congruence descent proof applies to the map
$$
r_m:B\longrightarrow B_m=\prod_j K(L_j/mL_j\oplus T_j,n_j).
$$
Indeed its fiber is the product of the free-lattice Eilenberg–Mac Lane spaces, multiplication by $m'/m$ gives the map of these fibers under refinement, and the finite-coefficient Serre spectral sequence argument below applies. The fixed torsion factors cause no change. Thus for every class with finite coefficients there is a representative pulled back strictly from a cocycle on some degreewise finite $B_m$. Since there are finitely many classes in use, choose one common modulus.

Here is a direct verification of the finite-coefficient step. Let $K=\prod_jK(L_j,n_j)$ be the common fiber. For a prime $p$, the pullback by multiplication by $p^e$ on $H^*(K;\mathbb F_p)$ is the convolution power of the identity for the Hopf algebra induced by addition. Write the identity as the convolution unit plus the map killing degree zero. Intermediate binomial coefficients vanish, and the remaining reduced term has $p^e$ positive-degree factors. It vanishes in positive degrees below $p^e$. A filtration of a finite coefficient group by prime cyclic quotients and the coefficient long exact sequences give a multiplier killing its reduced cohomology through any fixed positive degree. In the colimit of the first-quadrant Serre spectral sequences for $K\to B\to B_m$, every positive fiber row is therefore killed under refinement. The row of degree zero survives and the abutment stays $H^*(B;M)$, for any fixed finite coefficient group $M$. This proves surjectivity of the finite-table pullbacks in every fixed degree.

For a free coefficient summand $F\subset C_\ell$, suppose $N\kappa_{\ell,F}=0$. The coefficient exact sequence $0\to F\xrightarrow{N}F\to F/NF\to0$ represents $\kappa_{\ell,F}$ as the Bockstein of a class with coefficients in $F/NF$. Descend this finite class first, taking a normalized representative $b$ on $B_m$. A normalized integral lift $\widetilde b$ of its values gives the cocycle $\delta\widetilde b/N$. This cocycle is still pulled back from $B_m$. Combining with the finite summand produces a fixed normalized cocycle $k_\ell$ on $B$, with constant-size lookup data in the degrees used by the algorithm. A map into the simplicial cocycle model of $B$ is given by its tuple of cocycles. Evaluate $k_\ell$ on each simplex by first reducing the relevant coordinates modulo $m$.

Use as a simplicial model of $P$ the pullback along $k$ of the contractible cochain fibrations $C^{t_\ell-1}\xrightarrow{\delta} Z^{t_\ell}$. Choose the fixed comparison $Y\to P$ as a simplicial map into this Kan model. Its values on the simplices of $Y$ are fixed constants and can be built into the algorithm. This records both the base cocycles and the lift cochains of the prescribed map. Relative lifting across the $D$-connected comparison shows that an extension to this model exists precisely when an extension to $Y$ exists. One can first use the mapping-path fibration to obtain a lift relative to $A$, then use homotopy extension to enforce pointwise agreement when needed. The complexity claim is for the decision and for the cochain witness into the homotopy fiber.

### The relative obstruction is affine

On the base $B$, solve for any tuple $b_0$ of cocycles extending the prescribed tuple $b_A$. This is linear with coefficients in fixed finitely generated abelian groups. If no $b_0$ exists, stop. Otherwise all possible base cocycles have the form $b_0+z$, with $z$ in the finitely generated group $Z=\prod_j Z^{n_j}(X,A;A_j)$ of relative cocycles. For each $\ell$, let $w_{A,\ell}$ be the prescribed lift cochain, so that $\delta w_{A,\ell}=k_\ell(b_A)$, and choose any cochain extension $\widetilde w_{A,\ell}$ to $X$. The $\ell$-th obstruction is
$$
o_\ell(b)=[k_\ell(b)-\delta\widetilde w_{A,\ell}]
                 \ \in H^{t_\ell}(X,A;C_\ell).
$$
There is a lift extending the prescribed data exactly when all these relative classes vanish.

Absolute primitivity implies additivity in this relative formula. Let $W=(B\times *)\cup(*\times B)$ and let $\mu$ be addition. The difference
$$
\mu^*k_\ell-\operatorname{pr}_1^*k_\ell-\operatorname{pr}_2^*k_\ell
$$
is literally zero on $W$, since the cochains are normalized and both unit maps are strict. It is a coboundary in absolute cohomology by primitivity. The map $H^{t_\ell-1}(B\times B;C_\ell)\to H^{t_\ell-1}(W;C_\ell)$ is surjective by summing the two projection pullbacks, so the absolute-zero relative class is zero in $H^{t_\ell}(B\times B,W;C_\ell)$. Its primitive can thus be chosen zero on both axes. Pull back along $(b_0,z):(X,A)\to(B\times B,W)$ to obtain
$$
o_\ell(b_0+z)=o_\ell(b_0)+[k_\ell(z)].
$$
The same reasoning for two relative cocycles shows $z\mapsto[k_\ell(z)]$ is a group homomorphism. In particular the same coefficients in a combination of generators of $Z$ must be used in every obstruction equation.

Use Smith or Hermite normal form to find a polynomial-bit generating set $z_1,\dots,z_s$ of $Z$. Compute $k_\ell(z_i)$ using the fixed table for each $i,\ell$. The remaining test asks for integers $\lambda_i$ and relative cochains $c_\ell$ satisfying
$$
k_\ell(b_0)-\delta\widetilde w_{A,\ell}
         +\sum_i\lambda_i k_\ell(z_i)=\delta c_\ell.
$$
These are simultaneous linear integer equations with fixed coefficient-group relations, so they are polynomial-time decidable by normal form. Integer lattice projection introduces only polynomial-size generators. One direct method presents the group of cochains using integer coordinates and fixed cyclic relations, obtains the integer kernel with slack variables, and projects its generators to cochain coordinates. Coordinates, right sides and incidence matrices all have polynomial bit length. A solution supplies $b=b_0+\sum_i\lambda_i z_i$; evaluate the literal cocycles $k_\ell(b)$ and solve for the literal lift cochains by another linear system. No target-representative search occurs in this decision procedure. [Polynomial integer matrix normal forms, Kannan–Bachem](https://doi.org/10.1137/0208040)

## 2. An exact complexity distinction for cup powers

Fix a prime $p$, an integer $d\ge2$, and put $D=2d$. Let $B=K(H,2)$, where either $H=\mathbb F_p$ or $H=\mathbb Z$. In the first case let $u\in H^2(B;\mathbb F_p)$ be the fundamental class. In the second let $u$ be the mod-$p$ reduction of the integral fundamental class. Let
$$
P_{p,d,H}=\operatorname{hofib}\bigl(
         K(H,2)\xrightarrow{u^d}K(\mathbb F_p,D)\bigr).
$$

**Theorem 2.** For every fixed finite simplicial target $Y$ with a $D$-connected map to $P_{p,d,H}$, extension on sources of dimension less than $D$ is in P. In dimension at most $D$ it is in P if $d$ is a power of $p$, and NP-complete otherwise. In the hard case the reduction uses simply connected sources with one marked $S^2$ and one fixed prescribed map representing the generator of $\pi_2(Y)=H$.

All the listed Postnikov types admit finite simply connected targets. For $H=\mathbb F_p$, the targets can moreover be chosen rationally contractible. Consequently finite rationally contractible targets can first become NP-complete in arbitrarily high source dimensions. Once such a target is NP-hard, extension is NP-complete for every higher fixed source-dimension bound: its truncated homotopy groups are finite, so a degreewise finite Kan Postnikov model gives an NP certificate in each fixed range. These examples have two nonzero homotopy groups in the relevant Postnikov range.

Projection to $B$ gives the lower-dimensional algorithm because the sole extra homotopy group of $P_{p,d,H}$ is $\pi_{D-1}=\mathbb F_p$. The cup invariant is nonzero, as seen by pullback to $\mathbb CP^d$ along its degree-two generator, reduced modulo $p$ if necessary. The equality $\mu^*u=u\otimes1+1\otimes u$ implies that $u^d$ is primitive if $d$ is a power of $p$. Otherwise some $\binom d a$ with $0<a<d$ is nonzero modulo $p$, since the base-$p$ identity
$$
(1+t)^d=\prod_j(1+t^{p^j})^{d_j}\quad\bmod p
$$
has a nonzero intermediate term whenever the base-$p$ expansion has more than a single unit digit. Theorem 1 proves the positive branch. For every $d$ the invariant is represented literally by the Alexander–Whitney cup power of the mod-$p$ cocycle. A certificate consists of its $D-1$-cochain trivialization and the mod-$p$ degree-two cocycle with prescribed restrictions. For $H=\mathbb Z$ one also tests exact integral cocycle lifting, including the prescribed integral boundary values, by Smith normal form. This gives NP membership.

### Realizing the finite-field equations

Let $a$ have the nonzero binomial coefficient and put $b=d-a$. Use a bouquet with one copy of $\mathbb CP^{d-1}$ per variable, including an anchor $z_*$, and denote the degree-two value on the $i$-th summand by $x_i$. In the case $H=\mathbb Z$, write $x_i$ below for the reduction of its integral coordinate modulo $p$. The $\mathbb CP^1=S^2$ in the anchor is marked and its map into $Y$ is fixed to represent the generator.

The attaching sphere of the top cell of $\mathbb CP^d$ gives a based map $\phi_i:S^{D-1}\to \mathbb CP^{d-1}_i$. For each distinct pair $i,j$ required by an equation, glue the product's proper CW skeleton
$$
(\mathbb CP^{a-1}\times\mathbb CP^b)\cup
(\mathbb CP^a\times\mathbb CP^{b-1})
$$
along its two axes to the standard projective subspaces in the $i$-th and $j$-th summands. The product's top cell gives a based attaching map $\phi_{ij}:S^{D-1}\to K$ into the resulting common lower spine $K$. This spine has dimension $D-2$. Its only degree-two cells are the original projective generators, and no degree-three cells occur, so $H^2(K;H)=\prod_i H$ in these coordinates. In particular the gluing creates no relations between the variables. The space $K$ is simply connected.

Every assignment of coordinates gives a map to $B$ on $K$, with the required anchor restriction, and lifts to $P_{p,d,H}$ uniquely up to homotopy over the base and relative to the anchor. The fiber is $K(\mathbb F_p,D-1)$, and $\dim K=D-2$. The value of the lift on each attaching sphere lies in the canonically identified $\pi_{D-1}(P_{p,d,H})=\mathbb F_p$. With consistent orientations, its values on $\phi_i$ and $\phi_{ij}$ are
$$
x_i^d,\qquad \binom d a\,x_i^a x_j^b.
$$

To verify the identification, apply the relative obstruction to each test complex $Q=\mathbb CP^d$ or $Q=\mathbb CP^a\times\mathbb CP^b$ with its proper skeleton $Q^-$. The base map on $Q^-$ extends uniquely up to relative homotopy because the base is $K(H,2)$ and the missing cell has dimension $D\ge4$. The lift on $Q^-$ determines a relative obstruction, whose image in $H^D(Q;\mathbb F_p)$ is the cup-power class of the extended base map. The map $H^D(Q,Q^-;\mathbb F_p)\to H^D(Q;\mathbb F_p)$ is an isomorphism since $\dim Q^-=D-2$. Evaluating on the top cell therefore gives the displayed expressions. Equivalently, on the top disk this is the usual identification of a failure to extend the lift across the disk with its boundary's class in the fiber's $\pi_{D-1}$. The fibration identifies that group with $\pi_{D-1}(P_{p,d,H})$ because $\pi_D(B)=\pi_{D-1}(B)=0$. Thus the obstruction is an element, not just a nonvanishing test, and the same identification works for every test cell.

For each equation attach one $D$-cell along a based sum of test sphere maps. Evaluating the lift on that sphere adds the individual values in $\pi_{D-1}(P_{p,d,H})$. Coefficients in $\mathbb F_p$ are implemented by fixed degree maps, and the inverse of the binomial coefficient gives the monomial $x_i^a x_j^b$ alone. Constants use the test sphere for the anchor $x_*^d=1$. Thus simultaneous equations built from linear combinations of $x_i^d$ and $x_i^a x_j^b$ are equivalent to extension.

All gadget spines have fixed finite triangulations, with the projective flags and product axes triangulated compatibly. Glue with those common subcomplexes, taking a subdivision to make them full if necessary. Approximate the finitely many types of based test sphere maps simplicially in their fixed targets. Each equation uses a bounded number of summands in the reduction below. A fixed triangulated pinch and degree maps give each sum, and a simplicial mapping cylinder followed by a cone makes its attachment a finite simplicial model of dimension at most $D$, relative to $K$. The finite simplicial set pairs can be converted to simplicial complexes, preserving relative homotopy type and dimension in polynomial time. This realization is polynomial in the formula size. [Čadek and coauthors, Proposition 3.5 and §6](https://arxiv.org/pdf/1302.2370#page=16) The gluing preserves simple connectivity and the anchor inclusion. Cofibration and homotopy extension allow the prescribed anchor map to be held pointwise fixed, rather than only up to homotopy. The $D$-connected comparison then transfers the result to $Y$.

### Boolean variables and one-in-three clauses

For every Boolean variable use a pair $x,y$ and impose
$$
x^a y^b=0,\qquad x^d+y^d=1.
$$
Exactly one is nonzero, and its $d$-th power equals one. Conversely either Boolean value has a representative with coordinates $0,1$. For a positive one-in-three clause on three variables, force the sum of their $x^d$'s to be one and enforce pairwise product-zero tests $x_i^a x_j^b=0$. The latter excludes any two nonzero choices over all prime fields, including characteristic two. Repeated variables in a clause can be replaced with fresh copies and equal $d$-th power constraints. Thus a satisfying Boolean assignment exists exactly when the assembled marking extends. [Schaefer, One-in-Three Satisfiability](https://doi.org/10.1145/800133.804350)

### Finite rationally contractible realizations

These simply connected Postnikov pieces have finite-type CW models. Here this also follows by taking a finite-type CW model of $K(H,2)$ and the finite-type fiber $K(\mathbb F_p,D-1)$, building the total space up to homotopy over the cells of the base. The finite $D$-skeleton $K_0$ maps $D$-connectedly to the full model. Finite CW models can be replaced by homotopy-equivalent finite simplicial complexes, by simplicial mapping-cylinder replacement of the finite list of cell attaching maps.

When $H=\mathbb F_p$, $\pi_i(K_0)$ is finite for $i<D$. Rational Hurewicz gives $H_i(K_0;\mathbb Q)=0$ in positive degrees below $D$ and identifies $\pi_D(K_0)\otimes\mathbb Q$ with $H_D(K_0;\mathbb Q)$. Choose sphere representatives of a rational basis in the latter and attach one $(D+1)$-cell along each. The rational relative homology sequence shows that the new space has zero reduced rational homology: the new boundary map onto $H_D(K_0;\mathbb Q)$ is an isomorphism. A simply connected rationally acyclic space is rationally contractible. The map to $P_{p,d,H}$ extends over the new cells because $\pi_D(P_{p,d,H})=0$, retaining the needed $D$-connectivity. This uses only existence of one fixed target for each pair $(p,d)$.

## 3. Two nonzero invariants with the same groups and the same dimension

**Corollary.** For every prime $p$ and $q=p^e\ge2$, there exist two finite rationally contractible targets with the same homotopy groups through degree $2q-1$, namely $\mathbb F_p^2$ in degree two, $\mathbb F_p$ in degree $2q-1$, and zero otherwise in this range. Both have nonzero Postnikov invariant. One has polynomial-time extension through source dimension $2q$, and the other has NP-complete extension in dimension $2q$.

Use base $K(\mathbb F_p^2,2)$ with fundamental components $x,y$. The primitive choice $x^q$ gives P by Theorem 1. For the other choose $\kappa=x^{q-1}y$. The same projective-cell construction applies with a vector $v=(a,b)\in\mathbb F_p^2$ on each variable summand. If two projective factors carry vectors $v=(a,b)$ and $w=(A,B)$, evaluate the top cup coefficient by substituting
$$
(x,y)=(at+As,\ bt+Bs).
$$
Here $t,s$ denote the two projective generators. Realize three fixed vector anchors $(1,0),(1,1),(0,1)$ by a fixed wedge of marked $2$-spheres.

The coefficient of $t s^{q-1}$ against the first anchor equals $b$; against the second it equals $b-a$, because $q-1=-1$ in $\mathbb F_p$. Thus attaching spheres and their sums can enforce arbitrary linear equations using the coordinates of the vectors. For $v=(a,0)$ and $w=(0,B)$, the coefficient of $t^{q-1}s$ is $a^{q-1}B$. In particular the anchor $w=(0,1)$ yields $a^{q-1}$. Enforce $a=a^{q-1}$ on each vector of the first type. Since $q-1$ is divisible by $p-1$, a nonzero $a$ has $a^{q-1}=1$; this enforces Boolean values. Introduce one vector $(0,B)$ with $B=a$ for each Boolean variable. The mixed coefficients now implement pairwise product-zero tests, and the linear coefficients implement the sum-one condition of each clause. This again reduces positive one-in-three satisfiability and uses a fixed finite number of anchor marks. The invariant is nonzero by pulling it back to the product of two infinite complex projective spaces via coefficient reduction. NP membership uses its literal cup cochain, and the same rationally acyclic caps produce finite targets. Together with the primitive example this comparison keeps the first Postnikov groups, rational type, dimension and nonvanishing of the invariant fixed.

## 4. Arbitrary cyclic coefficients

**Theorem 3.** Fix $m\ge2$, $d\ge2$, $\lambda\in\mathbb Z/m$, and let $u$ be the fundamental mod-$m$ class of $K(H,2)$, where $H=\mathbb Z/m$ or $\mathbb Z$. In the integral case take $u$ by coefficient reduction. For the homotopy fiber of $\lambda u^d:K(H,2)\to K(\mathbb Z/m,2d)$, or any fixed finite target comparing $2d$-connectedly to it, extension through source dimension $2d$ is in P if
$$
m_0=\frac{m}{\gcd(m,\lambda)}
$$
is $1$ or is a prime $p$ with $d$ a power of $p$. In every other case it is NP-complete, with the same simply connected source and fixed single-sphere marking as in Theorem 2. Below $2d$ the linear algorithm applies in every case. The finite targets can be chosen rationally contractible for $H=\mathbb Z/m$.

To check primitivity, expand $\lambda (u_1+u_2)^d-\lambda u_1^d-\lambda u_2^d$. All intervening coefficients vanish in $\mathbb Z/m$ precisely when $m_0$ divides every $\binom d a$ for $0<a<d$. Necessity follows by pulling back to products of complex projective spaces and evaluating on their top cells, so it holds even when $H$ is finite. For a prime $p$, the base-$p$ argument in Section 2 shows that all intermediate coefficients are divisible by $p$ precisely when $d=p^e$. In that case $\binom{p^e}{p^{e-1}}=p\binom{p^e-1}{p^{e-1}-1}$ has valuation one: the second factor is nonzero modulo $p$, as follows by expanding $(1+t)^{p^e-1}=(1+t^{p^e})/(1+t)$ modulo $p$. Thus the common divisors of the mixed coefficients give exactly the stated criterion. Apply Theorem 1 when the invariant is primitive.

Otherwise fix $a,b>0$ with $a+b=d$ and $c=\lambda\binom d a\ne0$ in $\mathbb Z/m$. Choose a prime power $p^h$ exactly dividing $m$ with $p^h\nmid c$. The same projective-cell construction gives the unary terms $\lambda x^d$ and the mixed terms $c x^a y^b$. The product-zero equations in the one-in-three reduction only require the latter terms separately, so they need no division by $c$. A solution of $c x^a y^b=0$ modulo $m$ has at least one of $x,y$ equal to zero modulo $p$. Both would otherwise be units modulo $p^h$. Moreover $p^h\nmid\lambda$, so $\lambda (x^d+y^d-1)=0$ modulo $m$ implies $x^d+y^d=1$ modulo $p$. For each variable, combine these two equations. Exactly one of its coordinate residues is then nonzero and its $d$-th power is one modulo $p$. For a clause, use the three mixed product-zero equations and the sum-one equation multiplied by $\lambda$. These imply exact-one satisfiability modulo $p$. Conversely an exact-one Boolean assignment, represented by literal $0,1$ in the coordinate pairs, solves all equations modulo $m$. This proves hardness. NP membership uses the finite residue cochains and the integral lift test from Section 2 when $H=\mathbb Z$. The finite rationally contractible realizations for finite $H$ follow by the same cap construction, using the finite group $\mathbb Z/m$ also in the fiber.

In particular, for any prime $p$ and $q=p^e\ge2$, one can use $H=\mathbb Z/p^2$ and compare the nonzero invariants $p\,u^q$ and $u^q$ with coefficients in $\mathbb Z/p^2$. The first is primitive and gives P in source dimension $2q$. The second gives NP-completeness in that dimension. Both invariants have the same base and fiber homotopy groups, and the finite targets realizing them are rationally contractible. This separates the two behaviors already with one cyclic group at each of the two stages.

## Scope and verification

The polynomial-time theorem addresses an explicit class of rationally split Postnikov presentations beyond the stable-range dimension bound. The cup-power family gives an exact distinction between its tractable and NP-complete cases. The proof uses ordinary relative obstruction theory, finite congruence descent, and the projective cup-product rings. Manin's decidability theorem and his discussion in §1.3 are antecedents. The decision and hardness statements fix the target. The topological arguments have written proofs. The Lean companion verifies the field equations used to encode Boolean variables and exact-one clauses. [Lean arithmetic](PrimitivePostnikovArithmetic.lean)
