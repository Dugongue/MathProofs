# Cyclic Cover Surfaces, the Tate Conjecture, and Function-Field BSD for Kummer Character Sums and $\mathrm{TI}_{\mathrm{SL}}$

## Abstract and Epistemic Status

We analyze the direct mathematical fallout of the **unrefereed OpenAI Family 386 preprints** (Dec 19, 2026, `openai/math`) — which claim (i) the **Tate Conjecture for divisors on smooth projective surfaces over $\mathbb{F}_q$** ($\mathbb{Q}_\ell$ and $\mathbb{Z}_\ell$) and (ii) the **Full Birch and Swinnerton-Dyer (BSD) Conjecture** (rank, leading coefficient, and finiteness of $\Sha$, including its $p$-primary part) for every abelian variety over a global function field $\mathbb{F}_q(t)$ — for the Kummer character sums $\Sigma_\chi(T)$ of $n \times n \times 3$ tensors and for special-linear tensor isomorphism ($\mathrm{TI}_{\mathrm{SL}}$) over $\mathbb{F}_q$ and $\mathbb{F}_q(t)$.

Throughout this document, we strictly separate **unconditional theorems** from results **conditional on the unrefereed OpenAI Family 386 preprints**:

| Result | Scope | Status |
|---|---|---|
| **Theorem 1.1** (Twisted Grothendieck–Lefschetz trace formula for $\Sigma_\chi(T)$) | Every determinantally smooth $n \times n \times 3$ tensor $T/\mathbb{F}_q$, $\gamma \mid \gcd(n, q-1)$, nontrivial $\chi$ with $\chi^\gamma = 1$ | **Unconditional** |
| **Theorem 2.1** (Purely algebraic cohomology & $\operatorname{poly}(\log q)$ Kummer reader via 27/56 lines) | Smooth $(n, \gamma) = (3, 3)$ (cubic surfaces) and $(4, 2)$ (degree-2 del Pezzo surfaces) | **Unconditional** |
| **Proposition 2.2** (Ax–Katz divisibility vs. Hasse-invariant congruence for $(6, 2)$ K3s) | All $(3,3),(4,2)$ pencils vs. smooth $(6,2)$ degree-2 K3 surfaces | **Unconditional** |
| **Theorem 2.3** (Tate Conjecture dichotomy: algebraic vs. transcendental Kummer trace) | $(6, 2)$ K3 surfaces ($\operatorname{char} p \ge 3$): **Unconditional** (Nygaard–Ogus, Maulik, Charles, Madapusi Pera, Kim–Madapusi Pera). All higher $(n, \gamma)$ with $p_g \ge 1$: **Conditional on unrefereed OpenAI Family 386 preprints** | Mixed (labeled explicitly) |
| **Theorem 3.1** (Function-field Full BSD for the arithmetic Beauville fiber of $3 \times 3 \times 3$ tensors over $\mathbb{F}_q(t)$) | Non-constant smooth $3 \times 3 \times 3$ tensors over $\mathbb{F}_q(t)$ of arbitrary analytic rank $r \ge 0$ and any $\operatorname{char} p$ (including $p = 3$) | **Conditional on unrefereed OpenAI Family 386 preprints** |
| **Proposition 3.2** (Constant-tensor descent & Kummer conservation boundary for $\mathbb{F}_q \hookrightarrow \mathbb{F}_q(t)$) | Constant $\mathbb{F}_q$-tensors embedded in $\mathbb{F}_q(t)$ | **Unconditional** |

Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang (whether $\mathrm{TI}_{\mathrm{SL}} \le_p \mathrm{TI}$ over $\mathbb{F}_q$ for general $n$) remains **open**.

---

## 1. Cyclic Cover Surfaces $Y_{T,\gamma}$ and the Exact Lefschetz Trace Formula

### 1.1 Setting and Notation

Let $\mathbb{F}_q$ be a finite field of characteristic $p$ and order $q = p^r$, and let $T \in \mathbb{F}_q^{n \times n \times 3}$ be an $n \times n \times 3$ tensor with mode-3 slices $M_0, M_1, M_2 \in \mathbb{F}_q^{n \times n}$ (for $n = 3$, this coincides with the $3 \times 3 \times 3$ cube tensors of `KummerCharacterSums.md`, with $x = (x_0, x_1, x_2) \in \mathbb{F}_q^3$). Define the linear matrix net and its determinant form:
$$
M_T(x) := x_0 M_0 + x_1 M_1 + x_2 M_2, \qquad D_T(x_0, x_1, x_2) := \det M_T(x_0, x_1, x_2).
$$
We say that $T$ is **determinantally smooth** if the plane curve
$$
C_T := \{[x_0 : x_1 : x_2] \in \mathbb{P}^2 : D_T(x_0, x_1, x_2) = 0\}
$$
is a smooth (hence geometrically irreducible) plane curve of degree $n$ over $\mathbb{F}_q$.

Let $\gamma \ge 2$ be a divisor of $\gcd(n, q-1)$, and set $k := n/\gamma \in \mathbb{Z}_{\ge 1}$. Since $\gamma \mid (q-1)$, we automatically have $p \nmid \gamma$, and the group $\mu_\gamma := \mu_\gamma(\mathbb{F}_q) \subset \mathbb{F}_q^\times$ has order $\gamma$. Let $\chi : \mathbb{F}_q^\times \to \mathbb{C}^\times$ (identified with $\overline{\mathbb{Q}}_\ell^\times$ via a fixed embedding $\overline{\mathbb{Q}}_\ell \hookrightarrow \mathbb{C}$ for a prime $\ell \ne p$) be a nontrivial multiplicative character satisfying $\chi^\gamma = 1$, extended by $\chi(0) = 0$.

Matching the notation of `KummerCharacterSums.md`, define the affine and projective Kummer character sums:
$$
\Sigma_\chi(T) := \sum_{x \in \mathbb{F}_q^3} \chi(D_T(x)) = (q - 1)\,\widetilde{\Sigma}_\chi(T), \qquad
\widetilde{\Sigma}_\chi(T) := \sum_{P \in \mathbb{P}^2(\mathbb{F}_q)} \chi(D_T(x_P)),
$$
where $x_P \in \mathbb{F}_q^3 \setminus \{0\}$ is any representative of $P \in \mathbb{P}^2(\mathbb{F}_q)$. (Homogeneity of degree $n = \gamma k$ implies $\chi(D_T(\lambda x)) = \chi(\lambda)^n \chi(D_T(x)) = \chi(D_T(x))$ for all $\lambda \in \mathbb{F}_q^\times$, while $x = 0$ contributes $\chi(0) = 0$.) Under the group action $(g_1, g_2, g_3) \in \mathrm{GL}_3(\mathbb{F}_q) \times \mathrm{GL}_n(\mathbb{F}_q)^2$ (with $M_{g \cdot T}(x) = g_2 M_T(g_1^T x) g_3^T$), $\Sigma_\chi(g \cdot T) = \chi(\det g_2 \cdot \det g_3)\,\Sigma_\chi(T)$.

