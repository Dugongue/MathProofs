# Round 8 (Slot 2) Report: First-Order Schottky & Gerbe Obstructions, Intrinsic Unobstructedness, and the Integral-Hodge Parity No-Go for $v = \cos(\theta)$ on Abelian Fourfolds

**Verification Script:** `work/r8_e_schottky_and_linfty.py` (all symbolic assertions exit `0`).

---

## Executive Verdict

Round 7 unconditionally killed Buchweitz–Flenner semiregularity for Markman's $A_4 \to A_8$ machine via the **Exact Semiregularity–Obstruction Conservation Law**, while constructing an explicit simple derived object
$$\mathcal{E} := \mathrm{Cone}\Big(\mathcal{O}_{X_4} \xrightarrow{\;\phi\;} F\Big)[-1] \in D^b\big(\mathrm{Jac}(C_4)\big), \qquad F := i_* I_{p/W_2}(C_{q_1} + C_{q_3}),$$
with $v(\mathcal{E}) = \cos(\theta)$, $\mathrm{hom}(\mathcal{E}, \mathcal{E}) = 1$, $\mathrm{ext}^1(\mathcal{E}, \mathcal{E}) = 11$, and $\mathrm{ext}^2(\mathcal{E}, \mathcal{E}) = 28$.

**In Round 8, we test whether $\mathcal{E}$ — or *any* object realizing $v = \cos(\theta)$ — can deform off the Jacobian locus $\mathcal{J}_4 \subset \mathcal{A}_4$ and across the 16-dimensional split-Weil moduli space $\mathfrak{m}_4 = \ker(o_{\cos\theta}) \subset HT^2(X_4)$. We obtain three decisive results:**

1. **Test 1 — First-Order Schottky Obstruction of $\mathcal{E}$ (`PROVED / NO-GO`):**
   Taking the cone $\mathcal{E} = \mathrm{Cone}(\mathcal{O}_{X_4} \to F)[-1]$ **does NOT cancel** the Schottky obstruction of $W_2 \subset \mathrm{Jac}(C_4)$. Via the exact filtration on $\mathrm{Ext}^2_{X_4}(i_* G, i_* G)$ from $L i^* i_* G$, we prove the **Obstruction Transfer Theorem**: for every commutative deformation $\xi \in H^1(X_4, T_{X_4})$,
   $$\kappa_{\mathcal{E}}(\xi) = 0 \implies \kappa_F(\xi) \in \mathrm{im}(\phi_*) \cap \ker(\pi_{0, 2}) = \{0\} \implies \mathrm{pr}_N(i^*\xi) = 0 \in H^1(W_2, N_{W_2/X_4}).$$
   By Kempf–Fantechi and Macdonald, $\ker(\mathrm{pr}_N \circ i^*) = T_{[X_4]} \mathcal{J}_4$ ($\dim = 9$). Hence along the unique Schottky normal direction $\xi_{\mathrm{Sch}} \in T_{[X_4]} \mathcal{A}_4 / T_{[X_4]} \mathcal{J}_4$:
   $$\kappa_{\mathcal{E}}(\xi_{\mathrm{Sch}}) \;\neq\; 0 \quad \in \mathrm{Ext}^2_{X_4}(\mathcal{E}, \mathcal{E}).$$
   Thus $\mathcal{E}$ is **already obstructed at first order** from leaving the Jacobian hypersurface $\mathcal{J}_4 \subset \mathcal{A}_4$.

2. **Test 2 — Coupled Poisson+Gerbe Obstructions & Intrinsic Unobstructedness (`PROVED & VERIFIED BY SYMPY / NO-GO`):**
   - Inside $HT^2(X_4) = H^0(\Lambda^2 T_{X_4}) \oplus H^1(T_{X_4}) \oplus H^2(\mathcal{O}_{X_4})$, the 16-dimensional kernel $\mathfrak{m}_4 = \ker(o_{\cos\theta})$ splits canonically as
     $$\mathfrak{m}_4 \;=\; \mathrm{Sym}^2(V) \;\oplus\; \Delta_\theta(\Lambda^2 V), \qquad \dim = 10 + 6 = 16,$$
     where $\Delta_\theta(\Lambda^2 V) = \{(\beta, 0, \alpha_\beta) : \alpha_{ij} = \beta_{ij}\}$ couples Poisson and gerbe deformations diagonally.
   - By naturality of $\kappa_{(-)}(\beta, 0, \alpha_\beta)$ on $a : \mathcal{E} \to \mathcal{O}_{X_4}$, we get $a \circ \kappa_{\mathcal{E}}(\beta, 0, \alpha_\beta) = a^*(\alpha_\beta) \in \mathrm{Ext}^2(\mathcal{E}, \mathcal{O}_{X_4})$, where $\mathrm{rank}(a^*) = 6 - 1 = 5$ (its 1-dimensional kernel is $\mathrm{im}(\phi^*) = \Lambda^2 K \subset H^2(\mathcal{O}_{X_4})$). Because $a_* \circ \kappa_{\mathcal{E}} = 0$ on $\mathrm{Sym}^2(V)$, the Schottky obstruction and the 5-dimensional gerbe obstruction are **linearly independent**, proving
     $$\mathrm{rank}\big(\kappa_{\mathcal{E}}|_{\mathfrak{m}_4}\big) \;\in\; \{6,\; 7\}, \qquad \dim\ker\big(\kappa_{\mathcal{E}}|_{\mathfrak{m}_4}\big) = \dim\ker(\sigma_{\mathcal{E}}) \;\in\; \{9,\; 10\}.$$
   - **Sharp Contrast — Intrinsic $L_\infty$-Unobstructedness (`PROVED`):** On a fixed $X_4 = \mathrm{Jac}(C_4)$ (and over the entire 9-dimensional Jacobian locus $\mathcal{J}_4$), $\mathcal{E}$ is **completely unobstructed**: the explicit 11-dimensional smooth family $(x, L, \{q_1, q_3\}, p) \in X_4 \times \hat{X}_4 \times \mathcal{U}_3$ surjects onto $\mathrm{Ext}^1_{X_4}(\mathcal{E}, \mathcal{E}) \cong \mathbb{C}^{11}$. Hence the intrinsic Yoneda cup-square $Q_{\mathrm{Yon}} : \mathrm{Ext}^1(\mathcal{E}, \mathcal{E}) \to \mathrm{Ext}^2(\mathcal{E}, \mathcal{E})$ and all higher intrinsic $L_\infty$/Massey products **vanish identically** on $\mathrm{Ext}^1_{X_4}(\mathcal{E}, \mathcal{E})$. The failure is **100% ambient** ($\kappa_{\mathcal{E}}|_{\mathfrak{m}_4} \neq 0$), not intrinsic.

