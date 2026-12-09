# Bilinear Central Extensions, Classical Matrix Groups, and Universal Ring-Equation Transfer

This document establishes complete, characteristic-free transfer theorems reducing Hilbert's Tenth Problem $\mathrm{H10}(R; \mathbf{c})$ over commutative unital rings $R$ to finite systems of equations with constants in:
1. **Arbitrary bilinear central extensions** $H_B(R)$, their associated $2$-step nilpotent Lie rings $\mathfrak{g}_B(R)$, cube-zero associative rings $\mathfrak{n}_B(R)$, and free $2$-step nilpotent groups $N_{2,m}(R)$ ($m \ge 2$) — culminating in the **Exact Centroid Interpretation Theorem**, the **Universal Centroid Rigidity Theorem**, and sharp arithmetic and algebraic obstructions.
2. **Classical linear, symplectic, and unipotent matrix groups** — proving uniform ring-equation universality over **every** commutative unital ring $R$ (including $\operatorname{char}(R) = 2$ and arbitrary zero divisors and nilpotents) for $U_n(R)$ ($n \ge 3$), $\mathrm{SL}_n(R)$ ($n \ge 3$), $\mathrm{GL}_n(R)$ ($n \ge 3$), and $\mathrm{Sp}_{2n}(R)$ ($n \ge 2$), together with the **Sharp $\mathrm{SL}_2$ Dichotomy**: universal equivalence over every field $K$ (all characteristics) contrasted with decidability over $\mathbb{Z}$.
3. **Transfer of the Decidability Frontier** — deducing immediately that all of these nilpotent and classical matrix groups inherit the analytic/topological sandwich, the convolution/$C^*$-algebra sandwich, complete field degree spectra and large PRC fields, and the residue-ring / Tate-algebra dichotomy.

Status tags: `PROVED` (complete self-contained proof here), `PROVED-MOD-CITED` (complete proof modulo explicitly named published theorems or Paper 6 results), `OPEN` (unresolved problem with documented obstruction).

---

## 1. Complete Classification of Bilinear Central Extensions $H_B(R)$, $\mathfrak{g}_B(R)$, and $\mathfrak{n}_B(R)$

### 1.1. Definitions and Preliminaries

Let $R$ be an arbitrary commutative unital ring (no Noetherian, domain, reduced, or characteristic assumptions; $\operatorname{char}(R) = 2$ and arbitrary zero divisors are permitted), and let $\mathbf{c} = (c_1, \dots, c_m) \in R^m$ be a finite (possibly empty) tuple of named constants. Recall that $\mathrm{H10}(R; \mathbf{c})$ denotes the decision problem for finite systems of polynomial equations over $\mathbb{Z}[\mathbf{c}]$ admitting a solution in $R$.

