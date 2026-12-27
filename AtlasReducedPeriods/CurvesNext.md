# A prime-divisor alternative for adelic points on curves

Let $C/k$ be a smooth projective geometrically connected curve of genus $g\ge2$ over a number field, with Jacobian $J$. We investigate a point $P$ in the Brauer–Manin set that is not diagonal rational, using connected components at infinity. The aim is to detect restrictions on such a point even when $J(k)$ is Zariski dense. All densities below are natural densities of finite places of $k$ by norm, using upper and lower densities where indicated.

We assume the divisible subgroup of the Tate–Shafarevich group of $J/k$ is zero, as implied by the finiteness claim in [2, Theorem 1.1]. By Stoll [1, Corollary 7.4 and Proposition 3.7], existence of $P$ gives a rational degree-one class, hence an embedding $i:C\to J$ by subtraction of that class, and a unique element

$$
z\in\widehat{\Gamma},\qquad \Gamma=J(k),
$$

whose localizations are $i(P_v)$. The hat denotes profinite completion. Choose a basis $R_1,\ldots,R_r$ for the free part, lifted to $\Gamma$, and write $z_\ell\in\mathbb Z_\ell^r$ for the free coefficient vector at $\ell$. Use $N_v=\#J(\mathbb F_v)$ at good places.

We impose the following independence hypothesis on torsion. Outside a finite set of primes, for each finite set $L$ of remaining primes the joint Galois image on the groups $J[\ell]$, $\ell\in L$, is

$$
\prod_{\ell\in L}\operatorname{GSp}_{2g}(\mathbb F_\ell).
$$

In particular this hypothesis follows from openness of the adelic image in the full symplectic similitude group. No effectiveness or uniformity in $J$ is required.

## The alternative

Call a finite component a division point here if some positive integer multiple of $i(P_v)$ belongs to $\Gamma$. For a rational vector $b$ put

$$
S_b=\{\ell:b\notin\mathbb Z_\ell^r\ \text{or}\ z_\ell\not\equiv b\pmod\ell\}.
$$

**Theorem 1.** If the division components have positive upper density, there is a unique $b\in\mathbb Q^r$ with

$$
\sum_{\ell\in S_b}\frac1\ell<\infty.
$$

Up to a set of density zero, every division component has free coefficient vector $b$ in $\Gamma\otimes\mathbb Q$ and $z_{p(v)}=b$ exactly, where $p(v)$ is the residue characteristic, provided the local logarithms of the $R_j$ are linearly independent over $\mathbb Q_{p(v)}$. The assertion about the free coefficient vector of the division point itself does not require logarithmic independence.

Moreover if $P$ is not diagonal rational, there is a $\delta>0$ independent of $B$ such that for every sufficiently large $B$ the set

$$
\left\{v : \exists\ell>B,\quad
(\ell\in S_b\ \text{and}\ \ell\mid N_v)
\quad\text{or}\quad \ell^2\mid N_v\right\}
$$

has lower density at least $\delta$. In fact the last assertion holds for **any** rational $b$, even without the independence hypothesis or the positive-density premise. Its force is greatest when $S_b$ is sparse.

**Theorem 2.** Suppose also $\operatorname{End}_{\bar k}J=\mathbb Z$ and $r<g$. Assuming He–Jian [4, Theorem 1.2], one can replace “division” by “algebraic over $k$” throughout Theorem 1, and the logarithmic independence in that theorem holds at all finite places.

In particular, if the large-prime sets displayed above have lower densities tending to zero for every reciprocal-summable set in place of $S_b$, then under the hypotheses of Theorem 2 any nondiagonal point must have transcendental components at a density-one set of places. The tail estimate is a separate sieve problem. Neither this estimate nor the exclusion of such transcendental adelic points is assumed in the two theorems.

## How a simultaneous discrepancy is detected

We first prove a bound for reductions of elements of $\widehat{\Gamma}$. Exclude 2, the primes dividing the order of the torsion in $\Gamma$, and the finite exceptional set of the independence hypothesis. For $w\in\widehat{\Gamma}$ let $L$ be a finite set of allowed primes at which the reduction of its free vector modulo $\ell$ is nonzero. Then

$$
\overline{\operatorname{dens}}\{v : \operatorname{red}_v(w)=0\}
\le\prod_{\ell\in L}
\left(1-\frac{1-1/\ell}{\ell+1}\right). \tag{1}
$$

Reduction here is the continuous extension of the map on $\Gamma$ to the finite group of points of the special fiber.

For each $\ell\in L$, choose $W_\ell\in\Gamma$ representing $w$ modulo $\ell$ and one point $U_\ell$ with $\ell U_\ell=W_\ell$. The Galois action on the finite fibers $U_\ell+J[\ell]$ has joint image the full product of the corresponding affine groups with linear parts as above. Here are details that avoid any separate assumption of Kummer independence.

