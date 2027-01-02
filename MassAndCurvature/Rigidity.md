# Rigidity for charged exteriors by a variation at the horizon

We prove the equality statement for the supporting inequalities of [the charged Penrose argument](Penrose.md). The issue in passing to a limit is a possible region on which the conformal factor stays at its lower bound. On such a region the flux estimate by itself loses all information about the scalar curvature. A variation which fixes the horizon values eliminates that loss.

## Statement

Write $p=n-2$, $N=n-1$, $\omega=|S^{n-1}|$, $A=4N/p$. Take a smooth connected one-ended asymptotically flat exterior $(M,g)$ of dimension $3\le n\le7$ with compact nonempty minimal boundary $\Sigma$, possibly disconnected. Suppose $\Sigma$ is strictly outer minimizing, in the sense that it uniquely minimizes perimeter among enclosures, up to equality of the enclosed sets almost everywhere. We count portions on $\Sigma$ in this perimeter. Use a spin exterior in dimensions above three for the rigidity clause of the published Bray–Lee theorem. In dimension three take $M$ orientable.

Let $g-\delta=O_2(r^{-\tau})$, $\tau>p/2$, $R\in L^1$, $E$ smooth with integrable divergence. Set $a=(|\Sigma|/\omega)^{p/N}$, $m=m_{\rm ADM}$ and $Q=\omega^{-1}\lim\int E\cdot\nu$. Assume for some $0<c<1$ that

$$
R\ge Np|E|^2+2Nc|\operatorname{div}E|,\qquad
m=\frac{1-c^2}{2}a+cQ .
$$

Then $Q=ca$ and the exterior is the spatial Reissner–Nordström metric with radial electric field,

$$
g=\frac{dr^2}{(1-a/r^p)(1-c^2a/r^p)}+r^2g_{S^{n-1}},
\qquad E=\frac{Q}{r^N}\nu ,
$$

where $r$ now denotes area radius and $\nu$ the outward unit radial vector. Conversely this model realizes equality. Field reversal handles the other sign. In particular the usual enhanced condition with coefficient one gives rigidity at every nonzero subcritical charge by choosing $c=|Q|/a$ after field reversal if needed. Zero charge at $m=a/2$ is addressed in §4.

## 1. The limit and its trace

Use the smooth doubles and functions of [Penrose.md](Penrose.md) along a sequence where the smoothing and level errors tend to zero and the exterior cutoff tends to infinity. Put $w=\sqrt{1-c^2}$. In the notation of that argument, $\bar g_j=\psi_j^{4/p}g_j$, $g_j$ is a smoothing of the reflected metric and $u_j\in[w,1]$. On compact subsets the factors converge along a subsequence to a function $u$ in $C^1$, with $u\in W^{2,q}_{\rm loc}$ for every finite $q$, including across the seam.

Here are the local estimates behind this assertion. The smoothed metrics have uniformly bounded first derivatives, and bounded scalar curvature because the trace of the jump in the normal derivative of the tangential metric is zero. The correction $\psi_j$ tends locally to one in $C^1$ by its vanishing energy, bounded potential and local elliptic estimates. For $u_j$ the right hand side of the Laplace equation is locally uniformly bounded since $R_{\bar g_j}$ is. Interior $W^{2,q}$ estimates in fixed charts give the assertion. For the correction itself one can first bootstrap the local Sobolev bound using its linear equation with bounded potential. The limiting inequalities on either open half are

$$
0\le \Delta_g u\le Vu,\qquad V=R/A,\qquad
\Delta_g u=Vu\quad\text{on }\{u>w\}.
$$

On the original half $1-u\in L^{2n/p}$ by the uniform energy estimate and the Sobolev inequality. In particular $u\to1$ uniformly at infinity. Indeed on rescaled annuli the $L^{2n/p}$ average of $1-u$ tends to zero and the rescaled Laplacian is bounded by $O(r^{-\tau})$, so interior estimates give uniform convergence.

Let $s_j$ be the infimum of separating areas in $u_j^{4/p}\bar g_j$. In equality the two bounds in the doubled argument squeeze $s_j$ to $w^{2N/p}|\Sigma|$. They also force the integrals of the nonnegative square, curvature remainder and source remainder in the flux argument to tend to zero on compact subsets of the active region in the original half. Thus, writing $b=\sqrt{u^2-w^2}$, on $u>w$ we have

