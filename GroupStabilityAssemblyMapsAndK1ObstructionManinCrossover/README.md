# Group Stability, Assembly Maps, and $K_1$-Injectivity Obstructions: A Manin-Programme Crossover

**Status:** Informal written proof, not independently audited; unconditional modulo the cited arXiv preprints and house facts.

---

## Overview

This package develops unconditional crossover theorems linking three recent $K$-theory and operator-algebra preprints (`arXiv:2612.12327`, `arXiv:2612.09636`, `arXiv:2612.11305`) to the Manin programme's computability and obstruction frontiers:

1. **Quantitative Quasi-Representation Stability (`arXiv:2612.12327`, Lily Zhang) $\times$ Approximate-vs-Exact Matrix-Equation Decidability:** We prove that Zhang's linear-in-$k/\eta$ dimension bound collapses unbounded stable equivalence of finite-dimensional quasi-representations of amenable groups from $\Sigma^0_1$ to the existential theory of the reals $\exists\mathbb{R} \subseteq \mathrm{PSPACE}$ (with optimal $\Omega(k/\eta)$ rank barrier whenever $F_0 \neq \{e\}$), and we prove a sharp three-way computability separation on finitely presented amenable groups with unsolvable word problem (such as Kharlampovich's solvable group): exact finite-dimensional unitary separation fails on the nontrivial residual-finiteness kernel, asymptotic operator-norm quasi-representation separation faithfully detects $w \neq 1$ ($\Pi^0_1$-complete) via quasidiagonality and polar decomposition, while quantitative stable equivalence remains decidable in $\exists\mathbb{R}$.
2. **Assembly Map Conjectures (`arXiv:2612.09636`, Wolfgang Lück & Thomas Schick) $\times$ Manifold and Homotopy-Equivalence Decidability Cutoffs:** We prove that the OpenAI injectivity counterexamples to the reduced Baum–Connes Conjecture without coefficients satisfy $\ker(\lambda_* : K_*(C^*_{\max}(\Gamma)) \to K_*(C^*_r(\Gamma))) \cap \operatorname{im}(\mu_{\max}) \neq 0$ (hence fail $K$-amenability) while preserving Full Farrell–Jones, Novikov, and the Stable Gromov–Lawson–Rosenberg (SGLR) Conjecture; and via an amenable-retraction diagram on $\Gamma_{\mathrm{Kh}} \times \Gamma_{\mathrm{OAI}}$, we construct discrete groups simultaneously exhibiting Full Farrell–Jones and Novikov validity, failure of reduced Baum–Connes (injectivity or surjectivity), and a $\Sigma^0_1$-complete word problem (yielding $\Sigma^0_1$-complete loop contractibility on any realizing closed smooth $n$-manifold, $n \ge 4$, even while torsion-free Whitehead-torsion obstructions vanish identically).
3. **Proper Infiniteness $\not\Rightarrow K_1$-Injectivity (`arXiv:2612.11305`, Alexander G. Ravnanger, Mikael Rørdam & Ryo Toyota) $\times$ Rank-$1$ vs. Rank-$2$ Unitary-Path Obstruction:** We prove an exact rank-$2$ stabilization collapse for *every* properly infinite unital $C^*$-algebra $A$: every $u \in \ker(U(A)/U_0(A) \to K_1(A))$ becomes connected to the identity in $U(M_2(A))$ (and its corner compression $s_1 u s_1^* + (1_A - s_1 s_1^*)$ lies in $U_0(A)$). Combined with `arXiv:2612.11305`, this yields a properly infinite unital $C^*$-algebra $A$ and a unitary $u \in U(A)$ of **exact unitary stabilization index $\mathrm{stab}_1(u) = 2$**, and via character retractions extends this exact rank-$2$ unitary-path gap to $A \otimes_{\min} B$ for every unital $C^*$-algebra $B$ admitting a character (including $C^*_{\max}(\Gamma)$ for every discrete group $\Gamma$, $C^*_r(\Gamma)$ for every amenable group $\Gamma$, and $C(X)$ for every nonempty compact Hausdorff space $X$).

---

## Summary of Results

| Result | Statement (abbreviated) | Primary Input | Status |
| :--- | :--- | :--- | :--- |
| **Theorem 1.1** | Zhang's $Ck/\eta$ bound collapses quantitative $(F_0,\varepsilon_0/2,\eta)$-stable equivalence of computable quasi-representations of amenable groups from $\Sigma^0_1$ to $\exists\mathbb{R} \subseteq \mathrm{PSPACE}$; Zhang's $\Omega(k/\eta)$ optimality gives a matching stabilization-rank lower bound for $F_0 \neq \{e\}$. | `arXiv:2612.12327` (Zhang), Tarski–Seidenberg / Canny | Unconditional (modulo `arXiv:2612.12327`) |
| **Theorem 1.2** | Every finitely presented amenable group $\Gamma = \langle S \mid R \rangle$ with unsolvable word problem (e.g. Kharlampovich 1981) is operator-norm unitary **non-stable** and exhibits a three-way separation: exact finite-dimensional separation misses $\ker_{\mathrm{rf}}(\Gamma) \neq \{1\}$, asymptotic operator-norm quasi-representation separation $\mathrm{ApproxSep}_\Gamma(w)$ characterizes $w \neq 1$ ($\Pi^0_1$-complete), while quantitative stable equivalence is decidable in $\exists\mathbb{R}$. | `arXiv:2612.12327` (Zhang), Tikuisis–White–Winter (2017), Kharlampovich (1981), Mal'cev | Unconditional (modulo `arXiv:2612.12327`) |
| **Theorem 2.1** | On the OpenAI injectivity counterexamples $\Gamma_{\mathrm{inj}}$ to reduced Baum–Connes, $\ker(\lambda_* : K_*(C^*_{\max}(\Gamma_{\mathrm{inj}})) \to K_*(C^*_r(\Gamma_{\mathrm{inj}}))) \cap \operatorname{im}(\mu_{\max}) \neq 0$ (failure of $K$-amenability and amenability), while Full Farrell–Jones, maximal BC injectivity with coefficients, Novikov, and SGLR all hold. | `arXiv:2612.09636` (Lück–Schick) | Unconditional (modulo `arXiv:2612.09636`) |
| **Theorem 2.2** | For $H = \Gamma_{\mathrm{Kh}}$ (amenable, solvable, $\Sigma^0_1$-complete word problem) and $Q = \Gamma_{\mathrm{OAI}}$ (OpenAI / OpenAI–Yu reduced-BC counterexample), $H \times Q$ satisfies Full Farrell–Jones and Novikov, has $\Sigma^0_1$-complete word problem, and fails reduced Baum–Connes (injectivity or surjectivity) via amenable retraction; on closed $n$-manifolds ($n \ge 4$) realizing $H$ (or $H \times Q$ when $Q$ is finitely presented), loop contractibility is $\Sigma^0_1$-complete despite Full Farrell–Jones (and $\mathrm{Wh}=0$ in the torsion-free case). | `arXiv:2612.09636` (Lück–Schick), Wegner (2015), Bartels–Lück (2012), Kharlampovich (1981) | Unconditional (modulo `arXiv:2612.09636`) |
| **Theorem 3.1** | In every properly infinite unital $C^*$-algebra $A$, every $u \in \ker(U(A)/U_0(A) \to K_1(A))$ satisfies $s_1 u s_1^* + (1_A - s_1 s_1^*) \in U_0(A)$ and $u \oplus 1_A \in U_0(M_2(A))$; combined with `arXiv:2612.11305`, there exists a properly infinite unital $C^*$-algebra $A$ with a unitary $u \in U(A)$ of **exact stabilization index $\mathrm{stab}_1(u) = 2$**. | `arXiv:2612.11305` (Ravnanger–Rørdam–Toyota) | Unconditional (modulo `arXiv:2612.11305`) |
| **Theorem 3.2** | For the `arXiv:2612.11305` algebra $A$ and every unital $C^*$-algebra $B$ admitting a character (including $C^*_{\max}(\Gamma)$ for every discrete group $\Gamma$, $C^*_r(\Gamma)$ for every amenable $\Gamma$, and $C(X)$ for every nonempty compact Hausdorff $X$), $A \otimes_{\min} B$ is properly infinite, not $K_1$-injective, and contains $u \otimes 1_B$ with $\mathrm{stab}_1(u \otimes 1_B) = 2$. | `arXiv:2612.11305` (Ravnanger–Rørdam–Toyota), Theorem 3.1 | Unconditional (modulo `arXiv:2612.11305`) |
| **Theorem 4.1** | Unified Three-Wall Synthesis contrasting approximate-vs-exact matrix stability, reduced-vs-maximal assembly, and rank-$1$-vs-rank-$2$ unitary-path obstructions. | Theorems 1.1–3.2 | Unconditional (modulo cited preprints) |

