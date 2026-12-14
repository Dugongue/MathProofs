# Sharp Hilbert distortion of flat tori

**Theorem.** Every $n$-dimensional flat torus with its Euclidean quotient metric embeds in a finite-dimensional Hilbert space with distortion at most $C\sqrt n$, for a universal constant $C$. The order $\sqrt n$ is sharp in the worst case.

[Khot and Naor](https://arxiv.org/abs/math/0510547) established the matching worst-case lower bound. [Agarwal, Regev and Tang](https://arxiv.org/abs/2005.00098) proved an upper bound of order $\sqrt{n\log n}$. We give a proof of the upper bound without the logarithmic factor. The key step is a distribution on dual lattice points constructed from two lifts of the same torus point. A Gaussian perturbation ensures Fourier decay, while a minimax choice of the lift controls every directional second moment.

We use a torus integral from [Letwin, Reis and Rothvoss, Appendix A.1](https://hexagonmath.org/2612.01564v1). We include the geometric argument to specify precisely the input. The only deep convex-geometric estimate required here is the [slicing theorem of Klartag and Lehec](https://arxiv.org/abs/2412.15044).

## 1. Lifting Haar measure

For a lattice $D$ in its Euclidean span $V$, write $D^*$ for its dual there, $\det D$ for covolume, and

$$
\tau(D)=\min_{0\ne N\subseteq D}(\det N)^{1/\operatorname{rank} N}.
$$

The minimum exists by discreteness of exterior powers, and may be taken over primitive sublattices. Put $M=D^*$ and $X=V/M$ with Haar probability measure. A lift of $u\in X$ is a vector representing that class.

**Lift lemma.** There is a random measurable section $S:X\to V$, chosen from a finite list of bounded sections independently of a uniform $U\in X$, such that

$$
\mathbb E[S(U)S(U)^{\mathsf T}]\preceq C_0\,\tau(D)^{-2}I.
\tag{1}
$$

**Proof.** For positive semidefinite $Q$ of trace one consider

$$
f(Q)=\int_X \inf_{v\in M}(x-v)^{\mathsf T}Q(x-v)\,dx,\qquad F=\max_Q f(Q).
$$

The integrand uses any representative of $x$. Bounded representatives give a uniform upper bound, and the infimum is upper semicontinuous in $Q$, so a maximum exists. It is positive by testing a multiple of the identity.

We recall the optimal-form argument of Letwin, Reis and Rothvoss. Let $T=Q^{1/2}$ at a maximizer and $W=\operatorname{ran}T$. The closure of $TM$ in $W$ is the orthogonal sum of a vector space $H$ and a discrete subgroup in $H^\perp$. If $H\ne0$, replacing $Q$ by $TP_{H^\perp}T$ leaves the distance infimum unchanged, since distance to the closure ignores $H$. It strictly decreases the trace. Renormalization contradicts optimality. Thus $TM$ is discrete, and so is $P_W M$, since $T$ is invertible on $W$. The latter is a full lattice of $W$ with dual $D\cap W$.

Haar measure projects to Haar measure on $W/P_W M$. In $W$ the form is positive definite. Let $K$ be the Voronoi cell of $P_W M$ for this form, expressed in the original Euclidean coordinates. It is a centrally symmetric convex fundamental domain. Differentiating the integral in a symmetric direction $B$ supported on $W$ gives $\operatorname{tr}(B\operatorname{Cov}(K))$, where the covariance is for uniform measure on $K$. Indeed only finitely many translates can minimize on a bounded fundamental domain in a neighborhood of the restricted form. The minimizer is unique almost everywhere, so one may differentiate under the integral. All traceless derivatives vanish. Hence $\operatorname{Cov}(K)=F I_W$, with scalar fixed by integrating the optimizing form. Applying the slicing theorem in isotropic-constant form gives

$$
\sqrt F\le C_1\operatorname{vol}(K)^{1/\dim W}
=C_1(\det(D\cap W))^{-1/\dim W}
\le C_1/\tau(D).
\tag{2}
$$

Now let $m=\dim V$. For each trace-one $Q\succeq0$, take a measurable nearest-representative section for $(Q+I/m)/2$, breaking ties by a fixed order. This is bounded and its mean $Q$-cost is at most $2F$. For each fixed section the cost is linear and continuous in $Q$. Compactness gives finitely many sections $S_j$ such that for every $Q$ some $S_j$ has mean $Q$-cost below $3F$. By the bilinear minimax theorem applied to the trace-one positive semidefinite matrices and the simplex of mixtures of these sections, a single mixture has mean cost at most $3F$ for every $Q$. Testing rank-one forms and using (2) proves (1).

## 2. A Fourier estimate at one scale

Write $\delta_D(x)=\operatorname{dist}(x,D)$ and $r=\tau(D)$. We construct a Hilbert-valued map $h_D$ on $V/D$ with

$$
c\min\{\delta_D(x-y)^2,r^2\}
\le \|h_D(x)-h_D(y)\|^2
\le C\,\delta_D(x-y)^2 .
\tag{3}
$$

Let $G$ be a centered Gaussian in $V$ of covariance $r^{-2}I$, independent of $U$ and $S$. For $u\in X$ put

$$
Y(u)=G+S(u-G),
$$

where subtraction in the argument is taken modulo $M$. Take $Y'(u)$ using independent copies of $G,S$, and set $Z=Y(U)-Y'(U)$. Both terms represent the same class $U$, so $Z\in M=D^*$. Since $U-G$ is Haar uniform independently of $G$, (1) gives

$$
\mathbb E[ZZ^{\mathsf T}]\preceq C_2 r^{-2} I .
\tag{4}
$$

For $x\in V$ use the function $a_x(u)=\mathbb E_S e^{2\pi i\langle x,S(u)\rangle}$ on $X$, of modulus at most one. Conditional independence gives

$$
\mathbb E e^{2\pi i\langle x,Z\rangle}
=\int_X\left|\mathbb E_G e^{2\pi i\langle x,G\rangle}a_x(u-G)\right|^2du.
$$

The characters of $X$ are indexed by $v\in D$. In Fourier coordinates the operator inside the modulus multiplies the $v$-coefficient by $\exp(-2\pi^2\|x-v\|^2/r^2)$. Hence by Parseval,

$$
0\le\mathbb E e^{2\pi i\langle x,Z\rangle}
=\sum_{v\in D}|\widehat a_x(v)|^2 e^{-4\pi^2\|x-v\|^2/r^2}
\le e^{-4\pi^2\delta_D(x)^2/r^2}.
\tag{5}
$$

Take $h_D(x)$ to be the random variable $r e^{2\pi i\langle x,Z\rangle}$ in the complex $L^2$ space of $Z$, viewed as a real Hilbert space. It is periodic under $D$. Equation (5) gives the lower bound in (3), using $1-e^{-t}\ge(1-e^{-1})\min(t,1)$. For the upper bound choose a shortest representative of $x-y$ modulo $D$, apply $|e^{it}-1|\le |t|$, and use (4).

## 3. Summing the scales

We need a covering bound for a block $N$ of rank $k$ such that every nonzero sublattice has normalized determinant at least $r=(\det N)^{1/k}$. Then $\tau(N^*)=1/r$. Indeed a primitive rank-$j$ sublattice of $N^*$ is dual to the projection of $N$ onto its span. That projection has determinant at most $r^j$ by dividing $\det N$ by the determinant of the kernel sublattice. The full dual attains equality.

The Euclidean covering radius of $N$ therefore satisfies

$$
\mu(N)^2\le C_3 k r^2 .
\tag{6}
$$

To see this, apply the lift lemma with $D=N^*$. For a uniform class modulo $N$, the mean squared distance to zero is at most the trace of the second moment in (1), hence at most $C_0 k r^2$. For any fixed class, the triangle inequality through a uniform intermediate point bounds its distance to zero by twice the root mean square.

Start with $D_1=\Lambda\subset V_1=\mathbb R^n$. At step $j$ take a primitive $N_j\subseteq D_j$ attaining $r_j=\tau(D_j)$ and write $k_j=\operatorname{rank}N_j$. Let $V_{j+1}$ be the orthogonal complement of its span in $V_j$ and project $D_j$ onto $V_{j+1}$ to obtain $D_{j+1}$. Primitivity gives $D_j\cap\operatorname{span}N_j=N_j$. The process ends at the zero space, with $\sum_j k_j=n$.

For $x\in\mathbb R^n$ let $x_j$ be its orthogonal projection onto $V_j$ and $\delta_j=\delta_{D_j}(x_j)$, ending with distance zero. A nearest lattice point in the next quotient can be lifted to $D_j$ and then adjusted by $N_j$. Orthogonality and (6) give

$$
0\le\delta_j^2-\delta_{j+1}^2
\le \min\{\delta_j^2,C_3 k_j r_j^2\}
\le C_4 k_j\min\{\delta_j^2,r_j^2\}.
\tag{7}
$$

Define $H(x)=\bigoplus_j\sqrt{k_j}\,h_{D_j}(x_j)$. This descends to the original torus. Applying (3) and summing (7) for a difference $x-y$ gives

$$
c'\delta_\Lambda(x-y)^2
\le\|H(x)-H(y)\|^2
\le C'\sum_j k_j\delta_\Lambda(x-y)^2
=C'n\delta_\Lambda(x-y)^2 .
$$

The target may be made finite dimensional. In each countable character expansion keep finitely many frequencies so the discarded second moment $\mathbb E[\|Z\|^2\mathbf1_{\{Z\ \mathrm{discarded}\}}]$ is arbitrarily small, possible by (4). By the upper-bound argument in (3), the squared distance lost at stage $j$ is at most this tail moment times $4\pi^2 k_j r_j^2\delta_\Lambda(x-y)^2$. There are finitely many stages, so one can preserve half the final lower bound.

This proves the claimed upper bound. Together with the lower bound of Khot and Naor it determines the worst-case Hilbert distortion up to universal constants.