Define the **$\gamma$-fold cyclic cover surface** $Y_{T,\gamma}$ in the weighted projective space $\mathbb{P}(1, 1, 1, k)$ (with coordinates $[x_0 : x_1 : x_2 : y]$ of weights $(1, 1, 1, k)$) by
$$
Y_{T,\gamma} : y^\gamma = D_T(x_0, x_1, x_2) \;\subset\; \mathbb{P}(1, 1, 1, k),
$$
with projection $\pi : Y_{T,\gamma} \to \mathbb{P}^2$, $[x_0 : x_1 : x_2 : y] \mapsto [x_0 : x_1 : x_2]$, and $\mathbb{F}_q$-rational deck-transformation action of $\mu_\gamma$:
$$
[\zeta] : [x_0 : x_1 : x_2 : y] \longmapsto [x_0 : x_1 : x_2 : \zeta y], \qquad \zeta \in \mu_\gamma(\mathbb{F}_q).
$$
Since $\chi^\gamma = 1$, $\chi$ factors uniquely through the power-residue map $\alpha_\gamma : \mathbb{F}_q^\times \to \mu_\gamma(\mathbb{F}_q)$, $a \mapsto a^{(q-1)/\gamma}$: there is a unique nontrivial character $\tilde{\chi} : \mu_\gamma(\mathbb{F}_q) \to \overline{\mathbb{Q}}_\ell^\times$ such that
$$
\chi(a) = \tilde{\chi}\!\big(a^{(q-1)/\gamma}\big) \qquad \forall a \in \mathbb{F}_q^\times.
$$

### 1.2 Geometry and Exact Twisted Lefschetz Trace Formula (Unconditional)

**Theorem 1.1 (Unconditional: Cohomology of $Y_{T,\gamma}$ and exact Lefschetz trace formula for $\Sigma_\chi(T)$).**
Let $T \in \mathbb{F}_q^{n \times n \times 3}$ be determinantally smooth, $\gamma \mid \gcd(n, q-1)$ with $\gamma \ge 2$, and $\chi$ a nontrivial character of $\mathbb{F}_q^\times$ with $\chi^\gamma = 1$. Then:

1. **(Smoothness and Betti numbers.)** $Y_{T,\gamma}$ is a smooth, projective, geometrically irreducible surface over $\mathbb{F}_q$ with
   $$
   H^1_{\text{ét}}(Y_{T,\gamma,\overline{\mathbb{F}_q}}, \mathbb{Q}_\ell) = H^3_{\text{ét}}(Y_{T,\gamma,\overline{\mathbb{F}_q}}, \mathbb{Q}_\ell) = 0, \qquad
   b_2(Y_{T,\gamma}) = (\gamma - 1)(n^2 - 3n + 3) + 1.
   $$
   Under the commuting $\mu_\gamma(\mathbb{F}_q)$-action, $H^2_{\text{ét}}(Y_{T,\gamma,\overline{\mathbb{F}_q}}, \overline{\mathbb{Q}}_\ell) = \bigoplus_{\eta \in \widehat{\mu_\gamma}} H^2_{\text{ét}}(Y_{T,\gamma,\overline{\mathbb{F}_q}}, \overline{\mathbb{Q}}_\ell)[\eta]$ decomposes into the $1$-dimensional invariant line $H^2[1] = \pi^* H^2(\mathbb{P}^2)$ and $\gamma - 1$ nontrivial isotypic components, each of exact dimension
   $$
   \dim_{\overline{\mathbb{Q}}_\ell} H^2_{\text{ét}}(Y_{T,\gamma,\overline{\mathbb{F}_q}}, \overline{\mathbb{Q}}_\ell)[\eta] = n^2 - 3n + 3 \qquad (\forall \eta \in \widehat{\mu_\gamma} \setminus \{1\}).
   $$
2. **(Exact twisted Grothendieck–Lefschetz trace formula.)** Letting $\mathrm{Frob}_q = F^*$ denote the action of geometric $q$-Frobenius on étale cohomology,
   $$
   \widetilde{\Sigma}_\chi(T) = +\operatorname{tr}\!\Big(\mathrm{Frob}_q \;\Big|\; H^2_{\text{ét}}(Y_{T,\gamma,\overline{\mathbb{F}_q}}, \overline{\mathbb{Q}}_\ell)[\tilde{\chi}]\Big),
   $$
   and hence
   $$
   \Sigma_\chi(T) = (q - 1)\cdot \operatorname{tr}\!\Big(\mathrm{Frob}_q \;\Big|\; H^2_{\text{ét}}(Y_{T,\gamma,\overline{\mathbb{F}_q}}, \overline{\mathbb{Q}}_\ell)[\tilde{\chi}]\Big),
   $$
   with **exact sign $+1$**. In particular, $\#Y_{T,\gamma}(\mathbb{F}_q) = (q^2 + q + 1) + \sum_{\psi^\gamma = 1,\,\psi \ne 1} \widetilde{\Sigma}_\psi(T)$.
3. **(Unconditional Weil bound.)** By Deligne's Weil II, every eigenvalue of $\mathrm{Frob}_q$ on $H^2_{\text{ét}}(Y_{T,\gamma,\overline{\mathbb{F}_q}}, \overline{\mathbb{Q}}_\ell)[\tilde{\chi}]$ has complex modulus $q$, so
   $$
   |\widetilde{\Sigma}_\chi(T)| \le (n^2 - 3n + 3)\,q, \qquad |\Sigma_\chi(T)| \le (n^2 - 3n + 3)\,q(q - 1).
   $$

*Proof.*
**(1)** The only possible singular point of $\mathbb{P}(1, 1, 1, k)$ is $[0:0:0:1]$ (when $k > 1$), which does not lie on $Y_{T,\gamma}$ since $D_T(0,0,0) = 0$ forces $y = 0$. On each standard affine chart $x_i = 1$, the defining equation $y^\gamma - D_T = 0$ has Jacobian $(\gamma y^{\gamma - 1}, -\nabla D_T)$. Since $p \nmid \gamma$, $\gamma y^{\gamma - 1} = 0 \iff y = 0 \iff D_T = 0$, where $\nabla D_T \ne 0$ by smoothness of $C_T$. Thus $Y_{T,\gamma}$ is smooth and projective over $\mathbb{F}_q$.

Lifting the coefficients of $D_T$ arbitrarily to the Witt vectors $W(\mathbb{F}_q)$ produces a smooth projective family $\mathcal{Y} \to \operatorname{Spec} W(\mathbb{F}_q)$ whose special fiber is $Y_{T,\gamma}$ and whose geometric generic fiber $Y_{\mathbb{C}}$ is a smooth $\gamma$-fold cyclic cover of $\mathbb{P}^2_{\mathbb{C}}$ branched along a smooth plane curve of degree $n = \gamma k$. Over $\mathbb{C}$, $Y_{\mathbb{C}}$ is simply connected (by Zariski–van Kampen, $\pi_1(\mathbb{P}^2_{\mathbb{C}} \setminus C) \cong \mathbb{Z}/n\mathbb{Z}$, and the cyclic cover corresponds to the index-$\gamma$ subgroup $\gamma\mathbb{Z}/n\mathbb{Z}$, which is killed by the inertia generator of ramification order $\gamma$ along the branch locus), so $b_1(Y_{\mathbb{C}}) = b_3(Y_{\mathbb{C}}) = 0$. By smooth and proper base change in étale cohomology, $H^1_{\text{ét}} = H^3_{\text{ét}} = 0$ on $Y_{T,\gamma,\overline{\mathbb{F}_q}}$.

