# Rational Homotopy Theory, Formality, and Homotopy Collapse on Universal Manin $R$-Equivalence Varieties

## Setup and Notation

We work with the two smooth projective varieties over $\mathbb Q$ constructed in the Manin $R$-equivalence project:

1. **The simply connected target $Y/\mathbb Q$** of `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix):
   - $B = B_0 \times E^2 = E^{10}$, where $E \colon y^2 = x^3 - 2$.
   - $Z \subset \mathbb P^m_{\mathbb Q}$ is the reduced graph variety of dimension $\dim Z = 11$, formed as the union of images of $\mathbb P^1$-bundles over $B$ for a finite nonempty list $S$ of automorphisms and isogenies. Each fibre over $x \in B$ with $sx \neq x$ maps to a smooth conic in $\mathbb P^m$ (degree $2$), while each fixed point $sx = x$ maps to a line in $\mathbb P^m$ (degree $1$). Since $B$ is embedded in a proper linear subspace of $\mathbb P^m$ (not isomorphic to $\mathbb P^{10}$) and $Z$ uses at least one nontrivial private block, we have $m \ge 12$.
   - $f_1, \dots, f_c$ are degree-$a_1$ forms ($a_1 > m + 1$) generating the ideal sheaf of $Z \subset \mathbb P^m$. By Krull's height theorem, $c \ge \operatorname{codim}_{\mathbb P^m}(Z) = m - 11 \ge 1$.
   - $N > c + m + 5$ (hence $N \ge c + m + 6 \ge 19$), and $D \subset \mathbb P^{N+1}_{\mathbb Q}$ is the smooth hypersurface of dimension $N$ and degree $d > (N+2)N$ given by $X_1^d + \cdots + X_{N+1}^d = (N+1) X_{N+2}^d$, with rational point $p = (1 : \cdots : 1)$.
   - $V = \mathbb P^m \times D$ has dimension $m + N$. Inside $V$, $W$ is a smooth complete intersection of $c$ very ample divisors in $|M|$ ($M = \mathcal O_{\mathbb P^m}(a_1) \boxtimes H$, with all partial intersections smooth), and $Y \subset W$ is a smooth very ample divisor in $|A^\ell|_W|$ ($A = \mathcal O_{\mathbb P^m}(1) \boxtimes H_0$, $\ell$ arbitrarily large) whose defining section vanishes identically on $F = \mathbb P^m \times \{p\}$.
   - Thus $d_Y := \dim_{\mathbb C} Y = m + N - c - 1$. Since $N - c \ge m + 6$, we have $d_Y \ge 2m + 5 \ge 29$. Define
     $$K := \min(d_Y, N) \ge 19.$$
   - Let $\iota \colon Y_{\mathbb C} \hookrightarrow V_{\mathbb C}$ be the inclusion, and let $x := \iota^* \operatorname{pr}_1^* c_1(\mathcal O_{\mathbb P^m}(1))$ and $y := \iota^* \operatorname{pr}_2^* c_1(\mathcal O_D(1))$ in $H^2(Y_{\mathbb C}, \mathbb Z)$ (and by abuse of notation their images in $H^2(Y_{\mathbb C}, \mathbb Q)$).
   - Let $i \colon E^2_{\mathbb C} \hookrightarrow Y_{\mathbb C}$ be the closed embedding of the arithmetic slice $(b, -, -) \subset B_{\mathbb C} \subset Z_{\mathbb C} \subset Y_{\mathbb C}$.

2. **The universal exceptional-fibre target $Y_{\mathrm{univ}}/\mathbb Q$** of `UniversalManinREquivalence/UniversalRChains.md` (Sections 2–3):
   - $A \colon y^2 = x^3 - 2$ is an elliptic curve, and $W = (W_D)_{\mathrm{red}} \sqcup (T \times A^2) \sqcup (\operatorname{Spec} F_2 \times A^2) \sqcup (\operatorname{Spec} F_3 \times A^2)$ is a reduced projective scheme over $\mathbb Q$ with morphisms $f, g \colon W \to A$, where $T/\mathbb Q$ is a smooth projective surface, $F_2 = \mathbb Q(\sqrt 2)$, $F_3 = \mathbb Q(\sqrt[3]{2})$. In particular, $W_{\mathbb C}$ has $c_0(W_{\mathbb C}) := \dim_{\mathbb Q} H^0(W_{\mathbb C}, \mathbb Q) \ge 1 + 2 + 3 + 1 = 7$ connected components and $\dim W \ge \dim(T \times A^2) = 4$.
   - $Z_{\mathrm{univ}} = K_L \cup_W K_R \subset \mathbb P^m_{\mathbb Q}$ is the reduced union of two relative projective cones $K_L, K_R$ over $f, g \colon W \to A$ with disjoint apexes $A_L \cong A$, $A_R \cong A$ and common equator $W = K_L \cap K_R$. Thus $\dim Z_{\mathrm{univ}} = \dim W + 1 \ge 5$.
   - $C/\mathbb Q$ is a smooth projective geometrically integral curve of genus $g(C) \ge 1$ with $C(\mathbb Q) = \{p\}$, $B_* = C^N$, $p_* = p^N$, $V_{\mathrm{univ}} = \mathbb P^m \times B_*$, and $Y_{\mathrm{univ}} \subset V_{\mathrm{univ}}$ is a smooth complete intersection of $c$ very ample divisors of dimension $D_0 \ge m + \dim Z_{\mathrm{univ}} \ge 6$, with scheme-theoretic fibre $Y_{\mathrm{univ}} \cap (\mathbb P^m \times \{p_*\}) = Z_{\mathrm{univ}}$.
   - Let $j \colon A_{\mathbb C} \xrightarrow{\sim} A_{L, \mathbb C} \hookrightarrow Z_{\mathrm{univ}, \mathbb C} \hookrightarrow Y_{\mathrm{univ}, \mathbb C}$ be the closed embedding of the left apex.

---

## Theorem 1: Exact Low-Degree Sullivan Minimal Model, Formality, and Homotopy Collapse of Manin Conics on $Y_{\mathbb C}$

### Statement

Let $Y_{\mathbb C}$ and $Y_{\mathrm{univ}, \mathbb C}$ be the complex manifolds associated to the varieties above, and let $K = \min(d_Y, N) \ge 19$.

1. **(Formality and Vanishing of Massey Products):** Both $Y_{\mathbb C}$ and $Y_{\mathrm{univ}, \mathbb C}$ are formal over $\mathbb R$, and $Y_{\mathbb C}$ is formal over $\mathbb Q$. Consequently:
   - Every triple and higher Massey product in $H^*(Y_{\mathbb C}, \mathbb Q)$ vanishes (contains $0$ whenever defined).
   - Every triple and higher Massey product in $H^*(Y_{\mathrm{univ}, \mathbb C}, \mathbb R)$ vanishes, and every triple Massey product in $H^*(Y_{\mathrm{univ}, \mathbb C}, \mathbb Q)$ vanishes.
2. **(Exact Low-Degree Sullivan Minimal Model):** The Sullivan minimal model $(\Lambda V, d)$ of $Y_{\mathbb C}$ over $\mathbb Q$ satisfies, in all degrees $k \le K - 1$:
   $$V^1 = 0, \qquad V^2 = \mathbb Q x \oplus \mathbb Q y \quad (dx = dy = 0),$$
   $$V^{2m+1} = \begin{cases} \mathbb Q u \quad (du = x^{m+1}) & \text{if } 2m + 1 \le K - 1, \\ 0 & \text{if } 2m + 1 > K - 1, \end{cases}$$
   and $V^k = 0$ for all other $3 \le k \le K - 1$.
3. **(Exact Low-Degree Homotopy Groups and Vanishing of Whitehead Products):**
   - $\pi_1(Y_{\mathbb C}) = 1$, and the Hurewicz homomorphism $h_2 \colon \pi_2(Y_{\mathbb C}) \xrightarrow{\sim} H_2(Y_{\mathbb C}, \mathbb Z) \cong \mathbb Z^2$ is an isomorphism.
   - $\pi_k(Y_{\mathbb C}) \otimes_{\mathbb Z} \mathbb Q = 0$ for every $3 \le k \le K - 1$ with $k \neq 2m + 1$ (in particular, for all $3 \le k \le 18$), while $\pi_{2m+1}(Y_{\mathbb C}) \otimes_{\mathbb Z} \mathbb Q \cong \mathbb Q$ if $2m + 1 \le K - 1$.
   - Every Whitehead product $[\alpha, \beta] \in \pi_3(Y_{\mathbb C})$ ($\alpha, \beta \in \pi_2(Y_{\mathbb C})$) is torsion; equivalently, all rational Whitehead products on $\pi_2(Y_{\mathbb C}) \otimes_{\mathbb Z} \mathbb Q$ vanish identically.
4. **(Topological Collapse of Manin $R$-Chains):** Let $(e_1, e_2)$ be the $\mathbb Z$-basis of $H_2(Y_{\mathbb C}, \mathbb Z) \cong \mathbb Z^2$ dual to $(x, y) \in H^2(Y_{\mathbb C}, \mathbb Z)$. Under $h_2 \colon \pi_2(Y_{\mathbb C}) \xrightarrow{\sim} H_2(Y_{\mathbb C}, \mathbb Z)$, every non-loop edge conic $C_e \subset Z_{\mathbb C} \subset Y_{\mathbb C}$ represents the same homotopy class $2 e_1 \in \pi_2(Y_{\mathbb C})$, and every loop line $L_e \subset Z_{\mathbb C} \subset Y_{\mathbb C}$ represents $e_1 \in \pi_2(Y_{\mathbb C})$. In particular, all non-loop edge conics are freely homotopic as maps $S^2 \to Y_{\mathbb C}$.

### Sources Combined
- `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix: construction of $Z, D, W, Y$, conic/line edge structure, simple connectivity).
- `UniversalManinREquivalence/UniversalRChains.md` (Section 3: smoothness and projectivity of $Y_{\mathrm{univ}}$).
- Deligne–Griffiths–Morgan–Sullivan (1975), *Real homotopy theory of Kähler manifolds*, Invent. Math. 29, 245–274 (Main Theorem and formality of compact Kähler manifolds).
- Sullivan (1977), *Infinitesimal computations in topology*, Publ. Math. IHÉS 47, 269–331; Halperin–Stasheff (1979), *Obstructions to homotopy equivalences*, Adv. Math. 32, 233–279 (Theorem 6.8: descent of formality from $\mathbb R$ to $\mathbb Q$ for simply connected spaces of finite type).
- Félix–Halperin–Thomas (2001), *Rational Homotopy Theory*, Springer GTM 205 (Theorems 12.1, 14.11, 15.11: existence, uniqueness, and homotopy-group duality of Sullivan minimal models).
- Andreotti–Frankel (1959), *The Lefschetz theorem on hyperplane sections*, Ann. of Math. 69, 713–717.

