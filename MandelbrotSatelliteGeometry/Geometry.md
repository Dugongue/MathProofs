# Uniform component shapes from local multiplier estimates

We use the results of Manvir Jaswal's preprint [Nearly neutral cycles of unicritical polynomials](https://hexagonmath.org/pdf/2612.06494v1), abbreviated N. The arguments below depend on those inputs alone beyond classical results. They do not use shrinking of nests.

For a quadratic hyperbolic component $H$ write $\psi_H$ for its inverse multiplier, $s_H=|\psi'_H(0)|$ for its conformal radius at the center, and

$$
F_H(z)=\frac{\psi_H(z)-\psi_H(0)}{\psi'_H(0)}.
$$

Include the main cardioid in the primitive class. Two components are adjacent when one is attached at its root to the other. All comparison constants are absolute.

**Theorem.** The satellite charts are univalent on a common disk of radius greater than one. Their normalized maps on the closed unit disk are uniformly bi-Lipschitz. For primitive components

$$
c|z-w|^3\le |F_H(z)-F_H(w)|\le C|z-w|
$$

on that disk, with optimal lower-bound exponent. The closed components are uniform quasiconformal images of the closed disk in the satellite case and of the filled main cardioid in the primitive case. Moreover distinct nonadjacent components satisfy

$$
\operatorname{dist}(H,K)\ge c\min(s_H,s_K).
$$

This gives a shape result for the components. Uniform comparison with the diameter of the entire satellite copy is a separate question.

## 1. Compactness across the circle

By [Milnor, Lemma 5.2 and Theorem 6.5](https://arxiv.org/pdf/math/9905169), the multiplier is a proper map on the period curve modulo cyclic permutation. By N, Corollary 1.5, it is unbranched over a common disk of radius greater than one. The disk is simply connected, so the sheets give holomorphic sections. Projecting to the parameter gives the extensions of $\psi_H$. The parameter is a local coordinate away from multiplier 1. At 1 the derivative of the projection on the sheet vanishes precisely in the primitive case. Its zero is then simple, since local degree at least three would violate injectivity on the interior side of a smooth boundary by the local power normal form.

Here is the normality argument, adapting N, §10.8 to include primitive roots. For period $p>1$ take a fixed $0<r<1/2$ so the extensions exist on $D(1,r)$ and $1+r<\exp(\epsilon_2/3)$ with $\epsilon_2$ from N, Proposition 10.8. This disk maps off $\psi_H(\{|u|\le 1/2\})$. Indeed 1 maps to the root. Any other overlap would give a different exact period $p$ cycle of multiplier modulus below $1+r$ at $\psi_H(u)$. The other cycles continue over the simply connected $H$ since all periodic points there are simple roots of the return equation. The log moduli of their multipliers are positive harmonic in $u$, at least $\epsilon_2$ at zero by that proposition and hence at least $\epsilon_2/3$ on the half disk by Harnack. This excludes overlap.

Koebe's quarter theorem now gives $|1/F_H|\le 8$ on $D(1,r)$. On the interior overlap any subsequential limit of the reciprocals agrees, after extraction, with the reciprocal of a normalized univalent limit. By Hurwitz it never vanishes, proving normality with finite limits across 1. The main cardioid has $\psi(z)=z/2-z^2/4$. Away from 1 use N, Theorem 1.3(1), on finitely many univalence disks. Koebe distortion from a fixed interior point of each disk, where the normalized univalent bounds apply, controls the maps on smaller disks covering the remaining arc.

Thus on a common slightly enlarged disk the two normalized families have compact closure for local uniform convergence. Every limit $F$ is univalent on the open unit disk with $F'(0)=1$. Applying Hurwitz to $F'_H$ or $F'_H(z)/(z-1)$ and decreasing the enlargement once more gives

$$
|F'_H(z)|\asymp 1\quad\text{for satellites},\qquad
|F'_H(z)|\asymp |z-1|\quad\text{for primitive components}.
$$

Higher derivatives of each fixed order are uniformly bounded there.

## 2. Rational attachments prevent self-contact

At $\xi=e^{2\pi i a/q}$ of order $q\ge 2$, the attached satellite $J$ satisfies

$$
\psi_J(1)=\psi_H(\xi),\qquad \psi'_J(1)=-\xi\psi'_H(\xi)/q^2.
$$

See [Levin, equation (20)](https://arxiv.org/pdf/0710.4406) or N, Proposition 10.9. In normalized parent coordinates the child point of multiplier $1-t$ for small positive $t$ is

$$
F_H(\xi)+q^{-2}\xi F'_H(\xi)\big(t+O(t^2)\big). \tag{1}
$$

The possibly complex error is uniform by Section 1 for the child. Also $s_J\asymp|\psi'_H(\xi)|/q^2$.

Along a converging sequence every compact subset of $F(\mathbb D)$ lies eventually in the corresponding $F_H(\mathbb D)$ by Rouché on a smaller disk. Limits of points of disjoint child components in those coordinates must therefore avoid $F(\mathbb D)$.

Suppose $F(a)=F(b)=w$ at distinct points of the closed disk. Both are on the circle by openness and interior injectivity. A critical preimage cannot participate. Its local form is a square on a domain with smooth boundary, so its image contains small sectors in every direction other than the slit direction. This would overlap the open side at the other, regular preimage. Two regular preimages must have opposite inward normals since otherwise their open sides overlap.

Choose $a\ne 1$. Then $\nu=aF'(a)/|F'(a)|$ points into the branch at $b$. At rational angle set $\xi=a$ in (1). For fixed sufficiently small $t$ the limit child point is inside this branch, a contradiction. At irrational angle take continued fraction approximants with $|\xi-a|\le 2\pi/q^2$. By tangency the normal projection of $F(\xi)-w$ is $O(q^{-4})$. For each fixed approximant first pass to a subsequential limit in (1). The displacement from $w$ is $O(q^{-2})$ and its projection on $\nu$ is at least $ct/q^2$ for fixed small $t$ and large $q$. The boundary at $b$ differs quadratically from its tangent, so again the point is inside. This proves injectivity of every limit on the closed disk.

For satellites a failure of uniform univalence on a larger disk would yield collisions in disks of radii decreasing to one. The two preimages must have the same limit, impossible by local univalence of the limit and convergence of derivatives. Compactness of divided differences gives the Lipschitz bounds.

## 3. Opening the primitive cusp

In the primitive case write

$$
f(u)=F_H(e^u)=f(0)+A(u^2+B u^3+O(u^4)),\qquad |A|\asymp1.
$$

We show $\operatorname{Re} B\ge c>0$. Put $\theta=2\pi/q$. Formula (1) gives a child point $f(i\theta)+f'(i\theta)(t+O(t^2))/q^2$ with preimage near $i\theta$ of the form

$$
u=i\theta+(t+O(t^2))/q^2+O(t^2/q^3).
$$

Indeed $|f'(i\theta)|\asymp q^{-1}$ and the Taylor remainder on a disk of radius $2t/q^2$ is $O(t^2/q^4)$, so Rouché and division give this estimate. In the square coordinate $h(u)=u+B u^2/2+O(u^3)$ the opposite preimage is $v=h^{-1}(-h(u))=-u-Bu^2+O(u^3)$. Since the child is disjoint from $H$, $\operatorname{Re} v\ge 0$. Multiply by $q^2$ and let $q$ tend to infinity to get $4\pi^2\operatorname{Re} B\ge t-Ct^2$. Fix $t$ small enough.

Thus $\operatorname{Re}h(u)\le -c|u|^2$ for $\operatorname{Re}u\le 0$ near zero. The linear term absorbs the quadratic terms involving $\operatorname{Re}u$, and the pure imaginary-axis quadratic term is strictly negative. In $h(u)^2-h(v)^2$ the difference factor has modulus at least $c|u-v|$ and the sum factor at least $c(|u|^2+|v|^2)$. This proves the cubic bound locally. Compactness and Section 2 give it elsewhere. Opposite arguments $e^{it},e^{-it}$ show sharpness.

For context, positivity also follows from [Buff and Epstein, Theorem C](https://www.math.univ-toulouse.fr/~buff/Preprints/ParaYoccoz/ParaYoccoz.pdf) via the iterative residue. Indeed the two nearby fixed point indices of the period return sum to $1/(1-e^u)+1/(1-e^v)$, tending to $1-B$. By the residue integral on a fixed surrounding circle this is the parabolic fixed point index, so $B$ is the iterative residue.

## 4. Uniform quasiconformal maps

Every normalized limiting boundary curve is a smooth embedded circle or has just one ordinary cusp. In the latter case the real angle parametrization near zero is exactly

$$
\gamma(t)=P(t^2)+t^3Q(t^2),
$$

by separating even and odd terms of the analytic series. The real vectors $P'(0)$ and $Q(0)$ are independent by Section 3. Hence $(x,y)\mapsto P(x)+yQ(x)$ is a local diffeomorphism taking $(t^2,t^3)$ to the marked curve. The same holds for the model cardioid, with matching orientation by positivity of $\operatorname{Re} B$.

For two such curves of the same class there is an orientation-preserving diffeomorphism of neighborhoods matching their parametrizations. Use the preceding local coordinates at the cusp. On the remaining smooth compact arc use thin normal strips with the same angle parameter and signed normal distance. Interpolate the two maps by smooth cutoffs in the arc parameter inside regular overlaps. On the curve the tangential derivatives agree and the transverse derivatives point to the same side, hence the interpolated Jacobian is positive. Shrinking the neighborhood gives injectivity by compactness and injectivity on the curve. For smooth circles the strips alone suffice.

Take smooth Jordan curves just inside and outside the source curve with their entire intervening annulus in this neighborhood, for instance level circles mapped by the interior and exterior Riemann maps using Jordan boundary continuity. Extend across the remaining disks on the sphere by smooth Schoenflies and extension of the induced circle diffeomorphisms, fixing infinity on the exterior side. In disk coordinates one can interpolate an increasing angle lift radially with the identity near the center. The piecewise smooth homeomorphism is quasiconformal since the maps on the closed pieces have bounded distortion and agree on the smooth seams.

For charts converging to a limit the cusp coordinate maps converge in $C^1$ on a fixed smaller neighborhood by the common analytic extension, and the regular strips do likewise. Matching maps from the limit curve thus converge to the identity in $C^1$ there. Multiply their displacements by a fixed smooth cutoff supported in that neighborhood and equal to one near the curve. The resulting global perturbations have displacement Lipschitz constant less than $1/2$ eventually. Composition with a fixed model map to the limit bounds dilatations along this subsequence. Compactness rules out an unbounded sequence of required dilatations.

## 5. Separation

At each boundary point of a satellite there is an interior tangent disk of radius $c s_H$. For a primitive component at $a\ne 1$ the radius is at least $c s_H|a-1|^2$. Indeed rescale the source by $d=1$ or $d=|a-1|$, respectively, and the target by $s_H d^2$. The derivative at the marked point is bounded above and below, second derivatives are bounded on a fixed small disk and the rescaled source circle has bounded curvature. The quantitative inverse function theorem gives a boundary graph with bounded second derivative and a fixed interior side, hence the disk.

Suppose nonadjacent pairs $H,K$ have gap $o(s_H)$ with $s_H\le s_K$. Take closest boundary points, normalize by the smaller chart and pass to limits of charts, rotations, scale ratios and marked multipliers. Put $\sigma=s_H/s_K$ and let $b$ denote the varying marked multiplier on $K$.

If $\sigma\to0$ and $K$ is primitive with $|b-1|^2=O(\sigma)$, set $z=1+\sqrt{\sigma}\,u$ in its chart. On compact subsets of the left half-plane the normalized maps converge after extraction to a translate of a nonzero multiple of $u^2$. The translation is bounded since the marked point stays bounded. The limiting image misses only a ray, hence meets the open limiting smaller component, impossible by persistence. In the other cases with $\sigma\to0$ the larger tangent disk gives a fixed interior ball tangent at the limiting contact, taking a smaller tangent subdisk if necessary. If $\sigma$ stays bounded below, a limiting cusp of either component would overlap the other open side by the sector argument of Section 2. Otherwise there is again a fixed tangent ball. Passing to subsequences covers all cases.

A cusp on the smaller side cannot face this ball. At a regular contact the smaller outward normal points into the ball. If its limiting multiplier differs from 1, (1) and the approximation argument of Section 2 put a point of an attached child inside that ball. The child is distinct from $K$ by nonadjacency. If the multiplier tends to 1 the smaller component is satellite. Use its parent at the actual root instead. At parent multiplier $\xi$ of order $q$ the parent disk radius is at least a constant times $s_H$ by the attachment identity and the tangent disk bounds, since $q^2|1-\xi|$ is bounded below. This disk points outward from the smaller component at its root and must overlap the larger ball in the limit, hence also before the limit. The parent is distinct from $K$. Both contradictions prove separation.