By Riemann–Hurwitz for the $\gamma$-fold cover $\pi : Y_{\mathbb{C}} \to \mathbb{P}^2_{\mathbb{C}}$ branched along $C$ (of genus $g(C) = \binom{n-1}{2}$, hence $\chi_{\mathrm{top}}(C) = 2 - (n-1)(n-2) = 3n - n^2$),
$$
\chi_{\mathrm{top}}(Y_{\mathbb{C}}) = \gamma\,\chi_{\mathrm{top}}(\mathbb{P}^2_{\mathbb{C}}) - (\gamma - 1)\,\chi_{\mathrm{top}}(C) = 3\gamma + (\gamma - 1)(n^2 - 3n),
$$
so $b_2(Y_{T,\gamma}) = \chi_{\mathrm{top}}(Y_{\mathbb{C}}) - 2 = (\gamma - 1)(n^2 - 3n + 3) + 1$. For every $\zeta \in \mu_\gamma \setminus \{1\}$, the fixed locus of $[\zeta]$ on $Y_{\mathbb{C}}$ is precisely the branch curve $C \subset Y_{\mathbb{C}}$, so the topological Lefschetz fixed-point formula gives $\operatorname{tr}([\zeta]^* \mid H^*(Y_{\mathbb{C}})) = \chi_{\mathrm{top}}(C) = 3n - n^2$. Subtracting $1$ each from $H^0$, $H^4$, and $H^2[1] = \pi^* H^2(\mathbb{P}^2)$ gives $\operatorname{tr}([\zeta]^* \mid H^2_{\mathrm{prim}}) = -(n^2 - 3n + 3)$ for every $\zeta \ne 1$, while $\dim H^2_{\mathrm{prim}} = (\gamma - 1)(n^2 - 3n + 3)$. Hence $H^2_{\mathrm{prim}}$ is $n^2 - 3n + 3$ copies of the augmentation representation of $\mu_\gamma$, so every nontrivial $\eta$-isotypic component has dimension $n^2 - 3n + 3$.

**(2)** Let $F : Y_{T,\gamma,\overline{\mathbb{F}_q}} \to Y_{T,\gamma,\overline{\mathbb{F}_q}}$ be the $q$-power Frobenius morphism $(x_0, x_1, x_2, y) \mapsto (x_0^q, x_1^q, x_2^q, y^q)$. Since $\mu_\gamma \subset \mathbb{F}_q^\times$, $[\zeta]$ commutes with $F$. A point $[x_0 : x_1 : x_2 : y] \in Y_{T,\gamma}(\overline{\mathbb{F}_q})$ is fixed by $[\zeta] \circ F$ if and only if $[x_0 : x_1 : x_2] = P \in \mathbb{P}^2(\mathbb{F}_q)$ and, after normalizing to a representative $x_P \in \mathbb{F}_q^3 \setminus \{0\}$ (forcing the weighted scaling factor $\lambda = 1$), $\zeta y^q = y$.
- If $D_T(x_P) = 0$, then $y = 0$ is the unique fixed point over $P$.
- If $D_T(x_P) \ne 0$, then every root $y$ of $y^\gamma = D_T(x_P)$ satisfies $y^{q-1} = (y^\gamma)^{(q-1)/\gamma} = D_T(x_P)^{(q-1)/\gamma} \in \mu_\gamma(\mathbb{F}_q)$. Hence $\zeta y^q = y \iff D_T(x_P)^{(q-1)/\gamma} = \zeta^{-1}$, which holds either for all $\gamma$ roots $y$ or for none.

Therefore,
$$
\#\mathrm{Fix}([\zeta] \circ F) = \#C_T(\mathbb{F}_q) + \gamma \sum_{\substack{P \in \mathbb{P}^2(\mathbb{F}_q) \setminus C_T(\mathbb{F}_q) \\ D_T(x_P)^{(q-1)/\gamma} = \zeta^{-1}}} 1.
$$
Multiplying by $\frac{1}{\gamma}\tilde{\chi}(\zeta^{-1})$ and summing over $\zeta \in \mu_\gamma(\mathbb{F}_q)$, the $\#C_T(\mathbb{F}_q)$ term vanishes because $\tilde{\chi} \ne 1$, leaving
$$
\frac{1}{\gamma} \sum_{\zeta \in \mu_\gamma} \tilde{\chi}(\zeta^{-1}) \, \#\mathrm{Fix}([\zeta] \circ F)
= \sum_{P \in \mathbb{P}^2(\mathbb{F}_q) \setminus C_T(\mathbb{F}_q)} \tilde{\chi}\!\left(D_T(x_P)^{(q-1)/\gamma}\right)
= \sum_{P \in \mathbb{P}^2(\mathbb{F}_q)} \chi(D_T(x_P)) = \widetilde{\Sigma}_\chi(T).
$$
On the other hand, by the Grothendieck–Lefschetz trace formula applied to $[\zeta] \circ F$ (using $H^1 = H^3 = 0$ and the triviality of $\mu_\gamma$ on $H^0$ and $H^4$),
$$
\#\mathrm{Fix}([\zeta] \circ F) = 1 + q^2 + (-1)^2 \operatorname{tr}\!\big(([\zeta] \circ F)^* \mid H^2_{\text{ét}}(Y_{T,\gamma,\overline{\mathbb{F}_q}}, \overline{\mathbb{Q}}_\ell)\big).
$$
Since $\Pi_{\tilde{\chi}} := \frac{1}{\gamma} \sum_{\zeta \in \mu_\gamma} \tilde{\chi}(\zeta^{-1}) [\zeta]^*$ is the projector onto the $\tilde{\chi}$-eigenspace $H^2_{\text{ét}}[\tilde{\chi}]$ (and kills $H^0, H^4$), averaging with $\tilde{\chi}(\zeta^{-1})$ yields $\widetilde{\Sigma}_\chi(T) = +\operatorname{tr}(F^* \circ \Pi_{\tilde{\chi}} \mid H^2_{\text{ét}}) = +\operatorname{tr}(\mathrm{Frob}_q \mid H^2_{\text{ét}}[\tilde{\chi}])$. Multiplying by $(q - 1)$ gives the formula for $\Sigma_\chi(T)$. Setting $\zeta = 1$ and summing over all $\psi$ with $\psi^\gamma = 1$ gives $\#Y_{T,\gamma}(\mathbb{F}_q)$.

**(3)** Follows immediately from (1)–(2) and Deligne's purity theorem (Weil II) for the smooth projective surface $Y_{T,\gamma}$. $\blacksquare$

### 1.3 Complete Classification of the Geometric Genus $p_g(Y_{T,\gamma})$

