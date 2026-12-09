# Infinite Asymmetric Two-Signed Mapping Degree Sets of Closed $11$-Manifolds and Universal $\mathrm{TI}(\mathbb{Q})$-Completeness for $(2r - 1)$-Connected $6r$-Manifolds

This note establishes two main theorems bridging geometric topology, group cohomology, rational homotopy theory, and computational algebra:

1. **Explicit Infinite Asymmetric Two-Signed Mapping Degree Sets of Closed Oriented Smooth $11$-Manifolds:**
   - We prove a general $4$-manifold realization lemma (Lemma 1.1): for every finitely presented group $G$ and every $\alpha \in H_4(G; \mathbb{Z})$, there exists a closed, connected, oriented, smooth $4$-manifold $Y^4$ with a map $f \colon Y^4 \to BG$ inducing an isomorphism $\pi_1(Y^4) \xrightarrow{\sim} G$ and $f_*([Y^4]) = \alpha$, so that $f^* \colon H^1(G; \mathbb{Z}) \xrightarrow{\sim} H^1(Y^4; \mathbb{Z})$ is an isomorphism and $f^* \colon H^2(G; \mathbb{Z}) \hookrightarrow H^2(Y^4; \mathbb{Z})$ is injective.
   - We construct an explicit finitely presented $2$-step nilpotent group $1 \to \mathbb{Z}^6 \to G \to \mathbb{Z}^8 \to 1$ with $G^{\mathrm{ab}} \cong \mathbb{Z}^8$ free abelian, exhibit explicit integral $4$-cycles $\alpha_0, \alpha_1 \in H_4(G; \mathbb{Z})$ via a mapping-torus $4$-chain and seven punctured-torus product $4$-chains (Proposition 1.2), and determine the **exact** solution set of the star-graph equations $\xi_1 \cup \xi_j = \eta_{j-1}$ ($j = 2, 3, 4$) in $H^*(G; \mathbb{Z})$ (Proposition 1.3).
   - Combining these with the star-graph $11$-manifold bundle degree formula (Theorem 2.4 of the companion spin $6$-manifold and chiral bundle note), we prove that for **every** $a \in \mathbb{Z}$ and **every** $k \ge 1$, there exist closed, connected, oriented, smooth $11$-manifolds $M_{a, k}^{11}, N_{a, k}^{11}$ with
     $$D(M_{a, k}^{11}, N_{a, k}^{11}) = \{0\} \cup (a + 2k\mathbb{Z})$$
     (Theorem 1.4). In particular, $a = 1, k = 2$ gives $D(M_{1, 2}^{11}, N_{1, 2}^{11}) = \{0\} \cup (1 + 4\mathbb{Z})$—an **explicit infinite, asymmetric, two-signed mapping degree set** of closed oriented smooth manifolds, breaking open the symmetric/one-signed barrier.

2. **Universal $\mathrm{TI}(\mathbb{Q})$-Completeness of Rational Homotopy Equivalence for $(2r - 1)$-Connected Smooth $6r$-Manifolds (Every $r \ge 1$):**
   - For every integer $r \ge 1$ and every integral bilinear map $B \colon \mathbb{Z}^a \times \mathbb{Z}^b \to \mathbb{Z}^c$, we realize the Nagata idealization $G(B)_{\mathbb{Q}}$ (placed in degrees $0, 2r, 4r, 6r$) as the rational cohomology algebra of a closed, oriented, **$(2r - 1)$-connected**, **stably framed** smooth $6r$-manifold $M^{(r)}(B)$ with $b_i(M^{(r)}(B)) = 0$ for all $i \notin \{0, 2r, 4r, 6r\}$ (Theorem 2.1), using rational framed bordism, framed surgery below the middle dimension, and simultaneous Lagrangian framed surgery in dimension $3r$.
   - Combining this with Miller's formality theorem ($6r \le 4(2r) - 2 = 8r - 2$ for all $r \ge 1$) and Grochow–Qiao's reduction for graded algebras, we prove that rational homotopy equivalence $M_1 \simeq_{\mathbb{Q}} M_2$ of closed $(2r - 1)$-connected smooth $6r$-manifolds is **$\mathrm{TI}(\mathbb{Q})$-complete for every $r \ge 1$** (Theorem 2.2), and record the sharp three-way algorithmic trichotomy comparing non-simply connected diffeomorphism (undecidable), simply connected diffeomorphism (decidable), and rational homotopy equivalence ($\mathrm{TI}(\mathbb{Q})$-complete, decidability open) (Corollary 2.3).

Status tags: `PROVED` (complete self-contained proof here), `PROVED-MOD-CITED` (proved here modulo explicitly named published theorems or companion-note results), `OPEN` (unresolved problem).

---

## 1. Infinite Asymmetric Two-Signed Mapping Degree Sets of Closed $11$-Manifolds

### Lemma 1.1 (Realization of Group Homology Classes by Smooth $4$-Manifolds with Prescribed $\pi_1$) [`PROVED`]
Let $G$ be a finitely presented group and let $\alpha \in H_4(G; \mathbb{Z})$. Then there exists a closed, connected, oriented, smooth $4$-manifold $Y^4$ and a continuous map $f \colon Y^4 \to BG$ such that:
1. $f_* \colon \pi_1(Y^4) \xrightarrow{\sim} G$ is an isomorphism;
2. $f_*([Y^4]) = \alpha \in H_4(BG; \mathbb{Z}) = H_4(G; \mathbb{Z})$;
3. $f^* \colon H^1(G; \mathbb{Z}) \xrightarrow{\sim} H^1(Y^4; \mathbb{Z})$ is an isomorphism and $f^* \colon H^2(G; \mathbb{Z}) \hookrightarrow H^2(Y^4; \mathbb{Z})$ is injective.

**Proof.**
*Step 1 (Thom realization in $\Omega_4^{\mathrm{SO}}(BG)$).* Consider the Atiyah–Hirzebruch spectral sequence for oriented smooth bordism of $BG$:
$$E^2_{p, q} = H_p\bigl(BG; \Omega_q^{\mathrm{SO}}(\mathrm{pt})\bigr) \Longrightarrow \Omega_{p+q}^{\mathrm{SO}}(BG).$$
By Thom (1954), $\Omega_0^{\mathrm{SO}}(\mathrm{pt}) = \mathbb{Z}$ and $\Omega_1^{\mathrm{SO}}(\mathrm{pt}) = \Omega_2^{\mathrm{SO}}(\mathrm{pt}) = \Omega_3^{\mathrm{SO}}(\mathrm{pt}) = 0$. Therefore every differential $d^r$ ($r \ge 2$) leaving $E^r_{4, 0} = H_4(BG; \mathbb{Z})$ lands in $E^r_{4-r, r-1} = 0$, so $E^\infty_{4, 0} = H_4(BG; \mathbb{Z})$ and the Steenrod–Thom edge homomorphism $\Omega_4^{\mathrm{SO}}(BG) \to H_4(BG; \mathbb{Z})$ is surjective. Thus there exist a closed oriented smooth $4$-manifold $Y_0$ and a continuous map $f_0 \colon Y_0 \to BG$ with $(f_0)_*([Y_0]) = \alpha$. Since $BG$ is path-connected, taking the connected sum of the components of $Y_0$ (an oriented bordism over $BG$ via $1$-handles) allows us to assume $Y_0$ is connected.

*Step 2 (Achieving surjectivity on $\pi_1$).* Choose a finite generating set $\{g_1, \dots, g_m\}$ of $G$. For each $i$, let $\gamma_i \colon S^1 \times S^3 \to BG$ be the composition $S^1 \times S^3 \xrightarrow{\mathrm{pr}_1} S^1 \xrightarrow{g_i} BG$; since $\gamma_i$ factors through $S^1$ and $H_4(S^1; \mathbb{Z}) = 0$, we have $(\gamma_i)_*([S^1 \times S^3]) = 0$. Forming the connected sum
$$Y_1 := Y_0 \# \underbrace{(S^1 \times S^3) \# \cdots \# (S^1 \times S^3)}_{m \text{ copies}}$$
with the induced map $f_1 \colon Y_1 \to BG$ preserves the homology class $(f_1)_*([Y_1]) = \alpha$ and makes $\phi := (f_1)_* \colon \pi_1(Y_1) \twoheadrightarrow G$ surjective.

