# Counting nearby prescribed curvatures and the cost of deciding existence

[ProofAtlas, edition 36, status correction 5, rank 241](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json) asks for the smooth functions on the two-sphere which occur as Gaussian curvatures in the round conformal class. We give a finite test for the **germ along a generic polynomial direction**, a quadratic lower bound for the number of metrics achievable with bounded harmonic degree, and bounds for deciding existence from linear measurements. The general smooth problem remains open.

Use the unit round metric, normalized round area $d\sigma$, and $\Delta=\operatorname{div}\nabla$. A solution is a smooth real function $u$ satisfying

$$
 1-\Delta u=K e^{2u}.
$$

Different $u$ count separately, with no quotient by rotations. Let $V_d$ consist of real spherical polynomials of degree at most $d$ and mean zero. Its dimension is $n=d(d+2)$. For $h\in V_d$ and $a\in B^3$, the open unit ball, define

$$
 P_h(a)=\int_{S^2} h(x)\left(\frac{1-|a|^2}{|x-a|^2}\right)^2d\sigma(x).
$$

## Results

**Theorem A.** Assume $h$ has no simultaneous zero of $\nabla h$ and $\Delta h$ on the sphere, and every interior critical point of $P_h$ is nondegenerate. Then for all sufficiently small $0<|\epsilon|$ the number of solutions for $K=1+\epsilon h$ equals the finite number of those interior critical points. Both hypotheses together hold on an open dense set of full Lebesgue measure in $V_d$ for every $d\ge1$. For real algebraic coefficients, there is a terminating algorithm to check the hypotheses and, if they hold, compute the count. It uses real algebraic operations and isolation of roots of univariate polynomial expressions in $x$ and $\log x$. The count is $O(d^3)$ by Theorem D below. No effective radius for $\epsilon$ is claimed.

**Theorem B.** Let $d\ge2$. For a generic ordered tuple of

$$
 k=\left\lceil(d^2-1)/3\right\rceil
$$

distinct ball points, there is a single $h\in V_d$ for which all $k$ points are nondegenerate critical points of $P_h$. Generic here means on an open dense set of full measure. In particular there are rational-coefficient $h$ satisfying Theorem A for which $1+\epsilon h$ admits at least $k$ solutions for all sufficiently small nonzero $\epsilon$. The rational approximation in this last assertion permits the critical points to move.

**Theorem C.** On **any** neighborhood of $1$ among positive inputs in $1+V_d$, a fixed list of real scalar linear measurements that determines existence must recover all $n$ coefficients. Any deterministic adaptive protocol using arbitrary exact scalar linear measurements needs at least $d^2-1$ measurements in the worst case. In fact for every sufficiently small positive $\epsilon$ it needs that many on $1+\epsilon x_3$. Thus even adaptive measurements save at most $2d+1$ of $d(d+2)$ coordinates. With $e$ arbitrary corrupted replies and $s$ marked erasures the exact fixed measurement count is $n+2e+s$. Postprocessing is unrestricted. Full measurement is an information upper bound, with no assertion of a terminating solver on arbitrary exact reals.