3. **Test 3 — Global Existence No-Go for $v = \cos(\theta), \sin(\theta)$ (and ALL Odd $m = A^2 + B^2$) on Very General PPAVs $X_4$ (`PROVED & VERIFIED BY SYMPY / NO-GO`):**
   - **Integral-Hodge Parity No-Go (via Engel–de Gaay Fortman–Schreieder, 2025):** For *any* object $\mathcal{E}' \in D^b(X_4)$ (simple or not, Bridgeland-stable or not) with $v(\mathcal{E}') = A\cos(\theta) + B\sin(\theta)$ on a PPAV $(X_4, \theta)$, the algebraic 1-cycle $c_2(\mathcal{E}') \cdot \theta \in CH^3(X_4)$ has cohomology class $3(A + B^2)\gamma_3$, which is an **odd** multiple of the minimal curve class $\gamma_3 = \theta^3/6$ whenever $m = A^2 + B^2$ is **odd** (including **both** $v = \cos\theta$ and $v = \sin\theta$). By Engel–de Gaay Fortman–Schreieder (2025), every algebraic 1-cycle on a very general PPAV $(X_4, \theta) \in \mathcal{A}_4$ is an **even** multiple of $\gamma_3$. Therefore **NO object $\mathcal{E}' \in D^b(X_4)$ with odd $m = A^2 + B^2$ exists on a very general PPAV $X_4 \in \mathcal{A}_4$**, and **NO** such object on $\mathrm{Jac}(C_4)$ can deform off $\mathcal{J}_4$ to a very general PPAV!
   - **DT4 Virtual Dimension & Two-Spinor Quotient Algebra (`PROVED & VERIFIED BY SYMPY`):** For any simple object $\mathcal{E}'$ with $v = A\cos\theta + B\sin\theta$, the Oh–Thomas / DT4 complex virtual dimension is $\mathrm{vdim}_{\mathbb{C}}(\mathcal{M}_{X_4}(v)) = 1 - 4Dm \le -3 < 0$ (and $\le -7$ for the smallest surviving even case $m = 2$). Moreover, any object with $\kappa_{\mathcal{E}'}|_{\mathfrak{m}_4} = 0$ must have its $(X_4 \times \hat{X}_4)$-orbit algebra $\Phi^* : \Lambda^*(V \oplus \bar{V}) \to \mathrm{Ext}^*(\mathcal{E}', \mathcal{E}')$ factor through the two-spinor fiber-product algebra $R^* = \Lambda^*(V \oplus \bar{V})/\langle \mathfrak{m}_4 \rangle \cong \Lambda^*(L_+) \times_{\mathbb{C}} \Lambda^*(L_-)$ (Hilbert series $(1, 8, 12, 8, 2)$), forcing a Serre-orthogonal splitting $\mathrm{Ext}^*(\mathcal{E}', \mathcal{E}') = W^* \oplus_\perp K^*$ with $\dim K^2 = \dim\ker(\sigma) \ge 8Dm + 2$ ($\ge 18$ for $m \ge 2$ even).

---

## 1. Exact Decomposition of $\mathfrak{m}_4 \subset HT^2(X_4)$ (`PROVED & VERIFIED BY SYMPY`)

