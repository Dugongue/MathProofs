# Prescribing every optimal friction in underdamped Langevin dynamics

Given any $k$ distinct positive numbers, there is a Gaussian equilibrium in dimension $k+1$ and a single rank-two quadratic position observable whose asymptotic variance attains its global minimum at exactly those frictions. After an orthogonal change of coordinates and rescaling the observable, one can always use $x_0 x_1$.

We prove this by characterizing the finite atomic profiles of the variance. Each atom costs at most one additional coordinate in the construction. The number of atoms bounds the number of distinct global minima, and equality determines the entire profile up to scale. We also give a forward theorem on complete manifolds. The variance divided by the friction is a Stieltjes function of the squared friction, with total measure determined by an overdamped Poisson equation.

The Gaussian construction and the extremal argument in Sections 1–3 are self-contained. Section 4 uses the analytic results of Ye, Wang and Zhang cited below.

## 1. The variance profile

Let $M$ be a real symmetric positive definite matrix. At friction $z>0$ consider the stationary system

$$
 dX=V\,dt,\qquad dV=-MX\,dt-zV\,dt+\sqrt{2z}\,dW.
$$

Here $W$ is standard Brownian motion. The equilibrium law $\mu$ has independent Gaussian position and velocity with covariances $M^{-1}$ and $I$. For a centered real observable $f$ of position set

$$
 H_f(z)=\frac{\sigma_f^2(z)}{2}
 =\lim_{T\to\infty}\frac{1}{2T}
 \mathbb E_\mu\left(\int_0^T f(X_t)\,dt\right)^2.
$$

Write $L_z=\mathcal A-zN$, where $\mathcal A=v\cdot\nabla_x-Mx\cdot\nabla_v$ and $N=-\Delta_v+v\cdot\nabla_v$. Whenever a polynomial $\phi$ satisfies $-L_z\phi=f$, Itô's formula gives

$$
 H_f(z)=z\|\nabla_v\phi\|_2^2=\langle f,\phi\rangle_\mu.
$$

Indeed, the integrated observable is a martingale of second moment $2zT\|\nabla_v\phi\|_2^2$ plus an endpoint difference bounded in $L^2$ uniformly in $T$. The second equality follows by integration by parts, since $\mathcal A$ is skew and $N=\nabla_v^*\nabla_v$.

**Theorem 1.** Let $t_1,\ldots,t_r$ be distinct nonnegative real numbers, $r\ge1$, and let $A,B_1,\ldots,B_r$ be strictly positive. There is a diagonal $M$ in dimension $r+1$ and a homogeneous rank-two quadratic $f$ such that

$$
 H_f(z)=Az+\sum_{j=1}^r B_j\frac{z}{z^2+t_j}. \tag{1}
$$

In particular, both the locations and the masses of the atoms are free, independently of the positive slope $A$.

**Proof.** First take two independent coordinates $x,y$ with stiffnesses $m,n>0$ and velocities $v,w$. Put $s=m+n$, $d=m-n$, $c=\sqrt{mn}$ and $g=cxy$. For the Poisson equation use

$$
 \phi=\frac{c}{s}(zxy+vy+xw)+Cvw+Dvy+Exw+Fxy.
$$

Applying $-L_z$ to the first term gives $g-2cvw/s$. Applying it to the remaining terms gives coefficients

$$
 \begin{array}{c|cccc}
 &vw&vy&xw&xy\\ \hline
 &2zC-D-E&nC+zD-F&mC+zE-F&mD+nE
 \end{array}
$$

so we take

$$
 C=\frac{c}{s}\frac{z}{z^2+d^2/(2s)},\qquad
 D=\frac{ndC}{zs},\qquad E=-\frac{mdC}{zs},\qquad
 F=\frac{2mnC}{s}.
$$

The four coefficients are then $2c/s,0,0,0$. Only the $xy$ terms contribute to the inner product with $g$, and $\|g\|_2=1$. Thus

$$
 H_g(z)=\frac{z}{s}+\frac{F}{c}
 =\frac{z}{s}+\frac{2mn}{s^2}\frac{z}{z^2+d^2/(2s)}. \tag{2}
$$

For all $r$ pairs share the same first coordinate $x_0$ of stiffness $m$. For coordinate $x_j$ choose

$$
 n_j=m+t_j+\sqrt{4mt_j+t_j^2},\qquad s_j=m+n_j.
$$

Then $(m-n_j)^2=2t_js_j$. Set $g_j=\sqrt{mn_j}\,x_0x_j$ and

$$
 f=\sum_{j=1}^r q_jg_j,\qquad q_j^2=\frac{B_j s_j^2}{2mn_j}.
