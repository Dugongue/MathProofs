# Bounded Robba Rings, Formal Cyclotomic $(\varphi, \Gamma)$-Rings, and $\mathbb{Z}$-Witnessed Diophantine Definitions in Totally Real Orders

This document establishes three suites of decidability, structural obstruction, and parameter-free Diophantine completeness theorems across $p$-adic Hodge theory, differential power series rings, and arithmetic geometry:

1. **The Bounded Robba Ring $\mathcal{E}^\dagger_L$ — Decidability Without $T$, Differential Undecidability, and Boundary-Zero-Free Rigidity (Section 1):**
   - **Parameter-Free Existential Valuation Ring (Proposition 1.1):** For every prime $p$ (including $p = 2$) and every finite extension $L/\mathbb{Q}_p$, both the valuation ring $\mathcal{O}_{\mathcal{E}^\dagger_L}$ and its maximal ideal $\pi_L \mathcal{O}_{\mathcal{E}^\dagger_L}$ are **parameter-free existentially definable** in $\mathcal{E}^\dagger_L$ (via $y^\ell = 1 + p x^\ell$ for any prime $\ell > e(L/\mathbb{Q}_p)$, $\ell \neq p$, and $x^e = p w$).
   - **Decidability of Plain $\mathrm{H10}(\mathcal{E}^\dagger_L)$ and $\mathrm{H10}(\mathcal{E}^\dagger_L; \pi_L)$ (Theorem 1.2):** For every prime $p$ and every finite extension $L/\mathbb{Q}_p$, writing $\mathcal{E}^\dagger_L \cong \mathcal{E}^\dagger_{\mathbb{Q}_p}[X]/(P_L(X))$ reduces existential solvability over $\mathcal{E}^\dagger_L$ (with or without $\pi_L$) to the unramified Henselian discrete valuation field $\mathcal{E}^\dagger_{\mathbb{Q}_p}$ of residue field $\mathbb{F}_p((T))$, yielding **decidability** via Anscombe–Dittmann–Jahnke (2024) and Anscombe–Fehm (2016). By contrast, adjoining the single parameter $T$ embeds $\mathrm{H10}(k_L((T)); T) \le_m \mathrm{H10}(\mathcal{E}^\dagger_L; T)$.
   - **Differential Undecidability and Sharp Contrast with the Full Robba Ring $\mathcal{R}_L$ (Theorem 1.3 & Proposition 1.4):** Adding $\frac{d}{dT}$ and $T$ yields a 3-equation existential definition of $\mathbb{Z}$ in $\mathcal{E}^\dagger_L$ (and in $K((T))$ for **any** characteristic-$0$ field $K$), making $\mathrm{H10}^{\mathrm{diff}}(\mathcal{E}^\dagger_L; T)$ and $\mathrm{H10}^{\mathrm{diff}, \varphi, \{\gamma_u : u \in U\}}(\mathcal{E}^\dagger_L; \pi_L, T)$ **$\Sigma^0_1$-hard** and in **$\Sigma^1_1$**. Conversely, whereas the full Robba ring $\mathcal{R}_L$ is exact $\Sigma^1_1$-complete via $\log(1 + T)$ and the infinite boundary-approaching zero set of $E_p(\log(1 + T))$, we prove that $\mathcal{E}^\dagger_L$ is **$\varphi$-eigenspace rigid** ($(\mathcal{E}^\dagger_L)^{\varphi = c} = \{0\}$ for all $c \in L \setminus \{1\}$) and **boundary-zero-free** (every nonzero $f \in \mathcal{E}^\dagger_L$ has **no** zeros in $A_{[r_0, 1)}(\mathbb{C}_p)$ for $r_0$ sufficiently close to $1^-$).

2. **Formal Cyclotomic $(\varphi, \Gamma)$-Rings $(\mathbb{Z}_p[[T]], \varphi, \gamma_u; T)$, $(L[[T]], \varphi, \gamma_u; T)$, and Formal Laurent Fields $L((T))$ (Section 2):**
   - **Eigenspace Dichotomy, Exponential Graph, and Formal Differential Jump (Theorem 2.1):** Under the coordinate isomorphism $\Phi \colon L[[z]] \xrightarrow{\sim} L[[T]]$, $g(z) \mapsto g(\log(1 + T))$, $(L[[T]], \varphi, \gamma_u; T) \cong (L[[z]], \tau_p, \tau_u; e^z - 1)$. We prove:
     - $(\mathbb{Z}_p[[T]])^{\varphi = c} = \{0\}$ for all $c \in \mathbb{Z}_p \setminus \{1\}$, whereas $(L[[T]])^{\varphi = c} \neq \{0\} \iff c = p^n$ ($n \in \mathbb{Z}_{\ge 0}$);
     - the complement of $\{p^n : n \in \mathbb{Z}_{\ge 0}\}$ in $L$ is existentially definable in $(L[[T]], \varphi; T)$ via $\varphi(f) - c f = 1 + T$;
     - in the formal Laurent field $(L((T)), \varphi, \gamma_u)$, the exponential graph $\{(p^n, u^n) : n \in \mathbb{Z}\}$ is **parameter-free** existentially definable;
     - a sharp **Formal Differential Jump**: $\mathrm{H10}^{\mathrm{diff}}(L[[T]]; T)$ is **decidable** (Denef–Lipshitz 1984 + AKE), whereas $\mathrm{H10}^{\mathrm{diff}}(L((T)); T)$ is **undecidable ($\Sigma^0_1$-hard)** via the 3-equation logarithmic-derivative definition of $\mathbb{Z}$.

3. **$\mathbb{Z}$-Witnessed Definitions of $\mathbb{Z}$ in Totally Real Orders and Parameter-Free Completeness of Order Products & Cuspidal Hecke Algebras (Section 3):**
   - **Rank-Stability $\mathbb{Z}$-Witnessed Definition Theorem (Theorem 3.1):** For **every** totally real number field $K$ admitting an elliptic curve $E/\mathbb{Q}$ with $\operatorname{rank} E(K) = \operatorname{rank} E(\mathbb{Q}) \ge 1$, we construct an explicit **parameter-free** existential formula $\Phi_{E, M}(z)$ over $\mathbb{Z}$ (combining projective multiplication-by-$M$, Bézout coprimality over $\mathbb{Z}$, formal group congruences, Siegel's theorem on integral points, and Lagrange's four-square theorem) such that
     $$\mathbb{Z} \subseteq \Phi_{E, M}(\mathbb{Z}) \qquad \text{and} \qquad \Phi_{E, M}(\mathcal{O}_K) = \mathbb{Z}.$$
   - **Unconditional Resolution for Real Quadratic Factors, Incomparable Order Products, and Multi-Orbit Integral Hecke Algebras (Corollary 3.2):** Combining Theorem 3.1 with Koymans–Pagano (2024) (giving rank-stable $E/\mathbb{Q}$ for **every** real quadratic field $K = \mathbb{Q}(\sqrt{D})$) and the Single-Factor $\mathbb{Z}$-Witnessed Completeness Criterion yields **parameter-free exact $\Sigma^0_1$-completeness** for:
     - $\mathrm{H10}_{\mathbb{Z}}\bigl(\mathcal{O}_{K_1} \times \prod_{i=2}^r R_i\bigr)$ and $\mathrm{H10}_{\mathbb{Z}}(A)$ for **every** unital subring $A \subseteq \mathcal{O}_{K_1} \times \prod_{i=2}^r R_i$, whenever $K_1$ is any real quadratic field (or any totally real number field admitting a rank-stable $E/\mathbb{Q}$) and $R_2, \dots, R_r$ are **arbitrary** characteristic-$0$ rings — resolving $\mathrm{H10}_{\mathbb{Z}}(\mathbb{Z}[\sqrt{2}] \times \mathbb{Z}[\sqrt{3}])$ and all incomparable real quadratic order products;
     - $\mathrm{H10}_{\mathbb{Z}}(\mathbb{T}_k^{\mathrm{new}}(\Gamma_0(N)))$ for every cuspidal newform space containing at least one Galois orbit with a real quadratic (or rank-stable totally real) coefficient field, with **no** $\mathbb{Q}$-rational newform and **no** minimal coefficient field required.

Status tags:
- **`[PROVED]`**: proved completely and self-containedly herein;
- **`[PROVED-MOD-CITED]`**: proved completely herein modulo explicitly named published or companion theorems;
- **`[OPEN]`**: open problem.

---

## 1. The Bounded Robba Ring $\mathcal{E}^\dagger_L$

Throughout this section, $p$ is an arbitrary prime (including $p = 2$) and $L$ is any finite extension of $\mathbb{Q}_p$ with ring of integers $\mathcal{O}_L$, uniformizer $\pi_L$, absolute ramification index $e := e(L/\mathbb{Q}_p) = v_L(p)$, residue field $k_L = \mathbb{F}_q$ ($q = p^f$), and normalized absolute value $|p|_p = p^{-1}$ (so $|\pi_L|_p = p^{-1/e}$).

