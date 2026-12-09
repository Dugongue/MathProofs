# Algebraic Local Smoothing, Schur–Agler Bohr Radii, Schubert Matroid $Z$-Polynomials, and Maynard–Tao Spectral Optimization: A Manin Decidability Crossover

**Status:** Informal written proof, not independently audited; unconditional except where marked conditional on `hexagon:2612.00869` or `hexagon:2612.00877`.

---

## Overview

This note develops a four-part crossover between recent algebraic–analytic theorems and the Manin decidability programme (`FewLeftUnknowns`, `RealAlgebraicTransfer`, `MatroidRealizabilityFrontier`, `OperatorFeasibilityHierarchy`):

1. **Algebraic characterizations of Sogge local smoothing estimates (`arXiv:2612.13529`, Deng–Li–Liu) $\times$ Algebraic–Analytic Decidability Transfer (Theorem 1, Unconditional modulo `arXiv:2612.13529`).**
   We prove that the algebraic criteria of `arXiv:2612.13529` collapse analytic $L^p$ local smoothing verification to effective real-algebraic and polynomial-divisibility decision problems. In dimension $n = 2$, the Puiseux no-pole / regular-singularity criterion is decidable in $\mathrm{PSPACE}$ (and in polynomial time for fixed degree). In dimensions $n \ge 3$, we establish the exact Schur-complement identity $\mathrm{rank}(B_F(\xi)) = \mathrm{rank}(\mathrm{II}_H(\xi)) + 2$ for the bordered Hessian $B_F$ on the smooth locus of an irreducible algebraic hypersurface $H = \{F = 0\}$, collapsing full-locus local smoothing to polynomial divisibility $F \mid M_I$ (polynomial time for fixed $n, m$). Over arbitrary semialgebraic open patches $\Sigma \subset H_{\mathrm{sm}}(\mathbb{R})$, we prove that local smoothing failure is **$\exists\mathbb{R}$-complete** (and holding is **$\forall\mathbb{R}$-complete**), using rank-witness matrices $V B_F(\xi) U = I_{2m+3}$ for membership and an irreducible signature-$(1,4)$ quadric cone for hardness. By contrast, quantifying over integer or rational parameters $a \in S^k$ ($S \in \{\mathbb{Z}, \mathbb{Q}\}$) in the fixed-degree irreducible family $F_a(\xi) = \xi_0^2 - \xi_1^2 - \xi_2^2 - \xi_3^2 - P(a)^2 \xi_4^2$ makes local smoothing admissibility **$\Sigma^0_1$-complete** (using MRDP over $\mathbb{Z}$ and Bhargava–Burungale `2611.16130` over $\mathbb{Q}$).

2. **Bohr–Agler radius for the Schur–Agler class (`arXiv:2612.13534`, Allu–Manna–Pal) $\times$ Multivariable Commuting-Contraction Feasibility (Theorem 2, Unconditional modulo `arXiv:2612.13534`).**
   For polynomials $P \in \mathbb{Q}[i][z_1, \dots, z_d]$, bounded-degree Agler sum-of-squares decompositions yield an exact linear matrix inequality (LMI) / semidefinite certificate placing exact bounded-degree membership in $\mathcal{SA}_d$ inside $\exists\mathbb{R}$ (and $\varepsilon$-decidable in polynomial time). Crossing this with the explicit Bohr–Agler radius lower bounds $r_d \le K_d^{\mathcal{A}}$ of Allu–Manna–Pal (`arXiv:2612.13534`), we obtain an $O(\text{sparsity})$-time sound refutation certificate $\sum |c_\alpha| r_d^{|\alpha|} > 1 \implies P \notin \mathcal{SA}_d$ (proving the existence of a commuting $d$-tuple of contractions with $\|P(T)\| > 1$ without solving an SDP), sandwiched against the $\ell^1$ sufficiency certificate $\sum |c_\alpha| \le 1 \implies P \in \mathcal{SA}_d$, with homogeneous degree-$m$ ratio $(r_d)^{-m}$. Quantifying over integer or rational parameters in $P_a(z) = 1 + F(a) z_1$ again jumps to **$\Sigma^0_1$-completeness** at $d = 1, D = 1$.

3. **Schubert matroid $Z$-polynomials (`hexagon:2612.00869`, Chengyi Fang) $\times$ Matroid Realizability & Zero-Location Dichotomy (Theorem 3: Part (a) Unconditional; Part (b) Conditional on `hexagon:2612.00869`).**
   Unconditionally, we prove via a truncated Vandermonde construction and Hall's marriage theorem that every Schubert matroid of rank $n$ on $N$ elements admits an explicit $\mathbb{Q}$-realization in a nonempty Zariski-open subset of affine space, with polynomial-time recognition — contrasting sharply with Mnëv $\exists\mathbb{R}$-completeness of rank-$3$ $\mathbb{R}$-realizability, $\Sigma^0_1$-completeness of rank-$3$ $\mathbb{Q}$-realizability (via Bhargava–Burungale `2611.16130`), and undecidability of general algebraic-matroid realizability (`arXiv:2607.14907`). **Conditional on `hexagon:2612.00869`**, we deduce from the unit-circle annulus theorem and palindromicity of $Z_M(t)$ that for every positive rank-$n$ Schubert matroid $M$, $Z_M(t)$ is coprime to every cyclotomic polynomial $\Phi_d(t)$ ($d \neq 2$) and satisfies the exact parity law $\mathrm{ord}_{t+1}(Z_M(t)) = n \bmod 2$, together with a uniform $O(n/\log n)$ non-real root defect and effective real-axis isolation of the extreme zeros for $n \ge n_0$.

4. **Maynard–Tao sieve operator (`hexagon:2612.00877`, Quanxi Ju) $\times$ Convex–Spectral Decidability vs. Prime-Diophantine Undecidability (Theorem 4: Part (a) Conditional on `hexagon:2612.00877`; Part (b) Unconditional).**
   **Conditional on `hexagon:2612.00877`**, strict convexity of the weighted sieve norm $M(u)$ on the normalized simplex $\Sigma_k$ ($\ker \nabla^2 M(u) = \mathbb{R} u$) collapses maximization of $M(u)$ over any rational polytope $K \subset (0, \infty)^k$ to its finite vertex set $\mathrm{ext}(K)$ and guarantees a unique minimizer characterized by the Hellmann–Feynman variational inequality; combined with the exact essential spectrum $\sigma_{\mathrm{ess}}(A_u) = [0, B(u)]$, spectral gap $\gamma(u) > 0$, and $C^\omega$ Cauchy bounds on $F_u$, vertex threshold testing reduces to exponentially convergent finite-dimensional rational Rayleigh–Ritz / power-iteration approximations. Unconditionally, using Vinogradov's three-primes theorem (1937), we prove that every $m \in \mathbb{Z}$ is a difference of two sums of three primes, yielding a direct reduction showing that Diophantine equations in prime variables are **$\Sigma^0_1$-complete** (at $66$ prime variables via Sun 2021).

---

## Results Table

| Result | Summary | Status / Provenance |
|---|---|---|
| **Theorem 1** | Algebraic local smoothing collapse: (a) $n=2$ Puiseux no-pole test in $\mathrm{PSPACE}$ ($\mathrm{P}$ for fixed degree); (b) $n \ge 3$ bordered-Hessian identity $\mathrm{rank}(B_F) = \mathrm{rank}(\mathrm{II}_H) + 2$ and full-locus divisibility $F \mid M_I$ ($\mathrm{P}$ for fixed $n,m$); (c) semialgebraic-patch failure is $\exists\mathbb{R}$-complete (holding is $\forall\mathbb{R}$-complete); (d) integer/rational-parameter admissibility is $\Sigma^0_1$-complete at $n=5, \deg=2$. | **Unconditional** (modulo `arXiv:2612.13529`, MRDP, Schaefer–Štefankovič 2017, and Bhargava–Burungale `2611.16130`) |
| **Theorem 2** | Schur–Agler membership & Bohr–Agler sandwich: (a) bounded-degree Agler LMI certificate in $\exists\mathbb{R}$ ($\varepsilon$-decidable in $\mathrm{P}$); (b) $O(\text{sparsity})$-time refutation $\sum |c_\alpha| r_d^{|\alpha|} > 1 \implies P \notin \mathcal{SA}_d$ vs. $\ell^1$ sufficiency, with $d \le 2$ vs. $d \ge 3$ dichotomy; (c) integer/rational-parameter $\mathcal{SA}_d$-membership is $\Sigma^0_1$-complete at $d=1, D=1$. | **Unconditional** (modulo `arXiv:2612.13534`, Agler 1990, MRDP, and Bhargava–Burungale `2611.16130`) |
| **Theorem 3** | Schubert matroid realizability & $Z$-polynomials: (a) explicit truncated-Vandermonde $\mathbb{Q}$-realization in $\mathrm{P}$ vs. Mnëv $\exists\mathbb{R}$ / $\Sigma^0_1$ and algebraic-matroid undecidability (`arXiv:2607.14907`); (b) cyclotomic exclusion $\gcd(Z_M, \Phi_d) = 1$ ($d \neq 2$), exact $(-1)$-multiplicity $\mathrm{ord}_{t+1}(Z_M) = n \bmod 2$, and effective extreme-zero isolation. | (a) **Unconditional** (cites Mnëv 1988, `2611.16130`, `arXiv:2607.14907`); (b) **Conditional on `hexagon:2612.00869`** |
| **Theorem 4** | Maynard–Tao sieve vs. prime Diophantine equations: (a) polytope maximization $\max_{u \in K} M(u)$ reduces to $\mathrm{ext}(K)$, unique strictly convex minimizer on $K$, and exponential Rayleigh–Ritz / power-iteration convergence; (b) Diophantine equations over primes $\mathbb{P}$ are $\Sigma^0_1$-complete (at $66$ prime variables). | (a) **Conditional on `hexagon:2612.00877`**; (b) **Unconditional** (Vinogradov 1937 + MRDP / Sun 2021) |

