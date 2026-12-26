# Double covers, integral witnesses and a constant elliptic Jacobian

Use $L=L_H$ from the [common construction](README.md). Let $\Pi$ be the set of permanently pending labels. The following local tests refer to the original rational completions at these primes.

## Simultaneous specialization theorem

For every squarefree polynomial $f\in\mathbb Q[X]$ of degree at least one the following are equivalent.

1. The smooth projective model of $Y^2=f(X)$ has an $L$-point.
2. It has a real point and a $\mathbb Q_p$-point for every $p\in\Pi$.
3. There are infinitely many rational $x$ with $f(x)>0$ whose square classes are linearly independent in $\mathbb Q^*/\mathbb Q^{*2}$ and whose square roots belong to $L$.

For $f\in\mathbb Z[X]$ positive on a real ray there is a simultaneous integral version. Replace (1) by an affine point over $\mathcal O_L$, (2) by affine $\mathbb Z_p$-points for all $p\in\Pi$, and require ordinary integer $x$ in (3).

**Proof.** All permanently pending primes split throughout the tower, so (1) implies (2), and (3) implies (1). A real or local projective point can be perturbed to an affine point with nonzero ordinate because the smooth local curve has no isolated points. For integral points the integral locus is open in the local topology, so the same perturbation works there.

Only finitely many local tests can fail. At odd primes of good degree and squarefree reduction with coefficients integral and leading coefficient a unit, the character sum bound gives at least $p-(\deg f-1)\sqrt p$ affine points, of which at most $\deg f$ have zero ordinate. Exclude also the computably bounded small primes where this does not suffice. At the remaining exceptional primes the two local conditions are decidable by $p$-adic decision, or by parallel search for smooth local witnesses and finite congruence obstructions using compactness in integral or projective charts.

Dovetail all such polynomials and both applicable versions repeatedly. Skip the field task if no positive real value exists. After the stage exceeds all exceptional primes for the task, try every pending label currently assigned. If any required local test fails, defer to a later visit. If (2) holds, every exceptional label that needs release will eventually be released. Later labels have automatic local witnesses. Thus the task succeeds infinitely often.

On success choose a fresh prime $r$ of good reduction splitting the splitting field of $f$. At a simple root modulo $r$, choose a lift modulo $r^2$ forcing valuation exactly one. At each pending label impose an open condition on $x$ making $f(x)$ a nonzero local square as above. In the field version use rational weak approximation including a real interval of positivity. In the integral version take an ordinary integer by the Chinese remainder theorem far enough along the positive ray. Adjoin $\sqrt{f(x)}$, clearing square denominators. This respects the fresh prime rule and every pending label. Each new class is independent of all earlier ones by its fresh prime. This completes both the construction and the proof.

For positive genus the Jacobian then has infinite rank over $L$ whenever the projective criterion holds. For the resulting points $P_i$ take the classes $[P_i-\iota P_i]$ with $\iota$ the covering involution. The map from the curve to its Jacobian so defined is nonconstant since it is twice an Abel map up to translation. Only finitely many torsion points of the Jacobian have degree at most two by Northcott for a symmetric ample height and comparison with canonical height. Hence only finitely many chosen classes are torsion. In any finite relation an automorphism reversing just one radical changes only that class to its negative. Subtraction proves independence modulo torsion.

Both local tests reduce to $C(A)$ by listing marks of exceptional labels where the requisite test fails and using a false constant for real failure. The field criterion works also for affine points by (3). These statements concern double covers presented over $\mathbb Q$.

## All squarefree positive norm coefficients

Let $a>0$ be a squarefree integer and $t$ any nonzero integer. For
$$
U^2-aV^2=t
$$
field solubility over $L$ implies infinitely many solutions with $V\in\mathbb Z$ and $U$ a quadratic algebraic integer in $L$. Indeed, at each $p\in\Pi$ a field point gives an integral local point. If $p\nmid a$, use the factors $1,t$ for a split norm, or the fact that the valuation of a nonsplit unramified norm is twice the smaller coordinate valuation. If $p\mid a$, the two summands have distinct valuation parity and both must be integral. Apply the integral theorem to $f(X)=t+aX^2$.

Consequently all intermediate rings give the same answers. On every fixed algebraic curve of parameters restricted to these inputs the test is decidable by the [curve argument](README.md). The full test has degree $C(A)$. For the lower bound take the rational parameter family $(a,t)$ in the geometric dichotomy with the added real requirement $a>0$. Its residue at $t=0$ is nonsquare. The scheduling proof works with this sign by using the early representative $(1,1)$ and matching signs at infinity. Normalize the positive rational coefficient to its squarefree integer class and clear the target denominator by a square. These changes preserve field solubility. The upper bound follows from the integral criterion.