For $r \in (0, 1)$, let $\mathcal{R}_L^r := \mathcal{O}(A_{[r, 1)}(L))$ be the ring of $L$-analytic functions on the boundary annulus $A_{[r, 1)} = \{r \le |T|_p < 1\}$, and let $\mathcal{R}_L := \bigcup_{r \in (0, 1)} \mathcal{R}_L^r$ be the full Robba ring. The **bounded Robba ring** (ring of overconvergent $p$-adic periods) is the subring
$$\mathcal{E}^\dagger_L := \Bigl\{f = \sum_{n \in \mathbb{Z}} a_n T^n \in \mathcal{R}_L : \sup_{n \in \mathbb{Z}} |a_n|_p < \infty\Bigr\} = \bigcup_{r \in (0, 1)} \mathcal{E}^{\dagger, r}_L,$$
where $\mathcal{E}^{\dagger, r}_L := \{f \in \mathcal{R}_L^r : \sup_{n \in \mathbb{Z}} |a_n|_p < \infty\}$. It is a **Henselian discrete valuation field** of mixed characteristic $(0, p)$ (Matsuda 1995; Kedlaya, *p-adic Differential Equations*, Lemma 15.1.3) with:
- discrete valuation $v_L\bigl(\sum_{n \in \mathbb{Z}} a_n T^n\bigr) := \inf_{n \in \mathbb{Z}} v_L(a_n) \in \mathbb{Z} \cup \{+\infty\}$;
- valuation ring $\mathcal{O}_{\mathcal{E}^\dagger_L} = \{f \in \mathcal{E}^\dagger_L : a_n \in \mathcal{O}_L \;\forall n \in \mathbb{Z}\}$ and uniformizer $\pi_L$ (so $v_L(p) = e$);
- residue field $\mathcal{O}_{\mathcal{E}^\dagger_L} / (\pi_L) \cong k_L((T)) = \mathbb{F}_q((T))$.

It is preserved by the derivation $\frac{d}{dT}$, the cyclotomic Frobenius $\varphi(f)(T) = f((1 + T)^p - 1)$, and the $\Gamma$-action $\gamma_u(f)(T) = f((1 + T)^u - 1)$ ($u \in \mathbb{Z}_p^\times$).

---

### 1.1 Parameter-Free Existential Valuation Ring and Plain Decidability

**Proposition 1.1 (Parameter-Free Existential Definition of $\mathcal{O}_{\mathcal{E}^\dagger_L}$ and $\pi_L \mathcal{O}_{\mathcal{E}^\dagger_L}$) `[PROVED]`.**
*Let $p$ be any prime and $L/\mathbb{Q}_p$ any finite extension with $e = e(L/\mathbb{Q}_p)$. Fix any prime $\ell > e$ with $\ell \neq p$. Then for every $x \in \mathcal{E}^\dagger_L$:*
1. $x \in \mathcal{O}_{\mathcal{E}^\dagger_L} \iff \exists y \in \mathcal{E}^\dagger_L,\quad y^\ell = 1 + p x^\ell$;
2. $x \in \pi_L \mathcal{O}_{\mathcal{E}^\dagger_L} \iff \exists w, y \in \mathcal{E}^\dagger_L,\quad x^e = p w \;\wedge\; y^\ell = 1 + p w^\ell$.
*(When $\pi_L$ is named as a parameter, any prime $\ell \neq p$ suffices via $y^\ell = 1 + \pi_L x^\ell$ and $x = \pi_L w$.)*

*Proof.*
(1) ($\Rightarrow$) If $x \in \mathcal{O}_{\mathcal{E}^\dagger_L}$, then $F(Y) := Y^\ell - (1 + p x^\ell) \in \mathcal{O}_{\mathcal{E}^\dagger_L}[Y]$ satisfies $F(1) = -p x^\ell \in \pi_L \mathcal{O}_{\mathcal{E}^\dagger_L}$ and $F'(1) = \ell \in \mathcal{O}_{\mathcal{E}^\dagger_L}^\times$ (since $\ell \neq p = \operatorname{char} k_L((T))$). Because $\mathcal{E}^\dagger_L$ is Henselian, Hensel's lemma yields a root $y \in 1 + \pi_L \mathcal{O}_{\mathcal{E}^\dagger_L} \subset \mathcal{E}^\dagger_L$.

($\Leftarrow$) Suppose $y^\ell = 1 + p x^\ell$ with $x, y \in \mathcal{E}^\dagger_L$, and assume for contradiction that $v_L(x) \le -1$. Since $\ell > e = v_L(p)$, we have $v_L(p x^\ell) = e + \ell v_L(x) \le e - \ell < 0 = v_L(1)$. By the strict ultrametric triangle inequality, $\ell v_L(y) = v_L(y^\ell) = e + \ell v_L(x)$, forcing $\ell \mid e$ in $\mathbb{Z}$, contradicting $1 \le e < \ell$. Thus $v_L(x) \ge 0$, i.e., $x \in \mathcal{O}_{\mathcal{E}^\dagger_L}$.

(2) By (1), $w \in \mathcal{O}_{\mathcal{E}^\dagger_L}$, so $x^e = p w$ holds for some $w \in \mathcal{O}_{\mathcal{E}^\dagger_L}$ iff $e v_L(x) = v_L(x^e) \ge v_L(p) = e \iff v_L(x) \ge 1 \iff x \in \pi_L \mathcal{O}_{\mathcal{E}^\dagger_L}$. The parenthetical remark with $\pi_L$ uses $v_L(\pi_L) = 1 < \ell$ identically. $\blacksquare$

**Theorem 1.2 (Decidability of Plain $\mathrm{H10}(\mathcal{E}^\dagger_L)$ and $\mathrm{H10}(\mathcal{E}^\dagger_L; \pi_L)$, and Parameter-$T$ Reduction) `[PROVED-MOD-CITED]`.**
*Let $p$ be any prime (including $p = 2$) and $L/\mathbb{Q}_p$ any finite extension.*
1. *(Plain and Uniformizer-Parameterized Decidability)* Both $\mathrm{H10}(\mathcal{E}^\dagger_L)$ and $\mathrm{H10}(\mathcal{E}^\dagger_L; \pi_L)$ are **decidable**.
2. *(Reduction with Parameter $T$)* $\mathrm{H10}(k_L((T)); T) \le_m \mathrm{H10}(\mathcal{E}^\dagger_L; T)$ (in particular, $\mathrm{H10}(\mathbb{F}_p((T)); T) \le_m \mathrm{H10}(\mathcal{E}^\dagger_{\mathbb{Q}_p}; T)$).

*Proof.*
(1) First consider $L = \mathbb{Q}_p$. The bounded Robba ring $\mathcal{E}^\dagger_{\mathbb{Q}_p}$ is an **unramified** ($v_p(p) = 1$) Henselian discrete valuation field of mixed characteristic $(0, p)$ with residue field $\mathbb{F}_p((T))$. By **Anscombe–Fehm** (*J. London Math. Soc.* 94 (2016), Theorem 1.1 & Corollary 7.2), the existential theory $\mathrm{Th}_\exists(\mathbb{F}_p((T)))$ in the pure language of rings is decidable. By the unramified existential Ax–Kochen–Ershov transfer theorem of **Anscombe–Dittmann–Jahnke** (*Trans. Amer. Math. Soc.* 377 (2024), existential AKE for finitely ramified Henselian valued fields; for $e = 1$, the residue field carries no additional enrichment beyond the pure ring language), $\mathrm{Th}_\exists(\mathcal{E}^\dagger_{\mathbb{Q}_p})$ is **decidable**.

Now let $L / \mathbb{Q}_p$ be an arbitrary finite extension of degree $d = [L : \mathbb{Q}_p]$. By Krasner's lemma, there exists a monic irreducible polynomial $P_L(X) \in \mathbb{Z}[X]$ of degree $d$ and a root $\alpha \in L$ of $P_L$ such that $L = \mathbb{Q}_p(\alpha)$, and $\pi_L = \sum_{j=0}^{d-1} c_j \alpha^j$ for fixed $c_j \in \mathbb{Q}$ (indeed, $L$ is the completion of a number field at a place above $p$, so $\pi_L$ may be chosen algebraic over $\mathbb{Q}$, hence a $\mathbb{Q}$-polynomial in $\alpha$). Since $\mathcal{E}^\dagger_L = \mathcal{E}^\dagger_{\mathbb{Q}_p} \otimes_{\mathbb{Q}_p} L \cong \mathcal{E}^\dagger_{\mathbb{Q}_p}[X] / (P_L(X))$, expanding each unknown $x_i = \sum_{j=0}^{d-1} x_{i, j} \alpha^j$ with $x_{i, j} \in \mathcal{E}^\dagger_{\mathbb{Q}_p}$ translates any finite polynomial system over $\mathbb{Z}[\pi_L]$ in $\mathcal{E}^\dagger_L$ into a finite polynomial system over $\mathbb{Q}$ in $\mathcal{E}^\dagger_{\mathbb{Q}_p}$ (clearing denominators yields a system over $\mathbb{Z}$). Thus $\mathrm{H10}(\mathcal{E}^\dagger_L; \pi_L) \le_m \mathrm{H10}(\mathcal{E}^\dagger_{\mathbb{Q}_p})$, which is decidable.