Let $V := H^0(X_4, T_{X_4}) \cong \mathbb{C}^4$ and $\bar{V} := H^1(X_4, \mathcal{O}_{X_4}) \cong \mathbb{C}^4$, with principal polarization $\theta = \sum_{j=1}^4 dz_j \wedge d\bar{z}_j \in H^{1,1}(X_4)$. In Hochschild cohomology
$$HT^2(X_4) = \Lambda^2(V \oplus \bar{V}) = \underbrace{H^0(\Lambda^2 T_{X_4})}_{\Lambda^2 V,\; \dim 6} \;\oplus\; \underbrace{H^1(T_{X_4})}_{V \otimes \bar{V},\; \dim 16} \;\oplus\; \underbrace{H^2(\mathcal{O}_{X_4})}_{\Lambda^2 \bar{V},\; \dim 6},$$
explicit exterior-algebra computation in `work/r8_e_schottky_and_linfty.py` verifies that for both $v = \cos(\theta) = 1 - \gamma_2 + \gamma_4$ and $v = \sin(\theta) = \gamma_1 - \gamma_3$:
1. $\mathrm{rank}(o_v) = 12$ and $\dim\ker(o_v) = 16$, with identical kernel $\mathfrak{m}_4 := \ker(o_{\cos\theta}) = \ker(o_{\sin\theta})$.
2. In coordinates $\eta = (\beta, \xi, \alpha)$ ($\beta = \sum_{i<j} \beta_{ij}\,\partial_i \wedge \partial_j$, $\xi = \sum_{i,j} \xi_{ij}\,\partial_i \otimes d\bar{z}_j$, $\alpha = \sum_{i<j} \alpha_{ij}\,d\bar{z}_i \wedge d\bar{z}_j$):
   $$\eta \in \mathfrak{m}_4 \;\Longleftrightarrow\; \xi_{ij} = \xi_{ji} \;\text{ and }\; \alpha_{ij} = \beta_{ij} \quad (\forall\, i, j).$$
   Thus $\mathfrak{m}_4$ splits canonically as:
   $$\mathfrak{m}_4 \;=\; \underbrace{\mathrm{Sym}^2(V)}_{T_{[X_4]} \mathcal{A}_4,\; \dim 10} \;\oplus\; \underbrace{\Delta_\theta(\Lambda^2 V)}_{\text{coupled } (\beta, 0, \alpha_\beta),\; \dim 6}.$$
   Neither pure gerbe deformations $(0, 0, \alpha)$ nor pure Poisson deformations $(\beta, 0, 0)$ lie in $\mathfrak{m}_4$; only their diagonal coupling $\Delta_\theta(\Lambda^2 V)$ preserves $\cos(\theta)$ and $\sin(\theta)$.

---

## 2. Test 1: First-Order Obstruction Along the Schottky Normal Direction $\xi_{\mathrm{Sch}}$ (`PROVED / NO-GO`)

Recall our exact triangle on $X_4 = \mathrm{Jac}(C_4)$ ($C_4$ smooth non-hyperelliptic of genus $4$):
$$\mathcal{E} \xrightarrow{\;a\;} \mathcal{O}_{X_4} \xrightarrow{\;\phi\;} F \xrightarrow{\;b\;} \mathcal{E}[1], \qquad F := i_* G, \quad G := I_{p/W_2}(D), \quad D = C_{q_1} + C_{q_3}.$$

### Theorem 1 (Exact Obstruction Transfer & Schottky First-Order Kill) (`PROVED / NO-GO`)
*For every commutative first-order deformation $\xi \in H^1(X_4, T_{X_4})$:*
$$\kappa_{\mathcal{E}}(\xi) = 0 \quad \Longleftrightarrow \quad \xi \in T_{[X_4]} \mathcal{J}_4.$$
*In particular, for the unique Schottky normal direction $\xi_{\mathrm{Sch}} \in T_{[X_4]} \mathcal{A}_4 / T_{[X_4]} \mathcal{J}_4$, we have $\kappa_{\mathcal{E}}(\xi_{\mathrm{Sch}}) \neq 0$ in $\mathrm{Ext}^2_{X_4}(\mathcal{E}, \mathcal{E})$, and $\mathrm{rank}\big(\kappa_{\mathcal{E}}|_{T_{[X_4]}\mathcal{A}_4}\big) = 1$.*

**Proof:**
1. **Naturality on the Cone Triangle:** For any $\xi \in H^1(X_4, T_{X_4})$, the first-order obstruction $\kappa_{(-)}(\xi) = (\xi \lrcorner \mathrm{At}(-)) : \mathrm{id}_{D^b(X_4)} \to [2]$ is a natural transformation (Huybrechts–Thomas 2010). Applying naturality to $b : F \to \mathcal{E}[1]$ yields
   $$b_* \big(\kappa_F(\xi)\big) = b \circ \kappa_F(\xi) = \pm \kappa_{\mathcal{E}}(\xi)[1] \circ b \quad \in \mathrm{Ext}^3_{X_4}(F, \mathcal{E}).$$
   Hence $\kappa_{\mathcal{E}}(\xi) = 0 \implies \kappa_F(\xi) \in \ker(b_*) = \mathrm{im}\big(\phi_* : \mathrm{Ext}^2_{X_4}(F, \mathcal{O}_{X_4}) \to \mathrm{Ext}^2_{X_4}(F, F)\big)$.