$$
\nabla u=\tfrac p2 b E,\qquad
\operatorname{div}E=0,\qquad R=Np|E|^2 . \tag{1}
$$

Indeed the source coefficient after taking the worst sign is proportional to $bu-b^2/c$, strictly positive for $w<u<1$. On the set $u=1$, the gradient equation forces $E=0$. In an open neighbourhood where $u$ attains this maximum the subharmonic maximum principle gives constancy on the connected active component, so (1) still holds there.

We claim $u=w$ on the seam. Otherwise on a small patch of the seam and a fixed two-sided neighbourhood the factors exceed $w$ by a fixed amount. Choose a smooth function $B\ge w$ on the original half, equal to $w$ off that neighbourhood and strictly larger on a smaller patch of the seam, so that $B$ is bounded above by both reflected factors there for large $j$. Since $\psi_j\ge1$ and $g_j\ge(1-o(1))g$ on the two copies, the folding argument gives

$$
s_j\ge(1-o(1))\inf_{T\ {\rm enclosing}}\int_T B^{2N/p}\,dA_g.
$$

To see this for a variable weight, approximate a separator by a transition of a function from zero to one. Subtract its reflected value on the first half. The difference vanishes on the seam, equals one near infinity, and its weighted total variation is bounded by the sum on the two halves. Apply coarea at levels between zero and one.

The infimum on the right strictly exceeds $w^{2N/p}|\Sigma|$. Indeed one can restrict to a large compact truncation. Intersecting an enclosed region with a large coordinate ball cannot increase perimeter, by applying the divergence theorem to the outward unit normal field of the mean-convex coordinate spheres in the discarded part. The weight is constant there. Fill the inner side of $\Sigma$ once and require enclosures to contain that fixed region. Compactness of sets of finite perimeter and lower semicontinuity give a minimizer. Equality would force it to minimize unweighted perimeter and thus to coincide with the original enclosure, on which the weight is strictly larger on a patch. This proves the claim. Since $u$ is $C^1$ and bounded below by $w$ on both sides, its normal derivative also vanishes at the seam.

## 2. Removing possible scalar slack

On the original half let $L=-\Delta_g+V$. We have $Lu\ge0$ almost everywhere and $Lu=0$ outside a compact set. On the end (1) gives $d\operatorname{arcosh}(u/w)=(p/2)E^\flat$, so $\operatorname{arcosh}(u/w)$ is harmonic there with a constant limit. Its difference from this limit is $O_2(r^{-p})$ by comparison with a multiple of the positive superharmonic barrier $r^{-p}(1-r^{-\beta})$ for $0<\beta<\min(p,\tau)$ and rescaled interior estimates. Thus $u-1=O_2(r^{-p})$ and $E=O_1(r^{1-n})$ follow from equality. The limiting flux of $\nabla u$ is $pc\omega Q/2$. Consequently

$$
m(u^{4/p}g)=m-cQ=w^2a/2 .
$$

Suppose $Lu$ is nonzero on a set of positive measure. Choose a nonzero nonnegative bounded $F\le Lu$ of compact support in the interior by restricting $Lu$ to a suitable compact set. Solve

$$
LZ=F,\qquad Z|_\Sigma=0,\qquad Z\longrightarrow0.
$$

The energy form is coercive on the homogeneous Dirichlet space by the asymptotically flat Sobolev inequality. The weak solution is in $W^{2,q}_{\rm loc}$ up to the boundary for finite $q>1$, is positive inside, and has positive derivative into the exterior on $\Sigma$, by local elliptic regularity, the maximum principle and the boundary point lemma. On the end the Sobolev bound and rescaled interior estimates give uniform decay. There $V=p^2|E|^2/4=O_1(r^{-2N})$. A multiple of $r^{-p}(1-r^{-\beta})$ is a positive supersolution far out for $0<\beta<\min(\tau,p)$, since the correction gives a positive leading term in $L$ of order $r^{-n-\beta}$. Comparison and rescaled estimates give $Z=O_2(r^{-p})$.

