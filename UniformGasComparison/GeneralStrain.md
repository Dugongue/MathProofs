# A strain bound on conditional force fluctuations

This informal argument concerns every compactly supported Euclidean fixed-count Lieb–Oxford optimizer. It requires no periodicity, no lattice model, and no hypothesis that the density solves a stationary potential equation. The [first-order force identity](PeriodicOptimizers.md) determines the Coulomb force on a particle given its position. We bound the randomness remaining in its response to a change of shape.

Use $g=\rho^{1/3}$, $F=\int g^4$, $\alpha=4C_N/3$, $\beta=4C_N/9$, $\Omega=\{g>0\}$ and
$$
a=4\pi\rho+\alpha\Delta_{\rm ac}g,\qquad d\mu=4\pi\rho\,dx+\alpha\,d\Delta g .
$$
We use the regularity and separation of [Row Hessians](RowHessians.md). In particular $g$ is Lipschitz and locally semiconvex, and $\mu$ is a nonnegative measure on $\Omega$ with absolutely continuous density $a$. Write $P_2$ for the expected ordered pair measure, and $dq=\rho(x)\rho(y)\,dx\,dy-dP_2(x,y)$.

For $n=z/|z|$ put
$$
\mathcal K_{ijk}(z)=\frac{1}{|z|^2}
\left(n_i n_j n_k-\frac{n_i\delta_{jk}+n_j\delta_{ik}+n_k\delta_{ij}}5\right).
$$
This is a symmetric trace-free tensor. Define the tensor at label $l$ and a deterministic tensor functional by
$$
Y_l=\sum_{k\ne l}\mathcal K(X_l-X_k),\qquad
T(h)=\tfrac12\iint (h(x)-h(y))\mathcal K(x-y)\,dq(x,y).
$$
For a real symmetric trace-free tensor $D$ of order three and Frobenius norm one let
$$
\mathcal N_D^2=
\sup_{h\in C_c^\infty(\Omega)}
\left(2D:T(h)-\int g^4|\nabla h|^2\right).
$$
The colon here denotes full contraction. For a uniform independent label $I$ we prove
$$
\boxed{\frac{\mathcal N_D^2}{\beta}
+\int_\Omega\frac{\rho(x)}{a(x)}
\operatorname{Var}(D:Y_I\mid X_I=x)\,dx
\le \frac{\alpha F}{9}.} \tag{1}
$$
A zero variance contributes zero even if $a=0$; a positive variance at $a=0$ would give infinity. The second term uses the entire conditional variance. In particular, summing over the seven orthonormal components gives
$$
\int_\Omega\frac{\rho}{a}
\mathbb E\!\left[|Y_I-\mathbb E[Y_I\mid X_I]|^2\mid X_I=x\right]dx
\le\frac{7\alpha F}{9}.
$$

## Joint motions with a prescribed marginal

Take $h,\psi_1,\ldots,\psi_m$ smooth and compactly supported in $\Omega$, with $\sum_k\psi_k=0$, and write $p=m^{-1}\sum_k\psi_k^2$. Give each point a random index $J_l$ uniform conditional on $X_l$, allowing dependence on the whole row. Set $d_l=h(X_l)+\psi_{J_l}(X_l)$. Apply first the displacement $X_l\mapsto X_l+t e_j d_l$ for a coordinate vector $e_j$, then the strain $x\mapsto e^{sB}x$ for a real symmetric trace-free matrix $B$. Symmetrize if necessary. Let the objective be gain minus $C_N$ times the density power integral. It has a maximum at the origin.

Write $S(B)$ for minus the pure strain second derivative, $Q_j$ for minus the pure displacement second derivative, and $M(B,j)$ for the mixed derivative. These are second-order Taylor coefficients in the convention with diagonal factors $1/2$. They satisfy
$$
M(B,j)^2\le S(B)Q_j,\qquad
\operatorname{tr} S=\alpha F,\qquad
\sum_jQ_j=\beta\int g^4|\nabla h|^2+\int \rho p\,d\mu . \tag{2}
$$
The strain trace is over the five-dimensional Frobenius space of symmetric trace-free matrices. Indeed the density power is unchanged by strain, and for $W(z)=|z|^{-1}$,
$$
\sum_B \partial_s^2 W(e^{sB}z)|_{s=0}
=W(z)\sum_B\big(3(n^\top B n)^2-2|Bn|^2\big)=-\tfrac43 W(z)
$$
over an orthonormal basis, by projection onto trace-free matrices. Thus the negative trace is $4C_NF/3$.

