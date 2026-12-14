# Testing affine hyperbolicity on simply connected smooth hypersurfaces

*Research note. Independent verification is pending.*

## 1. Four properties of an arbitrary smooth affine variety

**Theorem.** Let $X$ be a nonempty smooth complex affine variety. In arbitrarily large dimensions $n$ and every sufficiently large degree $d$ for each such dimension, $X$ embeds as a closed algebraic subvariety of a smooth affine hypersurface $V\subset\mathbf A^{n+1}$ with the following properties.

* The projective closure of $V$ and its hyperplane section at infinity are smooth. The space $V$ has the homotopy type of a wedge of $(d-1)^{n+1}$ copies of the $n$-sphere.
* The spaces $X$ and $V$ agree on Brody hyperbolicity, Kobayashi hyperbolicity, tautness and Borel hyperbolicity.
* Every holomorphic map from $V$ to a complete Kobayashi hyperbolic space is constant. The same holds for maps into any space hyperbolically embedded in a compact complex space. If $V$ is Kobayashi hyperbolic then it is incomplete.

Here Brody hyperbolicity excludes nonconstant entire curves. Borel hyperbolicity means algebraicity of holomorphic maps from reduced finite-type complex schemes. Tautness is the normal-family property for unit disks, allowing compact divergence. All properties may be considered componentwise for disconnected sources.

Consequently, in the smooth affine case Lang's question whether Brody hyperbolicity implies Kobayashi hyperbolicity reduces to these hypersurfaces, even with arbitrarily high prescribed connectivity and the last set of restrictions on targets. The theorem is a reduction. It does not decide that implication. See [Javanpeykar and Levin, §1](https://arxiv.org/abs/2002.11709) for the affine comparison and [Javanpeykar and Kucharczyk](https://doi.org/10.1002/mana.201900098) for Borel hyperbolicity.

The main step is control of disks approaching $X$. We use a holomorphic retraction defined on a neighborhood of $X$ that may shrink polynomially at infinity. A disk that exits this neighborhood very early carries enough normal variation for a curvature estimate to bound the height of the entire inner disk. Logarithmic convexity then prevents the early exit.

## 2. Choosing the closure and the divisor

Embed $X$ in affine space and take its projective closure $T\subset\mathbf P^q$. Embed this projective space linearly in $\mathbf P^N$ with $N=n+1$ sufficiently large. Choose a hyperplane $L$ inducing the old hyperplane at infinity on $\mathbf P^q$, and a plane $B\simeq\mathbf P^2$ in $L$ disjoint from $\mathbf P^q$. Put $S=T\sqcup B$. Apply *Prescribing the zero class of the Kobayashi pseudodistance on a smooth hypersurface* to this scheme. We take $N$ sufficiently large that the linear span of $S$, of dimension at most $q+3$, has codimension greater than $\dim S$. Choose $N$ also so that $N-1-q>\dim T$ and $N-1-2>2$.

We may insist that the resulting hypersurface $H$ cut out a smooth divisor on $L$. Indeed the linear system of that construction is base-point free off $S$ and hence on $L\setminus S$. At a point of $T\cap L$ the normal derivatives inside $L$ to $\mathbf P^q\cap L$ are independently variable because the linear equations of $\mathbf P^q$ belong locally to the ideal of $S$. At a point of $B$ use instead the linear equations of $B$ in $L$. In each case the number of independent conditions for singularity exceeds the dimension of the corresponding locus. The moving coefficients of the system give all these first derivatives using a nonvanishing powered monomial and the twisted ideal generators. The extra open condition therefore meets the original ones.