(2) Given a finite polynomial system $S = \{P_1(T, \mathbf{X}) = 0, \dots, P_m(T, \mathbf{X}) = 0\}$ over $\mathbb{F}_p[T]$ to be solved in $k_L((T))$, lift each $P_j$ to a polynomial $\widetilde{P}_j(T, \mathbf{X}) \in \mathbb{Z}[T, \mathbf{X}]$. Using Proposition 1.1, form the parameter-free-in-$\pi_L$ system over $\mathbb{Z}[T]$ asserting:
$$X_i \in \mathcal{O}_{\mathcal{E}^\dagger_L} \quad (1 \le i \le n), \qquad \widetilde{P}_j(T, \mathbf{X}) \in \pi_L \mathcal{O}_{\mathcal{E}^\dagger_L} \quad (1 \le j \le m).$$
Reducing modulo $\pi_L$ shows this system is solvable in $\mathcal{E}^\dagger_L$ iff $S$ is solvable in $k_L((T)) = \mathcal{O}_{\mathcal{E}^\dagger_L} / (\pi_L)$ (since every element of $k_L((T))$ lifts to $\mathcal{O}_{\mathcal{E}^\dagger_L}$). This gives $\mathrm{H10}(k_L((T)); T) \le_m \mathrm{H10}(\mathcal{E}^\dagger_L; T)$ for every finite extension $L/\mathbb{Q}_p$, and in particular $\mathrm{H10}(\mathbb{F}_p((T)); T) \le_m \mathrm{H10}(\mathcal{E}^\dagger_{\mathbb{Q}_p}; T)$. $\blacksquare$

*(Remark: Decidability of $\mathrm{H10}(\mathbb{F}_q((T)); T)$ with parameter $T$ is a major open problem, currently known only conditionally on resolution of singularities in characteristic $p$ by Denef–Schoutens 2003.)*

---

### 1.2 Differential Undecidability and Sharp Rigidity Contrast with $\mathcal{R}_L$

**Theorem 1.3 (Differential Undecidability of $\mathcal{E}^\dagger_L$ and $\Sigma^1_1$ Upper Bound) `[PROVED-MOD-CITED]`.**
*Let $p$ be any prime (including $p = 2$), $L/\mathbb{Q}_p$ any finite extension, and $U \subset \mathbb{Z}_p^\times$ any finite computable subset.*
1. *(3-Equation Existential Definition of $\mathbb{Z}$)* For every $x \in \mathcal{E}^\dagger_L$,
   $$x \in \mathbb{Z} \iff \exists y, w \in \mathcal{E}^\dagger_L,\quad \frac{dx}{dT} = 0 \;\wedge\; y w = 1 \;\wedge\; T \frac{dy}{dT} = x y. \tag{1.1}$$
2. *(Undecidability and Upper Bound)* Consequently, $\mathrm{H10}^{\mathrm{diff}}(\mathcal{E}^\dagger_L; T)$, $\mathrm{H10}^{\mathrm{diff}, \varphi}(\mathcal{E}^\dagger_L; T)$, and $\mathrm{H10}^{\mathrm{diff}, \varphi, \{\gamma_u : u \in U\}}(\mathcal{E}^\dagger_L; \pi_L, T)$ are all **$\Sigma^0_1$-hard** (hence **undecidable**) and belong to **$\Sigma^1_1$**.

*Proof.*
(1) ($\Rightarrow$) If $x = n \in \mathbb{Z}$, then $y := T^n \in (\mathcal{E}^\dagger_L)^\times$ and $w := T^{-n} \in (\mathcal{E}^\dagger_L)^\times$ satisfy $\frac{dx}{dT} = 0$, $y w = 1$, and $T \frac{dy}{dT} = T (n T^{n-1}) = n T^n = x y$.

($\Leftarrow$) Suppose $x, y, w \in \mathcal{E}^\dagger_L$ satisfy (1.1). Writing $x = \sum_{n \in \mathbb{Z}} a_n T^n$, $\frac{dx}{dT} = \sum_{n \in \mathbb{Z}} n a_n T^{n-1} = 0$ in characteristic $0$ forces $a_n = 0$ for all $n \neq 0$, so $x \in L$. Since $y w = 1$, we have $y = \sum_{n \in \mathbb{Z}} b_n T^n \neq 0$, so there exists $n_0 \in \mathbb{Z}$ with $b_{n_0} \neq 0$. Comparing $T^{n_0}$-coefficients in $T \frac{dy}{dT} = x y$ yields $n_0 b_{n_0} = x b_{n_0}$, whence $x = n_0 \in \mathbb{Z}$.

(2) $\Sigma^0_1$-hardness follows immediately from (1) and DPRM. For $\Sigma^1_1$-membership, write $\mathcal{E}^\dagger_L = \bigcup_{m \ge 1} \mathcal{E}^{\dagger, r_m}_L$ with $r_m := p^{-\frac{1}{p^{m+1}}} \in (p^{-1/(p-1)}, 1)$, so $\varphi(\mathcal{E}^{\dagger, r_m}_L) \subseteq \mathcal{E}^{\dagger, r_{m+1}}_L$ while $\frac{d}{dT}$ and $\gamma_u$ preserve $\mathcal{E}^{\dagger, r_m}_L$. Coding the Laurent coefficients of all unknowns and parse-tree intermediates by a single real $\alpha \in \mathbb{N}^{\mathbb{N}}$, membership $f = \sum_{n \in \mathbb{Z}} a_n T^n \in \mathcal{E}^{\dagger, r_m}_L$ is equivalent to the arithmetic condition
$$\Bigl(\exists C \in \mathbb{Z}\; \forall n \in \mathbb{Z},\; v_L(a_n) \ge C\Bigr) \;\wedge\; \Bigl(\forall B \ge 1\; \exists N_0 \in \mathbb{N}\; \forall n \ge N_0,\; p^{m+1} v_L(a_{-n}) - e n \ge e p^{m+1} B\Bigr)$$
(note that uniform boundedness $\inf_n v_L(a_n) \ge C$ automatically guarantees $\lim_{n \to +\infty} |a_n|_p \rho^n = 0$ for all $\rho \in [r_m, 1)$). Each elementary operation ($+, \cdot, \frac{d}{dT}, \varphi, \gamma_u$) is arithmetic ($\Pi^0_1$ or $\Pi^0_3$) in $\alpha$ exactly as in the $\Sigma^1_1$-upper bound for $\mathcal{R}_L$. Existentially quantifying $m \in \mathbb{Z}_{\ge 1}$ and $\alpha \in \mathbb{N}^{\mathbb{N}}$ yields $\Sigma^1_1$-membership. $\blacksquare$

In sharp contrast to the full Robba ring $\mathcal{R}_L$ (where $\mathcal{R}_L^{\varphi = p} = L \cdot \log(1 + T)$ and $E_p(\log(1 + T)) \in \mathcal{R}_L$ vanishes on an infinite boundary-approaching orbit $\{P_k\}$, driving exact $\Sigma^1_1$-completeness), the bounded Robba ring $\mathcal{E}^\dagger_L$ exhibits complete $\varphi$-eigenspace rigidity and admits no boundary-accumulating zeros:

**Proposition 1.4 ($\varphi$-Eigenspace Rigidity and Boundary-Zero-Free Obstruction in $\mathcal{E}^\dagger_L$) `[PROVED]`.**
*Let $p$ be any prime and $L/\mathbb{Q}_p$ any finite extension.*
1. *(Complete $\varphi$-Eigenspace Rigidity)* $(\mathcal{E}^\dagger_L)^{\varphi = 1} = L$, and for **every** $c \in L \setminus \{1\}$,
   $$(\mathcal{E}^\dagger_L)^{\varphi = c} := \{y \in \mathcal{E}^\dagger_L : \varphi(y) = c y\} = \{0\}.$$
   In particular, $\log(1 + T) \notin \mathcal{E}^\dagger_L$ and $E_p(\log(1 + T)) \notin \mathcal{E}^\dagger_L$.
2. *(Boundary-Zero-Free Property)* For **every** nonzero $f \in \mathcal{E}^\dagger_L$, there exists $r_0 \in (0, 1)$ such that $f$ has **no** zeros in $A_{[r_0, 1)}(\mathbb{C}_p)$.

*Proof.*
(1) Since $\mathcal{E}^\dagger_L \subset \mathcal{R}_L$ and $\mathcal{R}_L^{\varphi = 1} = L$, we have $(\mathcal{E}^\dagger_L)^{\varphi = 1} = L$. Now let $c \in L \setminus \{1\}$, and suppose for contradiction that there exists $y \in \mathcal{E}^\dagger_L \setminus \{0\}$ with $\varphi(y) = c y$. Scaling $y$ by $\pi_L^{-v_L(y)}$, we may assume $v_L(y) = 0$, i.e., $y \in \mathcal{O}_{\mathcal{E}^\dagger_L}^\times$. Because $\varphi$ induces $\bar{f}(T) \mapsto \bar{f}(T^p)$ on $k_L((T))$, $\varphi$ preserves $v_L$, so $v_L(c) = v_L(\varphi(y)) - v_L(y) = 0$, i.e., $c \in \mathcal{O}_L^\times$.

Reducing $\varphi(y) = c y$ modulo $\pi_L$ gives $\bar{y}(T^p) = \bar{c} \bar{y}(T)$ in $k_L((T))^\times$. Comparing $T$-adic valuations yields $p v_T(\bar{y}) = v_T(\bar{y})$, so $v_T(\bar{y}) = 0$, whence $\bar{y} = \sum_{n \ge 0} \bar{a}_n T^n \in k_L[[T]]^\times$ with $\bar{a}_0 \neq 0$. Comparing $T^0$-coefficients gives $\bar{a}_0 = \bar{c} \bar{a}_0$, so $\bar{c} = 1$, and then $\bar{a}_n = 0$ for all $n \ge 1$ (if $n \ge 1$ were minimal with $\bar{a}_n \neq 0$, then $T^n$ would appear in $\sum_{k \ge 0} \bar{a}_k T^{pk}$ only if $p \mid n$, forcing $\bar{a}_{n/p} = \bar{a}_n \neq 0$, contradicting minimality). Thus $\bar{y} = \bar{a}_0 \in k_L^\times$.

