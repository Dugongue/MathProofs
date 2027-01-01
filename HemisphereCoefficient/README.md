# The sharp coefficient integral for the hemisphere in the injective hull of the circle

## Statement

This proves Question 2 of R. Züst, [The Riemannian hemisphere is almost calibrated in the injective hull of its boundary](https://arxiv.org/pdf/2104.04498), §5. It concerns the coefficients in (1.1) of that paper. The alternating form also involves the tangent vectors of a filling. The coefficient bound alone leaves the unrestricted filling area conjecture open.

Write $S^1=\mathbb R/(2\pi\mathbb Z)$ with its intrinsic distance. Let $f:S^1\to(0,\pi)$ be $1$-Lipschitz with $f(s+\pi)=\pi-f(s)$. These are precisely the profiles in the injective hull off the boundary circle. For $s-t\notin\pi\mathbb Z$, set

$$
p(s,t)=
\frac{1-\cos^2(s-t)-\cos^2 f(s)-\cos^2 f(t)+
2\cos(s-t)\cos f(s)\cos f(t)}
{\sin^2(s-t)\sin^2 f(s)\sin^2 f(t)}.
$$

**Theorem.** One has

$$
\int_0^\pi\int_s^\pi p(s,t)\,dt\,ds\le\frac{\pi^2}{2}.
$$

Equality holds precisely at the open hemisphere, that is, when
$\cos f(s)=A\cos s+B\sin s$ with $A^2+B^2<1$.

In fact the deficit is the squared norm of an explicit holomorphic function of two variables, times $\pi^2/8$.

## Reduction to one difference quotient

Write $dm(s)=ds/(2\pi)$ on $S^1$, use $\mathbb E$ for integration with respect to independent copies of $m$, and set

$$
x_s=\log\frac{1+\cos f(s)}{1-\cos f(s)},\qquad
C_s=\cosh x_s,\qquad S_s=\sinh x_s,\qquad L=\mathbb E C_s.
$$

The function $x$ is Lipschitz since $f$ has compact range in $(0,\pi)$, and $x_{s+\pi}=-x_s$. Hence $L=\mathbb E e^{x_s}=\mathbb E e^{-x_s}$.

The integrand $p$ is symmetric and $\pi$-periodic in each variable. It is nonnegative. Indeed, for $\delta=d_{S^1}(s,t)$, Lipschitz continuity at $t$ and at $t+\pi$ gives

$$
|f(s)-f(t)|\le\delta\le
\min(f(s)+f(t),2\pi-f(s)-f(t)).
$$

Consequently $\cos\delta$ lies between $\cos(f(s)+f(t))$ and $\cos(f(s)-f(t))$, and the product of its distances to these endpoints is the numerator of $p$.

Put $\Delta=s-t$, $c=\cos\Delta$ and

$$
Q(s,t)=(\cosh(x_s-x_t)-1)\cot^2(\Delta/2).
$$

This is bounded by Lipschitz continuity. We claim that

$$
4p(s,t)=2+C_s+C_t-\tfrac12\big(Q(s,t)+Q(s,t+\pi)\big).
\tag{1}
$$

In fact $\csc^2 f(s)=(1+C_s)/2$ and $\cos f(s)\csc^2 f(s)=S_s/2$. Substitution gives

$$
4p=(1+C_s)(1+C_t)-
\frac{2(C_s C_t-1-c S_s S_t)}{1-c^2}.
$$

The average of the two $Q$ terms equals
$\big((1+c^2)(C_s C_t-1)-2cS_sS_t\big)/(1-c^2)$, proving (1). In particular $p$ is bounded and

$$
4\mathbb E p=2+2L-\mathbb E Q.
\tag{2}
$$

## Holomorphic factorization and exact deficit

Use $\widehat x(n)=\int x_s e^{-ins}\,dm(s)$. The Fourier coefficients of $x$ are absolutely summable by Cauchy–Schwarz and Parseval applied to $x'\in L^2$. Thus

$$
F(z)=\exp\left(\sum_{n\ge1}\widehat x(n)z^n\right)
$$

is holomorphic on the disk, continuous and nonvanishing on its closure, and $F(0)=1$. Since $x$ is real with mean zero and has only odd frequencies,

$$
|F(e^{is})|^2=e^{x_s},\qquad F(-z)=1/F(z).
$$

For $z=e^{is}$ and $w=e^{it}$ define

$$
U(z,w)=\frac{z+w}{z-w}\left(\frac{F(z)}{F(w)}-1\right).
$$

For every fixed nonzero difference $\Delta$ modulo $2\pi$, the mean of $F(e^{i(t+\Delta)})/F(e^{it})$ over $t$ is $1$ by the mean value property in the common rotation variable. As $|(z+w)/(z-w)|^2=\cot^2(\Delta/2)$, the mean of $|U|^2$ over this rotation equals the mean of $(e^{x_s-x_t}-1)\cot^2(\Delta/2)$. Averaging the identities for $\Delta$ and $-\Delta$ replaces the exponential by the hyperbolic cosine. Tonelli's theorem then gives

$$
\|U\|_{L^2(m\times m)}^2=\mathbb E Q.
\tag{3}
$$

This order of integration avoids separating terms with singular integrals at $\Delta=0$.

The extension of $U$ to the open bidisk has a removable diagonal singularity. Its boundary function belongs to the closed span of $z^j w^k$ with $j,k\ge0$, with Fourier coefficients given by its Taylor coefficients. To verify this directly, fix $z\ne w$ on the unit circle and integrate $U(\xi z,\xi w)$ over $|\xi|=1$ against $\xi^{-n}$. This function of $\xi$ is continuous on the closed disk, holomorphic in its interior. The integral with normalized angular measure gives zero for $n<0$ and the homogeneous Taylor polynomial of degree $n$ evaluated at $(z,w)$ for $n\ge0$. These rotation projections exhaust the boundary Fourier series in $L^2$ by (3).

The constant coefficient is zero. The terms on the two coordinate axes are

$$
U(z,0)=F(z)-1,\qquad U(0,w)=1-1/F(w).
$$

They have squared norms $L-1$ each by the mean value property. The remaining terms are orthogonal to both. Thus, with

$$
H(z,w)=U(z,w)-F(z)+1/F(w),
$$

equations (2) and (3) give

$$
\mathbb E p=1-\tfrac14\|H\|_{L^2(m\times m)}^2.
$$

By symmetry and periodicity the integral in the theorem is $\pi^2\mathbb E p/2$.

## Equality

The norm vanishes exactly when $H=0$ identically in the bidisk. Clearing the denominator near $(0,0)$ gives

$$
(z+w)(F(z)-F(w))=(z-w)(F(z)F(w)-1).
$$

Writing $g=(F-1)/(F+1)$ near zero, this becomes $w g(z)=z g(w)$. Hence $g(z)=az$ for some complex $a$ and
$F(z)=(1+az)/(1-az)$ throughout the disk by analytic continuation. Boundedness forces $|a|<1$. Taking boundary moduli gives

$$
\cos f(s)=\frac{|F(e^{is})|^2-1}{|F(e^{is})|^2+1}
=\frac{2\operatorname{Re}(ae^{is})}{1+|a|^2}.
$$

Conversely all the stated profiles arise this way because $2r/(1+r^2)$ increases from zero to one on $[0,1]$. The corresponding rational function has the prescribed boundary modulus, is nonvanishing on the closed disk and takes value one at zero. It agrees with $F$ by the maximum principle applied to the quotient and its reciprocal. It satisfies the functional equation, giving equality. These profiles are the spherical distance functions from $(A,B,\sqrt{1-A^2-B^2})$ to the equator.