---

## 1. Preliminaries and House Facts

Throughout this note:
- $\exists\mathbb{R}$ denotes the existential theory of the reals (decision problems polynomial-time many-one reducible to deciding whether a system of polynomial equations and inequalities over $\mathbb{Q}$ has a real solution), and $\forall\mathbb{R} = \mathrm{co}\text{-}\exists\mathbb{R} \subseteq \mathrm{PSPACE}$ (Canny 1988). By Schaefer–Štefankovič (2017), deciding whether a system of **strict** polynomial inequalities $g_1(x) > 0, \dots, g_s(x) > 0$ ($g_j \in \mathbb{Q}[x_1, \dots, x_d]$) has a solution in $\mathbb{R}^d$ is $\exists\mathbb{R}$-complete.
- $\mathrm{H10}(S)$ denotes Hilbert's tenth problem over a ring $S$: given $P \in \mathbb{Z}[a_1, \dots, a_k]$, decide whether $\exists a \in S^k$ with $P(a) = 0$. $\mathrm{H10}(\mathbb{Z})$ is $\Sigma^0_1$-complete by Matiyasevich–Robinson–Davis–Putnam (MRDP 1970), with $k = 11$ unknowns sufficient by Sun (2021). By the Bhargava–Burungale theorem (`arXiv:2611.16130`), $\mathbb{Z}$ is Diophantine in $\mathbb{Q}$, so $\mathrm{H10}(\mathbb{Q})$ is likewise $\Sigma^0_1$-complete.
- Primary external sources are cited with explicit provenance:
  - `arXiv:2612.13529`: B. Deng, J. Li, Y. Liu, *Equivalent Algebraic Characterizations of Local Smoothing Estimates*.
  - `arXiv:2612.13534`: V. Allu, R. Manna, S. Pal, *Bohr radius for Schur-Agler Class*.
  - `hexagon:2612.00869`: C. Fang, *Zeros of Schubert matroid Z-polynomials for arbitrary Ferrers shapes* (AI-authored, unaudited; all deductions marked conditional).
  - `hexagon:2612.00877`: Q. Ju, *Real-Analytic Maximizers, Exact Essential Spectrum, and Convex Geometry of the Maynard-Tao Sieve Operator* (AI-authored, unaudited; all deductions marked conditional).

---

## 2. Algebraic–Analytic Decidability Collapse for Local Smoothing Estimates (Theorem 1)

Recall the main characterizations of Deng–Li–Liu (`arXiv:2612.13529`):
- **($n = 2$)** A selected real algebraic characteristic root satisfies the full range of Sogge local smoothing estimates if and only if the normalized Puiseux germ on every accessible side of each interior exceptional direction has no pole (equivalently, regular singularity of the associated exponential connections).
- **($n \ge 3$)** If two smooth roots satisfy the critical estimate and their difference vanishes to odd order $m \ge 1$ along a regular real analytic interface $\Sigma$, then their maximum satisfies the full range of local smoothing estimates if and only if
  $$\max_{\xi \in \Sigma} \mathrm{rank}\big(\mathrm{II}_\Sigma(\xi)\big) \le 2m,$$
  where $\mathrm{II}_\Sigma(\xi)$ is the second fundamental form of the angular interface $\Sigma$. When $\Sigma$ lies in the smooth real locus of a complex irreducible algebraic hypersurface $H = \{F = 0\}$, this becomes a divisibility test on the bordered Hessian of $F$.

For $F \in \mathbb{Q}[\xi_1, \dots, \xi_n]$, define the **bordered Hessian**
$$B_F(\xi) := \begin{pmatrix} 0 & \nabla F(\xi)^T \\ \nabla F(\xi) & \nabla^2 F(\xi) \end{pmatrix} \in \mathbb{Q}[\xi]^{(n+1) \times (n+1)}.$$

**Theorem 1 (Unconditional modulo `arXiv:2612.13529`).**
1. *(Two-dimensional Puiseux collapse.)* Let $P(x, \tau) \in \mathbb{Q}[x, \tau]$ be a squarefree polynomial of degree $d$ defining an algebraic characteristic root $\tau = \phi(x)$ on an open interval $I = (a, b)$ with real algebraic endpoints, with the branch selected by Thom encodings on each regular subinterval. Under `arXiv:2612.13529`, deciding whether $\phi$ satisfies the full range of Sogge local smoothing estimates on $I$ is decidable in $\mathrm{PSPACE}$ (and in deterministic polynomial time for fixed degree $d$).
2. *(Bordered-Hessian rank identity and full-locus divisibility collapse, $n \ge 3$.)* Let $F \in \mathbb{Q}[\xi_1, \dots, \xi_n]$ be homogeneous of degree $D \ge 1$. At every smooth real point $\xi \in H_{\mathrm{sm}}(\mathbb{R}) := \{\xi \in \mathbb{R}^n \setminus \{0\} : F(\xi) = 0,\; \nabla F(\xi) \neq 0\}$,
   $$\mathrm{rank}\big(B_F(\xi)\big) = \mathrm{rank}\big(\mathrm{II}_{H \cap S^{n-1}}(\xi)\big) + 2.$$
   Consequently, if $F$ is irreducible over $\mathbb{C}$ and $H_{\mathrm{sm}}(\mathbb{R}) \neq \emptyset$, then for any nonempty open $\Sigma \subset H_{\mathrm{sm}}(\mathbb{R}) \cap S^{n-1}$ and odd $m \ge 1$, the Deng–Li–Liu criterion $\max_{\xi \in \Sigma} \mathrm{rank}(\mathrm{II}_\Sigma(\xi)) \le 2m$ holds if and only if $F$ divides every $(2m+3) \times (2m+3)$ minor of $B_F$ in $\mathbb{Q}[\xi_1, \dots, \xi_n]$. For fixed $n$ and $m$, this is decidable in deterministic polynomial time in $D$ and the bit-length of $F$.
3. *(Exact $\exists\mathbb{R}$ / $\forall\mathbb{R}$ completeness on semialgebraic patches, $n \ge 3$.)* Given homogeneous $F \in \mathbb{Q}[\xi_1, \dots, \xi_n]$, homogeneous polynomials $G_1, \dots, G_s \in \mathbb{Q}[\xi_1, \dots, \xi_n]$ defining a semialgebraic patch $\Sigma = \{\xi \in \mathbb{R}^n : F(\xi) = 0,\, \nabla F(\xi) \neq 0,\, G_1(\xi) > 0, \dots, G_s(\xi) > 0\}$, and an odd integer $m \ge 1$ (with $n, m$ part of the input):
   - Deciding whether $\max_{\xi \in \Sigma} \mathrm{rank}(\mathrm{II}_\Sigma(\xi)) > 2m$ (failure of the full local smoothing range) is **$\exists\mathbb{R}$-complete**.
   - Deciding whether $\max_{\xi \in \Sigma} \mathrm{rank}(\mathrm{II}_\Sigma(\xi)) \le 2m$ (validity of the full local smoothing range) is **$\forall\mathbb{R}$-complete**.
