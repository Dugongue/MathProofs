# Undecidable integral points on plane quartics smooth even at infinity

**Theorem.** Fix any number field $E$ and finite set $S$ of rational primes. There is a computable algebraic field $K\supset E$ and a computable sequence of binary quartics $D_i(T,Y)$ over $\mathbb Z$ with the following properties.

* The projective plane closures are smooth geometrically integral curves of genus three. The line at infinity meets each in four distinct geometric points. Each affine equation has a real point and a smooth integral point modulo every prime, lifting to $\mathbb Z_p$.
* Every curve has only finitely many affine points over $\mathcal O_K[S^{-1}]$. For **every** ring $\mathcal O_K\subseteq R\subseteq\mathcal O_K[S^{-1}]$, the indices with an $R$-point form the ordinary halting set. In affirmative cases there are already witnesses in a cyclic cubic extension of a fixed number field inside $K$.
* Over that fixed number field $K$ is an elementary abelian cubic extension of infinite degree. Membership in $K$ is decidable in an effective algebraic closure, and its elements of bounded absolute Weil height can be effectively listed.

Any specified computably enumerable set can replace the halting set, allowing the field and sequence to depend on its enumeration. The construction depends on $E,S$. The problem is integral solubility of the **affine** equations. Their smooth projective closures always have a rational point at infinity.

The same equivalence holds if $T$ is required to be in $\mathbb Z[\sqrt2]$ and $Y$ to be an algebraic integer of absolute degree at most six. In fact the affirmative witness in Section 4 takes $T$ in that ring (the quotient belongs to $\mathbb Q(\sqrt2)$ and is integral) and $Y^3$ in the same ring. Negative instances have no points even with the unrestricted coordinates above.

