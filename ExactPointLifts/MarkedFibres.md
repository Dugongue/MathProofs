# Marked fibres realizing equations and all local tests

Let $V$ be smooth, projective and geometrically integral of dimension $N\ge1$ over a number field $k$. Let $D_1,\ldots,D_r$ be effective Cartier divisors on $V$, with $r\ge1$, and take their **scheme-theoretic** intersection $X$. This allows empty divisors. Fix $d\ge1$. As in [the bounded-degree construction](BoundedDegreeLift.md), the test fields $E$ are all extensions of degree at most $d$ of $k(t_1,\ldots,t_s)$, for all $s\ge0$.

**Theorem.** There exist a smooth projective geometrically integral $N$-fold $Y$ of general type, a dominant generically finite morphism $\pi:Y\to V$, and maps $h_i:Y\to C_i$ to smooth projective geometrically integral curves with $C_i(E)=\{P_i\}$, $P_i\in C_i(k)$, satisfying the following.

* Projection gives bijections $Y(E)\to X(E)$.
* Write $Z$ for the simultaneous fibre $h_i=P_i$. There is an open $U\subset V$ containing every $V(E)$ point such that $Z\cap\pi^{-1}(U)\to X\cap U$ is an isomorphism. At every point of this open part of $Z$, projection is étale and
$$
 h_i^*\mathcal I_{P_i}=\pi^{-1}\mathcal I_{D_i}\cdot\mathcal O_Y
$$
as ideals in the local ring, writing pullback on the left for the image ideal.
* Both $\operatorname{vol}(K_Y)$ and $h^0(Y,\Omega_Y^1)$ can be made arbitrarily large at a fixed generic degree of $\pi$.

In particular for every local $k$-algebra $A$ with residue field among the tests, projection gives a functorial bijection $Z(A)\simeq X(A)$, because an open neighbourhood of the image of the closed point contains the image of the whole local spectrum. This works also for nonreduced $X$. The restriction to $Z$ matters. Unconstrained infinitesimal lifts on $Y$ see the smooth ambient space.

The curve construction and classical resolution input are those of the preceding note. Compare the anonymous project *gln*, [resolution statement](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AlgebraicGeometry/Resolution/Statement.lean). We use characteristic zero throughout.

## 1. Matching line bundles without changing local equations

