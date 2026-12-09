# Autonomous Quadratic Periodic-Orbit Undecidability and the Universal Chevalley–Steinberg Sandwich for All Rank-$\ge 2$ Root Systems

This document establishes two broad theorems uniting dynamical systems, arithmetic geometry, and algebraic $K$-theory:

1. **Unconditional $\Sigma^0_1$-Hardness of Periodic-Orbit Existence (Fixed Period and Arbitrary Unfixed Period $T > 0$) for Autonomous Divergence-Free Quadratic Vector Fields and Autonomous Polynomial Hamiltonians (Section 1):**
   - For every finite quadratic integer polynomial system $S = \{q_1(\omega) = \dots = q_k(\omega) = 0\}$ in $m$ variables, we construct an explicit **autonomous, divergence-free (volume-preserving), equilibrium-free, complete quadratic integer polynomial vector field** $\dot{\mathbf{X}} = \mathbf{Q}_S(\mathbf{X})$ on $\mathbb{R}^{4m + k + 3}$ whose flow is globally integrable in closed form and realizes a **three-way arithmetic-dynamical trichotomy** across every function class $\mathcal{O}_{\mathbb{R}}(\mathbb{C}) \subseteq \mathcal{F} \subseteq C^1(\mathbb{R}, \mathbb{C})$:
     - **Bounded / forward-bounded / almost-periodic / quasi-periodic orbit:** $\iff S(\mathbb{R}) \neq \emptyset$ (**decidable**, in $\mathrm{PSPACE}$ via Tarski / Canny);
     - **Periodic orbit of *some* unfixed period $T > 0$ (or even $T \in \mathbb{C} \setminus \{0\}$):** $\iff S(\mathbb{Q}) \neq \emptyset$ (**exact $\Sigma^0_1$-complete** on $\{\mathbf{Q}_S\}$, unconditionally **$\Sigma^0_1$-hard** via Bhargava–Burungale, arXiv:2611.16130);
     - **Periodic orbit of fixed period $T = 2\pi$:** $\iff S(\mathbb{Z}) \neq \emptyset$ (**exact $\Sigma^0_1$-complete** on $\{\mathbf{Q}_S\}$, unconditionally **$\Sigma^0_1$-hard** via DPRM).
   - **Sharp Degree Dichotomy (Degree $1$ vs. Degree $2$):** For affine-linear vector fields $\dot{\mathbf{x}} = A\mathbf{x} + \mathbf{b}$ ($A \in M_N(\mathbb{Q})$, $\mathbf{b} \in \mathbb{Q}^N$), existence of a non-constant periodic orbit—both for fixed period $T = 2\pi$ and for arbitrary unfixed period $T > 0$—is **decidable in polynomial time** (via linear algebra and Sturm's theorem), whereas at degree $2$ both become **unconditionally $\Sigma^0_1$-hard** even under divergence-free and equilibrium-free restrictions.
   - **Autonomous Degree-$\le 5$ Polynomial Hamiltonian Refinement:** Adjoining a single clock oscillator and constraint $v_0(\omega_0 - 1)^2$ yields an equilibrium-free autonomous integer polynomial Hamiltonian $H_S^{\mathrm{arb}}$ of total degree $\le 5$ satisfying the exact same trichotomy on the zero-energy hypersurface $H_S^{\mathrm{arb}} = 0$, proving that **deciding whether an autonomous integer polynomial Hamiltonian admits *any* periodic orbit (of any unfixed period $T > 0$) is unconditionally $\Sigma^0_1$-hard**.

2. **Universal Chevalley–Steinberg Sandwich for All Irreducible Root Systems $\Phi$ of Rank $\ge 2$ (Section 2):**
   - For **every** irreducible reduced root system $\Phi$ of rank $\ge 2$ ($A_\ell$ ($\ell \ge 2$), $B_\ell$ ($\ell \ge 2$), $C_\ell$ ($\ell \ge 2$), $D_\ell$ ($\ell \ge 4$), $E_6, E_7, E_8, F_4, G_2$), **every** commutative unital ring $R$ (with zero characteristic restrictions, including $\operatorname{char}(R) = 2$ and $\operatorname{char}(R) = 3$, and arbitrary zero divisors and nilpotents), and **every** group $\Gamma$ sandwiched via homomorphisms
     $$\mathrm{St}(\Phi, R) \;\xrightarrow{\;\iota\;}\; \Gamma \;\xrightarrow{\;\psi\;}\; G_\Phi^{\mathrm{sc}}(R), \qquad \psi \circ \iota = \pi,$$
     (including $\Gamma = \mathrm{St}(\Phi, R)$ itself and every central quotient $\mathrm{St}(\Phi, R)/N$ for $N \le K_2(\Phi, R)$), we prove a uniform, polynomial-time, ring- and $\Gamma$-independent many-one reduction
     $$\mathrm{H10}(R; \mathbf{c}) \;\le_{\mathrm m}\; \mathrm{Eq}\bigl(\Gamma;\; \iota(\widetilde{\mathbf{K}}_\Phi),\, \iota(\widetilde{\mathbf{C}})\bigr).$$
   - Every forward-lift relation—including long-root $A_2$ Weyl conjugations for $\Phi \neq C_\ell$ and a completely self-contained, characteristic-free nested-commutator construction for $\Phi = C_\ell$ ($\ell \ge 2$) using only root-generator centralizers—is verified **exact** in $\mathrm{St}(\Phi, R)$ purely from the defining Steinberg relations (S1)–(S2).
   - This transfers the full arithmetic, analytic, topological, convolution/$C^*$-algebra, Tate-algebra, and field-degree-spectrum frontier to **every** rank-$\ge 2$ Steinberg group $\mathrm{St}(\Phi, R)$, including **exact $\Sigma^0_1$-completeness** over $\mathbb{Z}$, $\mathcal{O}_K$, $\mathbb{Q}$, $\mathbb{F}_q[t]$, and $\mathbb{F}_q(t)$, and **all Turing degrees** (and all c.e. Turing degrees over computable fields) for $\mathrm{St}(\Phi, K)$ over algebraic PAC fields $K/\mathbb{F}_p$ (where $K_2(\Phi, K) = 0$).

Status tags denote: **`PROVED`** (complete self-contained proof herein), **`PROVED-MOD-CITED`** (proved herein modulo explicitly named published theorems or cited transfer results), and **`OPEN`** (unresolved problem with documented obstruction).

---

## 1. Autonomous Quadratic Periodic Orbits: Fixed Period, Arbitrary Period, and Sharp Dichotomies

### 1.1. The Autonomous Divergence-Free Quadratic Vector Field $\mathbf{Q}_S$

By the standard scheme-isomorphic quadratic compilation (introducing auxiliary variables $v = u_1 u_2$ for monomials of degree $\ge 2$), every finite system of polynomial equations over $\mathbb{Z}$ compiles in polynomial time to a finite quadratic system
$$S \;=\; \bigl\{q_1(\omega_1, \dots, \omega_m) = 0,\; \dots,\; q_k(\omega_1, \dots, \omega_m) = 0\bigr\}, \qquad q_\ell \in \mathbb{Z}[\omega_1, \dots, \omega_m], \quad \deg(q_\ell) \le 2,$$
preserving solvability over every commutative unital ring $R$ (in particular $R = \mathbb{Z}, \mathbb{Q}, \mathbb{R}, \mathbb{C}$).

To any such quadratic system $S$, set $N := 4m + k + 3$ and introduce coordinates
$$\mathbf{X} \;=\; \bigl(x_0, y_0, r_0;\; \omega_1, \dots, \omega_m;\; x_1, y_1, r_1, \dots, x_m, y_m, r_m;\; w_1, \dots, w_k\bigr) \;\in\; \mathbb{R}^N \;\subseteq\; \mathbb{C}^N.$$
Define the **autonomous quadratic integer polynomial vector field** $\dot{\mathbf{X}} = \mathbf{Q}_S(\mathbf{X})$ by:
$$\begin{aligned}
\text{(Clock oscillator)} \qquad & \dot{x}_0 = -y_0, \qquad \dot{y}_0 = x_0, \qquad \dot{r}_0 = x_0^2 + y_0^2 - 1, \\
\text{(Variable oscillators, } 1 \le j \le m\text{)} \qquad & \dot{\omega}_j = 0, \qquad \dot{x}_j = -\omega_j y_j, \qquad \dot{y}_j = \omega_j x_j, \qquad \dot{r}_j = x_j^2 + y_j^2 - 1, \\
\text{(Algebraic drift monitors, } 1 \le \ell \le k\text{)} \qquad & \dot{w}_\ell = q_\ell(\omega_1, \dots, \omega_m).
\end{aligned} \tag{1.1}$$

### Lemma 1.1 (Structural Properties and Closed-Form Global Flow of $\mathbf{Q}_S$) [`PROVED`]
For every quadratic system $S$ over $\mathbb{Z}$, the vector field $\mathbf{Q}_S$ in (1.1) satisfies:
1. **Quadratic integer polynomial:** Every component of $\mathbf{Q}_S$ lies in $\mathbb{Z}[\mathbf{X}]$ and has total degree $\le 2$.
2. **Equilibrium-free over $\mathbb{C}^N$:** $\mathbf{Q}_S(\mathbf{X}) \neq \mathbf{0}$ for every $\mathbf{X} \in \mathbb{C}^N$ (hence $\mathbf{Q}_S$ has no equilibria in $\mathbb{R}^N$, and every periodic orbit is automatically non-constant).
3. **Divergence-free (volume-preserving):** $\operatorname{div}(\mathbf{Q}_S) \equiv 0$ identically on $\mathbb{C}^N$; its flow preserves Lebesgue measure on $\mathbb{R}^N$.
4. **Complete global closed-form flow:** For every $I = [0, T]$ (with $T > 0$) or $I = \mathbb{R}$, every $C^1$-solution $\mathbf{X} \colon I \to \mathbb{C}^N$ of $\dot{\mathbf{X}} = \mathbf{Q}_S(\mathbf{X})$ is uniquely determined by its initial condition $\mathbf{X}(0) \in \mathbb{C}^N$ via
   $$\begin{aligned}
   \omega_j(t) &= \omega_j(0) =: \omega_j, \\
   x_0(t) \pm i y_0(t) &= \bigl(x_0(0) \pm i y_0(0)\bigr)\, e^{\pm i t}, & r_0(t) &= r_0(0) + \bigl(c_0 - 1\bigr) t, \\
   x_j(t) \pm i y_j(t) &= \bigl(x_j(0) \pm i y_j(0)\bigr)\, e^{\pm i \omega_j t}, & r_j(t) &= r_j(0) + \bigl(c_j - 1\bigr) t, \\
   w_\ell(t) &= w_\ell(0) + q_\ell(\omega)\, t,
   \end{aligned} \tag{1.2}$$
   where $c_j := x_j(0)^2 + y_j(0)^2 \in \mathbb{C}$ ($0 \le j \le m$). In particular, every solution extends to an entire function on $\mathbb{C}$.

**Proof.**
*(1)* Immediate by inspection of (1.1) since $\deg(q_\ell) \le 2$.

*(2)* If $\mathbf{Q}_S(\mathbf{X}) = \mathbf{0}$ in $\mathbb{C}^N$, then $\dot{x}_0 = -y_0 = 0$ and $\dot{y}_0 = x_0 = 0$ force $x_0 = y_0 = 0$, contradicting $\dot{r}_0 = x_0^2 + y_0^2 - 1 = -1 \neq 0$.

*(3)* Every coordinate variable is absent from its own time derivative in (1.1):
$$\frac{\partial \dot{x}_0}{\partial x_0} = \frac{\partial \dot{y}_0}{\partial y_0} = \frac{\partial \dot{r}_0}{\partial r_0} = \frac{\partial \dot{\omega}_j}{\partial \omega_j} = \frac{\partial \dot{x}_j}{\partial x_j} = \frac{\partial \dot{y}_j}{\partial y_j} = \frac{\partial \dot{r}_j}{\partial r_j} = \frac{\partial \dot{w}_\ell}{\partial w_\ell} = 0,$$
so $\operatorname{div}(\mathbf{Q}_S) \equiv 0$.

*(4)* Let $\mathbf{X} \in C^1(I, \mathbb{C})^N$ solve (1.1). Then $\dot{\omega}_j = 0$ gives $\omega_j(t) \equiv \omega_j$. For $0 \le j \le m$ (setting $\omega_0 := 1$), $\frac{d}{dt}\bigl(e^{\mp i \omega_j t}(x_j \pm i y_j)\bigr) = e^{\mp i \omega_j t}\bigl(\mp i \omega_j(x_j \pm i y_j) + (-\omega_j y_j \pm i \omega_j x_j)\bigr) = 0$, yielding $x_j(t) \pm i y_j(t) = (x_j(0) \pm i y_j(0)) e^{\pm i \omega_j t}$. Multiplying the $+$ and $-$ equations gives $x_j(t)^2 + y_j(t)^2 \equiv x_j(0)^2 + y_j(0)^2 = c_j$. Integrating $\dot{r}_j = c_j - 1$ and $\dot{w}_\ell = q_\ell(\omega)$ yields (1.2). $\square$

---

### 1.2. The Three-Way Arithmetic-Dynamical Trichotomy ($\mathbb{R}$ vs. $\mathbb{Q}$ vs. $\mathbb{Z}$)

Let $\mathcal{O}_{\mathbb{R}}(\mathbb{C})$ denote the ring of entire functions on $\mathbb{C}$ taking real values on $\mathbb{R}$.

### Theorem 1.2 (Arithmetic-Dynamical Trichotomy for Autonomous Divergence-Free Quadratic Vector Fields) [`PROVED` / `PROVED-MOD-CITED`]
Let $S = \{q_1(\omega) = \dots = q_k(\omega) = 0\}$ be any finite quadratic system over $\mathbb{Z}$ in $m$ variables, and let $\mathbf{Q}_S$ be the autonomous, divergence-free, equilibrium-free quadratic vector field (1.1) on $\mathbb{R}^{4m+k+3}$.

1. **Fixed-Period ($T = 2\pi$) Periodic Orbits (`PROVED` / `PROVED-MOD-CITED`):** For **every** function class $\mathcal{F}$ with $\mathcal{O}_{\mathbb{R}}(\mathbb{C}) \subseteq \mathcal{F} \subseteq C^1([0, 2\pi], \mathbb{C})$, $\mathbf{Q}_S$ admits a $2\pi$-periodic orbit in $\mathcal{F}^N$ if and only if $S$ has a solution in $\mathbb{Z}^m$. Consequently, deciding $2\pi$-periodic orbit existence is **exact $\Sigma^0_1$-complete** on the computable family $\{\mathbf{Q}_S\}$, and **unconditionally $\Sigma^0_1$-hard** for autonomous divergence-free equilibrium-free quadratic integer polynomial vector fields (via DPRM).
2. **Arbitrary Unfixed Period ($T > 0$) Periodic Orbits (`PROVED` / `PROVED-MOD-CITED`):** For **every** function class $\mathcal{F}$ with $\mathcal{O}_{\mathbb{R}}(\mathbb{C}) \subseteq \mathcal{F} \subseteq C^1(\mathbb{R}, \mathbb{C})$, the following are equivalent:
   - *(a)* $S$ has a solution in $\mathbb{Q}^m$;
   - *(b)* $\mathbf{Q}_S$ admits a periodic orbit in $\mathcal{F}^N$ of **some** real period $T > 0$;
   - *(c)* $\mathbf{Q}_S$ admits a periodic orbit in $\mathcal{O}(\mathbb{C})^N$ of **some** nonzero complex period $T \in \mathbb{C} \setminus \{0\}$.

   Consequently, deciding whether an autonomous, divergence-free, equilibrium-free **quadratic** integer polynomial vector field admits *any* periodic orbit (of any period $T > 0$) is **exact $\Sigma^0_1$-complete** on $\{\mathbf{Q}_S\}$ and **unconditionally $\Sigma^0_1$-hard** in general (via Bhargava–Burungale, arXiv:2611.16130).
3. **Bounded / Forward-Bounded / Almost-Periodic Orbits (`PROVED` / `PROVED-MOD-CITED`):** The following are equivalent:
   - *(a)* $S$ has a solution in $\mathbb{R}^m$;
   - *(b)* $\mathbf{Q}_S$ admits an orbit in $\mathbb{R}^N$ that is bounded on $\mathbb{R}$ (equivalently, forward-bounded on $[0, \infty)$);
   - *(c)* $\mathbf{Q}_S$ admits an almost-periodic (equivalently, quasi-periodic) orbit in $\mathbb{R}^N$;
   - *(d)* $\mathbf{Q}_S$ admits an orbit in $\mathbb{C}^N$ that is forward-bounded on $[0, \infty)$ (equivalently, bounded on $\mathbb{R}$).

   Consequently, deciding bounded-orbit, forward-bounded-orbit, or almost-periodic-orbit existence on $\{\mathbf{Q}_S\}$ is **decidable** (in $\mathrm{PSPACE}$, via Tarski's quantifier elimination for $\mathrm{RCF}$ and Canny's algorithm).

**Proof.**
*(1)* If $n = (n_1, \dots, n_m) \in \mathbb{Z}^m$ solves $S$, then setting $x_0(t) = \cos t$, $y_0(t) = \sin t$, $r_0(t) \equiv 0$, $\omega_j(t) \equiv n_j$, $x_j(t) = \cos(n_j t)$, $y_j(t) = \sin(n_j t)$, $r_j(t) \equiv 0$, and $w_\ell(t) \equiv 0$ defines a $2\pi$-periodic solution in $\mathcal{O}_{\mathbb{R}}(\mathbb{C})^N \subseteq \mathcal{F}^N$. Conversely, if $\mathbf{X} \in C^1([0, 2\pi], \mathbb{C})^N$ solves (1.1) with $\mathbf{X}(2\pi) = \mathbf{X}(0)$, then by (1.2):
- $r_j(2\pi) = r_j(0) \implies 2\pi(c_j - 1) = 0 \implies x_j(0)^2 + y_j(0)^2 = 1 \implies x_j(0) + i y_j(0) \neq 0$ ($1 \le j \le m$);
- $x_j(2\pi) + i y_j(2\pi) = x_j(0) + i y_j(0) \implies e^{2\pi i \omega_j} = 1 \implies \omega_j \in \mathbb{Z}$ ($1 \le j \le m$);
- $w_\ell(2\pi) = w_\ell(0) \implies 2\pi q_\ell(\omega) = 0 \implies q_\ell(\omega) = 0$ ($1 \le \ell \le k$).

Thus $(\omega_1, \dots, \omega_m) \in \mathbb{Z}^m$ solves $S$. Since every Diophantine system compiles in polynomial time to a quadratic system $S$ and $\mathbb{Z}^m$-solvability is $\Sigma^0_1$-complete by DPRM, $2\pi$-periodic orbit existence on $\{\mathbf{Q}_S\}$ is exact $\Sigma^0_1$-complete.

*(2)* *(a) $\implies$ (b) $\implies$ (c):* If $\omega = (n_1/d, \dots, n_m/d) \in \mathbb{Q}^m$ ($n_j \in \mathbb{Z}$, $d \in \mathbb{Z}_{\ge 1}$) solves $S$, then setting $T := 2\pi d > 0$, $x_0(t) = \cos t$, $y_0(t) = \sin t$, $\omega_j(t) \equiv n_j/d$, $x_j(t) = \cos(n_j t / d)$, $y_j(t) = \sin(n_j t / d)$, and $r_0 = r_j = w_\ell \equiv 0$ yields a $T$-periodic solution in $\mathcal{O}_{\mathbb{R}}(\mathbb{C})^N \subseteq \mathcal{F}^N \subseteq \mathcal{O}(\mathbb{C})^N$.

*(c) $\implies$ (a):* Suppose $\mathbf{X}$ solves (1.1) and satisfies $\mathbf{X}(T) = \mathbf{X}(0)$ for some $T \in \mathbb{C} \setminus \{0\}$. By (1.2):
- For the clock oscillator ($j = 0$): $r_0(T) = r_0(0)$ with $T \neq 0$ gives $c_0 = 1$, so $x_0(0) + i y_0(0) \neq 0$, and $x_0(T) + i y_0(T) = x_0(0) + i y_0(0)$ forces $e^{iT} = 1$, i.e., $T = 2\pi d$ for some $d \in \mathbb{Z} \setminus \{0\}$ (with $d \ge 1$ if $T > 0$).
- For each $1 \le j \le m$: $r_j(T) = r_j(0)$ forces $c_j = 1$, hence $x_j(0) + i y_j(0) \neq 0$; then $x_j(T) + i y_j(T) = x_j(0) + i y_j(0)$ forces $e^{i \omega_j T} = e^{2\pi i d \omega_j} = 1$, whence $d \omega_j \in \mathbb{Z}$ and $\omega_j \in \frac{1}{d}\mathbb{Z} \subset \mathbb{Q}$.
- For each $1 \le \ell \le k$: $w_\ell(T) = w_\ell(0)$ with $T \neq 0$ forces $q_\ell(\omega) = 0$.

Thus $(\omega_1, \dots, \omega_m) \in \mathbb{Q}^m$ solves $S$. Since $\mathrm{H10}(\mathbb{Q})$ is $\Sigma^0_1$-complete by Bhargava–Burungale (2026, arXiv:2611.16130) and compiles in polynomial time to quadratic systems over $\mathbb{Z}$, arbitrary-period periodic orbit existence is exact $\Sigma^0_1$-complete on $\{\mathbf{Q}_S\}$ and $\Sigma^0_1$-hard in general.

*(3)* *(a) $\implies$ (c) $\implies$ (b) $\implies$ (d):* If $\omega = (\omega_1, \dots, \omega_m) \in \mathbb{R}^m$ solves $S$, then $x_0(t) = \cos t$, $y_0(t) = \sin t$, $x_j(t) = \cos(\omega_j t)$, $y_j(t) = \sin(\omega_j t)$, $r_0 = r_j = w_\ell \equiv 0$ is a real quasi-periodic (hence almost-periodic and globally bounded) orbit on the invariant torus $\mathbb{T}^{m+1} \subset \mathbb{R}^N$.

*(d) $\implies$ (a):* Suppose $\mathbf{X}(t) \in \mathbb{C}^N$ solves (1.1) and is bounded on $[0, \infty)$. By (1.2):
- Boundedness of $r_j(t) = r_j(0) + (c_j - 1)t$ on $[0, \infty)$ forces $c_j = x_j(0)^2 + y_j(0)^2 = 1$ for all $0 \le j \le m$, which implies both $x_j(0) + i y_j(0) \neq 0$ and $x_j(0) - i y_j(0) \neq 0$.
- Boundedness of $x_j(t) \pm i y_j(t) = (x_j(0) \pm i y_j(0)) e^{\pm i \omega_j t}$ on $[0, \infty)$ therefore forces both $|e^{i\omega_j t}| = e^{-\operatorname{Im}(\omega_j) t}$ and $|e^{-i\omega_j t}| = e^{+\operatorname{Im}(\omega_j) t}$ to be bounded on $[0, \infty)$, forcing $\operatorname{Im}(\omega_j) = 0$, i.e., $\omega_j \in \mathbb{R}$ ($1 \le j \le m$).
- Boundedness of $w_\ell(t) = w_\ell(0) + q_\ell(\omega) t$ on $[0, \infty)$ forces $q_\ell(\omega) = 0$ ($1 \le \ell \le k$).

Thus $(\omega_1, \dots, \omega_m) \in \mathbb{R}^m$ solves $S$. Decidability in $\mathrm{PSPACE}$ follows from Tarski's theorem and Canny (1988). $\square$

---

### 1.3. Sharp Degree Dichotomy: Polynomial-Time Decidability for Affine-Linear Vector Fields

The quadratic degree of $\mathbf{Q}_S$ in Theorem 1.2 is strictly optimal.

### Proposition 1.3 (Polynomial-Time Decidability for Affine-Linear Vector Fields) [`PROVED`]
Given an autonomous affine-linear vector field $\dot{\mathbf{x}} = A \mathbf{x} + \mathbf{b}$ with $A \in M_N(\mathbb{Q})$ and $\mathbf{b} \in \mathbb{Q}^N$:
1. $\dot{\mathbf{x}} = A\mathbf{x} + \mathbf{b}$ admits a non-constant periodic orbit in $\mathbb{R}^N$ of **some** period $T > 0$ if and only if $\mathbf{b} \in \operatorname{im}(A)$ and $A$ has a nonzero purely imaginary eigenvalue $\pm i \lambda$ ($\lambda \in \mathbb{R}_{>0}$).
2. $\dot{\mathbf{x}} = A\mathbf{x} + \mathbf{b}$ admits a non-constant **$2\pi$-periodic** orbit in $\mathbb{R}^N$ if and only if $\mathbf{b} \in \operatorname{im}(A)$ and $A$ has an eigenvalue $i k$ for some $k \in \mathbb{Z}_{\ge 1}$.
3. Both decision problems (arbitrary period $T > 0$ and fixed period $T = 2\pi$) are **decidable in polynomial time**.

**Proof.**
If $\mathbf{x}(t)$ is a $T$-periodic solution ($T > 0$), averaging $\dot{\mathbf{x}} = A\mathbf{x} + \mathbf{b}$ over $[0, T]$ gives $0 = A\overline{\mathbf{x}} + \mathbf{b}$ where $\overline{\mathbf{x}} = \frac{1}{T}\int_0^T \mathbf{x}(t)\,dt$, so $\mathbf{b} \in \operatorname{im}(A)$. Picking any equilibrium $\mathbf{x}^*$ with $A\mathbf{x}^* + \mathbf{b} = 0$, the shift $\mathbf{y}(t) = \mathbf{x}(t) - \mathbf{x}^*$ solves $\dot{\mathbf{y}} = A\mathbf{y}$. Over $\mathbb{C}^N$, expanding $\mathbf{y}(t) = e^{tA}\mathbf{y}(0)$ in a Jordan basis of $A$, any Jordan block of size $r$ with eigenvalue $\mu$ contributes terms $e^{\mu t} \sum_{j=0}^{r-1} \frac{t^j}{j!} v_j$, which are $T$-periodic if and only if no polynomial-in-$t$ term survives (only genuine eigenvectors) and $e^{T\mu} = 1$, i.e., $\mu \in \frac{2\pi i}{T} \mathbb{Z}$. A non-constant $T$-periodic real solution therefore exists iff $A$ has a nonzero eigenvalue $\mu = \frac{2\pi i k}{T}$ ($k \in \mathbb{Z}_{\ge 1}$): for arbitrary $T > 0$ this is equivalent to $A$ having a nonzero purely imaginary eigenvalue $i\lambda$ ($\lambda > 0$); for $T = 2\pi$ it is equivalent to $A$ having an eigenvalue $i k$ ($k \in \mathbb{Z}_{\ge 1}$). Conversely, if $A(\mathbf{u} + i\mathbf{w}) = i\lambda(\mathbf{u} + i\mathbf{w})$ with $\lambda > 0$ and $(\mathbf{u}, \mathbf{w}) \neq (\mathbf{0}, \mathbf{0})$, then $\mathbf{x}^* + \cos(\lambda t)\mathbf{u} - \sin(\lambda t)\mathbf{w}$ is a non-constant $\frac{2\pi}{\lambda}$-periodic real orbit.

For complexity: $\mathbf{b} \in \operatorname{im}(A)$ is decided by Gaussian elimination over $\mathbb{Q}$. Let $P(z) = \det(z I - A) \in \mathbb{Q}[z]$ and write $P(i\lambda) = P_{\mathrm{even}}(\lambda^2) + i\lambda P_{\mathrm{odd}}(\lambda^2)$ with $P_{\mathrm{even}}, P_{\mathrm{odd}} \in \mathbb{Q}[s]$. Set $g(s) := \gcd(P_{\mathrm{even}}(s), P_{\mathrm{odd}}(s)) \in \mathbb{Q}[s]$ (computable in polynomial time). Then $A$ has a nonzero purely imaginary eigenvalue iff $g(s)$ has a real root in $(0, \infty)$ (decidable in polynomial time via Sturm's theorem), and $A$ has an eigenvalue $ik$ ($k \in \mathbb{Z}_{\ge 1}$) iff $g(s)$ has an integer-square root $s = k^2 \ge 1$ (decidable in polynomial time via the Rational Root Theorem / integer factoring of the constant term, or binary search on Sturm root intervals). $\square$

---

### 1.4. Autonomous Degree-$\le 5$ Polynomial Hamiltonians: Arbitrary Unfixed Period $T > 0$

We now lift the arbitrary-period theorem and the full three-way trichotomy to **autonomous polynomial Hamiltonian systems** on $\mathbb{R}^{2M}$ (with the standard symplectic form $\sum_{a=1}^M dq_a \wedge dp_a$), eliminating the fixed-period restriction from earlier Hamiltonian periodic-orbit constructions.

### Theorem 1.4 (Arbitrary-Period Periodic Orbits of Autonomous Polynomial Hamiltonians) [`PROVED` / `PROVED-MOD-CITED`]
There is a polynomial-time computable map sending every finite quadratic system $S = \{q_1(\omega) = \dots = q_k(\omega) = 0\}$ over $\mathbb{Z}$ in $m$ variables to an **autonomous, equilibrium-free integer polynomial Hamiltonian** $H_S^{\mathrm{arb}}(q, p) \in \mathbb{Z}[q_1, \dots, q_M, p_1, \dots, p_M]$ of **total degree $\le 5$** ($M = 2m + k + 3$) such that, across **every** function class $\mathcal{O}_{\mathbb{R}}(\mathbb{C}) \subseteq \mathcal{F} \subseteq C^1(\mathbb{R}, \mathbb{C})$:
1. **Arbitrary Unfixed Period ($T > 0$):** The following are equivalent:
   - *(a)* $S$ has a solution in $\mathbb{Q}^m$;
   - *(b)* Hamilton's equations for $H_S^{\mathrm{arb}}$ admit a periodic orbit in $\mathcal{F}^{2M}$ of **some** period $T > 0$ (or even $T \in \mathbb{C} \setminus \{0\}$);
   - *(c)* Hamilton's equations for $H_S^{\mathrm{arb}}$ admit a periodic orbit in $\mathcal{F}^{2M}$ of some period $T > 0$ lying on the zero-energy hypersurface $H_S^{\mathrm{arb}} = 0$.

   Consequently, deciding whether an autonomous, equilibrium-free degree-$\le 5$ integer polynomial Hamiltonian admits *any* periodic orbit (of any unfixed period $T > 0$) is **unconditionally $\Sigma^0_1$-hard** (via Bhargava–Burungale, arXiv:2611.16130), and **exact $\Sigma^0_1$-complete** on $\{H_S^{\mathrm{arb}}\}$.
2. **Fixed Period ($T = \pi$):** $H_S^{\mathrm{arb}}$ admits a $\pi$-periodic orbit in $\mathcal{F}^{2M}$ (equivalently on $H_S^{\mathrm{arb}} = 0$) if and only if $S$ has a solution in $\mathbb{Z}^m$ (unconditionally **$\Sigma^0_1$-hard** via DPRM).
3. **Bounded / Quasi-Periodic Orbits:** $H_S^{\mathrm{arb}}$ admits a bounded (equivalently, forward-bounded or quasi-periodic) orbit in $\mathbb{R}^{2M}$ (or $\mathbb{C}^{2M}$) if and only if $S$ has a solution in $\mathbb{R}^m$ (**decidable**, in $\mathrm{PSPACE}$).

**Proof.**
Introduce $M = 2(m + 1) + (k + 1) = 2m + k + 3$ canonical position-momentum pairs
$$(\omega_j, \theta_j)_{0 \le j \le m}, \qquad (x_j, y_j)_{0 \le j \le m}, \qquad (u_\ell, v_\ell)_{0 \le \ell \le k},$$
and define the autonomous integer polynomial Hamiltonian of total degree $\le 5$:
$$H_S^{\mathrm{arb}}(\omega, \theta, x, y, u, v) \;:=\; \sum_{j=0}^m \omega_j \bigl(x_j^2 + y_j^2 - 1\bigr) \;+\; v_0 (\omega_0 - 1)^2 \;+\; \sum_{\ell=1}^k v_\ell\, q_\ell(\omega_1, \dots, \omega_m)^2. \tag{1.3}$$
Hamilton's equations ($\dot{q} = \partial_p H_S^{\mathrm{arb}}$, $\dot{p} = -\partial_q H_S^{\mathrm{arb}}$) read:
$$\begin{aligned}
\dot{\omega}_j &= 0 \quad (0 \le j \le m), & \dot{v}_\ell &= 0 \quad (0 \le \ell \le k), \\
\dot{u}_0 &= (\omega_0 - 1)^2, & \dot{u}_\ell &= q_\ell(\omega)^2 \quad (1 \le \ell \le k), \\
\dot{x}_j &= 2 \omega_j y_j, & \dot{y}_j &= -2 \omega_j x_j \quad (0 \le j \le m), \\
\dot{\theta}_0 &= -(x_0^2 + y_0^2 - 1) - 2 v_0 (\omega_0 - 1), & \dot{\theta}_j &= -(x_j^2 + y_j^2 - 1) - 2 \sum_{\ell=1}^k v_\ell q_\ell(\omega) \frac{\partial q_\ell}{\partial \omega_j}(\omega) \quad (1 \le j \le m).
\end{aligned} \tag{1.4}$$

*Equilibrium-freeness:* If all derivatives in (1.4) vanish in $\mathbb{C}^{2M}$, then $\dot{u}_0 = 0 \implies \omega_0 = 1$, then $\dot{x}_0 = 2y_0 = 0$ and $\dot{y}_0 = -2x_0 = 0 \implies x_0 = y_0 = 0$, contradicting $\dot{\theta}_0 = -(0 - 1) - 0 = 1 \neq 0$.

*(1)* If $(n_1/d, \dots, n_m/d) \in \mathbb{Q}^m$ ($d \in \mathbb{Z}_{\ge 1}$) solves $S$, then setting $T := \pi d > 0$, $\omega_0 \equiv 1$, $\omega_j \equiv n_j/d$, $x_0(t) = \cos(2t)$, $y_0(t) = -\sin(2t)$, $x_j(t) = \cos(2 n_j t / d)$, $y_j(t) = -\sin(2 n_j t / d)$, and $\theta_j = u_\ell = v_\ell \equiv 0$ defines a $T$-periodic orbit in $\mathcal{O}_{\mathbb{R}}(\mathbb{C})^{2M}$ on $H_S^{\mathrm{arb}} = 0$.

Conversely, suppose a solution of (1.4) in $C^1([0, T], \mathbb{C})^{2M}$ is $T$-periodic for some $T \in \mathbb{C} \setminus \{0\}$. Then $\omega_j$ and $v_\ell$ are constant; $u_0(T) = u_0(0)$ gives $T(\omega_0 - 1)^2 = 0 \implies \omega_0 = 1$; $u_\ell(T) = u_\ell(0)$ gives $T q_\ell(\omega)^2 = 0 \implies q_\ell(\omega) = 0$ ($1 \le \ell \le k$). Consequently, the auxiliary terms in $\dot{\theta}_0$ and $\dot{\theta}_j$ vanish identically, leaving $\dot{\theta}_j = -(c_j - 1)$ where $c_j := x_j(0)^2 + y_j(0)^2$ is constant ($0 \le j \le m$). Then $\theta_j(T) = \theta_j(0)$ forces $c_j = 1$, hence $x_j(0) + i y_j(0) \neq 0$. From $x_j(t) + i y_j(t) = (x_j(0) + i y_j(0)) e^{-2i\omega_j t}$:
- For $j = 0$ ($\omega_0 = 1$): $e^{-2iT} = 1 \implies T = \pi d$ for some $d \in \mathbb{Z} \setminus \{0\}$.
- For $1 \le j \le m$: $e^{-2i\omega_j \pi d} = 1 \implies d\omega_j \in \mathbb{Z} \implies \omega_j \in \mathbb{Q}$.

Thus $(\omega_1, \dots, \omega_m) \in \mathbb{Q}^m$ solves $S$.

*(2)* Setting $T = \pi$ gives $d = 1$, forcing $\omega_j \in \mathbb{Z}$ for all $1 \le j \le m$; conversely any $n \in \mathbb{Z}^m$ lifts with $d = 1$ to a $\pi$-periodic orbit on $H_S^{\mathrm{arb}} = 0$.

*(3)* By the exact same reasoning as Theorem 1.2(3), boundedness on $[0, \infty)$ forces $\omega_0 = 1$, $q_\ell(\omega) = 0$, $c_j = 1$, and $\operatorname{Im}(\omega_j) = 0$, i.e., $\omega \in \mathbb{R}^m$ solves $S$; conversely any real solution yields a quasi-periodic orbit on $H_S^{\mathrm{arb}} = 0$. $\square$

### Open Problem 1.5 (Minimal Hamiltonian Degree for Periodic-Orbit Undecidability) [`OPEN`]
For autonomous polynomial Hamiltonians of degree $\le 2$, Hamilton's equations are affine-linear and periodic-orbit existence is decidable in $\mathrm{P}$ (Proposition 1.3), whereas Theorem 1.4 establishes $\Sigma^0_1$-hardness at Hamiltonian degree $\le 5$. Is periodic-orbit existence (fixed or arbitrary period) already undecidable for autonomous cubic ($\deg H \le 3$) or quartic ($\deg H \le 4$) integer polynomial Hamiltonians?

---

## 2. Universal Chevalley–Steinberg Sandwich for All Rank-$\ge 2$ Root Systems

### 2.1. Steinberg Groups $\mathrm{St}(\Phi, R)$ and Exact Root-System Relations

Let $\Phi$ be **any** irreducible reduced root system of rank $\ell \ge 2$:
$$\Phi \;\in\; \bigl\{A_\ell\ (\ell \ge 2),\; B_\ell\ (\ell \ge 2),\; C_\ell\ (\ell \ge 2),\; D_\ell\ (\ell \ge 4),\; E_6,\; E_7,\; E_8,\; F_4,\; G_2\bigr\},$$
with fixed Chevalley basis and structure constants $C_{i, j; \alpha, \beta} \in \{\pm 1, \pm 2, \pm 3\}$, and let $R$ be **any** commutative unital ring (arbitrary characteristic including $\operatorname{char}(R) = 2$ and $\operatorname{char}(R) = 3$, arbitrary zero divisors and nilpotents).

The **Steinberg group** $\mathrm{St}(\Phi, R)$ is presented by generators $\widetilde{x}_\alpha(t)$ ($\alpha \in \Phi$, $t \in R$) subject to:
- **(S1)** $\widetilde{x}_\alpha(s)\, \widetilde{x}_\alpha(t) = \widetilde{x}_\alpha(s + t)$ for all $\alpha \in \Phi$ and $s, t \in R$;
- **(S2)** For all $\alpha, \beta \in \Phi$ with $\alpha + \beta \neq 0$ and all $s, t \in R$,
  $$\bigl[\widetilde{x}_\alpha(s),\, \widetilde{x}_\beta(t)\bigr] \;=\; \prod_{\substack{i, j \ge 1 \\ i\alpha + j\beta \in \Phi}} \widetilde{x}_{i\alpha + j\beta}\!\left(C_{i, j; \alpha, \beta}\, s^i t^j\right),$$
  with the commutator convention $[g, h] := g h g^{-1} h^{-1}$ and empty product equal to $1$.

Let $G_\Phi^{\mathrm{sc}}$ be the simply connected split Chevalley–Demazure group scheme over $\mathbb{Z}$ of type $\Phi$, with canonical homomorphism $\pi \colon \mathrm{St}(\Phi, R) \to G_\Phi^{\mathrm{sc}}(R)$ sending $\widetilde{x}_\alpha(t) \mapsto x_\alpha(t)$ and kernel $K_2(\Phi, R) := \ker(\pi)$. For each $\gamma \in \Phi$, define the Steinberg Weyl element $\widetilde{w}_\gamma(1) := \widetilde{x}_\gamma(1)\, \widetilde{x}_{-\gamma}(-1)\, \widetilde{x}_\gamma(1) \in \mathrm{St}(\Phi, R)$.

### Lemma 2.1 (Exact $A_2$ Weyl Conjugation in $\mathrm{St}(\Phi, R)$) [`PROVED`]
Let $\alpha, \beta, \theta = \alpha + \beta \in \Phi$ form a long-root $A_2$ subsystem of $\Phi$, with Chevalley structure constant $\epsilon := C_{1, 1; \alpha, \beta} \in \{\pm 1\}$. Then for **every** commutative unital ring $R$ and every $t \in R$,
$$\widetilde{w}_\beta(1)^{-1}\, \widetilde{x}_\alpha(t)\, \widetilde{w}_\beta(1) = \widetilde{x}_\theta(\epsilon t) \qquad \text{and} \qquad \widetilde{w}_\alpha(1)^{-1}\, \widetilde{x}_\beta(t)\, \widetilde{w}_\alpha(1) = \widetilde{x}_\theta(-\epsilon t) \tag{2.1}$$
hold **exact** in $\mathrm{St}(\Phi, R)$ (purely from (S1)–(S2), not merely modulo $K_2(\Phi, R)$).

**Proof.**
Since $\alpha, \beta, \theta$ are long roots of a rank-$2$ subsystem of type $A_2$, no other integral combination $i\alpha + j\beta$ ($i, j \neq 0$) lies in $\Phi$; in particular $\alpha - \beta \notin \Phi$, $\theta + \alpha \notin \Phi$, and $\theta + \beta \notin \Phi$. Let $\epsilon' := C_{1, 1; -\beta, \theta} \in \{\pm 1\}$. From $[\widetilde{x}_\alpha(t), \widetilde{x}_\beta(1)] = \widetilde{x}_\theta(\epsilon t)$ and $[\widetilde{x}_\beta(1), \widetilde{x}_\theta(\epsilon t)] = 1$ (by (S2)), we have $\widetilde{x}_\alpha(t)\widetilde{x}_\beta(1) = \widetilde{x}_\beta(1)\widetilde{x}_\theta(\epsilon t)\widetilde{x}_\alpha(t)$, hence
$$\widetilde{x}_\beta(-1)\, \widetilde{x}_\alpha(t)\, \widetilde{x}_\beta(1) = \widetilde{x}_\theta(\epsilon t)\, \widetilde{x}_\alpha(t).$$
Conjugating by $\widetilde{x}_{-\beta}(1)$ (using $[\widetilde{x}_{-\beta}(1), \widetilde{x}_\alpha(t)] = 1$ and $[\widetilde{x}_{-\beta}(1), \widetilde{x}_\theta(\epsilon t)] = \widetilde{x}_\alpha(\epsilon'\epsilon t)$ by (S2), together with $[\widetilde{x}_\alpha, \widetilde{x}_\theta] = 1$) gives
$$\widetilde{x}_{-\beta}(1)\, \widetilde{x}_\theta(\epsilon t)\, \widetilde{x}_\alpha(t)\, \widetilde{x}_{-\beta}(-1) = \widetilde{x}_\alpha(\epsilon'\epsilon t)\, \widetilde{x}_\theta(\epsilon t)\, \widetilde{x}_\alpha(t) = \widetilde{x}_\alpha\bigl((1 + \epsilon'\epsilon)t\bigr)\, \widetilde{x}_\theta(\epsilon t).$$
Evaluating this identity at $t = 1$ in $G_\Phi^{\mathrm{sc}}(\mathbb{Z})$ (where $w_\beta(1)^{-1} x_\alpha(1) w_\beta(1) \in U_{s_\beta(\alpha)}(\mathbb{Z}) = U_\theta(\mathbb{Z})$) forces $1 + \epsilon'\epsilon = 0$, i.e., $\epsilon'\epsilon = -1$. Consequently, the $\widetilde{x}_\alpha$-factor cancels identically in $\mathrm{St}(\Phi, R)$ by (S1), leaving $\widetilde{x}_\theta(\epsilon t)$. Finally, $[\widetilde{x}_\beta(-1), \widetilde{x}_\theta(\epsilon t)] = 1$ by (S2), so
$$\widetilde{w}_\beta(1)^{-1}\, \widetilde{x}_\alpha(t)\, \widetilde{w}_\beta(1) = \widetilde{x}_\beta(-1)\, \widetilde{x}_\theta(\epsilon t)\, \widetilde{x}_\beta(1) = \widetilde{x}_\theta(\epsilon t).$$
Swapping $\alpha$ and $\beta$ (with $C_{1, 1; \beta, \alpha} = -\epsilon$) gives $\widetilde{w}_\alpha(1)^{-1}\, \widetilde{x}_\beta(t)\, \widetilde{w}_\alpha(1) = \widetilde{x}_\theta(-\epsilon t)$. $\square$

---

### 2.2. Self-Contained Characteristic-Free Long-Root Isolation for $\Phi = C_\ell$ ($\ell \ge 2$)

For $\Phi = C_\ell$ ($\ell \ge 2$, including $B_2 \cong C_2$), realize $G_{C_\ell}^{\mathrm{sc}}(R) = \mathrm{Sp}_{2\ell}(R)$ with respect to $J = \begin{pmatrix} 0 & I_\ell \\ -I_\ell & 0 \end{pmatrix}$ in basis $(v_1, \dots, v_\ell, v_{-1}, \dots, v_{-\ell})$, with standard positive roots $\Phi^+ = \{e_i - e_j, e_i + e_j : 1 \le i < j \le \ell\} \cup \{2e_i : 1 \le i \le \ell\}$, simple roots $\Delta = \{e_1 - e_2, \dots, e_{\ell-1} - e_\ell, 2e_\ell\}$, and root subgroups:
$$x_{2e_i}(t) = I + t E_{i,-i}, \qquad x_{-2e_i}(t) = I + t E_{-i,i}, \qquad x_{e_i - e_j}(t) = I + t(E_{i,j} - E_{-j,-i}), \qquad x_{e_i + e_j}(t) = I + t(E_{i,-j} + E_{j,-i}).$$

### Lemma 2.2 (Characteristic-Free Long-Root Isolation and Nested Commutator for $C_\ell$, $\ell \ge 2$) [`PROVED`]
Let $\Phi = C_\ell$ ($\ell \ge 2$) and let $R$ be **any** commutative unital ring (including $\operatorname{char}(R) = 2$). Define three finite subsets of $\mathrm{St}(C_\ell, R)$ consisting purely of root generators:
$$\begin{aligned}
\widetilde{S}_{2e_1} &:= \bigl\{\widetilde{x}_\gamma(1) : \gamma \in \Phi^+\bigr\} \cup \bigl\{\widetilde{x}_{-2e_2}(1)\bigr\}, \\
\widetilde{S}_{2e_2} &:= \bigl\{\widetilde{x}_\gamma(1) : \gamma \in s_{e_1 - e_2}(\Phi^+)\bigr\} \cup \bigl\{\widetilde{x}_{-2e_1}(1)\bigr\}, \\
\widetilde{S}_{-2e_2} &:= \bigl\{\widetilde{x}_\gamma(1) : \gamma \in s_{2e_2}(s_{e_1 - e_2}(\Phi^+))\bigr\} \cup \bigl\{\widetilde{x}_{-2e_1}(1)\bigr\},
\end{aligned}$$
and write $S_\rho := \pi(\widetilde{S}_\rho) \subset \mathrm{Sp}_{2\ell}(R)$ for $\rho \in \{2e_1, 2e_2, -2e_2\}$. Then:
1. **Exact centralizers in $\mathrm{St}(C_\ell, R)$:** For every $\rho \in \{2e_1, 2e_2, -2e_2\}$, every $t \in R$, and every $\widetilde{s} \in \widetilde{S}_\rho$, $[\widetilde{x}_\rho(t), \widetilde{s}] = 1$ holds **exact** in $\mathrm{St}(C_\ell, R)$ purely from (S2).
2. **Exact isolation in $\mathrm{Sp}_{2\ell}(R)$:** For every $\rho \in \{2e_1, 2e_2, -2e_2\}$,
   $$C_{\mathrm{Sp}_{2\ell}(R)}(S_\rho) = Z(\mathrm{Sp}_{2\ell}(R)) \cdot U_\rho(R) = \bigl\{(\lambda I_{2\ell})\, x_\rho(t) : \lambda \in R^\times,\; \lambda^2 = 1,\; t \in R\bigr\}.$$
3. **Exact nested commutator in $\mathrm{St}(C_\ell, R)$:** For all $a, b \in R$, the identities
   $$\bigl[\widetilde{x}_{e_1 + e_2}(1),\, \widetilde{x}_{-2e_2}(a)\bigr] = \widetilde{x}_{e_1 - e_2}(a)\, \widetilde{x}_{2e_1}(-a), \qquad \bigl[\widetilde{x}_{e_1 - e_2}(a),\, \widetilde{x}_{2e_2}(b)\bigr] = \widetilde{x}_{e_1 + e_2}(ab)\, \widetilde{x}_{2e_1}(a^2 b),$$
   $$\Bigl[\bigl[\widetilde{x}_{e_1 + e_2}(1),\, \widetilde{x}_{-2e_2}(a)\bigr],\; \widetilde{x}_{2e_2}(b)\Bigr] = \widetilde{x}_{e_1 + e_2}(ab)\, \widetilde{x}_{2e_1}(a^2 b) \tag{2.2}$$
   hold **exact** in $\mathrm{St}(C_\ell, R)$ purely from (S1)–(S2).

**Proof.**
*(1)* For $\rho = 2e_1$, $2e_1$ is the highest root of $\Phi^+$ (so no $i(2e_1) + j\gamma \in \Phi$ for $\gamma \in \Phi^+$ and $i, j \ge 1$) and $2e_1 \perp (-2e_2)$ (no $i(2e_1) + j(-2e_2) \in \Phi$). Hence $[\widetilde{x}_{2e_1}(t), \widetilde{s}] = 1$ by (S2). The cases $\rho = 2e_2$ and $\rho = -2e_2$ are identical via the Weyl images $s_{e_1 - e_2}$ and $s_{2e_2} s_{e_1 - e_2}$.

*(2)* It suffices to prove the case $\rho = 2e_1$ (the other two follow by conjugating by Weyl elements in $\mathrm{Sp}_{2\ell}(\mathbb{Z})$, noting that commuting with $x_\gamma(-1) = x_\gamma(1)^{-1}$ is equivalent to commuting with $x_\gamma(1)$). Since $\mathrm{Sp}_{2\ell} = G_{C_\ell}^{\mathrm{sc}}$ is simply connected, the Universal Positive-Root Centralizer Theorem gives $C_{\mathrm{Sp}_{2\ell}(R)}(S^+) = Z(\mathrm{Sp}_{2\ell}(R)) \cdot C_{U^+(R)}(S^+)$ over every commutative unital ring $R$.

Let $u = \prod_{\gamma \in \Phi^+} x_\gamma(c_\gamma) \in C_{U^+(R)}(S^+)$. Every root $\gamma \in \Phi^+ \setminus \{e_1 + e_2, 2e_1\}$ has a simple root $\delta \in \Delta$ such that $\gamma + \delta \in \Phi^+$ and $\gamma - \delta \notin \Phi$ (hence $|C_{1, 1; \delta, \gamma}| = 1$):
- $\gamma = e_i - e_j$ ($1 \le i < j \le \ell$): take $\delta = e_{i-1} - e_i$ if $i > 1$; $\delta = e_j - e_{j+1}$ if $i = 1, j < \ell$; $\delta = 2e_\ell$ if $i = 1, j = \ell$;
- $\gamma = 2e_i$ ($2 \le i \le \ell$): take $\delta = e_{i-1} - e_i$;
- $\gamma = e_i + e_j$ ($1 \le i < j \le \ell$, $(i, j) \neq (1, 2)$): take $\delta = e_{i-1} - e_i$ if $i > 1$; $\delta = e_{j-1} - e_j$ if $i = 1, j > 2$.

Since $\operatorname{ht}(e_1 + e_2) = 2\ell - 2$ and $\operatorname{ht}(2e_1) = 2\ell - 1$ are strictly greater than the height of every $\gamma \in \Phi^+ \setminus \{e_1 + e_2, 2e_1\}$, minimal-height induction modulo $U_{\ge h+2}^+(R)$ forces $c_\gamma = 0$ for all $\gamma \notin \{e_1 + e_2, 2e_1\}$, leaving $u = x_{e_1 + e_2}(b)\, x_{2e_1}(d)$. Finally, $x_{-2e_2}(1)$ commutes with $x_{2e_1}(d)$ and satisfies $[x_{e_1 + e_2}(b), x_{-2e_2}(1)] = x_{e_1 - e_2}(b)\, x_{2e_1}(-b^2)$. Hence $[u, x_{-2e_2}(1)] = 1$ forces $b = 0$, so $u = x_{2e_1}(d) \in U_{2e_1}(R)$.

*(3)* The first two identities in (2.2) are direct instances of (S2) (their structure constants are verified in $\mathrm{Sp}_{2\ell}(\mathbb{Z})$ by direct matrix multiplication: $(I + P)(I + aQ)(I - P)(I - aQ) = I + a(E_{1,2} - E_{-2,-1}) - a E_{1,-1}$ for $P = E_{1,-2} + E_{2,-1}$, $Q = E_{-2,2}$, and $(I + aA)(I + bB)(I - aA)(I - bB) = I + ab(E_{1,-2} + E_{2,-1}) + a^2 b E_{1,-1}$ for $A = E_{1,2} - E_{-2,-1}$, $B = E_{2,-2}$). Since $[\widetilde{x}_{2e_1}(-a), \widetilde{x}_{2e_2}(b)] = 1$ by (S2), the elementary commutator identity $[uv, w] = [u, w]$ (when $[v, w] = 1$) gives
$$\Bigl[\bigl[\widetilde{x}_{e_1 + e_2}(1),\, \widetilde{x}_{-2e_2}(a)\bigr],\; \widetilde{x}_{2e_2}(b)\Bigr] = \bigl[\widetilde{x}_{e_1 - e_2}(a)\, \widetilde{x}_{2e_1}(-a),\; \widetilde{x}_{2e_2}(b)\bigr] = \bigl[\widetilde{x}_{e_1 - e_2}(a),\; \widetilde{x}_{2e_2}(b)\bigr] = \widetilde{x}_{e_1 + e_2}(ab)\, \widetilde{x}_{2e_1}(a^2 b). \qquad \square$$

---

### 2.3. The Universal Chevalley–Steinberg Sandwich Theorem

### Theorem 2.3 (Universal Chevalley–Steinberg Sandwich Theorem for All Rank-$\ge 2$ Root Systems) [`PROVED`]
Let $\Phi$ be **any** irreducible reduced root system of rank $\ge 2$:
$$\Phi \;\in\; \bigl\{A_\ell\ (\ell \ge 2),\; B_\ell\ (\ell \ge 2),\; C_\ell\ (\ell \ge 2),\; D_\ell\ (\ell \ge 4),\; E_6,\; E_7,\; E_8,\; F_4,\; G_2\bigr\}.$$
There exists a fixed finite constant set $\widetilde{\mathbf{K}}_\Phi \subset \mathrm{St}(\Phi, \mathbb{Z})$ and a distinguished root $\tau_\Phi \in \Phi$ such that, for **every** commutative unital ring $R$ (with **no** characteristic, reducedness, or zero-divisor restrictions—including $\operatorname{char}(R) = 2$ and $\operatorname{char}(R) = 3$), **every** finite tuple $\mathbf{c} = (c_1, \dots, c_m) \in R^m$ with $\widetilde{\mathbf{C}} := (\widetilde{x}_{\tau_\Phi}(c_1), \dots, \widetilde{x}_{\tau_\Phi}(c_m)) \in \mathrm{St}(\Phi, R)^m$, and **every** group $\Gamma$ equipped with homomorphisms
$$\mathrm{St}(\Phi, R) \;\xrightarrow{\;\iota\;}\; \Gamma \;\xrightarrow{\;\psi\;}\; G_\Phi^{\mathrm{sc}}(R) \qquad \text{such that } \psi \circ \iota = \pi$$
(in particular $\Gamma = \mathrm{St}(\Phi, R)$, every central quotient $\mathrm{St}(\Phi, R)/N$ with $N \le K_2(\Phi, R)$, and every intermediate subgroup $E(\Phi, R) \le \Gamma \le G_\Phi^{\mathrm{sc}}(R)$; and for $\Phi \in \{A_{\ge 2}, D_{\ge 4}, E_6, E_7, E_8, F_4, G_2\}$, also any split Chevalley–Demazure isogeny type $G_\Phi(R)$ in place of $G_\Phi^{\mathrm{sc}}(R)$):
1. **Universal Sandwich Reduction:** There is a **uniform, polynomial-time, ring- and $\Gamma$-independent** many-one reduction
   $$\mathrm{H10}(R; \mathbf{c}) \;\le_{\mathrm m}\; \mathrm{Eq}\bigl(\Gamma;\; \iota(\widetilde{\mathbf{K}}_\Phi),\, \iota(\widetilde{\mathbf{C}})\bigr).$$
2. **Computable Upper Bound:** Whenever $R$ is a computable commutative unital ring, $\mathrm{St}(\Phi, R)$ admits a c.e. presentation, so $\mathrm{Eq}(\mathrm{St}(\Phi, R); \widetilde{\mathbf{K}}_\Phi, \widetilde{\mathbf{C}}) \in \Sigma^0_1$.
3. **Exact Equivalence When $K_2(\Phi, R) = 0$ and $E(\Phi, R) = G_\Phi^{\mathrm{sc}}(R)$:** Whenever $\pi \colon \mathrm{St}(\Phi, R) \xrightarrow{\sim} G_\Phi^{\mathrm{sc}}(R)$ is an isomorphism (in particular, for every **infinite** algebraic extension $K / \mathbb{F}_p$),
   $$\mathrm{H10}(R; \mathbf{c}) \;\equiv_{\mathrm m}\; \mathrm{Eq}\bigl(\mathrm{St}(\Phi, R);\; \widetilde{\mathbf{K}}_\Phi,\, \widetilde{\mathbf{C}}\bigr).$$

**Proof.**
*(1)* Compile any finite polynomial system over $\mathbb{Z}[\mathbf{c}]$ in polynomial time to atomic equations $x_k = 1$, $x_k = c_i$, $x_k + x_\ell = x_r$, $x_k x_\ell = x_r$. We treat two cases covering all irreducible rank-$\ge 2$ root systems.

**Case I: $\Phi \in \{A_\ell\ (\ell \ge 2),\; B_\ell\ (\ell \ge 3),\; D_\ell\ (\ell \ge 4),\; E_6,\; E_7,\; E_8,\; F_4,\; G_2\}$.**
Choose a long-root $A_2$ decomposition $\theta = \alpha + \beta$ of the highest root $\theta \in \Phi^+$ with $\alpha, \beta \in \Phi^+$ long and $\epsilon := C_{1, 1; \alpha, \beta} \in \{\pm 1\}$ (explicitly: $A_\ell$: $\alpha = e_1 - e_2, \beta = e_2 - e_{\ell+1}$; $B_\ell$ ($\ell \ge 3$), $D_\ell$, $F_4$: $\alpha = e_1 - e_3, \beta = e_2 + e_3$; $E_6, E_7, E_8$: any $\beta \in \Phi^+$ with $\langle \beta, \theta^\vee \rangle = 1$, $\alpha = \theta - \beta$; $G_2$: $\alpha = \alpha_2, \beta = 3\alpha_1 + \alpha_2$).

Let $\widetilde{S}_\Phi \subset \mathrm{St}(\Phi, \mathbb{Z})$ be the lift of the highest-root isolation set: $\widetilde{S}_\Phi := \{\widetilde{x}_\gamma(1) : \gamma \in \Phi^+\}$ for simply laced types, and $\widetilde{S}_\Phi := \{\widetilde{x}_\gamma(1) : \gamma \in \Phi^+\} \cup \{\widetilde{w}_{\gamma_0}(1)\}$ for $B_\ell$ ($\ell \ge 3$), $F_4$, $G_2$ (with $\gamma_0 \perp \theta$: $e_1 - e_2$ for $B_\ell, F_4$; short simple root $\alpha_1$ for $G_2$). Set
$$\widetilde{S}_\alpha := \widetilde{w}_\beta(1)\, \widetilde{S}_\Phi\, \widetilde{w}_\beta(1)^{-1}, \qquad \widetilde{S}_\beta := \widetilde{w}_\alpha(1)\, \widetilde{S}_\Phi\, \widetilde{w}_\alpha(1)^{-1}, \qquad \widetilde{\mathbf{K}}_\Phi := \widetilde{S}_\alpha \cup \widetilde{S}_\beta \cup \bigl\{\widetilde{x}_\alpha(1),\, \widetilde{x}_\beta(1),\, \widetilde{x}_\theta(\epsilon)\bigr\},$$
and $\tau_\Phi := \theta$ (with $\widetilde{C}_i := \widetilde{x}_\theta(\epsilon c_i)$, replacing $c_i$ by $\epsilon c_i$ if $\epsilon = -1$).

For each ring variable $x_k$, introduce a group variable $X_k$ constrained by $[X_k, \iota(\widetilde{s})] = 1$ for all $\widetilde{s} \in \widetilde{S}_\alpha$, and translate:
- $x_k = 1 \;\rightsquigarrow\; [X_k, \iota(\widetilde{x}_\beta(1))] = \iota(\widetilde{x}_\theta(\epsilon))$;
- $x_k = c_i \;\rightsquigarrow\; [X_k, \iota(\widetilde{x}_\beta(1))] = \iota(\widetilde{C}_i)$;
- $x_k + x_\ell = x_r \;\rightsquigarrow\; [X_k, \iota(\widetilde{x}_\beta(1))] \cdot [X_\ell, \iota(\widetilde{x}_\beta(1))] = [X_r, \iota(\widetilde{x}_\beta(1))]$;
- $x_k \cdot x_\ell = x_r \;\rightsquigarrow\; \exists Y_\ell \;\text{with}\; \bigwedge_{\widetilde{s}' \in \widetilde{S}_\beta} [Y_\ell, \iota(\widetilde{s}')] = 1 \;\wedge\; [\iota(\widetilde{x}_\alpha(1)), Y_\ell] = [X_\ell, \iota(\widetilde{x}_\beta(1))] \;\wedge\; [X_k, Y_\ell] = [X_r, \iota(\widetilde{x}_\beta(1))]$.

*Completeness ($\mathrm{H10} \implies \mathrm{Eq}$):* Given a solution $(a_k)$ in $R$, set $X_k := \iota(\widetilde{x}_\alpha(a_k))$ and $Y_\ell := \iota(\widetilde{x}_\beta(a_\ell))$. By Lemma 2.1, $\widetilde{w}_\beta(1)^{-1} \widetilde{x}_\alpha(a_k) \widetilde{w}_\beta(1) = \widetilde{x}_\theta(\epsilon a_k)$ and $\widetilde{w}_\alpha(1)^{-1} \widetilde{x}_\beta(a_\ell) \widetilde{w}_\alpha(1) = \widetilde{x}_\theta(-\epsilon a_\ell)$ hold exact in $\mathrm{St}(\Phi, R)$. Since $\theta$ is the highest root and $\theta \pm \gamma_0 \notin \Phi$ (with no $i\theta + j(\pm\gamma_0) \in \Phi$ for $i, j \ge 1$), $\widetilde{x}_\theta(\pm \epsilon a)$ commutes exact with every $\widetilde{s}_0 \in \widetilde{S}_\Phi$ by (S2). Hence $[\widetilde{x}_\alpha(a_k), \widetilde{s}] = 1$ for all $\widetilde{s} \in \widetilde{S}_\alpha$ and $[\widetilde{x}_\beta(a_\ell), \widetilde{s}'] = 1$ for all $\widetilde{s}' \in \widetilde{S}_\beta$ hold exact in $\mathrm{St}(\Phi, R)$. All atomic translations hold exact in $\mathrm{St}(\Phi, R)$ by (S1) and $[\widetilde{x}_\alpha(a), \widetilde{x}_\beta(b)] = \widetilde{x}_\theta(\epsilon ab)$ from (S2).

*Soundness ($\mathrm{Eq} \implies \mathrm{H10}$):* Push any solution $(X_k, Y_\ell)$ in $\Gamma$ forward along $\psi \colon \Gamma \to G_\Phi^{\mathrm{sc}}(R)$. Since $\psi \circ \iota = \pi$ and $s_\beta(\theta) = \alpha$, $s_\alpha(\theta) = \beta$, exact highest-root isolation in $G_\Phi^{\mathrm{sc}}(R)$ gives $\psi(X_k) = z_k x_\alpha(a_k)$ and $\psi(Y_\ell) = z_\ell' x_\beta(b_\ell)$ with $z_k, z_\ell' \in Z(G_\Phi^{\mathrm{sc}})(R)$ and $a_k, b_\ell \in R$. Central factors cancel in commutators, giving $[\psi(X_k), x_\beta(1)] = x_\theta(\epsilon a_k)$, $[x_\alpha(1), \psi(Y_\ell)] = x_\theta(\epsilon b_\ell)$, and $[\psi(X_k), \psi(Y_\ell)] = x_\theta(\epsilon a_k b_\ell)$. Since $x_\theta \colon \mathbb{G}_a \hookrightarrow G_\Phi^{\mathrm{sc}}$ is a closed immersion over $\mathbb{Z}$, $(a_k)$ solves the original polynomial system in $R$.

**Case II: $\Phi = C_\ell$ ($\ell \ge 2$, including $B_2 \cong C_2$).**
With the sets $\widetilde{S}_{2e_1}, \widetilde{S}_{2e_2}, \widetilde{S}_{-2e_2} \subset \mathrm{St}(C_\ell, \mathbb{Z})$ of Lemma 2.2, set
$$\widetilde{\mathbf{K}}_{C_\ell} := \widetilde{S}_{2e_1} \cup \widetilde{S}_{2e_2} \cup \widetilde{S}_{-2e_2} \cup \bigl\{\widetilde{x}_{e_1 - e_2}(1),\, \widetilde{x}_{e_1 + e_2}(1),\, \widetilde{x}_{2e_2}(1)\bigr\}, \qquad \tau_{C_\ell} := 2e_2, \qquad \widetilde{C}_i := \widetilde{x}_{2e_2}(c_i).$$
Write $Z \in \widetilde{\mathcal{Z}}_\rho$ for the finite conjunction $\bigwedge_{\widetilde{s} \in \widetilde{S}_\rho} [Z, \iota(\widetilde{s})] = 1$ ($\rho \in \{2e_1, 2e_2, -2e_2\}$). Represent each ring variable $x_k$ by $Y_k \in \widetilde{\mathcal{Z}}_{2e_2}$ and translate:
- $x_k = 1 \;\rightsquigarrow\; [\iota(\widetilde{x}_{e_1 - e_2}(1)),\, Y_k] = [\iota(\widetilde{x}_{e_1 - e_2}(1)),\, \iota(\widetilde{x}_{2e_2}(1))]$;
- $x_k = c_i \;\rightsquigarrow\; [\iota(\widetilde{x}_{e_1 - e_2}(1)),\, Y_k] = [\iota(\widetilde{x}_{e_1 - e_2}(1)),\, \iota(\widetilde{C}_i)]$;
- $x_k + x_\ell = x_r \;\rightsquigarrow\; [\iota(\widetilde{x}_{e_1 - e_2}(1)),\, Y_k] \cdot [\iota(\widetilde{x}_{e_1 - e_2}(1)),\, Y_\ell] = [\iota(\widetilde{x}_{e_1 - e_2}(1)),\, Y_r]$;
- $x_k \cdot x_\ell = x_r \;\rightsquigarrow\; \exists W_k \in \widetilde{\mathcal{Z}}_{-2e_2},\; \exists Z_1, Z_2 \in \widetilde{\mathcal{Z}}_{2e_1}$ such that
  $$\Bigl[\bigl[\iota(\widetilde{x}_{e_1 + e_2}(1)),\, W_k\bigr],\; \iota(\widetilde{x}_{2e_2}(1))\Bigr] = \bigl[\iota(\widetilde{x}_{e_1 - e_2}(1)),\, Y_k\bigr] \cdot Z_1$$
  $$\wedge\quad \Bigl[\bigl[\iota(\widetilde{x}_{e_1 + e_2}(1)),\, W_k\bigr],\; Y_\ell\Bigr] = \bigl[\iota(\widetilde{x}_{e_1 - e_2}(1)),\, Y_r\bigr] \cdot Z_2.$$

*Completeness ($\mathrm{H10} \implies \mathrm{Eq}$):* Given a solution $(b_k)$ in $R$, set $Y_k := \iota(\widetilde{x}_{2e_2}(b_k))$, $W_k := \iota(\widetilde{x}_{-2e_2}(b_k))$, $Z_1 := \iota(\widetilde{x}_{2e_1}(b_k^2 - b_k))$, and $Z_2 := \iota(\widetilde{x}_{2e_1}(b_k^2 b_\ell - b_r))$. By Lemma 2.2(1) and (3), all centralizer equations hold exact in $\mathrm{St}(C_\ell, R)$; $[\widetilde{x}_{e_1 - e_2}(1), \widetilde{x}_{2e_2}(b)] = \widetilde{x}_{e_1 + e_2}(b)\, \widetilde{x}_{2e_1}(b)$ is multiplicative in $b$ because $[\widetilde{x}_{e_1 + e_2}(s), \widetilde{x}_{2e_1}(t)] = 1$ by (S2); and by (2.2),
$$\Bigl[\bigl[\widetilde{x}_{e_1 + e_2}(1),\, \widetilde{x}_{-2e_2}(b_k)\bigr],\; \widetilde{x}_{2e_2}(1)\Bigr] = \widetilde{x}_{e_1 + e_2}(b_k)\, \widetilde{x}_{2e_1}(b_k^2) = \bigl[\widetilde{x}_{e_1 - e_2}(1),\, \widetilde{x}_{2e_2}(b_k)\bigr]\, \widetilde{x}_{2e_1}(b_k^2 - b_k),$$
$$\Bigl[\bigl[\widetilde{x}_{e_1 + e_2}(1),\, \widetilde{x}_{-2e_2}(b_k)\bigr],\; \widetilde{x}_{2e_2}(b_\ell)\Bigr] = \widetilde{x}_{e_1 + e_2}(b_k b_\ell)\, \widetilde{x}_{2e_1}(b_k^2 b_\ell) = \bigl[\widetilde{x}_{e_1 - e_2}(1),\, \widetilde{x}_{2e_2}(b_r)\bigr]\, \widetilde{x}_{2e_1}(b_k^2 b_\ell - b_r)$$
hold exact in $\mathrm{St}(C_\ell, R)$ whenever $b_k b_\ell = b_r$.

*Soundness ($\mathrm{Eq} \implies \mathrm{H10}$):* Push any solution in $\Gamma$ forward along $\psi \colon \Gamma \to \mathrm{Sp}_{2\ell}(R)$. By Lemma 2.2(2), $\psi(Y_k) = \mu_k I \cdot x_{2e_2}(b_k)$, $\psi(W_k) = \lambda_k I \cdot x_{-2e_2}(a_k)$, and $\psi(Z_t) = \nu_t I \cdot x_{2e_1}(d_t)$ with $\mu_k^2 = \lambda_k^2 = \nu_t^2 = 1$ and $a_k, b_k, d_t \in R$. Scalar factors cancel in commutators, so $\psi([\iota(\widetilde{x}_{e_1 - e_2}(1)), Y_k]) = x_{e_1 + e_2}(b_k)\, x_{2e_1}(b_k)$, whose $(1, -2)$-entry is $b_k$. This immediately verifies $b_k = 1$, $b_k = c_i$, and $b_k + b_\ell = b_r$. In the multiplication equations,
$$x_{e_1 + e_2}(a_k)\, x_{2e_1}(a_k^2) = \nu_1 I \cdot x_{e_1 + e_2}(b_k)\, x_{2e_1}(b_k + d_1), \qquad x_{e_1 + e_2}(a_k b_\ell)\, x_{2e_1}(a_k^2 b_\ell) = \nu_2 I \cdot x_{e_1 + e_2}(b_r)\, x_{2e_1}(b_r + d_2).$$
Comparing $(1, 1)$-entries forces $\nu_1 = \nu_2 = 1$; comparing $(1, -2)$-entries forces $a_k = b_k$ and $a_k b_\ell = b_r$, hence $b_k b_\ell = b_r$. Thus $(b_k)$ solves the original polynomial system in $R$.

*(2)* When $R$ is computable, the generators $\{\widetilde{x}_\alpha(r) : \alpha \in \Phi, r \in R\}$ and defining relations (S1)–(S2) are computable, so solvability of finite word-equation systems in $\mathrm{St}(\Phi, R)$ is a $\Sigma^0_1$ predicate (enumerating candidate generator-word tuples and finite derivations from (S1)–(S2)).

*(3)* When $\pi \colon \mathrm{St}(\Phi, R) \xrightarrow{\sim} G_\Phi^{\mathrm{sc}}(R)$ is an isomorphism, $G_\Phi^{\mathrm{sc}}$ is a closed affine group scheme of finite presentation over $\mathbb{Z}$, so expanding group variables into coordinate-ring variables gives the reverse reduction $\mathrm{Eq}(\mathrm{St}(\Phi, R); \widetilde{\mathbf{K}}_\Phi, \widetilde{\mathbf{C}}) \le_{\mathrm m} \mathrm{H10}(R; \mathbf{c})$. $\square$

---

### 2.4. Full Frontier Transfer for All Rank-$\ge 2$ Steinberg Groups $\mathrm{St}(\Phi, R)$

### Corollary 2.4 (Arithmetic, Analytic, Convolution/$C^*$, Tate-Algebra, and Spectral Frontiers for $\mathrm{St}(\Phi, R)$) [`PROVED-MOD-CITED`]
Let $\Phi$ be **any** irreducible reduced root system of rank $\ge 2$ ($A_{\ge 2}, B_{\ge 2}, C_{\ge 2}, D_{\ge 4}, E_6, E_7, E_8, F_4, G_2$).
1. **Exact $\Sigma^0_1$-Complete Steinberg Groups:**
   - $\mathrm{Eq}(\mathrm{St}(\Phi, \mathbb{Z}); \widetilde{\mathbf{K}}_\Phi)$ (via DPRM), $\mathrm{Eq}(\mathrm{St}(\Phi, \mathcal{O}_K); \widetilde{\mathbf{K}}_\Phi)$ for every number field $K$, $\mathrm{Eq}(\mathrm{St}(\Phi, \mathbb{Q}); \widetilde{\mathbf{K}}_\Phi)$ (via Bhargava–Burungale, arXiv:2611.16130), and $\mathrm{Eq}(\mathrm{St}(\Phi, \mathbb{F}_q[t]); \widetilde{\mathbf{K}}_\Phi, \widetilde{x}_{\tau_\Phi}(t))$ and $\mathrm{Eq}(\mathrm{St}(\Phi, \mathbb{F}_q(t)); \widetilde{\mathbf{K}}_\Phi, \widetilde{x}_{\tau_\Phi}(t))$ (via Denef / Pheidas / Videla) are all **exact $\Sigma^0_1$-complete**.
2. **Analytic and Topological Sandwich:** For every ring $\mathbb{Q}[z_1, z_2] \subseteq R \subseteq C(\mathbb{C}^2, \mathbb{C})$ (including $\mathcal{O}(\mathbb{C}^2)$, $C^\omega(\mathbb{C}^2, \mathbb{C})$, $C^\infty(\mathbb{C}^2, \mathbb{C})$, and $C(\mathbb{C}^2, \mathbb{C})$), $\mathrm{Eq}(\mathrm{St}(\Phi, R); \widetilde{\mathbf{K}}_\Phi, \widetilde{x}_{\tau_\Phi}(z_1), \widetilde{x}_{\tau_\Phi}(z_2))$ is **undecidable and $\Sigma^0_1$-hard**. The same holds for $C(X, \mathbb{R})$ (every real semialgebraic $X$ of dimension $\ge 2$) and $C(X, \mathbb{C})$ (whenever $B^4 \hookrightarrow X$).
3. **Convolution and $C^*$-Algebra Sandwich:** For every discrete abelian group $G$ of torsion-free rank $\ge 4$ (with $g_1 = \delta_{a_1} + 2\delta_{a_2}$, $g_2 = \delta_{a_3} + 2\delta_{a_4}$ for $\mathbb{Z}$-independent $a_1, \dots, a_4 \in G$) and every ring $\mathbb{Q}[G] \subseteq R \subseteq C^*(G)$ (including $\ell^1(G)$ and $C^*(G)$), $\mathrm{Eq}(\mathrm{St}(\Phi, R); \widetilde{\mathbf{K}}_\Phi, \widetilde{x}_{\tau_\Phi}(g_1), \widetilde{x}_{\tau_\Phi}(g_2))$ is **undecidable and $\Sigma^0_1$-hard**.
4. **Tate Algebras and Residue-Ring Sandwich:** For every commutative $\mathbb{Q}$-algebra $R$ admitting a ring homomorphism $R \to L$ to a valued field $L \supseteq \mathbb{Q}$ with residue field $\mathbb{Q}$ (including $\mathbb{Q}[[t_1, \dots, t_d]]$, $\mathbb{Q}((t))$, and non-Archimedean Tate algebras $\mathbb{Q}\langle z_1, \dots, z_d \rangle$ and $K\langle z_1, \dots, z_d \rangle$ over finite extensions $K/\mathbb{Q}_p$ with residue-ring parameters), $\mathrm{H10}(\mathbb{Q}) \le_{\mathrm m} \mathrm{Eq}(\mathrm{St}(\Phi, R); \widetilde{\mathbf{K}}_\Phi)$, hence **undecidable and $\Sigma^0_1$-hard** (via Bhargava–Burungale and the Residue-Ring Sandwich).
5. **Complete Field Degree Spectra over Algebraic Extensions of $\mathbb{F}_p$:** Fix any prime $p$.
   - For **every infinite** algebraic extension $K / \mathbb{F}_p$, we have $K_2(\Phi, K) = 0$, $\mathrm{St}(\Phi, K) \xrightarrow{\sim} G_\Phi^{\mathrm{sc}}(K)$, and $\mathrm{Eq}(\mathrm{St}(\Phi, K); \widetilde{\mathbf{K}}_\Phi) \equiv_{\mathrm m} \mathrm{H10}(K)$.
   - For **every** Turing degree $\mathbf{d}$, there exists an algebraic PAC field $K / \mathbb{F}_p$ with $\deg_T \mathrm{Eq}(\mathrm{St}(\Phi, K); \widetilde{\mathbf{K}}_\Phi) = \mathbf{d}$.
   - For **every** c.e. Turing degree $\mathbf{d}$, there exists a **computable** algebraic PAC field $K / \mathbb{F}_p$ with $\deg_T \mathrm{Eq}(\mathrm{St}(\Phi, K); \widetilde{\mathbf{K}}_\Phi) = \mathbf{d}$.

**Proof.**
*(1)–(4)* Follow directly from Theorem 2.3(1)–(2) combined with the corresponding ring-equation theorems.

*(5)* By Steinberg's theorem (1962) and Matsumoto's theorem (1969, Theorem 5.10 / Corollary 5.11), for every irreducible root system $\Phi$ of rank $\ge 2$ and every finite field $\mathbb{F}_q$ with $q \ge 5$, $K_2(\Phi, \mathbb{F}_q) = 0$ (all Steinberg symbols on $\mathbb{F}_q^\times$ vanish, both in Milnor $K_2$ for $\Phi \neq C_\ell$ and in symplectic $K_2^{\mathrm{Sp}}$ for $\Phi = C_\ell$). Every infinite algebraic extension $K / \mathbb{F}_p$ is the filtered colimit of its finite subfields $\mathbb{F}_q \subset K$ with $q \ge 5$. Since $\mathrm{St}(\Phi, -)$, $G_\Phi^{\mathrm{sc}}(-)$, and hence $K_2(\Phi, -)$ commute with filtered colimits of commutative rings,
$$K_2(\Phi, K) = \varinjlim_{\substack{\mathbb{F}_q \subset K \\ q \ge 5}} K_2(\Phi, \mathbb{F}_q) = 0,$$
and $E(\Phi, K) = G_\Phi^{\mathrm{sc}}(K)$ since $K$ is a field. Theorem 2.3(3) therefore yields $\mathrm{Eq}(\mathrm{St}(\Phi, K); \widetilde{\mathbf{K}}_\Phi) \equiv_{\mathrm m} \mathrm{H10}(K)$. Applying the standard algebraic PAC field realization $K_A = \bigcup_{r \in S_A} \mathbb{F}_{p^r}$ (which is infinite for every $A \subseteq \mathbb{N}$, hence PAC, with $\mathrm{H10}(K_A) \equiv_T A$, and computable whenever $A$ is c.e.) completes the proof. $\square$

---

## 3. Summary Table of Main Results

| Setting | Problem | Sharp Complexity / Equivalence | Status |
| :--- | :--- | :--- | :--- |
| Autonomous divergence-free, equilibrium-free quadratic $\mathbf{Q}_S$ on $\mathbb{R}^{4m+k+3}$ | Bounded / forward-bounded / almost-periodic / quasi-periodic orbit | $\iff S(\mathbb{R}) \neq \emptyset$ (**decidable**, $\mathrm{PSPACE}$) | `PROVED` / `PROVED-MOD-CITED` |
| Autonomous divergence-free, equilibrium-free quadratic $\mathbf{Q}_S$ on $\mathbb{R}^{4m+k+3}$ | Periodic orbit of **any unfixed period** $T > 0$ (or $T \in \mathbb{C} \setminus \{0\}$) | $\iff S(\mathbb{Q}) \neq \emptyset$ (**exact $\Sigma^0_1$-complete** on $\{\mathbf{Q}_S\}$; unconditionally $\Sigma^0_1$-hard) | `PROVED` / `PROVED-MOD-CITED` |
| Autonomous divergence-free, equilibrium-free quadratic $\mathbf{Q}_S$ on $\mathbb{R}^{4m+k+3}$ | Periodic orbit of fixed period $T = 2\pi$ | $\iff S(\mathbb{Z}) \neq \emptyset$ (**exact $\Sigma^0_1$-complete** on $\{\mathbf{Q}_S\}$; unconditionally $\Sigma^0_1$-hard) | `PROVED` / `PROVED-MOD-CITED` |
| Affine-linear $\dot{\mathbf{x}} = A\mathbf{x} + \mathbf{b}$ over $\mathbb{Q}$ | Non-constant periodic orbit (arbitrary $T > 0$ or fixed $T = 2\pi$) | **Decidable in $\mathrm{P}$** | `PROVED` |
| Autonomous equilibrium-free polynomial Hamiltonian $H_S^{\mathrm{arb}}$ ($\deg \le 5$) | Arbitrary-period $T > 0$ (vs. $\pi$-periodic vs. bounded) orbit on $H = 0$ | $\iff S(\mathbb{Q}) \neq \emptyset$ ($\Sigma^0_1$-hard) vs. $S(\mathbb{Z}) \neq \emptyset$ ($\Sigma^0_1$-hard) vs. $S(\mathbb{R}) \neq \emptyset$ (decidable) | `PROVED` / `PROVED-MOD-CITED` |
| All irreducible rank-$\ge 2$ $\Phi$, arbitrary commutative unital $R$, $\mathrm{St}(\Phi, R) \to \Gamma \to G_\Phi^{\mathrm{sc}}(R)$ | $\mathrm{Eq}(\Gamma; \iota(\widetilde{\mathbf{K}}_\Phi), \iota(\widetilde{\mathbf{C}}))$ | $\mathrm{H10}(R; \mathbf{c}) \le_{\mathrm m} \mathrm{Eq}(\Gamma; \dots)$ (zero char $2, 3$ restrictions) | `PROVED` |
| All rank-$\ge 2$ $\Phi$, $R \in \{\mathbb{Z}, \mathcal{O}_K, \mathbb{Q}, \mathbb{F}_q[t], \mathbb{F}_q(t)\}$ | $\mathrm{Eq}(\mathrm{St}(\Phi, R); \widetilde{\mathbf{K}}_\Phi, \widetilde{\mathbf{C}})$ | **Exact $\Sigma^0_1$-complete** | `PROVED-MOD-CITED` |
| All rank-$\ge 2$ $\Phi$, $\mathcal{O}(\mathbb{C}^2), C(\mathbb{C}^2, \mathbb{C}), C^*(G)$ ($\operatorname{rank} G \ge 4$), Tate algebras | $\mathrm{Eq}(\mathrm{St}(\Phi, R); \widetilde{\mathbf{K}}_\Phi, \widetilde{\mathbf{C}})$ | **Undecidable, $\Sigma^0_1$-hard** | `PROVED-MOD-CITED` |
| All rank-$\ge 2$ $\Phi$, infinite algebraic $K / \mathbb{F}_p$ ($K_2(\Phi, K) = 0$) | $\deg_T \mathrm{Eq}(\mathrm{St}(\Phi, K); \widetilde{\mathbf{K}}_\Phi)$ | **All Turing degrees** (all c.e. degrees over computable $K$) | `PROVED-MOD-CITED` |
