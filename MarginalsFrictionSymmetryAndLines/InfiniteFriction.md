# Exactly which frictions can all be optimal?

For a stationary Gaussian Langevin system of the form in Section 1, the set of all positive frictions minimizing the asymptotic variance of a fixed position observable must have finite sum. Conversely **every nonempty summable set occurs**, with any prescribed even orders of contact for which the sum counted with half-multiplicity stays finite. The construction uses a single product of two independent Gaussian linear observables in a finite or countable family of harmonic oscillators. Their stiffnesses stay bounded above and away from zero.

We give the exact criterion even when the minimum and the first two terms of the large-friction expansion are prescribed. At one endpoint the entire profile is unique. For an infinite set, this extremal profile cannot occur in any finite-dimensional harmonic system, even with an arbitrary square-integrable position observable. The distinction follows from a characterization of bounded Hermite degree by compact support of a positive measure.

## 1. The setting and the inverse theorem

Take independent stationary oscillators of stiffnesses $0<\ell\le\lambda_i\le L<\infty$, indexed by a finite or countable set. With friction $z>0$ their equations are

$$
 dX_i=V_i\,dt,\qquad
 dV_i=-\lambda_i X_i\,dt-zV_i\,dt+\sqrt{2z}\,dW_i.
$$

The Brownian motions are independent. The stationary law is the product law under which all $\sqrt{\lambda_i} X_i,V_i$ are independent standard normals. In the countable case we use the product probability space, with no assertion that the sequence of velocities belongs to $\ell^2$. A centered nonzero real position observable $f\in L^2$ has profile

$$
 H(z)=\lim_{T\to\infty}\frac1{2T}
 \mathbb E\left(\int_0^T f(X(t))\,dt\right)^2.
$$

The factor $1/2$ makes $H$ the one-sided covariance integral. Section 4 proves that every such profile belongs to the following class, in which the inverse question also has an exact answer.

$$
 H(z)=Az+\int_{[0,\infty)}\frac{z}{z^2+t}\,d\nu(t),\qquad
 A>0,\qquad M=\nu([0,\infty))<\infty,\qquad \nu\ge0. \tag{1}
$$

In particular $H(x)=Ax+M/x+o(1/x)$ as $x\to+\infty$ by dominated convergence. The measure is unique. Differentiation of $H(\sqrt s)/\sqrt s-A$ at $s=1$ recovers all the moments of $(1+t)^{-1}$ of positive integer order. Together with $M$, they determine the measure by polynomial approximation on $[0,1]$.

**Theorem 1.** Fix a nonempty set $E\subset(0,\infty)$, positive integers $m_a$ for $a\in E$, and numbers $A,b>0$, $M\ge0$. We ask for the exact minimum $b$, attained precisely on $E$, with $H-b$ vanishing to order exactly $2m_a$ at each $a$. Define

$$
 S=\sum_{a\in E}m_a a,\qquad S_3=\sum_{a\in E}m_a a^3,\qquad D=b/A.
$$

There is such a profile (1) with the specified $A,M$ if and only if $S<\infty$ and, writing $d=D-2S$, one of the following holds.

* **Equality case.** $d=0$ and $M=A(D^2/3-2S_3/(3D))$.
* **Strict case.** $d>0$ and $M>A(D^2/3-2S_3/(3D)-d^3/(12D))$.

Exactly the same criterion holds for the Gaussian systems above, allowing the stiffnesses to be chosen. In every admissible case the observable can be taken to be a rank-two homogeneous quadratic, meaning the product of two nonzero orthogonal linear forms in the standardized Gaussian coordinates, with square-summable coefficients. A finite set requires only finitely many coordinates.

In the equality case the unique profile is

$$
 H(z)=b\frac{1+B(z)}{1-B(z)},\qquad
 B(z)=\prod_{a\in E}\left(\frac{z-a}{z+a}\right)^{2m_a}. \tag{2}
$$

Thus $2A\sum_a m_a a\le b$ is sharp. Without prescribing $A,b,M$, summability alone suffices by taking $D=2S$. The mass then is positive since $S_3\le S^3$. If the minimum is unattained the set is empty, as happens for a linear observable. Analyticity and growth at infinity ensure that every attained minimum has a finite even order.