For an individual $D$ with defining section $s_D$ of $L=\mathcal O_V(D)$ choose a very ample bundle $H$ on $V$. Choose distinct primes $a,b$ both larger than $d,N+1$ and positive integers $u,v$ with $1+au=bv$. For $m$ sufficiently large, put
$$
 M=H^{bm}\otimes L^u,\qquad M'=H^{am}\otimes L^v,\qquad
 T=L\otimes M^a=(M')^b .
$$
Take $M,M',T$ very ample and $K_V\otimes T$ ample.

There exist sections $Q$ of $M^a$ and $R$ of $(M')^b$ nowhere zero on any $V(E)$. Indeed take $N+1$ sections of $M$ without a common geometric zero, by general projection over the infinite field $k$. Form their linear combination with independent coefficients in a degree-$a$ extension of $k$ and take its norm. After passage to any $E$ the constant extension remains a field of degree $a$ by coprimality over the rational function field. The same argument applies to $M'$ with $b$. The two sections
$$
 F=s_D Q,\qquad R
$$
now belong to the same bundle $T$. On the open where $Q$ and $R$ are nonzero the first section defines exactly $D$, including all multiplicities. We use these choices for each $D_i$ and take $U$ to be the intersection of all these opens.


## 2. Adding one equation

Let $p:V_0\to V$ be any dominant generically finite map with $V_0$ smooth projective geometrically integral of the same dimension. Let $B$ be a smooth projective geometrically integral curve with a rational point $P$. Take a divisor on $V_0\times B$ given by pulling back an equation on $V\times B$ of bundle $T\boxtimes J$, for $J$ sufficiently positive on $B$. Prescribe at $P$ the equation
$$
 F+wR+O(w^2)=0
$$
in a local parameter $w$ and a local frame of $J$. Choose the remaining coefficients generally.

The resulting divisor is geometrically integral. To see this, use the linear system spanned by one interpolating section and the space of pulled-back sections of $T\boxtimes J(-2P)$ viewed in $T\boxtimes J$. There is no fixed component. Away from $P$ the latter sections generate, and on the fibre at $P$ the section $p^*F$ is nonzero. The system has image of dimension $N+1$ since the subsystem factors, off $P$, through the generically finite product map and a very ample system. Bertini irreducibility in characteristic zero gives the claim, normalizing the coefficient of the interpolating section to one. In particular the degree bound on $J$ can be chosen independently of $p$.

Resolve the divisor projectively preserving its smooth locus to obtain $V_1$. The projection $q:V_1\to V_0$ has generic degree $\deg J$, by considering the zero scheme on the generic copy of $B$. Over $p^{-1}(U)$ the fibre at $P$ is just $p^{-1}(D\cap U)$ scheme-theoretically. The derivative in the curve direction is a unit there, so the resolution changes nothing near that part of the fibre and $q$ is étale there. Moreover $w$ generates the same ideal as the pullback of $s_D$ since $Q$ and $R+w(\cdots)$ are both units there. Over an arbitrary test field even points outside this description cannot intervene if $B(E)=\{P\}$, because the image in $V$ belongs to $U$.

## 3. Ensuring general type and high irregularity

For the first equation use $V_0=V$ and the curve $B$ of Section 1 of [the preceding proof](BoundedDegreeLift.md), before passing to the cover with a unique test point. The preceding construction gives $f:V_1\to B$, which is dominant since $T$ is very ample and nontrivial. For $N\ge2$ its geometric generic fibre is smooth and integral with ample canonical bundle. Indeed evaluation at another point of $B$ is unrestricted by interpolation, so a general fibre is a smooth connected ample divisor in $V$ and adjunction applies. The resolution leaves it unchanged. For $N=1$ we have a finite morphism of smooth curves of degree $\deg T$.

As in Section 3 there, take covers $\nu:C_1\to B$ of one fixed prime degree $e>d+1$, unramified over the nonsmooth fibres and with the same prescribed splitting behaviour over the finite list of low-degree points. For $N=1$ also take $e>\deg T$. Their genera grow without bound. The fibre product $V_1\times_B C_1$ is smooth and geometrically integral. For $N=1$ the coprime degrees give linear disjointness even over $\bar k(B)$, dispensing with the need for a prescribed Eisenstein fibre. For $N\ge2$ use geometric integrality of the generic fibre and flatness. The distinguished point $P_1$ is the sole test point of $C_1$ and is unramified, so the entire local description in Section 2 still holds over that point.

The calculation in Section 4 of [the preceding proof](BoundedDegreeLift.md) applies verbatim. For a fixed very ample $H_1$ on $V_1$, some $bK_{V_1}-H_1$ has a nonzero section on the generic fibre and its vertical poles can be cleared by twisting from $B$. After pulling back, the ramification divisor on $C_1$ contributes an unbounded degree to the curve term, giving unbounded canonical volume at fixed generic degree $e\deg J$ over $V$. Pullback of differentials from $C_1$ is injective by separability and dominance, so irregularity is also unbounded.


For each further equation apply Section 2 to the preceding smooth variety mapping to $V$, using a fixed curve with a unique test point, for instance a single fixed choice among the covers just constructed. Keep the degrees of all further $J$ fixed. At each step the new marked fibre over $U$ is exactly the inverse image of the next divisor on the preceding space. Imposing the earlier marked fibres by base change therefore cuts out the scheme-theoretic intersection on $U$, and the local ideal equalities persist under pullback. Every test point must be on all marked fibres. The generic degrees multiply, and canonical volume and the dimension of the space of one-forms cannot decrease under these dominant generically finite maps between smooth varieties in characteristic zero, by pullback of sections. This proves the theorem.

## 4. Contact orders and the number of marks

Let $A$ be a Henselian local $k$-algebra with test residue field $E$. Any map $\operatorname{Spec} A\to V$ whose closed point lies in $X(E)$ lifts uniquely to $Y$ by the étale property at the unique residue lift. For each $i$ the ideal of contact with $D_i$ becomes exactly the ideal of contact with $P_i$ under $h_i$. Thus for arcs one recovers every individual order, including infinity, even when the arc leaves $X$. For arbitrary local rings the assertion about the simultaneous fibre still holds without Henselianity.

At a test point, any construction by a marked fibre of a smooth target of dimension $q$, with the same local ideal of $X$ after étale pullback, requires $q$ at least the minimal number of generators of this ideal. Indeed the ideal of a smooth rational point is generated locally by $q$ parameters, and the generator number is unchanged under étale local extension by flatness and Nakayama. Consequently the number of marked curves here is optimal whenever the displayed equations are a minimal system at some test point. For example $r$ independent hyperplanes in $\mathbb P^N$ with $1\le r\le N$ meet this condition.