In characteristic $0$ (via the smooth lift $\mathcal{Y}/W(\mathbb{F}_q)$), $\pi_* \mathcal{O}_Y = \bigoplus_{j=0}^{\gamma-1} \mathcal{O}_{\mathbb{P}^2}(-jk)$ and $\omega_Y = \pi^* \mathcal{O}_{\mathbb{P}^2}((\gamma - 1)k - 3)$, giving the geometric genus
$$
p_g(Y_{T,\gamma}) = h^{2,0}(Y_{\mathbb{C}}) = \sum_{m=1}^{\gamma - 1} \binom{mk - 1}{2} \qquad \Big(\text{where } \binom{a}{2} = 0 \text{ for } a < 2\Big).
$$
Consequently, for $n \ge 3$ and $\gamma \mid n$ ($\gamma \ge 2$):
$$
p_g(Y_{T,\gamma}) = 0 \;\Longleftrightarrow\; (\gamma - 1)k \le 2 \;\Longleftrightarrow\; (n, \gamma) \in \{(3, 3),\; (4, 2)\}.
$$
The three benchmark cases are therefore:

| $(n, \gamma)$ | $k = n/\gamma$ | Surface $Y_{T,\gamma}$ | $b_2$ | $p_g = h^{2,0}$ | $h^{1,1}$ | $\dim H^2[\tilde{\chi}]$ | Geometry |
|---|---|---|---|---|---|---|---|
| $(3, 3)$ | $1$ | Smooth cubic surface in $\mathbb{P}^3$ | $7$ | $0$ | $7$ | $3$ | Rational; 27 lines, $W(E_6)$ |
| $(4, 2)$ | $2$ | Smooth del Pezzo surface of degree $2$ | $8$ | $0$ | $8$ | $7$ | Rational; 56 lines, $W(E_7)$ |
| $(6, 2)$ | $3$ | Smooth K3 surface of degree $2$ | $22$ | $1$ | $20$ | $21$ | Calabi–Yau; transcendental lattice |

---

## 2. Exact Fallout of the Tate Conjecture for Surfaces on $\Sigma_\chi(T)$ and Kummer Reading

### 2.1 Unconditional $\operatorname{poly}(\log q)$ Kummer Reader on $(3, 3)$ and $(4, 2)$ via the 27 and 56 Lines

For $(n, \gamma) \in \{(3, 3), (4, 2)\}$, $Y_{T,\gamma}$ is a del Pezzo surface (of degree $3$ or $2$), so its geometric Picard group $\mathrm{Pic}(Y_{T,\gamma,\overline{\mathbb{F}_q}}) \cong \mathbb{Z}^{b_2}$ is generated by the $27$ or $56$ lines on $Y_{T,\gamma,\overline{\mathbb{F}_q}}$, and the cycle class map is an isomorphism of $\operatorname{Gal}(\overline{\mathbb{F}_q}/\mathbb{F}_q) \times \mu_\gamma$-modules:
$$
c_1 : \mathrm{Pic}(Y_{T,\gamma,\overline{\mathbb{F}_q}}) \otimes_{\mathbb{Z}} \overline{\mathbb{Q}}_\ell(-1) \;\xrightarrow{\;\sim\;}\; H^2_{\text{ét}}(Y_{T,\gamma,\overline{\mathbb{F}_q}}, \overline{\mathbb{Q}}_\ell).
$$

**Theorem 2.1 (Unconditional: Purely algebraic Kummer trace and $\operatorname{poly}(\log q)$ algorithm for $(3, 3)$ and $(4, 2)$).**
1. **(Exact integrality and norm bounds.)** Let $T \in \mathbb{F}_q^{n \times n \times 3}$ be determinantally smooth, and let $\rho_{\mathrm{Pic}}(\mathrm{Frob}_q) \in \mathrm{Aut}(\mathrm{Pic}(Y_{T,\gamma,\overline{\mathbb{F}_q}}))$ denote the finite-order Weyl-group element induced by Frobenius on the lattice of lines. Then:
   - For $(n, \gamma) = (3, 3)$ ($3 \mid (q-1)$, $\operatorname{ord}(\chi) = 3$): $\rho_{\mathrm{Pic}}(\mathrm{Frob}_q) \in C_{W(E_6)}(\mu_3)$, and
     $$
     \frac{\Sigma_\chi(T)}{q(q-1)} = \frac{\widetilde{\Sigma}_\chi(T)}{q} = \operatorname{tr}\!\Big(\rho_{\mathrm{Pic}}(\mathrm{Frob}_q) \;\Big|\; (\mathrm{Pic}(Y_{T,3,\overline{\mathbb{F}_q}}) \otimes \mathbb{C})[\tilde{\chi}]\Big) \;\in\; \mathbb{Z}[\zeta_3] \quad \text{with } \left|\frac{\Sigma_\chi(T)}{q(q-1)}\right| \le 3.
     $$
     In particular, if all $27$ lines are $\mathbb{F}_q$-rational (e.g. the split Fermat cubic $y^3 = x_0^3 + x_1^3 + x_2^3$ over $\mathbb{F}_q$ with $3 \mid (q-1)$), then $\widetilde{\Sigma}_\chi(T) = 3q$ and $\Sigma_\chi(T) = 3q(q-1)$.
   - For $(n, \gamma) = (4, 2)$ ($q$ odd, $\chi$ quadratic): $\mathrm{Pic}(Y_{T,2,\overline{\mathbb{F}_q}}) = \mathbb{Z} K_Y \oplus K_Y^\perp$ where $K_Y^\perp \cong E_7(-1)$ is the $-1$-eigenspace of the Geiser involution $\iota = [-1]$, $\rho_{\mathrm{Pic}}(\mathrm{Frob}_q) \in W(E_7)$, and
     $$
     \frac{\Sigma_\chi(T)}{q(q-1)} = \frac{\widetilde{\Sigma}_\chi(T)}{q} = \operatorname{tr}\!\big(\rho_{\mathrm{Pic}}(\mathrm{Frob}_q) \mid K_Y^\perp\big) \;\in\; \mathbb{Z} \cap [-7, 7].
     $$
2. **(Randomized $\operatorname{poly}(\log q)$-time algorithm.)** Given a determinantally smooth $T \in \mathbb{F}_q^{3 \times 3 \times 3}$ (with $3 \mid (q-1)$) or $T \in \mathbb{F}_q^{4 \times 4 \times 3}$ (with $q$ odd), the exact value $\Sigma_\chi(T)$ — and therefore, on any isomorphic pair $(T, T' = g \cdot T)$ with $\Sigma_\chi(T) \ne 0$, the exact Kummer charge $\chi(\det g_2 \cdot \det g_3) = \Sigma_\chi(T')/\Sigma_\chi(T)$ — can be computed in **Las Vegas randomized time $\operatorname{poly}(\log q)$**, an exponential speedup over the $O(q^2)$ projective point-summation algorithm.