Write $\Phi_Z$ for the limiting flux of $\nabla Z$ at infinity. It is strictly negative. Indeed, let $L\varphi=0$ with $\varphi=0$ on $\Sigma$, $\varphi\to1$ at infinity. Existence follows by solving away the error of a smooth cutoff equal to one at infinity in the same energy space, using the displayed decay of $V$. The maximum principle gives $0<\varphi<1$ in the interior. Rescaling gives $\nabla\varphi=o(r^{-1})$ from uniform convergence to one and the potential decay. Green's identity gives $-\Phi_Z=\int\varphi F>0$.

Take $U_t=u-tZ$ for small $t>0$. This is positive, equals $w$ on $\Sigma$ and has nonpositive normal derivative into the exterior. It satisfies $LU_t\ge0$ and

$$
m(U_t^{4/p}g)=w^2a/2+\frac{2t}{p\omega}\Phi_Z . \tag{2}
$$

For this sign of the derivative the even double has nonnegative scalar curvature in the weak sense. The doubled Penrose comparison gives

$$
m(U_t^{4/p}g)\ \ge\
\frac12\left(\frac{\inf_T\int_T U_t^{2N/p}\,dA_g}{\omega}\right)^{p/N}, \tag{3}
$$

with enclosures as above. We give the approximation details to avoid assuming any rigidity theorem for rough metrics.

On either copy $U_t^{4/p}g$ is $W^{2,q}$ on compact sets up to the seam for every finite $q>1$ and smooth near infinity with scalar curvature zero there. In a signed $g$-distance collar write the doubled metric as $U_t^{4/p}(ds^2+h(s))$ using even reflection. Smooth $h$ and $U_t$ in $s$ with an even nonnegative kernel at scale $\epsilon$, using a fixed cutoff to the original coefficients away from the seam. The scalar curvature of the smoothed base is uniformly bounded in the collar, since the only singular second derivative of $h$ has trace zero at the seam, and the inverse metric differs from its seam value by $O(\epsilon)$ on the kernel support there. In $-\Delta U_t$ the jump term is $-2\partial_s U_t(0+)$ times the kernel, nonnegative. The remaining second derivatives of the reflected factor, with this jump removed, are locally in every finite $L^q$. Their convolutions converge in $L^q$, and first derivatives remain bounded. Thus the negative parts of the resulting scalar curvatures tend to zero in $L^q$ on compact sets. Equivalently, after omitting the favorable jump term the regular scalar expressions converge in $L^q$ to their nonnegative values off the seam. At each fixed $\epsilon$ smooth the remaining $W^{2,q}$ coefficients in all variables by a sufficiently close approximation with $q>n$, keeping both ends fixed. This preserves uniform convergence of the metrics and the smallness of the negative parts.

As in the collar correction of [Penrose.md](Penrose.md), take smooth nonnegative compactly supported majorants of the negative parts divided by $A$, tending to zero in $L^q$ and $L^1$ on a fixed compact set. Solving $-\Delta\psi=W\psi$ with end values one gives $\psi\ge1$, with mass cost tending to zero by the uniform Sobolev bound and Hölder. Apply the smooth two-ended Penrose comparison and fold with weight $U_t^{2N/p}$, using uniform metric convergence and $\psi\ge1$. This proves (3).

The infimum in (3) is $w^{2N/p}|\Sigma|+o(t)$. To prove this, use $\Sigma$ as upper competitor. For the lower estimate take enclosures within $t^2$ of the infimum. They may all be truncated in a common compact region since the coordinate spheres are mean convex for $U_t^{4/p}g$ uniformly near infinity by the end estimates. Their unweighted areas tend to $|\Sigma|$ because $U_t\ge w-O(t)$. Strict minimization and perimeter compactness force every subsequential limit to be the original enclosure. Their perimeter measures converge weakly to its perimeter measure by lower semicontinuity on open sets and convergence of total masses. In particular $\int_T Z\,dA_g\to0$ since $Z$ vanishes on $\Sigma$. Now $U_t^{2N/p}\ge w^{2N/p}-C t Z$ proves the estimate. Equation (3) contradicts the strictly negative linear term of (2).

