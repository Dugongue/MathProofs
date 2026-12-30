# Special-Linear Actions on $d$-Forms, Multi-Symmetry Orbit-Merging Kernels, Ring-Level Centroid Rigidity, and Invariant-Ring Obstructions

---

## Theorem 3.1 (Complete Classification of Multi-Symmetry Orbit-Merging Kernels and Cokernel Dichotomy over Arbitrary Fields)

### Setup and Notation

Let $K$ be an **arbitrary field** (finite or infinite, of arbitrary characteristic $p \ge 0$). Fix an integer $s \ge 1$, a multiplicity tuple $\mathbf{d} = (d_1, \dots, d_s) \in \mathbb{Z}_{\ge 1}^s$ with total order $d := \sum_{j=1}^s d_j \ge 2$, and a dimension tuple $\mathbf{n} = (n_1, \dots, n_s) \in \mathbb{Z}_{\ge 1}^s$. Set
$$L := \operatorname{lcm}(n_1, \dots, n_s), \qquad g_d := \gcd(d_1, \dots, d_s).$$
Let $V_j := K^{n_j}$ ($1 \le j \le s$) and consider the ambient tensor space $V_{\mathrm{full}} := \bigotimes_{j=1}^s (V_j^*)^{\otimes d_j}$ under the linear actions of
$$G_{\mathrm{diag}} := \prod_{j=1}^s \mathrm{GL}_{n_j}(K), \qquad S_{\mathrm{diag}} := \prod_{j=1}^s \mathrm{SL}_{n_j}(K),$$
$$G_{\mathrm{full}} := \prod_{j=1}^s \mathrm{GL}_{n_j}(K)^{d_j}, \qquad S_{\mathrm{full}} := \prod_{j=1}^s \mathrm{SL}_{n_j}(K)^{d_j},$$
related by the partition-symmetric block-diagonal embedding
$$\iota : G_{\mathrm{diag}} \hookrightarrow G_{\mathrm{full}}, \qquad (g_1, \dots, g_s) \longmapsto \big(\underbrace{g_1, \dots, g_1}_{d_1},\; \dots,\; \underbrace{g_s, \dots, g_s}_{d_s}\big),$$
which restricts to $\iota : S_{\mathrm{diag}} \hookrightarrow S_{\mathrm{full}}$.

The scalar kernels of the linear actions on $V_{\mathrm{full}}$ are
$$K_{\mathrm{diag}} := \left\{(c_1 I_{n_1}, \dots, c_s I_{n_s}) \in G_{\mathrm{diag}} : \prod_{j=1}^s c_j^{d_j} = 1\right\},$$
$$K_{\mathrm{full}} := \left\{\big((a_{j,i} I_{n_j})_{i=1}^{d_j}\big)_{j=1}^s \in G_{\mathrm{full}} : \prod_{j=1}^s \prod_{i=1}^{d_j} a_{j,i} = 1\right\},$$
with determinant images
$$Z_{\mathrm{diag}} := \det(K_{\mathrm{diag}}) = \left\{(c_1^{n_1}, \dots, c_s^{n_s}) : c_j \in K^\times,\; \prod_{j=1}^s c_j^{d_j} = 1\right\} \le (K^\times)^s,$$
$$Z_{\mathrm{full}} := \det(K_{\mathrm{full}}) = \left\{\big((a_{j,i}^{n_j})_{i=1}^{d_j}\big)_{j=1}^s : a_{j,i} \in K^\times,\; \prod_{j=1}^s \prod_{i=1}^{d_j} a_{j,i} = 1\right\} \le (K^\times)^d.$$
Define the **rigid determinant-charge groups**
$$Q_{\mathrm{diag}}(\mathbf{n}, \mathbf{d}, K) := (K^\times)^s / Z_{\mathrm{diag}}, \qquad Q_{\mathrm{full}}(\mathbf{n}, \mathbf{d}, K) := (K^\times)^d / Z_{\mathrm{full}},$$
and the induced **orbit-charge homomorphism**
$$\iota_* : Q_{\mathrm{diag}}(\mathbf{n}, \mathbf{d}, K) \longrightarrow Q_{\mathrm{full}}(\mathbf{n}, \mathbf{d}, K), \qquad (\alpha_1, \dots, \alpha_s) Z_{\mathrm{diag}} \longmapsto \big((\alpha_j)_{i=1}^{d_j}\big)_{j=1}^s Z_{\mathrm{full}}.$$
For any positive integer $m$, let $\mu_m(K) := \{\zeta \in K^\times : \zeta^m = 1\}$ denote the group of $m$-th roots of unity in $K$.

### Statement

1. **(Universal Exact Formula for the Orbit-Merging Kernel over Every Field $K$).**
   Over **every** field $K$, the kernel $\ker(\iota_*)$ is a **finite cyclic group** canonically isomorphic to
   $$\ker(\iota_*) \;\cong\; \frac{\mu_L(K) \cap (K^\times)^{g_d}}{\prod_{j=1}^s \mu_{n_j}(K)^{d_j}}.$$
   In particular, $\iota_*$ is injective (faithful orbit embedding, i.e., $\kappa(\mathbf{n}, \mathbf{d}, K) := |\ker(\iota_*)| = 1$) if and only if
   $$\mu_L(K) \cap (K^\times)^{g_d} \;=\; \prod_{j=1}^s \mu_{n_j}(K)^{d_j}.$$
   Whenever a multi-symmetric tensor $T \in V_{\mathrm{full}}$ is $G_{\mathrm{diag}}$-rigid ($\operatorname{Stab}_{G_{\mathrm{diag}}}(T) = K_{\mathrm{diag}}$) and $G_{\mathrm{full}}$-rigid ($\operatorname{Stab}_{G_{\mathrm{full}}}(T) = K_{\mathrm{full}}$), the map sending $S_{\mathrm{diag}}$-orbits inside $G_{\mathrm{diag}} \cdot T$ to $S_{\mathrm{full}}$-orbits inside $G_{\mathrm{full}} \cdot T$ collapses distinct $S_{\mathrm{diag}}$-orbits in exact coset fibers of cardinality $\kappa(\mathbf{n}, \mathbf{d}, K)$.