## 2. Sharp restrictions from a half-plane map

Each kernel in (1) is the average of $1/(z+i\sqrt t)$ and $1/(z-i\sqrt t)$. Thus $H$ is holomorphic with positive real part on the right half-plane. The transform

$$
 F(z)=\frac{H(z)-b}{H(z)+b}
$$

takes values in the open unit disk. On the positive real line $0\le F(x)<1$, and its zeros there are exactly the prescribed contacts. At infinity on that line,

$$
 \log F(x)=-\frac{2D}{x}
 +\frac{2}{x^3}\left(\frac{DM}{A}-\frac{D^3}{3}\right)+o(x^{-3}). \tag{3}
$$

This follows by expanding $\log(1-b/H)-\log(1+b/H)$.

Dividing out any finite collection of factors in (2) preserves the upper bound one on the modulus. Indeed the map $(z-a)/(z+a)$ takes the half-plane onto the disk sending $a$ to zero, so this follows by successive applications of Schwarz's lemma. For a finite subset $J\subset E$, comparison of the $1/x$ terms of the logarithms gives $2\sum_{a\in J}m_a a\le D$. This proves summability, hence countability. The product in (2) converges locally uniformly, with no extra zeros, since on any compact subset the factors before exponentiation differ from one by $O(a)$ for small $a$. The quotient $G=F/B$, with removable singularities filled in, satisfies $|G|\le1$ and $G(x)>0$ for all $x>0$ by exact contact orders. Expanding the product at infinity gives

$$
 \log G(x)=-2d/x+2C/x^3+o(x^{-3}),\qquad
 C=DM/A-D^3/3+2S_3/3. \tag{4}
$$

Indeed the first two terms of $\log B(x)$ are $-4S/x-4S_3/(3x^3)$, with a summable Taylor remainder since the $a$ are bounded and $S<\infty$.

If $G$ is constant it equals one by (4), and $d=C=0$, giving (2) and the equality case. Otherwise $K=(1+G)/(1-G)$ maps the right half-plane into itself and $K(x)>1$ on its positive axis. We use the half-plane Schwarz–Pick inequality

$$
 \frac{\operatorname{Re}K(z)\,K(y)}
 {|K(z)+K(y)|^2}
 \ge \frac{(\operatorname{Re}z)y}{|z+y|^2}
 \qquad(y>0), \tag{5}
$$

obtained by applying Schwarz's lemma after moving $y$ and $K(y)$ to zero with disk maps. In particular, on positive arguments $x<y$,

$$
 \frac{x}{y}\le \frac{K(x)}{K(y)}\le\frac{y}{x}.
$$

Hence $K(y)=O(y)$ at infinity, ruling out $d=0$ in (4). For $d>0$, expansion of $K=\coth(-\tfrac12\log G)$ gives

$$
 K(x)=x/d+R/x+o(x^{-1}),\qquad R=d/3+C/d^2.
$$

Multiplying (5) by $y$ and taking $y\to\infty$ yields $\operatorname{Re}K(z)\ge\operatorname{Re}z/d$. Thus $J(z)=K(z)-z/d$ either vanishes identically or has positive real part, since $J$ is real on the positive axis. The first possibility contradicts $K(x)>1$ for small $x$. The same real-axis Schwarz–Pick inequality for $J$ gives $xJ(x)\le yJ(y)$ for $x<y$. Letting $y\to\infty$ proves

$$
 1<K(x)\le x/d+R/x.
$$

At $x=d/2$ this forces $R>d/4$, exactly the strict mass condition of Theorem 1. Strictness matters because equality would give an additional zero of $G$.

## 3. Attaining every admissible triple

In the equality case set $G=1$. In the strict case take

$$
 K(z)=z/d+R/z,\qquad
 G(z)=\frac{K(z)-1}{K(z)+1}
 =\frac{z^2-dz+dR}{z^2+dz+dR}.
$$

