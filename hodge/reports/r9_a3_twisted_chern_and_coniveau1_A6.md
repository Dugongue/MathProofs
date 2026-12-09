# Round 9 Slot 3 Report: Non-Decomposable Chern Classes, Brauer-Twisted / Severi–Brauer Sheaves, and the Coniveau-1 Singular Divisor Obstruction on $A_6$

**Epistemic Tags:** `PROVED` / `VERIFIED BY SYMPY` / `NO-GO` / `CONDITIONAL` / `OPEN`  
**Verification Script:** `work/r9_a3_twisted_chern_and_coniveau1_A6.py` (all assertions pass with exit code `0`)  
**Context:** Round 8's **BBDG Flat Amplitude Bound & Trace-Filter Theorem** closed all smooth/SNC/complete-intersection branched covers and flat conic/quadric bundles over a very general Weil sixfold $A_6$, isolating **exact two surviving channels** for realizing the primitive Weil Hodge space $W_K(A_6) \subset H^6_{\mathrm{prim}}(A_6, \mathbb{Q})$:
1. **Channel (i):** Higher-rank non-decomposable Chern classes $c_{3+r}(\mathcal{E})$ and Brauer-twisted / Severi–Brauer pushforwards $f_* c_{3+r}(\mathcal{E})$;
2. **Channel (ii):** Coniveau-1 singular ample divisors $D \in |m\Theta|$ carrying $W_K(A_6)$ in the Gysin image $i_{\widetilde{D},*}(H^4(\widetilde{D}, \mathbb{Q})(-1))$.

This report audits both channels completely, proving exact structural obstructions and reductions for each.

---

## Executive Summary

Let $A_6$ be a very general polarized abelian sixfold of Weil type for $K = \mathbb{Q}(\sqrt{-d_0})$ (including the non-split $d = -2$ case), with $\rho(A_6) = 1$, $\mathrm{NS}(A_6)_{\mathbb{Q}} = \mathbb{Q}\omega$, $\mathrm{Hdg}^2(A_6) = \mathbb{Q}\omega^2$, $\mathrm{Hdg}^3(A_6) = \mathbb{Q}\omega^3 \oplus W_K(A_6)$, $\mathrm{Hdg}^k(A_6) = \mathbb{Q}\omega^k$ for $k \in \{4, 5, 6\}$, and $W_K(A_6)_{\mathbb{C}} = \bigwedge^6 V_+ \oplus \bigwedge^6 V_-$ ($U(1)$-charges $\pm 6$, $\omega \wedge W_K(A_6) = 0$).

1. **`PROVED / VERIFIED BY SYMPY` (`NO-GO`) — Semihomogeneous & Projectively Flat Bundles (Untwisted and Brauer-Twisted):**
   - For any untwisted semihomogeneous / projectively flat bundle $\mathcal{E}$ of rank $r$ on $A_6$, Mukai's theorem forces $\mathrm{ch}(\mathcal{E}) = r \exp(c_1/r)$, so $\mathrm{ch}_3(\mathcal{E}) = \frac{a_1^3}{6 r^2} \omega^3 \in \mathbb{Q}\omega^3 \perp W_K(A_6)$.
   - For any **flat $\alpha$-twisted bundle** $\mathcal{E}$ ($\alpha \in \mathrm{Br}(A_6)[N]$ represented by a rational B-field $B \in \frac{1}{N} H^2(A_6, \mathbb{Z})$), the B-field shifted class $\mathrm{ch}^B(\mathcal{E}) = r \exp(B)$ **does** have a generically nonzero projection onto $W_K(A_6)$ via $(B_{+2})^3 = 6\,\mathrm{Pf}(B_{+2})\,\Omega_+ \neq 0$. However, because $B \notin H^{1,1}(A_6)$ whenever $B_{+2} \neq 0$, $\mathrm{ch}^B(\mathcal{E})$ is **not a Hodge class**, and its invariant untwisted class $w(\mathcal{E}) = \exp(-B)\,\mathrm{ch}^B(\mathcal{E}) = r$ has $w_3(\mathcal{E}) = 0$.
2. **`PROVED / VERIFIED BY SYMPY` — Twisted-to-Untwisted & Severi–Brauer Reduction Theorem:**
   - For **every** Brauer class $\alpha \in \mathrm{Br}(A_6)[N]$ and **every** $\alpha$-twisted class $\mathcal{F} \in K_0(A_6, \alpha)$, the B-field invariant Chern character $w(\mathcal{F}) := \exp(-B)\,\mathrm{ch}^B(\mathcal{F})$ lies in $\bigoplus_p \mathrm{Hdg}^p(A_6, \mathbb{Q})$, and taking the $N$-th tensor power of $\widetilde{\mathcal{F}} = \mathcal{F} \oplus \mathcal{E}_0$ (where $\mathcal{E}_0$ is a flat $\alpha$-twisted bundle of rank $N$, so $r := \mathrm{rk}(\widetilde{\mathcal{F}}) \neq 0$) yields an **untwisted** class $\widetilde{\mathcal{F}}^{\otimes N} \in K_0(A_6)$ satisfying:
     $$\mathrm{ch}_3(\widetilde{\mathcal{F}}^{\otimes N})\big|_{W_K(A_6)} = N r^{N-1} \cdot w_3(\mathcal{F})\big|_{W_K(A_6)}.$$
   - Consequently, $\mathrm{im}(w_3: K_0(A_6, \alpha)_{\mathbb{Q}} \to \mathrm{Hdg}^3(A_6)) = \mathrm{im}(\mathrm{ch}_3: K_0(A_6)_{\mathbb{Q}} \to \mathrm{Hdg}^3(A_6))$ identically. Moreover, for **any** Severi–Brauer variety $f: P \to A_6$ of class $\alpha \in \mathrm{Br}(A_6)[N]$ and relative dimension $r = N-1$, Quillen's K-theory decomposition gives $\mathrm{ch}(f^*\mathcal{F} \otimes \mathcal{O}_P(-j)) = f^* w(\mathcal{F}) \cdot \exp(-j\xi)$ (where the B-field $B$ cancels **identically**), proving:
     $$f_*(\mathrm{CH}^{3+r}(P)_{\mathbb{Q}}) \subseteq \mathrm{im}\big(\mathrm{ch}_3: K_0(A_6)_{\mathbb{Q}} \to \mathrm{Hdg}^3(A_6, \mathbb{Q})\big).$$
   - *(Constructive caveat: while Brauer-twisted sheaves cannot enlarge rational algebraic cohomology beyond untwisted $K_0(A_6)_{\mathbb{Q}}$, they remain a valid **deformation/construction tool**, since $\alpha$-twisted deformations along the 9D Weil family may exist even when untwisted ones are obstructed.)*