Since $c \neq 1$ and $\bar{c} = 1$, we have $k := v_L(c - 1) \ge 1$, so $c = 1 + \pi_L^k u$ with $u \in \mathcal{O}_L^\times$. Note $y \notin L$ (otherwise $\varphi(y) = y$, contradicting $c \neq 1$). Choose the largest integer $m \ge 1$ such that $y = a + \pi_L^m z$ for some $a \in \mathcal{O}_L^\times$ and $z \in \mathcal{O}_{\mathcal{E}^\dagger_L}$ (such $m$ exists because $y \notin L$ and $\bigcap_{m \ge 1} \pi_L^m \mathcal{O}_{\mathcal{E}^\dagger_L} = \{0\}$). Then $\bar{z} \notin k_L$ by maximality of $m$, and
$$\pi_L^m \bigl(\varphi(z) - z\bigr) = \varphi(y) - y = (c - 1) y = \pi_L^k u (a + \pi_L^m z).$$
- If $m > k$, then $v_L(\varphi(y) - y) \ge m > k = v_L(\pi_L^k u y)$, contradiction.
- If $m < k$, dividing by $\pi_L^m$ and reducing modulo $\pi_L$ yields $\bar{z}(T^p) = \bar{z}(T)$ in $k_L((T))$, which forces $\bar{z} \in k_L$ (as above), contradicting maximality of $m$.
- If $m = k$, dividing by $\pi_L^k$ and reducing modulo $\pi_L$ yields $\bar{z}(T^p) - \bar{z}(T) = \overline{u a} \in k_L^\times$. If $v_T(\bar{z}) < 0$, then $v_T(\bar{z}(T^p)) = p v_T(\bar{z}) < v_T(\bar{z})$, giving $v_T(\bar{z}(T^p) - \bar{z}(T)) = p v_T(\bar{z}) < 0 = v_T(\overline{u a})$, contradiction. Hence $\bar{z} \in k_L[[T]]$, so the $T^0$-coefficient of $\bar{z}(T^p) - \bar{z}(T)$ is $\bar{z}(0) - \bar{z}(0) = 0 \neq \overline{u a}$, contradiction.

(2) Let $f = \sum_{n \in \mathbb{Z}} a_n T^n \in \mathcal{E}^\dagger_L \setminus \{0\}$, and scale by $\pi_L^{-v_L(f)}$ so $f \in \mathcal{O}_{\mathcal{E}^\dagger_L}^\times$. Let $N_0 := v_T(\bar{f}) \in \mathbb{Z}$, so $|a_{N_0}|_p = 1$, $|a_n|_p \le p^{-1/e}$ for all $n < N_0$, and $|a_n|_p \le 1$ for all $n > N_0$. Choose $r \in (0, 1)$ with $f \in \mathcal{E}^{\dagger, r}_L$.
- For all $n > N_0$ and $\rho \in [r, 1)$: $|a_n|_p \rho^n \le \rho^n < \rho^{N_0} = |a_{N_0}|_p \rho^{N_0}$.
- Since $\lim_{n \to -\infty} |a_n|_p r^n = 0$, choose $M \ge 1$ such that $|a_n|_p r^n < r^{N_0}$ for all $n < N_0 - M$. For all $\rho \in [r, 1)$ and $n < N_0 - M$, $\rho^{n - N_0} \le r^{n - N_0}$ gives $|a_n|_p \rho^n < \rho^{N_0}$.
- For the finitely many indices $N_0 - M \le n < N_0$, choose $r_0 \in [r, 1)$ so close to $1$ that $p^{-1/e} r_0^{-M} < 1$. Then for all $\rho \in [r_0, 1)$, $|a_n|_p \rho^n \le p^{-1/e} \rho^{N_0 - M} \le (p^{-1/e} r_0^{-M}) \rho^{N_0} < \rho^{N_0}$.

Thus for every $x \in A_{[r_0, 1)}(\mathbb{C}_p)$, $|a_{N_0} x^{N_0}|_p > |a_n x^n|_p$ for all $n \neq N_0$, so $|f(x)|_p = |x|_p^{N_0} \neq 0$. $\blacksquare$

**Open Problem 1.5 (Exact Complexity of $(\mathcal{E}^\dagger_L, \varphi; T)$ and $(\mathcal{E}^\dagger_L, \frac{d}{dT}, \varphi; T)$) `[OPEN]`.**
1. Is $\mathrm{H10}^{\mathrm{diff}}(\mathcal{E}^\dagger_L; T)$ or $\mathrm{H10}^{\mathrm{diff}, \varphi}(\mathcal{E}^\dagger_L; T)$ exact $\Sigma^0_1$-complete, arithmetic, or $\Sigma^1_1$-complete despite the boundary-zero-free obstruction of Proposition 1.4(2)?
2. Is pure $\mathrm{H10}^{\varphi}(\mathcal{E}^\dagger_L; T)$ (without $\frac{d}{dT}$) undecidable?

---

## 2. Formal Cyclotomic $(\varphi, \Gamma)$-Rings and the Formal Differential Jump

Let $p$ be any prime, $L/\mathbb{Q}_p$ any finite extension, and $u \in \mathbb{Z}_p^\times$ an element of infinite order (e.g. $u = 1 + p$ for odd $p$, $u = 5$ for $p = 2$, or any integer $u > 1$ with $p \nmid u$). On $L[[T]]$ (and its fraction field $L((T))$), the change of coordinates $z := \log(1 + T) \in T L[[T]]^\times$ induces an isomorphism of $(\varphi, \Gamma)$-rings
$$\Phi \colon \bigl(L[[z]], \tau_p, \tau_u; e^z - 1\bigr) \xrightarrow{\;\sim\;} \bigl(L[[T]], \varphi, \gamma_u; T\bigr), \qquad g(z) \longmapsto g\bigl(\log(1 + T)\bigr),$$
and likewise on Laurent fields $\Phi \colon (L((z)), \tau_p, \tau_u; e^z - 1) \xrightarrow{\sim} (L((T)), \varphi, \gamma_u; T)$, where $(\tau_c g)(z) = g(c z)$.

**Theorem 2.1 (Formal Cyclotomic Eigenspaces, Exponential Graphs, and the Formal Differential Jump) `[PROVED-MOD-CITED]`.**
*Let $p$ be any prime, $L/\mathbb{Q}_p$ any finite extension, and $u \in \mathbb{Z}_p^\times$ of infinite order.*
1. *(Sharp Eigenspace Dichotomy: $\mathbb{Z}_p[[T]]$ vs. $L[[T]]$)*
   - In $\mathbb{Z}_p[[T]]$: $(\mathbb{Z}_p[[T]])^{\varphi = 1} = \mathbb{Z}_p$, and $(\mathbb{Z}_p[[T]])^{\varphi = c} = \{0\}$ for **every** $c \in \mathbb{Z}_p \setminus \{1\}$.
   - In $L[[T]]$: $(L[[T]])^{\varphi = c} \neq \{0\} \iff c = p^n$ for some $n \in \mathbb{Z}_{\ge 0}$, in which case $(L[[T]])^{\varphi = p^n} = L \cdot (\log(1 + T))^n$.
2. *(Existential Complement of $\{p^n : n \ge 0\}$ in $(L[[T]], \varphi; T)$)* For every $c \in L$ (existentially defined by $\varphi(c) = c$),
   $$\Bigl(\exists f \in L[[T]],\quad \varphi(f) - c f = 1 + T\Bigr) \iff c \notin \{p^n : n \in \mathbb{Z}_{\ge 0}\}.$$
   In particular, $\{p^n : n \in \mathbb{Z}_{\ge 0}\}$ is universally definable in $(L[[T]], \varphi; T)$.
3. *(Parameter-Free Exponential Graph in $L((T))$)* In the formal Laurent field $(L((T)), \varphi, \gamma_u)$, the exponential graph $\{(p^n, u^n) : n \in \mathbb{Z}\} \subset L^2$ is **parameter-free existentially definable**:
   $$(c_1, c_2) \in \{(p^n, u^n) : n \in \mathbb{Z}\} \iff \exists y, w \in L((T)),\quad \varphi(c_1) = c_1 \;\wedge\; \varphi(c_2) = c_2 \;\wedge\; y w = 1 \;\wedge\; \varphi(y) = c_1 y \;\wedge\; \gamma_u(y) = c_2 y.$$
4. *(Formal Differential Jump: $K[[T]]$ vs. $K((T))$)* For **every** field $K$ of characteristic $0$ (in particular $K = L$, $\mathbb{Q}_p$, $\mathbb{R}$, $\mathbb{C}$), $\mathbb{Z}$ is existentially definable in $(K((T)), \frac{d}{dT}; T)$ by the 3-equation system (1.1), so $\mathrm{H10}^{\mathrm{diff}}(K((T)); T)$ is **undecidable ($\Sigma^0_1$-hard)**. By contrast, whenever $\mathrm{Th}(K)$ is decidable (in particular $K = L, \mathbb{Q}_p, \mathbb{R}, \mathbb{C}$), $\mathrm{H10}^{\mathrm{diff}}(K[[T]]; T)$ is **decidable** (Denef–Lipshitz 1984).
5. *(Complexity Ceilings)* For any finite computable $U \subset \mathbb{Z}_p^\times$, $\mathrm{H10}^{\varphi, \{\gamma_u : u \in U\}}(\mathbb{Z}_p[[T]]; T) \in \Pi^0_1$, while $\mathrm{H10}^{\varphi, \{\gamma_u : u \in U\}}(L[[T]]; T) \in \Sigma^1_1$ and $\mathrm{H10}^{\mathrm{diff}, \varphi, \{\gamma_u : u \in U\}}(L((T)); T) \in \Sigma^1_1$.