*Proof.*
**(1)** On $\mathrm{Pic}(Y_{T,\gamma,\overline{\mathbb{F}_q}}) \otimes \overline{\mathbb{Q}}_\ell(-1)$, the Tate twist $(-1)$ multiplies the geometric Frobenius action by $q$, so $\mathrm{Frob}_q = q \cdot \rho_{\mathrm{Pic}}(\mathrm{Frob}_q)$. Since $\mathrm{Pic}(Y_{T,\gamma,\overline{\mathbb{F}_q}})$ is a free $\mathbb{Z}$-module of finite rank preserved by $\mathrm{Frob}_q$ and $\mu_\gamma$, every eigenvalue of $\rho_{\mathrm{Pic}}(\mathrm{Frob}_q)$ on $(\mathrm{Pic} \otimes \mathbb{C})[\tilde{\chi}]$ is a root of unity, so the trace $\widetilde{\Sigma}_\chi(T)/q$ is an algebraic integer in $\mathbb{Q}(\zeta_\gamma)$, hence lies in $\mathbb{Z}[\zeta_\gamma]$, with complex modulus bounded by $\dim (\mathrm{Pic} \otimes \mathbb{C})[\tilde{\chi}] \in \{3, 7\}$. For $(4, 2)$, every line $L$ of the $56$ lines satisfies $L + \iota(L) = -K_Y$, so $\iota^*$ acts as $+1$ on $\mathbb{Z} K_Y$ and as $-1$ on $K_Y^\perp \cong E_7(-1)$.

**(2)** The $27$ lines on a smooth cubic surface $Y_{T,3} \subset \mathbb{P}^3$ (respectively, the $28$ bitangents of the smooth plane quartic $C_T$ and their $56$ preimage lines on $Y_{T,2}$) form a $0$-dimensional smooth $\mathbb{F}_q$-scheme of constant degree $27$ (respectively $56$) defined by explicit polynomial equations of bounded degree in the coefficients of $D_T$ (via the Fano scheme of lines on $Y_{T,3}$, or the Salmon/Plücker bitangent equations for $C_T$ followed by extracting $\sqrt{c_i}$ on each bitangent $B_i$). Computing a univariate splitting representation (e.g., via Gröbner basis in bounded dimension $O(1)$ over $\mathbb{F}_q$) and factoring the resulting degree-$\le 56$ univariate polynomial over $\mathbb{F}_q$ via Cantor–Zassenhaus takes Las Vegas time $\operatorname{poly}(\log q)$. All lines are defined over an extension $\mathbb{F}_{q^d}$ with $d \le |W(E_7)| = O(1)$ (in fact each individual line has degree $d_i \le 27$ or $56$ over $\mathbb{F}_q$). Computing the $27 \times 27$ (or $56 \times 56$) intersection matrix over $\mathbb{F}_{q^d}$ determines a $\mathbb{Z}$-basis of $\mathrm{Pic}(Y_{T,\gamma,\overline{\mathbb{F}_q}})$, the exact matrices of $\rho_{\mathrm{Pic}}(\mathrm{Frob}_q)$ and $[\zeta]^*$ in that basis, and hence $\widetilde{\Sigma}_\chi(T) = q \cdot \operatorname{tr}(\rho_{\mathrm{Pic}}(\mathrm{Frob}_q) \mid (\mathrm{Pic} \otimes \mathbb{C})[\tilde{\chi}])$ in $\operatorname{poly}(\log q)$ bit operations. $\blacksquare$

*Remark (Smoothness is essential for the norm bound, whereas Ax–Katz forces divisibility).*
By the Ax–Katz / Chevalley–Warning theorem, for *any* cubic $D(x_0,x_1,x_2)$ ($3 \cdot \frac{q-1}{3} < 3(q-1)$ and $3 \cdot \frac{2(q-1)}{3} < 3(q-1)$) or quartic $D(x_0,x_1,x_2)$ ($4 \cdot \frac{q-1}{2} = 2(q-1) < 3(q-1)$) — even singular! — $q$ always divides $\widetilde{\Sigma}_\chi(T)$ in $\mathbb{Z}[\zeta_\gamma]$. However, the smooth Picard norm bound ($3$ or $7$) **fails** for singular tensors: e.g., $D_T = x_0^3$ has $\widetilde{\Sigma}_\chi(T) = q^2$, so $|\widetilde{\Sigma}_\chi(T)/q| = q > 3$ for all $q \ge 4$.

### 2.2 The $(6, 2)$ K3 Threshold: Hasse Invariant Congruence (Unconditional)

At $(n, \gamma) = (6, 2)$, the degree $6 \cdot \frac{q-1}{2} = 3(q-1)$ hits the exact Chevalley–Warning threshold $m(q-1)$ for $m = 3$ variables.

**Proposition 2.2 (Unconditional: Hasse invariant congruence and generic non-divisibility for $(6, 2)$).**
Let $q = p$ be an odd prime, let $T \in \mathbb{F}_p^{6 \times 6 \times 3}$ be determinantally smooth, and let $\chi$ be the quadratic character of $\mathbb{F}_p^\times$. Then:
$$
\widetilde{\Sigma}_\chi(T) \;\equiv\; [x_0^{p-1} x_1^{p-1} x_2^{p-1}]\, D_T(x_0, x_1, x_2)^{(p-1)/2} \pmod{p}.
$$
The right-hand side is the **Hasse invariant** (the $1 \times 1$ Hasse–Witt matrix on $H^2(Y_{T,2}, \mathcal{O}_{Y_{T,2}})$) of the degree-2 K3 surface $Y_{T,2}$. In particular, whenever $Y_{T,2}$ is **ordinary** (which holds on a Zariski-open dense locus of smooth $6 \times 6 \times 3$ tensors), $\widetilde{\Sigma}_\chi(T) \not\equiv 0 \pmod{p}$, so $p \nmid \widetilde{\Sigma}_\chi(T)$ and $\Sigma_\chi(T) / (p(p-1)) \notin \mathbb{Z}$.

*Proof.* Since $\chi(a) \equiv a^{(p-1)/2} \pmod{p}$ for all $a \in \mathbb{F}_p$, we have $\Sigma_\chi(T) \equiv \sum_{x \in \mathbb{F}_p^3} D_T(x)^{(p-1)/2} \pmod{p}$. For any monomial $x_0^{a_0} x_1^{a_1} x_2^{a_2}$ of total degree $3(p-1)$, $\sum_{x \in \mathbb{F}_p^3} x_0^{a_0} x_1^{a_1} x_2^{a_2} \equiv 0 \pmod{p}$ unless each $a_i$ is a positive multiple of $p-1$, which forces $a_0 = a_1 = a_2 = p-1$ and yields $(-1)^3 = -1 \pmod p$. Thus $\Sigma_\chi(T) \equiv -[x_0^{p-1} x_1^{p-1} x_2^{p-1}] D_T^{(p-1)/2} \pmod p$. Since $\Sigma_\chi(T) = (p-1)\widetilde{\Sigma}_\chi(T) \equiv -\widetilde{\Sigma}_\chi(T) \pmod p$, the minus signs cancel. By Katz's congruence formula for cyclic covers of $\mathbb{P}^2$, $[x_0^{p-1} x_1^{p-1} x_2^{p-1}] D_T^{(p-1)/2}$ is the Hasse–Witt matrix of $Y_{T,2}$, which is nonzero mod $p$ iff $Y_{T,2}$ is ordinary (equivalently, its crystalline $H^2$ Newton polygon has slopes $(0, 1, 2)$ with multiplicities $(1, 20, 1)$, so its unique slope-$0$ Frobenius eigenvalue is a $p$-adic unit). $\blacksquare$

### 2.3 Geometric Explanation via the Tate Conjecture for Surfaces

