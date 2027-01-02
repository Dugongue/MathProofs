# Exact spherical spectra for prescribed third homology

For disjoint marked oriented two-spheres in a manifold $U$, write $\mathcal S\subseteq\mathbb Z^k$ for the degree vectors of restrictions of continuous maps $U\to S^2$. Call a set of integer vectors a cone if it contains zero and is closed under multiplication by every integer.

We consider simply connected one-ended smooth open five-manifolds with a computable exhaustion by finite triangulated pieces and computable inclusions, allowing subdivisions. Fix $k\ge1$. Prescribe any countable torsion-free abelian group having a computably enumerable (c.e.) presentation, meaning computably listed generators with c.e. relations. These are exactly the possible third homology groups in this setting, by §1 and the constructions below. First consider the case of a decomposition
$$
 H_3(U;\mathbb Z)\simeq F\oplus A,\qquad
 \mathbb Z^l\subseteq A\subseteq\mathbb Q^l ,
$$
where $F$ is free of finite or countably infinite rank, $l$ is finite and $A$ is c.e. in these coordinates. Whenever a finite-rank plus free decomposition exists, such coordinates may be used by §1. The remaining case of no such decomposition will be called infinite nonfree rank.

## Classification

Let $P$ be the set of primes occurring in denominators in $A$. For each $p\in P$ use the local dual
$$
 J_p=\{z\in\mathbb Z_p^l : a z\in\mathbb Z_p\text{ for all rows }a\in A\},
 \qquad W_p=(\mathbb Z_p^l/J_p)/\mathrm{torsion}.
$$
Write $\lambda_p$ for the quotient map, also restricted to the integer columns. Call $p$ active if $s_p=\operatorname{rank}_{\mathbb Z_p} W_p>0$. Say an active prime has a separate direction if some $v\in\mathbb Z^l$ has $\lambda_p(v)\ne0$ and $\lambda_q(v)=0$ at every other active prime.

**Theorem.** The possible spectra, as actual subsets of $\mathbb Z^k$, are exactly the following classes.

| Condition | Spectra |
|---|---|
| $P$ finite, no active prime | All subgroups |
| $P$ finite, some active prime, each active prime has rank one and a separate direction | All c.e. cones |
| $P$ finite, some active prime of rank at least two or lacking a separate direction | All hyperarithmetic cones |
| $P$ infinite, or infinite nonfree rank | All lightface analytic cones |

Here hyperarithmetic means lightface $\Delta^1_1$, and lightface analytic means $\Sigma^1_1$. In the last three rows the examples can be spin, with the marks spanning a direct summand freely in second homology and every tuple attainable on every compact piece containing the marks. No decomposition of homology is required as part of the exhaustion data.

For example, with distinct primes $p,q$, the group $\mathbb Z[1/p]\oplus\mathbb Z[1/q]$ gives exactly the c.e. cones, whereas $\mathbb Z[1/pq]$ and $\mathbb Z[1/p]^2$ each give all hyperarithmetic cones. Thus even separating the same two primes into independent summands changes the answer. The rank-one two-prime example strengthens an earlier realization of Turing degrees to an exact characterization of the sets.