Here $R>d/4$ makes $K(x)>1$ for every $x>0$. Set $F=BG$ and $H=b(1+F)/(1-F)$. The product $F$ has modulus less than one on the half-plane and lies in $[0,1)$ on its positive axis. Thus the minima and their orders are correct. Equations (3)–(4) hold in reverse, giving the specified $A,M$ in the expansion of $H$.

### A positive atomic measure

We prove that this construction has representation (1) with bounded, at most countable support. Truncate $B$ to increasing nonempty finite subsets exhausting $E$, retaining $G$. Denote the resulting functions by $F_n,H_n$. Each $H_n$ is a real rational function of positive real part in the right half-plane, odd because $F_n(-z)=1/F_n(z)$. All poles are on the imaginary axis by oddness. They are simple with positive real residues. Indeed, at a pole $i\omega$ of order $q$ with leading coefficient $c$, approach along $i\omega+\rho e^{i\theta}$ with $|\theta|<\pi/2$. Positivity requires $\operatorname{Re}(ce^{-iq\theta})\ge0$ throughout this interval, forcing $q=1$ and $c>0$. By partial fractions, pairing conjugate poles, each $H_n$ has form (1). Its slope $A_n=b/(2S_n+d)$ uses the truncated sum $S_n$, and its total mass $M_n$ is the coefficient of $1/x$ at infinity. By the expansions above with $D_n=2S_n+d$ and $S_{3,n}$ in place of $D,S_3$, these coefficients tend to $A,M$.

All the poles lie in a common bounded interval on the imaginary axis. In fact for $|z|$ sufficiently large the convergent expansions near infinity give $1-F_n(z)=2D_n/z+O(|z|^{-2})$ uniformly in $n$, since $\sum m_a a<\infty$, the $a$ are bounded and $G$ is fixed. The $D_n$ are bounded below by $2S_1>0$. Therefore the atomic measures have a weakly convergent subsequence on a common compact interval. Its limit has mass $M$ and gives (1) by pointwise convergence on the positive axis.

Away from zero the possible support points are $\omega^2$ for $\omega>0$ with $F(i\omega)=1$. Indeed around any other $i\omega$ the products converge locally uniformly in a complex neighborhood, since the only accumulation point of the factors' poles is zero and $G$ has no imaginary pole. A sufficiently small neighborhood then contains no pole of $H_n$ for large $n$. Its corresponding open frequency interval carries zero limiting measure. The possible frequencies are isolated away from zero by analytic continuation and the identity theorem. Including zero gives a countable closed set, so the measure is purely atomic.

### A single Gaussian quadratic observable

Write the nonzero atom masses as $B_j$ at $t_j\ge0$. For a pair of independent coordinates $x,y$ with stiffnesses $m,n$ and velocities $v,w$, set $s=m+n$, $e=m-n$, $c=\sqrt{mn}$ and $g=cxy$. The generator is $\mathcal L_z=v\partial_x+w\partial_y-mx\partial_v-ny\partial_w-zN$, with $N=-\Delta_{v,w}+v\partial_v+w\partial_w$. A solution of $-\mathcal L_z\phi=g$ is

$$
 \phi=\frac c s(zxy+vy+xw)
 +C_0\left(vw+\frac{ne}{zs}vy-\frac{me}{zs}xw+\frac{2mn}{s}xy\right),
 \qquad C_0=\frac c s\frac{z}{z^2+e^2/(2s)} .
$$

Indeed the first term gives $g-2cvw/s$ and the parenthesis gives $(2z+e^2/(zs))vw$. Itô's formula writes the time integral as a bounded-in-$L^2$ endpoint difference plus a martingale of second moment $2zT\|\nabla_{v,w}\phi\|_2^2$. Gaussian integration by parts gives $H_g=z\|\nabla_{v,w}\phi\|_2^2=\langle g,\phi\rangle$. Hence

$$
 H_g(z)=z/s+\frac{2mn}{s^2}\frac{z}{z^2+e^2/(2s)}. \tag{6}
$$

Share the first coordinate $X_0$ of stiffness $m$ across all the pairs. Take

$$
 n_j=m+t_j+\sqrt{4mt_j+t_j^2},\qquad
 q_j^2=\frac{B_j(m+n_j)^2}{2mn_j},\qquad
 f=\sqrt m X_0\sum_j q_j\sqrt{n_j}X_j.
