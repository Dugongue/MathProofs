# An affine hyperbolic hypersurface whose completion adds one point and admits no holomorphic realization

*Research note. Independent verification is pending.*

## 1. The example

**Theorem.** In every dimension $n\ge5$ and every sufficiently large degree there is a smooth affine hypersurface $U\subset\mathbf A^{n+1}$ over $\mathbf Q$ with the following properties over $\mathbf C$.

1. $U$ is Kobayashi hyperbolic. Its intrinsic Kobayashi distance is incomplete. Its metric completion adds exactly one point and is not locally compact at that point.
2. Every holomorphic map from $U$ to any complete Kobayashi hyperbolic complex space is constant.
3. Every holomorphic map from $U$ to any complex space hyperbolically embedded in a compact complex space is constant. In particular $U$ has no hyperbolic embedding in any compact complex space.
4. Every holomorphic map of a punctured disk to $U$ extends into one fixed smooth projective compactification. Every holomorphic map to $U$ from a smooth complex algebraic variety is algebraic.

In particular, the completion carries no complex space structure compatible with its topology. There is also no way to replace it by a different compactification making the original open immersion a hyperbolic embedding.

Lang's comparison of notions of hyperbolicity for affine varieties is discussed by [Javanpeykar and Levin, §1](https://arxiv.org/abs/2002.11709). They construct smooth affine Brody hyperbolic threefolds that are not hyperbolically embeddable. The example here separates **Kobayashi hyperbolicity from hyperbolic embeddability** in the affine case, with a stronger obstruction concerning all maps into such targets. The example retains both punctured-disk extension and algebraicity. We make no assertion here about whether Brody hyperbolicity implies Kobayashi hyperbolicity for affine varieties.

We use the disk estimate from *Prescribing the zero class of the Kobayashi pseudodistance on a smooth hypersurface*. Everything concerning the intrinsic affine metric, its completion and the obstruction to maps will be proved below. For a complex space $M$ write $d_M$ for its intrinsic Kobayashi pseudodistance. We use the defining separation property of a hyperbolic embedding $M\subset Z$, whereby distinct points of the closure have neighborhoods whose intersections with $M$ are at strictly positive $d_M$-distance. We always give complex spaces their ordinary Hausdorff topology.

## 2. A plane at infinity

In $\mathbf P^{n+1}$ prescribe a linear plane $S\simeq\mathbf P^2$. The disk estimate just cited gives, in every sufficiently large degree, a smooth hypersurface $H$ over $\mathbf Q$ containing $S$ such that

* $d_H$ separates any two distinct points unless both lie in $S$, and
* holomorphic unit disks in $H$ centered on a given compact set off $S$ have uniformly bounded Fubini–Study derivative at zero.

Take a general rational hyperplane $L$ containing $S$. The divisor $D=L\cap H$ is smooth. Outside $S$ use Bertini. Along $S$ a hyperplane giving a singular section would be the tangent hyperplane of $H$ at a point of the plane. These form a family of dimension at most two, whereas the space of hyperplanes containing the plane has dimension $n-2>2$. Put

$$
U=H\setminus D.
$$

This is a smooth affine hypersurface. It is connected and $d_U\ge d_H|_U$, so it is Kobayashi hyperbolic. The punctured-disk and algebraicity conclusions follow from Theorem 3 of the cited disk construction, since $U$ avoids $S$. In the algebraic case the resulting morphism to $H$ factors through the open $U$ because it does on complex points.

The issue is now intrinsically affine. Although points of $S$ are joined by lines in $H$, those lines have been removed from $U$. We must compare distances using disks entirely inside $U$.

## 3. Short disk chains changing the normal coordinate

Fix distinct $p,q\in S$ and take homogeneous coordinates such that $L=(x_{n+1}=0)$, $p=[e_0]$, $q=[e_1]$. Denote the homogeneous equation by $F$ and put $a(z)=e_0+ze_1$. On neighborhoods of $p$ and $q$ in $H$ use respectively $s=x_{n+1}/x_0$ and $s'=x_{n+1}/x_1$ as the first coordinate of a polydisk chart. These are valid normal coordinates since $D$ is smooth. Write $\gamma_p(s)$ and $\gamma_q(s')$ for local transverse disks with other chart coordinates fixed at zero.

**Lemma 1.** There exist $0<\epsilon<\beta$ and $C>0$ such that, for all small nonzero complex $s$ and all complex $z$ with

$$
 |s|^{-\epsilon}\le |z|\le |s|^{-\beta},
$$

one has
$$
 d_U\big(\gamma_p(s),\gamma_q(s/z)\big)\le C|s|^\epsilon .
\tag{1}
$$

To prove this, the polynomials $\partial_i F(a(z))$ for $0\le i\le n$ have no common zero, by smoothness of $D$. Choose polynomials forming a vector $v(z)$ with last entry zero such that

$$
\sum_{i=0}^n v_i(z)\partial_i F(a(z))=1 .
$$

For parameters $s,b$ expand