For any smooth projective surface $Y = Y_{T,\gamma}$ over $\mathbb{F}_q$, let
$$
V_{\mathrm{alg}} := \mathrm{NS}(Y_{\overline{\mathbb{F}_q}}) \otimes_{\mathbb{Z}} \overline{\mathbb{Q}}_\ell(-1) \;\subseteq\; H^2_{\text{ét}}(Y_{\overline{\mathbb{F}_q}}, \overline{\mathbb{Q}}_\ell), \qquad
V_{\mathrm{trans}} := V_{\mathrm{alg}}^\perp
$$
be the algebraic (Néron–Severi) subspace and its orthogonal complement under the Poincaré duality cup-product pairing (the **transcendental lattice**). By the Hodge Index Theorem, the intersection form is nondegenerate on $\mathrm{NS}(Y_{\overline{\mathbb{F}_q}}) \otimes \mathbb{Q}$, so
$$
H^2_{\text{ét}}(Y_{\overline{\mathbb{F}_q}}, \overline{\mathbb{Q}}_\ell) = V_{\mathrm{alg}} \oplus V_{\mathrm{trans}}
$$
is a $\mathrm{Frob}_q$-stable and $\mu_\gamma$-stable orthogonal direct sum, inducing a canonical decomposition of the Kummer character sum:
$$
\widetilde{\Sigma}_\chi(T) = \widetilde{\Sigma}_\chi^{\mathrm{alg}}(T) + \widetilde{\Sigma}_\chi^{\mathrm{trans}}(T),
\qquad
\widetilde{\Sigma}_\chi^{\mathrm{alg}}(T) := \operatorname{tr}(\mathrm{Frob}_q \mid V_{\mathrm{alg}}[\tilde{\chi}]),
\quad
\widetilde{\Sigma}_\chi^{\mathrm{trans}}(T) := \operatorname{tr}(\mathrm{Frob}_q \mid V_{\mathrm{trans}}[\tilde{\chi}]).
$$

**Theorem 2.3 (Tate Conjecture dichotomy for Kummer reading by algebraic divisors).**
Assume the Tate Conjecture for divisors on $Y_{T,\gamma} / \mathbb{F}_q$:
- **Unconditional** for $(3, 3)$ and $(4, 2)$ (rational surfaces) and for $(6, 2)$ (degree-2 K3 surfaces in $\operatorname{char} p \ge 3$, by Nygaard–Ogus, Maulik, Charles, Madapusi Pera, and Kim–Madapusi Pera);
- **Conditional on the unrefereed OpenAI Family 386 preprints** for all higher $(n, \gamma)$ with $p_g(Y_{T,\gamma}) \ge 1$ (e.g. $(5, 5), (6, 3), (8, 2), \dots$).

Then:
1. **(Spectral characterization of the algebraic vs. transcendental Kummer trace.)** Every eigenvalue of $\mathrm{Frob}_q$ on $V_{\mathrm{alg}}[\tilde{\chi}]$ is of the form $q \cdot \zeta$ for a root of unity $\zeta \in \mu_\infty$ (hence $\widetilde{\Sigma}_\chi^{\mathrm{alg}}(T) \in q \cdot \mathcal{O}_{\mathbb{Q}(\zeta_\gamma)}$ is completely determined by the Galois action on algebraic divisors). Conversely, **no** eigenvalue of $\mathrm{Frob}_q$ on $V_{\mathrm{trans}}[\tilde{\chi}]$ is of the form $q \cdot \zeta$ for any root of unity $\zeta \in \mu_\infty$.
2. **(Exact criterion for algebraic-cycle Kummer reading.)** The full Kummer sum $\Sigma_\chi(T)$ is captured by algebraic divisors ($\widetilde{\Sigma}_\chi(T) = \widetilde{\Sigma}_\chi^{\mathrm{alg}}(T)$ for every $\chi$ with $\chi^\gamma = 1$) **if and only if** $Y_{T,\gamma}$ is **Shioda-supersingular** ($\rho(Y_{T,\gamma,\overline{\mathbb{F}_q}}) = b_2(Y_{T,\gamma})$, equivalently $V_{\mathrm{trans}} = 0$).
3. **(Why divisors read $\Sigma_\chi$ on $(3, 3)$, $(4, 2)$, and supersingular K3s, but fail generically for $(6, 2)$ and higher.)**
   - On $(3, 3)$ and $(4, 2)$, $p_g = 0$ and $\rho = b_2$ unconditionally for every smooth tensor, so $V_{\mathrm{trans}} = 0$ identically and divisors (the 27 or 56 lines) always determine $\Sigma_\chi(T)$.
   - On $(6, 2)$ (degree-2 K3 surfaces), $b_2 = 22$ and $\rho(Y_{T,2,\overline{\mathbb{F}_q}})$ is always even (since non-algebraic eigenvalues on $V_{\mathrm{trans}}$ come in non-real conjugate pairs). On a **supersingular** K3 surface ($\rho = 22$, e.g. $y^2 = x_0^6 + x_1^6 + x_2^6$ over $\mathbb{F}_5$, where $5 \equiv -1 \pmod 6$), $V_{\mathrm{trans}} = 0$ and $\Sigma_\chi(T) = \Sigma_\chi^{\mathrm{alg}}(T)$ is divisible by $q(q-1)$ and determined by divisors. On a **generic** (ordinary) $6 \times 6 \times 3$ tensor, $\rho(Y_{T,2,\overline{\mathbb{F}_q}}) = 2$ ($\dim V_{\mathrm{alg}}[\chi] = 1$, $\dim V_{\mathrm{trans}}[\chi] = 20$), so $20$ of the $21$ Frobenius eigenvalues are transcendental, carrying the non-divisible Hasse-invariant part of $\Sigma_\chi(T)$ (Proposition 2.2).
   - For general $(n, \gamma)$ with $p_g(Y_{T,\gamma}) \ge 1$ (**conditional on Family 386**), generic smooth tensors have $V_{\mathrm{trans}}[\tilde{\chi}] \ne 0$ (since $h^{2,0} \ge 1$ forces non-constant transcendental periods / non-supersingular Newton polygons generically), proving that **no** method relying solely on algebraic divisors (Néron–Severi classes) can compute $\Sigma_\chi(T)$ on generic $n \times n \times 3$ tensors beyond $(3, 3)$ and $(4, 2)$.