To check the displacement identity, first put all $\psi_k=0$. The pair and Hartree traces vanish by harmonicity off zero, with domination by a constant times $W$ thanks to the Lipschitz bound on $h$. The Jacobian $1+t\partial_j h$ gives the stated first term in $\sum Q_j$. For general indices the pair trace still vanishes by separation. The displaced density is now exactly the equally weighted mixture of the pushforwards by $x\mapsto x+t e_j(h+\psi_k)(x)$. Its first derivative in $L^2$ is the same as for $h$ alone. Indeed the ordinary change of variables gives difference quotients converging almost everywhere by Lipschitz differentiability of $\rho$, uniformly bounded on a fixed compact subset of $\Omega$.

In the Hartree and density power expansions the quadratic terms in the density increment therefore agree with the deterministic case up to $o(t^2)$. For the power term use the positive lower bound on the region of change, and for Hartree use boundedness of its integral operator on $L^2$ of a fixed compact set. The extra second derivative comes only from the linear pairing with $v-\alpha g$, $v=W*\rho$. For each $j$ this correction to the objective is
$$
\int \rho p\,d[\partial_j^2(v-\alpha g)].
$$
Indeed expand the pairing by pushing forward each smooth velocity separately. For a mollified potential use Taylor's formula with integral remainder, then change variables at each intermediate time. The resulting continuous test against the second derivative measure converges uniformly to the original density times the squared velocity as $t\to0$, uniformly over intermediate times. This justifies removing the mollifier and taking the limit, as in [Deterministic statistics](DeterministicStatistics.md). Summing and reversing the sign gives the last term of (2). For the mixed derivative the strained Hartree kernel and its first two strain derivatives are bounded by a constant times $W$ near zero strain as functions of separation. Their operators on the common compact set are bounded on $L^2$, so only the first density derivative enters the mixed term. This also justifies the joint second-order expansion used in (2).

## The cubic part of the force

The strain derivative kernel is $W_B(z)=-(n^\top Bn)/|z|$. Its gradient is
$$
\partial_j W_B(z)=3\sum_{i,k}B_{ik}\mathcal K_{ijk}(z)
+\tfrac45(B\nabla W(z))_j .
$$
For the mixed derivative the deterministic part is $\tfrac12\iint(h(x)-h(y))\partial_j W_B(x-y)\,dq$. The random part is
$$
-\mathbb E\sum_l\psi_{J_l}(X_l)\sum_{k\ne l}\partial_j W_B(X_l-X_k).
$$
In this term the ordinary force contribution vanishes by the first-order contact identity and conditional centering. In the deterministic term it gives a vector of the form $(Bv_0)_j$ for a fixed $v_0$. This is orthogonal in the $(B,j)$ array to the contraction of any symmetric trace-free cubic tensor, since $\sum_B B_{ik}B_{jl}$ is the projection onto symmetric trace-free matrices. That same projection preserves the norm of the cubic tensor viewed as an array of three trace-free matrices. Hence, using (2) for $h$,
$$
9\left|T(h)-\mathbb E\sum_l\psi_{J_l}(X_l)Y_l\right|^2
\le\sum_{B,j}M(B,j)^2
\le\alpha F\left(\beta\int g^4|\nabla h|^2+\int\rho p\,d\mu\right). \tag{3}
$$

## Recovering the variance

Put $Z=D:Y_I$ and let $z(x,s)$ be a measurable conditional quantile of $Z$ given $X_I=x$, for $0<s<1$. It is bounded by uniform separation at the fixed count. For each label use the conditional rank of its scalar statistic, randomizing uniformly in any jump interval of the conditional distribution function. The rank is uniform given the position, and the quantile evaluated at this rank recovers the statistic almost surely. Use an exchangeable row law, so this construction works with the same quantile for every label.

Divide the unit interval into $m$ equal parts and take $J_l$ to be the part containing the rank. Contract (3) against $D$ and write $\psi(x,s)=\psi_k(x)$ on part $k$. The random linear functional is precisely
$$
\int_\Omega\rho(x)\int_0^1 \psi(x,s)
\left(z(x,s)-\int_0^1z(x,r)\,dr\right)ds\,dx .
$$
Its squared cost is $\int_\Omega\rho(x)\int_0^1\psi(x,s)^2 ds\,d\mu(x)$. Dyadic step functions in $s$ with smooth compactly supported coefficients in $x$, centered in $s$, are dense in the centered subspace of $L^2(\rho\,d\mu\,ds)$ by ordinary product approximation and centering. The bound (3) implies continuity of the functional in this norm. Its Riesz representative equals the centered quantile divided by $a$ on the Lebesgue part and zero on the singular part, by testing against the same product functions and uniqueness of measures. In particular the centered quantile vanishes almost everywhere where $a=0$ with respect to $\rho\,dx\,ds$. The squared dual norm is exactly the variance integral in (1).

Finally $h$ and the centered rank velocities are independent test variables. The squared dual norm for their direct sum with the cost in (3) is the sum of the two squared dual norms, proving (1). The estimate allows a nonzero conditional fluctuation and does not imply matrix saturation or the uniform gas conjecture.