4. *(Arithmetic-parameter undecidability wall.)* For any $P \in \mathbb{Z}[a_1, \dots, a_k]$, consider the family of degree-$2$ homogeneous polynomials in $n = 5$ variables
   $$F_a(\xi_0, \xi_1, \xi_2, \xi_3, \xi_4) := \xi_0^2 - \xi_1^2 - \xi_2^2 - \xi_3^2 - P(a)^2 \xi_4^2.$$
   For every $a \in \mathbb{Q}^k$, $F_a$ is irreducible over $\mathbb{C}$ with nonempty smooth real locus $H_{a,\mathrm{sm}}(\mathbb{R})$, and satisfies the $m = 1$ Deng–Li–Liu criterion $\max_{\xi \in H_{a,\mathrm{sm}}(\mathbb{R})} \mathrm{rank}(\mathrm{II}_{H_a}(\xi)) \le 2$ if and only if $P(a) = 0$. Consequently, deciding whether there exists $a \in S^k$ ($S \in \{\mathbb{Z}, \mathbb{Q}\}$) for which $H_a$ is local-smoothing admissible at $m = 1$ is **$\Sigma^0_1$-complete** (at $k = 11$ over $\mathbb{Z}$).

### Proof

**Part (1).**
The interior exceptional directions $x_0 \in I$ are contained in the finite set of real roots of $R(x) := \mathrm{lc}_\tau(P)(x) \cdot \Delta_\tau(P)(x) = 0$, where $\Delta_\tau(P)$ is the $\tau$-discriminant of $P$. For each such real algebraic $x_0 \in I$ and each accessible side ($x \to x_0^+$ or $x \to x_0^-$), the selected branch $\phi(x)$ has a convergent Puiseux expansion $\phi(x) = \sum_{j \ge j_0} c_j |x - x_0|^{j/e}$ ($c_{j_0} \neq 0$, $1 \le e \le d$). The leading exponent $j_0 / e$ of the normalized Puiseux germ is determined by a finite segment of the Newton–Puiseux polygon at $x_0$ (at most $d^2$ blow-up steps). In particular, absence of a pole on the selected side is equivalent to boundedness of the normalized germ as $x \to x_0^\pm$, which is expressed by a first-order sentence in $\mathrm{Th}(\mathbb{R}, +, \cdot, <)$ of bounded quantifier alternation depth using the Thom encoding of $x_0$ and $\phi(x)$:
$$\exists M > 0\;\exists \delta > 0\;\forall x \in (x_0, x_0 + \delta)\;\forall \tau \in \mathbb{R}:\ \big(P(x, \tau) = 0 \land \mathrm{Thom}_\phi(x, \tau)\big) \implies |\widetilde{\phi}(x, \tau)| \le M,$$
where $\widetilde{\phi}$ is the algebraic normalization of $\phi$ from `arXiv:2612.13529`. By Canny (1988) and Basu–Pollack–Roy, sentences of bounded quantifier alternation depth in $\mathrm{Th}(\mathbb{R})$ are decidable in $\mathrm{PSPACE}$ (and for fixed degree $d$, rational Newton–Puiseux expansion over $\mathbb{Q}[x]/(\text{irred. factor of } R)$ decides the leading exponent of every real branch in polynomial time).

**Part (2).**
Fix $\xi \in H_{\mathrm{sm}}(\mathbb{R})$, and let $\nu := \|\nabla F(\xi)\| > 0$. Choose an orthonormal basis $\{e_1, \dots, e_n\}$ of $\mathbb{R}^n$ with $e_1 = \nabla F(\xi)/\nu$ and $e_2, \dots, e_n$ spanning $T_\xi H = (\nabla F(\xi))^\perp$. In the orthogonal basis $\{e_0, e_1, e_2, \dots, e_n\}$ of $\mathbb{R}^{n+1}$ (where $e_0$ is the border coordinate),
$$B_F(\xi) = \begin{pmatrix} 0 & \nu & 0 \\ \nu & a & b^T \\ 0 & b & H_T \end{pmatrix},$$
where $a = e_1^T \nabla^2 F(\xi) e_1$, $b \in \mathbb{R}^{n-1}$, and $H_T = (\nabla^2 F(\xi))|_{T_\xi H} = -\nu\, \mathrm{II}_H(\xi)$ is the restriction of the Hessian to $T_\xi H$. The top-left $2 \times 2$ block $M := \begin{pmatrix} 0 & \nu \\ \nu & a \end{pmatrix}$ has $\det M = -\nu^2 \neq 0$ and inverse $M^{-1} = \begin{pmatrix} -a/\nu^2 & 1/\nu \\ 1/\nu & 0 \end{pmatrix}$. Its Schur complement in $B_F(\xi)$ is
$$H_T - \begin{pmatrix} 0 & b \end{pmatrix} \begin{pmatrix} -a/\nu^2 & 1/\nu \\ 1/\nu & 0 \end{pmatrix} \begin{pmatrix} 0 \\ b^T \end{pmatrix} = H_T - \begin{pmatrix} b/\nu & 0 \end{pmatrix} \begin{pmatrix} 0 \\ b^T \end{pmatrix} = H_T.$$
By Guttman's rank additivity formula, $\mathrm{rank}(B_F(\xi)) = \mathrm{rank}(M) + \mathrm{rank}(H_T) = 2 + \mathrm{rank}(\mathrm{II}_H(\xi))$.

Next, because $F$ is homogeneous of degree $D$, Euler's identities give $\xi^T \nabla F(\xi) = D F(\xi) = 0$ (so $\xi \in T_\xi H$) and $(\nabla^2 F(\xi))\xi = (D - 1)\nabla F(\xi) \perp T_\xi H$. Hence $\xi \in \ker(H_T)$, so the radial line $\mathbb{R}\xi$ lies in the kernel of $\mathrm{II}_H(\xi)$, and therefore $\mathrm{rank}(\mathrm{II}_H(\xi)) = \mathrm{rank}(\mathrm{II}_{H \cap S^{n-1}}(\xi))$. Thus $\mathrm{rank}(B_F(\xi)) = \mathrm{rank}(\mathrm{II}_{H \cap S^{n-1}}(\xi)) + 2$.

Now suppose $F$ is irreducible over $\mathbb{C}$ and $\Sigma \subset H_{\mathrm{sm}}(\mathbb{R}) \cap S^{n-1}$ is nonempty and open. Since $H_{\mathrm{sm}}(\mathbb{R})$ is a smooth real manifold of dimension $n - 1$, any nonempty open subset of $H_{\mathrm{sm}}(\mathbb{R})$ is Zariski-dense in the irreducible complex hypersurface $H$. By the rank identity, $\max_{\xi \in \Sigma} \mathrm{rank}(\mathrm{II}_\Sigma(\xi)) \le 2m$ holds if and only if $\mathrm{rank}(B_F(\xi)) \le 2m + 2$ for all $\xi \in \Sigma$, i.e., every $(2m+3) \times (2m+3)$ minor $M_I(\xi)$ of $B_F(\xi)$ vanishes on $\Sigma$. By Zariski density of $\Sigma$ in $H$ and Hilbert's Nullstellensatz (using irreducibility of $F$ over $\mathbb{C}$), this holds if and only if $F \mid M_I$ in $\mathbb{Q}[\xi_1, \dots, \xi_n]$ for every $(2m+3) \times (2m+3)$ minor $M_I$. For fixed $n$ and $m$, there are $\binom{n+1}{2m+3}^2 = O(1)$ minors, each of degree at most $(2m+3)D$, and multivariate exact polynomial division by $F$ runs in deterministic polynomial time.

**Part (3).**
*(Membership in $\exists\mathbb{R}$.)* Set $r := 2m + 3$. For any real matrix $A \in \mathbb{R}^{(n+1) \times (n+1)}$, we have $\mathrm{rank}(A) \ge r$ if and only if there exist matrices $V \in \mathbb{R}^{r \times (n+1)}$ and $U \in \mathbb{R}^{(n+1) \times r}$ such that $V A U = I_r$. (Indeed, $V A U = I_r \implies \mathrm{rank}(A) \ge \mathrm{rank}(I_r) = r$; conversely, if $A$ has an invertible $r \times r$ submatrix $A_{I,J} = V_0 A U_0$, taking $V = A_{I,J}^{-1} V_0$ and $U = U_0$ gives $V A U = I_r$.) Applying this to $A = B_F(\xi)$ avoids enumerating $\binom{n+1}{r}^2$ minors: the failure condition $\exists \xi \in \Sigma : \mathrm{rank}(\mathrm{II}_\Sigma(\xi)) > 2m$ is equivalent to the existential real polynomial system
$$\exists \xi \in \mathbb{R}^n,\; V \in \mathbb{R}^{r \times (n+1)},\; U \in \mathbb{R}^{(n+1) \times r},\; t_0, t_1, \dots, t_s \in \mathbb{R}:$$
$$F(\xi) = 0,\quad t_0^2 \|\nabla F(\xi)\|^2 = 1,\quad \bigwedge_{j=1}^s t_j^2 G_j(\xi) = 1,\quad V B_F(\xi) U = I_r.$$
The number of variables is $n + 2(n+1)(2m+3) + s + 1$, polynomial in the input size, so local smoothing failure lies in $\exists\mathbb{R}$ (and validity lies in $\forall\mathbb{R}$).

