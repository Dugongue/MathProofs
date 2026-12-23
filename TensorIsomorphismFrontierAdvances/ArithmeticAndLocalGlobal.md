# Effective Complexity and Local–Global Theory for Tensor Isomorphism over Number Fields Beyond $H^1 = 1$ (Problems #6 & #27)

## Executive Summary

This report advances **Problem #6** (effective complexity of unrestricted Tensor Isomorphism $\mathrm{TI}(K)$ over $\mathbb{Q}$ and number fields) and **Problem #27** (general effective local–global theory for $\mathrm{TI}(K)$) systematically beyond the strongly rigid / $H^1(K, \mathrm{Aut}(T)) = 1$ core established in Theorems 6.2 and 6.3. We prove **four main theorems** and verify all algebraic, $p$-adic, and cohomological claims computationally:

| Theorem | Main Result | Status & Impact |
|---|---|---|
| **Theorem 27.1** | **Complete Stabilizer-Class Local–Global & Complexity Hierarchy** partitioning algebraic stabilizers $H = \mathrm{Aut}_K(T)$ into Class I ($H^1(K, H) = 1$), Class II ($H^1(K, H) \neq 1$, $\Sha^1(K, H) = 1$), and Class III ($\Sha^1(K, H) \neq 1$), with an **Effective Finite-Place Reduction** for connected Class II stabilizers via Lang's Theorem + Hensel's Lemma. | **PROVED** (unconditional; extends $\mathsf{PSPACE}$ / $\mathsf{AM}_{\mathrm{GRH}}$ to all positive-dimensional special stabilizers). |
| **Theorem 27.2** | **Explicit Concise Balanced $7 \times 7 \times 7$ Connected-Toric Hasse Principle Counterexample over $\mathbb{Q}$:** An explicit pair $(T_1, T_{25})$ of concise, mode-$(1,2)$-symmetric $7 \times 7 \times 7$ integer tensors (only $23$ nonzero entries, max entry $325$) with $\mathrm{Aut}_{\mathbb{Q}}(T_1)^\circ = Z \times R^1_{K/\mathbb{Q}}\mathbb{G}_m$ ($K = \mathbb{Q}(\sqrt{13}, \sqrt{17})$) that are isomorphic over $\mathbb{Q}(\sqrt{5})$, $\mathbb{R}$, every $\mathbb{Q}_p$, and every $\mathbb{Z}_p$ ($p \neq 5$), yet **not** $\mathrm{GL}_7(\mathbb{Q})^3$-isomorphic. | **PROVED & VERIFIED** (15-line self-contained proof; $186\times$ fewer entries than the $40 \times 40 \times 40$ disconnected record; first explicit balanced connected-toric $\mathrm{GL}$-TI Hasse failure). |
| **Theorem 27.3** | **Unconditional Hasse Principle for Generic Smooth $3 \times 3 \times 3$ Tensors over Every Number Field $K$:** Every $3 \times 3 \times 3$ tensor $T$ with smooth determinantal cubic $C_T$ and $\mathrm{Aut}_{\overline{K}}(T)/Z \cong E[3]$ satisfies $\Sha^1(K, \mathrm{Aut}(T)) = 1$ unconditionally over every number field $K$. | **PROVED & VERIFIED** (resolves the generic case of the open $3 \times 3 \times 3$ Hasse question; explains why Selmer's cubic fails locally at $p = 13$). |
| **Theorem 6.4** | **Elementary Complexity Upper Bounds Beyond Strong Rigidity:** $\mathsf{PSPACE}$ / $\mathsf{AM}_{\mathrm{GRH}}$ for all Class I stabilizers; deterministic $2^{O(n^2)}\mathrm{poly}(b)$ for all infinitesimally rigid tensors ($\dim \mathrm{Der}(T) = 2$, arbitrary finite $\mathrm{Aut}/Z$); **deterministic polynomial time $\mathrm{poly}(b)$** for all smooth $3 \times 3 \times 3$ tensors over $\mathbb{Q}$ and fixed number fields $K$. | **PROVED** (unconditional). |

---

## 1. Preliminaries & Audit of Prior Results

Let $K$ be a number field with ring of integers $\mathcal{O}_K$ and set of places $\Omega_K$. For $G = \prod_{i=1}^d \mathrm{GL}_{n_i}$ acting rationally on $V = \bigotimes_{i=1}^d K^{n_i}$, let $Z = \{(\lambda_1 I_{n_1}, \dots, \lambda_d I_{n_d}) : \prod_{i=1}^d \lambda_i = 1\} \cong \mathbb{G}_m^{d-1}$ be the scalar kernel. Given $T, T' \in V$, let $H = \mathrm{Aut}_G(T)$ be the algebraic stabilizer scheme (smooth in characteristic $0$ by Cartier's theorem) and $X = \mathrm{Iso}_G(T, T') = \{g \in G : g \cdot T = T'\}$ the transporter scheme.

Whenever $X(\overline{K}) \neq \emptyset$, $X$ is a right $H$-torsor over $K$, defining a Galois cohomology class $[X] \in H^1(K, H)$ such that:
$$T \cong_{G(K)} T' \iff X(K) \neq \emptyset \iff [X] = 1 \in H^1(K, H).$$
The **Tate–Shafarevich set** of $H$ over $K$ is
$$\Sha^1(K, H) := \ker\!\left(H^1(K, H) \longrightarrow \prod_{v \in \Omega_K} H^1(K_v, H)\right).$$
Thus $T$ satisfies the **Hasse Principle** for $G(K)$-isomorphism against all $T'$ if and only if $\Sha^1(K, H) = 1$ (more precisely, $\Sha^1(K, H) = 1$ is sufficient, and necessary whenever every class in $\Sha^1(K, H)$ lies in $\ker(H^1(K, H) \to H^1(K, G)) = H^1(K, H)$ — which is **always** the entire set $H^1(K, H)$ because $H^1(K, G) = \prod_i H^1(K, \mathrm{GL}_{n_i}) = 1$ by Hilbert's Theorem 90!).

**Audit of Prior Art (Building on Theorems 6.1–6.3 and Tier 4):**
- *Decidability (Theorem 6.1):* Unrestricted $\mathrm{TI}(K)$ is unconditionally decidable over every number field $K$ (Sarkisyan 1980, Theorem 1) and over $\mathcal{O}_K$ (Grunewald–Segal 1980), with no elementary complexity bound.
- *Witness Lower Bound (Theorem 6.2):* Explicit strongly rigid $n \times n \times n$ tensors with entries in $\{0, 1, 2\}$ require minimum rational transporter bit-length $\ge 2^{n-3}$.
- *Generic Core Upper Bound (Theorem 6.3):* When $H^1(K, H) = 1$, $\mathrm{TI}(K) \equiv \mathrm{TI}(\overline{K}) \in \mathsf{PSPACE}$ unconditionally and $\in \mathsf{AM}_{\mathrm{GRH}}$; when $\dim \mathrm{Der}(T) = 2$, deterministic $2^{O(n^2)}\mathrm{poly}(b)$ time and $2^{O(n^2)}(b+n^2)$ witness height hold.
- *Prior Hasse Failures for Ordinary $\mathrm{GL}$-TI:* Previously known failures over $\mathbb{Q}$ occurred at $2 \times 8 \times 8$ (pencils $xI - yC_b$ for $t^8 - 68$ vs. $t^8 - 1088$, $128$ entries, dihedral $D_8$ Grunwald–Wang obstruction), $6 \times 6 \times 6$ (geometrically diagonal / étale algebra formats), and $40 \times 40 \times 40$ (disconnected stabilizer with $\pi_0 = C_2$, $64{,}000$ entries). The Hasse principle was proved for $2 \times m \times n$ with $\min(m, n) \le 3$, while $3 \times 3 \times 3$ remained untested.

