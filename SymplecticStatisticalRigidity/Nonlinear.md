# Local and global statistical tests for symplectic maps

This answers the transformation question in [Dinov, Problem 4.11](https://arxiv.org/html/2607.07851v1#S4.SS4). The issue is whether a test uses the rescaled covariance of localized states or the covariance of the entire pushed-forward state. The two interpretations give different answers for nonlinear maps.

Use $2n$ real coordinates ordered in pairs $z_j=(q_j,p_j)$, with $J=\bigoplus_j\begin{pmatrix}0&1\\-1&0\end{pmatrix}$, and write $J_j(z)=\|z_j\|^2/2$ for the actions. For $\Sigma\succ0$, let $u_j(\Sigma)=\sqrt{\det\Sigma_{jj}}$, and let $\nu_{\min}(\Sigma)$ be the smallest symplectic eigenvalue. The capacity scale of the covariance ellipsoid is $\pi\nu_{\min}(\Sigma)$.

## The local nonlinear test

Let $f: \mathbb R^{2n}\to\mathbb R^{2n}$ be a $C^1$ diffeomorphism. For each point $x$, choose bounded centered reference probes $Z$ of specified covariance $\Sigma\succ0$. One may use linear images of a suitably normalized uniform ball. Then
$$
 \lim_{\epsilon\downarrow0}\epsilon^{-2}\operatorname{Cov}\bigl(f(x+\epsilon Z)\bigr)
       = Df(x)\Sigma Df(x)^{\mathsf T}.
$$
Indeed the scaled, translated observations converge uniformly on the support to $Df(x)Z$; their first and second moments converge, including the subtraction of the mean in the covariance.

**Local classification.** Preserving just the limiting smallest symplectic eigenvalue for all such probes is equivalent to
$$
                         f^*\omega=\sigma\omega,\qquad \sigma\in\{1,-1\}.
$$
It is also equivalent to preserving the limiting full symplectic spectrum. For a volume-preserving diffeomorphism, the three fixed SPD profiles in the [finite test theorem](Preservers.md), placed at each point, suffice. Apply the linear preserver theorem at each derivative. The sign is locally constant because the derivative is continuous and $J\ne0$; on the connected domain it is constant. The converse follows by the same limiting identity and symplectic congruence. Static capacity and spectrum have no sensitivity to this common sign. If the map preserves orientation and $n$ is odd, the sign is plus since $\det S=\sigma^n$ for $S^{\mathsf T}JS=\sigma J$. For general $n$, one calibrated signed bracket, or the [oriented lag test](Directional.md), selects the plus sign.

This establishes the sufficiency of (ii) in the local version of Problem 4.11, with the same preserver class as (iii). The word “weakest” is relative to the posed candidates and the data model. Without a definition of which tests count and how to order them there is no absolute weakest statistic. The pointwise test is related to the classical characterization by capacities of actual images of small ellipsoids. The statistical argument uses covariances and a limit of shrinking probes. [Hofer–Zehnder](https://wikis.mit.edu/confluence/download/attachments/83653519/3034801033InvariantsB.pdf?api=v2#page=79)

## The global Gaussian test forces an affine map

**Theorem.** Suppose $f$ is a global $C^1$ diffeomorphism, with finite second moments for the images of the nonsingular Gaussians in the test. If
$$
 \nu_{\min}\bigl(\operatorname{Cov}(f(X))\bigr)
             =\nu_{\min}\bigl(\operatorname{Cov}(X)\bigr)
 \qquad\text{for every nonsingular Gaussian }X
$$
with arbitrary center and covariance, then $f(x)=b+Sx$ with $S^{\mathsf T}JS=\pm J$. Conversely all such maps satisfy the identity and preserve the whole symplectic spectrum. The assumption of volume preservation is unnecessary here. Thus global exact preservation in (ii) and (iii) has the same class, already on nonsingular Gaussian probes.

To prove this, fix an affine hyperplane $H$, let $X_0$ be a Gaussian with full support on $H$, and let $X_\epsilon=X_0+\epsilon Gv$ where $v$ is a unit normal and $G$ an independent standard Gaussian. The covariance of $X_\epsilon$ tends to a singular covariance, so its $\nu_{\min}$ tends to zero. This follows from the continuous square root on positive semidefinite matrices and the smallest singular value of $\Sigma^{1/2}J\Sigma^{1/2}$, which is zero exactly at singular $\Sigma$. For SPD $\Sigma$, this singular value is also at least $\lambda_{\min}(\Sigma)$, by the inverse of the same product.

If $f(H)$ affinely spans the whole ambient space, every nonzero linear functional has nonconstant value on $f(X_0)$, because $X_0$ has full support on $H$ and $f$ is continuous. Since the preserved $\nu_{\min}$ tends to zero, take a sequence of unit directions $a_\epsilon$ along which $\operatorname{Var}(a_\epsilon^{\mathsf T} f(X_\epsilon))\to0$. Pass to a convergent subsequence $a_\epsilon\to a$, and use independent copies indicated by primes. Under the preceding coupling and its independent copy, Fatou's lemma gives
$$
 0=\liminf_\epsilon\frac12\mathbb E\bigl[(a_\epsilon^{\mathsf T}
                   (f(X_\epsilon)-f(X_\epsilon')))^2\bigr]
   \ \ge\ \frac12\mathbb E\bigl[(a^{\mathsf T}(f(X_0)-f(X_0')))^2\bigr]>0.
$$
The last expectation may be infinite, which causes no problem. This contradiction gives $f(H)$ in a proper affine subspace. Its differential along $H$ has rank $2n-1$, so that subspace is a hyperplane. The image is relatively open there by the inverse function theorem and relatively closed by the global homeomorphism. Therefore it is the whole hyperplane.

Affine subspaces are intersections of hyperplanes, and a bijection commutes with such intersections. The differential of $f$ and of $f^{-1}$ shows dimensions are preserved. In particular $f$ sends lines onto lines and affine planes onto affine planes. Translate so that $f(0)=0$. Parallel coplanar lines stay parallel since their images are disjoint coplanar lines. Hence the parallelogram construction gives $f(x+y)=f(x)+f(y)$ for linearly independent $x,y$. Extend to dependent pairs by continuity, then use continuity and additivity to get real linearity. The linear minimum-spectrum preserver theorem finishes the proof.

**One-sided robustness.** Suppose instead that the ratio of output to input $\nu_{\min}$ is bounded above by a finite constant over all Gaussian probes. The same hyperplane argument gives affinity because it only uses convergence of output $\nu_{\min}$ to zero. Applying the [one-sided ellipsoid distortion theorem](Preservers.md) to the resulting linear inverse gives $S^{\mathsf T}JS=cJ$ for some nonzero real $c$. Conversely such an affine transformation multiplies all $\nu_j$ by $|c|$. Under volume preservation $|c|=1$.

**A single Gaussian center suffices under volume preservation.** Suppose the preceding one-sided bound holds for every covariance at one fixed Gaussian center, which can be translated to $0$. The same argument gives $f(H)=f(0)+Df(0)H$ for every hyperplane through $0$. Put $g=Df(0)^{-1}(f-f(0))$. Intersecting these hyperplanes shows that $g(x)=\phi(x)x$ for $x\ne0$, where $\phi(x)>0$ by continuity along each ray and $Dg(0)=I$. The volume relation is
$$
    1=\det Dg=\phi^{\,d-1}(\phi+x\cdot\nabla\phi),\qquad d=2n .
$$
For every unit vector $v$, it gives $\frac{d}{dr}(r\phi(rv))^d=d r^{d-1}$ for $r>0$. The limit at zero gives $\phi(rv)=1$. Thus $f$ is affine, and the one-sided ellipsoid theorem yields exactly the symplectic or antisymplectic linear parts. All probes in this argument are nonsingular Gaussians at the single fixed center.

A nonlinear Hamiltonian shear illustrates the distinction. Set $q_1'=q_1$, $p_1'=p_1+q_1^2$, and leave the other pairs fixed. For a Gaussian with first block $I_2$ and other blocks $4I_2$, the new first covariance block is $\operatorname{diag}(1,3)$. The minimum increases from $1$ to $\sqrt3$. The same map passes every local limiting test because it is symplectic.

## Exact classification of labeled equilibrium uncertainty

Take precisely the centered equilibrium Gaussian family with precision $\bigoplus_j t_j I_2$, all $t_j>0$. Let $f$ be a volume-preserving $C^1$ diffeomorphism in the sense $|\det Df|=1$, of either fixed orientation. The following condition is equivalent to the displayed normal form:
$$
 \begin{split}
 &u_j(\operatorname{Cov}f(X_t))=t_j^{-1}
                   \quad\text{for every }j\text{ and every }t,\\
 & f(z)=b+L h(z),\quad L=\bigoplus_j L_j,\quad
     L_j\succ0,\quad\det L_j=1,\quad
     J_j(h(z))=J_j(z)\text{ for every }j.
 \end{split}
$$
Here $h$ must be a volume-preserving diffeomorphism. In particular, it preserves each centered equilibrium Gaussian law. This is an exact classification of the maps satisfying the test. The set need not be called an invariance group unless the class of input laws is itself required to be preserved.

For a fixed $t$, the output law has the same differential entropy as $X_t$. The maximum entropy bound for its covariance $C_t$ gives $\det C_t\ge\prod_j t_j^{-2}$. Fischer's determinant inequality and the prescribed marginal area scales give the reverse bound. Equality forces Gaussian output and block diagonal covariance. These two inequalities and their equality conditions are also the ingredients of [Dinov, Theorem 3.16](https://arxiv.org/html/2607.07851v1#S3.SS4).

Assume the test includes $t=\mathbf 1$. Every resulting Gaussian output has mean $b=f(0)$ because its density has its unique maximum there. At the baseline, let $L=C_{\mathbf 1}^{1/2}$, block positive definite with unit determinants. Set $h=L^{-1}(f-b)$. Equality of densities with volume Jacobian of magnitude one yields $\|h(z)\|=\|z\|$, so $O=Dh(0)$ is orthogonal. For each tested precision $T_t=\bigoplus t_j I_2$, the output precision for $h(X_t)$ is $O T_t O^{\mathsf T}$. To see this, the output quadratic evaluated at $h(z)$ equals $z^{\mathsf T}T_t z$ by density equality at their maxima, and comparison of the coefficients along $z=\epsilon x$ gives the claimed precision. The matrix is block diagonal and its $j$-th determinant is $t_j^2$.

For one tested vector $t$ with distinct entries, each output block has eigenvalues $a_j,b_j$ chosen from the multiset of the $t_i$ repeated twice. Since $\log t_j=(\log a_j+\log b_j)/2$,
$$
 \sum_j(\log t_j)^2
     =\frac12\sum_j\bigl((\log a_j)^2+(\log b_j)^2\bigr)
$$
forces equality in the convex square inequality separately in every block. Hence $a_j=b_j=t_j$, and $O$ preserves the canonical labeled planes. In particular for every tested $t$, $h$ preserves $\sum_j t_j J_j(z)$ exactly. If the tested inverse-temperature vectors span $\mathbb R^n$, it preserves each action. The converse follows because the input Gaussian densities depend only on the actions and $h$ preserves volume.

Thus $n$ explicitly chosen centered probes suffice, for instance the rows $(a_1^\ell,\ldots,a_n^\ell)$ for $0\le\ell<n$ and distinct positive $a_i$. For $n\ge2$ the rows include the baseline and one distinct row, and are linearly independent by Vandermonde. For $n=1$ the baseline alone gives preservation of its only action. Conversely fewer than $n$ such probes cannot force all individual actions for nonlinear maps when $n\ge2$. If the rows span a proper subspace, choose a nonzero $w$ in their common kernel. In action-angle coordinates, with a smooth function $\psi(J,\theta)$ supported away from the coordinate axes and with compact action support, put
$$
  X=(\partial_{\theta_k}\psi)\, w\cdot\partial_J
        -(w\cdot\nabla_J\psi)\partial_{\theta_k}.
$$
This field is divergence-free, preserves every tested linear action combination, and moves an individual action where $\partial_{\theta_k}\psi\ne0$ and the corresponding component of $w$ is nonzero. It extends smoothly by zero to all of phase space. A small nonzero flow time gives a global volume-preserving map that preserves the tested Gaussian laws. If it preserved all labeled uncertainties it would have the proved normal form. Since it is the identity near zero, that form would force $b=0$ and $L=I$ by the baseline covariance, hence preservation of all actions, a contradiction.

The case $f$ affine reduces to the block-diagonal, unit-area conclusion in [Directional.md](Directional.md), since in the proved form a linear action-preserving map is block orthogonal. For a finite unlabeled output family the corresponding statement allows permutations of planes, with the same permutation at every probe as soon as the baseline and a distinct row are included.

### Symplectic content of the equilibrium test

On the open set where all actions are positive, write $h(J,\theta)=(J,g_J(\theta))$. The volume condition is $|\det D_\theta g_J|=1$ in action-angle coordinates. The symplectic member of this class has $g_J(\theta)=\theta+\alpha(J)$ and symmetric derivative $D_J\alpha$, as follows by pulling back $\sum_j dJ_j\wedge d\theta_j$. For an antisymplectic member the angle term is $-\theta$ with the same symmetry requirement. The torus-valued $\alpha$ lifts over the simply connected positive action cone, so the derivative statement is unambiguous.

For $n\ge2$, the smooth phase shear $\theta_1\mapsto\theta_1+J_2$ has volume Jacobian one and preserves every action. It fails the derivative symmetry, so it passes (i) while failing either symplectic sign. It extends smoothly across the axes by writing it as rotation of $z_1$ through angle $J_2$. Conversely the linear canonical shear $q_1'=q_1+q_2,\ p_2'=p_2-p_1$, with $p_1,q_2$ and all other coordinates fixed, changes $u_1$ from $s_1$ to $\sqrt{s_1(s_1+s_2)}$ on independent isotropic blocks $s_j I_2$. Thus even a linear symplectic map can violate (i). The equilibrium test and the capacity/spectrum preserver tests are incomparable.
