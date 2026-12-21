# Prescribing a zero trajectory over a continuum of derivative orders

We use the convergence theorem of *A Gaussian heat equation for the motion of high Dirichlet derivatives* to identify the exact support of the limiting law and prescribe the motion of one simple zero together with the first spatial derivative at that zero.

## 1. Trajectory theorem

Use the hypotheses (1) and normalization (2) in the heat equation chapter. In the scalar zeta case these are
$$
 l=\log M,\quad V=Ml/\sqrt k,\quad
 F_\kappa(s)=\sum_{n\ge2}(\log n)^\kappa n^{-s},\quad
 s=\lambda k/l+it+\sqrt{2k}\,z/l ,
$$
$$
            X_M(\lambda,z)=
        \frac{M^{s-it}}{\pi^{1/4}\sqrt V\,l^{\lambda k}}
                        F_{\lambda k}(s).
$$
Here $V\to\infty$, $k$ grows faster than every fixed power of $\log M$, and $t$ is uniform over an arbitrary interval of length growing faster than every fixed power of $M$.

**Theorem.** Fix $0<a<b<\infty$, an integer $p\ge0$, and arbitrary complex $C^p$ functions $\gamma,\beta$ on $[a,b]$ with $\inf|\beta|>0$. For every $\epsilon>0$ there is a positive lower limiting proportion of ordinates for which a single analytic path $Z_M(\lambda)$ of simple zeros of $X_M(\lambda,\cdot)$ satisfies
$$
 \|Z_M-\gamma\|_{C^p([a,b])}
 +\|\partial_z X_M(\lambda,Z_M(\lambda))-\beta(\lambda)\|_{C^p([a,b])}
                       <\epsilon .                       \tag{1}
$$
Independent prescriptions hold simultaneously in the vector version of the heat theorem. The path is analytic in a complex neighborhood of the entire real interval. Thus even after restricting to integer orders $j\in[ak,bk]$, the zeros
$$
                 s_j=j/l+it+\sqrt{2k}\,Z_M(j/k)/l
$$
follow the prescribed rescaled curve on one branch. The drift $j/l$ is removed before the prescription. In particular (1) is compatible with predominantly rightward motion in the original variable.

## 2. Exact support of the limit

Let $\Omega=\{\Re\lambda>0\}$. The support of one limiting field on $\Omega\times\mathbb C$, in the topology of locally uniform convergence, is exactly
$$
      \mathcal H=\{U\text{ holomorphic}:
                       \partial_\lambda U=-\partial_z^2 U/4\}.
                                                        \tag{2}
$$
Inclusion in this closed space is the heat equation. As in §4 of the heat chapter, the support contains the closed linear span of
$$
               e^{-\lambda u^2/2-\sqrt2 uz},\qquad u\in\mathbb R .
$$
The same argument applies on compact sets of both variables. Indeed the expansion of the Gaussian integral along an orthonormal basis has tails small in mean square of compact suprema, and its finite coefficient vectors have full support. Taking finite differences in $u$ at zero gives every polynomial solution of the heat equation. To see this, the $n$-th derivative in $u$ has initial polynomial $(-\sqrt2 z)^n$ at $\lambda=0$, and a polynomial solution is uniquely determined by its initial polynomial by iterating the equation.

Every $U\in\mathcal H$ is a limit of polynomial solutions. Put $f(\lambda)=U(\lambda,0)$ and $g(\lambda)=\partial_zU(\lambda,0)$. Taylor expansion in $z$ gives
$$
 U(\lambda,z)=
 \sum_{n\ge0}(-4)^n\left(
    f^{(n)}(\lambda)\frac{z^{2n}}{(2n)!}
   +g^{(n)}(\lambda)\frac{z^{2n+1}}{(2n+1)!}\right).       \tag{3}
$$
Conversely any two holomorphic functions $f,g$ on $\Omega$ give a solution by (3). Cauchy's estimates on slightly larger compact subsets bound the derivatives by $C n! A^n$, ensuring local uniform convergence, including continuity of the map $(f,g)\mapsto U$. Each function on $\Omega$ is approximable by polynomials, for example by Taylor expansion on increasing disks centered at the positive integers $N$ with radii $N-1/N$ exhausting $\Omega$. Approximate both functions in (3) this way. The resulting sums terminate, proving the support assertion.

## 3. Interpolation on a moving graph

The following construction works on any open domain in the $\lambda$ plane. Given holomorphic $\Gamma,B$ there, there exists a unique solution of the heat equation, entire in $z$, satisfying
$$
         U(\lambda,\Gamma(\lambda))=0,\qquad
         \partial_z U(\lambda,\Gamma(\lambda))=B(\lambda).
                                                        \tag{4}
$$
Expand in the moving coordinate,
$$
 U(\lambda,z)=\sum_{n\ge0}A_n(\lambda)
                    \frac{(z-\Gamma(\lambda))^n}{n!}.
$$
The equation and the data force
$$
 A_0=0,\quad A_1=B,\qquad
 A_{n+2}=4\Gamma' A_{n+1}-4 A_n'.                         \tag{5}
$$
To check convergence, fix a compact subset of the domain with a closed $\rho$-neighborhood still in the domain. For a given $n$ bound the functions of index $j\le n$ on the closed $(n-j)\rho/n$ neighborhoods. The multiplication step in (5) costs at most $4\sup|\Gamma'|$ on this larger set, and each differentiation step costs at most $4n/\rho$ by Cauchy's estimate. Expanding the bound recursively produces at most $2^n$ terms and at most $n/2$ differentiation steps per term. Thus $\sup|A_n|\le C^{n+1} n^{n/2}$ on the original compact set. Division by $n!$ gives local uniform convergence for every bounded $z$ range. This proves (4) and uniqueness by (5).

## 4. Following one root

Approximate $\gamma,\beta$ arbitrarily closely in $C^p$ on the real interval by polynomials $\Gamma,B$, by approximating their highest derivatives uniformly and integrating with matching initial data. Choose the approximation so that $B$ is bounded away from zero there. On a sufficiently small closed complex neighborhood $K\subset\Omega$ of $[a,b]$ the same holds. Apply (4) to these two polynomials.

There exists a radius $r>0$ such that for each $\lambda\in K$ the disk $|z-\Gamma(\lambda)|\le r$ contains just its prescribed simple root. Indeed the remainder after the linear Taylor term is uniformly $O(|z-\Gamma|^2)$ there, with the linear coefficient bounded away from zero. Every analytic function sufficiently close to $U$ on a slightly enlarged compact tube therefore has one simple zero in each such disk by Rouché. Local analytic branches glue by uniqueness. Moreover the root converges uniformly to $\Gamma$ on $K$ as the perturbation tends to zero, using the uniform lower bound $|U|\gg|z-\Gamma|$ in the small disks. The spatial derivative evaluated at the perturbed root converges uniformly to $B$ by Cauchy's estimate. A final application of Cauchy's estimate on the real interval inside $K$ yields convergence of all derivatives through order $p$.

Choose these two approximations within the tolerance in (1). The required open neighborhood of $U$ has positive probability by (2). The open-set inequality for convergence in distribution gives the positive lower proportion of ordinates. The product support for independent coordinates proves the simultaneous version. $\square$