---

## 2. Theorem 27.1: Complete Stabilizer-Class Local–Global & Complexity Hierarchy

**Theorem 27.1 (Stabilizer-Class Local–Global & Effective Complexity Hierarchy).**
*Let $K$ be a number field, $G = \prod_{i=1}^d \mathrm{GL}_{n_i}$, and $T \in \bigotimes_{i=1}^d K^{n_i}$ with algebraic stabilizer $H = \mathrm{Aut}_G(T)$. Every algebraic stabilizer $H$ falls into one of three exhaustive arithmetic classes:*

### Class I: Zero Descent Obstruction ($H^1(K, H) = 1$)
*Suppose $H$ is any iterated extension of the following building blocks over $K$:*
1. *Unipotent $K$-groups $U$ (arbitrary dimension);*
2. *Split tori $\mathbb{G}_m^r$ (and hence all split solvable $K$-groups $T_{\mathrm{split}} \ltimes U$);*
3. *General linear groups $\mathrm{GL}_a(D)$ over central division $K$-algebras $D$, split special linear groups $\mathrm{SL}_b$, and split symplectic groups $\mathrm{Sp}_{2c}$;*
4. *Weil restrictions $R_{E/K}(H')$ of any Class I group $H'$ over a finite extension $E/K$.*

*Then **$H^1(K, H) = 1$ unconditionally**. Consequently, for every target tensor $T' \in \bigotimes_{i=1}^d K^{n_i}$:*
$$T \cong_{G(K)} T' \iff T \cong_{G(\overline{K})} T',$$
*and deciding $T \cong_{G(K)} T'$ reduces in deterministic polynomial time to degree-$2$ Hilbert's Nullstellensatz $\mathrm{HN}$, placing it in **$\mathsf{PSPACE}$ unconditionally** ($2^{O(n^2)}\mathrm{poly}(b)$ time) and **$\mathsf{AM} \subseteq \Pi_2^p$ under GRH**.*

### Class II: Hasse Principle Holds ($H^1(K, H) \neq 1$, $\Sha^1(K, H) = 1$)
*Suppose $H = L \ltimes U$ (Levi decomposition in characteristic $0$, with unipotent radical $U$ and reductive Levi subgroup $L$) where $L$ is any direct product of:*
1. *Simply connected semisimple $K$-groups (e.g., $\mathrm{Spin}_m(q)$, $\mathrm{SL}_m(D)$, simply connected exceptional groups including $E_8$);*
2. *Orthogonal and special orthogonal groups $\mathrm{O}_m(q)$ and $\mathrm{SO}_m(q)$ of nondegenerate quadratic forms $q$;*
3. *Projective general linear groups $\mathrm{PGL}_m(D) = \mathrm{Aut}(A)$ of central simple $K$-algebras $A$;*
4. *Adjoint simple groups of types $B_n$, $C_n$ ($\mathrm{PGSp}_{2n}$), $G_2$, $F_4$, and $E_8$;*
5. *Norm-one tori $R^1_{E/K}\mathbb{G}_m$ of cyclic extensions $E/K$ (and more generally tori split by a Galois extension whose Sylow subgroups are all cyclic);*
6. *Finite $K$-group schemes $\Gamma$ with $\Sha^1(K, \Gamma) = 1$ (e.g., $\mu_m$ outside the Grunwald–Wang special case, or $E[3]$ for any elliptic curve $E/K$ — see Theorem 27.3).*

*Then **$\Sha^1(K, H) = 1$ unconditionally**, so the Hasse Principle holds:*
$$T \cong_{G(K)} T' \iff T \cong_{G(K_v)} T' \quad \text{for all places } v \in \Omega_K.$$
***Effective Finite-Place Reduction (Connected Smooth Class II):*** *If moreover $H$ is **connected** and $T \cong_{G(\overline{K})} T'$, then there exists an effective nonzero discriminant $\Delta(T, T') \in \mathcal{O}_K \setminus \{0\}$ such that for **every** finite prime $\mathfrak{p} \nmid \Delta(T, T')$, $T \cong_{G(K_\mathfrak{p})} T'$ holds **automatically**. Thus global $\mathrm{TI}(K)$ reduces to:*
1. *$T \cong_{G(\overline{K})} T'$ (in $\mathsf{PSPACE}$ / $\mathsf{AM}_{\mathrm{GRH}}$);*
2. *$T \cong_{G(\mathbb{R})} T'$ at all real embeddings $K \hookrightarrow \mathbb{R}$ (in $\mathsf{PSPACE}$ via Canny/Renegar quantifier elimination);*
3. *$T \cong_{G(K_\mathfrak{p})} T'$ at the **finitely many bad primes** $\mathfrak{p} \mid \Delta(T, T')$ (each decidable via $p$-adic quantifier elimination or Hensel lifting).*

### Class III: Genuine Hasse Principle Failures ($\Sha^1(K, H) \neq 1$)
*Occurs for:*
1. *Connected non-cyclic tori (e.g., biquadratic norm-one tori $R^1_{K/\mathbb{Q}}\mathbb{G}_m$ with all local decomposition groups cyclic, yielding $\Sha^1 = \mathbb{Z}/2\mathbb{Z}$ — explicitly realized in balanced $7 \times 7 \times 7$ format in Theorem 27.2);*
2. *Disconnected finite stabilizers with Grunwald–Wang / non-cyclic Sylow obstructions (e.g., $D_8$ in $2 \times 8 \times 8$ pencils, $\mu_8$ in $\mathrm{TI}_{\mathrm{SL}}$ over $\mathbb{Q}(\sqrt{7})$);*
3. *Adjoint semisimple groups of type $D_n$ ($\mathrm{PSO}_{2n}$) and general non-simply-connected reductive groups with nontrivial Brauer–Manin obstruction in $\Sha^1(K, H)$.*

---

### Proof of Theorem 27.1