2. **Filtration Separation via $\pi_{0, 2}$:** Because $i : W_2 \hookrightarrow X_4$ is a regular embedding of codimension $2$ with $\det N_{W_2/X_4} = K_{W_2}$, the Koszul resolution gives $\mathcal{H}^{-k}(L i^* i_* G) \cong G \otimes \Lambda^k N_{W_2/X_4}^\vee$ ($k = 0, 1, 2$) for every coherent sheaf $G$ on $W_2$. By $L i^* \dashv i_*$, $\mathrm{Ext}^2_{X_4}(F, F) \cong \mathrm{Hom}_{D^b(W_2)}(L i^* i_* G, G[2])$, which carries a canonical projection by restriction to $\mathcal{H}^{-2}(L i^* i_* G)[2] = (G \otimes K_{W_2}^\vee)[2]$:
   $$\pi_{0, 2} : \mathrm{Ext}^2_{X_4}(F, F) \longrightarrow \mathrm{Hom}_{W_2}(G \otimes K_{W_2}^\vee, G) = H^0(W_2, K_{W_2}) \cong \mathbb{C}^6.$$
   - **On $\kappa_F(\xi)$:** Under $L i^* \dashv i_*$, $\kappa_F(\xi)$ corresponds to the composition $L i^* i_* G \xrightarrow{\widetilde{\mathrm{At}}} G \otimes \Omega^1_{X_4}|_{W_2}[1] \xrightarrow{\mathrm{id}_G \otimes i^*\xi} G[2]$. Precomposing with $(G \otimes K_{W_2}^\vee)[2] \to L i^* i_* G$ factors through
     $$\mathrm{Hom}_{D^b(W_2)}\big((G \otimes K_{W_2}^\vee)[2],\; G \otimes \Omega^1_{X_4}|_{W_2}[1]\big) = \mathrm{Ext}^{-1}_{W_2}(G \otimes K_{W_2}^\vee, G \otimes \Omega^1_{X_4}|_{W_2}) = 0.$$
     Therefore **$\pi_{0, 2}(\kappa_F(\xi)) = 0$ for every $\xi \in H^1(X_4, T_{X_4})$**.
   - **On $\mathrm{im}(\phi_*)$:** By Grothendieck–Verdier duality ($i^! \mathcal{O}_{X_4} = K_{W_2}[-2]$), $\mathrm{Ext}^2_{X_4}(F, \mathcal{O}_{X_4}) \cong \mathrm{Hom}_{W_2}(G, K_{W_2}) = H^0(W_2, K_{W_2}(-D)) \cong \mathbb{C}^1$ (Round 7, Section 3). Any nonzero $\psi \in \mathrm{Ext}^2_{X_4}(F, \mathcal{O}_{X_4})$ corresponds to a nonzero section $\tilde{\psi} \in H^0(W_2, K_{W_2}(-D))$, and under $L i^*$, the counit $i_* K_{W_2} \to \mathcal{O}_{X_4}[2]$ restricts on $\mathcal{H}^{-2}$ to $\mathrm{id}_{\mathcal{O}_{W_2}}$. Thus
     $$\pi_{0, 2}\big(\phi_*(\psi)\big) = \bar{\phi} \cdot \tilde{\psi} \;\neq\; 0 \quad \in H^0(W_2, K_{W_2}),$$
     since $W_2$ is integral and both $\bar{\phi} \in H^0(W_2, I_{p/W_2}(D))$ and $\tilde{\psi} \in H^0(W_2, K_{W_2}(-D))$ are nonzero.
   - Consequently, $\mathrm{im}(\phi_*) \cap \ker(\pi_{0, 2}) = \{0\}$, forcing **$\kappa_{\mathcal{E}}(\xi) = 0 \implies \kappa_F(\xi) = 0$**!

3. **Normal-Bundle Projection $\pi_{1, 1}$ and Kempf–Fantechi:** On $\ker(\pi_{0, 2}) = \mathrm{Hom}_{D^b(W_2)}(\tau_{\ge -1} L i^* i_* G, G[2])$, restriction to $\mathcal{H}^{-1}(L i^* i_* G)[1] = (G \otimes N_{W_2/X_4}^\vee)[1]$ gives $\pi_{1, 1} : \ker(\pi_{0, 2}) \to \mathrm{Ext}^1_{W_2}(G, G \otimes N_{W_2/X_4})$. Because $\mathrm{At}_{X_4}(i_* G)$ restricts on $\mathcal{H}^{-1}$ to $\mathrm{id}_G \otimes \iota_{N^\vee}$ (the conormal inclusion $N_{W_2/X_4}^\vee \hookrightarrow \Omega^1_{X_4}|_{W_2}$), we obtain
   $$\pi_{1, 1}\big(\kappa_F(\xi)\big) = \mathrm{id}_G \otimes \mathrm{pr}_N(i^*\xi) \;\in\; H^1(W_2, N_{W_2/X_4}) \hookrightarrow \mathrm{Ext}^1_{W_2}(G, G \otimes N_{W_2/X_4}),$$
   where the injection $H^1(W_2, \mathcal{H}om(G, G \otimes N_{W_2/X_4})) \hookrightarrow \mathrm{Ext}^1_{W_2}(G, G \otimes N_{W_2/X_4})$ is the edge map of the local-to-global spectral sequence.
   From the long exact sequence of $0 \to T_{W_2} \to T_{X_4}|_{W_2} \xrightarrow{\mathrm{pr}_N} N_{W_2/X_4} \to 0$:
   - Macdonald's theorem gives an isomorphism $i^* : H^1(X_4, T_{X_4}) \xrightarrow{\sim} H^1(W_2, T_{X_4}|_{W_2}) \cong \mathbb{C}^{16}$;
   - Kempf–Fantechi gives $H^1(W_2, T_{W_2}) \cong H^1(C_4, T_{C_4}) \cong \mathbb{C}^9$, mapping injectively via the Torelli differential $d\tau$ onto $T_{[X_4]} \mathcal{J}_4 \subset T_{[X_4]} \mathcal{A}_4$.
   Hence $\ker(\mathrm{pr}_N \circ i^*) = T_{[X_4]} \mathcal{J}_4$, proving $\kappa_{\mathcal{E}}(\xi_{\mathrm{Sch}}) \neq 0$. Conversely, every deformation of $C_4$ deforms $(X_4, W_2, q_1, q_2, q_3, F, \phi)$ and hence $\mathcal{E}$ to all orders over $\mathcal{J}_4$, so $\kappa_{\mathcal{E}}|_{T_{[X_4]}\mathcal{J}_4} = 0$. $\blacksquare$

---

## 3. Test 2: Coupled Poisson+Gerbe Directions $\Delta_\theta(\Lambda^2 V)$ & Intrinsic $L_\infty$-Formality (`PROVED & VERIFIED BY SYMPY`)