$$

The Poisson solutions add linearly. Each mixed inner product $\langle g_i,\phi_j\rangle$ vanishes for $i\ne j$ by flipping the signs of position and velocity in coordinate $i$. By (2) the atomic terms are exactly the ones in (1), while the slope is

$$
 \sum_j\frac{q_j^2}{s_j}
 =\frac12\sum_j B_j\left(\frac1m+\frac1{n_j}\right).
$$

As $m$ increases from zero to infinity this is continuous and strictly decreasing from infinity to zero. Select the unique $m$ giving $A$. The two nonzero linear factors of $f$ have orthogonal coefficient vectors, so its symmetric matrix has rank two. This proves the theorem.

### Joint profiles

There is also an exact matrix version if linear terms are allowed. For a vector of centered observables define $H(z)$ by $u^\top H(z)u=H_{u^\top f}(z)$. For any positive definite real symmetric $A$ and positive semidefinite real symmetric $B_j$ of the same size, the matrix on the right side of (1) is realizable. No commutativity is needed.

Indeed write $B_j=\sum_\ell b_{j\ell}b_{j\ell}^\top$ with one column per unit of rank. Give each column a separate companion coordinate of stiffness $n_j$ and use the same $x_0$ as above. Multiply its normalized product $g_{j\ell}$ by the vector $s_j b_{j\ell}/\sqrt{2mn_j}$. Orthogonality by sign changes gives the desired matrix atoms and slope

$$
A_m=\tfrac12\sum_j (m^{-1}+n_j^{-1})B_j.
$$

For large $m$ this tends to zero, so $A-A_m$ is positive definite. Factor the difference as $CC^\top$ and add $C$ times a vector of independent unit-stiffness positions on fresh coordinates. These contribute exactly $zCC^\top$ because $-L_z(zx+v)=x$ at unit stiffness. This gives a common equilibrium for the full matrix profile.

## 2. Arbitrary optimal frictions

**Theorem 2.** Fix distinct $a_1,\ldots,a_k>0$, with $k\ge1$. Define

$$
 P(z)=\prod_{j=1}^k(z+a_j)^2,\qquad
 H(z)=\frac{P(z)+P(-z)}{P(z)-P(-z)}. \tag{3}
$$

Then $H$ occurs as $H_f$ in Theorem 1 with exactly $k$ atoms. Its global minimum on $(0,\infty)$ is $1$ and its minimizers are precisely the $a_j$.

**Proof.** For positive $z$, each $|z-a_j|<z+a_j$, so $0\le P(-z)<P(z)$. The identity

$$
 H(z)-1=\frac{2P(-z)}{P(z)-P(-z)}
$$

proves the minimum assertion. To realize the profile, we check the signs in its partial fraction expansion. For $\omega\ge0$ put

$$
 \theta(\omega)=2\sum_{j=1}^k\arctan(\omega/a_j).
$$

Then $P(i\omega)=|P(i\omega)|e^{i\theta(\omega)}$ and $H(i\omega)=-i\cot\theta(\omega)$ away from poles. The angle increases from zero to the limit $k\pi$ with positive derivative. For $0\le j<k$ let $\omega_j$ solve $\theta(\omega_j)=j\pi$. There is one simple pole at zero and pairs of simple poles at $\pm i\omega_j$ for $1\le j<k$. These exhaust the denominator of degree $2k-1$. The residue at $i\omega_j$ is $1/\theta'(\omega_j)$, as follows by multiplying by $i(\omega-\omega_j)$ and taking the limit. The negative imaginary poles have the same real residues.

The polynomial part is odd, and the leading terms of (3) give