3. **`PROVED / VERIFIED BY SYMPY` — Exact Constraints on Any Sheaf $\mathcal{E}$ on $A_6$ with $\mathrm{ch}_3(\mathcal{E})|_{W_K} = \eta \neq 0$:**
   - **Strict Bogomolov–Gieseker:** Any $\mu$-stable locally free (or reflexive) sheaf with $\eta \neq 0$ must satisfy $a_1^2 - 2 r a_2 > 0$ strictly (equality forces projective flatness $\implies \eta = 0$).
   - **Hirzebruch–Riemann–Roch & Hodge–Riemann Sign:** $\int_{A_6} \eta^2 < 0$ strictly (matching $(-1)^{6\cdot 5/2} i^{3-3} = -1$; explicitly $-128(x^2+y^2)$ in our SymPy basis), so $\chi(\mathcal{E}, \mathcal{E}) = (2r a_6 - 2a_1 a_5 + 2a_2 a_4 - a_3^2)\omega^6 + \left|\int_{A_6} \eta^2\right| \in \mathbb{Z}$.
   - **Exact Fourier–Mukai Eigenvalues & Dual BG:** On a principally polarized $A_6$, $\Phi_{\mathcal{P}}^H(\omega^k/k!) = (-1)^k \omega^{6-k}/(6-k)!$ (so $\Phi_{\mathcal{P}}^H(\omega^3) = -\omega^3$), while **$\Phi_{\mathcal{P}}^H|_{W_K(A_6)} = +1$**. Hence $\mathcal{E}$ cannot be FM-anti-invariant, FM-symmetrization isolates a pure $W_K(A_6)$ class, and if $\Phi_{\mathcal{P}}(\mathcal{E})$ is WIT-$i$ and $\mu$-semistable, it obeys the dual BG inequality $5 a_5^2 - 6 a_4 a_6 > 0$.
   - **Atiyah / Kodaira–Spencer Semiregularity Lower Bound ($\dim \mathrm{Ext}^2_0 \ge 12$):** Along the 9D Weil tangent space $T_0 \mathcal{M}_W \subset H^1(A_6, T_{A_6})$, $\kappa \lrcorner \mathrm{ch}_k(\mathcal{E}) = 0$ for all $k$. Along the 12D normal bundle $N_{\mathcal{M}_W/\mathcal{A}_6}$ inside the 21D Siegel space $\mathcal{A}_6$, the contraction $\nu \mapsto \nu \lrcorner \eta \in H^{2,4}(A_6)$ has **full rank 12** and carries **$U(1)$-charges $\{\pm 4\}$**, completely disjoint from $\sigma_3(H^2(\mathcal{O}_{A_6})\cdot \mathrm{Id}_{\mathcal{E}}) = H^{0,2}(A_6) \cup \omega^2$ (charges $\{-2, 0, +2\}$). Factoring through the Buchweitz–Flenner semiregularity map $\sigma_3$ proves unconditionally:
     $$\dim_{\mathbb{C}} \mathrm{Ext}^2_0(\mathcal{E}, \mathcal{E}) \ge 12, \qquad \dim_{\mathbb{C}} \mathrm{Ext}^2(\mathcal{E}, \mathcal{E}) \ge 27.$$
     In particular, **no hyperholomorphic / $\mathrm{Ext}^2_0$-unobstructed sheaf** on $A_6$ can ever realize $W_K(A_6)$.