For an $R$-bilinear map $B \colon U \times V \to W$ between free finite-rank $R$-modules $U = R^p, V = R^q, W = R^r$ (in particular, obtained by base change $B_R = B \otimes_{\mathbb{Z}} R$ from an integral bilinear map $B \colon \mathbb{Z}^p \times \mathbb{Z}^q \to \mathbb{Z}^r$), define three $2$-step nilpotent algebraic structures over $R$:
1. **Bilinear central extension group $H_B(R)$:** underlying set $U \times V \times W$ with group law
   $$(u, v, w) \cdot (u', v', w') = \bigl(u + u',\, v + v',\, w + w' + B(u, v')\bigr),$$
   identity $1 = (0,0,0)$, inverse $(u,v,w)^{-1} = (-u, -v, -w + B(u,v))$, and commutator
   $$[(u,v,w), (u',v',w')] := (u,v,w)(u',v',w')(u,v,w)^{-1}(u',v',w')^{-1} = \bigl(0,\, 0,\, B(u,v') - B(u',v)\bigr).$$
   *(Verification: $(-u,-v,-w+B(u,v))(-u',-v',-w'+B(u',v')) = (-u-u',-v-v',-w-w'+B(u,v)+B(u',v')+B(u,v'))$; multiplying on the left by $(u+u',v+v',w+w'+B(u,v'))$ yields third coordinate $B(u,v)+B(u',v')+2B(u,v') - B(u+u',v+v') = B(u,v') - B(u',v)$ in every commutative unital ring $R$.)*
2. **$2$-step nilpotent Lie ring $\mathfrak{g}_B(R)$:** underlying additive group $U \oplus V \oplus W$ with alternating Lie bracket
   $$[(u,v,w), (u',v',w')] = \bigl(0,\, 0,\, B(u,v') - B(u',v)\bigr).$$
   *(Alternating $[(u,v,w),(u,v,w)] = 0$ and Jacobi $[[X,Y],Z] = 0$ hold identically in every commutative unital ring $R$, including $\operatorname{char}(R) = 2$.)*
3. **Cube-zero associative ring $\mathfrak{n}_B(R)$:** underlying additive group $U \oplus V \oplus W$ with associative multiplication
   $$(u,v,w) \cdot (u',v',w') = \bigl(0,\, 0,\, B(u,v')\bigr), \qquad \mathfrak{n}_B(R)^3 = 0.$$

Given a finite set $\mathbf{G}$ of constants in $H_B(R)$ (resp. $\mathfrak{g}_B(R)$, $\mathfrak{n}_B(R)$), let $\mathrm{Eq}(H_B(R); \mathbf{G})$ (resp. $\mathrm{Eq}_{\mathrm{Lie}}(\mathfrak{g}_B(R); \mathbf{G})$, $\mathrm{Eq}_{\mathrm{Assoc}}(\mathfrak{n}_B(R); \mathbf{G})$) denote the decision problem for finite systems of equations in the respective algebraic signature with constants from $\mathbf{G}$.

Recall the radicals and conciseness of $B \colon U \times V \to W$:
$$\operatorname{Rad}_L(B) = \{u \in U : B(u, V) = 0\}, \qquad \operatorname{Rad}_R(B) = \{v \in V : B(U, v) = 0\}, \qquad \operatorname{im}(B) = \operatorname{span}_R\{B(u,v)\}.$$
We say $B$ is **concise** if $\operatorname{Rad}_L(B) = 0$, $\operatorname{Rad}_R(B) = 0$, and $\operatorname{im}(B) = W$. The **centroid** of a concise $R$-bilinear map $B \colon U \times V \to W$ is
$$\mathcal{C}_R(B) := \bigl\{(\alpha, \beta, \gamma) \in \mathrm{End}_R(U) \times \mathrm{End}_R(V) \times \mathrm{End}_R(W) : B(\alpha u, v) = B(u, \beta v) = \gamma B(u, v)\ \forall u \in U, v \in V\bigr\}.$$

### Lemma 1.1 (Commutativity and Uniqueness of the Centroid; Retraction Principle) [`PROVED`]
1. For any concise $R$-bilinear map $B \colon U \times V \to W$ over any commutative unital ring $R$, $\mathcal{C}_R(B)$ is a **commutative** unital $R$-algebra under componentwise addition and composition, and each coordinate projection $\mathcal{C}_R(B) \to \mathrm{End}_R(U), \mathrm{End}_R(V), \mathrm{End}_R(W)$ is an injective $R$-algebra homomorphism.
2. **(Retraction Principle)** Let $R \to S$ be a homomorphism of commutative unital rings admitting a ring-homomorphism retraction $\pi \colon S \to R$ (so $\pi|_R = \mathrm{id}_R$). Then for every finite tuple $\mathbf{c} \in R^m$,
   $$\mathrm{H10}(R; \mathbf{c}) \le_m \mathrm{H10}(S; \mathbf{c})$$
   via the identity map on polynomial systems.

**Proof.**
1. Clearly $\mathcal{C}_R(B)$ is an $R$-subalgebra of $\mathrm{End}_R(U) \times \mathrm{End}_R(V) \times \mathrm{End}_R(W)$ containing $(\mathrm{id}_U, \mathrm{id}_V, \mathrm{id}_W)$. For any $(\alpha_1, \beta_1, \gamma_1), (\alpha_2, \beta_2, \gamma_2) \in \mathcal{C}_R(B)$ and all $u \in U, v \in V$,
   $$\gamma_1 \gamma_2 B(u, v) = \gamma_1 B(\alpha_2 u, v) = B(\alpha_2 u, \beta_1 v) = \gamma_2 B(u, \beta_1 v) = \gamma_2 \gamma_1 B(u, v).$$
   Since $\operatorname{im}(B) = W$, $\gamma_1 \gamma_2 = \gamma_2 \gamma_1$. Then $B(\alpha_1 \alpha_2 u, v) = \gamma_1 \gamma_2 B(u, v) = \gamma_2 \gamma_1 B(u, v) = B(\alpha_2 \alpha_1 u, v)$; since $\operatorname{Rad}_L(B) = 0$, $\alpha_1 \alpha_2 = \alpha_2 \alpha_1$, and symmetrically $\beta_1 \beta_2 = \beta_2 \beta_1$. Finally, if $\alpha = 0$, then $B(u, \beta v) = 0$ and $\gamma B(u, v) = 0$ for all $u, v$, forcing $\beta = 0$ (as $\operatorname{Rad}_R(B) = 0$) and $\gamma = 0$ (as $\operatorname{im}(B) = W$); the same holds for the other two projections.
2. Any system $\mathcal{S}$ over $\mathbb{Z}[\mathbf{c}]$ solvable in $R$ is solvable in $S$ via $R \to S$; conversely, applying $\pi \colon S \to R$ to any solution of $\mathcal{S}$ in $S$ yields a solution in $R$. $\square$

---

### 1.2. Exact Classification over Fields

### Theorem 1.2 (Exact Centroid Interpretation and Field Classification) [`PROVED`]
Let $K$ be an **arbitrary field** (including $\operatorname{char}(K) = 2$), and let $B \colon U \times V \to W$ be a nonzero $K$-bilinear map between finite-dimensional $K$-vector spaces. Let $\overline{B} \colon \overline{U} \times \overline{V} \to \overline{W}$ be its concise quotient ($\overline{U} = U/\operatorname{Rad}_L(B)$, $\overline{V} = V/\operatorname{Rad}_R(B)$, $\overline{W} = \operatorname{im}(B)$), and let $C := \mathcal{C}_K(\overline{B})$ be its centroid.
1. **(Exact Centroid Interpretation)** There is a finite set $\mathbf{G}_B$ of constants in $H_B(K)$ (resp. $\mathfrak{g}_B(K)$, $\mathfrak{n}_B(K)$) such that for every finite tuple $\mathbf{c} \in C^m$ (with associated central constants $\mathbf{C}$),
   $$\mathrm{H10}(C; \mathbf{c}) \;\le_m\; \mathrm{Eq}(H_B(K); \mathbf{G}_B, \mathbf{C}) \;\le_m\; \mathrm{H10}(K; \mathbf{c}_K)$$
   (where $\mathbf{c}_K$ lists the $K$-coordinates of $\mathbf{G}_B, \mathbf{C}$), and identically for $\mathfrak{g}_B(K)$ and $\mathfrak{n}_B(K)$.
2. **(Sufficient Condition for $\mathrm{H10}(K)$-Universality)** If $C = \mathcal{C}_K(\overline{B})$ admits a $K$-algebra homomorphism $C \to K$ — equivalently, $C$ has a maximal ideal $\mathfrak{m}$ with residue field $C/\mathfrak{m} \cong K$ (in particular, whenever $C = K$) — then for every finite tuple $\mathbf{c} \in K^m$,
   $$\mathrm{H10}(K; \mathbf{c}) \;\equiv_m\; \mathrm{Eq}(H_B(K); \mathbf{G}_B, \mathbf{C}) \;\equiv_m\; \mathrm{Eq}_{\mathrm{Lie}}(\mathfrak{g}_B(K); \mathbf{G}_B, \mathbf{C}) \;\equiv_m\; \mathrm{Eq}_{\mathrm{Assoc}}(\mathfrak{n}_B(K); \mathbf{G}_B, \mathbf{C}).$$
3. **(Exact Classification when Residue Fields are Separable)** Decompose the finite-dimensional commutative $K$-algebra $C \cong \prod_{i=1}^s L_i$ into local Artinian $K$-algebras with residue fields $E_i = L_i / \mathfrak{m}_i$. Whenever each $E_i / K$ is separable (automatic if $\operatorname{char}(K) = 0$ or $K$ is perfect), each $L_i$ contains a copy of $E_i$, and for any finite set of constants (including $\mathbf{G}_B$),
   $$\mathrm{Eq}(H_B(K); \text{const}) \;\equiv_m\; \mathrm{H10}(C; \text{const}) \;\equiv_m\; \bigoplus_{i=1}^s \mathrm{H10}(E_i; \text{const})$$
   (modulo the decidable linear-equation problem on the abelian radical complement $H_B(K) \cong H_{\overline{B}}(K) \times \operatorname{Rad}_L(B) \times \operatorname{Rad}_R(B) \times W'$).

**Proof.**
1. **Reverse reduction ($\mathrm{Eq} \le_m \mathrm{H10}(K)$):** Choose $K$-bases of $U, V, W$. Replacing each variable by its coordinate tuple in $K^{p+q+r}$ converts every group, Lie, or associative equation into a finite system of polynomial equations over $K$ using only the structure constants of $B$ and coordinates of $\mathbf{G}_B, \mathbf{C}$.

   **Forward reduction ($\mathrm{H10}(C; \mathbf{c}) \le_m \mathrm{Eq}(H_B(K); \mathbf{G}_B, \mathbf{C})$):**
   Let $\bar{p} = \dim \overline{U} \ge 1$, $\bar{q} = \dim \overline{V} \ge 1$. Pick lifts $e_1, \dots, e_{\bar{p}} \in U$ of a basis of $\overline{U}$ and $f_1, \dots, f_{\bar{q}} \in V$ of a basis of $\overline{V}$. Let $\beta \colon \overline{U} \otimes_K \overline{V} \twoheadrightarrow \overline{W}$ be the linearization of $\overline{B}$, and let $z_1, \dots, z_s$ be a $K$-basis of $\ker(\beta)$. Write each $z_t$ as a finite sum of pure tensors $z_t = \sum_{r=1}^{m_t} \bar{u}_{t,r} \otimes \bar{v}_{t,r}$ (absorbing all scalar coefficients into $\bar{u}_{t,r}$), and choose lifts $u_{t,r} \in U$, $v_{t,r} \in V$.

   Fix the finite constant set $\mathbf{G}_B \subset H_B(K)$ consisting of:
   $$A_i = (e_i, 0, 0)\ (1 \le i \le \bar{p}), \quad B_j = (0, f_j, 0)\ (1 \le j \le \bar{q}), \quad A_{t,r} = (u_{t,r}, 0, 0), \quad B_{t,r} = (0, v_{t,r}, 0).$$
   For each named constant $c = (\alpha_c, \beta_c, \gamma_c) \in C$, include the central constants $C_{c,i,j} = (0, 0, B(\alpha_c(e_i), f_j))$ (where $\alpha_c(e_i)$ denotes any lift of $\alpha_c(\bar{e}_i)$).

   Reduce any polynomial system over $\mathbb{Z}[\mathbf{c}]$ to atomic equations $x_k = 1$, $x_k = c$, $x_k + x_\ell = x_r$, $x_k x_\ell = x_r$. For each ring variable $x_k$, introduce a tuple of group variables
   $$\mathbf{T}_k = \bigl((X_{k,i})_{1 \le i \le \bar{p}},\; (Y_{k,j})_{1 \le j \le \bar{q}},\; (X_{k,t,r})_{1 \le t \le s,\, 1 \le r \le m_t}\bigr)$$
   and impose the centroid-defining system $\Phi(\mathbf{T}_k)$:
   - (i) $[X_{k,i}, A_{i'}] = 1$ and $[X_{k,t,r}, A_{i'}] = 1$ for all $1 \le i' \le \bar{p}$;
   - (ii) $[Y_{k,j}, B_{j'}] = 1$ for all $1 \le j' \le \bar{q}$;
   - (iii) $[X_{k,i}, B_j] = [A_i, Y_{k,j}]$ for all $1 \le i \le \bar{p}$, $1 \le j \le \bar{q}$;
   - (iv) $[X_{k,t,r}, B_j] = [A_{t,r}, Y_{k,j}]$ for all $t, r, j$;
   - (v) $\prod_{r=1}^{m_t} [X_{k,t,r}, B_{t,r}] = 1$ for all $1 \le t \le s$.

   We verify that $\Phi(\mathbf{T}_k)$ characterizes $C = \mathcal{C}_K(\overline{B})$:
   - Writing $X_{k,i} = (x_{k,i}, v_{k,i}, w_{k,i})$, (i) says $B(e_{i'}, v_{k,i}) = 0$ for all $i'$. Since $e_1, \dots, e_{\bar{p}}$ span $U$ modulo $\operatorname{Rad}_L(B)$, $v_{k,i} \in \operatorname{Rad}_R(B)$. Likewise, the $V$-component of $X_{k,t,r}$ lies in $\operatorname{Rad}_R(B)$, and by (ii) the $U$-component of $Y_{k,j} = (u_{k,j}, y_{k,j}, w'_{k,j})$ lies in $\operatorname{Rad}_L(B)$.
   - Consequently, (iii) states $\overline{B}(\bar{x}_{k,i}, \bar{f}_j) = \overline{B}(\bar{e}_i, \bar{y}_{k,j})$ for all $i, j$. Defining $\alpha_k \in \mathrm{End}_K(\overline{U})$ by $\alpha_k(\bar{e}_i) = \bar{x}_{k,i}$ and $\beta_k \in \mathrm{End}_K(\overline{V})$ by $\beta_k(\bar{f}_j) = \bar{y}_{k,j}$, bilinearity yields $\overline{B}(\alpha_k \bar{u}, \bar{v}) = \overline{B}(\bar{u}, \beta_k \bar{v})$ for all $\bar{u}, \bar{v}$.
   - Equation (iv) states $\overline{B}(\bar{x}_{k,t,r}, \bar{f}_j) = \overline{B}(\bar{u}_{t,r}, \beta_k \bar{f}_j) = \overline{B}(\alpha_k \bar{u}_{t,r}, \bar{f}_j)$ for all $j$; since $\operatorname{Rad}_L(\overline{B}) = 0$, this forces $\bar{x}_{k,t,r} = \alpha_k(\bar{u}_{t,r})$.
   - Since commutators in $H_B(K)$ are central, (v) states $\sum_{r=1}^{m_t} \overline{B}(\alpha_k \bar{u}_{t,r}, \bar{v}_{t,r}) = 0$ for all $t$, meaning $\alpha_k \otimes \mathrm{id}_{\overline{V}}$ preserves $\ker(\beta)$. Hence $\alpha_k \otimes \mathrm{id}_{\overline{V}}$ descends to a unique $\gamma_k \in \mathrm{End}_K(\overline{W})$ satisfying $\gamma_k \overline{B}(\bar{u}, \bar{v}) = \overline{B}(\alpha_k \bar{u}, \bar{v}) = \overline{B}(\bar{u}, \beta_k \bar{v})$. Thus $c_k := (\alpha_k, \beta_k, \gamma_k) \in C$.

   Translate the four atomic ring equations as follows (quantified over all $1 \le i \le \bar{p}$, $1 \le j \le \bar{q}$):
   - $x_k = 1 \;\rightsquigarrow\; [X_{k,i}, B_j] = [A_i, B_j]$;
   - $x_k = c \;\rightsquigarrow\; [X_{k,i}, B_j] = C_{c,i,j}$;
   - $x_k + x_\ell = x_r \;\rightsquigarrow\; [X_{k,i}, B_j] \cdot [X_{\ell,i}, B_j] = [X_{r,i}, B_j]$;
   - $x_k \cdot x_\ell = x_r \;\rightsquigarrow\; [X_{r,i}, B_j] = [X_{\ell,i}, Y_{k,j}]$.

   In the multiplication equation, $[X_{\ell,i}, Y_{k,j}] = (0, 0, \overline{B}(\alpha_\ell \bar{e}_i, \beta_k \bar{f}_j)) = (0, 0, \overline{B}(\alpha_k \alpha_\ell \bar{e}_i, \bar{f}_j))$; by $\operatorname{Rad}_L(\overline{B}) = 0$ and Lemma 1.1(1), this holds for all $i, j$ iff $\alpha_r = \alpha_k \alpha_\ell$, i.e., $c_r = c_k c_\ell$. Completeness is immediate by choosing $X_{k,i} = (\text{lift of }\alpha_k(\bar{e}_i), 0, 0)$, $Y_{k,j} = (0, \text{lift of }\beta_k(\bar{f}_j), 0)$, and $X_{k,t,r} = (\text{lift of }\alpha_k(\bar{u}_{t,r}), 0, 0)$.

   For $\mathfrak{g}_B(K)$, replace group commutators by Lie brackets, $1$ by $0$, and central products by central sums. For $\mathfrak{n}_B(K)$, replace $[X, B_j]$ by $X \cdot B_j$, $[A_i, Y]$ by $A_i \cdot Y$, and $[X_{\ell,i}, Y_{k,j}]$ by $X_{\ell,i} \cdot Y_{k,j}$ (conditions (i)–(ii) are unnecessary).

2. Immediate from (1) and the Retraction Principle (Lemma 1.1(2)) applied to $K \hookrightarrow C \to K$.

3. Choosing complements $U = \overline{U} \oplus \operatorname{Rad}_L(B)$, $V = \overline{V} \oplus \operatorname{Rad}_R(B)$, $W = \overline{W} \oplus W'$ yields a direct product decomposition $H_B(K) \cong H_{\overline{B}}(K) \times \operatorname{Rad}_L(B) \times \operatorname{Rad}_R(B) \times W'$. On the abelian radical factor, equations with finitely many constants reduce to linear systems over the prime subfield (decidable once the linear dependencies among the constants are fixed). On $H_{\overline{B}}(K)$, the idempotent decomposition $1_C = \sum_{i=1}^s e_i$ splits $\overline{U} = \bigoplus \overline{U}_i$, $\overline{V} = \bigoplus \overline{V}_i$, $\overline{W} = \bigoplus \overline{W}_i$ and $H_{\overline{B}}(K) \cong \prod_{i=1}^s H_{\overline{B}_i}(K)$ where each $\overline{B}_i$ is $L_i$-bilinear. When $E_i/K$ is separable, Cohen's structure theorem embeds $E_i \hookrightarrow L_i$ as a $K$-subalgebra splitting $L_i \twoheadrightarrow E_i$. Hence $\overline{B}_i$ is $E_i$-bilinear, giving $\mathrm{Eq}(H_{\overline{B}_i}(K); \text{const}) \le_m \mathrm{H10}(E_i; \text{const}) \le_m \mathrm{H10}(L_i; \text{const})$ (the last by Lemma 1.1(2)). Combined with (1), $\mathrm{Eq}(H_B(K); \text{const}) \equiv_m \mathrm{H10}(C; \text{const}) \equiv_m \bigoplus_{i=1}^s \mathrm{H10}(E_i; \text{const})$. $\square$

---

### Proposition 1.3 (Sharpness of the Centroid Obstruction over Fields) [`PROVED-MOD-CITED`]
Let $B_{\mathbb{Z}[i]} \colon \mathbb{Z}^2 \times \mathbb{Z}^2 \to \mathbb{Z}^2$ be the multiplication of $\mathbb{Z}[i]$: $B_{\mathbb{Z}[i]}((u_1, u_2), (v_1, v_2)) = (u_1 v_1 - u_2 v_2,\, u_1 v_2 + u_2 v_1)$. Then for every commutative unital ring $R$, $H_{B_{\mathbb{Z}[i]}}(R) \cong H_3(R[i])$. Moreover, there exists a computable algebraic PRC field $K$ of characteristic $0$ such that:
- $\mathrm{H10}(K)$ is **$\Sigma^0_1$-complete**, while
- $\mathrm{Eq}(H_{B_{\mathbb{Z}[i]}}(K); \text{const}) \equiv_m \mathrm{H10}(K(i); \text{const})$ is **decidable** (for any finite tuple of constants in $H_{B_{\mathbb{Z}[i]}}(K)$).

Hence the condition that $\mathcal{C}_K(\overline{B})$ admits a $K$-algebra homomorphism to $K$ in Theorem 1.2(2) cannot be dropped.

**Proof.**
By Paper 6 (`C:t:psc`), there exists a computable algebraic PRC field $K$ of characteristic $0$ with decidable root set $\mathrm{Root}(K)$ and $\Sigma^0_1$-complete $\mathrm{H10}(K)$. Necessarily $-1 \notin (K^\times)^2$ (otherwise $K$ would be formally non-real, hence PAC, making $\mathrm{H10}(K)$ decidable as shown below). By Prestel's theorem on PRC fields, $L := K(i)$ is a **PAC** field of characteristic $0$. Since $L/K$ is finite separable and $\mathrm{Root}(K)$ is decidable, $\mathrm{Root}(L)$ is decidable, so $L[x]$ admits a splitting algorithm.

We verify directly that $\mathrm{H10}(L; \mathbf{c})$ is decidable for any finite $\mathbf{c} \subset L$. Given an affine algebraic set $V \subseteq \mathbb{A}^n$ over $L$:
1. Using the splitting algorithm over $L$ (Seidenberg's effective elimination in characteristic $0$), compute the $L$-irreducible components $V_1, \dots, V_m$ of $V$ and test whether each $V_j$ is geometrically irreducible (irreducible over $\overline{L}$).
2. If some $V_j$ is geometrically irreducible, then $V_j(L) \ne \emptyset$ because $L$ is PAC, so $V(L) \ne \emptyset$.
3. Otherwise, every $V_j$ splits over $\overline{L}$ into $d_j \ge 2$ conjugate irreducible components permuted transitively by $\mathrm{Gal}(\overline{L}/L)$. Any $L$-rational point of $V_j$ must lie on all conjugates simultaneously, hence lies in the singular locus $\mathrm{Sing}(V_j)$. Since $\operatorname{char}(L) = 0$, $\dim \mathrm{Sing}(V_j) < \dim V_j$; replace $V$ by $\bigcup_j \mathrm{Sing}(V_j)$ and recurse. Termination occurs in at most $\dim V + 1$ steps.

Since $H_{B_{\mathbb{Z}[i]}}(K) \cong H_3(K(i))$, Theorem 1.2(3) (or Theorem 4.1 of Paper 6's nilpotent transfer) gives $\mathrm{Eq}(H_{B_{\mathbb{Z}[i]}}(K); \text{const}) \equiv_m \mathrm{H10}(K(i); \text{const})$, which is decidable. $\square$

---

### 1.3. Classification over $\mathbb{Z}$ and Uniform Classification over Arbitrary Commutative Unital Rings $R$

Over $\mathbb{Z}$, the centroid obstruction vanishes because every number field order has undecidable $\mathrm{H10}$, whereas over **arbitrary** commutative unital rings $R$, two exact obstructions appear: (i) **mod-$p$ collapse** ($\gcd(\text{entries of } B) > 1$), and (ii) **centroid extension** ($\mathcal{C}_K(\overline{B_K})$ having no retraction to $K$).

### Theorem 1.4 (Complete Classification over $\mathbb{Z}$) [`PROVED-MOD-CITED`]
Let $B \colon \mathbb{Z}^p \times \mathbb{Z}^q \to \mathbb{Z}^r$ be an integral bilinear map.
1. If $B = 0$, then $H_B(\mathbb{Z}) \cong \mathbb{Z}^{p+q+r}$ is abelian and $\mathrm{Eq}(H_B(\mathbb{Z}); \text{const})$ is decidable.
2. If $B \ne 0$, let $\overline{U} = \mathbb{Z}^p / \operatorname{Rad}_L(B)$, $\overline{V} = \mathbb{Z}^q / \operatorname{Rad}_R(B)$, and $\overline{W}_0 = \operatorname{im}(\overline{U} \otimes_{\mathbb{Z}} \overline{V} \to \mathbb{Z}^r)$, and let $C_{\mathbb{Z}} = \mathcal{C}_{\mathbb{Z}}(\overline{B} \colon \overline{U} \times \overline{V} \to \overline{W}_0)$ be the integral centroid (a commutative unital ring, finitely generated and free of rank $\ge 1$ as a $\mathbb{Z}$-module). Then there is a finite constant set $\mathbf{G}_B \subset H_B(\mathbb{Z})$ such that
   $$\mathrm{H10}(C_{\mathbb{Z}}) \;\le_m\; \mathrm{Eq}(H_B(\mathbb{Z}); \mathbf{G}_B) \;\le_m\; \mathrm{H10}(\mathbb{Z}).$$
   - **(`PROVED`)** Whenever $C_{\mathbb{Z}} \otimes_{\mathbb{Z}} \mathbb{Q}$ admits a $\mathbb{Q}$-algebra homomorphism to $\mathbb{Q}$ (equivalently, $C_{\mathbb{Z}}$ admits a ring homomorphism to $\mathbb{Z}$), $\mathrm{Eq}(H_B(\mathbb{Z}); \mathbf{G}_B) \equiv_m \mathrm{H10}(\mathbb{Z})$ completely elementarily via Lemma 1.1(2).
   - **(`PROVED-MOD-CITED`)** For **every** nonzero $B \colon \mathbb{Z}^p \times \mathbb{Z}^q \to \mathbb{Z}^r$, $\mathrm{Eq}(H_B(\mathbb{Z}); \mathbf{G}_B) \equiv_m \mathrm{H10}(\mathbb{Z})$ (modulo the Koymans–Pagano / Alpöge–Bhargava–Ho–Shnidman theorem that $\mathrm{H10}(C)$ is $\Sigma^0_1$-complete for every infinite finitely generated commutative ring $C$ of characteristic $0$).

The identical statement holds for $\mathfrak{g}_B(\mathbb{Z})$ and $\mathfrak{n}_B(\mathbb{Z})$.

**Proof.**
If $B = 0$, equations in $\mathbb{Z}^{p+q+r}$ are $\mathbb{Z}$-linear systems, decidable via Smith Normal Form.
If $B \ne 0$, since $\mathbb{Z}^p / \operatorname{Rad}_L(B)$ and $\mathbb{Z}^q / \operatorname{Rad}_R(B)$ are torsion-free finitely generated abelian groups, $\overline{U}, \overline{V}, \overline{W}_0$ and $\ker(\overline{U} \otimes_{\mathbb{Z}} \overline{V} \to \overline{W}_0)$ are all free finite-rank $\mathbb{Z}$-modules. Choosing $\mathbb{Z}$-bases of $\overline{U}, \overline{V}$, and $\ker(\overline{U} \otimes_{\mathbb{Z}} \overline{V} \to \overline{W}_0)$, the exact proof of Theorem 1.2(1) applies verbatim over $\mathbb{Z}$ and yields $\mathrm{H10}(C_{\mathbb{Z}}) \le_m \mathrm{Eq}(H_B(\mathbb{Z}); \mathbf{G}_B) \le_m \mathrm{H10}(\mathbb{Z})$. Since $1 \in C_{\mathbb{Z}}$ and $\overline{B} \ne 0$, $C_{\mathbb{Z}}$ is an infinite finitely generated commutative ring of characteristic $0$ (free of rank $\ge 1$ over $\mathbb{Z}$). If $C_{\mathbb{Z}} \otimes_{\mathbb{Z}} \mathbb{Q} \to \mathbb{Q}$ exists, the image of $C_{\mathbb{Z}}$ is a finitely generated $\mathbb{Z}$-submodule of $\mathbb{Q}$ containing $1$, hence equals $\mathbb{Z}$, giving a retraction $C_{\mathbb{Z}} \to \mathbb{Z}$ and $\mathrm{H10}(\mathbb{Z}) \le_m \mathrm{H10}(C_{\mathbb{Z}})$ by Lemma 1.1(2). In general, $\mathrm{H10}(C_{\mathbb{Z}})$ is $\Sigma^0_1$-complete by Koymans–Pagano (2024) / Alpöge–Bhargava–Ho–Shnidman (2025). $\square$

---

### Theorem 1.5 (Universal Centroid Rigidity and Split-Factor Transfer over All Rings $R$) [`PROVED`]
Let $B \colon \mathbb{Z}^p \times \mathbb{Z}^q \to \mathbb{Z}^r$ be an integral bilinear map.
1. **(Necessary Conditions for Uniform Transfer)** If $\mathrm{Eq}(H_B(R); \text{const}) \equiv_m \mathrm{H10}(R; \mathbf{c})$ holds for every commutative unital ring $R$, then:
   - *(Mod-$p$ nonvanishing)* $\gcd(\text{all entries of } B) = 1$ (equivalently, $B_{\mathbb{F}_p} \ne 0$ for every prime $p$; otherwise for $p \mid \gcd(B)$, $H_B(\mathbb{F}_p[t])$ is abelian with decidable equation problem while $\mathrm{H10}(\mathbb{F}_p[t]; t)$ is undecidable by Denef–Pheidas);
   - *(No PRC-separating centroid)* $B$ cannot have $\mathcal{C}_K(\overline{B_K}) \cong K(i)$ over the PRC field $K$ of Proposition 1.3 (more generally, over every field $K$, $\mathcal{C}_K(\overline{B_K})$ cannot be a product of proper separable extensions whose $\mathrm{H10}$ is strictly easier than $\mathrm{H10}(K)$).
2. **(Universal Centroid Rigidity — Sufficient Criterion I)** Suppose that for every prime $p$, the mod-$p$ reduction $B_{\mathbb{F}_p} \colon \mathbb{F}_p^p \times \mathbb{F}_p^q \to \mathbb{F}_p^r$ is concise and has trivial centroid $\mathcal{C}_{\mathbb{F}_p}(B_{\mathbb{F}_p}) = \mathbb{F}_p$ (or more generally, $\dim_{\mathbb{F}_p} \mathcal{C}_{\mathbb{F}_p}(B_{\mathbb{F}_p})$ is constant across all primes $p$ and $\mathcal{C}_{\mathbb{Z}}(B)$ admits a ring homomorphism to $\mathbb{Z}$). Then there is a fixed finite constant set $\mathbf{G}_B \subset H_B(\mathbb{Z})$ such that for **every** commutative unital ring $R$ and every finite tuple $\mathbf{c} \in R^m$,
   $$\mathrm{H10}(R; \mathbf{c}) \;\equiv_m\; \mathrm{Eq}(H_B(R); \mathbf{G}_B, \mathbf{C}) \;\equiv_m\; \mathrm{Eq}_{\mathrm{Lie}}(\mathfrak{g}_B(R); \mathbf{G}_B, \mathbf{C}) \;\equiv_m\; \mathrm{Eq}_{\mathrm{Assoc}}(\mathfrak{n}_B(R); \mathbf{G}_B, \mathbf{C})$$
   via **uniform, polynomial-time, ring-independent** many-one reductions.
3. **(Direct Split-Factor Criterion — Sufficient Criterion II, allowing mod-$p$ radicals)** Suppose there exist $u_0 \in \mathbb{Z}^p$, $v_0 \in \mathbb{Z}^q$, and finite sets $S \subseteq \mathbb{Z}^q$, $T \subseteq \mathbb{Z}^p$ such that:
   - $w_0 := B(u_0, v_0) \in \mathbb{Z}^r$ is **primitive** (i.e. $\exists \lambda \in (\mathbb{Z}^r)^*$ with $\lambda(w_0) = 1$),
   - $B(u_0, S) = 0$ and $B(T, v_0) = 0$, and
   - for every commutative unital ring $R$, letting $U_0(R) = \{u \in R^p : B_R(u, S) = 0\}$ and $V_0(R) = \{v \in R^q : B_R(T, v) = 0\}$, one has $B_R(u, v) = \lambda(B_R(u, v_0)) \lambda(B_R(u_0, v))\, w_0$ for all $u \in U_0(R), v \in V_0(R)$.
   Then the same uniform, polynomial-time, ring-independent equivalence $\mathrm{H10}(R; \mathbf{c}) \equiv_m \mathrm{Eq}(H_B(R); \mathbf{G}_B, \mathbf{C})$ (and for $\mathfrak{g}_B(R), \mathfrak{n}_B(R)$) holds over **every** commutative unital ring $R$.

**Proof.**
1. Immediate from the observation that $B_{\mathbb{F}_p} = 0 \implies H_B(\mathbb{F}_p[t])$ is an abelian group of exponent $p$ (so equations with finitely many constants are $\mathbb{F}_p$-linear systems, hence decidable), together with Proposition 1.3.

2. Let $\Phi_L \colon \mathbb{Z}^p \to \mathrm{Hom}_{\mathbb{Z}}(\mathbb{Z}^q, \mathbb{Z}^r)$ and $\Phi_R \colon \mathbb{Z}^q \to \mathrm{Hom}_{\mathbb{Z}}(\mathbb{Z}^p, \mathbb{Z}^r)$ be the left and right adjoints of $B$, and let $\beta \colon \mathbb{Z}^p \otimes \mathbb{Z}^q \to \mathbb{Z}^r$ be its linearization.
   - Since $\ker(\Phi_L \otimes \mathbb{F}_p) = \operatorname{Rad}_L(B_{\mathbb{F}_p}) = 0$ for every prime $p$, the Smith Normal Form of $\Phi_L$ over $\mathbb{Z}$ has full column rank with all invariant factors equal to $1$. Thus $\Phi_L$ is a split injection over $\mathbb{Z}$, hence $\Phi_L \otimes R$ is injective for every commutative unital ring $R$, i.e., $\operatorname{Rad}_L(B_R) = 0$. Symmetrically $\operatorname{Rad}_R(B_R) = 0$.
   - Since $\operatorname{coker}(\beta) \otimes \mathbb{F}_p = 0$ for every prime $p$ and $\operatorname{coker}(\beta)$ is finitely generated, $\operatorname{coker}(\beta) = 0$. Thus $0 \to \ker(\beta) \to \mathbb{Z}^p \otimes \mathbb{Z}^q \to \mathbb{Z}^r \to 0$ is a split short exact sequence of free $\mathbb{Z}$-modules, so $\ker(\beta_R) = \ker(\beta) \otimes_{\mathbb{Z}} R$ for every commutative unital ring $R$.
   - Fix a $\mathbb{Z}$-basis $z_1, \dots, z_s$ of $\ker(\beta)$ and write $z_t = \sum_{r=1}^{m_t} u_{t,r} \otimes v_{t,r}$. For every ring $R$, $\mathcal{C}_R(B_R)$ is the solution set in $R^{p^2 + q^2}$ of the fixed homogeneous $\mathbb{Z}$-linear system $M \mathbf{x} = 0$ encoding $B(\alpha e_i, f_j) = B(e_i, \beta f_j)$ and $\sum_r B(\alpha u_{t,r}, v_{t,r}) = 0$.
   - Let $L = \mathcal{C}_{\mathbb{Z}}(B) = \ker_{\mathbb{Z}}(M)$. Since $L$ is saturated in $\mathbb{Z}^{p^2+q^2}$, $Q := \mathbb{Z}^{p^2+q^2}/L$ is free, and $M$ induces an injection $\overline{M} \colon Q \to \mathbb{Z}^N$. By hypothesis, $\dim_{\mathbb{F}_p} \ker(M \otimes \mathbb{F}_p) = \operatorname{rank}_{\mathbb{Z}}(L)$ for every prime $p$, so $\ker(\overline{M} \otimes \mathbb{F}_p) = 0$ for every prime $p$. By Smith Normal Form over $\mathbb{Z}$, $\overline{M}$ is a split injection over $\mathbb{Z}$, whence $\ker(\overline{M} \otimes R) = 0$ for every commutative unital ring $R$. Therefore
     $$\mathcal{C}_R(B_R) = \mathcal{C}_{\mathbb{Z}}(B) \otimes_{\mathbb{Z}} R$$
     for **every** commutative unital ring $R$.
   - The fixed system $\Phi$ of Theorem 1.2(1) (with constants in $H_B(\mathbb{Z})$) therefore interprets $\mathcal{C}_R(B_R)$ uniformly over every $R$. If $\mathcal{C}_{\mathbb{Z}}(B) \to \mathbb{Z}$ is a ring homomorphism, tensoring with $R$ yields a retraction $\mathcal{C}_R(B_R) \to R$, and Lemma 1.1(2) completes the proof.

3. Take constants $A_0 = (u_0, 0, 0)$, $B_0 = (0, v_0, 0)$, $A_t = (t, 0, 0)$ ($t \in T$), $B_s = (0, s, 0)$ ($s \in S$), $A'_i = (e_i, 0, 0)$ ($1 \le i \le p$), $B'_j = (0, f_j, 0)$ ($1 \le j \le q$), and $C_i = (0, 0, c_i w_0)$.
   For each ring variable $x_k$, introduce $X_k \in H_B(R)$ satisfying $[X_k, A'_i] = 1$ ($\forall i$, forcing $v_k \in \operatorname{Rad}_R(B_R)$) and $[X_k, B_s] = 1$ ($\forall s \in S$, forcing $u_k \in U_0(R)$). Set $a_k := \lambda(B_R(u_k, v_0)) \in R$; then $[X_k, B_0] = (0, 0, a_k w_0)$ (since $B_R(u_k, v_0) = \lambda(B_R(u_k, v_0))\lambda(w_0) w_0 = a_k w_0$). Because $\lambda(w_0) = 1$, $a w_0 = a' w_0 \iff a = a'$ in **every** commutative unital ring $R$.
   For $x_k x_\ell = x_r$, introduce $Y_\ell \in H_B(R)$ with $[Y_\ell, B'_j] = 1$ ($\forall j$, forcing $u'_\ell \in \operatorname{Rad}_L(B_R)$) and $[A_t, Y_\ell] = 1$ ($\forall t \in T$, forcing $v'_\ell \in V_0(R)$), and impose $[A_0, Y_\ell] = [X_\ell, B_0]$ and $[X_k, Y_\ell] = [X_r, B_0]$. Letting $b_\ell = \lambda(B_R(u_0, v'_\ell))$, we have $[A_0, Y_\ell] = (0, 0, b_\ell w_0)$ and $[X_k, Y_\ell] = (0, 0, a_k b_\ell w_0)$, forcing $b_\ell = a_\ell$ and $a_k a_\ell = a_r$. Completeness holds via $X_k = (a_k u_0, 0, 0)$ and $Y_\ell = (0, a_\ell v_0, 0)$. $\square$

---

### Corollary 1.6 (Higher Heisenberg Groups $H_{2n+1}(R)$ and Free $2$-Step Nilpotent Groups $N_{2,m}(R)$) [`PROVED`]
For **every** commutative unital ring $R$ and every finite tuple $\mathbf{c} \in R^m$:
1. For every $n \ge 1$, the $(2n+1)$-dimensional Heisenberg group $H_{2n+1}(R)$ (associated to $B(u,v) = \sum_{i=1}^n u_i v_i$) satisfies $\mathrm{H10}(R; \mathbf{c}) \equiv_m \mathrm{Eq}(H_{2n+1}(R); \mathbf{G}, \mathbf{C})$ uniformly in $R$ (and likewise for $\mathfrak{h}_{2n+1}(R)$ and $\mathfrak{n}_{2n+1}(R)$).
2. For every $m \ge 2$, the free $2$-step nilpotent group $N_{2,m}(R) = R^m \times \bigwedge^2 R^m$ with $(u, w)(u', w') = (u + u',\, w + w' + \sum_{1 \le i < j \le m} u_i u'_j (e_i \wedge e_j))$ (and commutator $[(u,w), (u',w')] = (0, u \wedge u')$) satisfies
   $$\mathrm{H10}(R; \mathbf{c}) \;\equiv_m\; \mathrm{Eq}(N_{2,m}(R); A_1, A_2, \mathbf{C}) \;\equiv_m\; \mathrm{Eq}_{\mathrm{Lie}}(\mathfrak{f}_{2,m}(R); e_1, e_2, \mathbf{C})$$
   uniformly in $R$, using **only two** non-central constants $A_1 = (e_1, 0)$, $A_2 = (e_2, 0)$ and central constants $C_i = (0, c_i(e_1 \wedge e_2))$.

**Proof.**
1. Immediate from Theorem 1.5(3) with $u_0 = e_1, v_0 = f_1, S = \{f_2, \dots, f_n\}, T = \{e_2, \dots, e_n\}$ (and also from Theorem 1.5(2), since $\dim W = 1 \implies \mathcal{C}_{\mathbb{F}_p}(B_{\mathbb{F}_p}) = \mathbb{F}_p$ for every prime $p$).
2. For any $X = (u, w) \in N_{2,m}(R)$, $[X, A_1] = (0, u \wedge e_1) = (0, -\sum_{j=2}^m u_j (e_1 \wedge e_j))$, so $[X, A_1] = 1 \iff u_2 = \dots = u_m = 0 \iff u = u_1 e_1$. Symmetrically, $[Y, A_2] = 1 \iff v = v_2 e_2$. Then $[X, A_2] = (0, u_1(e_1 \wedge e_2))$, $[A_1, Y] = (0, v_2(e_1 \wedge e_2))$, and $[X, Y] = (0, u_1 v_2 (e_1 \wedge e_2))$. The Heisenberg encoding translates every atomic ring equation directly into $N_{2,m}(R)$ (and identically into the free $2$-step nilpotent Lie ring $\mathfrak{f}_{2,m}(R)$). $\square$

---

## 2. Universal Equation Transfer for Classical Matrix Groups

Throughout this section, $e_{ij}$ denotes the $(i,j)$-matrix unit and $E_{ij}(t) = I_n + t e_{ij}$ ($i \ne j$) denotes the elementary transvection.

### Theorem 2.1 (Universal Equation Transfer for $U_n(R)$, $\mathrm{SL}_n(R)$, and $\mathrm{GL}_n(R)$, $n \ge 3$) [`PROVED`]
Fix $n \ge 3$. Let $\mathbf{E}_n \subset U_n(\mathbb{Z}) \le \mathrm{SL}_n(\mathbb{Z}) \le \mathrm{GL}_n(\mathbb{Z})$ be the finite set of elementary transvections
$$\mathbf{E}_n = \{E_{1k}(1) : 2 \le k \le n\} \cup \{E_{kn}(1) : 2 \le k \le n-1\}.$$
For **every** commutative unital ring $R$ (including $\operatorname{char}(R) = 2$ and arbitrary zero divisors/nilpotents) and **every** finite tuple $\mathbf{c} = (c_1, \dots, c_m) \in R^m$, setting $C_i = E_{1n}(c_i)$,
$$\mathrm{H10}(R; \mathbf{c}) \;\equiv_m\; \mathrm{Eq}(U_n(R); \mathbf{E}_n, \mathbf{C}) \;\equiv_m\; \mathrm{Eq}(\mathrm{SL}_n(R); \mathbf{E}_n, \mathbf{C}) \;\equiv_m\; \mathrm{Eq}(\mathrm{GL}_n(R); \mathbf{E}_n, \mathbf{C})$$
via **uniform, polynomial-time, ring-independent** many-one reductions.

**Proof.**
**Reverse reductions ($\mathrm{Eq} \le_m \mathrm{H10}$):** Represent each group variable $M$ by an $n \times n$ matrix of ring variables $(m_{ij})$ (upper unitriangular for $U_n(R)$; together with $\det(M) = 1$ for $\mathrm{SL}_n(R)$; together with an auxiliary matrix $N$ satisfying $MN = I_n$ for $\mathrm{GL}_n(R)$). Introducing auxiliary matrices for subwords of each group word equation yields a polynomial-size equivalent system of polynomial equations over $\mathbb{Z}[\mathbf{c}]$.

**Forward reductions ($\mathrm{H10} \le_m \mathrm{Eq}$):** We give a single uniform encoding that works simultaneously in $G(R) \in \{U_n(R), \mathrm{SL}_n(R), \mathrm{GL}_n(R)\}$.

*Step 1 (Centralizer computation in $\mathrm{GL}_n(R)$).* For any $X = (x_{ij}) \in M_n(R)$ and $a \ne b$,
$$(X E_{ab}(1) - E_{ab}(1) X)_{ij} = \delta_{jb} x_{ia} - \delta_{ia} x_{bj},$$
which vanishes for all $i, j$ iff $x_{ia} = 0$ ($i \ne a$), $x_{bj} = 0$ ($j \ne b$), and $x_{aa} = x_{bb}$.
Imposing $[X, E_{1k}(1)] = I_n$ for all $2 \le k \le n$ therefore forces:
- $x_{i1} = 0$ for all $i \ne 1$,
- $x_{kj} = 0$ for all $2 \le k \le n$ and $j \ne k$, and
- $x_{11} = x_{22} = \dots = x_{nn} =: \lambda$.

Since $X \in \mathrm{GL}_n(R)$, $\det X = \lambda^n \in R^\times$, so $\lambda \in R^\times$, and $X = \lambda I_n + \sum_{j=2}^n x_{1j} e_{1j}$.
Now impose $[X, E_{kn}(1)] = I_n$ for all $3 \le k \le n-1$ (vacuous if $n = 3$). For $X = \lambda I_n + \sum_{j=2}^n x_{1j} e_{1j}$, $X E_{kn}(1) - E_{kn}(1) X = x_{1k} e_{1n}$, forcing $x_{13} = \dots = x_{1,n-1} = 0$. Setting $a = \lambda^{-1} x_{12}$ and $z = \lambda^{-1} x_{1n}$, we obtain:
$$\mathcal{X}(R) := C_{G(R)}\bigl(\{E_{1k}(1)\}_{k=2}^n \cup \{E_{kn}(1)\}_{k=3}^{n-1}\bigr) = \bigl\{(\lambda I_n) E_{12}(a) E_{1n}(z) \in G(R) : \lambda \in R^\times,\; a, z \in R\bigr\}.$$
Symmetrically, imposing $[Y, E_{kn}(1)] = I_n$ for all $1 \le k \le n-1$ and $[Y, E_{1k}(1)] = I_n$ for all $3 \le k \le n-1$ yields:
$$\mathcal{Y}(R) := C_{G(R)}\bigl(\{E_{kn}(1)\}_{k=1}^{n-1} \cup \{E_{1k}(1)\}_{k=3}^{n-1}\bigr) = \bigl\{(\mu I_n) E_{2n}(b) E_{1n}(w) \in G(R) : \mu \in R^\times,\; b, w \in R\bigr\}.$$
(For $G(R) = U_n(R)$, $\lambda = \mu = 1$ automatically; for $G(R) = \mathrm{SL}_n(R)$, $\lambda^n = \mu^n = 1$.)

*Step 2 (Heisenberg commutator relations).* Because scalar matrices $\lambda I_n, \mu I_n$ are central in $\mathrm{GL}_n(R)$ and $E_{1n}(z)$ commutes with $E_{12}(a)$ and $E_{2n}(b)$, for every $X = (\lambda I_n) E_{12}(a) E_{1n}(z) \in \mathcal{X}(R)$ and $Y = (\mu I_n) E_{2n}(b) E_{1n}(w) \in \mathcal{Y}(R)$:
$$[X, E_{2n}(1)] = E_{1n}(a), \qquad [E_{12}(1), Y] = E_{1n}(b), \qquad [X, Y] = E_{1n}(ab).$$

*Step 3 (Translation of atomic equations).* Represent each ring variable $x_k$ by $X_k \in \mathcal{X}(R)$ (encoding $a_k \in R$), and translate any finite atomic system $\mathcal{S}$ over $\mathbb{Z}[\mathbf{c}]$ by:
- $x_k = 1 \;\rightsquigarrow\; [X_k, E_{2n}(1)] = E_{1n}(1)$;
- $x_k = c_i \;\rightsquigarrow\; [X_k, E_{2n}(1)] = C_i$;
- $x_k + x_\ell = x_r \;\rightsquigarrow\; [X_k, E_{2n}(1)] \cdot [X_\ell, E_{2n}(1)] = [X_r, E_{2n}(1)]$;
- $x_k \cdot x_\ell = x_r \;\rightsquigarrow\; \exists Y_\ell \in \mathcal{Y}(R) : [E_{12}(1), Y_\ell] = [X_\ell, E_{2n}(1)] \;\wedge\; [X_k, Y_\ell] = [X_r, E_{2n}(1)]$.

Soundness is immediate since $E_{1n}(r) = E_{1n}(r') \iff r = r'$ in $M_n(R)$. Completeness holds via $X_k = E_{12}(a_k) \in U_n(R)$ and $Y_\ell = E_{2n}(a_\ell) \in U_n(R)$. $\square$

*(Remark: The identical proof holds for $\mathrm{PSL}_n(R)$ and $\mathrm{PGL}_n(R)$ ($n \ge 3$) over every **reduced** commutative unital ring $R$: if $X E_{ab}(1) X^{-1} = \gamma E_{ab}(1)$, then $X e_{ab} X^{-1} = (\gamma - 1)I_n + \gamma e_{ab}$; squaring both sides yields $(\gamma - 1)^2 I_n + 2\gamma(\gamma - 1) e_{ab} = 0$, forcing $(\gamma - 1)^2 = 0$, hence $\gamma = 1$ when $R$ is reduced.)*

---

### Theorem 2.2 (Universal Equation Transfer for Symplectic Groups $\mathrm{Sp}_{2n}(R)$, $n \ge 2$) [`PROVED`]
Fix $n \ge 2$, and let $\mathrm{Sp}_{2n}(R) = \{M \in M_{2n}(R) : M^T J M = J\}$ where $J = \begin{pmatrix} 0 & I_n \\ -I_n & 0 \end{pmatrix}$ in basis $(e_1, \dots, e_n, f_1, \dots, f_n)$. Fix the finite constant set $\mathbf{S}_n \subset \mathrm{Sp}_{2n}(\mathbb{Z})$ consisting of:
$$T_{2\varepsilon_i}(1) = \begin{pmatrix} I_n & E_{ii} \\ 0 & I_n \end{pmatrix}\ (1 \le i \le n), \qquad T_{-2\varepsilon_2}(1) = \begin{pmatrix} I_n & 0 \\ E_{22} & I_n \end{pmatrix}, \qquad V_{ij}(1) = \begin{pmatrix} I_n & E_{ij} + E_{ji} \\ 0 & I_n \end{pmatrix}\ (1 \le i < j \le n),$$
$$U_{12}(1) = \begin{pmatrix} I_n + E_{12} & 0 \\ 0 & I_n - E_{21} \end{pmatrix}, \qquad W_k = \begin{pmatrix} I_n - E_{kk} & E_{kk} \\ -E_{kk} & I_n - E_{kk} \end{pmatrix}\ (1 \le k \le n).$$
For **every** commutative unital ring $R$ (including $\operatorname{char}(R) = 2$ and arbitrary zero divisors/nilpotents) and **every** finite tuple $\mathbf{c} = (c_1, \dots, c_m) \in R^m$, setting $C_i = V_{12}(c_i)$,
$$\mathrm{H10}(R; \mathbf{c}) \;\equiv_m\; \mathrm{Eq}(\mathrm{Sp}_{2n}(R); \mathbf{S}_n, \mathbf{C})$$
via **uniform, polynomial-time, ring-independent** many-one reductions.

**Proof.**
**Reverse reduction ($\mathrm{Eq} \le_m \mathrm{H10}$):** Represent each variable by a $2n \times 2n$ matrix $M$ satisfying $M^T J M = J$ (whose inverse is the polynomial matrix $M^{-1} = -J M^T J$), and expand word equations via auxiliary matrices.

**Forward reduction ($\mathrm{H10} \le_m \mathrm{Eq}$):**
*Step 1 (Upper-right abelian radical).* Let $M = \begin{pmatrix} A & B \\ C & D \end{pmatrix} \in \mathrm{Sp}_{2n}(R)$ lie in
$$\mathcal{U}(R) := C_{\mathrm{Sp}_{2n}(R)}\bigl(\{T_{2\varepsilon_i}(1)\}_{i=1}^n \cup \{V_{ij}(1)\}_{1 \le i < j \le n}\bigr).$$
For every symmetric matrix $S_0 \in \{E_{ii}\} \cup \{E_{ij} + E_{ji}\}$, $M \begin{pmatrix} I & S_0 \\ 0 & I \end{pmatrix} = \begin{pmatrix} I & S_0 \\ 0 & I \end{pmatrix} M$ yields $C S_0 = 0$, $S_0 C = 0$, and $A S_0 = S_0 D$. Summing over $S_0 = E_{ii}$ gives $S_0 = I_n$, forcing $C = 0$ and $A = D$. Then $A$ commutes with every $E_{ii}$ (so $A = \operatorname{diag}(a_1, \dots, a_n)$) and with every $E_{ij} + E_{ji}$ (so $a_i = a_j$), giving $A = D = \lambda I_n$. Substituting into $M^T J M = J$ gives $\lambda^2 = 1$ and $B^T = B$. Thus
$$\mathcal{U}(R) = \left\{\begin{pmatrix} \lambda I_n & B \\ 0 & \lambda I_n \end{pmatrix} : \lambda^2 = 1,\; B^T = B\right\}.$$

*Step 2 (Isolation of $T_{2\varepsilon_1}(R)$ and $T_{2\varepsilon_2}(R)$ in all characteristics).* For $M = \begin{pmatrix} \lambda I_n & B \\ 0 & \lambda I_n \end{pmatrix} \in \mathcal{U}(R)$ and $1 \le k \le n$, the Weyl element $W_k$ sends $e_k \mapsto -f_k$, $f_k \mapsto e_k$, and fixes $e_j, f_j$ ($j \ne k$). Evaluating $M W_k = W_k M$ on $e_k$ gives $-\lambda f_k - \sum_{i=1}^n b_{ik} e_i = -\lambda f_k$, forcing $b_{ik} = 0$ for all $1 \le i \le n$ (and by symmetry $b_{ki} = 0$). Hence:
$$\mathcal{Z}_1(R) := \{M \in \mathcal{U}(R) : [M, W_k] = I_{2n}\ \forall k \ne 1\} = \bigl\{(\lambda I_{2n}) T_{2\varepsilon_1}(z) : \lambda^2 = 1,\; z \in R\bigr\},$$
$$\mathcal{Y}_2(R) := \{M \in \mathcal{U}(R) : [M, W_k] = I_{2n}\ \forall k \ne 2\} = \bigl\{(\mu I_{2n}) T_{2\varepsilon_2}(y) : \mu^2 = 1,\; y \in R\bigr\}.$$

*Step 3 (Isolation of $U_{12}(R)$ modulo central and $T_{2\varepsilon_1}(R)$ factors).* Let $X = \begin{pmatrix} A & B \\ C & D \end{pmatrix} \in \mathrm{Sp}_{2n}(R)$ commute with $T_{2\varepsilon_1}(1)$, $T_{-2\varepsilon_2}(1)$, $U_{12}(1)$, and with $T_{2\varepsilon_k}(1), W_k$ for all $3 \le k \le n$.
- For each $k \ge 3$, $[X, T_{2\varepsilon_k}(1)] = I_{2n}$ forces $X(e_k) = d_{kk} e_k$, row $k$ of $C$ zero, and $d_{kj} = 0$ ($j \ne k$). Together with $[X, W_k] = I_{2n}$, this forces $X(f_k) = d_{kk} f_k$ and blocks $X$ diagonally into $\operatorname{span}(e_1, e_2, f_1, f_2) \oplus \bigoplus_{k=3}^n \operatorname{span}(e_k, f_k)$, acting as $d_{kk} I_2$ on each $k \ge 3$ summand.
- On $\operatorname{span}(e_1, e_2, f_1, f_2)$, write the restriction as $X_0 \in \mathrm{Sp}_4(R)$.
  - $[X_0, T_{2\varepsilon_1}(1)] = I_4$ forces $c_{11} = c_{12} = c_{21} = a_{21} = d_{12} = 0$ and $a_{11} = d_{11}$.
  - $[X_0, T_{-2\varepsilon_2}(1)] = I_4$ forces $b_{12} = b_{21} = b_{22} = 0$ and $a_{22} = d_{22}$.
  - $[X_0, U_{12}(1)] = I_4$ compares the $(1,2)$-entries to force $a_{11} = a_{22} =: \nu$.
  - $X_0^T J X_0 = J$ then forces $\nu^2 = 1$ and $d_{21} = -a_{12}$.
  Therefore $X_0 = (\nu I_4) U_{12}(a) T_{2\varepsilon_1}(b) T_{-2\varepsilon_2}(c)$ with $\nu^2 = 1$ and $a, b, c \in R$.

Now impose the additional positively-existential constraint $[X, T_{2\varepsilon_2}(1)] \in \mathcal{U}(R)$ (i.e. $[[X, T_{2\varepsilon_2}(1)], S] = I_{2n}$ for all $S \in \{T_{2\varepsilon_i}(1), V_{ij}(1)\}$). Since $d_{kk} I_2$ ($k \ge 3$), $\nu I_4$, and $T_{2\varepsilon_1}(b)$ all commute with $T_{2\varepsilon_2}(1)$, the action of $M := [X, T_{2\varepsilon_2}(1)]$ on $\operatorname{span}(e_1, e_2, f_1, f_2)$ equals $[U_{12}(a) T_{-2\varepsilon_2}(c), T_{2\varepsilon_2}(1)]$. Direct evaluation yields:
- $M(e_1) = e_1$ (so $A_{11}(M) = 1$),
- $M(e_2) = U_{12}(a) T_{-2\varepsilon_2}(c) T_{2\varepsilon_2}(1) T_{-2\varepsilon_2}(-c) U_{12}(-a) T_{2\varepsilon_2}(-1)(e_2) = -ac\, e_1 + (1 - c) e_2 - c^2 f_2$ (so $A_{22}(M) = 1 - c$).

Since $M \in \mathcal{U}(R)$ has upper-left block $\lambda I_n$, we obtain $1 = A_{11}(M) = A_{22}(M) = 1 - c$, forcing **$c = 0$** linearly (valid in every commutative unital ring $R$, including $\operatorname{char}(R) = 2$ and rings with nilpotents!). Define $\mathcal{X}_{12}(R)$ to be the set of all such $X$.

*Step 4 (Characteristic-free commutator law and encoding).* For any $X \in \mathcal{X}_{12}(R)$ (with parameter $a \in R$) and any $Y = (\mu I_{2n}) T_{2\varepsilon_2}(y) \in \mathcal{Y}_2(R)$:
$$[X, Y] = [U_{12}(a), T_{2\varepsilon_2}(y)] = \begin{pmatrix} I_n & y(I_n + a E_{12}) E_{22} (I_n + a E_{21}) - y E_{22} \\ 0 & I_n \end{pmatrix} = V_{12}(ay) \cdot T_{2\varepsilon_1}(a^2 y).$$
Notice that the $V_{12}(ay)$ entry has coefficient $1$ (no factor of $2$), while the unwanted quadratic term $T_{2\varepsilon_1}(a^2 y)$ lies in the central subgroup $T_{2\varepsilon_1}(R) \subseteq \mathcal{Z}_1(R)$ and is absorbed by an existentially quantified variable $Z = (\lambda I_{2n}) T_{2\varepsilon_1}(z) \in \mathcal{Z}_1(R)$. Moreover, in any equation of the form $V_{12}(r) T_{2\varepsilon_1}(s) = V_{12}(r') T_{2\varepsilon_1}(s') \cdot (\lambda I_{2n}) T_{2\varepsilon_1}(z)$, comparing diagonal blocks automatically forces $\lambda = 1$, and comparing the $(1,2)$-entry of the upper-right block forces $r = r'$.

Translate any atomic system $\mathcal{S}$ over $\mathbb{Z}[\mathbf{c}]$ using $X_k \in \mathcal{X}_{12}(R)$ (encoding $a_k \in R$):
- $x_k = 1 \;\rightsquigarrow\; [X_k, T_{2\varepsilon_2}(1)] = [U_{12}(1), T_{2\varepsilon_2}(1)]$;
- $x_k = c_i \;\rightsquigarrow\; \exists Z \in \mathcal{Z}_1(R) : [X_k, T_{2\varepsilon_2}(1)] = C_i \cdot Z$;
- $x_k + x_\ell = x_r \;\rightsquigarrow\; \exists Z \in \mathcal{Z}_1(R) : [X_k, T_{2\varepsilon_2}(1)] \cdot [X_\ell, T_{2\varepsilon_2}(1)] = [X_r, T_{2\varepsilon_2}(1)] \cdot Z$;
- $x_k \cdot x_\ell = x_r \;\rightsquigarrow\; \exists Y_\ell \in \mathcal{Y}_2(R),\, Z, Z' \in \mathcal{Z}_1(R) :$
  $$[U_{12}(1), Y_\ell] = [X_\ell, T_{2\varepsilon_2}(1)] \cdot Z \;\wedge\; [X_k, Y_\ell] = [X_r, T_{2\varepsilon_2}(1)] \cdot Z'.$$

Soundness follows immediately from Step 4. Completeness holds by setting $X_k = U_{12}(a_k)$, $Y_\ell = T_{2\varepsilon_2}(a_\ell)$, and $Z = T_{2\varepsilon_1}(\cdot)$ with the exact compensating difference in the $(1,1)$-entry. $\square$

---

### Theorem 2.3 (The Sharp $\mathrm{SL}_2$ Dichotomy: Field Universality vs. Integral Decidability) [`PROVED-MOD-CITED`]
1. **(`PROVED`)** For **every field** $K$ (including $\operatorname{char}(K) = 2$ and all finite fields) and every finite tuple $\mathbf{c} \in K^m$, there is a finite constant set $\mathbf{F}_K \subset \mathrm{SL}_2(K)$ such that
   $$\mathrm{H10}(K; \mathbf{c}) \;\equiv_m\; \mathrm{Eq}(\mathrm{SL}_2(K); \mathbf{F}_K, \mathbf{C}) \;\equiv_m\; \mathrm{Eq}(\mathrm{GL}_2(K); \mathbf{F}_K, \mathbf{C}).$$
2. **(`PROVED-MOD-CITED`)** Over $R = \mathbb{Z}$, $\mathrm{Eq}(\mathrm{SL}_2(\mathbb{Z}); \text{const})$ and $\mathrm{Eq}(\mathrm{GL}_2(\mathbb{Z}); \text{const})$ are **decidable** (for any finite tuple of constants), whereas $\mathrm{H10}(\mathbb{Z})$ is $\Sigma^0_1$-complete. Consequently, no uniform reduction $\mathrm{H10}(R) \le_m \mathrm{Eq}(\mathrm{SL}_2(R); \text{const})$ exists over all commutative unital rings $R$.

**Proof.**
2. $\mathrm{PSL}_2(\mathbb{Z}) \cong (\mathbb{Z}/2\mathbb{Z}) * (\mathbb{Z}/3\mathbb{Z})$ is virtually free, and $\mathrm{SL}_2(\mathbb{Z})$ (as well as $\mathrm{GL}_2(\mathbb{Z})$) is a finite extension of a finite-index free subgroup, hence virtually free (in particular, word-hyperbolic). By the Dahmani–Guirardel theorem (2010) on equations with constants in hyperbolic groups, $\mathrm{Eq}(\mathrm{SL}_2(\mathbb{Z}); \text{const})$ and $\mathrm{Eq}(\mathrm{GL}_2(\mathbb{Z}); \text{const})$ are decidable.

1. Reverse reductions ($\mathrm{Eq} \le_m \mathrm{H10}(K; \mathbf{c})$) are standard matrix-coordinate expansions. For the forward reduction, if $|K| \le 3$ then both problems are decidable and nontrivial (each has YES and NO instances), hence $\equiv_m$. Assume now $|K| \ge 4$, so there exists $a \in K^\times$ with $a^2 \ne 1$. Fix constants
   $$U = E_{12}(1), \qquad L = E_{21}(1), \qquad W = \begin{pmatrix} 0 & 1 \\ -1 & 0 \end{pmatrix}, \qquad D_0 = D(a) := \begin{pmatrix} a & 0 \\ 0 & a^{-1} \end{pmatrix}, \qquad C_i = E_{12}(c_i)$$
   in $\mathrm{SL}_2(K) \le \mathrm{GL}_2(K)$. Let $G \in \{\mathrm{SL}_2(K), \mathrm{GL}_2(K)\}$.
   - Direct matrix computation gives $C_G(U) = \{(\lambda I_2) E_{12}(x) \in G\}$, $C_G(L) = \{(\mu I_2) E_{21}(y) \in G\}$, and $C_G(D_0) = \{\operatorname{diag}(u_1, u_2) \in G\}$ (since $a^2 \ne 1$ forces off-diagonal entries to vanish).
   - For any $X' = (\lambda' I_2) E_{12}(x') \in C_G(U)$, the commutator $[D_0, X'] = D_0 X' D_0^{-1} (X')^{-1} = E_{12}((a^2 - 1)x')$ cancels $\lambda'$ completely. Because $a^2 - 1 \in K^\times$, the positively-existentially definable set
     $$\mathcal{X}_+(G) := \{[D_0, X'] : X' \in C_G(U)\} = \{E_{12}(x) : x \in K\}$$
     isolates the upper root subgroup with **no** scalar or sign ambiguity in any characteristic. Symmetrically,
     $$\mathcal{Y}_-(G) := \{[D_0, Y'] : Y' \in C_G(L)\} = \{E_{21}(y) : y \in K\}.$$
   - By the **Bruhat identity**, for $X = E_{12}(x) \in \mathcal{X}_+(G)$, $Y = E_{21}(y) \in \mathcal{Y}_-(G)$, and $D = \operatorname{diag}(u_1, u_2) \in C_G(D_0)$:
     $$X Y X = \begin{pmatrix} 1 + xy & x(2 + xy) \\ y & 1 + xy \end{pmatrix} = D W = \begin{pmatrix} 0 & u_1 \\ -u_2 & 0 \end{pmatrix} \iff x \in K^\times,\; y = -x^{-1},\; D = D(x).$$
   - Now translate any atomic system $\mathcal{S}$ over $\mathbb{Z}[\mathbf{c}]$ using variables $X_k = E_{12}(x_k) \in \mathcal{X}_+(G)$:
     - $x_k = 1 \;\rightsquigarrow\; X_k = U$;
     - $x_k = c_i \;\rightsquigarrow\; X_k = C_i$;
     - $x_k + x_\ell = x_r \;\rightsquigarrow\; X_k X_\ell = X_r$;
     - $x_k \cdot x_\ell = x_r$: since $|K| \ge 4 \ge 3$, every element of $K$ is a sum of two nonzero elements ($0 = 1 + (-1)$; for $x \ne 0$, pick $u_1 \in K \setminus \{0, x\}$ and set $u_2 = x - u_1 \in K^\times$). Introduce $E_{12}(u_1), E_{12}(u_2), E_{12}(v_1), E_{12}(v_2) \in \mathcal{X}_+(G)$ with $E_{12}(u_1) E_{12}(u_2) = X_k$ and $E_{12}(v_1) E_{12}(v_2) = X_\ell$, convert them via $X Y X = D W$ to $D(u_1), D(u_2), D(v_1), D(v_2) \in C_G(D_0)$, form the four products $D(w_{ij}) = D(u_i) D(v_j)$ ($i, j \in \{1, 2\}$), convert each $D(w_{ij})$ back via $X_{ij} Y_{ij} X_{ij} = D(w_{ij}) W$ to $X_{ij} = E_{12}(u_i v_j) \in \mathcal{X}_+(G)$, and impose
       $$X_{11} X_{12} X_{21} X_{22} = X_r.$$
     Equating $(1,2)$-entries yields $\sum_{i,j} u_i v_j = (u_1 + u_2)(v_1 + v_2) = x_k x_\ell = x_r$. This works uniformly in **all** characteristics (including $\operatorname{char}(K) = 2$) for both $\mathrm{SL}_2(K)$ and $\mathrm{GL}_2(K)$. $\square$

---

## 3. Transfer of the Decidability Frontier

Let $\mathcal{G}(R; \mathbf{c})$ denote the equation problem $\mathrm{Eq}(G(R); \mathbf{G}, \mathbf{C})$ for **any** of the following uniform ring-universal algebraic structures:
- $\mathrm{SL}_n(R)$, $\mathrm{GL}_n(R)$, or $U_n(R)$ for any $n \ge 3$ (Theorem 2.1);
- $\mathrm{Sp}_{2n}(R)$ for any $n \ge 2$ (Theorem 2.2);
- $N_{2,m}(R)$ or $\mathfrak{f}_{2,m}(R)$ for any $m \ge 2$ (Corollary 1.6);
- $H_B(R)$, $\mathfrak{g}_B(R)$, or $\mathfrak{n}_B(R)$ for any integral bilinear map $B \colon \mathbb{Z}^p \times \mathbb{Z}^q \to \mathbb{Z}^r$ satisfying either criterion of Theorem 1.5(2)–(3) (in particular all $H_{2n+1}(R)$, $n \ge 1$).

Because Theorems 1.5, 2.1, 2.2 and Corollary 1.6 provide **uniform, polynomial-time, ring-independent** many-one equivalences $\mathrm{H10}(R; \mathbf{c}) \equiv_m \mathcal{G}(R; \mathbf{c})$ over every commutative unital ring $R$, every decidability and undecidability theorem of Paper 6 transfers verbatim. Moreover, by Theorems 1.2(2) and 2.3(1), all **field** results below (Corollary 3.3 and the field cases of Corollary 3.4) also hold for $\mathrm{SL}_2(K)$, $\mathrm{GL}_2(K)$, and every $H_B(K)$ whose centroid admits a $K$-algebra homomorphism to $K$.

### Corollary 3.1 (Complex and Real Analytic / Topological Sandwich) [`PROVED-MOD-CITED`]
1. *(Paper 6, Theorem `D:t:sandwich`)* There is a **single computable family** of finite equation systems $\mathcal{E}_P$ over $G(\mathbb{Z}[z_1, z_2])$ (with constants from $\mathbf{G}$ and central/root constants for $z_1, z_2$) such that for **every** commutative ring $R$ with $\mathbb{Q}[z_1, z_2] \subseteq R \subseteq C(\mathbb{C}^2, \mathbb{C})$ — including $\mathcal{O}(\mathbb{C}^2)$, entire functions of finite order or exponential type, $C^\omega(\mathbb{R}^4, \mathbb{C})$, $C^\infty(\mathbb{R}^4, \mathbb{C})$, and $C^0(\mathbb{R}^4, \mathbb{C})$ — $\mathcal{E}_P$ is solvable in $G(R)$ if and only if $P \in \mathrm{H10}(\mathbb{Z})$. Hence $\mathcal{G}(R; z_1, z_2)$ is uniformly undecidable and $\Sigma^0_1$-hard across the entire sandwich.
2. *(Paper 6, Theorem `D:t:real`)* Likewise, the real analytic / smooth / continuous sandwich transfers verbatim to $\mathcal{G}(R; \mathbf{x})$ for real function rings in the scope of `D:t:real`.
3. *(Paper 6, Theorem `D:t:onevar`)* By contrast, in one complex variable, $\mathcal{G}(R; z)$ is **decidable** for $R \in \{C(\mathbb{C}, \mathbb{C}),\, C^\infty(\mathbb{C}, \mathbb{C}),\, C^\omega(\mathbb{C}, \mathbb{C})\}$.

**Proof.** Immediate from Theorems 1.5, 2.1, 2.2, Corollary 1.6, and Paper 6 (`D:t:sandwich`, `D:t:real`, `D:t:onevar`). $\square$

---

### Corollary 3.2 (Convolution and $C^*$-Algebra Sandwich for Classical Matrix and Nilpotent Groups) [`PROVED-MOD-CITED`]
*(Paper 6, Corollary `D:c:banach`)*
1. Let $A$ be any discrete abelian group of torsion-free rank $\ge 4$, choose four $\mathbb{Z}$-linearly independent elements $a_1, a_2, a_3, a_4 \in A$, and set $g_1 = \delta_{a_1} + 2\delta_{a_2}$, $g_2 = \delta_{a_3} + 2\delta_{a_4} \in \mathbb{Q}[A]$. Then for **every** convolution ring $R$ with $\mathbb{Q}[A] \subseteq R \subseteq C^*(A)$ (including $\ell^1(A)$ and $C^*(A)$), $\mathcal{G}(R; g_1, g_2)$ is **undecidable and $\Sigma^0_1$-hard**. In particular, group equations in $\mathrm{SL}_n(C^*(A))$ ($n \ge 3$), $\mathrm{Sp}_{2n}(C^*(A))$ ($n \ge 2$), and $N_{2,m}(C^*(A))$ ($m \ge 2$) are undecidable.
2. By contrast, for $A = \mathbb{Z}$, $\mathcal{G}(C^*(\mathbb{Z}); \delta_1)$ is **decidable** (in particular, equations in $\mathrm{SL}_n(C^*(\mathbb{Z}))$, $\mathrm{Sp}_{2n}(C^*(\mathbb{Z}))$, and $N_{2,m}(C^*(\mathbb{Z}))$ with $\delta_1$-constants are decidable).
3. For the unitised convolution algebras $R = \mathbb{C}\delta_0 \oplus L^1(\mathbb{R}^4)$ and $R = \mathbb{C}\delta_0 \oplus \mathcal{S}(\mathbb{R}^4)$, there exist two Schwartz functions $g_1, g_2$ such that $\mathcal{G}(R; g_1, g_2)$ is undecidable and $\Sigma^0_1$-hard.

**Proof.** Immediate from Theorems 1.5, 2.1, 2.2, Corollary 1.6, and Paper 6 (`D:c:banach`). $\square$

---

### Corollary 3.3 (Complete Field Degree Spectra and Large PRC Fields) [`PROVED-MOD-CITED`]
*(Paper 6, Theorems `C:t:spectra`, `C:t:psc`)* For any $G(K)$ in the uniform list above, as well as $\mathrm{SL}_2(K)$, $\mathrm{GL}_2(K)$, and any $H_B(K)$ whose centroid admits a $K$-algebra homomorphism to $K$, using **only** the fixed structural constants $\mathbf{G}$ (with $\mathbf{c} = \emptyset$):
1. **Arbitrary Turing degrees:** Every Turing degree $\mathbf{d}$ is realized as the Turing degree of $\mathrm{Eq}(G(K); \mathbf{G})$ for an algebraic PAC field $K$ of characteristic $0$.
2. **Computable fields:** As $K$ ranges over computable fields, the Turing degrees of $\mathrm{Eq}(G(K); \mathbf{G})$ are **exactly** the c.e. degrees (realized both by algebraic extensions of $\mathbb{F}_p$ and by algebraic PAC fields of characteristic $0$).
3. **Large PRC fields:** For every set $C$ of primes, there is a pseudo-real closed (PRC, hence large) field $K$ with computable root set $\mathrm{Root}(K)$ such that $\mathrm{Eq}(G(K); \mathbf{G}) \equiv_T C$. In particular, there exists a computable algebraic PRC field $K$ with decidable $\mathrm{Root}(K)$ and $\Sigma^0_1$-complete $\mathrm{Eq}(G(K); \mathbf{G})$.

**Proof.** Immediate from Theorems 1.2(2), 1.5, 2.1, 2.2, 2.3(1), Corollary 1.6, and Paper 6 (`C:t:spectra`, `C:t:psc`). $\square$

---

### Corollary 3.4 (Residue-Ring Sandwich and Tate-Algebra Contrast) [`PROVED-MOD-CITED`]
*(Paper 6, Theorem `C:t:residue`, Corollary `C:c:resring`, Theorem `C:t:tate`)*
1. Let $L \supseteq \mathbb{Q}$ be any field carrying a valuation with residue field $\mathbb{Q}$. For **every** commutative $\mathbb{Q}$-algebra $R$ admitting a ring homomorphism $\varphi \colon R \to L$ (not necessarily a field or a domain), $\mathrm{H10}(\mathbb{Q}) \le_m \mathcal{G}(R)$ uniformly in $R$. In particular, $\mathcal{G}(R)$ is $\Sigma^0_1$-hard (via the Bhargava–Burungale theorem that $\mathbb{Z}$ is Diophantine in $\mathbb{Q}$).
2. For $R = \mathbb{Q}((t))$, $\mathcal{G}(\mathbb{Q}((t)))$ (as well as $\mathrm{Eq}(\mathrm{SL}_2(\mathbb{Q}((t))); \mathbf{F})$) is $\Sigma^0_1$-complete (computably isomorphic to $\mathrm{H10}(\mathbb{Q})$), even though $\mathbb{Q}((t))$ is a large field in which $\mathbb{Z}$ is not Diophantine.
3. For every complete discretely valued field $K$ with uniformizer $\pi$, $\mathcal{G}(K\langle z\rangle; z, \pi)$ is undecidable over the $1$-variable Tate algebra $K\langle z\rangle$ (for $K = \mathbb{Q}_p$, $\mathcal{G}(\mathbb{Q}_p\langle z\rangle; z)$ already suffices), whereas $\mathcal{G}(C(\mathbb{Z}_p, \mathbb{Q}_p); z)$ and $\mathcal{G}(C(\mathbb{Q}_p, \mathbb{Q}_p); z)$ are **decidable**.

**Proof.** Immediate from Theorems 1.5, 2.1, 2.2, 2.3(1), Corollary 1.6, and Paper 6 (`C:t:residue`, `C:c:resring`, `C:t:tate`). $\square$

---

## 4. Open Problems and Follow-Up Targets

1. **General Split Chevalley Groups of Rank $\ge 2$ (`OPEN`):** Extend Theorems 2.1–2.2 to arbitrary split Chevalley groups $G_\Phi(R)$ of irreducible root system $\Phi$ of rank $\ge 2$ — specifically split orthogonal groups $\mathrm{SO}_{2n}(R)$ ($n \ge 3$), $\mathrm{SO}_{2n+1}(R)$ ($n \ge 3$), and exceptional types $E_6, E_7, E_8, F_4, G_2$ — uniformly over all commutative unital rings $R$, paying careful attention to structure-constant factors of $2$ (in $B_n, C_n, F_4$) and $3$ (in $G_2$).
2. **Exact Characterization of $\mathrm{Eq}(\mathrm{SL}_2(R); \text{const})$ over Non-Field Rings (`OPEN`):** Determine for which commutative unital rings $R$ (such as $\mathbb{Z}[1/p]$, $\mathcal{O}_K$ for number fields with infinitely many units, $K[t]$, or $\mathcal{O}(\mathbb{C}^2)$) $\mathrm{Eq}(\mathrm{SL}_2(R); \text{const})$ is undecidable versus decidable. (Note: over $\mathbb{Z}[1/p]$ or $\mathcal{O}_K$ with $\operatorname{rank}(\mathcal{O}_K^\times) \ge 1$, the unit group is infinite, blocking virtual freeness, whereas $\mathrm{SL}_2(\mathbb{Z})$ is virtually free and decidable.)
3. **Inseparable Centroid Residue Fields in Positive Characteristic (`OPEN`):** In Theorem 1.2(3), when $\operatorname{char}(K) = p > 0$ and a local factor $L_i$ of $\mathcal{C}_K(\overline{B})$ has an inseparable residue field $E_i / K$ that does not split into $L_i$, determine whether $\mathrm{Eq}(H_B(K); \text{const})$ can strictly separate from $\mathrm{H10}(\mathcal{C}_K(\overline{B}); \text{const})$.
4. **Necessary and Sufficient Uniform Criterion for $H_B(R)$ with Varying Mod-$p$ Centroid Dimensions (`OPEN`):** Theorem 1.5(2)–(3) covers both universally rigid centroids and split-factor projections; classify intermediate integral bilinear maps $B$ whose mod-$p$ centroid dimension jumps at finitely many primes $p$ without admitting a global split factor.