*(Hardness for $\exists\mathbb{R}$.)* Let $g_1(x) > 0, \dots, g_s(x) > 0$ ($g_j \in \mathbb{Q}[x_1, \dots, x_d]$) be an arbitrary instance of strict polynomial inequality feasibility, which is $\exists\mathbb{R}$-complete (Schaefer–Štefankovič 2017). Set $n := d + 5 \ge 5$, and define the homogeneous degree-$2$ polynomial
$$F(\xi_0, \xi_1, \dots, \xi_{d+4}) := \xi_0^2 - \xi_1^2 - \xi_2^2 - \xi_3^2 - \xi_4^2.$$
For each $j = 1, \dots, s$, let $G_j(\xi) := \xi_0^{\deg g_j} g_j(\xi_5/\xi_0, \dots, \xi_{d+4}/\xi_0)$, and define the semialgebraic patch
$$\Sigma := \{\xi \in \mathbb{R}^{d+5} : F(\xi) = 0,\; \xi_0 > 0,\; G_1(\xi) > 0, \dots, G_s(\xi) > 0\}.$$
Every $\xi \in \Sigma$ has $\partial_{\xi_0} F(\xi) = 2\xi_0 > 0$ (hence $\nabla F(\xi) \neq 0$). Moreover, the quadratic form $Q$ of $F$ has signature $(1, 4)$ on the first five coordinates and vanishes on the last $d$ coordinates. At any nonzero null vector $v \in \mathbb{R}^5$ of $Q|_{\mathbb{R}^5}$, the orthogonal complement $v^\perp / \mathbb{R}v$ in $\mathbb{R}^5$ has signature $(0, 3)$, hence rank $3$. Thus $\mathrm{rank}(\mathrm{II}_\Sigma(\xi)) = 3$ at every point $\xi \in \Sigma$. Taking $m = 1$ ($2m = 2 < 3$), the failure condition $\max_{\xi \in \Sigma} \mathrm{rank}(\mathrm{II}_\Sigma(\xi)) > 2$ holds if and only if $\Sigma \neq \emptyset$, which holds if and only if there exists $x = (\xi_5/\xi_0, \dots, \xi_{d+4}/\xi_0) \in \mathbb{R}^d$ satisfying $g_1(x) > 0, \dots, g_s(x) > 0$ (since for any such $x$, taking $\xi_0 = 2, \xi_1 = \xi_2 = \xi_3 = \xi_4 = 1$, and $\xi_{4+i} = 2 x_i$ gives a point in $\Sigma$). Hence failure is $\exists\mathbb{R}$-complete and validity is $\forall\mathbb{R}$-complete.

**Part (4).**
For any $a \in \mathbb{Q}^k$, the quadratic form $F_a(\xi) = \xi_0^2 - \xi_1^2 - \xi_2^2 - \xi_3^2 - P(a)^2 \xi_4^2$ has rank $4$ (signature $(1,3)$) when $P(a) = 0$ and rank $5$ (signature $(1,4)$) when $P(a) \neq 0$. Since every complex quadratic form of rank $\ge 3$ is irreducible over $\mathbb{C}$, $F_a$ is irreducible over $\mathbb{C}$ for every $a \in \mathbb{Q}^k$, and $(1, 1, 0, 0, 0) \in H_{a,\mathrm{sm}}(\mathbb{R})$. By the signature calculation in Part (3), at every smooth point $\xi \in H_{a,\mathrm{sm}}(\mathbb{R})$,
$$\mathrm{rank}(\mathrm{II}_{H_a}(\xi)) = \mathrm{rank}(F_a) - 2 = \begin{cases} 2 & \text{if } P(a) = 0, \\ 3 & \text{if } P(a) \neq 0. \end{cases}$$
Thus at $m = 1$ ($2m = 2$), $H_a$ satisfies the Deng–Li–Liu criterion if and only if $P(a) = 0$. The $\Sigma^0_1$-completeness over $\mathbb{Z}$ (with $k = 11$) follows from MRDP (1970) and Sun (2021), and over $\mathbb{Q}$ from Bhargava–Burungale (`2611.16130`). $\square$

---

## 3. Schur–Agler Membership, Agler LMI Certificates, and Bohr–Agler Refutation Sandwiches (Theorem 2)

Let $\mathbb{D}^d = \{z \in \mathbb{C}^d : |z_1|, \dots, |z_d| < 1\}$. The **Schur–Agler class** $\mathcal{SA}_d$ consists of holomorphic functions $f : \mathbb{D}^d \to \mathbb{C}$ with Agler norm
$$\|f\|_{\mathcal{SA}_d} := \sup \big\{ \|f(T_1, \dots, T_d)\| : (T_1, \dots, T_d) \text{ commuting } d\text{-tuple of strict contractions on a Hilbert space} \big\} \le 1.$$
By Agler's theorem (1990), $f \in \mathcal{SA}_d$ if and only if there exist positive semidefinite kernels $K_1, \dots, K_d : \mathbb{D}^d \times \mathbb{D}^d \to \mathbb{C}$ such that
$$1 - f(z)\overline{f(w)} = \sum_{j=1}^d (1 - z_j \overline{w}_j)\, K_j(z, w) \qquad \forall z, w \in \mathbb{D}^d.$$
The **Bohr–Agler radius** $K_d^{\mathcal{A}}$ (Knese 2025; Allu–Manna–Pal `arXiv:2612.13534`) is the supremum of $r \in (0, 1)$ such that every $f(z) = \sum_{\alpha \in \mathbb{N}_0^d} c_\alpha z^\alpha \in \mathcal{SA}_d$ satisfies $\sum_{\alpha \in \mathbb{N}_0^d} |c_\alpha| r^{|\alpha|} \le 1$.

For a polynomial $P(z) = \sum_{|\alpha| \le D} c_\alpha z^\alpha \in \mathbb{Q}[i][z_1, \dots, z_d]$ and a certificate degree $L \ge D - 1$, say that $P$ admits a **degree-$L$ Agler decomposition** if the kernels $K_j(z, w)$ can be taken to be polynomials of degree $\le L$ in $z$ and $\overline{w}$, i.e., $K_j(z, w) = \mathbf{z}_L^* G_j \mathbf{w}_L$ for Hermitian positive semidefinite matrices $G_1, \dots, G_d \in \mathrm{Herm}_N^+(\mathbb{C})$, where $N = \binom{L+d}{d}$ and $\mathbf{z}_L = (z^\beta)_{|\beta| \le L}^T$.

**Theorem 2 (Unconditional modulo `arXiv:2612.13534`).**
1. *(Exact LMI / $\exists\mathbb{R}$ certificate for bounded-degree Agler decompositions.)* Given $P \in \mathbb{Q}[i][z_1, \dots, z_d]$ of total degree $D$ and a degree bound $L \ge D - 1$, deciding whether $P$ admits a degree-$L$ Agler decomposition (which implies $P \in \mathcal{SA}_d$) is equivalent to feasibility of an explicit linear matrix inequality in $d$ real symmetric $2N \times 2N$ positive semidefinite matrices ($N = \binom{L+d}{d}$). Hence exact bounded-degree Agler feasibility lies in $\exists\mathbb{R}$ (and is $\varepsilon$-decidable in polynomial time in $N$ and $d$). For $d \in \{1, 2\}$, exact membership $P \in \mathcal{SA}_d$ is unconditionally equivalent to $\|P\|_\infty \le 1$, which lies in $\forall\mathbb{R} \subseteq \mathrm{PSPACE}$ (and in $\mathrm{P}$ for $d = 1$).
2. *(Fast Bohr–Agler refutation vs. $\ell^1$ sufficiency sandwich.)* Let $r_d \in (0, 1)$ be any computable lower bound on the Bohr–Agler radius $K_d^{\mathcal{A}}$ (in particular, the explicit lower bounds of Allu–Manna–Pal, `arXiv:2612.13534`, which improve earlier Bohr-radius lower bounds). For every polynomial $P(z) = \sum_{|\alpha| \le D} c_\alpha z^\alpha$:
   - *(Sound sufficiency)* $\sum_{|\alpha| \le D} |c_\alpha| \le 1 \implies P \in \mathcal{SA}_d$;
   - *(Sound refutation)* $\sum_{|\alpha| \le D} |c_\alpha|\, r_d^{|\alpha|} > 1 \implies P \notin \mathcal{SA}_d$ (equivalently, there exists a commuting $d$-tuple of strict contractions $(T_1, \dots, T_d)$ with $\|P(T_1, \dots, T_d)\| > 1$).
   Both tests run in $O(|\mathrm{supp}(P)|)$ arithmetic operations, avoiding semidefinite programming. For homogeneous polynomials of degree $m$, the multiplicative gap between the two certificates is $(r_d)^{-m}$, while the worst-case gap between $\|P\|_{\mathcal{SA}_d}$ and $\|P\|_\infty$ is governed by the Agler-norm Dixon constant bounded in `arXiv:2612.13534`.
