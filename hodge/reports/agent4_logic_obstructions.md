# Agent 4 Report: Logic, Complexity, Reverse Mathematics & Obstruction Analysis of the Hodge Conjecture Programme

**Role:** Agent 4 (Logic, Complexity & Obstruction Theorist)  
**Sources Audited:** `HodgeArchive/proof_dossier.md` (§§5–7), `HodgeArchive/source/Hodge_Round2.md` (#6–7), `HodgeArchive/source/Pasted text(3).txt`

---

## Executive Verdict

1. **Archive Audit (§§5–7 & Round II #6–7):** The archive's logic, complexity, and reverse-mathematics results are **overwhelmingly rigorous and properly caveated**, with one minor omission in §6 (the $\Pi^0_2$ equivalence for effective Hodge requires both *soundness and completeness* of the positive and negative certificate searches, not just soundness) and one subtle point in §5's "unnamed frame" (primitivity of $e'$ is automatic from minimal norm $c_0$, and $f_1',\dots,f_{r-1}'$ only need to form a *rational* basis of $(e')^\perp$, which is forced by fixing a nonsingular Gram matrix $g_{ij}$). The elliptic halting encoding $A_e = E_i \times E_e$ in §7 is **100% airtight**, and its general computable-period isogeny test can be sharpened from a $\Sigma^0_2$ upper bound to **$\Sigma^0_2$-completeness**.
2. **Ganz-Tech "Trojan Horse" Strategy (`Pasted text(3).txt`):** **Mathematically dead on arrival as a route to either a counterexample or ZFC-independence.** Four independent obstructions kill it:
   - **Logical Complexity & Shoenfield Absoluteness:** $\mathrm{RHC}_{\overline{\mathbb{Q}}}$ is $\Pi^0_2$ and $\mathrm{RHC}_{\mathbb{C}}$ is $\Pi^1_1$. Both lie inside $\Pi^1_2$, so by **Shoenfield absoluteness**, neither can ever be proved independent of $\mathrm{ZFC}$ by forcing or inner models ($V=L$). (Moreover, the often-assumed equivalence $\mathrm{RHC}_{\overline{\mathbb{Q}}} \iff \mathrm{RHC}_{\mathbb{C}}$ is **not unconditionally known** due to the field-of-definition of Hodge loci and uniform degree bounds in families.)
   - **The Post–Hodge Dichotomy (Exact $\overline{\mathbb{Q}}$ Barrier):** Over $\overline{\mathbb{Q}}$, "is Hodge" is $\Pi^0_1$ and "is $\mathbb{Q}$-algebraic" is $\Sigma^0_1$. Hence **if $\mathrm{RHC}_{\overline{\mathbb{Q}}}$ is true, both predicates are decidable ($\Delta^0_1$) and minimal cycle degree bounds $B(X,p,\alpha)$ are computable**. Consequently, *no* undecidable halting reduction to algebraicity (or Hodge-ness) over $\overline{\mathbb{Q}}$ can exist unless $\mathrm{RHC}_{\overline{\mathbb{Q}}}$ is false — and proving the non-halting soundness of such a reduction is strictly harder than exhibiting a single non-algebraic Hodge class (Theorem 1207).
   - **Fixed-Host & Hypersurface Rigidity:** Membership in the rational algebraic subspace of any fixed $X$ is nonuniformly polynomial-time decidable (Round II #6); ordinary smooth hypersurfaces have trivial cohomology outside middle degree (Round II #1, #5), and the cylinder map from $F_1(X)$ sends algebraic cycles to algebraic cycles.
   - **Homological Collapse of Ganz Undecidability:** Ganz's undecidability (2612.00539v1, 2612.00619v1) lives in $\mathbb{Q}$-rational arithmetic, effective lines, and unbounded rational-curve chains ($R$-equivalence), all of which collapse when passing to rational homological equivalence over $\mathbb{C}$.
3. **Strongest True Theorems:** We prove a new **Uncomputable Witness-Degree Theorem on Constant-Rank Algebraic Families over $\mathbb{C}_{\mathrm{comp}}$** ($A'_e = E_i \times E'_e$ with $\tau_e = 1 + 2^{-s}$ if $e$ halts at $s$ else $1$, where every fibre has $\rho = 4$ and satisfies Hodge, yet minimal cycle/isogeny degree $N_e = 2^s(2^s+1)$ vs $1$ is uncomputably unbounded), establish the exact **Arithmetical/Analytical Hierarchy Calibration** across input languages, and isolate the genuine cycle-theoretic problems where Ganz-style undecidability applies.

---

## 1. Line-by-Line Rigor Audit of the Archive (§§5–7 & Round II #6–7)

### 1.1 Nonuniform Fixed-Host Decidability & Witness Bounds (§5, Round II #6–7)

- **Fixed-variety decidability (Round II #6, §5):** For a fixed smooth projective complex variety $X$ and fixed degree $2p$, $A = H^{2p}_{\mathrm{alg}}(X, \mathbb{Q}) \subseteq H^{2p}(X, \mathbb{Q})$ is a finite-dimensional $\mathbb{Q}$-subspace. Hardcoding a basis of $A$ (or its annihilator) in a fixed rational basis of $H^{2p}(X,\mathbb{Q})$ reduces membership $\alpha \in A$ to Gaussian elimination in polynomial time.
  - **Audit:** **Rigorous.** No computable reduction $e \mapsto \alpha_e \in H^{2p}(X,\mathbb{Q})$ can reduce the Halting Problem to rational algebraicity on a single fixed $X$.
  - **Caveat to note:** This relies on $\alpha$ being supplied as an *exact rational vector* in a fixed basis of $H^{2p}(X,\mathbb{Q})$. If $\alpha$ is supplied as a *computable real/complex cohomology class* (e.g., via computable de Rham coordinates), membership in a proper subspace $A_{\mathbb{R}} \subsetneq H^{2p}(X,\mathbb{R})$ is $\Pi^0_1$-complete (equivalent to zero-testing of computable reals).
- **Fixed-variety linear witness bound (Round II #7):** Let $a_1, \dots, a_r$ be a basis of $A$ represented by integral signed cycles $Z_j = P_j - Q_j$ ($P_j, Q_j$ effective), $M$ their coordinate matrix, $R$ a rational left inverse ($RM = I_r$), and $D \in \mathbb{Z}_{>0}$ clearing denominators of $R$. For $\alpha = v/d \in A$ ($v \in \mathbb{Z}^b$, $d \in \mathbb{Z}_{>0}$), $v = Mw$ with $w = Rv$, so $t = DRv = Dw \in \mathbb{Z}^r$ satisfies $\sum_j t_j a_j = Dv = Dd\alpha$. Grouping positive and negative terms of $\sum t_j (P_j - Q_j) = A_{\mathrm{eff}} - B_{\mathrm{eff}}$ yields $\deg A_{\mathrm{eff}} + \deg B_{\mathrm{eff}} \le L \|t\|_1 \le LK \|v\|_1$ where $L = \max_j(\deg P_j + \deg Q_j)$ and $K = \|DR\|_{1\to 1}$. Thus
  $$W_h(\alpha) := \min\{m + \deg A + \deg B : m\alpha = [A]-[B],\, m \ge 1\} \le Dd + LK\|v\|_1.$$
  - **Audit:** **Exact and rigorous.** (For $A = 0$, $\alpha = 0$ has $W_h(0) = 1 \le d$ with $D=1, K=0$.) Constants $(D,L,K)$ are strictly nonuniform in $X$.
- **Integral algebraic lattice saturation & mod-$\ell$ criterion (§5):** Let $L = H^{2p}(X,\mathbb{Z})/\mathrm{tors}$, $H = L \cap H^{p,p}(X)$, $M = \mathrm{im}(\mathrm{CH}^p(X) \to L) \subseteq H$, and $M_{\mathrm{sat}} = L \cap (M \otimes \mathbb{Q})$. The exact sequence $0 \to M_{\mathrm{sat}}/M \to H/M \to H/M_{\mathrm{sat}} \to 0$ splits $H/M$ into finite torsion $M_{\mathrm{sat}}/M$ and free part $H/M_{\mathrm{sat}}$.
  - **Claim:** $\operatorname{rank} M = \operatorname{rank} H \iff \exists \text{ prime } \ell \text{ such that } M \twoheadrightarrow H/\ell H$.
  - **Audit:** **Rigorous.** By the structure theorem for finitely generated abelian groups, $H/M \cong \mathbb{Z}^r \oplus T$ ($T$ finite), so $(H/M)/\ell(H/M) \cong (\mathbb{Z}/\ell\mathbb{Z})^r \oplus T/\ell T$. This vanishes iff $r = 0$ and $\ell \nmid |T|$. Thus surjectivity for *some* $\ell$ forces $r=0$ (rational Hodge), and conversely $r=0$ allows any prime $\ell \nmid |T|$. As the archive warns, $M$ must come from *characteristic-zero* cycles, and ambient cohomology torsion is quotiented out.

### 1.2 Lattice Arithmetic Interpretation & Defect Arithmetic Dichotomy (§5)

- **Claim:** Any nonzero positive-definite integral lattice $(L, Q)$ interprets $(\mathbb{Z}, +, \cdot)$ via a shortest nonzero vector $e \in L$ and an orthogonal frame $f_1, \dots, f_{r-1} \in e^\perp \cap L$: the equations $Q(x, f_i) = 0$ force $x \in \mathbb{Z}e$, addition is inherited, and $Q(x,y) = Q(z,e)$ defines multiplication.
  - **Audit:** **Rigorous, with one sharpening for the "unnamed frame" existential definition:**
    - Fixing the global minimum nonzero norm $c_0 = \min_{u \in L \setminus \{0\}} Q(u,u)$ in the existential condition $Q(e', e') = c_0$ **automatically forces $e'$ to be primitive** (if $e' = k u$ with $k \ge 2$, then $0 < Q(u,u) = c_0/k^2 < c_0$, impossible).
    - Fixing $Q(e', f'_i) = 0$ and $Q(f'_i, f'_j) = g_{ij}$ for any fixed nonsingular Gram matrix $(g_{ij})$ of a basis of $e^\perp$ guarantees that $f'_1, \dots, f'_{r-1}$ are linearly independent in $(e')^\perp \otimes \mathbb{Q}$. They do **not** even need to generate $(e')^\perp \cap L$ integrally: orthogonality to a $\mathbb{Q}$-basis of $(e')^\perp \otimes \mathbb{Q}$ already forces $x \in \mathbb{Q}e' \cap L = \mathbb{Z}e'$.
- **Defect arithmetic dichotomy:** On $H^{2p}_{\mathrm{prim}}(X,\mathbb{Z})$, $(-1)^p Q$ is positive definite on $H^{p,p}_{\mathrm{prim}}(X,\mathbb{R})$, so the primitive defect lattice $D = A^\perp \cap H^{p,p}_{\mathrm{prim}}(X,\mathbb{Z})/\mathrm{tors}$ is either $0$ or interprets $\mathbb{Z}$-arithmetic.
  - **Audit:** **True and properly deflated by the archive.** Every nonzero positive-definite integral lattice interprets $\mathbb{Z}$ (including $H^{2p}(\mathbb{P}^{2p},\mathbb{Z})$), so arithmetic universality of $D$ provides no independent detector of $D = 0$.
- **Complexity claims (§5):**
  - Linear systems over $\mathbb{Q}, \mathbb{Z}$ in $\mathrm{P}$ (Gaussian elimination / HNF / SNF); binary $Mx = e$ is $\mathrm{NP}$-complete (Exact Cover); totally unimodular $M$ yields integral LP vertices (Cramer); rank-1 bilinear systems with bound $1$ are $\mathrm{NP}$-complete ($x^2=x$ forces $\{0,1\}$, $u=(1-a)(1-b),\, u(1-c)=0$ encodes 3-SAT); for decidable $R(i,b)$, $\exists b\,R(i,b)$ is decidable iff a computable bound on positive witnesses exists; two-sided c.e. sound-and-complete certificates decide by dovetailing (Post's theorem).
  - **Audit:** **All 100% rigorous.**

### 1.3 Reverse Mathematics and Computability (§6)

- **$\mathrm{ACA}_0$ equivalences over $\mathrm{RCA}_0$:**
  1. Uniform positive-witness bounding function $f$ for every recursive $R(i,b)$ ($\forall i\,(\exists b\,R(i,b) \to \exists b \le f(i)\,R(i,b))$) is equivalent to $\mathrm{ACA}_0$ over $\mathrm{RCA}_0$: ($\Rightarrow$) apply to $R(i,b) \iff g(b)=i$ for an injection $g$ to get $\operatorname{ran}(g)$ by bounded $\Delta^0_0$-comprehension; ($\Leftarrow$) form $\{i : \exists b\,R(i,b)\}$ by $\Sigma^0_1$-comprehension and define $f(i) = \mu b\,R(i,b)$ on it, $0$ off it. **Rigorous.**
  2. Rank-one spaces $V_{i,s} = \mathbb{Q}$ iff $\exists b \le s\,(g(b)=i)$ else $0$: uniform ranks or stabilization times recover $\operatorname{ran}(g)$, hence equivalent to $\mathrm{ACA}_0$. **Rigorous.**
  3. Promised all-positive decidable relation $\forall i\,\exists b\,R(i,b)$ admits least-witness function $f(i) = \mu b\,R(i,b)$ in $\mathrm{RCA}_0$ (its graph is $\Delta^0_1$ and totality is promised). **Rigorous.**
- **Trees, $\mathrm{WKL}_0$, $\mathrm{ACA}_0$, and $\Sigma^1_1$:**
  1. Binary tree compactness $\equiv \mathrm{WKL}_0$. Recursive tree with computable coordinate bounds has a branch iff all levels are nonempty ($\Pi^0_1$); unrestricted recursive trees have $\Sigma^1_1$-complete ill-foundedness. **Rigorous.**
  2. **Finitely branching tree coding of $\operatorname{ran}(f)$ ($\mathrm{KL} \implies \mathrm{ACA}_0$):** Node $\sigma \in \mathbb{N}^n$ lies in $T$ iff (i) $\forall i < n\,(\sigma(i) > 0 \to f(\sigma(i)-1)=i)$ and (ii) $\forall i,s < n\,(f(s)=i \to \sigma(i)=s+1)$.
     - **Verification:** Prefix-closed ($\Delta^0_0$ in $f$); infinite in $\mathrm{RCA}_0$ (witnessed by $\sigma_n(i) = s+1$ if $\exists s < n\,(f(s)=i)$ else $0$); $\le 2$-branching at every coordinate since $f$ is injective; any infinite path $p$ satisfies $i \in \operatorname{ran}(f) \iff p(i) > 0$, recovering $\operatorname{ran}(f)$ in $\mathrm{RCA}_0$. **100% rigorous.**
  3. Noncomputable binary paths via recursively inseparable c.e. sets $A = \{e : \varphi_e(e)\downarrow=0\}$, $B = \{e : \varphi_e(e)\downarrow=1\}$. **Rigorous.**
- **$\Pi^0_2$ effective Hodge totality (§6):**
  - **Minor Gap Found:** The dossier states: *"If positive algebraicity and negative non-Hodge certificates are both c.e. and sound, effective Hodge iff parallel search totality $\forall i\,\exists s\,(A(i,s) \lor N(i,s))$, $\Pi^0_2$ for this model."*
  - **Correction:** Soundness alone only gives the implication $(\forall i\,\exists s\,(A(i,s) \lor N(i,s))) \implies \text{effective Hodge}$. To obtain the **equivalence** ($\iff$), **both $A$ and $N$ must be sound AND complete** ($\exists s\,A(i,s) \iff \alpha_i \text{ algebraic}$, and $\exists s\,N(i,s) \iff \alpha_i \text{ not Hodge}$). As we prove in §2.1 below, over $\overline{\mathbb{Q}}$ both sound-and-complete $\Sigma^0_1$ searches genuinely exist.
  - The remark *"Nonprovability of $P$ and implication $\text{defect} \to P$ do not imply no defect"* is **rigorous** (it only gives $T \nvdash \text{defect}$, not $T \vdash \neg\text{defect}$).

### 1.4 The Elliptic Halting Encoding $A_e = E_i \times E_e$ and LPO/$\mathrm{ACA}_0$ Reversal (§7)

Let $t_e = 2^{-s}\sqrt{2}$ if machine $e$ first halts at stage $s \in \mathbb{N}$, else $t_e = 0$.
- **Fast Cauchy computability:** At stage $n$, simulate $e$ for $n$ steps; if halted at $s \le n$, output a rational approximation to $2^{-s}\sqrt{2}$ within $2^{-n}$; else output $0$. If $e$ halts at $s > n$, then $|0 - 2^{-s}\sqrt{2}| = 2^{-s}\sqrt{2} < 2^{-n}(\sqrt{2}/2) < 2^{-n}$. Thus $t_e$ is uniformly a computable real. **Verified.**
- **Isogeny criterion for $E_i = \mathbb{C}/(\mathbb{Z}+i\mathbb{Z})$ and $E_e = \mathbb{C}/(\mathbb{Z}+\tau_e\mathbb{Z})$ with $\tau_e = i(1+t_e)$:**
  - $E_i \sim E_e \iff \exists a,b,c,d \in \mathbb{Z}$ with $ad-bc > 0$ and $\tau_e = \frac{ai+b}{ci+d} = \frac{(ac+bd)+(ad-bc)i}{c^2+d^2}$.
  - Equating real and imaginary parts gives $ac+bd=0$ and $1+t_e = \frac{ad-bc}{c^2+d^2} \in \mathbb{Q}_{>0}$.
  - Since $2^{-s}\sqrt{2} \notin \mathbb{Q}$ for all $s \in \mathbb{N}$, $1+t_e \in \mathbb{Q} \iff t_e = 0 \iff e$ does not halt.
  - Moreover, when $e$ halts, $\tau_e^2 = -(1 + 2^{1-2s} + 2^{1-s}\sqrt{2}) \notin \mathbb{Q}$, so $[\mathbb{Q}(\tau_e):\mathbb{Q}] = 4 \ne 2$, hence $E_e$ has no CM ($\operatorname{End}_{\mathbb{Q}}(E_e) = \mathbb{Q}$). **Verified.**
- **Picard rank via Rosati-symmetric endomorphisms:**
  - With the product principal polarization on $A_e = E_i \times E_e$, the Rosati involution acts on $\begin{pmatrix}\alpha & \beta \\ \gamma & \delta\end{pmatrix} \in \operatorname{End}_{\mathbb{Q}}(A_e)$ by $\begin{pmatrix}\bar\alpha & \gamma^\dagger \\ \beta^\dagger & \bar\delta\end{pmatrix}$.
  - Rosati-symmetry forces $\alpha, \delta \in \mathbb{Q}$ and $\beta = \gamma^\dagger$, so $\rho(A_e) = \dim_{\mathbb{Q}} \operatorname{End}^s_{\mathbb{Q}}(A_e) = 2 + \dim_{\mathbb{Q}} \operatorname{Hom}_{\mathbb{Q}}(E_i, E_e)$.
  - Hence $\rho(A_e) = 4$ if $e$ does not halt ($\operatorname{Hom}_{\mathbb{Q}} = \mathbb{Q}(i)$), and $\rho(A_e) = 2$ if $e$ halts ($\operatorname{Hom}_{\mathbb{Q}} = 0$). **100% verified.**
- **Marked diagonal class $\gamma$ and LPO:**
  - With $y = 1 + t_e$, multiplication by $i$ on $\mathbb{C}$ in the $\mathbb{R}$-basis $(1, iy)$ has matrix $J_y = \begin{pmatrix}0 & -y \\ 1/y & 0\end{pmatrix}$ ($J_y^2 = -I$).
  - The marked cross-term diagonal class $\gamma \in H^1(E_i,\mathbb{Z}) \otimes H^1(E_e,\mathbb{Z})$ corresponds to $\mathrm{id}: H_1(E_i) \to H_1(E_e)$, which is $(1,1)$ iff $J_y = J_1 \iff y = 1 \iff t_e = 0$.
  - By Lefschetz $(1,1)$, $\gamma$ is algebraic $\iff \gamma$ is Hodge $\iff t_e = 0 \iff e \notin K$. Thus marked divisor algebraicity on $(A_e, \gamma)$ is $\Pi^0_1$-complete (uniformly Weihrauch-equivalent to $\mathrm{LPO}$), and the sequence variant $t_n = 2^{-s}\sqrt{2}$ for $f(s)=n$ recovers $\operatorname{ran}(f)$, reversing to $\mathrm{ACA}_0$ at the coded-period level. **100% verified.**
- **Sharpening the general isogeny test:** The dossier correctly notes that $\exists a,b,c,d \in \mathbb{Z}\,(ad-bc > 0 \land \tau_2(c\tau_1+d)=a\tau_1+b)$ is a $\Sigma^0_2$ upper bound (since equality of computable complex numbers is $\Pi^0_1$). In fact, this bound is **tight ($\Sigma^0_2$-complete)** for arbitrary computable periods: rationality of a computable real $x_e \in \mathbb{Q}$ is $\Sigma^0_2$-complete (by coding a $\Sigma^0_2$ predicate $\exists m\,\forall n\,R(e,m,n)$ into a Liouville-spaced series $\sum_k 2^{-k!}$ that truncates iff some $m$ succeeds forever), and $E_i \sim \mathbb{C}/(\mathbb{Z} + i(1+x_e)\mathbb{Z}) \iff x_e \in \mathbb{Q}$.
- **Why exact algebraic input languages avoid this obstruction:** Specifying $E_e$ by exact algebraic equations over $\overline{\mathbb{Q}}$ requires committing at a finite stage to discrete algebraic parameters $(a,b) \in \overline{\mathbb{Q}}^2$; one cannot continuously perturb $j(E_e)$ by $O(2^{-s}\sqrt{2})$ at an unknown halting time $s$. Moreover, for two elliptic curves given by exact equations over $\overline{\mathbb{Q}}$, isogeny is **decidable ($\Delta^0_1$)** via the Masser–Wüstholz effective isogeny degree bound and modular polynomials $\Phi_N(j(E_1), j(E_2)) = 0$.

---

## 2. Ruthless Evaluation of the Ganz-Tech "Trojan Horse" Strategy

The proposal in `source/Pasted text(3).txt` suggests combining Ganz's Fano-of-lines realization (`hexagon:2612.00619v1`) with undecidability of rational curve chains over $\mathbb{C}$ (`hexagon:2612.00539v1`) to *"force a Hodge class on a smooth variety whose algebraicity is equivalent to an unprovable Diophantine statement—potentially constructing an explicit counterexample to the integral or rational Hodge Conjecture, or proving that the Hodge Conjecture itself is independent of ZFC."*

This strategy fails on **four independent structural grounds**.

### 2.1 Exact Logical Complexity of the Hodge Conjecture & Shoenfield Absoluteness

Let $\mathrm{RHC}_{\overline{\mathbb{Q}}}$ denote the Rational Hodge Conjecture for all smooth projective varieties over $\overline{\mathbb{Q}}$, and $\mathrm{RHC}_{\mathbb{C}}$ the full Rational Hodge Conjecture over $\mathbb{C}$.

**Theorem 2.1 (Exact Complexity of $\mathrm{RHC}_{\overline{\mathbb{Q}}}$ and $\mathrm{RHC}_{\mathbb{C}}$).**
1. Over $\overline{\mathbb{Q}}$ (with varieties coded by exact homogeneous ideals over $\overline{\mathbb{Q}}$ and Betti classes coded in a computably constructed triangulation basis of $X(\mathbb{C})$):
   - $\mathrm{Hdg}_{\overline{\mathbb{Q}}} := \{(X/\overline{\mathbb{Q}}, p, \alpha) : \alpha \in H^{2p}(X(\mathbb{C}), \mathbb{Q}) \cap H^{p,p}(X(\mathbb{C}))\}$ is **$\Pi^0_1$**.
   - $\mathrm{Alg}_{\overline{\mathbb{Q}}} := \{(X/\overline{\mathbb{Q}}, p, \alpha) : \alpha \text{ is a } \mathbb{Q}\text{-linear combination of algebraic cycle classes}\}$ is **$\Sigma^0_1$**.
   - Consequently,
     $$\mathrm{RHC}_{\overline{\mathbb{Q}}} \equiv \forall (X/\overline{\mathbb{Q}}, p, \alpha)\,\big(\Pi^0_1 \to \Sigma^0_1\big) \equiv \forall (X/\overline{\mathbb{Q}}, p, \alpha)\,\Sigma^0_1 \in \mathbf{\Pi^0_2}.$$
2. Over $\mathbb{C}$ (coding $X/\mathbb{C}$ by a real/complex tuple $t \in \mathbb{C}^N$ in a $\overline{\mathbb{Q}}$-family):
   - $\alpha_t$ is Hodge is $\Pi^0_1(t)$.
   - By properness and constructibility of bounded-degree algebraic loci $Z_B \subseteq S$ (dossier §3), $\alpha_t$ is algebraic iff $\exists B \in \mathbb{N}\,(t \in Z_B(\mathbb{C}))$, where each $Z_B$ is a Zariski-closed $\overline{\mathbb{Q}}$-subvariety of $S$ (so $t \in Z_B(\mathbb{C})$ is $\Pi^0_1(t)$). Hence algebraicity at $t$ is $\Sigma^0_2(t)$.
   - Consequently,
     $$\mathrm{RHC}_{\mathbb{C}} \equiv \forall S, \alpha\,\forall t \in S(\mathbb{C})\,\big(\Pi^0_1(t) \to \Sigma^0_2(t)\big) \in \mathbf{\Pi^1_1}.$$

*Proof sketch of (1):* Given $X \subset \mathbb{P}^N_{\overline{\mathbb{Q}}}$, smoothness is decidable by Gröbner bases. Passing to real/imaginary parts over the computable ordered field $\mathbb{R}_{\mathrm{alg}}$, effective semi-algebraic triangulation (CAD / Basu–Pollack–Roy) computes a finite simplicial complex $K_X \cong X(\mathbb{C})$ and hence a basis of $H^{2p}(X(\mathbb{C}), \mathbb{Q})$. Algebraic de Rham cohomology $H^{2p}_{\mathrm{dR}}(X/\overline{\mathbb{Q}})$ and its Hodge filtration $F^p$ are computable over $\overline{\mathbb{Q}}$ via Čech hypercohomology of $\Omega^\bullet_{X/\overline{\mathbb{Q}}}$ (using $E_1$-degeneration). The period pairing between simplicial cycles of $K_X$ and algebraic de Rham classes is computable to arbitrary precision $2^{-k}$; since $\alpha$ is rational, $\alpha \in H^{p,p} \iff \alpha \in F^p$, which is the vanishing of finitely many computable complex pairings ($\Pi^0_1$). For algebraicity, by properness of Hilbert schemes over $\overline{\mathbb{Q}}$ and local constancy of cycle classes on connected components, any complex algebraic cycle class on $X_{\mathbb{C}}$ is realized by a cycle defined over $\overline{\mathbb{Q}}$. Enumerating $m \in \mathbb{Z}_{>0}$ and formal integral combinations $\sum n_i [Z_i]$ of codimension-$p$ subvarieties over $\overline{\mathbb{Q}}$, and triangulating $(X(\mathbb{C}), Z_i(\mathbb{C}))$ compatibly, decides $[Z_i] \in H^{2p}(X(\mathbb{C}), \mathbb{Z})/\mathrm{tors}$ exactly. Hence $\mathrm{Alg}_{\overline{\mathbb{Q}}}$ is $\Sigma^0_1$. $\square$

**Important Subtlety on $\mathrm{RHC}_{\overline{\mathbb{Q}}} \overset{?}{\iff} \mathrm{RHC}_{\mathbb{C}}$:**
One must **not** carelessly claim that Lefschetz principle + spreading out reduces $\mathrm{RHC}_{\mathbb{C}}$ to $\mathrm{RHC}_{\overline{\mathbb{Q}}}$. That reduction is **not known unconditionally**, for two distinct reasons:
1. Spreading $X/\mathbb{C}$ to $\mathcal{X} \to S$ over $\overline{\mathbb{Q}}$ with $\overline{\mathbb{Q}}$-generic point $t_0 \in S(\mathbb{C})$, Cattani–Deligne–Kaplan (1995) implies the Hodge locus component $Z_0 \ni t_0$ of $\alpha$ is algebraic over $\mathbb{C}$, **not** that $Z_0$ is defined over $\overline{\mathbb{Q}}$ (the latter is open, tied to Deligne's absolute-Hodge conjecture).
2. Even when $Z_0 = S$ (so $\alpha_t$ is Hodge on all $t \in S(\mathbb{C})$), knowing $\alpha_t$ is algebraic for all $t \in S(\overline{\mathbb{Q}})$ only implies $S(\overline{\mathbb{Q}}) \subseteq \bigcup_B Z_B(\overline{\mathbb{Q}})$; because $S(\overline{\mathbb{Q}})$ is countable, this does **not** force $Z_B = S$ for some uniform $B$ (compare dossier §3).

**Consequence via Shoenfield Absoluteness:**
Both $\Pi^0_2$ ($\mathrm{RHC}_{\overline{\mathbb{Q}}}$) and $\Pi^1_1$ ($\mathrm{RHC}_{\mathbb{C}}$) lie strictly inside $\Pi^1_2$. By **Shoenfield's Absoluteness Theorem (1961)**, every $\Pi^1_2$ sentence is absolute between $V$, Gödel's constructible universe $L$, and all forcing extensions $V[G]$. Therefore:
- **No forcing, large-cardinal-free inner model, or set-theoretic axiom like $\mathrm{CH}$ / $\mathrm{MA}$ can ever establish $\mathrm{ZFC}$-independence of $\mathrm{RHC}_{\overline{\mathbb{Q}}}$ or $\mathrm{RHC}_{\mathbb{C}}$.**
- The *only* conceivable mechanism for $\mathrm{ZFC}$-independence of $\mathrm{RHC}_{\overline{\mathbb{Q}}}$ is proof-theoretic (e.g., $\mathrm{RHC}_{\overline{\mathbb{Q}}}$ is true in $\mathbb{N}$ but its witness-degree function $B(X,p,\alpha)$ grows faster than every $\mathrm{ZFC}$-provably total computable function, or $\mathrm{RHC}_{\overline{\mathbb{Q}}}$ is false in $\mathbb{N}$ with a counterexample whose non-algebraicity is unprovable in $\mathrm{ZFC}$). Ganz's papers contain zero proof-theoretic strength beyond $\mathrm{PA}$/$\mathrm{ACA}_0$ (or $\Sigma^1_1$ for infinite rings) and no mechanism to link cycle degree growth to $\mathrm{ZFC}$-provable totality.

### 2.2 The Post–Hodge Dichotomy & Collapse of the "Persistent Hodge Compiler" (Theorem 1207)

Combining Theorem 2.1 with Post's Theorem ($\Sigma^0_1 \cap \Pi^0_1 = \Delta^0_1$) gives a lethal structural barrier against *any* Ganz-style reduction over $\overline{\mathbb{Q}}$:

**Theorem 2.2 (The Post–Hodge Dichotomy over $\overline{\mathbb{Q}}$).**
1. **Unconditional impossibilities:** No computable map $e \mapsto (X_e/\overline{\mathbb{Q}}, p_e, \alpha_e)$ can satisfy:
   - $(\alpha_e \text{ is Hodge} \iff e \in K)$ (impossible since $\mathrm{Hdg}_{\overline{\mathbb{Q}}} \in \Pi^0_1$ and $K \notin \Pi^0_1$); or
   - $(\alpha_e \text{ is }\mathbb{Q}\text{-algebraic} \iff e \notin K)$ (impossible since $\mathrm{Alg}_{\overline{\mathbb{Q}}} \in \Sigma^0_1$ and $\overline{K} \notin \Sigma^0_1$).
2. **If $\mathrm{RHC}_{\overline{\mathbb{Q}}}$ holds:** Then $\mathrm{Alg}_{\overline{\mathbb{Q}}} = \mathrm{Hdg}_{\overline{\mathbb{Q}}} \in \Sigma^0_1 \cap \Pi^0_1 = \Delta^0_1$. Hence **both "is Hodge" and "is $\mathbb{Q}$-algebraic" are decidable**, and there exists a **computable upper bound** $B(X, p, \alpha)$ on minimal algebraic cycle witness complexity across all smooth projective varieties over $\overline{\mathbb{Q}}$.
3. **Consequence for Persistent Hodge Compilers (sharpening Theorem 1207):** Suppose a computable compiler $e \mapsto (X_e/\overline{\mathbb{Q}}, p_e, \alpha_e)$ satisfies:
   - *(Persistence)* $\alpha_e \in \mathrm{Hdg}_{\overline{\mathbb{Q}}}$ for all $e$; and
   - *(Halting Equivalence)* $\alpha_e \in \mathrm{Alg}_{\overline{\mathbb{Q}}} \iff e \in K$.
   
   Then:
   - It **immediately refutes $\mathrm{RHC}_{\overline{\mathbb{Q}}}$** on *every* non-halting machine $e \notin K$ (including trivial ones like `while true {}` or $x^2+1=0$).
   - Even dropping persistence: *any* computable family $(X_e/\overline{\mathbb{Q}}, p_e, \alpha_e)$ where $\mathrm{Alg}_{\overline{\mathbb{Q}}}$ is undecidable (e.g., $\Sigma^0_1$-complete) **must have infinitely many non-algebraic Hodge classes** (the defect set $\{e : \alpha_e \in \mathrm{Hdg} \setminus \mathrm{Alg}\}$ cannot even be finite, else $\mathrm{Alg}$ would be $\Pi^0_1$ and hence decidable; in fact it cannot even be c.e.!).

**Why Ganz's machinery cannot bypass this barrier:**
- You cannot use undecidability as a "Trojan horse" to *prove* non-algebraicity without already solving the hardest half of the Hodge Conjecture. To prove that a compiler satisfies $(\alpha_e \text{ algebraic} \iff e \in K)$ with $\alpha_e$ persistently Hodge, you must *prove* the direction $(e \notin K \implies \alpha_e \notin \mathrm{Alg}_{\overline{\mathbb{Q}}})$. For a single trivial non-halting machine $e_0$, that proof *is* a direct refutation of $\mathrm{RHC}_{\overline{\mathbb{Q}}}$! Undecidability buys you **zero** leverage on proving non-algebraicity of a Hodge class.
- On the geometric side, Ganz 2612.00619v1 realizes an arbitrary projective scheme $Z$ as $F_1(X)$ on a smooth hypersurface $X \subset \mathbb{P}^{n+1}$. By Weak Lefschetz, $H^{2k}(X,\mathbb{Q}) = \mathbb{Q} h^k$ for $2k \ne n$ (automatically algebraic), so any nontrivial Hodge class must lie in middle cohomology $H^{2p}(X,\mathbb{Q})$ ($n=2p$). The cylinder map from $F_1(X)$ maps *algebraic* cycles on $Z$ to *algebraic* cycles on $X$; it has no mechanism to force a *persistent* Hodge class on $X$ whose algebraicity fails when a chain of rational curves on $Z$ fails to exist. Furthermore, rational-curve connectivity ($R$-equivalence) on a fixed variety $V$ (Ganz 2612.00539v1) is a *rational-equivalence / effective-chain* invariant that collapses completely in homology (points on a connected variety are always homologically equivalent), and cannot reduce to rational cohomology algebraicity on any fixed host by Round II #6.

---

## 3. The Strongest True Theorems Combining Undecidability and Hodge Theory

Theorem 2.2 proves that over $\overline{\mathbb{Q}}$, **rational** Hodge/algebraicity cannot be undecidable (nor have uncomputable witness bounds) unless $\mathrm{RHC}_{\overline{\mathbb{Q}}}$ is false. We now establish the **strongest unconditional theorems** that *are* true regardless of the truth value of the Hodge Conjecture.

### 3.1 Uncomputable Witness-Degree Bounds on Constant-Rank Algebraic Families over $\mathbb{C}_{\mathrm{comp}}$

While witness bounds over $\overline{\mathbb{Q}}$ are computable under $\mathrm{RHC}_{\overline{\mathbb{Q}}}$, over **computable complex varieties** $\mathbb{C}_{\mathrm{comp}}$ (period-coded), witness degree bounds are **unconditionally uncomputable — even for divisors on families of constant maximal Picard rank where every Hodge class is algebraic!**

**Theorem 3.1 (Uncomputable Cycle Degree on a Constant-Rank Algebraic Family).**
*There exists a uniformly computable family of principally polarized complex abelian surfaces $A'_e = E_i \times E'_e$ ($e \in \mathbb{N}$) such that:*
1. *For every $e \in \mathbb{N}$, $E'_e$ is isogenous to $E_i$, the Picard rank is identically $\rho(A'_e) = 4$, and every rational Hodge class on $A'_e$ is algebraic (Lefschetz $(1,1)$).*
2. *Let $N_e$ be the minimal degree of an isogeny $E_i \to E'_e$ (equivalently, up to fixed linear constants, the minimal degree of an algebraic curve on $A'_e$ generating the cross-term Néron–Severi sector $\operatorname{Hom}(E_i, E'_e)_{\mathbb{Q}}$). Then*
   $$N_e = \begin{cases} 1 & \text{if } e \notin K, \\ 2^s(2^s + 1) & \text{if } e \text{ first halts at stage } s. \end{cases}$$
3. *Consequently, $N_e$ is **not bounded above by any computable function of $e$**.*

*Proof.* Define the uniformly computable real number
$$\tau_e := \begin{cases} 1 + 2^{-s} & \text{if } e \text{ first halts at stage } s \in \mathbb{N}, \\ 1 & \text{if } e \text{ never halts.} \end{cases}$$
Fast Cauchy approximation: at stage $n$, simulate $e$ for $n$ steps; output $1 + 2^{-s}$ if halted at $s \le n$, else $1$. The error is $< 2^{-n}$ since $2^{-s} < 2^{-n}$ for $s > n$. Set $E'_e = \mathbb{C}/(\mathbb{Z} + i\tau_e\mathbb{Z})$.

For every $e$, $\tau_e \in \mathbb{Q}_{>0}$, so $E'_e \sim E_i$ and $\rho(A'_e) = 2 + \dim_{\mathbb{Q}}\operatorname{End}_{\mathbb{Q}}(E_i) = 4$. An isogeny $E_i \to E'_e$ of degree $N > 0$ corresponds to $a,b,c,d \in \mathbb{Z}$ with $ad - bc = N$ and $\frac{ai+b}{ci+d} = i\tau_e$, i.e., $ac + bd = 0$ and $\frac{N}{c^2+d^2} = \tau_e$. Writing $c = g c_0$, $d = g d_0$ with $g = \gcd(c,d) > 0$ and $\gcd(c_0, d_0) = 1$, orthogonality $ac_0 + bd_0 = 0$ forces $a = k d_0$, $b = -k c_0$ for some $k \in \mathbb{Z}_{>0}$. Then $N = kg(c_0^2+d_0^2)$ and $\frac{k}{g} = \tau_e$.
- If $e \notin K$: $\tau_e = 1$, achieved by $k=g=1, c_0=0, d_0=1$, giving $N_e = 1$.
- If $e$ halts at $s$: $\tau_e = \frac{2^s+1}{2^s}$ in lowest terms (since $\gcd(2^s+1, 2^s)=1$). Hence $k = m(2^s+1)$ and $g = m \cdot 2^s$ for some $m \in \mathbb{Z}_{>0}$, so
  $$N = m^2 \cdot 2^s(2^s+1)(c_0^2 + d_0^2) \ge 2^s(2^s+1),$$
  with equality attained at $m=1, c_0=0, d_0=1$ ($a=2^s+1, b=0, c=0, d=2^s$).

If a computable function $f(e)$ satisfied $N_e \le f(e)$ for all $e$, then $e \in K \iff e$ halts within $\lfloor \log_2 f(e) \rfloor$ steps, deciding $K$ — contradiction. $\square$

*(Why this does not violate $\mathrm{RCA}_0$ selection for promised all-positive relations: here the witness relation "$w$ is an isogeny $E_i \to E'_e$" is $\Pi^0_1$, not decidable, because verifying $\tau_e = k/g$ on computable reals is $\Pi^0_1$.)*

### 3.2 Exact Hierarchy Calibration Across Input Languages & Cycle Equivalence Relations

| Problem / Predicate | Input Language | Exact Complexity | Status / Mechanism |
| :--- | :--- | :--- | :--- |
| Fixed-$X$ rational algebraicity $\alpha \in A$ | Fixed $X/\mathbb{C}$, $\alpha \in H^{2p}(X,\mathbb{Q})$ | **$\mathrm{P}$ (nonuniform)** | Hardcoded basis + Gaussian elimination (Round II #6) |
| $\mathrm{Hdg}_{\overline{\mathbb{Q}}}$ ("$\alpha$ is Hodge") | Exact $X/\overline{\mathbb{Q}}$, rational Betti $\alpha$ | **$\Pi^0_1$** ($\Delta^0_1$ if $\mathrm{RHC}_{\overline{\mathbb{Q}}}$) | Vanishing of computable period pairings (Thm 2.1–2.2) |
| $\mathrm{Alg}_{\overline{\mathbb{Q}}}$ ("$\alpha$ is $\mathbb{Q}$-algebraic") | Exact $X/\overline{\mathbb{Q}}$, rational Betti $\alpha$ | **$\Sigma^0_1$** ($\Delta^0_1$ if $\mathrm{RHC}_{\overline{\mathbb{Q}}}$) | Hilbert scheme descent to $\overline{\mathbb{Q}}$ + triangulation (Thm 2.1–2.2) |
| $\mathrm{Alg}^{\mathbb{Z}}_{\overline{\mathbb{Q}}}$ ("$\alpha$ is $\mathbb{Z}$-algebraic") | Exact $X/\overline{\mathbb{Q}}$, integral Betti $\alpha$ | **$\Sigma^0_1$** (no Post barrier!) | Integral Hodge is false; decidability open |
| $\mathrm{RHC}_{\overline{\mathbb{Q}}}$ (sentence) | Arithmetic (all $X/\overline{\mathbb{Q}}$) | **$\Pi^0_2$** | Shoenfield-absolute; no forcing independence |
| $\mathrm{RHC}_{\mathbb{C}}$ (sentence) | Second-order arithmetic | **$\Pi^1_1$** | Shoenfield-absolute; no forcing independence |
| Marked divisor Hodge/algebraicity | Computable periods $\mathbb{C}_{\mathrm{comp}}$ | **$\Pi^0_1$-complete** ($\mathrm{LPO}$) | $A_e = E_i \times E_e$ with $t_e = 2^{-s}\sqrt{2}$ (dossier §7) |
| Elliptic curve isogeny $E_1 \sim E_2$ | Exact $E_1, E_2/\overline{\mathbb{Q}}$ | **$\Delta^0_1$ (decidable)** | Masser–Wüstholz bound + modular polynomials $\Phi_N$ |
| Elliptic curve isogeny $E_1 \sim E_2$ | Computable periods $\mathbb{C}_{\mathrm{comp}}$ | **$\Sigma^0_2$-complete** | $\exists (a,b,c,d)$ + $\Pi^0_1$ equality; Liouville coding |
| Minimal cycle degree $B(X,\alpha)$ | Exact $X/\overline{\mathbb{Q}}$ (all $\mathbb{Q}$-alg.) | **Computable if $\mathrm{RHC}_{\overline{\mathbb{Q}}}$** | Parallel search $\mathrm{Alg} \parallel \neg\mathrm{Hdg}$ (Thm 2.2) |
| Minimal cycle degree $N_e$ | Computable periods $\mathbb{C}_{\mathrm{comp}}$ | **Uncomputably unbounded** | $A'_e = E_i \times E'_e$ with $\tau_e = 1 + 2^{-s}$ (Thm 3.1) |
| Existence of $\mathbb{Q}$-line / $R$-equivalence | Exact $X/\mathbb{Q}$ (smooth hypersurface) | **$\Sigma^0_1$-complete** (H10-hard) | Ganz `2612.00619v1` + `2612.00539v1` (arithmetic/effective) |

### 3.3 Where Ganz-Style Undecidability *Actually* Interfaces with Algebraic Cycles

Combining the Post–Hodge Dichotomy with Ganz's realization theorems yields a crisp boundary:
1. **Dead end:** Using Ganz-tech to attack $\mathrm{RHC}_{\overline{\mathbb{Q}}}$ via halting reductions or ZFC-independence.
2. **Viable target 1 (Integral Algebraicity $\mathrm{Alg}^{\mathbb{Z}}_{\overline{\mathbb{Q}}}$):** Because the Integral Hodge Conjecture is *false*, Post's theorem does **not** obstruct $\mathrm{Alg}^{\mathbb{Z}}_{\overline{\mathbb{Q}}}$ from being $\Sigma^0_1$-complete over varying $X/\overline{\mathbb{Q}}$. Proving undecidability of integral algebraicity over $\overline{\mathbb{Q}}$ would be a genuine breakthrough — though it still requires overcoming hypersurface cohomology rigidity (Round II #1, #5) and controlling signed integral cycles rather than effective lines alone.
3. **Viable target 2 (Chow Groups, $R$-Equivalence, and Effective Cones):** Ganz's undecidability naturally governs **unbounded effective cycle witnesses** (minimal chain length for $R$-equivalence over $\mathbb{C}$, existence of $\mathbb{Q}$-rational effective cycles on smooth hypersurfaces, and effective-cone membership vs homological algebraicity). Studying the *kernel* of the cycle class map $\mathrm{CH}^p(X) \to H^{2p}(X,\mathbb{Q})$ (the Griffiths / Abel–Jacobi / $R$-equivalence layers) is where undecidability genuinely lives without colliding with the Post–Hodge barrier.