We use [Ercan, *Integral spherical classes and undecidable retractions on spin six-manifolds*, §11](https://hexagonmath.org/pdf/2612.12862v2#page=33) (E), [*Two inverted primes and nonarithmetic degree spectra on open five-manifolds*](../GraphRanksAndUniversality/TwoPrimes.md) (T), and [*The hyperarithmetic boundary for spherical classes on open five-manifolds*](../ExactSpectraAndTensorProducts/SphericalDegrees.md) (H). The finite-support realization of general c.e. and hyperarithmetic cones uses [Bhargava–Burungale, *A Diophantine definition of the integers in the rationals*, v2](https://arxiv.org/abs/2611.16130v2) (BB). We specify where this input enters.

## 1. Lattices and upper bounds

Third homology has a c.e. presentation by listing finite cycles and boundary witnesses in the exhaustion. It is torsion-free by compactly supported duality. Indeed $H_1(U,U\setminus K)$ embeds in $H_0(U\setminus K)$ by simple connectivity and is free. Hence $H^2(U,U\setminus K)$ is torsion-free by universal coefficients, and the direct limit remains torsion-free. Given the indicated abstract decomposition, choose a rational basis in the finite-rank summand. Enumerate elements having some positive multiple equal to an integral combination of this basis, dovetailing witnesses in the c.e. presentation. These represent exactly $A$ by torsion-freeness of the complementary free group. The rational coordinates read from the witnesses give the c.e. presentation after choosing this basis.

Starting at $\mathbb Z^l$, enumerate increasing full lattices with union $A$, with bases arranged in rows. Write $T_n$ for the integer matrix expressing the stage $n$ basis in the next, and $A_0=I$, $A_{n+1}=A_nT_n$, starting with the standard basis. Repetitions are harmless. The stage basis in original coordinates is $A_n^{-1}$, so
$$
 J_p=\bigcap_n A_n\mathbb Z_p^l .
$$
In particular if $P$ is finite with no active primes the indices $|\det A_n|$ are bounded. Thus $A$ is free. The square obstruction from H §1 is then zero, so all classes in $H^2(U;\mathbb Z)$ are spherical and evaluation on the marks gives a subgroup.

Every spectrum is a cone by postcomposition. The analytic upper bound follows from E §11.3. For finite $P$ the hyperarithmetic upper bound is H, since $A\subseteq\mathbb Z[1/D]^l$ for $D=\prod_{p\in P}p$.

Now suppose $P$ is finite and every active prime has rank one and a separate direction. Identify its $W_p$ with $\mathbb Z_p$. We detail the additional argument needed to obtain enumerability. The reduction of H §§1–5 tests an integer prefix parameter $a$ and a single common integer column $z\in\mathbb Z^l$. Marks are integral linear functions of $a$. There are finitely many congruences on $a,z$ determined by residues modulo fixed integers. In addition, for each active place the equation in H §1 is a single integral $p$-adic quadratic with right side $\lambda_p(z)$.

* For infinite polar rank the test of H §4 for this equation is just a fixed-precision congruence.
* For finite polar rank the test is
$$
 R_p(a,c)=\lambda_p(z)\qquad\text{for some }c\in\mathbb Z_p^{b_p},
$$
where $R_p$ is a fixed homogeneous quadratic with integral $p$-adic coefficients. Indeed take the lifts and lattice basis in H §5. With a single equation of finite rank one may take the identity row change in H §2. We need no effective names for these lifts.

For each such prime choose a separate direction $v_p$, multiplying by a common integer so that adding any integer multiple to $z$ preserves all the fixed congruences. Put $e_p=v_p^{\mathrm{ord}}(\lambda_p(v_p))$, where $v_p^{\mathrm{ord}}$ denotes the normalized valuation. Test whether $R_p(a,-)$ is constant. This is a finite test on $a$, since the quadratic coefficients in $c$ are fixed and the simultaneous kernel on integer $a$ of the linear coefficients in $c$ is a subgroup of a finite integral lattice. In the constant case exact equality to $\lambda_p(z)$ is likewise decidable using the fixed subgroup of integer relations among the coefficients of $R_p(a,0)$ and $\lambda_p$. These finitely generated subgroups may be hardwired for each fixed manifold.

In the nonconstant case just require a solution modulo $p^{e_p}$. In any passing residue ball in $c$ there is a point where a partial derivative is nonzero, since the polynomial is nonconstant in characteristic zero. The image therefore contains an open ball in $\lambda_p(z)+p^{e_p}\mathbb Z_p$ by the local inverse function theorem. Some $\lambda_p(z+m v_p)$ lies there by density for integer $m$. These adjustments do not interfere with the other tests. All remaining congruences take only finite residue data. Enumerating $a,z$ therefore enumerates exactly the spectrum.

## 2. Realizing quadratic congruences on a fixed third homology

We record the construction used in all the lower bounds. Take a recursive list of integer variables and finite homogeneous integral linear relations, with designated freely extendible marked variables. Also take an effective sequence $Q_n$ of $l$-columns of homogeneous integral quadrics in finitely many variables. We realize the marked projection of exactly the integral solutions of the linear system satisfying
$$
 z-\sum_{j<n} 2A_j Q_j(x)\in A_n\mathbb Z^l\quad\text{for every }n\ge0
 \qquad\text{for some common }z\in\mathbb Z^l . \tag{1}
$$

Here is the topological detail. Use the handlebodies of E Lemma 11.3, boundary connected sums of copies of $S^2\times D^3$ and $S^3\times D^2$. On the two-cores use the finite stages in T §3, namely the stage generators modulo the linear relations then modulo torsion. Begin with just the mark variables and include all variables of $Q_n$ by stage $n+1$. The natural maps give the restriction matrices on degrees. The inverse limit of degree tuples is exactly the set of integral solutions of the linear system. On $l$ three-cores use the transition $T_n$ on Hopf columns with additive term $2Q_n$ evaluated on the larger stage. Add separate three-cores with identity transitions and zero quadratic terms, introducing free generators as needed for $F$.

For these transitions, in E Lemma 11.3 replace the two parallel three-meridians at each output by the signed multiplicities of all the three-meridians in the corresponding matrix row. Use separate parallel copies in trivial normal disks for all occurrences. Empty sums use a small null sphere. The connected sums along disjoint arcs add the desired terms in $\pi_3$ and leave the separate quadratic charts unchanged. As in T §2, first retain all two-cores and then replace these by the required linear combinations inside the smaller handlebody using signed parallel copies joined along arcs. The disjointness, trivial normal bundles and effective triangulation search are exactly as in those constructions. The latter checks finitely many individual and pairwise Hopf evaluations for each three-core, so applies also to the matrix transitions.

The union has all the stated geometric properties by T §§2–3. In particular the marked classes split by the homomorphisms given by extending the unit degree tuples in the linear system. Every compact piece lies in a finite stage. Direct limits on the three-cores give $F\oplus A$. Compatible homotopy classes suffice by homotopy extension along the compact inclusions. The Hopf variables must satisfy
$$
 z_n=T_n z_{n+1}+2Q_n(x).
$$
These equations are equivalent to (1). Telescope starting with $z=z_0$ and conversely recover each $z_n$ uniquely by the nonsingular matrices $A_n$.

If third homology is free, use just zero quadrics. To realize any subgroup of $\mathbb Z^k$, use a basis of it as columns of a $k$-row integer matrix. Represent the rows as marked two-spheres in the handlebody on the corresponding number of two-cores by signed connected sums, with null spheres for zero rows. Since all degree assignments to the two-cores are possible this gives the subgroup. The zero subgroup allows a starting ball.

### Infinite prime support

By E §11.3 any lightface analytic cone is the projection of the integral solutions of a recursive list of homogeneous quadrics $H_i=0$, with the marked variables otherwise free. We enforce that list with the prescribed $A$. Assign each $i$ infinitely many requests with bounds $b\to\infty$. For a request wait for a step $n$ where a sufficiently large odd prime $p$ first divides $\det A_{n+1}$, so $A_n$ is invertible modulo $p$. Such steps exist arbitrarily late. Set $Q_j=0$ on unused steps. Choose a nonzero row $\ell$ modulo $p$ annihilating $A_{n+1}$. Choose a residue $d$ such that
$$
 \ell z\ne d h \pmod p
 \quad\text{whenever}\quad \|z\|_\infty\le b,\quad 0<|h|\le b .
$$
It suffices to take $p>\max(b,2b(2b+1)^l)$, since each pair forbids one residue. Impose coefficientwise
$$
 \ell \sum_{j\le n} 2A_j Q_j\equiv d H_i\pmod p .
$$
This is possible since $\ell A_n\ne0$ modulo $p$. More precisely choose each entry of $Q_n$ as a finite integral linear combination of $H_i$ and all previously used quadrics $H_{i'}$, cancelling the old coefficients in that formal list. This preserves zero on every simultaneous solution. Conversely, if $H_i(x)\ne0$, a request with $b$ large enough for that value and $z$ contradicts (1) at stage $n+1$. This gives exactly the analytic row.

## 3. Prescribing the local obstructions

Assume henceforth $P$ finite with at least one active prime. At each $p\in P$ prescribe a column $B_p(x)$ of homogeneous quadratics over $\mathbb Z_p$, allowing countably many monomials with a known increasing precision of divisibility outside finite lists. Coefficients may be uniformly hyperarithmetic. In our applications the infinite lists come just from squaring $\sum_{i\ge0}p^i y_i$ in free integer variables. We can realize precisely
$$
 z-2B_p(x)\in J_p\qquad(p\in P),\qquad z\in\mathbb Z^l . \tag{2}
$$
The $x$ variables are ordinary unconstrained integers before these tests.

To see this put $D=\prod_{p\in P}p$. Write the coefficient tuples in simultaneous base $D$ using the Chinese remainder theorem in $\prod_{p\mid D}\mathbb Z_p$. Express each digit by finitely many indicator bits. We can impose by a recursive linear system that an auxiliary variable is any such bit times a specified original variable, simultaneously for the whole list, allowing every original assignment. This is T §1, using the two uniformly recursive trees for a hyperarithmetic bit and its complement, setting the sum of the two roots equal to that original variable. For a monomial $x_i x_j$ replace its bit multiple by the product of the auxiliary variable for $x_i$ with $x_j$. This creates formal integral quadrics for each base digit with no bit oracle. Only include monomials that can contribute at that digit according to the known divisibility bounds. In particular each digit uses finitely many variables and the same formal expression is used at every later stage.

Choose nondecreasing cutoffs $L_n\to\infty$ with $L_0=0$ and $|\det A_n|\mid D^{L_n}$. Let $C_n$ be the formal column of the first $L_n$ digits with their place factors. The column $Q_n=A_n^{-1}(C_{n+1}-C_n)$ is integral coefficientwise by the adjugate formula. For every solution of the linear constraints $C_n$ tends to $B_p$ at each prime. Equation (1) is equivalent to (2) because the lattices decrease, the tails belong to $A_n\mathbb Z_p^l$ and the integral congruence is detected at the primes dividing the determinant. The extra linear variables do not restrict the initial marks.

All projections to $W_p$ can be specified in integral coordinates with hyperarithmetic coefficients. Indeed the reductions of $J_p$ are limits of decreasing finite images by compactness, and H §1 gives a hyperarithmetic diagonalizing basis. The free quotient admits a section by the corresponding basis columns. In particular a prescribed quadratic in the free coordinates may be lifted with zero torsion component.

## 4. From discrete predicates to homogeneous quadrics

We use the following consequence of BB. For any c.e. relation $R\subseteq\mathbb Z^d$ there is a finite list of homogeneous integral quadratic equations with variables $h,u_1,\ldots,u_d$ and auxiliaries such that

* every point of $R$ lifts integrally with $h=1$,
* in every integral solution with $h\ne0$, the tuple $u/h$ belongs to $R$,
* when $h=0$ all the $u_i$ vanish.

For clarity, the rational witnesses in BB need not themselves be integers at $h=1$. Use the Davis–Putnam–Robinson–Matiyasevich theorem to write $R$ by an integral polynomial with existential integer witnesses. For each input and each such witness require BB's polynomial certificate of integrality, writing its rational auxiliary tuple as a tuple of integer variables divided by a new common denominator $d'$ and clearing that denominator. Enforce
$$
 (d')^2=1+\sum_{j=1}^4 b_j^2 .
$$
This permits every nonzero integer denominator by four squares and prevents a zero denominator even in a rational solution. Thus the resulting polynomial system lifts every accepted integer tuple by integral witnesses, and every rational solution gives an accepted integer tuple. Introduce arithmetic gates and homogenize with $h$, replacing multiplication by $h w=u v$, constants by multiples of $h$ and linear equations by homogeneous ones multiplied by $h$. Finally impose $u_i^2=h w_i'$ with fresh variables. At $h=1$ all gates lift integrally, at $h\ne0$ divide by the indicated powers of $h$, and at $h=0$ the last equations suffice. This proves the claim.

For any active prime $q$, choose a nonzero integral linear functional $L$ on $W_q$ in its $\mathbb Z_q$ basis, with a unit coefficient. Take it to have hyperarithmetic entries. Any finite list of homogeneous integer equations $H_j(x)=0$ of degree two can be imposed using the single coordinate
$$
 L\lambda_q B_q(x)=\sum_j \beta_j H_j(x).
$$
Choose $\beta_j\in\mathbb Z_q$ hyperarithmetic and linearly independent modulo the rational span of the finitely many coefficients of $L\lambda_q$. In (2) this forces all equations and $L\lambda_q(z)=0$. Such choices follow by avoiding countably many proper affine hyperplanes with hyperarithmetic coefficients, taking nested balls of increasing precision avoiding successive hyperplanes. A jump of the joint coefficient data suffices to recognize zero coefficients. The coordinate can be included in an integral basis of the dual by the unit entry.

Consequently every c.e. cone is possible whenever there is an active prime. Apply the homogenized relation to the cone itself, with $u$ the marks. Set all other local coordinates to zero. Every accepted tuple works with $h=1,z=0$. Any solution gives an accepted tuple by integer scaling or gives zero.

## 5. A second output that the integer column cannot change

In the remaining finite-support row choose two coordinates as follows.

* If some $s_p\ge2$, use $q=p$ in §4 and choose $L$ so that $L\lambda_p(z)=0$ for integer $z$ implies $\lambda_p(z)=0$. Avoid the countably many hyperplanes given by the nonzero $\lambda_p(z)$, starting in a ball with first coefficient a unit. Use a second coordinate in the same basis for the test below.
* Otherwise each active rank is one. Choose an active $p$ with no separate direction and use §4 at another active $q$ (which must exist). Use the single coordinate at $p$ for the next test. Set every remaining coordinate to zero. Then every active projection of $z$ except possibly $\lambda_p(z)$ vanishes, hence so does $\lambda_p(z)$ by the failure of separation.

All unspecified coordinates in both cases are zero, using the free quotient sections in §3. Thus in the second coordinate the test is literal vanishing, since multiplication by two is injective in $\mathbb Z_p$. Conversely when the prescribed expressions vanish we can always take $z=0$.

Let $C\subseteq\mathbb Z^k$ be any hyperarithmetic cone and write $b_i$ for its indicator in a fixed computable bijective listing of integer tuples indexed from zero. Put
$$
 \alpha=\sum_{i\ge0} b_i p^{2i+1}\in\mathbb Z_p .
$$
Use the first coordinate as in §4 to impose the homogenization of this **recursive** relation on a tuple $u$ and integer $a$. If $i$ is the index of $u$, require
$$
 a\equiv\sum_{j\le i} d_j p^{2j+1}\pmod{p^{2i+2}}
 \quad\text{for some }d_j\in\{0,1\},\quad d_i=1 .
$$
Use $u$ as the marks. In the second coordinate prescribe
$$
 h a-\alpha h^2-\left(\sum_{j\ge0}p^j y_j\right)^2 .
$$
Here $h,u,a$ are now the homogeneous variables and the $y_j$ are free. This is allowed by §3.

If $h\ne0$, the first coordinate requires the recursive test on $u/h,a/h$, both integral. If any guessed bit through the queried index differs from the actual bit, then $a/h-\alpha$ has odd valuation at the first disagreement. Multiplying by $h^2$ leaves odd valuation, impossible for a square. Hence $u/h\in C$, giving $u\in C$. Zero scale gives only zero marks.

Conversely for $u\in C$ use $h=1$ and the correct prefix. Choose any even $e>2i+2$. There are integers $a$ arbitrarily close $p$-adically to $\alpha+p^e$. Sufficiently close choices satisfy the prefix congruence and have $a-\alpha$ a square, since a nonzero square is interior to the squares even at $p=2$. Choose the $y_j$ as digits of a square root and lift the true recursive assertion integrally by §4. This proves the realization for the last finite-support case.

## 6. Infinite nonfree rank

It remains to treat a computably exhausted group $A$ which has **no** decomposition as a finite-rank group plus a free group. Here $A$ denotes the entire third homology. A c.e. presentation suffices. Take a recursive list $(a_j)_{j\ge0}$ of all its elements with repetitions, with equality c.e., by listing all finite formal expressions. Write $G$ for the free group on corresponding symbols, $R$ for the kernel of $G\to A$. All groups below are abelian.

### Infinitely many independent obstructions

We construct an increasing exhaustive chain of finite-rank pure subgroups
$$
 0=A_0'\subset A_1'\subset A_2'\subset\cdots
$$
with each quotient $B_i=A_{i+1}'/A_i'$ not finitely generated, and $a_0,\ldots,a_{i-1}\in A_i'$. Purity here means that the quotient is torsion-free. At every step $A/A_i'$ is not free, since otherwise it would split off. Thus some finite set in this quotient has non-finitely-generated purification. Indeed if every such purification were finitely generated, purifying successive initial segments would exhaust the quotient by finite-rank free groups with free successive quotients, giving a free group. Enlarge the finite set to include the next generator and take the purification together with $A_i'$ in $A$. It still has non-finitely-generated quotient since subgroups of finitely generated abelian groups are finitely generated. The choices are uniformly arithmetical in finite tuples. Membership in a purification of a finite list means that a positive multiple belongs to the span, and finite generation is tested by quantifying over finite tuples and their integral spans. Thus the entire chain can be chosen with one fixed finite jump, storing just the finite lists whose purifications give the stages.

Let $G_i$ be the coordinate subgroup on all symbols with $a_j\in A_i'$ and $R_i=G_i\cap R$. We claim there are uniformly hyperarithmetic homomorphisms
$$
 E_i:R\to\mathbb Z,\qquad E_i|_{R_i}=0,
$$
such that for every $k\ne0$ the restriction $k E_i|_{R_{i+1}}$ does not extend to $G_{i+1}$.

Fix $i$. Modulo $G_i$, order the new coordinate symbols of $G_{i+1}$ starting with $d$ giving a rational basis of $B_i$. Call these and the subsequent symbols $e_1,e_2,\ldots$. For each $j>d$ take the least $d_j>0$ expressing $d_j e_j$ in $B_i$ as an integral combination of earlier symbols. Lifting the relation gives
$$
 r_j=d_j e_j-\sum_{t<j} b_{jt}e_t-g_j\in R_{i+1},\qquad g_j\in G_i .
$$
These form a basis modulo $R_i$, by eliminating the last symbol using minimality and then using independence of the first $d$. We can therefore assign $E_i(r_j)$ freely, keeping $E_i$ zero on $R_i$.

Enumerate all triples consisting of a nonzero integer $k$, integer values on lifts of a rational basis of $A_i'$ in $G_i$, and integer values on $e_1,\ldots,e_d$. A candidate extension on $G_i$ must factor through $A_i'$ and its values there are determined over $\mathbb Q$ by those on the basis. For each assignment of $E_i(r_j)$ on a finite initial segment the candidate values on its new symbols are likewise uniquely determined over $\mathbb Q$ by the triangular relations.

Suppose values have been assigned through $j=m\ge d$. The quotient of $B_i$ by the subgroup on the first $m$ symbols is torsion of unbounded exponent. Indeed bounded exponent would put $B_i$ inside a bounded-denominator enlargement of a finitely generated full lattice. Pick a later symbol $e_s$ of order $N>|k|$ in that quotient. On the finite group generated by the symbols through $s$ modulo the first $m$, take a character to $\mathbb Q/\mathbb Z$ sending $e_s$ to $1/N$. It exists by extending from the cyclic subgroup, adjoining one generator at a time and solving the required multiple equation by divisibility.

Lift the character values to rationals $\delta_t$ with $\delta_t=0$ through $m$. Compare two assignments on the new block $m<j\le s$, zero and
$$
 E_i(r_j)=d_j\delta_j-\sum_{t<j} b_{jt}\delta_t .
$$
These values are integral by the character relation. For the current triple the two rational candidate extensions differ at $e_s$ by $k\delta_s$, which is nonintegral. Choose the assignment that makes the candidate value nonintegral, using either in case of a tie. This kills the triple forever. Repetition gives the asserted homomorphism on $R_{i+1}$.

It extends to $R$ because $R/R_{i+1}$ embeds into the free coordinate group $G/G_{i+1}$. Explicitly, in this image take for every possible last nonzero coordinate one vector with least positive value at that coordinate, with any lift in $R$. These vectors are a basis by last-coordinate elimination. Set $E_i$ zero on their chosen lifts. All the operations above are hyperarithmetic uniformly in $i$. Rational dependence, membership, least positive orders and the last-coordinate tests use a fixed finite number of jumps on the chain data. The finite blocks are then chosen successively by rational arithmetic, with no iteration of the jumps. This proves the claim.

### Turning the obstructions into a computable exhaustion

Let $(H_i)$ be the recursive homogeneous quadratic system for a given analytic cone as in the infinite-prime case. At a fixed assignment $x$ define
$$
 E(r)=\sum_i E_i(r)H_i(x),\qquad r\in R .
$$
The sum is locally finite with a computable support bound, since $G_i$ contains the first $i$ symbols. Then $2E$ extends to $G$ exactly when all $H_i(x)=0$. Otherwise restrict to $R_{i+1}$ for the first failing index $i$. Earlier terms are zero and later terms vanish there, contradicting the claim.

Use a **computable** direct limit presentation of $A$ by finite-rank free groups $D_n$ with maps given by rectangular matrices $T_n$ expressing old basis elements as rows in the new basis. Take the first $n$ symbols of $G$ modulo a growing finite list of enumerated relations supported on those symbols, and divide out torsion. Relations used by a given stage remain in force. This system has limit $A$, since every relation eventually appears and $A$ is torsion-free. Take $D_0=0$. Write $G'=\bigoplus_n D_n$ and $R'$ for the kernel onto $A$. The stage relations $r'_{nj}$, each basis element minus its prescribed image at the next stage, form a free basis of $R'$ by finite forward elimination and the direct limit property.

Choose computable lifts of the stage basis elements to the first $n$ symbols of $G$, giving $\sigma:G'\to G$ over $A$. For $E$ above, $2E\sigma$ on $R'$ extends to $G'$ exactly when $2E$ extends to $G$. Indeed one direction is composition. Conversely choose any lift $\tau:G\to G'$ over $A$. If $b:G'\to\mathbb Z$ extends $2E\sigma$, then $b\tau+2E(1-\sigma\tau)$ extends $2E$, since $1-\sigma\tau$ takes values in $R$.

We require the stage Hopf laws
$$
 z_{nj}-(T_n z_{n+1})_j
 = 2\sum_{i\le n} E_i(\sigma r'_{nj})H_i(x) .
$$
These express precisely extendibility from $R'$ above. The indicated range suffices since the lifted relation uses only the first $n+1$ symbols. The coefficients are hyperarithmetic, so we explain why the **actual** stages are effective.

For any uniformly hyperarithmetic list of integers $a$ and chosen degree variables $u$, one can introduce variables forced by recursive linear systems to be $au$, leaving $u$ free. Use T §1 to force variables $V_j$ equal to $u$ times the successive signed binary digits of $a$, using the ordinary finite expansion of $|a|$ with its sign and then zeros. Impose
$$
 L_j=V_j+2L_{j+1}\qquad(j\ge0).
$$
For each fixed coefficient the eventual zero digits force the corresponding tail of $L$ to vanish by infinite divisibility by two. Conversely the finite backward sum gives a solution, with $L_0=au$. This construction is uniform because only the digit predicates are needed to choose the recursive tree presentations, never their answers. Replace each occurrence of a coefficient times a monomial $uv$ by $L_0v$ with its own variables.

Now each required quadratic expression is a recursive finite prescription in the enlarged linear system. Use §2 with the varying numbers of three-cores $\operatorname{rank}D_n$ and the indicated rectangular $T_n$. The same embedding works also for decreasing ranks, using separate parallel copies in the target and null spheres for zero rows. Second homology is handled independently by the linear stages. The Hopf extension calculation gives precisely the proposed cone and the same compact-piece and splitting properties. This finishes the infinite nonfree rank case.

*Status.* Informal proof. The c.e. and hyperarithmetic realization steps for finite prime support use BB for the integer predicate in §4. The remaining arguments do not use that input. No uniform test for the row of an arbitrary exhaustion is asserted.