### 3.1 First-Order Obstruction on $\Delta_\theta(\Lambda^2 V) \subset \mathfrak{m}_4$ (`PROVED & VERIFIED BY SYMPY / NO-GO`)

**Theorem 2 (`PROVED & VERIFIED BY SYMPY`).** *On the 6-dimensional coupled Poisson+gerbe subspace $\Delta_\theta(\Lambda^2 V) \subset \mathfrak{m}_4$, the obstruction map $\kappa_{\mathcal{E}}$ has rank at least $5$. Combined with Theorem 1:*
$$\mathrm{rank}\big(\kappa_{\mathcal{E}}|_{\mathfrak{m}_4}\big) \;\in\; \{6,\; 7\}, \qquad \dim\ker\big(\kappa_{\mathcal{E}}|_{\mathfrak{m}_4}\big) \;=\; \dim\ker(\sigma_{\mathcal{E}}) \;\in\; \{9,\; 10\}.$$

**Proof:**
1. Every $\eta = (\beta, \xi, \alpha) \in HT^2(X_4) \cong HH^2(X_4)$ defines a natural transformation $\kappa_{(-)}(\eta) : \mathrm{id}_{D^b(X_4)} \to [2]$. Since $\mathrm{At}(\mathcal{O}_{X_4}) = 0$, we have $\kappa_{\mathcal{O}_{X_4}}(\beta, 0, \alpha_\beta) = \alpha_\beta \cdot \mathrm{id}_{\mathcal{O}_{X_4}} \in H^2(X_4, \mathcal{O}_{X_4})$.
2. Applying naturality to $a : \mathcal{E} \to \mathcal{O}_{X_4}$ gives
   $$a_* \big(\kappa_{\mathcal{E}}(\beta, 0, \alpha_\beta)\big) = a \circ \kappa_{\mathcal{E}}(\beta, 0, \alpha_\beta) = \alpha_\beta \circ a = a^*(\alpha_\beta) \;\in\; \mathrm{Ext}^2_{X_4}(\mathcal{E}, \mathcal{O}_{X_4}).$$
3. From the long exact sequence $\mathrm{Ext}^2(F, \mathcal{O}_{X_4}) \xrightarrow{\phi^*} H^2(\mathcal{O}_{X_4}) \xrightarrow{a^*} \mathrm{Ext}^2(\mathcal{E}, \mathcal{O}_{X_4})$, Round 7 proved $\dim\mathrm{Ext}^2(F, \mathcal{O}_{X_4}) = 1$ and $\phi^*$ is injective (Serre dual to the surjection $\Lambda^2 H^1(\mathcal{O}_{C_4}) \twoheadrightarrow \Lambda^2 H^1(C_4, \mathcal{O}(q_1+q_3)) \cong \mathbb{C}$). Thus $\dim\ker(a^*) = 1$ (spanned by the decomposable bivector $\alpha_0 \in \Lambda^2 K$, where $K = \ker(H^1(\mathcal{O}_{C_4}) \twoheadrightarrow H^1(\mathcal{O}(q_1+q_3)))$), and $\mathrm{rank}(a^*) = 6 - 1 = 5$.
4. Because $\beta \mapsto \alpha_\beta$ is an isomorphism $\Lambda^2 V \xrightarrow{\sim} H^2(\mathcal{O}_{X_4})$, $\mathrm{rank}(a_* \circ \kappa_{\mathcal{E}}|_{\Delta_\theta(\Lambda^2 V)}) = 5$. Meanwhile, on $\mathrm{Sym}^2(V) = T_{[X_4]}\mathcal{A}_4$, $a_* \circ \kappa_{\mathcal{E}}(\xi) = \kappa_{\mathcal{O}_{X_4}}(\xi) \circ a = 0$. Therefore the 1-dimensional image $\kappa_{\mathcal{E}}(\mathrm{Sym}^2(V)) \subset \ker(a_*)$ and the 5-dimensional image of the complement of $\mathbb{C} \cdot (\beta_0, 0, \alpha_0)$ in $\Delta_\theta(\Lambda^2 V)$ are **linearly independent** in $\mathrm{Ext}^2(\mathcal{E}, \mathcal{E})$, yielding $\mathrm{rank}(\kappa_{\mathcal{E}}|_{\mathfrak{m}_4}) \in \{6, 7\}$. The Conservation Law $\dim\ker(\sigma_{\mathcal{E}}) + \mathrm{rank}(\kappa_{\mathcal{E}}|_{\mathfrak{m}_4}) = 16$ then gives $\dim\ker(\sigma_{\mathcal{E}}) \in \{9, 10\}$. $\blacksquare$

*(Remark on the 6th direction $(\beta_0, 0, \alpha_0)$: SymPy verifies that under the principal polarization $\theta$, $\beta_0 = \Theta_2^{-1}(\alpha_0)$ has Hodge dual $*\beta_0 = \omega_1 \wedge \omega_2 \in \Lambda^2 W = \pi_{0, 2}(\mathrm{im}\,\phi_*)$, where $W = H^0(\omega_{C_4}(-q_1 - q_3)) = K^\perp$, and $\sigma_F(\kappa_F(\beta_0, 0, \alpha_0)) = (\alpha_0, 0, 0) = \sigma_F(\phi_*(\psi))$. Whether $\kappa_{\mathcal{E}}(\beta_0, 0, \alpha_0) = 0$ or $\neq 0$ leaves $\mathrm{rank}(\kappa_{\mathcal{E}}|_{\mathfrak{m}_4}) \in \{6, 7\}$ unchanged and cannot rescue deformations over $\mathfrak{m}_4$.)*

