# Equal sums of high powers and diagonal Hasse failures

## Results

**Theorem 1 (uniform rigidity).** Fix a number of terms $m$ and a degree bound $b$. Let $D$ be sufficiently large in terms of $m,b$ alone. For every number field $E$ of degree at most $b$, in every relation
$$
\sum_{i=1}^m \epsilon_i x_i^D=0,\qquad x_i\in E,\quad\epsilon_i\in\{1,-1\},
$$
the nonzero terms cancel separately within each class of bases modulo roots of unity. More precisely, in each minimal nonempty vanishing subsum of nonzero terms, all quotients $x_i/x_j$ are roots of unity.

Consequently every equality of two sums of positive rational $D$th powers with at most $m$ terms in total is a permutation identity. This is the fixed-total-length asymptotic form of the Lander–Parkin–Selfridge problem [*A survey of equal sums of like powers*](https://doi.org/10.1090/S0025-5718-1967-0222008-0). We do not obtain their conjectured linear threshold in $m$.

**Theorem 2 (diagonal threefolds).** For every sufficiently large positive multiple $D$ of six, the smooth diagonal threefold
$$
x_0^D-17^{D/2}x_1^D-137^{D/2}x_2^D-2329^{D/2}x_3^D-2^{D/3}x_4^D=0
\quad\text{in }\mathbb P^4_{\mathbb Q}
$$
has a point over every completion and a zero-cycle of degree one, but no rational point. The entire adelic point set survives the étale Brauer–Manin obstruction.

**Theorem 3 (large minimum degree).** For each odd prime $p$ one can write down diagonal forms, in a number of variables depending only on $p$, with the same local and zero-cycle properties, and with minimum closed-point degree **exactly $p$**, for all sufficiently large multiples of a prescribed integer.

All three theorems use the height result in [OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, Theorem B and positivity in (1.2)](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf) as a preprint input. The equation in Theorem 2 is explicit as a function of $D$. Our argument does not give the numerical starting exponent. For the historical question on smooth hypersurfaces see [Poonen, *Rational Points on Varieties*, p. 267](https://math.mit.edu/~poonen/papers/Qpoints.pdf#page=267).

## 1. Height bound for minimal zero sums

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

## 2. Proof of uniform rigidity

In a minimal subsum of length $s$ with nonzero bases divide by the last base, obtaining bases $u_i=x_i/x_s$ with $u_s=1$. Put $P=[u_1:\cdots:u_s]$ and take $E=\mathbb Q(P)$, of degree at most $b$. Apply (1) with $B=b$ to $y=[\epsilon_i u_i^D]_i$. We have $h(y)=D h(P)$. Every place counted by $R_E(y)$ is a zero or pole of some $u_i$ for $i<s$, hence
$$
R_E(y)\le 2\sum_{i<s}h(u_i)\le 2(s-1)h(P)
$$
by the product formula. Combining with (2) for $P$, there is a constant $A$ depending only on $m,b$ with
$$
D h(P)\le A(1+h(P)).
$$
Thus $h(P)\le A/(D-A)$ for $D>A$. By Northcott there is a positive lower bound for the nonzero heights of algebraic numbers of degree at most $b$. For all sufficiently large $D$ it follows that every $u_i$ has height zero, hence is a root of unity by Kronecker's theorem. This proves the assertion for minimal subsums. Partitioning a relation into such subsums proves the whole assertion. For positive rationals, positive roots of unity are $1$, so the multiplicities agree on the two sides.

A useful equivalent description for high exponents is the following. Partition the indices of the nonzero bases by their images in $E^\times/\mu(E)$. In each class write $x_i=\zeta_i y$ for a common nonzero $y$ and roots of unity $\zeta_i$. The relation holds precisely when $\sum\epsilon_i\zeta_i^D=0$ in every class. Thus for exponents divisible by all root-of-unity orders in degree at most $b$ the test reduces to sign balance in each class. There are only finitely many such orders by Northcott.

## 3. The five-variable equation

The projective hypersurface is smooth by differentiation and geometrically integral by projective intersection. At each completion at least one of $17,137,2329=17\cdot137$ has a square root. Indeed at odd primes away from $17,137$ this holds by reduction and lifting. At $17$ use $137\equiv1\bmod17$ and at $137$ use quadratic reciprocity. At two use $17\equiv1\bmod8$, and at infinity use positivity. Taking the associated coordinate to be one and $x_0$ to be that square root gives a local point. The analogous two-coordinate construction over $\mathbb Q(\sqrt{17})$ and $\mathbb Q(\sqrt[3]2)$ gives closed points of degrees two and three, hence a zero-cycle of degree one.

If there were a rational point, its rescaled coordinates
$$
x_0,\quad \sqrt{17}x_1,\quad \sqrt{137}x_2,\quad
\sqrt{2329}x_3,\quad\sqrt[3]{2}x_4
$$
would satisfy the signed power relation in a field of degree at most twelve. For large $D$ two nonzero entries would differ by a root of unity by Theorem 1. The five real scaling factors are pairwise inequivalent modulo $\mathbb Q^\times$, by their distinct fractional valuations at $17,137,2$. Their quotients cannot become $\pm1$ upon multiplication by nonzero rationals. This proves global insolubility.

For any number field, a smooth hypersurface of dimension at least three has trivial geometric fundamental group and geometric Picard group generated by the hyperplane class by Lefschetz. Its geometric Brauer group is zero by degree-two weak Lefschetz with finite coefficients and the Kummer sequence. Hochschild–Serre therefore gives only constant Brauer classes, so all adelic points are orthogonal by reciprocity. Every finite étale torsor is pulled back from the field and admits a twist with a section. The section lifts the adelic point preserving orthogonality by functoriality. This proves the final assertion of Theorem 2.

## 4. Excluding all points below a prescribed prime degree

Fix an odd prime $p$, choose another prime $q>p$, and use the positive real scaling factors
$$
\alpha_a=(2^{a_1}3^{a_2}5^{a_3})^{1/p},\quad
a\in\{0,\ldots,p-1\}^3,\qquad \beta=7^{1/q}.
$$
For every $D$ divisible by $pq$ the diagonal equation
$$
x_0^D-\sum_{a\ne 0}\alpha_a^D x_a^D-\beta^D y^D=0
$$
has integer coefficients, with the all-zero index carrying factor $\alpha_0=1$. Smoothness and geometric integrality are as above. Its two-coordinate points over $\mathbb Q(2^{1/p})$ and $\mathbb Q(7^{1/q})$ have degrees $p$ and $q$ by Eisenstein, so its index is one.

For every completion $\mathbb Q_v$ the group $\mathbb Q_v^\times/\mathbb Q_v^{\times p}$ has dimension at most two over $\mathbb F_p$. At a finite place the valuation contributes one dimension, and the units at most one. Away from $p$ use the cyclic residue group and Hensel lifting on principal units, and at $p$ the $p$-adic logarithm on $1+p\mathbb Z_p$. At infinity the group is trivial. Some nonzero index $a$ therefore makes $2^{a_1}3^{a_2}5^{a_3}$ a local $p$th power. Any local $p$th root gives the desired point since $p\mid D$.

A point over a number field of degree less than $p$ would give a signed relation among the $D$th powers of the rescaled coordinates in a field of degree at most $(p-1)p^3q$. For all sufficiently large $D$, Theorem 1 would give two nonzero rescaled entries differing by a root of unity. At some prime among $2,3,5,7$ the quotient of the corresponding scaling factors has valuation with reduced denominator $p$ or $q$, normalizing the valuation of the prime to one. A root of unity contributes valuation zero. A quotient of coordinates over the original field cannot cancel this fractional valuation since every ramification index is strictly below $p$. This contradiction proves Theorem 3. Again every adelic point survives the étale Brauer–Manin obstruction.
