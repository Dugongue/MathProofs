# Exact sign sets for a rational phase

We need simultaneous signs of a finite family of polynomials in $(t,\sin R(t),\cos R(t))$. The output is a finite set of realizable sign vectors. It need not list all roots or their order.

Use $t=(2u-1)/(u(1-u))$ to put the problem on $0<u<1$, with transformed phase $a(u)/b(u)$ in lowest terms. Clear positive powers of $u(1-u)$ in input polynomials. The compactification, polynomial operations and sign-tower lift follow the [rational exponential adapter](../EngineExponential/Proof.md).

## Oscillatory tails

Suppose $u_0$ is a zero of $b$, including an end of the compactification. On a sufficiently small punctured side of $u_0$, the following two sets of sign vectors are equal.

* Allow $u$ on this side and independently allow every point of the unit circle.
* Allow $u$ on this side and require the circle point to be $(\sin(a/b),\cos(a/b))$.

The substitution is collective over a side. It says nothing about varying the phase at a single fixed coordinate.

Use the rational parametrization
$$S=2w/(1+w^2),\qquad C=(1-w^2)/(1+w^2).$$
Clear the denominator to the maximum total degree in $S,C$ separately for each polynomial. The resulting family is polynomial in $u,w$. The missing point $(0,-1)$ is evaluated separately by taking the coefficient at twice the chosen degree in $w$, including zero if necessary.

The [real sign algorithm](../RealObservationCharts/RealCharts.md) gives the sign vectors at a sample coordinate over all real $w$. Every time its univariate procedure asks for a coefficient or remainder sign depending on $u$, record the requested polynomial and check by Sturm counts that it has no zero in the interval other than possible zeros of $b$. For this check repeatedly divide out gcds with $b$. Include the missing-point coefficients in these checks. The code uses the nonpole outer endpoint of each side as its sample. When these checks pass, the same sequence of sign decisions applies everywhere on the side. Thus the set of signs attainable on the full circle is constant there.

This test eventually passes as the neighborhood shrinks. The real sign procedure at fixed degrees branches finitely over lower-coordinate sign requests, so the union of all potentially requested nonzero polynomials is finite. Each has only finitely many zeros away from the pole. The same holds for the missing-point coefficients.

**Why every sign vector occurs for the actual phase.** For the proof only, shrink the side further. Each sign vector obtained on the full circle can then be followed by a continuous branch of circle points. To see this for finite $w$, factor the polynomials over $\mathbb Q(u)$ into their distinct irreducible factors in $w$. Exclude the finite set of zeros of nonzero scalar factors, denominators, leading coefficients, discriminants and pairwise resultants. This can be done by shrinking because every one of those univariate obstructions has only finitely many zeros. Polynomial identities contribute a constant zero sign. The ordered real roots now move continuously without collision by simplicity, and cannot disappear locally at infinity since the degrees stay fixed. Between roots use their midpoints, and outside use the nearest root shifted by one. With no real roots take zero. The signs at each of these sections are constant on the smaller side. Thus each attained sign vector has a continuous real witness $w(u)$ there, or is represented by the missing point everywhere.

The corresponding angle can be chosen bounded and continuous as $2\arctan w(u)$ or the constant $\pi$. Subtract it from $a(u)/b(u)$. The difference is continuous and tends to signed infinity, so takes infinitely many integer multiples of $2\pi$ by the intermediate value theorem. Each such hit gives the prescribed vector on the actual phase curve. The constant full-circle sign set over the originally certified side is therefore realized even arbitrarily close to the pole. The reverse inclusion is immediate.

## The rest of the line

Away from poles use two charts. The first uses $w=\tan(R/2)$ and the second $w=\cot(R/2)$, reversing the cleared polynomial coefficients through the original even degree. In each chart the denominator is certified nonzero throughout the working interval. The cleared polynomial signs therefore agree with the requested ones. With $\sigma=1$ for the first and $-1$ for the second, the derivative along the graph multiplied by $2b^2$ is
$$D=2b^2\partial_u+\sigma(a'b-ab')(1+w^2)\partial_w.$$

