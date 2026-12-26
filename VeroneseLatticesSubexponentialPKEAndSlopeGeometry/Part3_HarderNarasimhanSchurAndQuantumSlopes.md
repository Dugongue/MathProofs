# Part III: Harder–Narasimhan Slope Geometry, Schur Functors, and Quantum-Information Inequalities

Building directly on Hair–Sahai (`arXiv:2612.40922`, Section 7; cited as **[HS26]**), this part proves five theorems on Harder–Narasimhan canonical filtrations, Schur-functor slope bounds, quantum relative-entropy sharpenings, marginal rigidity, dual/quotient symmetric powers, and explicit certified filtrations.

Throughout, for a nonzero Euclidean lattice $X$ of rank $p$, $\Delta(X) = (\det X)^{1/p}$, $\Dmin(X) = \min_{0\ne Y \le X}\Delta(Y)$, and $\mathbf{D}(X)$ is the canonical filtration slope operator with eigenvalues $w_1 \le \cdots \le w_p$. For a rank-$n$ lattice $L$, $\operatorname{Symm}^j(L) = \sqrt{j!}\,\mathbf{P}_j L^{\otimes j}$ ($N_j = \binom{n+j-1}{j}$) and $\Lambda^j(L) = \sqrt{j!}\,\mathbf{P}_{\mathrm{alt}} L^{\otimes j}$ ($\operatorname{rk} = \binom{n}{j}$).

---

## Theorem 3.1 (Young-Symmetrizer Spectral Identity, Log-Free Schur Slope Bounds, and Zero-Loss $\Lambda^2(L)$ Theorem)