---

## 1. Quantitative Quasi-Representation Stability and Matrix-Equation Decidability

### 1.1 Cited Input (`arXiv:2612.12327`)

Let $\Gamma$ be a countable discrete group. For a finite subset $F \subseteq \Gamma$ and $\varepsilon > 0$, a map $\varphi : \Gamma \to U(k)$ (with $\varphi(e) = I_k$) is an **$(F, \varepsilon)$-quasi-representation** if
$$\|\varphi(gh) - \varphi(g)\varphi(h)\| < \varepsilon \quad \text{for all } g, h \in F,$$
where $\|\cdot\|$ denotes the operator norm on $M_k(\mathbb{C})$. Two quasi-representations are *stably equivalent* if they become approximately unitarily conjugate after taking direct sums with a common quasi-representation (of arbitrary finite dimension).

> **Cited Theorem A (Lily Zhang, `arXiv:2612.12327`).** *Let $\Gamma$ be a countable discrete amenable group. Given a finite set $F_0 \subseteq \Gamma$ containing the identity $e$ and $0 < \varepsilon_0 < 1$, there exist a finite set $F_1 \supseteq F_0^2$ and constants $\varepsilon_1, C > 0$ with the following property. For any two stably equivalent $k$-dimensional $(F_1, \varepsilon_1)$-quasi-representations $\varphi, \psi$ and every $0 < \eta \le 1$, there exists a common $(F_0, \varepsilon_0/2)$-quasi-representation $r$ of dimension at most $Ck/\eta$ and a unitary $u$ such that*
> $$\|u(\varphi(g) \oplus r(g))u^* - (\psi(g) \oplus r(g))\| < \eta \quad \text{for every } g \in F_0^2.$$
> *The same dimension bound holds for quasi-representations with equal characters on a Rips complex of sufficiently large scale. The order $k/\eta$ is optimal whenever $F_0 \neq \{e\}$.*

### 1.2 Effective $\exists\mathbb{R}$ Collapse of Quantitative Stable Equivalence

For a finite set $F_0 \subseteq \Gamma$ containing $e$, rational parameters $\varepsilon_0, \eta \in \mathbb{Q} \cap (0,1]$, computable (algebraic-entry) $k$-dimensional maps $\varphi, \psi : F_0^2 \to U(k)$, and a dimension bound $M \in \mathbb{N}$, define the **bounded-rank quantitative stable-equivalence predicate** $\mathrm{StabEq}_{F_0, \varepsilon_0/2}(\varphi, \psi; \eta, M)$ to hold iff there exist $m \in \{0, 1, \dots, M\}$, a map $r : F_0^2 \to U(m)$ with $r(e) = I_m$ satisfying
$$\|r(gh) - r(g)r(h)\| \le \frac{\varepsilon_0}{2} \quad \forall g, h \in F_0,$$
and a unitary $u \in U(k+m)$ such that
$$\|u(\varphi(g) \oplus r(g))u^* - (\psi(g) \oplus r(g))\| < \eta \quad \forall g \in F_0^2.$$

**Theorem 1.1 (Effective $\exists\mathbb{R}$ Collapse and Optimal Rank Barrier).**
*Let $\Gamma$ be a countable discrete amenable group, $F_0 \subseteq \Gamma$ a finite subset containing $e$, and $\varepsilon_0 \in \mathbb{Q} \cap (0, 1)$. Let $F_1 \supseteq F_0^2$ and $\varepsilon_1, C > 0$ be the parameters supplied by Cited Theorem A (`arXiv:2612.12327`). Then:*
1. *(Existential-Real Encoding)* For every $M \in \mathbb{N}$, every $\eta \in \mathbb{Q} \cap (0,1]$, and any pair of algebraic-entry maps $\varphi, \psi : F_0^2 \to U(k)$, the predicate $\mathrm{StabEq}_{F_0, \varepsilon_0/2}(\varphi, \psi; \eta, M)$ is expressible as an existential sentence in the first-order theory of $(\mathbb{R}, +, \cdot, 0, 1, <)$ of bit-size polynomial in $|F_0^2| \cdot (k + M)^2$ and the bit-lengths of $\varphi, \psi, \varepsilon_0, \eta$. Consequently, $\mathrm{StabEq}_{F_0, \varepsilon_0/2}(\varphi, \psi; \eta, M)$ is decidable in $\exists\mathbb{R} \subseteq \mathrm{PSPACE}$.
2. *(Collapse from $\Sigma^0_1$ to $\exists\mathbb{R}$)* On stably equivalent $k$-dimensional $(F_1, \varepsilon_1)$-quasi-representations $\varphi, \psi$ of $\Gamma$, the unbounded existential search $\exists m \in \mathbb{N},\; \mathrm{StabEq}_{F_0, \varepsilon_0/2}(\varphi, \psi; \eta, m)$ (a priori only $\Sigma^0_1$) collapses to the bounded predicate $\mathrm{StabEq}_{F_0, \varepsilon_0/2}(\varphi, \psi; \eta, \lfloor Ck/\eta \rfloor)$, which is decidable in $\exists\mathbb{R} \subseteq \mathrm{PSPACE}$ once $C$ is fixed.
3. *(Optimal Rank Lower Bound)* Whenever $F_0 \neq \{e\}$, no bounded-rank decision procedure restricted to stabilizing dimension $m = o(k/\eta)$ can decide quantitative $(F_0, \varepsilon_0/2, \eta)$-stable equivalence across all $k \ge 1$ and $\eta \in (0, 1]$.

*Proof.*
For (1), fix $m \in \{0, 1, \dots, M\}$. Identify each matrix $X \in M_d(\mathbb{C})$ with its pair of real matrices $(\operatorname{Re} X, \operatorname{Im} X) \in \mathbb{R}^{2d^2}$. The unitary constraint $X^* X = I_d$ is a finite system of quadratic polynomial equations over $\mathbb{Q}$ in these real variables. We apply this to $r(g) \in U(m)$ ($g \in F_0^2$, with $r(e) = I_m$) and $u \in U(k+m)$.

