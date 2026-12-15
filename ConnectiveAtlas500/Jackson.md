# A uniform curvature bound forces concentration

On the unit sphere write $d\sigma=dA/(4\pi)$, $\Delta=\operatorname{div}\nabla$ and let $\Pi_N$ project onto harmonics of degrees at most $N$. All integrals and norms use $d\sigma$. For a smooth conformal metric put
$$
 p=e^{2u},\qquad H=\frac{1-\Delta u}{p},\qquad
 m=\frac{\int p^2}{2\int p},\qquad T=\|H\|_\infty .
$$
Suppose $\Pi_N H=\Pi_N K$ for a smooth target $K$, with $N\ge1$. Set $r=\lfloor(N+1)/2\rfloor$ and $b=2r^2+2r-1$.

**Theorem.** If $K\le0$, then $mT\ge\sqrt{b/48}$. For $K=-1$ one has the stronger estimate
$$
 mT^2\ \ge\ \frac b{24}\left(1+\frac1{2m}\right).
$$
In particular, for the negative constant target and bounded $T$, the density ratio $m$ must grow at least quadratically in the number of harmonic degrees matched.

## A positive polynomial approximation

Let $P_l$ be Legendre polynomials normalized at one. Set
$$
 P(t)=\sum_{l=0}^{r-1}(2l+1)(1-l/r)P_l(t),\qquad
 y=(1-t)/2,\qquad W(t)=(1-y)P(t)^2.
$$
Write $[f]=\tfrac12\int_{-1}^1 f(t)\,dt$. For smooth $g$ the function
$$
 Jg(x)=\frac1{[W]}\int W(x\cdot z)g(z)\,d\sigma(z)
$$
has degree at most $2r-1\le N$, preserves the mean and preserves nonnegativity. We claim
$$
 \|g-Jg\|_1\le\frac3b\|\Delta g\|_1. \tag{1}
$$

Let $M_\theta$ be averaging on the circle at spherical distance $\theta$ from each center. In polar coordinates, integrating out the angular derivative gives
$$
 (\sin\theta\,\partial_\theta M_\theta g)'=\sin\theta\,M_\theta\Delta g.
$$
Rotational invariance gives $L^1$ contractivity. Integrating twice from zero bounds $\|M_\theta g-g\|_1$ by
$$
 \|\Delta g\|_1\int_0^\theta \frac{1-\cos s}{\sin s}\,ds
 =-\log(1-y)\|\Delta g\|_1,\qquad t=\cos\theta.
$$
Since $-(1-y)\log(1-y)\le y$, averaging gives the factor $[yP^2]/[W]$ in (1). To evaluate it, set $c_l=1-l/r$ for $0\le l\le r$. Legendre orthogonality and the recurrence $(2l+1)tP_l=(l+1)P_{l+1}+lP_{l-1}$ give
$$
 [P^2]=\sum_{l<r}(2l+1)c_l^2
 =\frac{(r+1)(r^2+r+1)}{6r},\qquad
 2[yP^2]=\sum_{l<r}(l+1)(c_l-c_{l+1})^2=\frac{r+1}{2r}.
$$
The ratio is $3/b$, as claimed.

## Proof of the bounds

Put $A=\int p$. Cauchy–Schwarz gives $A\le2m$ and $\|p\|_2\le2m$. The curvature equation yields
$$
 \Delta p=2p-2Hp^2+4p|\nabla u|^2,\qquad
 \|\Delta p\|_1=2\int(\Delta p)_-\le4T\int p^2=8mTA.
$$
Since $\int Hp=1$ and $Jp$ has degree at most $N$, (1) gives
$$
 1-\int KJp=\int H(p-Jp)\le\frac{24mT^2 A}{b}.
$$
For $K\le0$ the left side is at least one. For $K=-1$ it is $1+A$. Using $A\le2m$ gives both claims.

## A linear lower bound for every nonrealizable target

**Corollary.** Fix $m_0>0$ and a smooth $K$ of arbitrary sign which is not the curvature of any smooth metric conformal to the round one. For all sufficiently large $N$, every matching metric with $m\le m_0$ satisfies
$$
 \|H\|_\infty\ge c(K,m_0)N
$$
for some positive constant. The linear order matches the bounded-ratio construction in [the companion interpolation proof](Completion.md) for any fixed positive cap by choosing the baseline $c$ there with $1/(2c^2)<m_0$.

Suppose instead that there is a sequence with $N\to\infty$, $m\le m_0$ and $T=o(N)$. Suppress the sequence index initially. By integration by parts,
$$
 \int Hp^2=A+\frac12\int\frac{|\nabla p|^2}{p}.
$$
Hence $\|\nabla p\|_1^2\le 2AT\int p^2$ by Cauchy–Schwarz. Together with the bound on $\Delta p$ this gives
$$
 \|\Delta(p\phi)\|_1\le C_{m_0}(1+T)
  \big(\|\phi\|_{C^1}+\|\Delta\phi\|_\infty\big).
$$
Let $G$ invert $-\Delta$ on the mean-zero subspace and kill constants. For $\phi=1$ or $\phi=Gf$ with $f$ smooth and $\|f\|_\infty\le1$, the parenthesis is uniformly bounded. Indeed $\Delta Gf=\int f-f$ and the elliptic $W^{2,4}$ estimate controls the $C^1$ norm.

By orthogonality and (1),
$$
 \left|\int(H-K)p\phi\right|
 =\left|\int(H-K)(p\phi-J(p\phi))\right|
 \le C_{m_0,K}\frac{(1+T)^2}{b}\longrightarrow0 .
$$
The constant test gives $\int Kp\to1$. The other tests, by self-adjointness and $L^1$ duality against smooth bounded functions, give $\|G((H-K)p)\|_1\to0$.

Extract a subsequence $p_j\rightharpoonup p_*$ in $L^2$ using $\|p_j\|_2\le2m_0$. Compactness of $G$ on $L^2$ gives
$$
 u_j-\int u_j=G(H_jp_j)\longrightarrow G(Kp_*)\quad\text{in }L^1,
$$
and almost everywhere after further extraction. Jensen bounds $\int u_j$ above by $\tfrac12\log(2m_0)$. A subsequence with means tending to $-\infty$ would give $p_j\to0$ almost everywhere and hence in $L^1$ by uniform integrability, contradicting $\int Kp_j\to1$. Thus we can take the means converging to a finite $c$. The same uniform integrability now identifies the weak limit as
$$
 p_*=\exp(2(c+G(Kp_*))),\qquad \int Kp_*=1 .
$$
Consequently $u_*=c+G(Kp_*)$ is in $H^2$ and solves $1-\Delta u_*=K e^{2u_*}$. Sobolev embedding and elliptic regularity give smoothness, contradicting nonrealizability. $\square$

The same lower bound holds if $K$ has no realization with $m\le m_0$. Indeed weak lower semicontinuity gives $\int p_*^2\le\liminf_j\int p_j^2\le2m_0\int p_*$. Thus the limiting realization would also meet the cap.
