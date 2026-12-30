# Stability in the complex Hanner inequality for prime twists

We combine the phase Hessian of the [many-function complex Hanner inequality](../CrossBranchResolutions/HANNER.md) with the character twists of prime coefficients familiar from the Artin and automorphic setting of [*gln*](https://github.com/constantterm/gln). The coefficients may in particular be finite lists of Hecke data. No bounds on them are assumed.

Fix $1\le p<2$. Take $m$ distinct primes $\ell_i\le N$, an integer $k\ge2$ and a prime $q>2N^k$. Average uniformly over Dirichlet characters modulo $q$ of either one prescribed parity, or over all characters. Write $\xi_i$ for independent uniform unit complex numbers.

Let $f_i\in L^p(\mu)$ be complex, $W=\sum_i |f_i|^p$, $T=\int W>0$, $d\nu=W\,d\mu/T$, $x_i=|f_i|^p/W$ off the null set for $\nu$ where $W=0$, and $y=\int x\,d\nu$.

**Theorem.** With $c_p=(2-p)15^{(p-4)/2}/16$ and some $C_p$ depending only on $p$,
$$
\begin{aligned}
\mathbb E_\chi\Big\|\sum_i\chi(\ell_i)f_i\Big\|_p^p
&\ge \mathbb E_\xi\Big|\sum_i\xi_i\|f_i\|_p\Big|^p\\
&\quad+c_p T m^{1-2/p}\int\|x-y\|_1^2\,d\nu\\
&\quad-C_p k^{-p/2}\int\Big(\sum_i|f_i|^2\Big)^{p/2}\,d\mu .
\end{aligned}
$$
The exponent of $m$ in the stability term is optimal uniformly in $k$. The error is at most $C_p k^{-p/2}T$.

## Matching finite moments

For scalar coefficients with $\sum|a_i|^2=1$ put $X=|\sum\chi(\ell_i)a_i|^2$ and let $Y$ be the independent phase version. For $1\le j\le k$,
$$
\mathbb E X^j=\mathbb E Y^j\le j!.
$$
Indeed orthogonality on a parity class allows equal or opposite residues of two products of $j$ primes. Opposite residues are impossible and equal residues imply equality of integers, hence equality of multiplicities. The bound follows by replacing one of the two multinomial coefficients in the expansion by $j!$.

Put $\alpha=p/2$. Approximate $t^\alpha$ on $[0,16k]$ by the degree $k$ truncation $P$ of the cosine expansion of $(8k)^\alpha(1+\cos\theta)^\alpha$ in the variable $\cos\theta=t/(8k)-1$. The raw integrals
$$
b_j=\int_0^\pi (1+\cos\theta)^\alpha\cos(j\theta)\,d\theta
$$
satisfy $(\alpha+j+1)b_{j+1}=(\alpha-j)b_j$ by integrating the derivative of $\cos^{2\alpha+1}(\theta/2)\sin((j+1/2)\theta)$. Thus $|b_j|\ll_p(j+1)^{-1-2\alpha}$ by the product formula, and the absolutely convergent series gives uniform error $O_p(k^{-\alpha})$ after scaling. For $t\ge16k$ each Chebyshev polynomial of degree $j\le k$ at $u=t/(8k)-1$ has absolute value at most $(2u)^j\le(t/(4k))^k$. Thus $|P(t)|+t^\alpha\ll_p k^\alpha(t/(4k))^k$ there. Its expected tail under either law is $O_p(k^\alpha 4^{-k})$ by the moment bound. Since the expectations of $P$ agree, the two fractional moments differ by at most $C_p k^{-p/2}$. Scaling and integrating proves the required replacement estimate.

## Curvature on the simplex

For interior $x$ put $a_i=x_i^{1/p}$, $A=\sum a_i^2$, $S=\sum a_i\xi_i$, $R=\varepsilon+|S|^2$, $F_\varepsilon(x)=\mathbb E R^{p/2}$ with $\varepsilon>0$. Write $u_i+iv_i=\bar S\xi_i$, $C_{ij}=\Re(\bar\xi_i\xi_j)$, $w=R^{(p-4)/2}$ and $D=\operatorname{diag}(a_i^{p-1})$. Twice differentiating gives
$$
pD F_\varepsilon'' D=\mathbb E w[RC-(p-1)R\operatorname{diag}(u_i/a_i)+(p-2)uu^\top].
$$
Since $\partial_{\theta_j}R=-2a_jv_j$ for $\xi_j=e^{i\theta_j}$, integrating the derivative of $R^{p/2-1}v_i$ gives
$$
\mathbb E wR\operatorname{diag}(u_i/a_i)=\mathbb E w[RC-(2-p)vv^\top].
$$
Using $RC=uu^\top+vv^\top+\varepsilon C$ gives
$$
D F_\varepsilon'' D=(2-p)\mathbb E w[vv^\top+\varepsilon C/p].
$$

For a real tangent vector $h$ decompose $D^{-1}h=b+\lambda a$ with $b\perp a$. Put $B=\sum b_i\xi_i$, $V=\Im(\bar S B)$. Since $C$ is positive semidefinite and $v\cdot a=0$, the Hessian on $h$ is at least $(2-p)\mathbb E wV^2$. Orthogonality of the sines of pairwise phase differences gives
$$
\mathbb E V^2=\tfrac12\sum_{i<j}(a_i b_j-a_j b_i)^2=A\|b\|_2^2/2.
$$
By Cauchy–Schwarz and the independent phase moment bound,
$$
\mathbb E |S|^2 V^2\le\mathbb E|S|^4|B|^2\le\sqrt{48} A^2\|b\|_2^2 .
$$
For nonzero $h$ we have $b\ne0$ by tangency. Jensen with weights $V^2$ gives $\mathbb E wV^2\ge(\varepsilon+14A)^{(p-4)/2} A\|b\|_2^2/2$. Take $0<\varepsilon\le m^{1-2/p}\le A\le1$. From $h_i=a_i^{p-1}b_i+\lambda x_i$ and $\sum h_i=0$ we get
$$
\|h\|_1\le2\Big(\sum a_i^{2p-2}\Big)^{1/2}\|b\|_2\le2m^{1/p-1/2}\|b\|_2.
$$
Hence $F_\varepsilon''[h,h]\ge2c_p m^{1-2/p}\|h\|_1^2$. Integrate along the segment from $y$ to $x$ and average. The linear term cancels. Mixing the profiles with the uniform vector and passing to the limit includes the boundary by continuity. Letting $\varepsilon$ decrease to zero gives the theorem since $TF_0(y)$ is the stated scalar phase moment and $T\int F_0(x)d\nu$ is the independent phase average for the functions.

## Sharp dimension dependence

Take $m=2r+1$ and two equiprobable profiles, each putting half its mass on the first coordinate and the other half uniformly on one of two disjoint blocks of size $r$. Take $f_i=x_i^{1/p}$ so $T=1$. Each distance to the mean is $1/2$. Jensen over the tail phases gives $F_0(y)\ge1/2$, while the second moment bound and concavity give
$$
F_0(x)\le(2^{-2/p}+r(2r)^{-2/p})^{p/2}\le1/2+(p/4)r^{1-2/p}.
$$
The independent phase gap thus has at most the asserted order. For fixed $m$ let $k$ tend to infinity with admissible prime moduli. The replacement estimate forces the same obstruction for either parity.