$$
F(a(z)+s e_{n+1}+b v(z))=b+s P(z)+E(z,s,b),
$$

where $E$ has total order at least two in $s,b$. There are constants $C_0,M$ with $M\ge1$ such that the norms of $v,P$ and the coarse bound $|E|/(|s|+|b|)^2$ are at most $C_0 R^M$ for $|z|\le R$, $R\ge1$, $|s|,|b|\le1$. Take $R=|s|^{-\alpha}$ with $0<\alpha M<1/8$. On $|b|=|s|^{1/2}$, the terms other than $b$ have sum of absolute values strictly smaller than $|b|$ for small $s$. Rouché's theorem supplies a unique simple root inside that circle, varying holomorphically for $|z|<R$. Consequently

$$
g_s(z)=[a(z)+s e_{n+1}+b(z,s)v(z)]
$$

is a disk in $U$, since its last coordinate is exactly $s$. The perturbation of the first $n+1$ homogeneous coordinates is $O(|s|^{3/8})$ uniformly.

Take $\beta=\alpha/2$ and $\epsilon=\alpha/4$. The Poincaré distance in the radius-$R$ disk from zero to $z$ in the prescribed range is $O(|s|^{\alpha-\beta})$. In the chart at $p$, $g_s(0)$ has normal coordinate $s(1+O(|s|^{3/8}))$ and remaining coordinates $O(|s|^{3/8})$. In the chart at $q$, $g_s(z)$ has normal coordinate $(s/z)(1+O(|s|^{3/8}))$ and remaining coordinates $O(|z|^{-1})$. These estimates use smooth local coordinates obtained by retaining the normal coordinate and some of the other affine coordinates. In a product chart with the normal hyperplane removed one can change the remaining coordinates at cost bounded by a constant times their displacement on a smaller polydisk. Changing a small nonzero normal coordinate $w$ to $w(1+\rho)$ costs $O(|\rho|)$ for small $\rho$, by using the disk of radius $|w|/2$ about $w$. Applying these bounds at both ends proves (1).

**Lemma 2.** All sequences in $U$ tending in $H$ to any point of $S$ are Cauchy for $d_U$ and determine the same completion point.

First fix $p$ and set $a=|s|$. If $a^{1+\theta}\le|t|\le a$ with $\theta=(\beta-\epsilon)/(1+\epsilon)>0$, the intervals

$$
 [a^{1+\beta},a^{1+\epsilon}],\qquad
 [|t|^{1+\beta},|t|^{1+\epsilon}]
$$

intersect. Choose $w$ of any modulus in the intersection. Using (1) with $z=s/w$ and $z=t/w$ respectively gives

$$
d_U(\gamma_p(s),\gamma_p(t))\le 2C a^\epsilon.
$$

For arbitrary $0<|t|\le a$, insert intermediate parameters of moduli $a^{(1+\theta)^j}$ until the last step fits this comparison. The sum is bounded by

$$
2C\sum_{j\ge0}a^{\epsilon(1+\theta)^j}
\le \frac{2Ca^\epsilon}{1-a^{\epsilon\theta}},
$$

which tends to zero. Thus the entire transverse punctured disk has one limit at the origin. Any point tending to $p$ in the chart differs from the transverse disk at the same normal coordinate by a displacement of the remaining coordinates tending to zero. This costs vanishing distance in the product chart. Equation (1) identifies the limits at $p,q$ and the same argument applies to every line of the plane. This proves the lemma.

Call this completion point $\xi$. It lies outside $U$, since $d_U\ge d_H$ and $d_H$ is continuous and separates $S$ from each point of $U$. Continuity follows from the triangle inequality and the upper bound by local disk distances.

## 4. What happens elsewhere on the divisor

**Lemma 3.** No $d_U$-Cauchy sequence in $U$ tends in $H$ to a point $b\in D\setminus S$.

Choose a polydisk chart centered at $b$ disjoint from $S$, with $D$ given by a first coordinate $w=0$ and $|w|<1$. Choose smaller nested neighborhoods $V\Subset W$ of $b$ with $\overline W$ inside this chart. The cited derivative estimate on compact subsets of $H\setminus S$, applied after disk automorphisms, gives a uniform bound on ordinary speed relative to Poincaré speed as long as the image stays in $\overline W$. Hence a disk chain of sufficiently small total length starting in $V$ stays in $W$ along the Poincaré geodesic segments connecting its marked points. Indeed the first exit would require a fixed positive ordinary displacement.

The same reasoning on a slightly larger relatively compact neighborhood shows that every unit disk centered in $W$ sends a uniform smaller disk about zero into the chart. Restricting a disk in $U$ this way and projecting to $w$ gives a map to a punctured disk. Schwarz–Pick for the punctured disk bounds the variation of

$$
\log\log(1/|w|)
$$

along the above chains by a fixed constant times their total length. This follows from the punctured disk metric, proportional to $|dw|/(|w|\log(1/|w|))$, and rescaling by the fixed smaller radius at each center. A Cauchy sequence converging to $b$ would thus make this function Cauchy while it diverges, a contradiction.