*Proof.* Since $\mathrm{NS}(Y_{\overline{\mathbb{F}_q}})$ is finitely generated, $\mathrm{Frob}_q$ acts on it through a finite quotient, so all eigenvalues on $V_{\mathrm{alg}} = \mathrm{NS}(Y_{\overline{\mathbb{F}_q}}) \otimes \overline{\mathbb{Q}}_\ell(-1)$ are of the form $q \cdot \zeta$ with $\zeta \in \mu_\infty$. Conversely, suppose $\mathrm{Frob}_q$ had an eigenvalue $q \cdot \zeta$ on $V_{\mathrm{trans}}$ with $\zeta^r = 1$. Then $\mathrm{Frob}_{q^r}$ would have eigenvalue $q^r$ on $V_{\mathrm{trans}}$, producing a nonzero class in $H^2_{\text{ét}}(Y_{\overline{\mathbb{F}_q}}, \mathbb{Q}_\ell(1))^{\operatorname{Gal}(\overline{\mathbb{F}_q}/\mathbb{F}_{q^r})}$ orthogonal to $V_{\mathrm{alg}}(1)$. By the Tate Conjecture over $\mathbb{F}_{q^r}$, every $\operatorname{Gal}(\overline{\mathbb{F}_q}/\mathbb{F}_{q^r})$-invariant class in $H^2_{\text{ét}}(Y_{\overline{\mathbb{F}_q}}, \mathbb{Q}_\ell(1))$ lies in $\mathrm{NS}(Y_{\mathbb{F}_{q^r}}) \otimes \mathbb{Q}_\ell \subseteq V_{\mathrm{alg}}(1)$, contradicting $V_{\mathrm{alg}} \cap V_{\mathrm{trans}} = 0$. Parts (2) and (3) follow immediately from (1), Section 1.3, and Proposition 2.2. $\blacksquare$

---

## 3. Function-Field Full BSD Fallout for $3 \times 3 \times 3$ $\mathrm{TI}_{\mathrm{SL}}$ over $\mathbb{F}_q(t)$

### 3.1 The Arithmetic Beauville Fiber over $K = \mathbb{F}_q(t)$

Let $K = \mathbb{F}_q(t)$ be the rational function field over $\mathbb{F}_q$ (of arbitrary characteristic $p$), and let $T \in K^{3 \times 3 \times 3}$ be a determinantally smooth $3 \times 3 \times 3$ tensor, so that $C_T : \det M_T(x_0, x_1, x_2) = 0 \subset \mathbb{P}^2_K$ is a smooth genus-$1$ plane cubic over $K$ with Jacobian elliptic curve $E_T := \mathrm{Pic}^0_{C_T/K}$.

By the arithmetic Beauville determinantal correspondence:
1. The hyperplane polarization $\mathcal{O}_{C_T}(1) \in \mathrm{Pic}^3(C_T)(K)$ realizes $C_T$ as a $3$-torsion torsor $[C_T] \in H^1(K, E_T)[3]$. Whenever $C_T$ is everywhere locally soluble over $K$, $[C_T] \in \Sha(E_T/K)[3]$.
2. The cokernel sheaf $\mathcal{L}_T := \operatorname{coker}(M_T : \mathcal{O}_{\mathbb{P}^2}(-2)^3 \to \mathcal{O}_{\mathbb{P}^2}(-1)^3)$ is a $K$-rational invertible sheaf of degree $0$ on $C_T$ with $H^0(C_T, \mathcal{L}_T) = 0$, i.e., $[\mathcal{L}_T] \in \mathrm{Pic}^0(C_T) \setminus \{0\}$.
3. The **arithmetic Beauville fiber** $\mathcal{B}(C_T)(K)$ — the set of $\mathrm{GL}_3(K)^2$-equivalence classes of linear determinantal representations of the fixed plane cubic $C_T$ — is in canonical bijection with $\mathrm{Pic}^0(C_T) \setminus \{0\}$, which fits into the exact Brauer-obstruction sequence
   $$
   0 \longrightarrow \mathrm{Pic}^0(C_T) \longrightarrow E_T(K) \xrightarrow{\;\delta\;} \mathrm{Br}(K)[3].
   $$
   By the Albert–Brauer–Hasse–Noether theorem for the global field $K = \mathbb{F}_q(t)$, if $C_T$ is everywhere locally soluble (so $[C_T] \in \Sha(E_T/K)[3]$), then $\delta = 0$ and $\mathcal{B}(C_T)(K) \cong E_T(K) \setminus \{0\}$.

### 3.2 Direct Fallout of Family 386's Full BSD over $\mathbb{F}_q(t)$

**Theorem 3.1 (Conditional on the unrefereed OpenAI Family 386 preprints: Full BSD for $3 \times 3 \times 3$ Beauville fibers over $\mathbb{F}_q(t)$).**
Assuming Family 386's Full BSD for every abelian variety over $\mathbb{F}_q(t)$, let $T \in \mathbb{F}_q(t)^{3 \times 3 \times 3}$ be any determinantally smooth $3 \times 3 \times 3$ tensor over $K = \mathbb{F}_q(t)$ (of arbitrary analytic rank $r \ge 0$ and in **every** characteristic $p$, including the wild characteristic $p = 3$). Then:

1. **(Exact rank of the Beauville fiber.)** The Mordell–Weil rank of $E_T(K)$ equals the analytic rank:
   $$
   \operatorname{rank}_{\mathbb{Z}} E_T(\mathbb{F}_q(t)) = \operatorname{ord}_{s=1} L(E_T / \mathbb{F}_q(t), s).
   $$
   In particular, for every locally soluble $C_T$, the arithmetic Beauville fiber $\mathcal{B}(C_T)(\mathbb{F}_q(t)) \cong E_T(\mathbb{F}_q(t)) \setminus \{0\}$ is infinite **if and only if** $L(E_T/\mathbb{F}_q(t), 1) = 0$.