4. **`PROVED / VERIFIED BY SYMPY` — Coniveau-1 Singular Ample Divisor Theorem & Defect Stratification:**
   - By Deligne's MHS on $U = A_6 \setminus D$ and purity of $H^6(A_6)$, $W_K(A_6) \cap \mathrm{im}(i_{\widetilde{D},*}: H^4(\widetilde{D}, \mathbb{Q})(-1) \to H^6(A_6, \mathbb{Q})) \neq 0 \iff i_{\widetilde{D}}^*|_{W_K(A_6)} \neq 0 \iff W_K(A_6) \cap \ker(H^6(A_6) \to H^6(A_6 \setminus D)) \neq 0$.
   - **Smooth ample divisors ($S = \emptyset$):** Fail unconditionally (`NO-GO`) by Lefschetz ($H^4(A_6) \xrightarrow{\sim} H^4(D)$).
   - **Isolated singularities ($\dim S = 0$):** Fail (`NO-GO`) whenever either (a) the local link satisfies $\mathrm{Gr}^W_6 H^5(L_i) = 0$ (killing all $A_{2k}, E_6, E_8$ singularities), OR (b) the global Hodge-theoretic defect $\delta(D) = 0$ (killing any single isolated singularity $N = 1$ and any collection of nodes imposing independent conditions on $|3m\Theta|$). **Crucial nuance verified by benchmark:** on $X = \mathbb{P}^3 \times \mathbb{P}^3$, a generic ample divisor $D \in |\mathcal{O}(m,m)|$ containing $Z = \mathbb{P}^3 \times \{\mathrm{pt}\}$ has **only $m^3$ isolated $A_1$-nodes**, yet realizes a primitive $(3,3)$-class in $H^4(\widetilde{D})$ precisely because the nodes lie in **special Cayley–Bacharach position** ($h^1(\mathbb{P}^3, \mathcal{I}_S(3m-4)) = 1$). Thus isolated-singularity divisors are **not** unconditionally blocked as a topological class; rather, they require **non-generic Cayley–Bacharach defect $\delta(D) \ge 2$** (at least $h^1(A_6, \mathcal{I}_S(3m\Theta)) \ge 2$ for nodal $D$).
   - **Positive-dimensional singular locus $S = \mathrm{Sing}(D)$ ($d_S \in \{1, 2, 3, 4\}$):** We give the exact Milnor–Steenbrink stratification by $d_S$, showing that transverse $A_1$-nodes produce **zero** rational link cohomology for $d_S \in \{1, 3\}$ ($n_\perp$ even), and characterizing the exact Hodge level and $U(1)$-charge required on $\widetilde{S}$ for every $d_S$.

---

## 1. Channel (i): Semihomogeneous, Brauer-Twisted, and Severi–Brauer Reduction (`PROVED / VERIFIED BY SYMPY`)

### 1.1 Semihomogeneous and Projectively Flat Bundles (`NO-GO`)

Let $\mathcal{E}$ be a vector bundle of rank $r \ge 1$ on $A_6$.

**Theorem 1.1 (Projectively Flat No-Go, Untwisted & Flat Twisted).** `PROVED / VERIFIED BY SYMPY`
1. **Untwisted case:** If $\mathcal{E}$ is semihomogeneous (or more generally, $\mu$-polystable locally free/reflexive with vanishing discriminant $\Delta(\mathcal{E}) = c_1(\mathcal{E})^2 - 2r\,\mathrm{ch}_2(\mathcal{E}) = 0$), then by Mukai (1978) / Simpson–Bando–Siu, $\mathcal{E}$ is projectively flat and $\mathrm{ch}(\mathcal{E}) = r \exp(c_1(\mathcal{E})/r)$. Since $\mathrm{NS}(A_6)_{\mathbb{Q}} = \mathbb{Q}\omega$, writing $c_1(\mathcal{E}) = a_1 \omega$ gives:
   $$\mathrm{ch}_3(\mathcal{E}) = \frac{a_1^3}{6 r^2} \omega^3 \in \mathbb{Q}\omega^3 \perp W_K(A_6).$$
2. **Brauer-twisted B-field test:** Let $\alpha \in \mathrm{Br}(A_6)[N] \cong \big((H^2(A_6, \mathbb{Z})/\mathrm{NS}(A_6)) \otimes \mathbb{Q}/\mathbb{Z}\big)[N] \cong (\mathbb{Z}/N\mathbb{Z})^{65}$ (since $b_2(A_6) = \binom{12}{2} = 66$, $\rho(A_6) = 1$). Every $\alpha \in \mathrm{Br}(A_6)[N]$ is lifted by a rational B-field $B \in \frac{1}{N} H^2(A_6, \mathbb{Z})$ and realized by a **flat holomorphic $\mathrm{PU}(N)$-bundle** (i.e., a flat $\alpha$-twisted vector bundle $\mathcal{E}_0$ of rank $N$ associated to a projective representation $\pi_1(A_6) \to \mathrm{U}(N)$ with commutator cocycle $e^{2\pi i B}$).
   - Decomposing $B = B_{+2} + B_0 + B_{-2} \in \bigwedge^2 V_+ \oplus (V_+ \otimes V_-) \oplus \bigwedge^2 V_-$, the $U(1)$-charge-$+6$ part of $B^3$ is:
     $$(B^3)_{+6} = (B_{+2})^3 = 6\,\mathrm{Pf}(B_{+2})\,\Omega_+ \in W_K(A_6)^{+6},$$
     which is **generically nonzero** (verified in SymPy: $(b_{01} e_0 \wedge e_1 + b_{23} e_2 \wedge e_3 + b_{45} e_4 \wedge e_5)^3 = 6 b_{01} b_{23} b_{45}\,\Omega_+$).
   - **Why this does NOT produce a Hodge class or cycle:** On a very general $A_6$, $H^{1,1}(A_6, \mathbb{Q}) = \mathbb{Q}\omega$ has pure $U(1)$-charge $0$. Hence any rational $B \in H^2(A_6, \mathbb{Q})$ with $B_{+2} \neq 0$ necessarily has a nonzero $(2,0) + (0,2)$ component. Consequently, the B-field shifted class $\mathrm{ch}^B(\mathcal{E}_0) = N \exp(B)$ is **not a Hodge class** in $H^{2*}(A_6, \mathbb{Q})$ (it has nonzero $(2,0)+(0,2)$, $(4,0)+(3,1)+(1,3)+(0,4)$, and $(6,0)+(5,1)+(4,2)+(2,4)+(1,5)+(0,6)$ components). The **Hodge-theoretic invariant** of $\mathcal{E}_0$ is $w(\mathcal{E}_0) := \exp(-B)\,\mathrm{ch}^B(\mathcal{E}_0) = N \in H^0(A_6, \mathbb{Q})$, whose degree-$3$ component is $w_3(\mathcal{E}_0) = 0$. $\square$

### 1.2 General Twisted Sheaves & Severi–Brauer Pushforwards

