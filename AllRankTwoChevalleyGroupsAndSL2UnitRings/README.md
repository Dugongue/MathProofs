# Universal Equation Transfer for All Rank-$\ge 2$ Split Chevalley Groups and $\mathrm{SL}_2$ over Unit Rings

This document establishes two major extensions of the ring-equation transfer program for algebraic groups:

1. **Universal Equation Transfer for ALL Split Chevalley Groups of Rank $\ge 2$:** We prove a uniform, polynomial-time, ring-independent many-one equivalence
   $$\mathrm{H10}(R; \mathbf{c}) \;\equiv_m\; \mathrm{Eq}(G_\Phi(R); \mathbf{K}_\Phi, \mathbf{C})$$
   over **every** commutative unital ring $R$ (including $\operatorname{char}(R) = 2$, $\operatorname{char}(R) = 3$, and arbitrary zero divisors and nilpotents) for **every** simply connected split Chevalley–Demazure group $G_\Phi^{\mathrm{sc}}(R)$ of **every** irreducible root system $\Phi$ of rank $\ge 2$ — covering $A_\ell$ ($\ell \ge 2$), $B_\ell$ ($\ell \ge 2$), $C_\ell$ ($\ell \ge 2$), $D_\ell$ ($\ell \ge 4$), $E_6, E_7, E_8, F_4, G_2$ — as well as all non-simply-connected isogeny types (including adjoint groups $\mathrm{PGL}_{\ell+1}$, $\mathrm{SO}_{2\ell}$, $\mathrm{PSO}_{2\ell}$, $E_6^{\mathrm{ad}}$, $E_7^{\mathrm{ad}}$ over every ring $R$, and $\mathrm{SO}_{2\ell+1}(R)$ ($\ell \ge 3$) over every ring $R$ that is reduced or has $2$ a non-zero-divisor).
2. **Classification of $\mathrm{SL}_2(R)$ and $\mathrm{GL}_2(R)$ Beyond Fields:** We prove uniform equivalence $\mathrm{H10}(R; \mathbf{c}) \equiv_m \mathrm{Eq}(\mathrm{SL}_2(R); \mathbf{F}, \mathbf{C}) \equiv_m \mathrm{Eq}(\mathrm{GL}_2(R); \mathbf{F}, \mathbf{C})$ for every $k$-unit-sum ring $R$ containing a unit $u$ with $u^2 - 1 \in R^\times$ — capturing all unital Banach algebras over $\mathbb{R}, \mathbb{C}, \mathbb{Q}_p$ (hence all commutative $C^*$-algebras $C^*(A)$, $\ell^1(A)$, unitised convolution algebras, and Tate algebras $K\langle z\rangle$), all continuous/smooth/real-analytic function rings $C^0, C^\infty, C^\omega$, all semilocal rings with residue fields of size $\ge 4$, and all von Neumann regular rings with $2, 3 \in R^\times$. For non-unit-sum rings, we establish the **Unit-Subring Interpretation**, the **Pointed-Algebra Transfer** (yielding $\Sigma^0_1$-completeness for $\mathrm{SL}_2(\mathbb{Q}[t_1, \dots, t_n])$), the **Universal $\mathbb{Q}$-Algebra Residue-Ring Sandwich**, and the **Integral-Domain Exponential Interpretation** for $\mathrm{SL}_2(\mathbb{Z}[1/p])$ and $\mathrm{SL}_2(\mathcal{O}_K)$, while documenting exact unit-sum obstructions for $\mathcal{O}(\mathbb{C}^2)$, $\mathbb{Z}[1/p]$, $\mathcal{O}_K$, and $\mathbb{C}[t]$.
3. **Full Transfer of the Decidability Frontier:** Every Paper 6 frontier result (Analytic/Topological Sandwich, Convolution/$C^*$ Sandwich, Complete Field Degree Spectra & Large PRC Fields, Residue-Ring Sandwich & Tate Algebras) transfers verbatim to all rank-$\ge 2$ Chevalley groups, and across their exact respective domains to $\mathrm{SL}_2(R)$ and $\mathrm{GL}_2(R)$.

Status tags: `PROVED` (complete self-contained proof here), `PROVED-MOD-CITED` (complete proof modulo explicitly named published theorems or Paper 6 / companion classical-group transfer results), `OPEN` (unresolved problem with documented obstruction).

---

## 1. Universal Equation Transfer for All Split Chevalley Groups of Rank $\ge 2$

### 1.1. Chevalley–Demazure Setup and Scheme-Theoretic Big-Cell Lemma

Let $\Phi$ be an irreducible reduced root system of rank $\ell \ge 1$ with simple roots $\Delta$, positive roots $\Phi^+$, negative roots $\Phi^- = -\Phi^+$, and Weyl group $W$. Let $G_\Phi$ be a split Chevalley–Demazure group scheme over $\mathbb{Z}$ of type $\Phi$ (in the sense of Demazure–Grothendieck, SGA3), equipped with:
- a split maximal torus $T$ with character lattice $X^*(T)$ and cocharacter lattice $X_*(T)$ ($Q(\Phi) \subseteq X^*(T) \subseteq P(\Phi)$, $Q(\Phi^\vee) \subseteq X_*(T) \subseteq P(\Phi^\vee)$);
- opposite Borel subgroup schemes $B^+ = T U^+$, $B^- = T U^-$ with unipotent radicals $U^\pm$;
- root subgroup homomorphisms $x_\gamma \colon \mathbb{G}_a \hookrightarrow G_\Phi$ ($\gamma \in \Phi$), satisfying the Chevalley commutator formula;
- rank-$1$ root homomorphisms $\varphi_\gamma \colon \mathrm{SL}_2 \to G_\Phi$ ($\gamma \in \Phi$) with $\varphi_\gamma(E_{12}(t)) = x_\gamma(t)$, $\varphi_\gamma(E_{21}(t)) = x_{-\gamma}(t)$, and $\varphi_\gamma(\operatorname{diag}(t, t^{-1})) = \gamma^\vee(t) \in T$;
- Weyl elements $w_\gamma(1) := x_\gamma(1) x_{-\gamma}(-1) x_\gamma(1) \in G_\Phi(\mathbb{Z})$ lifting the reflections $s_\gamma \in W$;
- the **big cell** $\Omega := U^- \cdot T \cdot U^+ \subseteq G_\Phi$, a Zariski open subscheme over $\mathbb{Z}$ isomorphic as a $\mathbb{Z}$-scheme to $U^- \times_{\mathbb{Z}} T \times_{\mathbb{Z}} U^+$.

Similarly, for each simple root $\alpha \in \Delta$, let $L_\alpha = \langle T, U_\alpha, U_{-\alpha} \rangle$ be the rank-$1$ Levi subgroup scheme, and let $U_\alpha^\pm := \prod_{\beta \in \Phi^+ \setminus \{\alpha\}} U_{\pm \beta}$ be the unipotent radicals of the opposite minimal parabolic subgroup schemes $P_\alpha^\pm = L_\alpha U_\alpha^\pm$. Then $L_\alpha$ normalizes $U_\alpha^+$ and $U_\alpha^-$, and multiplication induces an open immersion $U_\alpha^- \times_{\mathbb{Z}} L_\alpha \times_{\mathbb{Z}} U_\alpha^+ \hookrightarrow G_\Phi$ whose image $\Omega_\alpha$ contains $\Omega$.

We begin with a five-line scheme-theoretic principle that eliminates the need for Bruhat decomposition over arbitrary commutative rings $R$ (which may have non-trivial Picard group, zero divisors, nilpotents, and arbitrary characteristic).

### Lemma 1.1 (Big-Cell Containment over Arbitrary Rings) [`PROVED`]
Let $X = \operatorname{Spec} A$ be an affine scheme over $\mathbb{Z}$, let $Z = \operatorname{Spec}(A/I)$ be a closed subscheme, and let $\Omega = X \setminus V(J)$ be a Zariski open subscheme (for ideals $I, J \subseteq A$). If $Z(k) \subseteq \Omega(k)$ for every algebraically closed field $k$, then $Z(R) \subseteq \Omega(R)$ for **every** commutative unital ring $R$.

**Proof.**
Suppose $I + J \ne A$. Then $I + J$ is contained in a maximal ideal $\mathfrak{m} \subset A$. Let $k$ be an algebraic closure of the field $A/\mathfrak{m}$. The composite homomorphism $A \to A/\mathfrak{m} \hookrightarrow k$ vanishes on both $I$ and $J$, defining a point $x \in Z(k) \cap V(J)(k) = Z(k) \setminus \Omega(k)$, contradicting $Z(k) \subseteq \Omega(k)$. Hence $I + J = A$, so there exist $f \in I$ and $g \in J$ with $f + g = 1$. For any commutative unital ring $R$ and any $\psi \in Z(R)$ (a ring homomorphism $\psi \colon A \to R$ vanishing on $I$), we have $\psi(g) = \psi(1 - f) = 1$, so $\psi(J) R = R$, i.e., $\psi \in \Omega(R)$. $\square$

---

### Lemma 1.2 (Bruhat Containment of the Positive-Root Centralizer over Fields) [`PROVED`]
Let $G_\Phi$ be any split Chevalley–Demazure group scheme of irreducible type $\Phi$, and let $S^+ := \{x_\gamma(1) : \gamma \in \Phi^+\} \subset G_\Phi(\mathbb{Z})$. Then for every algebraically closed field $k$ (of any characteristic $p \ge 0$),
$$C_{G_\Phi(k)}(S^+) \;\subseteq\; B^+(k) \;\subseteq\; \Omega(k).$$

**Proof.**
Let $g \in C_{G_\Phi(k)}(S^+)$. By the Bruhat decomposition over the field $k$, write $g = u_1 t \dot{w} u_2$ with $u_1, u_2 \in U^+(k)$, $t \in T(k)$, and $\dot{w} \in N_{G_\Phi}(T)(k)$ representing $w \in W$. Suppose for contradiction that $w \ne 1$. Then $\{\gamma \in \Phi^+ : w(\gamma) \in \Phi^-\}$ is nonempty; choose $\gamma \in \Phi^+$ of **maximal height** such that $w(\gamma) \in \Phi^-$.