The genus-two quartics in [Zhu, *Integral points on quartics with one cusp*](https://hexagonmath.org/pdf/2612.09330v1) have a degree-two projection. A smooth plane quartic has none. We use cyclic cubics, as in the context of [Zhu, *Integral points over finite extensions of an abelian cubic tower*](https://hexagonmath.org/pdf/2612.09335v1), but the genus-four argument of its Lemma 2.1 does not directly apply. In genus three the third symmetric power dominates the entire Jacobian. We use Diophantine approximation there and arrange that among the infinitely many geometric pencils only one can contribute infinitely many integral triples. A separate marker prime for each input allows its single cubic step to occur arbitrarily late.

## 1. Integral cubic points

Let $C$ be a smooth plane quartic over a number field $F$. Assume the four distinct points of a line section at infinity include precisely one $F$-point $P$. Fix a finite set of places including the archimedean ones. Except for finitely many affine integral points of degree three over $F$ (integral outside those places), the three conjugates lie on a line through $P$.

To prove this let $D$ be their sum in $C^{(3)}(F)$. First consider $h^0(D)=1$. Use the Abel map
$$
 \pi:C^{(3)}\longrightarrow \operatorname{Pic}^3(C)
$$
and identify its target with the Jacobian by translation. The divisor $H=P+C^{(2)}$ is ample, since its pullback to $C^3$ is the sum of the three coordinate point divisors. The image $\Theta=\pi(H)$ is a translate of the theta divisor. Our point $\pi(D)$ is outside $\Theta$ by uniqueness of its effective representative. Also $\pi^*\Theta\ge H$ because the map is dominant and $H$ is a prime divisor mapping into $\Theta$.

Enlarge the finite set of places to a set $V$ so that the integral affine points and their conjugates reduce away from $P$ outside $V$, using a smooth projective model at the good places. Thus the local heights of $D$ for $H$ outside $V$ sum to $O(1)$, using model metrics there. By functoriality and the lower bounds for local heights of effective divisors away from their support,
$$
 h_H(D)\le \sum_{v\in V}\lambda_{\Theta,v}(\pi D)+O(1).
$$
Here heights are logarithmic with place weights included. By Faltings, *Diophantine approximation on abelian varieties*, Ann. of Math. 133 (1991), Theorem 2, the sum on the right is at most $\epsilon h_\Theta(\pi D)+O_\epsilon(1)$ for each $\epsilon>0$. Indeed apply the local approximation theorem to $\Theta$ at each of these finitely many places with sufficiently small exponent. The metric defined by a local equation gives the divisor version. By ampleness of $H$, $h_\Theta(\pi D)\le C_0 h_H(D)+O(1)$ for a constant $C_0>0$. Take $\epsilon C_0<1$ and use Northcott. This proves the required finiteness in this case.

If $h^0(D)\ge2$, Riemann–Roch gives an effective degree-one residual divisor $Q$ in $|K_C-D|$ over $F$. Thus $Q\in C(F)$ and $D+Q$ is a line section by adjunction. There are only finitely many $Q$ by the Mordell conjecture proved by Faltings. When $Q$ is affine, projection from $Q$ has degree three and maps the four points at infinity to four distinct pencil values. The line giving $D$ represents an $F$-rational pencil value. Outside finitely many places this value cannot reduce to any of those four values. Indeed retain good reduction of the morphism and its fibers over the four values, extending the field to split them if needed. The fiber divisor specializes as the specialization of $D$, whose support avoids infinity. Equivalently one can intersect the line with the quartic in the special fiber and cancel the fixed point $Q$. Thus the pencil values are integral away from four points of the projective line, a finite set of values by the unit equation after a change of coordinates sending three to $0,1,\infty$. This leaves only $Q=P$ as claimed.

## 2. The family and its finite-level tests

Choose a finite normal extension $B/\mathbb Q$ containing $E$, a primitive cube root of unity and $\sqrt2$. Fix $u=1+\sqrt2$, a unit of infinite order. Choose a prime $c>100$ unramified in $B$ and outside $S$. Write
$$
 g(X)=(X^2-a)(X^2-b), \qquad X Y^3=cg(X), \qquad X=1+dT, \tag{1}
$$
where $a,b$ are distinct positive integers and $d$ is a prime. The output polynomial is $XY^3-cg(X)$ after substitution. In characteristic zero the affine equation in $X,Y$ is smooth since $X\ne0$ and $g$ is squarefree. Its projective equation at infinity has simple roots $[0:1:0]$ and $[1:\sqrt[3]c:0]$ with the three choices of cube root. Thus it is smooth there too, hence geometrically integral by Bézout. The affine coordinate change extends to a projective automorphism. Over every field in our tower $c$ will remain a noncube by unramifiedness at $c$, so Section 1 applies with $P=[0:1:0]$. The pencil from this point uses $X$.

Over any number field $F$ and fixed finite localization the affine solutions can be listed effectively, even before imposing the substitution. For integral $X,Y$ outside the allowed places, the equation forces $X$ to be a unit outside those places and primes dividing $cab$. Enlarge the set accordingly and take representatives $r$ of its unit group modulo cubes. Write $X=rw^3$ with $w$ a unit. Then $cg(X)=r(wY)^3$. Use the effective superelliptic bounds of [Bérczes, Evertse and Győry](https://arxiv.org/abs/1301.7168) for each $r$ and the separable degree-four polynomial $cg$, then filter the finite lists directly. This computation of point sets is required only in the proof that a recursive construction exists.

## 3. Labels and initial emptiness

Use a computable schedule introducing one new label per round and serving a label at most once, only after introduction. Serve even label $2i$ exactly if $i$ enters the specified enumerable set. Serve all odd labels to ensure infinitely many steps. This is done by a queue of introduced labels known to require service, processing at most one per round. The output equations use the even labels alone.

At a given round let $F$ be the current finite extension of $B$, initially $B$. Each prior service has adjoined a cube root, and $F$ is unramified at $c$. For a new label $j$ choose a prime $q_j>100$ outside $S$, different from $c$ and all earlier markers, unramified in $F$, split completely in $B$, avoiding earlier coefficients $a_l b_l$, and such that all earlier $a_l,b_l$ are nonsquares modulo $q_j$. This is possible by Chebotarev because these rational numbers will have independent square classes over $B$. Indeed the automorphism over $B$ changing all signs is central over $\mathbb Q$ in their compositum with $B$.

Choose $a=a_j,b=b_j$ satisfying the following conditions.

* At $q_j$ take $a\equiv1+q_j\bmod q_j^2$ and $b\equiv2\bmod q_j$. At earlier markers both are nonzero nonsquares.
* At $c$ take $a\equiv1+c^2\bmod c^3$, $b\equiv2\bmod c$.
* At $2$ both are even. At each odd prime at most $100$ take $a\equiv1$, $b\equiv0$ modulo that prime.
* They have no common odd prime divisor. Each has valuation one at its own fresh odd prime unramified in $B$ and absent from all earlier coefficients and listed congruences, with the other coefficient a unit there.

The Chinese remainder theorem suffices, choosing the two fresh primes first, then $a$, then making $b$ avoid also any further odd divisors of $a$. These valuations prove the required square-class independence.

For all labels $l\ne j$ the coefficients $a_l,b_l$ are nonsquares at $q_j$, regardless of introduction order. All residue degrees above $q_j$ over the rational prime in any tower layer are odd, since it splits in $B$ and the extensions have degree a power of three. At any integral point on label $l$ in such a layer $X$ is a unit there, and $cg_l(X)/X$ is also a unit. By contrast $cg_j(1)$ has valuation one at $q_j$ in $F$. So the list of Section 2 over $F$ localized at $S$ for the new label contains no $X=1$. Choose $d=d_j>100$ congruent to two modulo three, outside $S$, avoiding $c g_j(1)$ and large enough that no $X$ on this list satisfies $X-1\in d\mathcal O_F[S^{-1}]$. This is effective since each nonzero difference excludes finitely many primes. The new equation has no points in this ring.

Every equation has smooth local points. At $d$ take $X=1$ and use bijectivity of cubing in the residue field with nonzero right side. At $c$ use $X=0,Y=1$ modulo $c$. At two use $X=Y=1$ and at odd primes at most $100$ use $X=1,Y=0$. In each case a partial derivative is nonzero. At any remaining prime $p$ consider the smooth projective model of $Y^3=cg(X)/X$ over $\mathbb F_p$. The rational function has order $-1$ or $1$ at zero by the coprimality condition, so this cover is geometrically integral. It is tame with at most five branch points since the pole at infinity has order three. Thus its genus is at most three by Riemann–Hurwitz. The Weil lower bound $p+1-6\sqrt p$ exceeds $18$, so we may avoid all fibers over zero, infinity and roots of $g$. The resulting affine point has nonzero $Y$-derivative. Hensel lifting applies throughout. A real point follows by taking $X=1$.

## 4. One delayed cubic step

When serving $j$, choose arbitrarily large positive exponents $n$ with
$$
 X=u^n\equiv 1\pmod{d_j q_j^2 c^3\mathcal O_B}.
$$
These include every positive multiple of the order in the finite unit group. Set
$$
 A=cg_j(X)/X,\qquad F'=F(\sqrt[3]A).
$$
Here $A$ is integral and has valuation three above $c$. Thus $F'$ is unramified there, by dividing the radical by $c$ and using that the cube of the result is a unit in residue characteristic different from three. At any other active marker $q_l$ the radicand is a unit, so no ramification occurs there. Consequently up to service $q_j$ has remained unramified since introduction, and $A$ has valuation one there at all places. The new cyclic cubic extension is totally ramified there. The displayed choice gives a full integral point on the served equation, with $T=(X-1)/d_j$.

Require two more tests, with $s\ge1$ the serial number of this cubic step.

1. Some rational prime $p>2^s$, unramified in $F$ and different from three, has a place of $B$ at which the valuation of $A$ is not divisible by three.
2. At every point over $\mathcal O_{F'}[S^{-1}]$ on any active equation, $X\in F$.

Both are decidable by finite-level arithmetic and Section 2. The candidates give infinitely many classes in $B^\times/B^{\times3}$. Otherwise writing $A=r z^3$ for a fixed representative occurring infinitely often would give infinitely many points $(X,z)$ on $r X z^3=cg_j(X)$ integral outside a fixed finite set, since $X$ is a unit. This contradicts Siegel's theorem for the genus-three curve. Only finitely many classes fail test 1 by finiteness of the ideal class group and finite generation of the units, applied outside the finite exceptional set of places. The map to $F^\times/F^{\times3}$ has finite kernel by Kummer theory, since there are only finitely many intermediate fields of $F/B$. Thus infinitely many distinct cubic fields $F'$ remain. By Section 1 applied over the fixed $F$ with fixed denominators, each active curve has only finitely many exceptional cubic points with $X\notin F$. Such a point determines its cubic extension, so test 2 removes only finitely many fields. This proves termination.

For $l\ne j$ any newly acquired point would now have old $X$ and new $Y$. But $Y^3=cg_l(X)/X$ is a unit above $q_j$ by Section 3. Adjoining its cube root cannot give the totally ramified extension $F'/F$. Integrality outside $S$ descends for old points. Thus only the served equation gains points, and only finitely many by Section 2.

## 5. Passage to the union

Let $K$ be the union of the finite layers. Each point in the largest ring occurs already at a finite layer, since membership outside the allowed denominators descends. Initial emptiness, the single service per label and Section 4 prove finiteness and the desired equivalence. All the radicands lie in $B$ so the tower over $B$ is elementary abelian, with one independent cyclic factor per service.

For effectivity write $F_s$ for the layer after service number $s$, with $F_0=B$. At the fresh place of test 1, inertia over $B$ in $F_s$ equals $\operatorname{Gal}(F_s/F_{s-1})$. It fixes the preceding layer by unramifiedness and has order three by the nondivisible valuation. Thus any $\alpha\in F_s\setminus F_{s-1}$ is moved by some inertia element $\sigma$. At a place above the chosen one,
$$
 |\alpha-\sigma\alpha|_v
 \le p^{-1/3}\max(1,|\alpha|_v)\max(1,|\sigma\alpha|_v)
$$
with $|p|_v=p^{-1}$. For integral $\alpha$ this is reduction modulo the maximal ideal, and otherwise apply it to the reciprocal. The same bound holds above that place of $B$ throughout $F_s$, since the group is abelian. Those places together have normalized weight at least $1/[B: \mathbb Q]$. Multiplying with the ordinary triangle bounds at all other places and using the product formula gives
$$
 2^{s/(3[B: \mathbb Q])}<p^{1/(3[B: \mathbb Q])}\le 2H(\alpha)^2
$$
for absolute multiplicative Weil height $H$. Hence a height bound reduces both membership and enumeration to a computably bounded finite layer, where the usual finite enumeration by degree and coefficient bounds applies.


## 6. A tensor consequence with an effective height exhaustion

Apply [the restriction construction over commutative rings, Theorem 1](Algebra.md) to (1), using $a,b,d$ as the three source parameters and no target parameters. This gives a fixed pencil with three changing entries, specialized to $A_i$, and a fixed binary target $B_0$. For every ring $R$ in the theorem and every nonempty finite list,
$$
 \mathop{\boxtimes}_{j=1}^n A_{i_j}\ \to_R\ B_0^{\boxtimes n}
 \quad\Longleftrightarrow\quad
 \text{every listed machine halts}.
$$
Indeed every target factor is identical. Any clopen splitting in the matching argument still gives a solution on every piece for each input, which glues to a solution over the ring.

All these conversions hold over $\mathbb R$, over every $\mathbb Z_p$ and over **every finite commutative ring**. For the last claim reduce the local points modulo the prime powers in the characteristic and use the Chinese remainder theorem and the structure map. Moreover the same returned $J_3$ works over $\mathbb Z$ for every list. Take $T=0$ and use the regular representation of the free rank-three algebra $\mathbb Z[Y]/(Y^3-cg(1))$. Its commuting integral matrices give the circuit sandwich in Algebra §1, with identity blocks on the markers and the separate unit. Reuse this catalyst on consecutive factors.

Despite these guarantees there is no computable bound in $i$ on the height of the largest entry needed in three bare conversion maps on positive instances over $\mathcal O_K$, even if one may choose **any positive equal power**. Indeed bounded-height entries are effectively listable by Section 5. To see why changing powers cannot evade the argument, extract the point by Algebra §§4–5. Over this domain the permutation is global. The singleton block of each matrix-side map is obtained by restricting to rows and columns with all other factors at the separate unit, just a selection of entries. Its core row and column divided by their respective anchor entries recover the scalar solution. Thus a finite list of possible entries gives a finite list of possible coordinate ratios **independent of the power**. Test those ratios directly for integrality and satisfaction of (1). This would decide halting.