### Proof

**Step 1 (Formality and Massey products).**
Both $Y_{\mathbb C}$ and $Y_{\mathrm{univ}, \mathbb C}$ are smooth projective complex varieties, hence compact Kähler manifolds. By Deligne–Griffiths–Morgan–Sullivan (1975), every compact Kähler manifold is formal over $\mathbb R$: its de Rham CDGA $(\Omega^*_{\mathrm{dR}}(X), d)$ is connected by a zigzag of quasi-isomorphisms of real CDGAs to $(H^*(X, \mathbb R), 0)$. Consequently, all triple and higher Massey products vanish in $H^*(Y_{\mathbb C}, \mathbb R)$ and $H^*(Y_{\mathrm{univ}, \mathbb C}, \mathbb R)$.

Since $Y_{\mathbb C}$ is simply connected and compact (hence of finite Betti numbers), descent of formality from $\mathbb R$ to $\mathbb Q$ (Sullivan 1977; Halperin–Stasheff 1979, Theorem 6.8) implies that $Y_{\mathbb C}$ is formal over $\mathbb Q$: its Sullivan minimal model $(\Lambda V, d)$ admits a quasi-isomorphism $(\Lambda V, d) \xrightarrow{\sim} (H^*(Y_{\mathbb C}, \mathbb Q), 0)$. In any formal $\mathbb Q$-CDGA, all triple and higher Massey products vanish over $\mathbb Q$.

For $Y_{\mathrm{univ}, \mathbb C}$ (which is not simply connected), let $\alpha, \beta, \gamma \in H^*(Y_{\mathrm{univ}, \mathbb C}, \mathbb Q)$ satisfy $\alpha \smile \beta = 0$ and $\beta \smile \gamma = 0$. The triple Massey product $\langle \alpha, \beta, \gamma \rangle$ is a single element of the quotient $\mathbb Q$-vector space
$$Q_{\mathbb Q} := H^{|\alpha|+|\beta|+|\gamma|-1}(Y_{\mathrm{univ}, \mathbb C}, \mathbb Q) \Big/ \bigl(\alpha \smile H^{|\beta|+|\gamma|-1} + H^{|\alpha|+|\beta|-1} \smile \gamma\bigr).$$
Because $\mathbb R$ is faithfully flat over $\mathbb Q$, the natural map $Q_{\mathbb Q} \to Q_{\mathbb Q} \otimes_{\mathbb Q} \mathbb R = Q_{\mathbb R}$ is injective, and the Sullivan–de Rham quasi-isomorphism $A_{\mathrm{PL}}(Y_{\mathrm{univ}, \mathbb C}) \otimes_{\mathbb Q} \mathbb R \xrightarrow{\sim} \Omega^*_{\mathrm{dR}}(Y_{\mathrm{univ}, \mathbb C})$ sends $\langle \alpha, \beta, \gamma \rangle_{\mathbb Q}$ to $\langle \alpha, \beta, \gamma \rangle_{\mathbb R} = 0 \in Q_{\mathbb R}$. By injectivity of $Q_{\mathbb Q} \hookrightarrow Q_{\mathbb R}$, we conclude $\langle \alpha, \beta, \gamma \rangle_{\mathbb Q} = 0$. This proves (1).

**Step 2 (Low-degree integral and rational cohomology of $Y_{\mathbb C}$).**
Since $D_{\mathbb C} \subset \mathbb P^{N+1}_{\mathbb C}$ is a smooth projective hypersurface of dimension $N$, the Lefschetz hyperplane theorem (Andreotti–Frankel) gives that the restriction $H^k(\mathbb P^{N+1}_{\mathbb C}, \mathbb Z) \to H^k(D_{\mathbb C}, \mathbb Z)$ is an isomorphism for $k < N$ and injective (with torsion-free cokernel) for $k = N$. In particular, for $0 \le k < N$, $H^k(D_{\mathbb C}, \mathbb Q)$ is $\mathbb Q \cdot y^{k/2}$ for $k$ even and $0$ for $k$ odd, and for $k = N$, $y^{N/2} \neq 0$ whenever $N$ is even.

Applying the Künneth theorem to $V_{\mathbb C} = \mathbb P^m_{\mathbb C} \times D_{\mathbb C}$ (using that $H^*(\mathbb P^m_{\mathbb C}, \mathbb Z) \cong \mathbb Z[x]/(x^{m+1})$ is free abelian):
- $H^2(V_{\mathbb C}, \mathbb Z) \cong \mathbb Z x \oplus \mathbb Z y$ and $H^3(V_{\mathbb C}, \mathbb Z) = 0$ (since $N \ge 19 > 3$);
- the natural graded $\mathbb Q$-algebra homomorphism $\mathbb Q[x, y]/(x^{m+1}) \to H^*(V_{\mathbb C}, \mathbb Q)$ is an isomorphism in all degrees $k < N$ and injective in degree $k = N$.

By construction, $Y_{\mathbb C} \subset V_{\mathbb C}$ is obtained by taking $c + 1$ successive smooth very ample hyperplane sections $V_{\mathbb C} = W_0 \supset W_1 \supset \cdots \supset W_c = W_{\mathbb C} \supset Y_{\mathbb C}$ of strictly decreasing dimensions $\dim W_j = m + N - j > d_Y = \dim Y_{\mathbb C}$. Applying the Lefschetz hyperplane theorem inductively at each step, the restriction $\iota^* \colon H^k(V_{\mathbb C}, \mathbb Z) \to H^k(Y_{\mathbb C}, \mathbb Z)$ is an isomorphism for all $k < d_Y$ and injective for $k = d_Y$. Combining this with the calculation for $V_{\mathbb C}$ and setting $K = \min(d_Y, N)$:
- The graded $\mathbb Q$-algebra homomorphism
  $$\psi \colon \mathbb Q[x, y]/(x^{m+1}) \longrightarrow H^*(Y_{\mathbb C}, \mathbb Q)$$
  is an **isomorphism in all degrees $k < K$** and **injective in degree $k = K$**.
- Integrally, since $d_Y \ge 29 > 3$, we have $H^2(Y_{\mathbb C}, \mathbb Z) \cong \mathbb Z x \oplus \mathbb Z y \cong \mathbb Z^2$ and $H^3(Y_{\mathbb C}, \mathbb Z) = 0$.

