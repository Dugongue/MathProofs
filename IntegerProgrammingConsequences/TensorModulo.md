# What a Gaussian reveals after reduction modulo a tensor lattice

Let $L$ have rank $n$ and let $A$ be a uniformly chosen entry in its list of log normalized Harder–Narasimhan covolumes, with multiplicities given by block ranks. Write $\mu=\mathbb EA$ and $\sigma^2=\operatorname{Var}A$. We assume $\sigma>0$, equivalently that $L$ is unstable after volume normalization. Define

$$
D=L^{\otimes m},\qquad N=n^m,\qquad a=m\mu+\sigma\sqrt m\,z,\qquad t=e^a.
$$

Take a standard Gaussian $X$ in the Euclidean span of $D$ and observe only its class

$$
Y=\frac{X}{\sqrt{2\pi}\,t}\pmod{D^*}
$$

on the flat torus modulo the dual. Write $P_a$ for orthogonal projection onto the span of the initial filtration blocks of $D$ whose log normalized covolumes are strictly below $a$. Let $\Phi$ be the standard normal distribution function.

**Gaussian recovery theorem.** Uniformly in the real parameter $z$,

$$
\boxed{\frac1N\mathbb E\big\|\mathbb E[X\mid Y]-P_a X\big\|^2
=O_L(m^{-1/4}).}
$$

In particular the optimal mean-square error of reconstruction, divided by $N$, is $1-\Phi(z)+O_L(m^{-1/4})$. Thus a nonlinear observation asymptotically recovers a particular linear projection of the source. The complementary coordinates have vanishing explained variance per ambient dimension.

**Information theorem.** Let $p_t$ be the density of $Y$ relative to Haar probability, and $F_m(a)=N^{-1}\log p_t(0)$. For every fixed Rényi order $q\in(0,\infty)$,

$$
\frac1N D_q(p_t\|1)
=F_m(a)-\frac{\log q}{2(q-1)}\,\Phi(z)+O_{L,q}(m^{-1/2}),
\tag{1}
$$

with coefficient $1/2$ at $q=1$. This holds uniformly in $z$. For fixed $z$, the nonnegative random variable

$$
W_m=\frac1N\log\frac{p_t(0)}{p_t(Y)}
$$

satisfies a large-deviation principle at speed $N$ with rate

$$
I_z(y)=
\begin{cases}
y-c-c\log(y/c),&y>0,\qquad c=\Phi(z)/2,\\
+\infty,&y\le0.
\end{cases}
$$