2. **(Closed-Form Evaluations Across Field Families).**
   - *(a) Finite fields $K = \mathbb{F}_q$:* Let $N := q - 1$. Then
     $$\kappa(\mathbf{n}, \mathbf{d}, \mathbb{F}_q) \;=\; \frac{\gcd\!\big(L,\; N / \gcd(g_d, N)\big)}{\operatorname{lcm}_{1 \le j \le s}\!\big(\gcd(n_j, N) / \gcd(d_j, n_j, N)\big)}.$$
     In the single-block case $s = 1$ ($n_1 = n, d_1 = d$), this reduces to $\kappa(n, d, \mathbb{F}_q) = \frac{\gcd(d_0, n) \gcd(d_0, N/\gamma)}{d_0}$ where $d_0 = \gcd(d, N)$ and $\gamma = \gcd(n, N)$.
   - *(b) Algebraically closed fields $K = \overline{K}$ of characteristic $p \ge 0$:* Writing $m_{p'}$ for the prime-to-$p$ part of $m$ (with $m_{0'} = m$),
     $$\kappa(\mathbf{n}, \mathbf{d}, \overline{K}) \;=\; \frac{L_{p'}}{\operatorname{lcm}_{1 \le j \le s}\!\big((n_j)_{p'} / \gcd(d_j, (n_j)_{p'})\big)}.$$
     Hence $\kappa(\mathbf{n}, \mathbf{d}, \overline{K}) = 1$ if and only if for every prime $\ell \neq p$ dividing $L$, at least one index $j \in \{1, \dots, s\}$ maximizing $v_\ell(n_j)$ satisfies $\ell \nmid d_j$.
   - *(c) Real and rational fields $K \in \{\mathbb{R}, \mathbb{Q}\}$:*
     - For $s = 1$ (symmetric or alternating $d$-forms), $\kappa(n, d, \mathbb{R}) = \kappa(n, d, \mathbb{Q}) = 1$ for **all** $n, d \ge 1$.
     - For general $s \ge 1$,
       $$\kappa(\mathbf{n}, \mathbf{d}, \mathbb{R}) \;=\; \kappa(\mathbf{n}, \mathbf{d}, \mathbb{Q}) \;=\; \begin{cases} 2 & \text{if } 2 \mid L,\;\; 2 \nmid g_d,\;\; \text{and } 2 \mid d_j \text{ for every } j \text{ with } 2 \mid n_j, \\ 1 & \text{otherwise.} \end{cases}$$
       In particular, for alternating matrix spaces $\Lambda^2(K^{n_1}) \otimes K^{n_2}$ ($\mathbf{d} = (2, 1)$) with $n_1$ even and $n_2$ odd (e.g., $\mathbf{n} = (2, 1)$), $\kappa(\mathbf{n}, \mathbf{d}, \mathbb{R}) = \kappa(\mathbf{n}, \mathbf{d}, \mathbb{Q}) = 2$: the embedding $\mathrm{SL}_{n_1} \times \mathrm{SL}_{n_2} \hookrightarrow \mathrm{SL}_{n_1}^2 \times \mathrm{SL}_{n_2}$ merges distinct real (and rational) orbits in pairs.

3. **(Exact Finite-vs.-Infinite Cokernel / Kummer Dichotomy).**
   The cokernel $\operatorname{coker}(\iota_*) = Q_{\mathrm{full}}(\mathbf{n}, \mathbf{d}, K) / \iota_*(Q_{\mathrm{diag}}(\mathbf{n}, \mathbf{d}, K))$ fits into a short exact sequence
   $$1 \longrightarrow \mathcal{K}_{\mathrm{coker}} \longrightarrow \operatorname{coker}(\iota_*) \xrightarrow{\;\overline{\Phi}\;} \prod_{j=1}^s \big(K^\times / (K^\times)^{n_j}\big)^{d_j - 1} \longrightarrow 1,$$
   where $\mathcal{K}_{\mathrm{coker}} := \ker(\overline{\Phi})$ is a quotient of $K^\times / (K^\times)^{g_d}$ (in particular, $\mathcal{K}_{\mathrm{coker}} = 1$ whenever $g_d = 1$). Consequently:
   - $\operatorname{coker}(\iota_*)$ is **finite** over every finite field $\mathbb{F}_q$, over $\mathbb{C}$ and $\mathbb{R}$, and over every $p$-adic field $\mathbb{Q}_p$;
   - $\operatorname{coker}(\iota_*)$ is **infinite** over every number field $K/\mathbb{Q}$ whenever there exists $j \in \{1, \dots, s\}$ with $d_j \ge 2$ and $n_j \ge 2$.

### Proof

**Proof of Part 1.**
Let $\iota_{\det} : (K^\times)^s \to (K^\times)^d$ denote the diagonal map $(\alpha_1, \dots, \alpha_s) \mapsto ((\alpha_j)_{i=1}^{d_j})_{j=1}^s$, and set $\widetilde{Z} := \iota_{\det}^{-1}(Z_{\mathrm{full}}) \le (K^\times)^s$, so that $\ker(\iota_*) = \widetilde{Z} / Z_{\mathrm{diag}}$.

We first show that in any field $K$, the subgroup of $K^\times$ generated by $\mu_{n_1}(K), \dots, \mu_{n_s}(K)$ equals $\mu_L(K)$ where $L = \operatorname{lcm}(n_1, \dots, n_s)$. Clearly $\mu_{n_j}(K) \subseteq \mu_L(K)$ for every $j$, so $\prod_{j=1}^s \mu_{n_j}(K) \subseteq \mu_L(K)$. Conversely, $\mu_L(K)$ is a finite cyclic subgroup of $K^\times$, hence decomposes as the direct product of its Sylow $\ell$-subgroups $\mu_{\ell^{e_\ell}}(K)$ over primes $\ell \mid L$ (where $e_\ell = v_\ell(|\mu_L(K)|) \le v_\ell(L)$). For each prime $\ell \mid L$, there exists $j$ with $v_\ell(n_j) = v_\ell(L) \ge e_\ell$, so $\mu_{\ell^{e_\ell}}(K) \subseteq \mu_{n_j}(K)$. Thus $\mu_L(K) \subseteq \prod_{j=1}^s \mu_{n_j}(K)$, proving equality.

Next, we characterize $\widetilde{Z}$. An element $\boldsymbol{\alpha} = (\alpha_1, \dots, \alpha_s) \in (K^\times)^s$ lies in $\widetilde{Z}$ if and only if there exist $a_{j,i} \in K^\times$ ($1 \le j \le s$, $1 \le i \le d_j$) such that $a_{j,i}^{n_j} = \alpha_j$ for all $j, i$ and $\prod_{j=1}^s \prod_{i=1}^{d_j} a_{j,i} = 1$.
- If such $a_{j,i}$ exist, set $b_j := a_{j,1}$. Then $b_j^{n_j} = \alpha_j$, and for every $i \in \{1, \dots, d_j\}$ we have $a_{j,i} = \zeta_{j,i} b_j$ for some $\zeta_{j,i} \in \mu_{n_j}(K)$. Hence
  $$\prod_{j=1}^s b_j^{d_j} \;=\; \left(\prod_{j=1}^s \prod_{i=1}^{d_j} \zeta_{j,i}\right)^{-1} \;\in\; \prod_{j=1}^s \mu_{n_j}(K) \;=\; \mu_L(K).$$
- Conversely, if there exist $b_j \in K^\times$ with $b_j^{n_j} = \alpha_j$ and $\prod_{j=1}^s b_j^{d_j} \in \mu_L(K) = \prod_{j=1}^s \mu_{n_j}(K)$, write $\big(\prod_{j=1}^s b_j^{d_j}\big)^{-1} = \prod_{j=1}^s \zeta_j$ with $\zeta_j \in \mu_{n_j}(K)$. Setting $a_{j,1} := \zeta_j b_j$ and $a_{j,i} := b_j$ for $2 \le i \le d_j$ gives $a_{j,i}^{n_j} = \alpha_j$ for all $j, i$ and $\prod_{j,i} a_{j,i} = (\prod_j b_j^{d_j})(\prod_j \zeta_j) = 1$, so $\boldsymbol{\alpha} \in \widetilde{Z}$.

Now define the power homomorphism $\pi_{\mathbf{n}} : (K^\times)^s \to (K^\times)^s$, $(b_1, \dots, b_s) \mapsto (b_1^{n_1}, \dots, b_s^{n_s})$, and the subgroups
$$H := \left\{(b_1, \dots, b_s) \in (K^\times)^s : \prod_{j=1}^s b_j^{d_j} \in \mu_L(K)\right\}, \qquad H_0 := \left\{(b_1, \dots, b_s) \in (K^\times)^s : \prod_{j=1}^s b_j^{d_j} = 1\right\}.$$
By the characterization above, $\widetilde{Z} = \pi_{\mathbf{n}}(H)$ and $Z_{\mathrm{diag}} = \pi_{\mathbf{n}}(H_0)$. Moreover, $\ker(\pi_{\mathbf{n}}) = \prod_{j=1}^s \mu_{n_j}(K)$ is contained in $H$ (for any $b_j \in \mu_{n_j}(K)$, $b_j^{d_j} \in \mu_{n_j}(K) \subseteq \mu_L(K)$). By the Third Isomorphism Theorem,
$$\ker(\iota_*) \;=\; \frac{\pi_{\mathbf{n}}(H)}{\pi_{\mathbf{n}}(H_0)} \;\cong\; \frac{H}{H_0 \cdot \ker(\pi_{\mathbf{n}})}.$$
Consider the homomorphism $\psi : H \to \mu_L(K)$, $\psi(b_1, \dots, b_s) := \prod_{j=1}^s b_j^{d_j}$. Its kernel is precisely $H_0$. By Bézout's identity, writing $g_d = \gcd(d_1, \dots, d_s) = \sum_{j=1}^s u_j d_j$ ($u_j \in \mathbb{Z}$), we have $\prod_{j=1}^s (K^\times)^{d_j} = (K^\times)^{g_d}$, so
$$\psi(H) \;=\; \mu_L(K) \cap (K^\times)^{g_d}, \qquad \psi(\ker(\pi_{\mathbf{n}})) \;=\; \prod_{j=1}^s \mu_{n_j}(K)^{d_j}.$$
Therefore $\psi$ induces a canonical isomorphism
$$\ker(\iota_*) \;\cong\; \frac{\psi(H)}{\psi(\ker(\pi_{\mathbf{n}}))} \;=\; \frac{\mu_L(K) \cap (K^\times)^{g_d}}{\prod_{j=1}^s \mu_{n_j}(K)^{d_j}}.$$
Because $\mu_L(K)$ is a finite cyclic subgroup of $K^\times$, every subquotient of $\mu_L(K)$ is finite cyclic. The orbit-merging fiber statement follows because for $G_{\mathrm{diag}}$- and $G_{\mathrm{full}}$-rigid $T$, the sets of $S_{\mathrm{diag}}$-orbits in $G_{\mathrm{diag}} \cdot T$ and $S_{\mathrm{full}}$-orbits in $G_{\mathrm{full}} \cdot T$ are canonically principal homogeneous spaces for $Q_{\mathrm{diag}}$ and $Q_{\mathrm{full}}$, intertwined by $\iota_*$.

**Proof of Part 2.**
- *(a)* Over $K = \mathbb{F}_q$, $\mathbb{F}_q^\times$ is cyclic of order $N = q - 1$. Thus $\mu_L(\mathbb{F}_q)$ has order $\gcd(L, N)$ and $(\mathbb{F}_q^\times)^{g_d}$ has order $N / \gcd(g_d, N)$; since both are subgroups of a finite cyclic group, their intersection has order $\gcd(\gcd(L, N), N/\gcd(g_d, N)) = \gcd(L, N/\gcd(g_d, N))$. For each $j$, $\mu_{n_j}(\mathbb{F}_q)$ has order $\gcd(n_j, N)$, so its $d_j$-th power image $\mu_{n_j}(\mathbb{F}_q)^{d_j}$ has order $\gcd(n_j, N) / \gcd(d_j, n_j, N)$. The product of these subgroups in the cyclic group $\mathbb{F}_q^\times$ has order equal to the $\operatorname{lcm}$ of their orders. Taking the ratio yields the displayed formula. For $s = 1$, comparing $p$-adic valuations at every prime $\ell$ verifies $\frac{\gcd(n, N/d_0)}{\gamma / \gcd(d_0, n)} = \frac{\gcd(d_0, n) \gcd(d_0, N/\gamma)}{d_0}$.
- *(b)* Over $K = \overline{K}$ of characteristic $p \ge 0$, $(K^\times)^{g_d} = K^\times$ and $|\mu_m(\overline{K})| = m_{p'}$ for all $m \ge 1$. Thus $|\mu_L(\overline{K}) \cap (\overline{K}^\times)^{g_d}| = L_{p'}$, while $|\mu_{n_j}(\overline{K})^{d_j}| = (n_j)_{p'} / \gcd(d_j, (n_j)_{p'})$, giving the exact formula. The quotient equals $1$ iff for every prime $\ell \neq p$, $v_\ell(L_{p'}) = \max_j \big(v_\ell(n_j) - \min(v_\ell(d_j), v_\ell(n_j))\big)$, which holds iff some $j$ attaining $v_\ell(n_j) = v_\ell(L)$ has $v_\ell(d_j) = 0$.
- *(c)* Over $K \in \{\mathbb{R}, \mathbb{Q}\}$, $\mu_m(K) = \{\pm 1\}$ if $m$ is even and $\{1\}$ if $m$ is odd, while $-1 \in (K^\times)^{g_d} \iff g_d$ is odd. Thus $\mu_L(K) \cap (K^\times)^{g_d} = \{\pm 1\}$ iff $2 \mid L$ and $2 \nmid g_d$, and $\prod_j \mu_{n_j}(K)^{d_j} = \{\pm 1\}$ iff there exists $j$ with $2 \mid n_j$ and $2 \nmid d_j$. Hence $\kappa(\mathbf{n}, \mathbf{d}, K) = 2$ iff $2 \mid L$, $2 \nmid g_d$, and every $j$ with $2 \mid n_j$ has $2 \mid d_j$, and $\kappa = 1$ otherwise. For $s = 1$, $2 \mid n_1$ and $2 \nmid d_1 = g_d$ are mutually incompatible with $2 \mid d_1$, so $\kappa = 1$ always.

**Proof of Part 3.**
Define $\Phi : (K^\times)^d \to \prod_{j=1}^s (K^\times / (K^\times)^{n_j})^{d_j - 1}$ by
$$\Phi\Big(\big((\alpha_{j,i})_{i=1}^{d_j}\big)_{j=1}^s\Big) \;:=\; \Big(\big(\alpha_{j,i} \alpha_{j,1}^{-1} \bmod (K^\times)^{n_j}\big)_{i=2}^{d_j}\Big)_{j=1}^s.$$
Clearly $\Phi$ is a surjective group homomorphism. On $Z_{\mathrm{full}}$, every coordinate $\alpha_{j,i} = a_{j,i}^{n_j}$ lies in $(K^\times)^{n_j}$, so $\Phi(Z_{\mathrm{full}}) = 1$. On $\iota_{\det}((K^\times)^s)$, $\alpha_{j,i} = \alpha_{j,1}$, so $\Phi$ vanishes identically on $\iota_{\det}((K^\times)^s)$. Hence $\Phi$ descends to a surjection $\overline{\Phi} : \operatorname{coker}(\iota_*) \twoheadrightarrow \prod_{j=1}^s (K^\times / (K^\times)^{n_j})^{d_j - 1}$.

To identify $\mathcal{K}_{\mathrm{coker}} = \ker(\overline{\Phi})$, suppose $\boldsymbol{\alpha} = ((\alpha_{j,i})) \in (K^\times)^d$ satisfies $\Phi(\boldsymbol{\alpha}) = 1$. Multiplying by $\iota_{\det}(\alpha_{1,1}^{-1}, \dots, \alpha_{s,1}^{-1})$ puts the coset representative in the form $\alpha_{j,1} = 1$ and $\alpha_{j,i} = c_{j,i}^{n_j}$ ($i \ge 2$) for some $c_{j,i} \in K^\times$. Set $c := \prod_{j=1}^s \prod_{i=2}^{d_j} c_{j,i} \in K^\times$. If another such representative $\boldsymbol{\alpha}'$ (with parameters $c'_{j,i}$) has the same product $\prod_{j, i \ge 2} c'_{j,i} = c$, then setting $a_{j,1} := 1$ and $a_{j,i} := c'_{j,i} c_{j,i}^{-1}$ ($i \ge 2$) satisfies $\prod_{j,i} a_{j,i} = 1$ and $(a_{j,i}^{n_j}) = \boldsymbol{\alpha}' \boldsymbol{\alpha}^{-1} \in Z_{\mathrm{full}}$, so the coset of $\boldsymbol{\alpha}$ in $\operatorname{coker}(\iota_*)$ depends only on $c \in K^\times$ (giving a surjection $\theta : K^\times \twoheadrightarrow \mathcal{K}_{\mathrm{coker}}$). Moreover, for any $u \in K^\times$ and any $j_0 \in \{1, \dots, s\}$ with $d_{j_0} \ge 2$, the element $z \in Z_{\mathrm{full}}$ with $a_{j_0, 1} = u$, $a_{j_0, 2} = u^{-1}$, and all other $a_{j,i} = 1$ changes $\alpha_{j_0, 1}$ by $u^{n_{j_0}}$ and $\alpha_{j_0, 2}$ by $u^{-n_{j_0}}$; multiplying further by $\iota_{\det}(1, \dots, u^{-n_{j_0}}, \dots, 1)$ restores $\alpha_{j_0, 1} = 1$, multiplies $\alpha_{j_0, 2}$ by $u^{-2 n_{j_0}}$, and multiplies $\alpha_{j_0, i}$ ($3 \le i \le d_{j_0}$) by $u^{-n_{j_0}}$, shifting the product $c$ by $u^{-d_{j_0}}$. For any $j_0$ with $d_{j_0} = 1$, the element $z \in Z_{\mathrm{full}}$ with $a_{j_0, 1} = u$ and $a_{j_1, 2} = u^{-1}$ (for any $j_1$ with $d_{j_1} \ge 2$), multiplied by $\iota_{\det}(1, \dots, u^{-n_{j_0}}, \dots, 1)$ in block $j_0$, shifts $c$ by $u^{-1} = u^{-d_{j_0}}$. Hence $(K^\times)^{d_j} \subseteq \ker(\theta)$ for every $j \in \{1, \dots, s\}$, so $(K^\times)^{g_d} = \prod_{j=1}^s (K^\times)^{d_j} \subseteq \ker(\theta)$, proving that $\mathcal{K}_{\mathrm{coker}}$ is a quotient of $K^\times / (K^\times)^{g_d}$ (and $\mathcal{K}_{\mathrm{coker}} = 1$ whenever $g_d = 1$).

Over $\mathbb{F}_q, \mathbb{C}, \mathbb{R}$, and every $p$-adic field $\mathbb{Q}_p$, $K^\times / (K^\times)^m$ is finite for every $m \ge 1$ (by Hensel's lemma and compactness of $\mathbb{Z}_p^\times$ for $\mathbb{Q}_p$), so $\operatorname{coker}(\iota_*)$ is finite. Over any number field $K/\mathbb{Q}$, there are infinitely many prime ideals $\mathfrak{p}$ of $\mathcal{O}_K$, and for any $m \ge 2$ the valuation map $K^\times / (K^\times)^m \to \bigoplus_{\mathfrak{p}} \mathbb{Z}/m\mathbb{Z}$ has infinite image (as infinitely many prime ideals are principal, e.g., by Dirichlet's theorem on primes splitting completely in the Hilbert class field), so $\operatorname{coker}(\iota_*)$ is infinite whenever there exists $j$ with $d_j \ge 2$ and $n_j \ge 2$. $\blacksquare$

---

## Theorem 3.2 (Universal Commutative-Ring Diagonal Centroid Rigidity, Choice-Free Concise Cancellation, and Minimal-Padding / Topological Obstructions)

### Setup and Notation

Let $R$ be **any commutative unital ring** ($1 \neq 0$, of arbitrary characteristic including $\operatorname{char} R = 2$ or $2$ a zero-divisor, with arbitrary nilpotents, possibly disconnected $\operatorname{Spec} R$, and possibly non-Noetherian). Let $V = R^n$ ($n \ge 1$) and $d \ge 3$. A $d$-multilinear form $\tau : V^d \to R$ is:
- **symmetric** if $\tau(v_{\sigma(1)}, \dots, v_{\sigma(d)}) = \tau(v_1, \dots, v_d)$ for all $\sigma \in S_d$ and all $v_1, \dots, v_d \in V$;
- **alternating** if $\tau(v_1, \dots, v_d) = 0$ whenever $v_a = v_b$ for some $a \neq b$ (which implies $\tau(v_{\sigma(1)}, \dots, v_{\sigma(d)}) = \operatorname{sgn}(\sigma)\tau(v_1, \dots, v_d)$ in every ring $R$, including $\operatorname{char} R = 2$).

Define the **radical** $\operatorname{rad}(\tau) := \{v \in V : \tau(v, v_2, \dots, v_d) = 0 \;\forall v_2, \dots, v_d \in V\}$. We say $\tau$ is **concise** over $R$ if $\operatorname{rad}(\tau) = 0$. The **$R$-centroid** of $\tau$ is the $R$-algebra
$$\mathcal{C}_R(\tau) := \big\{(e_1, \dots, e_d) \in \operatorname{End}_R(V)^d : \tau(e_1 v_1, v_2, \dots, v_d) = \tau(v_1, \dots, e_i v_i, \dots, v_d) \;\forall i \in \{1, \dots, d\},\; \forall v_1, \dots, v_d \in V\big\}.$$
Let $\operatorname{Idem}(A) := \{e \in A : e^2 = e\}$ denote the set of idempotents of a ring $A$.

### Statement

1. **(Universal Ring-Level Diagonal Centroid Rigidity and Commutativity).**
   For **every** commutative unital ring $R$, every $d \ge 3$, and every concise symmetric or alternating $d$-multilinear form $\tau : (R^n)^d \to R$:
   - Every $(e_1, \dots, e_d) \in \mathcal{C}_R(\tau)$ satisfies $e_1 = e_2 = \dots = e_d$.
   - Under the canonical identification $(e, \dots, e) \mapsto e$, $\mathcal{C}_R(\tau)$ is a **commutative** associative unital $R$-subalgebra of $\operatorname{End}_R(R^n)$.

2. **(Choice-Free Polynomial Cancellation for Scalar-Idempotent Gadgets over Every Commutative Ring $R$).**
   Let $E : (R^r)^d \to R$ ($r \ge 1$) be any concise symmetric (resp. alternating) $d$-form whose centroid has only scalar idempotents:
   $$\operatorname{Idem}\big(\mathcal{C}_R(E)\big) \;=\; \operatorname{Idem}(R) \cdot I_r.$$
   Then for **all** concise symmetric (resp. alternating) $d$-forms $f, f'$ on $R^n$ and **every** isomorphism $\phi = \begin{pmatrix} A & B \\ C & D \end{pmatrix} \in \mathrm{GL}_{n+r}(R)$ transporting $f \oplus E \xrightarrow{\sim} f' \oplus E$ (with $A \in M_n(R)$, $B \in M_{n \times r}(R)$, $C \in M_{r \times n}(R)$, $D \in M_r(R)$), the explicit choice-free quadratic polynomial map
   $$\Psi(\phi) \;:=\; A + B C \;\in\; \mathrm{GL}_n(R)$$
   is an isomorphism transporting $f \xrightarrow{\sim} f'$. In particular,
   $$f \oplus E \;\cong_{\mathrm{GL}_{n+r}(R)}\; f' \oplus E \quad \Longleftrightarrow \quad f \;\cong_{\mathrm{GL}_n(R)}\; f'.$$

3. **(Universal Ring-Level Concise $\mathrm{GL}_n(R) \leftrightarrow \mathrm{SL}_n(R)$ Equivalences).**
   Over **every** commutative unital ring $R$ and every $d \ge 3$:
   - *(a) Alternating $d$-forms ($+(d+2)$ variables — dimension-optimal):* Define
     $$E_d^{\mathrm{alt}} \;:=\; e_1^* \wedge \cdots \wedge e_{d-2}^* \wedge \big(e_{d-1}^* \wedge e_d^* + e_{d+1}^* \wedge e_{d+2}^*\big) \;\in\; \bigwedge^d\big((R^{d+2})^*\big).$$
     Then $E_d^{\mathrm{alt}}$ is concise over $R$, $\mathcal{C}_R(E_d^{\mathrm{alt}}) = R \cdot I_{d+2}$, $\det(\operatorname{Aut}_{\mathrm{GL}_{d+2}(R)}(E_d^{\mathrm{alt}})) = R^\times$, and for all concise alternating $d$-forms $\omega, \omega'$ on $R^n$,
     $$\omega \;\cong_{\mathrm{GL}_n(R)}\; \omega' \quad \Longleftrightarrow \quad \omega \oplus E_d^{\mathrm{alt}} \;\cong_{\mathrm{SL}_{n+d+2}(R)}\; \omega' \oplus E_d^{\mathrm{alt}}.$$
     Moreover, over any field $K \neq \mathbb{F}_2$, **no** concise alternating $d$-form on $K^r$ with $r < d + 2$ satisfies $\det(\operatorname{Aut}_{\mathrm{GL}_r(K)}(E)) = K^\times$; thus $r = d + 2$ is sharp.
   - *(b) Symmetric $d$-forms ($+2$ variables for $d = 3$, $+3$ variables for $d = 4$, $+5$ variables for $d \ge 5$):*
     Let $E^{(1)}_d$ on $R^2$ be the symmetrized monomial $\sum_{\sigma \in S_d / S_{d-1}} \sigma \cdot \big((e_1^*)^{\otimes (d-1)} \otimes e_2^*\big)$ (sum of the $d$ distinct permutations) and let $E^{(2)}_d$ on $R^3$ be the symmetrized monomial $\sum_{\sigma \in S_d / S_{d-2}} \sigma \cdot \big((e_1^*)^{\otimes (d-2)} \otimes e_2^* \otimes e_3^*\big)$ (sum of the $d(d-1)$ distinct permutations). Define
     $$E_3^{\mathrm{sym}} := E^{(1)}_3 \text{ on } R^2, \qquad E_4^{\mathrm{sym}} := E^{(2)}_4 \text{ on } R^3, \qquad E_d^{\mathrm{sym}} := E^{(1)}_d \oplus E^{(2)}_d \text{ on } R^5 \; (d \ge 5).$$
     Then $E^{(1)}_d$ and $E^{(2)}_d$ are concise over $R$ with $\operatorname{Idem}(\mathcal{C}_R(E^{(1)}_d)) = \operatorname{Idem}(R) \cdot I_2$ and $\operatorname{Idem}(\mathcal{C}_R(E^{(2)}_d)) = \operatorname{Idem}(R) \cdot I_3$, $\det(\operatorname{Aut}_{\mathrm{GL}_r(R)}(E_d^{\mathrm{sym}})) = R^\times$ ($r \in \{2, 3, 5\}$), and for all concise symmetric $d$-forms $f, f'$ on $R^n$,
     $$f \;\cong_{\mathrm{GL}_n(R)}\; f' \quad \Longleftrightarrow \quad f \oplus E_d^{\mathrm{sym}} \;\cong_{\mathrm{SL}_{n+r}(R)}\; f' \oplus E_d^{\mathrm{sym}}.$$
     For $d = 3$, $r = 2$ is sharp over every field $K$ with $K^\times \neq \mu_3(K)$.

4. **(Topological Hairy-Ball Obstruction to $+1$ Zero-Padding over Coordinate Rings).**
   Let $R := \mathbb{R}[x, y, z]/(x^2 + y^2 + z^2 - 1)$ be the coordinate ring of the $2$-sphere $S^2$, and set $\ell := x e_1^* + y e_2^* + z e_3^* \in (R^3)^*$. For every $d \ge 3$:
   - *(Symmetric $d$-forms on $R^3$):* The forms $f_1 := \ell^{\otimes d}$ and $f_2 := (e_1^*)^{\otimes d}$ satisfy $f_1 \not\cong_{\mathrm{GL}_3(R)} f_2$, yet $f_1 \oplus 0_1 \cong_{\mathrm{SL}_4(R)} f_2 \oplus 0_1$.
   - *(Alternating $d$-forms on $R^{d+2}$):* The forms $\omega_1 := \ell \wedge e_4^* \wedge \dots \wedge e_{d+2}^*$ and $\omega_2 := e_1^* \wedge e_4^* \wedge \dots \wedge e_{d+2}^*$ satisfy $\omega_1 \not\cong_{\mathrm{GL}_{d+2}(R)} \omega_2$, yet $\omega_1 \oplus 0_1 \cong_{\mathrm{SL}_{d+3}(R)} \omega_2 \oplus 0_1$.

### Proof

**Proof of Part 1.**
Let $(e_1, \dots, e_d) \in \mathcal{C}_R(\tau)$ and fix $i \in \{2, \dots, d\}$. Since $d \ge 3$, choose $j \in \{1, \dots, d\} \setminus \{1, i\}$. Let $\varepsilon := +1$ if $\tau$ is symmetric and $\varepsilon := -1$ if $\tau$ is alternating; in every ring $R$, $\varepsilon^2 = 1$. For all $v_1, \dots, v_d \in R^n$,
$$\begin{aligned}
\tau(e_1 v_1, \dots, v_i, \dots, v_j, \dots)
&\;=\; \tau(v_1, \dots, v_i, \dots, e_j v_j, \dots) \\
&\;=\; \varepsilon\,\tau(v_i, \dots, v_1, \dots, e_j v_j, \dots) \\
&\;=\; \varepsilon\,\tau(v_i, \dots, e_i v_1, \dots, v_j, \dots) \\
&\;=\; \varepsilon^2\,\tau(e_i v_1, \dots, v_i, \dots, v_j, \dots) \;=\; \tau(e_i v_1, \dots, v_i, \dots, v_j, \dots).
\end{aligned}$$
Thus $(e_1 - e_i)v_1 \in \operatorname{rad}(\tau) = 0$ for all $v_1 \in R^n$, so $e_1 = e_i$.

For commutativity, let $e, f \in \mathcal{C}_R(\tau)$ (identified with $(e, \dots, e)$ and $(f, \dots, f)$). For all $v_1, \dots, v_d \in R^n$,
$$\tau(e f v_1, v_2, v_3, \dots, v_d) \;=\; \tau(f v_1, e v_2, v_3, \dots, v_d) \;=\; \tau(v_1, f e v_2, v_3, \dots, v_d) \;=\; \tau(f e v_1, v_2, v_3, \dots, v_d).$$
Hence $(ef - fe)v_1 \in \operatorname{rad}(\tau) = 0$ for all $v_1$, proving $ef = fe$.

**Proof of Part 2.**
Let $W := R^n \oplus R^r$ with coordinate projections $p_1 = \operatorname{diag}(I_n, 0)$ and $p_2 = \operatorname{diag}(0, I_r)$ in $\mathcal{C}_R(f \oplus E) = \mathcal{C}_R(f) \times \mathcal{C}_R(E)$ (and identically in $\mathcal{C}_R(f' \oplus E) = \mathcal{C}_R(f') \times \mathcal{C}_R(E)$). Since $f, f', E$ are concise, $f \oplus E$ and $f' \oplus E$ are concise, so $\mathcal{C}_R(f' \oplus E)$ is commutative by Part 1.

Because $\phi : (W, f \oplus E) \xrightarrow{\sim} (W, f' \oplus E)$ is an isomorphism, the conjugated idempotents $q_1 := \phi p_1 \phi^{-1}$ and $q_2 := \phi p_2 \phi^{-1}$ lie in $\mathcal{C}_R(f' \oplus E)$ and hence commute with $p_1$ and $p_2$. Define the four pairwise orthogonal commuting idempotents in $\mathcal{C}_R(f' \oplus E)$ summing to $I_{n+r}$:
$$e_{11} := p_1 q_1, \qquad e_{12} := p_1 q_2, \qquad e_{21} := p_2 q_1, \qquad e_{22} := p_2 q_2,$$
with images $M_{ij} := \operatorname{im}(e_{ij})$, yielding an orthogonal decomposition $W = M_{11} \oplus M_{12} \oplus M_{21} \oplus M_{22}$ for $f' \oplus E$ such that
$$R^n = M_{11} \oplus M_{12}, \qquad R^r = M_{21} \oplus M_{22}, \qquad \phi(R^n) = M_{11} \oplus M_{21}, \qquad \phi(R^r) = M_{12} \oplus M_{22}.$$
The restriction $e_{22}|_{R^r}$ is an idempotent in $\mathcal{C}_R(E)$, so by hypothesis there exists a unique $\lambda \in \operatorname{Idem}(R)$ with $e_{22}|_{R^r} = \lambda I_r$. Set $\mu := 1 - \lambda \in \operatorname{Idem}(R)$, decomposing $R = R_1 \times R_2$ where $R_1 := \lambda R$ and $R_2 := \mu R$.

- **Over $R_1 = \lambda R$:** Here $e_{22}|_{R_1^r} = I_r$, so $\lambda M_{22} = R_1^r$ and $\lambda M_{21} = 0$, which means $\lambda C = \lambda(p_2 \phi p_1) = 0$. Moreover, $r_2 := \phi^{-1} p_2 \phi \in \mathcal{C}_{R_1}(f \oplus E)$ commutes with $p_2$, and $\phi^{-1}(R_1^r) = \operatorname{im}(r_2 p_2) \subseteq R_1^r$. Thus $(r_2 p_2)|_{R_1^r} \in \operatorname{Idem}(\mathcal{C}_{R_1}(E)) = \operatorname{Idem}(R_1) \cdot I_r$, so $\phi^{-1}(R_1^r) = \nu R_1^r$ for some $\nu \in \operatorname{Idem}(R_1)$. Since $\phi^{-1}$ is an $R_1$-module isomorphism, $R_1^r \cong \nu R_1^r$; multiplying by $1 - \nu$ gives $(1 - \nu) R_1^r = 0$, hence $\nu = 1$ in $R_1$ (as $r \ge 1$). Therefore $\phi(R_1^r) = R_1^r$, forcing $\lambda M_{12} = 0$ and $\lambda B = \lambda(p_1 \phi p_2) = 0$. Thus over $R_1$, $\Psi(\phi) = \lambda(A + BC) = \lambda A = \phi|_{R_1^n} : (R_1^n, \lambda f) \xrightarrow{\sim} (R_1^n, \lambda f')$ is an isomorphism.
- **Over $R_2 = \mu R$:** Here $e_{22}|_{R_2^r} = 0$, so $\mu M_{22} = 0$, $\mu M_{21} = R_2^r$, and $\mu D = \mu(p_2 \phi p_2) = 0$. Consequently,
  $$\mu B = \phi|_{R_2^r} : (R_2^r, \mu E) \xrightarrow{\;\sim\;} (\mu M_{12}, \mu f'|_{\mu M_{12}})$$
  is an isomorphism, and $(\mu A, \mu C) = \phi|_{R_2^n} : (R_2^n, \mu f) \xrightarrow{\sim} (\mu M_{11} \oplus R_2^r,\; \mu f'|_{\mu M_{11}} \oplus \mu E)$ is an isomorphism. Composing with $\operatorname{id}_{\mu M_{11}} \oplus\, \mu B : (\mu M_{11} \oplus R_2^r, \mu f'|_{\mu M_{11}} \oplus \mu E) \xrightarrow{\sim} (\mu M_{11} \oplus \mu M_{12}, \mu f') = (R_2^n, \mu f')$ yields the isomorphism $\mu A + (\mu B)(\mu C) = \mu \Psi(\phi) : (R_2^n, \mu f) \xrightarrow{\sim} (R_2^n, \mu f')$.

Since $R = R_1 \times R_2$ and $\Psi(\phi) = A + BC$ is an isomorphism of forms on both factors, $\Psi(\phi) \in \mathrm{GL}_n(R)$ transports $f \xrightarrow{\sim} f'$ over $R$.

**Proof of Part 3.**
- *(a) Alternating $d$-forms:* For conciseness of $E_d^{\mathrm{alt}}$ over $R$, let $v = \sum_{k=1}^{d+2} c_k e_k \in \operatorname{rad}(E_d^{\mathrm{alt}})$. Contracting with $\{e_1, \dots, e_d\} \setminus \{e_j\}$ ($1 \le j \le d$) yields $\pm c_j = 0$; contracting with $\{e_1, \dots, e_{d-2}, e_{d+2}\}$ yields $\pm c_{d+1} = 0$; contracting with $\{e_1, \dots, e_{d-2}, e_{d+1}\}$ yields $\pm c_{d+2} = 0$. Hence $\operatorname{rad}(E_d^{\mathrm{alt}}) = 0$.
  To compute $\mathcal{C}_R(E_d^{\mathrm{alt}})$, let $e \in \mathcal{C}_R(E_d^{\mathrm{alt}})$ with matrix $(c_{k\ell})_{1 \le k, \ell \le d+2}$ (so $e(e_\ell) = \sum_k c_{k\ell} e_k$).
  - For any $k \neq \ell$ in $\{1, \dots, d\}$: let $S := \{1, \dots, d\} \setminus \{k, \ell\}$ ($|S| = d - 2$). Evaluating $E_d^{\mathrm{alt}}(e(e_\ell), e_\ell, e_S) = E_d^{\mathrm{alt}}(e_\ell, e(e_\ell), e_S)$ — or more directly, since slot $1$ and slot $2$ both receive $e_\ell$ on the RHS when $e$ moves to slot $3$ (picking $s \in S$, which exists because $d \ge 3$ so $|S| \ge 1$!):
    $$\pm c_{k\ell} = E_d^{\mathrm{alt}}(e(e_\ell), e_\ell, e_S) = E_d^{\mathrm{alt}}(e_\ell, e_\ell, e(e_s), e_{S \setminus \{s\}}) = 0$$
    (because $E_d^{\mathrm{alt}}$ is alternating and has $e_\ell$ repeated in slots $1$ and $2$!). Thus $c_{k\ell} = 0$ for all $k \neq \ell$ in $\{1, \dots, d\}$.
  - Identically, using the second wedge block $\{1, \dots, d-2, d+1, d+2\}$, $c_{k\ell} = 0$ for all $k \neq \ell$ in $\{1, \dots, d-2, d+1, d+2\}$.
  - For $k \in \{d-1, d\}$ and $\ell \in \{d+1, d+2\}$: let $\{k'\} = \{d-1, d\} \setminus \{k\}$. Evaluating on $(e_\ell, e_{k'}, e_1, \dots, e_{d-2})$ gives $\pm c_{k\ell} = E_d^{\mathrm{alt}}(e(e_\ell), e_{k'}, e_1, \dots, e_{d-2}) = E_d^{\mathrm{alt}}(e_\ell, e_{k'}, e(e_1), e_2, \dots, e_{d-2}) = 0$ (no term contains both $e_\ell$ and $e_{k'}$!). Symmetrically $c_{\ell k} = 0$.
  - Finally, evaluating on $(e_1, \dots, e_d)$ and $(e_1, \dots, e_{d-2}, e_{d+1}, e_{d+2})$ forces $c_{1,1} = \dots = c_{d,d} = c_{d+1,d+1} = c_{d+2,d+2}$.
  Thus $\mathcal{C}_R(E_d^{\mathrm{alt}}) = R \cdot I_{d+2}$.
  For any unit $D \in R^\times$, $h_D := \operatorname{diag}(D^{-1}, 1, \dots, 1, D, 1, D, 1) \in \mathrm{GL}_{d+2}(R)$ (with $d - 3$ ones between $D^{-1}$ and the first $D$) fixes $E_d^{\mathrm{alt}}$ and has $\det(h_D) = D$. Thus if $g \in \mathrm{GL}_n(R)$ transports $\omega \to \omega'$, then $g \oplus h_{\det(g)^{-1}} \in \mathrm{SL}_{n+d+2}(R)$ transports $\omega \oplus E_d^{\mathrm{alt}} \to \omega' \oplus E_d^{\mathrm{alt}}$; the converse follows immediately from Part 2.

  For sharpness over a field $K \neq \mathbb{F}_2$: if $r < d$, $\Lambda^d(K^r) = 0$; if $r = d$, every nonzero form is $c\, e_1^* \wedge \dots \wedge e_d^*$ with $\operatorname{Aut}_{\mathrm{GL}_d(K)} = \mathrm{SL}_d(K)$ ($\det = \{1\} \neq K^\times$); if $r = d + 1$, the perfect pairing $\Lambda^d((K^{d+1})^*) \times (K^{d+1})^* \to \Lambda^{d+1}((K^{d+1})^*) \cong K$ identifies every nonzero $d$-form with a nonzero vector $v \in K^{d+1}$ via $\omega = \iota_v(\mathrm{vol})$, so $v \in \operatorname{rad}(\omega) \neq 0$ and no concise $d$-form exists on $K^{d+1}$. Hence $r \ge d + 2$ is sharp.

- *(b) Symmetric $d$-forms:*
  - For $E^{(1)}_d$ on $R^2$: contracting with $(e_1, \dots, e_1, e_2)$ gives $e_1^*$ and with $(e_1, \dots, e_1)$ gives $e_2^*$, so $E^{(1)}_d$ is concise over every ring $R$. For $e = \begin{pmatrix} a & b \\ c & \delta \end{pmatrix} \in \mathcal{C}_R(E^{(1)}_d)$, evaluating on $(e_2, e_2, e_1, \dots, e_1)$ gives $b = 0$, and on $(e_1, e_2, e_1, \dots, e_1)$ gives $a = \delta$. Hence $e = a I_2 + c E_{21}$ with $E_{21}^2 = 0$. If $e^2 = e$, then $a^2 = a$ and $(2a - 1)c = 0$. Since $(2a - 1)^2 = 4(a^2 - a) + 1 = 1$ in **every** commutative ring $R$, $2a - 1 \in R^\times$ is a unit, forcing $c = 0$. Thus $\operatorname{Idem}(\mathcal{C}_R(E^{(1)}_d)) = \operatorname{Idem}(R) \cdot I_2$.
  - For $E^{(2)}_d$ on $R^3$ ($d \ge 4$): contracting with $(e_1, \dots, e_1, e_2, e_3)$, $(e_1, \dots, e_1, e_3)$, and $(e_1, \dots, e_1, e_2)$ yields $e_1^*, e_2^*, e_3^*$ respectively, so $E^{(2)}_d$ is concise over $R$. For $e = (c_{ij}) \in \mathcal{C}_R(E^{(2)}_d)$, testing $(e_2, e_2, e_3, e_1, \dots, e_1)$ gives $c_{1,2} = 0$ (and symmetrically $c_{1,3} = 0$); testing $(e_3, e_3, e_1, \dots, e_1)$ gives $c_{2,3} = 0$ (and symmetrically $c_{3,2} = 0$); testing $(e_1, e_2, e_3, e_1, \dots, e_1)$ gives $c_{1,1} = c_{2,2} = c_{3,3} = a$. Thus $e = a I_3 + N$ where $N = c_{2,1} E_{21} + c_{3,1} E_{31}$ satisfies $N^2 = 0$. Again $e^2 = e \implies a^2 = a$ and $(2a - 1)N = 0 \implies N = 0$, so $\operatorname{Idem}(\mathcal{C}_R(E^{(2)}_d)) = \operatorname{Idem}(R) \cdot I_3$.
  - For determinant surjectivity over $R^\times$:
    - $d = 3$: $h_D = \operatorname{diag}(D^{-1}, D^2) \in \operatorname{Aut}(E^{(1)}_3)$, $\det(h_D) = D$;
    - $d = 4$: $h_D = \operatorname{diag}(D^{-1}, D^2, 1) \in \operatorname{Aut}(E^{(2)}_4)$, $\det(h_D) = D$;
    - $d \ge 5$: $h_D = \operatorname{diag}(D^{-1}, D^{d-1}, D, D^{-(d-2)}, 1) \in \operatorname{Aut}(E^{(1)}_d \oplus E^{(2)}_d)$, $\det(h_D) = D$.
  - Applying Part 2 once (for $d \in \{3, 4\}$) or twice sequentially to cancel $E^{(1)}_d$ then $E^{(2)}_d$ (for $d \ge 5$) yields the $\mathrm{GL}_n(R) \leftrightarrow \mathrm{SL}_{n+r}(R)$ equivalence. For $d = 3$, any concise $3$-form on $K^1$ is $c x_1^3$ with $\operatorname{Aut}_{\mathrm{GL}_1(K)} = \mu_3(K) \neq K^\times$, so $r = 2$ is sharp.

**Proof of Part 4.**
Let $P := \ker(\ell : R^3 \to R)$ be the projective $R$-module of algebraic tangent vector fields on $S^2$. By the Hairy Ball Theorem, every continuous section of $TS^2$ vanishes at some point of $S^2$, so $P$ admits no nowhere-vanishing section; in particular, $P$ is not a free $R$-module ($P \not\cong R^2$).
- For $f_1 = \ell^{\otimes d}$ and $f_2 = (e_1^*)^{\otimes d}$ on $R^3$: since $x^2 + y^2 + z^2 = 1$, $\ell((x, y, z)^\top) = 1$, so $v \in \operatorname{rad}(f_1) \iff \ell(v) \cdot 1^{d-1} = 0 \iff v \in P$. Likewise $\operatorname{rad}(f_2) = R e_2 \oplus R e_3 \cong R^2$. Any $\phi \in \mathrm{GL}_3(R)$ transporting $f_1 \to f_2$ must map $\operatorname{rad}(f_1) = P$ isomorphically onto $\operatorname{rad}(f_2) = R^2$, contradicting $P \not\cong R^2$. Hence $f_1 \not\cong_{\mathrm{GL}_3(R)} f_2$.
- For $\omega_1 = \ell \wedge e_4^* \wedge \dots \wedge e_{d+2}^*$ and $\omega_2 = e_1^* \wedge e_4^* \wedge \dots \wedge e_{d+2}^*$ on $R^{d+2}$: identically, $\operatorname{rad}(\omega_1) = P$ and $\operatorname{rad}(\omega_2) = R e_2 \oplus R e_3 \cong R^2$, so $\omega_1 \not\cong_{\mathrm{GL}_{d+2}(R)} \omega_2$.
- Now consider the explicit matrix
  $$U(x, y, z) \;:=\; \begin{pmatrix} x & y & z & 0 \\ -y & x & 0 & -z \\ -z & 0 & x & y \\ 0 & z & -y & x \end{pmatrix} \;\in\; M_4(R).$$
  Direct computation gives $U U^\top = (x^2 + y^2 + z^2) I_4 = I_4$ and $\det(U) = (x^2 + y^2 + z^2)^2 = 1$, so $U \in \mathrm{SO}_4(R) \subseteq \mathrm{SL}_4(R)$. Since the first row of $U$ is $(x, y, z, 0)$, the pullback satisfies $U^*(e_1^*) = x e_1^* + y e_2^* + z e_3^* = \ell$. Therefore $U^*(f_2 \oplus 0_1) = f_1 \oplus 0_1$ in $\mathrm{SL}_4(R)$, and $(U \oplus I_{d-1})^*(\omega_2 \oplus 0_1) = \omega_1 \oplus 0_1$ in $\mathrm{SL}_{d+3}(R)$ (acting via $U$ on $(e_1, e_2, e_3, e_{d+3})$ and identically on $(e_4, \dots, e_{d+2})$). $\blacksquare$

---

## Theorem 3.3 (Exact GIT and Invariant-Ring Separation Obstructions Between $\mathrm{GL}$ and $\mathrm{SL}$ Orbits on Tensors and $d$-Forms)

### Setup and Notation

Let $K$ be an arbitrary field with algebraic closure $\overline{K}$. For an algebraic representation $W$ of a reductive $K$-group $S$, let $K[W]^{S(\overline{K})} := K[W] \cap \overline{K}[W]^{S(\overline{K})}$ denote the algebra of polynomial invariants defined over $K$ that are invariant under the algebraic group $S(\overline{K})$. We consider two settings:
1. **Multi-mode tensors:** $V := \bigotimes_{i=1}^d K^{n_i}$ ($d \ge 2, n_i \ge 2$) under $G = \prod_{i=1}^d \mathrm{GL}_{n_i}(K)$ and $S = \prod_{i=1}^d \mathrm{SL}_{n_i}(K)$, with $L := \operatorname{lcm}(n_1, \dots, n_d)$.
2. **$d$-Forms:** $X \in \{\mathrm{Sym}^d((K^n)^*), \bigwedge^d((K^n)^*)\}$ ($d \ge 2, n \ge 2$) under $G_1 = \mathrm{GL}_n(K)$ and $S_1 = \mathrm{SL}_n(K)$, with $g_0 := \gcd(d, n)$, $n' := n / g_0$, and $d' := d / g_0$.

### Statement

1. **(Multi-Mode Tensors: Exact Degree Divisibility and Universal Kummer-Blindness of $K[V]^{S(\overline{K})}$).**
   - *(a) Exact degree and weight quantization:* Every nonconstant homogeneous polynomial $f \in K[V]^{S(\overline{K})}$ of degree $D > 0$ is a $G(\overline{K})$-semi-invariant of determinant weight vector $\mathbf{w} = (w_1, \dots, w_d)$ satisfying
     $$L = \operatorname{lcm}(n_1, \dots, n_d) \;\mid\; D, \qquad w_i \;=\; \frac{D}{n_i} \quad (1 \le i \le d),$$
     so that for all $g = (g_1, \dots, g_d) \in G(\overline{K})$ and $T \in V$,
     $$f(g \cdot T) \;=\; \left(\prod_{i=1}^d \det(g_i)^{L / n_i}\right)^{D / L} f(T).$$
   - *(b) Exact invariant-ring blindness subgroup:* Every polynomial $f \in K[V]^{S(\overline{K})}$ (of arbitrary degree, homogeneous or not) is identically constant on every coset of the subgroup
     $$K_{\mathrm{alg}}(K) \;:=\; \left\{(\alpha_1, \dots, \alpha_d) \in (K^\times)^d : \prod_{i=1}^d \alpha_i^{L/n_i} = 1\right\} \;\le\; (K^\times)^d.$$
     In particular, for balanced $d$-tensors ($n_1 = \dots = n_d = n$), the quotient $K_{\mathrm{alg}}(K) / Z_{\mathrm{full}}$ is canonically isomorphic to the **Kummer obstruction group** $(K^\times / (K^\times)^n)^{d-1}$, of order:
     - $\gcd(n, q - 1)^{d-1}$ over $K = \mathbb{F}_q$;
     - $2^{d-1}$ (for $n$ even) or $1$ (for $n$ odd) over $K = \mathbb{R}$;
     - $\infty$ over every number field $K/\mathbb{Q}$ (for $n \ge 2, d \ge 2$);
     - $1$ over $K = \overline{K}$.
     Hence for any $G(K)$-rigid tensor $T \in V$, $K[V]^{S(\overline{K})}$ fails to separate the distinct $S(K)$-orbits indexed by $(K^\times / (K^\times)^n)^{d-1}$ inside $G(K) \cdot T$.

2. **($d$-Forms: Exact Degree Lower Bound and the Arithmetic Blindness Subgroup $B_{\mathrm{form}}(d, n, K)$).**
   - *(a) Exact degree and weight quantization:* Every nonconstant homogeneous polynomial $f \in K[X]^{S_1(\overline{K})}$ of degree $D > 0$ satisfies
     $$n' = \frac{n}{\gcd(d, n)} \;\mid\; D, \qquad f(g \cdot \tau) \;=\; \det(g)^{d' \cdot (D / n')} f(\tau) \quad \forall g \in \mathrm{GL}_n(\overline{K}),\; \forall \tau \in X,$$
     where $d' = d / \gcd(d, n)$.
   - *(b) Exact arithmetic blindness subgroup:* For any $G_1(K)$-rigid form $\tau \in X$ ($\operatorname{Stab}_{G_1(K)}(\tau) = \mu_d(K) I_n$), the rigid charge group is $Q_{\mathrm{form}}(K) = K^\times / \mu_d(K)^n$, and **every** algebraic invariant $f \in K[X]^{S_1(\overline{K})}$ is identically constant on every coset of the **form-blindness subgroup**
     $$B_{\mathrm{form}}(d, n, K) \;:=\; \frac{\mu_{d'}(K)}{\mu_d(K)^n} \;\le\; Q_{\mathrm{form}}(K).$$
     Its exact order $\beta_{\mathrm{form}}(d, n, K) := |B_{\mathrm{form}}(d, n, K)|$ is:
     - Over $K = \overline{K}$: $\beta_{\mathrm{form}}(d, n, \overline{K}) = 1$.
     - Over $K = \mathbb{F}_q$:
       $$\beta_{\mathrm{form}}(d, n, \mathbb{F}_q) \;=\; \frac{\gcd\!\big(d / \gcd(d, n),\; q - 1\big) \cdot \gcd(d, n, q - 1)}{\gcd(d, q - 1)}.$$
     - Over $K \in \{\mathbb{R}, \mathbb{Q}\}$:
       $$\beta_{\mathrm{form}}(d, n, \mathbb{R}) \;=\; \beta_{\mathrm{form}}(d, n, \mathbb{Q}) \;=\; \begin{cases} 2 & \text{if } v_2(d) > v_2(n) \ge 1, \\ 1 & \text{otherwise.} \end{cases}$$
     In particular, for **binary quartics** ($d = 4, n = 2$) over $\mathbb{R}$, $\mathbb{Q}$, or $\mathbb{F}_q$ with $q \equiv 3 \pmod 4$, $\beta_{\mathrm{form}} = 2$: every algebraic $\mathrm{SL}_2$-invariant (including the classical Eisenstein invariants $I$ of degree $2$ and $J$ of degree $3$) is completely blind to orientation reversal ($\det(g) = -1$), even though $\tau$ and $g \cdot \tau$ lie in distinct $\mathrm{SL}_2(K)$-orbits. Similarly, for ternary nonics ($d = 9, n = 3$) over $\mathbb{F}_7$, $\beta_{\mathrm{form}}(9, 3, \mathbb{F}_7) = 3$.

3. **(GIT Null-Cone and Exact Separation Criterion over $\overline{K}$).**
   Let $K = \overline{K}$ be algebraically closed, and let $\mathcal{N}_{S_1}(X) := \{\tau \in X : f(\tau) = 0 \;\forall f \in K[X]^{S_1}_+\}$ be the null cone of $S_1 = \mathrm{SL}_n(K)$ on $X$.
   - *(a) Null-cone blindness:* If $\tau \in \mathcal{N}_{S_1}(X)$ (equivalently $0 \in \overline{S_1 \cdot \tau}$), then $K[X]^{S_1}$ separates **no** $S_1$-orbits inside $G_1 \cdot \tau$.
   - *(b) Semistable exact separation criterion:* If $\tau \in X \setminus \mathcal{N}_{S_1}(X)$ is $G_1$-rigid ($\operatorname{Stab}_{G_1}(\tau) = \mu_d(K) I_n$), let
     $$W(\tau) \;:=\; \gcd\big\{w(f) : f \in K[X]^{S_1}_+ \text{ homogeneous},\; f(\tau) \neq 0\big\} \;\in\; d' \mathbb{Z}_{\ge 1},$$
     where $w(f) = d' \cdot (\deg(f) / n')$. Then the polynomial invariants $K[X]^{S_1}$ separate $S_1$-orbits inside $G_1 \cdot \tau$ up to the exact finite ambiguity subgroup $\mu_{W(\tau)}(K) / \mu_{d'}(K)$ of order $W(\tau)_{p'} / d'_{p'}$; in particular, $K[X]^{S_1}$ separates **all** $S_1$-orbits inside $G_1 \cdot \tau$ if and only if $W(\tau)_{p'} = d'_{p'}$.

### Proof

**Proof of Part 1.**
Let $f \in K[V]^{S(\overline{K})}$ be a nonconstant homogeneous polynomial of degree $D > 0$. Because $S(\overline{K})$ is normal in $G(\overline{K})$ with quotient torus $T := G(\overline{K}) / S(\overline{K}) \cong (\overline{K}^\times)^d$, the rational $G(\overline{K})$-action on $\overline{K}[V]^{S(\overline{K})}_D$ factors through $T$ and decomposes into $T$-weight spaces corresponding to characters $\chi_{\mathbf{w}}(g_1, \dots, g_d) = \prod_{i=1}^d \det(g_i)^{w_i}$ ($w_i \in \mathbb{Z}$). Let $f_{\mathbf{w}}$ be any nonzero $\chi_{\mathbf{w}}$-eigenvector component of $f$ (also homogeneous of degree $D$). Acting by the scalar tuple $(t_1 I_{n_1}, \dots, t_d I_{n_d}) \in G(\overline{K})$ scales every $T \in V$ by $t_1 \cdots t_d$, so
$$(t_1 \cdots t_d)^D f_{\mathbf{w}}(T) \;=\; f_{\mathbf{w}}\big((t_1 I_{n_1}, \dots, t_d I_{n_d}) \cdot T\big) \;=\; \left(\prod_{i=1}^d t_i^{n_i w_i}\right) f_{\mathbf{w}}(T).$$
Because this identity holds for all $(t_1, \dots, t_d) \in (\overline{K}^\times)^d$ and $f_{\mathbf{w}} \neq 0$, comparing exponents of each independent indeterminate $t_i$ gives $n_i w_i = D$ for all $1 \le i \le d$. Therefore $\mathbf{w}$ is uniquely determined by $D$ (so $f = f_{\mathbf{w}}$ is automatically a pure semi-invariant!), $n_i \mid D$ for every $i$ (hence $L = \operatorname{lcm}(n_1, \dots, n_d) \mid D$), and $w_i = D / n_i = (L / n_i)(D / L)$. This proves (a).

For (b), every $f \in K[V]^{S(\overline{K})}$ is a finite sum of homogeneous components $f = \sum_D f_D$ with $f_D \in K[V]^{S(\overline{K})}_D$. For any $g \in G(K)$ with $(\det g_1, \dots, \det g_d) \in K_{\mathrm{alg}}(K)$, we have $\prod_{i=1}^d \det(g_i)^{L/n_i} = 1$, so $f_D(g \cdot T) = 1^{D/L} f_D(T) = f_D(T)$ for every $D$, hence $f(g \cdot T) = f(T)$. When $n_1 = \dots = n_d = n$, $L/n_i = 1$ for all $i$, so $K_{\mathrm{alg}}(K) = \{(\alpha_1, \dots, \alpha_d) \in (K^\times)^d : \prod_{i=1}^d \alpha_i = 1\}$, while $Z_{\mathrm{full}} = \{(a_1^n, \dots, a_d^n) : \prod_{i=1}^d a_i = 1\}$. The projection $(\alpha_1, \dots, \alpha_d) \mapsto (\alpha_1, \dots, \alpha_{d-1}) \bmod (K^\times)^n$ maps $K_{\mathrm{alg}}(K)$ surjectively onto $(K^\times / (K^\times)^n)^{d-1}$ with kernel precisely $Z_{\mathrm{full}}$ (if $\alpha_i = a_i^n$ for $1 \le i \le d - 1$ and $\alpha_d = \prod_{i=1}^{d-1} \alpha_i^{-1}$, setting $a_d := \prod_{i=1}^{d-1} a_i^{-1}$ gives $a_d^n = \alpha_d$ and $\prod_{i=1}^d a_i = 1$). The field-family cardinalities follow immediately from $|K^\times / (K^\times)^n|$.

**Proof of Part 2.**
For a nonconstant homogeneous $f \in K[X]^{S_1(\overline{K})}$ of degree $D > 0$, the same $G_1(\overline{K})/S_1(\overline{K}) \cong \overline{K}^\times$ decomposition gives $f(g \cdot \tau) = \det(g)^w f(\tau)$ for a unique integer $w$. Acting by $t I_n \in G_1(\overline{K})$ scales $\tau \in X$ by $t^d$, yielding $t^{d D} = t^{n w}$ for all $t \in \overline{K}^\times$, i.e., $d D = n w$. Dividing by $g_0 = \gcd(d, n)$ gives $d' D = n' w$ with $\gcd(d', n') = 1$, forcing $n' \mid D$ and $w = d' (D / n')$, proving (a).

For (b), every $g \in G_1(K)$ with $\det(g) \in \mu_{d'}(K)$ satisfies $\det(g)^{d'(D/n')} = 1$ for every $D$, so $f(g \cdot \tau) = f(\tau)$ for every $f \in K[X]^{S_1(\overline{K})}$. Since $\operatorname{Stab}_{G_1(K)}(\tau) = \mu_d(K) I_n$ has determinant image $\mu_d(K)^n \subseteq \mu_{d'}(K)$ (indeed, for $\zeta \in \mu_d(K)$, $(\zeta^n)^{d'} = \zeta^{n d / g_0} = (\zeta^d)^{n'} = 1$), the blindness subgroup inside $Q_{\mathrm{form}}(K) = K^\times / \mu_d(K)^n$ is $B_{\mathrm{form}}(d, n, K) = \mu_{d'}(K) / \mu_d(K)^n$.
- Over $\overline{K}$, the $n$-th power map $\mu_d(\overline{K}) \to \mu_{d'}(\overline{K})$ is surjective (kernel $\mu_{g_0}(\overline{K})$, image order $d_{p'} / (g_0)_{p'} = d'_{p'}$), so $\beta_{\mathrm{form}} = 1$.
- Over $\mathbb{F}_q$ ($N = q - 1$), $|\mu_{d'}(\mathbb{F}_q)| = \gcd(d', N)$ and $|\mu_d(\mathbb{F}_q)^n| = \gcd(d, N) / \gcd(d, n, N)$, giving the exact ratio.
- Over $K \in \{\mathbb{R}, \mathbb{Q}\}$, $\mu_{d'}(K) = \{\pm 1\} \iff 2 \mid d' \iff v_2(d) > v_2(n)$, while $\mu_d(K)^n = \{\pm 1\} \iff 2 \mid d$ and $2 \nmid n$ (i.e., $v_2(d) \ge 1$ and $v_2(n) = 0$). Taking the quotient yields $\beta_{\mathrm{form}} = 2 \iff v_2(d) > v_2(n) \ge 1$, and $1$ otherwise.

**Proof of Part 3.**
Part (a) is immediate from the definition of $\mathcal{N}_{S_1}(X)$ and $G_1$-invariance of $\mathcal{N}_{S_1}(X)$. For (b), let $\tau \in X \setminus \mathcal{N}_{S_1}(X)$ be $G_1$-rigid over $K = \overline{K}$, so the $S_1$-orbits in $G_1 \cdot \tau$ are parameterized bijectively by $Q_{\mathrm{form}}(K) = K^\times / \mu_{d'}(K)$. For any $g \in G_1$, $f(g \cdot \tau) = f(\tau)$ holds for all homogeneous $f \in K[X]^{S_1}_+$ if and only if $\det(g)^{w(f)} = 1$ for every homogeneous $f \in K[X]^{S_1}_+$ with $f(\tau) \neq 0$, which by Bézout's identity holds if and only if $\det(g)^{W(\tau)} = 1$, i.e., $\det(g) \in \mu_{W(\tau)}(K)$. Quotienting by $\mu_{d'}(K)$ yields the exact ambiguity subgroup $\mu_{W(\tau)}(K) / \mu_{d'}(K)$ of order $W(\tau)_{p'} / d'_{p'}$. $\blacksquare$

---

## Theorem 3.4 (Complete Realizability Theorem for Private-Row Tensor Graphs: Exact $d_{\mathrm{surj}}$ Criterion and Achievable Triples $(d_{\mathrm{surj}}, d_{\min}, \delta_G)$)

### Setup and Notation

Let $G = ([n], E)$ be a directed multigraph on $n \ge 1$ vertices with $m = |E| \ge 1$ directed edges $e_i = (u_i \to v_i)$ ($1 \le i \le m$) and **no isolated vertices** ($d^+(v) + d^-(v) \ge 1$ for all $v \in [n]$). Fix nonzero rational (or integer) weights $\alpha_i, \beta_i \in \mathbb{Q}^\times$, and define the **width-$\le 2$ private-row bilinear map** $B_{T_G} : \mathbb{Q}^n \times \mathbb{Q}^{m+1} \to \mathbb{Q}^m$ by
$$\big(B_{T_G}(x, y)\big)_i \;:=\; \alpha_i x_{u_i} y_i + \beta_i x_{v_i} y_0 \qquad (1 \le i \le m),$$
where $y = (y_1, \dots, y_m, y_0) \in \mathbb{Q}^{m+1}$. Associate to $G$ three fundamental invariants:
1. **Minimal left-slice rank:**
   $$d_{\min}(B_{T_G}) \;:=\; \min_{0 \neq x \in \mathbb{Q}^n} \operatorname{rank}_{\mathbb{Q}}\big(y \mapsto B_{T_G}(x, y)\big).$$
2. **Maximum surjective projection dimension:**
   $$d_{\mathrm{surj}}(B_{T_G}) \;:=\; \max\Big\{D \ge 1 : \exists \text{ surjective } \pi : \mathbb{Q}^m \to \mathbb{Q}^D \text{ such that } y \mapsto \pi\big(B_{T_G}(\cdot, y)\big) \text{ surjects onto } \operatorname{Hom}_{\mathbb{Q}}(\mathbb{Q}^n, \mathbb{Q}^D)\Big\}.$$
3. **Degree-imbalance gcd (torus determinant-splitting invariant):** Under the diagonal torus action $(A, B, C) = (\operatorname{diag}(a_1, \dots, a_n), \operatorname{diag}(b_1, \dots, b_m, b_0), \operatorname{diag}(c_1, \dots, c_m))$ fixing $T_G$, eliminating $b_i = a_{u_i}^{-1} a_{v_i} b_0$ and $c_i = a_{v_i}^{-1} b_0^{-1}$ gives the $3 \times (n + 1)$ determinant-exponent matrix whose Smith Normal Form is $(1, 1, \delta_G)$ with
   $$\delta_G \;:=\; \gcd\Big\{\big(d^-(u) - d^-(w)\big) + m\big(d^+(u) - d^+(w)\big) \;:\; u, w \in [n]\Big\} \;\in\; \mathbb{Z}_{\ge 0}$$
   (with $\gcd\{0\} := 0$).

Set $d^+_{\min}(G) := \min_{v \in [n]} d^+(v)$ and $S_{\min}(G) := \{v \in [n] : d^+(v) = d^+_{\min}(G)\}$.

### Statement

1. **(Exact Graph-Theoretic Formulas for $d_{\min}(B_{T_G})$ and $d_{\mathrm{surj}}(B_{T_G})$).**
   For every directed multigraph $G = ([n], E)$ with no isolated vertices and every choice of nonzero weights $\alpha_i, \beta_i \in \mathbb{Q}^\times$:
   - *(a)* $d_{\min}(B_{T_G}) = \min_{v \in [n]} \Big(d^+(v) + \mathbf{1}\big[\exists (u \to v) \in E \text{ with } u \neq v\big]\Big)$.
   - *(b)* $d_{\mathrm{surj}}(B_{T_G})$ is given **exactly** by
     $$d_{\mathrm{surj}}(B_{T_G}) \;=\; \begin{cases}
     1 & \text{if } d^+_{\min}(G) = 0, \\
     d^+_{\min}(G) + 1 & \text{if } d^+_{\min}(G) \ge 1,\;\; S_{\min}(G) = \{v^*\},\;\; \text{and } \exists (w \to v^*) \in E \text{ with } w \neq v^*, \\
     d^+_{\min}(G) & \text{otherwise.}
     \end{cases}$$
   In particular, $d_{\mathrm{surj}}(B_{T_G}) \le d_{\min}(B_{T_G}) \le d_{\mathrm{surj}}(B_{T_G}) + 1$ always holds, and $d_{\mathrm{surj}}(B_{T_G}) < d_{\min}(B_{T_G})$ if and only if $d^+_{\min}(G) \ge 1$, $|S_{\min}(G)| \ge 2$, and every $v \in S_{\min}(G)$ has at least one non-loop incoming edge.

2. **(Complete Realizability Classification of Triples $(a, b, \delta) = (d_{\mathrm{surj}}, d_{\min}, \delta_G)$ for $n \ge 3$).**
   Fix any number of vertices $n \ge 3$. A triple $(a, b, \delta) \in \mathbb{Z}_{\ge 1} \times \mathbb{Z}_{\ge 1} \times \mathbb{Z}_{\ge 0}$ is realized as $(d_{\mathrm{surj}}(B_{T_G}), d_{\min}(B_{T_G}), \delta_G)$ by:
   - *(a) Some directed multigraph $G$ on $n$ vertices (loops allowed, no isolated vertices)* **if and only if**
     $$b \;\in\; \{a,\; a + 1\}.$$
   - *(b) Some **loopless** directed multigraph $G$ on $n$ vertices (no isolated vertices)* **if and only if**
     $$b \;\in\; \{a,\; a + 1\} \qquad \text{and} \qquad (a, b, \delta) \notin \{(a, a, 0) : a \ge 2\}.$$
   Moreover, the unique loopless multigraph on $n$ vertices realizing $(1, 1, 0)$ (up to vertex relabeling) is the directed star $K_{1, n-1}$ with all $n - 1$ edges oriented into a single sink.

3. **(Sharp Boundary Classification at $n = 2$).**
   At $n = 2$, a triple $(a, a + 1, \delta)$ is realizable (with or without loops) **if and only if** $\delta \in \{0, 2, 4, \dots, 2a - 2\}$.

### Proof

**Proof of Part 1.**
- *(a)* Fix $x \in \mathbb{Q}^n \setminus \{0\}$ with support $S := \{v : x_v \neq 0\} \neq \emptyset$. Partition $E$ into $E_1(S) := \{i : u_i \in S\}$ (size $\sum_{u \in S} d^+(u)$), $E_2(S) := \{i : u_i \notin S, v_i \in S\}$, and $E_3(S) := E \setminus (E_1(S) \cup E_2(S))$. In the $m \times (m + 1)$ matrix $M(x)$ of $y \mapsto B_{T_G}(x, y)$, rows in $E_3(S)$ are zero; rows in $E_1(S)$ have pairwise disjoint nonzero entries $\alpha_i x_{u_i}$ in their private columns $y_i$; and rows in $E_2(S)$ vanish in columns $y_1, \dots, y_m$ and have nonzero entry $\beta_i x_{v_i}$ in column $y_0$, spanning a $1$-dimensional space iff $E_2(S) \neq \emptyset$, independent of the span of $E_1(S)$. Thus $\operatorname{rank} M(x) = \sum_{u \in S} d^+(u) + \mathbf{1}[E_2(S) \neq \emptyset]$. Pick $v \in S$. If $E_2(\{v\}) = \emptyset$, then $\operatorname{rank} M(e_v) = d^+(v) \le \operatorname{rank} M(x)$. If $E_2(\{v\}) \neq \emptyset$, then either some $(w \to v)$ has $w \notin S$ (giving $E_2(S) \neq \emptyset$ and $\operatorname{rank} M(x) \ge d^+(v) + 1 = \operatorname{rank} M(e_v)$), or every $(w \to v)$ with $w \neq v$ has $w \in S$ (giving some $w \in S \setminus \{v\}$ with $d^+(w) \ge 1$, so $\operatorname{rank} M(x) \ge d^+(v) + d^+(w) \ge d^+(v) + 1 = \operatorname{rank} M(e_v)$). Minimizing over $v \in [n]$ gives (a).
- *(b)* Always $d_{\mathrm{surj}}(B_{T_G}) \le d_{\min}(B_{T_G})$ (if $y \mapsto \pi(B_{T_G}(\cdot, y))$ surjects onto $\operatorname{Hom}(\mathbb{Q}^n, \mathbb{Q}^D)$, then for every $x \neq 0$, $y \mapsto \pi(B_{T_G}(x, y))$ surjects onto $\mathbb{Q}^D$, so $\operatorname{rank} M(x) \ge D$).
  - If $D := d^+_{\min}(G) = 0$, a vertex $v$ with $d^+(v) = 0$ has a non-loop incoming edge (no isolated vertices), so $d_{\min} = 1$, forcing $d_{\mathrm{surj}} = 1$.
  - Now suppose $D := d^+_{\min}(G) \ge 1$. Defining $\pi : \mathbb{Q}^m \to \mathbb{Q}^D$ by mapping the first $D$ outgoing edges of each vertex $u \in [n]$ to the standard basis $e_1, \dots, e_D \in \mathbb{Q}^D$ (and any remaining edges to $0$) makes $(y_1, \dots, y_m) \mapsto \pi(B_{T_G}(\cdot, (y_1, \dots, y_m, 0)))$ surjective onto $\operatorname{Hom}(\mathbb{Q}^n, \mathbb{Q}^D)$, so $d_{\mathrm{surj}}(B_{T_G}) \ge D$. Since $d_{\min}(B_{T_G}) \le D + 1$, we have $d_{\mathrm{surj}}(B_{T_G}) \in \{D, D + 1\}$.
  - *Necessity for $d_{\mathrm{surj}} = D + 1$:* If $d_{\mathrm{surj}} = D + 1$, then $d_{\min} = D + 1$, so every $v \in S_{\min}(G)$ must have a non-loop incoming edge. Suppose for contradiction that $|S_{\min}(G)| \ge 2$, and pick distinct $v_1, v_2 \in S_{\min}(G)$. For $U := \operatorname{span}\{e_{v_1}, e_{v_2}\} \subseteq \mathbb{Q}^n$, the restricted map $y \mapsto \pi(B_{T_G}|_U(\cdot, y)) : \mathbb{Q}^{m+1} \to \operatorname{Hom}_{\mathbb{Q}}(U, \mathbb{Q}^{D+1})$ depends **only** on the $D$ private variables $y_i$ of $v_1$, the $D$ private variables $y_i$ of $v_2$, and the single shared variable $y_0$ — a total of $2D + 1$ coordinates. Since $\dim \operatorname{Hom}_{\mathbb{Q}}(U, \mathbb{Q}^{D+1}) = 2(D + 1) = 2D + 2 > 2D + 1$, this map cannot be surjective, contradiction! Hence $|S_{\min}(G)| = 1$.
  - *Sufficiency for $d_{\mathrm{surj}} = D + 1$:* Suppose $S_{\min}(G) = \{v^*\}$ and there is an edge $e_{i_0} = (w \to v^*)$ with $w \neq v^*$. Then every $u \neq v^*$ has $d^+(u) \ge D + 1$. Define $\pi : \mathbb{Q}^m \to \mathbb{Q}^{D+1}$ as follows: for $v^*$, map its $D$ outgoing edges to $e_1, \dots, e_D$; for $w$, map $e_{i_0}$ to $\lambda e_{D+1}$ (with $\lambda \in \mathbb{Q}^\times$ to be chosen) and $D$ other outgoing edges of $w$ to $e_1, \dots, e_D$ (and any remaining outgoing edges of $w$ to $0$); for every $u \notin \{v^*, w\}$, map $D + 1$ outgoing edges of $u$ to $e_1, \dots, e_{D+1}$ (and the rest to $0$). Now consider the $(D + 1)$-st coordinate of $\pi(B_{T_G}(e_{v^*}, e_{y_0}))$, which equals $\sum_{i : v_i = v^*} \beta_i \pi_{D+1}(e_i) = \lambda \beta_{i_0} + c_0$, where $c_0 \in \mathbb{Q}$ is independent of $\lambda$. Since $\beta_{i_0} \neq 0$, choosing $\lambda \in \mathbb{Q}^\times$ with $\lambda \beta_{i_0} + c_0 \neq 0$ ensures $\pi_{D+1}(B_{T_G}(e_{v^*}, e_{y_0})) \neq 0$. The private variables of all $u \neq v^*$ independently span $\operatorname{Hom}(\bigoplus_{u \neq v^*} \mathbb{Q} e_u, \mathbb{Q}^{D+1})$; the $D$ private variables of $v^*$ span $\operatorname{Hom}(\mathbb{Q} e_{v^*}, \operatorname{span}\{e_1, \dots, e_D\})$; and $y_0$ (after subtracting the projections onto those already-spanned subspaces) supplies the remaining rank-$1$ basis element $e_{v^*}^* \otimes e_{D+1}$. Hence $y \mapsto \pi(B_{T_G}(\cdot, y))$ is surjective onto $\operatorname{Hom}(\mathbb{Q}^n, \mathbb{Q}^{D+1})$, proving $d_{\mathrm{surj}}(B_{T_G}) = D + 1$.

**Proof of Part 2.**
*Necessity:* Part 1 implies $b \in \{a, a + 1\}$. For the loopless obstruction at $\delta_G = 0$: suppose $G$ is loopless on $n \ge 2$ vertices with $\delta_G = 0$. Then $f(u) := d^-(u) + m d^+(u)$ is constant across all $u \in [n]$.
- If $d^+(u)$ is constant across all $u$ (say $d^+(u) = D \ge 1$), then $d^-(u) = D \ge 1$ for all $u$; since $G$ is loopless, every vertex has a non-loop incoming edge, and $|S_{\min}(G)| = n \ge 2$, so by Part 1 we have $(a, b) = (D, D + 1) \neq (a, a)$.
- If $d^+(u)$ is not constant, pick $u, w$ with $d^+(u) - d^+(w) \ge 1$. Then $d^-(w) - d^-(u) = m(d^+(u) - d^+(w)) \ge m$. Since $0 \le d^-(u), d^-(w) \le m$, this forces $d^-(w) = m$, $d^-(u) = 0$, and $d^+(u) - d^+(w) = 1$. Since all $m$ edges enter $w$ and $G$ is loopless, $d^+(w) = 0$, $d^-(v) = 0$ and $d^+(v) = 1$ for every $v \neq w$, so $G$ is the directed star $K_{1, n-1}$ into $w$, which has $(a, b, \delta_G) = (1, 1, 0)$. Hence no loopless graph realizes $(a, a, 0)$ for $a \ge 2$.

*Sufficiency (explicit constructions for all $n \ge 3$):*
1. **Triple $(a, a + 1, 0)$ ($a \ge 1$, loopless):** Take the $a$-regular directed cycle with $a$ parallel edges $i \to i + 1 \pmod n$ for each $i \in \{0, \dots, n - 1\}$. Then $d^+(v) = d^-(v) = a$ for all $v$, giving $(a, a + 1, 0)$.
2. **Triple $(a, a + 1, \delta)$ ($a \ge 1, \delta \ge 1$, loopless):** To the $a$-regular directed cycle above, add $\delta$ parallel edges $(n - 1) \to (n - 2)$. Then $m = na + \delta$, $d^+(v) = a$ for $v < n - 1$ (so $|S_{\min}| = n - 1 \ge 2$, all with non-loop incoming edges), $d^+(n - 1) = a + \delta$, $d^-(n - 2) = a + \delta$, and $d^-(v) = a$ for $v \neq n - 2$. Thus $f(v) - f(0) = 0$ for $v \le n - 3$, $f(n - 2) - f(0) = \delta$, and $f(n - 1) - f(0) = m\delta$, giving $\delta_G = \gcd(\delta, m\delta) = \delta$ and $(d_{\mathrm{surj}}, d_{\min}, \delta_G) = (a, a + 1, \delta)$.
3. **Triple $(a, a, 0)$ ($a \ge 1$, with loops; and $(1, 1, 0)$ loopless):** Putting $a$ self-loops $(v \to v)$ at each vertex $v \in [n]$ gives $d^+(v) = d^-(v) = a$, no non-loop incoming edges, hence $(a, a, 0)$. For $(1, 1, 0)$ loopless, take the directed star $K_{1, n-1}$.
4. **Triple $(a, a, \delta)$ ($a \ge 1, \delta \ge 1$, loopless) for $n \ge 4$:** Choose an integer $t \ge 1$ large enough that $t\delta \ge \max(2a, (n - 3)a)$ and $m := (2t + 1)\delta \ge na + 1$, and set $k := m - na \ge 1$. On vertices $\{0, 1, \dots, n - 1\}$, place the following loopless edges:
   - $a$ edges $0 \to 1$; $a$ edges $1 \to 2$; $a$ edges $2 \to 1$;
   - for each $v \in \{3, \dots, n - 2\}$, $a$ edges $v \to 2$;
   - from vertex $n - 1$: $t\delta - 2a \ge 0$ edges $(n - 1) \to 1$, and $(t + 1)\delta - (n - 3)a \ge 0$ edges $(n - 1) \to 2$.
   Then $d^+(0) = \dots = d^+(n - 2) = a$, $d^+(n - 1) = a + k$, $d^-(0) = 0$ (source of minimal out-degree $a$, forcing $d_{\mathrm{surj}} = d_{\min} = a$), $d^-(1) = t\delta$, $d^-(2) = (t + 1)\delta$, and $d^-(v) = 0$ for $v \ge 3$. Computing $f(v) - f(0)$ yields $t\delta$, $(t + 1)\delta$, $0$, and $m k = (2t + 1)k\delta$, so $\delta_G = \delta \gcd(t, t + 1, (2t + 1)k) = \delta$.
5. **Triple $(a, a, \delta)$ ($a \ge 1, \delta \ge 1$, loopless) for $n = 3$:** Set
   $$q_1 \;:=\; 1 + (2a - 1)\left\lceil \frac{2a + 1}{\delta} \right\rceil, \qquad k_1 := q_1 \delta - 2a \ge 1, \qquad M := k_1 + 1 \ge 2,$$
   and $R_0 := q_1\big((3a - 2)k_1 + (a - 1)\big) > 0$. Since $q_1 \equiv 1 \pmod{2a - 1}$ and $M = q_1\delta - (2a - 1)$, we have $\gcd(q_1, M) = 1$, and since $\gcd(k_1, M) = \gcd(k_1, k_1 + 1) = 1$, we have $\gcd(M, q_1 k_1) = 1$. Factor $R_0 = R_{\mathrm{share}} \cdot R_{\mathrm{cop}}$ where every prime factor of $R_{\mathrm{share}}$ divides $M$ and $\gcd(R_{\mathrm{cop}}, M) = 1$. By the Chinese Remainder Theorem (inverting $M$ modulo $R_{\mathrm{cop}}$), choose an integer $q_2 \ge \lceil a / \delta \rceil$ such that $M q_2 + q_1 k_1 \equiv 1 \pmod{R_{\mathrm{cop}}}$. Set $A := q_1\delta - a \ge a + 1$ and $B := q_2\delta \ge a$, and form the loopless $3$-vertex multigraph with $a$ edges $0 \to 2$, $A$ edges $1 \to 2$, and $B$ edges $2 \to 1$. Then $d^-(0) = 0$ and $d^+(0) = a = d^+_{\min}(G)$ (so $d_{\mathrm{surj}} = d_{\min} = a$), $m = a + A + B = (q_1 + q_2)\delta$, and
   $$f(1) - f(0) = \delta X, \qquad f(2) - f(0) = \delta Y,$$
   where $X := q_2 + (q_1 + q_2)k_1 = M q_2 + q_1 k_1$ and $Y := q_1 + (q_1 + q_2)(q_2\delta - a)$. By construction, $\gcd(X, M) = \gcd(q_1 k_1, M) = 1$ (so $\gcd(X, R_{\mathrm{share}}) = 1$) and $X \equiv 1 \pmod{R_{\mathrm{cop}}}$ (so $\gcd(X, R_{\mathrm{cop}}) = 1$), hence $\gcd(X, R_0) = 1$. Furthermore, since $M(q_1 + q_2) = X + q_1 \equiv q_1 \pmod X$ and $M q_2 \equiv -q_1 k_1 \pmod X$, direct expansion gives
   $$M^2 Y \;\equiv\; q_1\big(M^2 - q_1 k_1 \delta - M a\big) \;=\; -R_0 \pmod X.$$
   Therefore $\gcd(X, Y) = \gcd(X, M^2 Y) = \gcd(X, R_0) = 1$, proving $\delta_G = \delta \gcd(X, Y) = \delta$.

**Proof of Part 3.**
At $n = 2$, $b = a + 1$ forces $|S_{\min}(G)| = 2$ by Part 1, so $d^+(0) = d^+(1) = a$, $m = 2a$, and both vertices have at least one non-loop incoming edge ($d^-(0) \ge 1, d^-(1) \ge 1$, $d^-(0) + d^-(1) = 2a$). Hence $\delta_G = |d^-(0) - d^-(1)| = 2|d^-(0) - a| \in \{0, 2, 4, \dots, 2a - 2\}$, and every such even value $2k$ ($0 \le k \le a - 1$) is realized by $a - k$ edges $0 \to 1$, $k$ self-loops $0 \to 0$, and $a$ edges $1 \to 0$ (or, without loops, for $k = 0$ by $a$ edges $0 \to 1$ and $a$ edges $1 \to 0$; for $k \ge 1$, loops are needed at $0$ since $d^-(0) = a + k > a = d^+(1)$). $\blacksquare$

---

## Theorem 3.5 (Sharp Polar-Rigidity, Kempf–Ness Moment-Map Criticality, and Real-vs.-Complex Orbit Separation for $d$-Forms)

### Setup and Notation

Fix $n \ge 2$ and $d \ge 2$, and let $X \in \{\mathrm{Sym}^d(\mathbb{C}^n), \bigwedge^d(\mathbb{C}^n)\}$ embedded isometrically and $\mathrm{GL}_n(\mathbb{C})$-equivariantly inside $(\mathbb{C}^n)^{\otimes d}$ equipped with the standard Hermitian inner product $\langle u_1 \otimes \dots \otimes u_d, v_1 \otimes \dots \otimes v_d \rangle := \prod_{j=1}^d \langle u_j, v_j \rangle$. For any $\tau \in X$, define its **mode-$1$ Hermitian Gram operator** $H(\tau) \in \mathrm{Herm}_n(\mathbb{C})$ by
$$\langle H(\tau) u, v \rangle \;:=\; \langle \iota_u \tau,\; \iota_v \tau \rangle \qquad (u, v \in \mathbb{C}^n),$$
where $\iota_u : (\mathbb{C}^n)^{\otimes d} \to (\mathbb{C}^n)^{\otimes (d-1)}$ contracts the first tensor factor against $u$ (in coordinates, $H(\tau)_{a,b} = \sum_{j_2, \dots, j_d} \tau_{a, j_2, \dots, j_d} \overline{\tau_{b, j_2, \dots, j_d}}$). Note that $\operatorname{Tr}(H(\tau)) = \|\tau\|^2$.

Consider a compact classical group $K \in \{U(n), SU(n), O(n, \mathbb{R}), SO(n, \mathbb{R})\}$ with complexification $G := K_{\mathbb{C}} \in \{\mathrm{GL}_n(\mathbb{C}), \mathrm{SL}_n(\mathbb{C}), O(n, \mathbb{C}), SO(n, \mathbb{C})\}$, acting diagonally on $X$ via $g \cdot \tau := g^{\otimes d}(\tau)$.

### Statement

1. **(Sharp Polar-Rigidity Equivalence for Compact Classical Groups).**
   Let $K \in \{U(n), SU(n), O(n, \mathbb{R}), SO(n, \mathbb{R})\}$ with complexification $G = K_{\mathbb{C}}$. For **all** $\tau, \tau' \in X$ (requiring $\tau, \tau' \in X_{\mathbb{R}} \in \{\mathrm{Sym}^d(\mathbb{R}^n), \bigwedge^d(\mathbb{R}^n)\}$ when $K \in \{O(n, \mathbb{R}), SO(n, \mathbb{R})\}$):
   $$\tau \cong_K \tau' \quad \Longleftrightarrow \quad \exists\, g \in G \text{ such that } g \cdot \tau = \tau' \;\text{ and }\; (g^*)^{-1} \cdot \tau = \tau',$$
   equivalently, $\exists\, g \in G$ such that $g \cdot \tau = \tau'$ and $g^* g \in \operatorname{Stab}_G(\tau)$.

2. **(Exact Kempf–Ness Moment-Map Criterion and Orbit-Closure Collapse for $d$-Forms).**
   For any nonzero $\tau \in X \setminus \{0\}$:
   - *(a)* The norm-squared functional $\Phi_\tau : \mathrm{SL}_n(\mathbb{C}) \to \mathbb{R}_{>0}$, $\Phi_\tau(g) := \|g \cdot \tau\|^2$, has a critical point at $g = I_n$ **if and only if** $\tau$ is **isotropic**:
     $$H(\tau) \;=\; \frac{\|\tau\|^2}{n}\, I_n.$$
   - *(b)* Whenever $H(\tau) = \frac{\|\tau\|^2}{n} I_n$, the orbit $\mathrm{SL}_n(\mathbb{C}) \cdot \tau$ is **Zariski-closed** in $X$, $\tau$ attains the global minimum of $\|\cdot\|$ on $\mathrm{SL}_n(\mathbb{C}) \cdot \tau$, and the minimum-norm locus in $\mathrm{SL}_n(\mathbb{C}) \cdot \tau$ is a single $SU(n)$-orbit. Consequently, for any two isotropic forms $\tau, \tau' \in X \setminus \{0\}$,
     $$\tau \cong_{\mathrm{SL}_n(\mathbb{C})} \tau' \quad \Longleftrightarrow \quad \tau \cong_{SU(n)} \tau' \quad (\text{and } \|\tau\| = \|\tau'\|).$$

3. **(Sharp Real-vs.-Complex Separation for Isotropic $d$-Forms).**
   For every even degree $d = 2k \ge 2$ and every $n \ge 2$, the real symmetric $d$-forms $\tau := \sum_{j=1}^n x_j^{2k}$ and $\tau' := -\sum_{j=1}^n x_j^{2k}$ in $\mathrm{Sym}^{2k}(\mathbb{R}^n)$ are both isotropic ($H(\tau) = H(\tau') = I_n$) and satisfy:
   - $\tau \cong_{U(n)} \tau'$ for all $n \ge 2$, and $\tau \cong_{SU(n)} \tau'$ for all **even** $n \ge 2$,
   - yet $\tau \not\cong_{\mathrm{GL}_n(\mathbb{R})} \tau'$ for all $n \ge 2$.

### Proof

**Proof of Part 1.**
- *$(\Rightarrow)$* If $u \in K$ satisfies $u \cdot \tau = \tau'$, then $u \in G$ and $u^* u = I_n$, so $(u^*)^{-1} = u$ and $(u^*)^{-1} \cdot \tau = \tau'$.
- *$(\Leftarrow)$* Suppose $g \in G$ satisfies $g \cdot \tau = \tau'$ and $(g^*)^{-1} \cdot \tau = \tau'$. Then $(g^* g) \cdot \tau = g^* (g \cdot \tau) = g^* \big((g^*)^{-1} \cdot \tau\big) = \tau$, so $A := g^* g \in \operatorname{Stab}_G(\tau)$. Note that $A$ is Hermitian positive definite, so it has a unique Hermitian positive definite square root $P := A^{1/2}$.

  We first verify $P \in G$ and $u := g P^{-1} \in K$ for all four groups:
  - $G = \mathrm{GL}_n(\mathbb{C})$: $P \in \mathrm{GL}_n(\mathbb{C})$ and $u^* u = P^{-1} g^* g P^{-1} = I_n$, so $u \in U(n)$.
  - $G = \mathrm{SL}_n(\mathbb{C})$: $\det(A) = |\det g|^2 = 1$, and since $P$ has strictly positive eigenvalues, $\det(P) = \det(A)^{1/2} = 1$, so $P \in \mathrm{SL}_n(\mathbb{C})$ and $u \in SU(n)$.
  - $G \in \{O(n, \mathbb{C}), SO(n, \mathbb{C})\}$: Since $g^\top g = I_n$, we have $g^\top = g^{-1}$ and $\overline{g}^\top = \overline{g}^{-1}$, so
    $$A^\top = (g^* g)^\top = g^\top \overline{g} = g^{-1} \overline{g} = (\overline{g}^{-1} g)^{-1} = (g^* g)^{-1} = A^{-1}.$$
    Both $P^\top$ and $P^{-1}$ are Hermitian positive definite and satisfy $(P^\top)^2 = A^\top = A^{-1} = (P^{-1})^2$. By uniqueness of the Hermitian positive definite square root, $P^\top = P^{-1}$, so $P \in O(n, \mathbb{C})$, and since $\det P > 0$ we have $P \in SO(n, \mathbb{C})$. Then $u := g P^{-1}$ satisfies both $u^* u = I_n$ and $u^\top u = P^{-\top} g^\top g P^{-1} = P P^{-1} = I_n$, whence $\overline{u} = (u^*)^\top = (u^{-1})^\top = u$, i.e., $u \in O(n, \mathbb{R})$ (and $\det u = \det g / \det P = \det g$, so $u \in SO(n, \mathbb{R})$ whenever $g \in SO(n, \mathbb{C})$).

  It remains to show that $A = P^2 \in \operatorname{Stab}_G(\tau)$ implies $P \in \operatorname{Stab}_G(\tau)$. Let $\{e_1, \dots, e_n\}$ be an orthonormal eigenbasis of $P$ in $\mathbb{C}^n$ with strictly positive eigenvalues $\lambda_1, \dots, \lambda_n > 0$. Then $\{e_{i_1} \otimes \dots \otimes e_{i_d}\}$ is an orthonormal eigenbasis of $P^{\otimes d}$ on $(\mathbb{C}^n)^{\otimes d}$ with strictly positive eigenvalues $\lambda_{i_1} \cdots \lambda_{i_d} > 0$, and an eigenbasis of $(P^2)^{\otimes d}$ with eigenvalues $(\lambda_{i_1} \cdots \lambda_{i_d})^2 > 0$. Expanding $\tau = \sum_{I} c_I e_I$ in this basis, the condition $(P^2)^{\otimes d} \tau = \tau$ holds if and only if $(\lambda_{i_1} \cdots \lambda_{i_d})^2 = 1$ for every multi-index $I = (i_1, \dots, i_d)$ with $c_I \neq 0$. Because every $\lambda_{i_1} \cdots \lambda_{i_d}$ is strictly positive, $(\lambda_{i_1} \cdots \lambda_{i_d})^2 = 1 \iff \lambda_{i_1} \cdots \lambda_{i_d} = 1$. Therefore $P^{\otimes d} \tau = \tau$, so $P \in \operatorname{Stab}_G(\tau)$, and hence
  $$u \cdot \tau \;=\; (g P^{-1}) \cdot \tau \;=\; g \cdot \tau \;=\; \tau'$$
  with $u \in K$.

**Proof of Part 2.**
- *(a)* For any traceless matrix $Y \in \mathfrak{sl}_n(\mathbb{C})$ ($\operatorname{Tr} Y = 0$), compute the first variation of $\Phi_\tau(e^{t Y}) = \|(e^{t Y})^{\otimes d} \tau\|^2$ at $t = 0$:
  $$\left.\frac{d}{dt}\right|_{t=0} \Phi_\tau(e^{t Y}) \;=\; 2 \operatorname{Re}\left\langle \sum_{r=1}^d \big(I^{\otimes (r-1)} \otimes Y \otimes I^{\otimes (d-r)}\big)\tau,\; \tau \right\rangle.$$
  Because $\tau$ is either symmetric or alternating, every coordinate permutation $\sigma \in S_d$ acts on $\tau$ by $\pm 1$, which is unitary and leaves $\langle (I^{\otimes (r-1)} \otimes Y \otimes I^{\otimes (d-r)})\tau, \tau \rangle$ independent of $r \in \{1, \dots, d\}$. Therefore
  $$\left.\frac{d}{dt}\right|_{t=0} \Phi_\tau(e^{t Y}) \;=\; 2 d \operatorname{Re}\big\langle (Y \otimes I^{\otimes (d-1)})\tau,\; \tau \big\rangle \;=\; 2 d \operatorname{Re}\operatorname{Tr}\big(Y H(\tau)\big).$$
  Since $H(\tau)$ is Hermitian, $\operatorname{Re}\operatorname{Tr}(Y H(\tau)) = 0$ for all $Y \in \mathfrak{sl}_n(\mathbb{C})$ if and only if $H(\tau)$ is orthogonal to $\mathfrak{sl}_n(\mathbb{C}) \cap \mathrm{Herm}_n(\mathbb{C})$ under the Hilbert–Schmidt inner product, i.e., $H(\tau) = c I_n$ for a real scalar $c$. Taking traces gives $n c = \operatorname{Tr}(H(\tau)) = \|\tau\|^2$, so $c = \|\tau\|^2 / n$.
- *(b)* By the Kempf–Ness theorem for the linear representation of the reductive group $\mathrm{SL}_n(\mathbb{C})$ with maximal compact subgroup $SU(n)$ on the finite-dimensional Hermitian space $X$, any critical point $\tau$ of $g \mapsto \|g \cdot \tau\|^2$ on $\mathrm{SL}_n(\mathbb{C})$ has a Zariski-closed $\mathrm{SL}_n(\mathbb{C})$-orbit, minimizes $\|\cdot\|$ globally on $\mathrm{SL}_n(\mathbb{C}) \cdot \tau$, and the set of all norm-minimizers in $\mathrm{SL}_n(\mathbb{C}) \cdot \tau$ is a single $SU(n)$-orbit. Thus if $\tau, \tau'$ are both isotropic and $\tau' \in \mathrm{SL}_n(\mathbb{C}) \cdot \tau$, then both lie in the minimum-norm locus of that orbit, so $\tau' \in SU(n) \cdot \tau$ (and $\|\tau\| = \|\tau'\|$).

**Proof of Part 3.**
For $\tau = \sum_{j=1}^n e_j^{\otimes 2k}$ and $\tau' = -\tau$, direct contraction gives $H(\tau) = H(\tau') = I_n = \frac{\|\tau\|^2}{n} I_n$, so both forms are isotropic. Set $\zeta := e^{i\pi / (2k)}$ (so $\zeta^{2k} = -1$). Then $\zeta I_n \in U(n)$ satisfies $(\zeta I_n) \cdot \tau = \zeta^{2k} \tau = -\tau = \tau'$ for every $n \ge 2$, and when $n$ is even, $u := \operatorname{diag}(\zeta, \zeta^{-1}, \dots, \zeta, \zeta^{-1}) \in SU(n)$ satisfies $u \cdot \tau = -\tau = \tau'$. On the other hand, as homogeneous degree-$2k$ polynomial functions on $\mathbb{R}^n$, $\tau(x) = \sum_{j=1}^n x_j^{2k} > 0$ for all $x \in \mathbb{R}^n \setminus \{0\}$ while $\tau'(x) < 0$ for all $x \in \mathbb{R}^n \setminus \{0\}$, so no $g \in \mathrm{GL}_n(\mathbb{R})$ can satisfy $g \cdot \tau = \tau'$. $\blacksquare$