To eliminate the operator-norm inequalities without introducing universal quantifiers, recall two elementary characterizations for a Hermitian matrix $H \in M_d(\mathbb{C})$:
- $H \succeq 0$ if and only if there exists $B \in M_d(\mathbb{C})$ such that $H = B^* B$ (by the spectral theorem, taking $B = H^{1/2}$ in the forward direction, and noting $\langle B^* B v, v \rangle = \|Bv\|^2 \ge 0$ in the reverse direction).
- $H \succ 0$ if and only if there exist $B \in M_d(\mathbb{C})$ and $t \in \mathbb{R}$ with $t > 0$ such that $H - t I_d = B^* B$ (taking $t = \lambda_{\min}(H) > 0$ in the forward direction, and noting $\langle Hv, v \rangle = t\|v\|^2 + \|Bv\|^2 \ge t\|v\|^2 > 0$ for all $v \neq 0$ in the reverse direction).

For any $A \in M_d(\mathbb{C})$ and $\alpha > 0$, $\|A\| \le \alpha$ is equivalent to $\alpha^2 I_d - A^* A \succeq 0$, and $\|A\| < \alpha$ is equivalent to $\alpha^2 I_d - A^* A \succ 0$. Applying the first characterization to $A = r(gh) - r(g)r(h)$ with $\alpha = \varepsilon_0/2$ (for all $g, h \in F_0$) and the second to $A = u(\varphi(g)\oplus r(g))u^* - (\psi(g)\oplus r(g))$ with $\alpha = \eta$ (for all $g \in F_0^2$) introduces $O(|F_0^2|)$ auxiliary matrices $B$ of size at most $(k+m) \times (k+m)$ and $O(|F_0^2|)$ positive real scalars $t > 0$, subject solely to polynomial equations and strict inequalities over $\mathbb{Q}$ (and the algebraic entries of $\varphi, \psi$, which are themselves definable by polynomial equations and strict sign conditions). Taking the finite disjunction over $m = 0, 1, \dots, M$ yields an $\exists\mathbb{R}$-sentence of size polynomial in $|F_0^2| \cdot (k+M)^2$. By Canny's theorem (1988), $\exists\mathbb{R} \subseteq \mathrm{PSPACE}$, proving (1).

Part (2) follows immediately from Cited Theorem A (`arXiv:2612.12327`): any two stably equivalent $k$-dimensional $(F_1, \varepsilon_1)$-quasi-representations admit a witness $r$ of dimension $m \le \lfloor Ck/\eta \rfloor$, so the unbounded existential search is equivalent to the bounded predicate with $M = \lfloor Ck/\eta \rfloor$.

Part (3) follows directly from the optimality assertion of Cited Theorem A (`arXiv:2612.12327`): whenever $F_0 \neq \{e\}$, the required dimension of $r$ has optimal order $\Theta(k/\eta)$, so any procedure capped at $m = o(k/\eta)$ necessarily rejects valid stably equivalent pairs for sufficiently large $k/\eta$. $\blacksquare$

---

### 1.3 Three-Way Matrix-Equation Separation on Finitely Presented Amenable Groups

Let $\Gamma = \langle S \mid R \rangle$ be a finitely presented group with finite generating set $S$ and finite relator set $R \subseteq F(S)$, where $F(S)$ is the free group on $S$. Given $\varepsilon > 0$ and $d \ge 1$, a homomorphism $\tilde{\varphi} : F(S) \to U(d)$ is an **$(R, \varepsilon)$-quasi-representation** of $\Gamma$ if $\|\tilde{\varphi}(r) - I_d\| \le \varepsilon$ for every $r \in R$. For a word $w \in F(S)$, consider two separation predicates:
- **Exact finite-dimensional unitary separation:**
  $$\mathrm{ExactSep}_\Gamma(w) :\iff \exists d \ge 1,\; \exists \text{ exact homomorphism } \rho : \Gamma \to U(d) \text{ with } \rho(w) \neq I_d.$$
- **Asymptotic operator-norm quasi-representation separation:**
  $$\mathrm{ApproxSep}_\Gamma(w) :\iff \forall \varepsilon \in \mathbb{Q}_{>0},\; \exists d \ge 1,\; \exists \text{ an } (R, \varepsilon)\text{-quasi-rep } \tilde{\varphi} : F(S) \to U(d) \text{ with } \|\tilde{\varphi}(w) - I_d\| \ge 1.$$

Recall that $\Gamma = \langle S \mid R \rangle$ is **operator-norm unitary stable** if for every $\delta > 0$ there exists $\varepsilon > 0$ such that every $(R, \varepsilon)$-quasi-representation $\tilde{\varphi} : F(S) \to U(d)$ admits an exact representation $\rho : \Gamma \to U(d)$ with $\|\tilde{\varphi}(s) - \rho(s)\| < \delta$ for all $s \in S$.