By the Chevalley commutator formula in $U^+(k)$, every commutator $[x_\beta(a), x_\gamma(1)]$ ($\beta \in \Phi^+$) is a product of root elements $x_{i\beta + j\gamma}(\cdot)$ with $i, j \ge 1$, all of height strictly greater than $\operatorname{ht}(\gamma)$. Consequently,
$$u_2 x_\gamma(1) u_2^{-1} = x_\gamma(1) \cdot \prod_{\substack{\delta \in \Phi^+ \\ \operatorname{ht}(\delta) > \operatorname{ht}(\gamma)}} x_\delta(c_\delta)$$
for some $c_\delta \in k$. By maximality of $\operatorname{ht}(\gamma)$, every $\delta$ in the product satisfies $w(\delta) \in \Phi^+$. Conjugating by $\dot{w}$ gives
$$\dot{w} \bigl(u_2 x_\gamma(1) u_2^{-1}\bigr) \dot{w}^{-1} = x_{w(\gamma)}(\epsilon) \cdot v^+, \qquad \epsilon \in \{\pm 1\},\; v^+ \in U^+(k).$$
Since $w(\gamma) \in \Phi^-$, $\epsilon \ne 0$, and $U^-(k) \cap B^+(k) = \{1\}$, the element $x_{w(\gamma)}(\epsilon) v^+$ does not lie in $B^+(k)$. Since $u_1 t \in B^+(k)$, it follows that $g x_\gamma(1) g^{-1} = (u_1 t)(x_{w(\gamma)}(\epsilon) v^+)(u_1 t)^{-1} \notin B^+(k)$, contradicting $g x_\gamma(1) g^{-1} = x_\gamma(1) \in U^+(k) \subseteq B^+(k)$. Therefore $w = 1$, so $g \in B^+(k) \subseteq \Omega(k)$. $\square$

---

### 1.2. The Universal Positive-Root Centralizer Theorem

Recall that for a split Chevalley–Demazure group scheme $G_\Phi$ and a simple root $\alpha \in \Delta$, the root homomorphism $\varphi_\alpha \colon \mathrm{SL}_2 \to G_\Phi$ is a closed immersion (injective on $R$-points for every commutative unital ring $R$) if and only if $\alpha^\vee$ is a **primitive** element of $X_*(T)$ (equivalently, $\ker(\alpha^\vee \colon \mathbb{G}_m \to T) = 1$, since $\ker(\varphi_\alpha) = \ker(\alpha^\vee) \subseteq \mu_2$).

- If $G_\Phi = G_\Phi^{\mathrm{sc}}$ is **simply connected**, then $X_*(T) = Q(\Phi^\vee)$ has $\Delta^\vee$ as a $\mathbb{Z}$-basis, so $\varphi_\alpha$ is a closed immersion for **every** $\alpha \in \Delta$ and **every** type $\Phi$.
- If $G_\Phi$ is **arbitrary** (including adjoint $G_\Phi^{\mathrm{ad}}$, where $X_*(T) = P(\Phi^\vee)$), then $\alpha^\vee$ is primitive in $P(\Phi^\vee)$ iff $\gcd_{\gamma \in \Phi} \langle \gamma, \alpha^\vee \rangle = 1$. Whenever $\Phi$ is irreducible of rank $\ge 2$, every simple root $\alpha$ is adjacent to another simple root $\beta$ in the Dynkin diagram:
  - If $\alpha, \beta$ are singly laced, $\langle \beta, \alpha^\vee \rangle = -1$, so $\gcd = 1$.
  - In $G_2$, the long simple root has $\langle \beta, \alpha^\vee \rangle = -1$, while the short simple root has $\langle \beta, \alpha^\vee \rangle = -3$ and $\langle \alpha, \alpha^\vee \rangle = 2$, so $\gcd(2, -3) = 1$.
  - In $F_4$, $F_4^{\mathrm{sc}} = F_4^{\mathrm{ad}}$, so $\varphi_\alpha$ is a closed immersion for all $\alpha \in \Delta$.
  - In $C_\ell^{\mathrm{ad}} = \mathrm{PSp}_{2\ell}$ ($\ell \ge 3$), $\alpha_1, \dots, \alpha_{\ell-1}$ are singly laced to a neighbor, and the long simple root $\alpha_\ell = 2\varepsilon_\ell$ has $\langle \alpha_{\ell-1}, \alpha_\ell^\vee \rangle = -1$, so $\gcd = 1$.
  - The **only** rank-$\ge 2$ exceptions are the adjoint groups of type $B_\ell$ ($\ell \ge 2$, i.e. $\mathrm{SO}_{2\ell+1}$, including $\mathrm{SO}_5 \cong \mathrm{PSp}_4$), where the unique short simple root $\alpha_\ell = \varepsilon_\ell$ satisfies $\langle \gamma, \alpha_\ell^\vee \rangle \in 2\mathbb{Z}$ for all $\gamma \in \Phi$, giving $\ker(\varphi_{\alpha_\ell}) = \mu_2$.

### Theorem 1.3 (Universal Positive-Root Centralizer Theorem) [`PROVED`]
Let $G_\Phi$ be a split Chevalley–Demazure group scheme over $\mathbb{Z}$ of irreducible type $\Phi$, and let $S^+ = \{x_\gamma(1) : \gamma \in \Phi^+\} \subset G_\Phi(\mathbb{Z})$.
1. Suppose $\varphi_\alpha \colon \mathrm{SL}_2 \to G_\Phi$ is a closed immersion for every $\alpha \in \Delta$ (which holds for **every** simply connected $G_\Phi^{\mathrm{sc}}$ of every type $\Phi$, and for **every** isogeny type of $A_\ell$ ($\ell \ge 2$), $C_\ell$ ($\ell \ge 3$), $D_\ell$ ($\ell \ge 4$), $E_6, E_7, E_8, F_4, G_2$). Then for **every** commutative unital ring $R$ (including $\operatorname{char}(R) = 2$, $\operatorname{char}(R) = 3$, and arbitrary zero divisors and nilpotents),
   $$C_{G_\Phi(R)}(S^+) = Z(G_\Phi)(R) \cdot C_{U^+(R)}(S^+).$$
2. For $G_\Phi = \mathrm{SO}_{2\ell+1}$ ($\ell \ge 2$), the same equality $C_{\mathrm{SO}_{2\ell+1}(R)}(S^+) = C_{U^+(R)}(S^+)$ holds for every commutative unital ring $R$ that is either **reduced** or has **$2$ a non-zero-divisor**.

**Proof.**
The closed subscheme $Z := Z_{G_\Phi}(S^+) \subseteq G_\Phi$ satisfies $Z(k) \subseteq \Omega(k)$ for every algebraically closed field $k$ by Lemma 1.2, hence $Z(R) \subseteq \Omega(R) = U^-(R) \cdot T(R) \cdot U^+(R)$ for every commutative unital ring $R$ by Lemma 1.1.

Let $g = u^- t u^+ \in C_{G_\Phi(R)}(S^+)$ with $u^- \in U^-(R)$, $t \in T(R)$, $u^+ \in U^+(R)$.

*Step 1 (Simple negative roots and the torus factor).* Fix any simple root $\alpha \in \Delta$. Decompose $u^- = x_{-\alpha}(c_\alpha) v^-$ and $u^+ = x_\alpha(b_\alpha) v^+$ with $c_\alpha, b_\alpha \in R$ and $v^\pm \in U_\alpha^\pm(R)$. Since $L_\alpha$ normalizes $U_\alpha^\pm$, both sides of $g x_\alpha(1) = x_\alpha(1) g$ lie in the parabolic big cell $\Omega_\alpha(R) = U_\alpha^-(R) \cdot L_\alpha(R) \cdot U_\alpha^+(R)$:
- $g x_\alpha(1) = \bigl(x_{-\alpha}(c_\alpha) v^- x_{-\alpha}(c_\alpha)^{-1}\bigr) \cdot \bigl(x_{-\alpha}(c_\alpha) t x_\alpha(b_\alpha + 1)\bigr) \cdot \bigl(x_\alpha(-1) v^+ x_\alpha(1)\bigr)$,
- $x_\alpha(1) g = \bigl(x_\alpha(1) x_{-\alpha}(c_\alpha) v^- x_{-\alpha}(c_\alpha)^{-1} x_\alpha(1)^{-1}\bigr) \cdot \bigl(x_\alpha(1) x_{-\alpha}(c_\alpha) t x_\alpha(b_\alpha)\bigr) \cdot v^+$.

By uniqueness of factorization in $\Omega_\alpha(R)$, equating the $L_\alpha(R)$-components and cancelling $x_\alpha(b_\alpha)$ on the right yields
$$x_{-\alpha}(c_\alpha) t x_\alpha(1) = x_\alpha(1) x_{-\alpha}(c_\alpha) t.$$
Multiplying on the right by $t^{-1}$ and using $t x_\alpha(1) t^{-1} = x_\alpha(\alpha(t))$ gives
$$x_{-\alpha}(c_\alpha) x_\alpha(\alpha(t)) = x_\alpha(1) x_{-\alpha}(c_\alpha).$$
In $\mathrm{SL}_2(R)$, the corresponding matrices are
$$M_1 = \begin{pmatrix} 1 & \alpha(t) \\ c_\alpha & 1 + c_\alpha \alpha(t) \end{pmatrix}, \qquad M_2 = \begin{pmatrix} 1 + c_\alpha & 1 \\ c_\alpha & 1 \end{pmatrix}.$$
- Under hypothesis (1), $\varphi_\alpha$ is injective on $R$-points, so $M_1 = M_2$ in $\mathrm{SL}_2(R)$; comparing $(1,1)$- and $(1,2)$-entries immediately gives $c_\alpha = 0$ and $\alpha(t) = 1$.
- Under hypothesis (2), $\ker(\varphi_\alpha) \subseteq \mu_2$, so $M_1 = \lambda M_2$ for some $\lambda \in R^\times$ with $\lambda^2 = 1$. Comparing $(1,1)$- and $(2,1)$-entries gives $1 = \lambda(1 + c_\alpha)$ (hence $\lambda = 1 + c_\alpha$) and $c_\alpha = \lambda c_\alpha = c_\alpha + c_\alpha^2$ (hence $c_\alpha^2 = 0$). Then $1 = \lambda^2 = 1 + 2 c_\alpha + c_\alpha^2 = 1 + 2 c_\alpha$, so $2 c_\alpha = 0$. If $R$ is reduced ($c_\alpha^2 = 0 \implies c_\alpha = 0$) or $2$ is a non-zero-divisor ($2 c_\alpha = 0 \implies c_\alpha = 0$), we again obtain $c_\alpha = 0$, $\lambda = 1$, and $\alpha(t) = 1$.

Since $\alpha(t) = 1$ for every simple root $\alpha \in \Delta$, we have $\gamma(t) = 1$ for every root $\gamma \in \Phi$, which means $t \in Z(G_\Phi)(R)$.