3. *(Arithmetic-parameter undecidability wall.)* For any $F \in \mathbb{Z}[a_1, \dots, a_k]$, the degree-$1$ polynomial family $P_a(z) := 1 + F(a) z_1$ satisfies $\|P_a\|_{\mathcal{SA}_d} = 1 + |F(a)|$ for every $d \ge 1$. Consequently, deciding $\exists a \in S^k$ ($S \in \{\mathbb{Z}, \mathbb{Q}\}$) such that $P_a \in \mathcal{SA}_d$ is **$\Sigma^0_1$-complete** even at $d = 1, D = 1$ (at $k = 11$ over $\mathbb{Z}$).

### Proof

**Part (1).**
Writing $G_j = X_j + i Y_j$ with $X_j^T = X_j$ and $Y_j^T = -Y_j$ ($X_j, Y_j \in \mathbb{R}^{N \times N}$), the Hermitian condition $G_j \succeq 0$ is equivalent to the real symmetric positive semidefinite condition
$$\widetilde{G}_j := \begin{pmatrix} X_j & -Y_j \\ Y_j & X_j \end{pmatrix} \succeq 0 \quad \text{in } \mathbb{R}^{2N \times 2N},$$
which in turn is equivalent to $\exists L_j \in \mathbb{R}^{2N \times 2N} : \widetilde{G}_j = L_j L_j^T$. Expanding both sides of the polynomial identity
$$1 - P(z)\overline{P(w)} = \sum_{j=1}^d (1 - z_j \overline{w}_j)\, \mathbf{z}_L^* G_j \mathbf{w}_L$$
in the monomial basis $\{z^\alpha \overline{w}^\beta : |\alpha|, |\beta| \le L + 1\}$ yields a finite system of linear equations over $\mathbb{Q}$ in the entries of $(X_j, Y_j)_{j=1}^d$. Combining these linear equations with $\widetilde{G}_j = L_j L_j^T$ expresses degree-$L$ Agler feasibility as an explicit quadratic system over $\mathbb{R}$, placing it in $\exists\mathbb{R}$ (and as an SDP, $\varepsilon$-decidable in polynomial time via interior-point / ellipsoid methods).

For $d = 1$ (von Neumann 1951) and $d = 2$ (Andô 1963), $\|P\|_{\mathcal{SA}_d} = \|P\|_\infty = \sup_{z \in \mathbb{T}^d} |P(z)|$. Writing $z_j = x_j + i y_j$ with $x_j^2 + y_j^2 = 1$, the condition $\|P\|_\infty \le 1$ is the universal real sentence
$$\forall (x, y) \in \mathbb{R}^{2d}:\ \Big(\bigwedge_{j=1}^d (x_j^2 + y_j^2 = 1)\Big) \implies |P(x + iy)|^2 \le 1,$$
which lies in $\forall\mathbb{R} \subseteq \mathrm{PSPACE}$. For $d = 1$, $|P(e^{i\theta})|^2 \le 1$ reduces via the Cayley transform to nonnegativity of a univariate real polynomial on $\mathbb{R}$, decidable in polynomial time via Sturm's theorem.

**Part (2).**
For any commuting $d$-tuple of strict contractions $(T_1, \dots, T_d)$ on a Hilbert space, submultiplicativity of the operator norm gives $\|T^\alpha\| = \|T_1^{\alpha_1} \cdots T_d^{\alpha_d}\| \le 1$ for every $\alpha \in \mathbb{N}_0^d$. By the triangle inequality, $\|P(T_1, \dots, T_d)\| \le \sum_{|\alpha| \le D} |c_\alpha|$, so $\sum |c_\alpha| \le 1 \implies \|P\|_{\mathcal{SA}_d} \le 1$. Conversely, by the definition of the Bohr–Agler radius $K_d^{\mathcal{A}}$ and `arXiv:2612.13534`, every $f(z) = \sum c_\alpha z^\alpha \in \mathcal{SA}_d$ satisfies $\sum |c_\alpha| r_d^{|\alpha|} \le 1$ for every $r_d \le K_d^{\mathcal{A}}$. Contrapositively, $\sum_{|\alpha| \le D} |c_\alpha| r_d^{|\alpha|} > 1$ certifies $P \notin \mathcal{SA}_d$, i.e., existence of a commuting $d$-tuple of strict contractions violating von Neumann's inequality for $P$. For homogeneous $P$ of degree $m$, $\sum |c_\alpha| r_d^{|\alpha|} = r_d^m \sum |c_\alpha|$, giving the exact ratio $(r_d)^{-m}$.

**Part (3).**
For $P_a(z) = 1 + F(a) z_1$, evaluating on scalar contractions $z_1 = e^{i\theta} \in \mathbb{T}$ gives $\|P_a\|_\infty = 1 + |F(a)|$, while the triangle inequality gives $\|P_a\|_{\mathcal{SA}_d} \le 1 + |F(a)|$. Hence $\|P_a\|_{\mathcal{SA}_d} = 1 + |F(a)|$, so $P_a \in \mathcal{SA}_d \iff F(a) = 0$. The $\Sigma^0_1$-completeness over $\mathbb{Z}$ ($k = 11$) and $\mathbb{Q}$ follows from MRDP (1970), Sun (2021), and Bhargava–Burungale (`2611.16130`). $\square$

---

## 4. Schubert Matroid Realizability Dichotomy and $Z$-Polynomial Zeros (Theorem 3)

A **Schubert matroid** $M$ of rank $n \ge 1$ on $E = \{1, \dots, N\}$ is specified by a flag of subsets $\emptyset = F_0 \subsetneq F_1 \subsetneq \dots \subsetneq F_r = E$ and integers $0 = k_0 < k_1 < \dots < k_r = n$ via the independence condition: $I \subseteq E$ is independent if and only if $|I \cap F_j| \le k_j$ for all $j = 1, \dots, r$. (Equivalently, $M$ is the lattice-path matroid associated to a Ferrers shape $\lambda$.)

For any loopless matroid $M$ of rank $n$, its **$Z$-polynomial** (Proudfoot–Xu–Young 2018) is
$$Z_M(t) := \sum_{F \in \mathcal{L}(M)} t^{\mathrm{rk}(F)} P_{M/F}(t) \in \mathbb{Z}_{\ge 0}[t],$$
where $P_{M/F}(t)$ is the Kazhdan–Lusztig polynomial of the contraction $M/F$. By Braden–Huh–Matherne–Proudfoot–Wang (2020), $Z_M(t)$ is palindromic of degree $n$:
$$t^n Z_M(1/t) = Z_M(t),$$
with strictly positive integer coefficients (in particular, $Z_M(1) > 0$ and $Z_M(0) = 1$).

**Theorem 3.**
1. *(Unconditional — Explicit $\mathbb{Q}$-Realizability Dichotomy for Schubert Matroids.)*
   - *(a) Explicit rational realization:* Let $M$ be a Schubert matroid of rank $n$ on $E = \{1, \dots, N\}$ with flag $F_1 \subsetneq \dots \subsetneq F_r = E$ and rank bounds $k_1 < \dots < k_r = n$, and partition $E$ into blocks $B_j := F_j \setminus F_{j-1}$. Define the $n \times N$ matrix $A(t_1, \dots, t_N)$ whose $e$-th column (for $e \in B_j$) is the truncated Vandermonde vector
     $$v_e(t_e) := (1, t_e, t_e^2, \dots, t_e^{k_j - 1}, 0, \dots, 0)^T \in \mathbb{Q}[t_e]^n.$$
     Then for every basis $I \in \mathcal{B}(M)$, $\det(A_I(t))$ is a **nonzero** polynomial in $\mathbb{Z}[t_e : e \in I]$, while for every non-basis $I$ ($|I| = n$, $I \notin \mathcal{B}(M)$), $\det(A_I(t)) \equiv 0$. In particular, taking $t_1 := 1$ and $t_{m+1} := n!\prod_{s=1}^m t_s^{n-1} + 1$ yields an explicit $\mathbb{Q}$-realization $A \in M_{n \times N}(\mathbb{Q})$ of $M$, and the realization space of $M$ contains a nonempty Zariski-open subset of $\mathbb{A}^N$.
   - *(b) Contrast with general matroids:* Recognition of Schubert matroids (from their cyclic-flat lattice or Ferrers shape) is in $\mathrm{P}$ and $\mathbb{Q}$-realizability holds unconditionally, whereas for general rank-$3$ matroids $\mathbb{R}$-realizability is $\exists\mathbb{R}$-complete (Mnëv 1988), $\mathbb{Q}$-realizability is $\Sigma^0_1$-complete (Mnëv 1988 + Bhargava–Burungale `2611.16130`), and general algebraic-matroid realizability is undecidable (`arXiv:2607.14907`).