**Theorem 1.2 (Amenable Approximate-vs-Exact Separation and Non-Stability).**
*Let $\Gamma = \langle S \mid R \rangle$ be any finitely presented amenable group with unsolvable word problem (for instance, Kharlampovich's finitely presented solvable group of derived length $3$, 1981). Then:*
1. *(Exact-Equivalence Characterization of $\mathrm{ApproxSep}_\Gamma$)* For every word $w \in F(S)$,
   $$w \neq 1 \text{ in } \Gamma \iff \mathrm{ApproxSep}_\Gamma(w) \text{ holds.}$$
   In particular, $\mathrm{ApproxSep}_\Gamma$ is **$\Pi^0_1$-complete** (its complement $w = 1$ in $\Gamma$ is $\Sigma^0_1$-complete).
2. *(Failure of Exact Separation and Operator-Norm Non-Stability)* The residual-finiteness kernel $\ker_{\mathrm{rf}}(\Gamma) := \bigcap_{[\Gamma : H] < \infty} H$ is nontrivial, and $\mathrm{ExactSep}_\Gamma(w)$ fails for every nontrivial $w \in \ker_{\mathrm{rf}}(\Gamma)$ (whereas $\mathrm{ApproxSep}_\Gamma(w)$ holds for all such $w$). Consequently, $\Gamma$ is **not operator-norm unitary stable**.
3. *(Coexistence with Decidable Quantitative Stable Equivalence)* Despite operator-norm non-stability (2) and $\Pi^0_1$-completeness of $\mathrm{ApproxSep}_\Gamma$ (1), Cited Theorem A (`arXiv:2612.12327`) and Theorem 1.1 apply verbatim to $\Gamma$: quantitative stable equivalence of $(F_1, \varepsilon_1)$-quasi-representations of $\Gamma$ collapses to $\exists\mathbb{R} \subseteq \mathrm{PSPACE}$ at rank $m \le Ck/\eta$.

*Proof.*
*(1) Forward direction ($w \neq 1 \implies \mathrm{ApproxSep}_\Gamma(w)$):* Since $\Gamma$ is countable discrete amenable, $C^*_r(\Gamma)$ is quasidiagonal by Tikuisis–White–Winter (2017, Corollary C). Hence there exists a sequence of unital completely positive (u.c.p.) maps $\phi_n : C^*_r(\Gamma) \to M_{d_n}(\mathbb{C})$ that are asymptotically multiplicative ($\|\phi_n(ab) - \phi_n(a)\phi_n(b)\| \to 0$) and asymptotically isometric ($\|\phi_n(a)\| \to \|a\|$) for all $a, b \in C^*_r(\Gamma)$.

For each generator $s \in S$, the canonical unitary $u_s \in C^*_r(\Gamma)$ satisfies
$$\|\phi_n(u_s)^* \phi_n(u_s) - I_{d_n}\| = \|\phi_n(u_s^*)\phi_n(u_s) - \phi_n(u_s^* u_s)\| \longrightarrow 0.$$
Thus for sufficiently large $n$, $P_n(s) := (\phi_n(u_s)^* \phi_n(u_s))^{1/2}$ is invertible with $\|P_n(s)^{-1} - I_{d_n}\| \to 0$ by continuous functional calculus. Setting $\varphi_n(s) := \phi_n(u_s) P_n(s)^{-1} \in U(d_n)$, we have $\|\varphi_n(s) - \phi_n(u_s)\| \to 0$ for all $s \in S$. Let $\tilde{\varphi}_n : F(S) \to U(d_n)$ be the unique group homomorphism extending $\varphi_n$. By finite induction on word length and asymptotic multiplicativity of $\phi_n$, for every word $v \in F(S)$ with image $\bar{v} \in \Gamma$,
$$\|\tilde{\varphi}_n(v) - \phi_n(u_{\bar{v}})\| \longrightarrow 0 \quad \text{as } n \to \infty.$$
In particular, for every relator $r \in R$ (where $\bar{r} = e$), $\|\tilde{\varphi}_n(r) - I_{d_n}\| = \|\tilde{\varphi}_n(r) - \phi_n(1)\| \to 0$. Meanwhile, if $\bar{w} \neq e$ in $\Gamma$, then in $\ell^2(\Gamma)$ we have $\|(u_{\bar{w}} - 1)\delta_e\|_2 = \|\delta_{\bar{w}} - \delta_e\|_2 = \sqrt{2}$, so $\|u_{\bar{w}} - 1\|_{C^*_r(\Gamma)} \ge \sqrt{2}$. Hence
$$\liminf_{n \to \infty} \|\tilde{\varphi}_n(w) - I_{d_n}\| = \lim_{n \to \infty} \|\phi_n(u_{\bar{w}} - 1)\| = \|u_{\bar{w}} - 1\|_{C^*_r(\Gamma)} \ge \sqrt{2} > 1.$$
Therefore, for every $\varepsilon \in \mathbb{Q}_{>0}$, taking $n$ sufficiently large yields an $(R, \varepsilon)$-quasi-representation $\tilde{\varphi}_n : F(S) \to U(d_n)$ with $\|\tilde{\varphi}_n(w) - I_{d_n}\| \ge 1$. Thus $\mathrm{ApproxSep}_\Gamma(w)$ holds.

*(1) Converse direction ($w = 1 \implies \neg\mathrm{ApproxSep}_\Gamma(w)$):* If $w = 1$ in $\Gamma$, then in the free group $F(S)$ we can write
$$w = \prod_{j=1}^L x_j r_j^{\sigma_j} x_j^{-1}$$
for some $L \ge 0$, $x_j \in F(S)$, $r_j \in R$, and $\sigma_j \in \{\pm 1\}$. For any $(R, \varepsilon)$-quasi-representation $\tilde{\varphi} : F(S) \to U(d)$, unitary invariance of the operator norm gives
$$\|\tilde{\varphi}(x_j r_j^{\sigma_j} x_j^{-1}) - I_d\| = \|\tilde{\varphi}(r_j^{\sigma_j}) - I_d\| = \|\tilde{\varphi}(r_j) - I_d\| \le \varepsilon.$$
By telescoping in operator norm (using $\|A B - I_d\| \le \|A - I_d\| + \|B - I_d\|$ for unitaries $A, B \in U(d)$),
$$\|\tilde{\varphi}(w) - I_d\| \le \sum_{j=1}^L \|\tilde{\varphi}(x_j r_j^{\sigma_j} x_j^{-1}) - I_d\| \le L \varepsilon.$$
Choosing $\varepsilon \in \mathbb{Q}_{>0}$ with $\varepsilon < 1/(L+1)$ gives $\|\tilde{\varphi}(w) - I_d\| < 1$ for every $d \ge 1$ and every $(R, \varepsilon)$-quasi-representation $\tilde{\varphi}$, so $\mathrm{ApproxSep}_\Gamma(w)$ fails. Because the word problem $\{w : w = 1 \text{ in } \Gamma\}$ is $\Sigma^0_1$-complete (as in Kharlampovich's group), its complement $\mathrm{ApproxSep}_\Gamma$ is $\Pi^0_1$-complete.

*(2) Residual-finiteness kernel and non-stability:* By Mal'cev's theorem, every finitely generated subgroup of $U(d) \subseteq \mathrm{GL}_d(\mathbb{C})$ is residually finite. Hence every exact unitary representation $\rho : \Gamma \to U(d)$ annihilates $\ker_{\mathrm{rf}}(\Gamma)$, so $\mathrm{ExactSep}_\Gamma(w)$ fails for all $w \in \ker_{\mathrm{rf}}(\Gamma)$. By McKinsey–Dyson's theorem, every finitely presented residually finite group has a decidable word problem; since $\Gamma$ has unsolvable word problem, $\ker_{\mathrm{rf}}(\Gamma) \neq \{1\}$.

Now suppose for contradiction that $\Gamma$ were operator-norm unitary stable. Pick any nontrivial word $w \in F(S)$ representing an element of $\ker_{\mathrm{rf}}(\Gamma) \setminus \{1\}$, of word length $\ell = |w| \ge 1$. Set $\delta := 1/(2\ell)$ and let $\varepsilon > 0$ be the corresponding stability constant. By (1), there exists an $(R, \varepsilon)$-quasi-representation $\tilde{\varphi} : F(S) \to U(d)$ with $\|\tilde{\varphi}(w) - I_d\| \ge 1$. By stability, there exists an exact representation $\rho : \Gamma \to U(d)$ with $\|\tilde{\varphi}(s) - \rho(s)\| < \delta$ for all $s \in S$. By telescoping along the $\ell$ letters of $w$, $\|\tilde{\varphi}(w) - \rho(w)\| < \ell \delta = 1/2$, whence $\|\rho(w) - I_d\| > 1/2 > 0$, contradicting $\rho(w) = I_d$ for $w \in \ker_{\mathrm{rf}}(\Gamma)$. Thus $\Gamma$ is not operator-norm unitary stable.

*(3)* is immediate since $\Gamma$ is countable discrete amenable, so Cited Theorem A (`arXiv:2612.12327`) and Theorem 1.1 hold unconditionally for $\Gamma$. $\blacksquare$

---

## 2. Assembly Map Conjectures and Manifold / Homotopy-Equivalence Cutoffs

### 2.1 Cited Input (`arXiv:2612.09636`)

For a discrete group $\Gamma$, denote by
$$\mu_r^\Gamma : K_n^\Gamma(\underline{E}\Gamma) \longrightarrow K_n(C^*_r(\Gamma)), \qquad \mu_{\max}^\Gamma : K_n^\Gamma(\underline{E}\Gamma) \longrightarrow K_n(C^*_{\max}(\Gamma))$$
the reduced and maximal Baum–Connes assembly maps without coefficients, linked by the canonical quotient $*$-homomorphism $\lambda : C^*_{\max}(\Gamma) \twoheadrightarrow C^*_r(\Gamma)$ via the factorization $\mu_r^\Gamma = \lambda_* \circ \mu_{\max}^\Gamma$.

> **Cited Theorem B (Wolfgang Lück & Thomas Schick, `arXiv:2612.09636`).** *Following the September 2026 announcement by OpenAI of counterexamples to the reduced Baum–Connes Conjecture without coefficients (surjectivity counterexamples by OpenAI and Yu; injectivity counterexamples by OpenAI), Lück and Schick prove new inheritance properties for the injectivity of the maximal Baum–Connes assembly map with coefficients and establish:*
> 1. *The OpenAI–Yu surjectivity counterexamples $\Gamma_{\mathrm{surj}}$ satisfy the Full Farrell–Jones Conjecture, the injectivity of the maximal Baum–Connes assembly map with coefficients, the Novikov Conjecture, and the Stable Gromov–Lawson–Rosenberg (SGLR) Conjecture (with a sketched proof of the Bost Conjecture).*
> 2. *The OpenAI injectivity counterexamples $\Gamma_{\mathrm{inj}}$ satisfy the Full Farrell–Jones Conjecture, the injectivity of the maximal Baum–Connes assembly map with coefficients, the Novikov Conjecture, and the Stable Gromov–Lawson–Rosenberg (SGLR) Conjecture.*

### 2.2 Decoupling of Reduced $C^*$-Assembly from Maximal Assembly and Rigidity

**Theorem 2.1 (Maximal-vs-Reduced $C^*$-Assembly Decoupling on $\Gamma_{\mathrm{inj}}$).**
*Let $\Gamma_{\mathrm{inj}}$ be any OpenAI injectivity counterexample to the reduced Baum–Connes Conjecture without coefficients as in Cited Theorem B (`arXiv:2612.09636`). Then:*
1. $\ker\!\bigl(\lambda_* : K_*(C^*_{\max}(\Gamma_{\mathrm{inj}})) \to K_*(C^*_r(\Gamma_{\mathrm{inj}}))\bigr) \cap \operatorname{im}(\mu_{\max}^{\Gamma_{\mathrm{inj}}}) \neq 0$.
2. $\Gamma_{\mathrm{inj}}$ is neither amenable nor $K$-amenable (in the sense of Cuntz).
3. *Nevertheless, $\Gamma_{\mathrm{inj}}$ satisfies the Full Farrell–Jones Conjecture, the Novikov Conjecture, and the Stable Gromov–Lawson–Rosenberg Conjecture. In particular, if $\Gamma_{\mathrm{inj}}$ is torsion-free, then $\mathrm{Wh}(\Gamma_{\mathrm{inj}}) = 0$, $\widetilde{K}_0(\mathbb{Z}\Gamma_{\mathrm{inj}}) = 0$, $K_{-i}(\mathbb{Z}\Gamma_{\mathrm{inj}}) = 0$ ($i \ge 1$), and the Borel Conjecture holds in dimension $\ge 5$ for $\Gamma_{\mathrm{inj}}$.*

*Proof.*
By Cited Theorem B (`arXiv:2612.09636`), $\mu_{\max}^{\Gamma_{\mathrm{inj}}} : K_*^{\Gamma_{\mathrm{inj}}}(\underline{E}\Gamma_{\mathrm{inj}}) \to K_*(C^*_{\max}(\Gamma_{\mathrm{inj}}))$ is injective (taking coefficients $A = \mathbb{C}$), whereas $\mu_r^{\Gamma_{\mathrm{inj}}} = \lambda_* \circ \mu_{\max}^{\Gamma_{\mathrm{inj}}}$ is not injective. Pick a nonzero class $x \in \ker(\mu_r^{\Gamma_{\mathrm{inj}}})$. Then $y := \mu_{\max}^{\Gamma_{\mathrm{inj}}}(x) \in \operatorname{im}(\mu_{\max}^{\Gamma_{\mathrm{inj}}})$ is nonzero (by injectivity of $\mu_{\max}^{\Gamma_{\mathrm{inj}}}$), while $\lambda_*(y) = \mu_r^{\Gamma_{\mathrm{inj}}}(x) = 0$. This proves (1).

For (2), $K$-amenability of a discrete group $\Gamma$ implies that $\lambda_* : K_*(C^*_{\max}(\Gamma)) \to K_*(C^*_r(\Gamma))$ is an isomorphism (Cuntz 1983), and amenability implies $\lambda$ itself is an isomorphism, hence $K$-amenability; both are ruled out by (1).

Part (3) follows directly from Cited Theorem B (`arXiv:2612.09636`) together with the standard consequences of the Full Farrell–Jones Conjecture for torsion-free groups (vanishing of $\mathrm{Wh}$, $\widetilde{K}_0$, and negative $K$-groups, and topological rigidity in dimension $\ge 5$). $\blacksquare$

---

### 2.3 Simultaneous Full Farrell–Jones, Reduced-BC Failure, and $\Sigma^0_1$-Complete Loop Contractibility

We now prove that Full Farrell–Jones (and Novikov) validity, failure of the reduced Baum–Connes Conjecture, and $\Sigma^0_1$-complete group/manifold undecidability can coexist in a single group via an amenable-retraction mechanism.

**Theorem 2.2 (Amenable-Retraction Synthesis of Full Farrell–Jones, Reduced-BC Failure, and $\Sigma^0_1$-Complete Word / Loop-Contractibility Problems).**
*Let $H$ be a finitely presented amenable group with $\Sigma^0_1$-complete word problem (e.g., Kharlampovich's finitely presented solvable group $\Gamma_{\mathrm{Kh}}$ of derived length $3$), and let $Q$ be any discrete group satisfying the Full Farrell–Jones Conjecture for which the reduced Baum–Connes assembly map $\mu_r^Q$ fails to be injective (e.g., $Q = \Gamma_{\mathrm{inj}}$) or fails to be surjective (e.g., $Q = \Gamma_{\mathrm{surj}}$) as in Cited Theorem B (`arXiv:2612.09636`). Set $G := H \times Q$. Then:*
1. *(Permanence of Full Farrell–Jones and Novikov)* $G$ satisfies the Full Farrell–Jones Conjecture and the Novikov Conjecture.
2. *(Permanence of Reduced Baum–Connes Failure)* The reduced Baum–Connes assembly map $\mu_r^G$ fails to be injective (whenever $\mu_r^Q$ fails to be injective) and fails to be surjective (whenever $\mu_r^Q$ fails to be surjective).
3. *(Persistence of $\Sigma^0_1$-Complete Undecidability)* The word problem of $G$ is $\Sigma^0_1$-hard (and $\Sigma^0_1$-complete whenever $Q$ is recursively presented).
4. *(Manifold Realization Cutoff)* For every $n \ge 4$, there exists a closed smooth orientable $n$-manifold $M^n$ with $\pi_1(M^n) \cong H$ (and likewise with $\pi_1(M^n) \cong H \times Q$ whenever $Q$ is finitely presented) on which the loop-contractibility problem ("is a given simplicial loop $\gamma : S^1 \to M^n$ null-homotopic?") is $\Sigma^0_1$-complete, even though $\pi_1(M^n)$ satisfies the Full Farrell–Jones Conjecture (and for any torsion-free group satisfying Full Farrell–Jones, the Whitehead-torsion / $h$-cobordism triviality problem on closed $n$-manifolds, $n \ge 5$, is trivially decidable with $\mathrm{Wh} = 0$).

*Proof.*
*(1)* By Wegner (2015), every virtually solvable group (in particular $H = \Gamma_{\mathrm{Kh}}$) satisfies the Full Farrell–Jones Conjecture. By Cited Theorem B (`arXiv:2612.09636`), $Q$ satisfies the Full Farrell–Jones Conjecture. Since the Full Farrell–Jones Conjecture with coefficients in additive categories is closed under finite direct products (Bartels–Lück 2012), $G = H \times Q$ satisfies the Full Farrell–Jones Conjecture, and hence also the Novikov Conjecture.

*(2)* Let $\iota : Q \hookrightarrow H \times Q$, $q \mapsto (e_H, q)$, and $\pi : H \times Q \to Q$, $(h, q) \mapsto q$, so that $\pi \circ \iota = \mathrm{id}_Q$.
- On the topological side, $\underline{E}(H \times Q) \simeq \underline{E}H \times \underline{E}Q$, and functoriality of equivariant $K$-homology gives homomorphisms
  $$K_n^Q(\underline{E}Q) \xrightarrow{\;\iota_*\;} K_n^{H \times Q}(\underline{E}(H \times Q)) \xrightarrow{\;\pi_*\;} K_n^Q(\underline{E}Q)$$
  with $\pi_* \circ \iota_* = \mathrm{id}$.
- On the $C^*$-algebraic side, we have the canonical isomorphism $C^*_r(H \times Q) \cong C^*_r(H) \otimes_{\min} C^*_r(Q)$. The inclusion $\iota$ induces the injective $*$-homomorphism $\iota_{\mathrm{alg}} : C^*_r(Q) \hookrightarrow C^*_r(H) \otimes_{\min} C^*_r(Q)$, $x \mapsto 1 \otimes x$. Because $H$ is **amenable**, the trivial representation $1_H : H \to \mathbb{C}$ is weakly contained in the left regular representation $\lambda_H$, so the augmentation $\varepsilon_H : C^*_r(H) \to \mathbb{C}$ ($\varepsilon_H(u_h) = 1$) is a well-defined unital $*$-homomorphism. Tensoring with $\mathrm{id}_{C^*_r(Q)}$ yields a unital $*$-homomorphism
  $$\pi_{\mathrm{alg}} := \varepsilon_H \otimes \mathrm{id}_{C^*_r(Q)} : C^*_r(H) \otimes_{\min} C^*_r(Q) \longrightarrow \mathbb{C} \otimes_{\min} C^*_r(Q) \cong C^*_r(Q)$$
  satisfying $\pi_{\mathrm{alg}} \circ \iota_{\mathrm{alg}} = \mathrm{id}_{C^*_r(Q)}$.

By naturality of the Baum–Connes assembly map with respect to the group homomorphisms $\iota$ and $\pi$ (noting that $\pi_{\mathrm{alg}}$ is the reduced $C^*$-homomorphism induced by $\pi$ precisely because $\ker(\pi) = H$ is amenable), the diagram
$$\begin{array}{ccc}
K_n^Q(\underline{E}Q) & \xrightarrow{\;\mu_r^Q\;} & K_n(C^*_r(Q)) \\
\downarrow{\iota_*} & & \downarrow{(\iota_{\mathrm{alg}})_*} \\
K_n^{H \times Q}(\underline{E}(H \times Q)) & \xrightarrow{\;\mu_r^{H \times Q}\;} & K_n(C^*_r(H \times Q)) \\
\downarrow{\pi_*} & & \downarrow{(\pi_{\mathrm{alg}})_*} \\
K_n^Q(\underline{E}Q) & \xrightarrow{\;\mu_r^Q\;} & K_n(C^*_r(Q))
\end{array}$$
commutes, and both vertical composites are the identity. Consequently, $\mu_r^Q$ is a retract of $\mu_r^G$: if $\mu_r^G$ were injective and $\mu_r^Q(x) = 0$, then $\mu_r^G(\iota_*(x)) = (\iota_{\mathrm{alg}})_*(\mu_r^Q(x)) = 0$, so injectivity of $\mu_r^G$ would force $\iota_*(x) = 0$ and hence $x = \pi_*(\iota_*(x)) = 0$, contradicting non-injectivity of $\mu_r^Q$. Likewise, if $\mu_r^G$ were surjective, then for any $y \in K_n(C^*_r(Q))$ there would exist $z \in K_n^G(\underline{E}G)$ with $\mu_r^G(z) = (\iota_{\mathrm{alg}})_*(y)$, whence $\mu_r^Q(\pi_*(z)) = (\pi_{\mathrm{alg}})_*(\mu_r^G(z)) = (\pi_{\mathrm{alg}})_*((\iota_{\mathrm{alg}})_*(y)) = y$, forcing $\mu_r^Q$ to be surjective. This proves (2).

*(3)* The injection $H \hookrightarrow H \times Q$, $h \mapsto (h, e_Q)$, provides a computable many-one reduction from the $\Sigma^0_1$-complete word problem of $H$ to the word problem of $G = H \times Q$ (and if $Q$ is recursively presented, so is $G$, placing its word problem in $\Sigma^0_1$).

*(4)* For any finitely presented group $\Gamma = \langle s_1, \dots, s_g \mid r_1, \dots, r_m \rangle$ and any $n \ge 4$, performing surgery on $\#_{i=1}^g (S^1 \times S^{n-1})$ along disjoint embedded circles representing $r_1, \dots, r_m$ produces a closed smooth orientable $n$-manifold $M^n$ with $\pi_1(M^n) \cong \Gamma$. A simplicial loop $\gamma : S^1 \to M^n$ is null-homotopic iff its word in $\pi_1(M^n) \cong \Gamma$ equals $1$, so loop contractibility on $M^n$ is $\Sigma^0_1$-complete for $\Gamma = H$ (and for $\Gamma = H \times Q$ when $Q$ is finitely presented). Meanwhile, for any torsion-free group $\Gamma$ satisfying Full Farrell–Jones, $\mathrm{Wh}(\Gamma) = 0$, so by the $s$-cobordism theorem every $h$-cobordism over a closed $n$-manifold ($n \ge 5$) with $\pi_1 \cong \Gamma$ is a product and every homotopy equivalence is simple. $\blacksquare$

---

## 3. Proper Infiniteness, $K_1$-Injectivity Failure, and Exact Rank-$2$ Stabilization Collapse

### 3.1 Cited Input (`arXiv:2612.11305`)

A unital $C^*$-algebra $A$ is **properly infinite** if it contains two isometries $s_1, s_2 \in A$ with orthogonal range projections ($s_1^* s_1 = s_2^* s_2 = 1_A$ and $s_1^* s_2 = 0$, equivalently $s_1 s_1^* + s_2 s_2^* \le 1_A$). It is **$K_1$-injective** if the canonical group homomorphism
$$\iota_1 : U(A)/U_0(A) \longrightarrow K_1(A) = \varinjlim_{n \ge 1} U(M_n(A))/U_0(M_n(A))$$
is injective, where $U_0(M_n(A))$ denotes the connected component of $I_n$ in the unitary group $U(M_n(A))$.

> **Cited Theorem C (Alexander G. Ravnanger, Mikael Rørdam & Ryo Toyota, `arXiv:2612.11305`).** *There exists a properly infinite unital $C^*$-algebra $A$ that is not $K_1$-injective.*

### 3.2 Exact Rank-$2$ Unitary Stabilization Collapse

For any unital $C^*$-algebra $A$ and any unitary $u \in \ker(U(A)/U_0(A) \to K_1(A))$, define its **unitary stabilization index** by
$$\mathrm{stab}_1(u) := \min \{ n \ge 1 : u \oplus I_{n-1} \in U_0(M_n(A)) \}.$$
By definition of $K_1(A)$ as the direct limit over $n$, $\mathrm{stab}_1(u) < \infty$, and $u \notin U_0(A)$ iff $\mathrm{stab}_1(u) \ge 2$.

**Theorem 3.1 (Exact Rank-$2$ Unitary Stabilization Collapse for Properly Infinite $C^*$-Algebras).**
*Let $A$ be any properly infinite unital $C^*$-algebra, with isometries $s_1, s_2 \in A$ satisfying $s_1^* s_1 = s_2^* s_2 = 1_A$ and $s_1^* s_2 = 0$.*
1. *(Corner-Compression and Rank-$2$ Collapse)* For every $u \in \ker(U(A)/U_0(A) \to K_1(A))$,
   $$w := s_1 u s_1^* + (1_A - s_1 s_1^*) \in U_0(A) \qquad \text{and} \qquad u \oplus 1_A \in U_0(M_2(A)).$$
   In particular, $\mathrm{stab}_1(u) \le 2$ for every $u \in \ker(\iota_1)$.
2. *(Sharp Realization of $\mathrm{stab}_1(u) = 2$)* Combining (1) with Cited Theorem C (`arXiv:2612.11305`), there exists a properly infinite unital $C^*$-algebra $A$ and a unitary $u \in U(A)$ with **exact unitary stabilization index $\mathrm{stab}_1(u) = 2$**: $u$ cannot be written as a finite product of exponentials $\prod_{j=1}^m e^{i h_j}$ ($h_j = h_j^* \in A$), yet $u \oplus 1_A$ is a finite product of exponentials in $U(M_2(A))$ and $s_1 u s_1^* + (1_A - s_1 s_1^*)$ is a finite product of exponentials in $U(A)$.

*Proof.*
Let $u \in U(A)$ satisfy $[u]_{K_1(A)} = 0$. Then there exists an integer $n \ge 1$ such that $u \oplus I_{n-1} \in U_0(M_n(A))$. (If $n = 1$, then $u \in U_0(A)$ and the claim is trivial; assume $n \ge 2$.)

Define $n$ elements $t_1, t_2, \dots, t_n \in A$ by
$$t_1 := s_1, \qquad t_j := s_2^{j-1} s_1 \quad (2 \le j \le n).$$
Each $t_j$ is an isometry: $t_j^* t_j = s_1^* (s_2^*)^{j-1} s_2^{j-1} s_1 = s_1^* 1_A s_1 = 1_A$. Moreover, their range projections are pairwise orthogonal: for $1 \le i < j \le n$,
$$t_i^* t_j = s_1^* (s_2^*)^{i-1} s_2^{j-1} s_1 = s_1^* s_2^{j-i} s_1 = (s_1^* s_2) s_2^{j-i-1} s_1 = 0.$$
Hence $p := \sum_{j=1}^n t_j t_j^*$ is a projection in $A$ with $p \le 1_A$, and the map
$$\Phi : M_n(A) \longrightarrow pAp \subseteq A, \qquad \Phi\bigl((a_{ij})_{i,j=1}^n\bigr) := \sum_{i,j=1}^n t_i a_{ij} t_j^*$$
is a $*$-isomorphism onto the corner $pAp$, sending $I_n$ to $p$. Therefore, the map $\widetilde{\Phi} : U(M_n(A)) \to U(A)$ defined by
$$\widetilde{\Phi}(X) := \Phi(X) + (1_A - p)$$
is a continuous group homomorphism sending $I_n$ to $1_A$. Evaluating $\widetilde{\Phi}$ at $u \oplus I_{n-1}$ gives
$$\widetilde{\Phi}(u \oplus I_{n-1}) = t_1 u t_1^* + \sum_{j=2}^n t_j t_j^* + (1_A - p) = s_1 u s_1^* + (1_A - s_1 s_1^*) = w.$$
Since $u \oplus I_{n-1} \in U_0(M_n(A))$ and $\widetilde{\Phi}$ is continuous with $\widetilde{\Phi}(I_n) = 1_A$, it follows that $w \in U_0(A)$.

Next, consider the matrix
$$V := \begin{pmatrix} s_1 & 1_A - s_1 s_1^* \\ 0 & s_1^* \end{pmatrix} \in M_2(A).$$
A direct calculation using $s_1^* s_1 = 1_A$, $s_1^*(1_A - s_1 s_1^*) = 0$, $(1_A - s_1 s_1^*) s_1 = 0$, and $(1_A - s_1 s_1^*)^2 = 1_A - s_1 s_1^*$ shows
$$V^* V = \begin{pmatrix} s_1^* & 0 \\ 1_A - s_1 s_1^* & s_1 \end{pmatrix} \begin{pmatrix} s_1 & 1_A - s_1 s_1^* \\ 0 & s_1^* \end{pmatrix} = \begin{pmatrix} 1_A & 0 \\ 0 & 1_A \end{pmatrix},$$
$$V V^* = \begin{pmatrix} s_1 & 1_A - s_1 s_1^* \\ 0 & s_1^* \end{pmatrix} \begin{pmatrix} s_1^* & 0 \\ 1_A - s_1 s_1^* & s_1 \end{pmatrix} = \begin{pmatrix} 1_A & 0 \\ 0 & 1_A \end{pmatrix},$$
so $V \in U(M_2(A))$. Conjugating $u \oplus 1_A$ by $V$ yields
$$V \begin{pmatrix} u & 0 \\ 0 & 1_A \end{pmatrix} V^* = \begin{pmatrix} s_1 u & 1_A - s_1 s_1^* \\ 0 & s_1^* \end{pmatrix} \begin{pmatrix} s_1^* & 0 \\ 1_A - s_1 s_1^* & s_1 \end{pmatrix} = \begin{pmatrix} s_1 u s_1^* + (1_A - s_1 s_1^*) & 0 \\ 0 & 1_A \end{pmatrix} = w \oplus 1_A.$$
Since $w \in U_0(A)$, we have $w \oplus 1_A \in U_0(M_2(A))$. Because $U_0(M_2(A))$ is a normal subgroup of $U(M_2(A))$,
$$u \oplus 1_A = V^*(w \oplus 1_A) V \in U_0(M_2(A)).$$
This proves (1).

For (2), take $A$ to be a properly infinite unital $C^*$-algebra that is not $K_1$-injective (Cited Theorem C, `arXiv:2612.11305`), and pick $u \in U(A) \setminus U_0(A)$ with $[u]_{K_1(A)} = 0$. By (1), $\mathrm{stab}_1(u) = 2$. Finally, in any unital $C^*$-algebra $D$, the connected component $U_0(D)$ coincides with the subgroup generated by $\{e^{ih} : h = h^* \in D\}$ (since the open ball $\{v \in U(D) : \|v - 1_D\| < 2\}$ consists of exponentials $e^{ih}$ via functional calculus and generates $U_0(D)$), yielding the exponential-factorization statement. $\blacksquare$

---

### 3.3 Character-Retraction Permanence under Minimal Tensor Products

**Theorem 3.2 (Universal Character-Retraction Permanence of Rank-$2$ $K_1$-Non-Injectivity).**
*Let $A$ be a properly infinite, non-$K_1$-injective unital $C^*$-algebra with $u \in \ker(\iota_1) \setminus U_0(A)$ (Cited Theorem C, `arXiv:2612.11305`). Let $B$ be any unital $C^*$-algebra admitting a character (a unital $*$-homomorphism $\chi : B \to \mathbb{C}$)—in particular:*
- *$B = C^*_{\max}(\Gamma)$ for **every** discrete group $\Gamma$ (including Kharlampovich's group $\Gamma_{\mathrm{Kh}}$ and the OpenAI counterexamples $\Gamma_{\mathrm{inj}}, \Gamma_{\mathrm{surj}}$ of `arXiv:2612.09636`),*
- *$B = C^*_r(\Gamma)$ for **every** amenable discrete group $\Gamma$, or*
- *$B = C(X)$ for **every** nonempty compact Hausdorff space $X$.*

*Then $A \otimes_{\min} B$ is a properly infinite unital $C^*$-algebra that is **not $K_1$-injective**, and the unitary $u \otimes 1_B \in U(A \otimes_{\min} B)$ has exact stabilization index $\mathrm{stab}_1(u \otimes 1_B) = 2$.*

*Proof.*
Let $s_1, s_2 \in A$ be Cuntz isometries ($s_1^* s_1 = s_2^* s_2 = 1_A$, $s_1^* s_2 = 0$). Then $s_1 \otimes 1_B$ and $s_2 \otimes 1_B$ are isometries in $A \otimes_{\min} B$ with orthogonal range projections, so $A \otimes_{\min} B$ is properly infinite.

Consider the unital $*$-homomorphisms
$$\iota : A \longrightarrow A \otimes_{\min} B, \quad a \longmapsto a \otimes 1_B, \qquad \rho := \mathrm{id}_A \otimes \chi : A \otimes_{\min} B \longrightarrow A \otimes_{\min} \mathbb{C} \cong A.$$
Since $\rho \circ \iota = \mathrm{id}_A$, if $u \otimes 1_B = \iota(u)$ belonged to $U_0(A \otimes_{\min} B)$, then applying the continuous homomorphism $\rho$ would give $u = \rho(\iota(u)) \in U_0(A)$, a contradiction. Hence $u \otimes 1_B \notin U_0(A \otimes_{\min} B)$.

On the other hand, by Theorem 3.1(1), $u \oplus 1_A \in U_0(M_2(A))$, so applying $M_2(\iota) : M_2(A) \to M_2(A \otimes_{\min} B)$ immediately gives $(u \otimes 1_B) \oplus 1_{A \otimes_{\min} B} \in U_0(M_2(A \otimes_{\min} B))$. Thus $[u \otimes 1_B]_{K_1(A \otimes_{\min} B)} = 0$ and $\mathrm{stab}_1(u \otimes 1_B) = 2$.

Finally, $C^*_{\max}(\Gamma)$ admits the trivial representation character for every discrete group $\Gamma$; $C^*_r(\Gamma)$ admits the trivial representation character iff $\Gamma$ is amenable; and $C(X)$ admits point-evaluation characters for every nonempty $X$. $\blacksquare$

---

## 4. Unified Three-Wall Synthesis

We summarize the three independent stabilization and assembly walls established across Sections 1–3.

**Theorem 4.1 (Three-Wall Obstruction Synthesis).**
*The three recent $K$-theoretic breakthroughs `arXiv:2612.12327`, `arXiv:2612.09636`, and `arXiv:2612.11305` carve out three orthogonal stabilization/decidability walls in the Manin programme:*

| Wall | Algebraic / Topological Phenomenon | Decidable / Stable Side | Undecidable / Unstable Obstruction | Reference |
| :--- | :--- | :--- | :--- | :--- |
| **Wall 1 (Approximate-vs-Exact Stability)** | Finite-dimensional unitary (quasi-)representations of finitely presented amenable $\Gamma_{\mathrm{Kh}}$ | Quantitative $(F_0, \varepsilon_0/2, \eta)$-stable equivalence collapses to $\exists\mathbb{R} \subseteq \mathrm{PSPACE}$ at rank $m \le Ck/\eta$ (optimal $\Omega(k/\eta)$) | Exact finite-dimensional separation misses $\ker_{\mathrm{rf}}(\Gamma_{\mathrm{Kh}}) \neq \{1\}$; $\mathrm{ApproxSep}_{\Gamma_{\mathrm{Kh}}}$ is $\Pi^0_1$-complete; operator-norm stability fails | `arXiv:2612.12327`, Theorems 1.1–1.2 |
| **Wall 2 (Reduced-vs-Maximal Assembly)** | Assembly maps and manifold loop/torsion problems on $\Gamma_{\mathrm{Kh}} \times \Gamma_{\mathrm{OAI}}$ | Full Farrell–Jones, Novikov, maximal BC injectivity (on $\Gamma_{\mathrm{OAI}}$), SGLR, and $\mathrm{Wh}=0$ (torsion-free case) | Reduced Baum–Connes fails (injectivity or surjectivity; $\ker(\lambda_*)\cap\operatorname{im}(\mu_{\max})\neq 0$ on $\Gamma_{\mathrm{inj}}$); word problem and loop contractibility are $\Sigma^0_1$-complete | `arXiv:2612.09636`, Theorems 2.1–2.2 |
| **Wall 3 (Rank-$1$ vs. Rank-$2$ Unitary Homotopy)** | Unitary-component detection in properly infinite $A \otimes_{\min} B$ ($B$ with character) | Single stabilization $u \oplus 1 \in U_0(M_2)$ and corner compression $s_1 u s_1^* + (1-s_1 s_1^*) \in U_0$ kill $\ker(\iota_1)$ identically | $u \otimes 1_B \notin U_0(A \otimes_{\min} B)$ despite $[u \otimes 1_B]_{K_1} = 0$: exact stabilization index $\mathrm{stab}_1 = 2$ | `arXiv:2612.11305`, Theorems 3.1–3.2 |

*Proof.* Immediate combination of Theorems 1.1, 1.2, 2.1, 2.2, 3.1, and 3.2. $\blacksquare$

---

## Open Questions

1. **Effective Computability of Zhang's Constant $C$:** In Theorem 1.1, fixing $C$ collapses quantitative stable equivalence to $\exists\mathbb{R} \subseteq \mathrm{PSPACE}$. For finitely presented amenable groups with unsolvable word problem (such as Kharlampovich's group $\Gamma_{\mathrm{Kh}}$), is the function $(F_0, \varepsilon_0) \mapsto (F_1, \varepsilon_1, C)$ of `arXiv:2612.12327` computable, or does unsolvability of the word problem force non-computable growth in $F_1$ or $C$?
2. **Bost Conjecture vs. $K$-Amenability Obstruction:** In Theorem 2.1, $\ker(\lambda_*) \cap \operatorname{im}(\mu_{\max}) \neq 0$ separates maximal from reduced $C^*$-assembly on $\Gamma_{\mathrm{inj}}$, while `arXiv:2612.09636` leaves open whether $\Gamma_{\mathrm{inj}}$ satisfies the Bost Conjecture ($\ell^1(\Gamma_{\mathrm{inj}})$-assembly). Does the $\ell^1$-assembly map factor injectively through $\mu_{\max}$ on $\Gamma_{\mathrm{inj}}$?
3. **Computability of Unitary-Path Connectedness at Rank $1$ vs. Rank $2$:** For finitely generated (or recursively presented) properly infinite non-$K_1$-injective $C^*$-algebras $A$ (`arXiv:2612.11305`), can the membership problem $u \in U_0(A)$ be strictly harder in the arithmetical hierarchy than $u \oplus 1_A \in U_0(M_2(A))$?

---

## References and Credits

- **L. Zhang**, *Group quasi-representations and stability*, `arXiv:2612.12327` (2026).
- **W. Lück and T. Schick**, *Perspectives concerning the conjectures of Bost, Baum–Connes, Farrell–Jones, and Novikov, and the Stable Gromov–Lawson–Rosenberg Conjecture*, `arXiv:2612.09636` (2026).
- **A. G. Ravnanger, M. Rørdam, and R. Toyota**, *Proper infiniteness does not imply $K_1$-injectivity*, `arXiv:2612.11305` (2026).
- **A. Bartels and W. Lück**, *The Borel Conjecture for hyperbolic and $\mathrm{CAT}(0)$-groups*, Ann. of Math. (2) **175** (2012), 631–689.
- **J. Canny**, *Some algebraic and geometric computations in PSPACE*, Proc. 20th ACM STOC (1988), 460–467.
- **J. Cuntz**, *$K$-theoretic amenability for discrete groups*, J. Reine Angew. Math. **344** (1983), 180–195.
- **O. G. Kharlampovich**, *A finitely presented solvable group with unsolvable word problem*, Izv. Akad. Nauk SSSR Ser. Mat. **45** (1981), 852–873.
- **A. Tikuisis, S. White, and W. Winter**, *Quasidiagonality of nuclear $C^*$-algebras*, Ann. of Math. (2) **185** (2017), 229–284.
- **C. Wegner**, *The Farrell–Jones Conjecture for virtually solvable groups*, J. Topol. **8** (2015), 975–1016.