Let $\alpha \in \mathrm{Br}(A_6)[N]$ be an arbitrary Brauer class with rational B-field lift $B \in \frac{1}{N} H^2(A_6, \mathbb{Z})$. For any $\mathcal{F} \in K_0(A_6, \alpha)$, the Huybrechts–Stellari invariant Chern character:
$$w(\mathcal{F}) := \exp(-B)\cdot \mathrm{ch}^B(\mathcal{F}) \in H^{2*}(A_6, \mathbb{Q})$$
is independent of the choice of lift $B$ (shifting $B \mapsto B + \delta$ for $\delta \in H^2(A_6, \mathbb{Z})$ sends $\mathrm{ch}^B \mapsto \exp(\delta)\mathrm{ch}^B$), is multiplicative ($w(\mathcal{A} \otimes \mathcal{B}) = w(\mathcal{A})\cdot w(\mathcal{B})$), agrees with $\mathrm{ch}$ on untwisted $K_0(A_6)$, and lies in the untwisted Hodge ring $\bigoplus_{p=0}^6 \mathrm{Hdg}^p(A_6, \mathbb{Q})$.

**Theorem 1.2 (Twisted-to-Untwisted & Severi–Brauer Reduction on $A_6$).** `PROVED / VERIFIED BY SYMPY`
1. **Exact $N$-th Tensor Power Reduction:** For every $\alpha \in \mathrm{Br}(A_6)[N]$ and every $\mathcal{F} \in K_0(A_6, \alpha)$, let $\mathcal{E}_0$ be a flat $\alpha$-twisted vector bundle of rank $N$ (so $w(\mathcal{E}_0) = N$). Choosing $m \in \{0, 1\}$ so that $r := \mathrm{rk}(\mathcal{F}) + m N \neq 0$, the class $\widetilde{\mathcal{F}} := \mathcal{F} + m[\mathcal{E}_0] \in K_0(A_6, \alpha)$ has $w_k(\widetilde{\mathcal{F}}) = w_k(\mathcal{F})$ for all $k \ge 1$, and its $N$-th tensor power $\widetilde{\mathcal{F}}^{\otimes N}$ lies in **untwisted** $K_0(A_6)$. Expanding $\mathrm{ch}(\widetilde{\mathcal{F}}^{\otimes N}) = w(\widetilde{\mathcal{F}})^N$ in degree $3$, using $w_1(\mathcal{F}) = a_1 \omega$, $w_2(\mathcal{F}) = a_2 \omega^2$, $w_3(\mathcal{F}) = a_3 \omega^3 + \eta$ ($\omega \wedge \eta = 0$):
   $$\mathrm{ch}_3(\widetilde{\mathcal{F}}^{\otimes N}) = N r^{N-1}\,\eta + \left(N r^{N-1} a_3 + N(N-1) r^{N-2} a_1 a_2 + \binom{N}{3} r^{N-3} a_1^3\right)\omega^3.$$
   Hence:
   $$\mathrm{im}\big(w_3: K_0(A_6, \alpha)_{\mathbb{Q}} \to \mathrm{Hdg}^3(A_6, \mathbb{Q})\big) = \mathrm{im}\big(\mathrm{ch}_3: K_0(A_6)_{\mathbb{Q}} \to \mathrm{Hdg}^3(A_6, \mathbb{Q})\big).$$
2. **Severi–Brauer Pushforward Closure:** Let $f: P \to A_6$ be any Severi–Brauer variety of Brauer class $\alpha \in \mathrm{Br}(A_6)[N]$ and relative dimension $r = N - 1$, with rational hyperplane class $\xi := \frac{1}{N} c_1(-K_{P/A_6}) \in \mathrm{CH}^1(P)_{\mathbb{Q}}$ ($w(\mathcal{O}_P(1)) = \exp(\xi)$). By Quillen's K-theory theorem for Severi–Brauer varieties, $K_0(P)_{\mathbb{Q}} = \bigoplus_{j=0}^{N-1} f^* K_0(A_6, \alpha^{\otimes j})_{\mathbb{Q}} \otimes [\mathcal{O}_P(-j)]$. For any $\mathcal{F} \in K_0(A_6, \alpha^{\otimes j})$:
   $$\mathrm{ch}\big(f^*\mathcal{F} \otimes \mathcal{O}_P(-j)\big) = \big(f^* \exp(j B)\, f^* w(\mathcal{F})\big) \cdot \big(f^* \exp(-j B)\,\exp(-j\xi)\big) = f^* w(\mathcal{F}) \cdot \exp(-j\xi),$$
   in which the B-field $B$ **cancels identically**. Pushing forward by the projection formula gives $f_*(\mathrm{ch}(f^*\mathcal{F} \otimes \mathcal{O}_P(-j))) = w(\mathcal{F}) \cdot f_*(\exp(-j\xi))$. Since $f_*(\xi^{r+k})$ is a polynomial in the untwisted classes $w_i(\mathcal{E})$ of the defining $\alpha$-twisted bundle $\mathcal{E}$ (with $w_1 \in \mathbb{Q}\omega$, $w_2 \in \mathbb{Q}\omega^2$, and $w_3 \in \mathrm{im}(w_3)$), we conclude:
   $$f_*\big(\mathrm{CH}^{3+r}(P)_{\mathbb{Q}}\big) \subseteq \mathrm{im}\big(\mathrm{ch}_3: K_0(A_6)_{\mathbb{Q}} \to \mathrm{Hdg}^3(A_6, \mathbb{Q})\big). \qquad \square$$