**Context.** The perturbative approach is classical. See [Chang and Yang, *Prescribing Gaussian curvature on* $S^2$](https://doi.org/10.1007/BF02392560) and [Anderson, *The Nirenberg problem of prescribed Gauss curvature on the 2-sphere*](https://www.math.stonybrook.edu/~anderson/nirenbfinal.pdf). The approach here takes the balanced equations and first harmonic expansions from *The Nirenberg problem through real projective quadrics* and applies the exact common-answer and measurement-kernel questions of *The Connective Engine*. The earlier interpolation of arbitrary finite smooth probes by unrestricted curvature functions does not impose the same polynomial degree on both inputs. We give the needed reductions directly. These are informal research proofs with no claim of priority.

## 1. Balanced coordinates

Write

$$
 F_a(y)=\frac{(1-|a|^2)y+2(1+a\cdot y)a}{1+2a\cdot y+|a|^2}.
$$

This is the boundary action of a translation of the hyperbolic ball taking zero to $a$. Its inverse is $F_{-a}$. With $b=a/|a|$ at the origin of stereographic coordinates it is dilation by $t=(1-|a|)/(1+|a|)$. The area Jacobian of the inverse is the kernel in $P_h$. Substitution and differentiation give

$$
 P_h(a)=\int h(F_a y)d\sigma(y),\qquad
 \nabla_a P_h(a)=\frac4{1-|a|^2}\int y h(F_a y)d\sigma(y). \tag{1}
$$

Every smooth positive area density has a unique centering parameter $a$ such that its pullback by $F_a$ has vector mean zero. Indeed the normalized mean after pullback is the original average of $F_{-a}(x)$ and extends to $-a$ at the boundary by dominated convergence. Nonvanishing throughout would give a retraction to the boundary. For uniqueness, a conformal change preserving centering must be a rotation. By the rotation-dilation-rotation decomposition, any other such change, after rotations, strictly increases the height toward the attracting pole except at the two poles, impossible for a centered positive density. If $F_a^{-1}F_b$ is a rotation it fixes the ball origin, so $a=b$.

The centered exponent $v$ satisfies
$$
 1-\Delta v=(1+\epsilon h\circ F_a)e^{2v},\qquad \int y e^{2v}d\sigma=0.
$$

**Uniform smallness.** For any smooth $Q_j\to1$ uniformly, any centered solutions $v_j$ of $1-\Delta v_j=Q_je^{2v_j}$ tend to zero in $W^{2,s}$ for every fixed $1<s<\infty$. Here no bounds on derivatives of $Q_j$ are needed.

To see this, $\int Q_j e^{2v_j}d\sigma=1$ and $\int e^{2v_j}d\sigma\to1$. Suppose maxima $M_j$ diverge to $+\infty$. In round normal coordinates at maximizing points rescale lengths by $e^{-M_j}$ and subtract $M_j$. The rescaled functions are nonpositive with value zero at zero. Their negative Laplacians in the rescaled metrics are $Q_j e^{2(v_j-M_j)}-e^{-2M_j}$ in these coordinates, locally uniformly bounded, and the metrics converge smoothly on compact sets to the flat metric. Interior Harnack with bounded right side applied to the negatives, then interior elliptic estimates, give a subsequential entire limit $w$ satisfying $-\Delta w=e^{2w}$ and $\int_{\mathbb R^2}e^{2w}\le4\pi$. Its mass exceeds $2\pi$. Otherwise the circular mean has derivative at least $-1/r$ by integration on disks, so Jensen's inequality gives a circular mean of $e^{2w}$ at least $c/r^2$ for $r\ge1$, a contradiction. A fixed large rescaled disk thus carries more than half the limiting mass. The weak limit of the original centered area probabilities would have an atom larger than one half, contradicting centering.

With the maxima bounded, the Laplacians are bounded. Elliptic estimates modulo constants and the area bound above and below give compactness in $C^1$ and convergence along subsequences in $W^{2,s}$ to a centered constant-curvature solution. Such a solution is zero by the space form theorem and the centering uniqueness just proved. This proves uniform smallness, also along moving $a$.

**Local reduction.** For a small perturbation $q$ in $L^{3/2}$ put $R=1-\Delta v-(1+q)e^{2v}$ and let $\Pi$ project onto the first harmonics. Solve $(I-\Pi)R=0$ and the three centering equations in $W^{2,3/2}$. The derivative at zero in $v$ is
$$
 v\longmapsto\left(-(I-\Pi)(\Delta+2)v,\ 2\int yv\,d\sigma\right).
$$
It is invertible by the harmonic decomposition and elliptic regularity. The embedding into continuous functions gives a smooth implicit solution $v(q)$. The remaining defect satisfies
$$
 D(q)=-\int y R\,d\sigma=\int y q\,d\sigma+O(\|q\|_{3/2}^2).
$$
The derivative of the error has norm $O(\|q\|_{3/2})$. Exactly the same proof works with base constant $c$ near one, writing the exponent as $-\tfrac12\log c+v$ and the curvature as $c+q$, and multiplying $R$ by $c$ after substituting $q/c$. The leading term stays the same. By uniform smallness every solution for small $|\epsilon|$ is in these charts. Conversely each zero gives a smooth metric by elliptic regularity and inverse pullback. Centering uniqueness prevents double counting.

For $q=\epsilon h\circ F_a$, division of the defect by $\epsilon$ gives a smooth extension at zero, converging on compact subsets in $C^1$ to the moment in (1). Thus any nondegenerate critical point gives exactly one nearby solution for small nonzero $\epsilon$, persisting also under small changes of $h$ in $V_d$. This local statement needs no boundary hypothesis.

## 2. Excluding escape

Take the stereographic chart centered at $b$ and write $h_b$ for $h$ in that chart, $g=\nabla h_b(0)$ in Euclidean coordinates. Put $f(z)=h_b(tz)-h_b(0)$. In the frame with last axis $b$,

$$
 y=\frac{(2z_1,2z_2,1-|z|^2)}{1+|z|^2},\qquad d\sigma=\frac{dz}{\pi(1+|z|^2)^2}.
$$

Uniformly over frames and bounded subsets of $V_d$ as $t\downarrow0$,
$$
 \|f\|_{3/2}=O(t|g|+t^{4/3}),\qquad
 \int y_i f\,d\sigma=\tfrac12 t g_i+o(t^2)\quad(i=1,2),
$$
$$
 \int y_3 f\,d\sigma=-2\Delta h(b)t^2\log(1/t)+O(t^2).
$$

For the norm use the linear and quadratic Taylor bounds to radius $1/t$ and the bounded tail beyond. For a horizontal component subtract the linear part. After division by $t^2$ the integrable majorant is a constant times $|y_i||z|^2$ and the limiting quadratic term pairs to zero by parity. The linear integral uses $\int y_i z_j d\sigma=\delta_{ij}/2$. For the vertical integral the circular mean of $h_b(r)-h_b(0)$ is $\Delta h(b)r^2+O(r^3)$ near zero in this chart. Its kernel after the substitution $r=t|z|$ is $2t^2r(t^2-r^2)/(t^2+r^2)^3$. Between $t$ and 1 use $-2t^2/r^3+O(t^4/r^5)$, and bound the other intervals directly.

With base constant $1+\epsilon h(b)$ the defect divided by $\epsilon$ differs from these moments by $O(|\epsilon|(t^2|g|^2+t^{8/3}))$. Thus a sequence of zeros with $t\to0$, even allowing the limiting equation at $\epsilon=0$, forces $g\to0$ and $\Delta h(b)\to0$. This is impossible under the boundary hypothesis, uniformly near each such $h$. The interior zeros of the limiting equation therefore form a compact discrete set when nondegenerate. Compactness away from small neighborhoods of those zeros and the implicit function theorem inside them prove the count and openness in Theorem A.

For genericity consider the maps $(h,b)\mapsto(\nabla h(b),\Delta h(b))$ and $(h,a)\mapsto\nabla P_h(a)$. Both are submersive in the parameter directions. First harmonics suffice. At the sphere this follows from $\Delta x_i=-2x_i$. For the ball, in (1) the matrix $\int y F_a(y)^T d\sigma$ is diagonal in the pole frame. Each transverse diagonal integral is strictly positive by the formula for $F_a$, and the last is a strictly positive covariance since the new height increases strictly with the old height. Sard's theorem applied to the projections of the two zero manifolds gives the claims. A transverse zero of the first map for fixed $h$ is impossible for dimension reasons. For the second, transversality means invertible Hessian.

## 3. A terminating count and a cubic upper bound

The sphere hypothesis is a real algebraic test. The ball origin can be treated by differentiating (1) there. Elsewhere put $r=|a|$, $b=a/r$, $x=(1+r)/(1-r)>1$. The moment equations after clearing positive denominators have the form
$$
 A_i(x,b)+B_i(x,b)\log x=0,\qquad |b|=1. \tag{2}
$$
All coefficients are algebraic when those of $h$ are. Indeed write $v=b\cdot y$, so
$$
 F_{rb}(y)=\frac{2xy+(x-1)(x+1+(x-1)v)b}{x^2+1+(x^2-1)v}.
$$
Average the numerator of $yh(F_{rb}y)$ after clearing the denominator to power $d$ over the circle $y=vb+\sqrt{1-v^2}\,\omega$. Odd moments of the unit vector $\omega\perp b$ vanish. Even moments are sums over pairings of the projector $I-bb^T$ divided by $2\cdot4\cdots(2j)$ in order $2j$, by Gaussian polar integration. This gives a polynomial of degrees at most $2d$ in $x$, $d+1$ in $v$ and $d+1$ in $b$. Integrate in $dv/2$ by substituting $w=x^2+1+(x^2-1)v$. The endpoints are $2,2x^2$ and only powers and logarithms occur. Denominators divide a constant times $(x^2-1)^{d+2}x^{2(d-1)}$. In a stereographic chart for $b$, clearing also its denominator to power $d+1$ gives polynomials of total degree at most $L=16(d+1)$ in $x$ and the two chart coordinates. For instance integrating $w^{j-d}$ with $j\le d+1$ introduces positive powers of $x$ of degree at most four before clearing denominators.

**Algorithm.** Replace $\log x$ by a parameter $z$. The differential test for singularity in (2) uses $dz/dx=1/x$, so it too is polynomial after clearing denominators. Real quantifier elimination over sphere coordinates gives a Boolean sign description in $x,z$ of the parameters allowing a singular zero. Similarly one can describe the parameters giving exactly $j$ angular solutions by quantifying $j$ distinct solutions and excluding an additional one.

To evaluate such signs on $z=\log x$, factor the nonzero polynomials over the real algebraic numbers. Treat factors independent of $z$ separately. Cut the half-line at algebraic zeros of leading coefficients, discriminants and pairwise resultants in $z$. For each irreducible factor $Q$ depending on $z$ also cut at zeros of its resultant with $xQ_x+Q_z$. This resultant is nonzero. Otherwise $Q$ divides that derivative so is an eigenvector of $x\partial_x+\partial_z$ by degree. On a term $x^j p_j(z)$ this requires $p_j'=(\lambda-j)p_j$, forcing constant nonzero coefficients only at $j=\lambda$.

On each interval the real roots in $z$ are ordered algebraic branches. Each branch minus $\log x$ has derivative of constant strict sign. Endpoint signs decide its possible unique crossing. Limits of algebraic branches, including divergence to either infinity, are computable by real closed field elimination. At a finite algebraic $x>1$ the logarithm is transcendental by Hermite–Lindemann. At $1$ its value is zero. At infinity a positively divergent algebraic branch grows faster than $\log x$ by the Puiseux expansion. These comparisons and strict monotonicity suffice even if the limit at $1$ is zero. Crossings in an interval are distinct by the resultant cuts. Isolate and order them by bisection at algebraic points using certified logarithm intervals. Evaluate signs between crossings and infer them at crossings by continuity of the other factors. Treat the cut points themselves by the same algebraic-logarithm comparison.

This first decides the second hypothesis. If both tests pass, the set of radii admitting solutions is finite by Section 2. The sign computation lists its points by isolating intervals or algebraic endpoints. Apply the exact-$j$ tests successively until each radius has a count, refining a common sign decomposition when necessary. This terminates by finiteness. Add the separately tested origin.

**Theorem D.** Under Theorem A, even for real coefficients the eventual solution count is $O(d^3)$ with an absolute implied constant.

Choose a pole for the chart of $b$ missing the finitely many solution directions. In the three coordinates $p=(x,s,t)$ each equation is affine in the logarithm. Every root is simple. Small smooth perturbations on a compact box containing them in its interior retain at least this many roots by the implicit function theorem. First perturb $A_1,B_1$ by small constants so $B_1$ is nonzero at every retained root. Indeed at any original root the perturbation $\delta(z-\log x_{\rm root})$ in the first equation fixes the root with nonzero derivative of its $B_1$ value in $\delta$. Thus for each initially vanishing value the bad parameters locally form a hypersurface. Avoid their finite union.

Restrict to $|B_1|\ge\eta$ for small positive $\eta$, retaining roots in the interior. Eliminate the logarithm from rows 2 and 3 to get
$$
 C_i=B_1 A_i-A_1 B_i,\qquad i=2,3,
$$
of degrees at most $2L$. The final equation is $G=-A_1/B_1-\log x=0$. Small independent constant perturbations of the two $C_i$ and addition of a small linear form to $G$ still preserve the lower bound on the number of roots since the eliminated system has invertible derivative there. Choose generic constants so the algebraic curve is smooth. Choose the box and $\eta$ generically so intersections with its faces and $B_1=\pm\eta$ are transverse and avoid corners. These choices follow from Sard's theorem using the two constants as regular values, then restricting boundary functions to the smooth curve.

The resulting compact curve consists of arcs and circles. A generic small linear form makes $G$ restricted to it Morse with derivative nonzero at endpoints, by transversality of the derivative in the linear coefficients. The number of zeros is at most the number of stationary points plus the number of endpoints by Rolle's theorem. Stationarity is detected by the determinant of the two gradients $\nabla C_i$ and $xB_1^2\nabla G$, of degree at most $6L+1$. All these intersections are simple, so the isolated-point Bézout bound gives at most $(2L)^2(6L+1)$ of them. The number of endpoints is at most $(2L)^2(6+2L)$ by the same argument. Restoring the origin proves the bound.

## 4. A dimension bound for common measurement kernels

The quantifier over arbitrary subspaces is essential.

**Lemma.** If $W\subset V_d$ has dimension greater than $2d+1$, then on an open dense subset of $B^3$ of full measure both of the following hold.

* The map $h\mapsto\nabla P_h(a)$ from $W$ is onto.
* Some member of its kernel has invertible Hessian at $a$.

**Jets of the extension.** The function $P_h$ is analytic and harmonic for the hyperbolic metric $4|da|^2/(1-|a|^2)^2$. These facts follow by differentiation of the kernel, using the harmonic equation
$$
 (1-|a|^2)\Delta_{\rm Eucl} P_h+2a\cdot\nabla P_h=0.
$$
The kernel concentrates at the radial endpoint as $|a|\to1$, since it has integral one and tends to zero uniformly away from that endpoint. Thus $P_h$ extends continuously to boundary value $h$. Precomposing with the hyperbolic isometry taking zero to $a$ with boundary value $F_a$ gives $P_{h\circ F_a}$ by uniqueness from the maximum principle. For instance the isometry on interior points $z$ is
$$
 z\mapsto \frac{(1+2a\cdot z+|z|^2)a+(1-|a|^2)z}{1+2a\cdot z+|a|^2|z|^2},
$$
as verified by substitution in the metric.

At any point, derivatives through order $d$ **excluding the value** determine $h\in V_d$. Indeed if all these derivatives vanish, move the point to zero and subtract the constant value $c$. Write $H=h\circ F_a-c$. At order $j$ the kernel expansion at zero has top boundary degree term $(j+1)2^j(x\cdot z)^j$, all other terms having lower boundary degree. Induction from the mean shows that $H$ is orthogonal to every spherical polynomial through degree $d$. Yet $H$ is such a polynomial divided by the positive $(1+2a\cdot x+|a|^2)^d$. Pairing with its numerator proves $H=0$, hence $h=0$ by its prescribed mean.

**Counting derivatives.** Adjoin constants to $P_W$ to obtain a space of dimension $1+\dim W$. At a point filter by order of vanishing. Each successive dimension is the dimension of the leading homogeneous terms of that order among functions vanishing to at least that order. Nothing remains after degree $d$. The leading term of order $j\ge2$ is Euclidean harmonic by the differential equation.

Take a neighborhood of maximal gradient rank $r$. If $r\le2$, use the $r$ functions with independent gradients as part of a local coordinate system. Every other function depends only on these $r$ coordinates by the rank condition. Its leading form therefore depends on at most $r$ fixed linear coordinates at the point. The space of such harmonic forms has dimension at most two at each positive degree, by the two-dimensional harmonic polynomial formula after an orthogonal change of variables. This gives $\dim W\le2d$. Thus $r=3$.

Choose three functions with independent gradients locally. At each point $b$ let $L_b$ consist of Hessians of members with zero gradient there. These matrices are symmetric and trace free. A local spanning list varies analytically by subtracting linear combinations of the three chosen functions to cancel gradients pointwise. Suppose nowhere on this neighborhood does $L_b$ contain an invertible matrix. Shrink to a neighborhood of constant maximal dimension for $L_b$ and fix a point $a$ there.

Every linear space $L$ of singular real symmetric trace-free three by three matrices has dimension at most two, and for some vector $e$ the evaluation $M\mapsto Me$ on $L$ is injective. For nonzero $L$ rotate and scale one matrix to $A=\operatorname{diag}(1,-1,0)$. The linear and quadratic coefficients in $\det(A+tM)$ give $M_{33}=0$ and $M_{13}^2=M_{23}^2$. If $Me_1=0$ these facts and the trace force $M=0$. To see the dimension bound, if $M_{13}$ vanishes identically the claim is immediate. Otherwise one fixed sign $M_{23}=\pm M_{13}$ holds throughout by linearity. Now $\det M=2M_{12}M_{13}M_{23}$ forces $M_{12}=0$ identically.

For a leading form $Q$ of degree $j\ge2$, its Hessian at every vector $v$ belongs to $L_a$. Indeed evaluate at $a+tv$ and subtract the linear combination cancelling the actual gradient there. Its coefficients are $O(t^{j-1})$. Divide the corrected Hessian by $t^{j-2}$ and use continuity of the constant-rank spaces. All derivatives of $Q$ still of degree at least two retain this Hessian property, since $L_a$ is linear. On forms of each degree at least two with the property, differentiation along $e$ is injective. A vanishing directional derivative gives $(\nabla^2 Q)e=0$ everywhere, hence zero Hessian. Iterating down to quadratic forms bounds each degree by $\dim L_a\le2$. The total dimension after removing constants is at most $3+2(d-1)=2d+1$, a contradiction.

Finally, whenever the two required conditions hold at one point, choose the same three gradient columns and a fourth function there. Correct the fourth gradient by Cramer's rule, multiplying by the gradient determinant to clear denominators. The product of the gradient determinant and the determinant of the corrected Hessian is globally analytic and nonzero somewhere. Off its zero set both conditions hold. This proves the lemma.

## 5. Simultaneous critical points and exact observation cost

**Proof of Theorem B.** Impose the vanishing of the three gradient coordinates at $k-1$ chosen points. Their common kernel $W$ has
$$
 \dim W\ge n-3(k-1)>2d+1.
$$
Thus the lemma applied successively produces $k$ points with the combined gradient map onto and with some member of its kernel having invertible Hessian at the last point. These properties hold on an open dense full-measure set of tuples by the same analytic determinant argument, now with $3k$ gradient columns. Permuting the points and intersecting the finitely many good sets gives the condition at every point, possibly with different members of the common kernel. Each Hessian determinant is a nonzero polynomial on that kernel. Their product is nonzero as a polynomial and some real member avoids all the zeros simultaneously. This proves the first statement. The critical points persist under small perturbations of the coefficients. By Theorem A we can first move to the open dense good set and then approximate there by rational polynomial directions, subtracting their rational means. This proves the second statement.

**A robust obstruction.** Every sufficiently small $C^2$ perturbation $g$ of a unit first harmonic $b\cdot x$ is such that $1+\epsilon g$ cannot be realized for any nonzero $\epsilon$. Here is the argument. For $w=e^{-u}$ write $H=w^2+w\Delta w-|\nabla w|^2$ and $A=\nabla^2 w-\tfrac12(\Delta w)g_0$. Differentiation and the round Ricci identity give
$$
 \operatorname{div}(w^{-1}A)=\nabla H/(2w^2).
$$
Pair with $\nabla(b\cdot x)$ and integrate, using that the Hessian of the height is pure trace. This gives the Kazdan–Warner obstruction to a curvature strictly increasing in the height direction away from the poles.

The perturbation $g$ has critical points close to the two poles by nondegeneracy. Precompose with a Möbius map close to the identity taking the poles to those critical points. Such maps follow from the submersion of the two-point evaluation on distinct pairs, or from small rotations and the maps $F_a$, whose infinitesimal transverse motions at the poles give opposite and equal displacements respectively. The transformed difference from the height has zero gradient at both poles and small Hessian. Its gradient has norm bounded by the Hessian bound times distance to the nearer pole, at most $\pi/2$ times that bound times the height-gradient norm. Strict increase follows. Realizability is unchanged by conformal pullback. By scaling, this obstruction applies to sufficiently small relative perturbations of any nonzero first harmonic.

**Fixed measurements.** Suppose a fixed observation map has nonzero kernel direction $h\in V_d$. We will find $g\in V_d$ in the robust obstruction class while $P_{g+h}$ has a nondegenerate critical point. Then $1+\epsilon g$ and $1+\epsilon(g+h)$ are indistinguishable but have opposite answers for small nonzero $\epsilon$.

Choose $a$ arbitrarily near zero with $\nabla P_h(a)\ne0$, possible by the jet argument. By the first harmonic invertibility in Section 2 there is a nonzero linear harmonic $g_0'$ giving $\nabla P_{g_0'+h}(a)=0$. We can add to $g_0'$ a small perturbation in the kernel of this gradient evaluation on $V_2$ whose extended Hessian is invertible. Indeed at zero any trace-free quadratic with invertible matrix works by the degree-two kernel expansion. At nearby points correct its gradient with a small linear harmonic. The Hessian stays invertible. Along this perturbation the desired Hessian determinant is a cubic with nonzero leading term, so arbitrarily small choices avoid its zeros. Keep the perturbation small enough relative to $g_0'$ to retain the obstruction. This proves the fixed lower bound. Both outcomes persist for small changes of their respective directions, the negative one by the robust obstruction and the positive one by Section 1. Thus one may even choose both directions to satisfy Theorem A, by a common small translation and the intersection of two open dense sets.