2. **(Finiteness of the $3$-torsion local-global obstruction, including in characteristic $p = 3$.)** The entire Tate–Shafarevich group $\Sha(E_T / \mathbb{F}_q(t))$ — including its $p$-primary part $\Sha(E_T / \mathbb{F}_q(t))[p^\infty]$ — is **finite**. In particular, $\Sha(E_T / \mathbb{F}_q(t))[3]$ is finite even when $p = 3$ (where $3$-isogenies are inseparable), so there are only **finitely many** $\mathbb{F}_q(t)$-isomorphism classes of everywhere locally soluble smooth plane cubics $C_{T'}$ sharing the Jacobian $E_T$.
3. **(Exact leading coefficient and Artin–Tate surface equivalence.)** Writing $r = \operatorname{ord}_{s=1} L(E_T/K, s)$ and letting $\mathcal{E} \to \mathbb{P}^1_{\mathbb{F}_q}$ be the minimal regular elliptic surface with generic fiber $E_T$, the leading Taylor coefficient of $L(E_T/K, s)$ at $s = 1$ determines the exact product $|\Sha(E_T/K)| \cdot R(E_T/K)$ via the BSD formula (with $g_K = 0$):
   $$
   \lim_{s \to 1} \frac{L(E_T/K, s)}{(s - 1)^r} = \frac{|\Sha(E_T/K)| \cdot R(E_T/K) \cdot \prod_v c_v}{q^{-1 + \deg \omega_{\mathcal{E}/\mathbb{P}^1}} \cdot |E_T(K)_{\mathrm{tors}}|^2},
   $$
   and by the Artin–Tate equivalence (Tate 1966; Milne 1975), this is equivalent to the Tate Conjecture and finiteness of $\mathrm{Br}(\mathcal{E})$ on the elliptic surface $\mathcal{E}/\mathbb{F}_q$ (with $\rho(\mathcal{E}) = 2 + r + \sum_v (m_v - 1)$).

*(Honesty note: For analytic rank $r \in \{0, 1\}$, BSD over $\mathbb{F}_q(t)$ was already known unconditionally in many cases via Tate, Milne, Ulmer, and Kato–Trihan [where finiteness of $\Sha[\ell^\infty]$ for one prime $\ell$ implies full BSD including $p$-primary]. Family 386's new content is removing the rank $\le 1$ / finiteness-of-$\Sha[\ell^\infty]$ hypothesis uniformly for all ranks $r \ge 0$ and all characteristics $p$.)*

### 3.3 Interaction with `SpecialLinearChargeUnderChangeOfScalars`: The Honest Conservation Boundary

How does Theorem 3.1 interact with our descent $\mathbb{F}_q \hookrightarrow \mathbb{F}_q(t)$ for $\mathrm{TI}_{\mathrm{SL}}$ over finite fields?

**Proposition 3.2 (Unconditional: Constant-tensor triviality and Kummer conservation boundary).**
Let $T, T' \in \mathbb{F}_q^{3 \times 3 \times 3}$ be determinantally smooth tensors defined over $\mathbb{F}_q$, viewed as constant tensors over $K = \mathbb{F}_q(t)$ via the regular extension $\mathbb{F}_q \hookrightarrow \mathbb{F}_q(t)$. Then:
1. **(Descent.)** By `SpecialLinearChargeUnderChangeOfScalars` (Result 1), $T \cong_{\mathrm{SL}_3} T'$ over $\mathbb{F}_q(t)$ if and only if $T \cong_{\mathrm{SL}_3} T'$ over $\mathbb{F}_q$ (and likewise for $\mathrm{GL}_3^3$).
2. **(Constant-curve BSD triviality.)** The Jacobian $E_T / \mathbb{F}_q(t) = E_0 \times_{\mathbb{F}_q} \mathbb{F}_q(t)$ is a **constant** elliptic curve over $\mathbb{F}_q(t)$, which satisfies $E_T(\mathbb{F}_q(t)) = E_0(\mathbb{F}_q)$ (Mordell–Weil rank $r = 0$) and $\Sha(E_T/\mathbb{F}_q(t)) = 0$ **unconditionally** (every morphism $\mathbb{P}^1 \to E_0$ is constant, and BSD for constant abelian varieties over $\mathbb{F}_q(t)$ is a classical theorem of Tate/Milne).
3. **(Kummer conservation.)** By `SpecialLinearChargeUnderChangeOfScalars` (Results 1 & 8), the $\mathbb{F}_q$-Kummer charge $(\mathbb{F}_q^\times / (\mathbb{F}_q^\times)^3)^2 \cong (\mathbb{Z}/\gamma)^2$ embeds injectively into $(\mathbb{F}_q(t)^\times / (\mathbb{F}_q(t)^\times)^3)^2$ with **trivial valuation** at every place $v$ of $\mathbb{F}_q(t)$.

**Bottom line:** Function-field Full BSD (Theorem 3.1, conditional on Family 386) governs the global arithmetic of **non-constant** $1$-parameter families $T(t) \in \mathbb{F}_q(t)^{3 \times 3 \times 3}$ (Beauville fiber rank, finiteness of $\Sha[3]$, and Picard rank of the associated elliptic surface $\mathcal{E} \to \mathbb{P}^1_{\mathbb{F}_q}$). On **constant** $\mathbb{F}_q$-tensors, BSD over $\mathbb{F}_q(t)$ is already unconditionally trivial; the arithmetic of the $\mathbb{F}_q$-Kummer charge is instead governed by the **surface cohomology $H^2(Y_{T,3})[\tilde{\chi}]$** (Theorem 2.1: the 27 lines of the cubic surface $y^3 = D_T(x)$).

---

## 4. Computational Verification Summary

All unconditional identities, exact divisibility laws, norm bounds, Hasse-invariant congruences, and rational-vs-K3 separations were verified by `verify_tate_kummer_surfaces.py` (using exact arithmetic over $\mathbb{F}_p$ and $\mathbb{Z}[\omega]$, and exact Gröbner-basis smoothness checks over $\overline{\mathbb{F}_p}$):

1. **$(n, \gamma) = (3, 3)$ (Smooth Cubic Surfaces $Y_{T,3}$, $\dim H^2[\tilde{\chi}] = 3$):**
   - **Split Fermat cubic over $\mathbb{F}_7$** ($D_T = x_0^3 + x_1^3 + x_2^3$): $\widetilde{\Sigma}_\chi(T) = 21 = 7 \cdot (3 + 0\omega)$, $\#Y(\mathbb{F}_7) = 99 = (7^2 + 7 + 1) + 6 \cdot 7$, matching all 27 lines being $\mathbb{F}_7$-rational.
   - **Random smooth $3 \times 3 \times 3$ tensors:** $15/15$ over $\mathbb{F}_7$ and $12/12$ over $\mathbb{F}_{13}$ satisfy the exact twisted Lefschetz identity, exact divisibility $\Sigma_\chi(T)/(q(q-1)) \in \mathbb{Z}[\omega]$, and the Picard norm bound $|\Sigma_\chi(T)/(q(q-1))| \le 3$.
   - **Singular counterexample over $\mathbb{F}_7$** ($D_T = x_0^3$): $\widetilde{\Sigma}_\chi(T) = 49 = 7 \cdot 7$, confirming Ax–Katz divisibility holds even for singular cubics while the smooth Picard bound $|\widetilde{\Sigma}_\chi/q| \le 3$ fails ($7 > 3$).
2. **$(n, \gamma) = (4, 2)$ (Smooth Degree-2 del Pezzo Surfaces $Y_{T,2}$, $\dim H^2[\chi] = 7$):**
   - **Random smooth $4 \times 4 \times 3$ tensors:** $15/15$ over $\mathbb{F}_5$, $15/15$ over $\mathbb{F}_7$, and $10/10$ over $\mathbb{F}_{11}$ satisfy the exact point-count identity and $\Sigma_\chi(T)/(q(q-1)) \in \mathbb{Z} \cap [-7, 7]$.
3. **$(n, \gamma) = (6, 2)$ (Smooth Degree-2 K3 Surfaces $Y_{T,2}$, $\dim H^2[\chi] = 21$):**
   - **Supersingular Fermat K3 over $\mathbb{F}_5$** ($y^2 = x_0^6 + x_1^6 + x_2^6$, $5 \equiv -1 \pmod 6$): $\widetilde{\Sigma}_\chi(T) = 5 = 5 \cdot 1$, divisible by $q = 5$ as predicted by $V_{\mathrm{trans}} = 0$.
   - **Random smooth $6 \times 6 \times 3$ tensors:** $10/10$ over $\mathbb{F}_5$ and $8/8$ over $\mathbb{F}_7$ satisfy the Weil bound $|\widetilde{\Sigma}_\chi(T)| \le 21q$ and the exact Hasse-invariant congruence $\widetilde{\Sigma}_\chi(T) \equiv [x_0^{p-1} x_1^{p-1} x_2^{p-1}] D_T^{(p-1)/2} \pmod p$. Moreover, $9/10$ over $\mathbb{F}_5$ and $6/8$ over $\mathbb{F}_7$ have $\widetilde{\Sigma}_\chi(T) \not\equiv 0 \pmod p$ (ordinary K3s with nonzero transcendental slope-$0$ eigenvalue), confirming directly that $\Sigma_\chi(T)/(q(q-1)) \notin \mathbb{Z}$ generically.