$$

Since $(m-n_j)^2=2t_j(m+n_j)$, (6) gives all the desired atomic terms. The equation for the slope is

$$
 A=\frac12\sum_j B_j(1/m+1/n_j).
$$

The right side is continuous by uniform convergence locally for $m>0$, strictly decreasing from infinity to zero, so it determines $m$. Here $M>0$ since a profile with no mass has no attained minimum. The $n_j$ are bounded above and below by positive constants because the $t_j$ are bounded. Thus $\sum q_j^2<\infty$ and the series defines an $L^2$ Gaussian linear form independent of $X_0$. Distinct pair observables have zero cross-covariances at every time by independence of their unshared coordinates. The covariance bound in Section 4 justifies summing their integrals, proving $H_f=H$. This proves the sufficiency assertion, including finite realization for finite $E$.

## 4. What the support of the measure detects

We now prove the forward assertion used in Theorem 1, together with a restriction on finite-dimensional realization. Hermite degree means total degree in the orthonormal product Hermite expansion in standardized position variables. It may be infinite.

**Theorem 2.** Every Gaussian profile in Section 1 has form (1). Its measure has compact support if and only if $f$ has bounded Hermite degree. For a single normalized Hermite mode of degree $n\ge3$, its measure satisfies

$$
 \frac{\ell^3}{2L^2}\frac{(n-1)(n-2)}{n}
 \le\sup\operatorname{supp}\nu\le 4Ln. \tag{7}
$$

**Corollary.** If $E$ is infinite and $d=0$ in Theorem 1, no finite-dimensional harmonic Langevin system with scalar friction and any real $L^2$ position observable can realize the specified profile. Indeed, uniqueness forces the compactly supported measure constructed in Section 3. In finite dimension bounded Hermite degree means a polynomial. The proof below gives a finite atomic measure for every such polynomial, hence a rational profile, which cannot attain the same minimum at infinitely many points. Orthogonal diagonalization includes all positive definite stiffness matrices. This conclusion concerns the extremal profile. It leaves open the finite-dimensional possibilities when only the set of minima is specified.

### Reduction to single Hermite modes

Write $f=\sum_{\alpha\ne0}c_\alpha f_\alpha$ in the normalized product Hermite basis, each multi-index having finite support. Two different modes have zero covariance at all lags. For one mode the covariance at time $t\ge0$ equals $\prod_i r_i(t)^{\alpha_i}$, where $r_i$ is the normalized position autocorrelation in coordinate $i$. These identities follow by taking coefficients in the expectation of the product of the two Gaussian generating functions $e^{sX-s^2/2}$ and $e^{uY-u^2/2}$, which equals $e^{su\mathbb E(XY)}$ for jointly standard normal variables. Independence gives the product version.

The equation $r_i''+zr_i'+\lambda_i r_i=0$ with $r_i(0)=1$, $r_i'(0)=0$ gives

$$
 r_i(t)=e^{-zt/2}\left(\cosh(\kappa_i t)+\frac z2\frac{\sinh(\kappa_i t)}{\kappa_i}\right),
 \qquad \kappa_i^2=z^2/4-\lambda_i
$$

with the continuous convention at zero. Thus $|r_i(t)|\le1$ and also

$$
 |r_i(t)|\le(1+zt/2)\exp\left[-\left(z/2-\sqrt{\max(z^2/4-\ell,0)}\right)t\right].
$$

For fixed $z>0$ this is an integrable bound uniform in $i$. Each nonconstant mode's covariance is bounded by the same function. By $L^2$ convergence and $\sum c_\alpha^2<\infty$ this proves integrability for $f$. Integrating the covariance against $(1-t/T)_+$ and taking the limit shows that $H_f=\sum c_\alpha^2 H_{f_\alpha}$, and also proves the interchange used in Section 3.

### A finite-dimensional skew operator for each mode

Fix a normalized mode $g=f_\alpha$ of degree $n\ge1$ and restrict to its finitely many coordinates. Let $x,v$ be position and velocity and write