*Proof.*
(1) Under $\Phi$, $\varphi(y) = c y$ in $L[[T]]$ becomes $\tau_p(g) = c g$ in $L[[z]]$. For $g = \sum_{n \ge 0} b_n z^n \in L[[z]]$, comparing $z^n$-coefficients gives $p^n b_n = c b_n$ for all $n \ge 0$. Thus a nonzero solution exists iff $c = p^n$ for some $n \ge 0$, in which case $b_k = 0$ for all $k \neq n$, i.e., $g \in L \cdot z^n$ and $y = \Phi(g) \in L \cdot (\log(1 + T))^n$.

If $y \in \mathbb{Z}_p[[T]] \setminus \{0\}$ satisfies $\varphi(y) = c y$ ($c \in \mathbb{Z}_p$), then $c = p^n$ and $y = \lambda (\log(1 + T))^n$ for some $\lambda \in \mathbb{Q}_p^\times$ and $n \ge 0$. Since $y \in \mathbb{Z}_p[[T]]$, we have $|y(x)|_p \le 1$ for all $x \in D^\circ_1(\mathbb{C}_p)$. If $n \ge 1$, however, $\log(1 + D^\circ_1(\mathbb{C}_p)) = \mathbb{C}_p$ is unbounded (e.g., evaluating at $T_k$ with $\log(1 + T_k) = p^{-k}$ gives $|y(T_k)|_p = |\lambda|_p p^{n k} \to \infty$), contradiction. Hence $n = 0$, $c = 1$, and $y \in \mathbb{Z}_p$.

(2) Under $\Phi$, $\varphi(f) - c f = 1 + T$ becomes $\tau_p(g) - c g = e^z = \sum_{n=0}^\infty \frac{z^n}{n!}$ in $L[[z]]$. Writing $g = \sum_{n=0}^\infty a_n z^n$, equating $z^n$-coefficients gives $(p^n - c) a_n = \frac{1}{n!}$ for all $n \ge 0$. Since $\frac{1}{n!} \neq 0$ in $L$ for every $n \ge 0$, a solution $(a_n)_{n \ge 0} \in L^{\mathbb{N}}$ exists iff $p^n - c \neq 0$ for all $n \ge 0$.

(3) Under $\Phi$, $L((T)) \cong L((z))$, and $\varphi(c_i) = c_i$ forces $c_1, c_2 \in L$ (comparing $z^n$-coefficients gives $p^n a_n = a_n \implies a_n = 0$ for all $n \neq 0$). Since $y w = 1$, $y = \sum_{n \ge n_0} b_n z^n \in L((z))^\times$ has a nonzero coefficient $b_m \neq 0$ ($m \in \mathbb{Z}$); comparing $z^m$-coefficients in $\tau_p(y) = c_1 y$ and $\tau_u(y) = c_2 y$ forces $c_1 = p^m$ and $c_2 = u^m$. Conversely, $y = z^m, w = z^{-m}$ witnesses $(p^m, u^m)$ for every $m \in \mathbb{Z}$.

(4) Identical to the proof of Theorem 1.3(1): in $K((T))$, $\frac{dx}{dT} = 0 \iff x \in K$, $y w = 1 \iff y \neq 0$, and $T \frac{dy}{dT} = x y$ forces $x = n_0 \in \mathbb{Z}$ where $n_0 = v_T(y)$, with witness $y = T^n, w = T^{-n}$ for every $n \in \mathbb{Z}$. Decidability of $\mathrm{H10}^{\mathrm{diff}}(K[[T]]; T)$ is Denef–Lipshitz (*Math. Ann.* 267 (1984), Theorem 4.12).

(5) Compactness of $\mathbb{Z}_p[[T]] = \varprojlim_M \mathbb{Z}_p[T]/(p, T)^M$ gives $\Pi^0_1$-membership for $\mathbb{Z}_p[[T]]$; existentially quantifying the coefficient sequence $\alpha \in \mathbb{N}^{\mathbb{N}}$ (with a uniform pole bound $n_0 \in \mathbb{Z}$ for $L((T))$) gives $\Sigma^1_1$-membership for $L[[T]]$ and $L((T))$. $\blacksquare$

**Open Problem 2.2 (Exact Complexity of Formal Cyclotomic $(\varphi, \Gamma)$-Rings) `[OPEN]`.**
*Determine the exact complexity of $\mathrm{H10}^{\varphi, \gamma_u}(\mathbb{Z}_p[[T]]; T)$ (between decidable and $\Pi^0_1$-complete) and $\mathrm{H10}^{\varphi, \gamma_u}(L[[T]]; T)$ (between decidable and $\Sigma^1_1$-complete). In particular, is $\mathrm{H10}^{\varphi, \gamma_u}(L((T)))$ (which defines the exponential graph $\{(p^n, u^n) : n \in \mathbb{Z}\}$ parameter-free by Theorem 2.1(3)) already undecidable without $\frac{d}{dT}$?*

---

## 3. $\mathbb{Z}$-Witnessed Definitions of $\mathbb{Z}$ in Totally Real Orders and Parameter-Free Order Products

In companion work on parameter-free products of characteristic-$0$ rings (Exact Intersection Law and Single-Factor Witnessed Completeness Criterion), it was proved that for any finite product $R = \prod_{i=1}^r R_i$ of characteristic-$0$ rings and any unital subring $A \subseteq R$, if **at least one** factor $R_{i_0}$ admits a **$\mathbb{Z}$-witnessed** parameter-free existential definition $\Phi(z)$ of $\mathbb{Z}$ — meaning $\Phi(z) \equiv \exists \mathbf{y}\, \mathcal{E}(z, \mathbf{y})$ is a finite system of polynomial equations over $\mathbb{Z}$ satisfying
$$\mathbb{Z} \subseteq \Phi(\mathbb{Z}) \qquad \text{and} \qquad \Phi(R_{i_0}) = \mathbb{Z},$$
then $\mathrm{H10}_{\mathbb{Z}}(R)$ and $\mathrm{H10}_{\mathbb{Z}}(A)$ are automatically **$\Sigma^0_1$-hard**.

Note that classical Pell-equation definitions of $\mathbb{Z}$ in totally real rings of integers $\mathcal{O}_K$ (Denef 1980, *Trans. Amer. Math. Soc.* 257) use $X^2 - d Y^2 = 1$ with an element $d \in \mathcal{O}_K$ having exactly one positive real embedding and all other real embeddings negative; such $d$ cannot lie in $\mathbb{Z}$ when $[K : \mathbb{Q}] \ge 2$, so Denef's definition is **not** $\mathbb{Z}$-witnessed. We overcome this obstruction completely by constructing a **$\mathbb{Z}$-witnessed** parameter-free definition of $\mathbb{Z}$ in $\mathcal{O}_K$ from any rank-stable elliptic curve $E/\mathbb{Q}$.

---

### 3.1 The Rank-Stability $\mathbb{Z}$-Witnessed Definition Theorem

**Theorem 3.1 (Rank-Stability $\mathbb{Z}$-Witnessed Definition of $\mathbb{Z}$ in Totally Real Orders) `[PROVED-MOD-CITED]`.**
*Let $K$ be any **totally real** number field that admits an elliptic curve $E/\mathbb{Q}$ with*
$$\operatorname{rank} E(K) = \operatorname{rank} E(\mathbb{Q}) \ge 1.$$
*Then there exists an explicit **parameter-free** existential formula $\Phi_{E, M}(z)$ (a finite system of polynomial equations with coefficients in $\mathbb{Z}$) such that:*
$$\mathbb{Z} \subseteq \Phi_{E, M}(\mathbb{Z}) \qquad \text{and} \qquad \Phi_{E, M}(\mathcal{O}_K) = \mathbb{Z}.$$

*Proof.*
Choose a short Weierstrass model of $E$ over $\mathbb{Z}$:
$$E \colon Y^2 Z = X^3 + A X Z^2 + B Z^3 \qquad \bigl(A, B \in \mathbb{Z},\; \Delta_E = -16(4 A^3 + 27 B^2) \neq 0\bigr).$$
For any rational point $Q \in E(\mathbb{Q}) \setminus \{O\}$, write its affine coordinates in lowest terms as
$$x(Q) = \frac{a(Q)}{d(Q)^2}, \qquad y(Q) = \frac{b(Q)}{d(Q)^3}, \qquad a(Q), b(Q), d(Q) \in \mathbb{Z},\; d(Q) \ge 1,\; \gcd(a(Q), d(Q)) = \gcd(b(Q), d(Q)) = 1.$$

**Step 1: Choice of the multiplier $M \in \mathbb{Z}_{\ge 1}$.**
Since $\operatorname{rank} E(K) = \operatorname{rank} E(\mathbb{Q}) \ge 1$, the index $I := [E(K) : E(\mathbb{Q})]$ is finite, and $c_E := \min\{\hat{h}(R) : R \in E(\mathbb{Q}) \setminus E(\mathbb{Q})_{\mathrm{tors}}\} > 0$ by Northcott's theorem (where $\hat{h}$ is the Néron–Tate canonical height).