**Strategic Remark (`OPEN`):** Theorem 1.2 shows that Brauer-twisted sheaves and Severi–Brauer varieties do **not** bypass the untwisted $K_0(A_6)_{\mathbb{Q}}$ realizability problem by any B-field trick; however, constructing a twisted sheaf $\mathcal{F} \in \mathrm{Coh}(A_6, \alpha)$ with $w_3(\mathcal{F})|_{W_K} \neq 0$ (e.g., by deforming a split Weil sheaf as a twisted sheaf along the 9D Weil family) would immediately yield an untwisted algebraic cycle realizing $W_K(A_6)$ via $\mathrm{ch}_3(\widetilde{\mathcal{F}}^{\otimes N})$.

---

## 2. Exact Constraints on General Sheaves $\mathcal{E}$ with $\mathrm{ch}_3(\mathcal{E})|_{W_K} \neq 0$ (`PROVED / VERIFIED BY SYMPY`)

Let $\mathcal{E}$ be a coherent sheaf of rank $r > 0$ on a very general Weil sixfold $A_6$ with Chern character:
$$\mathrm{ch}(\mathcal{E}) = r + a_1 \omega + a_2 \omega^2 + (a_3 \omega^3 + \eta) + a_4 \omega^4 + a_5 \omega^5 + a_6 \omega^6, \qquad \eta \in W_K(A_6) \setminus \{0\}.$$

### Theorem 2.1 (Four Exact Structural Constraints on $\mathcal{E}$) `PROVED / VERIFIED BY SYMPY`

1. **Strict Bogomolov–Gieseker Inequality:** If $\mathcal{E}$ is $\omega$-slope-semistable and locally free (or reflexive $\mu$-polystable), then:
   $$a_1^2 - 2 r a_2 > 0.$$
   *(Proof: BG gives $a_1^2 - 2r a_2 \ge 0$; equality $\Delta(\mathcal{E}) = 0$ forces projective flatness and hence $\eta = 0$ by Theorem 1.1.)*
2. **Hirzebruch–Riemann–Roch & Hodge–Riemann Definiteness:** Since $\mathrm{td}(A_6) = 1$, $\chi(A_6, \mathcal{E}) = a_6 \omega^6 \in \mathbb{Z}$ is blind to $\eta$, whereas $\chi(\mathcal{E}, \mathcal{E}) = \int_{A_6} \mathrm{ch}(\mathcal{E}^\vee)\,\mathrm{ch}(\mathcal{E})$ isolates $\eta^2$:
   $$\chi(\mathcal{E}, \mathcal{E}) = (2r a_6 - 2 a_1 a_5 + 2 a_2 a_4 - a_3^2)\,\omega^6 - \int_{A_6} \eta^2 \in \mathbb{Z}.$$
   By the Hodge–Riemann Bilinear Relations on the 6-fold $A_6$ ($i^{3-3}(-1)^{6\cdot 5/2} = -1$), the intersection form is **strictly negative definite** on $W_K(A_6, \mathbb{R})$:
   $$\int_{A_6} \eta^2 < 0 \qquad \forall\,\eta \in W_K(A_6, \mathbb{R}) \setminus \{0\}$$
   (verified in SymPy: $\int_{A_6} \eta_{\mathrm{real}}^2 = -128(x^2 + y^2) < 0$). Hence $\eta$ contributes a **strictly positive** term $-\int_{A_6} \eta^2 > 0$ to $\chi(\mathcal{E}, \mathcal{E})$, while the $\omega^6$-coefficient vanishes identically on the semihomogeneous locus $\mathrm{ch}(\mathcal{E}) = r\exp(a_1\omega/r)$.
3. **Exact Cohomological Fourier–Mukai Eigenvalues & Dual BG:** On a principally polarized $A_6$ (with analogous scaling by $\chi(L)$ for non-split $d = -2$), explicit computation of $\Phi_{\mathcal{P}}^H(\gamma) = \pi_{2,*}(e^{c_1(\mathcal{P})} \wedge \pi_1^*\gamma)$ yields:
   $$\Phi_{\mathcal{P}}^H\left(\frac{\omega^k}{k!}\right) = (-1)^k \frac{\omega^{6-k}}{(6-k)!} \quad (0 \le k \le 6), \qquad \Phi_{\mathcal{P}}^H\big|_{W_K(A_6)} = +\mathrm{Id}_{W_K(A_6)}.$$
   In particular, **$\Phi_{\mathcal{P}}^H(\omega^3) = -\omega^3$** while **$\Phi_{\mathcal{P}}^H(\eta) = +\eta$**. Consequently:
   - $\mathcal{E}$ cannot be FM-anti-invariant ($\mathrm{ch}(\Phi_{\mathcal{P}}(\mathcal{E})) \neq -\mathrm{ch}(\mathcal{E})$);
   - The FM-symmetrization $[\mathcal{E}] + [\phi_\omega^*\Phi_{\mathcal{P}}(\mathcal{E})] \in K_0(A_6)$ cancels $a_3 \omega^3$ and doubles $\eta$, isolating a pure $W_K(A_6)$ class in $\mathrm{ch}_3$;
   - If $\Phi_{\mathcal{P}}(\mathcal{E})$ is WIT-$i$ and $\mu$-semistable on $\hat{A}_6$, applying BG to $\mathrm{ch}_0(\widehat{\mathcal{E}}) = (-1)^i 720 a_6$, $\mathrm{ch}_1(\widehat{\mathcal{E}}) = (-1)^{i+1} 120 a_5 \omega$, $\mathrm{ch}_2(\widehat{\mathcal{E}}) = (-1)^i 12 a_4 \omega^2$ yields the **strict dual BG inequality**:
     $$5 a_5^2 - 6 a_4 a_6 > 0.$$