Write $G$ for the product of the linear groups. Restrict the Kummer cocycle $\sigma U_\ell-U_\ell$ to the subgroup fixing all these torsion spaces. Its image is a $G$-stable additive subspace in $J[\ell]$. If zero, the cocycle would factor through $G$, where every cocycle with these coefficients is a coboundary. Indeed compare the two orders of multiplication by the central element acting as $-I$ at $\ell$ and as identity elsewhere. For a cocycle $c$ and this element $h$ one gets $(h-1)c(s)=(s-1)c(h)$, and $h-1=-2$ is invertible. A coboundary would give a rational division point of $W_\ell$, contrary to the choice of its class. The image is therefore full by transitivity on nonzero vectors. These full projections of the translation subgroup give the full product because their orders are pairwise coprime. This proves the joint assertion.

For a uniform random linear part let $X$ count its fixed nonzero vectors. Orbit counting gives $\mathbb E X=1$ and $\mathbb E X^2=\ell+1$. Indeed ordered nonzero vector pairs have $\ell-1$ dependent orbits indexed by the nonzero ratio, and two independent orbits according as the pairing is zero or nonzero. Symplectic basis extension and arbitrary multipliers give transitivity in the latter two cases, both present since $g\ge2$. Thus $\Pr(X>0)\ge1/(\ell+1)$ by Cauchy–Schwarz. When $X>0$, the image of the linear part minus identity has codimension at least one, so a uniform translation makes the affine map fixed-point-free with probability at least $1-1/\ell$.

At good unramified places away from $L$, if $w$ reduces to zero then each $W_\ell$ is divisible by $\ell$ in $J(\mathbb F_v)$. Indeed $w-W_\ell\in\ell\widehat{\Gamma}$. Hence the corresponding Frobenius has a fixed point in each fiber, by good reduction and finite étaleness of multiplication by $\ell$. Chebotarev applied to the joint finite extension, with the preceding product calculation, proves (1).

## Selecting the rational vector

By finite-rank Mordell–Lang [5], the intersection of $i(C)$ with the division hull of $\Gamma$ in $J(\bar k)$ is finite. Otherwise the curve would be a translate of an abelian subvariety, impossible for its genus. A division component is algebraic by finiteness of multiplication, so all such components arise from this finite set via embeddings. For a point $x$ in the set choose $D>0$ clearing division and torsion so that

$$
[D]x=\sum_j a_j R_j,\qquad b=(a_j/D)_j .
$$

The vector is independent of those choices and unchanged by conjugation. At each place arising from $x$, the element $w=Dz-\sum_j a_jR_j$ localizes to zero. Away from finitely many primes its free vector is nonzero modulo precisely the primes in $S_b$. By (1), if the reciprocal sum diverges the set of these places has density zero, since the finite products tend to zero. Positive upper density and finiteness of the list force an exceptional $b$. Two distinct rational vectors disagree modulo almost every prime, so two such exceptional sets cannot both have convergent reciprocal sum. The assertion on exact $p(v)$-adic coefficients follows by taking logarithms whenever the indicated independence holds.

## Why the large primes cannot be discarded

Fix any $b=a/D$ with $a$ integral and $D>0$. Put $R=\sum_j a_jR_j$, $w=Dz-R$ and $Y=[D]i(C)-R$. This geometric curve is not an elliptic translate. Indeed the inverse image under multiplication by $D$ of such a translate is a finite union of elliptic translates. Thus $Y$ contains just finitely many geometric torsion points by Manin–Mumford, also a case of [5]. Choose $m>0$ killing all of them.

For a nondiagonal $P$, the element $mw$ is nonzero. Otherwise the coefficients of $z$ are rational and integral at every prime, hence integers. The remaining torsion coordinate is itself rational. Thus $z\in J(k)$ and its membership locally in the closed image of $C$ puts it in $i(C)(k)$. All finite components would then be the same rational point. Stoll [1, Corollary 7.3 and Theorem 8.2], applied to that singleton, gives the diagonal point also on connected components.

Stoll [1, Lemma 3.8] now gives a set $V$ of positive density $\eta$ on which $\operatorname{red}_v(mw)\ne0$. On this **fixed** set the orders of $\operatorname{red}_v(w)$ tend to infinity. Indeed for each fixed $h>0$ the finite scheme $Y\cap J[h]$ has all its geometric points killed by $m$. After removing finitely many places the same holds set-theoretically on its reductions. To see this, the locus in a model of this intersection where $[m]$ is nonzero is constructible with empty generic fiber, so its image in the base is finite. Reduction of $w$ lies on $Y$ at all good places outside a finite set since its localization is $[D]i(P_v)-R$. Taking the finite union for $h$ up to any fixed bound proves the claim.