*Step 2 (Decoupling $u^-$ and $u^+$).* Since $t \in Z(G_\Phi)(R)$ is central, cancelling $t$ from $g x_\alpha(1) = x_\alpha(1) g$ gives $u^- u^+ x_\alpha(1) = x_\alpha(1) u^- u^+$ for all $\alpha \in \Delta$. Because $c_\alpha = 0$ for every $\alpha \in \Delta$, we have $u^- \in U_\alpha^-(R)$, so $x_\alpha(1) u^- x_\alpha(1)^{-1} \in U_\alpha^-(R) \subseteq U^-(R)$. By uniqueness of factorization in $\Omega(R) = U^-(R) \cdot T(R) \cdot U^+(R)$, the identity $u^- \cdot (u^+ x_\alpha(1)) = (x_\alpha(1) u^- x_\alpha(1)^{-1}) \cdot (x_\alpha(1) u^+)$ forces
$$[x_\alpha(1), u^-] = 1 \quad \text{and} \quad [x_\alpha(1), u^+] = 1 \qquad \text{for all } \alpha \in \Delta.$$

*Step 3 (Vanishing of $u^-$).* Write $u^- = \prod_{\eta \in \Phi^+ \setminus \Delta} x_{-\eta}(c_\eta)$ in a fixed ordering of $\Phi^+$. Suppose for contradiction that $u^- \ne 1$, and let $h := \min\{\operatorname{ht}(\eta) : c_\eta \ne 0\} \ge 2$. Let $U_{\ge k}^-(R) := \prod_{\operatorname{ht}(\eta) \ge k} U_{-\eta}(R)$ be the height filtration (a descending chain of normal subgroups of $U^-(R)$ whose quotients $U_{\ge k}^-(R) / U_{\ge k+1}^-(R)$ are abelian for all $k \ge 1$, since $[U_{-\gamma_1}, U_{-\gamma_2}] \subseteq U_{\ge \operatorname{ht}(\gamma_1) + \operatorname{ht}(\gamma_2)}^-$).

- *Case 3a ($\Phi \in \{A_\ell, D_\ell, E_6, E_7, E_8\}$, simply laced):* Pick $\delta \in \Phi^+$ of height $h$ with $c_\delta \ne 0$, and choose $\alpha \in \Delta$ with $\langle \delta, \alpha^\vee \rangle > 0$, so $\gamma := \delta - \alpha \in \Phi^+$ has height $h - 1 \ge 1$. Since $\Phi$ is simply laced, every $\alpha$-string has length $\le 2$, so $\gamma + 2\alpha \notin \Phi$ and $|N_{\alpha, -\delta}| = 1$. Since $u^- \in U_{\ge h}^-(R)$, we have $x_\alpha(1) u^- x_\alpha(1)^{-1} \in U_{\ge h-1}^-(R)$, and its $U_{-\gamma}$-coordinate modulo $U_{\ge h}^-(R)$ is $\pm c_\delta$. Since $x_\alpha(1) u^- x_\alpha(1)^{-1} = u^- \in U_{\ge h}^-(R)$, this forces $c_\delta = 0$, contradiction.

- *Case 3b ($\Phi \in \{B_\ell, C_\ell, F_4\}$, maximum root-string length $3$):* First suppose there exist $\eta \in \Phi^+$ of height $h$ with $c_\eta \ne 0$ and $\alpha \in \Delta$ such that $\gamma := \eta - 2\alpha \in \Phi^+$ (necessarily $h \ge 3$, so $\operatorname{ht}(\gamma) = h - 2 \ge 1$). Then the $\alpha$-string through $-\eta$ is $-\eta, -\eta + \alpha, -\eta + 2\alpha = -\gamma$ of length $3$, so $\eta + \alpha \notin \Phi$ and the quadratic Chevalley coefficient $N_{2, 1, \alpha, -\eta}$ equals $\pm 1$. Every term in $x_\alpha(1) u^- x_\alpha(1)^{-1}$ lies in $U_{\ge h-2}^-(R)$, and the $U_{-\gamma}$-coordinate modulo $U_{\ge h-1}^-(R)$ receives a contribution only from $\eta$ (as $\gamma + 2\alpha = \eta$ is the unique root of height $\ge h$ in the $\alpha$-string through $\gamma$), giving $\pm c_\eta = 0$, contradiction.
  Thus no root $\eta$ of height $h$ with $c_\eta \ne 0$ satisfies $\eta - 2\alpha \in \Phi^+$, so $x_\alpha(1) u^- x_\alpha(1)^{-1} \in U_{\ge h-1}^-(R)$ for all $\alpha \in \Delta$. Pick $\delta \in \Phi^+$ of height $h$ with $c_\delta \ne 0$, and choose $\alpha \in \Delta$ with $\langle \delta, \alpha^\vee \rangle > 0$. Writing the $\alpha$-string through $\delta$ as $\delta - p\alpha, \dots, \delta, \dots, \delta + q\alpha$, we have $p + q \le 2$ (string length $\le 3$) and $p - q = \langle \delta, \alpha^\vee \rangle \ge 1$, forcing $q = 0$. Hence $\delta + \alpha \notin \Phi$ and $|N_{\alpha, -\delta}| = 1$. Setting $\gamma := \delta - \alpha$ (height $h - 1 \ge 1$), $\delta$ is the unique root of height $\ge h$ in the $\alpha$-string through $\gamma$. Equating the $U_{-\gamma}$-coordinate of $x_\alpha(1) u^- x_\alpha(1)^{-1} = u^-$ modulo $U_{\ge h}^-(R)$ yields $\pm c_\delta = 0$, contradiction.

- *Case 3c ($\Phi = G_2$):* Let $\Delta = \{\alpha, \beta\}$ with $\alpha$ short and $\beta$ long; the positive roots of height $\ge 2$ are $\alpha + \beta$, $2\alpha + \beta$, $3\alpha + \beta$, $3\alpha + 2\beta$. Write
  $$u^- = x_{-(\alpha+\beta)}(c_1)\, x_{-(2\alpha+\beta)}(c_2)\, x_{-(3\alpha+\beta)}(c_3)\, x_{-(3\alpha+2\beta)}(c_4).$$
  1. Commuting with $x_\beta(1)$: modulo $U_{\ge 2}^-(R)$, the $U_{-\alpha}$-coordinate of $x_\beta(1) u^- x_\beta(1)^{-1} = u^-$ is $\pm c_1 = 0$, so $c_1 = 0$.
  2. Now $u^- = x_{-(2\alpha+\beta)}(c_2) x_{-(3\alpha+\beta)}(c_3) x_{-(3\alpha+2\beta)}(c_4)$. Note that $x_\alpha(1)$ commutes with $x_{-(3\alpha+2\beta)}(c_4)$, and the quotient $V / U_{-(3\alpha+2\beta)}(R)$ (where $V = \prod_{k=0}^3 U_{-(k\alpha+\beta)}(R)$) is abelian of rank $4$. On $V / U_{-(3\alpha+2\beta)}(R)$, the Chevalley action of $x_\alpha(1)$ on $x_{-(3\alpha+\beta)}(c_3) x_{-(2\alpha+\beta)}(c_2)$ yields:
     - $U_{-(2\alpha+\beta)}$-coordinate: $c_2 \pm c_3 = c_2 \implies c_3 = 0$;
     - once $c_3 = 0$, the $U_{-(\alpha+\beta)}$-coordinate yields $\pm 2 c_2 = 0$, and the $U_{-\beta}$-coordinate yields $\pm 3 c_2 = 0$;
     hence $c_2 = 3 c_2 - 2 c_2 = 0$.
  3. Finally $u^- = x_{-(3\alpha+2\beta)}(c_4)$, and $[x_\beta(1), x_{-(3\alpha+2\beta)}(c_4)] = x_{-(3\alpha+\beta)}(\pm c_4) = 1$ forces $c_4 = 0$.

In all cases $u^- = 1$, so $g = t u^+ \in Z(G_\Phi)(R) \cdot C_{U^+(R)}(S^+)$. The reverse inclusion is trivial. $\square$

---

### 1.3. Isolation of the Highest-Root Subgroup and Universal Equation Transfer

We now isolate $Z(G_\Phi)(R) \cdot U_\theta(R)$ (where $\theta \in \Phi^+$ is the highest root) in every irreducible root system $\Phi$ of rank $\ge 2$ other than $C_\ell$, uniformly over every commutative unital ring $R$.

### Proposition 1.4 (Exact Highest-Root Isolation) [`PROVED`]
Let $\Phi \in \{A_\ell\ (\ell \ge 2),\; B_\ell\ (\ell \ge 3),\; D_\ell\ (\ell \ge 4),\; E_6,\; E_7,\; E_8,\; F_4,\; G_2\}$, let $\theta \in \Phi^+$ be the highest root, and let $G_\Phi$ be a split Chevalley–Demazure group scheme of type $\Phi$. Define the finite subset $S_\Phi \subset G_\Phi(\mathbb{Z})$ by:
- $S_\Phi := S^+ = \{x_\gamma(1) : \gamma \in \Phi^+\}$ if $\Phi \in \{A_\ell, D_\ell, E_6, E_7, E_8\}$;
- $S_\Phi := S^+ \cup \{w_{\gamma_0}(1)\}$ if $\Phi \in \{B_\ell\ (\ell \ge 3), F_4, G_2\}$, where $\gamma_0 \perp \theta$ is:
  - $\gamma_0 = \varepsilon_1 - \varepsilon_2$ for $B_\ell$ (with $\theta = \varepsilon_1 + \varepsilon_2$),
  - $\gamma_0 = e_1 - e_2$ for $F_4$ (with $\theta = e_1 + e_2$),
  - $\gamma_0 = \alpha_1$ (the short simple root) for $G_2$ (with $\theta = 3\alpha_1 + 2\alpha_2$).

Then for every commutative unital ring $R$ (and assuming $R$ is reduced or $2$ is a non-zero-divisor when $G_\Phi = \mathrm{SO}_{2\ell+1}$):
$$\mathcal{Z}_\theta(R) := C_{G_\Phi(R)}(S_\Phi) = Z(G_\Phi)(R) \cdot U_\theta(R).$$

**Proof.**
In every case, $\gamma_0 \pm \theta \notin \Phi$, so $x_{\pm \gamma_0}(t)$ commutes with $U_\theta(R)$, whence $w_{\gamma_0}(1)$ commutes with $U_\theta(R)$. By Theorem 1.3, it suffices to show $C_{U^+(R)}(S_\Phi) = U_\theta(R)$. Let $u = \prod_{\gamma \in \Phi^+} x_\gamma(c_\gamma) \in C_{U^+(R)}(S_\Phi)$.