**Step 3 (Exact Sullivan minimal model in degrees $\le K - 1$).**
By $\mathbb Q$-formality of $Y_{\mathbb C}$, its Sullivan minimal model $(\Lambda V, d)$ is the minimal model of the formal CDGA $(H^*(Y_{\mathbb C}, \mathbb Q), 0)$. Define the auxiliary minimal CDGA $\mathcal M_0$:
- If $K < 2m + 2$, set $\mathcal M_0 := (\Lambda(x, y), 0)$ with $|x| = |y| = 2$. Then $H^*(\mathcal M_0) = \mathbb Q[x, y]$, and since $(x^{m+1})$ vanishes in degrees $\le K$, the CDGA map $\varphi_0 \colon \mathcal M_0 \to (H^*(Y_{\mathbb C}, \mathbb Q), 0)$ sending $x \mapsto x, y \mapsto y$ is an isomorphism on $H^k$ for all $k \le K - 1$ and injective on $H^K$.
- If $K \ge 2m + 2$, set $\mathcal M_0 := (\Lambda(x, y, u), d)$ with $|x| = |y| = 2$, $|u| = 2m + 1$, $dx = dy = 0$, $du = x^{m+1}$. As a CDGA, $\mathcal M_0 = (\Lambda(x, u), du = x^{m+1}) \otimes (\Lambda(y), 0)$. In $\Lambda(x, u) = \mathbb Q[x] \oplus \mathbb Q[x] u$, we have $d(f(x) + g(x) u) = g(x) x^{m+1}$; since $\mathbb Q[x]$ is an integral domain, $\ker d = \mathbb Q[x]$ and $\operatorname{im} d = x^{m+1} \mathbb Q[x]$, so $H^*(\mathcal M_0, d) = \mathbb Q[x, y]/(x^{m+1})$ in all degrees. The CDGA map $\varphi_0 \colon \mathcal M_0 \to (H^*(Y_{\mathbb C}, \mathbb Q), 0)$ sending $x \mapsto x, y \mapsto y, u \mapsto 0$ induces $\psi$ on cohomology, hence is an isomorphism on $H^k$ for all $k \le K - 1$ and injective on $H^K$.

In both cases, $\mathcal M_0$ is minimal ($du = x^{m+1} \in \Lambda^{m+1} V \subset \Lambda^{\ge 2} V$ since $m \ge 12$) and $\varphi_0$ is an isomorphism on $H^{\le K-1}$ and injective on $H^K$. By the inductive construction of Sullivan minimal models (Félix–Halperin–Thomas, Theorem 12.1), $\mathcal M_0$ extends to a minimal model $(\Lambda V, d) \xrightarrow{\sim} (H^*(Y_{\mathbb C}, \mathbb Q), 0)$ by adjoining generators exclusively in degrees $\ge K$ (starting at degree $K$ to hit $\operatorname{coker}(H^K(\varphi_0))$ and kill $\ker(H^{K+1}(\varphi_0))$). By uniqueness of Sullivan minimal models up to isomorphism (Félix–Halperin–Thomas, Theorem 14.11), the vector spaces $V^k$ for $k \le K - 1$ coincide with those of $\mathcal M_0$, proving (2).

**Step 4 (Homotopy groups and Whitehead products).**
Since $Y_{\mathbb C}$ is simply connected, $H_1(Y_{\mathbb C}, \mathbb Z) = 0$. By the Universal Coefficient Theorem,
$$0 = H^3(Y_{\mathbb C}, \mathbb Z) \cong \operatorname{Hom}_{\mathbb Z}(H_3(Y_{\mathbb C}, \mathbb Z), \mathbb Z) \oplus \operatorname{Ext}^1_{\mathbb Z}(H_2(Y_{\mathbb C}, \mathbb Z), \mathbb Z),$$
so $H_2(Y_{\mathbb C}, \mathbb Z)$ is torsion-free. Since $\operatorname{Hom}_{\mathbb Z}(H_2(Y_{\mathbb C}, \mathbb Z), \mathbb Z) \cong H^2(Y_{\mathbb C}, \mathbb Z) \cong \mathbb Z^2$, we have $H_2(Y_{\mathbb C}, \mathbb Z) \cong \mathbb Z^2$. By the Hurewicz theorem (as $\pi_1(Y_{\mathbb C}) = 1$), $h_2 \colon \pi_2(Y_{\mathbb C}) \xrightarrow{\sim} H_2(Y_{\mathbb C}, \mathbb Z) \cong \mathbb Z^2$ is an isomorphism.

For a simply connected CW complex of finite type, Sullivan's theorem gives $\operatorname{Hom}_{\mathbb Z}(\pi_k(Y_{\mathbb C}), \mathbb Q) \cong V^k$ for all $k \ge 2$ (Félix–Halperin–Thomas, Theorem 15.11). Part (2) therefore yields $\pi_k(Y_{\mathbb C}) \otimes_{\mathbb Z} \mathbb Q = 0$ for every $3 \le k \le K - 1$ with $k \neq 2m + 1$, and $\pi_{2m+1}(Y_{\mathbb C}) \otimes_{\mathbb Z} \mathbb Q \cong \mathbb Q$ if $2m + 1 \le K - 1$. Since $K \ge 19$ and $2m + 1 \ge 25$, this vanishes in particular for all $3 \le k \le 18$. Because $\pi_3(Y_{\mathbb C}) \otimes_{\mathbb Z} \mathbb Q = 0$, the group $\pi_3(Y_{\mathbb C})$ is purely torsion; hence every Whitehead product $[\alpha, \beta] \in \pi_3(Y_{\mathbb C})$ for $\alpha, \beta \in \pi_2(Y_{\mathbb C})$ is torsion, proving (3).

**Step 5 (Homotopy classes of edge conics and loop lines).**
Every non-loop edge $C_e \subset Z_{\mathbb C}$ is a smooth conic in $\mathbb P^m_{\mathbb C} \times \{p\} \subset V_{\mathbb C}$. Thus $\operatorname{pr}_2(C_e) = \{p\}$ gives $\langle y, [C_e] \rangle = 0$, while $\deg_{\mathbb P^m}(C_e) = 2$ gives $\langle x, [C_e] \rangle = 2$. Hence $[C_e] = 2 e_1 \in H_2(Y_{\mathbb C}, \mathbb Z)$. Similarly, every loop edge $L_e \subset Z_{\mathbb C}$ is a line in $\mathbb P^m_{\mathbb C} \times \{p\}$, giving $\langle x, [L_e] \rangle = 1$ and $\langle y, [L_e] \rangle = 0$, so $[L_e] = e_1 \in H_2(Y_{\mathbb C}, \mathbb Z)$. Because $h_2 \colon \pi_2(Y_{\mathbb C}) \xrightarrow{\sim} H_2(Y_{\mathbb C}, \mathbb Z)$ is an isomorphism and $\pi_1(Y_{\mathbb C}) = 1$ (so based and free homotopy classes $[S^2, Y_{\mathbb C}]$ coincide), all non-loop edge conics represent the same element $2 e_1 \in \pi_2(Y_{\mathbb C})$ and are freely homotopic in $Y_{\mathbb C}$. $\square$

### Why New
While `EightManinClassTheorems/EightManinClassTheorems.md` proves that the rational-curve chains on $Y$ encode arbitrary computably enumerable sets and the full analytical hierarchy over $\mathbb R$, Theorem 1 determines the exact low-degree rational homotopy type of $Y_{\mathbb C}$ and demonstrates an extreme arithmetic-topological contrast: topologically, $Y_{\mathbb C}$ is formal, has vanishing rational homotopy in degrees $3 \le k \le 18$, has no rational Whitehead products on $\pi_2$, and collapses every Manin edge conic in $Z_{\mathbb C}$ to the single homotopy class $2 e_1 \in \pi_2(Y_{\mathbb C})$.

### Weakest Step
The numerical lower bound $K \ge 19$ depends on $m \ge 12$, which uses only $\dim B = 10$ and the presence of at least one private block (in reality $m \gg 1000$, making $K$ much larger). Also, on the non-simply-connected target $Y_{\mathrm{univ}, \mathbb C}$, we obtain $\mathbb Q$-vanishing only for triple Massey products (and $\mathbb R$-vanishing for higher Massey products), because standard descent of formality from $\mathbb R$ to $\mathbb Q$ requires nilpotency.

---

## Theorem 2: Total Homotopy Collapse vs. Homological Persistence for $i \colon E^2_{\mathbb C} \hookrightarrow Y_{\mathbb C}$ and $j \colon A_{\mathbb C} \hookrightarrow Y_{\mathrm{univ}, \mathbb C}$

### Statement

Let $i \colon E^2_{\mathbb C} \hookrightarrow Y_{\mathbb C}$ be the arithmetic-slice embedding from `EightManinClassTheorems/EightManinClassTheorems.md`, and let $j \colon A_{\mathbb C} \hookrightarrow Y_{\mathrm{univ}, \mathbb C}$ be the left-apex embedding from `UniversalManinREquivalence/UniversalRChains.md`.

1. **(Total Homotopy Collapse):** For every integer $k \ge 1$, both induced homomorphisms on homotopy groups
   $$i_* \colon \pi_k(E^2_{\mathbb C}) \longrightarrow \pi_k(Y_{\mathbb C}), \qquad j_* \colon \pi_k(A_{\mathbb C}) \longrightarrow \pi_k(Y_{\mathrm{univ}, \mathbb C})$$
   are identically zero — even though $Y_{\mathrm{univ}, \mathbb C}$ is not simply connected ($\pi_1(Y_{\mathrm{univ}, \mathbb C}) \cong \pi_1(C_{\mathbb C})^N$).