$$
 \mathcal A=v\cdot\nabla_x-\sum_i\lambda_i x_i\partial_{v_i},
 \qquad N=-\Delta_v+v\cdot\nabla_v,
 \qquad \mathcal L_z=\mathcal A-zN.
$$

All inner products below are real Gaussian equilibrium inner products. Then $\mathcal A$ is skew and $N=\nabla_v^*\nabla_v$. Both preserve the finite-dimensional space of polynomials of total degree at most $n$ and its centered subspace. On this centered subspace $-\mathcal L_z$ is invertible. A kernel vector has zero velocity gradient by the energy identity and then zero position gradient by the transport equation. Let $\phi_z$ solve $-\mathcal L_z\phi_z=g$ there. As in (6), $H_g(z)=z\|\nabla_v\phi_z\|_2^2$.

Set $\Lambda=\sum_i\alpha_i\lambda_i$ and $u=g/\Lambda$. The Hermite differential equation gives $-\Delta_xu+\sum_i\lambda_i x_i\partial_{x_i}u=g$. Define

$$
 p=\mathcal A u,\qquad
 h=\mathcal A p+g=\nabla_x^2u(v,v)-\Delta_x u,\qquad
 k=h/2,\qquad a=\nabla_v k.
$$

We have $Np=p$, $Nk=h$, and $\|a\|_2^2=\|\nabla_x^2u\|_2^2$, with the Hilbert–Schmidt norm on the Hessian. For $\psi_z=\phi_z-zu-p$ and $y_z=\nabla_v\psi_z$, the equation is $-\mathcal L_z\psi_z=h$. Testing against any position polynomial $w$ gives $\langle\psi_z,\mathcal A w\rangle=0$ by the zero velocity mean of $h$. For $w=u$ this gives $\langle y_z,\nabla_v p\rangle=0$. Thus

$$
 H_g(z)/z=1/\Lambda+\|y_z\|_2^2. \tag{8}
$$

Here $\|\nabla_xu\|_2^2=1/\Lambda$ by integration by parts. For two frictions $z,w>0$, testing the equations against each other's solutions and adding cancels the skew terms, giving

$$
 (z+w)\langle y_z,y_w\rangle=\langle a,y_z+y_w\rangle. \tag{9}
$$

This is the two-friction identity used by Ye, Wang and Zhang [1, proof of Theorem 3], applied after subtraction of the position solution and its transport.

Let $Q$ be the orthogonal projection onto the span of all $y_z$. It is finite dimensional since these vectors are polynomial fields of bounded degree in finitely many coordinates. The prescription $Ty_z=Qa-zy_z$ defines a skew operator on the span by (9). Indeed the image of any linear relation pairs to zero with every generator by skewness and hence is zero. In particular

$$
 \|y_z\|_2^2=\|(zI+T)^{-1}Qa\|_2^2
 =\langle Qa,(z^2I-T^2)^{-1}Qa\rangle.
$$

The spectral measure of $-T^2$ at $Qa$ therefore gives (1) for $g$, with finite support. In fact $Qa=a$. To see this, (9) implies $z\|y_z\|_2\le\|a\|_2$, and testing against $k$ gives

$$
 \|a\|_2^2=z^2\|y_z\|_2^2+\langle\psi_z,\mathcal A k\rangle.
$$

The last term tends to zero by oddness of $\mathcal A k$ in velocity and the Gaussian Poincaré bound $\|\psi_z-\mathbb E_v\psi_z\|_2\le\|y_z\|_2$, where $\mathbb E_v$ denotes velocity averaging. Since $zy_z\to Qa$ from the resolvent, this proves the assertion. Consequently the total mass is

$$
 \|a\|_2^2=\|\nabla_x^2u\|_2^2
 =\frac{\Lambda^2-\sum_i\alpha_i\lambda_i^2}{\Lambda^2}\le1. \tag{10}
$$

The equality follows from the normalized Hermite derivative $\partial_{x_i} f_\alpha=\sqrt{\alpha_i\lambda_i}\,f_{\alpha-e_i}$ for $\alpha_i>0$. Summing the measures and slopes with weights $c_\alpha^2$ gives (1) for arbitrary $f$, since also $1/\Lambda\le1/\ell$.

