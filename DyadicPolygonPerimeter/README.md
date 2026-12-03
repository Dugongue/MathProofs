# The perimeter gap for small polygons of power-of-two order

**Credit.** Part of this may already follow from Bingane's construction ([Bingane, arXiv:2106.11831v2](https://arxiv.org/abs/2106.11831v2)); no priority is claimed for statements that follow from it.

Let $M_n$ be the largest perimeter among convex $n$-gons of diameter one, $U_n=2n\sin(\pi/(2n))$, and $D_n=U_n-M_n$. No general exact value for $M_{2^k}$ was located. The octagon is known. Guo and Luo's revised preprint expressly claims computer-assisted global proofs and uniqueness for $n=16,32,64$. Mulansky and Potschka give a numerical candidate at $128$. The following deductions are informal. No numerical search or verification of the published certificates was used. [Guo and Luo, v2](https://arxiv.org/abs/2608.08001v2) · [Mulansky and Potschka](https://doi.org/10.1007/s10107-025-02244-x)

Three results follow.

1. For every dyadic $n\ge32$, the difference body of every maximizer has exactly $2n$ vertices on the unit circle.
2. Along powers of two, $0<D_n\le\exp(-(\log n)^2/\log 2+O(\log n))$. In particular $M_n$ and $U_n$ agree to every algebraic order in $1/n$.
3. An explicit finite minimum $Q_n$ over signs, involving only regular-polygon data and two-by-two Gram matrices, satisfies $D_n=Q_n(1+O(n^4\sqrt{Q_n}))$ as $n$ tends to infinity through powers of two. The relative error decays faster than every inverse power. This does not identify the exact winning signs.

## 1. A uniform saturation criterion

Put $\mu=\pi/n$ and $f(t)=2\sin(t/2)$. The centrally symmetric difference body $Z=P-P$ lies in the closed unit disk, has at most $2n$ vertices, and has perimeter twice that of $P$. In one half of its boundary, let $\omega_j$ be the angular width of the outward normal cone at vertex $z_j$, and $\eta_j$ the midpoint direction of that cone. Write $z_j=r_j e^{i\phi_j}$ and $\delta_j=\eta_j-\phi_j$, using the principal difference. The widths in one half sum to $\pi$. Integrating the support function over each cone gives
$$
 \operatorname{per}(P)=\sum_j f(\omega_j)r_j\cos\delta_j.