We conclude $Lu=0$ on the entire original exterior. Elliptic regularity with constant Dirichlet data makes $u$ smooth up to the boundary.

## 3. Recovering the charged model

The metric $\widehat g=u^{4/p}g$ is scalar flat with minimal boundary since $\partial_\nu u=0$. It has a strictly outer minimizing horizon since $u\ge w$ and $u=w$ there. Its mass and horizon parameter are $w^2a/2$ and $w^2a$. Ordinary Penrose rigidity gives the Schwarzschild exterior. We use [Bray's three-dimensional result and Bray–Lee, Theorems 1.2–1.4](https://arxiv.org/abs/0705.1128), with the [published spin hypothesis for higher-dimensional rigidity](https://math.duke.edu/~bray/PE/euclid.dmj.1240432192.pdf).

Set $f=\operatorname{arcosh}(u/w)$ on $M$. It is locally Lipschitz, since on the positive set $df=(p/2)E^\flat$ by (1), and it extends continuously by zero. The local derivative bound extends along segments by applying it on the open component intervals where $f>0$. Almost everywhere on the zero set the first and second derivatives of the smooth $u$ vanish, by the density theorem applied to the level set and to the first derivatives. There $Lu=0$ forces $R=0$ and hence $E=0$ and $\operatorname{div}E=0$ almost everywhere. Thus $df=(p/2)E^\flat$ and $\Delta_g f=0$ weakly everywhere, and $f$ is smooth in the interior. Since $u=w\cosh f$, the function $\tanh f$ is $\widehat g$-harmonic by $\operatorname{div}_g(u^2\nabla\tanh f)=0$. Its boundary and end values are zero and $c$.

In Schwarzschild area radius $s$, the unique such potential is $cS$, where $S=\sqrt{1-w^2a/s^p}$. Indeed $s^N S S'$ is constant, and uniqueness follows from the maximum principle. Consequently

$$
u^2=\frac{w^2}{1-c^2S^2},\qquad
r^p=\frac{s^p}{u^2}=s^p+c^2a.
$$

Substitution into $g=u^{-4/p}(S^{-2}ds^2+s^2g_{S^{n-1}})$ gives the metric stated above. The relation $df=(p/2)E^\flat$ makes $E$ radial, and differentiating $f=\operatorname{arctanh}(cS)$ gives flux $ca$ after division by $\omega$. Direct substitution verifies the converse.

## 4. Zero charge and the convex source endpoint

For clarity, when $R\ge0$ is merely integrable and $m=a/2$, strict outer minimization still forces $R=0$. Otherwise take a smooth nonzero compactly supported $0\le F\le R/(2A)$ in the interior. Repeat §2 with $u=w=1$ and with $Z$ solving $-\Delta Z=F$ with zero boundary and end values. Its limiting flux is strictly negative by the same Green identity, now with the ordinary harmonic potential. For small $t>0$ we have

$$
(-\Delta+R/A)(1-tZ)=-tF+(R/A)(1-tZ)\ge0.
$$

The end is now harmonic in the original metric and its scalar curvature remains integrable. The proof of (3) uses [Penrose.md, §2](Penrose.md) directly on the smoothed doubles, so it permits this end. The same perimeter estimate contradicts the strict mass decrease. This proves scalar flatness and makes ordinary smooth Penrose rigidity applicable. The scalar inequality then forces all fields to vanish.

Finally take the vector setting of [Penrose.md, §7](Penrose.md) with the strict horizon and spin assumptions of this note. The sharp infimum there is attained exactly when $Q/a\in K$ and $|Q|<a$. In fact if the nearest point $b_*$ has norm one, the capacity gap excludes equality. If it is zero the preceding zero-charge variation applies since the bound then equals $a/2$. Otherwise use $c=|b_*|$ and project onto $e=b_*/c$. Equality forces the projected field to be the model field by §§1–3, with scalar curvature $Np|E_{\rm proj}|^2$. The original inequality and equality in the orthogonal projection bound then force $E_i=e_i E_{\rm proj}$ for every field. Thus $Q=ab_*$. Conversely the constant vector flux model attains the bound for the stated data.
