# P27: Horizontal Affine Rational Curves, Universal Chebyshev Classification, and the Projective Gap

**Problem P27.** *Existence of rational curves on an algebraic variety is undecidable.*

---

## Summary of What Is Proved vs. What Remains Open

1. **Already in `MathProofs` (`AbsoluteRationalChains/AbsoluteRationalChains.md`):** On a **fixed** smooth projective canonically polarized variety $Y/\mathbb{Q}$, deciding whether two input rational points $P_u, P_v \in Y(\mathbb{Q})$ can be joined by a **chain of rational curves** (over $\mathbb{Q}$, $\overline{\mathbb{Q}}$, or $\mathbb{C}$) is **unconditionally undecidable** ($\Sigma^0_1$-complete).
2. **New Theorem Proved Here (Unconditional — Horizontal Affine Rational Curves):** Given an affine algebraic variety $X/\mathbb{Q}$ equipped with a morphism $\pi \colon X \to \mathbb{A}^1_{\mathbb{Q}}$, it is **unconditionally undecidable** ($\Sigma^0_1$-complete) whether $X_{\mathbb{C}}$ admits a **horizontal affine rational curve** $\varphi \colon \mathbb{A}^1_{\mathbb{C}} \to X_{\mathbb{C}}$ (i.e., a morphism such that $\pi \circ \varphi \colon \mathbb{A}^1_{\mathbb{C}} \to \mathbb{A}^1_{\mathbb{C}}$ is **nonconstant** — of **arbitrary** degree $d \ge 1$, upgrading Denef (1978) from degree-$1$ sections to arbitrary-degree horizontal $\mathbb{A}^1$-curves!).
3. **Exact Remaining Gap to Full P27:**
   - For **unrestricted affine** $\mathbb{A}^1_{\mathbb{C}} \to X_{\mathbb{C}}$ (without requiring $\pi \circ \varphi$ nonconstant): the divisibility congruence $y_i - z_i = (T - 1) q_i$ creates a vertical affine line $\mathbb{A}^1_{q_i}$ in the fiber over $T = 1$. Eliminating this vertical $\mathbb{A}^1$ without forcing $T$ to be constant is the exact affine obstruction.
   - For **projective rational curves** $\mathbb{P}^1_{\mathbb{C}} \to X_{\mathbb{C}}$ on an input smooth projective variety $X/\mathbb{Q}$: compactifying $\mathbb{A}^1 \hookrightarrow \mathbb{P}^1$ replaces $\mathbb{C}[t]$ by $\mathbb{C}(t)$ (where Hilbert's tenth problem is famously open!), and smoothing rational chains from `AbsoluteRationalChains.md` into a single rational curve without creating spurious rational curves remains open.

---

## Lemma: Universal Chebyshev Classification for Arbitrary Nonconstant $T \in \mathbb{C}[t]$

**Lemma.** *Let $T \in \mathbb{C}[t] \setminus \mathbb{C}$ be **any** nonconstant polynomial (of arbitrary degree $d = \deg(T) \ge 1$). Then the set of solutions $(x, y) \in \mathbb{C}[t]^2$ to the Pell equation*
$$x^2 - (T^2 - 1) y^2 = 1$$
*is **exactly***
$$\bigl\{\pm \bigl(T_n(T),\ U_{n-1}(T)\bigr) : n \in \mathbb{Z}\bigr\},$$
*where $T_n, U_{n-1} \in \mathbb{Z}[X]$ are the Chebyshev polynomials defined by $(X + \sqrt{X^2 - 1})^n = T_n(X) + U_{n-1}(X)\sqrt{X^2 - 1}$ (with $U_{-1} = 0$ and $U_{-n-1} = -U_{n-1}$).*

*Proof.* Consider the ring $R = \mathbb{C}[t][\sqrt{T^2 - 1}]$ (well-defined since $T^2 - 1$ is not a square in $\mathbb{C}[t]$: if $T^2 - 1 = s^2$, then $(T - s)(T + s) = 1$ forces $T \in \mathbb{C}$). Solutions $(x, y) \in \mathbb{C}[t]^2$ to $x^2 - (T^2 - 1) y^2 = 1$ correspond bijectively to the multiplicative group
$$\mathcal{U}_T := \bigl\{\alpha = x + y\sqrt{T^2 - 1} \in R : \alpha \bar{\alpha} = 1\bigr\},$$
since $\alpha^{-1} = \bar{\alpha} = x - y\sqrt{T^2 - 1} \in R$. Clearly $-1 \in \mathcal{U}_T$ and $v := T + \sqrt{T^2 - 1} \in \mathcal{U}_T$.

Embed $R$ into the Laurent series field $\mathbb{C}((t^{-1}))$ by choosing the branch
$$\sqrt{T(t)^2 - 1} := T(t) \sum_{m=0}^{\infty} \binom{1/2}{m} (-T(t)^{-2})^m \in \mathbb{C}((t^{-1})),$$
whose leading term is $+T(t)$. Let $\nu(\alpha) := -\operatorname{ord}_{t^{-1}}(\alpha) \in \mathbb{Z}$ denote the degree in $t$. Then $\nu \colon \mathcal{U}_T \to \mathbb{Z}$ is a group homomorphism with $\nu(\bar{\alpha}) = -\nu(\alpha)$ and $\nu(v) = d$.

Take any $\alpha = x + y\sqrt{T^2 - 1} \in \mathcal{U}_T$:
- If $y = 0$, then $x^2 = 1$, so $\alpha = \pm 1$ and $\nu(\alpha) = 0$.
- If $y \neq 0$, then comparing degrees in $x^2 = 1 + (T^2 - 1) y^2$ gives $\deg(x) = d + \deg(y) \ge d \ge 1$. Moreover, the leading terms of $x$ and $y\sqrt{T^2 - 1}$ have the same degree $\deg(x)$ and equal squares, so one of $\alpha = x + y\sqrt{T^2 - 1}$ and $\bar{\alpha} = x - y\sqrt{T^2 - 1}$ has no cancellation of leading terms, hence has $\nu = \deg(x) \ge d$. Therefore $|\nu(\alpha)| = \deg(x) \ge d$.

Now let $\alpha \in \mathcal{U}_T$ be arbitrary. By Euclidean division, write $\nu(\alpha) = n d + r$ with $n \in \mathbb{Z}$ and $0 \le r < d$. Set $\beta := \alpha v^{-n} \in \mathcal{U}_T$. Then $0 \le \nu(\beta) = r < d$. By the dichotomy above, $\beta$ must have $y = 0$, so $\beta = \pm 1$. Hence $\alpha = \pm v^n = \pm(T_n(T) + U_{n-1}(T)\sqrt{T^2 - 1})$. $\blacksquare$

---

## Theorem: Undecidability of Horizontal Affine Rational Curves

**Theorem.** *There is a computable map taking any Diophantine polynomial $P \in \mathbb{Z}[z_1, \dots, z_k]$ to an affine variety $X_P \subset \mathbb{A}^{5k+1}_{\mathbb{Q}}$ equipped with the coordinate projection $\pi \colon X_P \to \mathbb{A}^1_{\mathbb{Q}}$, $(T, \mathbf{z}, \mathbf{w}, \mathbf{x}, \mathbf{y}, \mathbf{q}) \mapsto T$, such that the following are equivalent:*
1. *$P(n_1, \dots, n_k) = 0$ has a solution $(n_1, \dots, n_k) \in \mathbb{Z}^k$.*
2. *There exists a morphism $\varphi \colon \mathbb{A}^1_{\mathbb{C}} \to X_{P,\mathbb{C}}$ such that $\pi \circ \varphi \colon \mathbb{A}^1_{\mathbb{C}} \to \mathbb{A}^1_{\mathbb{C}}$ is **nonconstant** (of any degree $d \ge 1$).*
3. *There exists a **section** $\varphi \colon \mathbb{A}^1_{\mathbb{C}} \to X_{P,\mathbb{C}}$ (with $\pi \circ \varphi = \mathrm{id}_{\mathbb{A}^1}$).*

*Consequently, deciding whether an affine variety $X \to \mathbb{A}^1$ over $\mathbb{Q}$ admits a horizontal affine rational curve over $\mathbb{C}$ is **undecidable** ($\Sigma^0_1$-complete).*

*Proof.* Define $X_P \subset \mathbb{A}^{5k+1}_{\mathbb{Q}}$ with coordinates $T$ and $(z_i, w_i, x_i, y_i, q_i)_{i=1}^k$ by the equations:
$$\begin{aligned}
P(z_1, \dots, z_k) &= 0, \\
w_i^2 &= z_i^3 - 2 && (1 \le i \le k), \\
x_i^2 - (T^2 - 1) y_i^2 &= 1 && (1 \le i \le k), \\
y_i - z_i &= (T - 1) q_i && (1 \le i \le k).
\end{aligned}$$

**(1) $\Rightarrow$ (3) $\Rightarrow$ (2):** Suppose $P(n_1, \dots, n_k) = 0$ with $n_i \in \mathbb{Z}$. Set $T(t) = t$, $z_i(t) = n_i$, $w_i(t) = \sqrt{n_i^3 - 2} \in \mathbb{C}$, $x_i(t) = T_{n_i}(t)$, $y_i(t) = U_{n_i - 1}(t)$. Since $U_{n_i - 1}(1) = n_i$, the polynomial $U_{n_i - 1}(t) - n_i$ is divisible by $t - 1$ in $\mathbb{Z}[t]$, so $q_i(t) := (U_{n_i - 1}(t) - n_i)/(t - 1) \in \mathbb{Z}[t]$. This defines a section $\varphi \colon \mathbb{A}^1_{\mathbb{C}} \to X_{P,\mathbb{C}}$, which is in particular horizontal.

**(2) $\Rightarrow$ (1):** Suppose $\varphi = (T, \mathbf{z}, \mathbf{w}, \mathbf{x}, \mathbf{y}, \mathbf{q}) \colon \mathbb{A}^1_{\mathbb{C}} \to X_{P,\mathbb{C}}$ is a morphism with $T(t) \in \mathbb{C}[t] \setminus \mathbb{C}$ nonconstant.
- For each $i$, $(z_i(t), w_i(t))$ defines a morphism $\mathbb{A}^1_{\mathbb{C}} \to E_{\mathbb{C}}$ into the smooth elliptic curve $E \colon w^2 = z^3 - 2$ (discriminant $-1728 \neq 0$). Any morphism $\mathbb{A}^1_{\mathbb{C}} \to E_{\mathbb{C}}$ extends to $\mathbb{P}^1_{\mathbb{C}} \to E_{\mathbb{C}}$, which must be constant because $g(E) = 1 > 0$. Hence $z_i \in \mathbb{C}$ is constant for every $i$.
- By the Lemma applied to $T \in \mathbb{C}[t] \setminus \mathbb{C}$, for each $i$ there exist $\epsilon_i \in \{\pm 1\}$ and $m_i \in \mathbb{Z}$ such that $y_i(t) = \epsilon_i U_{m_i - 1}(T(t))$.
- Since $T$ is nonconstant and $\mathbb{C}$ is algebraically closed, choose $t_0 \in \mathbb{C}$ with $T(t_0) = 1$. Evaluating $y_i(t) - z_i = (T(t) - 1) q_i(t)$ at $t = t_0$ gives
  $$z_i = y_i(t_0) = \epsilon_i U_{m_i - 1}(1) = \epsilon_i m_i \in \mathbb{Z}.$$
- Finally, $P(z_1, \dots, z_k) = 0$ holds with $(z_1, \dots, z_k) \in \mathbb{Z}^k$.

Undecidability follows from Matiyasevich's theorem (DPRM). $\blacksquare$

*(Remark: Note that this also gives unconditional undecidability of **pointed** affine rational curves $\varphi \colon (\mathbb{A}^1_{\mathbb{C}}, 0, 1) \to X_{\mathbb{C}}$ with $\pi(\varphi(0)) = 0, \pi(\varphi(1)) = 2$, since any such curve is automatically horizontal!)*