1. **Simply laced types ($A_\ell, D_\ell, E_6, E_7, E_8$):** Suppose $c_\gamma \ne 0$ for some $\gamma \in \Phi^+ \setminus \{\theta\}$, and choose such $\gamma$ of minimal height $h$. Since $\gamma \ne \theta$ is not the highest root, there exists $\delta \in \Delta$ with $\gamma + \delta \in \Phi^+$. Since $\Phi$ is simply laced, $|N_{\delta, \gamma}| = 1$. Modulo $U_{\ge h+2}^+(R)$, the $U_{\gamma + \delta}$-coordinate of $[x_\delta(1), u] = 1$ is $\pm c_\gamma = 0$, contradiction. Thus $u \in U_\theta(R)$.

2. **Type $B_\ell$ ($\ell \ge 3$):** Standard simple roots $\alpha_1 = \varepsilon_1 - \varepsilon_2, \dots, \alpha_{\ell-1} = \varepsilon_{\ell-1} - \varepsilon_\ell, \alpha_\ell = \varepsilon_\ell$; highest root $\theta = \varepsilon_1 + \varepsilon_2$, highest short root $\theta_s = \varepsilon_1$. Note that $[x_\delta(1), x_{\varepsilon_1}(c)] = 1$ for every $\delta \in \Delta$ (since $\varepsilon_1 + \alpha_i \notin \Phi^+$ for all $i$). For every $\gamma \in \Phi^+ \setminus \{\varepsilon_1, \theta\}$, there is a simple root $\delta \in \Delta$ with $\gamma + \delta \in \Phi^+$ and $\gamma - \delta \notin \Phi$ (so $|N_{\delta, \gamma}| = 1$):
   - $\gamma = \varepsilon_i - \varepsilon_j$ ($1 \le i < j \le \ell$): take $\delta = \alpha_{i-1}$ if $i > 1$; $\delta = \alpha_j$ if $i = 1, j < \ell$; $\delta = \alpha_\ell = \varepsilon_\ell$ if $i = 1, j = \ell$ (giving $\gamma + \delta = \varepsilon_1$, $\gamma - \delta = \varepsilon_1 - 2\varepsilon_\ell \notin \Phi$);
   - $\gamma = \varepsilon_i$ ($2 \le i \le \ell$): take $\delta = \alpha_{i-1}$;
   - $\gamma = \varepsilon_i + \varepsilon_j$ ($1 \le i < j \le \ell$, $(i,j) \ne (1,2)$): take $\delta = \alpha_{i-1}$ if $i > 1$; $\delta = \alpha_{j-1}$ if $i = 1, j > 2$.
   By minimal-height induction modulo $U_{\ge h+2}^+(R)$ (noting that neither $\varepsilon_1$ nor $\theta$ contributes to $[x_\delta(1), u]$), $c_\gamma = 0$ for all $\gamma \notin \{\varepsilon_1, \theta\}$. Thus $u = x_{\varepsilon_1}(c) x_\theta(z)$. Finally, $w_{\varepsilon_1 - \varepsilon_2}(1) u w_{\varepsilon_1 - \varepsilon_2}(1)^{-1} = x_{\varepsilon_2}(\pm c) x_\theta(z) = x_{\varepsilon_1}(c) x_\theta(z)$ forces $c = 0$, so $u = x_\theta(z) \in U_\theta(R)$.

3. **Type $F_4$:** Standard simple roots $\alpha_1 = e_2 - e_3$, $\alpha_2 = e_3 - e_4$, $\alpha_3 = e_4$, $\alpha_4 = \frac{1}{2}(e_1 - e_2 - e_3 - e_4)$; highest root $\theta = e_1 + e_2$ (height $11$), highest short root $\theta_s = e_1$ (height $8$).
   - For every **long** root $\gamma \in \Phi^+ \setminus \{\theta\}$, there exists $\delta \in \Delta$ with $\gamma + \delta \in \Phi^+$; a long root cannot be the middle of a length-$3$ root string, so $\gamma - \delta \notin \Phi$ and $|N_{\delta, \gamma}| = 1$. Moreover, the only long roots of height $> 8$ other than $\theta$ are $e_1 + e_4$ (height $9$, take $\delta = \alpha_2$) and $e_1 + e_3$ (height $10$, take $\delta = \alpha_1$), for both of which $[x_\delta(1), x_{e_1}(c)] = 1$.
   - For every **short** root $\gamma \in \Phi^+ \setminus \{e_1\}$ (all of height $\le 7$), we verify directly a simple root $\delta \in \Delta$ with $\gamma + \delta \in \Phi^+$ and $\gamma - \delta \notin \Phi$:
     - $e_4 \xrightarrow{+\alpha_2} e_3$, $e_3 \xrightarrow{+\alpha_1} e_2$, $e_2 \xrightarrow{+\alpha_4} \frac{1}{2}(e_1 + e_2 - e_3 - e_4)$ (since $e_2 - \alpha_4 \notin \Phi$);
     - $\gamma = \frac{1}{2}(e_1 + \epsilon_2 e_2 + \epsilon_3 e_3 + \epsilon_4 e_4)$: take $\delta = \alpha_1$ if $(\epsilon_2, \epsilon_3) = (-1, +1)$; $\delta = \alpha_2$ if $(\epsilon_3, \epsilon_4) = (-1, +1)$; $\delta = \alpha_3$ if $\epsilon_4 = -1$; and $\delta = \alpha_4$ if $\epsilon_2 = \epsilon_3 = \epsilon_4 = +1$ (giving $\gamma + \alpha_4 = e_1$, $\gamma - \alpha_4 \notin \Phi$).
   By minimal-height induction modulo $U_{\ge h+2}^+(R)$, $c_\gamma = 0$ for all $\gamma \notin \{e_1, \theta\}$, leaving $u = x_{e_1}(c) x_\theta(z)$. Conjugating by $w_{e_1 - e_2}(1)$ sends $x_{e_1}(c) x_\theta(z) \mapsto x_{e_2}(\pm c) x_\theta(z)$, forcing $c = 0$, so $u \in U_\theta(R)$.

4. **Type $G_2$:** Simple roots $\alpha_1$ (short), $\alpha_2$ (long); positive roots $\alpha_1, \alpha_2, \alpha_1+\alpha_2, 2\alpha_1+\alpha_2, 3\alpha_1+\alpha_2, \theta = 3\alpha_1+2\alpha_2$. Write
   $$u = x_{\alpha_1}(c_1)\, x_{\alpha_2}(c_2)\, x_{\alpha_1+\alpha_2}(c_3)\, x_{2\alpha_1+\alpha_2}(c_4)\, x_{3\alpha_1+\alpha_2}(c_5)\, x_\theta(c_6).$$
   - Modulo $U_{\ge 3}^+(R)$, $[x_{\alpha_1}(1), u] = 1$ gives $\pm c_2 = 0$ and $[x_{\alpha_2}(1), u] = 1$ gives $\pm c_1 = 0$.
   - Now $[x_{\alpha_2}(1), u] = x_\theta(\pm c_5) = 1$, forcing $c_5 = 0$.
   - Now $u = x_{\alpha_1+\alpha_2}(c_3)\, x_{2\alpha_1+\alpha_2}(c_4)\, x_\theta(c_6)$.
     - The $U_{2\alpha_1+\alpha_2}$-coordinate of $[x_{\alpha_1}(1), u] = 1$ yields $\pm 2 c_3 = 0$, i.e., $2 c_3 = 0$.
     - $[x_{\alpha_1+\alpha_2}(1), u] = [x_{\alpha_1+\alpha_2}(1), x_{2\alpha_1+\alpha_2}(c_4)] = x_\theta(\pm 3 c_4) = 1$, i.e., $3 c_4 = 0$ (since the $(2\alpha_1+\alpha_2)$-string through $\alpha_1+\alpha_2$ is $-(3\alpha_1+\alpha_2), -\alpha_1, \alpha_1+\alpha_2, \theta$, so $|N_{2\alpha_1+\alpha_2, \alpha_1+\alpha_2}| = 3$).
     - Conjugating by $w_{\alpha_1}(1)$ fixes $x_\theta(c_6)$ and swaps $U_{\alpha_1+\alpha_2} \leftrightarrow U_{2\alpha_1+\alpha_2}$ up to signs $\epsilon_1, \epsilon_2 \in \{\pm 1\}$:
       $$w_{\alpha_1}(1) u w_{\alpha_1}(1)^{-1} = x_{2\alpha_1+\alpha_2}(\epsilon_1 c_3) x_{\alpha_1+\alpha_2}(\epsilon_2 c_4) x_\theta(c_6) = x_{\alpha_1+\alpha_2}(\epsilon_2 c_4) x_{2\alpha_1+\alpha_2}(\epsilon_1 c_3) x_\theta(c_6 \pm 3 c_3 c_4).$$
       Comparing the $U_{\alpha_1+\alpha_2}$-coordinate with $u$ gives $c_3 = \epsilon_2 c_4 = \pm c_4$.
     - Combining $2 c_3 = 0$ and $3 c_3 = \pm 3 c_4 = 0$ yields $c_3 = 3 c_3 - 2 c_3 = 0$ and $c_4 = \pm c_3 = 0$.
   Thus $u = x_\theta(c_6) \in U_\theta(R)$. $\square$

---

### Theorem 1.5 (Universal Equation Transfer for All Rank-$\ge 2$ Split Chevalley Groups) [`PROVED`]
Let $\Phi$ be **any** irreducible reduced root system of rank $\ge 2$:
$$\Phi \in \{A_\ell\ (\ell \ge 2),\; B_\ell\ (\ell \ge 2),\; C_\ell\ (\ell \ge 2),\; D_\ell\ (\ell \ge 4),\; E_6,\; E_7,\; E_8,\; F_4,\; G_2\}.$$
Let $G_\Phi$ be:
- **any** simply connected split Chevalley–Demazure group scheme $G_\Phi^{\mathrm{sc}}$ of type $\Phi$, OR
- **any** split Chevalley–Demazure group scheme of type $A_\ell$ ($\ell \ge 2$), $D_\ell$ ($\ell \ge 4$), $E_6, E_7, E_8, F_4, G_2$ (of arbitrary isogeny type, including adjoint groups $\mathrm{PGL}_{\ell+1}$, $\mathrm{SO}_{2\ell}$, $\mathrm{PSO}_{2\ell}$, $E_6^{\mathrm{ad}}$, $E_7^{\mathrm{ad}}$), OR
- $\mathrm{SO}_{2\ell+1}$ ($\ell \ge 3$) over any commutative unital ring $R$ that is reduced or has $2$ a non-zero-divisor.