$$
These difference-body and closure coordinates come from the zonogon literature. The proof below makes the geometric estimates uniform in $n$. [Guo and Luo, §§3–4](https://arxiv.org/html/2608.08001v2#S3)

**Criterion.** If a maximizing polygon has deficit $\varepsilon<\mu^3/8192$ and $n\ge8$, then its difference body has $2n$ genuine vertices, all of radius one.

Pad the half-list with zero widths to have $n$ entries. Define $h(t)=f(\mu)+f'(\mu)(t-\mu)-f(t)$. The deficit is the sum of the nonnegative $h(\omega_j)$ and $f(\omega_j)(1-r_j\cos\delta_j)$. At either endpoint of $[\mu/2,3\mu/2]$, Taylor's theorem and $-f''(t)=\sin(t/2)/2$ give $h(t)\ge\mu^2\sin(\mu/4)/16\ge\mu^3/(32\pi)$. The tangent deficit increases away from $\mu$. Every width therefore lies strictly inside this interval, so every vertex is genuine. Also $f(\omega_j)\ge\mu/\pi$, which implies $r_j\cos\delta_j>0$ and
$$
 1-\cos\delta_j\le\pi\varepsilon/\mu,\qquad |\delta_j|<\mu/16.
$$
Here $1-\cos t\ge 2t^2/\pi^2$ on $[-\pi,\pi]$. The midpoint directions are pairwise separated modulo $\pi$ by at least $\mu/2$, since each consecutive midpoint gap is the average of two widths.

Take the cyclically ordered half-vertices, with $z_n=-z_0$. There are signs $c_j$ selecting one edge from each opposite pair, and the sole closure equation is $\sum c_j(z_{j+1}-z_j)=\sum a_j z_j=0$, with $a_0=-c_0-c_{n-1}$ and $a_j=c_{j-1}-c_j$ for $j>0$. Conversely any sufficiently small perturbation preserving this equality, strict convex order and the disk constraints gives a polygon of diameter at most one. Sort the selected edges by direction to obtain its boundary. Its difference body has precisely the prescribed pairs of opposite edges. Maximization for diameter at most one is equivalent to maximization for diameter one by scaling.

Suppose $r_r<1$. The perimeter gradient in the variable $z_j$ is the vector $g_j=f(\omega_j)e^{i\eta_j}$, by differentiating the two incident edge lengths in the half-perimeter. If $a_r=0$, the vertex is free and $g_r\ne0$ contradicts stationarity. Some other $a_j$ is nonzero since $a_rz_r\ne0$. Move $z_j$ along its circle and move $z_r$ by $-a_j/a_r$ times its displacement. This is a two-sided feasible variation because $z_r$ is interior. Since $|a_j/a_r|=1$, stationarity gives
$$
 |\sin(\eta_r-\phi_j)|
 =\frac{f(\omega_j)}{f(\omega_r)}|\sin\delta_j| < 3\mu/16.
$$
The ratio is at most $\sin(3\mu/4)/\sin(\mu/4)\le3$. Thus the projective angular distance between $\eta_r$ and $\eta_j$ is at most $\arcsin(3\mu/16)+|\delta_j|<7\mu/16$, using $\arcsin t\le 2t$ in this range. This contradicts the midpoint separation and proves the criterion.

**The threshold holds for every dyadic $n\ge32$.** Bingane constructs a feasible polygon with perimeter $U_n\cos(d/2)$, where $|d|<\mu$ and
$$
 \sin d=\tan(2\mu)\tan\mu\,(\cos d-\cos\mu).
$$
For $\mu<1/10$ this gives $0\le d\le2\mu^4$ using $\tan(2\mu)\tan\mu<3\mu^2$, $1-\cos\mu\le\mu^2/2$, and $\sin d\ge 9d/10$ for $0\le d\le\mu$. Consequently $\varepsilon\le(\pi/2)\mu^8<\mu^3/8192$. This proof for $n\ge32$ uses the analytic construction alone. [Bingane, Theorem 1 and equation (6a)](https://optimization-online.org/wp-content/uploads/2021/06/8430.pdf)

## 2. Exactly closing a Thue–Morse polygon

Set $n=2^k$, $\zeta=e^{i\mu}$, and start with the regular half-zonogon $z_j=\zeta^j$. Take $c_j=(-1)^{s_2(j)}$, where $s_2(j)$ counts the ones in the binary expansion of $j$. Its closure error is the complex vector
$$
 R=(\zeta-1)\sum_{j=0}^{n-1}c_j\zeta^j
   =(\zeta-1)\prod_{h=0}^{k-1}(1-\zeta^{2^h}).
$$
Expanding the product proves the identity. The chord bound $|1-e^{it}|\le |t|$ gives
$$
 |R|\le \mu\,\pi^k 2^{-k(k+1)/2}.
$$

The coefficients $a_1$ and $a_{1+n/2}$ are opposite and have magnitude two. Their radial directions differ by exactly $\pi/2$. Rotate these two vertices through angles $s,t$, together with their antipodal partners. The change in closure is
$$
 a_1\zeta(e^{is}-1)+a_{1+n/2}\,i\zeta(e^{it}-1).
$$
After a rigid rotation and division by two this is a fixed smooth map, independent of $n$, with orthogonal unit derivative columns at zero. Its inverse near zero supplies $|s|+|t|\le C|R|$ and cancels $R$ exactly. For large $k$ these displacements are $o(\mu)$, so all gaps stay positive and the sign reconstruction yields a convex $n$-gon of diameter one.

Only four gaps change, their changes sum to zero, and $|f''|=O(\mu)$ along them. Hence the perimeter loss is at most $C'\mu|R|^2$. Substitution gives the claimed superpolynomial bound, with natural logarithms. Strict positivity of $D_n$ also follows directly: equality forces $n$ equal cone widths and zero radial and angular losses, hence the regular $2n$-gon as difference body. Closure would then give a sign polynomial of degree $n-1$ vanishing at $\zeta$, whose minimal polynomial is $X^n+1$.

## 3. A discrete approximation with vanishing relative error

Normalize the first angle to zero. Let $s_j=\phi_j-j\mu$, with $s_0=s_n=0$, and let $B$ take these $n-1$ free variables to their $n$ consecutive differences. For a fixed sign code write
$$
 R_c=\sum a_j\zeta^j,\qquad J_cs=\sum a_j i\zeta^j s_j,\qquad
 w=\tfrac14\sin(\mu/2).
$$
Identify complex vectors with real two-vectors. Define
$$
 q_c=w\,R_c^T\big[J_c(B^TB)^{-1}J_c^T\big]^{-1}R_c,
 \qquad Q_n=\min_c q_c.
$$
Assign $+\infty$ when $J_c$ lacks rank two. In fact the number of nonzero $a_j$ is odd (count sign flips from $c_0$ to $-c_0$ over the half-cycle). A one-term code cannot close, and with three or more terms at least two free columns are present, in distinct projective directions. The inverse of this pair of columns has norm $O(n)$ since the directions are separated modulo $\pi$ by at least $\mu$ at the regular point. All constants below are independent of the code.

The matrix formula is the minimum of $w\|Bs\|_2^2$ subject to $R_c+J_cs=0$, by weighted least squares. For the Thue–Morse code the orthogonal pair already gives $q_c=O(\mu |R|^2)$. In particular both $Q_n$ and $D_n$ are smaller than any fixed inverse power.

For detail on the error, write $b=\|Bs\|_2$ and note $\|s\|_2\le nb$ by summing differences. If $b$ is superpolynomially small, Taylor expansion of the unsigned perimeter gives loss $wb^2(1+O(nb))$. The closure remainder after the linear term has magnitude $O(\|s\|_2^2)$. One can thus pass from linear closure to exact closure by a further angle change of norm $O(n^3b^2)$ in the two chosen coordinates. Indeed their derivative inverse still has norm $O(n)$ at $s$, since $\|s\|_2=o(1/n)$; the second derivative norm of that two-coordinate map is bounded absolutely. Applying the inverse derivative to the error and using contraction on a ball of twice the first-step radius works whenever $n^2\|s\|_2^2=o(1)$. In the reverse direction the same bound follows by solving the two-column linear equation once. These changes alter $b$ by $O(n^3b^2)$.

Start with the least-squares minimizer for the code attaining $Q_n$. The corrected angles remain in increasing order and reconstruct a feasible polygon. This gives $D_n\le Q_n(1+O(n^4\sqrt{Q_n}))$. Conversely, apply saturation to a global optimizer. Its gaps are in $[\mu/2,3\mu/2]$ by applying the tangent-deficit argument of Section 1 to the chord gaps themselves. Taylor's theorem now gives $b^2=O(nD_n)$, so the reverse linear correction is valid and $Q_n\le D_n(1+O(n^4\sqrt{D_n}))$. Combining the estimates proves the relative-error assertion. The two inequalities compare optimal *values*. They allow distinct codes to exchange order on the scale of the error. An arithmetic comparison that certifies the exact winning code for every $k$ is still missing.