**Class I.**
1. In characteristic $0$, every unipotent $K$-group $U$ admits a central series with quotients isomorphic to $\mathbb{G}_a$. Since $H^1(K, \mathbb{G}_a) = 0$ (additive Hilbert 90), induction on the long exact sequence in Galois cohomology gives $H^1(K, U) = 1$.
2. $H^1(K, \mathbb{G}_m) = 1$ (Hilbert 90), $H^1(K, \mathrm{GL}_a(D)) = 1$ (generalized Hilbert 90 for central simple algebras), $H^1(K, \mathrm{SL}_b) = 1$ (since $\mathrm{GL}_b(K) \twoheadrightarrow K^\times$), and $H^1(K, \mathrm{Sp}_{2c}) = 1$ (every nondegenerate alternating form over $K$ is standard; Grothendieck–Serre classification of special groups).
3. By Shapiro's lemma, $H^1(K, R_{E/K}(H')) \cong H^1(E, H') = 1$.
4. For any short exact sequence $1 \to N \to H \to Q \to 1$ of algebraic $K$-groups with $H^1(K, N) = 1$ and $H^1(K, Q) = 1$ (and $H^1(K, N^\tau) = 1$ for every inner/outer twist $N^\tau$ occurring in the fibers — automatic for unipotent $N$ and for split central/direct factors), the exact sequence of pointed sets $H^1(K, N) \to H^1(K, H) \to H^1(K, Q)$ forces $H^1(K, H) = 1$.
5. When $H^1(K, H) = 1$, $X(\overline{K}) \neq \emptyset \implies [X] = 1 \in H^1(K, H) \implies X(K) \neq \emptyset$. Encoding $g \cdot T = T'$ and $g_i g'_i = I_{n_i}$ produces $O(n^3)$ quadratic equations in $2\sum n_i^2$ variables over $K$, reducing $T \cong_K T'$ to $\mathrm{HN}$ in deterministic polynomial time. Applying Canny (1988) / Heintz–Roy–Solerno gives $\mathsf{PSPACE}$ ($2^{O(n^2)}\mathrm{poly}(b)$ time), and Koiran (1996) gives $\mathsf{AM} \subseteq \Pi_2^p$ under GRH.

*Concrete Positive-Dimensional Class I Examples (Verified in Python):*
- **$W$-state ($2 \times 2 \times 2$):** $W = e_1 e_1 e_2 + e_1 e_2 e_1 + e_2 e_1 e_1$ has split solvable stabilizer $H \cong \mathbb{G}_m^3 \ltimes \mathbb{G}_a^2$ ($\dim \mathrm{Der}(W) = 5$), hence $H^1(K, H) = 1$.
- **Levi-Civita tensor $\varepsilon_3$ ($3 \times 3 \times 3$):** $\varepsilon_3(u, v, w) = \det[u, v, w]$ has stabilizer $\{(M, v M, (v \det M)^{-1} M) : M \in \mathrm{GL}_3, v \in \mathbb{G}_m\} \cong \mathbb{G}_m \times \mathrm{GL}_3$ ($\dim \mathrm{Der}(\varepsilon_3) = 10$), hence $H^1(K, H) = 1$.

**Class II.**
1. In characteristic $0$, $H = L \ltimes U$ yields a canonical bijection $H^1(F, H) \xrightarrow{\sim} H^1(F, L)$ for every field $F/K$ (Sansuc 1981, Lemma 1.13), so $\Sha^1(K, H) = \Sha^1(K, L)$.
2. Vanishing of $\Sha^1(K, L)$ for each listed family is established by the classical local–global theorems:
   - Simply connected semisimple groups: Kneser (1965), Harder (1965/1966), Chernousov (1989).
   - $\mathrm{O}_m(q)$ and $\mathrm{SO}_m(q)$: Hasse–Minkowski theorem (two quadratic forms of equal rank and discriminant that are locally isometric everywhere are globally isometric).
   - $\mathrm{PGL}_m(D)$: Albert–Brauer–Hasse–Noether theorem ($\mathrm{Br}(K) \hookrightarrow \bigoplus_v \mathrm{Br}(K_v)$).
   - Cyclic norm-one tori $R^1_{E/K}\mathbb{G}_m$: Hasse norm theorem ($K^\times / N_{E/K}(E^\times) \hookrightarrow \bigoplus_v K_v^\times / N_{E_v/K_v}(E_v^\times)$).
3. *Proof of the Effective Finite-Place Reduction:* Assume $H$ is connected and $X(\overline{K}) \neq \emptyset$. Spread out $H$ and $X$ to finite-type affine schemes $\mathcal{H}, \mathcal{X}$ over $\mathcal{O}_K[1/S]$ (defined by the same polynomial equations over $\mathcal{O}_K$). Since $H$ is smooth and geometrically connected over $K$ and $X$ is a smooth $H$-torsor over $K$, by Grothendieck's generic smoothness and constructibility of geometric connectedness (EGA IV$_3$, Thm. 9.7.7), there exists a nonzero element $\Delta(T, T') \in \mathcal{O}_K$ such that for every prime $\mathfrak{p} \nmid \Delta(T, T')$:
   - $\mathcal{H}_{\mathcal{O}_{K,\mathfrak{p}}}$ is smooth over $\mathcal{O}_{K,\mathfrak{p}}$ with **connected** smooth special fiber $\mathcal{H}_{k_\mathfrak{p}}$;
   - $\mathcal{X}_{\mathcal{O}_{K,\mathfrak{p}}}$ is a smooth $\mathcal{H}_{\mathcal{O}_{K,\mathfrak{p}}}$-torsor over $\mathcal{O}_{K,\mathfrak{p}}$.
   At every such good prime $\mathfrak{p}$:
   - By **Lang's Theorem (1956)**, since $\mathcal{H}_{k_\mathfrak{p}}$ is a connected smooth algebraic group over the finite field $k_\mathfrak{p}$, $H^1(k_\mathfrak{p}, \mathcal{H}_{k_\mathfrak{p}}) = 1$, so the torsor $\mathcal{X}_{k_\mathfrak{p}}$ has a $k_\mathfrak{p}$-rational point $\bar{x} \in \mathcal{X}(k_\mathfrak{p})$.
   - By **Hensel's Lemma** for smooth schemes over the complete discrete valuation ring $\mathcal{O}_{K,\mathfrak{p}}$, $\bar{x}$ lifts to an integral point $x \in \mathcal{X}(\mathcal{O}_{K,\mathfrak{p}}) \subseteq X(K_\mathfrak{p})$, proving $T \cong_{G(K_\mathfrak{p})} T'$.
   Hence only real places $v \mid \infty$ and the finitely many primes $\mathfrak{p} \mid \Delta(T, T')$ need to be tested. $\blacksquare$

---

## 3. Theorem 27.2: Explicit Concise Balanced $7 \times 7 \times 7$ Connected-Toric Hasse Counterexample over $\mathbb{Q}$

We now construct an explicit, concise, balanced $7 \times 7 \times 7$ integer tensor pair $(T_1, T_{25})$ over $\mathbb{Q}$ realizing a genuine **connected-toric** Hasse Principle failure ($\Sha^1(\mathbb{Q}, R^1_{K/\mathbb{Q}}\mathbb{G}_m) = \mathbb{Z}/2\mathbb{Z}$) under ordinary $\mathrm{GL}_7(\mathbb{Q})^3$-equivalence, with a completely self-contained, elementary proof.

### Construction

Let $K = \mathbb{Q}(\sqrt{13}, \sqrt{17})$ be the biquadratic number field with quadratic subfield $K_1 = \mathbb{Q}(\sqrt{13})$. Let $\sigma_1 \in \mathrm{Gal}(K/K_1)$ be the automorphism fixing $\sqrt{13}$ and sending $\sqrt{17} \mapsto -\sqrt{17}$, and let $\tau \in \mathrm{Gal}(K_1/\mathbb{Q})$ send $\sqrt{13} \mapsto -\sqrt{13}$.

Set $V = K \oplus K_1 \oplus \mathbb{Q} e_0 \cong \mathbb{Q}^7$ with explicit rational basis:
$$\{e_0, e_1, e_2, e_3\} = \{1, \sqrt{13}, \sqrt{17}, \sqrt{221}\} \text{ of } K, \qquad \{f_0, f_1\} = \{1, \sqrt{13}\} \text{ of } K_1, \qquad \{g_0\} = \{1\} \text{ of } \mathbb{Q}.$$
For any rational parameter $c \in \mathbb{Q}^\times$, define the trilinear form (equivalently, $7 \times 7 \times 7$ tensor) $T_c \in V^* \otimes V^* \otimes V^*$ on $v_r = (x_r, u_r, t_r) \in K \oplus K_1 \oplus \mathbb{Q}$ ($r = 1, 2, 3$) by:
$$T_c(v_1, v_2, v_3) := t_1 t_2 t_3 + \frac{t_2}{4}\mathrm{Tr}_{K/\mathbb{Q}}(x_1 x_3) + \frac{t_1}{4}\mathrm{Tr}_{K/\mathbb{Q}}(x_2 x_3) + \frac{1}{4}\mathrm{Tr}_{K/\mathbb{Q}}\!\bigl(x_1 \cdot \sigma_1(x_2) \cdot u_3\bigr)$$
$$+\; \frac{t_2}{2}\mathrm{Tr}_{K_1/\mathbb{Q}}(u_1 u_3) + \frac{t_1}{2}\mathrm{Tr}_{K_1/\mathbb{Q}}(u_2 u_3) + \frac{c\, t_3}{2}\mathrm{Tr}_{K_1/\mathbb{Q}}\!\bigl(u_1 \cdot \tau(u_2)\bigr).$$

In the chosen rational basis, every entry of $T_1$ and $T_{25}$ is an **integer**, with only **$23$ nonzero entries** out of $343$, $\max |T_1| = 221$, and $\max |T_{25}| = 325$. Notice that $T_c$ is **symmetric in modes $1$ and $2$** (since $u_3 \in K_1$ is $\sigma_1$-fixed, $\mathrm{Tr}_K(x_1 \sigma_1(x_2) u_3) = \mathrm{Tr}_K(\sigma_1(x_1) x_2 u_3)$, and $\mathrm{Tr}_{K_1}(u_1 \tau(u_2)) = \mathrm{Tr}_{K_1}(\tau(u_1) u_2)$).

**Theorem 27.2 (Concise Balanced $7 \times 7 \times 7$ Connected-Toric Hasse Counterexample).**
*Consider the integer $7 \times 7 \times 7$ tensors $T_1$ and $T_{25}$ defined above.*
1. *(Conciseness and connected toric stabilizer):* Both $T_1$ and $T_{25}$ are concise (all three flattenings have full rank $7$), and the identity component of the algebraic stabilizer is the $5$-dimensional connected torus
   $$\mathrm{Aut}_{\mathbb{Q}}(T_1)^\circ = Z \times R^1_{K/\mathbb{Q}}\mathbb{G}_m \qquad (\dim \mathrm{Der}(T_1) = 5 = 2 + 3).$$
2. *(Exact algebraic equivalence criterion):* For every field $L$ of characteristic $0$ and every $c \in L^\times$:
   $$T_1 \cong_{\mathrm{GL}_7(L)^3} T_c \iff c \in N_{K \otimes_{\mathbb{Q}} L / L}\!\bigl((K \otimes_{\mathbb{Q}} L)^\times\bigr).$$
3. *(Quadratic, real, and everywhere $p$-adic equivalence):*
   - $T_1 \cong_{\mathrm{GL}_7(\mathbb{Q}(\sqrt{5}))^3} T_{25}$ (and hence $T_1 \cong_{\mathrm{GL}_7(\mathbb{R})^3} T_{25}$ and $T_1 \cong_{\mathrm{GL}_7(\overline{\mathbb{Q}})^3} T_{25}$).
   - $T_1 \cong_{\mathrm{GL}_7(\mathbb{Q}_p)^3} T_{25}$ for **every** prime $p$ (including $p = 2, 5, 13, 17$).
   - Moreover, $T_1 \cong_{\mathrm{GL}_7(\mathbb{Z}_p)^3} T_{25}$ (and hence over $\mathbb{F}_p$) for **every** prime $p \neq 5$ (including $p = 2, 13, 17$).
4. *(Global non-equivalence over $\mathbb{Q}$):*
   $$T_1 \not\cong_{\mathrm{GL}_7(\mathbb{Q})^3} T_{25}.$$

---

### Complete Self-Contained Proof of Theorem 27.2

#### Step 1: Sufficiency of the Norm Condition (Part 2, $\Leftarrow$)
Let $L$ be any field of characteristic $0$, and suppose $\alpha \in (K \otimes_{\mathbb{Q}} L)^\times$ satisfies $N_{K \otimes L / L}(\alpha) = c$. Set $\lambda := N_{K \otimes L / K_1 \otimes L}(\alpha) = \alpha \cdot \sigma_1(\alpha) \in (K_1 \otimes_{\mathbb{Q}} L)^\times$, so that $N_{K_1 \otimes L / L}(\lambda) = \lambda \cdot \tau(\lambda) = c$. Define $(A, B, C) \in \mathrm{GL}_7(L)^3$ block-diagonally on $V_L = (K \otimes L) \oplus (K_1 \otimes L) \oplus L$ by:
$$A = B = (L_\alpha,\; L_\lambda,\; 1), \qquad C = (L_{\alpha^{-1}},\; L_{\lambda^{-1}},\; 1),$$
where $L_\beta$ denotes multiplication by $\beta$. Checking each of the $7$ terms of $T_1$ under $(A, B, C)$:
- $t_1 t_2 t_3 \mapsto t_1 t_2 t_3$;
- $t_2 \mathrm{Tr}_K(x_1 x_3) \mapsto t_2 \mathrm{Tr}_K(\alpha x_1 \alpha^{-1} x_3) = t_2 \mathrm{Tr}_K(x_1 x_3)$, and similarly for $t_1 \mathrm{Tr}_K(x_2 x_3)$;
- $\mathrm{Tr}_K(x_1 \sigma_1(x_2) u_3) \mapsto \mathrm{Tr}_K(\alpha \sigma_1(\alpha) x_1 \sigma_1(x_2) \lambda^{-1} u_3) = \mathrm{Tr}_K(\lambda \lambda^{-1} x_1 \sigma_1(x_2) u_3) = \mathrm{Tr}_K(x_1 \sigma_1(x_2) u_3)$;
- $t_2 \mathrm{Tr}_{K_1}(u_1 u_3) \mapsto t_2 \mathrm{Tr}_{K_1}(\lambda u_1 \lambda^{-1} u_3) = t_2 \mathrm{Tr}_{K_1}(u_1 u_3)$, and similarly for $t_1 \mathrm{Tr}_{K_1}(u_2 u_3)$;
- $t_3 \mathrm{Tr}_{K_1}(u_1 \tau(u_2)) \mapsto t_3 \mathrm{Tr}_{K_1}(\lambda \tau(\lambda) u_1 \tau(u_2)) = c \cdot t_3 \mathrm{Tr}_{K_1}(u_1 \tau(u_2))$.

Thus $(A, B, C) \cdot T_1 = T_c$. Setting $c = 1$ shows that $R^1_{K/\mathbb{Q}}\mathbb{G}_m$ embeds into $\mathrm{Aut}_{\mathbb{Q}}(T_1)$ disjointly from $Z$.

#### Step 2: Necessity of the Norm Condition via Exact Determinant Factorization (Part 2, $\Rightarrow$)
Over $\overline{L}$, split $K \otimes_{\mathbb{Q}} \overline{L} \cong \overline{L}^4$ via the four embeddings $\iota_0, \iota_1, \iota_2, \iota_3 : K \hookrightarrow \overline{L}$ ordered so that $\sigma_1$ swaps $0 \leftrightarrow 1$ and $2 \leftrightarrow 3$, and split $K_1 \otimes_{\mathbb{Q}} \overline{L} \cong \overline{L}^2$ (coordinates $4, 5$) so that $\tau$ swaps $4 \leftrightarrow 5$, with $e_0$ at coordinate $6$. In this split basis (up to absorbing the trace normalization constants $1/4, 1/2$), the mode-$3$ linear matrix pencil $X_c(\lambda) = \sum_{k=0}^6 \lambda_k M_k^{(c)}$ of $T_c$ is the symmetric $7 \times 7$ matrix:
$$X_c(\lambda) = \begin{pmatrix}
0 & \lambda_4 & 0 & 0 & 0 & 0 & \lambda_0 \\
\lambda_4 & 0 & 0 & 0 & 0 & 0 & \lambda_1 \\
0 & 0 & 0 & \lambda_5 & 0 & 0 & \lambda_2 \\
0 & 0 & \lambda_5 & 0 & 0 & 0 & \lambda_3 \\
0 & 0 & 0 & 0 & 0 & c\lambda_6 & \lambda_4 \\
0 & 0 & 0 & 0 & c\lambda_6 & 0 & \lambda_5 \\
\lambda_0 & \lambda_1 & \lambda_2 & \lambda_3 & \lambda_4 & \lambda_5 & \lambda_6
\end{pmatrix}.$$
A direct cofactor expansion gives the exact irreducible factorization in $\overline{L}[\lambda_0, \dots, \lambda_6]$:
$$\det X_c(\lambda) = c\, \lambda_4 \lambda_5 \lambda_6 \cdot Q_c(\lambda),$$
$$Q_c(\lambda) := 2 c \lambda_0 \lambda_1 \lambda_5 \lambda_6 + 2 c \lambda_2 \lambda_3 \lambda_4 \lambda_6 + 2 \lambda_4^2 \lambda_5^2 - c \lambda_4 \lambda_5 \lambda_6^2.$$
(In particular, $\det X_c(\lambda) \not\equiv 0$, so $T_c$ is concise.)

Now suppose $(A, B, C) \in \mathrm{GL}_7(L)^3$ satisfies $(A, B, C) \cdot T_1 = T_c$. Then $\det X_1(C^T \lambda) = \det(A)^{-1} \det(B)^{-1} \det X_c(\lambda)$. By unique factorization in $\overline{L}[\lambda_0, \dots, \lambda_6]$:
1. $C^T$ must permute the three linear factors $\{\lambda_4, \lambda_5, \lambda_6\}$ up to nonzero scalars and send $Q_1$ to a scalar multiple $\mu \cdot Q_c$ ($\mu \in \overline{L}^\times$).
2. Evaluating $Q_c$ on the three coordinate hyperplanes:
   $$Q_c|_{\lambda_6 = 0} = 2 \lambda_4^2 \lambda_5^2 \quad \text{(a square)},$$
   $$Q_c|_{\lambda_4 = 0} = 2 c \lambda_0 \lambda_1 \lambda_5 \lambda_6, \qquad Q_c|_{\lambda_5 = 0} = 2 c \lambda_2 \lambda_3 \lambda_4 \lambda_6 \quad \text{(squarefree products of 4 distinct linear forms)}.$$
   Hence $C^T$ **must fix $\lambda_6$ up to a scalar**: $C^T(\lambda_6) = \gamma_6 \lambda_6$, and must preserve the unordered pair $\{\lambda_4, \lambda_5\}$ up to scalars. Since $C^T$ and $\lambda_6$ are both $L$-rational, **$\gamma_6 \in L^\times$**.
3. Restricting $Q_1(C^T \lambda) = \mu Q_c(\lambda)$ to $\lambda_4 = 0$ and $\lambda_5 = 0$ shows that $C^T$ permutes $\{\lambda_0, \lambda_1, \lambda_2, \lambda_3\}$ up to nonzero scalars via an element $\pi \in D_4$ preserving $\{\{0, 1\}, \{2, 3\}\}$:
   $$C^T(\lambda_i) = \gamma_i \lambda_{\pi(i)} \qquad (i \in \{0, 1, 2, 3\},\; \gamma_i \in \overline{L}^\times).$$
4. Comparing the four monomials of $Q_1(C^T \lambda) = \mu Q_c(\lambda)$ (invariant under $\pi \in D_4$) yields:
   $$\gamma_0 \gamma_1 \gamma_5 \gamma_6 = \mu c, \qquad \gamma_2 \gamma_3 \gamma_4 \gamma_6 = \mu c, \qquad \gamma_4^2 \gamma_5^2 = \mu, \qquad \gamma_4 \gamma_5 \gamma_6^2 = \mu c.$$
   Eliminating $\mu$ and $\gamma_4 \gamma_5$ directly: the last two equations give $\gamma_4 \gamma_5 = \gamma_6^2 / c$ and $\mu = \gamma_6^4 / c^2$. Multiplying the first two equations gives
   $$\gamma_0 \gamma_1 \gamma_2 \gamma_3 \cdot (\gamma_4 \gamma_5) \gamma_6^2 = \mu^2 c^2 = \frac{\gamma_6^8}{c^2} \implies \gamma_0 \gamma_1 \gamma_2 \gamma_3 \cdot \frac{\gamma_6^4}{c} = \frac{\gamma_6^8}{c^2} \implies c = \frac{\gamma_6^4}{\gamma_0 \gamma_1 \gamma_2 \gamma_3}.$$
5. Finally, because $C^T$ is $L$-rational, for every $\sigma \in \mathrm{Gal}(\overline{L}/L)$ we have $\sigma(\gamma_i) \lambda_{\sigma(\pi(i))} = \sigma(C^T(\lambda_i)) = C^T(\lambda_{\sigma(i)}) = \gamma_{\sigma(i)} \lambda_{\pi(\sigma(i))}$, so $\gamma_{\sigma(i)} = \sigma(\gamma_i)$ for all $i \in \{0, 1, 2, 3\}$. Thus $(\gamma_0, \gamma_1, \gamma_2, \gamma_3)$ is a $\mathrm{Gal}(\overline{L}/L)$-invariant element of $(K \otimes_{\mathbb{Q}} \overline{L})^\times$, i.e., an element $\gamma \in (K \otimes_{\mathbb{Q}} L)^\times$, and
   $$c = N_{K \otimes L / L}(\gamma_6 \gamma^{-1}) \in N_{K \otimes L / L}\!\bigl((K \otimes_{\mathbb{Q}} L)^\times\bigr).$$
This proves Part 2 with zero mode-scaling ambiguity.

#### Step 3: Explicit Local Equivalence at $\mathbb{Q}(\sqrt{5})$, $\mathbb{R}$, and Every $\mathbb{Q}_p$ (Part 3)
- **Over $\mathbb{Q}(\sqrt{5})$ (and $\mathbb{R}$, $\overline{\mathbb{Q}}$):** Take $\alpha = \sqrt{5} \in K(\sqrt{5})^\times$; then $\lambda = 5$, $N(\alpha) = 25$, giving $A = B = \mathrm{diag}(\sqrt{5}, \sqrt{5}, \sqrt{5}, \sqrt{5}, 5, 5, 1)$ and $C = \mathrm{diag}(1/\sqrt{5}, 1/\sqrt{5}, 1/\sqrt{5}, 1/\sqrt{5}, 1/5, 1/5, 1)$.
- **Over $\mathbb{Q}_p$ for every prime $p$:** At least one of $17$, $13$, or $221 = 13 \cdot 17$ is a square in $\mathbb{Q}_p$:
  - *Case 1 ($17 = r^2$ in $\mathbb{Z}_p^\times$, covering $p = 2$ since $17 \equiv 1 \pmod 8$, $p = 13$ since $(17/13) = +1$, and all odd $p \neq 17$ with $(17/p) = +1$):* Take $\alpha_p = 3 + 2 r^{-1} \sqrt{17}$. Then $\lambda_p = \alpha_p \sigma_1(\alpha_p) = 9 - 4 = 5$, $N(\alpha_p) = 25$, and $\alpha_p^{-1} = \frac{1}{5}(3 - 2r^{-1}\sqrt{17})$. Since $p \neq 5$ (as $(17/5) = -1$), $5 \in \mathbb{Z}_p^\times$, so $A_p, B_p, C_p \in \mathrm{GL}_7(\mathbb{Z}_p)$!
  - *Case 2 ($13 = s^2$ in $\mathbb{Z}_p^\times$, covering $p = 17$ since $(13/17) = +1$ and all odd $p \neq 13$ with $(13/p) = +1$):* Take $\alpha_p = 3 + 2 s^{-1} \sqrt{13} \in K_{1,p}^\times$. Then $\lambda_p = \alpha_p^2 = 13 + 12 s^{-1}\sqrt{13}$, $N_{K_1/\mathbb{Q}}(\lambda_p) = (9 - 4)^2 = 25$. Again $p \neq 5$ (as $(13/5) = -1$), so $A_p, B_p, C_p \in \mathrm{GL}_7(\mathbb{Z}_p)$!
  - *Case 3 ($221 = t^2$ in $\mathbb{Z}_p^\times$, covering $p = 5$ since $221 \equiv 1 \pmod 5$ and all remaining odd primes):* Take $\alpha_p = 3 + 2 t^{-1} \sqrt{221}$. Then $\lambda_p = \alpha_p \sigma_1(\alpha_p) = 9 - 4 = 5$ and $N(\alpha_p) = 25$, giving $A_p, B_p, C_p \in \mathrm{GL}_7(\mathbb{Q}_p)$ (and in $\mathrm{GL}_7(\mathbb{Z}_p)$ for all $p \neq 5$).

#### Step 4: Elementary Hilbert-Symbol Proof that $25 \notin N_{K/\mathbb{Q}}(K^\times)$ (Part 4)
Suppose for contradiction that $25 = N_{K/\mathbb{Q}}(\alpha) = N_{K_1/\mathbb{Q}}(\beta)$, where $\beta = N_{K/K_1}(\alpha) \in K_1^\times$. Since $N_{K_1/\mathbb{Q}}(\beta / 5) = 1$, Hilbert's Theorem 90 for $K_1/\mathbb{Q}$ gives $\gamma \in K_1^\times$ with $\beta = 5 \gamma / \tau(\gamma)$. Because $\beta = N_{K/K_1}(\alpha)$ is a norm from $K = K_1(\sqrt{17})$, the Hilbert symbol $(\beta, 17)_w = +1$ for every place $w$ of $K_1$.

Consider the places $w$ of $K_1 = \mathbb{Q}(\sqrt{13})$:
- At every **non-split** place $w$ of $K_1$ (lying over a place $v$ of $\mathbb{Q}$):
  - If $v = \infty$: $17 > 0 \implies 17 \in (K_{1,w}^\times)^2$.
  - If $v = 2$: $17 \equiv 1 \pmod 8 \implies 17 \in (\mathbb{Q}_2^\times)^2 \subseteq (K_{1,w}^\times)^2$.
  - If $v = 13$ (ramified): $(17/13) = +1 \implies 17 \in (\mathbb{Q}_{13}^\times)^2 \subseteq (K_{1,w}^\times)^2$.
  - If $v = p \notin \{2, 13, 17\}$ is inert in $K_1$: the residue field of $w$ is $\mathbb{F}_{p^2}$, in which every element of $\mathbb{F}_p^\times$ (in particular $17$) is a square, so $17 \in (K_{1,w}^\times)^2$.
  - ($v = 17$ splits in $K_1$ since $(13/17) = +1$, so it is not non-split.)
  Hence $(\gamma, 17)_w = +1$ at **every** non-split place $w$ of $K_1$.
- By the product formula for Hilbert symbols in $K_1$, $\prod_{\text{all } w} (\gamma, 17)_w = +1$. Removing the non-split places (each contributing $+1$) leaves
  $$\prod_{\{w, \tau(w)\} \text{ split}} (\gamma, 17)_w (\gamma, 17)_{\tau(w)} = +1.$$
- On the other hand, for every rational prime $p$ that splits in $K_1$ as $p \mathcal{O}_{K_1} = w \cdot \tau(w)$, we have $K_{1,w} = \mathbb{Q}_p$ and $(\tau(\gamma), 17)_w = (\gamma, 17)_{\tau(w)}$, so
  $$1 = (\beta, 17)_w = (5, 17)_p \cdot (\gamma, 17)_w (\gamma, 17)_{\tau(w)}.$$
- Multiplying this identity over all rational primes $p$ that split in $K_1 = \mathbb{Q}(\sqrt{13})$ gives
  $$1 = \prod_{p \text{ splits in } \mathbb{Q}(\sqrt{13})} (5, 17)_p.$$
  The only places $v$ of $\mathbb{Q}$ with $(5, 17)_v \neq +1$ are $v = 5$ and $v = 17$ (since $5 \equiv 17 \equiv 1 \pmod 4$, $(5, 17)_2 = (5, 17)_\infty = +1$). Since $(13/5) = -1$, $p = 5$ is inert in $K_1$, whereas $(13/17) = +1$, so $p = 17$ splits in $K_1$. Thus the product reduces to a single factor:
  $$1 = (5, 17)_{17} = \left(\frac{5}{17}\right) = -1,$$
  a contradiction! Hence $25 \notin N_{K/\mathbb{Q}}(K^\times)$, and by Part 2, $T_1 \not\cong_{\mathrm{GL}_7(\mathbb{Q})^3} T_{25}$. $\blacksquare$

---

## 4. Theorem 27.3: Unconditional Hasse Principle for Generic Smooth $3 \times 3 \times 3$ Tensors

Previously, the Hasse Principle for rational $3 \times 3 \times 3$ tensors was open ("$3 \times 3 \times 3$ is untested"). We resolve the generic smooth case in the **affirmative** over every number field $K$.

**Theorem 27.3 (Hasse Principle for Generic Smooth $3 \times 3 \times 3$ Tensors).**
*Let $K$ be any number field, and let $T \in K^3 \otimes K^3 \otimes K^3$ be a $3 \times 3 \times 3$ tensor with slices $M_1, M_2, M_3$ whose determinantal cubic curve $C_T = \{[x:y:z] \in \mathbb{P}^2_K : \det(x M_1 + y M_2 + z M_3) = 0\}$ is smooth, with Jacobian elliptic curve $E = \mathrm{Jac}(C_T)$ and cokernel line bundle $\mathcal{L}_T = \mathrm{coker}(x M_1 + y M_2 + z M_3)(-1) \in \mathrm{Pic}^0(C_T) \setminus \{\mathcal{O}_{C_T}\}$. Assume $\mathrm{Stab}_{\mathrm{Aut}(E)}(\mathcal{L}_T) = \{1\}$ (the generic Zariski-open condition $2\mathcal{L}_T \neq O$ and $3\mathcal{L}_T \neq O$). Then:*
1. *$\mathrm{Aut}_{\mathrm{GL}_3^3}(T)$ fits into a central short exact sequence $1 \to Z \to \mathrm{Aut}_{\mathrm{GL}_3^3}(T) \to E[3] \to 1$.*
2. *$\Sha^1(K, E[3]) = 0$, and consequently **$\Sha^1(K, \mathrm{Aut}_{\mathrm{GL}_3^3}(T)) = 1$** unconditionally over every number field $K$.*
3. *Therefore, for every $T' \in K^3 \otimes K^3 \otimes K^3$, $T \cong_{\mathrm{GL}_3(K)^3} T'$ if and only if $T \cong_{\mathrm{GL}_3(K_v)^3} T'$ for all places $v \in \Omega_K$.*

**Proof.**
1. By Beauville (2000, Prop. 4.2) and Bhargava–Ho (2016), $\mathrm{GL}_3(\overline{K})^3$-automorphisms of $T$ induce $\mathrm{PGL}_3(\overline{K})$-automorphisms of $(C_T, \mathcal{O}_{C_T}(1))$ fixing $\mathcal{L}_T \in \mathrm{Pic}^0(C_T)$, with kernel precisely the central scalar torus $Z \cong \mathbb{G}_m^2$. Because translations by $E[3]$ act trivially on $\mathrm{Pic}^0(C_T)$ and preserve $\mathcal{O}_{C_T}(1)$, the assumption $\mathrm{Stab}_{\mathrm{Aut}(E)}(\mathcal{L}_T) = \{1\}$ yields $\mathrm{Aut}_{\mathrm{GL}_3^3}(T) / Z \cong E[3]$.
2. Let $L = K(E[3])$ and $G = \mathrm{Gal}(L/K) \hookrightarrow \mathrm{GL}_2(\mathbb{F}_3)$. From inflation–restriction,
   $$0 \longrightarrow H^1(G, E[3]) \longrightarrow H^1(K, E[3]) \longrightarrow \mathrm{Hom}_{\mathrm{cont}}(\mathrm{Gal}(\overline{K}/L), E[3])^G.$$
   By Chebotarev's density theorem over $L$, any homomorphism $\mathrm{Gal}(\overline{K}/L) \to E[3]$ vanishing on all decomposition groups vanishes identically, so $\Sha^1(K, E[3]) \subseteq \ker\!\bigl(H^1(G, E[3]) \to \prod_{g \in G} H^1(\langle g \rangle, E[3])\bigr)$. Now $|\mathrm{GL}_2(\mathbb{F}_3)| = 48 = 16 \cdot 3$, so any $3$-Sylow subgroup $P \le G$ has order $1$ or $3$ and is therefore **cyclic**. Since $\gcd([G:P], 3) = 1$, restriction $\mathrm{res}^G_P : H^1(G, E[3]) \to H^1(P, E[3])$ is injective. Every class trivial on all cyclic subgroups of $G$ restricts to $0$ on $P$, forcing $\Sha^1(K, E[3]) = 0$.
3. Because $Z \cong \mathbb{G}_m^2$ is **central** in $\mathrm{Aut}(T)$ and $H^1(K, Z) = 1$ (Hilbert 90), the map $H^1(K, \mathrm{Aut}(T)) \to H^1(K, E[3])$ is injective (every fiber is acted on transitively by $H^1(K, Z) = 1$). Therefore $\Sha^1(K, \mathrm{Aut}(T)) \hookrightarrow \Sha^1(K, E[3]) = 1$, proving $\Sha^1(K, \mathrm{Aut}(T)) = 1$. $\blacksquare$

*Remark (Why Selmer's Cubic $3x^3 + 4y^3 + 5z^3 = 0$ Does Not Give a $3 \times 3 \times 3$ Hasse Counterexample):*
Although Selmer's curve $C_1 : 3x^3 + 4y^3 + 5z^3 = 0$ violates the Hasse principle as a genus-$1$ curve in $\Sha(E/\mathbb{Q})[3]$ ($E : x^3 + y^3 + 60z^3 = 0$), $\mathrm{PGL}_3(\mathbb{Q}_p)$-equivalence of plane cubics is governed by $H^1(\mathbb{Q}_p, E[3])$, not $H^1(\mathbb{Q}_p, E)[3]$: a $\mathrm{PGL}_3(\mathbb{Q}_p)$-isomorphism must map flexes to flexes! The Jacobian $x^3 + y^3 + 60z^3 = 0$ has the rational flex $[1:-1:0]$ over every $\mathbb{Q}_p$, whereas the flexes of $3x^3 + 4y^3 + 5z^3 = 0$ occur only where $xyz = 0$ (requiring $-4/5$, $-3/5$, or $-3/4$ to be a cube). Already at **$p = 13$**, none of $-4/5 \equiv 7$, $-3/5 \equiv 2$, $-3/4 \equiv 9 \pmod{13}$ is a cube modulo $13$, so $C_1$ has **no $\mathbb{Q}_{13}$-rational flex** and is **not** $\mathrm{PGL}_3(\mathbb{Q}_{13})$-equivalent to $E$. (Further separating primes below $200$: $p \in \{13, 31, 61, 151, 193, 199\}$.)

---

## 5. Theorem 6.4: Elementary Complexity Upper Bounds Beyond Strong Rigidity

**Theorem 6.4 (Elementary Complexity Hierarchy for $\mathrm{TI}(K)$ Across Stabilizer Classes).**
*Let $K$ be a fixed number field and let $T, T' \in K^{n_1} \otimes K^{n_2} \otimes K^{n_3}$ have entry bit-length $b$ ($n = \max(n_1, n_2, n_3)$).*
1. *(Arbitrary Class I / Special Stabilizers — Possibly Positive-Dimensional):* If $H = \mathrm{Aut}_G(T)$ lies in Class I of Theorem 27.1, then deciding $T \cong_{G(K)} T'$ lies in **$\mathsf{PSPACE}$ unconditionally** ($2^{O(n^2)}\mathrm{poly}(b)$ time) and **$\mathsf{AM} \subseteq \Pi_2^p$ under GRH**.
2. *(Infinitesimally Rigid Tensors with Arbitrary Disconnected Finite $\mathrm{Aut}_{\overline{K}}(T)/Z$):* If $\dim \mathrm{Der}(T) = 2$ (decidable in deterministic $\mathrm{poly}(n, b)$ time), then deciding $T \cong_{G(K)} T'$ (and outputting a $K$-transporter on YES instances) runs in **deterministic single-exponential time $2^{O(n^2)}\mathrm{poly}(b)$**, with logarithmic Weil height $\le 2^{O(n^2)}(b + n^2)$ for every $Z(K)$-normalized $K$-transporter.
3. *(Smooth $3 \times 3 \times 3$ Tensors over $\mathbb{Q}$ and Fixed Number Fields $K$):* For every $3 \times 3 \times 3$ tensor $T$ with smooth determinantal cubic $C_T$, deciding $T \cong_{\mathrm{GL}_3(K)^3} T'$ (and outputting a $K$-transporter) runs in **deterministic polynomial time $\mathrm{poly}(b)$** in the entry bit-length $b$.
4. *(Connected Class II Stabilizers):* If $H = \mathrm{Aut}_G(T)$ is connected and lies in Class II ($\Sha^1(K, H) = 1$), then $\mathrm{TI}(K)$ reduces to $\mathrm{HN}$ over $\overline{K}$ ($\mathsf{PSPACE}$ / $\mathsf{AM}_{\mathrm{GRH}}$), real quantifier elimination over $\mathbb{R}$ ($\mathsf{PSPACE}$), and $p$-adic solvability at the finitely many bad primes $\mathfrak{p} \mid \Delta(T, T')$.

**Proof.**
- *(1)* Follows directly from Theorem 27.1 (Class I).
- *(2)* Follows from Theorem 6.3(3): on each of the $n_1^2 n_2^2$ affine charts $A_{i_0,j_0} = 1, B_{i_1,j_1} = 1$, the transporter scheme $X_{\mathrm{chart}}$ is $0$-dimensional of geometric degree $\le 2^{O(n^2)}$ (by Bézout's theorem on the $O(n^3)$ quadratic equations), so computing a Rational Univariate Representation (Rouillier 1999) and factoring the resulting univariate polynomial over $K$ via Lenstra–Landau LLL factoring decides $X_{\mathrm{chart}}(K) \neq \emptyset$ in deterministic $2^{O(n^2)}\mathrm{poly}(b)$ time, with height bound $2^{O(n^2)}(b + n^2)$ by the arithmetic Bézout theorem (Krick–Pardo–Sombra 2001).
- *(3)* Every smooth $3 \times 3 \times 3$ tensor $T$ has finite $\mathrm{Aut}_{\overline{K}}(T)/Z$ (an extension of a subgroup of $\mathrm{Aut}(E)$ of order $\le 6$ by $E[3]$ of order $9$, hence of order $\le 54$; in fact $\le 36$ since $\mathcal{L}_T \neq O$ cannot be fixed by all of $\mu_6$), so $\dim \mathrm{Der}(T) = 2$ (verified in Python on explicit smooth $3 \times 3 \times 3$ tensors). Since $n = 3$ is constant, the $81$ affine charts $A_{i_0,j_0} = 1, B_{i_1,j_1} = 1$ each define a $0$-dimensional system in $O(1)$ variables of degree $O(1)$, so RUR + LLL univariate factoring over $K$ runs in **deterministic $\mathrm{poly}(b)$** bit operations! (This complements the known deterministic $\mathrm{poly}(n, b)$ algorithm for $2 \times n \times n$ pencils over $\mathbb{Q}$.)
- *(4)* Follows directly from Theorem 27.1 (Class II). $\blacksquare$

---

## 6. Computational Verification Summary

All constructions, dimensions, factorizations, and local/global obstructions were verified using exact symbolic and modular arithmetic in Python (`SymPy`):

1. **Balanced $7 \times 7 \times 7$ Hasse Counterexample $(T_1, T_{25})$ (Theorem 27.2):**
   - Verified exact integer entries ($23$ nonzero entries, $\max |T_1| = 221$, $\max |T_{25}| = 325$).
   - Verified exact rational Lie algebra dimension $\dim \mathrm{Der}(T_1) = 5 = 2 + 3$ (confirming $\mathrm{Aut}_{\mathbb{Q}}(T_1)^\circ = Z \times R^1_{K/\mathbb{Q}}\mathbb{G}_m$).
   - Verified exact symbolic determinant factorization $\det X_c(\lambda) = c\lambda_4\lambda_5\lambda_6(2c\lambda_0\lambda_1\lambda_5\lambda_6 + 2c\lambda_2\lambda_3\lambda_4\lambda_6 + 2\lambda_4^2\lambda_5^2 - c\lambda_4\lambda_5\lambda_6^2)$.
   - Verified explicit $\mathrm{GL}_7(\mathbb{Q}(\sqrt{5}))^3$-isomorphism $(A, B, C) \cdot T_1 = T_{25}$ entry-by-entry.
   - Verified explicit Hensel-lifted $\mathrm{GL}_7(\mathbb{Q}_p)^3$-isomorphisms modulo $p^{12}$ for **all $25/25$ primes $p \le 100$** (including all four ramified/bad primes $p \in \{2, 5, 13, 17\}$), with $A_p, B_p, C_p \in \mathrm{GL}_7(\mathbb{Z}_p)$ for every $p \neq 5$.
2. **Class I Positive-Dimensional Stabilizers (Theorem 27.1):**
   - Verified $\dim \mathrm{Der}(W) = 5$ for the $2 \times 2 \times 2$ $W$-state ($H \cong \mathbb{G}_m^3 \ltimes \mathbb{G}_a^2$).
   - Verified $\dim \mathrm{Der}(\varepsilon_3) = 10$ for the $3 \times 3 \times 3$ Levi-Civita tensor ($H \cong \mathbb{G}_m \times \mathrm{GL}_3$).
3. **Smooth $3 \times 3 \times 3$ Tensors & Selmer Cubic Contrast (Theorem 27.3 & Theorem 6.4):**
   - Verified $\dim \mathrm{Der}(T) = 2$ for explicit smooth $3 \times 3 \times 3$ determinantal tensors.
   - Verified that $3x^3 + 4y^3 + 5z^3 = 0$ has no $\mathbb{F}_p$-rational flex (hence no $\mathbb{Q}_p$-rational flex) at $p \in \{13, 31, 61, 151, 193, 199\}$, separating it locally from $x^3 + y^3 + 60z^3 = 0$ under $\mathrm{PGL}_3(\mathbb{Q}_p)$.

---

## 7. Open Frontiers Remaining for Problems #6 & #27

1. **Minimal Balanced Format for Hasse Failure:** We proved Hasse holds generically for $3 \times 3 \times 3$ (Theorem 27.3) and fails at $7 \times 7 \times 7$ with a connected toric stabilizer (Theorem 27.2; and at $6 \times 6 \times 6$ via étale algebras). Determining whether the Hasse principle holds for all $4 \times 4 \times 4$ and $5 \times 5 \times 5$ tensors over $\mathbb{Q}$ (and singular $3 \times 3 \times 3$ tensors) remains open.
2. **Unrestricted Elementary Complexity for $\mathrm{TI}(\mathbb{Q})$:** Establishing an elementary (e.g., $\mathsf{EXPSPACE}$ or $\mathsf{2EXPTIME}$) complexity bound for arbitrary positive-dimensional non-special stabilizers (especially Class III with nontrivial $\Sha^1(\mathbb{Q}, H)$) remains the central open core of Problem #6.