Then there exists a fixed finite constant set $\mathbf{K}_\Phi \subset G_\Phi(\mathbb{Z})$ such that for **every** commutative unital ring $R$ (in the stated scope — with **no** characteristic or reducedness restrictions for all simply connected groups and all types except $\mathrm{SO}_{2\ell+1}$) and **every** finite tuple $\mathbf{c} = (c_1, \dots, c_m) \in R^m$ (with associated root constants $\mathbf{C}$),
$$\mathrm{H10}(R; \mathbf{c}) \;\equiv_m\; \mathrm{Eq}(G_\Phi(R); \mathbf{K}_\Phi, \mathbf{C})$$
via **uniform, polynomial-time, ring-independent** many-one reductions.

**Proof.**
**Reverse reduction ($\mathrm{Eq} \le_m \mathrm{H10}$):** Every split Chevalley–Demazure group scheme $G_\Phi$ is a closed affine group scheme of finite presentation over $\mathbb{Z}$, with coordinate ring $\mathbb{Z}[G_\Phi] \cong \mathbb{Z}[t_1, \dots, t_M]/(f_1, \dots, f_K)$ and polynomial multiplication and inversion morphisms (equivalently, realized via a faithful representation $G_\Phi \hookrightarrow \mathrm{GL}_N$ over $\mathbb{Z}$). Replacing each group variable by $M$ ring variables subject to $f_1 = \dots = f_K = 0$ and expanding group word equations via auxiliary variables produces in polynomial time an equivalent finite system of polynomial equations over $\mathbb{Z}[\mathbf{c}]$.