The scale $F_m$ and its expansion are given in [the tensor theta theorem](TensorTheta.md). The mathematical inputs are the [Chen–Yuan tensor filtration theorem](https://arxiv.org/abs/2611.28474) and the [Letwin–Reis–Rothvoss torus inequality](https://arxiv.org/abs/2610.29238), with the initial stable covering bound also available from [their integer programming paper](https://hexagonmath.org/2612.01564v1).

## 1. An entropy estimate for every flat torus

Temporarily let $D$ be any rank-$N$ lattice and $t=e^a$ arbitrary. Write $a_i$ for the log normalized covolumes of the successive semistable blocks, repeated by rank. The filtration is by primitive sublattices with increasing block scales, and the quotient metrics are from orthogonal projection. The density on the torus modulo $D^*$ is

$$
p_t(y)=\frac{t^N}{\det D}
\sum_{v\in D^*}e^{-\pi t^2\|y-v\|^2}.
$$

By Poisson summation its Fourier coefficients are $e^{-\pi\|w\|^2/t^2}$ for $w\in D$, so its maximum is $p_t(0)=\Theta_D(t)$. Use $D_q(p\|1)=(q-1)^{-1}\log\int p^q$ with integration against Haar probability, interpreting $D_1=\int p\log p$ and $D_\infty=\log\max p$. Set $c_q=\log q/(2(q-1))$, $c_1=1/2$ and $c_\infty=0$.

We prove that for every fixed $0<q\le\infty$,

$$
0\le D_q(p_t\|1)-\sum_{a_i<a}(a-a_i-c_q)
\le C_q\sum_i e^{-|a-a_i|}.
\tag{2}
$$

For the lower bound let $U$ be the initial filtration member comprising $a_i<a$. Project the torus to the span of $U$ modulo $U^*$, using that the orthogonal projection of $D^*$ is $U^*$. The projected density is the wrapped Gaussian for $U$. Jensen on fibers shows the divergence cannot increase by this operation. In dimension $d=\operatorname{rank}U$, compare the integral of the $q$th power of the periodized sum with the sum of separate $q$th powers. The former is larger for $q>1$, smaller for $q<1$. Integrating the separate terms over space gives

$$
\left(\frac{t^d}{\det U}\right)^{q-1}q^{-d/2}
$$

including the Haar normalization. Dividing the logarithm by $q-1$ gives the lower bound, since $\log\det U=\sum_{a_i<a}a_i$. The limiting orders follow by continuity.

For an upper bound the divergence is at most the sum of the separate block divergences. To see this, project as above onto a primitive section $U$ of the frequency lattice $D$. Given the projected torus point, the component of its lifted Gaussian in $\operatorname{span}U$ is distributed over the possible lifts. The perpendicular component is an independent Gaussian. The conditional density on the remaining fiber, identified by translation with the torus modulo $D^*\cap U^\perp=(D/U)^*$, is a mixture of translates of its wrapped Gaussian. Hence its integral of the $q$th power is bounded above by the single-block integral for $q>1$ and below for $q<1$, by Jensen. Haar probability disintegrates into Haar probabilities on the base and the fibers, as follows also by using primitive bases. Multiply by the $q$th power of the base density and integrate. The asserted divergence bound follows by iteration and passage to the limiting orders.

It remains to analyze a stable rank-$d$ lattice $\Gamma$ at effective scale $u=e^{a-a_i}$, since rescaling each block to determinant one changes $t$ to $u$. For $u\le1$ the maximum-density bound from [Section 1 of the tensor theta proof](TensorTheta.md) gives

$$
D_q\le D_\infty=\log\Theta_\Gamma(u)\le Cd e^{-c/u^2}.
$$

For $u>1$ set $g_v(y)=e^{-\pi u^2\|y-v\|^2}$ for $v\in\Gamma^*$ and $S_b=\sum_v g_v^b$. Put $\delta=1/u$. Hölder's inequality gives

$$
S_1^q\le S_{q-(q-1)\delta}\,S_\delta^{q-1}\quad(q>1),
\qquad
S_{q+(1-q)\delta}\le S_1^q S_\delta^{1-q}\quad(0<q<1).
$$

Integrating and using $\int S_b=u^{-d}b^{-d/2}$ yields in either case

$$
D_q\le d\log u-\frac{d}{2(q-1)}\log(q-(q-1)\delta)
+\log\sup S_\delta .
$$

Poisson summation puts the supremum at zero, so $\log\sup S_\delta=\log\Theta_{\Gamma^*}(1/\sqrt u)\le Cd e^{-cu}$ by dual stability. The middle term differs from $-dc_q$ by at most $C_qd/u$ by the mean value theorem, with a finite limit as $q\to1$. Order infinity follows directly from the maximum-density estimate and Poisson summation. Summation proves (2).

## 2. The tensor specialization

For $D=L^{\otimes m}$ the empirical law of the $a_i$ is that of $S_m=A_1+\cdots+A_m$ for independent copies of $A$, by the tensor filtration theorem. Every unit interval has probability $O_L(m^{-1/2})$ by the two-atom conditioning argument in [Section 2 of the tensor theta proof](TensorTheta.md). Thus the right side of (2) divided by $N$ is $O_{L,q}(m^{-1/2})$ uniformly in $a$, by summing the geometric tails. Also by Berry–Esseen,

$$
d_a/N=\Pr(S_m<a)=\Phi(z)+O_L(m^{-1/2}),\qquad d_a=\operatorname{rank}P_a.
$$

The strict endpoint costs at most one atom and the third absolute moment is finite. Subtract (2) at order infinity from (2) at order $q$ to obtain (1).

For $v<1$ we now have

$$
\frac1N\log\mathbb E e^{vNW_m}
=vF_m(a)-\frac vN D_{1-v}(p_t\|1)
\longrightarrow -c\log(1-v),\qquad c=\Phi(z)/2.
$$

We give the large-deviation argument explicitly. Write $K(v)=-c\log(1-v)$. The exponential Markov bound gives exponential tightness by taking $v=1/2$, since $W_m\ge0$. For any fixed $v<1$ and point $y$, the probability of an interval of radius $\epsilon$ about $y$ has upper exponential rate at most $K(v)-vy+|v|\epsilon$. Optimizing $v$ pointwise and covering compact sets by finitely many such intervals gives the closed-set upper bound with rate $\sup_{v<1}(vy-K(v))$, including infinite rate at zero by taking $v$ arbitrarily negative. For $y>0$ choose $v=1-c/y$ and tilt the law by the normalized factor $e^{vNW_m}$. The limiting log moment generating function of the tilt is $K(v+h)-K(v)$ near $h=0$, with derivative $y$. Small positive and negative $h$ in the exponential Markov bound therefore give exponential concentration about $y$ under the tilt. Undoing the tilt on a radius-$\epsilon$ interval gives lower exponential rate at least $K(v)-vy-|v|\epsilon$. Letting $\epsilon$ decrease proves the open-set lower bound. The displayed rate follows by optimization.

## 3. From entropy to recovery

For a general frequency lattice $D$ write $H_D(a)=D_1(p_{e^a}\|1)$ and

$$
J_D(a)=\mathbb E\|\mathbb E[X\mid Y]\|^2 .
$$

We use two identities

$$
H_D'(a)=J_D(a),\qquad
e^{2a}J_D(a)\ \text{is nondecreasing in }a .
\tag{3}
$$

Indeed differentiating the positive Gaussian sum gives

$$
\nabla\log p_t(Y)=-\sqrt{2\pi}\,t\,\mathbb E[X\mid Y].
$$

The density solves the heat equation at time $s=1/(4\pi t^2)$ by its Fourier coefficients. Differentiation of entropy and integration by parts give $dH_D/ds=-\int p_t\|\nabla\log p_t\|^2$. Since $ds/da=-2s$, substitution proves the first identity. The same Fisher information is nonincreasing as heat time increases, because convolution with another heat kernel turns the score into a conditional expectation of the earlier score. Conditional Jensen proves the second assertion. All densities are smooth and positive on compact tori.

Return to the tensor lattice and keep $a$ fixed for defining $U$, the initial filtration member with span $P_a$. For $D$ and for $U$ separately, (2) gives for $|h|\le1$

$$
H_D(a+h)-H_D(a)=h d_a+O_L(Nm^{-1/2}),
\qquad
H_U(a+h)-H_U(a)=h d_a+O_L(Nm^{-1/2}).
\tag{4}
$$

Indeed the initial member has exactly the corresponding truncated list of slopes, and at most $O_L(Nm^{-1/2})$ entries cross the threshold. Throughout this interval the errors in (2) satisfy the same bound. Use zero entropy for a zero-dimensional projection.

By (3), for either lattice and $h>0$,

$$
\frac{2(H(a)-H(a-h))}{e^{2h}-1}
\le J(a)\le
\frac{2(H(a+h)-H(a))}{1-e^{-2h}}.
$$

Taking $h=m^{-1/4}$ in (4) gives

$$
J_D(a)=d_a+O_L(Nm^{-1/4}),\qquad
J_U(a)=d_a+O_L(Nm^{-1/4}).
$$

Let $M=\mathbb E[X\mid Y]$. The projected observation modulo $U^*$ is a function of $Y$, so by conditional Jensen $\mathbb E\|P_a M\|^2\ge J_U(a)$. Moreover $\mathbb E\langle M,P_a X\rangle=\mathbb E\|P_a M\|^2$. Consequently

$$
\mathbb E\|M-P_a X\|^2
\le J_D(a)+d_a-2J_U(a)=O_L(Nm^{-1/4}).
$$

The mean-square reconstruction error is $N-J_D(a)$ by orthogonality. This proves both assertions of the recovery theorem.