*Step 3 (Killing $\ker \phi$ by oriented $1$-surgeries).* Since $\pi := \pi_1(Y_1)$ is finitely generated (say by $x_1, \dots, x_c$) and $G$ is finitely presented (say $G = \langle y_1, \dots, y_a \mid w_1, \dots, w_b \rangle$), $\ker \phi$ is finitely normally generated: choosing lifts $\tilde{y}_j \in \pi$ of $y_j$ and words $u_i$ with $\phi(x_i) = u_i(y_1, \dots, y_a)$, the normal closure $N \trianglelefteq \pi$ of $\{x_i u_i(\tilde{y})^{-1}\}_{i=1}^c \cup \{w_\ell(\tilde{y})\}_{\ell=1}^b$ lies in $\ker \phi$, and $y_j \mapsto \tilde{y}_j N$ defines a surjection $G \twoheadrightarrow \pi/N$ whose composition with $\pi/N \twoheadrightarrow G$ is $\mathrm{id}_G$, forcing $N = \ker \phi$.

Let $\{r_1, \dots, r_k\}$ be a finite set of normal generators of $\ker \phi$. Because $\dim Y_1 = 4 \ge 3$, general position represents $r_1, \dots, r_k$ by pairwise disjoint smoothly embedded circles $S_1^1, \dots, S_k^1 \hookrightarrow Y_1$. Since $Y_1$ is orientable, the normal bundle of each $S_i^1$ in $Y_1$ is trivial ($\nu(S_i^1) \cong S^1 \times D^3$). Attach $5$-dimensional $2$-handles $D^2 \times D^3$ to $Y_1 \times [0, 1]$ along $S_i^1 \times D^3 \subset Y_1 \times \{1\}$ with orientation-preserving framings to obtain an oriented $5$-dimensional cobordism $W^5$ from $Y_1$ to a closed, connected, oriented, smooth $4$-manifold $Y^4$. Because $\phi(r_i) = 1 \in \pi_1(BG)$, each $f_1|_{S_i^1 \times D^3}$ is nullhomotopic in $BG$ and hence extends over $D^2 \times D^3$; thus $f_1$ extends to a continuous map $F \colon W^5 \to BG$. Setting $f := F|_{Y^4} \colon Y^4 \to BG$:
- $(W^5, F)$ is an oriented bordism from $(Y_1, f_1)$ to $(Y^4, f)$ over $BG$, so $f_*([Y^4]) = (f_1)_*([Y_1]) = \alpha$.
- Attaching the $2$-handles kills the normal closure of $\{r_1, \dots, r_k\}$ in $\pi_1(Y_1)$, so $F_* \colon \pi_1(W^5) \xrightarrow{\sim} \pi_1(Y_1)/\ker \phi \cong G$. Dually, $W^5$ is obtained from $Y^4 \times [0, 1]$ by attaching $3$-handles $D^3 \times D^2$, which does not alter $\pi_1$ (as $\partial D^3 = S^2$ is simply connected). Hence $f_* \colon \pi_1(Y^4) \xrightarrow{\sim} \pi_1(W^5) \xrightarrow{\sim} G$ is an isomorphism.

*Step 4 (Induced maps on $H^1$ and $H^2$).* Since $f_* \colon \pi_1(Y^4) \xrightarrow{\sim} G$ is an isomorphism, the homotopy fibre of $f \colon Y^4 \to BG$ is the universal cover $\widetilde{Y}^4$, which is simply connected, so $H^0(\widetilde{Y}^4; \mathbb{Z}) = \mathbb{Z}$ and $H^1(\widetilde{Y}^4; \mathbb{Z}) = 0$. In the Serre spectral sequence $E_2^{p, q} = H^p(BG; H^q(\widetilde{Y}^4; \mathbb{Z})) \Longrightarrow H^{p+q}(Y^4; \mathbb{Z})$, we have $E_2^{p, 1} = 0$ for all $p$, whence $E_\infty^{1, 0} = H^1(G; \mathbb{Z}) \xrightarrow{\sim} H^1(Y^4; \mathbb{Z})$ is an isomorphism and $E_\infty^{2, 0} = E_2^{2, 0} = H^2(G; \mathbb{Z}) \hookrightarrow H^2(Y^4; \mathbb{Z})$ is injective. $\blacksquare$

---

### Construction of the $2$-Step Nilpotent Group $G$