2. **(1-Skeleton Nullhomotopy, Universal-Cover Lifting, and $S^2$-Factorization):**
   - Endowing the tori $E^2_{\mathbb C} \cong (S^1)^4$ and $A_{\mathbb C} \cong (S^1)^2$ with their standard product CW structures, both restrictions $i|_{(E^2_{\mathbb C})^{(1)}}$ and $j|_{A_{\mathbb C}^{(1)}}$ are nullhomotopic.
   - The embedding $j \colon A_{\mathbb C} \hookrightarrow Y_{\mathrm{univ}, \mathbb C}$ lifts to the universal cover $\widetilde{Y}_{\mathrm{univ}, \mathbb C} \to Y_{\mathrm{univ}, \mathbb C}$ and factors up to homotopy through the degree-$1$ pinch map $q \colon A_{\mathbb C} \to A_{\mathbb C}/A_{\mathbb C}^{(1)} \cong S^2$:
     $$j \simeq \tilde j \circ q, \qquad \tilde j \colon S^2 \longrightarrow Y_{\mathrm{univ}, \mathbb C},$$
     where $[\tilde j] \in \pi_2(Y_{\mathrm{univ}, \mathbb C})$ has infinite order (in particular, $\pi_2(Y_{\mathrm{univ}, \mathbb C}) \otimes_{\mathbb Z} \mathbb Q \neq 0$).
3. **(Non-Nullhomotopy and Quadratic Minimal-Model Obstruction):**
   - Neither $i$ nor $j$ is nullhomotopic: $i_*([E^2_{\mathbb C}]) \neq 0$ in $H_4(Y_{\mathbb C}, \mathbb Q)$ (and $i_* \colon H_2(E^2_{\mathbb C}, \mathbb Q) \to H_2(Y_{\mathbb C}, \mathbb Q)$ is nonzero), and $j_*([A_{\mathbb C}]) \neq 0$ in $H_2(Y_{\mathrm{univ}, \mathbb C}, \mathbb Q)$.
   - On Sullivan minimal models, any CDGA morphism $\varphi \colon (\Lambda V, d) \to (\Lambda(t_1, t_2, t_3, t_4), 0)$ representing $i \colon E^2_{\mathbb C} \hookrightarrow Y_{\mathbb C}$ has identically zero linear part $Q(\varphi) \colon V \to \mathbb Q\langle t_1, t_2, t_3, t_4 \rangle$ in all degrees, while its quadratic part $V^2 \to \Lambda^2(t_1, t_2, t_3, t_4)$ is nonzero ($\varphi(x) = i^*(x) \neq 0$, $\varphi(y) = 0$).

### Sources Combined
- `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix: embedding $i \colon E^2 \hookrightarrow Z \hookrightarrow Y$ and simple connectivity of $Y_{\mathbb C}$).
- `UniversalManinREquivalence/UniversalRChains.md` (Sections 2–3 and 5: embedding $j \colon A \hookrightarrow Z_{\mathrm{univ}} \hookrightarrow Y_{\mathrm{univ}} \subset \mathbb P^m \times C^N$, complete-intersection construction of $Y_{\mathrm{univ}}$, and comparison with $\operatorname{CH}_0(A) \to \operatorname{CH}_0(Y_{\mathrm{univ}})$).
- Goresky–MacPherson (1988), *Stratified Morse Theory*, Part II, §1.1, Theorem 1.1; Lazarsfeld (2004), *Positivity in Algebraic Geometry I*, Theorem 3.1.21 (Lefschetz theorem on $\pi_1$ for complete intersections of ample divisors).
- Félix–Halperin–Thomas (2001), *Rational Homotopy Theory*, Theorem 15.11 (duality between $\pi_*(f) \otimes \mathbb Q$ and the linear part $Q(\varphi)$ on minimal models).

### Proof

**Step 1 (Vanishing of $i_*$ and $j_*$ on all $\pi_k$).**
As complex manifolds, $E^2_{\mathbb C} \cong (S^1)^4$ and $A_{\mathbb C} \cong (S^1)^2$ have contractible universal covers $\mathbb C^2$ and $\mathbb C$, so $\pi_k(E^2_{\mathbb C}) = 0$ and $\pi_k(A_{\mathbb C}) = 0$ for all $k \ge 2$. Hence $i_*$ and $j_*$ vanish identically for all $k \ge 2$.

For $k = 1$: on $Y_{\mathbb C}$ we have $\pi_1(Y_{\mathbb C}) = 1$, so $i_* \colon \pi_1(E^2_{\mathbb C}) \to \pi_1(Y_{\mathbb C})$ is trivial. On $Y_{\mathrm{univ}, \mathbb C}$, recall that $Y_{\mathrm{univ}, \mathbb C} \subset V_{\mathrm{univ}, \mathbb C} = \mathbb P^m_{\mathbb C} \times C_{\mathbb C}^N$ is a smooth complete intersection of $c$ very ample divisors of dimension $D_0 \ge 6 \ge 2$. By the Lefschetz hyperplane theorem for complete intersections (Goresky–MacPherson, Part II, §1.1, Theorem 1.1; Lazarsfeld, Theorem 3.1.21), the inclusion $\iota_{\mathrm{univ}} \colon Y_{\mathrm{univ}, \mathbb C} \hookrightarrow \mathbb P^m_{\mathbb C} \times C_{\mathbb C}^N$ induces an isomorphism
$$(\iota_{\mathrm{univ}})_* \colon \pi_1(Y_{\mathrm{univ}, \mathbb C}) \xrightarrow{\ \sim\ } \pi_1(\mathbb P^m_{\mathbb C} \times C_{\mathbb C}^N) \cong \pi_1(C_{\mathbb C})^N$$
(using $\pi_1(\mathbb P^m_{\mathbb C}) = 1$). Since $j(A_{\mathbb C}) \subset Z_{\mathrm{univ}, \mathbb C} \subset \mathbb P^m_{\mathbb C} \times \{p_*\}$, the composite $\operatorname{pr}_2 \circ \iota_{\mathrm{univ}} \circ j \colon A_{\mathbb C} \to C_{\mathbb C}^N$ is the constant map to $p_*$. Thus $(\iota_{\mathrm{univ}})_* \circ j_* = 0$ on $\pi_1$, and because $(\iota_{\mathrm{univ}})_*$ is an isomorphism on $\pi_1$, it follows that $j_* \colon \pi_1(A_{\mathbb C}) \to \pi_1(Y_{\mathrm{univ}, \mathbb C})$ is trivial. This proves (1).

**Step 2 (1-skeleton nullhomotopy, universal-cover lift, and $S^2$-factorization).**
In the standard product CW structure on a $d$-torus $(S^1)^d$, the $1$-skeleton is a wedge of $d$ circles $\bigvee_{r=1}^d S^1$ whose inclusion induces an isomorphism on $\pi_1$. Since $i_*$ and $j_*$ are trivial on $\pi_1$, every circle factor maps to a nullhomotopic loop in the target; hence $i|_{(E^2_{\mathbb C})^{(1)}}$ and $j|_{A_{\mathbb C}^{(1)}}$ are nullhomotopic.

Since $j_*(\pi_1(A_{\mathbb C})) = 1$, standard covering-space theory lifts $j$ to a continuous map $A_{\mathbb C} \to \widetilde{Y}_{\mathrm{univ}, \mathbb C}$. Moreover, $(A_{\mathbb C}, A_{\mathbb C}^{(1)})$ is a finite CW pair and hence satisfies the homotopy extension property. Extending a nullhomotopy of $j|_{A_{\mathbb C}^{(1)}}$ (to a basepoint $y_0 \in Y_{\mathrm{univ}, \mathbb C}$) gives a homotopy $H \colon A_{\mathbb C} \times [0, 1] \to Y_{\mathrm{univ}, \mathbb C}$ with $H(-, 0) = j$ and $H(A_{\mathbb C}^{(1)}, 1) = \{y_0\}$. Thus $H(-, 1)$ descends through the quotient map $q \colon A_{\mathbb C} \to A_{\mathbb C}/A_{\mathbb C}^{(1)} \cong S^2$ to a map $\tilde j \colon S^2 \to Y_{\mathrm{univ}, \mathbb C}$ satisfying $\tilde j \circ q = H(-, 1) \simeq j$.

In the homology long exact sequence of the pair $(A_{\mathbb C}, A_{\mathbb C}^{(1)})$, we have $H_2(A_{\mathbb C}^{(1)}, \mathbb Z) = 0$ and $H_1(A_{\mathbb C}^{(1)}, \mathbb Z) \xrightarrow{\sim} H_1(A_{\mathbb C}, \mathbb Z)$, so $q_* \colon H_2(A_{\mathbb C}, \mathbb Z) \xrightarrow{\sim} H_2(S^2, \mathbb Z)$ is an isomorphism. Therefore $\tilde j_*([S^2]) = j_*([A_{\mathbb C}])$ in $H_2(Y_{\mathrm{univ}, \mathbb C}, \mathbb Z)$.

**Step 3 (Non-nullhomotopy and minimal-model obstruction).**
Let $x_{\mathrm{univ}} := \iota_{\mathrm{univ}}^* \operatorname{pr}_1^* c_1(\mathcal O_{\mathbb P^m}(1)) \in H^2(Y_{\mathrm{univ}, \mathbb C}, \mathbb Z)$. Because $j(A_{\mathbb C}) \subset \mathbb P^m_{\mathbb C} \times \{p_*\}$ is a projective curve of positive degree $d_A := \deg_{\mathbb P^m}(j(A_{\mathbb C})) > 0$, we have
$$\langle x_{\mathrm{univ}}, \tilde j_*([S^2]) \rangle = \langle x_{\mathrm{univ}}, j_*([A_{\mathbb C}]) \rangle = d_A > 0.$$
Hence $j_*([A_{\mathbb C}]) \neq 0$ in $H_2(Y_{\mathrm{univ}, \mathbb C}, \mathbb Q)$, so $j$ is not nullhomotopic; furthermore, the Hurewicz image $\tilde j_*([S^2])$ of $[\tilde j] \in \pi_2(Y_{\mathrm{univ}, \mathbb C})$ has infinite order in $H_2(Y_{\mathrm{univ}, \mathbb C}, \mathbb Z)$, so $[\tilde j]$ has infinite order in $\pi_2(Y_{\mathrm{univ}, \mathbb C})$. This finishes (2).

Similarly, $i(E^2_{\mathbb C}) \subset \mathbb P^m_{\mathbb C} \times \{p\}$ is a smooth projective surface of positive degree $d_{E^2} := \deg_{\mathbb P^m}(i(E^2_{\mathbb C})) > 0$, so
$$\langle x^2, i_*([E^2_{\mathbb C}]) \rangle = \langle i^*(x)^2, [E^2_{\mathbb C}] \rangle = d_{E^2} > 0,$$
and for the elliptic curve factor $E_1 := E \times \{O\} \subset E^2_{\mathbb C}$ we have $\langle x, i_*([E_1]) \rangle = \deg_{\mathbb P^m}(i(E_1)) > 0$. Thus $i_*([E^2_{\mathbb C}]) \neq 0$ in $H_4(Y_{\mathbb C}, \mathbb Q)$ and $i_*([E_1]) \neq 0$ in $H_2(Y_{\mathbb C}, \mathbb Q)$, so $i$ is not nullhomotopic.

Finally, the Sullivan minimal model of $E^2_{\mathbb C} \cong (S^1)^4$ is $(\Lambda W, 0)$ with $W = W^1 = \mathbb Q\langle t_1, t_2, t_3, t_4 \rangle$ and $W^k = 0$ for $k \ge 2$. Since the minimal model $(\Lambda V, d)$ of $Y_{\mathbb C}$ has $V^1 = 0$ (Theorem 1), any degree-preserving linear map $Q(\varphi) \colon V \to W$ must vanish identically in all degrees. On the other hand, since $i^*(y) = 0$ (as $i(E^2_{\mathbb C}) \subset \mathbb P^m_{\mathbb C} \times \{p\}$) and $i^*(x) \neq 0$ in $H^2(E^2_{\mathbb C}, \mathbb Q) = \Lambda^2 W^1$, the CDGA morphism $\varphi \colon (\Lambda V, d) \to (\Lambda W, 0)$ representing $i$ satisfies $\varphi(y) = 0$ and $\varphi(x) = i^*(x) \in \Lambda^2 W^1 \setminus \{0\}$. $\square$

### Why New
In `UniversalManinREquivalence/UniversalRChains.md` (Theorem, item 3), $j_* \colon \operatorname{CH}_0(A_{\mathbb C}) \to \operatorname{CH}_0(Y_{\mathrm{univ}, \mathbb C})$ factors through degree, killing the entire Albanese kernel. Theorem 2 establishes the exact homotopical counterpart: $j_*$ kills every homotopy group $\pi_k(A_{\mathbb C})$ (including $\pi_1$, despite $Y_{\mathrm{univ}, \mathbb C}$ having huge fundamental group $\pi_1(C_{\mathbb C})^N$), yet factors up to homotopy through the pinch map $A_{\mathbb C} \to S^2$ to produce an infinite-order element of $\pi_2(Y_{\mathrm{univ}, \mathbb C})$. Likewise, on $Y_{\mathbb C}$, $i \colon E^2_{\mathbb C} \hookrightarrow Y_{\mathbb C}$ provides an explicit algebraic-geometric example of a non-nullhomotopic map whose linear minimal-model map $Q(\varphi)$ vanishes in all degrees while its quadratic part on $V^2$ is non-trivial.

### Weakest Step
The $S^2$-factorization $j \simeq \tilde j \circ q$ produces an infinite-order element $[\tilde j] \in \pi_2(Y_{\mathrm{univ}, \mathbb C})$ via the Hurewicz pairing with $x_{\mathrm{univ}}$, without computing the full $\pi_1(Y_{\mathrm{univ}, \mathbb C})$-module structure of $\pi_2(Y_{\mathrm{univ}, \mathbb C})$. All stated assertions are completely rigorous.

---

## Theorem 3: Rational Hyperbolicity of $Y_{\mathbb C}$, Exponential $\pi_1$ of $Y_{\mathrm{univ}, \mathbb C}$, and Exact Cohomology / Cup-Product Collapse on the Singular Fibre $Z_{\mathrm{univ}, \mathbb C}$

### Statement

1. **(Rational Hyperbolicity of $Y_{\mathbb C}$):** Let $Y/\mathbb Q$ be the simply connected variety of `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix).
   - *(a) Unconditional regime ($N \le d_Y$):* Whenever $N \le d_Y$, $Y_{\mathbb C}$ is **rationally hyperbolic** in the sense of Félix–Halperin–Thomas: $\dim_{\mathbb Q}(\pi_*(Y_{\mathbb C}) \otimes_{\mathbb Z} \mathbb Q) = \infty$, and $\sum_{k \le r} \dim_{\mathbb Q}(\pi_k(Y_{\mathbb C}) \otimes_{\mathbb Z} \mathbb Q)$ grows exponentially in $r$.
   - *(b) General regime (arbitrary $N, d_Y$):* For all sufficiently large $\ell$ in the construction of the ample divisor $Y \in |A^\ell|_W|$ (preserving all arithmetic, geometric, and Manin $R$-equivalence properties of $Y$), $Y_{\mathbb C}$ is **rationally hyperbolic**.