We claim that the set $\mathcal{S} := \{Q \in E(\mathbb{Q}) \setminus \{O\} : |x(Q)| \ge d(Q) / 2\}$ is **finite**. Indeed, the points with $d(Q) = 1$ are integral points, of which there are only finitely many by **Siegel's theorem** (Silverman, *The Arithmetic of Elliptic Curves*, Ch. IX, Theorem 3.1). For $Q \in \mathcal{S}$ with $d = d(Q) \ge 2$, we have $|a| \ge d^3 / 2 \ge d^2$, so the naive logarithmic height is $h(x(Q)) = \log \max(|a|, d^2) = \log |a|$, while $d^2 \le (2 |a|)^{2/3}$; hence
$$\frac{\log |x(Q)|}{h(x(Q))} = \frac{\log |a| - \log(d^2)}{\log |a|} \ge \frac{1}{3} - \frac{2 \log 2}{3 \log |a|}.$$
By Siegel's theorem (Silverman, Ch. IX, Theorem 3.1), $\lim_{h(x(Q)) \to \infty} \frac{\log^+ |x(Q)|}{h(x(Q))} = 0$, so $h(x(Q))$ is bounded on $\mathcal{S}$, proving that $\mathcal{S}$ is finite.

Choose a positive integer $M_1$ divisible by $\# E(\mathbb{Q})_{\mathrm{tors}} \cdot [E(\mathbb{R}) : E(\mathbb{R})^\circ]$ such that
$$M_1^2 c_E > \max_{Q \in \mathcal{S}} \hat{h}(Q),$$
and set $M := M_1 \cdot I \ge 2$. Then for **every** $Q' \in E(K)$, setting $Q := M \cdot Q'$:
1. $Q \in M E(K) \subseteq E(\mathbb{Q}) \cap E(\mathbb{R})^\circ$, and $M E(K)$ is **torsion-free** (so $Q \neq O \implies y(Q) \neq 0$);
2. if $Q \neq O$, then $R := I \cdot Q' \in E(\mathbb{Q})$ is non-torsion, so $\hat{h}(Q) = \hat{h}(M_1 R) = M_1^2 \hat{h}(R) \ge M_1^2 c_E > \max_{\mathcal{S}} \hat{h}$, whence $Q \notin \mathcal{S}$, i.e.,
   $$|x(Q)| < \frac{d(Q)}{2}. \tag{3.1}$$

**Step 2: Projective multiplication-by-$M$ polynomials.**
Let $\phi_M(x), \psi_M(x, y), \omega_M(x, y) \in \mathbb{Z}[x, y]$ be the classical division polynomials for $[M] \colon E \to E$ (Silverman, Ch. III, Exercise 3.7), so $x(M P) = \phi_M(x) / \psi_M(x, y)^2$ and $y(M P) = \omega_M(x, y) / \psi_M(x, y)^3$. Setting $N := 2 M^2 + 1$ (which strictly exceeds the total degrees of $\phi_M \psi_M$, $\omega_M$, and $\psi_M^3$), define the homogeneous polynomials in $\mathbb{Z}[X, Y, Z]$ of degree $N$:
$$\Phi_M(X, Y, Z) := Z^N \phi_M\!\left(\tfrac{X}{Z}\right) \psi_M\!\left(\tfrac{X}{Z}, \tfrac{Y}{Z}\right), \quad \Omega_M(X, Y, Z) := Z^N \omega_M\!\left(\tfrac{X}{Z}, \tfrac{Y}{Z}\right), \quad \Psi_M(X, Y, Z) := Z^N \psi_M\!\left(\tfrac{X}{Z}, \tfrac{Y}{Z}\right)^3.$$
Because $N > \deg(\psi_M^3)$, $Z$ divides $\Psi_M(X, Y, Z)$ in $\mathbb{Z}[X, Y, Z]$. Consequently, whenever $(X, Y, Z) \in K^3$ satisfies $Y^2 Z = X^3 + A X Z^2 + B Z^3$ and $\Psi_M(X, Y, Z) \neq 0$, we automatically have $Z \neq 0$, $Q' := (X/Z, Y/Z) \in E(K)$, $M Q' \neq O$, and $x(M Q') = \Phi_M / \Psi_M$, $y(M Q') = \Omega_M / \Psi_M$.