$$
 H(z)=\frac{z}{2\sum_j a_j}
 +\frac{1}{\theta'(0)z}
 +\sum_{j=1}^{k-1}\frac{2}{\theta'(\omega_j)}
 \frac{z}{z^2+\omega_j^2}.
$$

Now apply Theorem 1. An orthogonal change of coordinates preserves the isotropic noise and scalar friction. It takes the two orthogonal factors of $f$ to multiples of $x_0,x_1$. Removing the scalar multiple changes only the vertical scale of $H_f$.

## 3. Sharpness and uniqueness

**Theorem 3.** A profile (1) with $r$ atoms has at most $r$ distinct global minimizers on $(0,\infty)$. If it has exactly $r$, then division by its minimum gives (3) for those minimizers.

**Proof.** Without an atom at zero the infimum is zero and is unattained. Otherwise the profile diverges at both ends. Write it as $R(z)/D(z)$ with

$$
 D(z)=z\prod_{t_j>0}(z^2+t_j).
$$

Then $R$ is even of degree $2r$ with leading coefficient $A$ and $D$ is odd of degree $2r-1$. If $b$ is the minimum, every positive minimizer is a root of multiplicity at least two of $R-bD$, since $D>0$ there. This gives the bound. At equality $R-bD=A P(-z)$ with $P$ as in (3), so reflection gives $R+bD=A P(z)$. Adding and subtracting yields the asserted formula.

More generally, prescribe a contact order $2m_j$ at each minimizer, with $m_j$ a positive integer. Replace the exponent $2$ in each factor of $P$ by $2m_j$ and the corresponding angle term by $2m_j\arctan(\omega/a_j)$. The angle now increases to $\pi\sum_j m_j$, the leading slope is $1/(2\sum_j m_j a_j)$ and the same residue proof gives exactly $\sum_j m_j$ atoms. The identity for $H-1$ gives exactly the requested orders. The multiplicity argument shows this atom count is minimal and the normalized profile at equality is unique.

The count is in atoms of (1). It makes no assertion of minimal ambient dimension.

## 4. A Stieltjes law on complete manifolds

Let $\mathcal X$ be a complete connected oriented Riemannian manifold without boundary and let $U$ be smooth, bounded below, with $e^{-U}$ integrable. Suppose $\mathrm{Ric}+\nabla^2U\ge-Kg$ for some $K\ge0$ and the probability measure $\bar\mu\propto e^{-U}\,d\mathrm{vol}$ satisfies a Poincaré inequality. On the tangent bundle let $\mu$ have base law $\bar\mu$ and standard Gaussian velocity in each tangent space. Use the stationary Langevin process with generator $L_z=\mathcal A-zN$, where $\mathcal A$ differentiates along $\dot x=v$, $\nabla_t v=-\nabla U$, and $N$ is the positive Gaussian number operator in the velocity fibre. Set $\bar L=\Delta-\nabla U\cdot\nabla$.

**Theorem 4.** For every centered real $f\in L^2(\bar\mu)$ let $u$ be the centered solution of $-\bar L u=f$. There is a unique finite positive Borel measure $\nu_f$ on $[0,\infty)$ such that

$$
 \frac{H_f(z)}{z}
 =\|\nabla u\|_2^2+\int_{[0,\infty)}\frac{d\nu_f(t)}{z^2+t},
 \qquad
 \nu_f([0,\infty))=\|\nabla^2 u\|_2^2. \tag{4}
$$

The Hessian norm uses the Hilbert–Schmidt metric. In particular $s\mapsto H_f(\sqrt s)/\sqrt s$ is completely monotone by differentiation under the integral, and

$$
 H_f(z)=z\|\nabla u\|_2^2+z^{-1}\|\nabla^2u\|_2^2+o(z^{-1})
 \qquad(z\to\infty).
$$

For nonzero $f$ the slope is positive. Hence Theorem 1 realizes every possible profile in (4) with nonzero finite atomic measure of finite support. The zero measure with positive slope is realized by rescaling a linear observable in one Gaussian coordinate, since $-L_z(zx+v)=mx$ for stiffness $m$.

**Analytic inputs.** We use the $L^2$ decay and Poisson results of Ye, Wang and Zhang [1, Theorems 1–2 and the supporting generator-domain and position Poisson lemmas]. They imply that $\phi_z=(-L_z)^{-1} f$ exists on the centered subspace, belongs to the generator domain and satisfies $H_f(z)=z\|\nabla_v\phi_z\|_2^2$. Indeed the integral of the stationary covariance converges by decay, giving $\langle f,\phi_z\rangle$ and then the energy identity. Smooth compactly supported functions are a core for $L_z$ and for the self-adjoint position operator $\bar L$. In the graph norm of $\bar L$, both the gradient and the Hessian converge in $L^2$ by integration by parts and the integrated Bochner bound

$$
 \|\nabla^2 u\|_2^2\le\|\bar L u\|_2^2+K\|\nabla u\|_2^2.
$$

**Proof of (4).** First take $u$ smooth and compactly supported, up to a constant. Put

$$
 b=\mathcal A u=\langle v,\nabla u\rangle,\qquad
 h=\mathcal A b+f=\nabla^2u(v,v)-\Delta u,\qquad
 k=h/2,\qquad a=\nabla_v k.
$$

Thus $Nb=b$, $Nk=h$ and $\|a\|_2^2=\|\nabla^2u\|_2^2$ by Gaussian covariance. Polynomial velocity test functions here with compact position support belong to the generator domain by smooth radial velocity cutoffs and Gaussian tails. Constants belong by stationarity and preservation of constants. Set

$$
 \psi_z=\phi_z-zu-b,\qquad y_z=\nabla_v\psi_z.
$$

Since $-L_z\psi_z=h$, testing against $u$ gives $\langle\psi_z,b\rangle=\langle h,u\rangle=0$ by the zero fibre mean of $h$. Consequently $\langle y_z,\nabla_v b\rangle=0$ and

$$
 H_f(z)/z=\|\nabla u\|_2^2+\|y_z\|_2^2. \tag{5}
$$

Keep the full family of inner products in the two-friction identity from the proof of [1, Theorem 3]. For $z,w>0$,

$$
 (z+w)\langle y_z,y_w\rangle
 =\langle h,\psi_z+\psi_w\rangle
 =\langle a,y_z+y_w\rangle. \tag{6}
$$

Indeed pair the two equations with the opposite solutions and add. The skew terms cancel on the core, and graph approximation passes this identity to the two domains because the energy identity controls velocity gradients. The last equality uses $Nk=h$. In particular $z\|y_z\|_2^2=\langle a,y_z\rangle$.

For general centered $f$, approximate $u$ in the position graph norm and take $f_n=-\bar L u_n$. At each fixed $z$ the gradients of the kinetic Poisson solutions converge by the bounded inverse and the energy identity. Thus $y_z$ and $a$ converge in $L^2$, and (5)–(6) hold in the limit. We will also need

$$
 \lim_{z\to\infty}z^2\|y_z\|_2^2=\|a\|_2^2. \tag{7}
$$

For the smooth compactly supported case, test the equation for $\psi_z$ against $k$ to get

$$
 \|a\|_2^2=z^2\|y_z\|_2^2+\langle\psi_z,\mathcal A k\rangle.
$$

Since $\mathcal A k$ is odd in velocity, fibrewise Gaussian Poincaré bounds the last term in absolute value by $\|y_z\|_2\|\mathcal A k\|_2\le\|a\|_2\|\mathcal A k\|_2/z$. For the general case, applying (6) to differences gives $z\|y_z-y_{z,n}\|_2\le\|a-a_n\|_2$ uniformly in $z$. This proves (7) by approximation.

Fix any finite selection of rates and project orthogonally by $Q$ onto the real span of the corresponding $y_z$. The prescription

$$
 T y_z=Qa-zy_z
$$

defines a skew operator on this finite-dimensional space. In fact (6) gives $\langle Ty_z,y_w\rangle=-\langle y_z,Ty_w\rangle$ on generators. The proposed image of every linear relation is therefore orthogonal to the span and lies in it, so the prescription is well-defined. It follows that at all the selected rates

$$
 \|y_z\|_2^2=\|(zI+T)^{-1}Qa\|_2^2
 =\langle Qa,(z^2I-T^2)^{-1}Qa\rangle.
$$

By the spectral theorem for $-T^2\ge0$, this is a Stieltjes integral with a positive atomic measure of mass $\|Qa\|_2^2\le\|a\|_2^2$. On the compact space $[0,\infty]$ the positive measures with this upper bound on mass form a weak-star compact set. Matching any one rate is a closed condition, since its kernel extends continuously by zero at infinity. The finite intersection property gives a measure matching all rates. Discard any mass at infinity. Multiplying by $z^2$ and using monotone convergence and (7) gives exactly the mass in (4). Finally, derivatives at $z^2=1$ determine the integrals of $(1+t)^{-j}$ for every integer $j\ge1$. Together with the total mass, polynomial approximation in $(1+t)^{-1}$ proves uniqueness. This completes the proof.

## Context and references

Ye, Wang and Zhang prove monotonicity under two normalizations of the worst-case variance and discuss the choice of friction. Formula (4) concerns individual observables. Taking a supremum over observables need not preserve a Stieltjes representation. The examples above address the scalar friction for a fixed observable. The distinct problem of optimizing a friction matrix is studied in [2]. Spectral representations for varying the strength of an irreversible perturbation of an overdamped diffusion appear in [3].

1. Xuda Ye, Yuliang Wang and Zhihan Zhang, [Asymptotic Variance and Quantitative Central Limit Theorem for Underdamped Langevin Dynamics on Riemannian Manifolds](https://arxiv.org/abs/2611.40263).
2. Martin Chak, Nikolas Kantas, Tony Lelièvre and Grigorios A. Pavliotis, [Optimal friction matrix for underdamped Langevin sampling](https://arxiv.org/abs/2112.06844).
3. A. B. Duncan, T. Lelièvre and G. A. Pavliotis, [Variance Reduction using Nonreversible Langevin Samplers](https://arxiv.org/abs/1506.04934).