2. **(Exponential Non-Abelian $\pi_1$ of $Y_{\mathrm{univ}, \mathbb C}$):** If the singleton curve $C/\mathbb Q$ in `UniversalManinREquivalence/UniversalRChains.md` (Section 3) has genus $g(C) \ge 2$ (as provided by Poonen's theorem), then $\pi_1(Y_{\mathrm{univ}, \mathbb C}) \cong \pi_1(C_{\mathbb C})^N$ contains a free subgroup of rank $g(C) \ge 2$; in particular, it is non-abelian, non-nilpotent, and of exponential growth.
3. **(Exact Cohomology, Cup-Product Collapse, and Free-Group Quotient on $Z_{\mathrm{univ}, \mathbb C}$):** Let $Z_{\mathrm{univ}, \mathbb C} = K_L \cup_{W_{\mathbb C}} K_R$ be the singular exceptional fibre of `UniversalManinREquivalence/UniversalRChains.md` (Section 2), and let $c_0(W_{\mathbb C}) = \dim_{\mathbb Q} H^0(W_{\mathbb C}, \mathbb Q) \ge 7$ be the number of connected components of $W_{\mathbb C}$. Then:
   - *(a)* For every $k \ge 0$,
     $$H^k(K_L, \mathbb Q) \cong H^k(A_L, \mathbb Q) \oplus H^{k-2}(W_{\mathbb C}, \mathbb Q), \qquad H^k(K_R, \mathbb Q) \cong H^k(A_R, \mathbb Q) \oplus H^{k-2}(W_{\mathbb C}, \mathbb Q).$$
   - *(b)* In degree $1$,
     $$H^1(Z_{\mathrm{univ}, \mathbb C}, \mathbb Q) \cong \operatorname{coker}\bigl(\mathbb Q \oplus \mathbb Q \to H^0(W_{\mathbb C}, \mathbb Q)\bigr) \cong \mathbb Q^{c_0(W_{\mathbb C}) - 1},$$
     so $b_1(Z_{\mathrm{univ}, \mathbb C}) = c_0(W_{\mathbb C}) - 1 \ge 6$. Every cup product on $H^1(Z_{\mathrm{univ}, \mathbb C}, \mathbb Q)$ vanishes identically:
     $$\alpha \smile \beta = 0 \in H^2(Z_{\mathrm{univ}, \mathbb C}, \mathbb Q) \qquad \text{for all } \alpha, \beta \in H^1(Z_{\mathrm{univ}, \mathbb C}, \mathbb Q).$$
     Moreover, in Deligne's mixed Hodge structure, $H^1(Z_{\mathrm{univ}, \mathbb C}, \mathbb Q)$ is pure of weight $0$.
   - *(c)* There is a continuous map $r \colon Z_{\mathrm{univ}, \mathbb C} \to \Gamma$ onto the bipartite graph $\Gamma$ with $2$ vertices and $c_0(W_{\mathbb C})$ edges admitting a homotopy section; consequently, $\pi_1(Z_{\mathrm{univ}, \mathbb C})$ surjects onto the free group $F_{c_0(W_{\mathbb C}) - 1}$ of rank $c_0(W_{\mathbb C}) - 1 \ge 6$, yet the inclusion $Z_{\mathrm{univ}, \mathbb C} \hookrightarrow Y_{\mathrm{univ}, \mathbb C}$ induces the **zero homomorphism** on both $\pi_1$ and $H^1(-, \mathbb Q)$.

### Sources Combined
- `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix: hypersurface $D \subset \mathbb P^{N+1}$ of degree $d > (N+2)N$, ample divisor $Y \in |A^\ell|_W|$ with $\ell$ arbitrarily large).
- `UniversalManinREquivalence/UniversalRChains.md` (Sections 1–3: components of $W$, relative projective cones $K_L, K_R$, singleton curve $C$, complete intersection $Y_{\mathrm{univ}}$).
- Friedlander–Halperin (1979), *An arithmetic characterization of the rational homotopy groups of certain spaces*, Invent. Math. 53, 117–133; Félix–Halperin–Thomas (2001), *Rational Homotopy Theory*, Theorems 32.6, 32.16, and §33 (rational dichotomy and the Betti-number bound $\sum_i b_i(X) \le 2^{\dim_{\mathbb R} X}$ for simply connected rationally elliptic manifolds).
- Deligne (1974), *Théorie de Hodge III*, Publ. Math. IHÉS 44, 5–77 (mixed Hodge structures on singular projective varieties and Mayer–Vietoris strictness).

### Proof

**Step 1 (Rational hyperbolicity of $Y_{\mathbb C}$).**
By the Félix–Halperin rational dichotomy (Félix–Halperin–Thomas, Theorem 32.6 and §33), a simply connected compact manifold $X$ of real dimension $n$ is either rationally elliptic (in which case $\sum_{i=0}^n b_i(X) \le 2^n$) or rationally hyperbolic (in which case $\sum_{k \le r} \dim_{\mathbb Q}(\pi_k(X) \otimes \mathbb Q)$ grows exponentially in $r$). Here $Y_{\mathbb C}$ is simply connected of real dimension $n = 2 d_Y$, so it suffices to prove $\sum_{i=0}^{2d_Y} b_i(Y_{\mathbb C}) > 2^{2 d_Y}$.

*Proof of (1a):* Suppose $N \le d_Y$. Since $D_{\mathbb C} \subset \mathbb P^{N+1}_{\mathbb C}$ is a smooth hypersurface of degree $d$, its total Chern class is $c(T_D) = (1 + h)^{N+2}/(1 + dh)$, where $h = c_1(\mathcal O_D(1))$. By Gauss–Bonnet,
$$\chi(D_{\mathbb C}) = \int_D c_N(T_D) = \operatorname{Res}_{h=0} \frac{d(1 + h)^{N+2}}{(1 + dh) h^{N+1}} \, dh.$$
The meromorphic $1$-form $\omega = \frac{d(1+h)^{N+2}}{(1+dh) h^{N+1}} dh$ on $\mathbb P^1_{\mathbb C}$ has poles only at $h = 0$, $h = -1/d$, and $h = \infty$:
- $\operatorname{Res}_{h = -1/d} \omega = \frac{d(1 - 1/d)^{N+2}}{d(-1/d)^{N+1}} = -\frac{(1 - d)^{N+2}}{d}$.
- Setting $h = 1/t$, $\omega = -\frac{d(t+1)^{N+2}}{(t+d) t^2} dt = -\frac{1 + (N+2)t + O(t^2)}{(1 + t/d) t^2} dt$, so $\operatorname{Res}_{h = \infty} \omega = -(N + 2) + \frac{1}{d}$.

By the Residue Theorem, $\chi(D_{\mathbb C}) = N + 2 - \frac{1 - (1 - d)^{N+2}}{d}$. By Lefschetz and Poincaré duality, $b_k(D_{\mathbb C}) = b_k(\mathbb P^N_{\mathbb C})$ for all $k \neq N$, so subtracting $\chi(\mathbb P^N_{\mathbb C}) = N + 1$ gives
$$b_N(D_{\mathbb C}) = b_N(\mathbb P^N_{\mathbb C}) + (-1)^N\bigl(\chi(D_{\mathbb C}) - (N+1)\bigr) = b_N(\mathbb P^N_{\mathbb C}) + \frac{d - 1}{d}\bigl((d - 1)^{N+1} + (-1)^N\bigr).$$
Since $N \ge 19$ and $d > (N+2)N$, we have $d - 1 \ge N(N+2) \ge 19 \cdot 21 = 399 > 2^8$. Therefore
$$b_N(D_{\mathbb C}) \ge \frac{d - 1}{d}\bigl((d - 1)^{N+1} - 1\bigr) > \frac{1}{2} \cdot 2^{8(N+1)} = 2^{8N + 7}.$$
On the other hand, Krull's height theorem gives $c \ge \operatorname{codim}_{\mathbb P^m}(Z) = m - 11$, so $d_Y = m + N - c - 1 \le N + 10$. Since $N \le d_Y$, Lefschetz injectivity for $Y_{\mathbb C} \subset V_{\mathbb C}$ gives $b_N(Y_{\mathbb C}) \ge b_N(V_{\mathbb C}) \ge b_N(D_{\mathbb C})$, whence
$$\sum_{i=0}^{2 d_Y} b_i(Y_{\mathbb C}) \ge b_N(Y_{\mathbb C}) > 2^{8N + 7} > 2^{2N + 20} \ge 2^{2 d_Y}$$
(using $8N + 7 - (2N + 20) = 6N - 13 \ge 101 > 0$). Thus $Y_{\mathbb C}$ is rationally hyperbolic.

*Proof of (1b):* For arbitrary $N, d_Y$, fix $W$ and the very ample line bundle $A$ on $W$, and let $Y \in |A^\ell|_W|$ be a smooth divisor. From the adjunction exact sequence $0 \to T_Y \to T_W|_Y \to A^\ell|_Y \to 0$, we have $c(T_Y) = c(T_W)|_Y \cdot (1 + \ell A|_Y)^{-1}$, so
$$\chi(Y_{\mathbb C}) = \int_Y c_{d_Y}(T_Y) = \sum_{j=0}^{d_Y} (-1)^j \ell^{j+1} \int_W c_{d_Y - j}(T_W) \cdot A^{j+1} = (-1)^{d_Y} \deg_A(W) \cdot \ell^{d_Y + 1} + O_W(\ell^{d_Y}),$$
where $\deg_A(W) = \int_W A^{d_Y + 1} \ge 1$ because $A$ is very ample on $W$. By the Lefschetz hyperplane theorem and Poincaré duality, $b_k(Y_{\mathbb C}) = b_{2 d_Y - k}(Y_{\mathbb C}) = b_k(W_{\mathbb C})$ for every $0 \le k < d_Y$; in particular, all Betti numbers $b_k(Y_{\mathbb C})$ with $k \neq d_Y$ are independent of $\ell$. Therefore
$$b_{d_Y}(Y_{\mathbb C}) = (-1)^{d_Y} \chi(Y_{\mathbb C}) - (-1)^{d_Y} \sum_{k \neq d_Y} (-1)^k b_k(Y_{\mathbb C}) = \deg_A(W) \cdot \ell^{d_Y + 1} + O_W(\ell^{d_Y}).$$
For all sufficiently large $\ell$, we have $b_{d_Y}(Y_{\mathbb C}) > 2^{2 d_Y}$, forcing $Y_{\mathbb C}$ to be rationally hyperbolic.

**Step 2 (Fundamental group of $Y_{\mathrm{univ}, \mathbb C}$).**
By the Lefschetz isomorphism proved in Theorem 2, $\pi_1(Y_{\mathrm{univ}, \mathbb C}) \cong \pi_1(C_{\mathbb C})^N$. For $g = g(C) \ge 2$, the surface group $\pi_1(C_{\mathbb C}) = \langle a_1, b_1, \dots, a_g, b_g \mid \prod_{r=1}^g [a_r, b_r] = 1 \rangle$ surjects onto the free group $F_g$ of rank $g \ge 2$ by killing $b_1, \dots, b_g$. Since free groups are projective in the category of groups, this surjection splits, embedding $F_g \hookrightarrow \pi_1(C_{\mathbb C}) \hookrightarrow \pi_1(Y_{\mathrm{univ}, \mathbb C})$. Hence $\pi_1(Y_{\mathrm{univ}, \mathbb C})$ is non-abelian, non-nilpotent, and of exponential growth, proving (2).

**Step 3 (Cohomology of $K_L, K_R$ and $Z_{\mathrm{univ}, \mathbb C}$).**
Let $P_L := \mathbb P(\mathcal O_{W_{\mathbb C}} \oplus \mathcal L_L) \to W_{\mathbb C}$ be the $\mathbb P^1$-bundle associated to the relative projective cone $K_L$ (where $\mathcal L_L = L \otimes g^* B$ from `UniversalManinREquivalence/UniversalRChains.md`, Section 2), with disjoint sections $W_0$ (the apex section) and $W_\infty$ (the equator). Then $K_L$ is the quotient space $P_L \cup_{W_0} A_L$ obtained by collapsing $W_0$ along $f \colon W_{\mathbb C} \to A_L$. Since $(P_L, W_0)$ and $(K_L, A_L)$ are compact complex algebraic (hence finite CW) pairs, excision gives
$$H^k(K_L, A_L; \mathbb Q) \xrightarrow{\ \sim\ } H^k(P_L, W_0; \mathbb Q) \qquad \text{for all } k \ge 0.$$
By Leray–Hirsch, $H^*(P_L, \mathbb Q) \cong H^*(W_{\mathbb C}, \mathbb Q) \oplus \xi_L \cdot H^{*-2}(W_{\mathbb C}, \mathbb Q)$ where $\xi_L = [W_\infty] \in H^2(P_L, \mathbb Q)$ restricts to $0$ on $W_0$. Since $W_0$ is a section of $P_L \to W_{\mathbb C}$, the restriction $H^k(P_L, \mathbb Q) \to H^k(W_0, \mathbb Q)$ is split surjective, so $H^k(P_L, W_0; \mathbb Q) \cong H^{k-2}(W_{\mathbb C}, \mathbb Q)$.

Moreover, by construction $K_L \subset A_L \times \mathbb P^{m+1}$ admits the first projection $r_L \colon K_L \to A_L$, which is a retraction onto $A_L$ ($r_L|_{A_L} = \operatorname{id}_{A_L}$). Hence $H^k(K_L, \mathbb Q) \to H^k(A_L, \mathbb Q)$ is split surjective in every degree, so the long exact sequence of $(K_L, A_L)$ splits into short exact sequences:
$$H^k(K_L, \mathbb Q) \cong H^k(A_L, \mathbb Q) \oplus H^{k-2}(W_{\mathbb C}, \mathbb Q) \qquad \text{for all } k \ge 0.$$
The identical argument gives $H^k(K_R, \mathbb Q) \cong H^k(A_R, \mathbb Q) \oplus H^{k-2}(W_{\mathbb C}, \mathbb Q)$, proving (3a).

For (3b), apply the Mayer–Vietoris sequence to the compact algebraic (hence excisive CW) triad $Z_{\mathrm{univ}, \mathbb C} = K_L \cup_{W_{\mathbb C}} K_R$ with $K_L \cap K_R = W_{\mathbb C}$:
$$0 \to H^0(Z_{\mathrm{univ}, \mathbb C}, \mathbb Q) \to H^0(K_L, \mathbb Q) \oplus H^0(K_R, \mathbb Q) \to H^0(W_{\mathbb C}, \mathbb Q) \xrightarrow{\ \delta_0\ } H^1(Z_{\mathrm{univ}, \mathbb C}, \mathbb Q) \to H^1(K_L, \mathbb Q) \oplus H^1(K_R, \mathbb Q) \xrightarrow{\ \rho_1\ } H^1(W_{\mathbb C}, \mathbb Q).$$
Both $K_L$ and $K_R$ are connected (every point connects by a ruling $\mathbb P^1$ to the connected apex $A_L$ or $A_R$), and $Z_{\mathrm{univ}, \mathbb C}$ is connected. By (3a), $H^1(K_L, \mathbb Q) \cong H^1(A_L, \mathbb Q)$ and $H^1(K_R, \mathbb Q) \cong H^1(A_R, \mathbb Q)$, and the map $\rho_1$ is given by $(\alpha, \beta) \mapsto f^* \alpha - g^* \beta$. Restricting $\rho_1$ to the connected component $T_{\mathbb C} \times A_{\mathbb C}^2 \subset W_{\mathbb C}$ (or any component of $\operatorname{Spec}(F_2 \otimes \mathbb C) \times A_{\mathbb C}^2$), where $(f, g)$ is the projection onto $A_{\mathbb C}^2 = A_L \times A_R$, the map $(\alpha, \beta) \mapsto \operatorname{pr}_1^* \alpha - \operatorname{pr}_2^* \beta$ on $H^1(A_{\mathbb C}^2, \mathbb Q) = \operatorname{pr}_1^* H^1(A_{\mathbb C}, \mathbb Q) \oplus \operatorname{pr}_2^* H^1(A_{\mathbb C}, \mathbb Q)$ is injective. Therefore $\ker(\rho_1) = 0$, and $\delta_0$ induces an isomorphism
$$H^1(Z_{\mathrm{univ}, \mathbb C}, \mathbb Q) \cong \operatorname{coker}\bigl(\mathbb Q \oplus \mathbb Q \to H^0(W_{\mathbb C}, \mathbb Q)\bigr) \cong \mathbb Q^{c_0(W_{\mathbb C}) - 1}.$$
Because the Mayer–Vietoris sequence is a sequence of morphisms of Deligne mixed Hodge structures (Deligne 1974) and $H^0(W_{\mathbb C}, \mathbb Q)$ is pure of weight $0$, $H^1(Z_{\mathrm{univ}, \mathbb C}, \mathbb Q)$ is pure of weight $0$.

To see that all cup products on $H^1(Z_{\mathrm{univ}, \mathbb C}, \mathbb Q)$ vanish, choose open neighborhoods $U_L \supset K_L$ and $U_R \supset K_R$ in $Z_{\mathrm{univ}, \mathbb C}$ that deformation retract onto $K_L$ and $K_R$ respectively (possible since $(Z_{\mathrm{univ}, \mathbb C}; K_L, K_R)$ is a finite CW triad). For any $\alpha, \beta \in H^1(Z_{\mathrm{univ}, \mathbb C}, \mathbb Q) = \operatorname{im}(\delta_0)$, exactness of Mayer–Vietoris gives $\alpha|_{U_L} = 0$ and $\beta|_{U_R} = 0$, so $\alpha$ lifts to $\tilde\alpha \in H^1(Z_{\mathrm{univ}, \mathbb C}, U_L; \mathbb Q)$ and $\beta$ lifts to $\tilde\beta \in H^1(Z_{\mathrm{univ}, \mathbb C}, U_R; \mathbb Q)$. Their relative cup product lies in
$$H^2(Z_{\mathrm{univ}, \mathbb C}, U_L \cup U_R; \mathbb Q) = H^2(Z_{\mathrm{univ}, \mathbb C}, Z_{\mathrm{univ}, \mathbb C}; \mathbb Q) = 0,$$
hence $\alpha \smile \beta = 0$ in $H^2(Z_{\mathrm{univ}, \mathbb C}, \mathbb Q)$, proving (3b).

**Step 4 (Free-group quotient of $\pi_1(Z_{\mathrm{univ}, \mathbb C})$ and collapse in $Y_{\mathrm{univ}, \mathbb C}$).**
Write $W_{\mathbb C} = \bigsqcup_{\alpha = 1}^{c_0} W_\alpha$ as the disjoint union of its $c_0 = c_0(W_{\mathbb C})$ connected components, and let $K_L^\alpha \subset K_L$ (resp. $K_R^\alpha \subset K_R$) be the relative cone over $W_\alpha$. For $\alpha \neq \beta$, $K_L^\alpha \cap K_L^\beta \subset A_L$ and $K_R^\alpha \cap K_R^\beta \subset A_R$. On $K_L \subset A_L \times \mathbb P^{m+1}$ (with apex coordinate $z_0$ and spatial coordinates $z_1, \dots, z_{m+1}$), the continuous function
$$t_L(a, [z_0 : z_1 : \cdots : z_{m+1}]) := \frac{\sum_{j=1}^{m+1} |z_j|^2}{|z_0|^2 + \sum_{j=1}^{m+1} |z_j|^2} \in [0, 1]$$
satisfies $t_L^{-1}(0) = A_L$ and $t_L^{-1}(1) = W_{\mathbb C}$; define $t_R \colon K_R \to [0, 1]$ analogously. Let $\Gamma$ be the bipartite graph with two vertices $v_L, v_R$ and $c_0$ edges $e_\alpha \cong [0, 2]$ from $v_L$ ($0$) to $v_R$ ($2$). Mapping $K_L^\alpha \to e_\alpha$ via $t_L$ (into $[0, 1]$) and $K_R^\alpha \to e_\alpha$ via $2 - t_R$ (into $[1, 2]$) agrees on all intersections ($A_L \mapsto v_L$, $A_R \mapsto v_R$, $W_\alpha \mapsto 1 \in e_\alpha$) and defines a continuous map $r \colon Z_{\mathrm{univ}, \mathbb C} \to \Gamma$ by the pasting lemma.

Fix basepoints $x_L \in A_L$, $x_R \in A_R$, and one point $w_\alpha \in W_\alpha$ for each $\alpha$. Construct $s \colon \Gamma \to Z_{\mathrm{univ}, \mathbb C}$ on each edge $e_\alpha = [0, 2]$ by concatenating: a path in $A_L$ from $x_L$ to $f(w_\alpha)$ on $[0, 1/3]$, a path along the ruling $\mathbb P^1$ in $K_L^\alpha$ from $f(w_\alpha)$ to $w_\alpha$ on $[1/3, 1]$ along which $t_L$ increases monotonically from $0$ to $1$, a path along the ruling $\mathbb P^1$ in $K_R^\alpha$ from $w_\alpha$ to $g(w_\alpha)$ on $[1, 5/3]$ along which $2 - t_R$ increases monotonically from $1$ to $2$, and a path in $A_R$ from $g(w_\alpha)$ to $x_R$ on $[5/3, 2]$. Then $r \circ s \colon \Gamma \to \Gamma$ is homotopic rel $\{v_L, v_R\}$ to $\operatorname{id}_\Gamma$, so $r_* \colon \pi_1(Z_{\mathrm{univ}, \mathbb C}, x_L) \to \pi_1(\Gamma, v_L) \cong F_{c_0 - 1}$ is surjective.

Finally, because $Z_{\mathrm{univ}, \mathbb C} \subset \mathbb P^m_{\mathbb C} \times \{p_*\}$, the composition $Z_{\mathrm{univ}, \mathbb C} \hookrightarrow Y_{\mathrm{univ}, \mathbb C} \xrightarrow{\iota_{\mathrm{univ}}} \mathbb P^m_{\mathbb C} \times C_{\mathbb C}^N \xrightarrow{\operatorname{pr}_2} C_{\mathbb C}^N$ is constant at $p_*$. Since $\operatorname{pr}_2 \circ \iota_{\mathrm{univ}}$ induces isomorphisms on both $\pi_1$ and $H^1(-, \mathbb Q)$ (by the Lefschetz hyperplane theorem for $Y_{\mathrm{univ}, \mathbb C} \subset \mathbb P^m_{\mathbb C} \times C_{\mathbb C}^N$, as $D_0 \ge 6 \ge 2$ and $\pi_1(\mathbb P^m_{\mathbb C}) = 1$), the inclusion $Z_{\mathrm{univ}, \mathbb C} \hookrightarrow Y_{\mathrm{univ}, \mathbb C}$ induces the zero homomorphism on both $\pi_1$ and $H^1(-, \mathbb Q)$. $\square$

### Why New
Theorem 3 proves that despite its trivial low-degree rational homotopy (Theorem 1), the Manin $R$-equivalence target $Y_{\mathbb C}$ is rationally hyperbolic (exponentially growing $\pi_*(Y_{\mathbb C}) \otimes \mathbb Q$ in high degrees), and gives the first exact topological and mixed-Hodge analysis of the singular exceptional fibre $Z_{\mathrm{univ}, \mathbb C}$: its first cohomology is purely weight-$0$ of dimension $c_0(W_{\mathbb C}) - 1 \ge 6$ with identically vanishing cup product, and its fundamental group surjects onto $F_{c_0(W_{\mathbb C}) - 1}$, yet both collapse completely upon inclusion into $Y_{\mathrm{univ}, \mathbb C}$.

### Weakest Step
In part (1b), rational hyperbolicity in the regime $N > d_Y$ requires choosing $\ell$ sufficiently large in $|A^\ell|_W|$ (which is explicitly permitted by the construction of $Y$ in `EightManinClassTheorems/EightManinClassTheorems.md`, line 238, without altering any arithmetic property, though we do not prove an unconditional bound for minimal $\ell$ when $N > d_Y$).

---

## Candidates Examined and Killed

| # | Candidate Claim | Reason Killed / Barrier Found | Resolution / Lesson |
|---|---|---|---|
| 1 | **$Y_{\mathrm{univ}, \mathbb C}$ is formal over $\mathbb Q$ (hence all $k$-fold Massey products for $k \ge 4$ vanish over $\mathbb Q$) directly from DGMS.** | DGMS (1975) proves $\mathbb R$-formality for all compact Kähler manifolds. Standard descent of formality from $\mathbb R$ to $\mathbb Q$ (Sullivan 1977; Halperin–Stasheff 1979) requires simple connectivity (or nilpotency), which fails for $Y_{\mathrm{univ}, \mathbb C}$ when $g(C) \ge 2$. | Restricted $Y_{\mathrm{univ}, \mathbb C}$ in Theorem 1(1) to $\mathbb R$-vanishing of all higher Massey products and $\mathbb Q$-vanishing of triple Massey products (via flat base change $Q_{\mathbb Q} \hookrightarrow Q_{\mathbb R}$); kept full $\mathbb Q$-formality for simply connected $Y_{\mathbb C}$. |
| 2 | **$Y_{\mathbb C}$ is unconditionally rationally hyperbolic via $\chi(Y_{\mathbb C}) < 0$ or via $H^N(D_{\mathbb C}, \mathbb Q) \hookrightarrow H^N(Y_{\mathbb C}, \mathbb Q)$.** | (a) For large $\ell$, $\chi(Y_{\mathbb C})$ has sign $(-1)^{d_Y}$, which is *positive* when $d_Y$ is even. (b) $H^N(D_{\mathbb C}, \mathbb Q) \hookrightarrow H^N(Y_{\mathbb C}, \mathbb Q)$ holds by Lefschetz only when $N \le d_Y$ (equivalently $c \le m - 1$), which can fail if the ideal sheaf of $Z \subset \mathbb P^m$ requires $c \ge m$ generators. | Proved the exact two-regime statement in Theorem 3(1): unconditional via $b_N(D_{\mathbb C}) > 2^{2 d_Y}$ when $N \le d_Y$, and for all sufficiently large $\ell$ in $|A^\ell|_W|$ via $b_{d_Y}(Y_{\mathbb C}) = \deg_A(W)\ell^{d_Y+1} + O_W(\ell^{d_Y})$ in general. |
| 3 | **$Z_{\mathrm{univ}, \mathbb C} = K_L \cup_{W_{\mathbb C}} K_R$ is homotopy equivalent to a relative suspension $\Sigma W_{\mathbb C}$ (treating $K_L, K_R$ as contractible onto $A_L, A_R$).** | $K_L$ is a *complex projective* relative cone (obtained from a $\mathbb P^1$-bundle over $W_{\mathbb C}$ by contracting the $0$-section along $f \colon W_{\mathbb C} \to A_L$), NOT a real mapping cylinder. Its cohomology has an extra shifted copy $H^{*-2}(W_{\mathbb C}, \mathbb Q)$. | Computed $H^k(K_L, \mathbb Q) \cong H^k(A_L, \mathbb Q) \oplus H^{k-2}(W_{\mathbb C}, \mathbb Q)$ rigorously via excision $(K_L, A_L) \simeq (P_L, W_0)$ and the retraction $r_L \colon K_L \to A_L$ (Theorem 3(3a)). |
| 4 | **Non-vanishing triple Massey products on $H^1(Z_{\mathrm{univ}, \mathbb C}, \mathbb Q)$ in $H^2(Z_{\mathrm{univ}, \mathbb C}, \mathbb Q)$.** | Although all cup products on $H^1(Z_{\mathrm{univ}, \mathbb C}, \mathbb Q)$ vanish (so every triple Massey product $\langle \alpha, \beta, \gamma \rangle$ is defined), the retraction $r \colon Z_{\mathrm{univ}, \mathbb C} \to \Gamma$ induces an *isomorphism* $r^* \colon H^1(\Gamma, \mathbb Q) \xrightarrow{\sim} H^1(Z_{\mathrm{univ}, \mathbb C}, \mathbb Q)$. Since $\Gamma \simeq \bigvee^{c_0 - 1} S^1$ is formal, all triple Massey products pulled back from $H^1(\Gamma, \mathbb Q)$ vanish! | Killed the false non-vanishing claim and retained the true cup-product collapse, weight-$0$ purity, and free-group quotient of $\pi_1(Z_{\mathrm{univ}, \mathbb C})$ in Theorem 3(3). |
| 5 | **$\pi_k(Y_{\mathbb C}) \otimes \mathbb Q = 0$ for all $3 \le k \le K - 1$.** | Whenever $2m + 1 \le K - 1$ (which occurs whenever $N \ge 2m + 2$, since $d_Y \ge 2m + 5$), the relation $x^{m+1} = 0$ in $H^{2m+2}(Y_{\mathbb C}, \mathbb Q)$ forces a generator $u \in V^{2m+1}$ with $du = x^{m+1}$, giving $\pi_{2m+1}(Y_{\mathbb C}) \otimes \mathbb Q \cong \mathbb Q \neq 0$. | Explicitly included $V^{2m+1} = \mathbb Q u$ ($du = x^{m+1}$) whenever $2m + 1 \le K - 1$ in Theorem 1(2)–(3). |