**Errors and erasures.** For a fixed list of $m$ measurements, two inputs with opposite answers must have reply vectors at Hamming distance greater than $2e+s$. Otherwise erase up to $s$ differences and split the remaining disagreements into two sets of size at most $e$ to form a common possible transcript. Hence deleting any $2e+s$ rows leaves a determining list, forcing $m\ge n+2e+s$ (the case $m\le2e+s$ already fails). Conversely use $n+2e+s$ evaluations of the univariate polynomial of degree below $n$ whose coefficients are the input coordinates in a fixed basis after subtracting 1. Distinct real evaluation points ensure this distance even for any two different inputs, permitting unique correction. Known offsets can be removed from raw linear replies. This argument also gives the same exact fixed cost for deciding existence along generic real directions as a germ, with the answer defined by Theorem A.

**Adaptive measurements.** Take baseline $h_0=x_3$. For *any* $(2d+2)$-dimensional subspace $W$ of $V_d$, at a point supplied by the lemma choose $h_1\in W$ to cancel the gradient of $P_{h_0}$ and $h_2\in W$ with zero gradient and invertible Hessian. As above some $h_W=h_1+s h_2$ makes $P_{h_0+h_W}$ critical and nondegenerate there. Section 1 gives realizations for all sufficiently small $0<|\epsilon|$, uniformly when the direction varies in a neighborhood of $h_0+h_W$.

