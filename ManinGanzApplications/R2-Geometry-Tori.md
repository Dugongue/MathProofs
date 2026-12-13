# Computing the sharp logarithmic Sobolev coefficient from a lattice

**Catalogue 807.** The yes-or-no question in the catalogue already has a negative answer in [M. J. Colbrook, *A flat torus with logarithmic Sobolev constant below half its spectral gap*](https://clopen.solutions/submissions/aim-1019-flat-torus-log-sobolev-aim1019/v1/). The broader [question of Chen, Liu and Saloff-Coste, p. 242](https://www.numdam.org/item/10.5802/afst.1183.pdf#page=5) asks for the sharp constant. Here we give a convergent formula with explicit two-sided error bounds for arbitrary lattices, and a quartic test for strict inequality on a family of rhombic tori. The formula computes the sharp value to any tolerance. It supplies neither an elementary closed form nor a general test for exact equality.

Use angular coordinates $x\in(\mathbb R/2\pi\mathbb Z)^d$, normalized Haar measure, and the positive definite matrix $Q$ of the dual frequencies. Thus the Laplace eigenvalues are $\lambda(k)=k^TQk$ for $k\in\mathbb Z^d$. Write $\lambda_1=\min_{k\ne0}\lambda(k)$, $E(f)=\sum_k\lambda(k)|\widehat f(k)|^2$, and
$$
       H(f)=\int f^2\log f^2-\left(\int f^2\right)\log\left(\int f^2\right),
       \qquad 0\log0=0.
$$
We compute the least $C$ with $H(f)\le C E(f)$ for real $H^1$ functions. In the reciprocal convention of the cited papers $\alpha=1/C$.

## 1. A formula with certified errors

Take $d\ge2$ and $0<\gamma\le1$ with $Q\ge\gamma I$. Put
$$
       \delta=1/d,\quad p=2+\delta,\quad B=5/\sqrt\gamma,\quad
       L=20/\delta .
$$
For integral $N\ge2$ set $A=\sqrt N$, $\eta=1/(N\sqrt\gamma)$. Let $D_N$ be the greater of $2/\lambda_1$ and the finite-dimensional maximum
$$
 \max H(a+g),\qquad
 0\le a\le A,\quad \widehat g(0)=0,\quad E(g)\le1,\quad
 \widehat g(k)=0\text{ for }\|k\|_\infty\ge N .
$$
Then
$$
 \boxed{D_N\le C\le D_N+
  \max\left\{\frac{200 B^p}{\delta A^\delta},
                  \ \eta\big[1+L(1+(A+B)^{p/2})\big]\right\}.}
 \tag{1}
$$
Both error terms tend to zero. In particular $C=\lim_N D_N$ with an effective rate.

**Energy normalization.** Homogeneity allows $E(f)=1$ and a sign change makes $a=\int f\ge0$. Write $f=a+h$. Parseval gives $\|h\|_2^2\le1/\lambda_1$. The elementary perturbation $f=1+t v$ with a nonzero first eigenfunction gives $H(f)=2t^2\|v\|_2^2+O(t^3)$, so $C\ge2/\lambda_1$. Every competitor of energy at most one has $H\le C$, giving the lower bound.

**Uniform integrability.** For any mean-zero $h$ of energy at most one, decompose its Fourier series into shells $2^j\le\|k\|_\infty<2^{j+1}$ for $j\ge0$. The $L^2$ norm on a shell is at most $2^{-j}/\sqrt\gamma$, and the $L^\infty$ norm is bounded by the $L^2$ norm times the square root of the number of modes, by Cauchy–Schwarz. There are at most $(4\cdot 2^j)^d$ modes. Using $\|v\|_p\le\|v\|_\infty^{1-2/p}\|v\|_2^{2/p}$ and $d(1/2-1/p)\le1/4$ gives the shell bound
$$
                      4^{1/4}2^{-3j/4}/\sqrt\gamma .
$$
Summation gives $\|h\|_p\le B$ since the shell sums have the same $L^2$ limit. This applies to all Fourier truncations as well.

**Large means.** For $\Phi(t)=t^2\log t^2$ and real $z$,
$$
          |\Phi(1+z)-2z-3z^2|\le (200/\delta)|z|^p .
$$
For $|z|\le1/2$ use $|\Phi'''(1+z)|\le8$. Otherwise $|1+z|\le3|z|$, and $|\Phi(t)|$ is at most $1/e$ on $|t|\le1$ and at most $(2/\delta)|t|^p$ off that interval. Also $|2z+3z^2|\le7z^2$ in this second range. These give the stated constant.

For $a>A$, scale by $a$ in $H(a+h)$, apply the inequality to $z=h/a$, and use $(1+s)\log(1+s)\ge s$ at $s=\|h\|_2^2/a^2$. The linear term integrates to zero, yielding
$$
             H(a+h)\le 2/\lambda_1+200B^p/(\delta A^\delta).
$$

**Bounded means.** For $a\le A$ truncate $h$ to $g$ on the indicated frequencies. Then $\|h-g\|_2\le\eta$. For all $t$,
$$
             |\Phi'(t)|\le L(1+|t|^{p/2})
$$
by the derivative $2t(1+\log t^2)$ extended by zero at zero, using $\log t\le(2/\delta)t^{\delta/2}$ for $t\ge1$. Integrate along the segment between $a+g$ and $a+h$. Each intermediate function has $L^p$ norm at most $A+B$, so Cauchy–Schwarz bounds the change of $\int\Phi$ by $L\eta(1+(A+B)^{p/2})$.

The difference of the squared $L^2$ norms is $s=\|h-g\|_2^2$ by orthogonality. For $b,s\ge0$, $(b+s)\log(b+s)\ge b\log b+s\log s$ since each summand can use the larger logarithm. Consequently the normalization can increase the entropy by at most $-s\log s\le\sqrt s\le\eta$, with the inequality following by maximizing $-\sqrt s\log s$ on $[0,1]$. This proves (1).

**Finite evaluation.** Given approximations of the entries of $Q$ to arbitrary precision with positive definiteness promised, a suitable positive rational $\gamma$ is found by certifying strict principal minor inequalities for $Q-\gamma I$ with successively smaller candidates, dovetailing precision. A rational upper bound for $\lambda(e_1)$ and this $\gamma$ reduce $\lambda_1$ to a finite minimum.

For $D_N$, take an orthonormal real sine-cosine basis $\psi_i$ for the allowed nonconstant modes. Parametrize
$$
            g=\sum_{i=1}^m b_i\psi_i/\sqrt{\lambda_i},\qquad
            \|b\|_2\le1 .
$$
On this ball the functions are uniformly bounded in absolute value by $T=A+\sqrt{2m/\gamma}$, the derivatives in each angular coordinate by $N\sqrt{2m/\gamma}$. Changing parameters gives sup-norm change at most $|\Delta a|+\sqrt{2m/\gamma}\|\Delta b\|_2$. Both entropy terms have a uniform modulus because $H(f)=\int\Phi(f)-\Phi(\|f\|_2)$ and $\Phi$ is Lipschitz with constant $L(1+T^{p/2})$ on this interval. Thus an ordinary finite grid for $a,b$ suffices, projecting grid points onto the Euclidean unit ball if necessary. Uniform rectangular quadrature for the integral uses the displayed derivative bound, and $\|a+g\|_2$ follows by orthogonality. This supplies finite certified approximations even at zeros of the test functions and at repeated eigenvalues. The cost may be very large.

## 2. An obstruction beyond the triangular case

Consider $d=2$ with $Q_{11}=Q_{22}=1$, $Q_{12}=Q_{21}=r$, $|r|<1/2$. The only shortest frequencies are $\pm e_1,\pm e_2$. Indeed for two nonzero integer coordinates the quadratic form is at least $(1-|r|)(k_1^2+k_2^2)>1$.

**Claim.** If $1/\sqrt{10}<|r|<1/2$, then $C>2$. More precisely this is exactly the range inside $|r|<1/2$ where a perturbation with first-order term in the first eigenspace can give a positive coefficient at order four after optimizing the second-order term.

Let $f=1+t g+t^2 h$ where $g=a\cos x_1+b\cos x_2$ and $h$ is a smooth mean-zero function. Translations give this form of every real first eigenfunction. Its third moment vanishes. Expanding at $1$ gives the coefficient of $t^4$ in $H(f)-2E(f)$ as
$$
 -2\langle h,(-\Delta-1)h\rangle + 2\langle g^2,h\rangle
               -\tfrac16\int g^4-\tfrac12\left(\int g^2\right)^2 .
$$
Indeed $\Phi(1+z)=2z+3z^2+\frac23 z^3-\frac16 z^4+O(z^5)$, and the normalization uses $(1+s)\log(1+s)=s+s^2/2+O(s^3)$. All coefficients of lower order vanish. The first eigenspace component of $h$ has no effect. Put $v=g^2-\int g^2$, orthogonal to that eigenspace. On its orthogonal complement within mean-zero functions the maximizing choice is $h=\tfrac12(-\Delta-1)^{-1}v$ by completing the square. This is a trigonometric polynomial.

Here
$$
 v=\tfrac12 a^2\cos(2x_1)+\tfrac12 b^2\cos(2x_2)
       +ab\big(\cos(x_1+x_2)+\cos(x_1-x_2)\big).
$$
The four eigenvalues of $-\Delta-1$ are $3,3,1+2r,1-2r$. Using $\int g^4=3(a^4+b^4)/8+3a^2b^2/2$ gives the optimized coefficient
$$
            -\frac{a^4+b^4}{6}+\frac{2r^2}{1-4r^2}a^2b^2.
$$
It is positive for some $a,b$ exactly when $10r^2>1$, as follows from $a^4+b^4\ge2a^2b^2$ with equality for $a=b=1$. A sufficiently small nonzero $t$ then proves strict inequality. Failure of this fourth-order test does not establish equality.