## A single rational subgroup of order two

Let $E$ be the smooth projective model of $y^2=1+x^4$ with origin $(0,1)$. For $t\in\mathbb Q_{>0}$ let $C_t$ be the smooth projective model of
$$
Y^2=t+t^3 X^4.
$$
Over $\sqrt t$ the change $x=\sqrt t X,\ y=Y/\sqrt t$ identifies $C_t$ with $E$. The conjugate identification differs by $(x,y)\mapsto(-x,-y)$. This involution has no geometric fixed points, including at infinity where it interchanges the two values of $y/x^2$. It is translation by a rational point $T$ of order two. Indeed a nonidentity origin-preserving part would make one minus that part a surjective isogeny, giving a fixed point. Translation acts trivially on the Jacobian, so every $C_t$ is a torsor under the same $E$ with cocycle the quadratic character of $t$ times $T$.

**Exact image.** The subgroup of $H^1(L,E)[2]$ obtained from these positive rational square classes is isomorphic to
$$
\bigoplus_{p\in\Pi}\mathbb F_2,\qquad [C_t]\longmapsto (v_p(t)\bmod 2)_{p\in\Pi}.
$$
To see this, at a label scale away the even part of $v_p(t)$ by the displayed change of coordinates for square factors. For valuation one, integral $X$ gives right side of valuation one. For negative valuation the valuation is $3+4v_p(X)$, again odd. Infinity requires $t^3$ square, also impossible. For valuation zero the smooth reduction of genus one has more than two points by the Hasse bound since labels are $1\bmod24$. There is a smooth affine lift. Real points exist, so the specialization theorem proves the kernel assertion. The cocycles add by multiplication of parameters and each prime alone realizes its coordinate. Every nonzero class has period and index two since it splits over a quadratic extension and period divides index.

On positive squarefree integers the same criterion holds for **every** ring $\mathcal O_L\subseteq R\subseteq L$ on the affine equation. Indeed at labels not dividing $t$ the lifts above are integral, so the integral criterion applies. A yes answer has infinitely many independent quadratic witnesses. A no answer has no projective field point.

For the exact lower bound include a scheduling task allocating fresh labels for any finite list of marks, one per occurrence, and output their product. This does not require deciding a mark. The product is squarefree, and triviality is equivalent to all entries being true. Equality of two torsor classes uses the same test on the square class of their product, with the reverse reduction given by comparison to $C_1$. These tests have degree $C(A)$. Thus even with a fixed Jacobian and fixed two-element translation subgroup, one parameter suffices where every fixed one-parameter family of conics is decidable.

The same affine and projective decision degree occurs in each genus $g\ge1$ for $Y^2=t+t^3X^{2g+2}$ on positive squarefree $t$ restricted to $t\equiv1$ modulo all labels up to a fixed bound exceeding $2g+2$ and large enough for the character sum estimate. At small labels take $X=0$. At large labels the preceding valuation argument and good reduction apply with exponent $2g+2$. For the lower bound require the newly allocated primes to be one modulo every prime up to the bound, by additional cyclotomic splitting. Schedule these tasks for every bound. This argument asserts no constant Jacobian in higher genus.

## Everywhere locally soluble integral surfaces

Following the totally real sum-of-squares method of [Zhu, 2612.08156](https://hexagonmath.org/abs/2612.08156v1), set
$$
F=Y^2-t-t^3X^4,\qquad F^2+Z(Z+1)=0
$$
for positive squarefree $t$. The surface has the same degree $C(A)$ for integral solubility over $\mathcal O_L$. In every real conjugate $|F|\le1/2$. A nonzero algebraic integer cannot satisfy this by its absolute norm. Thus $F=0$ and conversely one may take $Z=0$.

The surface is smooth since a singularity would require $Z=-1/2$, $F=\pm1/2$ and $X=Y=0$, impossible. The discriminant $(1-2F)(1+2F)$ has two coprime nonconstant squarefree factors by the same derivative test, proving geometric integrality. It has real points and smooth integral local points everywhere. At primes dividing $t$ use the origin modulo the prime, and at 2 take $Y=t,X=Z=0$ modulo 2. At odd primes not dividing $t$ take $Z=0$ and solve $F=0$ modulo the prime. For $p\ge7$ the Hasse bound exceeds two. At 3 or 5 take $X=0$ for square $t$ and $X=1$ otherwise since $t(1+t^2)$ is then a square or zero. The derivative in $Z$ is one at every indicated residue point. This assertion concerns integral solubility only.
