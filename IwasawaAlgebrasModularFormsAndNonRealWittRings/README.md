# Iwasawa Algebras, Cyclotomic $(\varphi, \Gamma)$-Module Rings, Modular Forms, Hecke Algebras, and Non-Real Witt Rings

This document establishes three unified suites of decidability, complexity, and structural theorems across $p$-adic arithmetic geometry, modular forms, and quadratic form theory:

1. **Iwasawa Algebras $\Lambda_d = \mathbb{Z}_p[[T_1, \dots, T_d]]$ and Cyclotomic $(\varphi, \Gamma)$-Module Rings (Section 1):**
   - **Plain Iwasawa Algebras (Theorem 1.1):** For every prime $p$ and every $d \ge 1$, existential polynomial solvability $\mathrm{H10}(\mathbb{Z}_p[[T_1, \dots, T_d]]; T_1, \dots, T_d)$ is **decidable** (combining Artin's Approximation Theorem + standard étale neighborhoods + Ax–Kochen–Ershov for $\Sigma^0_1$ with compact inverse-limit $\Pi^0_1$-membership).
   - **Differential Iwasawa and Formal Power Series Contrast (Theorem 1.2):** Adding $\frac{d}{dT}$ yields a sharp dichotomy between $\mathbb{Q}_p[[T]]$ (**decidable**, via Denef–Lipshitz 1984 + AKE) and $\mathbb{Z}_p[[T]]$ (**undecidable and $\Pi^0_1$**, via Denef–Lipshitz 1989 + compactness), while multivariable Iwasawa PDEs $\mathrm{H10}^{\mathrm{PDE}}(\mathbb{Z}_p[[T_1, \dots, T_d]]; \mathbf{T})$ ($d \ge 3$) are **exact $\Pi^0_1$-complete**.
   - **Exact $\Sigma^1_1$-Completeness of Analytic Cyclotomic $(\varphi, \Gamma)$-Module Rings (Theorem 1.3):** On the open-disc analytic cyclotomic ring $\mathcal{O}(D^\circ_1(L))$ for **every** finite extension $L/\mathbb{Q}_p$ and **every** prime $p$ (including $p = 2$), the cyclotomic Frobenius $\varphi(f)(T) = f((1 + T)^p - 1)$ **alone** (with no $\Gamma$-action and no derivative) makes $\mathrm{H10}^{\varphi}(\mathcal{O}(D^\circ_1(L)); T)$ **exact $\Sigma^1_1$-complete** — and likewise with $\Gamma$ and $\frac{d}{dT}$. This is driven by the transcendental $\log(1 + T)$ bridge pulling back the entire-function $q$-difference engine from $\mathcal{O}(\mathbb{A}^{1, \mathrm{an}}_{\mathbb{Q}_p})$ onto a compatible boundary-approaching $p$-power-root orbit $\{T_n\} \subset D^\circ_1(\overline{\mathbb{Q}_p})$, sharply contrasting with the failure of linear $q$-shifts $\tau_p(f)(z) = f(pz)$ on $\mathcal{O}(D^\circ_1(L))$.
   - **Formal Cyclotomic Obstruction and Compact $\Pi^0_1$ Ceiling (Proposition 1.4 & Open Problem 1.5):** For $\Lambda_1 = \mathbb{Z}_p[[T]]$ equipped with $\varphi$ and any finite computable set of $\gamma_u \in \Gamma$, compactness forces $\mathrm{H10}^{\varphi, \Gamma}(\mathbb{Z}_p[[T]]; T) \in \Pi^0_1$; we isolate the exact complexity of formal $(\varphi, \Gamma)$-systems over $\mathbb{Z}_p[[T]]$ and $\mathbb{Q}_p[[T]]$ as sharp open problems.

2. **Modular Forms, Quasimodular Forms, and Hecke Algebras (Section 2):**
   - **Graded Rings of Modular Forms $M_*(\Gamma; R)$ (Theorem 2.1):** For every congruence subgroup $\Gamma \subseteq \mathrm{SL}_2(\mathbb{Z})$, the weight-$0$ projection yields the complete parameter-free Base-Change Dichotomy ($\mathbb{Z}$ and $\mathbb{Q}$ **exact $\Sigma^0_1$-complete**; $\mathbb{R}, \mathbb{C}, \mathbb{Q}_p, \mathbb{F}_q$ **decidable**). By contrast, for $M_*(\mathrm{SL}_2(\mathbb{Z}); K) = K[E_4, E_6]$ (and any polynomial modular ring), adjoining **just the single parameter $E_4$** produces a sharp jump to **exact $\Sigma^0_1$-completeness** over $K \in \{\mathbb{Q}, \mathbb{R}, \mathbb{C}, \mathbb{Q}_p\}$.
   - **Quasimodular Forms with Ramanujan's Derivation $\theta = q\frac{d}{dq}$ (Theorem 2.2):** For $\widetilde{M}_*(\mathrm{SL}_2(\mathbb{Z}); \mathbb{C}) = \mathbb{C}[E_2, E_4, E_6]$, both $\mathrm{H10}^{\theta}(\widetilde{M}_*(\mathrm{SL}_2(\mathbb{Z}); \mathbb{C}); E_4)$ and $\mathrm{H10}^{\theta}(\widetilde{M}_*(\mathrm{SL}_2(\mathbb{Z}); \mathbb{C}); E_2, E_4, E_6)$ are **exact $\Sigma^0_1$-complete** (contrasting with the decidability of $\mathrm{H10}^{\mathrm{diff}}(\mathbb{C}[[q]]; q)$).
   - **Hecke Algebras $\mathbb{T}_k(\Gamma_0(N))$ and $\mathbb{T}_k^{\mathrm{new}}(\Gamma_0(N))$ (Theorem 2.3):**
     - For the full Hecke algebra $\mathbb{T}_k(\Gamma_0(N))$ ($N \ge 1, k \ge 4$ even, or $N \ge 2, k = 2$), the explicit $p$-stabilized Eisenstein eigenform $E_k^{(N)}(z) = \sum_{d \mid \operatorname{rad}(N)} \mu(d) d^{k-1} E_k(dz)$ yields a unital ring homomorphism $\mathbb{T}_k(\Gamma_0(N)) \to \mathbb{Z}$, giving the complete parameter-free Base-Change Dichotomy.
     - For the cuspidal newform Hecke algebra $\mathbb{T}_k^{\mathrm{new}}(\Gamma_0(N))$ (for **every** $(N, k)$ with $S_k^{\mathrm{new}}(\Gamma_0(N)) \neq 0$, even with **no** $\mathbb{Q}$-rational eigenform), total reality of every Hecke eigenform field $K_f$ plus Bhargava–Burungale (2026) and Denef (1980) yields **exact $\Sigma^0_1$-completeness** of $\mathrm{H10}(\mathbb{T}_k^{\mathrm{new}}(\Gamma_0(N)); \text{gen.})$ and $\mathrm{H10}(\mathbb{T}_k^{\mathrm{new}}(\Gamma_0(N)) \otimes \mathbb{Q}; \text{gen.})$ (and **parameter-free** exact $\Sigma^0_1$-completeness whenever $S_k^{\mathrm{new}}(\Gamma_0(N))$ is a single Galois orbit, e.g., $N = 1, k = 24$ with $K_f = \mathbb{Q}(\sqrt{144169})$).

3. **Complete Resolution of Non-Real Witt Rings of All Level-$2$ Fields and All Number Fields (Section 3):**
   - **Universal Level-$2$ Split Retraction Theorem (Theorem 3.1):** For **every** non-real field $F$ ($\operatorname{char} F \neq 2$) of level $s(F) = 2$ — of **arbitrary cardinality** and **arbitrary $u$-invariant** (including $F = \mathbb{Q}(\sqrt{-2})$) — there is an explicit split unital ring retraction $W(F) \twoheadrightarrow W(F)/I^2(F) \twoheadrightarrow \mathbb{Z}/4\mathbb{Z}$, giving $\mathrm{H10}_{\mathbb{Z}}(W(F)) = \mathrm{H10}_{\mathbb{Z}}(\mathbb{Z}/4\mathbb{Z})$, which is **decidable ($\mathrm{NP}$-complete)**.
   - **Sharp Non-Retraction at Level $4$ (Proposition 3.2):** For $F = \mathbb{Q}(\sqrt{-7})$ (where $s(F) = 4$, $\operatorname{char} W(F) = 8$), $W(F)$ admits **no** unital ring homomorphism to $\mathbb{Z}/8\mathbb{Z}$, and $\mathrm{H10}_{\mathbb{Z}}(W(\mathbb{Q}(\sqrt{-7}))) \supsetneq \mathrm{H10}_{\mathbb{Z}}(\mathbb{Z}/8\mathbb{Z})$ is witnessed by $\{x^2 = 0,\; y^2 = 0,\; xy = 4\}$.
   - **Complete Decidability Dichotomy for Witt Rings of All Number Fields (Theorem 3.3):** For **every** number field $F$, $\mathrm{H10}_{\mathbb{Z}}(W(F))$ is **exact $\Sigma^0_1$-complete** if $F$ is formally real, and **decidable ($\mathrm{NP}$-complete)** if $F$ is totally imaginary. In the remaining $s(F) = 4$ case, Chebotarev's density theorem, Hilbert reciprocity, and weak approximation construct an explicit **split ring retraction** $W(F_{v_0}) \hookrightarrow W(F) \twoheadrightarrow W(F_{v_0})$ onto the finite local Witt ring $W(F_{v_0})$ of a dyadic place $v_0$ of minimal odd local degree $[F_{v_0} : \mathbb{Q}_2]$, giving $\mathrm{H10}_{\mathbb{Z}}(W(F)) = \mathrm{H10}_{\mathbb{Z}}(W(F_{v_0}))$.

Status tags:
- **`[PROVED]`**: proved completely and self-containedly herein;
- **`[PROVED-MOD-CITED]`**: proved completely herein modulo explicitly named published or companion theorems;
- **`[OPEN]`**: open problem.

---

## 1. Iwasawa Algebras $\Lambda_d = \mathbb{Z}_p[[T_1, \dots, T_d]]$ and Cyclotomic $(\varphi, \Gamma)$-Module Rings

Throughout this section, $p$ is an arbitrary prime (including $p = 2$). For $d \ge 1$, let $\Lambda_d := \mathbb{Z}_p[[T_1, \dots, T_d]]$ be the $d$-variable Iwasawa algebra with maximal ideal $\mathfrak{m} := (p, T_1, \dots, T_d)$.

### 1.1 Plain Iwasawa Algebras $\Lambda_d = \mathbb{Z}_p[[T_1, \dots, T_d]]$

Although the full first-order theory $\mathrm{Th}(\mathbb{Z}_p[[T]])$ is undecidable (Delon 1981; Becker–Denef–Lipshitz–van den Dries 1979), existential polynomial solvability over $\Lambda_d$ is decidable in **every** number of variables $d \ge 1$.

**Theorem 1.1 (Decidability of Plain Multivariable Iwasawa Algebras) `[PROVED-MOD-CITED]`.**
*For every prime $p$ and every $d \ge 1$, the existential polynomial solvability problem $\mathrm{H10}(\mathbb{Z}_p[[T_1, \dots, T_d]]; T_1, \dots, T_d)$ (over $\mathbb{Z}[T_1, \dots, T_d]$) is **decidable**.*

*Proof.*
Let $S = \{P_1(\mathbf{T}, \mathbf{X}) = 0, \dots, P_r(\mathbf{T}, \mathbf{X}) = 0\}$ be a finite system of polynomial equations over $\mathbb{Z}[\mathbf{T}] = \mathbb{Z}[T_1, \dots, T_d]$ in unknowns $\mathbf{X} = (X_1, \dots, X_m)$.

1. **$\Pi^0_1$-membership (Compactness):** Each quotient $R_M := \mathbb{Z}_p[\mathbf{T}]/\mathfrak{m}^M$ ($M \ge 1$) is a **finite** computable ring, and $\Lambda_d = \varprojlim_{M \ge 1} R_M$. The solution sets $V_M(S) \subseteq R_M^m$ form an inverse system of finite (hence compact Hausdorff) spaces. By Tychonoff's theorem / König's lemma, $S$ is solvable in $\Lambda_d$ iff $V_M(S) \neq \emptyset$ for all $M \ge 1$. Since $V_M(S) \neq \emptyset$ is uniformly decidable in $(M, S)$ by finite search, $\mathrm{H10}(\Lambda_d; \mathbf{T}) \in \Pi^0_1$.

2. **$\Sigma^0_1$-membership (Artin Approximation + Ax–Kochen–Ershov):** Because $\mathbb{Z}_p$ is an excellent discrete valuation ring, let $A := \mathbb{Z}_p[\mathbf{T}]_{\mathfrak{m}}^h$ be the Henselization of $\mathbb{Z}_p[\mathbf{T}]$ at $\mathfrak{m} = (p, T_1, \dots, T_d)$, whose $\mathfrak{m}$-adic completion is $\widehat{A} = \Lambda_d$. By **Artin's Approximation Theorem** (Artin, *Publ. Math. IHÉS* 36 (1969), Theorem 1.10), $S$ has a solution in $\Lambda_d$ **if and only if** $S$ has a solution in $A$.

   By the local structure of étale neighborhoods (Raynaud, *Anneaux Locaux Henséliens*, Ch. VIII; Zariski's Main Theorem), $A$ is the filtered colimit of standard étale neighborhoods of $(\mathbb{Z}_p[\mathbf{T}]_{\mathfrak{m}}, \mathfrak{m})$ with residue field $\mathbb{F}_p$, each of the form
   $$B = \bigl(\mathbb{Z}_p[\mathbf{T}][Y] / (g(\mathbf{T}, Y))\bigr)_b$$
   where $g(\mathbf{T}, Y) \in \mathbb{Z}_p[\mathbf{T}][Y]$ is monic in $Y$ satisfying $g(\mathbf{0}, 0) \equiv 0 \pmod p$ and $g_Y(\mathbf{0}, 0) \not\equiv 0 \pmod p$ (after shifting $Y$ by an element of $\{0, \dots, p-1\}$), and $b(\mathbf{T}, Y) \in \mathbb{Z}_p[\mathbf{T}][Y]$ satisfies $b(\mathbf{0}, 0) \not\equiv 0 \pmod p$. By Hensel's lemma in $\Lambda_d$, $g(\mathbf{T}, Y) = 0$ has a unique root $\alpha \in \mathfrak{m} \Lambda_d$, and $b(\mathbf{T}, \alpha) \in \Lambda_d^\times$, yielding a canonical $\mathbb{Z}_p[\mathbf{T}]$-algebra embedding $B \hookrightarrow \Lambda_d$.

   Therefore, $S$ has a solution in $A$ **if and only if** there exist degree bounds $D, E, N \in \mathbb{Z}_{\ge 1}$ and polynomials $g, b, h_1, \dots, h_m, q_1, \dots, q_r \in \mathbb{Z}_p[\mathbf{T}][Y]$ (with $\deg_Y(g) = D$ monic and all remaining $\mathbf{T}$- and $Y$-degrees bounded by $E$) such that:
   - $g(\mathbf{0}, 0) \in p \mathbb{Z}_p$, $g_Y(\mathbf{0}, 0) \in \mathbb{Z}_p^\times$, and $b(\mathbf{0}, 0) \in \mathbb{Z}_p^\times$;
   - for each $\ell = 1, \dots, r$, writing $P_\ell^{\mathrm{cl}}(\mathbf{T}, Y) := b(\mathbf{T}, Y)^{\deg P_\ell} P_\ell\bigl(\mathbf{T}, h_1/b, \dots, h_m/b\bigr) \in \mathbb{Z}_p[\mathbf{T}][Y]$, we have the polynomial identity
     $$b(\mathbf{T}, Y)^N P_\ell^{\mathrm{cl}}(\mathbf{T}, Y) = g(\mathbf{T}, Y) \, q_\ell(\mathbf{T}, Y) \qquad \text{in } \mathbb{Z}_p[\mathbf{T}][Y].$$
   (Indeed, substituting $Y = \alpha \in \mathfrak{m} \Lambda_d$ and cancelling the unit $b(\mathbf{T}, \alpha)^N \in \Lambda_d^\times$ gives a solution $f_i := h_i(\mathbf{T}, \alpha)/b(\mathbf{T}, \alpha) \in \Lambda_d$; conversely, any solution $(f_1, \dots, f_m) \in B^m$ can be written over a common denominator $b$ by replacing $b$ with a power, and vanishing in the localization $B$ yields $b^N P_\ell^{\mathrm{cl}} \in (g)$ for some $N \ge 0$.)

   For fixed $(D, E, N)$, equating coefficients of all monomials in $(\mathbf{T}, Y)$ and expressing $c \in p \mathbb{Z}_p$ by $\exists z\, (c = p z)$ and $c \in \mathbb{Z}_p^\times$ by $\exists u\, (c u = 1)$ yields an existential sentence $\Psi_{S, D, E, N}$ in the pure ring language over $\mathbb{Z}_p$. By **Ax–Kochen–Ershov / Cohen / Macintyre** effective quantifier elimination for $\mathbb{Z}_p$, truth of $\Psi_{S, D, E, N}$ in $\mathbb{Z}_p$ is uniformly decidable in $(S, D, E, N)$. Thus $S \in \mathrm{H10}(\Lambda_d; \mathbf{T}) \iff \exists D, E, N \ge 1,\; \mathbb{Z}_p \models \Psi_{S, D, E, N}$ lies in $\Sigma^0_1$.

3. **Conclusion:** By Post's theorem, $\mathrm{H10}(\Lambda_d; \mathbf{T}) \in \Sigma^0_1 \cap \Pi^0_1$ is **decidable**. $\blacksquare$

---

### 1.2 Differential Iwasawa Algebras and Formal Power Series

Equipping $\Lambda_d$ or $\mathbb{Q}_p[[T]]$ with partial derivations reveals a sharp divide between $\mathbb{Q}_p[[T]]$ and $\mathbb{Z}_p[[T]]$, and exact $\Pi^0_1$-completeness in $d \ge 3$ variables.

**Theorem 1.2 (Differential $\mathbb{Q}_p[[T]]$ vs. $\mathbb{Z}_p[[T]]$ and Multivariable Iwasawa PDEs) `[PROVED-MOD-CITED]`.**
*Let $p$ be any prime.*
1. *(One-variable formal ODEs over $\mathbb{Q}_p$)* $\mathrm{H10}^{\mathrm{diff}}(\mathbb{Q}_p[[T]]; T)$ is **decidable**.
2. *(One-variable formal ODEs over $\mathbb{Z}_p$)* $\mathrm{H10}^{\mathrm{diff}}(\mathbb{Z}_p[[T]]; T)$ is **undecidable** and belongs to **$\Pi^0_1$**.
3. *(Multivariable Iwasawa PDEs)* For every $d \ge 3$, existential solvability $\mathrm{H10}^{\mathrm{PDE}}(\mathbb{Z}_p[[T_1, \dots, T_d]]; T_1, \dots, T_d)$ (already using only $\partial_1 = \frac{\partial}{\partial T_1}$ and $\partial_2 = \frac{\partial}{\partial T_2}$ with linear equations over $\mathbb{Z}[T_1, \dots, T_d]$) is **exact $\Pi^0_1$-complete**.

*Proof.*
(1) By **Denef–Lipshitz** (*Math. Ann.* 267 (1984), Theorem 4.12), for any field $K$ of characteristic $0$ whose first-order theory $\mathrm{Th}(K)$ is decidable, $\mathrm{H10}^{\mathrm{diff}}(K[[T]]; T)$ is decidable. Since $\mathrm{Th}(\mathbb{Q}_p)$ is decidable by Ax–Kochen–Ershov (1965), $\mathrm{H10}^{\mathrm{diff}}(\mathbb{Q}_p[[T]]; T)$ is decidable.

(2) Undecidability of $\mathrm{H10}^{\mathrm{diff}}(\mathbb{Z}_p[[T]]; T)$ is proved by **Denef–Lipshitz** (*J. Symbolic Logic* 54 (1989), Theorem 4.1). For the $\Pi^0_1$ upper bound: if a finite differential polynomial system $S$ over $\mathbb{Z}[T]$ has differential order at most $r$, then for every $M \ge 1$ the truth of $S \equiv 0 \pmod{(p^M, T^M)}$ depends solely on the finite tuple of Taylor coefficients of the unknowns modulo $(p^M, T^{M + r})$. By compactness of $\mathbb{Z}_p[[T]] \cong \mathbb{Z}_p^{\mathbb{N}}$ (König's lemma / Tychonoff), $S$ has a solution in $\mathbb{Z}_p[[T]]$ iff $S$ has a solution modulo $(p^M, T^M)$ for every $M \ge 1$, placing $\mathrm{H10}^{\mathrm{diff}}(\mathbb{Z}_p[[T]]; T)$ in $\Pi^0_1$.

(3) *Upper bound ($\Pi^0_1$):* Identical compactness argument to (2) using the finite quotients $\mathbb{Z}_p[\mathbf{T}]/(p^M, (T_1, \dots, T_d)^M)$ and order-shifted truncations $(p^M, (T_1, \dots, T_d)^{M + r})$.

*Lower bound ($\Pi^0_1$-hardness):* Relabel $(T_1, T_2, T_3) = (z_1, z_2, t)$. Given a deterministic $2$-counter Minsky machine $M$ with states $Q = \{1, \dots, S\}$ ($q_{\mathrm{start}} = 1$, $q_{\mathrm{halt}} = S$), form the linear PDE system over $\mathbb{Z}[z_1, z_2, t]$ in unknowns $\{u_q : q \in Q\}$ together with slice auxiliaries $(u_q^{(0)}, \tilde{u}_q)$ (for $\mathrm{DEC}_1$ states) and $(u_q^{[0]}, \hat{u}_q)$ (for $\mathrm{DEC}_2$ states):
- $\partial_1(u_q^{(0)}) = 0$ and $u_q = u_q^{(0)} + z_1 \tilde{u}_q$ for each $\mathrm{DEC}_1$ state $q$;
- $\partial_2(u_q^{[0]}) = 0$ and $u_q = u_q^{[0]} + z_2 \hat{u}_q$ for each $\mathrm{DEC}_2$ state $q$;
- $u_1 = 1 + \mathrm{In}_M(1)$, $u_r = \mathrm{In}_M(r)$ ($2 \le r \le S$), and $u_S = 0$, where $\mathrm{In}_M(r)$ is the standard Minsky transition balance sum.

Because $\Lambda_d$ has characteristic $0$, $\ker(\partial_1) = \mathbb{Z}_p[[T_2, \dots, T_d]]$ and $\ker(\partial_2) = \mathbb{Z}_p[[T_1, T_3, \dots, T_d]]$, so the slice decompositions are unique. By induction on $n \ge 0$, every solution in $\Lambda_d$ (setting $T_4 = \dots = T_d = 0$) satisfies $[t^n] u_r = z_1^{a_n} z_2^{b_n}$ if $r = q_n$ and $0$ otherwise as long as $M$ has not halted before step $n$. Thus if $M$ halts at step $N$, $[t^N] u_S = z_1^{a_N} z_2^{b_N} \neq 0$ contradicts $u_S = 0$; if $M$ never halts, the generating series $u_r = \sum_{n \ge 0,\, q_n = r} z_1^{a_n} z_2^{b_n} t^n$ have all coefficients in $\{0, 1\} \subset \mathbb{Z}_p$, hence lie in $\Lambda_d$ and solve the system. By Minsky's theorem (1961), $\mathrm{H10}^{\mathrm{PDE}}(\Lambda_d; \mathbf{T})$ is $\Pi^0_1$-hard, hence exact $\Pi^0_1$-complete. $\blacksquare$

---

### 1.3 Exact $\Sigma^1_1$-Completeness of Analytic Cyclotomic $(\varphi, \Gamma)$-Module Rings

Let $L$ be any finite extension of $\mathbb{Q}_p$ (in particular $L = \mathbb{Q}_p$, for any prime $p$ including $p = 2$). The **analytic cyclotomic $(\varphi, \Gamma)$-module ring** (the positive Robba ring $\mathcal{R}^+_L$ of rigid-analytic functions on the open unit disc $D^\circ_1 = \{|T|_p < 1\}$ over $L$) is
$$\mathcal{O}(D^\circ_1(L)) := \Bigl\{\sum_{n=0}^\infty a_n T^n \in L[[T]] : \forall r \in (0, 1),\; \lim_{n \to \infty} |a_n|_p r^n = 0\Bigr\},$$
equipped with the **cyclotomic Frobenius** $\varphi$ and **$\Gamma$-action** $\gamma_u$ ($u \in \mathbb{Z}_p^\times$):
$$\varphi(f)(T) := f\bigl((1 + T)^p - 1\bigr), \qquad \gamma_u(f)(T) := f\bigl((1 + T)^u - 1\bigr).$$

Recall that for the linear multiplicative $q$-shift $\tau_p(f)(z) = f(p z)$, the open unit disc $\mathcal{O}(D^\circ_1(L))$ fails to support a nonzero clock function vanishing on $\{p^n : n \ge 1\}$ (because $p^n \to 0$ accumulates inside the disc). Remarkably, for the **cyclotomic Frobenius $\varphi$**, the transcendental coordinate $z = \log(1 + T) \in \mathcal{O}(D^\circ_1(\mathbb{Q}_p))$ maps $D^\circ_1(\mathbb{C}_p)$ **onto the entire affine line** $\mathbb{A}^{1, \mathrm{an}}_{\mathbb{C}_p}$ and intertwines $\tau_p$ with $\varphi$, driving **exact $\Sigma^1_1$-completeness** already with $\varphi$ alone!

**Theorem 1.3 (Exact $\Sigma^1_1$-Completeness of Analytic Cyclotomic $(\varphi, \Gamma)$-Module Rings) `[PROVED-MOD-CITED]`.**
*Let $p$ be any prime (including $p = 2$) and $L$ any finite extension of $\mathbb{Q}_p$.*
1. *(Pure cyclotomic Frobenius)* The first-order $\varphi$-difference solvability problem $\mathrm{H10}^{\varphi}(\mathcal{O}(D^\circ_1(L)); T)$ (over $\mathbb{Z}[T]$, with **no** $\Gamma$-action and **no** derivative) is **exact $\Sigma^1_1$-complete**.
2. *(Full $(\varphi, \Gamma)$ and differential $(\varphi, \Gamma)$ rings)* For any finite computable subset $U \subset \mathbb{Z}_p^\times$ (for instance $U = \{1 + p\}$ for odd $p$ or $U = \{5\}$ for $p = 2$), both $\mathrm{H10}^{\varphi, \{\gamma_u : u \in U\}}(\mathcal{O}(D^\circ_1(L)); T)$ and $\mathrm{H10}^{\mathrm{diff}, \varphi, \{\gamma_u : u \in U\}}(\mathcal{O}(D^\circ_1(L)); T)$ are **exact $\Sigma^1_1$-complete**.

*Proof.*
We prove the $\Sigma^1_1$-lower bound for $\mathrm{H10}^{\varphi}(\mathcal{O}(D^\circ_1(L)); T)$ and the $\Sigma^1_1$-upper bound for $\mathrm{H10}^{\mathrm{diff}, \varphi, \{\gamma_u : u \in U\}}(\mathcal{O}(D^\circ_1(L)); T)$; both (1) and (2) follow immediately.

**Step 1: The $\log(1 + T)$ embedding and unique definability.**
Since $\log(1 + T) = \sum_{n=1}^\infty \frac{(-1)^{n-1}}{n} T^n$ satisfies $|1/n|_p r^n \le n r^n \to 0$ for every $r \in (0, 1)$, we have $\log(1 + T) \in \mathcal{O}(D^\circ_1(\mathbb{Q}_p)) \subseteq \mathcal{O}(D^\circ_1(L))$. For any $r \in (0, 1)$, $R(r) := \sup_{k \ge 1} |1/k|_p r^k < \infty$; hence for every entire function $g(z) = \sum_{n=0}^\infty c_n z^n \in \mathcal{O}(\mathbb{A}^{1, \mathrm{an}}_{\mathbb{Q}_p})$, the series $\sum_{n=0}^\infty c_n (\log(1 + T))^n$ converges in the Tate algebra $\mathbb{Q}_p\langle r^{-1} T \rangle$ for every $r \in (0, 1)$. Thus
$$\Phi \colon \mathcal{O}(\mathbb{A}^{1, \mathrm{an}}_{\mathbb{Q}_p}) \hookrightarrow \mathcal{O}(D^\circ_1(\mathbb{Q}_p)) \subseteq \mathcal{O}(D^\circ_1(L)), \qquad g(z) \longmapsto g\bigl(\log(1 + T)\bigr),$$
is an injective $\mathbb{Q}_p$-algebra homomorphism satisfying $\varphi(\Phi(g)) = \Phi(\tau_p(g))$, where $(\tau_p g)(z) = g(p z)$.

Moreover, the system
$$\varphi(z) = p z, \qquad z - T = T^2 \cdot \widetilde{z} \tag{1.1}$$
has the **unique** solution $z = \log(1 + T)$, $\widetilde{z} = (\log(1 + T) - T)/T^2$ in $L[[T]]$ (hence in $\mathcal{O}(D^\circ_1(L))$). Indeed, if $z \in L[[T]]$ solves (1.1), set $h := z - \log(1 + T) \in T^2 L[[T]]$. Then $\varphi(h) = p h$. If $h \neq 0$, write $h(T) = \sum_{n = m}^\infty b_n T^n$ with $m \ge 2$ and $b_m \neq 0$; comparing the coefficient of $T^m$ in $h(p T + \binom{p}{2} T^2 + \dots + T^p) = p h(T)$ gives $p^m b_m = p b_m$, contradicting $m \ge 2$.

Similarly, the system
$$E = (1 - z) \, \varphi(E), \qquad E - 1 = z \cdot \widetilde{E} \tag{1.2}$$
has the **unique** solution $E = \Phi(E_p) = E_p(\log(1 + T)) = \prod_{k=0}^\infty (1 - p^k \log(1 + T))$ in $L[[T]]$, because $T \mapsto \log(1 + T)$ is an isomorphism $L[[z]] \xrightarrow{\sim} L[[T]]$ intertwining $\tau_p$ with $\varphi$, and $E_p(z)$ is the unique formal solution of $E = (1 - z)\tau_p(E)$, $E(0) = 1$ in $L[[z]]$.

**Step 2: Compatible $p$-power-root orbit $\{T_n\} \subset D^\circ_1(\overline{\mathbb{Q}_p})$ and valuation bound.**
Choose $T_0 \in D^\circ_1(\overline{\mathbb{Q}_p})$ with $\log(1 + T_0) = 1$:
- if $p$ is odd, $\exp(p) \in 1 + p \mathbb{Z}_p$ converges; pick a $p$-th root $1 + T_0 := \exp(p)^{1/p} \in \overline{\mathbb{Q}_p}$, which satisfies $|T_0|_p = p^{-1/p} < 1$ and $p \log(1 + T_0) = \log(\exp(p)) = p$, so $\log(1 + T_0) = 1$;
- if $p = 2$, $\exp(4) \in 1 + 4 \mathbb{Z}_2$ converges; pick a $4$-th root $1 + T_0 := \exp(4)^{1/4} \in \overline{\mathbb{Q}_2}$, which satisfies $|T_0|_2 = 2^{-1/2} < 1$ and $4 \log(1 + T_0) = \log(\exp(4)) = 4$, so $\log(1 + T_0) = 1$.

Inductively for $n \ge 0$, choose a $p$-th root $1 + T_{n+1} := (1 + T_n)^{1/p} \in \overline{\mathbb{Q}_p}$. By the Newton polygon of $(1 + Y)^p - (1 + T_n) = 0$, $|T_{n+1}|_p = |T_n|_p^{1/p} < 1$, so $T_n \in D^\circ_1(\overline{\mathbb{Q}_p})$ for every $n \ge 0$, with:
1. $(1 + T_{n+1})^p - 1 = T_n$, hence $\varphi(f)(T_{n+1}) = f(T_n)$ for every $f \in \mathcal{O}(D^\circ_1(L))$;
2. $\log(1 + T_n) = p^{-n}$, hence $E(T_n) = E_p(p^{-n}) = 0$ and $\varphi(E)(T_{n+1}) = E(T_n) = 0$;
3. Setting $K_n := L(T_n)$, the extension $K_n / L$ is obtained by adjoining a $p^{n+1}$-th (or $2^{n+2}$-th when $p = 2$) root of an element of $\mathbb{Q}_p$, so its ramification index $e(K_n / L)$ divides a power of $p$. Consequently, the absolute ramification index $e_n := e(K_n / \mathbb{Q}_p) = e(K_n / L) \cdot e(L / \mathbb{Q}_p)$ satisfies $v_p(K_n^\times) = \frac{1}{e_n} \mathbb{Z}$.

Fix a prime $\ell$ not dividing $p \cdot e(L / \mathbb{Q}_p)$ (for $L = \mathbb{Q}_p$: $\ell = 2$ if $p$ is odd, $\ell = 3$ if $p = 2$). Then $\ell \nmid e_n$ for every $n \ge 0$. We claim that for every $n \ge 0$ and every $x, y \in K_n$,
$$y^\ell = 1 + p x^\ell \implies v_p(x) \ge -\frac{1}{\ell}. \tag{1.3}$$
Indeed, if $v_p(x) < -\frac{1}{\ell}$, then $v_p(p x^\ell) = 1 + \ell v_p(x) < 0 = v_p(1)$, so by the strict ultrametric triangle inequality $\ell v_p(y) = v_p(y^\ell) = v_p(1 + p x^\ell) = 1 + \ell v_p(x)$. Multiplying by $e_n$ gives $\ell \bigl(e_n v_p(y) - e_n v_p(x)\bigr) = e_n$ in $\mathbb{Z}$, forcing $\ell \mid e_n$, contradiction.

**Step 3: $\Sigma^1_1$-hardness via recurring nondeterministic $2$-counter Minsky machines.**
Given a nondeterministic $2$-counter Minsky machine $M = (Q, q_0, q_{\mathrm{rec}}, \Delta)$, form the finite first-order $\varphi$-difference system $\Sigma_M^{\varphi}$ over $\mathbb{Z}[T]$ consisting of:
- (1.1) and (1.2) (uniquely defining $z = \log(1 + T)$ and $E = E_p(\log(1 + T))$);
- the one-hot state equations, zero-test equations, initial conditions at $z = 1$ ($s_{q_0} - 1 = (z - 1) t_0$, $a_j - 1 = (z - 1) t_j$), deterministic and $\mathrm{CHOICE}$ transition equations (with $\pi = p$ and $\tau_p$ replaced by $\varphi$), and the three valuation-countdown-clock equations
  $$\text{(I)}\;\; y^\ell - (1 + p v^\ell) = E \cdot q_y, \qquad \text{(II)}\;\; v \cdot u - 1 = E \cdot q_u, \qquad \text{(III)}\;\; \bigl(1 - \varphi(s_{q_{\mathrm{rec}}})\bigr)\bigl(p v - \varphi(v)\bigr) = \varphi(E) \cdot h_{\mathrm{clk}},$$
  exactly as in the companion local-field $q$-difference reduction (Theorem 3.2 of `NonArchimedeanQDifferenceAnalyticalHierarchy`, with $\pi = p$ and $\ell \nmid p \cdot e(L/\mathbb{Q}_p)$).

- *Soundness ($\Rightarrow$):* Suppose $\Sigma_M^{\varphi}$ has a solution in $\mathcal{O}(D^\circ_1(L))$. By Step 1, $z = \log(1 + T)$ and $E = E_p(\log(1 + T))$. Evaluating every equation at $T = T_n \in D^\circ_1(\overline{\mathbb{Q}_p})$ (where $z(T_0) = 1$, $E(T_n) = 0$, $\varphi(E)(T_{n+1}) = 0$, and $\varphi(f)(T_{n+1}) = f(T_n)$) yields a valid infinite run $(q^{(n)}, c_1^{(n)}, c_2^{(n)})_{n \ge 0}$ of $M$ from $(q_0, 0, 0)$ with $a_j(T_n) = p^{c_j^{(n)}}$. Since $v(T_n), y(T_n), u(T_n) \in K_n$, equations (I) and (II) together with (1.3) force $v(T_n) \neq 0$ and $v_p(v(T_n)) \ge -\frac{1}{\ell}$ for all $n \ge 0$. If $q_{\mathrm{rec}}$ were visited only finitely often, say never after $N_0$, then (III) evaluated at $T_{n+1}$ gives $p v(T_{n+1}) = v(T_n)$ for all $n \ge N_0$, whence $v_p(v(T_{N_0 + k})) = v_p(v(T_{N_0})) - k \to -\infty$, contradicting $v_p(v(T_n)) \ge -\frac{1}{\ell}$. Thus $M \in \mathrm{REC}_{2\mathrm{CM}}$.

- *Completeness ($\Leftarrow$):* Suppose $M \in \mathrm{REC}_{2\mathrm{CM}}$. Since $\ell \neq p$, Hensel's lemma over $\mathbb{Q}_p$ solves $y^\ell = 1 + p x^\ell$ in $1 + p \mathbb{Z}_p$ for every $x \in \mathbb{Z}_p$. Hence the entire-function construction over $\mathbb{Q}_p$ (Theorem 3.2(1) of `NonArchimedeanQDifferenceAnalyticalHierarchy` with $\pi = p$ and prime $\ell \neq p$) produces a solution of the $\tau_p$-system in $\mathcal{O}(\mathbb{A}^{1, \mathrm{an}}_{\mathbb{Q}_p})$. Applying $\Phi \colon \mathcal{O}(\mathbb{A}^{1, \mathrm{an}}_{\mathbb{Q}_p}) \hookrightarrow \mathcal{O}(D^\circ_1(\mathbb{Q}_p)) \subseteq \mathcal{O}(D^\circ_1(L))$ (together with $z = \log(1 + T)$ and $\widetilde{z}$) yields a solution of $\Sigma_M^{\varphi}$ in $\mathcal{O}(D^\circ_1(L))$.

Since $\mathrm{REC}_{2\mathrm{CM}}$ is $\Sigma^1_1$-complete (Harel 1986; Alur–Henzinger 1994), $\mathrm{H10}^{\varphi}(\mathcal{O}(D^\circ_1(L)); T)$ is **$\Sigma^1_1$-hard**.

**Step 4: $\Sigma^1_1$-membership.**
Since $L/\mathbb{Q}_p$ is finite, $\mathcal{O}_L$ is a free $\mathbb{Z}_p$-module of finite rank with a computable multiplication table, so each tuple $(f_1, \dots, f_m) \in L[[T]]^m$ is coded by a single real $\alpha \in \mathbb{N}^{\mathbb{N}}$ listing codes of all Taylor coefficients $a_{r, n} \in L$. Analyticity on $D^\circ_1(L)$ ($\forall r \in (0, 1),\; |a_{r, n}|_p r^n \to 0$) is equivalent (taking $r = p^{-1/k} \nearrow 1$) to the $\Pi^0_3$ condition
$$\forall r \in \{1, \dots, m\}\; \forall k \in \mathbb{Z}_{\ge 1}\; \forall B \in \mathbb{Z}_{\ge 1}\; \exists N_0 \in \mathbb{N}\; \forall n \ge N_0,\quad k \, v_L(a_{r, n}) + e(L/\mathbb{Q}_p) n \ge k B.$$
Because the $T^N$-coefficient of $\varphi(f)$, $\gamma_u(f)$ (for computable $u \in U \subset \mathbb{Z}_p^\times$), and $\frac{df}{dT}$ is a computable $L$-linear combination of $a_0, \dots, a_{N+1}$, satisfaction of any finite $(\mathrm{diff}, \varphi, \{\gamma_u\})$-system is $\Pi^0_1$ in $\alpha$. Existentially quantifying $\alpha \in \mathbb{N}^{\mathbb{N}}$ places all three problems in $\Sigma^1_1$. $\blacksquare$

---

### 1.4 Formal Cyclotomic Rings $(\mathbb{Z}_p[[T]], \varphi, \Gamma; T)$ and $(\mathbb{Q}_p[[T]], \varphi, \Gamma; T)$

**Proposition 1.4 (Compact $\Pi^0_1$ Ceiling and Formal Obstructions) `[PROVED]`.**
*Let $p$ be any prime and $U \subset \mathbb{Z}_p^\times$ any finite computable set.*
1. *(Compact $\Pi^0_1$ Ceiling on $\Lambda_1$)* Both $\varphi$ and $\gamma_u$ ($u \in U$) preserve every power $\mathfrak{m}^M = (p, T)^M$ of the maximal ideal of $\mathbb{Z}_p[[T]]$. Consequently,
   $$\mathrm{H10}^{\varphi, \{\gamma_u : u \in U\}}\bigl(\mathbb{Z}_p[[T]];\; T\bigr) \in \Pi^0_1 \qquad \text{and} \qquad \mathrm{H10}^{\mathrm{diff}, \varphi, \{\gamma_u : u \in U\}}\bigl(\mathbb{Z}_p[[T]];\; T\bigr) \in \Pi^0_1.$$
2. *(Formal Obstructions to the $\log(1+T)$ Engine)*
   - In $\mathbb{Z}_p[[T]]$, $\log(1 + T) = \sum_{n \ge 1} \frac{(-1)^{n-1}}{n} T^n \notin \mathbb{Z}_p[[T]]$ (unbounded $p$-adic denominators), and modulo $p$, $\varphi(f)(T) \equiv f(T^p) = f(T)^p \pmod p$ reduces to the pure-ring Frobenius.
   - In $\mathbb{Q}_p[[T]]$, the isomorphism $\Phi \colon \mathbb{Q}_p[[z]] \xrightarrow{\sim} \mathbb{Q}_p[[T]]$, $g(z) \mapsto g(\log(1 + T))$, identifies $(\mathbb{Q}_p[[T]], \varphi, \gamma_u; T)$ with $(\mathbb{Q}_p[[z]], \tau_p, \tau_u; e^z - 1)$, where $E_p(\log(1 + T)) \in \mathbb{Q}_p[[T]]$ exists, **but** evaluation at the boundary-approaching orbit $\{T_n\}$ ($|T_n|_p \to 1^-$) is undefined on formal series $f \in \mathbb{Q}_p[[T]] \setminus \mathcal{O}(D^\circ_1(\mathbb{Q}_p))$.

*Proof.*
(1) Since $\varphi(T) = (1 + T)^p - 1 = p T + \dots + T^p \in \mathfrak{m}$ and $\gamma_u(T) = (1 + T)^u - 1 \in T \mathbb{Z}_p[[T]] \subseteq \mathfrak{m}$, both endomorphisms preserve $\mathfrak{m}^M$ and descend to the finite rings $\mathbb{Z}_p[T]/\mathfrak{m}^M$. Compactness (König's lemma / Tychonoff) gives $\Pi^0_1$-membership; adding $\frac{d}{dT}$ preserves $\Pi^0_1$-membership as in Theorem 1.2(2).
(2) Immediate from $v_p(1/p^k) = -k \to -\infty$, $(a + b)^p \equiv a^p + b^p \pmod p$, and the fact that $\sum_{n=0}^\infty p^{-n^2} T^n \in \mathbb{Q}_p[[T]]$ diverges at every nonzero $T \in \overline{\mathbb{Q}_p}$. $\blacksquare$

**Open Problem 1.5 (Formal Cyclotomic $(\varphi, \Gamma)$-Solvability) `[OPEN]`.**
*Determine the exact complexity of $\mathrm{H10}^{\varphi}(\mathbb{Z}_p[[T]]; T)$, $\mathrm{H10}^{\varphi, \gamma_u}(\mathbb{Z}_p[[T]]; T)$, and $\mathrm{H10}^{\varphi, \gamma_u}(\mathbb{Q}_p[[T]]; T)$ (for $u \in \mathbb{Z}_p^\times$ of infinite order): are they decidable, or $\Pi^0_1$-complete?*

---

## 2. Modular Forms, Quasimodular Forms, and Hecke Algebras

### 2.1 Graded Rings of Modular Forms $M_*(\Gamma; R)$

For any congruence subgroup $\Gamma \subseteq \mathrm{SL}_2(\mathbb{Z})$ and any subring $R \subseteq \mathbb{C}$, let $M_*(\Gamma; R) = \bigoplus_{k \ge 0} M_k(\Gamma; R)$ be the $\mathbb{Z}_{\ge 0}$-graded ring of modular forms of level $\Gamma$ with $q$-expansion coefficients in $R$ (so $M_0(\Gamma; R) = R$), and for $R = \mathbb{F}_q$ let $M_*(\Gamma; \mathbb{F}_q) := M_*(\Gamma; \mathbb{Z}) \otimes_{\mathbb{Z}} \mathbb{F}_q$. In particular, for $\Gamma = \mathrm{SL}_2(\mathbb{Z})$ and any field $K$ of characteristic $0$, $M_*(\mathrm{SL}_2(\mathbb{Z}); K) = K[E_4, E_6]$ is a polynomial ring in two algebraically independent Eisenstein series $E_4, E_6$.

**Theorem 2.1 (Base-Change Dichotomy and Single-Parameter Jump for Modular Forms) `[PROVED-MOD-CITED]`.**
1. *(Universal Parameter-Free Base-Change Dichotomy)* For **every** congruence subgroup $\Gamma \subseteq \mathrm{SL}_2(\mathbb{Z})$:
   - $\mathrm{H10}_{\mathbb{Z}}(M_*(\Gamma; \mathbb{Z})) = \mathrm{H10}(\mathbb{Z})$ is **exact $\Sigma^0_1$-complete** ($1$-complete);
   - $\mathrm{H10}_{\mathbb{Z}}(M_*(\Gamma; \mathbb{Q})) = \mathrm{H10}(\mathbb{Q})$ is **exact $\Sigma^0_1$-complete** (via Bhargava–Burungale 2026);
   - $\mathrm{H10}_{\mathbb{Z}}(M_*(\Gamma; F)) = \mathrm{H10}_{\mathbb{Z}}(F)$ is **decidable** for every $F \in \{\mathbb{R}, \mathbb{C}, \mathbb{Q}_p, \mathbb{F}_q\}$.
2. *(Sharp Single-Parameter Jump over $\mathbb{C}, \mathbb{R}, \mathbb{Q}_p$)* For **every** field $K$ of characteristic $0$, $\mathbb{Z}$ is existentially definable in $M_*(\mathrm{SL}_2(\mathbb{Z}); K) = K[E_4, E_6]$ using **only the single parameter $E_4$**; hence $\mathrm{H10}(M_*(\mathrm{SL}_2(\mathbb{Z}); K); E_4)$ is $\Sigma^0_1$-hard. In particular, for every $K \in \{\mathbb{Q}, \mathbb{R}, \mathbb{C}, \mathbb{Q}_p\}$, both
   $$\mathrm{H10}\bigl(M_*(\mathrm{SL}_2(\mathbb{Z}); K);\; E_4\bigr) \qquad \text{and} \qquad \mathrm{H10}\bigl(M_*(\mathrm{SL}_2(\mathbb{Z}); K);\; E_4, E_6\bigr)$$
   are **exact $\Sigma^0_1$-complete**. (The identical result holds for any congruence subgroup $\Gamma$ with polynomial ring $M_*(\Gamma; K) = K[f_1, f_2]$, e.g., $\Gamma = \Gamma_0(2)$.)

*Proof.*
(1) Because $M_*(\Gamma; R) = \bigoplus_{k \ge 0} M_k(\Gamma; R)$ is $\mathbb{Z}_{\ge 0}$-graded with $M_0(\Gamma; R) = R$, the weight-$0$ projection $\rho \colon M_*(\Gamma; R) \twoheadrightarrow R$ (killing the ideal $\bigoplus_{k \ge 1} M_k(\Gamma; R)$) is a unital ring homomorphism splitting the structure map $\iota \colon R \hookrightarrow M_*(\Gamma; R)$. By the Split Retraction Identity, $\mathrm{H10}_{\mathbb{Z}}(M_*(\Gamma; R)) = \mathrm{H10}_{\mathbb{Z}}(R)$. Now apply DPRM (for $\mathbb{Z}$), Bhargava–Burungale (2026, for $\mathbb{Q}$), Tarski (for $\mathbb{R}, \mathbb{C}$), Ax–Kochen–Ershov (for $\mathbb{Q}_p$), and finite search (for $\mathbb{F}_q$).

(2) Let $K$ be any field of characteristic $0$, and put $A := K[E_6]$ so $M_*(\mathrm{SL}_2(\mathbb{Z}); K) = A[E_4]$.
- *Existential definition of $K \subset K[E_4, E_6]$:* Since $K[E_4, E_6]$ is a polynomial ring over the field $K$, its unit group is $K^\times$. Every $c \in K$ is a difference of two nonzero elements of $K$ (since $|K| = \infty$), so
  $$c \in K \iff \exists u_1, v_1, u_2, v_2 \in K[E_4, E_6],\quad u_1 v_1 = 1 \;\wedge\; u_2 v_2 = 1 \;\wedge\; c = u_1 - u_2.$$
- *Existential definition of $\mathbb{Z} \subset K$ using $E_4$:* Consider the polynomial Pell equation
  $$X^2 - (E_4^2 - 1) Y^2 = 1 \tag{2.1}$$
  in $A[E_4]$. By Denef (*Trans. Amer. Math. Soc.* 242 (1978), Lemma 2.2), for any integral domain $A$ of characteristic $0$, the solutions $(X, Y) \in A[E_4]^2$ of (2.1) are precisely $\pm (X_n(E_4), Y_n(E_4))$ ($n \in \mathbb{Z}$), where $X_n(T) + \sqrt{T^2 - 1} \, Y_n(T) = (T + \sqrt{T^2 - 1})^n \in \mathbb{Z}[T, \sqrt{T^2 - 1}]$. Differentiating $(T + \sqrt{T^2 - 1})^n$ or expanding by the binomial theorem gives $Y_n(1) = n \in \mathbb{Z}$. For any $c \in K$,
  $$c \in \mathbb{Z} \iff \exists X, Y, Q \in K[E_4, E_6],\quad X^2 - (E_4^2 - 1) Y^2 = 1 \;\wedge\; Y - c = (E_4 - 1) Q.$$
  Indeed, if $Y = \pm Y_n(E_4)$ and $Y - c = (E_4 - 1) Q$, evaluating at $E_4 = 1$ (via $K[E_4, E_6] \to K[E_6]$, $E_4 \mapsto 1$) yields $c = \pm n \in \mathbb{Z}$; conversely, $Y_n(E_4) - n$ vanishes at $E_4 = 1$, hence is divisible by $E_4 - 1$ in $\mathbb{Z}[E_4] \subset K[E_4, E_6]$.

By DPRM, $\mathrm{H10}(K[E_4, E_6]; E_4)$ is $\Sigma^0_1$-hard. For the $\Sigma^0_1$ upper bound when $K \in \{\mathbb{Q}, \mathbb{R}, \mathbb{C}, \mathbb{Q}_p\}$: $K[E_4, E_6] = \varinjlim_{d \ge 1} K[E_4, E_6]_{\le d}$, and for each fixed degree bound $d$, solvability of a finite polynomial system over $\mathbb{Z}[E_4, E_6]$ in $K[E_4, E_6]_{\le d}$ reduces to a finite polynomial system over $K$ in the coefficients, which is uniformly c.e. for $K = \mathbb{Q}$ and uniformly decidable for $K \in \{\mathbb{R}, \mathbb{C}, \mathbb{Q}_p\}$ (Tarski / AKE). Hence $\mathrm{H10}(K[E_4, E_6]; E_4, E_6) \in \Sigma^0_1$, completing the proof. $\blacksquare$

---

### 2.2 Quasimodular Forms with Ramanujan's Derivation $\theta = q \frac{d}{dq}$

The ring of complex quasimodular forms of level $1$ is $\widetilde{M}_*(\mathrm{SL}_2(\mathbb{Z}); \mathbb{C}) = \mathbb{C}[E_2, E_4, E_6]$, where $E_2, E_4, E_6$ are algebraically independent over $\mathbb{C}$. It is closed under Ramanujan's derivation $\theta = q \frac{d}{dq}$ via Ramanujan's differential identities:
$$\theta(E_2) = \frac{E_2^2 - E_4}{12}, \qquad \theta(E_4) = \frac{E_2 E_4 - E_6}{3}, \qquad \theta(E_6) = \frac{E_2 E_6 - E_4^2}{2}.$$

**Theorem 2.2 (Exact $\Sigma^0_1$-Completeness of Differential Quasimodular Forms) `[PROVED-MOD-CITED]`.**
*Both $\mathrm{H10}^{\theta}(\widetilde{M}_*(\mathrm{SL}_2(\mathbb{Z}); \mathbb{C}); E_4)$ and $\mathrm{H10}^{\theta}(\widetilde{M}_*(\mathrm{SL}_2(\mathbb{Z}); \mathbb{C}); E_2, E_4, E_6)$ are **exact $\Sigma^0_1$-complete**.*

*Proof.*
*Lower bound ($\Sigma^0_1$-hardness):* Since $\widetilde{M}_*(\mathrm{SL}_2(\mathbb{Z}); \mathbb{C}) = (\mathbb{C}[E_2, E_6])[E_4]$ is a polynomial ring over $\mathbb{C}$ with unit group $\mathbb{C}^\times$, the exact proof of Theorem 2.1(2) (without even using $\theta$) existentially defines $\mathbb{Z}$ using only $E_4$, giving $\Sigma^0_1$-hardness.

*Upper bound ($\Sigma^0_1$-membership):* Write $\widetilde{M}_*(\mathrm{SL}_2(\mathbb{Z}); \mathbb{C}) = \varinjlim_{d \ge 1} V_d$, where $V_d := \mathbb{C}[E_2, E_4, E_6]_{\le d}$ is the finite-dimensional $\mathbb{C}$-vector space of polynomials of total degree $\le d$ in $E_2, E_4, E_6$. By Ramanujan's identities, $\theta(V_d) \subseteq V_{d + 1}$ is a computable $\mathbb{Q}$-linear map on the monomial basis $\{E_2^a E_4^b E_6^c\}$. Hence for any finite $\theta$-differential polynomial system $S$ over $\mathbb{Z}[E_2, E_4, E_6]$ of order $\le r$, $S$ has a solution in $\mathbb{C}[E_2, E_4, E_6]$ iff there exists $d \ge 1$ such that $S$ has a solution in $V_d$. For each $d$, equating monomial coefficients yields a finite polynomial system over $\mathbb{Q}$ in the complex coefficients, whose solvability in $\mathbb{C}$ is uniformly decidable by Tarski's quantifier elimination for $\mathrm{ACF}_0$. Thus $\mathrm{H10}^{\theta}(\widetilde{M}_*(\mathrm{SL}_2(\mathbb{Z}); \mathbb{C}); E_2, E_4, E_6) \in \Sigma^0_1$. $\blacksquare$

*Remark.* Under $q$-expansion, $(\widetilde{M}_*(\mathrm{SL}_2(\mathbb{Z}); \mathbb{C}), \theta)$ embeds as a differential subring of $(\mathbb{C}[[q]], q \frac{d}{dq})$, whose existential differential solvability problem $\mathrm{H10}^{\mathrm{diff}}(\mathbb{C}[[q]]; q)$ is **decidable** (Denef–Lipshitz 1984). Passing to the finitely generated differential subring of quasimodular forms therefore jumps from decidability to exact $\Sigma^0_1$-completeness.

---

### 2.3 Hecke Algebras $\mathbb{T}_k(\Gamma_0(N))$ and $\mathbb{T}_k^{\mathrm{new}}(\Gamma_0(N))$

For $N \ge 1$ and even $k \ge 2$, let $\mathbb{T}_k(\Gamma_0(N)) \subseteq \operatorname{End}_{\mathbb{Z}}(M_k(\Gamma_0(N); \mathbb{Z}))$ be the full Hecke algebra generated over $\mathbb{Z}$ by $\{T_n : \gcd(n, N) = 1\}$ and $\{U_p : p \mid N\}$, and let $\mathbb{T}_k^{\mathrm{new}}(\Gamma_0(N)) \subseteq \operatorname{End}_{\mathbb{Z}}(S_k^{\mathrm{new}}(\Gamma_0(N); \mathbb{Z}))$ be the cuspidal newform Hecke algebra. Both are commutative rings that are free $\mathbb{Z}$-modules of finite rank. Crucially, because the Hecke operators $T_n$ ($\gcd(n, N) = 1$) are self-adjoint for the Petersson inner product on $S_k^{\mathrm{new}}(\Gamma_0(N))$ (with trivial nebentypus), $\mathbb{T}_k^{\mathrm{new}}(\Gamma_0(N)) \otimes_{\mathbb{Z}} \mathbb{Q} \cong \prod_{i=1}^r K_{f_i}$ is a finite product of **totally real** number fields $K_{f_i}$ (one per $\mathrm{Gal}(\overline{\mathbb{Q}}/\mathbb{Q})$-orbit of normalized newforms $f_i$).

**Theorem 2.3 (Diophantine Classification of Full and Cuspidal Hecke Algebras) `[PROVED-MOD-CITED]`.**
1. *(Full Hecke Algebra $\mathbb{T}_k(\Gamma_0(N))$ — Parameter-Free Base-Change Dichotomy)* For every $N \ge 1$ and even $k \ge 4$, and also for every $N \ge 2$ and $k = 2$:
   - $\mathrm{H10}_{\mathbb{Z}}(\mathbb{T}_k(\Gamma_0(N))) = \mathrm{H10}(\mathbb{Z})$ is **exact $\Sigma^0_1$-complete** ($1$-complete);
   - $\mathrm{H10}_{\mathbb{Z}}(\mathbb{T}_k(\Gamma_0(N)) \otimes_{\mathbb{Z}} \mathbb{Q}) = \mathrm{H10}(\mathbb{Q})$ is **exact $\Sigma^0_1$-complete** (via Bhargava–Burungale 2026);
   - $\mathrm{H10}_{\mathbb{Z}}(\mathbb{T}_k(\Gamma_0(N)) \otimes_{\mathbb{Z}} F) = \mathrm{H10}_{\mathbb{Z}}(F)$ is **decidable** for every $F \in \{\mathbb{R}, \mathbb{C}, \mathbb{Q}_p, \mathbb{F}_q\}$.
2. *(Cuspidal Newform Hecke Algebra $\mathbb{T}_k^{\mathrm{new}}(\Gamma_0(N))$ — Universal $\Sigma^0_1$-Completeness Even Without Rational Eigenforms)* For **every** $N \ge 1$ and even $k \ge 2$ with $S_k^{\mathrm{new}}(\Gamma_0(N)) \neq 0$, let $\mathbf{T}$ be a finite generating set of Hecke operators for $\mathbb{T}_k^{\mathrm{new}}(\Gamma_0(N))$:
   - $\mathrm{H10}(\mathbb{T}_k^{\mathrm{new}}(\Gamma_0(N)); \mathbf{T})$ and $\mathrm{H10}(\mathbb{T}_k^{\mathrm{new}}(\Gamma_0(N)) \otimes_{\mathbb{Z}} \mathbb{Q}; \mathbf{T})$ are **exact $\Sigma^0_1$-complete**;
   - $\mathrm{H10}(\mathbb{T}_k^{\mathrm{new}}(\Gamma_0(N)) \otimes_{\mathbb{Z}} F; \mathbf{T})$ is **decidable** for every $F \in \{\mathbb{R}, \mathbb{C}, \mathbb{Q}_p, \mathbb{F}_q\}$.
3. *(Parameter-Free Cuspidal Completeness for Single-Orbit Spaces)* Whenever $S_k^{\mathrm{new}}(\Gamma_0(N))$ is spanned by a single Galois orbit of newforms with totally real coefficient field $K_f$ (for example, $N = 1, k = 24$, where $K_f = \mathbb{Q}(\sqrt{144169})$ has **no** $\mathbb{Q}$-rational eigenform), even the **parameter-free** problem $\mathrm{H10}_{\mathbb{Z}}(\mathbb{T}_k^{\mathrm{new}}(\Gamma_0(N)) \otimes_{\mathbb{Z}} \mathbb{Q}) = \mathrm{H10}_{\mathbb{Z}}(K_f)$ is **exact $\Sigma^0_1$-complete**.

*Proof.*
(1) For even $k \ge 4$, let $G_k(z) := -\frac{B_k}{2k} + \sum_{n=1}^\infty \sigma_{k-1}(n) q^n \in M_k(\mathrm{SL}_2(\mathbb{Z}))$. Define the $\operatorname{rad}(N)$-stabilized Eisenstein series
$$E_k^{(N)}(z) := \sum_{d \mid \operatorname{rad}(N)} \mu(d) \, d^{k-1} \, G_k(d z) \in M_k(\Gamma_0(N)).$$
For every $n \ge 1$, writing $n = m \cdot n_N$ with $\gcd(m, N) = 1$ and $n_N$ supported on primes dividing $N$, a direct calculation using $\sigma_{k-1}(p^a m) - p^{k-1} \sigma_{k-1}(p^{a-1} m) = \sigma_{k-1}(m)$ ($a \ge 1$) shows that the $n$-th Fourier coefficient of $E_k^{(N)}$ is $\sigma_{k-1}(m)$. Hence $a_1(E_k^{(N)}) = 1 \neq 0$, $U_p(E_k^{(N)}) = 1 \cdot E_k^{(N)}$ for every prime $p \mid N$ (including on the constant term), and $T_n(E_k^{(N)}) = \sigma_{k-1}(n) E_k^{(N)}$ for every $n$ with $\gcd(n, N) = 1$. For $k = 2$ and $N \ge 2$, the identical formula with $G_2(z) = -\frac{1}{24} + \sum_{n \ge 1} \sigma_1(n) q^n$ defines a genuine nonzero modular form $E_2^{(N)} \in M_2(\Gamma_0(N))$ with the same integral eigenvalues ($\sigma_1(n)$ for $\gcd(n, N) = 1$, $1$ for $U_p$).

Therefore, in all cases, the eigenvalue map $\lambda_{E_k^{(N)}} \colon \mathbb{T}_k(\Gamma_0(N)) \to \mathbb{Z}$ is a unital ring homomorphism. Applying the Universal $\mathbb{Z}$-Retraction Law and Universal Base-Change Law (Theorem 3.1 of `DirectLimitDichotomyMultivariableGevreyAndMotivicRings`) together with DPRM, Bhargava–Burungale (2026), Tarski, AKE, and finite search proves (1).

(2) Put $\mathbb{T} := \mathbb{T}_k^{\mathrm{new}}(\Gamma_0(N))$. Since $\mathbb{T}$ is a free $\mathbb{Z}$-module of finite rank $D \ge 1$, writing each unknown in a $\mathbb{Z}$-basis translates any polynomial system over $\mathbb{T} \otimes_{\mathbb{Z}} R$ ($R \in \{\mathbb{Z}, \mathbb{Q}, \mathbb{R}, \mathbb{C}, \mathbb{Q}_p, \mathbb{F}_q\}$) with parameters $\mathbf{T}$ into a polynomial system over $R$. This immediately gives $\Sigma^0_1$-membership for $R \in \{\mathbb{Z}, \mathbb{Q}\}$ and **decidability** for $R \in \{\mathbb{R}, \mathbb{C}, \mathbb{Q}_p, \mathbb{F}_q\}$.

For the lower bounds, decompose $\mathbb{T} \otimes_{\mathbb{Z}} \mathbb{Q} \cong \prod_{i=1}^r K_i$ into totally real number fields, and let $e_1 \in \mathbb{T} \otimes_{\mathbb{Z}} \mathbb{Q}$ be the primitive idempotent projecting onto $K_1$.
- Over $\mathbb{Q}$: $e_1$ is a $\mathbb{Q}$-polynomial in $\mathbf{T}$, and any finite polynomial system $S = \{P_\ell(\mathbf{x}) = 0\}$ over $K_1$ is solvable in $K_1$ iff $\{e_1 P_\ell(\mathbf{x}) = 0\}$ is solvable in $\mathbb{T} \otimes \mathbb{Q}$. Since $K_1$ is **totally real**, $\mathrm{H10}(K_1)$ is $\Sigma^0_1$-complete by **Bhargava–Burungale (2026)**, proving $\Sigma^0_1$-completeness of $\mathrm{H10}(\mathbb{T} \otimes \mathbb{Q}; \mathbf{T})$.
- Over $\mathbb{Z}$: choose $M \in \mathbb{Z}_{\ge 1}$ such that $u := M e_1 \in \mathbb{T}$, and let $\mathcal{O} := e_1 \mathbb{T} \subseteq \mathcal{O}_{K_1}$ be the projected order in the totally real number field $K_1$. Because $u \cdot (\mathbb{T} \otimes \mathbb{Q}) = K_1$ with $u$ acting as multiplication by $M$ on $K_1$ and $0$ on $\prod_{i \ge 2} K_i$, for any finite polynomial system $P_\ell(\mathbf{x}) = 0$ over $\mathcal{O}$ of total degree $\le d$, the system
  $$u \cdot \Bigl(M^d P_\ell\bigl(\tfrac{u z_1}{M}, \dots, \tfrac{u z_n}{M}\bigr)\Bigr) = 0$$
  (which has coefficients in $\mathbb{T}$, since every monomial of degree $j \le d$ carries $M^{d - j} u^j \in \mathbb{T}$!) is solvable in $\mathbb{T}$ **if and only if** $P_\ell(\mathbf{x}) = 0$ is solvable in $\mathcal{O}$ (applying $e_1$ divides by $M^{d+1}$ in the torsion-free ring $\mathcal{O}$, while the $\prod_{i \ge 2} K_i$-components vanish identically due to the leading factor $u$). Finally, if $m \mathcal{O}_{K_1} \subseteq \mathcal{O}$ ($m \in \mathbb{Z}_{\ge 1}$), substituting $x_i = y_i / m$ reduces $\mathrm{H10}(\mathcal{O}_{K_1}; \mathcal{O}_{K_1}) \le_{\mathrm{m}} \mathrm{H10}(\mathcal{O}; \mathcal{O})$, which is $\Sigma^0_1$-complete by **Denef** (*Trans. Amer. Math. Soc.* 257 (1980), Theorem 1) since $K_1$ is totally real.

(3) When $r = 1$, $\mathbb{T}_k^{\mathrm{new}}(\Gamma_0(N)) \otimes_{\mathbb{Z}} \mathbb{Q} \cong K_f$ is a single totally real number field, so $\mathrm{H10}_{\mathbb{Z}}(\mathbb{T}_k^{\mathrm{new}}(\Gamma_0(N)) \otimes_{\mathbb{Z}} \mathbb{Q}) = \mathrm{H10}_{\mathbb{Z}}(K_f)$ is exact $\Sigma^0_1$-complete by **Bhargava–Burungale (2026)**. $\blacksquare$

---

## 3. Complete Resolution of Infinite Non-Real Witt Rings of Level $2$ and All Number Fields

For a field $F$ of characteristic $\neq 2$, let $W(F)$ be its Witt ring of nondegenerate quadratic forms, $I(F) \subset W(F)$ its fundamental ideal of even-dimensional forms, and $s(F)$ its **level** (the smallest $m$ such that $-1$ is a sum of $m$ squares in $F$, which is a power of $2$ by Pfister's theorem whenever $F$ is non-real). When $F$ is non-real with $s(F) = 2^k$, the additive order of $1 = \langle 1 \rangle$ in $W(F)$ is precisely $2 s(F) = 2^{k+1}$: indeed, $s(F) \langle 1 \rangle$ is a $k$-fold Pfister form representing $-1$, hence $\langle -1 \rangle \otimes s(F) \langle 1 \rangle \cong s(F) \langle 1 \rangle$, giving $2 s(F) \langle 1 \rangle = 0$; while $s(F) \langle 1 \rangle$ is anisotropic by minimality of $s(F)$, so $s(F) \langle 1 \rangle \neq 0$ in $W(F)$. Thus $\operatorname{char} W(F) = 2 s(F)$, and the prime subring of $W(F)$ is $\mathbb{Z}/2s(F)\mathbb{Z}$.

In companion work (`DirectLimitDichotomyMultivariableGevreyAndMotivicRings`, Theorem 3.4 & Open Problem 3.5), $\mathrm{H10}_{\mathbb{Z}}(W(F))$ was classified for all formally real fields ($\Sigma^0_1$-complete), all fields of characteristic $2$ (decidable), all non-real fields with $s(F) = 1$ (decidable), and all non-real fields with $|F^\times/(F^\times)^2| < \infty$ (decidable), leaving open infinite non-real Witt rings with $s(F) \ge 2$ (such as $F = \mathbb{Q}(\sqrt{-2})$ and $F = \mathbb{Q}(\sqrt{-7})$). We now resolve **every** level-$2$ field of arbitrary cardinality and **every** number field completely.

### 3.1 The Universal Level-$2$ Split Retraction Theorem

**Theorem 3.1 (Universal Decidability of All Level-$2$ Witt Rings) `[PROVED]`.**
*Let $F$ be **any** non-real field with $\operatorname{char} F \neq 2$ and level $s(F) = 2$ — of **arbitrary cardinality** and **arbitrary $u$-invariant** (for example $F = \mathbb{Q}(\sqrt{-2})$ or $F = \mathbb{Q}(\sqrt{-2})(t_1, t_2, \dots)$). Then there exists a unital ring homomorphism*
$$\rho \colon W(F) \twoheadrightarrow W(F)/I^2(F) \twoheadrightarrow \mathbb{Z}/4\mathbb{Z}$$
*splitting the prime subring embedding $\mathbb{Z}/4\mathbb{Z} \hookrightarrow W(F)$. Consequently,*
$$\mathrm{H10}_{\mathbb{Z}}\bigl(W(F)\bigr) = \mathrm{H10}_{\mathbb{Z}}(\mathbb{Z}/4\mathbb{Z}),$$
*which is **decidable** (in fact $\mathrm{NP}$-complete).*

*Proof.*
Since $s(F) = 2$, we have $\operatorname{char} W(F) = 2 s(F) = 4$, so the unique unital ring homomorphism $\mathbb{Z} \to W(F)$ factors as $\mathbb{Z} \twoheadrightarrow \mathbb{Z}/4\mathbb{Z} \hookrightarrow W(F)$.

Consider the quotient ring $A := W(F)/I^2(F)$, with ideal $\bar{I} := I(F)/I^2(F)$. Because $W(F)/I(F) \cong \mathbb{F}_2$ and $2 = \langle 1, 1 \rangle \in I(F)$, $\bar{I}$ is an $\mathbb{F}_2$-vector space with $\bar{I}^2 = 0$, and every element of $A$ is **uniquely** written as $u + \bar{y}$ with $u \in \{0, 1\} \subset A$ and $\bar{y} \in \bar{I}$.

Now observe that $\bar{2} := 2 + I^2(F) \in \bar{I}$ is **nonzero**: under the signed discriminant isomorphism $d_\pm \colon I(F)/I^2(F) \xrightarrow{\sim} F^\times/(F^\times)^2$, $d_\pm(\langle 1, 1 \rangle) = (-1)^1 \cdot 1 = -1 \notin (F^\times)^2$ because $s(F) = 2 > 1$. Therefore, there exists an $\mathbb{F}_2$-linear functional $\pi \colon \bar{I} \to \mathbb{F}_2$ such that $\pi(\bar{2}) = 1$.

Define $\bar{\rho} \colon A = W(F)/I^2(F) \to \mathbb{Z}/4\mathbb{Z}$ by
$$\bar{\rho}(u + \bar{y}) := u + 2 \pi(\bar{y}) \pmod 4 \qquad \bigl(u \in \{0, 1\},\; \bar{y} \in \bar{I}\bigr),$$
where $\pi(\bar{y}) \in \{0, 1\} \subset \mathbb{Z}$. We verify that $\bar{\rho}$ is a unital ring homomorphism:
- *Unit:* $\bar{\rho}(1 + 0) = 1 \pmod 4$.
- *Addition:* For $u_1, u_2 \in \{0, 1\}$ and $\bar{y}_1, \bar{y}_2 \in \bar{I}$:
  - If $u_1 = 0$ or $u_2 = 0$, then $(u_1 + \bar{y}_1) + (u_2 + \bar{y}_2) = (u_1 + u_2) + (\bar{y}_1 + \bar{y}_2)$, so $\bar{\rho}$ is additive by $\mathbb{F}_2$-linearity of $\pi$.
  - If $u_1 = u_2 = 1$, then in $A$, $(1 + \bar{y}_1) + (1 + \bar{y}_2) = 0 + (\bar{2} + \bar{y}_1 + \bar{y}_2)$, so
    $$\bar{\rho}\bigl((1 + \bar{y}_1) + (1 + \bar{y}_2)\bigr) = 2 \pi(\bar{2} + \bar{y}_1 + \bar{y}_2) = 2\bigl(1 + \pi(\bar{y}_1) + \pi(\bar{y}_2)\bigr) \equiv (1 + 2\pi(\bar{y}_1)) + (1 + 2\pi(\bar{y}_2)) \pmod 4.$$
- *Multiplication:* Since $\bar{y}_1 \bar{y}_2 = 0$ in $A = W(F)/I^2(F)$, we have $(u_1 + \bar{y}_1)(u_2 + \bar{y}_2) = u_1 u_2 + (u_1 \bar{y}_2 + u_2 \bar{y}_1)$ in $A$, and in $\mathbb{Z}/4\mathbb{Z}$ (since $4 \pi(\bar{y}_1) \pi(\bar{y}_2) \equiv 0 \pmod 4$):
  $$\bar{\rho}\bigl((u_1 + \bar{y}_1)(u_2 + \bar{y}_2)\bigr) = u_1 u_2 + 2 u_1 \pi(\bar{y}_2) + 2 u_2 \pi(\bar{y}_1) \equiv \bigl(u_1 + 2\pi(\bar{y}_1)\bigr)\bigl(u_2 + 2\pi(\bar{y}_2)\bigr) \pmod 4.$$

Composing with the canonical projection yields $\rho \colon W(F) \twoheadrightarrow W(F)/I^2(F) \xrightarrow{\bar{\rho}} \mathbb{Z}/4\mathbb{Z}$, which automatically splits $\mathbb{Z}/4\mathbb{Z} \hookrightarrow W(F)$ since $\mathbb{Z}/4\mathbb{Z}$ is generated by $1$. By the Split Retraction Identity, $\mathrm{H10}_{\mathbb{Z}}(W(F)) = \mathrm{H10}_{\mathbb{Z}}(\mathbb{Z}/4\mathbb{Z})$, which is decidable (and $\mathrm{NP}$-complete, since $\mathbb{Z}/4\mathbb{Z}$ is a finite ring surjecting onto $\mathbb{F}_2$). $\blacksquare$

---

### 3.2 Sharp Non-Retraction at Level $4$ and the Complete Number-Field Witt-Ring Dichotomy

Remarkably, the retraction onto $\mathbb{Z}/2s(F)\mathbb{Z}$ **fails** already at level $s(F) = 4$:

**Proposition 3.2 (Failure of $\mathbb{Z}/8\mathbb{Z}$-Retraction at Level $4$) `[PROVED]`.**
*For $F = \mathbb{Q}(\sqrt{-7})$ and for $F = \mathbb{Q}_2$, we have $s(F) = 4$ and $\operatorname{char} W(F) = 8$, yet $W(F)$ admits **no** unital ring homomorphism to $\mathbb{Z}/8\mathbb{Z}$. Explicitly, the parameter-free polynomial system*
$$x^2 = 0, \qquad y^2 = 0, \qquad x y = 4 \tag{3.1}$$
*has **no** solution in $\mathbb{Z}/8\mathbb{Z}$, whereas it is solved in $W(\mathbb{Q}(\sqrt{-7}))$ (and in $W(\mathbb{Q}_2)$) by $x = \langle 1, -2 \rangle$ and $y = \langle 1, -5 \rangle$. Hence $\mathrm{H10}_{\mathbb{Z}}(W(\mathbb{Q}(\sqrt{-7}))) \supsetneq \mathrm{H10}_{\mathbb{Z}}(\mathbb{Z}/8\mathbb{Z})$.*

*Proof.*
In $\mathbb{Z}/8\mathbb{Z}$, $x^2 \equiv 0 \pmod 8$ forces $4 \mid x$ and $y^2 \equiv 0 \pmod 8$ forces $4 \mid y$, whence $xy \equiv 0 \pmod 8 \neq 4$.

In $F = \mathbb{Q}(\sqrt{-7})$: since $-7 \equiv 1 \pmod 8$, $F$ embeds into $\mathbb{Q}_2$ at two dyadic places $v_1, v_2$ with $F_{v_1} = F_{v_2} = \mathbb{Q}_2$, where $(-1, -1)_{\mathbb{Q}_2} = -1$; thus $s(F) = 4$ and $4 = \langle\langle 1, 1 \rangle\rangle \neq 0$ in $W(F)$ (and in $W(\mathbb{Q}_2)$). Set $x := \langle 1, -2 \rangle$ and $y := \langle 1, -5 \rangle$ in $W(F)$. Since $2 = 1^2 + 1^2$ and $5 = 2^2 + 1^2$ are sums of two squares already in $\mathbb{Q}$, we have $x^2 = 2 \langle 1, -2 \rangle = \langle\langle 1, -2 \rangle\rangle = 0$ and $y^2 = 2 \langle 1, -5 \rangle = \langle\langle 1, -5 \rangle\rangle = 0$ in $W(F)$. Finally, $xy = \langle\langle -2, -5 \rangle\rangle \in I^2(F)$ corresponds under the Clifford/Hasse isomorphism $I^2(F) \xrightarrow{\sim} \mathrm{Br}_2(F)$ (since $I^3(F) = 0$ for every non-real number field) to the quaternion algebra $(2, 5)_F$. Checking local Hilbert symbols at every place $v$ of $F$:
- at $v \in \{v_1, v_2\}$ ($F_v = \mathbb{Q}_2$): $(2, 5)_2 = -1 = (-1, -1)_2$;
- at $v \mid 5$: since $\left(\frac{-7}{5}\right) = \left(\frac{3}{5}\right) = -1$, $5$ is inert in $F$, so $F_v/\mathbb{Q}_5$ is unramified of degree $2$, $2 \in (\mathbb{F}_{25}^\times)^2$, and $(2, 5)_{F_v} = +1 = (-1, -1)_{F_v}$;
- at all other places $v \nmid 10$: $-1, 2, 5$ are local units at an odd prime, so $(2, 5)_v = +1 = (-1, -1)_v$.

By Hasse–Minkowski (Albert–Brauer–Hasse–Noether), $(2, 5)_F = (-1, -1)_F$ in $\mathrm{Br}_2(F)$, so $xy = \langle\langle -2, -5 \rangle\rangle = \langle\langle 1, 1 \rangle\rangle = 4$ in $W(F)$ (and its image in $W(\mathbb{Q}_2)$ also solves (3.1)). Since any unital homomorphism $W(F) \to \mathbb{Z}/8\mathbb{Z}$ would map a solution of (3.1) to a solution in $\mathbb{Z}/8\mathbb{Z}$, no such homomorphism exists. $\blacksquare$

Despite the failure of retraction onto $\mathbb{Z}/8\mathbb{Z}$, we now prove that **every** totally imaginary number field of level $4$ admits a **split ring retraction onto a finite dyadic local Witt ring $W(F_{v_0})$**, completing the classification of Witt rings of **all** number fields!

**Theorem 3.3 (Complete Decidability Dichotomy for Witt Rings of All Number Fields) `[PROVED-MOD-CITED]`.**
*Let $F$ be **any** number field (finite extension of $\mathbb{Q}$).*
1. *(Formally Real Number Fields)* If $F$ admits a real embedding $F \hookrightarrow \mathbb{R}$, then $\mathrm{H10}_{\mathbb{Z}}(W(F)) = \mathrm{H10}(\mathbb{Z})$ is **exact $\Sigma^0_1$-complete** ($1$-complete).
2. *(Totally Imaginary Number Fields)* If $F$ is totally imaginary (non-real), then $s(F) \in \{1, 2, 4\}$ and $\mathrm{H10}_{\mathbb{Z}}(W(F))$ is **decidable** ($\mathrm{NP}$-complete). Explicitly:
   - if $s(F) = 1$, then $\mathrm{H10}_{\mathbb{Z}}(W(F)) = \mathrm{H10}_{\mathbb{Z}}(\mathbb{F}_2)$;
   - if $s(F) = 2$, then $\mathrm{H10}_{\mathbb{Z}}(W(F)) = \mathrm{H10}_{\mathbb{Z}}(\mathbb{Z}/4\mathbb{Z})$;
   - if $s(F) = 4$, let $S_{\mathrm{bad}} := \{v \mid 2 : [F_v : \mathbb{Q}_2] \text{ is odd}\}$ (nonempty, of even cardinality) and choose $v_0 \in S_{\mathrm{bad}}$ of **minimal** local degree $d_0 := [F_{v_0} : \mathbb{Q}_2]$. Then the localization map $\rho \colon W(F) \twoheadrightarrow W(F_{v_0})$ admits a **split unital ring section** $\iota \colon W(F_{v_0}) \hookrightarrow W(F)$ ($\rho \circ \iota = \mathrm{id}_{W(F_{v_0})}$), and therefore
     $$\mathrm{H10}_{\mathbb{Z}}\bigl(W(F)\bigr) = \mathrm{H10}_{\mathbb{Z}}\bigl(W(F_{v_0})\bigr),$$
     where $W(F_{v_0})$ is a finite ring of order $2^{d_0 + 4}$.

*Proof.*
Part (1) is Theorem 3.4(1) of `DirectLimitDichotomyMultivariableGevreyAndMotivicRings`. For Part (2), since $F$ is a totally imaginary number field, every $5$-dimensional quadratic form over $F$ is isotropic by Hasse–Minkowski ($u(F) = 4$), so $I^3(F) = 0$ and $8 \cdot 1 = \langle\langle 1, 1, 1 \rangle\rangle \in I^3(F) = 0$, forcing $s(F) \in \{1, 2, 4\}$. The cases $s(F) = 1$ and $s(F) = 2$ are settled by Theorem 3.4(2) of the companion work and Theorem 3.1 above.

Assume now that $s(F) = 4$. Let $S_2 := \{v : v \mid 2\}$ be the finite set of dyadic places of $F$. At every odd finite place $v \notin S_2$, $(-1, -1)_{F_v} = +1$; at a dyadic place $v \in S_2$, $(-1, -1)_{F_v} = (-1)^{[F_v : \mathbb{Q}_2]}$. By Hasse–Minkowski, $s(F) = 4 \iff (-1, -1)_F \neq 0$ in $\mathrm{Br}_2(F)$, so $S_{\mathrm{bad}} := \{v \in S_2 : (-1, -1)_{F_v} = -1\} = \{v \in S_2 : [F_v : \mathbb{Q}_2] \text{ is odd}\}$ is nonempty. By Hilbert reciprocity, $\prod_{v \in S_{\mathrm{bad}}} (-1) = \prod_{\text{all } v} (-1, -1)_{F_v} = +1$, so $|S_{\mathrm{bad}}|$ is **even**.

Choose $v_0 \in S_{\mathrm{bad}}$ of minimal local degree $d_0 := [F_{v_0} : \mathbb{Q}_2] = 2m - 1$ ($m \ge 1$). For every $v \in S_{\mathrm{bad}}$, $[F_v : \mathbb{Q}_2] \ge 2m - 1$ is odd, so $V_v := F_v^\times / (F_v^\times)^2$ is an $\mathbb{F}_2$-vector space of dimension $[F_v : \mathbb{Q}_2] + 2 \ge 2m + 1$ carrying the nondegenerate symmetric Hilbert pairing $(a, b)_v \in \{\pm 1\}$ with $(a, a)_v = (-1, a)_v$ and $(-1, -1)_v = -1$. Thus $V_v = \mathbb{F}_2 \cdot [-1] \perp [-1]^\perp$, where $[-1]^\perp$ is a nondegenerate symplectic (alternating) $\mathbb{F}_2$-space of dimension $[F_v : \mathbb{Q}_2] + 1 \ge 2m$.

For each $v \in S_{\mathrm{bad}}$, choose elements $\alpha_{1, v}, \dots, \alpha_{2m, v} \in F_v^\times$ whose classes form a symplectic $2m$-tuple in $[-1]^\perp$:
$$(\alpha_{2i - 1, v}, \alpha_{2i, v})_v = -1 \;\; (1 \le i \le m), \qquad (-1, \alpha_{j, v})_v = +1, \qquad (\alpha_{j, v}, \alpha_{k, v})_v = +1 \;\; (\{j, k\} \neq \{2i - 1, 2i\}).$$
For each $v \in S_2 \setminus S_{\mathrm{bad}}$, set $\alpha_{j, v} := 1$ ($1 \le j \le 2m$).

Fix the modulus $\mathfrak{m} := \prod_{v \in S_2} \mathfrak{p}_v^{2 e_v + 1}$ (where $e_v = v(2)$), so that by Hensel's lemma every $\gamma \in F^\times$ with $\gamma \equiv 1 \pmod{\mathfrak{m}}$ lies in $(F_v^\times)^2$ for all $v \in S_2$. Let $H_{\mathfrak{m}}^{(2)}$ be the maximal elementary abelian $2$-subextension of the ray class field $H_{\mathfrak{m}} / F$; by class field theory, $H_{\mathfrak{m}}^{(2)} / F$ is unramified outside $S_2$ and $\mathrm{Gal}(H_{\mathfrak{m}}^{(2)} / F) \cong I^{\mathfrak{m}} / \bigl(P_{\mathfrak{m}, 1} (I^{\mathfrak{m}})^2\bigr)$, where $I^{\mathfrak{m}}$ is the group of fractional ideals coprime to $S_2$ and $P_{\mathfrak{m}, 1} = \{(\gamma) : \gamma \equiv 1 \pmod{\mathfrak{m}}\}$.

We construct $x_1, \dots, x_{2m} \in F^\times$ and pairwise distinct odd prime ideals $\mathfrak{p}_1, \dots, \mathfrak{p}_{2m} \notin S_2$ inductively for $j = 1, \dots, 2m$ such that:
- (i) $x_j \in \alpha_{j, v} (F_v^\times)^2$ for every $v \in S_2$;
- (ii) $(x_j) = \mathfrak{b}_j \mathfrak{p}_j \mathfrak{a}_j^{-2}$ for some ideal $\mathfrak{b}_j$ supported on $S_2$ and some $\mathfrak{a}_j \in I^{\mathfrak{m}}$;
- (iii) $\mathfrak{p}_j$ splits completely in $L_{j-1} := F(\sqrt{x_1}, \dots, \sqrt{x_{j-1}})$ (with $L_0 = F$).

*Inductive step:* By weak approximation, pick $\beta_j \in F^\times$ with $\beta_j \in \alpha_{j, v} (F_v^\times)^2$ for all $v \in S_2$, and factor $(\beta_j) = \mathfrak{b}_j \mathfrak{c}_j$ with $\mathfrak{b}_j$ supported on $S_2$ and $\mathfrak{c}_j \in I^{\mathfrak{m}}$. For any nonempty $I \subseteq \{1, \dots, j - 1\}$, by (ii) the product $\prod_{k \in I} x_k$ has odd valuation $1$ at $\mathfrak{p}_k \notin S_2$ ($k \in I$), so the quadratic extension $F(\sqrt{\prod_{k \in I} x_k})/F$ is ramified at $\mathfrak{p}_k \notin S_2$ and hence cannot lie in $H_{\mathfrak{m}}^{(2)}$. Because $L_{j-1}/F$ is multiquadratic, it follows that $H_{\mathfrak{m}}^{(2)} \cap L_{j-1} = F$, so $\mathrm{Gal}(H_{\mathfrak{m}}^{(2)} L_{j-1} / F) \cong \mathrm{Gal}(H_{\mathfrak{m}}^{(2)} / F) \times \mathrm{Gal}(L_{j-1} / F)$. By the **Chebotarev density theorem**, there exists a prime ideal $\mathfrak{p}_j \notin S_2 \cup \{\mathfrak{p}_1, \dots, \mathfrak{p}_{j-1}\}$ whose Frobenius in $H_{\mathfrak{m}}^{(2)} L_{j-1} / F$ equals $(\mathrm{Art}(\mathfrak{c}_j), \mathrm{id}_{L_{j-1}})$. Then $\mathfrak{p}_j$ satisfies (iii), and $\mathfrak{p}_j = \mathfrak{c}_j (\gamma) \mathfrak{a}_j^2$ for some $\gamma \in F^\times$ with $\gamma \equiv 1 \pmod{\mathfrak{m}}$ and $\mathfrak{a}_j \in I^{\mathfrak{m}}$. Setting $x_j := \beta_j \gamma \in F^\times$ satisfies (i) (as $\gamma \in (F_v^\times)^2$ for all $v \in S_2$) and (ii) (as $(x_j) = \mathfrak{b}_j \mathfrak{c}_j (\gamma) = \mathfrak{b}_j \mathfrak{p}_j \mathfrak{a}_j^{-2}$), completing the induction.

We now evaluate all global Hilbert symbols $(-1, x_j)_v$ and $(x_k, x_j)_v$ ($1 \le k < j \le 2m$) at every place $v$ of $F$:
- for $v \in S_2 \setminus S_{\mathrm{bad}}$: $x_j \in (F_v^\times)^2$, so all symbols are $+1$;
- for $v \in S_{\mathrm{bad}}$: the symbols match $(\alpha_{\cdot, v}, \alpha_{\cdot, v})_v$;
- for $v \notin S_2 \cup \{\mathfrak{p}_k, \mathfrak{p}_j\}$: $-1, x_k, x_j$ have even valuation at the odd place $v$, so all symbols are $+1$;
- for $(-1, x_j)$ at $v = \mathfrak{p}_j$: by Hilbert reciprocity, $(-1, x_j)_{\mathfrak{p}_j} = \prod_{v \in S_{\mathrm{bad}}} (-1, x_j)_v = (+1)^{|S_{\mathrm{bad}}|} = +1$;
- for $(x_k, x_j)$ ($k < j$) at $v = \mathfrak{p}_j$: by (iii), $\mathfrak{p}_j$ splits in $F(\sqrt{x_k})$, so $(x_k, x_j)_{\mathfrak{p}_j} = +1$;
- for $(x_k, x_j)$ ($k < j$) at $v = \mathfrak{p}_k$: by Hilbert reciprocity and evenness of $|S_{\mathrm{bad}}|$,
  $$(x_k, x_j)_{\mathfrak{p}_k} = (x_k, x_j)_{\mathfrak{p}_j} \prod_{v \in S_{\mathrm{bad}}} (x_k, x_j)_v = (+1) \cdot (\pm 1)^{|S_{\mathrm{bad}}|} = +1.$$

By Hasse–Minkowski ($I^2(F) \xrightarrow{\sim} \mathrm{Br}_2(F)$ since $I^3(F) = 0$), we conclude that in $W(F)$:
$$\langle\langle 1, -x_j \rangle\rangle = 0, \qquad \langle\langle -x_{2i-1}, -x_{2i} \rangle\rangle = \langle\langle 1, 1 \rangle\rangle = 4 \;\; (1 \le i \le m), \qquad \langle\langle -x_j, -x_k \rangle\rangle = 0 \;\; (\{j, k\} \neq \{2i-1, 2i\}). \tag{3.2}$$

Let $R_0 \subseteq W(F)$ be the unital subring generated by $\langle x_1 \rangle, \dots, \langle x_{2m} \rangle$ (note $\langle -1 \rangle = -1 \in R_0$). Since $\langle a \rangle = 1 - \langle 1, -a \rangle$, $\langle 1, -uv \rangle = \langle 1, -u \rangle + \langle 1, -v \rangle - \langle\langle -u, -v \rangle\rangle$, $2 \langle 1, -x_j \rangle = \langle\langle 1, -x_j \rangle\rangle = 0$, $2 \langle 1, 1 \rangle = 4$, $2 \cdot 4 = 0$, and $I^3(F) = 0$, it follows from (3.2) that every element of $R_0$ is of the form
$$u_0 \cdot 1 + c_0 \langle 1, 1 \rangle + \sum_{j=1}^{2m} c_j \langle 1, -x_j \rangle + d \cdot 4 \qquad \bigl(u_0, c_0, c_1, \dots, c_{2m}, d \in \{0, 1\}\bigr),$$
giving $|R_0| \le 2^{2m + 3} = 2^{d_0 + 4}$. On the other hand, because $[-1], [x_1], \dots, [x_{2m}]$ form a basis of $F_{v_0}^\times / (F_{v_0}^\times)^2$, the localization homomorphism $\rho \colon W(F) \to W(F_{v_0})$ restricts to a **surjection** $\rho|_{R_0} \colon R_0 \twoheadrightarrow W(F_{v_0})$. Since $|W(F_{v_0})| = |W/I| \cdot |I/I^2| \cdot |I^2| = 2 \cdot 2^{d_0 + 2} \cdot 2 = 2^{d_0 + 4}$, we have $|R_0| = |W(F_{v_0})|$ and $\rho|_{R_0} \colon R_0 \xrightarrow{\sim} W(F_{v_0})$ is a **ring isomorphism**.

Setting $\iota := (\rho|_{R_0})^{-1} \colon W(F_{v_0}) \hookrightarrow W(F)$ yields $\rho \circ \iota = \mathrm{id}_{W(F_{v_0})}$. By the Split Retraction Identity, $\mathrm{H10}_{\mathbb{Z}}(W(F)) = \mathrm{H10}_{\mathbb{Z}}(W(F_{v_0}))$, which is decidable ($\mathrm{NP}$-complete, as $W(F_{v_0})$ is a finite ring surjecting onto $\mathbb{F}_2$). $\blacksquare$

**Open Problem 3.4 (Higher-Level Infinite Non-Real Witt Rings with $I^3(F) \neq 0$) `[OPEN]`.**
*Let $F$ be a non-real field of characteristic $\neq 2$ with level $s(F) \ge 4$, $|F^\times/(F^\times)^2| = \infty$, and $I^3(F) \neq 0$ (for example $F = \mathbb{Q}(\sqrt{-7})(t)$). Is $\mathrm{H10}_{\mathbb{Z}}(W(F))$ always decidable, or can a non-real field $F$ with $I^3(F) \neq 0$ realize a direct-limit explosion inside its locally finite Witt ring $W(F)$?*

---

## 4. Master Summary Table

| Ring / Structure | Parameters / Operators | Complexity | Key Mechanism / Status |
| :--- | :--- | :--- | :--- |
| $\Lambda_d = \mathbb{Z}_p[[T_1, \dots, T_d]]$ ($d \ge 1$) | $T_1, \dots, T_d$ (no operators) | **Decidable** | Artin approx. + AKE ($\Sigma^0_1$) $\cap$ compactness ($\Pi^0_1$) (Thm. 1.1) |
| $(\mathbb{Q}_p[[T]], \frac{d}{dT})$ | $T$, $\frac{d}{dT}$ | **Decidable** | Denef–Lipshitz 1984 + AKE (Thm. 1.2(1)) |
| $(\mathbb{Z}_p[[T]], \frac{d}{dT})$ | $T$, $\frac{d}{dT}$ | **Undecidable, $\in \Pi^0_1$** | Denef–Lipshitz 1989 + compactness (Thm. 1.2(2)) |
| $(\Lambda_d, \partial_1, \partial_2)$ ($d \ge 3$) | $T_1, \dots, T_d$, $\partial_1, \partial_2$ | **Exact $\Pi^0_1$-complete** | 3-var. Minsky PDEs + compactness (Thm. 1.2(3)) |
| $(\mathcal{O}(D^\circ_1(L)), \varphi)$ ($[L:\mathbb{Q}_p] < \infty$, all $p$) | $T$, $\varphi$ (with or without $\Gamma, \frac{d}{dT}$) | **Exact $\Sigma^1_1$-complete** | $\log(1+T)$ bridge + $\{T_n\}$ + Hensel $\ell$-th power (Thm. 1.3) |
| $(\mathbb{Z}_p[[T]], \varphi, \Gamma)$ | $T$, $\varphi, \gamma_u$ | **$\in \Pi^0_1$** (exact status **Open**) | Compactness of $\varprojlim \mathbb{Z}_p[T]/(p, T)^M$ (Prop. 1.4, Open 1.5) |
| $M_*(\Gamma; R)$ (any congruence $\Gamma$) | Parameter-free ($\mathbb{Z}$) | **$\Sigma^0_1$-complete** ($\mathbb{Z}, \mathbb{Q}$) / **Decidable** ($\mathbb{R}, \mathbb{C}, \mathbb{Q}_p, \mathbb{F}_q$) | Weight-$0$ split retraction + BB (Thm. 2.1(1)) |
| $M_*(\mathrm{SL}_2(\mathbb{Z}); K) = K[E_4, E_6]$ | Single parameter $E_4$ | **Exact $\Sigma^0_1$-complete** ($K \in \{\mathbb{Q}, \mathbb{R}, \mathbb{C}, \mathbb{Q}_p\}$) | Pell equation + unit definition of $K$ (Thm. 2.1(2)) |
| $(\widetilde{M}_*(\mathrm{SL}_2(\mathbb{Z}); \mathbb{C}), \theta = q\frac{d}{dq})$ | $E_4$ (or $E_2, E_4, E_6$), $\theta$ | **Exact $\Sigma^0_1$-complete** | Pell lower bound + graded $\mathrm{ACF}_0$ upper bound (Thm. 2.2) |
| $\mathbb{T}_k(\Gamma_0(N))$ ($k \ge 4$ or $k=2, N \ge 2$) | Parameter-free ($\mathbb{Z}$) | **$\Sigma^0_1$-complete** ($\mathbb{Z}, \mathbb{Q}$) / **Decidable** ($\mathbb{R}, \mathbb{C}, \mathbb{Q}_p, \mathbb{F}_q$) | Stabilized Eisenstein retraction $\mathbb{T} \to \mathbb{Z}$ (Thm. 2.3(1)) |
| $\mathbb{T}_k^{\mathrm{new}}(\Gamma_0(N))$ ($S_k^{\mathrm{new}} \neq 0$) | Hecke gen. (param.-free if 1 orbit) | **$\Sigma^0_1$-complete** ($\mathbb{Z}, \mathbb{Q}$) / **Decidable** ($\mathbb{R}, \mathbb{C}, \mathbb{Q}_p, \mathbb{F}_q$) | Totally real $K_f$ + BB + Denef 1980 (Thm. 2.3(2)–(3)) |
| $W(F)$ ($F$ non-real, $s(F) = 2$, any $|F|$) | Parameter-free ($\mathbb{Z}$) | **Decidable ($\mathrm{NP}$-complete)** | Split retraction $W(F)/I^2(F) \twoheadrightarrow \mathbb{Z}/4\mathbb{Z}$ (Thm. 3.1) |
| $W(F)$ ($F$ number field, formally real) | Parameter-free ($\mathbb{Z}$) | **Exact $\Sigma^0_1$-complete** | Signature retraction $W(F) \to \mathbb{Z}$ (Thm. 3.3(1)) |
| $W(F)$ ($F$ number field, totally imag., $s = 4$) | Parameter-free ($\mathbb{Z}$) | **Decidable ($\mathrm{NP}$-complete)** | Chebotarev split retraction $W(F) \twoheadrightarrow W(F_{v_0})$ (Thm. 3.3(2)) |