This last uniformity is needed because queries may depend on the exact value of $\epsilon$. For any nearby subspace $W'$ project $h_W$ orthogonally onto $W'$ in a fixed coefficient norm. The projection varies continuously. A finite subcover of the compact Grassmannian gives a common positive perturbation range and a common bound on the projected directions. Shrink that range so every resulting input is positive and in the specified neighborhood.

If the protocol stopped on $1+\epsilon h_0$ after fewer than $d^2-1$ queries, their common linear kernel in $V_d$ would have dimension at least $2d+2$. Choose such a subspace therein. Its projected correction gives a realizable input with exactly the same replies, hence by induction the same adaptive transcript. The baseline is impossible by the Kazdan–Warner obstruction. This contradiction proves Theorem C.

**Checks in degree two.** A first harmonic has no critical point of its extension by the invertibility already proved, giving zero solutions. For $h=3x_3^2-1$, (1) and rotational covariance give $P_h(rb)=c(r)h(b)$, since averaging a quadratic against an axial kernel contracts its matrix against a linear combination of $I$ and $bb^T$. At zero $c(r)$ starts with a positive multiple of $r^2$ by direct kernel expansion. The harmonic equation gives $(r^2c'/(1-r^2))'=6c/(1-r^2)$, so $c,c'>0$ on $(0,1)$. A critical point away from zero would need $h(b)=0$ and $\nabla h(b)=0$ simultaneously, impossible. At zero the Hessian is invertible. The sphere condition follows from $\Delta h=-6h$. Thus there is exactly one solution for all sufficiently small nonzero perturbations in this direction.