Set $V=H\setminus L$. It contains $X=S\setminus L$ as a closed subvariety. Its topology follows by deforming the smooth transverse pair to the Fermat pair in the connected open set of equations with smooth closure and smooth section at infinity. The pairs are differentiably locally trivial by proper smooth trivialization respecting a submanifold, obtained by lifting the parameter vector field tangentially to the divisor. The affine Fermat fiber is the global Milnor fiber of the sum of $(n+1)$ degree-$d$ powers. The [bouquet theorem and the homogeneous Milnor fibration](https://people.math.wisc.edu/~lmaxim/hypersurface.pdf) give the asserted homotopy type. The Jacobian algebra has dimension $(d-1)^{n+1}$.

The argument of Sections 3 and 5 of *An affine hyperbolic hypersurface whose completion adds one point and admits no holomorphic realization* applies along $B$. Only the smooth hyperplane section and the plane it contains are needed for the short chains and local constancy. Thus all sequences approaching $B$ give a single common limit under a map to either type of target, after passing to the compact ambient space for a hyperbolic embedding. The local extension there is constant by the vanishing of positive conormal symmetric powers on the plane. If $V$ is hyperbolic, a transverse punctured disk approaching $B$ gives Cauchy sequences without a limit in $V$, since the intrinsic distance induces the ordinary topology.

Entire curves with nonconstant image in $V$ lie in $X$ by disk confinement. For Borel hyperbolicity it suffices by the curve criterion of Javanpeykar and Kucharczyk to test maps from smooth connected affine curves. Every such map into $V$ with image meeting $V\setminus X$ is algebraic by punctured-disk extension into $H$ and completion of the source curve. For maps to $X$ algebraicity in $V$ is equivalent to algebraicity in $X$ by closed immersion. This proves both comparisons.

## 3. A retraction at polynomial cost

Use affine coordinates on the complement of $L$, identified with $\mathbf C^N$. Let $G=(G_1,\ldots,G_s)$ be the dehomogenized twisted generators of the ideal sheaf of $S$ used in the disk estimate. Their common zero locus in this affine space is exactly $X$. Define

$$
h(x)=1+\log\|(1,x)\|
$$

using homogeneous coordinates in a unitary frame adapted to $L$.

**Lemma 1.** There is a semialgebraic open neighborhood $W$ of $X$ in $\mathbf C^N$ with a holomorphic retraction $\tau:W\to X$ such that $\|x-\tau(x)\|<1$ and

$$
x\notin W\quad\Longrightarrow\quad
\|G(x)\|\ge \exp(-C h(x)).
\tag{1}
$$

Indeed the algebraic tangent sequence splits on the smooth affine $X$ because its normal bundle corresponds to a projective module. Choose a complementary algebraic subbundle $E$ to $T_X$ in the trivial bundle. The map $(x,v)\mapsto x+v$ from $E$ is locally biholomorphic along the zero section. For each $R\ge1$ there is a positive radius below which this map is injective and has invertible differential for $\|x\|\le R$. Otherwise compactness would produce a failure of local invertibility or two colliding points approaching the same point of the zero section.

One may take a continuous decreasing positive radius function $\rho(R)\le1$ of the form $c R^{-m}$. In fact the supremum of admissible radii capped at one is positive, nonincreasing and semialgebraic by quantifier elimination over the real numbers. A positive semialgebraic function on a half-line has a polynomial lower bound at infinity. For the latter fact one can decompose its graph into finitely many sign conditions. A graph has empty interior, so at least one nonzero polynomial vanishes on each piece. Multiplying gives a polynomial relation. After dividing out the highest common power of the value variable, the constant coefficient is a nonzero polynomial in $R$. The elementary polynomial root bound applied to the reciprocal proves the claim.

Restrict to $\|v\|<\rho(\|x\|+2)$. In a collision the two base points would be within two of one another, so the radius bound for their maximum norm, increased to at least one, rules out the collision. The open image $W$ is semialgebraic and the inverse followed by projection gives the required retraction. The minimum of $\|G\|$ off $W$ on the closed ball of radius $R$, capped at one and taken as one for an empty set, is again positive, nonincreasing and semialgebraic. Its polynomial lower bound gives (1).

## 4. The estimate for disks leaving the retraction neighborhood

Use the jet density $P$ from Sections 4–7 of *Prescribing the zero class of the Kobayashi pseudodistance on a smooth hypersurface*. For a nonconstant unit disk $f$ in $V$ not contained in $X$, let $u=h\circ f$ and use $\mathcal D=\partial_z\partial_{\bar z}$. We need

$$
P(z)\le C(1-|z|^2)^{-D},
\qquad
\mathcal D(\log P^2-c u)\ge0,
\tag{2}
$$

where $c,D>0$. These follow from the disk estimate there and its distributional curvature inequality. At immersed points off $X$ we also have for some positive $b,C$,

$$
P\ge e^{-C u}\|G(f)\|^b\|f'\|^D.
\tag{3}
$$

Here $f'$ uses the ordinary affine norm. For clarity, at a normalized homogeneous point start with the indices of coordinates of modulus at least the fixed small threshold $h_0$ in the jet construction. Their product times the normalized generator norm $\sigma$ is at least a constant times $\sigma$. Append a largest omitted coordinate whenever condition (3) of the jet construction for the resultant lower bound fails. Each such step changes the lower bound to at worst a constant times a fixed power of the old one, and there are at most $N+1$ steps. The resulting score is bounded below by a constant times a fixed positive power of $\sigma$. By the wedge lower bounds there, $P$ is at least this quantity times the $D$-th power of the Fubini–Study speed. Finally $\sigma$ is a constant multiple of $e^{-a(u-1)}\|G(f)\|$ for the common generator degree $a$, and the Fubini–Study speed dominates a constant times $e^{-2u}\|f'\|$. This proves (3).

Choose an integer $m>1+b/D$ and a large integer $k$. Form a vector $J$ of the polynomials $G_i^m$ times every monomial of degree $k$ in $(1,x)$. By (1) we can choose $k$ so that $\|J\|$ is bounded below by a positive constant outside $W$. In fact the largest degree-$k$ monomial has size at least $(\|(1,x)\|/\sqrt{N+1})^k$ and $k$ can exceed $mC$. By polynomial growth of the other factors, differentiation and (3) imply

$$
\|(J\circ f)'\|\le e^{C_1 u}\,P^{1/D}.
\tag{4}
$$

The extra power of $G_i$ absorbs differentiation of $G_i^m$. The estimate extends to all points by continuity.

Write $M_f(t)$ for the circular mean of $u$ at radius $t$. For fixed $0<R'<R<1$ and $|z|\le R'$, Poisson applied to (2) on the radius-$R$ disk gives

$$
\log P(z)\le C_2+C_3 u(z)-c_2 M_f(R)
$$

for $c_2>0$, since the Poisson kernel there has a uniform positive lower bound. Thus (4) gives $\log\|(J\circ f)'\|\le C_4+C_5u-c_3M_f(R)$. This last left side is itself subharmonic. Applying the Poisson inequality again, this time on a disk of radius $t\le R'$, gives

$$
\sup_{|z|\le s}\log\|(J\circ f)'(z)\|
\le C_4+C_5\frac{t+s}{t-s}M_f(t)-c_3 M_f(R)
\quad(0<s<t\le R').
\tag{5}
$$

All constants here are independent of the disk. If $J\circ f$ is constant we interpret the left side as $-\infty$.

**Lemma 2.** Suppose $f_\nu:\mathbb D\to V$ are disks with $f_\nu(0)\to x\in X$, and $M_\nu(R)=M_{f_\nu}(R)\to\infty$. If $0<s_\nu\le R'/2$ and $M_\nu(2s_\nu)=o(M_\nu(R))$, eventually $f_\nu(\{|z|\le s_\nu\})\subset W$.

Indeed (5) bounds the derivative of $J\circ f_\nu$ by a quantity tending to zero there, and $J(f_\nu(0))\to0$. By the lower bound for $\|J\|$ off $W$ we are done. This also handles disks contained in $X$ directly.

## 5. Kobayashi hyperbolicity ascends

Suppose $X$ is Kobayashi hyperbolic. We prove a local uniform bound for the derivatives of disks into $V$. This is known off $X$ from the projective disk estimate. Otherwise there would be disks $f_\nu$ with $f_\nu(0)\to x\in X$ and unbounded center derivatives, which we take tending to infinity.

Choose a fixed ball of radius $\delta$ about $x$ contained in $W$. Shrink the retraction neighborhood in Lemma 1 once if necessary to ensure $\|\tau(y)-y\|<\delta/4$ throughout the new neighborhood. It still satisfies (1), with a new constant, because it is semialgebraic. Use this new neighborhood for Lemma 2.

Let $\rho_\nu$ be the first source radius where the image hits the Euclidean sphere of radius $\delta$ about $x$. Then $\rho_\nu\to0$ by Cauchy's derivative estimate. For fixed $R=1/2$, $M_\nu(R)\to\infty$ by the Poisson bound on $u_\nu$ and Cauchy's estimate. For any fixed $A>1$ we have

$$
\sup_{|z|\le A\rho_\nu}u_\nu(z)\le 3M_\nu(2A\rho_\nu)
\le 3M_\nu(\rho_\nu)
 +\frac{3\log(2A)}{\log(R/\rho_\nu)}M_\nu(R).
$$

The first inequality is the Poisson bound and the second uses convexity of circular means in the logarithm of the radius. The first mean on the right is bounded by the first-exit definition. Therefore Lemma 2 gives a map of the disk of radius $A\rho_\nu$ into $X$ by composition with $\tau$.

Its center tends to $x$, whereas its value at the first hit has Euclidean distance at least $3\delta/4$ from $x$. The intrinsic $X$-distance of these two points is bounded below by a positive constant independent of $A$ for all sufficiently large $\nu$. Indeed the Kobayashi distance induces the ordinary topology on a hyperbolic manifold, and the second points belong to a fixed compact shell. But their distance is at most $\operatorname{arctanh}(1/A)$. Choosing $A$ large gives the contradiction.

The local derivative bound implies hyperbolicity by following disk chains up to the first exit from a small ball, exactly as for the projective disk estimate. The converse follows from distance decrease under the inclusion of $X$.

## 6. Tautness ascends

Suppose $X$ is taut, hence Kobayashi hyperbolic. For example, unbounded disk derivatives at centers staying in a compact subset would contradict local uniform convergence of a subsequence. By Section 5 the ambient disks have locally uniform derivative bounds. For a sequence of disks in $V$ which is not compactly divergent, take a subsequence with points in a fixed compact subdisk mapping into a fixed compact set. Re-center those points by automorphisms converging along a subsequence to an automorphism, and assume $f_\nu(0)\to x\in V$. We show uniform boundedness on compact subdisks in the affine coordinates. This suffices by Montel and affine closedness.

If $x\notin X$, unbounded circular means at a fixed $R<1$ are impossible. Indeed the Poisson bound implies that if the means diverge then some values diverge on the circle itself. For a contradiction to (2) choose an interior point with a uniform speed lower bound in a compact shell outside $X$, along a path to an escaping value. To ensure this point is strictly inside the circle of integration, use a larger fixed radius $R'<1$ with $R<R'$. On the segment up to the first exit from a small closed ball about $x$ disjoint from $X$, some affine speed is bounded below by the displacement divided by $R$. At this point (3) is uniformly bounded below and the Poisson argument in Lemma 2 bounds $M_\nu(R')$, a contradiction. Bounded means give the desired bounds on smaller disks.

Now suppose $x\in X$. If uniform boundedness fails, there is a fixed $R<1$ with unbounded $M_\nu(R)$. On a subsequence we can arrange that $M_\nu(R)\to\infty$ and that every rational radius below $R$ has a limiting mean in $[1,\infty]$. Let $r_0$ be the supremum of the rational radii below $R$ at which these limits are finite. We may assume $r_0<R$ by initially choosing $R$ strictly larger than a radius with divergent means along the chosen subsequence. Also $r_0>0$ by the local derivative bound and the first-exit argument. Fix $R'$ strictly between $r_0$ and $R$.

The normalized functions $v_\nu=u_\nu/M_\nu(R)$ are uniformly bounded above on the disk of radius $R'$ by the Poisson bound. They converge uniformly to zero on each compact subset of $|z|<r_0$, again by Poisson on intermediate rational circles. At any boundary point $z_0$ with $|z_0|=r_0$ write

$$
L=\limsup_{\nu\to\infty,\ z\to z_0} v_\nu(z).
$$

Then $L=0$. Indeed given $\epsilon>0$, in a fixed small neighborhood of $z_0$ the late terms are bounded by $L+\epsilon$. Apply the area submean inequality at points approaching the limsup using disks of fixed small radius centered at these points and contained in that neighborhood. A fixed positive fraction of their area lies in a common compact subset of $|z|<r_0$. For example one may take a subdisk of a quarter the radius centered half a radius radially inward from $z_0$. On this subdisk the functions converge uniformly to zero. Hence $L\le(1-1/16)(L+\epsilon)$, which proves the claim.

By compactness there exists $s$ with $r_0<s<R'$ such that eventually $v_\nu\le c_3/(2C_5)$ on $|z|\le s$. The estimate immediately preceding (5) now forces $(J\circ f_\nu)'$ to converge uniformly to zero on this larger disk. As in Lemma 2, the image lies in $W$ for all large $\nu$. Tautness of $X$ gives a subsequence of $\tau\circ f_\nu$ converging locally uniformly on $|z|<s$, since its centers converge to $x$. But $\|f_\nu-\tau\circ f_\nu\|<1$ there. A rational radius strictly between $r_0$ and $s$ now has bounded means along the subsequence, contrary to the choice of $r_0$. This completes the proof. The reverse implication follows from closedness of $X$ in $V$.

The construction and the two estimates use smoothness of $X$ only for the controlled retraction in Lemma 1. For singular reduced affine varieties the same construction still transfers Brody and Borel hyperbolicity and still preserves any failure of Kobayashi hyperbolicity by distance decrease. No ascent of Kobayashi hyperbolicity or tautness is claimed here for singular $X$.