4. **Atiyah / Kodaira–Spencer Semiregularity Obstruction ($\dim \mathrm{Ext}^2_0 \ge 12$):**
   Let $T_0 \mathcal{A}_6 \cong \mathrm{Sym}^2(H^{1,0}(A_6))^\vee \subset H^1(A_6, T_{A_6})$ ($\dim = 21$) be the tangent space to the Siegel moduli space at $A_6$. Under the Weil $U(1)$-action, it decomposes into:
   - the **9-dimensional Weil tangent space** $T_0 \mathcal{M}_W \cong V_+^{0,1} \otimes (V_+^{1,0})^\vee$ ($U(1)$-charge $0$), and
   - the **12-dimensional normal bundle** $N_{\mathcal{M}_W/\mathcal{A}_6} \cong \mathrm{Sym}^2(V_+^{1,0})^\vee \oplus \mathrm{Sym}^2(V_-^{1,0})^\vee$ ($U(1)$-charges $-2$ and $+2$, $6 + 6 = 12$).
   
   For every $\kappa \in T_0 \mathcal{M}_W$, $\kappa \lrcorner \mathrm{ch}_k(\mathcal{E}) = 0$ for all $1 \le k \le 6$ (since $\kappa \lrcorner \omega = 0$ and $\kappa \lrcorner \Omega_+ \in \bigwedge^2 V_+^{1,0} \otimes \bigwedge^4 V_+^{0,1} = 0$). By contrast, for $\nu \in N_{\mathcal{M}_W/\mathcal{A}_6}$, the contraction map:
   $$\nu \longmapsto \nu \lrcorner \eta \in H^{2,4}(A_6)$$
   has **full rank $12$** (verified explicitly in SymPy on a real nonzero $\eta \in W_K(A_6)$) and lands strictly in the **$U(1)$-charge $\{\pm 4\}$** subspace of $H^{2,4}(A_6)$.
   
   By the Buchweitz–Flenner semiregularity theorem, $\nu \lrcorner \mathrm{ch}_3(\mathcal{E}) = \sigma_3(\mathrm{obs}_\nu(\mathcal{E}))$, where $\mathrm{obs}_\nu(\mathcal{E}) = \nu \lrcorner \mathrm{At}(\mathcal{E}) \in \mathrm{Ext}^2(\mathcal{E}, \mathcal{E})$ and $\sigma_3(\alpha) = \frac{1}{2}\mathrm{tr}(\alpha \cdot \mathrm{At}(\mathcal{E})^2)$. Since $r > 0$, $\mathrm{Ext}^2(\mathcal{E}, \mathcal{E}) = H^2(A_6, \mathcal{O}_{A_6}) \cdot \mathrm{Id}_{\mathcal{E}} \oplus \mathrm{Ext}^2_0(\mathcal{E}, \mathcal{E})$ with $\dim H^2(\mathcal{O}_{A_6}) = \binom{6}{2} = 15$. On the trace summand, $\sigma_3(\beta \cdot \mathrm{Id}_{\mathcal{E}}) = a_2\,\beta \cup \omega^2 \in H^{2,4}(A_6)$ has **$U(1)$-charges $\{-2, 0, +2\}$**, which is **completely disjoint** from $\{\pm 4\}$. Therefore $\sigma_3|_{\mathrm{Ext}^2_0(\mathcal{E}, \mathcal{E})}$ has rank $\ge 12$, proving unconditionally:
   $$\dim_{\mathbb{C}} \mathrm{Ext}^2_0(\mathcal{E}, \mathcal{E}) \ge 12, \qquad \dim_{\mathbb{C}} \mathrm{Ext}^2(\mathcal{E}, \mathcal{E}) \ge 27. \qquad \square$$

**Consequence (`NO-GO` for Hyperholomorphic / $\mathrm{Ext}^2_0$-Unobstructed Sheaves):** Any sheaf $\mathcal{E}$ on $A_6$ with $\dim \mathrm{Ext}^2_0(\mathcal{E}, \mathcal{E}) < 12$ — in particular any $\mathrm{Ext}^2_0$-rigid or unobstructed modular sheaf — necessarily has $\mathrm{ch}_3(\mathcal{E})|_{W_K(A_6)} = 0$.

---

## 3. Channel (ii): Coniveau-1 Singular Ample Divisors & Defect Stratification (`PROVED / VERIFIED BY SYMPY`)

Let $D \in |m\Theta|$ be a reduced ample divisor on $A_6$ with singular locus $S := \mathrm{Sing}(D)$ ($\dim S = d_S \le 4$, $\mathrm{codim}_{A_6}(S) = 6 - d_S \ge 2$), open affine complement $U := A_6 \setminus D$, and resolution of singularities $\pi: \widetilde{D} \to D$ with composite morphism $i_{\widetilde{D}} = i_D \circ \pi: \widetilde{D} \to A_6$.

### Theorem 3.1 (Deligne MHS Characterization of Coniveau-1 Realization) `PROVED`

Let $0 \neq \eta \in W_K(A_6)$. The following three conditions are equivalent:
1. $\eta \in \mathrm{im}\big(i_{\widetilde{D},*}: H^4(\widetilde{D}, \mathbb{Q})(-1) \to H^6(A_6, \mathbb{Q})\big)$;
2. $j^*(\eta) = 0$ in $H^6(A_6 \setminus D, \mathbb{Q})$;
3. $i_{\widetilde{D}}^*(\eta) \neq 0$ in $H^6(\widetilde{D}, \mathbb{Q})$ (equivalently, $i_D^*(\eta) \neq 0$ in $\mathrm{Gr}^W_6 H^6(D, \mathbb{Q})$).