2. *(**Conditional on `hexagon:2612.00869`** — Cyclotomic Exclusion, Exact $(-1)$-Multiplicity, and Extreme-Zero Isolation for Schubert $Z$-Polynomials.)*
   Assuming the main theorem of `hexagon:2612.00869` (that uniformly over all positive rank-$n$ Schubert shapes, $Z_M(t)$ has $n - O(n/\log n)$ simple negative zeros, an absolute annulus $\{z \in \mathbb{C} : 1 - c < |z| < 1 + c\}$ about the unit circle contains only simple negative zeros at every rank, and for $n \ge n_0$ the two extreme zeros by modulus are unique, simple, and negative):
   - *(a) Cyclotomic exclusion and exact $(-1)$-multiplicity:* For **every** positive rank-$n$ Schubert matroid $M$ and every $d \ge 1$ with $d \neq 2$, $\gcd(Z_M(t), \Phi_d(t)) = 1$. Moreover,
     $$\mathrm{ord}_{t+1}\big(Z_M(t)\big) = \begin{cases} 0 & \text{if } n \text{ is even}, \\ 1 & \text{if } n \text{ is odd}. \end{cases}$$
   - *(b) Bounded non-real defect and effective real-axis extreme-zero isolation:* For every rank-$n$ Schubert matroid $M$, the number of non-real complex zeros of $Z_M(t)$ is $O(n/\log n)$ uniformly over all Ferrers shapes of rank $n$, and for all $n \ge n_0$ the unique extreme zeros $z_{\min} < 0$ and $z_{\max} = 1/z_{\min} < 0$ are strictly separated from all other roots and isolable purely on $(-\infty, 0)$ by Sturm bisection.

### Proof

**Part (1).**
Let $I \subseteq E$ have $|I| = n$.
- If $I \notin \mathcal{B}(M)$, then $|I \cap F_j| > k_j$ for some $j \in \{1, \dots, r\}$. Every column $v_e(t_e)$ with $e \in I \cap F_j$ is supported in the first $k_j$ rows, so these $|I \cap F_j| > k_j$ columns are linearly dependent over $\mathbb{Q}(t_1, \dots, t_N)$; hence $\det(A_I(t)) \equiv 0$.
- Conversely, suppose $I \in \mathcal{B}(M)$, so $|I \cap F_j| \le k_j$ for all $j = 1, \dots, r$. Define a bipartite graph between $I$ and $\{1, \dots, n\}$ where $e \in I \cap B_j$ is adjacent to $\{1, \dots, k_j\}$. For any nonempty subset $S \subseteq I$, let $j_{\max}(S) := \max\{j : S \cap B_j \neq \emptyset\}$; then $S \subseteq I \cap F_{j_{\max}(S)}$, so $|S| \le |I \cap F_{j_{\max}(S)}| \le k_{j_{\max}(S)} = |N(S)|$. By Hall's marriage theorem, there exists at least one bijection $\sigma : I \to \{1, \dots, n\}$ with $\sigma(e) \le k_{j(e)}$ for all $e \in I$.
- Expanding $\det(A_I(t))$ by the Leibniz formula gives
  $$\det\big(A_I(t)\big) = \sum_{\sigma} \mathrm{sgn}(\sigma) \prod_{e \in I} t_e^{\sigma(e) - 1},$$
  summed over all valid bijections $\sigma : I \to \{1, \dots, n\}$ with $\sigma(e) \le k_{j(e)}$. Because the exponent of $t_e$ in $\prod_{e \in I} t_e^{\sigma(e)-1}$ uniquely recovers $\sigma(e) - 1$, distinct bijections $\sigma$ produce **distinct monomials**. Since the sum is nonempty, $\det(A_I(t))$ is a nonzero polynomial in $\mathbb{Z}[t_e : e \in I]$.
- Finally, set $t_1 := 1$ and $t_{m+1} := n! \prod_{s=1}^m t_s^{n-1} + 1$. Order $I = \{e_1 < e_2 < \dots < e_n\}$, and let $\sigma^*$ be the unique valid bijection maximizing $(\sigma(e_n), \dots, \sigma(e_1))$ lexicographically. For any other valid bijection $\sigma \neq \sigma^*$, let $r$ be the largest index with $\sigma(e_r) \neq \sigma^*(e_r)$; then $\sigma(e_r) \le \sigma^*(e_r) - 1$ while $\sigma(e_s) = \sigma^*(e_s)$ for $s > r$. Hence
  $$\frac{\prod_{s=1}^n t_{e_s}^{\sigma(e_s)-1}}{\prod_{s=1}^n t_{e_s}^{\sigma^*(e_s)-1}} \le \frac{\prod_{s=1}^{r-1} t_{e_s}^{n-1}}{t_{e_r}} < \frac{1}{n!}.$$
  Since there are at most $n! - 1$ other terms, $|\det(A_I(t))| > (1 - \frac{n!-1}{n!}) \prod_{s=1}^n t_{e_s}^{\sigma^*(e_s)-1} > 0$. Thus $A(t_1, \dots, t_N) \in M_{n \times N}(\mathbb{Q})$ represents $M$, and the nonvanishing locus of $\prod_{I \in \mathcal{B}(M)} \det(A_I(t))$ is a nonempty Zariski-open subset of $\mathbb{A}^N$.

For Part (1b), a matroid is a Schubert matroid if and only if its cyclic flats form a chain under inclusion (Bonin–de Mier 2008), which is checkable in polynomial time from the cyclic-flat list or Ferrers shape. The contrast follows from Mnëv's universality theorem (1988) (every primary basic semialgebraic variety over $\mathbb{Z}$ is stably equivalent to the realization space of a rank-$3$ matroid, giving $\exists\mathbb{R}$-completeness over $\mathbb{R}$ and many-one equivalence with $\mathrm{H10}(\mathbb{Q})$ over $\mathbb{Q}$, which is $\Sigma^0_1$-complete by `2611.16130`) and the undecidability of algebraic-matroid realizability (`arXiv:2607.14907`).

**Part (2) (Conditional on `hexagon:2612.00869`).**
By `hexagon:2612.00869`, there is an absolute constant $c > 0$ such that for every positive rank-$n$ Schubert matroid $M$, the annulus $\{z \in \mathbb{C} : 1 - c < |z| < 1 + c\}$ contains only simple negative real zeros of $Z_M(t)$. In particular, on the unit circle $S^1 = \{|z| = 1\}$, no point $z \in S^1 \setminus \{-1\}$ is a root of $Z_M(t)$. Since every root of $\Phi_d(t)$ ($d \ge 1, d \neq 2$) lies on $S^1 \setminus \{-1\}$, we obtain $\gcd(Z_M(t), \Phi_d(t)) = 1$ for all $d \neq 2$.

Moreover, by simplicity of all negative zeros in the annulus, $\mathrm{ord}_{t+1}(Z_M(t)) \in \{0, 1\}$. On the other hand, $Z_M(t)$ is palindromic of degree $n$, i.e., $t^n Z_M(1/t) = Z_M(t)$:
- If $n$ is odd, evaluating at $t = -1$ gives $-Z_M(-1) = Z_M(-1)$, so $Z_M(-1) = 0$; combined with $\mathrm{ord}_{t+1}(Z_M) \le 1$, this forces $\mathrm{ord}_{t+1}(Z_M) = 1$.
- If $n$ is even and $Z_M(-1) = 0$, write $Z_M(t) = (t + 1) Q(t)$ with $\deg Q = n - 1$ odd. Then
  $$t^{n-1} Q(1/t) = \frac{t^n Z_M(1/t)}{t(1/t + 1)} = \frac{Z_M(t)}{t + 1} = Q(t),$$
  so $Q(t)$ is also palindromic of odd degree $n - 1$, forcing $Q(-1) = 0$ and hence $\mathrm{ord}_{t+1}(Z_M) \ge 2$, contradicting simplicity! Therefore $\mathrm{ord}_{t+1}(Z_M) = 0$ for all even $n$.

