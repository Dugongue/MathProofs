# Homological Mirror Symmetry, Quantum Cohomology Collapse, and SYZ Dichotomy for Manin $R$-Equivalence Varieties

This chapter develops three crossover theorems connecting the Manin $R$-equivalence constructions in `EightManinClassTheorems/EightManinClassTheorems.md` and `UniversalManinREquivalence/UniversalRChains.md` with **Homological Mirror Symmetry (HMS)** for abelian surfaces, **Gromov–Witten theory / quantum cohomology**, and **SYZ special Lagrangian geometry**.

Throughout, let $E \colon y^2 = x^3 - 2$ over $\mathbb Q$ with the infinite-order rational point $P = (3, 5) \in E(\mathbb Q)$ (verified by Nagell–Lutz since $25 \nmid 108$), let $Y/\mathbb Q$ be the smooth projective geometrically simply connected canonically polarized variety of dimension $d_Y = m + N - c - 1$ constructed in the Appendix of `EightManinClassTheorems/EightManinClassTheorems.md` (with vertex subvariety $B = E^{10} = B_0 \times E^2 \subset Z \subset Y$, anchor $a = (b, O, O)$, embedding $i \colon E^2 \hookrightarrow Y$, and Manin $R$-chain generator $T(x, y) = (x + P, y + 2x + P)$), and let $Y_{\mathrm{univ}}/\mathbb Q$ be the smooth projective canonically polarized variety of dimension $D_0$ constructed in Section 3 of `UniversalManinREquivalence/UniversalRChains.md` (with apex embedding $j \colon A \hookrightarrow Y_{\mathrm{univ}}$, $A = E$).

---

## Theorem 1 (HMS Dictionary for the Arithmetic Manin $R$-Chain $(E^2, T)$)

### Statement

Let $E_{\mathbb C} \cong \mathbb C / \Lambda$ be the complex elliptic curve $y^2 = x^3 - 2$, where $\Lambda = \omega_1(\mathbb Z \oplus \mathbb Z\tau)$ with $\tau = e^{2\pi i/3} = -\frac{1}{2} + i\frac{\sqrt 3}{2}$ and real period $\omega_1 = \int_{2^{1/3}}^\infty \frac{dx}{\sqrt{x^3 - 2}} > 0$. In the normalized coordinate $z \in \mathbb C / (\mathbb Z \oplus \mathbb Z\tau)$, the real infinite-order point $P = (3, 5) \in E(\mathbb R)$ is represented by an irrational real number $\theta_P \in (0, 1) \setminus \mathbb Q$.

Let $(\check{E}^2, \omega_{\mathbb C}^{\oplus 2})$ be the mirror symplectic $4$-torus $\check{E}^2 = (\mathbb R/\mathbb Z)^4$ with coordinates $(\mathbf q, \mathbf p) = (q_1, q_2, p_1, p_2)$ and complexified Kähler form
$$
\omega_{\mathbb C}^{\oplus 2} = \tau\,(dq_1 \wedge dp_1 + dq_2 \wedge dp_2) = B + i\omega,
$$
where $B = -\frac{1}{2}(dq_1 \wedge dp_1 + dq_2 \wedge dp_2)$ and $\omega = \frac{\sqrt 3}{2}(dq_1 \wedge dp_1 + dq_2 \wedge dp_2)$, equipped with the SYZ Lagrangian torus fibration $\pi \colon \check{E}^2 \to (\mathbb R/\mathbb Z)^2_{\mathbf q}$. Under the Homological Mirror Symmetry equivalence
$$
\Phi \colon D^\pi\mathcal{F}uk(\check{E}^2, \omega_{\mathbb C}^{\oplus 2}) \xrightarrow{\;\sim\;} D^b(E_{\mathbb C}^2)
$$
(realized explicitly over $\mathbb C$ by convergent multi-theta series on the full $A_\infty$-subcategory $\mathcal{F}uk_{\mathrm{aff}}(\check{E}^2, \omega_{\mathbb C}^{\oplus 2})$ of affine Lagrangian $2$-tori with flat $U(1)$-connections):

1. **(Mirror of the $R$-chain generator $T$):** The derived autoequivalence $T_* \in \operatorname{Aut}(D^b(E_{\mathbb C}^2))$ induced by $T(x, y) = (x + P, y + 2x + P)$ corresponds under $\Phi$ to the $A_\infty$-autoequivalence
   $$
   \check{T} = \mathcal T_{\mathcal U} \circ (\check{T}_0)_* \in \operatorname{Aut}\bigl(D^\pi\mathcal{F}uk(\check{E}^2, \omega_{\mathbb C}^{\oplus 2})\bigr),
   $$
   where:
   - $\check{T}_0 \in \operatorname{Sp}_4(\mathbb Z)$ is the linear symplectomorphism
     $$
     \check{T}_0(\mathbf q, \mathbf p) = \bigl(A\mathbf q,\ (A^T)^{-1}\mathbf p\bigr) = (q_1,\ 2q_1 + q_2,\ p_1 - 2p_2,\ p_2), \qquad A = \begin{pmatrix} 1 & 0 \\ 2 & 1 \end{pmatrix},
     $$
     which preserves both $\omega$ and $B$ and is equipped with its canonical grading lift induced by the path $A_t = \left(\begin{smallmatrix} 1 & 0 \\ 2t & 1 \end{smallmatrix}\right)$ ($t \in [0, 1]$);
   - $\mathcal T_{\mathcal U}$ is the strict $A_\infty$-autoequivalence given by tensoring every Lagrangian brane with the global flat $U(1)$-line bundle $\mathcal U$ on $\check{E}^2$ having connection $1$-form $2\pi i\,\theta_P\,(dp_1 + dp_2)$.