For any fixed prime $\ell$, the upper densities of $\{v : \ell^s\mid N_v\}$ tend to zero as $s$ tends to infinity. In fact $N_v=\det(1-\operatorname{Frob}_v\mid T_\ell J)$ away from finitely many places, and the finite-level densities are the Haar measures of the matching congruence conditions by Chebotarev. Their intersection has measure zero. On the compact $\ell$-adic Lie image the analytic function $\det(1-g)$ is not identically zero on any open set, since every nonempty open set up to conjugation contains a good Frobenius by Chebotarev. Such a zero set is null, as follows in local charts by induction on dimension using the one-variable power series zero theorem and Fubini.

For each fixed sufficiently large $B$, choose exponents for the finitely many $\ell\le B$ so that the union of their exceptional divisibility conditions has upper density less than $\eta/2$. Outside this union, the part of the order supported on primes at most $B$ is bounded. For $\ell>B$ outside $S_b$, the element $w$ is divisible by $\ell$ in $\widehat{\Gamma}$, provided $B$ exceeds the torsion primes and primes dividing $D$. Thus a nonzero $\ell$-component of its reduction requires $\ell^2\mid N_v$. On $V$ outside the exceptional union an unbounded order must therefore give one of the two displayed events, apart from finitely many places. This proves the uniform lower bound $\delta=\eta/2$.

## Quantitative strengthening of the tail

On a subset of $V$ of the same density $\eta$, the reduction order of $w$ is larger than $(N v)^\alpha$ for any fixed $0<\alpha<1/5$, where $N v$ is the residue field size. In particular, for any $0<\beta<1/5$ and fixed sufficiently large $B$, the stronger event

$$
\prod_{\substack{\ell>B\\ \ell\in S_b}}\ell^{v_\ell(N_v)}
\;\prod_{\substack{\ell>B\\ \ell\notin S_b}}\ell^{\max(0,v_\ell(N_v)-1)}
>(N v)^\beta
$$

has lower density at least $\eta/2$. Indeed choose $\beta<\alpha<1/5$, discard the same exceptional union for the small primes as before and divide by their bounded contribution. For $\ell\notin S_b$ above the cutoff, divisibility of $w$ removes at least one power from the order bound whenever $\ell\mid N_v$.

Here are details of the uniform estimate needed to allow a growing cutoff on the order. Write $f=[D]i-R:C\to J$. Choose a sufficiently high symmetric very ample bundle $L$ on $J$ so that both its embedding and the embedding by $H=f^*L$ on $C$ are projectively normal. This is possible by ampleness of the pullback under a finite map onto its image and the high-power embedding theorem. Choose bases and homogeneous coordinates over $k$. Outside a fixed finite set all the fixed schemes, equations and morphisms below have good models, after enlarging the set for each of the finitely many fixed choices.

For every $h\ge1$ the morphism $[h]f$ has a collection of homogeneous coordinate tuples on $C$, all of one degree $D_h=O(h^2)$, covering $C$ in characteristic zero. Each tuple represents the morphism wherever the tuple does not vanish. Take coefficients integral in the number ring with logarithms of their maximum absolute sizes, enlarged to at least one, bounded by $O(h^2)$ at all archimedean embeddings. To construct them use degree one for $f$ and degree four for doubling, by symmetry and projective normality. For odd $h=2a+1>1$ add $[a]f$ to $[a+1]f$ using finitely many addition laws of bidegree $(2,2)$. Such laws covering $J\times J$ follow from the theorem of the square in its product form
$$
\mu^*L\otimes \delta^*L\simeq L^2\boxtimes L^2,
$$
where $\mu,\delta$ are sum and difference. Multiply the sum coordinates by the pullbacks under difference of all basis sections and lift to polynomials by projective normality. Use all choices in composition. Degrees obey the recursions $D_{2a}=4D_a$ and $D_{2a+1}=2D_a+2D_{a+1}$. The logarithms of the largest coefficient one-norms obey the same upper recursions with a bounded additive constant after clearing the fixed laws' denominators. Unfolding to depth at most $\lceil\log_2 h\rceil$ gives the bounds, since total weights grow by at most four per step. The identities that every tuple is proportional to the true coordinates remain valid under good reduction even if a tuple vanishes.