*Proof:* From the MHS localization sequence $H^6_D(A_6) \to H^6(A_6) \xrightarrow{j^*} H^6(U)$, purity of $H^6(A_6)$ and strictness of morphisms of MHS give $\ker(j^*) = \mathrm{im}(W_6 H^6_D(A_6) \to H^6(A_6)) = \mathrm{im}(i_{\widetilde{D},*})$, proving $(1) \iff (2)$. Since $\mathrm{im}(i_{\widetilde{D},*})^\perp = \ker(i_{\widetilde{D}}^*: H^6(A_6) \to H^6(\widetilde{D}))$ by Poincaré duality and the intersection pairing is nondegenerate on $W_K(A_6)$ (Theorem 2.1(2)), $(1) \iff (3)$ on the irreducible $\mathbb{Q}$-Hodge substructure $W_K(A_6)$ (with $\mathrm{Gr}^W_6 H^6(D) \xrightarrow{\sim} \mathrm{im}(\pi^*: H^6(D) \to H^6(\widetilde{D}))$ by Deligne's blowup exact sequence). $\square$

### Theorem 3.2 (Smooth & Isolated-Singularity Defect Obstruction) `PROVED / VERIFIED BY SYMPY`

1. **Smooth Ample Divisors ($S = \emptyset$) — `NO-GO`:** By the Lefschetz Hyperplane Theorem, $H^4(A_6) \xrightarrow{\sim} H^4(D)$, so $\mathrm{im}(i_{D,*}) = \omega \cup H^4(A_6) \perp W_K(A_6)$.
2. **Isolated Singularities ($d_S = 0$, $S = \{p_1, \dots, p_N\}$) — Exact Local + Global Defect Criterion:**
   Because $U = A_6 \setminus D$ is a smooth affine 6-fold, $H^k_c(U) = 0$ for all $k < 6$, so $H^4(A_6) \xrightarrow{\sim} H^4(D)$ holds for **every** ample divisor $D$. Let $L_i = D \cap S^{11}_\varepsilon(p_i)$ ($\dim_{\mathbb{R}} L_i = 9$) be the link of $(D, p_i)$. By Milnor's theorem, $\widetilde{H}^j(L_i) = 0$ for $j \notin \{4, 5\}$, and Alexander–Poincaré duality on $D^\circ = D \setminus S$ yields the exact sequence of pure weight-$6$ Hodge structures:
   $$0 \longrightarrow \mathrm{im}\left(\bigoplus_{i=1}^N \mathrm{Gr}^W_6 H^5(L_i) \to \mathrm{Gr}^W_6 H^6(D)\right) \longrightarrow \mathrm{Gr}^W_6 H^6(D) \longrightarrow H^8(A_6)(1) \longrightarrow 0.$$
   Since $\omega \cup W_K(A_6) = 0$, $i_{\widetilde{D}}^*|_{W_K(A_6)} \neq 0$ **requires both**:
   - **(a) Nonvanishing Local Link Weight-6 Part:** $\bigoplus_{i=1}^N \mathrm{Gr}^W_6 H^5(L_i) \neq 0$ (equivalently, $\mathrm{Gr}^W_4 H^4(L_i) \neq 0$, requiring eigenvalue-$1$ Milnor monodromy). This **unconditionally kills** all isolated singularities with trivial $\mathrm{Gr}^W_6 H^5(L_i)$, including all $A_{2k}$, $E_6$, and $E_8$ hypersurface singularities (`NO-GO`).
   - **(b) Positive Global Hodge-Theoretic Defect $\delta(D) \ge 1$ ($\ge 2$ for all of $W_K(A_6)$):** Even for ordinary double points ($A_1$-nodes, where $\mathrm{Gr}^W_6 H^5(L_i) \cong \mathbb{Q}(-3)$), the defect $\delta(D) = \dim \mathrm{im}(\bigoplus_i \mathrm{Gr}^W_6 H^5(L_i) \to H^6(\widetilde{D}))$ vanishes whenever $S$ imposes independent conditions on $|3m\Theta|$ ($h^1(A_6, \mathcal{I}_S(3m\Theta)) = 0$). In particular, **any single isolated singularity ($N = 1$)** and **any generic configuration of nodes** fail unconditionally (`NO-GO`).
   - **Sharpness Benchmark (`VERIFIED BY SYMPY`):** Isolated singularities with **special Cayley–Bacharach defect** *can* realize primitive $(3,3)$-classes: on $X = \mathbb{P}^3 \times \mathbb{P}^3$ (with primitive $(3,3)$-class $\eta = h_1^3 - h_1^2 h_2 + h_1 h_2^2 - h_2^3$), a generic ample divisor $D \in |\mathcal{O}(m, m)|$ containing $Z = \mathbb{P}^3 \times \{p_0\}$ ($[Z] \cdot \eta = 1 \neq 0$) has **only $m^3$ isolated $A_1$-nodes** $S = \{f_1 = f_2 = f_3 = 0\} \subset Z$, yet realizes $[Z] = i_{\widetilde{D},*}([\widetilde{Z}])$ precisely because $S$ is a complete intersection in $Z$ with Cayley–Bacharach defect $h^1(\mathbb{P}^3, \mathcal{I}_S(3m-4)) = 1$. $\square$

### Theorem 3.3 (Exact Stratification for Positive-Dimensional Singular Locus $S = \mathrm{Sing}(D)$) `PROVED / VERIFIED BY SYMPY`

From the local cohomology sequence $H^6_S(A_6) \to H^6_D(A_6) \to H^6_{D^\circ}(A_6 \setminus S)$ and Milnor–Steenbrink semi-purity on the transverse slice $(D_\perp, s)$ of complex dimension $n_\perp = 5 - d_S$ (link $L_\perp$ of real dimension $9 - 2 d_S$, with reduced cohomology concentrated in degrees $\{4 - d_S, 5 - d_S\}$), any realization of $W_K(A_6)$ in $i_{\widetilde{D},*}(H^4(\widetilde{D})(-1))$ arises from either **Source A** (direct support $\mathrm{im}(W_6 H^6_S(A_6) \to H^6(A_6))$) or **Source B** (transverse defect in $H^{d_S}(\widetilde{S}, \mathrm{Gr}^W_{6-d_S} \widetilde{H}^{5-d_S}(L_\perp))$):

| $\dim S = d_S$ | $\mathrm{codim}_{A_6}(S)$ | $n_\perp$ | Source A (Direct Support on $S$) | Transverse $A_1$-Node Link $H^{5-d_S}(L_\perp)$ | Source B: Weight-6 Transverse Defect Term & Hodge Requirement on $\widetilde{S}$ |
| :---: | :---: | :---: | :--- | :--- | :--- |
| **$0$** | $6$ | $5$ | $0$ | $\mathbb{Q}(-3)$ | $H^0(S, \mathrm{Gr}^W_6 H^5(L_\perp))$: requires **Cayley–Bacharach defect** $\delta(D) \ge 2$ ($h^1(A_6, \mathcal{I}_S(3m\Theta)) \ge 2$ for nodes) |
| **$1$** | $5$ | $4$ | $0$ | **$0$** ($\mathbb{Q}$-hom. $S^7$) | $H^1(\widetilde{S}, \mathrm{Gr}^W_5 H^4(L_\perp))$: **$A_1$-nodes give `NO-GO`**; requires **non-nodal** transverse singularity with weight-5 link (type $(3,2)+(2,3)$) coupled to $H^1(\widetilde{S})$ (level $1$) |
| **$2$** | $4$ | $3$ | $0$ | $\mathbb{Q}(-2)$ | $H^2(\widetilde{S}, \mathrm{Gr}^W_4 H^3(L_\perp))$: for transverse $A_1$-nodes (with monodromy $\mathcal{L}$), requires **$H^{1,1}(\widetilde{S}, \mathcal{L}) \neq 0$** (Hodge level $0$) carrying global defect onto $W_K(A_6)$ |
| **$3$** | $3$ | $2$ | $\bigoplus_\alpha \mathbb{Q}[S_\alpha]$ (**circular**) | **$0$** ($\mathbb{Q}$-hom. $S^3$) | $H^3(\widetilde{S}, \mathrm{Gr}^W_3 H^2(L_\perp))$: **$A_1$-nodes give `NO-GO`**; Source A is circular (requires $S$ to contain a Weil 3-fold); non-nodal transverse (e.g. simple elliptic) couples $H^3(\widetilde{S})$ (level $1$) with $H^1(E)(-1)$ |
| **$4$** | $2$ | $1$ | $i_{\widetilde{S},*}(\mathrm{Hdg}^1(\widetilde{S}))$ (non-CI 4-fold) | $\mathbb{Q}(-1)$ | Source A requires a **non-complete-intersection 4-fold $S$** with new $\mathrm{Hdg}^1(\widetilde{S})$ hitting $W_K(A_6)$. For transverse double crossings along a smooth CI 4-fold $S$, Lefschetz $\pi_1(S) \xrightarrow{\sim} \pi_1(A_6)$ forces $\mathcal{L}_{\mathrm{Prym}} = \mathcal{L}_\chi|_S$, whose pushforward to $A_6$ vanishes identically (`NO-GO`) |

---

## 4. Strategic Verdict (`PROVED` / `OPEN`)

1. **Channel (i) is now tightly boxed in:** All untwisted and flat Brauer-twisted semihomogeneous bundles are eliminated (`NO-GO`); Brauer-twisted sheaves and Severi–Brauer varieties reduce unconditionally to untwisted $K_0(A_6)_{\mathbb{Q}}$ via $N$-th tensor powers (with exact B-field cancellation); and any sheaf $\mathcal{E}$ on $A_6$ realizing $W_K(A_6)$ must simultaneously satisfy **strict BG** ($a_1^2 - 2r a_2 > 0$), **strict dual BG** ($5 a_5^2 - 6 a_4 a_6 > 0$ if WIT-$i$ semistable), **positive $\eta$-contribution** $-\int \eta^2 > 0$ in HRR, **FM non-anti-invariance** ($\Phi_{\mathcal{P}}^H|_{W_K} = +1$ vs. $-1$ on $\omega^3$), and the **unconditional deformation-obstruction bound $\dim \mathrm{Ext}^2_0(\mathcal{E}, \mathcal{E}) \ge 12$** ($\dim \mathrm{Ext}^2 \ge 27$).
2. **Channel (ii) is precisely characterized:** Smooth divisors, generic/zero-defect isolated-singularity divisors, transverse $A_1$-nodal curves ($d_S = 1$) and 3-folds ($d_S = 3$), and transverse double crossings along smooth complete-intersection 4-folds ($d_S = 4$) are all **`NO-GO`**. The **minimal** non-circular singular ample divisor mechanisms capable of carrying $W_K(A_6)$ in $H^4(\widetilde{D})$ are:
   - a **Cayley–Bacharach nodal divisor** ($d_S = 0$, $h^1(A_6, \mathcal{I}_S(3m\Theta)) \ge 2$),
   - a **transverse-nodal surface locus** ($d_S = 2$, with $H^{1,1}(\widetilde{S}, \mathcal{L}) \neq 0$), or
   - a **non-complete-intersection 4-fold singular locus** ($d_S = 4$, already witnessing coniveau-2 realization).
   Determining whether any of these three exists on a generic non-split ($d = -2$) Weil sixfold $A_6$ remains **`OPEN`** (and for $d_S = 0$, finding a Cayley–Bacharach node configuration in $|3m\Theta|$ without already knowing a Weil 3-fold $Z \subset A_6$ is the exact geometric dual of constructing $Z$).