### 3.2 Intrinsic Deformation Theory & Yoneda Cup-Square $Q_{\mathrm{Yon}}$ on Fixed $X_4 = \mathrm{Jac}(C_4)$ (`PROVED`)

**Proposition 3 (Intrinsic Unobstructedness of $\mathcal{E}$ on $\mathrm{Jac}(C_4)$) (`PROVED`).** *On a fixed Jacobian $X_4 = \mathrm{Jac}(C_4)$, the local moduli space $\mathcal{M}_{X_4}(\cos\theta)$ at $[\mathcal{E}]$ is **smooth of dimension $11 = \mathrm{ext}^1_{X_4}(\mathcal{E}, \mathcal{E})$**, and the relative moduli space over $\mathcal{J}_4$ is smooth of total dimension $9 + 11 = 20$. Consequently:*
$$Q_{\mathrm{Yon}}(u) = u \cup u \;=\; 0 \qquad \forall\, u \in \mathrm{Ext}^1_{X_4}(\mathcal{E}, \mathcal{E}),$$
*and all higher intrinsic $L_\infty$/Massey obstructions vanish identically on $\mathrm{Ext}^1_{X_4}(\mathcal{E}, \mathcal{E})$.*

**Proof:**
Consider the smooth 11-dimensional parameter space
$$\mathcal{B}_{11} := X_4 \times \hat{X}_4 \times \mathcal{U}_3, \qquad \mathcal{U}_3 := \big\{(D, p) : D = C_{q_1} + C_{q_3} \in \mathrm{Sym}^2(C_4),\; p \in D_{\mathrm{sm}}\big\} \quad (\dim = 4 + 4 + 3 = 11).$$
For every $(x, L, D, p) \in \mathcal{B}_{11}$ in a Zariski-open neighborhood of $(0, \mathcal{O}_{X_4}, C_{q_1} + C_{q_3}, p)$, $h^0(W_2, I_{p/W_2}(D)) = 1$, defining a flat family of simple objects $\mathcal{E}_{x, L, D, p} := T_x^*\big(\mathrm{Cone}(\mathcal{O}_{X_4} \to i_* I_{p/W_2}(D))[-1]\big) \otimes L$. Its Kodaira–Spencer map $T_0 \mathcal{B}_{11} \to \mathrm{Ext}^1_{X_4}(\mathcal{E}, \mathcal{E})$ is injective:
- $T_0 \hat{X}_4 \cong \mathbb{C}^4$ maps isomorphically onto $\mathrm{Ext}^1(\mathcal{E}, \mathcal{O}_{X_4}) \cong H^1(\mathcal{O}_{X_4})$ (changing $\det(\mathcal{H}^0(\mathcal{E})) = L$);
- $T_0 X_4 \cong \mathbb{C}^4$ translates the support $W_2 = \mathrm{Supp}(\mathcal{O}_{X_4}/\mathcal{H}^0(\mathcal{E}))$ freely (as $H^0(W_2, T_{W_2}) = 0$);
- $T_{(D, p)} \mathcal{U}_3 \cong \mathbb{C}^3$ fixes $W_2$ and $L$ while deforming $(D, p)$ faithfully inside $\ker\big(\mathrm{Ext}^1_{W_2}(G, G) \twoheadrightarrow H^1(W_2, G)\big) \cong \mathbb{C}^3$.
Since $\dim \mathcal{B}_{11} = 11 = \mathrm{ext}^1_{X_4}(\mathcal{E}, \mathcal{E})$, the deformation functor $\mathrm{Def}_{\mathcal{E}/X_4}$ is unobstructed (smooth of dimension $11$), forcing $Q_{\mathrm{Yon}} \equiv 0$ and all symmetric Massey products on $\mathrm{Ext}^1_{X_4}(\mathcal{E}, \mathcal{E})$ to vanish. $\blacksquare$

---

## 4. Test 3: Global Existence No-Go on Very General PPAVs $X_4$ & Universal Structure of $\mathrm{Ext}^*(\mathcal{E}', \mathcal{E}')$ (`PROVED & VERIFIED BY SYMPY / NO-GO`)

Even if we abandon $\mathcal{E} \in D^b(\mathrm{Jac}(C_4))$ and search for **any other** object $\mathcal{E}' \in D^b(X_4)$ realizing $v = A\cos(\theta) + B\sin(\theta)$ on a very general PPAV $(X_4, \theta) \in \mathcal{A}_4$, we encounter an unconditional global obstruction.

### 4.1 Integral-Hodge Parity No-Go via Engel–de Gaay Fortman–Schreieder (2025) (`PROVED & VERIFIED BY SYMPY / NO-GO`)

**Theorem 3 (Global Existence No-Go for Odd $m = A^2 + B^2$ on Very General PPAVs $X_4$) (`PROVED & VERIFIED BY SYMPY / NO-GO`).**
*Let $(X_4, \theta) \in \mathcal{A}_4$ be a very general principally polarized abelian fourfold, and let $v = A\cos(\theta) + B\sin(\theta)$ with $A, B \in \mathbb{Z}$ and $m := A^2 + B^2$ **odd** (in particular, $v = \pm\cos(\theta)$ or $v = \pm\sin(\theta)$). Then **NO object $\mathcal{E}' \in D^b(X_4)$ whatsoever** (simple or not, Bridgeland-stable or not, sheaf or complex) has Mukai vector $v(\mathcal{E}') = v$. Consequently, **NO** object in $D^b(\mathrm{Jac}(C_4))$ with Mukai vector $\cos(\theta)$ or $\sin(\theta)$ can deform over $\mathcal{A}_4$ (let alone $\mathfrak{m}_4$) to a very general PPAV.*

