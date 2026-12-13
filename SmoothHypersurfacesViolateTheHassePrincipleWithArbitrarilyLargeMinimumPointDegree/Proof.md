# Everywhere locally soluble smooth hypersurfaces of index one with no points of bounded degree

**Theorem.** Fix integers $b\ge1$ and $n\ge4$. In every sufficiently large degree $d$ there exists a smooth geometrically integral hypersurface $H/\mathbb Q$ in $\mathbb P^n$ with all of the following properties.

1. $H(\mathbb Q_v)\ne\varnothing$ at every place, including infinity.
2. $H$ has a zero-cycle of degree one.
3. $H(E)=\varnothing$ for every number field $E$ with $[E : \mathbb Q]\le b$.
4. Over every such $E$ the failure of the Hasse principle survives the étale Brauer–Manin obstruction.

One can prescribe the least degree of a closed point to be any odd prime $p>b$. The construction also works for $n=3$ with properties 1–3. These are high-degree hypersurfaces of general type.

In particular this gives smooth threefold hypersurfaces in $\mathbb P^4$ with points everywhere locally and no rational point. For the historical problem see [Poonen, *Rational Points on Varieties*, p. 267](https://math.mit.edu/~poonen/papers/Qpoints.pdf#page=267) and [Colliot-Thélène–Skorobogatov, *The Brauer–Grothendieck Group*, §13.3](https://www.imo.universite-paris-saclay.fr/~jean-louis.colliot-thelene/BGgroup_book.pdf#page=289).

The proof uses [OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, Theorem B and positivity in (1.2)](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf) as a preprint input. In particular no independent proof of the required height estimate is asserted. We need the bounded-degree and discriminant terms in that result.

## 1. A finite set supplying local points

Choose odd primes $q>p>b$ and three distinct rational primes $r_1,r_2,r_3$. In $\mathbb A^1$ take the finite reduced union $Z$ of the roots of
$$
x^p-r_1^{a_1}r_2^{a_2}r_3^{a_3}
\qquad (0\le a_i<p,\quad (a_1,a_2,a_3)\ne0)
$$
and the roots of $x^q-r_1$. Each polynomial has the indicated prime as its degree and is irreducible. At a prime with exponent nonzero in the right-hand side, a root has valuation with reduced denominator the full degree. Every field containing it therefore has degree at least this large. So the degrees of the closed points of $Z$ have minimum $p$ and gcd one.

For every completion $\mathbb Q_v$, the group $\mathbb Q_v^\times/\mathbb Q_v^{\times p}$ has dimension at most two over $\mathbb F_p$. At finite places the valuation contributes one dimension, and the units at most one. Away from $p$ this follows from the cyclic residue group and Hensel lifting on principal units, and at $p$ from the $p$-adic logarithm on $1+p\mathbb Z_p$. At infinity the group is trivial. Thus the images of the three primes are dependent and one polynomial has a local root.

Embed $Z$ on a rational line in $\mathbb P^n$. We will construct a smooth hypersurface through $Z$ with no points of degree at most $B=p-1$ outside $Z$.

## 2. Height bound for minimal zero sums

Take algebraic numbers $z_i\ne0$ with $\sum_{i=1}^s z_i=0$ and no proper nonempty zero subsum, and put $y=[z_1:\cdots:z_s]$. For any number field $E$ of degree at most $B$ over which $y$ is defined, write $R_E(y)$ for the sum of $\log\#\kappa(v)/[E : \mathbb Q]$ over finite places where the valuations of the coordinates are not all equal, using representatives over $E$. With $h$ the absolute logarithmic height and $\delta_E=\log|\operatorname{disc}(E)|/[E : \mathbb Q]$, we claim
$$
h(y)\le C_{s,B}(1+\delta_E+R_E(y)).
\tag{1}
$$
For $s=2$ this is immediate. For $s\ge3$ let $X\subseteq\mathbb P^{s-1}$ be the hyperplane of zero sum and $D$ the coordinate boundary. It is a log general type pair since the $s$ hyperplanes are in general position on $\mathbb P^{s-2}$.

We check that $y$ is outside the geometric exceptional locus of Theorem B. Any positive-dimensional integral complex subvariety $Y$ of $X$ meeting the torus and not contained in a proper subsum hyperplane is of log general type relative to $D$. Indeed set $z_s=1$. On the smooth torus part of $Y$, map each point to its translated tangent plane in the Lie algebra of the torus. This logarithmic Gauss map is generically finite onto its image. Otherwise a curve of constant translated tangent plane $V$ passes through a general point. At some point of its smooth projective model the vector of orders of the coordinates is nonzero. It belongs to $V$, since every linear functional vanishing on $V$ gives a combination of $dz_i/z_i$ vanishing along the curve, with residue zero.

Membership of a fixed vector in the translated tangent space is a closed condition there. As the integral vectors are countable and $\mathbb C$ is uncountable, some fixed nonzero integral vector $u$ belongs to the tangent plane generically. Set $u_s=0$. The derivation $\delta(z_i)=u_i z_i$ preserves the ideal in the torus by tangency on a dense open. Applying successive powers to $\sum z_i$ and inverting the Vandermonde matrix of the distinct weights shows that each weight class gives a vanishing subsum. There are at least two weights, a contradiction.

On a smooth projective resolution with reduced inverse image of $D$ a simple normal crossings divisor, the differentials $dz_i/z_i$ have only logarithmic poles there. Their top wedges are log canonical sections defining the Plücker map of this Gauss map. Generic finiteness implies bigness. This proves the assertion, so Theorem B over $\mathbb Q$ with degree bound $B$ gives (1) first over $\mathbb Q(y)$. The discriminant term only increases on passing to $E$ by the tower formula. More precisely the increase is the normalized log norm of the relative different. The truncated count can decrease only at ramified places, with loss bounded by this same increase since different exponents are at least the ramification indices minus one. Thus (1) holds as stated.

For later use, if $P\in\mathbb P^n(\overline{\mathbb Q})$ has degree at most $B$ and $E=\mathbb Q(P)$ then
$$
\delta_E\ll_{n,B}1+h(P).
\tag{2}
$$
Normalize a coordinate of $P$ to one. A linear combination of the other coordinates with bounded integer coefficients generates $E$, by avoiding the at most $\binom B2$ hyperplanes for equality between conjugates on the grid $\{0,\ldots,\binom B2\}^n$. The generator has height $\le h(P)+O_{n,B}(1)$. Its primitive minimal polynomial has coefficients at most $2^B$ times the exponential of $B$ times this height by Mahler measure. Multiplying the generator by its leading coefficient gives an algebraic integer generating $E$ with conjugates of log size $O_{n,B}(1+h(P))$ by the root bound. The power basis discriminant bounds the field discriminant, proving (2).

## 3. A linear system with large powers

Let $a$ be large enough that the degree-$a$ forms vanishing on $Z$ generate the ideal sheaf after twisting. Let $V$ be their rational vector space of dimension $r$ and put $m=r+5n+2$. Fix integral linear forms $L_1,\ldots,L_m$ such that any $n+1$ are independent and with the following property. For every forest of $2n-1$ edges on the index set, no geometric projective line has all used restrictions nonzero and those on the ends of each edge proportional. Indeed restriction to a fixed line is surjective onto binary linear forms. Root each tree. Each nonroot must become a nonzero multiple of its parent on the line, costing one dimension. As lines vary in dimension $2n-2$, the closure of this incidence after projection is proper. Avoid finitely many such closures and scale the chosen rational forms.

For any $D>0$ consider
$$
G=\sum_{i=1}^m F_i L_i^D,\qquad F_i\in V .
$$
For general choices any $r$ of the $F_i$ span $V$, and $G$ cuts out a smooth hypersurface. Off $Z$ the system has no base points, so Bertini applies. At a point of $Z$ one $L_i$ is nonzero and varying the corresponding $F_i$ supplies all first derivatives, since $Z$ is reduced of dimension zero. There are finitely many such geometric points. The stated conditions together define a nonempty open.

Use a fixed basis with integral coefficients for $V$ and let the $mr$ parameters in this basis vary over $\{1,\ldots,R\}$, with $R\ge2$. Suppose the spanning condition holds and $P$ is a zero of $G$ of degree at most $B$ outside $Z$. We show that
$$
(D-A)h(P)\le C\log R+C'+D C''
\tag{3}
$$
with constants independent of $P,D,R$.

At most $r-1$ of the $F_i(P)$ vanish and at most $n$ of the $L_i(P)$ vanish. Partition the more than $4n$ surviving terms into minimal zero subsums. In each block put $z_i=F_i(P)L_i(P)^D$. The projective vector of the block is defined over $E=\mathbb Q(P)$. Use locally primitive coordinates for $P$ at each finite place of $E$. A difference of valuations among the $z_i$ requires a positive valuation of a surviving $F_i(P)$ or $L_i(P)$ there. The radical discards the multiplicity $D$.

In detail, for an integral degree-$a$ form $Q$ of coefficient size $O(R)$ and a global representative $x$ of $P$ with $Q(x)\ne0$, the normalized local order is
$$
v(Q(x))-a\min_j v(x_j)\ge0.
$$
Its sum over finite places weighted by $\log\#\kappa(v)/[E : \mathbb Q]$ is at most $a h(P)+\log R+O(1)$ by the product formula and the archimedean triangle inequality. For fixed linear forms use $h(P)+O(1)$. Hence
$$
R_E(z)\le m((a+1)h(P)+\log R+O(1)).
$$
Combining (1) and (2), for each pair within a block we have
$$
D h(L_i(P)/L_j(P))
\le h(z_i/z_j)+h(F_j(P)/F_i(P))
\ll 1+h(P)+\log R,
$$
since the latter form ratio has height at most $a h(P)+\log R+O(1)$.

Connect the vertices of each block by a tree. Every block has size at least two, so we can retain a forest of $2n-1$ edges. Its rows $L_i-t_{ij} L_j$ with $t_{ij}=L_i(P)/L_j(P)$ have rank exactly $n$. They annihilate $P$ and if their kernel contained a projective line through $P$ we would contradict the property of the $L_i$. Hence the maximal minors of any $n$ independent rows represent $P$. The determinant bound at all places gives
$$
h(P)\le\sum_{\text{chosen edges}} h(t_{ij})+O(1).
$$
Multiplying by $D$ proves (3).

## 4. Counting the excluded coefficient vectors

For fixed $n,B$ there are $O(\exp(c T))$ projective points of degree at most $B$ and height at most $T\ge0$ for some constant $c$. Normalize a coordinate to one and count the possible minimal polynomials of the remaining entries by the coefficient bound in Section 2.

Choose $D$ large enough that $D>A$ and $c C/(D-A)<1$. By (3), a single set of $O_D(R^{c C/(D-A)})=o(R)$ points contains all unwanted points for the grid of size $R$ under the spanning condition. Each point outside $Z$ imposes a nontrivial linear equation on the parameters since the system has no base point there. Such an equation removes at most $R^{mr-1}$ grid vectors. Thus unwanted points together exclude $o(R^{mr})$ vectors. The bad locus for the open conditions in Section 3 removes $O_D(R^{mr-1})$ vectors by the elementary grid zero bound on a nonzero polynomial vanishing on that locus. For large $R$ a permissible vector remains. This works for every sufficiently large $D$ and hence every sufficiently large degree $d=D+a$.

## 5. The local and global conclusions

The resulting smooth hypersurface is geometrically integral by projective intersection and smoothness. The inclusion of $Z$ gives all local points required and closed points of coprime degrees $p$ and $q$, hence a zero-cycle of degree one by Bézout. By construction no point of degree below $p$ occurs anywhere. The same hypersurface remains locally soluble over every number field by base change.

For $n\ge4$, geometric Lefschetz gives trivial geometric étale fundamental group, Picard group generated by the hyperplane class and zero geometric Brauer group. For the last assertion use weak Lefschetz in degree two with finite coefficients and the Kummer sequence. Hochschild–Serre and $H^1(E,\mathbb Z)=0$ give surjectivity of $\operatorname{Br}(E)\to\operatorname{Br}(H_E)$. Hence every adelic point is Brauer–Manin orthogonal by reciprocity. Every finite étale torsor is pulled back from the base field since the geometric fundamental group is trivial. Twisting it to the trivial torsor gives a section along which the adelic point lifts, still Brauer–Manin orthogonal by functoriality. This proves property 4.

The proof is existential. Theorem B in the cited preprint does not supply a numerical value for the geometric slope used here. No explicit degree bound or individual hypersurface equation is claimed.