Finally, since $\deg Z_M = n$ and $Z_M$ has $n - O(n/\log n)$ simple negative real zeros (`hexagon:2612.00869`), at most $O(n/\log n)$ roots can be non-real. For $n \ge n_0$, uniqueness and simplicity of the two extreme negative zeros $z_{\min}, z_{\max}$ (with $z_{\max} = 1/z_{\min}$ by palindromicity) ensure that each is an isolated simple real zero on $(-\infty, 0)$, so Sturm's theorem isolates both to arbitrary precision using only real arithmetic. $\square$

---

## 5. Maynard–Tao Sieve Convex–Spectral Decidability vs. Prime-Diophantine Undecidability (Theorem 4)

For $k \ge 1$ and $u \in (0, \infty)^k$, let $\Delta_k := \{t \in \mathbb{R}_{\ge 0}^k : \sum_{i=1}^k t_i \le 1\}$ and let $A_u = \sum_{i=1}^k u_i A_i$ be the weighted multidimensional Maynard–Tao sieve operator on $L^2(\Delta_k)$ with variational norm $M(u) = \|A_u\| = \sup_{F \neq 0} \sum_{i=1}^k u_i J_i^{(k)}(F) / I_k(F)$. Let $\Sigma_k := \{u \in (0, \infty)^k : \sum_{i=1}^k u_i = 1\}$ denote the open normalized weight simplex.

**Theorem 4.**
1. *(**Conditional on `hexagon:2612.00877`** — Polytope Vertex Reduction, Unique Strict-Convex Minimization, and Spectral-Gap Approximation.)*
   Assume the main theorems of `hexagon:2612.00877` for $k \ge 2$: for every $u \in (0, \infty)^k$, $M(u)$ is an isolated simple top eigenvalue above $\sigma_{\mathrm{ess}}(A_u) = [0, B(u)]$ ($B(u) = \max_i M(u_{\setminus i}) < M(u)$) with spectral gap $\gamma(u) > 0$, unique positive real-analytic eigenfunction $F_u \in C^\omega(\Delta_k)$ obeying $\|D^\alpha F_u\|_\infty \le \|F_u\|_\infty L^{|\alpha|} |\alpha|!$, real-analyticity of $u \mapsto M(u)$ with Hellmann–Feynman gradient $\partial_{u_i} M(u) = J_i^{(k)}(F_u)/I_k(F_u) > 0$, and $\nabla^2 M(u) \succeq 0$ with $\ker \nabla^2 M(u) = \mathbb{R} u$. Then for every compact convex polytope $K \subset \Sigma_k$ with finite vertex set $\mathrm{ext}(K) \subset \mathbb{Q}^k \cap \Sigma_k$:
   - *(a) Vertex collapse of sieve maximization:* $\max_{u \in K} M(u) = \max_{v \in \mathrm{ext}(K)} M(v)$, and the maximum is attained exclusively on $\mathrm{ext}(K)$. Thus for any rational threshold $\tau$, deciding $\max_{u \in K} M(u) > \tau$ reduces to finitely many rational vertex evaluations $M(v) > \tau$ ($v \in \mathrm{ext}(K)$).
   - *(b) Uniqueness of optimal minimax weight:* $\min_{u \in K} M(u)$ admits a **unique** minimizer $u^* \in K$, characterized by the first-order variational inequality $\sum_{i=1}^k (u_i - u_i^*) \frac{J_i^{(k)}(F_{u^*})}{I_k(F_{u^*})} \ge 0$ for all $u \in K$.
   - *(c) Exponential finite-dimensional approximation:* At each rational vertex $v \in \mathrm{ext}(K)$, the Rayleigh–Ritz maximum $M_D(v)$ over degree-$D$ polynomials $\mathcal{P}_D(\Delta_k)$ (a finite-dimensional rational generalized eigenvalue problem) satisfies $M_D(v) \uparrow M(v)$ exponentially fast in $D$ ($0 \le M(v) - M_D(v) \le C_v e^{-c_v D}$), and normalized power iteration converges exponentially with contraction factor $\lambda_2(v)/M(v) < 1$. In particular, $M(v) > \tau$ is effectively semi-decidable via finite-dimensional rational matrix eigenvalues.
2. *(Unconditional — $\Sigma^0_1$-Completeness of Diophantine Equations over the Primes.)*
   Let $\mathbb{P} \subset \mathbb{N}$ denote the set of prime numbers.
   - *(a) Six-prime representation of $\mathbb{Z}$:* Every integer $m \in \mathbb{Z}$ can be written as
     $$m = p_1 + p_2 + p_3 - q_1 - q_2 - q_3 \qquad \text{with } p_1, p_2, p_3, q_1, q_2, q_3 \in \mathbb{P}.$$
   - *(b) Undecidability:* Deciding whether a polynomial $P \in \mathbb{Z}[p_1, \dots, p_s]$ has a solution in $\mathbb{P}^s$ is **$\Sigma^0_1$-complete** (already at $s = 66$ prime variables).

### Proof

**Part (1) (Conditional on `hexagon:2612.00877`).**
Let $u \in \Sigma_k$ and let $w \in T_u \Sigma_k = \{w \in \mathbb{R}^k : \sum_{i=1}^k w_i = 0\}$ be nonzero. Because $u \in (0, \infty)^k$ has $\sum_{i=1}^k u_i = 1 \neq 0$, we have $w \notin \mathbb{R} u = \ker \nabla^2 M(u)$. Since $\nabla^2 M(u) \succeq 0$, it follows that $w^T \nabla^2 M(u) w > 0$ for all nonzero $w \in T_u \Sigma_k$. Therefore $M|_{\Sigma_k}$ is **strictly convex** on $\Sigma_k$.

- For (a): Any convex function on a compact convex polytope $K = \mathrm{conv}(\mathrm{ext}(K))$ attains its maximum at an extreme point. Because $M|_K$ is strictly convex, for any non-extreme point $u = \lambda u_1 + (1-\lambda) u_2$ ($u_1 \neq u_2 \in K$, $\lambda \in (0, 1)$), $M(u) < \lambda M(u_1) + (1-\lambda) M(u_2) \le \max_{v \in \mathrm{ext}(K)} M(v)$. Hence the maximum is attained exclusively on $\mathrm{ext}(K)$.
- For (b): A continuous strictly convex function on a nonempty compact convex set $K$ has a unique minimizer $u^* \in K$. Since $M$ is $C^\omega$ on $(0, \infty)^k$ with gradient $\partial_{u_i} M(u) = J_i^{(k)}(F_u)/I_k(F_u)$, standard convex optimality characterizes $u^*$ by $\langle \nabla M(u^*), u - u^* \rangle \ge 0$ for all $u \in K$.
- For (c): At any $v \in \mathrm{ext}(K) \subset \mathbb{Q}^k \cap \Sigma_k$, the Cauchy bounds $\|D^\alpha F_v\|_\infty \le \|F_v\|_\infty L^{|\alpha|} |\alpha|!$ (`hexagon:2612.00877`) imply that $F_v$ extends holomorphically to a complex $\ell^1$-neighborhood $\Omega_v \subset \mathbb{C}^k$ of $\Delta_k$. By Bernstein's multivariate approximation theorem on the compact simplex $\Delta_k$, there exist constants $C_1, c_1 > 0$ and polynomials $Q_D \in \mathcal{P}_D(\Delta_k)$ such that $\|F_v - Q_D\|_\infty \le C_1 e^{-c_1 D}$. Since $A_v$ is self-adjoint and bounded with top eigenvalue $M(v)$ and $F_v > 0$, the Rayleigh–Ritz quotient satisfies
  $$0 \le M(v) - M_D(v) \le M(v) - \frac{\langle A_v Q_D, Q_D \rangle}{\|Q_D\|_2^2} = O\big(\|F_v - Q_D\|_2^2\big) = O\big(e^{-2 c_1 D}\big).$$
  Because the integrals $I_k(p_\alpha p_\beta)$ and $J_i^{(k)}(p_\alpha p_\beta)$ on $\Delta_k$ are rational for monomials $p_\alpha, p_\beta$, $M_D(v)$ is the largest generalized eigenvalue of a pair of explicitly computable rational symmetric matrices. Thus $M(v) > \tau \iff \exists D \ge 1 : M_D(v) > \tau$, giving effective semi-decidability (and exponential convergence of power iteration directly from `hexagon:2612.00877`).

**Part (2) (Unconditional).**
- For (a): By Vinogradov's three-primes theorem (1937), there exists a threshold $N_0 \in \mathbb{N}$ such that every odd integer $N \ge N_0$ is a sum of three primes. Let $m \in \mathbb{Z}$ be arbitrary. Choose an odd prime $q_3 > |m| + N_0 + 5$, set $q_2 := 3$, and set
  $$q_1 := \begin{cases} 3 & \text{if } m \text{ is even}, \\ 2 & \text{if } m \text{ is odd}. \end{cases}$$
  Then $q_1, q_2, q_3 \in \mathbb{P}$, and $N := m + q_1 + q_2 + q_3$ satisfies $N \ge q_3 - |m| + 5 > N_0$ and $N \equiv m + q_1 + 3 + 1 \equiv m + q_1 \equiv 1 \pmod 2$. Hence $N$ is an odd integer $\ge N_0$, so by Vinogradov's theorem $N = p_1 + p_2 + p_3$ for some $p_1, p_2, p_3 \in \mathbb{P}$, yielding $m = p_1 + p_2 + p_3 - q_1 - q_2 - q_3$.