Apply the linear equations of the origin to these tuples to get forms of degree $D_h$ with base divisor $Z_h$ supported on $([h]f)^{-1}(0)$ in characteristic zero. Its degree is at most $D_h\deg H$. Let $s$ run through a fixed finite list of forms of the same positive degree $a_0$ cutting out $([m]f)^{-1}(0)$ set-theoretically, also after excluding finitely many primes. Every $s$ vanishes on the support of $Z_h$ by the choice of $m$. Choose $j=O(D_h)$ with $j\ge D_h\deg H$ and $t=a_0j$ so large that $(t-2D_h)\deg H>2g$. Then $s^j$ is in the span on $C$ of the above degree-$D_h$ forms times degree-$(t-D_h)$ monomials. Indeed after removing $Z_h$ their linear system is base-point-free. Two linear combinations generate $H^{D_h}(-Z_h)$ everywhere, by avoiding the finitely many zeros of a first nonzero section. The kernel of the resulting two-generator surjection is the inverse line bundle. Tensor by $H^{t-D_h}$ and take sections. The kernel has vanishing first cohomology by the degree bound and $s^j$ vanishes along $Z_h$. Projective normality gives the claimed monomial span.

Write this span in a standard monomial basis of the homogeneous coordinate ring of $C$ at degree $t$. There are $O(t)$ rows by the Hilbert polynomial. Entries including those for $s^j$ have logarithmic size $O(t)$ and can be cleared by one common denominator of logarithmic size $O(t)$. To check this use a fixed homogeneous Gröbner basis with graded lex order. A positive integral weight vector makes each of its finitely many leading monomials strictly heavier than all corresponding tails, by taking sufficiently separated successive weights. Thus reduction of a degree-$t$ monomial has depth $O(t)$ along each branch, bounded branching and fixed coefficients. A fixed common denominator to power $O(t)$ suffices, and expansion increases the coefficient one-norm by at most an exponential in $t$. These reductions remain identities off the fixed denominator primes.

Choose a nonzero maximal-rank minor of the spanning columns after clearing denominators. Its absolute norm is a positive integer with logarithm $O(t^2)=O(h^4)$ by the determinant bound. Outside its prime divisors and the fixed exceptions the span still contains all $s^j$, by Cramer's rule. Consequently every reduced point of $C$ killed under $[h]f$ maps to zero under $[m]f$ there. This proves that the sum of $\log N v$ for exceptions for all $h\le U$ is $O(1+U^5)$. At $v\in V$ the point reduced from $P_v$ violates the latter vanishing. Taking $U=X^\alpha$ for $N v\le X$ therefore discards $O(1+X^{5\alpha})$ places, a density-zero set by the prime ideal theorem. This proves the strengthening.

## Algebraic components and rank

Assume the hypotheses of Theorem 2. The endomorphism condition implies geometric simplicity by complete reducibility. An independent list modulo torsion of $s$ geometric points on $J$ generates, as one tuple, a Zariski-dense cyclic subgroup of $J^s$. Otherwise the identity component of the closure would admit a nonzero annihilating homomorphism $J^s\to J$ by complete reducibility. Such a map is an integer row and gives a relation modulo torsion.

He–Jian [4, Theorem 1.2] applied to this tuple gives algebraic independence of all the logarithm coordinates in an algebraic basis at the chosen embedding. Hence the matrix of logarithm columns has rank $s$ for $s\le g$, since an $s$-row minor is a nonzero polynomial in these coordinates. This applies first to the basis lifts. If $i(P_v)$ is algebraic but outside their division hull, adjoining it would raise the rank to $r+1\le g$. Yet the continuous local logarithm of the localization of $z$ is a $\mathbb Z_{p(v)}$-linear combination of the original logarithms. This contradiction proves Theorem 2.

The rank condition can be certified from the lengths of consecutive finite Selmer quotients by a proposed independent list as in [3, Theorem 52.21]. Kummer exactness gives an increment in base-$p$ logarithmic order at least the missing rank, so equality of successive orders certifies spanning. Passing from a spanning list to a basis in (1) matters only at its finitely many index primes. The proof uses the joint affine action, since independent estimates for individual primes would not give the vanishing product.

## Sources

1. Michael Stoll, [Finite descent obstructions and rational points on curves](https://arxiv.org/pdf/math/0606465v3), Proposition 3.7, Lemma 3.8, Corollaries 7.3–7.4 and Theorem 8.2.
2. OpenAI, [Finiteness of Tate–Shafarevich groups of abelian varieties over number fields](https://github.com/openai/math/tree/main/preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026), Theorem 1.1.
3. OpenAI, [Synthetic arithmetic cohomology II. Comparison to Galois cohomology](https://github.com/openai/math/tree/main/preprints/Synthetic-arithmetic-cohomology-II-Comparison-to-Galois-cohomology-December-25-2026), Theorem 52.21.
4. Kun He and Wenjie Jian, [Waldschmidt's Rank Conjecture and Algebraic Independence of p-adic Abelian Logarithms](https://hexagonmath.org/pdf/2612.08419v1), Hexagon 2612.08419v1, Theorem 1.2. This recent preprint is an explicit input only to Theorem 2.
5. Michael McQuillan, *Division points on semi-abelian varieties*, Inventiones Mathematicae 120 (1995).