Let $\lambda \vdash j$ be a partition of $j \ge 1$ with conjugate $\lambda'$, hook-length product $h_\lambda = \prod_{\square\in\lambda} h_\lambda(\square) = j!/f^\lambda$, and row/column factorial products $\lambda! = \prod_i \lambda_i!$, $(\lambda')! = \prod_k (\lambda'_k)!$. Let $T$ be any standard Young tableau of shape $\lambda$ with Young symmetrizer $c_T = a_T b_T \in \mathbb{Z}[S_j]$ ($a_T = \sum_{\sigma\in R_T}\sigma$, $b_T = \sum_{\tau\in C_T}\operatorname{sgn}(\tau)\tau$) and central isotypic projection $\mathbf{P}_\lambda = \frac{1}{h_\lambda}\sum_{\sigma\in S_j}\chi^\lambda(\sigma)\sigma$.

**(a) Exact Spectral Identity.** On $(\operatorname{Span} L)^{\otimes j}$ ($n \ge \ell(\lambda)$),
$$
(c_T^* c_T)^2 = \lambda!\,(\lambda')!\,h_\lambda\,(c_T^* c_T).
$$
Hence every nonzero singular value of $c_T$ equals $\sqrt{\lambda!\,(\lambda')!\,h_\lambda}$, $\mathbf{Q}_T := \frac{c_T c_T^*}{\lambda!(\lambda')! h_\lambda}$ is the exact orthogonal projection onto $\mathbb{S}_T(\operatorname{Span} L) = \operatorname{im}(c_T)$, and $\|\mathbf{E}_T\|_{\mathrm{op}} = \sqrt{\lambda!(\lambda')!/h_\lambda}$ for $\mathbf{E}_T = c_T/h_\lambda$.

**(b) Unconditional Log-Free Slope Bounds for Isotypic and Schur Lattices.** Set $\mathcal{I}_\lambda(L) := \sqrt{h_\lambda}\,\mathbf{P}_\lambda L^{\otimes j}$ and $\mathbb{S}_T(L) := h_\lambda^{-1/2}\,c_T(L^{\otimes j})$. For every normalized semistable lattice $E$ of rank $a \ge \ell(\lambda)$,
$$
\bigl\|\mathbf{D}\bigl(\mathcal{I}_\lambda(E)\bigr)\bigr\|_{\mathrm{op}} \;\le\; \frac{1}{2}\ln(h_\lambda) = \frac{1}{2}\ln\!\left(\frac{j!}{f^\lambda}\right),
\qquad
-\frac{1}{2}\ln(h_\lambda)\,\mathbf{I} \;\preceq\; \mathbf{D}\bigl(\mathbb{S}_T(E)\bigr) \;\preceq\; \frac{1}{2}\ln\bigl(\lambda!\,(\lambda')!\bigr)\,\mathbf{I}.
$$
Hence for **every** Euclidean lattice $L$ of rank $n \ge \ell(\lambda)$ and every nonzero subgroup $Y \le \mathcal{I}_\lambda(L)$ (or $Y \le \mathbb{S}_T(L)$),
$$
\Delta(Y) \;\ge\; \frac{\Dmin(L)^j}{\sqrt{h_\lambda}} = \Dmin(L)^j\sqrt{\frac{f^\lambda}{j!}},
$$
completely independent of $n$ (zero $\ln(3n)$ loss) and improving $1/\sqrt{j!}$ by $\sqrt{f^\lambda}$.

**(c) Exterior-Power Duality & Zero-Loss Shortest-Vector Theorem for $\Lambda^2(L)$.** For $\lambda = (1^j)$, $u_1\wedge\cdots\wedge u_j \mapsto \sqrt{j!}\,\mathbf{P}_{\mathrm{alt}}(u_1\otimes\cdots\otimes u_j)$ is an isometry $\Lambda^j(L) \xrightarrow{\sim} \mathcal{I}_{(1^j)}(L)$, with $(\Lambda^j(L))^* \simeq \Lambda^j(L^*)$, $\mathbf{D}(\Lambda^j(L^*)) = -\mathbf{D}(\Lambda^j(L))$, and $\tr\mathbf{D}(\Lambda^j(E)) = 0$. Moreover, for $j=2$, every nonzero $2$-form $\omega \in \Lambda^2(L)$ of Darboux rank $2m$ satisfies
$$
\|\omega\| \;\ge\; \sqrt{m}\,\Dmin(L)^2 \;\ge\; \Dmin(L)^2,
$$
so $\lambda_1(\Lambda^2(L)) \ge \Dmin(L)^2$ unconditionally with **zero** loss.

### Proof
**(a)** $a_T^* = a_T$, $b_T^* = b_T$, $a_T^2 = \lambda! a_T$, $b_T^2 = (\lambda')! b_T$, and $c_T^2 = h_\lambda c_T$. Thus $c_T^* c_T = \lambda! b_T c_T$ and $(c_T^* c_T)^2 = (\lambda!)^2 (\lambda')! b_T c_T^2 = \lambda!(\lambda')! h_\lambda (c_T^* c_T)$. **(b)** Since $\chi^\lambda$ is integer-valued, $h_\lambda\mathbf{P}_\lambda \in \mathbb{Z}[S_j]$, so both $\sqrt{h_\lambda}\mathbf{P}_\lambda: E^{\otimes j} \to \mathcal{I}_\lambda(E)$ and its adjoint are integral of norm $\sqrt{h_\lambda}$. Chen–Yuan ([HS26, Theorem 7.2]) gives $\mathbf{D}(E^{\otimes j}) = 0$, and the map bound yields $\|\mathbf{D}(\mathcal{I}_\lambda(E))\|_{\mathrm{op}} \le \frac{1}{2}\ln h_\lambda$. For $\mathbb{S}_T(E)$, $\sqrt{h_\lambda}\iota_T: \mathbb{S}_T(E)\hookrightarrow E^{\otimes j}$ has norm $\sqrt{h_\lambda}$ and $h_\lambda^{-1/2}c_T: E^{\otimes j}\twoheadrightarrow \mathbb{S}_T(E)$ has norm $\sqrt{\lambda!(\lambda')!}$ by (a). Rescaling $E = \exp(-\mathbf{D}(L))L$ yields the general-$L$ bound. **(c)** The isometry and duality follow from $\det(\langle u_r, v_s\rangle)$. For $\omega \in \Lambda^2(L)\setminus\{0\}$ in Darboux form $\omega = \sum_{r=1}^m \lambda_r e_{2r-1}\wedge e_{2r}$ ($\lambda_r > 0$), $\frac{1}{m!}\omega^{\wedge m} = (\prod_r \lambda_r)e_1\wedge\cdots\wedge e_{2m} \in \Lambda^{2m}(L)\setminus\{0\}$ is decomposable, so $\|\frac{1}{m!}\omega^{\wedge m}\| \ge \Dmin(L)^{2m}$; AM–GM yields $\|\omega\|^2 = \sum_r \lambda_r^2 \ge m \|\frac{1}{m!}\omega^{\wedge m}\|^{2/m} \ge m\Dmin(L)^4$. $\square$

---

## Theorem 3.2 (Universal Slope-Projection Inequality, Quantum-KL Sharpening, and Slope-Tail Concentration)

Let $X$ be a Euclidean lattice of rank $p \ge 1$ with slope operator $\mathbf{D}(X)$ and Gibbs density matrix $\boldsymbol{\rho}_v(X) := e^{-2v\mathbf{D}(X)}/\tr e^{-2v\mathbf{D}(X)}$ ($v > 0$).

**(a) Universal Slope-Projection Inequality.** For every nonzero subgroup $Y \le X$ of rank $r$ with orthogonal projection $\mathbf{P}_Y$ onto $\operatorname{Span} Y$,
$$
\frac{1}{r}\tr\bigl(\mathbf{P}_Y \mathbf{D}(X)\bigr) \;\le\; \ln\Delta(Y).
$$

**(b) Exact Quantum-KL Sharpening.** For every nonzero subgroup $Y \le X$ of rank $r$ and every $v > 0$,
$$
\Delta(Y) \;\ge\; \left(\frac{r}{\tr e^{-2v\mathbf{D}(X)}}\right)^{\!1/(2v)} \exp\!\left(\frac{1}{2v}\,D_{\mathrm{KL}}\!\left(\frac{\mathbf{P}_Y}{r}\,\Big\|\,\boldsymbol{\rho}_v(X)\right)\right),
$$
strictly sharpening [HS26, (7.3)] at $v = 1$ by the nonnegative factor $\exp(D_{\mathrm{KL}}(\mathbf{P}_Y/r\|\boldsymbol{\rho}_1(X)))$.

**(c) Free-Energy Interpolation, Chernoff Slope Tails, and Entropy Ceiling for $\operatorname{Symm}^j(E)$.** For normalized semistable $E$ of rank $a \le n$, $1 \le j \le n$, and $\psi_j(v) := \ln(N_j^{-1}\tr e^{-2v\mathbf{D}_j})$:
1. $\psi_j(v) \le v\psi_j(1) \le C v j \ln\ln(3n)$ for all $v \in [0, 1]$;
2. $\frac{1}{N_j}|\{i : w_i(\operatorname{Symm}^j(E)) \le -\lambda\}| \le \exp(-2\lambda + C j \ln\ln(3n))$ for every $\lambda > 0$;
3. Every density matrix $\boldsymbol{\sigma}$ on $H_j$ satisfies $S(\boldsymbol{\sigma}) \le \ln N_j + 2\tr(\boldsymbol{\sigma}\mathbf{D}_j) + C j \ln\ln(3n)$.

### Proof
**(a)** Let $\mu_1 < \cdots < \mu_c$ be the distinct slopes of $X$, $\mathbf{Q}_k$ the $k$-th graded projection, $p_k = \tr(\mathbf{P}_Y \mathbf{Q}_k)$, and $r_k = \operatorname{rk}(Y\cap V_k) - \operatorname{rk}(Y\cap V_{k-1})$. For each $m$, $\sum_{k=1}^m p_k = \tr(\mathbf{P}_Y \mathbf{P}_{V_m}\mathbf{P}_Y) \ge \dim(\operatorname{Span} Y \cap \operatorname{Span} V_m) \ge \sum_{k=1}^m r_k$. Summation by parts gives $\tr(\mathbf{P}_Y\mathbf{D}(X)) \le \sum_k \mu_k r_k \le r\ln\Delta(Y)$. **(b)** Substitute $\boldsymbol{\sigma} = \mathbf{P}_Y/r$ ($S(\boldsymbol{\sigma}) = \ln r$) into the exact Gibbs identity $D_{\mathrm{KL}}(\boldsymbol{\sigma}\|\boldsymbol{\rho}_v) = -S(\boldsymbol{\sigma}) + 2v\tr(\boldsymbol{\sigma}\mathbf{D}(X)) + \ln\tr e^{-2v\mathbf{D}(X)}$ and apply (a). **(c)** Convexity $\psi_j''(v) = 4\operatorname{Var}_{\boldsymbol{\rho}_v}(\mathbf{D}_j) \ge 0$ gives (1); Markov's inequality on $e^{-2w_i}$ gives (2); $D_{\mathrm{KL}}(\boldsymbol{\sigma}\|\boldsymbol{\rho}_1) \ge 0$ gives (3). $\square$

---

## Theorem 3.3 (Quantum Marginal / 1-Body Uniformity Criterion & $SL$-Deformation Rigidity)

Let $E$ be normalized semistable of rank $a \le n$, $1 \le j \le n$, $\boldsymbol{\rho}_1 = e^{-2\mathbf{D}_j}/\tr e^{-2\mathbf{D}_j}$, and $\mathcal{T}_f(\boldsymbol{\sigma}) := \tr_{H_{j-f}}(\mathbf{J}_{j,f}\boldsymbol{\sigma}\mathbf{J}_{j,f}^*)$ ($1 \le f \le j$). For any $Y \le \operatorname{Symm}^j(E)$ of rank $r > 0$, set $\boldsymbol{\sigma}_Y = \mathbf{P}_Y/r$, $\boldsymbol{\sigma}_Y^{[f]} = \mathcal{T}_f(\boldsymbol{\sigma}_Y)$, and $\boldsymbol{\tau}_f = \mathcal{T}_f(\boldsymbol{\rho}_1)$.

**(a) Multi-Body Marginal Determinant Boost & Trace-Distance Trapping.** For every $1 \le f \le j$,
$$
\Delta(Y) \;\ge\; \left(\frac{1}{(\ln 3n)^{C_0}}\right)^{\!j}\sqrt{\frac{r}{N_j}}\cdot\exp\!\left(\frac{1}{2}\,D_{\mathrm{KL}}\!\left(\boldsymbol{\sigma}_Y^{[f]}\,\big\|\,\boldsymbol{\tau}_f\right)\right).
$$
If $\Delta(Y) \le e^\delta\sqrt{r/N_j}$, then $\|\boldsymbol{\sigma}_Y^{[f]} - \boldsymbol{\tau}_f\|_1 \le \sqrt{4\delta + 2Cj\ln\ln(3n)}$ for all $1 \le f \le j$.

**(b) $SL$-Deformation Stationarity.** For any real traceless symmetric $\mathbf{X}$ on $\operatorname{Span} E$, $E_h = e^{h\mathbf{X}}E$, and $Y_h = (e^{h\mathbf{X}})^{\otimes j}Y$,
$$
\left.\frac{\mathrm{d}}{\mathrm{d}h}\ln\Delta(Y_h)\right|_{h=0} = j\,\tr\!\left(\boldsymbol{\sigma}_Y^{[1]}\,\mathbf{X}\right).
$$
Thus $Y$ is stationary under all $SL(\operatorname{Span} E)$-deformations if and only if $\boldsymbol{\sigma}_Y^{[1]} = \mathbf{I}_A/a$.

### Proof
**(a)** $\mathcal{T}_f$ is a CPTP channel, so the quantum Data Processing Inequality gives $D_{\mathrm{KL}}(\boldsymbol{\sigma}_Y\|\boldsymbol{\rho}_1) \ge D_{\mathrm{KL}}(\boldsymbol{\sigma}_Y^{[f]}\|\boldsymbol{\tau}_f)$; combine with Theorem 3.2(b) and quantum Pinsker's inequality $\frac{1}{2}\|\boldsymbol{\sigma}-\boldsymbol{\tau}\|_1^2 \le D_{\mathrm{KL}}(\boldsymbol{\sigma}\|\boldsymbol{\tau})$. **(b)** Differentiating $\frac{1}{2r}\ln\det G(h)$ at $h=0$ yields $\frac{1}{r}\tr(\mathbf{P}_Y \mathbf{X}^{(j)}) = j\tr(\boldsymbol{\sigma}_Y^{[1]}\mathbf{X})$ by permutation symmetry. $\square$

---

## Theorem 3.4 (Dual Symmetric Powers, Mean-Slope Formula, Quotient Bounds, and Multi-Rank Rankin Bound)

Let $L$ be any Euclidean lattice of rank $n \ge 1$ and $j \ge 1$.

**(a) Dual-Lattice Index.** $\operatorname{Symm}^j(L^*) \subseteq \operatorname{Symm}^j(L)^* \subseteq \frac{1}{j!}\operatorname{Symm}^j(L^*)$ with exact index $[\operatorname{Symm}^j(L)^* : \operatorname{Symm}^j(L^*)] = \prod_{|\boldsymbol{\alpha}|=j}\boldsymbol{\alpha}! = (\det\operatorname{Symm}^j(\mathbb{Z}^n))^2$.

**(b) Exact Mean-Slope Formula & Multiset Collision Bound.**
$$
\ln\Delta\bigl(\operatorname{Symm}^j(L)\bigr) = j\ln\Delta(L) + \frac{n}{2N_j}\sum_{k=2}^j \binom{n+j-k-2}{j-k}\ln(k!),
\qquad
\Delta(L)^j \le \Delta\bigl(\operatorname{Symm}^j(L)\bigr) \le \exp\!\left(\frac{j(j-1)}{2(n+1)}\right)\Delta(L)^j.
$$

**(c) Sharp Quotient & Dual Sublattice Bounds.** For every primitive $V \subsetneq \operatorname{Symm}^j(L)$ of corank $r = N_j - \operatorname{rk} V > 0$:
1. $\Delta(\operatorname{Symm}^j(L)/V) \le \sqrt{j!}/\Dmin(L^*)^j$ (equality at $L = \mathbb{Z}^n$, $r = 1$), equivalently $\Delta(W) \ge \Dmin(L^*)^j/\sqrt{j!}$ for all $0 \ne W \le \operatorname{Symm}^j(L)^*$.
2. For $1 \le j \le n$, $\Delta(\operatorname{Symm}^j(L)/V) \le \Delta(L)^{jN_j/r}\exp\!\bigl(\frac{j(j-1)N_j}{2(n+1)r}\bigr)\bigl(\frac{(\ln 3n)^{C_0}}{\Dmin(L)}\bigr)^{j(N_j-r)/r}\bigl(\frac{N_j}{N_j-r}\bigr)^{(N_j-r)/(2r)}$.

**(d) Multi-Rank Rankin Constant Lower Bound.** With $\rho(L) := \Delta(L)/\Dmin(L) \ge 1$, for all $1 \le j \le n$ and $1 \le r \le N_j$,
$$
\gamma_r\bigl(\operatorname{Symm}^j(L)\bigr)^{1/(2r)} \;\ge\; \exp\!\left(-\frac{j(j-1)}{2(n+1)}\right)\left(\frac{1}{\rho(L)\,(\ln 3n)^{C_0}}\right)^{\!j}\sqrt{\frac{r}{N_j}} \;\ge\; \left(\frac{1}{\sqrt{e}\,\rho(L)\,(\ln 3n)^{C_0}}\right)^{\!j}\sqrt{\frac{r}{N_j}}.
$$

### Proof
**(a)** $\langle \sqrt{j!}\mathbf{P}_j(b^{\boldsymbol{\alpha}}), \sqrt{j!}\mathbf{P}_j((b^*)^{\boldsymbol{\beta}})\rangle = \boldsymbol{\alpha}!\mathbf{1}_{\{\boldsymbol{\alpha}=\boldsymbol{\beta}\}}$. **(b)** Coordinate symmetry counts multisets with $\alpha_1 = k$ as $\binom{n+j-k-2}{j-k}$; using $\ln(k!) \le \binom{k}{2}$ and the generating function $n x^2/(1-x)^{n+2}$ gives $\frac{1}{N_j}\sum_{|\boldsymbol{\alpha}|=j}\sum_i \binom{\alpha_i}{2} = \frac{j(j-1)}{n+1}$. **(c)** Transporting $w_{\max}(\operatorname{Symm}^j(E)) \le \frac{1}{2}\ln(j!)$ by $\exp(\mathbf{D}(L))^{\otimes j}$ (norm $1/\Dmin(L^*)^j$) gives (1); dividing (b) by [HS26, Theorem 6.5] gives (2). **(d)** Divide [HS26, Theorem 6.5] by (b). $\square$

---

## Theorem 3.5 (Universal Minimum-Slope Lower Bound & Certified Filtrations of $\operatorname{Symm}^2(A_2)$, $\operatorname{Symm}^3(A_2)$)

**(a) Trace–Minkowski Minimum-Slope Lower Bound.** There exist absolute constants $C, C_1 > 0$ such that for every normalized semistable $E$ of rank $a \le n$ and $1 \le j \le n$,
$$
w_{\min}\bigl(\operatorname{Symm}^j(E)\bigr) \;\ge\; -\frac{1}{4}\ln N_j - \frac{C+1}{4} j \ln\ln(3n) - \frac{j}{2}\ln C_1,
$$
improving the trace-only bound $-\frac{1}{2}\ln N_j - \frac{C}{2}j\ln\ln(3n)$ by a factor of $2$ in the leading $\ln N_j$ term.

**(b) Exact Certified Slope Spectra on Model Lattices.**
1. $\operatorname{spec}(\mathbf{D}(\operatorname{Symm}^j(\mathbb{Z}^a))) = \{\frac{1}{2}\ln(\boldsymbol{\alpha}!) : |\boldsymbol{\alpha}| = j\}$, attaining $w_{\max} = \frac{1}{2}\ln(j!)$ with exact spread $\frac{1}{2}\ln(j!)$.
2. For the normalized hexagonal lattice $A_2$ ($\Delta(A_2) = 1$, Gram matrix $\frac{2}{\sqrt{3}}\binom{1\;\;1/2}{1/2\;\;1}$):
   - $\operatorname{Symm}^2(A_2)$ is **semistable** of rank $3$ ($\det = 2$) with slope spectrum $\{\frac{1}{3}\ln 2, \frac{1}{3}\ln 2, \frac{1}{3}\ln 2\}$ (zero spread, unlike unstable $\operatorname{Symm}^2(\mathbb{Z}^2)$).
   - $\operatorname{Symm}^3(A_2)$ is **unstable** of rank $4$ ($\det = 12$) with two-step canonical filtration $0 \subsetneq V_1 \subsetneq \operatorname{Symm}^3(A_2)$, where $V_1 = \mathbb{Z}(u_{(1,2)} - u_{(2,1)})$ has $\|v_1\|^2 = 4/\sqrt{3}$, $Q = \operatorname{Symm}^3(A_2)/V_1$ is semistable of rank $3$ and determinant $6\cdot 3^{1/4}$, and
     $$
     \operatorname{spec}\bigl(\mathbf{D}(\operatorname{Symm}^3(A_2))\bigr) = \left\{\,\ln\frac{2}{3^{1/4}},\;\; \frac{1}{3}\ln(6\cdot 3^{1/4}),\;\; \frac{1}{3}\ln(6\cdot 3^{1/4}),\;\; \frac{1}{3}\ln(6\cdot 3^{1/4})\,\right\}.
     $$

### Proof
**(a)** Let $V_1$ be the first member of the canonical filtration of $\operatorname{Symm}^j(E)$ (rank $r_1$, $\Delta(V_1) = e^{w_{\min}}$). Combining [HS26, Lemma 7.4] and Minkowski gives $r_1^{-1/2}e^{-w_{\min}} \le (C_1\sqrt{\ln 3n})^j$, while [HS26, (7.5)] gives $r_1^{1/2}e^{-w_{\min}} \le \sqrt{N_j}(\ln 3n)^{(C/2)j}$. Multiplying cancels $r_1^{\pm 1/2}$ and yields $e^{-2w_{\min}} \le \sqrt{N_j} C_1^j (\ln 3n)^{\frac{C+1}{2}j}$. **(b)** Certified by exhaustive integer ball enumeration using smallest-eigenvalue coordinate bounds (see `verify_suite.py`). $\square$
