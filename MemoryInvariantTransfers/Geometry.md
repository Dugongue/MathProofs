# Recovering entropic transport costs from a local value jet

González-Sanz, Groppe, and Munk ask in §5, items 2 and 3, about inverse optimal transport when only the marginal inputs and the resulting optimal values are observed. They single out entropy regularization and the extension to unbalanced transport. We give an explicit local inversion formula for both balanced entropic transport and entropic unbalanced transport with KL marginal penalties. It applies to compact metric spaces and recovers an arbitrary continuous cost, including its additive constant. In the two-marginal problem the value, gradient, and Hessian at one strictly positive input suffice. For $m$ marginals the exact required derivative order is $m$ in the worst case. [González-Sanz, Groppe, and Munk, *Nonlinear inverse optimal transport*, §5](https://arxiv.org/html/2312.05843v2#S5)

The new recovered object is the dual partition response at the observed marginal tuple. At two marginals its linear response contains the whole optimal coupling as an off-diagonal operator. For more marginals its higher responses test simultaneous products of independently placed functions, and those products determine the coupling. The balanced inverse uses the known unit-mass scaling law to supply an otherwise absent response in the common mass direction.

## 1. Setup and forward response

Fix $m\geq 2$. Let $X_i$ be compact metric spaces with full-support reference probability measures $\mu_i$ and let $\mu=\bigotimes_i\mu_i$. The cost $c$ is continuous on $X=\prod_iX_i$. Fix $\epsilon>0$. Write $p_i$ for the $i$-th marginal density of a coupling density $p$ with respect to $\mu$. The balanced value at positive continuous densities $a_i$ of common mass is

$$
E_c(a)=\inf_{\substack{p\geq 0\\ p_i=a_i\ \forall i}}
\left\{\int_X cp\,d\mu+\epsilon\int_X p(\log p-1)\,d\mu\right\}.
$$

The unbalanced value at any strictly positive continuous $a_i$ is

$$
U_c(a)=\inf_{p\geq 0}
\left\{\int_X cp\,d\mu+\epsilon\int_X p(\log p-1)\,d\mu
  +\sum_i\tau_i\int_{X_i}\left[p_i\log(p_i/a_i)-p_i+a_i\right]d\mu_i\right\},
$$

where the positive weights $\tau_i$ are known. Densities with infinite objective cannot improve the infimum. The entropy uses the fixed product reference measure. For the balanced probability problem, an entropy relative to the product of the input marginals differs by the known function $\epsilon(1-\sum_i\int a_i\log a_i\,d\mu_i)$, which one can subtract before applying the formulas.

Both forward problems have strictly positive continuous optimal coupling densities of the form

$$
p_f(x)=\exp\!\big((\sum_i f_i(x_i)-c(x))/\epsilon\big)
$$

for continuous potentials $f_i$. In the balanced case $p_{f,i}=a_i$. In the unbalanced case $p_{f,i}=a_i e^{-f_i/\tau_i}$. The balanced Schrödinger system's well-posedness and smooth response are established in more general bounded-function settings. The following elementary argument also gives the specific properties used here, including for unbalanced data. [Carlier and Laborde, *A differential approach to the multi-marginal Schrödinger system*](https://arxiv.org/abs/1811.05207) · [Beier, von Lindheim, Neumayer, and Steidl, *Unbalanced multi-marginal optimal transport*](https://doi.org/10.1007/s10851-022-01126-7)

At unit common mass, maximize over continuous potentials the balanced dual
$\sum_i\int a_if_i\,d\mu_i-\epsilon\int p_f\,d\mu$.
It is bounded above by the primal objective at $\prod_i a_i$. On each coordinate of a maximizing sequence, replace $f_i$ by its exact coordinate optimizer

$$
f_i(x_i)=\epsilon\log a_i(x_i)-
 \epsilon\log\int \exp\!\big((\sum_{j\ne i}f_j(x_j)-c(x))/\epsilon\big)\,d\mu_{-i}.
$$

One pass preserves the maximizing property and gives uniform oscillation and modulus of continuity in every $f_i$. For the logarithmic integral, the modulus is bounded by the uniform modulus of $c$ in $x_i$ divided by $\epsilon$, using the bounds on ratios of the integrands. Shift the potential means by constants of total sum zero so the first $m-1$ means are zero. The last mean stays bounded because the last coordinate update gives $\int p_f=1$, and the oscillations and cost are bounded. Arzelà–Ascoli yields convergent subsequences in the uniform norm. The dual maximum has first-order equations $p_{f,i}=a_i$. The positive density $p_f$ satisfies the primal minimum by the tangent inequality for the convex entropy, and strict convexity gives uniqueness. The scaling law below yields the result at arbitrary positive common mass.

For the unbalanced dual, maximize
$\sum_i\tau_i\int a_i(1-e^{-f_i/\tau_i})\,d\mu_i-\epsilon\int p_f\,d\mu$.
The coordinate update is the same logarithmic bracket as above with overall factor $\epsilon\tau_i/(\epsilon+\tau_i)$ in place of $\epsilon$. This follows by setting its derivative to zero, or equivalently by using $p_{f,i}=a_i e^{-f_i/\tau_i}$. One pass again bounds the uniform oscillations and moduli. Along a maximizing sequence after these updates, the nonnegative quantities $\epsilon\int p_f$ and $\tau_i\int a_i e^{-f_i/\tau_i}$ have bounded sum, since their sum equals the known constant $\sum_i\tau_i\int a_i$ minus the dual objective. The latter integrals and the oscillations bound each potential mean below. The former integral bounds their sum above. Thus every potential mean is bounded, and a uniformly convergent subsequence attains the dual maximum. The displayed marginal relations hold by first-order optimality. Using the tangent inequalities for the entropy and each KL term gives primal optimality, with strict convexity again giving uniqueness.

Define the dual partition functional and the marginal response by

$$
\Psi_c(f)=\epsilon\int p_f\,d\mu,\qquad
R(f)=(p_{f,1},\ldots,p_{f,m}).
$$

The gradient pairing is $\langle u,v\rangle=\sum_i\int u_i v_i\,d\mu_i$. With respect to this pairing $D\Psi_c(f)$ is represented by $R(f)$. For $p=p_f$ define $L_p$ by

$$
\langle u,L_pv\rangle
=\int_X p(x)\Big(\sum_i u_i(x_i)\Big)\Big(\sum_i v_i(x_i)\Big)\,d\mu(x).
$$

Then $DR(f)=L_p/\epsilon$. The diagonal blocks of $L_p$ are multiplication by $p_i$. The $(i,j)$ block for $i\ne j$ is the integral operator with kernel the joint $(i,j)$ marginal density of $p$. The gauge space $N$ consists of tuples of constants summing to zero. Its orthogonal complement $W$ consists of tuples whose means are all equal. On the Hilbert completion of $W$ the operator $L_p$ is coercive, since $p$ has a positive minimum and

$$
\int_X\!\Big(\sum_i u_i(x_i)\Big)^2d\mu(x)
 =\sum_i\|u_i\|_{L^2(\mu_i)}^2+2\sum_{i<j}\Big(\int u_i\,d\mu_i\Big)\Big(\int u_j\,d\mu_j\Big)
 \geq\sum_i\|u_i\|_{L^2(\mu_i)}^2
 \quad (u\in W).
$$

It therefore has a bounded Hilbert inverse on $W$, by the coercive bilinear-form theorem. On continuous functions that inverse is bounded in the uniform norm too. The off-diagonal kernels are continuous and take $L^2$ inputs to continuous functions with uniform bounds, by uniform continuity of the kernel and Cauchy–Schwarz. In each row the diagonal multiplier $p_i$ is bounded below. Isolating this term in the inverse equation gives a continuous representative and uniform estimate for that coordinate of the solution. Thus the Banach inverse function theorem applies to $R$ on the continuous part of $W$. The potential gauge is fixed by taking $f\in W$. Differentiating the primal value at the optimizer gives the balanced gradient $DE_c(a)[v]=\langle f,v\rangle$, because $c+\epsilon\log p_f=\sum_i f_i$ and the coupled density variation has marginals $v_i$.

## 2. Balanced reconstruction and the sharp derivative order

**Theorem 1.** At any strictly positive continuous unit-mass tuple $a$, the value and the derivatives of $E_c$ on the product of the probability-density hyperplanes, through order $m$, determine $c$. If every $X_i$ contains at least two points, for some distinct continuous costs no derivatives through order $m-1$ distinguish them at the common tuple $a_i=1$.

**Proof of recovery.** The observation manifold has tangent space $U$ consisting of tuples with all means zero. The full equal-mass tangent space is $W$. A missing common mass direction is supplied by homogeneity:

$$
E_c(ta_1,\ldots,ta_m)=tE_c(a_1,\ldots,a_m)+\epsilon t\log t.
$$

Indeed scaling $p$ to $tp$ is a bijection of the feasible sets and rescales the objective up to the displayed entropy term. Every nearby positive tuple of equal common mass can be normalized by that mass. This formula and the known normalization extend the observed jet to an $m$-jet on $W$. In particular they recover the gauge-fixed potential $f=DE_c(a)$ through the known pairing, including its common constant direction. The restriction $f\mapsto R(f)$ to $W$ is locally invertible, and its inverse is $a\mapsto DE_c(a)$. Thus the recovered jet determines the derivatives through order $m-1$ of $R$ at $f$ by Taylor series inversion of the gradient. More explicitly, the linear term is the inverse of the invertible Hessian operator. In each higher order the coefficient of the unknown inverse term is that same Hessian, and all other terms involve already known lower-order coefficients. The derivatives are represented in the fixed pairing, which determines each continuous coefficient uniquely by full support.

Since $R$ represents the derivative of $\Psi_c$, this obtains $D^m\Psi_c(f)$. For arbitrary $u_i\in C(X_i)$ let $e_i u_i$ mean a direction supported in coordinate $i$. Projection of these directions onto $W$ changes them by elements of $N$, which leave the sum inside the exponential unchanged. The mixed derivative then gives

$$
D^m\Psi_c(f)[\operatorname{pr}_W e_1u_1,\ldots,\operatorname{pr}_W e_mu_m]
 = \epsilon^{1-m}\int_X p_f(x)\prod_i u_i(x_i)\,d\mu(x).
$$

These moments determine the continuous coupling density pointwise. For example, take nonnegative continuous functions of integral one supported in successively smaller neighborhoods of each specified $x_i$. They exist by full support. Uniform continuity gives convergence of the normalized product averages to $p_f(x)$. Finally
$c(x)=\sum_i f_i(x_i)-\epsilon\log p_f(x)$
recovers the cost exactly. All information used is contained in the local jet.

In particular, at two marginals the computation requires just one inverse Hessian. On $W=U\oplus\mathbb Ra$, extend the observed Hessian using
$D^2E_c(a)[a,a]=\epsilon$ and $D^2E_c(a)[a,u]=0$ for $u\in U$. These identities follow from the scaling formula, including the first-order derivative along any zero-mass variation. The inverse Hessian is $L_p/\epsilon$ on $W$. Extend $L_p$ by zero on $N$ and read its single off-diagonal coupling kernel. For finite spaces this is an explicit matrix algorithm on the two marginals, followed by entrywise logarithms. It is polynomial in the dense input jet size in exact arithmetic with logarithms.

**Sharpness.** Choose nonzero continuous $\psi_i$ of $\mu_i$-mean zero, and take $\theta>0$ small enough that
$p^\pm=1\pm\theta\prod_i\psi_i$
are everywhere positive. Use costs $c^\pm=-\epsilon\log p^\pm$. At $f=0$ both couplings have the unit marginal tuple and are the respective unique optimizers. Their value is $-\epsilon$, and their potential tuple is zero. The two partition functionals have equal derivatives through order $m-1$ at zero: every product in a derivative of order $j<m$ involves at most $j$ coordinates, and integration of $\prod_i\psi_i$ in any absent coordinate gives zero. Taylor inversion of the two locally invertible gradients thus gives equal primal jets through order $m-1$ if $m\geq 3$. For $m=2$ equality through order one follows directly from their common value and zero potential. The costs differ, which proves optimality of the order. $\square$

## 3. Unbalanced reconstruction and the role of entropy

**Theorem 2.** In the stated entropic unbalanced KL model, the jet of order $m$ of the value at one strictly positive tuple determines the continuous cost, with no equal-mass requirement on the inputs. Derivatives through order $m-1$ can be insufficient when every $X_i$ has at least two points.

**Proof.** Use log-input coordinates $\ell_i=\log a_i$ and put $r_i=p_{f,i}$. At the optimizer, differentiating in $\ell_i$ gives

$$
\nabla_{\ell_i}U_c=\tau_i(a_i-r_i),\qquad
 f_i=\tau_i(\ell_i-\log r_i).
$$

The first formula comes from the explicit dependence of the corresponding KL term on $\ell_i$. The optimizer derivative contributes zero by its first-order equation. These formulas compute the jets of $r$ and $f$ through order $m-1$ from the measured value jet.

For local smoothness and invertibility, write $D_r$ for diagonal multiplication by $r_i$ and $\Gamma$ for diagonal multiplication by $\tau_i$. The forward map from potentials to log input is $\ell=\Gamma^{-1}f+\log R(f)$, with derivative

$$
D_f\ell=\Gamma^{-1}+\epsilon^{-1}D_r^{-1}L_p.
$$

After multiplying on the left by $D_r$, this operator is coercive on the whole Hilbert space, because $D_r\Gamma^{-1}$ has strictly positive lower bound and $L_p$ is positive semidefinite. Its Hilbert inverse preserves continuous functions and is bounded in uniform norm by isolating positive diagonal terms as in §1. Thus the log-input response and its inverse are smooth near the observed tuple. The formulas above now determine the local jet of the inverse relation $\ell(f)$ through order $m-1$. Compose it with the recovered jet $r(\ell)$ to obtain the jet of $R(f)=r$ through order $m-1$. This gives the same mixed $m$-fold moment formula, now without projecting the directions. It recovers $p_f$ and the entire $c$ as before.

At $m=2$ one may use the explicit matrix recipe. Let $J=D_\ell r$, obtained by differentiating the known first formula. Then $D_\ell f=\Gamma(I-D_r^{-1}J)$ is invertible, and $L_p=\epsilon J(D_\ell f)^{-1}$. Its off-diagonal block supplies the coupling. The same costs $c^\pm$ from Theorem 1 fit unit balanced inputs in this unbalanced model with $f=0$ and $R(f)$ the unit tuple. Their values again equal $-\epsilon$. Equality of partition jets through $m-1$ yields equality of the derivatives of $R$ and hence of $\ell(f)$ through order $m-2$. For $m\geq 3$, invert and substitute into the value gradient to obtain equality of unbalanced jets through $m-1$. For $m=2$ the displayed gradient vanishes in both instances. $\square$

The KL penalties on the marginals alone do not give the same conclusion. To see this, remove entropy on the coupling and take two-point spaces on both sides, with counting measure for densities, diagonal cost zero and each off-diagonal cost equal to a constant $C>1$. These are metric costs on the same two-point set. For inputs $a,b$ near $(1,1)$ on each side, the diagonal plan with entries

$$
t_i=a_i^{\tau_1/(\tau_1+\tau_2)}b_i^{\tau_2/(\tau_1+\tau_2)}
$$

satisfies the optimality conditions. The derivatives in the used diagonal entries are zero by this formula. The derivatives in the unused entries are
$C+\tau_1\log(t_i/a_i)+\tau_2\log(t_j/b_j)$,
which are strictly positive on a common neighborhood for any two fixed constants $C,C'>1$. By convexity the diagonal plan is optimal for both costs, and its value is identical throughout the neighborhood. Thus local observed values can fail to identify even the simple metric cost without coupling entropy.

## Scope and prior results

The proofs use exact jets, which the exact value function on an open neighborhood determines. A finite jet measurement is different from finitely many black-box evaluations, or from observing the optimal coupling. The existing inverse regularized transport algorithms may start with that coupling, and inverse unbalanced learning from samples uses other observations. Here the coupling is a recovered intermediary. The positive theorems concern the specified compact positive-density entropy and KL models, and the counterexample concerns the stated unregularized KL model. These are proofs in prose. [*An exact and fast solution of the inverse Regularized Optimal Transport problem*](https://arxiv.org/abs/2609.01278) · [Andrade, Peyré, and Poon, *Learning from samples: inverse problems over measures*](https://arxiv.org/abs/2505.07124)