**Step 3: Construction of the parameter-free formula $\Phi_{E, M}(z)$.**
Define $\Phi_{E, M}(z)$ to be the existential formula over $\mathbb{Z}$ asserting the existence of $(X'_j, Y'_j, Z'_j)$ ($j \in \{1, 2\}$), $A_1, D_1, U_1, V_1$, $T_j, S_j, U'_j, V'_j$ ($j \in \{1, 2\}$), $P_1, P_2, W$, and four-square auxiliaries $c_{k, i}$ ($1 \le k \le 4, 1 \le i \le 4$), $r_i, s_i$ ($1 \le i \le 4$) satisfying (abbreviating $\Phi_j := \Phi_M(X'_j, Y'_j, Z'_j)$, $\Omega_j := \Omega_M(X'_j, Y'_j, Z'_j)$, $\Psi_j := \Psi_M(X'_j, Y'_j, Z'_j)$):
1. *Curve equations:*
   $$(Y'_j)^2 Z'_j = (X'_j)^3 + A X'_j (Z'_j)^2 + B (Z'_j)^3 \qquad (j \in \{1, 2\}).$$
2. *Non-vanishing via four squares:*
   $$\Psi_1^2 = 1 + \sum_{i=1}^4 c_{1, i}^2, \qquad \Omega_1^2 = 1 + \sum_{i=1}^4 c_{2, i}^2, \qquad \Psi_2^2 = 1 + \sum_{i=1}^4 c_{3, i}^2, \qquad \Omega_2^2 = 1 + \sum_{i=1}^4 c_{4, i}^2.$$
3. *Archimedean bound $|\sigma(z)| \le x(Q_1)$ via four squares:*
   $$\Phi_1 \Psi_1 - z \Psi_1^2 = \sum_{i=1}^4 r_i^2, \qquad \Phi_1 \Psi_1 + z \Psi_1^2 = \sum_{i=1}^4 s_i^2.$$
4. *Bézout extraction of $(d_1^2)$ and of $t(Q_j) = -x(Q_j)/y(Q_j)$:*
   $$A_1 \Psi_1 = D_1 \Phi_1, \qquad U_1 A_1 + V_1 D_1 = 1,$$
   $$T_j \Omega_j = -S_j \Phi_j, \qquad U'_j T_j + V'_j S_j = 1 \qquad (j \in \{1, 2\}),$$
   $$P_1 S_2 + P_2 D_1 = 1.$$
5. *Formal-group congruence modulo $D_1$:*
   $$T_2 S_1 - z S_2 T_1 = D_1 W.$$

**Step 4: Verification of $\mathbb{Z} \subseteq \Phi_{E, M}(\mathbb{Z})$ ($\mathbb{Z}$-witnesses).**
Let $z \in \mathbb{Z}$. Pick a point $P_0 \in E(\mathbb{Q})$ of infinite order and set $P_1 := M P_0 \in M E(\mathbb{Q}) \setminus \{O\} \subseteq E(\mathbb{R})^\circ$. Because $P_1$ has infinite order in the connected real Lie group $E(\mathbb{R})^\circ \cong \mathbb{R}/\mathbb{Z}$, the subgroup $\mathbb{Z} P_1$ is dense in $E(\mathbb{R})^\circ$. Since $x(Q) \to +\infty$ as $Q \to O$ in $E(\mathbb{R})^\circ$, there exists $k \in \mathbb{Z}_{\ge 1}$ such that $Q_1 := k P_1 = M (k P_0)$ satisfies $x(Q_1) \ge |z|$ (and $x(Q_1) > 0$). Write $x(Q_1) = a_1 / d_1^2$, $y(Q_1) = b_1 / d_1^3$ in lowest terms ($d_1 \ge 1$). Set
$$m_z := \begin{cases} z & \text{if } z \neq 0, \\ d_1 & \text{if } z = 0, \end{cases}$$
and define $Q_2 := m_z Q_1 = M (m_z k P_0) \in M E(\mathbb{Q}) \setminus \{O\}$ (nonzero since $m_z \neq 0$ and $M E(\mathbb{Q})$ is torsion-free). Write $x(Q_2) = a_2 / d_2^2$, $y(Q_2) = b_2 / d_2^3$ in lowest terms ($d_2 \ge 1$).

Choose integer projective lifts $(X'_1, Y'_1, Z'_1), (X'_2, Y'_2, Z'_2) \in \mathbb{Z}^3$ of $k P_0$ and $m_z k P_0$. Then (1) holds, and $\Psi_j, \Omega_j \in \mathbb{Z} \setminus \{0\}$, so $\Psi_j^2 - 1, \Omega_j^2 - 1 \in \mathbb{Z}_{\ge 0}$ are sums of $4$ squares in $\mathbb{Z}$ by **Lagrange's four-square theorem**, giving (2) in $\mathbb{Z}$. Likewise, since $x(Q_1) \ge |z|$, both $\Phi_1 \Psi_1 \pm z \Psi_1^2 = \Psi_1^2 (x(Q_1) \pm z) \in \mathbb{Z}_{\ge 0}$ are sums of $4$ squares in $\mathbb{Z}$, giving (3) in $\mathbb{Z}$.

For (4), set $A_1 := a_1$, $D_1 := d_1^2$, and for $j \in \{1, 2\}$ let $g_j := \gcd(a_j, b_j) \ge 1$ and set $T_j := -a_j d_j / g_j$, $S_j := b_j / g_j \in \mathbb{Z}$. Since $\gcd(a_1, d_1^2) = 1$ and $\gcd(T_j, S_j) = 1$ (as $\gcd(d_j, b_j) = 1$), Bézout's identity over $\mathbb{Z}$ supplies $U_1, V_1, U'_j, V'_j \in \mathbb{Z}$.

To verify $P_1 S_2 + P_2 D_1 = 1$ and (5) in $\mathbb{Z}$, let $q$ be any prime dividing $d_1$, and put $e_q := v_q(d_1) \ge 1$. Then $v_q(x(Q_1)) = -2 e_q \le -2$, so $Q_1$ lies in the kernel of reduction $E_1(\mathbb{Q}_q) = \{O\} \cup \{(x, y) \in E(\mathbb{Q}_q) : v_q(x) \le -2\}$, which is isomorphic via $(x, y) \mapsto t = -x/y$ to the formal group $\widehat{E}(q \mathbb{Z}_q)$ (Silverman, Ch. VII, Prop. 2.2 — valid for **every** prime $q$, including $q = 2$ and primes of bad reduction, since $A, B \in \mathbb{Z}$). Because the formal group law of $E$ has coefficients in $\mathbb{Z}$, the formal endomorphism $[m_z](T) = m_z T + \sum_{r=2}^\infty c_r T^r \in \mathbb{Z}[[T]]$ satisfies
$$t(Q_2) = [m_z]\bigl(t(Q_1)\bigr) \equiv m_z \cdot t(Q_1) \pmod{q^{2 e_q} \mathbb{Z}_q}$$
(as $v_q(t(Q_1)) = v_q(-a_1 d_1 / b_1) = e_q$). In particular:
- $v_q(d_2) = v_q(t(Q_2)) \ge e_q = v_q(d_1)$ for every $q \mid d_1$, so $d_1 \mid d_2$. Since $\gcd(b_2, d_2) = 1$ and $S_2 \mid b_2$, we obtain $\gcd(S_2, D_1) = 1$, so Bézout's identity over $\mathbb{Z}$ gives $P_1, P_2 \in \mathbb{Z}$ with $P_1 S_2 + P_2 D_1 = 1$.
- If $z \neq 0$, then $m_z = z$, so $v_q(t(Q_2) - z t(Q_1)) \ge 2 e_q$; if $z = 0$, then $m_z = d_1$, so $v_q(m_z t(Q_1)) = e_q + e_q = 2 e_q$, again giving $v_q(t(Q_2) - 0 \cdot t(Q_1)) = v_q(t(Q_2)) \ge 2 e_q$.
- Since $v_q(S_1) = v_q(S_2) = 0$ (as $S_1 \mid b_1, S_2 \mid b_2$), we get
  $$v_q(T_2 S_1 - z S_2 T_1) = v_q(S_1 S_2) + v_q\bigl(t(Q_2) - z t(Q_1)\bigr) \ge 2 e_q = v_q(d_1^2)$$
  for every $q \mid d_1$. Thus $D_1 = d_1^2$ divides $T_2 S_1 - z S_2 T_1$ in $\mathbb{Z}$, yielding $W \in \mathbb{Z}$. Hence $z \in \Phi_{E, M}(\mathbb{Z})$.

**Step 5: Verification of $\Phi_{E, M}(\mathcal{O}_K) \subseteq \mathbb{Z}$ (Soundness in $\mathcal{O}_K$).**
Suppose $z \in \mathcal{O}_K$ satisfies $\Phi_{E, M}(z)$ with witnesses in $\mathcal{O}_K$. Because $K$ is **totally real**, every square $\sigma(u)^2$ is nonnegative at every real embedding $\sigma \colon K \hookrightarrow \mathbb{R}$.
1. Equations (2) force $\sigma(\Psi_j)^2 \ge 1$ and $\sigma(\Omega_j)^2 \ge 1$, so $\Psi_j, \Omega_j \neq 0$ ($j = 1, 2$). By Step 2, $Z'_j \neq 0$, $Q'_j := (X'_j/Z'_j, Y'_j/Z'_j) \in E(K)$, and $Q_j := M Q'_j = (\Phi_j/\Psi_j, \Omega_j/\Psi_j) \in M E(K) \setminus \{O\} \subseteq E(\mathbb{Q}) \setminus \{O\}$. Write $x(Q_j) = a_j / d_j^2$, $y(Q_j) = b_j / d_j^3$ in lowest terms ($d_j \ge 1$), and $g_j := \gcd(a_j, b_j)$.
2. By (3.1), $|x(Q_1)| < d_1 / 2$. Dividing equations (3) by $\sigma(\Psi_1)^2 > 0$ at every real embedding $\sigma \colon K \hookrightarrow \mathbb{R}$ gives
   $$|\sigma(z)| \le x(Q_1) < \frac{d_1}{2} \qquad \forall \sigma \colon K \hookrightarrow \mathbb{R}. \tag{3.2}$$
3. From $A_1 \Psi_1 = D_1 \Phi_1$ and $U_1 A_1 + V_1 D_1 = 1$, we have $D_1 \neq 0$ (otherwise $A_1 = 0$, contradicting $U_1 A_1 + V_1 D_1 = 1$), $A_1 / D_1 = a_1 / d_1^2$, and $(A_1) + (D_1) = \mathcal{O}_K$. Since $\gcd(a_1, d_1^2) = 1$, unique factorization of ideals in the Dedekind domain $\mathcal{O}_K$ forces $(D_1) = (d_1^2)$.
4. Likewise, from $T_j \Omega_j = -S_j \Phi_j$ and $U'_j T_j + V'_j S_j = 1$, we have $S_j \neq 0$, $T_j / S_j = (-a_j d_j / g_j) / (b_j / g_j)$ in lowest terms, and $(T_j) + (S_j) = \mathcal{O}_K$; hence there exist units $\varepsilon_1, \varepsilon_2 \in \mathcal{O}_K^\times$ such that
   $$T_j = \varepsilon_j \cdot \frac{-a_j d_j}{g_j}, \qquad S_j = \varepsilon_j \cdot \frac{b_j}{g_j} \qquad (j \in \{1, 2\}).$$
5. From $P_1 S_2 + P_2 D_1 = 1$ and $(D_1) = (d_1^2)$, we have $(b_2 / g_2) \mathcal{O}_K + d_1^2 \mathcal{O}_K = \mathcal{O}_K$, so $\gcd(b_2 / g_2, d_1) = 1$. Since $\gcd(a_1, d_1) = 1$, we also have $\gcd(a_1 / g_1, d_1) = 1$.
6. Dividing (5) ($T_2 S_1 - z S_2 T_1 \in d_1^2 \mathcal{O}_K$) by the unit $\varepsilon_1 \varepsilon_2 \in \mathcal{O}_K^\times$ gives
   $$\frac{-a_2 d_2 b_1}{g_1 g_2} + z \cdot \frac{a_1 b_2}{g_1 g_2} \cdot d_1 \in d_1^2 \mathcal{O}_K.$$
   Hence $d_1$ divides the rational integer $\frac{-a_2 d_2 b_1}{g_1 g_2}$ in $\mathcal{O}_K$, and therefore in $\mathbb{Z}$. Dividing through by $d_1$ yields
   $$m_1 + z \cdot m_2 \in d_1 \mathcal{O}_K, \qquad m_1 := \frac{-a_2 d_2 b_1}{g_1 g_2 d_1} \in \mathbb{Z}, \quad m_2 := \frac{a_1 b_2}{g_1 g_2} \in \mathbb{Z}.$$
   Because $\gcd(m_2, d_1) = 1$, there exists a unique integer $c \in (-d_1 / 2, d_1 / 2]$ with $m_1 + c m_2 \equiv 0 \pmod{d_1}$; multiplying $m_1 + z m_2 \in d_1 \mathcal{O}_K$ by an integer inverse of $m_2$ modulo $d_1$ gives $z - c \in d_1 \mathcal{O}_K$.
7. Put $\beta := (z - c) / d_1 \in \mathcal{O}_K$. By (3.2) and $|c| \le d_1 / 2$, for **every** real embedding $\sigma \colon K \hookrightarrow \mathbb{R}$,
   $$|\sigma(\beta)| = \frac{|\sigma(z) - c|}{d_1} \le \frac{|\sigma(z)| + |c|}{d_1} < \frac{d_1 / 2 + d_1 / 2}{d_1} = 1.$$
   Therefore $|N_{K/\mathbb{Q}}(\beta)| = \prod_{\sigma} |\sigma(\beta)| < 1$. Since $N_{K/\mathbb{Q}}(\beta) \in \mathbb{Z}$, we conclude $N_{K/\mathbb{Q}}(\beta) = 0$, so $\beta = 0$ and $z = c \in \mathbb{Z}$. $\blacksquare$

---

### 3.2 Parameter-Free Completeness of Incomparable Order Products and Cuspidal Hecke Algebras

**Corollary 3.2 (Unconditional Parameter-Free Completeness for Order Products and Multi-Orbit Integral Hecke Algebras) `[PROVED-MOD-CITED]`.**
1. *(Arbitrary Mixed Products with a Single Real Quadratic or Rank-Stable Totally Real Factor)* Let $K_1$ be **any** real quadratic number field $\mathbb{Q}(\sqrt{D})$ ($D > 0$ squarefree) — or, more generally, any totally real number field admitting an elliptic curve $E/\mathbb{Q}$ with $\operatorname{rank} E(K_1) = \operatorname{rank} E(\mathbb{Q}) \ge 1$. Let $R_2, \dots, R_r$ ($r \ge 1$) be **arbitrary** commutative unital rings of characteristic $0$ (including rings of integers of arbitrary number fields, $\mathbb{Z}_p$, $\mathbb{Q}_p$, $\mathbb{R}$, $\mathbb{C}$), and let $A \subseteq \mathcal{O}_{K_1} \times \prod_{i=2}^r R_i$ be **any** unital subring. Then $\mathrm{H10}_{\mathbb{Z}}(A)$ is **$\Sigma^0_1$-hard**.
   In particular, for **every** finite tuple of number fields $K_1, \dots, K_r$ containing at least one real quadratic (or rank-stable totally real) factor, and **every** order $\mathcal{O} \subseteq \prod_{i=1}^r \mathcal{O}_{K_i}$ (for instance $\mathbb{Z}[\sqrt{2}] \times \mathbb{Z}[\sqrt{3}]$), both
   $$\mathrm{H10}_{\mathbb{Z}}\!\left(\prod_{i=1}^r \mathcal{O}_{K_i}\right) \qquad \text{and} \qquad \mathrm{H10}_{\mathbb{Z}}(\mathcal{O})$$
   are **exact $\Sigma^0_1$-complete**.
2. *(Multi-Orbit Integral Cuspidal Hecke Algebras Without Rational Newforms)* For every $N \ge 1$ and even $k \ge 2$ such that $S_k^{\mathrm{new}}(\Gamma_0(N))$ contains at least one Galois orbit of newforms whose totally real coefficient field $K_f$ is real quadratic (or admits a rank-stable $E/\mathbb{Q}$), the **parameter-free** problem
   $$\mathrm{H10}_{\mathbb{Z}}\bigl(\mathbb{T}_k^{\mathrm{new}}(\Gamma_0(N))\bigr)$$
   is **exact $\Sigma^0_1$-complete** (even when there is **no** $\mathbb{Q}$-rational eigenform and **no** minimal coefficient field).

*Proof.*
By **Koymans–Pagano** (2024, *Hilbert's tenth problem via additive combinatorics*, arXiv:2412.01768), every quadratic extension $K_1/\mathbb{Q}$ (in particular every real quadratic field $\mathbb{Q}(\sqrt{D})$) admits an elliptic curve $E/\mathbb{Q}$ with $\operatorname{rank} E(K_1) = \operatorname{rank} E(\mathbb{Q}) \ge 1$. By Theorem 3.1, $\mathcal{O}_{K_1}$ admits a parameter-free $\mathbb{Z}$-witnessed existential definition $\Phi_{E, M}(z)$ of $\mathbb{Z}$.

(1) Since $\mathbb{Z} \hookrightarrow A \hookrightarrow \mathcal{O}_{K_1} \times \prod_{i=2}^r R_i$, we have $\mathbb{Z} \subseteq \Phi_{E, M}(\mathbb{Z}) \subseteq \Phi_{E, M}(A)$ and $\Phi_{E, M}(\mathcal{O}_{K_1}) = \mathbb{Z}$. By the Single-Factor $\mathbb{Z}$-Witnessed Completeness Criterion (companion work, Theorem 3.1(3)), $\mathrm{H10}_{\mathbb{Z}}(A)$ is $\Sigma^0_1$-hard. For $\prod_{i=1}^r \mathcal{O}_{K_i}$ and any order $\mathcal{O}$ therein, computability of the finite-rank free $\mathbb{Z}$-module gives $\Sigma^0_1$-membership, hence exact $\Sigma^0_1$-completeness.

(2) Since $\mathbb{T}_k^{\mathrm{new}}(\Gamma_0(N))$ is a finite-rank free $\mathbb{Z}$-module embedding as a unital subring of $\prod_{i=1}^r \mathcal{O}_{K_{f_i}}$ where each $K_{f_i}$ is totally real, (1) applies directly. $\blacksquare$

**Open Problem 3.3 (Higher-Degree Totally Real Factors and Field-Level Products $\prod_{i=1}^r K_i$) `[OPEN]`.**
1. *(Rank Stability for Arbitrary Totally Real $K/\mathbb{Q}$)* Does every totally real number field $K$ of degree $\ge 3$ admit an elliptic curve $E/\mathbb{Q}$ with $\operatorname{rank} E(K) = \operatorname{rank} E(\mathbb{Q}) \ge 1$? By Theorem 3.1, a positive answer immediately yields parameter-free exact $\Sigma^0_1$-completeness of $\mathrm{H10}_{\mathbb{Z}}(\mathbb{T}_k^{\mathrm{new}}(\Gamma_0(N)))$ for **all** $(N, k)$ with $S_k^{\mathrm{new}}(\Gamma_0(N)) \neq 0$, and of $\mathrm{H10}_{\mathbb{Z}}(\prod_{i=1}^r \mathcal{O}_{K_i})$ whenever at least one $K_i$ is totally real.
2. *(Field-Level Incomparable Products)* Does $\mathbb{Q}(\sqrt{2})$ admit a **$\mathbb{Q}$-witnessed** parameter-free existential definition of $\mathbb{Z}$ (which would extend Corollary 3.2 from $\mathbb{Z}[\sqrt{2}] \times \mathbb{Z}[\sqrt{3}]$ to the field product $\mathbb{Q}(\sqrt{2}) \times \mathbb{Q}(\sqrt{3})$)?

---

## 4. Master Summary Table

| Ring / Structure | Parameters / Operators | Complexity | Key Mechanism / Status |
| :--- | :--- | :--- | :--- |
| $\mathcal{E}^\dagger_L$ ($[L:\mathbb{Q}_p] < \infty$, all $p$) | Parameter-free ($\mathbb{Z}$) or $\pi_L$ | **Decidable** | $\mathcal{E}^\dagger_L \cong \mathcal{E}^\dagger_{\mathbb{Q}_p}[X]/(P_L)$ + Anscombe–Dittmann–Jahnke 2024 + Anscombe–Fehm 2016 (Thm. 1.2(1)) |
| $\mathcal{E}^\dagger_L$ ($[L:\mathbb{Q}_p] < \infty$, all $p$) | $T$ (plain ring) | $\ge_m \mathrm{H10}(k_L((T)); T)$ | Parameter-free $\exists$-definition of $\mathcal{O}_{\mathcal{E}^\dagger_L}, \pi_L \mathcal{O}_{\mathcal{E}^\dagger_L}$ (Prop. 1.1, Thm. 1.2(2)) |
| $(\mathcal{E}^\dagger_L, \frac{d}{dT})$ and $(\mathcal{E}^\dagger_L, \frac{d}{dT}, \varphi, \Gamma)$ | $T$ (with or without $\pi_L$) | **Undecidable ($\Sigma^0_1$-hard), $\in \Sigma^1_1$** | 3-equation $\exists$-definition of $\mathbb{Z}$ via $T \frac{dy}{dT} = xy$; boundary-zero-free obstruction vs. $\mathcal{R}_L$ (Thm. 1.3, Prop. 1.4) |
| $(K((T)), \frac{d}{dT})$ vs. $(K[[T]], \frac{d}{dT})$ ($\operatorname{char} K = 0$, $\mathrm{Th}(K)$ dec.) | $T$, $\frac{d}{dT}$ | **$\Sigma^0_1$-hard** vs. **Decidable** | Formal Differential Jump ($T$ invertible in $K((T))$ vs. Denef–Lipshitz 1984 in $K[[T]]$, Thm. 2.1(4)) |
| $(\mathbb{Z}_p[[T]], \varphi, \gamma_u)$ vs. $(L[[T]], \varphi, \gamma_u)$ | $T$, $\varphi$, $\gamma_u$ | $\in \Pi^0_1$ vs. $\in \Sigma^1_1$ (**Open** exact) | Eigenspace dichotomy; $\{p^n\}^c$ $\exists$-def. in $L[[T]]$; $\{(p^n, u^n)\}$ param.-free $\exists$-def. in $L((T))$ (Thm. 2.1) |
| $\mathcal{O}_K$ ($K$ totally real with rank-stable $E/\mathbb{Q}$, incl. all $\mathbb{Q}(\sqrt{D})$) | Parameter-free ($\mathbb{Z}$) | **$\mathbb{Z}$-witnessed $\exists$-def. of $\mathbb{Z}$** | Projective $[M]$ + Bézout + formal group + Siegel + Lagrange 4-squares (Thm. 3.1) |
| $\prod_{i=1}^r \mathcal{O}_{K_i}$, $\mathbb{Z}[\sqrt{2}] \times \mathbb{Z}[\sqrt{3}]$, $\mathbb{T}_k^{\mathrm{new}}(\Gamma_0(N))$ (with a real quad. / rank-stable orbit) | Parameter-free ($\mathbb{Z}$) | **Exact $\Sigma^0_1$-complete** | Single-Factor $\mathbb{Z}$-Witnessed Criterion + Thm. 3.1 + Koymans–Pagano 2024 (Cor. 3.2) |