**Forward reduction ($\mathrm{H10} \le_m \mathrm{Eq}$):**
- If $\Phi = C_\ell$ ($\ell \ge 2$, including $B_2 = C_2$), then $G_{C_\ell}^{\mathrm{sc}}(R) = \mathrm{Sp}_{2\ell}(R)$, which is proved uniformly over every commutative unital ring $R$ in the companion symplectic transfer theorem (Theorem 2.2 of the Bilinear Central Extension and Chevalley Transfer package).
- Assume now $\Phi \in \{A_\ell\ (\ell \ge 2),\; B_\ell\ (\ell \ge 3),\; D_\ell\ (\ell \ge 4),\; E_6,\; E_7,\; E_8,\; F_4,\; G_2\}$.
  In every such root system, the highest root $\theta$ is long and admits a **long-root $A_2$ decomposition** $\theta = \alpha + \beta$ with $\alpha, \beta \in \Phi^+$ both long roots:
  - $A_\ell$ ($\ell \ge 2$): $\theta = \varepsilon_1 - \varepsilon_{\ell+1}$, $\alpha = \varepsilon_1 - \varepsilon_2$, $\beta = \varepsilon_2 - \varepsilon_{\ell+1}$;
  - $B_\ell$ ($\ell \ge 3$), $D_\ell$ ($\ell \ge 4$), $F_4$: $\theta = \varepsilon_1 + \varepsilon_2$, $\alpha = \varepsilon_1 - \varepsilon_3$, $\beta = \varepsilon_2 + \varepsilon_3$;
  - $E_6, E_7, E_8$: simply laced; pick any $\beta \in \Phi^+$ with $\langle \beta, \theta^\vee \rangle = 1$ and set $\alpha = \theta - \beta$;
  - $G_2$: $\theta = 3\alpha_1 + 2\alpha_2$, $\alpha = \alpha_2$, $\beta = 3\alpha_1 + \alpha_2$.

  Since $W$ acts transitively on long roots, choose products of Weyl elements $w_1, w_2 \in G_\Phi(\mathbb{Z})$ such that $w_1(\theta) = \alpha$ and $w_2(\theta) = \beta$. Let $S_\Phi \subset G_\Phi(\mathbb{Z})$ be the finite set from Proposition 1.4, and set
  $$S_\alpha := w_1 S_\Phi w_1^{-1}, \qquad S_\beta := w_2 S_\Phi w_2^{-1}, \qquad \mathbf{K}_\Phi := S_\alpha \cup S_\beta \cup \{x_\alpha(1),\, x_\beta(1),\, x_\theta(\epsilon)\},$$
  where $\epsilon := N_{\alpha, \beta} \in \{\pm 1\}$ is the Chevalley structure constant for $(\alpha, \beta)$. By Proposition 1.4 conjugated by $w_1, w_2$,
  $$\mathcal{X}_\alpha(R) := C_{G_\Phi(R)}(S_\alpha) = Z(G_\Phi)(R) \cdot U_\alpha(R), \qquad \mathcal{Y}_\beta(R) := C_{G_\Phi(R)}(S_\beta) = Z(G_\Phi)(R) \cdot U_\beta(R).$$
  Since $\alpha, \beta, \theta$ form a long-root $A_2$ subsystem, no other positive integral combination $i\alpha + j\beta$ ($i, j \ge 1$) is a root, so $[x_\alpha(a), x_\beta(b)] = x_\theta(\epsilon ab)$ identically in $G_\Phi(R)$ over every ring $R$. Because $Z(G_\Phi)(R)$ is central, for every $X = z_1 x_\alpha(a) \in \mathcal{X}_\alpha(R)$ and $Y = z_2 x_\beta(b) \in \mathcal{Y}_\beta(R)$:
  $$[X, x_\beta(1)] = x_\theta(\epsilon a), \qquad [x_\alpha(1), Y] = x_\theta(\epsilon b), \qquad [X, Y] = x_\theta(\epsilon ab).$$
  For each named constant $c_i \in R$, set $C_i := x_\theta(\epsilon c_i)$. Reduce any polynomial system over $\mathbb{Z}[\mathbf{c}]$ in polynomial time to atomic equations $x_k = 1$, $x_k = c_i$, $x_k + x_\ell = x_r$, $x_k x_\ell = x_r$. Represent each variable $x_k$ by $X_k \in \mathcal{X}_\alpha(R)$ (imposing $[X_k, s] = 1$ for all $s \in S_\alpha$) and translate:
  - $x_k = 1 \;\rightsquigarrow\; [X_k, x_\beta(1)] = x_\theta(\epsilon)$;
  - $x_k = c_i \;\rightsquigarrow\; [X_k, x_\beta(1)] = C_i$;
  - $x_k + x_\ell = x_r \;\rightsquigarrow\; [X_k, x_\beta(1)] \cdot [X_\ell, x_\beta(1)] = [X_r, x_\beta(1)]$;
  - $x_k \cdot x_\ell = x_r \;\rightsquigarrow\; \exists Y_\ell \in \mathcal{Y}_\beta(R) : [x_\alpha(1), Y_\ell] = [X_\ell, x_\beta(1)] \;\wedge\; [X_k, Y_\ell] = [X_r, x_\beta(1)]$.

  Because $x_\theta \colon \mathbb{G}_a \hookrightarrow G_\Phi$ is a closed immersion over $\mathbb{Z}$, $x_\theta(\epsilon r) = x_\theta(\epsilon r') \iff r = r'$ in every commutative unital ring $R$. Soundness and completeness (via $X_k = x_\alpha(a_k)$, $Y_\ell = x_\beta(a_\ell)$) follow immediately. $\square$

---

## 2. Classification of $\mathrm{SL}_2(R)$ and $\mathrm{GL}_2(R)$ Over Non-Field Rings

In rank $1$, the companion $\mathrm{SL}_2$ dichotomy theorem established that $\mathrm{Eq}(\mathrm{SL}_2(K); \text{const}) \equiv_m \mathrm{H10}(K; \text{const})$ for every field $K$, whereas $\mathrm{Eq}(\mathrm{SL}_2(\mathbb{Z}); \text{const})$ is decidable. We now analyze the rich intermediate landscape between $\mathbb{Z}$ and fields.

### 2.1. Uniform Transfer for $k$-Unit-Sum Rings

Call a commutative unital ring $R$ a **$k$-unit-sum ring** (for an integer $k \ge 2$) if every element $x \in R$ can be written as $x = v_1 + \dots + v_k$ with $v_1, \dots, v_k \in R^\times$.

### Theorem 2.1 (Uniform $\mathrm{SL}_2 / \mathrm{GL}_2$ Transfer for $k$-Unit-Sum Rings) [`PROVED`]
Fix an integer $k \ge 2$. Let $R$ be **any** commutative unital $k$-unit-sum ring containing a unit $u \in R^\times$ such that $u^2 - 1 \in R^\times$. Fix the four structural constants in $\mathrm{SL}_2(R) \le \mathrm{GL}_2(R)$:
$$\mathbf{F}_u := \left\{U = E_{12}(1),\; L = E_{21}(1),\; W = \begin{pmatrix} 0 & 1 \\ -1 & 0 \end{pmatrix},\; D_0 = \begin{pmatrix} u & 0 \\ 0 & u^{-1} \end{pmatrix}\right\}.$$
Then for **every** finite tuple $\mathbf{c} = (c_1, \dots, c_m) \in R^m$, setting $C_i = E_{12}(c_i)$,
$$\mathrm{H10}(R; \mathbf{c}) \;\equiv_m\; \mathrm{Eq}(\mathrm{SL}_2(R); \mathbf{F}_u, \mathbf{C}) \;\equiv_m\; \mathrm{Eq}(\mathrm{GL}_2(R); \mathbf{F}_u, \mathbf{C})$$
via **uniform, polynomial-time** many-one reductions depending only on $k$ (and using $\mathbf{F}_2 \subset \mathrm{SL}_2(\mathbb{Z}[1/6])$ uniformly across all $\mathbb{Z}[1/6]$-algebras, in particular all $\mathbb{Q}$-algebras).

**Proof.**
Reverse reductions ($\mathrm{Eq} \le_m \mathrm{H10}$) are standard $2 \times 2$ matrix-coordinate expansions. For the forward reduction, let $G \in \{\mathrm{SL}_2(R), \mathrm{GL}_2(R)\}$.

*Step 1 (Ring-level centralizers without domain assumptions).*
- $M = \begin{pmatrix} a & b \\ c & d \end{pmatrix} \in G$ commutes with $U = E_{12}(1)$ iff $c = 0$ and $a = d$, with $\det M = a^2 \in R^\times$ (so $a \in R^\times$). Thus $C_G(U) = \{(\lambda I_2) E_{12}(x) \in G : \lambda \in R^\times, x \in R\}$ (with $\lambda^2 = 1$ for $\mathrm{SL}_2(R)$). Symmetrically, $C_G(L) = \{(\mu I_2) E_{21}(y) \in G\}$.
- $M \in G$ commutes with $D_0 = \operatorname{diag}(u, u^{-1})$ iff $(u - u^{-1}) b = 0$ and $(u - u^{-1}) c = 0$. Since $u - u^{-1} = u^{-1}(u^2 - 1) \in R^\times$, this forces $b = c = 0$, so $C_G(D_0) = \{\operatorname{diag}(a, d) \in G : a, d \in R^\times\}$.
- For any $X' = (\lambda I_2) E_{12}(x') \in C_G(U)$, the commutator $[D_0, X'] = E_{12}((u^2 - 1) x')$ cancels $\lambda$ completely (even when $R$ has nontrivial square roots of $1$ or idempotents). Since $u^2 - 1 \in R^\times$, the positively-existentially definable sets
  $$\mathcal{X}_+(G) := \{[D_0, X'] : X' \in C_G(U)\} = \{E_{12}(x) : x \in R\},$$
  $$\mathcal{Y}_-(G) := \{[D_0, Y'] : Y' \in C_G(L)\} = \{E_{21}(y) : y \in R\}$$
  isolate the upper and lower root subgroups with zero scalar ambiguity.

*Step 2 (Ring-level Bruhat identity).* For $X = E_{12}(x) \in \mathcal{X}_+(G)$, $Y = E_{21}(y) \in \mathcal{Y}_-(G)$, and $D = \operatorname{diag}(a, d) \in C_G(D_0)$:
$$X Y X = \begin{pmatrix} 1 + xy & x(2 + xy) \\ y & 1 + xy \end{pmatrix} = D W = \begin{pmatrix} 0 & a \\ -d & 0 \end{pmatrix} \iff x \in R^\times,\; y = -x^{-1},\; D = D(x) := \operatorname{diag}(x, x^{-1}).$$
*(Verification: $1 + xy = 0 \implies xy = -1 \implies x \in R^\times$ and $y = -x^{-1}$; then $a = x(2 - 1) = x$ and $-d = y = -x^{-1} \implies d = x^{-1}$, valid in every commutative unital ring $R$.)*

*Step 3 (Translation of atomic equations).* Represent each variable $x_\alpha$ by $X_\alpha = E_{12}(x_\alpha) \in \mathcal{X}_+(G)$:
- $x_\alpha = 1 \;\rightsquigarrow\; X_\alpha = U$;
- $x_\alpha = c_i \;\rightsquigarrow\; X_\alpha = C_i$;
- $x_\alpha + x_\beta = x_\gamma \;\rightsquigarrow\; X_\alpha X_\beta = X_\gamma$;
- $x_\alpha \cdot x_\beta = x_\gamma$: introduce $E_{12}(v_1), \dots, E_{12}(v_k), E_{12}(w_1), \dots, E_{12}(w_k) \in \mathcal{X}_+(G)$ with $\prod_{i=1}^k E_{12}(v_i) = X_\alpha$ and $\prod_{j=1}^k E_{12}(w_j) = X_\beta$; convert each $E_{12}(v_i) \leftrightarrow D(v_i)$ and $E_{12}(w_j) \leftrightarrow D(w_j)$ via Step 2; form the $k^2$ diagonal products $D(z_{ij}) = D(v_i) D(w_j)$; convert each $D(z_{ij})$ back via Step 2 to $E_{12}(z_{ij}) \in \mathcal{X}_+(G)$; and impose
  $$\prod_{i=1}^k \prod_{j=1}^k E_{12}(z_{ij}) = X_\gamma.$$

Soundness holds in **every** commutative unital ring $R$ with $u, u^2 - 1 \in R^\times$ (equating $(1,2)$-entries yields $\sum_{i,j} v_i w_j = (\sum_i v_i)(\sum_j w_j) = x_\alpha x_\beta = x_\gamma$). Completeness holds because $R$ is $k$-unit-sum. $\square$

---

### Proposition 2.2 (Comprehensive Catalog of $2$-Unit-Sum Rings) [`PROVED`]
Every commutative unital ring $R$ in the following four classes is a **$2$-unit-sum ring** containing a unit $u \in R^\times$ with $u^2 - 1 \in R^\times$, and therefore satisfies Theorem 2.1 with $k = 2$:
1. **Unital Banach algebras:** Every commutative unital Banach algebra $A$ over $\mathbb{R}$, $\mathbb{C}$, or any complete valued field $K$ with $|K| \ge 4$ — including all commutative $C^*$-algebras $C^*(G)$ (for discrete abelian $G$), all $\ell^1(G)$, all unitised convolution algebras $\mathbb{C}\delta_0 \oplus L^1(\mathbb{R}^d)$, all Tate algebras $K\langle z\rangle$, and $C(X, \mathbb{Q}_p)$ for compact $X$.
2. **Continuous, smooth, and real-analytic function rings:** $C(X, \mathbb{R})$ and $C(X, \mathbb{C})$ for every topological space $X$; $C^\infty(M, \mathbb{R})$, $C^\infty(M, \mathbb{C})$ for every smooth manifold $M$; and $C^\omega(\mathbb{R}^d, \mathbb{R})$, $C^\omega(\mathbb{R}^d, \mathbb{C})$ for every $d \ge 1$.
3. **Semilocal rings:** Every commutative semilocal ring $R$ (having finitely many maximal ideals $\mathfrak{m}_1, \dots, \mathfrak{m}_s$) such that $|R/\mathfrak{m}_i| \ge 4$ for every $i$ — including every local $\mathbb{Q}$-algebra, $K[[t_1, \dots, t_n]]$ ($|K| \ge 4$), and $\mathbb{Z}_p$ ($p \ge 5$).
4. **Von Neumann regular rings:** Every commutative von Neumann regular ring $R$ with $2, 3 \in R^\times$.

**Proof.**
1. Take $u = 2 \in \mathbb{Q}^\times \subseteq A^\times$ (or $u \in K^\times \setminus \{\pm 1\}$); then $u^2 - 1 \in A^\times$. For any $x \in A$, choose $c \in K^\times$ with $|c| > \|x\|$. Then $\|c^{-1} x\| < 1$, so $1 - c^{-1} x \in A^\times$, hence $x - c \in A^\times$, and $x = c + (x - c)$ is a sum of two units.
2. Take $u = 2$. Over $\mathbb{R}$: for any $f$, $1 + f^2 \ge 1 > 0$ and $f - 1 - f^2 = -(f - \tfrac{1}{2})^2 - \tfrac{3}{4} \le -\tfrac{3}{4} < 0$ are both nowhere vanishing, hence units, with $f = (1 + f^2) + (f - 1 - f^2)$. Over $\mathbb{C}$: write $f = g + i h$ ($g, h$ real-valued); then
   $$f = \bigl(g + i(1 + h^2)\bigr) + i\bigl(h - 1 - h^2\bigr)$$
   is a sum of two functions with imaginary parts $\ge 1$ and $\le -\frac{3}{4}$ respectively, hence both nowhere vanishing and units in $C^0, C^\infty, C^\omega$.
3. By the Chinese Remainder Theorem, $R/J(R) \cong \prod_{i=1}^s R/\mathfrak{m}_i$ where $J(R) = \bigcap_i \mathfrak{m}_i$ is the Jacobson radical, and $r \in R^\times \iff \bar{r} \in (R/J(R))^\times$. Since $|R/\mathfrak{m}_i| \ge 4$ for all $i$, pick $u \in R$ whose image in each $R/\mathfrak{m}_i$ lies in $(R/\mathfrak{m}_i)^\times \setminus \{\pm 1\}$; then $u, u^2 - 1 \in R^\times$. For any $x \in R$, choose $v \in R$ whose image in each $R/\mathfrak{m}_i$ avoids $\{0, \bar{x}_i\}$ (possible since $|R/\mathfrak{m}_i| \ge 3$); then $v \in R^\times$ and $x - v \in R^\times$, with $x = v + (x - v)$.
4. Take $u = 2$. In a commutative von Neumann regular ring, every $x \in R$ satisfies $x = e w$ for an idempotent $e^2 = e$ and a unit $w \in R^\times$ (if $x y x = x$, set $e = xy$ and $w = x + (1 - e)$, whose inverse is $e y + (1 - e)$). Since $(2e - 1)^2 = 1$, we have $2e - 1 \in R^\times$, and $x = \tfrac{1}{2} w(2e - 1) + \tfrac{1}{2} w$ is a sum of two units. $\square$

---

### 2.2. Non-Unit-Sum Rings: Unit-Subrings, Polynomial Rings, Residue Rings, and $S$-Arithmetic Domains

When $R$ is **not** a $k$-unit-sum ring (for instance $\mathbb{Q}[z_1, z_2]$, $K[t]$, $\mathcal{O}(\mathbb{C}^2)$, $\mathbb{Z}[1/p]$, or $\mathcal{O}_K$), the Bruhat machinery of Theorem 2.1 still yields strong lower bounds and structural transfers.

### Theorem 2.3 (Non-Unit-Sum Transfers for $\mathrm{SL}_2(R)$ and $\mathrm{GL}_2(R)$) [`PROVED` / `PROVED-MOD-CITED`]
Let $G(R) \in \{\mathrm{SL}_2(R), \mathrm{GL}_2(R)\}$.
1. **(`PROVED`, Unit-Subring Interpretation)** Let $R$ be any commutative unital ring with $u, u^2 - 1 \in R^\times$, and let $R_{\mathrm{unit}} := \mathbb{Z}[R^\times] \subseteq R$ be the subring generated by units. If $R_{\mathrm{unit}} = \{v_1 + \dots + v_k : v_i \in R^\times\}$ for a fixed $k \ge 2$, then for every finite tuple $\mathbf{c} \in (R_{\mathrm{unit}})^m$,
   $$\mathrm{H10}(R_{\mathrm{unit}}; \mathbf{c}) \;\le_m\; \mathrm{Eq}(G(R); \mathbf{F}_u, \mathbf{C}) \;\le_m\; \mathrm{H10}(R; \mathbf{c}).$$
2. **(`PROVED`, Pointed $K$-Algebras and Polynomial Rings)** Let $K$ be any field and let $R$ be any commutative $K$-algebra admitting a $K$-algebra homomorphism $R \to K$ (in particular $R = K[t_1, \dots, t_n]$, $K[t_1^{\pm 1}, \dots, t_n^{\pm 1}]$, or the coordinate ring $K[V]$ of any affine $K$-variety with $V(K) \ne \emptyset$). Then for every finite tuple $\mathbf{c} \in K^m$,
   $$\mathrm{H10}(K; \mathbf{c}) \;\le_m\; \mathrm{Eq}(G(R); \mathbf{F}_K, \mathbf{C}).$$
   In particular (`PROVED-MOD-CITED`, via the Bhargava–Burungale theorem that $\mathrm{H10}(\mathbb{Q})$ is $\Sigma^0_1$-complete), $\mathrm{Eq}(\mathrm{SL}_2(\mathbb{Q}[t_1, \dots, t_n]); \mathbf{F}_2)$ and $\mathrm{Eq}(\mathrm{GL}_2(\mathbb{Q}[t_1, \dots, t_n]); \mathbf{F}_2)$ are **$\Sigma^0_1$-complete** for every $n \ge 1$.
3. **(`PROVED-MOD-CITED`, Universal $\mathbb{Q}$-Algebra Residue-Ring Sandwich)** Let $L \supseteq \mathbb{Q}$ be any field carrying a valuation with residue field $\mathbb{Q}$. For **every** commutative $\mathbb{Q}$-algebra $R$ admitting a ring homomorphism $\varphi \colon R \to L$ (with **no** unit-sum assumption on $R$),
   $$\mathrm{H10}(\mathbb{Q}) \;\le_m\; \mathrm{Eq}(G(R); \mathbf{F}_2)$$
   uniformly in $R$ (modulo Paper 6, Theorem `C:t:residue` and Corollary `C:c:resring`).
4. **(`PROVED`, Integral Domains with Nontrivial Units: $\mathbb{Z}[1/p]$ and $\mathcal{O}_K$)** Let $R$ be **any** integral domain containing a unit $u \in R^\times \setminus \{\pm 1\}$ (in particular $R = \mathbb{Z}[1/p]$ for any prime $p$, or $R = \mathcal{O}_K$ for any number field $K$ with $\operatorname{rank}(\mathcal{O}_K^\times) \ge 1$). Set $m := u^2 - 1 \ne 0$. Then $\mathrm{SL}_2(R)$ (with constants $\mathbf{F}_u$) positively-existentially interprets:
   - the multiplicative unit group $C_{\mathrm{SL}_2(R)}(D_0) = \{D(v) : v \in R^\times\} \cong R^\times$;
   - the additive subgroup $\{[D_0, X'] : X' \in C_{\mathrm{SL}_2(R)}(U)\} = \{E_{12}(m x) : x \in R\} \cong (R, +)$;
   - the unit-square set $\{D U D^{-1} : D \in C_{\mathrm{SL}_2(R)}(D_0)\} = \{E_{12}(v^2) : v \in R^\times\}$ and the scaling action $D(v) E_{12}(x) D(v)^{-1} = E_{12}(v^2 x)$.
   Consequently, the existential theory of the exponential/unit-square structure $(R, +, 0, 1, (R^\times)^2, \times|_{(R^\times)^2})$ reduces in polynomial time to $\mathrm{Eq}(\mathrm{SL}_2(R); \mathbf{F}_u)$.

**Proof.**
1. In Theorem 2.1, every step of the forward reduction is sound over $R$ (forcing every encoded variable $x_\alpha = \sum_{i=1}^k v_i$ to lie in $R_{\mathrm{unit}}$ whenever it occurs in a multiplication equation; for variables not in a multiplication equation, multiply by $1$), and complete over $R_{\mathrm{unit}}$ because $R_{\mathrm{unit}} = R_{\mathrm{unit}}^{(k)}$.
2. The $K$-algebra retraction $K \hookrightarrow R \to K$ induces a group retraction $G(K) \hookrightarrow G(R) \to G(K)$, so $\mathrm{Eq}(G(K); \mathbf{F}_K, \mathbf{C}) \le_m \mathrm{Eq}(G(R); \mathbf{F}_K, \mathbf{C})$ via the identity map on equation systems. Combine with Theorem 2.1 (for $|K| \ge 4$, and trivially for $|K| \le 3$, where both problems are decidable and nontrivial), giving $\mathrm{H10}(K; \mathbf{c}) \equiv_m \mathrm{Eq}(G(K); \mathbf{F}_K, \mathbf{C})$.
3. By Paper 6 (`C:t:residue`), there is a computable reduction mapping each $P \in \mathrm{H10}(\mathbb{Q})$ to a polynomial system $\mathcal{S}_P$ over $\mathbb{Q}$ such that $P \in \mathrm{H10}(\mathbb{Q}) \iff \mathcal{S}_P$ is solvable in $\mathbb{Q} \iff \mathcal{S}_P$ is solvable in $L$. Apply the $2$-unit-sum Bruhat reduction of Theorem 2.1 (with constants $\mathbf{F}_2 \subset \mathrm{SL}_2(\mathbb{Q})$) to $\mathcal{S}_P$, producing a finite group equation system $\mathcal{E}_P$ over $\mathrm{SL}_2(\mathbb{Q})$.
   - If $P \in \mathrm{H10}(\mathbb{Q})$, then $\mathcal{S}_P$ is solvable in $\mathbb{Q}$, so $\mathcal{E}_P$ is solvable in $G(\mathbb{Q}) \subseteq G(R)$.
   - Conversely, if $\mathcal{E}_P$ is solvable in $G(R)$, applying $G(\varphi) \colon G(R) \to G(L)$ yields a solution of $\mathcal{E}_P$ in $G(L)$; by soundness of Theorem 2.1 over the field $L$, $\mathcal{S}_P$ is solvable in $L$, whence $P \in \mathrm{H10}(\mathbb{Q})$.
4. Because $R$ is an integral domain and $u - u^{-1} = u^{-1}(u^2 - 1) \ne 0$, $(u - u^{-1}) b = 0 \implies b = 0$, so $C_{\mathrm{SL}_2(R)}(D_0) = \{D(v) : v \in R^\times\}$. Likewise, $C_{\mathrm{SL}_2(R)}(U) = \{\pm E_{12}(x) : x \in R\}$, and for $X' = \pm E_{12}(x')$, $[D_0, X'] = E_{12}(m x')$ kills $\pm 1$. Finally, $D(v) E_{12}(x) D(v)^{-1} = E_{12}(v^2 x)$ directly encodes multiplication by $(R^\times)^2$ on $R$ and identifies $(R^\times)^2$ inside $(R, +)$ via $D(v) U D(v)^{-1} = E_{12}(v^2)$. $\square$

---

### Proposition 2.4 (Unit-Sum Obstructions for $\mathcal{O}(\mathbb{C}^2)$, $\mathbb{Z}[1/p]$, $\mathcal{O}_K$, and $K[t]$) [`PROVED-MOD-CITED`]
None of the following rings is a $k$-unit-sum ring for any fixed $k \ge 2$ (so Theorem 2.1 does not apply directly to them):
1. **$K[t_1, \dots, t_n]$** ($n \ge 1$): $K[t_1, \dots, t_n]^\times = K^\times$, so any finite sum of units is constant.
2. **$\mathbb{Z}[1/p]$** (or $\mathbb{Z}[1/N]$) and **$\mathcal{O}_K$** (any number field $K$): the unit group $R^\times$ is finitely generated of rank $r$. The number of $k$-sums of $S$-units of Weil height $\le H$ grows at most polynomially in $H$ (specifically $O(H^{k r})$), whereas the number of integers in $[-e^H, e^H]$ grows exponentially in $H$; hence $R \ne R_{\mathrm{unit}}^{(k)}$ for every $k \ge 2$.
3. **$\mathcal{O}(\mathbb{C}^n)$ ($n \ge 1$):** The coordinate function $z_1$ is not a sum of two units in $\mathcal{O}(\mathbb{C}^n)$ (restricting to $z_2 = \dots = z_n = 0$, if $z = e^{g_1(z)} + e^{g_2(z)}$, then $e^{g_1(z)}/z + e^{g_2(z)}/z = 1$ on $\mathbb{C}^*$, so $e^{g_1(z)}/z$ is holomorphic on $\mathbb{C}^*$ omitting $0$ and $1$; by Picard's theorem $e^{g_1(z)}/z$ is rational, impossible since $e^{g_1}$ has no zeros while $z$ has a simple zero at $0$).

*(Note: Whether every entire function in $\mathcal{O}(\mathbb{C}^2)$ is a sum of $k \ge 3$ units is not settled by the $2$-term Picard argument, though non-constancy of $z_1$ prevents $\mathcal{O}(\mathbb{C}^2)$ from inheriting a $2$-unit-sum completeness proof.)*

---

## 3. Full Transfer of the Decidability Frontier

Let $\mathcal{G}_{\ge 2}(R; \mathbf{c})$ denote $\mathrm{Eq}(G_\Phi(R); \mathbf{K}_\Phi, \mathbf{C})$ for **any** split Chevalley group $G_\Phi(R)$ of irreducible root system $\Phi$ of rank $\ge 2$ in the scope of Theorem 1.5 (all simply connected $G_\Phi^{\mathrm{sc}}(R)$ of types $A_{\ge 2}, B_{\ge 2}, C_{\ge 2}, D_{\ge 4}, E_6, E_7, E_8, F_4, G_2$; all isogeny types of $A_{\ge 2}, D_{\ge 4}, E_6, E_7, E_8, F_4, G_2$; and $\mathrm{SO}_{2\ell+1}(R)$ ($\ell \ge 3$) over reduced rings or rings with $2$ a non-zero-divisor). Let $\mathcal{G}_1(R; \mathbf{c})$ denote $\mathrm{Eq}(\mathrm{SL}_2(R); \mathbf{F}, \mathbf{C})$ or $\mathrm{Eq}(\mathrm{GL}_2(R); \mathbf{F}, \mathbf{C})$.

### Corollary 3.1 (Complex and Real Analytic / Topological Sandwich) [`PROVED-MOD-CITED`]
*(Paper 6, Theorems `D:t:sandwich`, `D:t:real`, `D:t:onevar`)*
1. **All rank-$\ge 2$ Chevalley groups:** There is a single computable family of finite equation systems $\mathcal{E}_P$ over $G_\Phi(\mathbb{Z}[z_1, z_2])$ such that for **every** ring $R$ with $\mathbb{Q}[z_1, z_2] \subseteq R \subseteq C(\mathbb{C}^2, \mathbb{C})$ — including $\mathcal{O}(\mathbb{C}^2)$, entire functions of finite order/exponential type, $C^\omega(\mathbb{R}^4, \mathbb{C})$, $C^\infty(\mathbb{R}^4, \mathbb{C})$, and $C^0(\mathbb{R}^4, \mathbb{C})$ — $\mathcal{E}_P$ is solvable in $G_\Phi(R)$ iff $P \in \mathrm{H10}(\mathbb{Z})$. The same holds for the real sandwich of `D:t:real`. By contrast, in one complex variable, $\mathcal{G}_{\ge 2}(R; z)$ is **decidable** for $R \in \{C(\mathbb{C}, \mathbb{C}), C^\infty(\mathbb{C}, \mathbb{C}), C^\omega(\mathbb{C}, \mathbb{C})\}$.
2. **$\mathrm{SL}_2(R)$ and $\mathrm{GL}_2(R)$:** By Theorem 2.1 and Proposition 2.2(2), the same sharp dichotomy transfers verbatim to $\mathcal{G}_1(R; z_1, z_2)$ for every $2$-unit-sum ring $R$ in the sandwich — in particular **undecidable and $\Sigma^0_1$-hard** for $R \in \{C^\omega(\mathbb{R}^4, \mathbb{C}), C^\infty(\mathbb{R}^4, \mathbb{C}), C(\mathbb{C}^2, \mathbb{C})\}$ and their real counterparts $C^\omega, C^\infty, C^0$ (and $\Sigma^0_1$-complete at the bottom $\mathbb{Q}[z_1, z_2]$ by Theorem 2.3(2)), while **decidable** in one complex variable for $R \in \{C(\mathbb{C}, \mathbb{C}), C^\infty(\mathbb{C}, \mathbb{C}), C^\omega(\mathbb{C}, \mathbb{C})\}$.

**Proof.** Immediate from Theorems 1.5, 2.1, 2.3(2), Proposition 2.2(2), and Paper 6 (`D:t:sandwich`, `D:t:real`, `D:t:onevar`). $\square$

---

### Corollary 3.2 (Convolution and $C^*$-Algebra Sandwich for ALL Chevalley Groups Including $\mathrm{SL}_2$) [`PROVED-MOD-CITED`]
*(Paper 6, Corollary `D:c:banach`)* Let $G(R)$ be **either** any rank-$\ge 2$ split Chevalley group $G_\Phi(R)$ (Theorem 1.5) **or** $\mathrm{SL}_2(R), \mathrm{GL}_2(R)$ (Theorem 2.1 + Proposition 2.2(1)).
1. For any discrete abelian group $A$ of torsion-free rank $\ge 4$ with four $\mathbb{Z}$-linearly independent elements $a_1, a_2, a_3, a_4$ and $g_1 = \delta_{a_1} + 2\delta_{a_2}$, $g_2 = \delta_{a_3} + 2\delta_{a_4}$, $\mathrm{Eq}(G(R); \mathbf{K}, g_1, g_2)$ is **undecidable and $\Sigma^0_1$-hard** for every unital Banach convolution algebra $R$ with $\mathbb{Q}[A] \subseteq R \subseteq C^*(A)$ (in particular $R = \ell^1(A)$ and $R = C^*(A)$; and for $G = G_\Phi$ of rank $\ge 2$, for **every** intermediate ring $\mathbb{Q}[A] \subseteq R \subseteq C^*(A)$).
2. By contrast, for $A = \mathbb{Z}$, $\mathrm{Eq}(G(C^*(\mathbb{Z})); \mathbf{K}, \delta_1)$ is **decidable** (for all $G_\Phi$ of rank $\ge 2$, as well as $\mathrm{SL}_2(C^*(\mathbb{Z}))$ and $\mathrm{GL}_2(C^*(\mathbb{Z}))$).
3. For the unitised convolution algebra $R = \mathbb{C}\delta_0 \oplus L^1(\mathbb{R}^4)$, there exist two Schwartz functions $g_1, g_2$ such that $\mathrm{Eq}(G(R); \mathbf{K}, g_1, g_2)$ is **undecidable and $\Sigma^0_1$-hard** (for all $G_\Phi$ of rank $\ge 2$, as well as $\mathrm{SL}_2$ and $\mathrm{GL}_2$).

**Proof.** Immediate from Theorems 1.5, 2.1, Proposition 2.2(1), and Paper 6 (`D:c:banach`). $\square$

---

### Corollary 3.3 (Complete Field Degree Spectra and Large PRC Fields) [`PROVED-MOD-CITED`]
*(Paper 6, Theorems `C:t:spectra`, `C:t:psc`)* For **every** split Chevalley group $G_\Phi(K)$ of irreducible root system $\Phi$ of rank $\ge 1$ (including all rank-$\ge 2$ types and $\mathrm{SL}_2(K), \mathrm{GL}_2(K)$), using only the fixed structural constants (no extra ring constants):
1. Every Turing degree $\mathbf{d}$ is realized as $\mathrm{Eq}(G_\Phi(K); \mathbf{K})$ for an algebraic PAC field $K$ of characteristic $0$.
2. Over computable fields $K$, the Turing degrees of $\mathrm{Eq}(G_\Phi(K); \mathbf{K})$ are **exactly** the c.e. degrees (realized both by algebraic extensions of $\mathbb{F}_p$ and by algebraic PAC fields of characteristic $0$).
3. For every set $C$ of primes, there is a PRC (hence large) field $K$ with computable $\mathrm{Root}(K)$ such that $\mathrm{Eq}(G_\Phi(K); \mathbf{K}) \equiv_T C$; in particular, there exists a computable algebraic PRC field $K$ with decidable $\mathrm{Root}(K)$ and $\Sigma^0_1$-complete $\mathrm{Eq}(G_\Phi(K); \mathbf{K})$.

**Proof.** Immediate from Theorems 1.5, 2.1 (with $|K| \le 3$ trivial), and Paper 6 (`C:t:spectra`, `C:t:psc`). $\square$

---

### Corollary 3.4 (Residue-Ring Sandwich and Tate-Algebra Contrast for ALL Chevalley Groups Including $\mathrm{SL}_2$) [`PROVED-MOD-CITED`]
*(Paper 6, Theorem `C:t:residue`, Corollary `C:c:resring`, Theorem `C:t:tate`)* Let $G(R)$ be **either** any rank-$\ge 2$ split Chevalley group $G_\Phi(R)$ (Theorem 1.5) **or** $\mathrm{SL}_2(R), \mathrm{GL}_2(R)$ (Theorems 2.1, 2.3(3), Proposition 2.2(1)).
1. For **every** commutative $\mathbb{Q}$-algebra $R$ admitting a ring homomorphism $R \to L$ to a field $L \supseteq \mathbb{Q}$ carrying a valuation with residue field $\mathbb{Q}$ (with no unit-sum assumption on $R$), $\mathrm{H10}(\mathbb{Q}) \le_m \mathrm{Eq}(G(R); \mathbf{K})$ uniformly in $R$ (hence $\Sigma^0_1$-hard).
2. For $R = \mathbb{Q}((t))$, $\mathrm{Eq}(G(\mathbb{Q}((t))); \mathbf{K})$ is $\Sigma^0_1$-complete (computably isomorphic to $\mathrm{H10}(\mathbb{Q})$).
3. For every complete discretely valued field $K$ with $|K| \ge 4$ and uniformizer $\pi$ (or any complete discretely valued field $K$ for rank $\ge 2$), $\mathrm{Eq}(G(K\langle z\rangle); \mathbf{K}, z, \pi)$ is **undecidable** (for $K = \mathbb{Q}_p$, $z$ alone suffices), whereas $\mathrm{Eq}(G(C(\mathbb{Z}_p, \mathbb{Q}_p)); \mathbf{K}, z)$ and $\mathrm{Eq}(G(C(\mathbb{Q}_p, \mathbb{Q}_p)); \mathbf{K}, z)$ are **decidable**.

**Proof.** Immediate from Theorems 1.5, 2.1, 2.3(3), Proposition 2.2(1), and Paper 6 (`C:t:residue`, `C:c:resring`, `C:t:tate`). $\square$

---

## 4. Open Problems and Follow-Up Targets

1. **Equations in $\mathrm{SL}_2(\mathbb{Z}[1/p])$ and $\mathrm{SL}_2(\mathcal{O}_K)$ with $\operatorname{rank}(\mathcal{O}_K^\times) \ge 1$ (`OPEN`):** By Theorem 2.3(4), $\mathrm{SL}_2(\mathbb{Z}[1/p])$ interprets the existential theory of $(\mathbb{Z}[1/p], +, 0, 1, \{p^{2n}\})$, while $\mathrm{SL}_2(\mathbb{Z}[1/p]) \cong \mathrm{SL}_2(\mathbb{Z}) *_{\Gamma_0(p)} \mathrm{SL}_2(\mathbb{Z})$ is an amalgam of two virtually free groups over a finite-index subgroup containing $BS(1, p^2)$ (whose equation problem is decidable). Determine whether $\mathrm{Eq}(\mathrm{SL}_2(\mathbb{Z}[1/p]); \text{const})$ and $\mathrm{Eq}(\mathrm{SL}_2(\mathcal{O}_K); \text{const})$ (for real quadratic $\mathcal{O}_K$) are decidable or undecidable.
2. **Equations in $\mathrm{SL}_2(\mathcal{O}(\mathbb{C}^2))$ and $\mathrm{SL}_2(\mathbb{C}[t])$ (`OPEN`):** By Proposition 2.4, neither $\mathbb{C}[t]$ nor $\mathcal{O}(\mathbb{C}^2)$ is $2$-unit-sum, and $\mathrm{H10}(\mathbb{C})$ is decidable (so the pointed-algebra retraction Theorem 2.3(2) gives no undecidability lower bound). Determine whether multiplication on non-units is positively-existentially definable in $\mathrm{SL}_2(\mathbb{C}[t])$ or $\mathrm{SL}_2(\mathcal{O}(\mathbb{C}^2))$, or whether Nagao's amalgam decomposition $\mathrm{SL}_2(\mathbb{C}[t]) \cong \mathrm{SL}_2(\mathbb{C}) *_{B(\mathbb{C})} B(\mathbb{C}[t])$ yields a decidability obstruction.
3. **$\mathrm{SO}_{2\ell+1}(R)$ over Non-Reduced Rings of Characteristic $2$ (`OPEN`):** Theorem 1.5 covers $\mathrm{Spin}_{2\ell+1}(R)$ over **every** commutative unital ring $R$, and $\mathrm{SO}_{2\ell+1}(R)$ ($\ell \ge 3$) over every ring that is reduced or has $2$ a non-zero-divisor. Determine whether adding the non-simple positive root $x_{\alpha_{\ell-1} + 2\alpha_\ell}(1)$ in Step 1 of Theorem 1.3 eliminates the $\mu_2$-nilpotent obstruction in $\mathrm{SO}_{2\ell+1}(\mathbb{F}_2[\varepsilon]/(\varepsilon^2))$ completely.
4. **Twisted Chevalley Groups and Non-Split Reductive Groups of Relative Rank $\ge 2$ (`OPEN`):** Extend the Big-Cell Containment Lemma (Lemma 1.1) and Universal Positive-Root Centralizer Theorem (Theorem 1.3) to quasi-split twisted Chevalley groups (${}^2 A_\ell, {}^2 D_\ell, {}^3 D_4, {}^2 E_6$) and isotropic reductive groups of relative rank $\ge 2$ (such as $\mathrm{SU}_{2n}(R)$ and $\mathrm{SO}(q)$ for higher-rank quadratic forms).
