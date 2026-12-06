# A sharp grid-composition bound for quadratic Hopf–Lax evolution

Ábel Czupor's deterministic counterexamples to the 2021 KPZ characterization use quadratic Hopf–Lax evolutions with cost $\kappa(x-y)^2/t$ for two choices of $\kappa$. Czupor’s release includes a Lean proof of nonuniqueness for the axioms of the 2021 question. The finite-grid composition estimate below is proved in prose. [Czupor, Nonuniqueness under the published KPZ fixed-point axioms](https://czupor.me/research/problem-449/)

Let $G=\{a,a+\delta,\ldots,a+N\delta\}$ be a nonempty finite uniform grid of spacing $\delta>0$. For $\kappa,t>0$ and $f:G\to\mathbb R$, define
$$
Q_t^G f(x)=\max_{y\in G}\bigl(f(y)-\kappa(x-y)^2/t\bigr).
$$
Then for every $s,t>0$ and $x\in G$,
$$
0\le Q_{s+t}^G f(x)-Q_t^G(Q_s^G f)(x)
  \le \frac{\kappa(s+t)\delta^2}{4st}.
$$

For fixed $x,y\in G$, expand the two-step cost through $z\in G$.
$$
\frac{\kappa(z-y)^2}{s}+\frac{\kappa(x-z)^2}{t}
=\frac{\kappa(x-y)^2}{s+t}+
  \frac{\kappa(s+t)}{st}
  \left(z-\frac{ty+sx}{s+t}\right)^2.
$$
The minimum of the last square is the squared distance to $G$. The weighted average lies in the grid interval and has a nearest grid point within $\delta/2$. Taking the maximum of the scores $f(y)$ minus the respective costs gives both inequalities. This is the rounding error in a finite min-plus kernel composition.

The coefficient is sharp uniformly in the time parameters. Take $G=\{0,\delta\}$, $s=t$, $x=0$, and $f(\delta)$ sufficiently larger than $f(0)$ that both maximizations choose $y=\delta$. Then the weighted average is exactly halfway between the grid points. Both separating values in Czupor’s example are also attained exactly on a grid of spacing $1/4$ containing $0,1/4,1/2$. With $f(y)=y$ and $(t,x)=(1,0)$, the optimizing source is $1/(2\kappa)$, giving $1/4$ for $\kappa=1$ and $1/8$ for $\kappa=2$. This example concerns the 2021 characterization. The 2026 formulation includes Brownian spatial increment stationarity. [Quastel’s 2026 formulation](https://epubs.siam.org/doi/10.1137/25M1805643)
