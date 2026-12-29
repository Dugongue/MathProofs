# Quadratic projections on the modular diagonal quotient

Let $p\ge19$ be prime, $t=j/1728$, and $U=\mathbf A^1\setminus\{0,1\}$. A projective congruence is a linear isomorphism of geometric $p$-torsion spaces modulo scalars fixed by the absolute Galois group of the ground field. This depends only on the parameters in $U$, since changing an elliptic curve at fixed parameter there changes its representation by at most a quadratic twist.

**Theorem 1.** Suppose $t,s\in\mathbf C(z)$ are nonconstant and there is a projective congruence over $\mathbf C(z)$ between the elliptic curves of invariants $1728t,1728s$. If $\deg t=2$, then $s=t$.

**Theorem 2.** For $X\ge2$, remove $O(X^{2/3})$ rational invariants of multiplicative height at most $X$. For any rational elliptic curve $E$ with remaining invariant, any rational elliptic curve $E'$ with $H(j(E'))\le X^{57}$ and every prime $p>17$ simultaneously,

* a projective congruence forces $j(E')=j(E)$,
* a linear congruence over $\mathbf Q$ forces $E'\simeq_{\mathbf Q}E$.

The exponent $2/3$ is optimal for both assertions. Assuming the ordinary rational $abc$ inequality, both hold with the same exceptional count and no bound on the height of the second curve.

For the large-prime theorem with a genus bound see [Bakker and Tsimerman](https://annals.math.princeton.edu/2016/184-3/p02). Theorem 2 strengthens the exceptional count in part of [the long second height theorem](../LongRangeCongruences/SecondHeight.md). Its optimality concerns rigidity up to isomorphism. The lower bound comes from isogenies, which are allowed in [ProofAtlas 191](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). We do not settle that conjecture.

## 1. Two genus bounds

Write $Y=X(p)_{\mathbf C}$ for the connected full-level curve, with group $G=\operatorname{PSL}_2(\mathbf F_p)$ over the parameter line. Put
$$
R=|G|=p(p^2-1)/2,\qquad \alpha=1/6-1/p .
$$
The branch indices above $0,1,\infty$ are $3,2,p$ respectively, so $2g(Y)-2=R\alpha$. The projective monodromy of either family is the pullback of this cover. In particular above a branch value of index $m$, a map with local degree $e$ gives inertia of order $m/\gcd(e,m)$. The projective congruence identifies these orders at every point of the source line.

The pullback by $t$ is connected since $G$ has no subgroup of index two. A projective congruence identifies the two geometric projective monodromies up to conjugacy in $\operatorname{PGL}_2(\mathbf F_p)$, so their kernels agree. In particular both have full image $G$.

If $s$ belongs to $\mathbf C(t)$ the identification descends to $\mathbf C(t)$. It is unique since the centralizer of $G$ in $\operatorname{PGL}_2$ is trivial, by commuting with the upper and lower unipotents. Thus the involution of the quadratic extension fixes the identification. Now the connected pullback of $Y$ by the rational function $s(t)$ is again $Y$ over the $t$-line. This gives a self-map of $Y$ of degree $\deg_t s$, necessarily one by Riemann–Hurwitz. The resulting parameter automorphism fixes the three distinguished values by their different inertia orders and is the identity.

Henceforth $\mathbf C(t,s)=\mathbf C(z)$. Write $D=\deg s$. The common smooth connected cover $C$ over the $z$-line has maps to $Y$ of degrees $2,D$. They give a birational map onto the image in $Y\times Y$, since $t,s$ recover $z$ and the first lift together with $z$ recovers a general point of $C$.

Let $a,b,c$ be the indicators of branching of the degree-two map $t$ above $0,1,\infty$, respectively. Its two distinct branch values give
$$
2g(C)-2=R(2\alpha+r),\qquad
r=2-a-b-c+a/3+c/p .
$$
Indeed the double cover of the first $Y$ is ramified over the points above each branch value having odd modular index. By Riemann–Hurwitz for the second map and by adjunction on the product,
$$
RD\alpha\ \le\ 2g(C)-2\ \le\ R(2+D)\alpha+4D.
\tag{1}
$$
For the upper bound, the image has self-intersection at most $4D$ by the Hodge index theorem. Subtract the combination of the two fibres with the same bidegree. The difference is orthogonal to the ample sum of the fibres and has nonpositive square. Also the geometric genus is at most the arithmetic genus.

In particular $D\le2+2/\alpha\le 2+228/13<20$ and
$$
r\le D(\alpha+4/R)<D/6.
\tag{2}
$$
The term $4/R$ must be kept here since the two degrees need not be equal.

## 2. Equality at the cusps

Both functions have the same poles as sets. Every pole of $t$ gives inertia of order $p$, so is a pole of $s$. Any further pole of $s$ would have multiplicity at least $p$, impossible since $D\le19$ and there is already a pole.

The number of points of inertia order three is $2-a$, and of order two is $2-2b$. Thus the numbers of distinct preimages of $0,1,\infty$ under $s$ are bounded respectively by
$$
 D/3+2(2-a)/3,\qquad D/2+(2-2b)/2,\qquad 2-c.
$$
For instance, every zero except the $2-a$ marked ones has multiplicity divisible by three. Moreover $D$ is even by the parity of the number of odd multiplicities above one.

The three counts sum to at least $D+2$ by Riemann–Hurwitz. Consequently
$$
 D\le 14-4a-6b-6c=6r+2-6c/p .
$$
In view of (2) and evenness, $D$ attains this even upper bound. Thus there is no ramification elsewhere. All marked points above zero and one have multiplicity one, and all other multiplicities there are three and two, respectively.

If $D=2$, then $b=c=1$. Both maps have the same double pole and the same two simple zeros, hence differ by a constant multiple. Each has its only finite branch value at one, so they agree.

For $D>2$ the map $s$ is an orbifold covering of the open modular orbifold, after removing the poles and giving the $2-a$ and $2-2b$ marked points orders three and two. In other words this punctured sphere is $\Gamma\backslash\mathfrak H$ for an index-$D$ subgroup $\Gamma\subseteq\operatorname{PSL}_2(\mathbf Z)$, with $s$ the natural projection. Indeed the inverse branches over $U$ have permutations at zero and one of orders dividing three and two, which gives the subgroup by the presentation of the modular group. Filling the finite punctures with the indicated stabilizers gives the assertion.

The other map $t$ lifts to a holomorphic map $F$ of the upper half-plane into itself, equivariant for a homomorphism $\rho$ from $\Gamma$ to the modular group. To see this, pull $t$ back to $\mathfrak H$. It has no poles there and the multiplicities above zero and one are divisible by three and two by the matching inertia orders. Thus local inverses of the modular uniformization continue around those points with trivial monodromy and extend holomorphically. Simple connectivity gives the lift and uniqueness up to a deck transformation gives equivariance.

The reductions modulo $p$ of $\rho$ and the inclusion are projectively conjugate. Both are precisely the projective monodromies on the common open where the maps take values in $U$, whose fundamental group surjects onto the orbifold group. In particular their matrix traces agree up to sign modulo $p$.

As $D>2$, the lift $F$ cannot be an automorphism. Otherwise $\rho(\Gamma)$ is a conjugate lattice of the same area, hence of index $D$ in the modular group, and $t$ would have degree $D$. By Schwarz–Pick the hyperbolic displacement between any two distinct points strictly decreases under $F$. Apply this to a point on the axis of a hyperbolic $\gamma\in\Gamma$ and its translate. The translation length of $\rho(\gamma)$ is strictly less than that of $\gamma$. Thus
$$
 |\operatorname{tr}\rho(\gamma)|<|\operatorname{tr}\gamma|,
$$
by the formula $2\cosh(\mathrm{length}/2)$ for hyperbolic absolute trace and the bound two otherwise. For integer traces this contradicts the congruence whenever $2<|\operatorname{tr}\gamma|<p/2$.

## 3. A short hyperbolic element

Here is a direct construction in the coset action. Put
$$
 S=\begin{pmatrix}0&-1\\1&0\end{pmatrix},\qquad
 A=\begin{pmatrix}0&-1\\1&1\end{pmatrix}.
$$
They have projective orders two and three. On $\Gamma\backslash\operatorname{PSL}_2(\mathbf Z)$ the right actions of $S,A$ have $n_2=2-2b,n_3=2-a$ fixed cosets. There are $m=(D-n_3)/3=4-a-2b-2c$ triples of $A$, so $1\le m\le4$ and $n_2+n_3\ge m$. A word stabilizing any coset is conjugate into $\Gamma$.

Regard each triple as a vertex with three slots. Pair slots interchanged by $S$, allowing loops. An $S$-fixed slot is a leaf, as is a slot paired with an $A$-fixed coset. All $A$-fixed cosets occur this way by transitivity and $D>2$. At a leaf slot the stabilizer contains respectively $S$ or $B=SAS$ in the projective group. Use the lift $B=\left(\begin{smallmatrix}1&-1\\1&0\end{smallmatrix}\right)$.

If two leaves occur at one vertex, order them so the first is sent to the second by $A$. The product $P A Q A^{-1}$ stabilizes the first, with $P,Q$ their respective stabilizers just given. Its absolute trace is three, four or five according as zero, one or two of $P,Q$ are $B$, by multiplication.

Otherwise each vertex has exactly one leaf. The rest forms one cycle by transitivity. Traverse it starting at an incoming slot. Each step has the form $A^{\pm1} S$. Up to signs and a common conjugation by $\operatorname{diag}(1,-1)$ these are the two elementary unipotents with off-diagonal one in opposite positions. A mixed word has trace between three and seven. Indeed if one letter occurs once, the trace is two plus the number of the other letter. With two of each the trace is six for adjacent pairs and seven for alternation.

In the remaining case all steps have one sign $e\in\{\pm1\}$. Start at a vertex with a leaf of type $B$, available since $n_3>0$. Its leaf is the slot reached from the incoming slot by $A^{-e}$. Thus
$$
 (A^e S)^m,\qquad A^{-e}B A^e
$$
both stabilize the incoming slot. Products of the second with the first or its inverse have absolute traces $|1\pm3m|$. Indeed for $e=1$ the upper right entry of $A^{-1}BA$ is $-3$, and for $e=-1$ the lower left entry of $ABA^{-1}$ is $3$.

Take trace four for $m=1$ and absolute trace $3m-1$ otherwise. For $m\le3$ this suffices for every $p\ge19$. For $m=4$ one has $a=b=c=0$, $D=14$ and $r=2$. The bound $2\le14(\alpha+4/R)$ from (2) excludes $p=19$, so $p\ge23$ and $11<p/2$ as required. This finishes Theorem 1.

## 4. The exceptional count

Use [the projected count and its proof, Sections 2–7](../LongRangeCongruences/SecondHeight.md) with
$$
 \beta=57,\qquad u=0.275,\qquad v=0.116.
$$
Then $u^2>57/760$, $u+15v>2$ and $2u+v=0.666<2/3$. The two determinant arguments there, using the [column valuation estimate](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AnabelianGeometry/Foundations/Curves/JetDeterminant/DeterminantValuation.lean#L11-L22), leave only finitely many fixed curves to consider in addition to $O(X^{2/3})$ invariants. Their origin matters.

* In the non-geometrically-isogenous case, each remaining curve of degree two over $t$ comes from graph monodromy. Thus there is a projective congruence over its complex function field. If the curve has genus zero, Theorem 1 gives $s=t$, which is excluded. The finitely many singular images do not matter.
* For distinct geometrically isogenous non-CM invariants the additional fixed covers are $X_0(q)$ with $q$ prime, of degrees $q+1\ge3$. The CM, extra automorphism and twist exceptions are already covered by the same argument in Section 7 there, using [the involution estimate](../TorsionInvolutions/Involutions.md).

Each remaining fixed map of genus zero with rational points and degree $d\ge3$ contributes $O(X^{2/d})$ by height comparison. In genus one the contribution is polylogarithmic by the Mordell–Weil theorem and canonical heights. Higher genus gives a finite contribution by Faltings' theorem. This proves the unconditional upper bound.

For the unrestricted variant use $abc$ in the form of (3) of [the density argument](../FreyDensity/FreyDensity.md) with $\delta=1/100$. Only the non-geometrically-isogenous case with both parameters in $U$ needs a partner bound. A projective congruence lifts after a quadratic twist by equality of determinants. The local calculation and isogeny bound in Section 2 there give
$$
 (\alpha-1/100)h(s)\le 3h(t)+\log(6p)+O(1),
 \qquad p\ll(1+h(t)+h(s))^C
$$
with $h=\log H$. Substituting the first into the second and absorbing powers of $\log p$ gives $p\ll(1+\log X)^{C'}$. Since $\alpha\ge13/114$, the first inequality now gives $H(1728s)\le X^{57}$ for sufficiently large $X$. Bounded $X$ is absorbed in the exceptional count.

Finally $X_0(2)$ is rational with a rational cusp and both projections have degree three. The projections differ at a general point since a non-CM elliptic curve has no degree-two endomorphism. In a rational parametrization take parameters of height at most $c X^{1/3}$ for a sufficiently small fixed $c>0$. Both invariants then have height at most $X$. After discarding the finitely many cusps, equalities and extra automorphisms, the $\gg X^{2/3}$ parameters give $\gg X^{2/3}$ distinct first invariants. The subgroup of order two is rational since at a general parameter the automorphisms are signs fixing it. Taking the quotient over $\mathbf Q$ gives the required linear congruences at every odd prime and proves sharpness.