**Proof:**
In the primitive integral basis $\gamma_k := \theta^k / k! \in H^{2k}(X_4, \mathbb{Z})$, SymPy computes the exact Chern classes of $v = A\cos(\theta) + B\sin(\theta)$:
$$c_1 = B\gamma_1, \qquad c_2 = (A + B^2)\gamma_2, \qquad c_3 = B(3A + B^2 - 2)\gamma_3, \qquad c_4 = (3A^2 + 6AB^2 - 6A + B^4 - 8B^2)\gamma_4.$$
Suppose $\mathcal{E}' \in D^b(X_4)$ satisfies $v(\mathcal{E}') = v$. Then its second Chern class $c_2(\mathcal{E}') \in CH^2(X_4)$ is an algebraic $2$-cycle, so intersecting with the ample divisor class $\theta \in CH^1(X_4)$ yields an **algebraic $1$-cycle** $Z := c_2(\mathcal{E}') \cdot \theta \in CH^3(X_4)$ of cohomology class
$$[Z] = (A + B^2)\gamma_2 \cdot \theta = 3(A + B^2)\gamma_3 \;\in\; H^6(X_4, \mathbb{Z}).$$
Since $m = A^2 + B^2 \equiv A + B^2 \pmod 2$, whenever $m$ is **odd**, $3(A + B^2)$ is **odd**, so $[Z]$ is an odd multiple of the minimal curve class $\gamma_3 = \theta^3/6$. However, by **Engel–de Gaay Fortman–Schreieder (2025)** (*Matroids and the integral Hodge conjecture for abelian varieties*), on a very general PPAV $(X_g, \theta)$ of dimension $g \ge 4$, the cohomology class of **every** algebraic $1$-cycle is an **even** multiple of $\gamma_{g-1} = \theta^{g-1}/(g-1)!$. Contradiction! $\blacksquare$

| $(A, B) \bmod 2$ | $m = A^2 + B^2 \bmod 2$ | $c_2 \cdot \theta \bmod 2\gamma_3$ | $c_3 \bmod 2\gamma_3$ | Existence on very general PPAV $X_4 \in \mathcal{A}_4$ |
|:---:|:---:|:---:|:---:|:---|
| $(1, 0)$ (incl. $\cos\theta$) | $1$ (odd) | **$1$ (ODD)** | $0$ | **UNCONDITIONAL NO-GO** |
| $(0, 1)$ (incl. $\sin\theta$) | $1$ (odd) | **$1$ (ODD)** | **$1$ (ODD)** | **UNCONDITIONAL NO-GO** |
| $(1, 1)$ (incl. $\cos\theta + \sin\theta$, $m = 2$) | $0$ (even) | $0$ (even) | $0$ (even) | Passes mod-2 check ($c = 1 + \gamma_1 + 2\gamma_2 + 2\gamma_3 - 4\gamma_4$), but fails $\binom{j}{3}$ line-bundle test ($\frac{2}{3} \notin \mathbb{Z}$) |
| $(0, 0)$ ($4 \mid m$) | $0$ (even) | $0$ (even) | $0$ (even) | Passes mod-2 check (e.g. $2\cos\theta$, $2\sin\theta$) |

### 4.2 DT4 Virtual Dimension & Two-Spinor Quotient Algebra $R^* = \Lambda^*(V \oplus \bar{V})/\langle \mathfrak{m}_4 \rangle$ (`PROVED & VERIFIED BY SYMPY`)

What about the surviving **even** $m = A^2 + B^2 \ge 2$ cases (or non-very-general PPAVs)? Two further universal constraints govern *any* simple object $\mathcal{E}' \in D^b(X_4)$ with $v(\mathcal{E}') = A\cos(\theta) + B\sin(\theta)$ ($\chi(\mathcal{E}', \mathcal{E}') = 8Dm$):

1. **Negative DT4 / Oh–Thomas Virtual Dimension (`PROVED`):**
   Because $\mathrm{Ext}^2(\mathcal{E}', \mathcal{E}')$ is self-dual with non-degenerate quadratic form $B$, the Oh–Thomas complex virtual dimension of the moduli space $\mathcal{M}_{X_4}(v)$ is
   $$\mathrm{vdim}_{\mathbb{C}}\big(\mathcal{M}_{X_4}(v)\big) \;=\; \mathrm{ext}^1(\mathcal{E}', \mathcal{E}') - \frac{1}{2}\mathrm{ext}^2(\mathcal{E}', \mathcal{E}') \;=\; 1 - \frac{1}{2}\chi(\mathcal{E}', \mathcal{E}') \;=\; 1 - 4Dm \;\le\; -3 \;<\; 0$$
   (and $\mathrm{vdim}_{\mathbb{C}} \le -7$ for all surviving even $m \ge 2$ on a very general PPAV). Unlike K3/hyper-Kähler moduli spaces ($\chi \le 2$, $\mathrm{vdim} \ge 0$), every $\mathfrak{m}_4$-invariant Mukai vector on $X_4$ is **severely overdetermined** in DT4 theory.