### Upper and lower frequency bounds

For the upper bound, write $P_z=\psi_z-\mathbb E_v\psi_z$. By the equations,

$$
 \langle Ty_z,y_w\rangle=-\langle\mathcal A\psi_z,\psi_w\rangle
 =-\langle\mathcal A P_z,P_w\rangle.
$$

The velocity averages may be removed by skewness and orthogonality to transports of position polynomials proved above. For linear combinations $P,R$ of the $P_z$, Gaussian integration by parts gives

$$
 \langle\mathcal A P,R\rangle
 =\langle\nabla_x P,\nabla_v R\rangle
 -\langle\nabla_v P,\nabla_x R\rangle.
$$

By the Hermite derivative formula, $\|\nabla_x P\|_2\le\sqrt{Ln}\|P\|_2\le\sqrt{Ln}\|\nabla_v P\|_2$, using zero velocity mean. Hence $\|T\|\le2\sqrt{Ln}$, proving the upper support bound for every $n$.

For the lower bound, let $q$ be the projection of $\mathcal A k$ onto Hermite degree exactly three in velocity. Explicitly,

$$
 q=\frac12\sum_{i,j,l}\partial_{ijl}u\,
 (v_i v_j v_l-\delta_{ij}v_l-\delta_{il}v_j-\delta_{jl}v_i).
$$

Indeed the only cubic term before projection comes from $v\cdot\nabla_x k$. By orthogonality of Gaussian Hermites,

$$
 \|q\|_2^2=\frac{3!}{4}\|\nabla_x^3u\|_2^2,\qquad
 \|\nabla_v q\|_2^2=3\|q\|_2^2.
$$

For the first equality each matching triple contributes the sum over its six permutations, counting repetitions, as follows by differentiating the multivariate Gaussian generating function. Since $\mathcal A q$ has zero velocity mean (its degrees are two and four), we can test the equation for $\psi_z$ against $q$ to obtain

$$
 \langle z(a-zy_z),\nabla_v q\rangle
 =\langle zP_z,\mathcal A q\rangle.
$$

Now $zy_z\to a=\nabla_v k$ implies $zP_z\to k$ by velocity Poincaré and the zero velocity mean of $k$. Also $z(a-zy_z)=T(zy_z)\to Ta$. Thus the right side tends to $-\|q\|_2^2$, and Cauchy–Schwarz gives

$$
 \int t\,d\nu_g(t)=\|Ta\|_2^2
 \ge\frac13\|q\|_2^2=\frac12\|\nabla_x^3u\|_2^2.
$$

Three applications of the derivative formula bound the squared third derivative norm below by $\ell^3 n(n-1)(n-2)/\Lambda^2$. Indeed each ordered choice of three distinct slots among the $n$ Hermite factors contributes the product of the corresponding three stiffnesses divided by $\Lambda^2$. Using $\Lambda\le Ln$ and (10) proves (7).

Finally, the measures of individual modes add with nonnegative weights. If the Hermite degrees are unbounded, (7) forces unbounded support. If the degrees are bounded the common upper support bound proves compactness. This completes Theorem 2.

## Context and references

The forward argument uses the two-friction identity of [1] and the Hermite description of harmonic autocorrelations studied in [2]. Friction optimization through a matrix-valued parameter is treated in [3]. The inverse question here keeps the scalar friction as the variable and specifies *all* minimizing values for one fixed observable. The half-plane argument uses classical Schwarz–Pick and Blaschke factorization ideas. The required estimates and rational partial fractions were derived above.

1. Xuda Ye, Yuliang Wang and Zhihan Zhang, [Asymptotic Variance and Quantitative Central Limit Theorem for Underdamped Langevin Dynamics on Riemannian Manifolds](https://arxiv.org/abs/2611.40263).
2. Robert D. Skeel and Carsten Hartmann, [Choice of Damping Coefficient in Langevin Dynamics](https://arxiv.org/abs/2106.11597).
3. Martin Chak, Nikolas Kantas, Tony Lelièvre and Grigorios A. Pavliotis, [Optimal friction matrix for underdamped Langevin sampling](https://arxiv.org/abs/2112.06844).
