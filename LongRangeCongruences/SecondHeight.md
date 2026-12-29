# An unconditional long second height range in the Frey–Mazur problem

## 1. Results

Let $H(a/b)=\max(|a|,|b|)$ for a reduced fraction. At a given rational invariant $j$ the statement below allows every rational elliptic curve $E$ with $j(E)=j$. A **projective congruence** means an isomorphism of geometric $p$-torsion spaces up to scalar which is invariant under $G_{\mathbf Q}$. Equivalently the corresponding projective representations are conjugate by an element of $\operatorname{PGL}_2(\mathbf F_p)$.

**Theorem 1.** For $X\ge2$, remove at most $O(X^{199/100})$ rational invariants $j$ of height at most $X$. For every remaining $j$, every rational elliptic curve $E'$ satisfying
$$
H(j(E'))\le X^{700}
$$
and every prime $p>17$, a projective congruence implies $j(E')=j$. A linear congruence $E[p]\simeq E'[p]$ implies $E\simeq_{\mathbf Q}E'$.

**Theorem 2.** Consider integral short equations
$$
E\colon\quad y^2=x^3+ax+b,\qquad
|a|\le X^{1/3},\quad |b|\le X^{1/2},\quad 4a^3+27b^2\ne0.
$$
Both conclusions of Theorem 1 hold simultaneously for all primes $p>17$ and partners with $H(j(E'))\le X^{25}$, outside $O(X^{2/3}\log X)$ equations. For partners with $H(j(E'))\le X^{55}$ the corresponding exceptional count is $O(X^{5/6-1/100})$.

Both results are unconditional. There are order $X^2$ rational invariants in the first box and order $X^{5/6}$ equations in the second. The second result applies also to minimal short models by the usual fourth-power and sixth-power sieve. Neither result addresses every first curve in [ProofAtlas 191](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json).

The comparison point is Santiago Pineda Montoya, [Torsion maps, congruence levels and the Frey–Mazur problem for abelian varieties](https://hexagonmath.org/pdf/2612.02301v1), Theorems G and H. His Theorem G gives the simultaneous conclusions for $p\ge19$ with second height $X^{133/45-\delta}$ and a saving depending on $\delta$. We use a different method based on a high-degree function on the modular surface and two local determinants. The proof uses only the unconditional parts of [Almost all rational invariants in the Frey–Mazur problem](../FreyDensity/FreyDensity.md), especially its Theorem 2. The fixed surfaces will be treated here without any general-type or height conjecture.

## 2. Reduction and the projected count

Write $t=j(E)/1728$, $s=j(E')/1728$, $U=\mathbf A^1\setminus\{0,1\}$. We first consider pairs in $U^2$ which are not geometrically isogenous. Fix $\beta>0$, and allow any fixed implied constants in
$$
H(t)\ll X,\qquad H(s)\ll X^\beta .
\tag{1}
$$

A projective congruence lifts to a linear one after a rational quadratic twist of the second curve. Indeed a matrix representative intertwines the two Galois actions up to a character whose square is trivial by equality of determinants. The graph argument in [Section 2 of the preceding note](../FreyDensity/FreyDensity.md) gives $p\le(\log X)^A$ for some fixed $A$ and all sufficiently large $X$. To recall the unconditional part, the isogeny theorem applied to the quotient of $E\times E'$ by the graph gives an isogeny back of degree polynomial in $1+\log H(j)+\log H(j')$. Its composite with the quotient is diagonal, with both integer entries divisible by $p$. Thus the degree back is at least $p^2$. The same argument applies whenever a linear congruence is given between curves which are not $\mathbf Q$-isogenous.

**Proposition.** Suppose $0<u,v<1$ satisfy
$$
u>\sqrt{\beta/760},\qquad u+15v>2 .
\tag{2}
$$
For (1), the set of first parameters $t$ having a non-geometrically-isogenous partner with a projective congruence at some $p\ge19$ is contained in

* the images of rational points on finitely many fixed curves under maps to the $t$-line of degree at least two, together with a finite set, and
* a set of size $O(X^{2u+v})$.

The fixed curves may be taken smooth, projective and geometrically integral over $\mathbf Q$. All constants and the list are allowed to depend on $\beta,u,v$ and the fixed height constants.

In fact [Theorem 2 of the preceding note](../FreyDensity/FreyDensity.md) counts only $O(X^\epsilon)$ triples for the range $p_0<p\le(\log X)^A$, for any fixed small $\epsilon>0$ with $p_0$ depending on the exponents. We take $\epsilon<2u+v$. It remains to prove the proposition for each fixed $p\ge19$. From now through Section 6 all constants may depend on this prime.

## 3. Low-degree curves in the modular quotient

Put $Y=X(p)_{\mathbf C}$, $G=\operatorname{PSL}_2(\mathbf F_p)$ and $R=|G|=p(p^2-1)/2\ge3420$. The map to the parameter line has group $G$ and branching indices $3,2,p$ over $0,1,\infty$. Its genus is
$$
g(Y)=1+\frac R2(1/6-1/p)\ge196.
$$
Each component of the projective congruence surface is a quotient of $Y\times Y$ by a twisted diagonal of $G$. For the modular description see [Bakker and Tsimerman, §§1–2](https://benjamin-bakker.github.io/frey.mazur.pdf).

**Lemma 3.1.** The gonality of $Y$ is at least fifteen.

Suppose $f:Y\to\mathbf P^1$ has degree $e\le14$. Take the field generated by all $G$-translates of $f$ and let $W$ be its smooth projective curve. Its $G$-action is faithful by simplicity. A trivial action would make $f$ factor through $Y/G$, forcing $e\ge R$. The genus of $W$ is at least two by the classification of finite subgroups of $\operatorname{PGL}_2(\mathbf C)$ and the solvability of finite subgroups of elliptic curve automorphisms including translations.

The image in $W$ of a cusp has stabilizer order divisible by $p$. Hence
$$
2g(W)-2\ \ge\ R(1/6-1/p).
$$
Indeed in Riemann–Hurwitz for the action on $W$, a quotient of positive genus gives at least the contribution $1-1/p$ after division by $R$. For a genus-zero quotient with at least four branch points the lower bound is $1/2-1/p$. With three points the two remaining indices cannot both be two by positivity, so the smallest possible lower bound comes from $2,3,p$. Thus $g(W)\ge g(Y)$, and $Y\to W$ has degree one.

If functions of equal degree $e$ generate a curve's function field, its genus is at most $(e-1)^2$. To recall the argument, induct on the number of generators, the case of one being rational. Let the field of all but the last give a quotient of degree $k$ and genus $g_0\le(e/k-1)^2$ by induction. Together with the last function we get a birational map into the product of that quotient with $\mathbf P^1$. The image has arithmetic genus $kg_0+(k-1)(e-1)$ by adjunction. This is at most $(e-1)^2$ since the difference after using the bound for $g_0$ is $e(k-1)(e/k-1)$. Applying this to the translates gives $196\le g(Y)\le169$, a contradiction.

**Lemma 3.2.** For any fixed $D_0$, there are only finitely many irreducible curves $T$ of plane degree at most $D_0$ meeting $U^2$, with first projection of degree $1\le e<15$, for which the two families have a projective identification over $\mathbf C(T)$.

Indeed, a generic identification gives a lift of $T$ to one of the modular components, birational over $T$. Pull the lifted curve back to $Y\times Y$ by the corresponding twisted diagonal quotient. This gives an invariant effective divisor $D$ with no vertical components. Its degrees over the two copies of $Y$ are $e$ and $e'\le D_0$ respectively, allowing degree zero for a constant second projection. This follows over generic fibres since $Y\to\mathbf P^1$ and the quotient map both have degree $R$ and the twisted diagonal acts freely above $U^2$.

There are only finitely many possible line bundles of such $D$. First their integral cohomology classes form a finite set. With a fixed positive area form of mass one on $Y$, area in the product metric is $e+e'$. The periods over $D$ of fixed smooth closed two-forms representing an integral basis are therefore bounded, since the forms have bounded norm on the compact surface. These integral periods determine the class up to finite torsion by Poincaré duality. For a given class two line bundles differ by an invariant element of
$$
\operatorname{Pic}^0(Y\times Y)=\operatorname{Pic}^0(Y)\times\operatorname{Pic}^0(Y).
$$
There are finitely many such elements. On each factor the sum of the group actions is zero since it is norm to the genus-zero quotient followed by pullback. Hence an invariant element is killed by $R$.

Two linearly equivalent divisors of the specified kind agree on every general fibre over the first $Y$, since distinct linearly equivalent effective divisors of degree $e$ on $Y$ would give a function of degree at most $e$, contradicting Lemma 3.1. As neither has vertical components the divisors are equal. This proves finiteness.

## 4. Functions and residue classes

Use the universal model $E_t:y^2=x^3-3t(t-1)x-2t(t-1)^2$, and likewise for $s$. Every rational pair in $U^2$ under consideration lifts to a rational projective identification $\phi$ between these models since quadratic twisting does not change projective torsion. For $1\le a,b\le3$ write
$$
U_{a,C}(t)=\sum_{P\in C\setminus\{0\}}x(P)^a,\qquad
z_{a,b}=\sum_C U_{a,C}(t)U_{b,\phi C}(s),
$$
where $C$ runs over the order-$p$ subgroups. The following facts are proved in [Sections 3–5 of the preceding note](../FreyDensity/FreyDensity.md).

1. At any geometric parameter in $U$ one can choose an index so that the vector of sums over subgroups is nonconstant. Indeed otherwise Vélu's formulas make all order-$p$ quotients isomorphic, impossible for $p\ge19$.
2. At a rational triple in (1) each $z_{a,b}$ is rational with height $O(X^{C_0})$ for a fixed $C_0$. This follows also from the fixed division polynomial and clearing the two parameter denominators.
3. On either component the product over $\phi$ of $Q(t,s,z_{a,b})$ is a polynomial in $t,s$ of degree bounded in terms of $p$ and the degree of $Q$. Call this the norm polynomial. It specializes to the corresponding product over every point of $U^2$. When the two vectors are nonconstant at the generic point of the plane, $z_{a,b}$ has degree $R$ over $\mathbf C(t,s)$ on each component. The argument uses the irreducible augmentation representation for the doubly transitive action of $G$ on the lines. The pairings of the two nonzero centered vectors vary under $G$. The stabilizer of a pairing contains the twisted diagonal in $G\times G$, which is maximal by simplicity. Nonconstancy then gives the full orbit.

4. At an auxiliary prime $\ell\nmid6p$ where both parameters reduce into $U$, fix their residues and the reduction of the geometric identification. Within that class every $z_{a,b}$ is given by an integral power series in the two parameter differences from fixed lifts of the residues. This follows from triviality of the finite étale torsion schemes over the strictly henselian power series ring over completed unramified integers.

For a curve $T$ as in Lemma 3.2 except possibly for the identification hypothesis, monodromy on the first family over $\mathbf C(T)$ is $G$. Its index is at most $e<p$, and a proper subgroup of $G$ has index at least $p$ by the coset action and simplicity. Write $H\le G$ for monodromy on the second family. Goursat's lemma gives the product $G\times H$ or the graph of an automorphism of $G$. Indeed a quotient of $H$ isomorphic to $G$ forces $H=G$. All automorphisms are induced by $\operatorname{PGL}_2(\mathbf F_p)$, as one sees from the action on the Sylow $p$-subgroups. A normalizing permutation fixing $\infty,0,1$ normalizes the translations and is trivial since the field is prime. Thus the graph case gives an identification over $\mathbf C(T)$ and Lemma 3.2 applies.

In the product case choose $a,b$ so the vectors are nonconstant at the geometric generic point of $T$. Every branch of $z_{a,b}$ has degree at least $p$ over $\mathbf C(T)$. In fact the first $G$ alone acts transitively on the labels within the chosen component. The pairing varies by the augmentation argument above, so its stabilizer in that group is proper.

We record the local determinant bounds. In a matrix of evaluations of $N$ integral power series in two variables on arguments divisible by $\ell$, the determinant has valuation at least
$$
(2\sqrt2/3)N^{3/2}-O(N).
\tag{3}
$$
For one variable the lower bound is $N(N-1)/2$.

Indeed expand by columns, first modulo any fixed power of $\ell$. Only distinct exponent vectors contribute. For a selected set, the determinant valuation is at least the sum of the total degrees. This is the column valuation bound [VDetMat_det_le in the GLn source](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AnabelianGeometry/Foundations/Curves/JetDeterminant/DeterminantValuation.lean#L11-L22), obtained by expanding in permutations and using the ultrametric inequality. The first $N$ degrees in two variables have multiplicities $1,2,3,\ldots$ through the last complete degree. Since there are $(d+1)(d+2)/2$ monomials through degree $d$, of total degree sum $d(d+1)(d+2)/3$, this gives (3).

## 5. The first determinant

Choose $a,b$ at the geometric generic point of the plane as in Section 4 and write $z=z_{a,b}$. Take a sufficiently large fixed integer $D$ and $J=\lfloor D/\beta\rfloor$. Use
$$
t^i s^j z^k,\qquad 0\le i\le D,\quad 0\le j\le J,\quad 0\le k<R,
\qquad N=(D+1)(J+1)R .
$$
Partition the points into classes as in Section 4 at primes $\ell\asymp X^u$. A bounded list of primes suffices. The product of the two numerators, denominators and numerator-denominator differences is a nonzero integer of size $X^{O(1)}$, so only boundedly many primes of this size can divide it. Use sufficiently many distinct primes, for instance by Bertrand's postulate. There are $O(X^{2u})$ classes in all.


In a class, each determinant of $N$ rows has valuation at least (3). If the positive reduced denominators of $t,s,z$ are $b_t,b_s,b_z$, multiplication of each row by
$$
b_t^D b_s^J b_z^{R-1}
$$
makes the determinant integral and preserves the valuation bound. Its absolute value is at most
$$
O_D(1) X^{N(2D+C_0(R-1))}.
$$
As $D\to\infty$, $\sqrt{N}/D\to\sqrt{R/\beta}$ and
$$
u(2\sqrt2/3)\sqrt{R/\beta}>2
$$
by (2) and $R\ge3420$. Choose $D$ large enough that the lower bound on divisibility forces vanishing for all large $X$. Thus there is a nonzero polynomial $Q$ in the displayed monomials vanishing on the class, also when there are fewer than $N$ points. Its norm is nonzero by the degree $R$ over $\mathbf C(t,s)$, since $\deg_z Q<R$. If both components occur, separate them from the start.

Consequently the pairs in each class lie on a bounded number of irreducible complex plane curves of bounded degree $D_0$ depending only on the fixed constants. In the next step keep the residue class at $\ell$ even after passing to each of these curves.

## 6. The second determinant

Fix a curve $T$ arising in a class. A vertical component costs just one first parameter. Otherwise let $e$ be the degree over the first parameter line, equivalently the degree in $s$ of the defining equation.

First take $e<15$ and graph monodromy as in Section 4. Lemma 3.2 puts all such curves, independently of the class and $X$, on a finite list. A curve not defined over $\mathbf Q$ has finitely many rational points by intersection with a distinct conjugate. For one defined over $\mathbf Q$ take the smooth projective normalization, keeping the finitely many singular images separately. Degrees $e\ge2$ give the fixed maps of the proposition.

If $e=1$, write $s=f(t)$ with $f$ nonconstant since the second monodromy is full. Set $m(0)=3$, $m(1)=2$, $m(\infty)=p$, $m(z)=1$ elsewhere. The projective identification gives equality of local inertia orders
$$
m(z)=m(f(z))/\gcd(d_z,m(f(z)))
$$
with $d_z$ the local degree of $f$. Thus
$$
1-1/m(z)\ \ge\ d_z(1-1/m(f(z)))-(d_z-1).
$$
Summation and Riemann–Hurwitz give
$$
1/6-1/p\ \ge\ (\deg f)(1/6-1/p).
$$
Hence $f$ is an automorphism fixing each of the three distinguished points. This is the diagonal, excluded by hypothesis.

For all remaining curves define $w$ as follows.

* If $e\ge15$, take $w=s$.
* If $e<15$, we have product monodromy. Choose a fresh $z_{a,b}$ at the geometric generic point of $T$ as in Section 4 and take $w=z_{a,b}$. This includes the case of a horizontal curve.

In either case every branch of $w$ has degree at least $15$ over $\mathbf C(t)$. A nonzero polynomial $Q_1(t,w)$ of bounded degree and $w$-degree less than $15$ therefore cuts out only boundedly many pairs on $T$. Indeed, for $w=s$ use Bézout directly. In the other case the specialized norm over the labels is not identically zero on $T$, since each factor is nonzero at its generic point. Apply Bézout to the norm. We have $H(w)\ll X^{C_1}$ with $C_1$ fixed, and $w$ is integral at $\ell$.

We show that $O(X^v)$ such relations suffice per curve in a class. If there are at most $D_0^2$ distinct rational pairs on $T$ in the class there is nothing to prove. Otherwise $T$ has a primitive integral equation $F$ of coefficient size $X^{O(1)}$. Indeed form the evaluation matrix on all plane monomials through degree $\deg T$. Its kernel over $\mathbf C$ has dimension one by Bézout. Clear denominators row by row and use maximal minors of a full row-rank subsystem. This gives the claimed bounds by (1).

There are boundedly many singular points. At each remaining point some partial derivative of $F$ is nonzero with numerator of size $X^{O(1)}$. Use a fresh bounded list of auxiliary primes $\ell'\asymp X^v$ distinct from $\ell$ to ensure reduction in $U^2$, avoiding $6p$ and this numerator, just as in Section 5. The primitive equation is nonzero modulo $\ell'$ and has at most $D_0\ell'$ affine zeros there. After also fixing the identification residue we get $O(X^v)$ classes. On each of them $t,w$ are given by integral power series in one free parameter by the implicit function theorem at the smooth residue and Section 4.

Use the columns
$$
t^i w^j,\qquad 0\le i\le L,\quad 0\le j<15,
\qquad N=15(L+1).
$$
All $N$-row determinants have valuation at least $N(N-1)/2$ at $\ell'$. At $\ell$ replace $t^i$ by $(t-t_0)^i$ with $t_0$ a common lift of the residue. The triangular change of columns preserves determinants, giving valuation at least $15L(L+1)/2$ there. Clearing each row by $b_t^L b_w^{14}$ gives an integer of absolute value at most
$$
O_L(1) X^{N(L+14C_1)}.
$$
The total divisibility exponent in $X$ divided by $NL$ tends to $(15v+u)/2>1$ as $L$ increases. Fix $L$ sufficiently large and then take $X$ large. All determinants vanish. Rank deficiency gives one nonzero $Q_1$ per class, so there are boundedly many pairs per class.

Combining the two determinants gives $O(X^{2u+v})$ first parameters outside the fixed list. This proves the proposition.

## 7. Isogenies, twists and rational heights

Exclude the finitely many rational CM invariants from the first parameter. If the second curve is geometrically isogenous with distinct invariant, a generator of the geometric Hom group has cyclic kernel, since containment of full torsion of prime order would give divisibility by that prime. Galois acts on the generator by a sign, so a rational cyclic subgroup of some prime order exists on the first curve. Mazur's theorem gives a fixed finite list of possible primes $q$. The maps $X_0(q)\to\mathbf P^1_t$ have degree $q+1$ and can be added to the fixed list in the proposition.

Also remove the $O_\epsilon(X^\epsilon)$ first invariants from [Theorem 1 on projective involutions](../TorsionInvolutions/Involutions.md), simultaneously for every $p\ge19$. This excludes projective congruences to a second curve with $j'=0,1728$. Indeed the extra automorphisms give an unordered pair of eigenlines stable under Galois and under the finite field Frobenius. The unique projective involution fixing both lines individually is defined over $\mathbf F_p$ and centralizes the projective image. The same exception set excludes a linear isomorphism to a nontrivial quadratic twist at the same invariant. A matrix intertwining the representation and that twist is sent to its negative by conjugation by some Galois element. It has trace zero and represents a projective involution centralized by the image.

For each fixed map of degree $d\ge2$ on the list, there are $O(X)$ images of rational points of height at most $O(X)$. In genus zero this follows from parametrization and the height comparison for a morphism of degree $d$ on the projective line, giving $O(X^{2/d})$ when there is a rational point. In genus one use a rational point as origin and the Mordell–Weil theorem. A multiple of the pullback of the hyperplane divisor minus the origin has positive degree, so the canonical height is $O(1+\log X)$, giving at most a power of $1+\log X$ points. In higher genus use Faltings' theorem.

For $\beta=700$ take $u=0.96$, $v=0.07$. Then $u^2>700/760$, $u+15v=2.01$ and $2u+v=1.99$. This proves Theorem 1.

## 8. Integral equations

In the box of Theorem 2,
$$
t=\frac{4a^3}{4a^3+27b^2},\qquad H(t)\ll X .
$$
The axes contribute $O(X^{1/2})$. For each other fixed $t$ there are $O(X^{1/6})$ equations, uniformly in $t$. The ratio $b^2/a^3$ fixes the signed squarefree part of $a$, so the remaining square has root of absolute value at most $X^{1/6}$ and there are at most two possibilities for $b$ for each $a$.

For any of the fixed maps $C\to\mathbf P^1_t$ of degree $d\ge2$, the number of equations whose $t$ lies in the image of $C(\mathbf Q)$ is
$$
O(X^{2/3}\log X).
\tag{4}
$$
We give the sieve argument since the two sides of the box have different lengths.

There is a positive-density set of auxiliary primes $\ell$ at which the reduction of the map misses a fixed positive fraction of $\mathbf P^1(\mathbf F_\ell)$. Indeed choose one geometric component of the off-diagonal fibre product over the open where the map is étale. Use primes splitting completely in a fixed number field defining that component, discarding finitely many primes for good reduction of the curves, component and maps. With $r_x$ the number of rational preimages at $x\in\mathbf P^1(\mathbf F_\ell)$, the Weil bound on the two curves gives
$$
\sum_x r_x=\ell+O(\sqrt\ell),\qquad
\sum_x r_x(r_x-1)\ge\ell-O(\sqrt\ell).
$$
Here one may normalize and remove finitely many points on the chosen component. Since $r_x\le d$, subtracting the second sum divided by $d$ from the first gives an upper bound for the number of occupied values. All rational images reduce into these values by properness.

Among nonzero $a,b$ modulo $\ell$ the ratio $b^2/a^3$ is uniform on $\mathbf F_\ell^\times$ by coprimality of two and three. Outside the axes and zero denominators the formula for $t$ is a fractional linear transform of this ratio. The exceptional residue pairs number $O(\ell)$. Thus the set $S$ of equations in question occupies at most $(1-c)\ell^2$ classes of pairs for a fixed $c>0$ at every sufficiently large prime in this set.

Put $Q=X^{1/6}$ and take all reduced fractions modulo one of denominator at most $Q$. Applying the classical additive large sieve in each variable gives
$$
\sum_{\theta,\psi}
\left|\sum_{(a,b)\in S}\exp(2\pi i(a\theta+b\psi))\right|^2
\ll (X^{1/3}+Q^2)(X^{1/2}+Q^2)|S|.
$$
For each selected $\ell\le Q$, the frequencies $(h/\ell,k/\ell)$ other than $(0,0)$ contribute at least $c|S|^2$ by Parseval and Cauchy–Schwarz on residue counts. The sets of these frequencies are disjoint between primes, and there are $\gg Q/\log Q$ selected primes by Chebotarev. This proves (4).

For $\beta=25$ use $u=0.183$, $v=0.122$, satisfying (2) with $2u+v=0.488$. Even after multiplying the exceptional count off the fixed list by $O(X^{1/6})$ the exponent is less than $2/3$. For $\beta=55$ take $u=0.270$, $v=0.116$. These satisfy (2) with $2u+v=0.656$, and $0.656+1/6<5/6-1/100$. Adding (4) for the finite list and the smaller exceptional sets of Section 7 proves Theorem 2.