2. **Two-Spinor Quotient Algebra & Orthogonal Splitting (`PROVED & VERIFIED BY SYMPY`):**
   On any abelian fourfold $X_4$, the $(X_4 \times \hat{X}_4)$-orbit map $\Phi^1 : V \oplus \bar{V} \to \mathrm{Ext}^1(\mathcal{E}', \mathcal{E}')$ ($\Phi^1(v, \bar{v}) = v \lrcorner \mathrm{At}(\mathcal{E}') + \bar{v} \cdot \mathrm{id}_{\mathcal{E}'}$) is graded-commutative ($u_1 \cup u_2 + u_2 \cup u_1 = 0$) and induces an associative algebra homomorphism $\Phi^* : \Lambda^*(V \oplus \bar{V}) \to \mathrm{Ext}^*(\mathcal{E}', \mathcal{E}')$ whose degree-$2$ part is **identically** $\kappa_{\mathcal{E}'} : HT^2(X_4) = \Lambda^2(V \oplus \bar{V}) \to \mathrm{Ext}^2(\mathcal{E}', \mathcal{E}')$.
   - SymPy verifies that $\mathfrak{m}_4 = L_+ \wedge L_-$ inside $\Lambda^2(V \oplus \bar{V})$ for two complementary 4-planes $L_\pm = \mathrm{span}\{v_k \pm \bar{v}_k\}_{k=1}^4$, and that **no** nonzero $w \in V \oplus \bar{V}$ satisfies $w \wedge (V \oplus \bar{V}) \subset \mathfrak{m}_4$. Hence $\Phi^1 : V \oplus \bar{V} \hookrightarrow \mathrm{Ext}^1(\mathcal{E}', \mathcal{E}')$ is **unconditionally injective** for every object with $v \in \mathrm{span}(\cos\theta, \sin\theta) \setminus \{0\}$.
   - If an object $\mathcal{E}'$ satisfies $\kappa_{\mathcal{E}'}|_{\mathfrak{m}_4} = 0$, then $\Phi^*$ factors through the **two-spinor fiber-product algebra**:
     $$R^* := \Lambda^*(V \oplus \bar{V}) \big/ \langle \mathfrak{m}_4 \rangle \;\cong\; \Lambda^*(L_+) \times_{\mathbb{C}} \Lambda^*(L_-), \qquad \dim R^* = (1,\; 8,\; 12,\; 8,\; 2,\; 0,\; 0,\; 0,\; 0).$$
   - Because $\Phi^4 : R^4 \to \mathrm{Ext}^4(\mathcal{E}', \mathcal{E}') \cong \mathbb{C}$ is nonzero on both $\Lambda^4 L_\pm$, the image $W^* := \mathrm{im}(\Phi^*) \subset \mathrm{Ext}^*(\mathcal{E}', \mathcal{E}')$ has dimensions $(1, 8, 12, 8, 1)$ ($\chi(W^*) = -2$), and Serre duality is non-degenerate on $W^*$, forcing an orthogonal splitting
     $$\mathrm{Ext}^*(\mathcal{E}', \mathcal{E}') \;=\; W^* \;\oplus_\perp\; K^*, \qquad \dim K^* = \big(0,\; d,\; 2d + 8Dm + 2,\; d,\; 0\big), \qquad d := \mathrm{ext}^1 - 8 \ge 0,$$
     with $W^1 \cup K^2 \subseteq K^3$ (so $W^1 \cup K^2 = 0$ if $d = 0$) and $\dim K^2 = \dim\ker(\sigma) \ge 8Dm + 2$ ($\ge 18$ for $m \ge 2$ even).

---

## 5. Strategic Verdict & Exact Remaining Frontier (`NO-GO` / `OPEN`)

- **Complete Closure of the $m = 1, D = 1$ Micro-Window — Even Beyond Semiregularity (`NO-GO`):**
  1. Our explicit simple object $\mathcal{E} \in D^b(\mathrm{Jac}(C_4))$ with $v(\mathcal{E}) = \cos(\theta)$ is **obstructed at first order** along the Schottky normal direction $\xi_{\mathrm{Sch}}$ AND along at least $5$ of the $6$ coupled Poisson+gerbe directions ($\mathrm{rank}(\kappa_{\mathcal{E}}|_{\mathfrak{m}_4}) \in \{6, 7\}$), even though it is intrinsically smooth ($Q_{\mathrm{Yon}} \equiv 0$) over $\mathcal{J}_4$.
  2. By **Engel–de Gaay Fortman–Schreieder (2025)**, **NO** object $\mathcal{E}' \in D^b(X_4)$ with $v = A\cos\theta + B\sin\theta$ and **odd** $m = A^2 + B^2$ (including **all** of $m = 1$: $\pm\cos\theta, \pm\sin\theta$) can exist on a very general PPAV $X_4 \in \mathcal{A}_4$ at all! Thus the $m = 1, D = 1$ window is dead not only for Buchweitz–Flenner semiregularity, but for **derived-category existence** on very general PPAVs.
- **Exact Remaining Frontier (`OPEN`):**
  Within Markman's $A_4 \to A_8$ framework, the only algebraically surviving Mukai vectors on a very general PPAV $X_4$ have **even** $m = A^2 + B^2 \ge 2$ (starting at $v = \cos\theta + \sin\theta$, $m = 2$, $\chi = 16$, $\mathrm{vdim}_{\mathbb{C}} = -7$, $\dim\ker\sigma \ge 18$), where **no** realization in $D^b(X_4)$ is known even on a very general PPAV (since $v = \cos\theta + \sin\theta$ still fails the $\binom{j}{3}$ line-bundle integrality test by $\frac{2}{3} \notin \mathbb{Z}$), and any deformation over $\mathfrak{m}_4$ would require a completely new unobstructedness mechanism bypassing both semiregularity and negative DT4 virtual dimension.