Let $Q := \mathbb{Z}^8$ with basis $e_1^*, e_2^*, e_3^*, e_4^*, f_1^*, f_2^*, f_3^*, f_4^*$ and dual basis $e_1, e_2, e_3, e_4, f_1, f_2, f_3, f_4$ of $H^1(Q; \mathbb{Z}) = Q^*$. Let $Z := \mathbb{Z}^6$ with basis $z_1^*, \dots, z_6^*$. Define the $\mathbb{Z}$-bilinear $2$-cocycle $\beta = (\beta_1, \dots, \beta_6) \colon Q \times Q \to Z$ on $q = \sum_{i=1}^4 (u_i e_i^* + v_i f_i^*)$ and $q' = \sum_{i=1}^4 (u'_i e_i^* + v'_i f_i^*)$ by
$$\beta_1(q, q') = u_1 v'_2 + v_1 u'_2, \qquad \beta_2(q, q') = u_1 v'_3 + v_1 u'_3, \qquad \beta_3(q, q') = u_1 v'_4 + v_1 u'_4,$$
$$\beta_4(q, q') = v_1 v'_2, \qquad \beta_5(q, q') = v_1 v'_3, \qquad \beta_6(q, q') = v_1 v'_4.$$
Let $G := Q \times_\beta Z$ be the corresponding central extension
$$1 \longrightarrow Z \longrightarrow G \xrightarrow{\;\pi\;} Q \longrightarrow 1$$
with group law $(q, z) \cdot (q', z') = (q + q',\; z + z' + \beta(q, q'))$. For each $q, q' \in Q$, the commutator in $G$ of $(q, 0)$ and $(q', 0)$ is $(0, \beta(q, q') - \beta(q', q))$; identifying $Z$ with $\mathbb{Z}^6$, its six coordinates are the alternating bilinear forms $\omega_1, \dots, \omega_6 \in \Lambda^2(Q^*) = H^2(Q; \mathbb{Z})$ given by
$$\omega_1 = e_1 \wedge f_2 + f_1 \wedge e_2, \qquad \omega_2 = e_1 \wedge f_3 + f_1 \wedge e_3, \qquad \omega_3 = e_1 \wedge f_4 + f_1 \wedge e_4,$$
$$\omega_4 = f_1 \wedge f_2, \qquad \omega_5 = f_1 \wedge f_3, \qquad \omega_6 = f_1 \wedge f_4.$$
Let $R := \operatorname{span}_{\mathbb{Z}}(\omega_1, \dots, \omega_6) \subset \Lambda^2(Q^*)$. Denoting lifts $(e_i^*, 0), (f_i^*, 0) \in G$ again by $e_i^*, f_i^*$ and $(0, z_m^*)$ by $z_m^*$, the nonzero commutators among the generators $e_i^*, f_i^*$ are precisely
$$[e_1^*, f_j^*] = z_{j-1}^*, \qquad [f_1^*, e_j^*] = z_{j-1}^*, \qquad [f_1^*, f_j^*] = z_{j+2}^* \qquad (j = 2, 3, 4),$$
and all other pairs of generators commute.

### Proposition 1.2 (Cohomology and Explicit Integral $4$-Cycles of $G$) [`PROVED`]
For the central extension $1 \to Z \to G \xrightarrow{\pi} Q \to 1$ above:
1. $G$ is finitely presented, $[G, G] = Z$, and $G^{\mathrm{ab}} \cong Q = \mathbb{Z}^8$ is free abelian.
2. $\pi^* \colon H^1(Q; \mathbb{Z}) \xrightarrow{\sim} H^1(G; \mathbb{Z})$ is an isomorphism, and the cup-product homomorphism $\pi^* \colon \Lambda^2(Q^*) = H^2(Q; \mathbb{Z}) \to H^2(G; \mathbb{Z})$ has kernel exactly $R$ (so $\Lambda^2(Q^*) / R \hookrightarrow H^2(G; \mathbb{Z})$ is injective).
3. There exist integral homology classes $\alpha_0, \alpha_1 \in H_4(G; \mathbb{Z})$ whose images under $\pi_* \colon H_4(G; \mathbb{Z}) \to H_4(Q; \mathbb{Z}) = \Lambda^4(Q)$ are
   $$\pi_*(\alpha_0) = e_1^* \wedge e_2^* \wedge e_3^* \wedge e_4^*,$$
   $$\pi_*(\alpha_1) = f_1^* \wedge e_2^* \wedge e_3^* \wedge e_4^* - e_1^* \wedge f_2^* \wedge e_3^* \wedge e_4^* - e_1^* \wedge e_2^* \wedge f_3^* \wedge e_4^* - e_1^* \wedge e_2^* \wedge e_3^* \wedge f_4^*.$$

**Proof.**
*(1)* $G$ is a finitely generated $2$-step nilpotent group, hence finitely presented. Since $Z$ is central, $[G, G] \subseteq Z$; conversely, $[e_1^*, f_j^*] = z_{j-1}^*$ and $[f_1^*, f_j^*] = z_{j+2}^*$ ($j = 2, 3, 4$) show $Z \subseteq [G, G]$. Thus $[G, G] = Z$ and $G^{\mathrm{ab}} = G/Z \cong Q = \mathbb{Z}^8$.

*(2)* In the Lyndon–Hochschild–Serre (LHS) spectral sequence $E_2^{p, q} = H^p(Q; H^q(Z; \mathbb{Z})) \Longrightarrow H^{p+q}(G; \mathbb{Z})$, the transgression $d_2 \colon E_2^{0, 1} = Z^* \to E_2^{2, 0} = \Lambda^2(Q^*)$ sends the dual basis element $z_m$ to $\pm \omega_m$ ($m = 1, \dots, 6$), so $\operatorname{im}(d_2) = R$. Since $d_r$ landing in $(2, 0)$ for $r \ge 3$ originates in $p = 2 - r < 0$ and $d_r$ leaving $(2, 0)$ lands in $q = 1 - r < 0$, we have $E_\infty^{2, 0} = E_3^{2, 0} = \Lambda^2(Q^*) / R$. Because $E_\infty^{2, 0}$ is the bottom filtration step of $H^2(G; \mathbb{Z})$, the edge map $\pi^* \colon \Lambda^2(Q^*) \to H^2(G; \mathbb{Z})$ induces an injection $\Lambda^2(Q^*)/R \hookrightarrow H^2(G; \mathbb{Z})$. Similarly $H^1(G; \mathbb{Z}) = \operatorname{Hom}(G^{\mathrm{ab}}, \mathbb{Z}) \cong H^1(Q; \mathbb{Z})$.

*(3)* For $\alpha_0$: the elements $e_1^*, e_2^*, e_3^*, e_4^* \in G$ pairwise commute, defining a homomorphism $\phi_0 \colon \mathbb{Z}^4 \to G$ and hence $\alpha_0 := (\phi_0)_*([T^4]) \in H_4(G; \mathbb{Z})$ with $\pi_*(\alpha_0) = e_1^* \wedge e_2^* \wedge e_3^* \wedge e_4^*$.

For $\alpha_1$: we construct an explicit integral $4$-cycle in $BG$. Let $A := \langle e_2^*, e_3^*, e_4^*, z_1^*, z_2^*, z_3^* \rangle \cong \mathbb{Z}^6 \le G$ (an abelian subgroup), so $BA = T^6$ embeds in $BG$ (up to homotopy). Let $B_1 := \langle f_1^*, A \rangle = A \rtimes_\tau \mathbb{Z} \le G$, where conjugation by $f_1^*$ acts on $A$ via the automorphism
$$\tau(e_2^*) = e_2^* + z_1^*, \qquad \tau(e_3^*) = e_3^* + z_2^*, \qquad \tau(e_4^*) = e_4^* + z_3^*, \qquad \tau(z_j^*) = z_j^*.$$
Then $BB_1$ is the mapping torus $M_\tau = ([0, 1] \times T^6) / ((0, x) \sim (1, \tau^{-1}(x)))$, mapping into $BG$. Let $T_0^3 \subset T^6$ be the subtorus corresponding to $\langle e_2^*, e_3^*, e_4^* \rangle$, and let $C_0$ be the $4$-chain $[0, 1] \times T_0^3 \subset M_\tau \to BG$ (oriented by $\partial_s \wedge e_2^* \wedge e_3^* \wedge e_4^*$). Its boundary lies in $T^6 = \{1\} \times T^6$ and represents in $H_3(T^6; \mathbb{Z}) = \Lambda^3(A)$ the class
$$\partial C_0 = [T_0^3] - \tau_*([T_0^3]) = -\Bigl((e_2^* + z_1^*) \wedge (e_3^* + z_2^*) \wedge (e_4^* + z_3^*) - e_2^* \wedge e_3^* \wedge e_4^*\Bigr)$$
$$= -\bigl(z_1^* e_3^* e_4^* + e_2^* z_2^* e_4^* + e_2^* e_3^* z_3^* + z_1^* z_2^* e_4^* + z_1^* e_3^* z_3^* + e_2^* z_2^* z_3^* + z_1^* z_2^* z_3^*\bigr).$$
Next, let $\Sigma := T^2 \setminus \operatorname{int}(D^2)$ be the oriented once-punctured $2$-torus with $\pi_1(\Sigma) = \langle a, b \rangle$ and oriented boundary $\partial \Sigma = -[a, b]$. For any $j \in \{2, 3, 4\}$ and any two commuting elements $u, v \in A$ that commute with both $e_1^*$ and $f_j^*$, the homomorphism $\langle a, b \rangle \times \mathbb{Z}^2 \to G$ sending $(a, b) \mapsto (e_1^*, f_j^*)$ and the $\mathbb{Z}^2$-generators to $(u, v)$ yields an oriented $4$-chain $\Sigma_{e_1^*, f_j^*} \times T^2_{u, v}$ in $BG$ whose boundary lies in $T^6$ and represents $-[e_1^*, f_j^*] \wedge u \wedge v = -z_{j-1}^* \wedge u \wedge v \in H_3(T^6; \mathbb{Z})$. Define the seven $4$-chains:
$$\begin{aligned}
C_1 &:= -\Sigma_{e_1^*, f_2^*} \times T^2_{e_3^*, e_4^*}, & \partial C_1 &= +z_1^* e_3^* e_4^*, \\
C_2 &:= +\Sigma_{e_1^*, f_3^*} \times T^2_{e_2^*, e_4^*}, & \partial C_2 &= -z_2^* e_2^* e_4^* = +e_2^* z_2^* e_4^*, \\
C_3 &:= -\Sigma_{e_1^*, f_4^*} \times T^2_{e_2^*, e_3^*}, & \partial C_3 &= +z_3^* e_2^* e_3^* = +e_2^* e_3^* z_3^*, \\
C_4 &:= -\Sigma_{e_1^*, f_2^*} \times T^2_{z_2^*, e_4^*}, & \partial C_4 &= +z_1^* z_2^* e_4^*, \\
C_5 &:= -\Sigma_{e_1^*, f_2^*} \times T^2_{e_3^*, z_3^*}, & \partial C_5 &= +z_1^* e_3^* z_3^*, \\
C_6 &:= +\Sigma_{e_1^*, f_3^*} \times T^2_{e_2^*, z_3^*}, & \partial C_6 &= -z_2^* e_2^* z_3^* = +e_2^* z_2^* z_3^*, \\
C_7 &:= -\Sigma_{e_1^*, f_2^*} \times T^2_{z_2^*, z_3^*}, & \partial C_7 &= +z_1^* z_2^* z_3^*.
\end{aligned}$$
All seven commuting hypotheses hold because $z_1^*, z_2^*, z_3^*$ are central and $[e_1^*, e_i^*] = [f_j^*, e_i^*] = 0$ for all $i, j \in \{2, 3, 4\}$. Consequently, the boundary of $C_0 + \sum_{\ell=1}^7 C_\ell$ is a $3$-cycle in $T^6$ whose homology class in $H_3(T^6; \mathbb{Z})$ vanishes; hence there exists a $4$-chain $D$ in $T^6 \subset BG$ with $\partial D = -\partial(C_0 + \sum_{\ell=1}^7 C_\ell)$. Setting
$$\alpha_1 := \Bigl[C_0 + \sum_{\ell=1}^7 C_\ell + D\Bigr] \in H_4(BG; \mathbb{Z}) = H_4(G; \mathbb{Z}),$$
we compute $\pi_*(\alpha_1) \in H_4(BQ; \mathbb{Z}) = H_4(T^8; \mathbb{Z})$ using the standard cellular structure of $T^8 = (S^1)^8$ (choosing $\pi \colon BG \to T^8$ to collapse the $Z$-directions to the basepoint):
- $\pi(T^6)$ lies in the $3$-torus $T^3_{e_2^*, e_3^*, e_4^*}$ (a $3$-dimensional subcomplex), so $\pi_*(D) = 0$ in $C_4^{\mathrm{cell}}(T^8)$;
- for $\ell = 4, 5, 6, 7$, at least one $S^1$-factor of $T^2_{u, v}$ is a $z_m^*$-loop collapsed to a point by $\pi$, so $\pi_*(C_\ell) = 0$ in $C_4^{\mathrm{cell}}(T^8)$;
- $\pi_*(C_0) = f_1^* \wedge e_2^* \wedge e_3^* \wedge e_4^*$, while
  $$\pi_*(C_1) = -e_1^* \wedge f_2^* \wedge e_3^* \wedge e_4^*, \quad \pi_*(C_2) = e_1^* \wedge f_3^* \wedge e_2^* \wedge e_4^* = -e_1^* \wedge e_2^* \wedge f_3^* \wedge e_4^*,$$
  $$\pi_*(C_3) = -e_1^* \wedge f_4^* \wedge e_2^* \wedge e_3^* = -e_1^* \wedge e_2^* \wedge e_3^* \wedge f_4^*.$$
Summing gives $\pi_*(\alpha_1) = f_1^* e_2^* e_3^* e_4^* - e_1^* f_2^* e_3^* e_4^* - e_1^* e_2^* f_3^* e_4^* - e_1^* e_2^* e_3^* f_4^*$. $\blacksquare$

---

### Proposition 1.3 (Exact Classification of Star-Graph Solutions in $H^*(G; \mathbb{Z})$) [`PROVED`]
Let $\eta_1 := \pi^*(e_1 \wedge e_2)$, $\eta_2 := \pi^*(e_1 \wedge e_3)$, $\eta_3 := \pi^*(e_1 \wedge e_4) \in H^2(G; \mathbb{Z})$. Identifying $H^1(G; \mathbb{Z}) = Q^*$, the complete set of solutions $(\xi_1, \xi_2, \xi_3, \xi_4) \in H^1(G; \mathbb{Z})^4$ to the star-graph system
$$\xi_1 \cup \xi_2 = \eta_1, \qquad \xi_1 \cup \xi_3 = \eta_2, \qquad \xi_1 \cup \xi_4 = \eta_3 \qquad \text{in } H^2(G; \mathbb{Z})$$
is parameterized by $\varepsilon \in \{\pm 1\}$ and $t, c_2, c_3, c_4 \in \mathbb{Z}$ via
$$\xi_1 = \varepsilon e_1 + t f_1, \qquad \xi_j = \varepsilon e_j + t f_j + c_j \xi_1 \qquad (j = 2, 3, 4).$$
Moreover, for any integers $a \in \mathbb{Z}$ and $k \ge 1$, setting $\alpha_{a, k} := a\alpha_0 - k\alpha_1 \in H_4(G; \mathbb{Z})$ yields
$$\langle \xi_1 \cup \xi_2 \cup \xi_3 \cup \xi_4, \alpha_{a, k} \rangle = a + 2k(\varepsilon t),$$
and therefore
$$S_{\mathrm{star}}(G, \alpha_{a, k}; \eta_1, \eta_2, \eta_3) := \Bigl\{\langle \xi_1 \cup \xi_2 \cup \xi_3 \cup \xi_4, \alpha_{a, k} \rangle : \xi_1 \cup \xi_j = \eta_{j-1}\; (j = 2, 3, 4)\Bigr\} = a + 2k\mathbb{Z}.$$

**Proof.**
By Proposition 1.2(2), $\xi_1 \cup \xi_j = \eta_{j-1}$ in $H^2(G; \mathbb{Z})$ holds if and only if $\xi_1 \wedge \xi_j - e_1 \wedge e_j \in R$ in $\Lambda^2(Q^*)$ for $j = 2, 3, 4$. Assign weights $w(e_i) = 0$ and $w(f_i) = 1$ ($i = 1, 2, 3, 4$); then $R = R_1 \oplus R_2$ is weight-homogeneous with $R_1 = \operatorname{span}_{\mathbb{Z}}(\omega_1, \omega_2, \omega_3)$ and $R_2 = \operatorname{span}_{\mathbb{Z}}(\omega_4, \omega_5, \omega_6)$. Write $\xi_i = \bar{\xi}_i + \beta_i$ with $\bar{\xi}_i \in \operatorname{span}_{\mathbb{Z}}(e_1, e_2, e_3, e_4)$ (weight $0$) and $\beta_i = \sum_{\ell=1}^4 b_{i\ell} f_\ell$ (weight $1$).

- *Weight $0$:* $\bar{\xi}_1 \wedge \bar{\xi}_j = e_1 \wedge e_j$ in $\Lambda^2(e_1, e_2, e_3, e_4)$ for $j = 2, 3, 4$. Hence $\bar{\xi}_1 \in \operatorname{span}(e_1, e_2) \cap \operatorname{span}(e_1, e_3) = \mathbb{Z} e_1$, so $\bar{\xi}_1 = \varepsilon e_1$ ($\varepsilon \in \mathbb{Z} \setminus \{0\}$); then $\varepsilon e_1 \wedge \bar{\xi}_j = e_1 \wedge e_j$ forces $\varepsilon \in \{\pm 1\}$ and $\bar{\xi}_j = \varepsilon e_j + c_j e_1$ for some $c_2, c_3, c_4 \in \mathbb{Z}$.
- *Weight $1$:* For each $j \in \{2, 3, 4\}$,
  $$\varepsilon e_1 \wedge \beta_j + \beta_1 \wedge (\varepsilon e_j + c_j e_1) = e_1 \wedge (\varepsilon \beta_j - c_j \beta_1) - \varepsilon e_j \wedge \beta_1 \in R_1.$$
  In $R_1 = \operatorname{span}(e_1 f_2 + f_1 e_2,\; e_1 f_3 + f_1 e_3,\; e_1 f_4 + f_1 e_4)$, no term $e_j \wedge f_\ell$ with $\ell \in \{2, 3, 4\}$ appears; reading off the coefficient of $e_j \wedge f_\ell$ gives $-\varepsilon b_{1\ell} = 0$, so $b_{12} = b_{13} = b_{14} = 0$. Setting $t := b_{11} \in \mathbb{Z}$, we have $\beta_1 = t f_1$, and the weight-$1$ expression becomes
  $$e_1 \wedge (\varepsilon \beta_j - c_j t f_1) + \varepsilon t\, f_1 \wedge e_j \in R_1.$$
  Since the unique element of $R_1$ with $f_1 \wedge e_k$ coefficients matching $\varepsilon t\, \delta_{kj}$ ($k = 2, 3, 4$) is $\varepsilon t\, (e_1 \wedge f_j + f_1 \wedge e_j)$, we obtain $\varepsilon \beta_j - c_j t f_1 = \varepsilon t f_j$, i.e., $\beta_j = t f_j + \varepsilon c_j t f_1$. Combining with $\bar{\xi}_j = \varepsilon e_j + c_j e_1$ gives $\xi_j = \varepsilon e_j + t f_j + \varepsilon c_j (\varepsilon e_1 + t f_1) = \varepsilon e_j + t f_j + (\varepsilon c_j)\xi_1$ (and renaming $\varepsilon c_j \mapsto c_j$ yields the stated form).
- *Weight $2$:* $\beta_1 \wedge \beta_j = (t f_1) \wedge (t f_j + c_j t f_1) = t^2 f_1 \wedge f_j \in R_2$ holds identically for all $\varepsilon, t, c_j$.

For every such solution, the $c_j \xi_1$ terms wedge to zero against $\xi_1$, so
$$\xi_1 \wedge \xi_2 \wedge \xi_3 \wedge \xi_4 = (\varepsilon e_1 + t f_1) \wedge (\varepsilon e_2 + t f_2) \wedge (\varepsilon e_3 + t f_3) \wedge (\varepsilon e_4 + t f_4).$$
Its weight-$0$ component is $\varepsilon^4 e_1 e_2 e_3 e_4 = e_1 e_2 e_3 e_4$, and its weight-$1$ component is $\varepsilon^3 t(f_1 e_2 e_3 e_4 + e_1 f_2 e_3 e_4 + e_1 e_2 f_3 e_4 + e_1 e_2 e_3 f_4)$. Pairing with $\pi_*(\alpha_{a, k}) = a \pi_*(\alpha_0) - k \pi_*(\alpha_1)$ from Proposition 1.2(3) gives
$$\langle \xi_1 \cup \xi_2 \cup \xi_3 \cup \xi_4, \alpha_{a, k} \rangle = a \cdot 1 - k \cdot \varepsilon^3 t(1 - 1 - 1 - 1) = a + 2k(\varepsilon t).$$
As $\varepsilon \in \{\pm 1\}$ and $t \in \mathbb{Z}$ vary, $\varepsilon t$ ranges over all of $\mathbb{Z}$, giving $a + 2k\mathbb{Z}$. $\blacksquare$

---

### Theorem 1.4 (Explicit Infinite Asymmetric Two-Signed Mapping Degree Sets of Closed $11$-Manifolds) [`PROVED-MOD-CITED`]
For **every** integer $a \in \mathbb{Z}$ and **every** positive integer $k \ge 1$, there exist closed, connected, oriented, smooth $11$-manifolds $M_{a, k}^{11}$ and $N_{a, k}^{11}$ (with $N_{a, k}^{11}$ aspherical, chiral, inflexible, $D(N_{a, k}^{11}, N_{a, k}^{11}) = \{0, 1\}$, and $\|N_{a, k}^{11}\| = 0$) such that
$$D(M_{a, k}^{11}, N_{a, k}^{11}) = \{0\} \cup (a + 2k\mathbb{Z}).$$
In particular, for every $k \ge 2$ and every $a \in \mathbb{Z}$ with $a \not\equiv 0, k \pmod{2k}$ (for example $a = 1, k = 2$, yielding $D(M_{1, 2}^{11}, N_{1, 2}^{11}) = \{0\} \cup (1 + 4\mathbb{Z})$), the set $D(M_{a, k}^{11}, N_{a, k}^{11})$ is an **infinite, asymmetric, two-signed** subset of $\mathbb{Z}$.

**Proof.**
By Proposition 1.2(1), $G$ is finitely presented with $G^{\mathrm{ab}} \cong \mathbb{Z}^8$ free abelian. Applying Lemma 1.1 to $(G, \alpha_{a, k})$ yields a closed, connected, oriented, smooth $4$-manifold $Y_{a, k}^4$ and a map $f \colon Y_{a, k}^4 \to BG$ with $f_* \colon \pi_1(Y_{a, k}^4) \xrightarrow{\sim} G$ and $f_*([Y_{a, k}^4]) = \alpha_{a, k}$. In particular, $H_1(Y_{a, k}^4; \mathbb{Z}) \cong G^{\mathrm{ab}} \cong \mathbb{Z}^8$ is free abelian. Set $\bar{\eta}_\ell := f^*(\eta_\ell) \in H^2(Y_{a, k}^4; \mathbb{Z})$ ($\ell = 1, 2, 3$). By Lemma 1.1(3), $f^*$ is an isomorphism on $H^1$ and injective on $H^2$, so $\bar{\xi}_i = f^*(\xi_i) \in H^1(Y_{a, k}^4; \mathbb{Z})$ satisfies $\bar{\xi}_1 \cup \bar{\xi}_j = \bar{\eta}_{j-1}$ in $H^2(Y_{a, k}^4; \mathbb{Z})$ if and only if $\xi_1 \cup \xi_j = \eta_{j-1}$ in $H^2(G; \mathbb{Z})$, and
$$\langle \bar{\xi}_1 \cup \bar{\xi}_2 \cup \bar{\xi}_3 \cup \bar{\xi}_4, [Y_{a, k}^4] \rangle = \langle f^*(\xi_1 \cup \xi_2 \cup \xi_3 \cup \xi_4), [Y_{a, k}^4] \rangle = \langle \xi_1 \cup \xi_2 \cup \xi_3 \cup \xi_4, \alpha_{a, k} \rangle.$$
Hence $S_{\mathrm{star}}(Y_{a, k}^4; \bar{\eta}_1, \bar{\eta}_2, \bar{\eta}_3) = S_{\mathrm{star}}(G, \alpha_{a, k}; \eta_1, \eta_2, \eta_3) = a + 2k\mathbb{Z}$ by Proposition 1.3. Applying Theorem 2.4 of the companion spin $6$-manifold and chiral bundle note to $(Y_{a, k}^4; \bar{\eta}_1, \bar{\eta}_2, \bar{\eta}_3)$ produces closed, connected, oriented, smooth $11$-manifolds $M_{a, k}^{11}$ and $N_{a, k}^{11}$ (principal $T^3$-bundles over $P^4 \times Y_{a, k}^4$ and $P^4 \times T^4$, respectively, where $P^4$ is a closed orientable hyperbolic $4$-manifold with $\mathrm{Isom}(P^4) = 1$, $b_2(P^4) \ge 3$, and $\mathrm{vol}(P^4) > v_4 \|Y_{a, k}^4\|$) such that $N_{a, k}^{11}$ is aspherical, chiral, inflexible with $\|N_{a, k}^{11}\| = 0$ and
$$D(M_{a, k}^{11}, N_{a, k}^{11}) = \{0\} \cup S_{\mathrm{star}}(Y_{a, k}^4; \bar{\eta}_1, \bar{\eta}_2, \bar{\eta}_3) = \{0\} \cup (a + 2k\mathbb{Z}).$$
Finally, $-(a + 2k\mathbb{Z}) = (-a) + 2k\mathbb{Z}$ equals $a + 2k\mathbb{Z}$ if and only if $2a \equiv 0 \pmod{2k}$, i.e., $a \equiv 0, k \pmod{2k}$; thus whenever $k \ge 2$ and $a \not\equiv 0, k \pmod{2k}$, $\{0\} \cup (a + 2k\mathbb{Z})$ is infinite, contains infinitely many positive and infinitely many negative integers, and is asymmetric. $\blacksquare$

### Corollary 1.5 (Finite Sumsets of Asymmetric Progressions via Connected Sums) [`PROVED-MOD-CITED`]
For any finite collection of pairs $(a_1, k_1), \dots, (a_s, k_s) \in \mathbb{Z} \times \mathbb{Z}_{\ge 1}$, there exist closed, connected, oriented, smooth $11$-manifolds $M^{11}, N^{11}$ such that
$$D(M^{11}, N^{11}) = \bigl(\{0\} \cup (a_1 + 2k_1\mathbb{Z})\bigr) + \cdots + \bigl(\{0\} \cup (a_s + 2k_s\mathbb{Z})\bigr).$$

**Proof.**
Choose a single hyperbolic $4$-manifold $P^4$ with $\mathrm{Isom}(P^4) = 1$, $b_2(P^4) \ge 3$, and $\mathrm{vol}(P^4) > v_4 \max_{1 \le i \le s} \|Y_{a_i, k_i}^4\|$, yielding a single common aspherical target $N^{11}$ over $P^4 \times T^4$ and domains $M_1^{11}, \dots, M_s^{11}$ with $D(M_i^{11}, N^{11}) = \{0\} \cup (a_i + 2k_i\mathbb{Z})$. Since $N^{11}$ is aspherical, $\pi_{10}(N^{11}) = 0$, so by the connected-sum additivity lemma for mapping degree sets (Costoya–Muñoz–Viruel 2024, Lemma 3.1), $M^{11} := M_1^{11} \# \cdots \# M_s^{11}$ satisfies $D(M^{11}, N^{11}) = \sum_{i=1}^s D(M_i^{11}, N^{11})$. $\blacksquare$

> **Remark 1.6 (Remaining Open Question for Arbitrary Asymmetric c.e. Sets)** [`OPEN`]
> Theorem 1.4 settles the existence of infinite asymmetric two-signed mapping degree sets of closed oriented smooth manifolds in dimension $11$, and Corollary 1.5 realizes all finite sumsets of $\{0\} \cup (a_i + 2k_i\mathbb{Z})$. Realizing **one-sided-unbounded** asymmetric two-signed sets such as $\mathbb{Z}_{\le 1}$ (or arbitrary asymmetric two-signed c.e. sets $A \ni 0$) remains `OPEN`: by Proposition 2.5(2) of the companion note, linear families in $S_{\mathrm{star}}$ always produce two-sided arithmetic progressions of even slope, so any realization of $\mathbb{Z}_{\le 1}$ via $S_{\mathrm{star}}$ requires genuinely nonlinear families of solutions in $H^1(Y^4; \mathbb{Z})$.

---

## 2. Universal $\mathrm{TI}(\mathbb{Q})$-Completeness for $(2r - 1)$-Connected Smooth $6r$-Manifolds

Let $r \ge 1$ be any integer. Given an integral bilinear map $B \colon \mathbb{Z}^a \times \mathbb{Z}^b \to \mathbb{Z}^c$ ($a, b, c \ge 1$), let $G(B)_{\mathbb{Q}}$ be the padded Nagata idealization of Section 1 of the companion spin $6$-manifold note, now placed in cohomological degrees **$0, 2r, 4r, 6r$**:
$$G(B)_{\mathbb{Q}} = \mathbb{Q} \cdot 1 \;\oplus\; (X_{\mathbb{Q}} \oplus Y_{\mathbb{Q}}^*)_{2r} \;\oplus\; (Y_{\mathbb{Q}} \oplus X_{\mathbb{Q}}^*)_{4r} \;\oplus\; \mathbb{Q}\omega_{6r}.$$
Since $2r, 4r, 6r$ are all even, $G(B)_{\mathbb{Q}}$ is a finite-dimensional commutative graded $\mathbb{Q}$-algebra satisfying Poincaré duality of formal dimension $6r$, with $G(B)_{\mathbb{Q}}^i = 0$ for all $i \notin \{0, 2r, 4r, 6r\}$ (in particular $G(B)_{\mathbb{Q}}^i = 0$ for $1 \le i \le 2r - 1$ and for $i = 3r$).

### Theorem 2.1 (Stably Framed $(2r - 1)$-Connected Smooth Realization of $G(B)_{\mathbb{Q}}$ in Dimension $6r$) [`PROVED-MOD-CITED`]
For **every** integer $r \ge 1$ and **every** integral bilinear map $B \colon \mathbb{Z}^a \times \mathbb{Z}^b \to \mathbb{Z}^c$ ($a, b, c \ge 1$), there exists a closed, oriented, **$(2r - 1)$-connected**, **stably framed** smooth $6r$-manifold $M^{(r)}(B)$ such that:
1. $H^*(M^{(r)}(B); \mathbb{Q}) \cong_{\mathrm{gr\text{-}Alg}} G(B)_{\mathbb{Q}}$ as graded $\mathbb{Q}$-algebras (in particular $b_i(M^{(r)}(B)) = 0$ for all $i \notin \{0, 2r, 4r, 6r\}$, so $b_{3r}(M^{(r)}(B)) = 0$);
2. all rational Pontryagin classes $p_i(M^{(r)}(B))$ and the signature $\sigma(M^{(r)}(B))$ vanish.

**Proof.**
*Step 1 ($(2r - 1)$-connected finite CW-realization).* Since $G(B)_{\mathbb{Q}}$ is a finite-dimensional simply connected commutative graded $\mathbb{Q}$-algebra with $G(B)_{\mathbb{Q}}^i = 0$ for $1 \le i \le 2r - 1$ and $i > 6r$, Sullivan's spatial realization (Sullivan 1977; Barge 1976, §1) produces a $(2r - 1)$-connected rational space $K_{\mathbb{Q}}$ with $H^*(K_{\mathbb{Q}}; \mathbb{Q}) \cong_{\mathrm{gr\text{-}Alg}} G(B)_{\mathbb{Q}}$. By standard cellular homology decomposition of $(2r - 1)$-connected rational spaces with finite-dimensional homology in degrees $\le 6r$ (Barge 1976, §1), there exists a **finite $(2r - 1)$-connected CW-complex $K$** of dimension $6r$ whose rationalization is $K_{\mathbb{Q}}$; in particular, $H^*(K; \mathbb{Q}) \cong_{\mathrm{gr\text{-}Alg}} G(B)_{\mathbb{Q}}$, with fundamental class $[K]_{\mathbb{Q}} \in H_{6r}(K; \mathbb{Q}) \cong \mathbb{Q}$.

*Step 2 (Rational framed bordism).* By Serre's finiteness theorem (1953), the framed bordism groups $\Omega_q^{\mathrm{fr}}(\mathrm{pt}) \cong \pi_q^s$ are finite for all $q > 0$, while $\Omega_0^{\mathrm{fr}}(\mathrm{pt}) = \mathbb{Z}$. Hence the rational Atiyah–Hirzebruch spectral sequence collapses at $E^2$, giving an isomorphism $\Omega_{6r}^{\mathrm{fr}}(K) \otimes_{\mathbb{Z}} \mathbb{Q} \xrightarrow{\sim} H_{6r}(K; \mathbb{Q})$. Therefore there exist a positive integer $d \ge 1$, a closed oriented **stably framed** smooth $6r$-manifold $M_0^{6r}$, and a continuous map $f_0 \colon M_0^{6r} \to K$ such that $(f_0)_*([M_0^{6r}]) = d \cdot [K]_{\mathbb{Q}} \in H_{6r}(K; \mathbb{Q})$.

*Step 3 (Framed surgery below the middle dimension).* Because $M_0^{6r}$ is stably framed, $f_0$ is covered by a bundle isomorphism $\nu_{M_0} \cong f_0^*(\underline{\mathbb{R}}^N)$. By Browder–Novikov–Wall framed surgery below the middle dimension (Browder 1972, Chapter IV; Wall 1970, Chapter 1), we may perform finitely many framed surgeries on spheres of dimension $\le 3r - 1$ (which embed by general position since $2(3r - 1) + 1 = 6r - 1 < 6r$) to obtain a closed, oriented, stably framed smooth $6r$-manifold $M_1^{6r}$ framed-bordant to $M_0^{6r}$ over $K$ via a **$3r$-connected** map $f_1 \colon M_1^{6r} \to K$ with $(f_1)_*([M_1^{6r}]) = d \cdot [K]_{\mathbb{Q}}$. In particular:
- $\pi_i(M_1^{6r}) \xrightarrow{\sim} \pi_i(K) = 0$ for all $i \le 2r - 1$, so $M_1^{6r}$ is $(2r - 1)$-connected;
- $(f_1)_* \colon H_i(M_1^{6r}; \mathbb{Q}) \xrightarrow{\sim} H_i(K; \mathbb{Q})$ is an isomorphism for all $i < 3r$.

*Step 4 (Simultaneous Lagrangian framed surgery in dimension $3r$).* Let $L := H_{3r}(M_1^{6r}; \mathbb{Z}) / \text{torsion}$, equipped with the unimodular intersection form of $M_1^{6r}$. Since $M_1^{6r}$ is stably framed, all its Pontryagin classes and Wu classes vanish; hence:
- if $r$ is odd, the intersection form on $L$ is unimodular skew-symmetric (so $\operatorname{rank} L = 2k$ and $L \cong \operatorname{Sp}_{2k}(\mathbb{Z})$);
- if $r$ is even, the intersection form on $L$ is unimodular **even** symmetric with signature $\sigma(M_1^{6r}) = \langle L_{3r/2}(0, \dots, 0), [M_1^{6r}] \rangle = 0$ by the Hirzebruch signature theorem; hence if $\operatorname{rank} L = 2k > 0$, the form is indefinite and isomorphic over $\mathbb{Z}$ to $H^{\oplus k}$ (by Milnor's classification of indefinite unimodular forms).

In both cases, if $b_{3r}(M_1^{6r}) = 2k > 0$, there exists a Lagrangian basis $u_1, \dots, u_k \in L$ together with dual classes $y_1, \dots, y_k \in L$ such that $u_i \cdot u_j = 0$ and $u_i \cdot y_j = \delta_{ij}$ for all $1 \le i, j \le k$. Because $f_1 \colon M_1^{6r} \to K$ is $3r$-connected, the relative Hurewicz theorem gives $\pi_{3r+1}(f_1) \xrightarrow{\sim} H_{3r+1}(f_1; \mathbb{Z})$. In the exact sequence $H_{3r+1}(f_1; \mathbb{Z}) \to H_{3r}(M_1^{6r}; \mathbb{Z}) \to H_{3r}(K; \mathbb{Z})$, the right-hand group is finite (as $H_{3r}(K; \mathbb{Q}) = 0$). Therefore there exist positive integers $m_1, \dots, m_k \ge 1$ such that the even multiples $v_i := 2 m_i u_i$ ($i = 1, \dots, k$) all lie in the image of $\pi_{3r+1}(f_1) \to \pi_{3r}(M_1^{6r}) \to H_{3r}(M_1^{6r}; \mathbb{Z})$—hence are spherical and nullhomotopic in $K$.

Since $M_1^{6r}$ is simply connected, $6r \ge 6$, and $v_i \cdot v_j = 0$ for all $i, j$:
- When $r$ is even, $v_i \cdot v_i = 0$ in $\mathbb{Z}$ kills both the self-intersection obstruction and the Euler class $e(\nu(S_i^{3r})) = 0$, which detects $\ker(\pi_{3r-1}(\mathrm{SO}(3r)) \to \pi_{3r-1}(\mathrm{SO}))$.
- When $r$ is odd, the Kervaire–Milnor quadratic refinement $\mu \colon \pi_{3r}(M_1^{6r}) \to \mathbb{Z}/2$ (Wall 1970, Theorem 5.2) satisfies $\mu(x + y) = \mu(x) + \mu(y) + (x \cdot y \bmod 2)$, so $\mu(2 m_i u_i) = 2\mu(m_i u_i) + (m_i u_i \cdot m_i u_i \bmod 2) = 0$; this kills both the $\mathbb{Z}/2$ self-intersection and the $\mathbb{Z}/2$ framing obstruction in $\ker(\pi_{3r-1}(\mathrm{SO}(3r)) \to \pi_{3r-1}(\mathrm{SO}))$.

By Whitney's trick, $v_1, \dots, v_k$ are represented by $k$ pairwise disjoint smoothly embedded $3r$-spheres $S_1^{3r}, \dots, S_k^{3r} \hookrightarrow M_1^{6r}$, each with trivial normal bundle and nullhomotopic in $K$. Performing simultaneous framed surgery on $S_1^{3r}, \dots, S_k^{3r}$ produces a framed cobordism $W^{6r+1}$ over $K$ from $M_1^{6r}$ to a closed, oriented, stably framed smooth $6r$-manifold $M^{(r)}(B)$ with a map $f \colon M^{(r)}(B) \to K$:
- *Connectivity:* $W$ is obtained from $M_1^{6r}$ by attaching $(3r + 1)$-handles and from $M^{(r)}(B)$ by attaching $3r$-handles. Since $2r - 1 \le 3r - 2$ for **every** $r \ge 1$, we have $\pi_i(M^{(r)}(B)) \xrightarrow{\sim} \pi_i(W) \xleftarrow{\sim} \pi_i(M_1^{6r}) = 0$ for all $i \le 2r - 1$; thus $M^{(r)}(B)$ is **$(2r - 1)$-connected**.
- *Rational cohomology:* In $H_*(W, M^{(r)}(B); \mathbb{Q}) \cong \mathbb{Q}^k$ (concentrated in degree $3r$), the connecting map $\partial \colon H_{3r}(W; \mathbb{Q}) \to \mathbb{Q}^k$ is given by intersection with $v_1, \dots, v_k$, which is surjective because $v_i \cdot y_j = 2m_i \delta_{ij}$ is invertible over $\mathbb{Q}$. Hence $b_{3r}(M^{(r)}(B)) = 2k - 2k = 0$, while $b_i(M^{(r)}(B)) = b_i(M_1^{6r}) = b_i(K)$ for all $i < 3r$.
- *Algebra isomorphism:* Since $f_*([M^{(r)}(B)]) = d \cdot [K]_{\mathbb{Q}}$ with $d \neq 0$, the ring homomorphism $f^* \colon H^*(K; \mathbb{Q}) \to H^*(M^{(r)}(B); \mathbb{Q})$ is an isomorphism in degrees $0, 2r$ (and $6r$), and by nondegeneracy of the Poincaré duality pairings on both $K$ and $M^{(r)}(B)$ (which commute with $f^*$ up to the nonzero scalar $d$), $f^*$ is also an isomorphism in degree $4r$. All other rational cohomology groups vanish on both sides. Thus $H^*(M^{(r)}(B); \mathbb{Q}) \cong_{\mathrm{gr\text{-}Alg}} H^*(K; \mathbb{Q}) \cong_{\mathrm{gr\text{-}Alg}} G(B)_{\mathbb{Q}}$, and since $M^{(r)}(B)$ is stably framed, all its Pontryagin classes and signature vanish. $\blacksquare$

---

### Theorem 2.2 (Universal $\mathrm{TI}(\mathbb{Q})$-Completeness of Rational Homotopy Equivalence for $(2r - 1)$-Connected $6r$-Manifolds) [`PROVED-MOD-CITED`]
Fix **any** integer $r \ge 1$. For closed, oriented, $(2r - 1)$-connected smooth $6r$-manifolds (represented by their rational cohomology algebras):
1. Rational homotopy equivalence $M_1 \simeq_{\mathbb{Q}} M_2$ is **polynomial-time equivalent to $\mathrm{TI}(\mathbb{Q})$**.
2. The problem is already **$\mathrm{TI}(\mathbb{Q})$-hard** on the subfamily of **stably framed**, $(2r - 1)$-connected smooth $6r$-manifolds with $b_i = 0$ for all $i \notin \{0, 2r, 4r, 6r\}$.

**Proof.**
Set $k := 2r \ge 2$. Every closed $(k - 1)$-connected manifold of dimension $6r$ satisfies $6r \le 8r - 2 = 4k - 2$ (for every $r \ge 1$), and is therefore **rationally formal** by Miller (1979, Main Theorem). By Sullivan's rational homotopy theory (Sullivan 1977), two closed $(2r - 1)$-connected $6r$-manifolds $M_1, M_2$ satisfy
$$M_1 \simeq_{\mathbb{Q}} M_2 \iff H^*(M_1; \mathbb{Q}) \cong_{\mathrm{gr\text{-}Alg}} H^*(M_2; \mathbb{Q}).$$

*(Hardness):* Given an instance $(B_1, B_2)$ of $\mathrm{TI}(\mathbb{Q})$, compress to concise bilinear maps of dimensions $(a_i, b_i, c_i)$ via Gaussian elimination over $\mathbb{Q}$. If $(a_1, b_1, c_1) \neq (a_2, b_2, c_2)$, output $(S^{6r}, S^{2r} \times S^{4r})$; if both are zero, output $(S^{6r}, S^{6r})$. Otherwise $a_1 = a_2 = a \ge 1, b_1 = b_2 = b \ge 1, c_1 = c_2 = c \ge 1$, and clearing denominators yields integral bilinear maps $\widetilde{B}_1, \widetilde{B}_2 \colon \mathbb{Z}^a \times \mathbb{Z}^b \to \mathbb{Z}^c$ with $(\widetilde{B}_i)_{\mathbb{Q}} \cong_{\mathrm{TI}(\mathbb{Q})} B_i$. By Theorem 2.1, Lemma 1.1 of the companion spin $6$-manifold note (graded–ungraded rigidity for socle-degree-$3$ Poincaré duality algebras, rescaling degrees by $2r$), and ungraded Gorenstein $\mathrm{TI}(\mathbb{Q})$-completeness,
$$B_1 \cong_{\mathrm{TI}(\mathbb{Q})} B_2 \iff G(\widetilde{B}_1)_{\mathbb{Q}} \cong_{\mathrm{Alg}} G(\widetilde{B}_2)_{\mathbb{Q}} \iff G(\widetilde{B}_1)_{\mathbb{Q}} \cong_{\mathrm{gr\text{-}Alg}} G(\widetilde{B}_2)_{\mathbb{Q}} \iff M^{(r)}(\widetilde{B}_1) \simeq_{\mathbb{Q}} M^{(r)}(\widetilde{B}_2).$$
The rational cohomology algebra $G(\widetilde{B}_i)_{\mathbb{Q}}$ has dimension $O((a + b)^2 + c)$ and is computable in polynomial time from $(B_1, B_2)$.

*(Upper bound):* Let $M_1, M_2$ be any two closed $(2r - 1)$-connected $6r$-manifolds.
- For **all $r \ge 1$**, graded isomorphism of finite-dimensional graded $\mathbb{Q}$-algebras $H^*(M_1; \mathbb{Q}) \cong_{\mathrm{gr\text{-}Alg}} H^*(M_2; \mathbb{Q})$ reduces in polynomial time to $\mathrm{TI}(\mathbb{Q})$ by Grochow–Qiao (2023, Theorem 1.1 and Section 3, via the color-gadget reduction for graded/block-structured $3$-tensors).
- Moreover, whenever **$r$ is odd** (or whenever $b_{3r}(M_1) = b_{3r}(M_2) = 0$), every intermediate pairing $H^i \times H^{6r-i} \to \mathbb{Q}\omega$ ($2r < i < 3r$) and the symplectic pairing $H^{3r} \times H^{3r} \to \mathbb{Q}\omega$ (for $r$ odd) admits a similitude of every multiplier $\lambda \in \mathbb{Q}^\times$, while all other products involving $H^i$ ($2r < i < 4r$) vanish (since $i + j \in (4r, 6r)$ has $H^{i+j} = 0$). Thus $H^*(M_1; \mathbb{Q}) \cong_{\mathrm{gr\text{-}Alg}} H^*(M_2; \mathbb{Q})$ holds if and only if $b_i(M_1) = b_i(M_2)$ for all $2r < i \le 3r$ and $H^{(2r)}(M_1; \mathbb{Q}) \cong_{\mathrm{Alg}} H^{(2r)}(M_2; \mathbb{Q})$ as **ungraded** $\mathbb{Q}$-algebras (by Lemma 1.1 of the companion note), which reduces directly to $\mathrm{TI}(\mathbb{Q})$ via the multiplication-tensor reduction. *(For $r$ even and $b_{3r} > 0$, the symmetric middle-dimensional intersection form $Q_M$ on $H^{3r}$ is coupled to $H^{(2r)}$ via the shared multiplier $\lambda \in \mathbb{Q}^\times$, so preserving the grading is essential and is handled by Grochow–Qiao's graded reduction above.)* $\blacksquare$

---

### Corollary 2.3 (Dimensional Trichotomy in Dimensions $6r$, $r \ge 1$) [`PROVED-MOD-CITED`]
For every integer $r \ge 1$, the classification problems for closed oriented smooth $6r$-manifolds exhibit a sharp three-way algorithmic trichotomy:
1. **Non-simply connected ($\pi_1 \neq 1$):** Diffeomorphism and homeomorphism are **undecidable** (Markov 1958).
2. **Simply connected (and in particular $(2r - 1)$-connected):** Integral diffeomorphism and homeomorphism are **decidable** (Wall 1966 and Jupp 1973 for $r = 1$ with torsion-free homology; Sullivan 1977 + Grunewald–Segal 1980, as recorded in Weinberger 2005, for general simply connected smooth $n$-manifolds with $n \ge 5$).
3. **Rational homotopy equivalence on $(2r - 1)$-connected smooth $6r$-manifolds:** **$\mathrm{TI}(\mathbb{Q})$-complete** (Theorem 2.2), whose decidability is a major open problem equivalent to finite-dimensional $\mathbb{Q}$-algebra isomorphism.

**Proof.**
Combine Markov (1958) for (1), Wall (1966), Jupp (1973), Sullivan (1977), Grunewald–Segal (1980), and Weinberger (2005) for (2), and Theorem 2.2 for (3). $\blacksquare$

---

## References
- J. Barge (1976), *Structures différentiables sur les types d'homotopie rationnelle simplement connexes*, Ann. Sci. ÉNS **9**, 469–501.
- W. Browder (1972), *Surgery on Simply-Connected Manifolds*, Ergebnisse der Mathematik **65**, Springer.
- C. Costoya, V. Muñoz, and A. Viruel (2024), *Realizable sets of mapping degrees*, preprint.
- J. A. Grochow and Y. Qiao (2023), *On the complexity of isomorphism problems for tensors, groups, and polynomials I: Tensor Isomorphism-completeness*, SIAM J. Comput. **52**, 568–617.
- F. Grunewald and D. Segal (1980), *Some general algorithms. I: Arithmetic groups*, Ann. of Math. **112**, 531–583.
- P. E. Jupp (1973), *Classification of certain $6$-manifolds*, Proc. Cambridge Philos. Soc. **73**, 293–300.
- A. A. Markov (1958), *Insolubility of the problem of homeomorphy*, Proc. ICM 1958, 300–306.
- T. J. Miller (1979), *On the formality of $(k - 1)$-connected compact manifolds of dimension less than or equal to $4k - 2$*, Illinois J. Math. **23**, 253–258.
- J.-P. Serre (1953), *Groupes d'homotopie et classes de groupes abéliens*, Ann. of Math. **58**, 258–294.
- D. Sullivan (1977), *Infinitesimal computations in topology*, Publ. Math. IHÉS **47**, 269–331.
- R. Thom (1954), *Quelques propriétés globales des variétés différentiables*, Comment. Math. Helv. **28**, 17–86.
- C. T. C. Wall (1966), *Classification problems in differential topology. V. On certain $6$-manifolds*, Invent. Math. **1**, 355–374.
- C. T. C. Wall (1970), *Surgery on Compact Manifolds*, London Math. Soc. Monographs **1**, Academic Press.
- S. Weinberger (2005), *Computers, Rigidity, and Moduli*, Princeton University Press.