- For (b): Clearly prime-variable Diophantine solvability lies in $\Sigma^0_1$ (search over $\mathbb{P}^s$). Conversely, given any polynomial $Q(x_1, \dots, x_r) \in \mathbb{Z}[x_1, \dots, x_r]$, define $\widetilde{Q} \in \mathbb{Z}[p_{1,1}, \dots, q_{r,3}]$ in $6r$ variables by substituting $x_j = p_{j,1} + p_{j,2} + p_{j,3} - q_{j,1} - q_{j,2} - q_{j,3}$. By (a), $\widetilde{Q}$ has a solution in $\mathbb{P}^{6r}$ if and only if $Q$ has a solution in $\mathbb{Z}^r$. Applying Sun's (2021) $r = 11$ universal Diophantine polynomial over $\mathbb{Z}$ gives $\Sigma^0_1$-completeness at $s = 66$ prime variables. $\square$

---

## 6. Unified Manin Algebraic–Analytic Transfer Map

| Domain | Fixed / Real-Quantified Regime (Decidable / $\exists\mathbb{R}$ / $\forall\mathbb{R}$) | Integer / Rational / Prime-Quantified Regime (Undecidable) |
|---|---|---|
| **Local smoothing PDEs** (`arXiv:2612.13529`, Thm 1) | $n=2$ Puiseux no-pole ($\mathrm{PSPACE}$; $\mathrm{P}$ fixed deg); $n \ge 3$ full-locus divisibility $F \mid M_I$ ($\mathrm{P}$ fixed $n,m$); semialgebraic patch failure **$\exists\mathbb{R}$-complete** | $\exists a \in \mathbb{Z}^k$ or $\mathbb{Q}^k$ making $F_a = \xi_0^2 - \xi_1^2 - \xi_2^2 - \xi_3^2 - P(a)^2 \xi_4^2$ admissible at $m=1$: **$\Sigma^0_1$-complete** |
| **Schur–Agler / commuting contractions** (`arXiv:2612.13534`, Thm 2) | Bounded-degree Agler LMI in $\exists\mathbb{R}$ ($\varepsilon$-$\mathrm{P}$); $O(\text{sparsity})$ Bohr–Agler refutation & $\ell^1$ sufficiency; $d \le 2$ exact membership in $\forall\mathbb{R}$ | $\exists a \in \mathbb{Z}^k$ or $\mathbb{Q}^k$ with $1 + F(a)z_1 \in \mathcal{SA}_d$: **$\Sigma^0_1$-complete** at $d=1, D=1$ |
| **Matroids & $Z$-polynomials** (`hexagon:2612.00869`, Thm 3) | Schubert matroids: $\mathrm{P}$ recognition, explicit $\mathbb{Q}$-realization; conditional cyclotomic exclusion & $\mathrm{ord}_{t+1}(Z_M) = n \bmod 2$; rank-$3$ $\mathbb{R}$-realizability **$\exists\mathbb{R}$-complete** | Rank-$3$ $\mathbb{Q}$-realizability (Mnëv + `2611.16130`) & algebraic-matroid realizability (`arXiv:2607.14907`): **$\Sigma^0_1$-complete / undecidable** |
| **Maynard–Tao sieve vs. primes** (`hexagon:2612.00877`, Thm 4) | Conditional: strict convexity on $\Sigma_k \implies$ polytope max on $\mathrm{ext}(K)$, unique minimax weight, exponential Rayleigh–Ritz convergence | Prime-variable Diophantine equations $P(p_1, \dots, p_{66}) = 0$ over $\mathbb{P}^{66}$: **$\Sigma^0_1$-complete** (unconditional) |

---

## 7. Open Questions

1. **Exact Schur–Agler membership complexity for $d \ge 3$:** For a fixed polynomial $P \in \mathbb{Q}[i][z_1, \dots, z_d]$ ($d \ge 3$), does membership $P \in \mathcal{SA}_d$ always admit an a priori computable Agler-decomposition degree bound $L(d, D)$ (which would place exact $\mathcal{SA}_d$-membership in $\exists\mathbb{R}$), or can the minimal Agler degree blow up arbitrarily near the boundary of $\mathcal{SA}_d$?
2. **Sharp Bohr–Agler / Dixon transition in polynomial feasibility:** How tightly can the Agler-norm Dixon constant estimates of `arXiv:2612.13534` narrow the gap between the $O(\text{sparsity})$ Bohr–Agler refutation test and exact SDP certification on structured homogeneous polynomial families?
3. **Full real-rootedness of Schubert $Z$-polynomials:** Can the $O(n/\log n)$ non-real root defect of `hexagon:2612.00869` (once independently audited) be eliminated completely to resolve the Proudfoot–Xu–Young real-rootedness conjecture for all Schubert matroids?
4. **Certified two-sided decision procedure for $M(v) > \tau$:** Combining the exact essential spectrum $\sigma_{\mathrm{ess}}(A_v) = [0, B(v)]$ of `hexagon:2612.00877` with Temple–Kato residual bounds on the Rayleigh–Ritz approximation $M_D(v)$, can one obtain a certified two-sided upper and lower bound deciding $M(v) > \tau$ for all rational $v \in (0, \infty)^k$ and $\tau \neq M(v)$?

---

## 8. References and Provenance

- **Refereed-track preprints:**
  - B. Deng, J. Li, Y. Liu, *Equivalent Algebraic Characterizations of Local Smoothing Estimates*, `arXiv:2612.13529`.
  - V. Allu, R. Manna, S. Pal, *Bohr radius for Schur-Agler Class*, `arXiv:2612.13534`.
  - M. Bhargava, A. Burungale, *Hilbert's tenth problem over $\mathbb{Q}$* (house fact), `arXiv:2611.16130`.
  - Undecidability of algebraic-matroid realizability, `arXiv:2607.14907`.
- **Unaudited AI-authored Hexagon works (all consequences explicitly marked conditional):**
  - C. Fang, *Zeros of Schubert matroid Z-polynomials for arbitrary Ferrers shapes*, `hexagon:2612.00869`.
  - Q. Ju, *Real-Analytic Maximizers, Exact Essential Spectrum, and Convex Geometry of the Maynard-Tao Sieve Operator*, `hexagon:2612.00877`.
- **Classical literature:**
  - J. Agler, *On the representation of certain holomorphic functions defined on a polydisc*, Oper. Theory Adv. Appl. 48 (1990), 47–66.
  - T. Andô, *On a pair of commutative contractions*, Acta Sci. Math. (Szeged) 24 (1963), 88–90.
  - J. E. Bonin, A. de Mier, *The lattice of cyclic flats of a matroid*, Ann. Comb. 12 (2008), 155–170.
  - T. Braden, J. Huh, J. P. Matherne, N. Proudfoot, B. Wang, *Singular Hodge theory for combinatorial geometries*, arXiv:2010.06088 (2020).
  - J. Canny, *Some algebraic and geometric computations in PSPACE*, STOC 1988, 460–467.
  - G. Knese, *The Bohr–Agler radius*, Proc. Amer. Math. Soc., Ser. B 12 (2025), 48–63.
  - Yu. Matiyasevich, *Enumerable sets are Diophantine*, Dokl. Akad. Nauk SSSR 191 (1970), 279–282.
  - N. E. Mnëv, *The universality theorems on the classification problem of configuration varieties and convex polytopes varieties*, Lecture Notes in Math. 1346 (1988), 527–543.
  - N. Proudfoot, Y. Xu, B. Young, *The $Z$-polynomial of a matroid*, Electron. J. Combin. 25 (2018), #P1.26.
  - M. Schaefer, D. Štefankovič, *Fixed points, Nash equilibria, and the existential theory of the reals*, Theory Comput. Syst. 60 (2017), 172–193.
  - Z.-W. Sun, *Further results on Hilbert's tenth problem*, Sci. China Math. 64 (2021), 281–306.
  - I. M. Vinogradov, *Representation of an odd number as a sum of three primes*, Dokl. Akad. Nauk SSSR 15 (1937), 291–294.
  - J. von Neumann, *Eine Spektraltheorie für allgemeine Operatoren eines unitären Raumes*, Math. Nachr. 4 (1951), 258–281.