At an algebraic $u$ with nonzero finite phase, the chart value is transcendental. Otherwise $e^{iR}$ would be algebraic by the circle formulas, contrary to [Lindemann's theorem](https://encyclopediaofmath.org/wiki/Lindemann_theorem). Thus two coprime polynomials in $u,w$ cannot both vanish at an ordinary graph point. As in the exponential proof, clearing denominators in a Bezout identity forces $u$ algebraic at a common zero. Both polynomials cannot specialize to zero identically in $w$ there because they would share the minimal polynomial of $u$.

For a nonzero polynomial $P$, dividing by $\gcd(P,DP)$ keeps one copy of each noninvariant irreducible factor by the product rule. We show that the discarded invariant factors have no ordinary real zeros. A factor in $u$ alone must divide $b$ to be invariant. For the rest work over $\mathbb C(u)$, splitting further if necessary. Each irreducible component of an invariant polynomial that occurs without other noninvariant components is invariant by the product rule in characteristic zero. In particular this applies to each component of an invariant irreducible over the rationals.

Make the change $z=(1+iw)/(1-iw)$. The induced derivation is $2b^2\partial_u+2i\sigma(a'b-ab')z\partial_z$. Except for $w=\pm i$, which are not real, an invariant component transforms to an invariant polynomial in $z$ after clearing the denominator. Indeed the change is invertible off the omitted points, and the transformed factor is coprime to $z+1$ because evaluating the cleared numerator at $-1$ gives a nonzero multiple of the leading coefficient in $w$. Thus divisibility after localizing at $z+1$ is ordinary polynomial divisibility over $\mathbb C(u)$.

The derivation does not increase $z$-degree, so an invariant polynomial divides its derivative with quotient in $\mathbb C(u)$. The ratio of any two nonzero coefficients of distinct powers of $z$ would have logarithmic derivative a nonzero integer multiple of $i R'$. A rational logarithmic derivative has at most simple finite poles and tends to zero at infinity. The derivative of a nonconstant rational function either has a higher-order pole or is a nonzero polynomial. This rules out two distinct powers. The only remaining nonconstant component is $z$, already accounted for by $w=i$.

Consequently the reduced factors split by pairwise gcds have only simple, disjoint graph zeros off the exceptional set. Interval arithmetic tests whether a factor or its graph derivative has constant strict sign. When only one factor can vanish and its derivative has strict sign, endpoint signs locate the possible unique zero. At that zero set precisely the original indices containing this factor to zero, together with any identically zero inputs. Other signs persist.

At $a=0$ use the tangent chart and $w=0$ to evaluate vanishing by polynomial gcds. At a finite-valued compactification end with nonzero phase, use transcendence to test vanishing by all coefficients. As in [the exponential argument](../EngineExponential/Proof.md), find the first nonvanishing iterated graph derivative at each exceptional point and certify its sign on a neighborhood. This excludes any additional zero there by Rolle's theorem. Nonzero chart polynomials cannot vanish identically along an interval, by evaluating at rational coordinates with nonzero finite phase.

## Rational certification and completion

Bound the phase on a rational interval by polynomial interval evaluation and division when the denominator excludes zero. Evaluate sine and cosine at half the midpoint of this phase enclosure, first halving until the argument has absolute value at most one. Taylor polynomials have remainder bounded by the next power divided by its factorial, using the uniform derivative bound one. Double the angle back by the exact identities, rounding outward on a dyadic grid at every step. The implementation uses $n+4k+10$ fractional bits and Taylor terms through degree $n+2k+7$ for $k$ angle doublings and increasing precision $n$. Add one quarter of the original phase enclosure width to each error using the Lipschitz bound one. Divide in a chart whose denominator excludes zero.

At any nonpole limit point, the phase is bounded locally, hence so is the number of required halvings. The enclosures converge as the parameter interval shrinks and precision increases. At least one chart denominator is nonzero there. Splits are chosen in the middle third away from exceptional coordinates and from identically zero specializations of nonzero input polynomials. These exclusions are finite. A rational split with nonzero finite phase cannot be an unaccounted graph zero by transcendence.

An infinite subdivision would produce a nested sequence shrinking to a point. At a pole, the full-circle test eventually applies. At any other exception the derivative test eventually succeeds. At an ordinary point every factor is nonzero except possibly one with nonzero derivative. The corresponding interval checks therefore succeed after finite refinement. This contradiction proves termination. The [ordinary sign lift and observation recursion](../EngineExponential/Proof.md) now apply unchanged, starting with the three constrained coordinates instead of two.