2. **(Mirror of the Manin $R$-class slice):** Viewing the Manin $R$-class slice $i^{-1}(U_{\mathbb C}) = \{(mP, m^2P) : m \in \mathbb Z\} \subset E(\mathbb C)^2$ as skyscraper sheaves $\{\mathcal O_{(mP, m^2P)} : m \in \mathbb Z\} \subset D^b(E_{\mathbb C}^2)$, its mirror is the $\check{T}$-orbit $\{(L_0, \nabla_m) = \check{T}^m(L_0, \nabla_0) : m \in \mathbb Z\}$, where **every** object is supported on the **same** SYZ special Lagrangian fibre $L_0 = \{\mathbf q = 0\} \times (\mathbb R/\mathbb Z)^2_{\mathbf p}$ and carries the flat $U(1)$-connection $\nabla_m$ with holonomies
   $$
   \operatorname{hol}_{\nabla_m}(\gamma_1) = e^{2\pi i m \theta_P}, \qquad \operatorname{hol}_{\nabla_m}(\gamma_2) = e^{2\pi i m^2 \theta_P}
   $$
   along the standard basis $\gamma_1, \gamma_2$ of $\pi_1(L_0) \cong \mathbb Z^2$. Their Floer cohomology is
   $$
   HF^*\bigl((L_0, \nabla_m),\ (L_0, \nabla_{m'})\bigr) \cong \begin{cases} H^*(T^2; \mathbb C) & \text{if } m = m', \\ 0 & \text{if } m \neq m'. \end{cases}
   $$

3. **(Quadratic Lagrangian shear on the principal polarization):** Let $(L_{\mathcal L}, \nabla_0)$ be the affine Lagrangian section $L_{\mathcal L} = \{\mathbf p = I_2 \mathbf q\}$ with trivial flat connection, mirror to the principal polarization $\mathcal L = \mathcal O_E(O) \boxtimes \mathcal O_E(O) \in D^b(E_{\mathbb C}^2)$. For every $n \in \mathbb Z$, the underlying Lagrangian of $\check{T}^n(L_{\mathcal L}, \nabla_0)$ is the sheared section
   $$
   \check{T}_0^n(L_{\mathcal L}) = \{\mathbf p = M_n \mathbf q\}, \qquad M_n = (A^T)^{-n} I_2 A^{-n} = \begin{pmatrix} 1 + 4n^2 & -2n \\ -2n & 1 \end{pmatrix}.
   $$
   For every $n \neq 0$, $L_{\mathcal L}$ and $\check{T}_0^n(L_{\mathcal L})$ intersect transversely in exactly $4n^2$ points, all of Maslov degree $1$, giving
   $$
   HF^k\bigl((L_{\mathcal L}, \nabla_0),\ \check{T}^n(L_{\mathcal L}, \nabla_0)\bigr) \cong \begin{cases} \mathbb C^{4n^2} & \text{if } k = 1, \\ 0 & \text{if } k \neq 1, \end{cases}
   $$
   which matches $\operatorname{Ext}^k_{E_{\mathbb C}^2}\bigl(\mathcal L,\ (T^n)_* \mathcal L\bigr) \cong H^k\bigl(E_{\mathbb C}^2,\ \mathcal L^{-1} \otimes (T^{-n})^* \mathcal L\bigr)$ by Riemann–Roch and Mumford's Index Theorem.

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md`, Appendix (construction of $E \colon y^2 = x^3 - 2$, $P = (3, 5)$, $i \colon E^2 \hookrightarrow Y$, $T(x, y) = (x + P, y + 2x + P)$, and the readout $i^{-1}(U_{\mathbb C}) = \{(mP, m^2P) : m \in \mathbb Z\}$).
- Polishchuk–Zaslow (1998), *Categorical Mirror Symmetry: The Elliptic Curve*, Adv. Theor. Math. Phys. 2, 443–470; Polishchuk (2000), *$A_\infty$-structures on an elliptic curve*, Comm. Math. Phys. 247 (2004), 527–551.
- Fukaya (2002), *Mirror Symmetry of Abelian Varieties and Multi-Theta Functions*, J. Algebraic Geom. 11, 393–512.
- Abouzaid–Smith (2010), *Homological Mirror Symmetry for the 4-torus*, Duke Math. J. 152, 373–440.
- Seidel (2000), *Graded Lagrangian submanifolds*, Bull. Soc. Math. France 128, 103–149.
- Mumford (1970), *Abelian Varieties*, §16 (Index Theorem for non-degenerate line bundles).

### Proof

**Step 1 (Uniformization of $E$ and position of $P$).**
Under the Weierstrass map $z \mapsto (\wp(z), \frac{1}{2}\wp'(z))$ for $\wp'(z)^2 = 4\wp(z)^3 - 8$, we have $g_2 = 0$ and $g_3 = 8 > 0$, so $j(E) = 0$ and the period lattice $\Lambda$ is a $\mathbb C^*$-multiple of $\mathbb Z[\zeta_3] = \mathbb Z \oplus \mathbb Z\tau$ ($\tau = e^{2\pi i/3}$). Since $\Lambda$ is stable under complex conjugation and $E(\mathbb R) = \{y^2 = x^3 - 2 : x \ge 2^{1/3}\}$ is connected with $\wp(\omega_1/2) = 2^{1/3} > 0$, the real period is $\omega_1 = 2 \int_{2^{1/3}}^\infty \frac{dx}{\sqrt{4x^3 - 8}} = \int_{2^{1/3}}^\infty \frac{dx}{\sqrt{x^3 - 2}} > 0$ and $\Lambda \cap \mathbb R = \omega_1\mathbb Z$. Every unit of $\mathbb Z[\zeta_3]$ is a sixth root of unity, so $g_3(\omega_1\mathbb Z[\zeta_3]) = 140\omega_1^{-6}\sum_{\lambda \in \mathbb Z[\zeta_3]\setminus\{0\}} \lambda^{-6} > 0$, confirming $\Lambda = \omega_1(\mathbb Z \oplus \mathbb Z\tau)$. In the normalized coordinate $z \in \mathbb C/(\mathbb Z \oplus \mathbb Z\tau)$, the real locus is $E(\mathbb R) = \mathbb R/\mathbb Z$. Since $P = (3, 5) \in E(\mathbb R)$ has infinite order in $E(\mathbb Q)$, its normalized coordinate $\theta_P \in (0, 1)$ is irrational.

**Step 2 (HMS correspondence on $\check{E}^2$ and verification of $\check{T}$).**
On $(\check{E}^2, \omega_{\mathbb C}^{\oplus 2})$, since $\operatorname{Im}\tau = \frac{\sqrt 3}{2} > 0$, $\omega = \frac{\sqrt 3}{2}(dq_1 \wedge dp_1 + dq_2 \wedge dp_2)$ is a genuine symplectic form, and $\pi_2(\check{E}^2, L) = 0$ for every affine Lagrangian $2$-torus $L \subset \check{E}^2$, so there are no nonconstant holomorphic disks or spheres and all affine Lagrangian branes are unobstructed. By Polishchuk–Zaslow (1998), Fukaya (2002), and Abouzaid–Smith (2010), the HMS equivalence $\Phi \colon D^\pi\mathcal{F}uk(\check{E}^2, \omega_{\mathbb C}^{\oplus 2}) \xrightarrow{\sim} D^b(E_{\mathbb C}^2)$ is determined on affine Lagrangian branes by sending:
- each vertical SYZ fibre $(L_{\mathbf q}, \nabla_{\boldsymbol\alpha})$ — where $L_{\mathbf q} = \{\mathbf q\} \times (\mathbb R/\mathbb Z)^2_{\mathbf p}$ and $\nabla_{\boldsymbol\alpha}$ has connection $1$-form $2\pi i\,\boldsymbol\alpha^T d\mathbf p$ — to the skyscraper sheaf $\mathcal O_{\mathbf z}$ at $\mathbf z = \boldsymbol\alpha + \tau\mathbf q \in (\mathbb C/(\mathbb Z \oplus \mathbb Z\tau))^2$;
- the zero section $(L_{\mathrm{sec}}, \nabla_0) = (\{\mathbf p = 0\}, \nabla_0)$ to $\mathcal O_{E_{\mathbb C}^2}$;
- the slope-$M$ section $(L_M, \nabla_{\boldsymbol\gamma}) = (\{\mathbf p = M\mathbf q\}, 2\pi i\,\boldsymbol\gamma^T d\mathbf q)$ (for $M \in \mathrm{Sym}_2(\mathbb Z)$) to the line bundle of first Chern class corresponding to $M$ twisted by $\boldsymbol\gamma \in \operatorname{Pic}^0(E_{\mathbb C}^2)$ (in particular, $(L_{I_2}, \nabla_0)$ corresponds to $\mathcal L = \mathcal O_E(O) \boxtimes \mathcal O_E(O)$, verified directly by the holomorphic triangle count between $L_{\mathrm{sec}}$, $L_{I_2}$, and $(L_{\mathbf q}, \nabla_{\boldsymbol\alpha})$, which evaluates to the product theta function $\vartheta(\alpha_1 + q_1\tau; \tau)\vartheta(\alpha_2 + q_2\tau; \tau)$ up to a nonvanishing factor).

Now factor $T = \tau_{(P, P)} \circ T_0$, where $T_0(\mathbf z) = A\mathbf z$ with $A = \left(\begin{smallmatrix} 1 & 0 \\ 2 & 1 \end{smallmatrix}\right) \in \mathrm{SL}_2(\mathbb Z)$ and $\tau_{(P, P)}(\mathbf z) = \mathbf z + (\theta_P, \theta_P)$.
- For $\check{T}_0(\mathbf q, \mathbf p) = (A\mathbf q, (A^T)^{-1}\mathbf p)$: we compute
  $$
  \check{T}_0^*(d\mathbf q^T \wedge d\mathbf p) = d(A\mathbf q)^T \wedge d((A^T)^{-1}\mathbf p) = d\mathbf q^T A^T (A^T)^{-1} \wedge d\mathbf p = d\mathbf q^T \wedge d\mathbf p,
  $$
  so $\check{T}_0 \in \operatorname{Sp}_4(\mathbb Z)$ preserves $\omega_{\mathbb C}^{\oplus 2}$ identically (both $B$ and $\omega$). The continuous path of linear symplectomorphisms $\check{T}_{0, t}(\mathbf q, \mathbf p) = (A_t\mathbf q, (A_t^T)^{-1}\mathbf p)$ with $A_t = \left(\begin{smallmatrix} 1 & 0 \\ 2t & 1 \end{smallmatrix}\right)$ ($t \in [0, 1]$) connects $\mathrm{id}$ to $\check{T}_0$, fixing both $L_0$ and $L_{\mathrm{sec}}$ with their orientations; this defines a canonical grading lift of $\check{T}_0$ with phase shift $0$ on $L_0$ and $L_{\mathrm{sec}}$. On any vertical fibre brane $(L_{\mathbf q}, \nabla_{\boldsymbol\alpha})$, $\check{T}_0(L_{\mathbf q}) = L_{A\mathbf q}$, and since $\check{T}_0^{-1}(\mathbf q', \mathbf p') = (A^{-1}\mathbf q', A^T\mathbf p')$, the pushforward connection is
  $$
  (\check{T}_0^{-1})^*(2\pi i\,\boldsymbol\alpha^T d\mathbf p) = 2\pi i\,\boldsymbol\alpha^T A^T d\mathbf p' = 2\pi i\,(A\boldsymbol\alpha)^T d\mathbf p'.
  $$
  Thus $(\check{T}_0)_*(L_{\mathbf q}, \nabla_{\boldsymbol\alpha}) = (L_{A\mathbf q}, \nabla_{A\boldsymbol\alpha})$, which maps under $\Phi$ to $\mathcal O_{A\boldsymbol\alpha + \tau(A\mathbf q)} = \mathcal O_{A\mathbf z} = (T_0)_*\mathcal O_{\mathbf z}$. Likewise, on any affine section $(L_M, \nabla_{\boldsymbol\gamma})$, $\check{T}_0$ sends $L_M$ to $L_{(A^T)^{-1} M A^{-1}}$ and pulls back $\nabla_{\boldsymbol\gamma}$ by $A^{-1}$, matching $(T_0)_* = (T_0^{-1})^*$ on line bundles and their theta sections (since $\check{T}_0$ is a symplectomorphism preserving $\omega_{\mathbb C}^{\oplus 2}$, it maps holomorphic polygons for $(L_{\mathrm{sec}}, L_M, L_{\mathbf q})$ bijectively with identical complexified areas to those for $(L_{\mathrm{sec}}, L_{(A^T)^{-1}MA^{-1}}, L_{A\mathbf q})$).
- For $\mathcal T_{\mathcal U}$: the global $1$-form $\eta = 2\pi i\,\theta_P(dp_1 + dp_2)$ on $\check{E}^2$ is closed ($d\eta = 0$), so $\mathcal U$ is a flat $U(1)$-line bundle on all of $\check{E}^2$. For any $J$-holomorphic polygon $u \colon D \to \check{E}^2$ contributing to $\mu^k$, Stokes' theorem implies that the holonomy of $\mathcal U$ around $\partial u(D)$ is $1$, so tensoring every brane with $\mathcal U$ defines a strict $A_\infty$-autoequivalence $\mathcal T_{\mathcal U}$ of $\mathcal{F}uk(\check{E}^2, \omega_{\mathbb C}^{\oplus 2})$. On $(L_{\mathbf q}, \nabla_{\boldsymbol\alpha})$, restricting $\eta$ adds $2\pi i\,\theta_P(dp_1 + dp_2)$, sending $\boldsymbol\alpha \mapsto \boldsymbol\alpha + (\theta_P, \theta_P)$ while leaving $\mathbf q$ fixed; hence $\Phi(\mathcal T_{\mathcal U}(L_{\mathbf q}, \nabla_{\boldsymbol\alpha})) = \mathcal O_{\mathbf z + (\theta_P, \theta_P)} = (\tau_{(P, P)})_*\mathcal O_{\mathbf z}$. On $(L_{\mathrm{sec}}, \nabla_0)$, $dp_1 = dp_2 = 0$, so $\mathcal U|_{L_{\mathrm{sec}}}$ is trivial (matching $(\tau_{(P, P)})_*\mathcal O_{E_{\mathbb C}^2} \cong \mathcal O_{E_{\mathbb C}^2}$). On $(L_{I_2}, \nabla_0)$, $dp_j = dq_j$, so $\mathcal U|_{L_{I_2}}$ adds $2\pi i\,\theta_P(dq_1 + dq_2)$, shifting the zero of the triangle-count theta function $\vartheta(z_1; \tau)\vartheta(z_2; \tau)$ by $+(\theta_P, \theta_P)$, matching $(\tau_{(P, P)})_*\mathcal L = \mathcal O_E(P) \boxtimes \mathcal O_E(P)$.

Composing gives $\Phi \circ (\mathcal T_{\mathcal U} \circ (\check{T}_0)_*) \cong (\tau_{(P, P)})_* \circ (T_0)_* \circ \Phi = T_* \circ \Phi$ on the split-generating affine Fukaya subcategory, proving (1).

**Step 3 (Proof of (2): the Manin $R$-class orbit on $L_0$).**
By `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix), $i^{-1}(U_{\mathbb C}) = \{T^m(O, O) : m \in \mathbb Z\} = \{(mP, m^2P) : m \in \mathbb Z\}$. Since $(O, O) \in E(\mathbb C)^2$ has $(\mathbf q, \boldsymbol\alpha) = (0, 0)$, $\mathcal O_{(O, O)}$ corresponds to $(L_0, \nabla_0)$. Applying $\check{T} = \mathcal T_{\mathcal U} \circ (\check{T}_0)_*$ inductively:
$$
\check{T}(L_0, \nabla_{(\alpha_1, \alpha_2)}) = \bigl(L_0,\ \nabla_{(\alpha_1 + \theta_P,\ 2\alpha_1 + \alpha_2 + \theta_P)}\bigr),
$$
so for all $m \in \mathbb Z$ (using invertibility of $\check{T}$ and $(m+1)^2 = m^2 + 2m + 1$),
$$
\check{T}^m(L_0, \nabla_0) = \bigl(L_0,\ \nabla_{(m\theta_P,\ m^2\theta_P)}\bigr) =: (L_0, \nabla_m).
$$
Since $L_0 \cong T^2$ is unobstructed with $\pi_2(\check{E}^2, L_0) = 0$, the Floer cohomology of two flat $U(1)$-local systems on $L_0$ is canonically isomorphic to the twisted cohomology $H^*(T^2; \nabla_m^{-1} \otimes \nabla_{m'})$. For $m = m'$, $\nabla_m^{-1} \otimes \nabla_m$ is trivial, giving $H^*(T^2; \mathbb C)$. For $m \neq m'$, the first holonomy of $\nabla_m^{-1} \otimes \nabla_{m'}$ is $e^{2\pi i (m' - m)\theta_P} \neq 1$ because $m' - m \in \mathbb Z \setminus \{0\}$ and $\theta_P \notin \mathbb Q$; a nontrivial rank-$1$ local system on $T^2$ has identically vanishing cohomology (by Künneth, since $H^*(S^1; \mathcal L_\lambda) = 0$ for $\lambda \neq 1$).

**Step 4 (Proof of (3): quadratic shear on $L_{\mathcal L}$ and Riemann–Roch match).**
For $n \in \mathbb Z$, $A^n = \left(\begin{smallmatrix} 1 & 0 \\ 2n & 1 \end{smallmatrix}\right)$, so $A^{-n} = \left(\begin{smallmatrix} 1 & 0 \\ -2n & 1 \end{smallmatrix}\right)$ and $(A^T)^{-n} = \left(\begin{smallmatrix} 1 & -2n \\ 0 & 1 \end{smallmatrix}\right)$. A point $(\mathbf q, I_2\mathbf q) \in L_{\mathcal L}$ maps under $\check{T}_0^n$ to $(\mathbf q', \mathbf p') = (A^n\mathbf q, (A^T)^{-n}\mathbf q)$, which satisfies $\mathbf p' = M_n \mathbf q'$ with
$$
M_n = (A^T)^{-n} I_2 A^{-n} = \begin{pmatrix} 1 & -2n \\ 0 & 1 \end{pmatrix} \begin{pmatrix} 1 & 0 \\ -2n & 1 \end{pmatrix} = \begin{pmatrix} 1 + 4n^2 & -2n \\ -2n & 1 \end{pmatrix}.
$$
Since $\mathcal T_{\mathcal U}$ leaves underlying Lagrangians unchanged, the underlying Lagrangian of $\check{T}^n(L_{\mathcal L}, \nabla_0)$ is $L_{M_n}$. An intersection point $(\mathbf q, \mathbf p) \in L_{\mathcal L} \cap L_{M_n}$ is a solution of $(M_n - I_2)\mathbf q \equiv 0 \pmod{\mathbb Z^2}$, where
$$
M_n - I_2 = \begin{pmatrix} 4n^2 & -2n \\ -2n & 0 \end{pmatrix}, \qquad \det(M_n - I_2) = -4n^2.
$$
For $n \neq 0$, $\det(M_n - I_2) = -4n^2 \neq 0$, so $L_{\mathcal L}$ and $L_{M_n}$ intersect transversely in exactly $|\mathbb Z^2 / (M_n - I_2)\mathbb Z^2| = |\det(M_n - I_2)| = 4n^2$ points.

To determine the Maslov grading, observe that along the canonical isotopy $A_t = \left(\begin{smallmatrix} 1 & 0 \\ 2nt & 1 \end{smallmatrix}\right)$ ($t \in [0, 1]$), the matrices $M_t = (A_t^T)^{-1} I_2 A_t^{-1}$ remain symmetric positive definite, so the Lagrangian phase $\theta(L_{M_t}) = \frac{1}{\pi}(\arctan\lambda_1(t) + \arctan\lambda_2(t))$ stays continuously in $(0, 1)$. By Seidel's grading formula for affine Lagrangian sections with phases in $(0, 1)$, the Maslov degree of every transverse intersection point in $CF^*(L_{\mathcal L}, L_{M_n})$ equals the number of negative eigenvalues (Morse index) of the symmetric matrix $M_n - I_2$. Since $\det(M_n - I_2) = -4n^2 < 0$, $M_n - I_2$ has signature $(1, 1)$, hence Morse index $1$. All $4n^2$ generators of $CF^*((L_{\mathcal L}, \nabla_0), \check{T}^n(L_{\mathcal L}, \nabla_0))$ therefore lie in degree $1$; the Floer differential vanishes identically for degree reasons (independently of the flat $U(1)$-connections), yielding $HF^1 \cong \mathbb C^{4n^2}$ and $HF^k = 0$ for $k \neq 1$.

On the $B$-side, let $F_1 = \{O\} \times E$ and $F_2 = E \times \{O\}$ in $\operatorname{NS}(E_{\mathbb C}^2)$, so $c_1(\mathcal L) = F_1 + F_2$ with $F_1^2 = F_2^2 = 0$, $F_1 \cdot F_2 = 1$. Since $T^{-n}(x, y) = (x - nP, y - 2nx + n^2P)$ is a translate of $T_0^{-n}(x, y) = (x, y - 2nx)$, we have $c_1((T^{-n})^*\mathcal L) = F_1 + \Gamma_{2n}$ where $\Gamma_{2n} = \{y = 2nx\}$ is the graph of $[2n] \colon E \to E$, satisfying $\Gamma_{2n}^2 = 0$ and $\Gamma_{2n} \cdot F_2 = \deg([2n]) = 4n^2$. Setting $\mathcal M_n = \mathcal L^{-1} \otimes (T^{-n})^*\mathcal L$, its first Chern class is $D = \Gamma_{2n} - F_2$, with self-intersection
$$
D^2 = \Gamma_{2n}^2 - 2(\Gamma_{2n} \cdot F_2) + F_2^2 = -8n^2.
$$
By Riemann–Roch on the abelian surface $E_{\mathbb C}^2$, $\chi(E_{\mathbb C}^2, \mathcal M_n) = D^2 / 2 = -4n^2 < 0$. Since $\chi(\mathcal M_n) \neq 0$, $\mathcal M_n$ is non-degenerate; since $D^2 < 0$, its Hermitian form has signature $(1, 1)$, so its index is $i(\mathcal M_n) = 1$. By Mumford's Index Theorem, $H^k(E_{\mathbb C}^2, \mathcal M_n) = 0$ for $k \neq 1$ and $\dim_{\mathbb C} H^1(E_{\mathbb C}^2, \mathcal M_n) = |\chi(\mathcal M_n)| = 4n^2$, matching the $A$-side calculation identically. $\blacksquare$

### Why New

Prior HMS calculations for abelian surfaces (Polishchuk–Zaslow 1998, Fukaya 2002, Abouzaid–Smith 2010) treat abstract lattices and generic autoequivalences; here we identify the exact symplectic mirror of the **arithmetic Manin $R$-chain generator** $T(x, y) = (x + P, y + 2x + P)$ from `EightManinClassTheorems/EightManinClassTheorems.md`, revealing a sharp geometric phenomenon: because $P \in E(\mathbb R)$ has zero $\tau$-component, the entire arithmetic $R$-class slice $\{(mP, m^2P)\}$ collapses onto a **single** SYZ fibre $L_0$ with quadratically varying irrational $U(1)$-holonomies, while the same symplectomorphism $\check{T}_0$ shears the principal polarization $L_{\mathcal L}$ into a family of Lagrangians whose Floer cohomology grows quadratically as $4n^2$ in pure degree $1$.

### Weakest Step

Step 2 relies on the Polishchuk–Zaslow / Fukaya / Abouzaid–Smith HMS equivalence $\Phi \colon D^\pi\mathcal{F}uk(\check{E}^2, \omega_{\mathbb C}^{\oplus 2}) \xrightarrow{\sim} D^b(E_{\mathbb C}^2)$ over $\mathbb C$, whose full $A_\infty$-compatibility with arbitrary autoequivalences is checked here on the split-generating affine Lagrangian subcategory $\mathcal{F}uk_{\mathrm{aff}}(\check{E}^2, \omega_{\mathbb C}^{\oplus 2})$ (via the exact action on skyscraper sheaves, affine sections, and multi-theta triangle counts) rather than re-proving the full Abouzaid–Smith generation theorem from scratch. Every Floer computation and Riemann–Roch match in Steps 3–4 is completely self-contained and exact.

---

## Theorem 2 (Complete Collapse of Gromov–Witten Theory and Quantum Cohomology on $Y_{\mathbb C}$ and $Y_{\mathrm{univ}, \mathbb C}$)

### Statement

Let $\Lambda_{\mathrm{Nov}}$ denote the Novikov ring over $\mathbb Q$ associated to the effective curve cone $\operatorname{NE}_1(X)$ of a smooth projective variety $X/\mathbb C$.

1. **(All-genus primary and descendant GW vanishing on $Y_{\mathbb C}$):** In the construction of $Y/\mathbb Q$ in the Appendix of `EightManinClassTheorems/EightManinClassTheorems.md` (whose complex dimension $d_Y = m + N - c - 1 > 4$ is independent of the divisor degree parameter $\ell$), choose $\ell \ge d_Y - 3$ (which preserves every Manin $R$-equivalence property and Theorems 1–8 of `EightManinClassTheorems/EightManinClassTheorems.md`). Then for **every** nonzero effective curve class $\beta \in \operatorname{NE}_1(Y_{\mathbb C}) \setminus \{0\}$, **every** genus $g \ge 0$, **every** $n \ge 0$, **every** tuple of cohomology classes $\alpha_1, \dots, \alpha_n \in H^*(Y_{\mathbb C}, \mathbb Q)$, and **every** tuple of nonnegative integers $d_1, \dots, d_n \ge 0$, the descendant Gromov–Witten invariant vanishes identically:
   $$
   \bigl\langle \tau_{d_1}(\alpha_1) \cdots \tau_{d_n}(\alpha_n) \bigr\rangle_{g, n, \beta}^{Y_{\mathbb C}} = 0.
   $$
   In particular, **both the small and the big quantum cohomology rings** of $Y_{\mathbb C}$ collapse identically to the classical cup product:
   $$
   \bigl(QH^*(Y_{\mathbb C}),\ \star\bigr) = \bigl(H^*(Y_{\mathbb C}, \mathbb Q) \otimes_{\mathbb Q} \Lambda_{\mathrm{Nov}},\ \cup\bigr),
   $$
   and if $\ell \ge d_Y$, then already at the cycle level $[\overline{\mathcal M}_{g, n}(Y_{\mathbb C}, \beta)]^{\mathrm{vir}} = 0$ in $A_*(\overline{\mathcal M}_{g, n}(Y_{\mathbb C}, \beta))_{\mathbb Q}$ for all $g \ge 0$, $0 \le n \le 3$, and $\beta \neq 0$.

2. **(Small quantum cohomology collapse on $Y_{\mathrm{univ}, \mathbb C}$ without parameter change):** For the variety $Y_{\mathrm{univ}}/\mathbb Q$ of dimension $D_0$ constructed in Section 3 of `UniversalManinREquivalence/UniversalRChains.md` (with no modification of its parameters), every nonzero effective curve class $\beta \in \operatorname{NE}_1(Y_{\mathrm{univ}, \mathbb C}) \setminus \{0\}$ satisfies $K_{Y_{\mathrm{univ}}} \cdot \beta > D_0$. Consequently:
   - $[\overline{\mathcal M}_{g, n}(Y_{\mathrm{univ}, \mathbb C}, \beta)]^{\mathrm{vir}} = 0$ for all $g = 0, 0 \le n \le 3$ and all $g \ge 1, n = 0$ whenever $\beta \neq 0$;
   - the entire **small quantum cohomology ring** collapses identically to the classical cup product:
     $$
     \bigl(QH^*(Y_{\mathrm{univ}, \mathbb C}),\ \star\bigr) = \bigl(H^*(Y_{\mathrm{univ}, \mathbb C}, \mathbb Q) \otimes_{\mathbb Q} \Lambda_{\mathrm{Nov}},\ \cup\bigr),
     $$
   even though for every $x, y \in A(\mathbb Q)$ the degree-$4$ two-point coarse evaluation fibre $M_{x, y} \subset \overline{M}_{0, 2}(Y_{\mathrm{univ}}, 4)$ is nonempty (with an étale Brauer–Manin adelic point) and its $\mathbb Q$-rational points realize a universal computably enumerable equivalence relation.

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md`, Appendix (construction of $V = \mathbb P^m \times D$, $W \subset V$, $Y \in |A^\ell|_W|$ with $\ell$ arbitrarily large, $K_Y$ by adjunction, and geometric simple connectedness of $Y$).
- `UniversalManinREquivalence/UniversalRChains.md`, Sections 3–4 (construction of $Y_{\mathrm{univ}} \subset \mathbb P^m \times C^N$ with $a_0 > m + 1$, $c > m + D_0$, $K_{Y_{\mathrm{univ}}}$, and the nonemptiness / universality of $M_{x, y} \subset \overline{M}_{0, 2}(Y_{\mathrm{univ}}, 4)$).
- Behrend–Fantechi (1997), *The intrinsic normal cone*, Invent. Math. 128, 45–88; Behrend–Manin (1996), *Stacks of stable maps and Gromov–Witten invariants*, Duke Math. J. 85, 1–60 (virtual fundamental class, Dimension Axiom, Fundamental Class Axiom, and String Equation).

### Proof

**Part 1 (Proof for $Y_{\mathbb C}$).**
Recall from the Appendix of `EightManinClassTheorems/EightManinClassTheorems.md` that $V = \mathbb P^m \times D$, where $D \subset \mathbb P^{N+1}$ is a smooth hypersurface of degree $d > (N+2)N$ with $N > c + m + 5$. Thus $d - N - 2 > (N+2)(N-1) > 0$, so $K_D = \mathcal O_D(d - N - 2)$ is very ample on $D$. The intermediate variety $W \subset V$ is a smooth complete intersection of $c \ge 1$ sections of $M = \mathcal O_{\mathbb P^m}(a_1) \boxtimes H$ with $a_1 > m + 1$ and $H$ very ample on $D$. By adjunction,
$$
K_W \cong \bigl(\mathcal O_{\mathbb P^m}(ca_1 - m - 1) \boxtimes (K_D \otimes H^{\otimes c})\bigr)\big|_W.
$$
Since $ca_1 - m - 1 \ge a_1 - m - 1 \ge 1$ and $K_D \otimes H^{\otimes c}$ is very ample on $D$, $K_W$ is very ample on $W$. Next, $Y \in |A^\ell|_W|$ is a smooth divisor on $W$, where $A = \mathcal O_{\mathbb P^m}(1) \boxtimes H_0$ is very ample on $V$ and $\ell \ge 1$ is freely chosen without affecting $d_Y = \dim W - 1 = m + N - c - 1$ (note $d_Y > m + (c + m + 5) - c - 1 = 2m + 4 \ge 4$, so $d_Y - 3 > 0$). By adjunction,
$$
K_Y \cong \bigl(K_W \otimes A^{\otimes \ell}\bigr)\big|_Y.
$$
For any nonzero effective curve class $\beta \in \operatorname{NE}_1(Y_{\mathbb C}) \setminus \{0\}$, both $K_W|_Y$ and $A|_Y$ are very ample, so $K_W|_Y \cdot \beta \ge 1$ and $A|_Y \cdot \beta \ge 1$. Hence
$$
K_Y \cdot \beta = (K_W|_Y \cdot \beta) + \ell\,(A|_Y \cdot \beta) \ge \ell + 1.
$$
Now assume $\ell \ge d_Y - 3$, so $K_Y \cdot \beta > d_Y - 3$ for every $\beta \in \operatorname{NE}_1(Y_{\mathbb C}) \setminus \{0\}$. By Behrend–Fantechi (1997), the virtual complex dimension of $\overline{\mathcal M}_{g, n}(Y_{\mathbb C}, \beta)$ is
$$
\operatorname{vdim}_{\mathbb C} \overline{\mathcal M}_{g, n}(Y_{\mathbb C}, \beta) = (1 - g)(d_Y - 3) - K_Y \cdot \beta + n.
$$
Since $d_Y - 3 > 0$ and $g \ge 0$, we have $(1 - g)(d_Y - 3) \le d_Y - 3 < K_Y \cdot \beta$, and therefore
$$
\operatorname{vdim}_{\mathbb C} \overline{\mathcal M}_{g, n}(Y_{\mathbb C}, \beta) < n \qquad \text{for all } g \ge 0,\ n \ge 0,\ \beta \neq 0. \tag{$\ast$}
$$
(In particular, if $\ell \ge d_Y$, then $K_Y \cdot \beta \ge d_Y + 1$, so for all $g \ge 0$ and $0 \le n \le 3$ we get $\operatorname{vdim}_{\mathbb C} \overline{\mathcal M}_{g, n}(Y_{\mathbb C}, \beta) \le d_Y - 3 - (d_Y + 1) + 3 = -1 < 0$, forcing $[\overline{\mathcal M}_{g, n}(Y_{\mathbb C}, \beta)]^{\mathrm{vir}} = 0$ in $A_{\operatorname{vdim}_{\mathbb C}}(\overline{\mathcal M}_{g, n}(Y_{\mathbb C}, \beta))_{\mathbb Q} = 0$.)

To prove that **every** descendant invariant $\langle \tau_{d_1}(\alpha_1) \cdots \tau_{d_n}(\alpha_n) \rangle_{g, n, \beta}^{Y_{\mathbb C}}$ with $\beta \neq 0$ vanishes for $\ell \ge d_Y - 3$, by multilinearity assume each $\alpha_i \in H^{k_i}(Y_{\mathbb C}, \mathbb Q)$ is homogeneous, and induct on $n \ge 0$.
- **Case A (no insertion is $\tau_0(1)$, which covers the base case $n = 0$):** By the Lefschetz hyperplane theorem (Appendix of `EightManinClassTheorems/EightManinClassTheorems.md`), $Y_{\mathbb C}$ is simply connected, so $H^1(Y_{\mathbb C}, \mathbb Q) = 0$. Therefore, every insertion $\tau_{d_i}(\alpha_i)$ either has $d_i \ge 1$ (so $k_i + 2d_i \ge 2$) or has $d_i = 0$ and $k_i \ge 2$ (so again $k_i + 2d_i \ge 2$). Summing over $i = 1, \dots, n$ yields
  $$
  \sum_{i=1}^n (k_i + 2d_i) \ge 2n.
  $$
  On the other hand, by $(\ast)$, $2\operatorname{vdim}_{\mathbb C}\overline{\mathcal M}_{g, n}(Y_{\mathbb C}, \beta) < 2n$ (including $n = 0$, where $0 > 2\operatorname{vdim}_{\mathbb C}$). By the Dimension Axiom of Gromov–Witten theory, the invariant vanishes identically.
- **Case B ($n \ge 1$ and at least one insertion is $\tau_0(1)$):** Since $\beta \neq 0$, every stable map of class $\beta$ has at least one nonconstant component, so the forgetful morphism $\pi \colon \overline{\mathcal M}_{g, n}(Y_{\mathbb C}, \beta) \to \overline{\mathcal M}_{g, n-1}(Y_{\mathbb C}, \beta)$ is well-defined for all $g \ge 0$ and $n \ge 1$. Reordering so that the first insertion is $\tau_0(1)$, the String Equation (and the Fundamental Class Axiom when all remaining $d_j = 0$) gives
  $$
  \bigl\langle \tau_0(1)\,\tau_{d_2}(\alpha_2)\cdots\tau_{d_n}(\alpha_n) \bigr\rangle_{g, n, \beta}^{Y_{\mathbb C}}
  = \sum_{\substack{2 \le j \le n \\ d_j \ge 1}} \bigl\langle \tau_{d_2}(\alpha_2) \cdots \tau_{d_j - 1}(\alpha_j) \cdots \tau_{d_n}(\alpha_n) \bigr\rangle_{g, n-1, \beta}^{Y_{\mathbb C}},
  $$
  where the empty sum is $0$. Every term on the right-hand side is an $(n-1)$-point invariant of the same $(g, \beta)$, hence vanishes by the induction hypothesis on $n$.

Thus every primary and descendant GW invariant with $\beta \neq 0$ vanishes identically. In particular, in both the small and big quantum products, all $\beta \neq 0$ terms vanish, leaving only the $\beta = 0$ classical cup product.

**Part 2 (Proof for $Y_{\mathrm{univ}, \mathbb C}$).**
Recall from Section 3 of `UniversalManinREquivalence/UniversalRChains.md` that $Y_{\mathrm{univ}} \subset V = \mathbb P^m \times B_*$ (where $B_* = C^N$ for a smooth projective curve $C$ of genus $g(C) \ge 1$) is a smooth complete intersection of $c$ sections of $L_V = \mathcal O_{\mathbb P^m}(a_0) \boxtimes H^b$ ($H$ very ample on $B_*$, $b \ge 1$), with parameters satisfying
$$
a_0 > m + 1, \qquad c > m + D_0, \qquad \dim Y_{\mathrm{univ}} = D_0 \ge m + \dim Z \ge 2.
$$
By adjunction,
$$
K_{Y_{\mathrm{univ}}} \cong \bigl(\mathcal O_{\mathbb P^m}(ca_0 - m - 1) \boxtimes (K_{B_*} \otimes H^{cb})\bigr)\big|_{Y_{\mathrm{univ}}}.
$$
Since $g(C) \ge 1$, $K_C$ is nef (indeed globally generated), so $K_{B_*} = \boxtimes_{i=1}^N K_C$ is nef. Let $C' \subset Y_{\mathrm{univ}, \mathbb C}$ be any irreducible curve.
- If $C'$ projects nontrivially to $\mathbb P^m$, then $\mathcal O_{\mathbb P^m}(1) \cdot C' \ge 1$ and $(K_{B_*} \otimes H^{cb}) \cdot C' \ge 0$, so
  $$
  K_{Y_{\mathrm{univ}}} \cdot C' \ge ca_0 - m - 1 > (m + D_0)(m + 1) - (m + 1) = (m + D_0 - 1)(m + 1) \ge D_0.
  $$
- If $C'$ is contracted to a point in $\mathbb P^m$, then $C'$ projects nontrivially to $B_*$, so $H \cdot C' \ge 1$ and $K_{B_*} \cdot C' \ge 0$, giving
  $$
  K_{Y_{\mathrm{univ}}} \cdot C' \ge cb\,(H \cdot C') \ge c > m + D_0 > D_0.
  $$
Thus $K_{Y_{\mathrm{univ}}} \cdot \beta > D_0$ for every $\beta \in \operatorname{NE}_1(Y_{\mathrm{univ}, \mathbb C}) \setminus \{0\}$. For $g = 0$ and $0 \le n \le 3$,
$$
\operatorname{vdim}_{\mathbb C}\overline{\mathcal M}_{0, n}(Y_{\mathrm{univ}, \mathbb C}, \beta) = D_0 - 3 - K_{Y_{\mathrm{univ}}} \cdot \beta + n \le D_0 - K_{Y_{\mathrm{univ}}} \cdot \beta < 0,
$$
and for $g \ge 1$ and $n = 0$, note that in `UniversalManinREquivalence/UniversalRChains.md` Section 3, $Z \subset \mathbb P^m$ contains cones over $W \supset T \times A^2$ (where $T$ is a surface and $A$ is an elliptic curve), so $\dim W \ge 4$, $\dim Z \ge 5$, $m \ge 5$, and hence $D_0 \ge m + \dim Z \ge 10 > 3$. Thus $D_0 - 3 > 0$, giving $(1 - g)(D_0 - 3) \le 0$ and therefore
$$
\operatorname{vdim}_{\mathbb C}\overline{\mathcal M}_{g, 0}(Y_{\mathrm{univ}, \mathbb C}, \beta) = (1 - g)(D_0 - 3) - K_{Y_{\mathrm{univ}}} \cdot \beta < 0 \qquad \text{for all } g \ge 1.
$$
Consequently, $[\overline{\mathcal M}_{0, n}(Y_{\mathrm{univ}, \mathbb C}, \beta)]^{\mathrm{vir}} = 0$ for all $0 \le n \le 3$ and $[\overline{\mathcal M}_{g, 0}(Y_{\mathrm{univ}, \mathbb C}, \beta)]^{\mathrm{vir}} = 0$ for all $g \ge 1$, whenever $\beta \neq 0$. All $3$-point genus-$0$ GW invariants with $\beta \neq 0$ therefore vanish, collapsing $(QH^*(Y_{\mathrm{univ}, \mathbb C}), \star)$ identically to $(H^*(Y_{\mathrm{univ}, \mathbb C}, \mathbb Q) \otimes_{\mathbb Q} \Lambda_{\mathrm{Nov}}, \cup)$. The nonemptiness and universality of $M_{x, y} \subset \overline{M}_{0, 2}(Y_{\mathrm{univ}}, 4)$ are Theorem 2 (Property 2) of `UniversalManinREquivalence/UniversalRChains.md`. $\blacksquare$

### Why New

This theorem establishes an extreme **arithmetic-vs.-symplectic decoupling**: the varieties $Y$ and $Y_{\mathrm{univ}}$ contain rich, undecidable families of genuine rational curves (encoding full second-order arithmetic, $\Pi^1_1$-completeness, and universal c.e. equivalence relations in $R$-equivalence and coarse stable-map evaluation fibres), yet their virtual enumerative geometry is **completely trivial**—every primary and descendant GW invariant of $Y_{\mathbb C}$ (all genera, all $n$, all $\beta \neq 0$) vanishes identically once $\ell \ge d_Y - 3$, and the small quantum cohomology of $Y_{\mathrm{univ}, \mathbb C}$ collapses without changing a single parameter. Note also the sharp structural reason why $Y_{\mathbb C}$ achieves full all-genus vanishing while $Y_{\mathrm{univ}, \mathbb C}$ does not follow by the same argument: $Y_{\mathbb C}$ is simply connected ($H^1 = 0$), whereas $Y_{\mathrm{univ}, \mathbb C} \subset \mathbb P^m \times C^N$ has $H^1 \neq 0$.

### Weakest Step

The proof is completely elementary once the standard axioms of Behrend–Fantechi virtual fundamental classes (virtual dimension formula, Dimension Axiom, Fundamental Class Axiom, and String Equation) are invoked; note how careful checking caught two subtle points that were resolved in the proof itself: (i) the induction for the String Equation must be on $n$ (not on the number of $\tau_0(1)$ insertions, since $\tau_1(1)$ can drop to $\tau_0(1)$), and (ii) $D_0 > 3$ holds for $Y_{\mathrm{univ}}$ because $W \supset T \times A^2$ has $\dim W \ge 4$, ensuring $(1 - g)(D_0 - 3) \le 0$ for all $g \ge 1$.

---

## Theorem 3 (Mirror-Symmetry and SYZ Dichotomy Between the General-Type Ambient $Y, Y_{\mathrm{univ}}$ and the Calabi–Yau Vertex Locus $B = E^{10}$)

### Statement

Let $X \in \{Y_{\mathbb C}, Y_{\mathrm{univ}, \mathbb C}\}$ be either of the smooth projective canonically polarized varieties from `EightManinClassTheorems/EightManinClassTheorems.md` (with $\ell \ge d_Y - 3$) or `UniversalManinREquivalence/UniversalRChains.md`.

1. **(Fourfold mirror-symmetry and SYZ obstruction on the ambient $X$):**
   - *(No smooth Lagrangian foliation):* $(X, \omega)$ admits no smooth Lagrangian subbundle $V \subset TX$ (for any symplectic form $\omega$ on $X$); in particular, $X$ admits no smooth Lagrangian torus fibration.
   - *(No compact Calabi–Yau Fukaya mirror):* $D^b(X)$ is not triangulated equivalent to any $d$-Calabi–Yau triangulated category $\mathcal C$ (in particular, not to $D^\pi\mathcal{F}uk(M)$ for any compact symplectic Calabi–Yau manifold $M$).
   - *(Derived rigidity and finite autoequivalence quotient):* $X$ has no nontrivial Fourier–Mukai partners ($D^b(X) \simeq D^b(X') \implies X' \cong X$), and the quotient $\operatorname{Aut}(D^b(X)) / (\operatorname{Pic}(X) \times \mathbb Z[1]) \cong \operatorname{Aut}(X)$ is **finite**.
   - *(No full exceptional collection and no Morse Landau–Ginzburg mirror):* $D^b(X)$ admits no full exceptional collection, and the small quantum cohomology ring $QH^*(X)$ is a local Artinian $\Lambda_{\mathrm{Nov}}$-algebra whose nilradical $H^{>0}(X, \mathbb Q) \otimes_{\mathbb Q} \Lambda_{\mathrm{Nov}}$ has codimension $1$ (in particular, $QH^*(X)$ is maximally non-semisimple and cannot be isomorphic to the Jacobian ring of a Morse Landau–Ginzburg superpotential).

2. **(Embedded Calabi–Yau SYZ fibration on the vertex locus $B_{\mathbb C} = E_{\mathbb C}^{10} \subset Y_{\mathbb C}$):**
   Inside the special fibre $Z_{\mathbb C} = Y_{\mathbb C} \cap (\mathbb P^m_{\mathbb C} \times \{p\})$, the closed vertex subvariety $B_{\mathbb C} = E_{\mathbb C}^{10}$ is a $10$-dimensional compact Calabi–Yau manifold ($K_{B_{\mathbb C}} \cong \mathcal O_{B_{\mathbb C}}$) with nowhere-vanishing holomorphic volume form $\Omega_B = dz_1 \wedge \cdots \wedge dz_{10}$. Let $\omega_{\mathrm{inv}}$ be the unique translation-invariant Kähler form on $B_{\mathbb C}$ in the restricted polarization class $c_1(A|_{B_{\mathbb C}}) \in H^{1,1}(B_{\mathbb C}, \mathbb R)$. Then the map
   $$
   \pi_{\mathrm{SYZ}} \colon B_{\mathbb C} = (\mathbb C / \Lambda)^{10} \longrightarrow (\mathbb R / \mathbb Z)^{10}, \qquad (z_1, \dots, z_{10}) \longmapsto \left(\frac{\operatorname{Im}(z_1)}{\omega_1 \frac{\sqrt 3}{2}}, \dots, \frac{\operatorname{Im}(z_{10})}{\omega_1 \frac{\sqrt 3}{2}}\right) \bmod \mathbb Z^{10}
   $$
   is a **smooth special Lagrangian $T^{10}$-fibration** with respect to $(\omega_{\mathrm{inv}}, \Omega_B)$ (every fibre has phase $0$). Its zero fibre is the real locus $\pi_{\mathrm{SYZ}}^{-1}(0) = B(\mathbb R) = E(\mathbb R)^{10}$, and the entire Manin $R$-class slice $i^{-1}(U_{\mathbb C}) = \{(mP, m^2P) : m \in \mathbb Z\}$ lies inside the single special Lagrangian $2$-torus $\{b\} \times E(\mathbb R)^2 \subset \pi_{\mathrm{SYZ}}^{-1}(0)$.

3. **(Non-extendability of the Manin $R$-chain dynamics):**
   No positive power $T^k$ ($k \ge 1$) of the Manin $R$-chain generator $T \in \operatorname{Aut}(E_{\mathbb C}^2)$ extends to an automorphism of $Y_{\mathbb C}$, nor does $(T^k)_* \in \operatorname{Aut}(D^b(E_{\mathbb C}^2))$ extend (compatibly with $i_*$) to an autoequivalence of $D^b(Y_{\mathbb C})$ modulo $\operatorname{Pic}(Y_{\mathbb C}) \times \mathbb Z[1]$.

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md`, Appendix (construction of $Y$, $K_Y$ very ample, $B = E^{10} \subset Z \subset Y$, $L$ defined over $\mathbb Q$, $T(x, y) = (x + P, y + 2x + P)$).
- `UniversalManinREquivalence/UniversalRChains.md`, Section 3 (construction of $Y_{\mathrm{univ}}$, $K_{Y_{\mathrm{univ}}}$ very ample).
- Theorem 2 above (collapse of $QH^*(X)$ to the classical cup product).
- Bondal–Kapranov (1989), *Representable functors, Serre functors, and mutations*, Math. USSR Izv. 35, 519–541.
- Bondal–Orlov (2001), *Reconstruction of a variety from the derived category and groups of autoequivalences*, Compos. Math. 125, 327–344.
- Matsumura (1963), *On algebraic groups of birational transformations*, Atti Accad. Naz. Lincei 34, 151–155.
- Hochschild–Kostant–Rosenberg (HKR) isomorphism and additivity of Hochschild homology for semiorthogonal decompositions (Keller 1999, Kuznetsov 2009).

### Proof

**Part 1 (Ambient obstructions on $X \in \{Y_{\mathbb C}, Y_{\mathrm{univ}, \mathbb C}\}$).**
First note that $K_X$ is **very ample** on both $Y_{\mathbb C}$ and $Y_{\mathrm{univ}, \mathbb C}$: for $Y_{\mathbb C}$ we proved $K_Y \cong (K_W \otimes A^\ell)|_Y$ is very ample in Theorem 2; for $Y_{\mathrm{univ}, \mathbb C}$, $K_{Y_{\mathrm{univ}}} \cong (\mathcal O_{\mathbb P^m}(ca_0 - m - 1) \boxtimes (K_{B_*} \otimes H^{cb}))|_{Y_{\mathrm{univ}}}$ is the restriction of the tensor product of a globally generated bundle ($\mathcal O_{\mathbb P^m} \boxtimes K_{B_*}$, since $g(C) \ge 1$ makes $K_C$ globally generated) with a very ample bundle ($\mathcal O_{\mathbb P^m}(ca_0 - m - 1) \boxtimes H^{cb}$), hence is very ample. In particular, $c_1(TX) = -c_1(K_X)$ satisfies $\int_X (-c_1(TX))^{\dim X} = (K_X)^{\dim X} > 0$, so $c_1(TX) \neq 0 \in H^2(X, \mathbb R)$, and $h^0(X, K_X) \ge \dim X + 1 > 0$.

- *No smooth Lagrangian foliation:* Suppose $V \subset TX$ is a smooth Lagrangian subbundle with respect to a symplectic form $\omega$ on $X$. Choose an $\omega$-compatible almost complex structure $J$ on $X$. Then $J(V)$ is orthogonal to $V$ with respect to the Riemannian metric $\omega(\cdot, J\cdot)$, giving an isomorphism of complex vector bundles $TX = V \oplus J(V) \cong V \otimes_{\mathbb R} \mathbb C$. Since any complexified real vector bundle is isomorphic to its complex conjugate, $c_1(TX) = c_1(V \otimes_{\mathbb R} \mathbb C) = -c_1(V \otimes_{\mathbb R} \mathbb C)$ in $H^2(X, \mathbb Z)$, hence $c_1(TX) = 0 \in H^2(X, \mathbb R)$, contradicting $c_1(TX) \neq 0 \in H^2(X, \mathbb R)$. In particular, no smooth Lagrangian torus fibration exists (as its vertical tangent bundle $T^{\mathrm{vert}}X$ would be a smooth Lagrangian subbundle).
- *No compact Calabi–Yau Fukaya mirror:* By Bondal–Kapranov (1989), the Serre functor of $D^b(X)$ is $S_{D^b(X)}(-) = (-) \otimes K_X[\dim X]$ and is preserved by any triangulated equivalence. If $D^b(X) \simeq \mathcal C$ with $\mathcal C$ a $d$-Calabi–Yau triangulated category (so $S_{\mathcal C} \cong [d]$), then $K_X[\dim X] = S_{D^b(X)}(\mathcal O_X) \cong \mathcal O_X[d]$ in $D^b(X)$. Taking cohomology sheaves forces $d = \dim X$ and $K_X \cong \mathcal O_X$, contradicting $c_1(K_X) \neq 0$.
- *Derived rigidity and finiteness:* Since $K_X$ is ample, Bondal–Orlov (2001, Theorems 2.5 and 3.1) implies that $D^b(X) \simeq D^b(X') \implies X' \cong X$ and $\operatorname{Aut}(D^b(X)) \cong (\operatorname{Aut}(X) \ltimes \operatorname{Pic}(X)) \times \mathbb Z[1]$. Since $X$ is smooth projective of general type ($K_X$ ample), Matsumura's theorem (1963) implies that $\operatorname{Aut}(X)$ is finite.
- *No full exceptional collection and non-semisimplicity of $QH^*(X)$:* If $D^b(X) = \langle E_1, \dots, E_r \rangle$ admitted a full exceptional collection, additivity of Hochschild homology would give $HH_k(X) \cong \bigoplus_{j=1}^r HH_k(\mathrm{pt}) = 0$ for all $k \neq 0$. However, by the HKR isomorphism $HH_{-\dim X}(X) \cong H^0(X, \Omega_X^{\dim X}) = H^0(X, K_X) \neq 0$, a contradiction. By Theorem 2, $QH^*(X) = H^*(X, \mathbb Q) \otimes_{\mathbb Q} \Lambda_{\mathrm{Nov}}$ with the classical cup product; every element of $I := H^{>0}(X, \mathbb Q) \otimes_{\mathbb Q} \Lambda_{\mathrm{Nov}}$ is nilpotent ($\alpha^{\dim X + 1} = 0$), while $QH^*(X) / I \cong H^0(X, \mathbb Q) \otimes_{\mathbb Q} \Lambda_{\mathrm{Nov}} \cong \Lambda_{\mathrm{Nov}}$ is a field (when passing to the Novikov field). Thus $QH^*(X)$ is local Artinian with nilradical of codimension $1$, hence maximally non-semisimple and non-isomorphic to the semisimple Jacobian ring $\prod \mathbb C$ of any Morse Landau–Ginzburg superpotential.

**Part 2 (Embedded SYZ fibration on $B_{\mathbb C} = E_{\mathbb C}^{10}$).**
Since $\Lambda = \omega_1(\mathbb Z \oplus \mathbb Z\tau)$ with $\tau = -\frac{1}{2} + i\frac{\sqrt 3}{2}$, we have $\operatorname{Im}(\omega_1) = 0$ and $\operatorname{Im}(\omega_1\tau) = \omega_1\frac{\sqrt 3}{2}$, so $\pi_{\mathrm{SYZ}} \colon B_{\mathbb C} \to (\mathbb R/\mathbb Z)^{10}$ is a well-defined smooth $T^{10}$-fibration whose fibres are the translates $B(\mathbb R) + i\mathbf y$ ($\mathbf y \in \mathbb R^{10} / (\omega_1\frac{\sqrt 3}{2}\mathbb Z)^{10}$). Write $z_j = x_j + i y_j$. Because the polarization $A$ on $V$ (and its restriction $A|_{B_{\mathbb C}} = L^2$) is defined over $\mathbb Q$ (hence over $\mathbb R$), complex conjugation $\sigma(z_1, \dots, z_{10}) = (\bar{z}_1, \dots, \bar{z}_{10})$ satisfies $\sigma^* c_1(A|_{B_{\mathbb C}}) = -c_1(A|_{B_{\mathbb C}})$ in $H^2(B_{\mathbb C}, \mathbb R)$. By uniqueness of the translation-invariant representative $\omega_{\mathrm{inv}} \in c_1(A|_{B_{\mathbb C}})$, we have $\sigma^* \omega_{\mathrm{inv}} = -\omega_{\mathrm{inv}}$. Writing $\omega_{\mathrm{inv}} = \frac{i}{2}\sum_{j,k=1}^{10} h_{jk}\,dz_j \wedge d\bar{z}_k$ with $(h_{jk})$ Hermitian positive definite, $\sigma$-anti-invariance forces $\overline{h_{jk}} = h_{jk}$, so $(h_{jk})$ is real symmetric positive definite and
$$
\omega_{\mathrm{inv}} = \sum_{j, k = 1}^{10} h_{jk}\,dx_j \wedge dy_k.
$$
On every fibre of $\pi_{\mathrm{SYZ}}$, $dy_k = 0$ for all $k = 1, \dots, 10$, so $\omega_{\mathrm{inv}}|_{\text{fibre}} = 0$ (Lagrangian) and $\Omega_B|_{\text{fibre}} = dx_1 \wedge \cdots \wedge dx_{10}$ is strictly real and positive, so $\operatorname{Im}(\Omega_B)|_{\text{fibre}} = 0$ (special Lagrangian of phase $0$). Over $0 \in (\mathbb R/\mathbb Z)^{10}$, $\operatorname{Im}(z_j) \in \omega_1\frac{\sqrt 3}{2}\mathbb Z \iff z_j \in \mathbb R + \omega_1\tau\mathbb Z$, so $\pi_{\mathrm{SYZ}}^{-1}(0) = (\mathbb R/\omega_1\mathbb Z)^{10} = E(\mathbb R)^{10} = B(\mathbb R)$. Since $b \in E(\mathbb R)^8$ and $P \in E(\mathbb R)$, the entire slice $i(E(\mathbb R)^2) = \{b\} \times E(\mathbb R)^2$ — and hence $i^{-1}(U_{\mathbb C}) = \{(mP, m^2P) : m \in \mathbb Z\}$ — lies in the single special Lagrangian fibre $\pi_{\mathrm{SYZ}}^{-1}(0)$.

**Part 3 (Non-extendability of $T^k$).**
If an automorphism $\tilde{T} \in \operatorname{Aut}(Y_{\mathbb C})$ restricted to $T^k$ ($k \ge 1$) on $i(E_{\mathbb C}^2)$, then $\tilde{T}$ would have infinite order because $T^{mk}(O, O) = (mkP, m^2k^2P)$ are pairwise distinct for all $m \in \mathbb Z$ (as $P$ has infinite order). This contradicts the finiteness of $\operatorname{Aut}(Y_{\mathbb C})$ from Part 1. For derived autoequivalences, by Bondal–Orlov (2001) every $\Psi \in \operatorname{Aut}(D^b(Y_{\mathbb C}))$ has the form $\Psi(-) = \tilde{T}_*(-) \otimes \mathcal M[s]$ for unique $\tilde{T} \in \operatorname{Aut}(Y_{\mathbb C})$, $\mathcal M \in \operatorname{Pic}(Y_{\mathbb C})$, and $s \in \mathbb Z$. If $\Psi \circ i_* \cong i_* \circ (T^k)_*$, then applying both sides to skyscraper sheaves $\mathcal O_{(x, y)}$ gives $\mathcal O_{\tilde{T}(i(x, y))}[s] \cong \mathcal O_{i(T^k(x, y))}$, forcing $s = 0$ and $\tilde{T}|_{i(E_{\mathbb C}^2)} = i \circ T^k \circ i^{-1}$, again impossible since $\operatorname{Aut}(Y_{\mathbb C})$ is finite. $\blacksquare$

### Why New

This theorem crystallizes the geometric contrast at the heart of the Manin $R$-equivalence construction: the ambient variety $Y_{\mathbb C}$ is maximally rigid in every mirror-symmetric sense (no smooth Lagrangian fibration, no compact Calabi–Yau mirror, no full exceptional collection, finite $\operatorname{Aut}(Y_{\mathbb C})$, and collapsed quantum cohomology), yet its special fibre $Z_{\mathbb C}$ shelters an embedded $10$-dimensional Calabi–Yau abelian variety $B_{\mathbb C} = E_{\mathbb C}^{10}$ carrying a canonical SYZ special Lagrangian $T^{10}$-fibration whose zero fibre houses the entire undecidable arithmetic $R$-class slice—and whose infinite-order mirror dynamics $T \leftrightarrow \check{T}$ (Theorem 1) are provably trapped inside the special fibre by Matsumura–Bondal–Orlov rigidity.

### Weakest Step

All four obstructions in Part 1 and the non-extendability in Part 3 are unconditional consequences of standard theorems (Bondal–Kapranov, Bondal–Orlov, Matsumura, HKR) and Theorem 2; the only point requiring care is that the Lagrangian-fibration obstruction in Part 1 applies to **smooth** Lagrangian foliations/fibrations (not singular ones, as recorded in the killed-candidates table below).

---

## Candidates Examined and Killed

| Candidate Idea | Verdict | Exact Mathematical Reason Killed |
|---|---|---|
| **1. Quadratic shear of the zero section $L_{\mathrm{sec}} = \{\mathbf p = 0\}$ under $\check{T}_0^n$ giving $\dim HF^*(L_{\mathrm{sec}}, \check{T}_0^n(L_{\mathrm{sec}})) = 4n^2$** | **KILLED (corrected in Theorem 1(3))** | $\check{T}_0(\mathbf q, \mathbf p) = (A\mathbf q, (A^T)^{-1}\mathbf p)$ fixes $L_{\mathrm{sec}} = \{\mathbf p = 0\}$ identically (mirror to $(T_0)_*\mathcal O_{E^2} \cong \mathcal O_{E^2}$), so $\dim HF^*(L_{\mathrm{sec}}, \check{T}_0^n(L_{\mathrm{sec}})) = \dim H^*(T^2; \mathbb C) = 4$ is constant in $n$. The quadratic shear $M_n = \left(\begin{smallmatrix} 1+4n^2 & -2n \\ -2n & 1 \end{smallmatrix}\right)$ and Floer dimension $4n^2$ occur instead on the **principally polarized** section $L_{\mathcal L} = \{\mathbf p = I_2\mathbf q\}$ (mirror to $\mathcal O_E(O) \boxtimes \mathcal O_E(O)$). |
| **2. All-genus / big quantum cohomology collapse on $Y_{\mathrm{univ}, \mathbb C}$** | **KILLED (scoped to small $QH^*$ in Theorem 2(2))** | Although $K_{Y_{\mathrm{univ}}} \cdot \beta > \dim Y_{\mathrm{univ}}$ holds for all $\beta \neq 0$ (collapsing **small** quantum cohomology $QH^*(Y_{\mathrm{univ}, \mathbb C})$), $Y_{\mathrm{univ}, \mathbb C} \subset \mathbb P^m \times C^N$ ($g(C) \ge 1$) is **not** simply connected ($H^1(Y_{\mathrm{univ}, \mathbb C}, \mathbb Q) \neq 0$ by Lefschetz). Insertions from $H^1$ contribute only $k_i = 1 < 2$ to the Dimension Axiom, so for large $n$ the degree count does not force big GW invariants to vanish. By contrast, $Y_{\mathbb C}$ is simply connected ($H^1 = 0$), giving full all-genus primary and descendant vanishing in Theorem 2(1). |
| **3. No singular Lagrangian torus fibration and no Maslov-index-zero Lagrangian torus in $Y_{\mathbb C}$** | **KILLED (scoped to smooth foliations in Theorem 3(1))** | The topological obstruction $TX \cong V \otimes_{\mathbb R} \mathbb C \implies c_1(TX) = 0 \in H^2(X, \mathbb R)$ requires a globally defined smooth Lagrangian subbundle $V \subset TX$. Singular Lagrangian torus fibrations exist even when $c_1(TX) \neq 0$ (e.g., moment maps on toric Fano varieties), and an isolated Maslov-zero Lagrangian torus $L \subset Y_{\mathbb C}$ is not ruled out solely by $c_1(K_Y) \neq 0$ if $K_Y|_L$ is topologically trivial. |
| **4. Detecting Manin $R$-equivalence on $Y_{\mathbb C}$ via Gromov–Witten counts / quantum cohomology** | **KILLED (inverted into Theorem 2)** | Taking $\ell \ge d_Y - 3$ preserves every Manin $R$-equivalence property of $Y$ while forcing every nonzero-degree GW invariant (all genera, all $n$, primary and descendant) to vanish identically. Thus Gromov–Witten theory is completely blind to the arithmetic $R$-equivalence structure of $Y_{\mathbb C}$. |