By compactness of $H$, any Cauchy sequence has an ordinarily convergent subsequence there. If the limit is in $U$, local coordinate disks give convergence also for $d_U$. Lemmas 2 and 3 cover all remaining cases. Thus $\xi$ is the only added point.

Every metric neighborhood of $\xi$ contains $U\cap O$ for some ordinary neighborhood $O$ of the plane in $H$. Otherwise compactness of the plane would give a sequence contradicting Lemma 2. Pick $b\in O\cap(D\setminus S)$, possible since the plane has smaller dimension than $D$. Any sequence in $O\cap U$ tending to $b$ has no Cauchy subsequence by Lemma 3. No neighborhood of $\xi$ therefore has compact closure.

## 5. A local obstruction to holomorphic maps

**Lemma 4.** A holomorphic function on a connected neighborhood of $S$ in $H$ is constant. Any holomorphic map from such a neighborhood to a complex space that sends $S$ to one point is constant.

For the plane in a smooth degree-$d$ hypersurface the conormal sequence is

$$
0\longrightarrow\mathcal O_S(-d)\longrightarrow
\mathcal O_S(-1)^{\oplus(n-1)}\longrightarrow
N^*_{S/H}\longrightarrow0 .
$$

For each $j>0$, taking the symmetric power presents $\operatorname{Sym}^jN^*_{S/H}$ as a quotient of a sum of $\mathcal O_S(-j)$ by a sum of $\mathcal O_S(-d-j+1)$, since the first term of the original sequence is a line subbundle. On the projective plane the former have no sections and the latter have zero first cohomology. Thus all positive symmetric powers of the conormal bundle have no sections. A holomorphic function is constant on the compact plane. Subtract the constant. Its successive normal Taylor terms are sections of these symmetric powers once previous terms vanish. Induction gives vanishing to every order, hence local vanishing and then vanishing on the connected neighborhood. For maps use local holomorphic coordinates of an ambient polydisk in which the target germ embeds. The coordinate functions are constant near $S$, and the identity theorem applies.

Now let $f:U\to M$ be holomorphic. It decreases Kobayashi distances. If $M$ is complete hyperbolic, Lemma 2 gives a single limit in $M$ along all sequences approaching $S$. If $M$ is hyperbolically embedded in a compact complex space $Z$, compactness gives cluster points there and the separation property forces a unique limit, again the same along the whole plane. In the first case metric convergence gives ordinary convergence by the topology theorem for Kobayashi hyperbolic spaces. One can also see this by taking a relatively compact neighborhood of the limit. A chain leaving it must cross its compact boundary, at a positive minimum distance from the limit by continuity and separation.

In either case choose a local embedding of the target germ at the limit into a bounded polydisk. By compactness of $S$ there is an open neighborhood $O$ of $S$ with $f(O\cap U)$ inside this chart. The coordinate functions are bounded and extend holomorphically across $D$ on $O$ by local removability. The extensions are constant by Lemma 4 on the component containing $S$. Thus $f$ is constant on a nonempty open subset and therefore on $U$.

This proves the theorem. The normal-coordinate comparison makes the obstruction independent of the choice of compactification and target.

## 6. A general restriction on contractions

For completeness the local obstruction has a geometric version independent of the plane calculation. Compare the tangent-space approach to symmetric differentials of [Bogomolov and De Oliveira](https://doi.org/10.1007/s00039-008-0666-7).

**Proposition.** Let $X\subset\mathbf P^N$ be smooth and connected of codimension $c$. If $Y\subset X$ is an integral closed subvariety of dimension greater than $c$, every holomorphic function on a connected neighborhood of $Y$ is constant. In particular every fiber of any nonconstant holomorphic map from $X$ to a complex space has dimension at most $c$.

Let $V=\mathbf C^{N+1}$. The affine tangent spaces to the cone give a rank-$(\dim X+1)$ subbundle $E\subset V\otimes\mathcal O_X$ with quotient by the tautological line equal to $T_X(-1)$. Given $v\in V$, the condition $v\in E_y$ cuts out a closed subset of $Y$ by a section of a rank-$c$ bundle. Each component through any solution has positive dimension. For $j>0$, any section of $(\operatorname{Sym}^j\Omega_X^1)|_Y$ gives by pullback a homogeneous polynomial on $E|_Y$ valued in $\mathcal O_Y(-j)$. Its value at the fixed vector $v$ on each of these positive-dimensional projective components must be zero by negativity. Varying $v$ proves vanishing of the original section.

A holomorphic function is constant on $Y$. Once its derivatives through order $j-1$ vanish there after subtracting the constant, its order-$j$ derivatives give a well-defined section of $(\operatorname{Sym}^j\Omega_X^1)|_Y$ by the chain rule, even for singular $Y$. Thus all derivatives vanish. This proves the local assertion, and applying it to local coordinates at the image of any contracted component proves the fiber bound. Compact analytic components in projective space are algebraic by Chow's theorem.
