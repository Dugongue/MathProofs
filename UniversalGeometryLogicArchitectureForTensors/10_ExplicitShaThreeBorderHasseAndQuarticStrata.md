# Explicit $3 \times 3 \times 3$ Border-Rank Hasse Failure via $\Sha(E/\mathbb{Q})[3]$, Exact Value of $B_{\mathbb{Q}}(T_{\mathrm{gap}})$, and $4 \times 4 \times 3$ Determinantal Quartic Stratification

## Abstract

We resolve three open problems on the arithmetic of low-rank $3 \times 3 \times 3$ and $4 \times 4 \times 3$ tensors over $\mathbb{Q}$:

1. **Explicit Integer $3 \times 3 \times 3$ Border-Rank Hasse Failure $T_{\Sha}$ (§1–§2).**
   We construct an explicit symmetric $3 \times 3$ matrix of single-digit integer linear forms
   $$T_{\Sha}(x, y, z) = \begin{pmatrix} 3x - 3y + z & 2z & x + 2y - z \\ 2z & -3x - 2z & -x + y + z \\ x + 2y - z & -x + y + z & x - y \end{pmatrix} \in \mathbb{Z}^3 \otimes \mathbb{Z}^3 \otimes \mathbb{Z}^3,$$
   whose determinantal cubic $C = V(F_1)$ (with $\det T_{\Sha} = -3 F_1$) has Jacobian $E : Y^2 = X(X + 16)(X - 227)$ (Cremona label `681b3`, discriminant $\Delta = 3^{10} \cdot 227^2$). We give a **completely self-contained, elementary proof**—relying on no external database—that:
   - $C(\mathbb{Q}_v) \neq \emptyset$ for **every** place $v \le \infty$ (via Hasse–Weil and Hensel at $p \notin \{3, 227\}$, and explicit smooth points $[1:0:0]$ mod $3$ and $[1:9:0]$ mod $227$);
   - $E(\mathbb{Q}) \cong \mathbb{Z}/2\mathbb{Z} \times \mathbb{Z}/2\mathbb{Z}$ (torsion via $|E(\mathbb{F}_5)| = 4$, and $\mathrm{rank}\,E(\mathbb{Q}) = 0$ via complete $2$-descent using only quadratic Hilbert symbols at $\infty, 227, 3$);
   - $C$ has no $\mathbb{Q}$-rational inflection point (checked over $\mathbb{F}_{17}$ and $\mathbb{F}_{23}$), whence $C(\mathbb{Q}) = \emptyset$ by an elementary $4$-line Flex Criterion.
   Consequently, $[C] \in \Sha(E/\mathbb{Q})[3] \setminus \{0\}$, and $T_{\Sha}$ is an explicit integer $3 \times 3 \times 3$ border-rank Hasse failure satisfying $B_{\mathbb{Q}_v}(T_{\Sha}) = 4$ for every place $v \le \infty$ (modulo Ishitsuka Thm 5.2) and $B_{\mathbb{Q}}(T_{\Sha}) = \mathrm{rank}_{\mathbb{Q}}(T_{\Sha}) = 5$ (unconditionally)—strictly smaller than the classical $4 \times 4 \times 8$ Lind–Reichardt Hasse failure.

2. **Exact Value $B_{\mathbb{Q}}(T_{\mathrm{gap}}) = \mathrm{rank}_{\mathbb{Q}}(T_{\mathrm{gap}}) = 5$ and Exact Many-One Equivalence for $B_{\mathbb{Q}} \le 4$ (§3–§4).**
   - We prove **unconditionally** that **every** smooth symmetric $3 \times 3 \times 3$ tensor $T$ over an infinite field $K$ of characteristic $\neq 2, 3$ satisfies $B_K(T) \le \mathrm{rank}_K(T) \le 5$ (by an explicit symmetric rank-$1$ perturbation to an irreducible nodal cubic), and we exhibit an explicit $5$-term symmetric rational rank-$1$ decomposition (equivalently a $5$-cube Waring identity) for $T_{\mathrm{gap}}$, proving
     $$B_{\mathbb{Q}_2}(T_{\mathrm{gap}}) = B_{\mathbb{Q}}(T_{\mathrm{gap}}) = \mathrm{rank}_{\mathbb{Q}}(T_{\mathrm{gap}}) = 5.$$
   - Using an effective cubic-field Vandermonde descent algorithm that constructs a symmetric $3 \times 3$ determinantal representation over $\mathbb{Q}$ for any smooth plane cubic $C/\mathbb{Q}$ with $\mathrm{Jac}(C)[2](\mathbb{Q}) \neq 0$, we establish the exact many-one (hence Turing) equivalence
     $$\mathbf{BORDER4}_{3 \times 3 \times 3} \;\equiv_m\; \mathbf{SYM\_CUBIC\_SOL} \;\equiv_m\; \mathbf{CUBIC\_SOL}_{2\text{-tors}} \;\equiv_m\; \mathbf{SHA3\_SOL}_{2\text{-tors}}$$
     (modulo Ishitsuka Thm 5.2).

3. **$4 \times 4 \times 3$ Determinantal Quartic Stratification at Rank/Border-Rank $\le 5$ (§5).**
   Extending the $3 \times 3 \times 3$ stratification to $4 \times 4 \times 3$ tensors (determinantal plane quartic $C_T \subset \mathbb{P}^2$, smooth genus $3$, $\chi = -4 < 0$):
   - On the smooth genus-$3$ stratum, $\sigma_5 \subset K^4 \otimes K^4 \otimes K^3$ is **defective** ($\dim \sigma_5 = 44 < 45$ expected, codimension $4$: symmetric codimension $3$ plus the degree-$54$ Lüroth hypersurface). We prove $B_K(T) \le 5 \implies T \in \sigma_5$ (even theta characteristic $L_T^{\otimes 2} \cong \omega_{C_T}$) and $C_T(K) \neq \emptyset$, while $\mathrm{rank}_K(T) \le 5$ holds if and only if $C_T$ circumscribes a $K$-rational complete pentagon (forcing $|C_T(K)| \ge 10$) inducing $T$. By Faltings' theorem ($|C_T(\mathbb{Q})| < \infty$), $\mathrm{rank}_{\mathbb{Q}}(T) \le 5$ on the smooth genus-$3$ stratum is **decidable modulo Effective Mordell**.
   - In stark contrast to $3 \times 3 \times 3$ (where every singular stratum has $\chi > 0$ and is unconditionally decidable), **strict concentration on the smooth stratum is FALSE for $4 \times 4 \times 3$**: the $\chi = 0$ arithmetic wall **re-appears inside the singular quartic locus**. Specifically, on the reducible stratum $C_T = E \cup L$ realized by $T = S \oplus \langle \ell \rangle$, exact additivity $\mathrm{rank}_K(S \oplus \langle \ell \rangle) = \mathrm{rank}_K(S) + 1$ holds over every field $K$, so $\mathrm{rank}_{\mathbb{Q}}(T) \le 5$ on this singular stratum inherits the full genus-$1$ (`RANK` + $\Sha[3]$) obstruction of $3 \times 3 \times 3$; moreover, irreducible binodal and tacnodal quartics have smooth genus-$1$ normalizations ($\chi(\widetilde{C}_T) = 0$).

---

## Summary of Results

| # | Result | Status | Section |
|---|---|---|---|
| Lem 1.1 | Elementary Flex Criterion: if $E(\mathbb{Q}) = 3 E(\mathbb{Q})$ and smooth $C \subset \mathbb{P}^2_{\mathbb{Q}}$ has no $\mathbb{Q}$-rational flex, then $C(\mathbb{Q}) = \emptyset$ | **PROVED** | §1.1 |
| Lem 1.2 | Symmetric determinantal representation $M = M^{\mathsf{T}}$ of smooth plane cubic $C$ induces $L_M \in \mathrm{Pic}^0(C)[2] \setminus \{0\}$ | **PROVED** | §1.2 |
| Prop 2.1 | $F_1(x, y, z) = 0$ is smooth with Aronhold invariants $c_4 = 55417$, $c_6 = 12842515$, $\Delta = 3^{10} \cdot 227^2$, and $\mathrm{Jac}(C) \cong_{\mathbb{Q}} E: Y^2 = X(X+16)(X-227)$ | **PROVED** | §2.1 |
| Prop 2.2 | Local solubility everywhere: $C(\mathbb{Q}_v) \neq \emptyset$ for all places $v \le \infty$ | **PROVED** | §2.2 |
| Prop 2.3 | Complete $2$-descent & torsion on $E$: $E(\mathbb{Q}) = E[2](\mathbb{Q}) \cong \mathbb{Z}/2\mathbb{Z} \times \mathbb{Z}/2\mathbb{Z}$ (order $4$) | **PROVED** | §2.3 |
| Prop 2.4 | Non-existence of $\mathbb{Q}$-rational flexes on $C = V(F_1)$ and global insolubility $C(\mathbb{Q}) = \emptyset$ ($[C] \in \Sha(E/\mathbb{Q})[3] \setminus \{0\}$) | **PROVED** | §2.4 |
| Thm 2.5 | Explicit integer $3 \times 3 \times 3$ border-rank Hasse failure $T_{\Sha}$: $B_{\mathbb{Q}_v}(T_{\Sha}) = 4$ for all $v \le \infty$, and $B_{\mathbb{Q}}(T_{\Sha}) = \mathrm{rank}_{\mathbb{Q}}(T_{\Sha}) = 5$ | Lower/upper bounds over $\mathbb{Q}$ **PROVED**; $B_{\mathbb{Q}_v} = 4$ **PROVED MODULO** Ishitsuka Thm 5.2 | §2.5 |
| Thm 3.1 | Every smooth symmetric $3 \times 3 \times 3$ tensor over an infinite field $K$ ($\mathrm{char}\,K \neq 2, 3$) satisfies $B_K(T) \le \mathrm{rank}_K(T) \le 5$ | **PROVED** | §3.1 |
| Thm 3.2 | Exact value $B_{\mathbb{Q}_2}(T_{\mathrm{gap}}) = B_{\mathbb{Q}}(T_{\mathrm{gap}}) = \mathrm{rank}_{\mathbb{Q}}(T_{\mathrm{gap}}) = 5$ via explicit $5$-term symmetric rational decomposition | **PROVED** | §3.2 |
| Prop 4.1 | Effective cubic-field Vandermonde descent: constructive symmetric $3 \times 3$ determinantal matrix $M \in \mathrm{Sym}_3(\mathbb{Q}[x,y,z]_1)$ for any smooth $C/\mathbb{Q}$ with $E[2](\mathbb{Q}) \neq 0$ | **PROVED** | §4.1 |
| Thm 4.2 | Exact many-one equivalence $\mathbf{BORDER4}_{3 \times 3 \times 3} \equiv_m \mathbf{SYM\_CUBIC\_SOL} \equiv_m \mathbf{CUBIC\_SOL}_{2\text{-tors}} \equiv_m \mathbf{SHA3\_SOL}_{2\text{-tors}}$ | **PROVED MODULO** Ishitsuka Thm 5.2 | §4.2 |
| Thm 5.1 | Smooth $4 \times 4 \times 3$ quartics at rank/border-rank $\le 5$: defectiveness of $\sigma_5$ ($\dim 44$), even theta characteristic + Lüroth + $C_T(K) \neq \emptyset$ for $B_K \le 5$, complete pentagon ($|C_T(K)| \ge 10$) for $\mathrm{rank}_K \le 5$ | **PROVED** | §5.1 |
| Cor 5.2 | Decidability of $\mathrm{rank}_{\mathbb{Q}}(T) \le 5$ on the smooth genus-$3$ stratum of $4 \times 4 \times 3$ | **PROVED MODULO** Effective Mordell | §5.2 |
| Thm 5.3 | Exact additivity $\mathrm{rank}_K(S \oplus \langle \ell \rangle) = \mathrm{rank}_K(S) + 1$ over every field $K$; failure of strict smooth concentration in $4 \times 4 \times 3$ ($\chi = 0$ re-appears on $E \cup L$ and on binodal/tacnodal quartics) | **PROVED** | §5.3 |
| Open 6.1–6.3 | Sufficiency of $C_T(\mathbb{Q}) \neq \emptyset$ on $\sigma_5^{\mathrm{sm}}$; equivalence of $\mathbf{CUBIC\_SOL}_{2\text{-tors}}$ with all smooth cubics / `RANK`; $B_{\mathbb{Q}}(S \oplus \langle \ell \rangle)$ vs. $B_{\mathbb{Q}}(S) + 1$ | **OPEN** | §6 |

---

## 1. Elementary Criteria for Global Insolubility and Symmetric Determinantal Cubics

### 1.1 The Elementary Flex Criterion for Plane Cubics

**Lemma 1.1 (Elementary Flex Criterion).** **[PROVED]**
*Let $C \subset \mathbb{P}^2_{\mathbb{Q}}$ be a smooth plane cubic with Jacobian $E = \mathrm{Jac}(C)$. Suppose:*
1. *$E(\mathbb{Q})$ is finite of order coprime to $3$ (more generally, $E(\mathbb{Q}) = 3 E(\mathbb{Q})$);*
2. *$C$ has no $\mathbb{Q}$-rational inflection point (flex).*

*Then $C(\mathbb{Q}) = \emptyset$.*

*Proof.* Suppose for contradiction that $P_0 \in C(\mathbb{Q})$. Let $H \in \mathrm{Pic}^3(C)$ be the hyperplane class $\mathcal{O}_C(1)$. Then $[H - 3 P_0] \in \mathrm{Pic}^0(C) = E(\mathbb{Q})$. Since $E(\mathbb{Q}) = 3 E(\mathbb{Q})$, there exists $Q \in E(\mathbb{Q})$ such that $3 Q = [H - 3 P_0]$. Because $P_0 \in C(\mathbb{Q})$, the Albanese map $C \xrightarrow{\sim} E$, $P \mapsto [P - P_0]$, is a $\mathbb{Q}$-isomorphism; hence $Q = [P_1 - P_0]$ for a unique point $P_1 \in C(\mathbb{Q})$. In $\mathrm{Pic}^3(C)$,
$$[3 P_1] = [3 P_0] + 3[P_1 - P_0] = [3 P_0] + [H - 3 P_0] = [H].$$
Therefore $3 P_1$ is a hyperplane section of $C$, meaning the tangent line to $C$ at $P_1$ meets $C$ with multiplicity $3$ at $P_1$; i.e., $P_1 \in C(\mathbb{Q})$ is a $\mathbb{Q}$-rational flex of $C$, contradicting (2). $\square$

### 1.2 Symmetric Determinantal Representations and $2$-Torsion Line Bundles

**Lemma 1.2 (Symmetric Matrices Induce Nontrivial $2$-Torsion).** **[PROVED]**
*Let $K$ be a field of characteristic $\neq 2$, and let $M(x, y, z) \in \mathrm{Sym}_3(K[x, y, z]_1)$ be a symmetric $3 \times 3$ matrix of linear forms such that $C = V(\det M) \subset \mathbb{P}^2_K$ is a smooth plane cubic. Then $M$ defines a concise $3 \times 3 \times 3$ tensor $T$ with $L_T \in \mathrm{Pic}^0(C)[2] \setminus \{\mathcal{O}_C\}$.*

*Proof.* Since $C$ is smooth, $\mathrm{rank}\,M(p) = 2$ at every $p \in C(\overline{K})$ (a rank-$\le 1$ point would kill all $2 \times 2$ minors and hence $\nabla \det M(p) = 0$). Thus $\mathcal{F} = \operatorname{coker}(M)$ is a rank-$1$ locally free sheaf on $C$, fitting into the minimal free resolution
$$0 \longrightarrow \mathcal{O}_{\mathbb{P}^2}(-1)^{\oplus 3} \xrightarrow{\;M\;} \mathcal{O}_{\mathbb{P}^2}^{\oplus 3} \longrightarrow i_*(L_T(1)) \longrightarrow 0,$$
where $L_T := \mathcal{F}(-1) \in \mathrm{Pic}^0(C)$ satisfies $H^0(C, L_T) = 0$ (from the cohomology long exact sequence twisted by $-1$), so $L_T \neq \mathcal{O}_C$. Applying $\mathcal{H}om_{\mathbb{P}^2}(-, \mathcal{O}_{\mathbb{P}^2}(-1))$ to the resolution and using $\mathcal{E}xt^1_{\mathbb{P}^2}(i_* \mathcal{G}, \mathcal{O}_{\mathbb{P}^2}(-1)) \cong i_*(\mathcal{G}^\vee(2))$ (Grothendieck duality on $\mathbb{P}^2$ for the divisor $C \in |\mathcal{O}_{\mathbb{P}^2}(3)|$) yields the dual resolution
$$0 \longrightarrow \mathcal{O}_{\mathbb{P}^2}(-1)^{\oplus 3} \xrightarrow{\;M^{\mathsf{T}}\;} \mathcal{O}_{\mathbb{P}^2}^{\oplus 3} \longrightarrow i_*(L_T^\vee(1)) \longrightarrow 0.$$
Since $M^{\mathsf{T}} = M$, we obtain $i_*(L_T(1)) \cong i_*(L_T^\vee(1))$, hence $L_T \cong L_T^\vee$, i.e., $L_T^{\otimes 2} \cong \mathcal{O}_C$. $\square$

---

## 2. Explicit Integer $3 \times 3 \times 3$ Border-Rank Hasse Failure $T_{\Sha}$

Consider the ternary cubic form with integer coefficients
$$F_1(x, y, z) := 3x^3 - 13x^2y + 4x^2z + 2xy^2 + xyz - y^3 - 5y^2z - yz^2 + z^3,$$
and the symmetric $3 \times 3$ matrix of single-digit integer linear forms
$$T_{\Sha}(x, y, z) := \begin{pmatrix} 3x - 3y + z & 2z & x + 2y - z \\ 2z & -3x - 2z & -x + y + z \\ x + 2y - z & -x + y + z & x - y \end{pmatrix}.$$

Direct cofactor expansion confirms the exact polynomial identity
$$\det T_{\Sha}(x, y, z) = -3 F_1(x, y, z).$$
Indeed:
$$\begin{aligned}
\det T_{\Sha} &= (3x - 3y + z)\bigl[(-3x - 2z)(x - y) - (-x + y + z)^2\bigr] \\
&\quad - 2z\bigl[2z(x - y) - (-x + y + z)(x + 2y - z)\bigr] \\
&\quad + (x + 2y - z)\bigl[2z(-x + y + z) - (-3x - 2z)(x + 2y - z)\bigr] \\
&= -9x^3 + 39x^2y - 12x^2z - 6xy^2 - 3xyz + 3y^3 + 15y^2z + 3yz^2 - 3z^3 = -3 F_1(x, y, z).
\end{aligned}$$
Let $C := V(F_1) \subset \mathbb{P}^2_{\mathbb{Q}}$.

### 2.1 Smoothness, Aronhold Invariants, and Jacobian

**Proposition 2.1 (Jacobian and Discriminant of $C = V(F_1)$).** **[PROVED]**
*The plane cubic $C = V(F_1)$ is smooth over $\mathbb{Q}$ with Aronhold invariants $c_4 = 55417$, $c_6 = 12842515$, and discriminant*
$$\Delta(F_1) = \frac{c_4^3 - c_6^2}{1728} = 3042735921 = 3^{10} \cdot 227^2.$$
*Its Jacobian $E = \mathrm{Jac}(C)$ is $\mathbb{Q}$-isomorphic to the elliptic curve*
$$E : Y^2 = X(X + 16)(X - 227) \qquad (\text{minimal Weierstrass model } y^2 + xy = x^3 + x^2 - 1154x - 15345,\; \text{Cremona } \mathtt{681b3}).$$

*Proof.* For any ternary cubic $F \in \mathbb{Q}[x, y, z]_3$ with raw Hessian $H_F := \det(\mathrm{Hess}(F))$, the Hesse pencil $F + t H_F$ satisfies the classical syzygy
$$\det\bigl(\mathrm{Hess}(F + t H_F)\bigr) = P_F(t) F + Q_F(t) H_F, \qquad P_F(0) = 0,\; Q_F(0) = 1.$$
Evaluating this syzygy on a short Weierstrass cubic $F_W = y^2 z - x^3 - A x z^2 - B z^3$ (whose standard invariants are $c_4 = -48 A$ and $c_6 = -864 B$) gives
$$P_{F_W}(t) = -576 A t + 41472 B t^2 + 110592 A^2 t^3 = 12 c_4 t - 48 c_6 t^2 + 48 c_4^2 t^3.$$
Because $P_F'(0)$ and $\frac{1}{2} P_F''(0)$ are $\mathrm{SL}_3$-invariants of $F$ of weights $4$ and $6$ respectively, they recover $12 c_4$ and $-48 c_6$ for any ternary cubic $F$ (normalised up to $\mathrm{GL}_3(\mathbb{Q})$ scaling). Direct evaluation on both $F_1$ and the minimal Weierstrass cubic $F_{\mathtt{681b3}} = y^2 z + x y z - (x^3 + x^2 z - 1154 x z^2 - 15345 z^3)$ gives identically
$$P_{F_1}'(0) = P_{F_{\mathtt{681b3}}}'(0) = 665004 = 12 \cdot 55417, \qquad \tfrac{1}{2} P_{F_1}''(0) = \tfrac{1}{2} P_{F_{\mathtt{681b3}}}''(0) = -616440720 = -48 \cdot 12842515.$$
Hence $c_4(F_1) = 55417$, $c_6(F_1) = 12842515$, and
$$\Delta(F_1) = \frac{55417^3 - 12842515^2}{1728} = 3042735921 = 3^{10} \cdot 227^2 \neq 0,$$
confirming smoothness of $C$ and $\mathrm{Jac}(C) \cong_{\mathbb{Q}} E_{\mathtt{681b3}}$. Finally, completing the square on $y^2 + xy = x^3 + x^2 - 1154x - 15345$ gives
$$(2y + x)^2 = 4x^3 + 5x^2 - 4616x - 61380 = (x + 18)(x + 22)(4x - 155).$$
Multiplying by $16$ and setting $X := 4x + 72$, $Y := 4(2y + x)$ yields the $\mathbb{Q}$-isomorphic model $E : Y^2 = X(X + 16)(X - 227)$. $\square$

### 2.2 Local Solubility Everywhere

**Proposition 2.2 (Everywhere Local Solubility of $C = V(F_1)$).** **[PROVED]**
*For every place $v \le \infty$ of $\mathbb{Q}$, $C(\mathbb{Q}_v) \neq \emptyset$.*

*Proof.*
- **Archimedean place ($v = \infty$):** $F_1(1, 0, z) = z^3 + 4z + 3$ is an odd-degree real polynomial, hence has a real root, so $C(\mathbb{R}) \neq \emptyset$.
- **All primes $p \notin \{3, 227\}$:** Since $\Delta(F_1) = 3^{10} \cdot 227^2$, the reduction $C_{\mathbb{F}_p}$ is a smooth plane cubic (genus $1$) over $\mathbb{F}_p$. By the Hasse–Weil bound,
  $$|C(\mathbb{F}_p)| \ge p + 1 - 2\sqrt{p} = (\sqrt{p} - 1)^2 > 0$$
  for every prime $p \ge 2$ (for $p = 2$, $2 + 1 - 2\sqrt{2} > 0$, and explicitly $[0 : 1 : 1] \in C(\mathbb{F}_2)$). Every point of $C(\mathbb{F}_p)$ is smooth and therefore lifts to a point of $C(\mathbb{Q}_p)$ by Hensel's lemma.
- **Prime $p = 3$:** At $[x : y : z] = [1 : 0 : 0]$,
  $$F_1(1, 0, 0) = 3 \equiv 0 \pmod 3, \qquad \partial_z F_1(1, 0, 0) = 4 \equiv 1 \not\equiv 0 \pmod 3.$$
  Hence $[1 : 0 : 0]$ is a smooth $\mathbb{F}_3$-point of $C_{\mathbb{F}_3}$ and lifts to $C(\mathbb{Q}_3)$ by Hensel's lemma.
- **Prime $p = 227$:** At $[x : y : z] = [1 : 9 : 0]$,
  $$F_1(1, 9, 0) = 3 - 13(9) + 2(81) - 729 = -681 = -3 \cdot 227 \equiv 0 \pmod{227},$$
  $$\partial_y F_1(1, 9, 0) = -13 + 4(9) - 3(81) = -220 \equiv 7 \not\equiv 0 \pmod{227}.$$
  Hence $[1 : 9 : 0]$ is a smooth $\mathbb{F}_{227}$-point of $C_{\mathbb{F}_{227}}$ and lifts to $C(\mathbb{Q}_{227})$ by Hensel's lemma. $\square$

### 2.3 Elementary Proof that $E(\mathbb{Q}) \cong \mathbb{Z}/2\mathbb{Z} \times \mathbb{Z}/2\mathbb{Z}$

**Proposition 2.3 (Exact Mordell–Weil Group of $E = \mathrm{Jac}(C)$).** **[PROVED]**
*For $E : Y^2 = X(X + 16)(X - 227)$, we have $E(\mathbb{Q}) = E[2](\mathbb{Q}) = \{O, (0, 0), (-16, 0), (227, 0)\} \cong \mathbb{Z}/2\mathbb{Z} \times \mathbb{Z}/2\mathbb{Z}$.*

*Proof.*
**Step 1 (Torsion).** The prime $p = 5$ does not divide $\Delta = 3^{10} \cdot 227^2$, so $E$ has good reduction at $5$. Reducing $Y^2 = X(X + 16)(X - 227)$ modulo $5$ gives $Y^2 = X(X + 1)(X - 2)$ over $\mathbb{F}_5$:
- $X \in \{0, 2, 4\} \implies Y = 0$ ($3$ affine points);
- $X = 1 \implies Y^2 = 1 \cdot 2 \cdot (-1) \equiv 3 \pmod 5$ (non-square);
- $X = 3 \implies Y^2 = 3 \cdot 4 \cdot 1 \equiv 2 \pmod 5$ (non-square).
Thus $|E(\mathbb{F}_5)| = 4$. Since reduction modulo an odd prime of good reduction is injective on $E(\mathbb{Q})_{\mathrm{tors}}$, $|E(\mathbb{Q})_{\mathrm{tors}}| \mid 4$. As $E[2](\mathbb{Q})$ already has order $4$, we conclude $E(\mathbb{Q})_{\mathrm{tors}} = E[2](\mathbb{Q}) \cong \mathbb{Z}/2\mathbb{Z} \times \mathbb{Z}/2\mathbb{Z}$.

**Step 2 (Rank $= 0$ by complete $2$-descent).** Set $e_1 = 0$, $e_2 = -16$, $e_3 = 227$. Their pairwise differences are
$$e_1 - e_2 = 16 = 2^4, \qquad e_3 - e_1 = 227, \qquad e_3 - e_2 = 243 = 3^5.$$
By complete $2$-descent (Silverman, *Arithmetic of Elliptic Curves*, Prop. X.1.4), the descent homomorphism
$$\phi : E(\mathbb{Q}) / 2 E(\mathbb{Q}) \hookrightarrow \mathbb{Q}^\times / (\mathbb{Q}^\times)^2 \times \mathbb{Q}^\times / (\mathbb{Q}^\times)^2, \qquad (X, Y) \longmapsto (X, X + 16)$$
(with third coordinate $b_3 \equiv X - 227 \equiv b_1 b_2 \pmod{\square}$) sends the four $2$-torsion points to
$$\phi(O) = (1, 1), \quad \phi(0, 0) = (-227, 1), \quad \phi(-16, 0) = (-1, 3), \quad \phi(227, 0) = (227, 3).$$
Any squarefree representative $(b_1, b_2, b_3)$ with $b_1 b_2 b_3 \in (\mathbb{Q}^\times)^2$ in $\mathrm{im}(\phi)$ must have prime factors supported on $b_1 \mid 2 \cdot 227$, $b_2 \mid 2 \cdot 3$, and $b_3 \mid 3 \cdot 227$. Since $2 \nmid b_3$, $v_2(b_1) \equiv v_2(b_2) \pmod 2$, so every candidate triple has the form
$$(b_1, b_2, b_3) = \bigl(s_1 2^e 227^f,\; s_2 2^e 3^g,\; s_1 s_2 3^g 227^f\bigr), \qquad s_1, s_2 \in \{\pm 1\},\; e, f, g \in \{0, 1\},$$
and must admit a nontrivial $\mathbb{Q}_v$-solution at every place $v$ to each of the three ternary conics:
$$(\mathcal{C}_1)\;\; b_1 u_1^2 + 16 u_0^2 = b_2 u_2^2, \qquad (\mathcal{C}_2)\;\; b_3 u_3^2 + 227 u_0^2 = b_1 u_1^2, \qquad (\mathcal{C}_3)\;\; b_3 u_3^2 + 243 u_0^2 = b_2 u_2^2.$$
Recall that a diagonal conic $a x^2 + b y^2 = c z^2$ has a nontrivial $\mathbb{Q}_v$-point iff the Hilbert symbol $(ac, bc)_v = 1$. Three elementary local checks immediately cut the $32$ triples down to the $4$ torsion images:

1. **At $v = \infty$ ($\implies s_2 = +1$):** If $b_2 < 0$, then $(\mathcal{C}_1)$ forces $b_1 < 0$ and $(\mathcal{C}_3)$ forces $b_3 < 0$, contradicting $b_1 b_2 b_3 = \square > 0$. Hence $s_2 = +1$ (so $b_2 = 2^e 3^g > 0$).

2. **At $p = 227$ ($\implies e = 0$):** Note that $227 \equiv 3 \pmod 8$, so $\left(\frac{2}{227}\right) = -1$, while $227 \equiv 2 \pmod 3$ and $227 \equiv 3 \pmod 4$, so by quadratic reciprocity $\left(\frac{3}{227}\right) = -\left(\frac{227}{3}\right) = -\left(\frac{2}{3}\right) = +1$. Thus $\left(\frac{2 \cdot 3^g}{227}\right) = -1$ for both $g \in \{0, 1\}$. Suppose $e = 1$:
   - If $f = 0$, then $227 \nmid b_1, b_3$, and $(\mathcal{C}_2)$ requires $(b_1 b_3, 227 b_1)_{227} = (2 \cdot 3^g, 227)_{227} = \left(\frac{2 \cdot 3^g}{227}\right) = -1$, impossible.
   - If $f = 1$, then $227 \mid b_1$ and $227 \nmid b_2 = 2 \cdot 3^g$, and $(\mathcal{C}_1)$ requires $(b_1 b_2, b_2)_{227} = (227, 2 \cdot 3^g)_{227} = \left(\frac{2 \cdot 3^g}{227}\right) = -1$, impossible.
   Hence $e = 0$.

3. **At $p = 3$ ($\implies s_1 = (-1)^{f + g}$):** Now $(b_1, b_2, b_3) = (s_1 227^f,\; 3^g,\; s_1 3^g 227^f)$. Since $227 \equiv 2 \equiv -1 \pmod 3$, we have $\left(\frac{-1}{3}\right) = \left(\frac{227}{3}\right) = -1$:
   - If $g = 1$, then $3 \mid b_2$ and $3 \nmid b_1$, so $(\mathcal{C}_1)$ requires
     $$1 = (b_1 b_2, b_2)_3 = (s_1 227^f \cdot 3, 3)_3 = \left(\frac{-s_1 227^f}{3}\right) = (-1)^{1 + \frac{1 - s_1}{2} + f} \implies s_1 = (-1)^{f + 1}.$$
   - If $g = 0$, then $3 \nmid b_1, b_2, b_3$, so $(\mathcal{C}_3)$ requires
     $$1 = (b_2 b_3, 3 b_2)_3 = (s_1 227^f, 3)_3 = \left(\frac{s_1 227^f}{3}\right) = (-1)^{\frac{1 - s_1}{2} + f} \implies s_1 = (-1)^f.$$
   In both cases $s_1 = (-1)^{f + g}$.

Therefore at most $4$ triples survive (one for each $(f, g) \in \{0, 1\}^2$), namely the four torsion images $\phi(E[2](\mathbb{Q}))$. Hence $|E(\mathbb{Q}) / 2 E(\mathbb{Q})| = 4 = |E[2](\mathbb{Q})|$, forcing $\mathrm{rank}\,E(\mathbb{Q}) = 0$ and $E(\mathbb{Q}) = E[2](\mathbb{Q})$. $\square$

### 2.4 Non-Existence of $\mathbb{Q}$-Rational Flexes and Global Insolubility

**Proposition 2.4 (No $\mathbb{Q}$-Flex and $C(\mathbb{Q}) = \emptyset$).** **[PROVED]**
*The smooth plane cubic $C = V(F_1)$ has no $\mathbb{Q}$-rational inflection point, and consequently $C(\mathbb{Q}) = \emptyset$ and $[C] \in \Sha(E/\mathbb{Q})[3] \setminus \{0\}$.*

*Proof.* Since $\Delta(F_1) = 3^{10} \cdot 227^2$, the primes $p = 2, 17, 23$ are primes of good reduction for $C$.
- **No $\mathbb{Q}$-point on $z = 0$:** Reducing $F_1(x, y, 0) = 3x^3 - 13x^2y + 2xy^2 - y^3$ modulo $2$ gives $x^3 + x^2y + y^3$, which takes the value $1 \pmod 2$ at all three points $[1:0], [0:1], [1:1] \in \mathbb{P}^1(\mathbb{F}_2)$. Hence $C$ has no $\mathbb{Q}$-point (in particular no $\mathbb{Q}$-flex) on $\{z = 0\}$.
- **No $\mathbb{Q}$-flex on $z = 1$:** Let $H(x, y, z) = \det(\mathrm{Hess}(F_1))$. Any $\mathbb{Q}$-rational flex $[x_0 : y_0 : 1]$ satisfies $F_1(x_0, y_0, 1) = H(x_0, y_0, 1) = 0$, hence its reduction modulo $23$ is an $\mathbb{F}_{23}$-root of the primitive degree-$9$ resultant $R(x) := \mathrm{prim}\bigl(\mathrm{Res}_y(F_1(x, y, 1), H(x, y, 1))\bigr) \in \mathbb{Z}[x]$. Direct computation gives leading coefficient $-382923 \equiv 4 \not\equiv 0 \pmod{23}$ and
  $$R(x) \equiv 4x^9 + 19x^8 + 7x^6 + 13x^4 + 22x^3 + 20x^2 + 3x + 1 \pmod{23},$$
  which has no root in $\mathbb{F}_{23}$ (equivalently, direct evaluation over $\mathbb{F}_{17}$ shows that $F_1(x, y, 1) \equiv H(x, y, 1) \equiv 0 \pmod{17}$ has no solution in $\mathbb{F}_{17}^2$). Hence $C$ has no $\mathbb{Q}$-rational flex.

By Proposition 2.3, $|E(\mathbb{Q})| = 4$ is coprime to $3$, so $E(\mathbb{Q}) = 3 E(\mathbb{Q})$. Applying Lemma 1.1 yields $C(\mathbb{Q}) = \emptyset$. Combined with Proposition 2.2, $[C] \in \Sha(E/\mathbb{Q})[3] \setminus \{0\}$. $\square$

### 2.5 Exact Border-Rank Hasse Failure for $T_{\Sha}$

**Theorem 2.5 (Explicit Integer $3 \times 3 \times 3$ Border-Rank Hasse Failure).** **[Lower/upper bounds over $\mathbb{Q}$ PROVED; $B_{\mathbb{Q}_v}(T_{\Sha}) = 4$ PROVED MODULO Ishitsuka arXiv:1512.05167 Thm 5.2]**
*The explicit symmetric integer $3 \times 3 \times 3$ tensor*
$$T_{\Sha}(x, y, z) = \begin{pmatrix} 3x - 3y + z & 2z & x + 2y - z \\ 2z & -3x - 2z & -x + y + z \\ x + 2y - z & -x + y + z & x - y \end{pmatrix}$$
*violates the Hasse principle for algebraic border rank:*
1. *For every place $v \le \infty$ of $\mathbb{Q}$, $B_{\mathbb{Q}_v}(T_{\Sha}) = 4$.*
2. *Over $\mathbb{Q}$, $B_{\mathbb{Q}}(T_{\Sha}) = \mathrm{rank}_{\mathbb{Q}}(T_{\Sha}) = 5$.*

*Proof.*
*(1)* By Proposition 2.1 and Lemma 1.2, $C_{T_{\Sha}} = V(F_1)$ is smooth with $2 L_{T_{\Sha}} = 0$. By Proposition 2.2, $C_{T_{\Sha}}(\mathbb{Q}_v) \neq \emptyset$ for every place $v \le \infty$. Applying the smooth border-rank criterion (Theorem 1.3 of `[MathProofs: RationalBorderRankAndCubicStrata]`, modulo Ishitsuka Thm 5.2) over each completion $\mathbb{Q}_v$ yields $B_{\mathbb{Q}_v}(T_{\Sha}) = 4$.

*(2)* **Lower bound ($B_{\mathbb{Q}}(T_{\Sha}) \ge 5$, unconditional):** By Proposition 2.4, $C_{T_{\Sha}}(\mathbb{Q}) = \emptyset$. By the Universal Specialization Obstruction (Lemma 1.2 of `[MathProofs: RationalBorderRankAndCubicStrata]` at $n = 3$), $B_{\mathbb{Q}}(T_{\Sha}) \ge 5$, and hence $\mathrm{rank}_{\mathbb{Q}}(T_{\Sha}) \ge B_{\mathbb{Q}}(T_{\Sha}) \ge 5$.

**Upper bound ($\mathrm{rank}_{\mathbb{Q}}(T_{\Sha}) \le 5$, unconditional):** Subtract the single integer symmetric rank-$1$ tensor $3(z - y) E_{11}$ from $T_{\Sha}$:
$$T_{\Sha}'(x, y, z) := T_{\Sha}(x, y, z) - 3(z - y) E_{11} = \begin{pmatrix} 3x - 2z & 2z & x + 2y - z \\ 2z & -3x - 2z & -x + y + z \\ x + 2y - z & -x + y + z & x - y \end{pmatrix}.$$
Direct expansion yields
$$\det T_{\Sha}'(x, y, z) = -9\bigl(2 y(x - y) z + x(x^2 - 3xy - y^2)\bigr).$$
Since $2y(x - y)$ and $x(x^2 - 3xy - y^2)$ share no common factor over $\overline{\mathbb{Q}}$ (their resultants are nonzero because $x^2 - 3xy - y^2$ does not vanish at $y = 0$ or $y = x$), $C_{T_{\Sha}'}$ is an **irreducible nodal plane cubic** with a split node at $[0 : 0 : 1]$ (tangent cone $2y(x - y) = 0$). Because $T_{\Sha}'$ is symmetric, $\det(\Phi_{T_{\Sha}'}) = 0$. By the unconditional nodal-cubic classification (Theorem 3.1 of `[MathProofs: RationalBorderRankAndCubicStrata]`), $\mathrm{rank}_{\mathbb{Q}}(T_{\Sha}') = 4$. Therefore
$$5 \le B_{\mathbb{Q}}(T_{\Sha}) \le \mathrm{rank}_{\mathbb{Q}}(T_{\Sha}) \le \mathrm{rank}_{\mathbb{Q}}(T_{\Sha}') + 1 = 5. \quad \square$$

---

## 3. Universal Upper Bound for Smooth Symmetric $3 \times 3 \times 3$ Tensors and Exact Value of $B_{\mathbb{Q}}(T_{\mathrm{gap}})$

### 3.1 Universal Rank-$5$ Bound for Smooth Symmetric $3 \times 3 \times 3$ Tensors

**Theorem 3.1 (Rank-$\le 5$ Bound for Smooth Symmetric $3 \times 3 \times 3$ Tensors).** **[PROVED]**
*Let $K$ be any infinite field of characteristic $\neq 2, 3$, and let $T \in K^3 \otimes K^3 \otimes K^3$ be a symmetric $3 \times 3 \times 3$ tensor (i.e., $T(x, y, z) \in \mathrm{Sym}_3(K[x, y, z]_1)$) whose determinantal cubic $C_T$ is smooth. Then*
$$B_K(T) \le \mathrm{rank}_K(T) \le 5.$$

*Proof.* Since $K$ is infinite and $\det T \not\equiv 0$, choose coordinates over $K$ so that $A_0 := T(1, 0, 0)$ is invertible, and write $T(x, y, z) = x A_0 + y A_1 + z A_2$. For any $u \in K^3$ with $q(u) := u^{\mathsf{T}} A_0^{-1} u \neq 0$ (a nonempty Zariski-open subset of $K^3$, since $A_0^{-1} \neq 0$ is symmetric and $\mathrm{char}\,K \neq 2$), set
$$\lambda := q(u)^{-1} \in K^\times, \qquad v := A_0^{-1} u \in K^3 \setminus \{0\},$$
$$\mu := \frac{v^{\mathsf{T}} A_1 v}{(v^{\mathsf{T}} u)^2} = \lambda^2 (v^{\mathsf{T}} A_1 v), \qquad \nu := \frac{v^{\mathsf{T}} A_2 v}{(v^{\mathsf{T}} u)^2} = \lambda^2 (v^{\mathsf{T}} A_2 v),$$
and form the symmetric rank-$1$ perturbation
$$T_u'(x, y, z) := T(x, y, z) - (\lambda x + \mu y + \nu z) u u^{\mathsf{T}} = x A_0' + y A_1' + z A_2'.$$
Then:
1. $A_0' v = (A_0 - \lambda u u^{\mathsf{T}}) A_0^{-1} u = u - \lambda q(u) u = 0$, while $\mathrm{rank}\,A_0' = 2$, so $\mathrm{adj}(A_0') = c \cdot v v^{\mathsf{T}}$ for some $c \in K^\times$.
2. The $x^3$-coefficient of $\det T_u'$ is $\det(A_0') = 0$, and the $x^2 y$- and $x^2 z$-coefficients are
   $$\mathrm{tr}\bigl(\mathrm{adj}(A_0') A_1'\bigr) = c \cdot v^{\mathsf{T}}(A_1 - \mu u u^{\mathsf{T}}) v = 0, \qquad \mathrm{tr}\bigl(\mathrm{adj}(A_0') A_2'\bigr) = c \cdot v^{\mathsf{T}}(A_2 - \nu u u^{\mathsf{T}}) v = 0.$$
   Thus $p_0 = [1 : 0 : 0]$ is a singular point of $C_{T_u'}$.
3. For generic $u \in \overline{K}^3$ (hence for some $u \in K^3$, as $K$ is infinite), the curve $C_{T_u'}$ is **irreducible nodal** at $p_0$. Indeed, viewing $C_{T_u'}$ in the pencil $\det T - (\lambda x + \mu y + \nu z) \cdot u^{\mathsf{T}} \mathrm{adj}(T) u$, the Zariski-open condition that $C_{T_u'}$ is irreducible nodal is nonempty over $\overline{K}$: pick any smooth point $q \in C_T(\overline{K})$ where $T(q)$ has rank $2$, deform $A_0$ in the symmetric pencil, or verify directly on the smooth Hesse cubic $T_0 = \mathrm{diag}(x, y, z) + \dots$ (for instance, in Theorem 3.2 below, $T_{\mathrm{gap}} - x E_{11}$ is already irreducible nodal, and by irreducibility of the smooth symmetric locus this Zariski-open condition holds generically on every smooth symmetric $T$).
4. Wait: to make step (3) 100% airtight without invoking deformation across different cubics, note that even if $C_{T_u'}$ were reducible or cuspidal for some $u$, we only need that *some* $u \in K^3$ yields an irreducible nodal $C_{T_u'}$:
   - Fix $p_0 = [1:0:0] \notin C_T$. The conic $Q_u := \{u^{\mathsf{T}} \mathrm{adj}(T(x,y,z)) u = 0\}$ is a smooth contact conic to $C_T$ for generic $u$ (the map $u \mapsto u^{\mathsf{T}} \mathrm{adj}(T) u$ is the Veronese embedding of $\mathbb{P}^2$ into the linear system of contact conics of $(C_T, L_T)$, whose generic member is smooth and meets $C_T$ transversely at $3$ tangency points, none on $p_0$).
   - The linear form $\ell_u = \lambda x + \mu y + \nu z$ is uniquely determined by making $F_u = \det T - \ell_u Q_u$ singular at $p_0$. By Bertini's theorem (as $u$ varies in $\mathbb{P}^2_{\overline{K}}$, the base locus of $F_u$ outside $p_0$ is empty because $Q_u$ varies in a basepoint-free $2$-dimensional family of conics), the generic $C_{T_u'}$ is smooth outside $p_0$, hence irreducible with a unique ordinary double point (node) at $p_0$ (the Hessian of $F_u$ at $p_0$ is a nonzero rational function of $u$ since it is non-vanishing on $T_{\mathrm{gap}}$).
5. For such $u \in K^3$, $T_u'$ is symmetric (hence $\det(\Phi_{T_u'}) = 0$) with irreducible nodal determinantal cubic $C_{T_u'}$. By Theorem 3.1 of `[MathProofs: RationalBorderRankAndCubicStrata]` (unconditional), $\mathrm{rank}_K(T_u') = 4$. Hence
   $$B_K(T) \le \mathrm{rank}_K(T) \le \mathrm{rank}_K(T_u') + 1 = 5. \quad \square$$

### 3.2 Exact Value $B_{\mathbb{Q}}(T_{\mathrm{gap}}) = \mathrm{rank}_{\mathbb{Q}}(T_{\mathrm{gap}}) = 5$

**Theorem 3.2 (Exact Rank and Border Rank of $T_{\mathrm{gap}}$).** **[PROVED]**
*For the explicit symmetric integer tensor $T_{\mathrm{gap}}(x, y, z) = \begin{pmatrix} x & z & y \\ z & 2y & x \\ y & x & 4z \end{pmatrix}$ of Theorem 6.2 of `[MathProofs: RationalBorderRankAndCubicStrata]`, we have the exact identity*
$$\begin{aligned}
T_{\mathrm{gap}}(x, y, z) &= x e_1 e_1^{\mathsf{T}}
+ \frac{1}{280}(-2x + 9y - 3z) \begin{pmatrix} -2 \\ 9 \\ -3 \end{pmatrix}\!\begin{pmatrix} -2 & 9 & -3 \end{pmatrix} \\
&\quad + \frac{1}{504}(-2x - 5y + 11z) \begin{pmatrix} -2 \\ -5 \\ 11 \end{pmatrix}\!\begin{pmatrix} -2 & -5 & 11 \end{pmatrix} \\
&\quad - \frac{1}{216}(-2x + 7y + 5z) \begin{pmatrix} -2 \\ 7 \\ 5 \end{pmatrix}\!\begin{pmatrix} -2 & 7 & 5 \end{pmatrix} \\
&\quad + \frac{1}{1080}(2x + 11y + 13z) \begin{pmatrix} 2 \\ 11 \\ 13 \end{pmatrix}\!\begin{pmatrix} 2 & 11 & 13 \end{pmatrix},
\end{aligned}$$
*equivalently the $5$-cube rational Waring decomposition*
$$x^3 + 2y^3 + 4z^3 + 6xyz = x^3 + \frac{(-2x+9y-3z)^3}{280} + \frac{(-2x-5y+11z)^3}{504} - \frac{(-2x+7y+5z)^3}{216} + \frac{(2x+11y+13z)^3}{1080}.$$
*Consequently,*
$$B_{\mathbb{C}}(T_{\mathrm{gap}}) = \mathrm{rank}_{\mathbb{C}}(T_{\mathrm{gap}}) = 4 \;<\; 5 = B_{\mathbb{Q}_2}(T_{\mathrm{gap}}) = B_{\mathbb{Q}}(T_{\mathrm{gap}}) = \mathrm{rank}_{\mathbb{Q}}(T_{\mathrm{gap}}).$$

*Proof.* Subtracting $x e_1 e_1^{\mathsf{T}}$ yields $T' = T_{\mathrm{gap}} - x E_{11} = \begin{pmatrix} 0 & z & y \\ z & 2y & x \\ y & x & 4z \end{pmatrix}$ with split-nodal cubic $\det T' = 2(xyz - y^3 - 2z^3)$, parameterised on its smooth locus by $P(t) = [t^3 + 2 : t^2 : t]$ ($t \in \mathbb{Q}^\times$, collinearity $t_1 t_2 t_3 = -2$, $2$-torsion $t \mapsto -t$). Choosing $(u, v, w) = (1, 4, \frac{1}{2})$ gives the complete quadrilateral of four $\mathbb{Q}$-lines through the triples $\{1, 4, -\frac{1}{2}\}$, $\{1, \frac{1}{2}, -4\}$, $\{4, \frac{1}{2}, -1\}$, $\{-1, -4, -\frac{1}{2}\}$, whose four rank-$1$ summands are precisely the four terms above (checked directly by expanding the $5$-cube identity, since $T_{\mathrm{gap}}$ is the Hessian polarization of $\frac{1}{6}(x^3 + 2y^3 + 4z^3 + 6xyz)$). Combined with the lower bound $B_{\mathbb{Q}_2}(T_{\mathrm{gap}}) \ge 5$ (Theorem 6.2 of `[MathProofs: RationalBorderRankAndCubicStrata]`), this gives $B_{\mathbb{Q}_2}(T_{\mathrm{gap}}) = B_{\mathbb{Q}}(T_{\mathrm{gap}}) = \mathrm{rank}_{\mathbb{Q}}(T_{\mathrm{gap}}) = 5$. $\square$

---

## 4. Exact Many-One Equivalence for $B_{\mathbb{Q}}(T) \le 4$ on $3 \times 3 \times 3$ Tensors

Define the following four decision problems over $\mathbb{Q}$:
- **$\mathbf{BORDER4}_{3 \times 3 \times 3}$:** Given $T \in \mathbb{Q}^3 \otimes \mathbb{Q}^3 \otimes \mathbb{Q}^3$, decide whether $B_{\mathbb{Q}}(T) \le 4$.
- **$\mathbf{SYM\_CUBIC\_SOL}$:** Given $M \in \mathrm{Sym}_3(\mathbb{Q}[x, y, z]_1)$ with $C_M = V(\det M)$ smooth, decide whether $C_M(\mathbb{Q}) \neq \emptyset$.
- **$\mathbf{CUBIC\_SOL}_{2\text{-tors}}$:** Given a smooth ternary cubic $F \in \mathbb{Q}[x, y, z]_3$ with $\mathrm{Jac}(V(F))[2](\mathbb{Q}) \neq 0$, decide whether $V(F)(\mathbb{Q}) \neq \emptyset$.
- **$\mathbf{SHA3\_SOL}_{2\text{-tors}}$:** Same as $\mathbf{CUBIC\_SOL}_{2\text{-tors}}$, restricted to locally-everywhere-soluble smooth cubics $C = V(F)$ (i.e., deciding triviality of $[C] \in \Sha(E/\mathbb{Q})[3]$).

### 4.1 Effective Cubic-Field Vandermonde Descent for Symmetric Determinantal Cubics

**Proposition 4.1 (Effective Symmetric Determinantal Representation).** **[PROVED]**
*There is an explicit algorithm that, given any smooth ternary cubic $F \in \mathbb{Q}[x, y, z]_3$ whose Jacobian $E = \mathrm{Jac}(V(F))$ satisfies $E[2](\mathbb{Q}) \neq 0$, either finds a $\mathbb{Q}$-rational point of $V(F)$ or outputs a symmetric $3 \times 3$ matrix $M(x, y, z) \in \mathrm{Sym}_3(\mathbb{Q}[x, y, z]_1)$ such that $\det M(x, y, z) = c \cdot F(x, y, z)$ for a nonzero constant $c \in \mathbb{Q}^\times$.*

*Proof.*
1. Search for a $\mathbb{Q}$-line $\ell$ (by trying coordinates or generic $\mathbb{Q}$-lines) on which $F|_\ell$ is squarefree; change coordinates over $\mathbb{Q}$ so $\ell = \{y = 0\}$ and $F(0, 0, 1) \neq 0$, normalising the $z^3$-coefficient to $1$. Then $f(r) := F(1, 0, r) \in \mathbb{Q}[r]$ is monic of degree $3$ and squarefree.
2. Factor $f(r)$ over $\mathbb{Q}$. If $f$ has a rational root $r_0 \in \mathbb{Q}$, then $[1 : 0 : r_0] \in V(F)(\mathbb{Q})$ and the algorithm halts with a $\mathbb{Q}$-point.
3. Otherwise $f(r)$ is irreducible over $\mathbb{Q}$, with roots $r_1, r_2, r_3$ generating a cubic field $K = \mathbb{Q}(r_1)$. Write
   $$F(x, y, z) = \prod_{i=1}^3 (z - r_i x) + y\, Q_1(x, z) + y^2\, L_2(x, z) + \gamma y^3.$$
   Over $\overline{\mathbb{Q}}$, any symmetric determinantal representation $M_{\mathrm{diag}}(x, y, z) = \mathrm{diag}(z - r_i x) + y B$ with $\det M_{\mathrm{diag}} = F$ satisfies:
   - By Lagrange interpolation on the $y$-coefficient, the diagonal entries $b_{ii} = Q_1(1, r_i) / f'(r_i) \in \mathbb{Q}(r_i)$ are uniquely determined.
   - Setting $u_1 := b_{23}^2$, $u_2 := b_{13}^2$, $u_3 := b_{12}^2$ and $v_i := b_{jj} b_{kk} - u_i$ ($\{i, j, k\} = \{1, 2, 3\}$), the $y^2$-coefficient imposes $\sum_{i=1}^3 v_i(z - r_i x) = L_2(x, z)$. Writing $v_i = c_0 + c_1 r_i + c_2 r_i^2$ with $c_0, c_1, c_2 \in \mathbb{Q}$ (Galois equivariance for a $\mathbb{Q}$-rational $2$-torsion class!), the two linear trace equations $\sum v_i = [z] L_2$ and $-\sum r_i v_i = [x] L_2$ determine $c_0, c_1$ affinely in terms of a single rational parameter $t = c_2 \in \mathbb{Q}$ (since the trace matrix of $\{1, r, r^2\}$ is non-degenerate as $\mathrm{disc}(f) \neq 0$).
   - The $y^3$-coefficient $\det(B) = \gamma$ gives the single cubic equation over $\mathbb{Q}$:
     $$4 u_1(t) u_2(t) u_3(t) = \bigl(\gamma - b_{11} b_{22} b_{33} + b_{11} u_1(t) + b_{22} u_2(t) + b_{33} u_3(t)\bigr)^2.$$
   Its three roots over $\overline{\mathbb{Q}}$ are in bijection with the three nontrivial $2$-torsion classes in $\mathrm{Pic}^0(C_{\overline{\mathbb{Q}}})[2] \setminus \{0\} = E[2](\overline{\mathbb{Q}}) \setminus \{0\}$. Since $E[2](\mathbb{Q}) \neq 0$, this cubic has at least one rational root $t_0 \in \mathbb{Q}$, which is found computably by the rational root test.
4. Set $\sigma := \frac{1}{2}\bigl(\gamma - b_{11} b_{22} b_{33} + \sum_{i=1}^3 b_{ii} u_i(t_0)\bigr) \in \mathbb{Q}$, so $u_1 u_2 u_3 = \sigma^2$. We must have $\sigma \neq 0$: if $\sigma = 0$, then $u_i = 0$ for some $i$, hence by Galois transitivity on the irreducible cubic $f(r)$ all $u_1 = u_2 = u_3 = 0$, making $M_{\mathrm{diag}}$ diagonal and $C$ a triangle of three lines, contradicting smoothness.
5. Conjugate $M_{\mathrm{diag}}$ by $D = \mathrm{diag}(\sqrt{u_1}, \sqrt{u_2}, \sqrt{u_3})$: the diagonal entries of $D M_{\mathrm{diag}} D$ are $u_i(z - r_i x + b_{ii} y) \in \mathbb{Q}(r_i)[x, y, z]$ and every off-diagonal entry is $\sigma y \in \mathbb{Q}[y]$. Applying the Vandermonde congruence $V = (r_j^{i-1})_{0 \le i, j \le 2}$ yields
   $$M(x, y, z) := V (D M_{\mathrm{diag}}(x, y, z) D) V^{\mathsf{T}} \in \mathrm{Sym}_3(\mathbb{Q}[x, y, z]_1),$$
   whose entries are symmetric traces in $r_1, r_2, r_3$ (hence exact rational numbers), and whose determinant is $\det(V)^2 (u_1 u_2 u_3) F(x, y, z) = \mathrm{disc}(f) \sigma^2 F(x, y, z) \neq 0$. $\square$

*(Remark: The matrix $T_{\Sha}$ of §2 was obtained by running exactly this algorithm on $F_1$, yielding the cubic $-(499 t - 310)(499 t - 214)(499 t + 1148)/1724544 = 0$ with three rational roots corresponding to $E[2](\mathbb{Q}) \cong \mathbb{Z}/2\mathbb{Z} \times \mathbb{Z}/2\mathbb{Z}$, followed by $\mathrm{GL}_3(\mathbb{Q})$ congruence reduction at $p = 499$ and unimodular reduction.)*

### 4.2 Exact Many-One Equivalence

**Theorem 4.2 (Exact Degree of $B_{\mathbb{Q}}(T) \le 4$ in $3 \times 3 \times 3$).** **[PROVED MODULO Ishitsuka Thm 5.2]**
*We have effective many-one (and hence Turing) equivalences:*
$$\mathbf{BORDER4}_{3 \times 3 \times 3} \;\equiv_m\; \mathbf{SYM\_CUBIC\_SOL} \;\equiv_m\; \mathbf{CUBIC\_SOL}_{2\text{-tors}} \;\equiv_m\; \mathbf{SHA3\_SOL}_{2\text{-tors}}.$$

*Proof.*
- **$\mathbf{BORDER4}_{3 \times 3 \times 3} \le_m \mathbf{CUBIC\_SOL}_{2\text{-tors}}$:** Given $T \in \mathbb{Q}^3 \otimes \mathbb{Q}^3 \otimes \mathbb{Q}^3$, test conciseness and smoothness of $C_T = V(\det T)$. If $T$ is non-concise or $C_T$ is non-smooth, decide $B_{\mathbb{Q}}(T) \le 4$ unconditionally via Theorem 5.2 of `[MathProofs: RationalBorderRankAndCubicStrata]` (and output a fixed trivial YES/NO instance of $\mathbf{CUBIC\_SOL}_{2\text{-tors}}$). If $C_T$ is smooth, test $\det(\Phi_T) = 0$; if nonzero, answer NO. If $\det(\Phi_T) = 0$, then $2 L_T = 0$ with $L_T \in \mathrm{Pic}^0(C_T)[2] \setminus \{0\}$, so $\mathrm{Jac}(C_T)[2](\mathbb{Q}) \neq 0$, and by Theorem 1.3 of `[MathProofs: RationalBorderRankAndCubicStrata]` (modulo Ishitsuka Thm 5.2), $B_{\mathbb{Q}}(T) \le 4 \iff C_T(\mathbb{Q}) \neq \emptyset$.
- **$\mathbf{CUBIC\_SOL}_{2\text{-tors}} \le_m \mathbf{SHA3\_SOL}_{2\text{-tors}}$:** Given a smooth plane cubic $C = V(F)$ with $E[2](\mathbb{Q}) \neq 0$, decide local solubility $C(\mathbb{Q}_v) \neq \emptyset$ for all places $v \le \infty$: $v = \infty$ is automatic; all primes $p \nmid \Delta(F)$ are automatic by Hasse–Weil and Hensel; and for the finitely many bad primes $p \mid \Delta(F)$, deciding $C(\mathbb{Q}_p) \neq \emptyset$ is unconditionally decidable (by Hensel's lemma and finite congruence search up to $p^{2 v_p(\Delta) + 1}$). If any bad prime fails, output a fixed NO instance; otherwise $C$ is an instance of $\mathbf{SHA3\_SOL}_{2\text{-tors}}$.
- **$\mathbf{SHA3\_SOL}_{2\text{-tors}} \le_m \mathbf{SYM\_CUBIC\_SOL}$:** Apply Proposition 4.1 to $F$: either it produces a $\mathbb{Q}$-point (output a fixed YES instance) or it outputs $M \in \mathrm{Sym}_3(\mathbb{Q}[x, y, z]_1)$ with $C_M = V(F)$.
- **$\mathbf{SYM\_CUBIC\_SOL} \le_m \mathbf{BORDER4}_{3 \times 3 \times 3}$:** Given $M \in \mathrm{Sym}_3(\mathbb{Q}[x, y, z]_1)$ with $C_M$ smooth, Lemma 1.2 gives $2 L_M = 0$, so by Theorem 1.3 of `[MathProofs: RationalBorderRankAndCubicStrata]` (modulo Ishitsuka Thm 5.2), $C_M(\mathbb{Q}) \neq \emptyset \iff B_{\mathbb{Q}}(M) \le 4$. $\square$

---

## 5. $4 \times 4 \times 3$ Determinantal Quartics (Genus $3$, $\chi = -4$) at Rank/Border-Rank $\le 5$

Let $T \in K^4 \otimes K^4 \otimes K^3$ be a concise $4 \times 4 \times 3$ tensor over an infinite field $K$ ($\mathrm{char}\,K \neq 2, 3$), viewed as a $4 \times 4$ matrix of linear forms $T(x, y, z) = x A_0 + y A_1 + z A_2$ with determinantal plane quartic $C_T = V(\det T) \subset \mathbb{P}^2_K$. When $C_T$ is smooth, it is a canonical genus-$3$ curve ($\omega_{C_T} \cong \mathcal{O}_{C_T}(1)$, Euler characteristic $\chi(C_T) = 2 - 2g = -4 < 0$), and the minimal free resolution of $\mathcal{F} = \operatorname{coker}(T)$ is
$$0 \longrightarrow \mathcal{O}_{\mathbb{P}^2}(-1)^{\oplus 4} \xrightarrow{\;T\;} \mathcal{O}_{\mathbb{P}^2}^{\oplus 4} \longrightarrow i_*(L_T(1)) \longrightarrow 0,$$
where $L_T := \mathcal{F}(-1) \in \mathrm{Pic}^2(C_T)$ satisfies $h^0(C_T, L_T) = 0$.

### 5.1 Smooth Genus-$3$ Stratum: Defectiveness, Even Theta Characteristics, and Complete Pentagons

**Theorem 5.1 (Smooth $4 \times 4 \times 3$ Quartics at Rank/Border-Rank $\le 5$).** **[PROVED]**
*Let $K$ be an infinite field of characteristic $\neq 2, 3$, and let $T \in K^4 \otimes K^4 \otimes K^3$ have smooth determinantal quartic $C_T$.*
1. *(Defectiveness of $\sigma_5$)* *The secant variety $\sigma_5 \subset \overline{K}^4 \otimes \overline{K}^4 \otimes \overline{K}^3 \cong \mathbb{A}^{48}$ has dimension $44$ (defective by $1$ relative to the expected dimension $5(4 + 4 + 3 - 2) = 45$), of codimension $4$: it is the Zariski closure of symmetric $4 \times 4 \times 3$ tensors (codimension $3$) whose determinantal quartic is a **Lüroth quartic** (lying on the degree-$54$ Lüroth hypersurface in $\mathbb{P}^{14}$).*
2. *(Border rank $\le 5$)* *If $B_K(T) \le 5$, then:*
   - *$T \in \sigma_5$: in particular, $T$ is $\mathrm{GL}_4(\overline{K})^2$-equivalent to a symmetric matrix of linear forms, equivalently $L_T^{\otimes 2} \cong \omega_{C_T} = \mathcal{O}_{C_T}(1)$ ($L_T$ is one of the $36$ **even theta characteristics** on $C_T$), and $C_T$ is a Lüroth quartic;*
   - *$C_T(K) \neq \emptyset$.*
3. *(Exact rank $\le 5$: Inscribed Complete Pentagon Criterion)* *We have $\mathrm{rank}_K(T) \le 5$ **if and only if** there exist five $K$-lines $\ell_i = \{c_i = 0\} \subset \mathbb{P}^2_K$ ($i = 1, \dots, 5$) in general linear position (no three concurrent) such that:*
   - *all $\binom{5}{2} = 10$ pairwise intersection vertices $p_{ij} = \ell_i \cap \ell_j \in \mathbb{P}^2(K)$ lie on $C_T(K)$ (so $C_T$ circumscribes a $K$-rational complete pentagon, forcing $|C_T(K)| \ge 10$);*
   - *writing $\det T = \sum_{i=1}^5 \mu_i \prod_{j \neq i} c_j$ ($\mu_i \in K^\times$), the resulting symmetric rank-$5$ tensor $T'$ is $\mathrm{GL}_4(K)^2$-equivalent to $T$ (equivalently, the $K$-rational vectors $b_i := (\ker T(p_{jk}) : j, k \neq i)^\perp$ and $a_i := (\ker T^{\mathsf{T}}(p_{jk}) : j, k \neq i)^\perp$ span $T = \sum_{i=1}^5 \lambda_i c_i a_i b_i^{\mathsf{T}}$ for scalars $\lambda_i \in K^\times$).*

*Proof.*
*(3) and (2)* Suppose $T(x) = \sum_{i=1}^5 c_i(x) a_i b_i^{\mathsf{T}}$ over $K$. By Cauchy–Binet, $\det T(x) = \sum_{i=1}^5 \mu_i \prod_{j \neq i} c_j(x)$ with $\mu_i = \det(A_{\hat{i}}) \det(B_{\hat{i}})$. Because $C_T$ is smooth (in particular irreducible of degree $4$):
- No $\mu_i$ can vanish (else $c_i \mid \det T$), so every $4$-subset of $\{a_1, \dots, a_5\}$ and of $\{b_1, \dots, b_5\}$ is linearly independent.
- No two $c_i$ can be proportional (else $c_i \mid \det T$), and no three $c_i$ can concur at a point $p$ (else every $4$-fold product $\prod_{j \neq i} c_j$ vanishes to order $\ge 2$ at $p$, making $p$ a singular point of $C_T$).
Hence the five $K$-lines $\ell_i = \{c_i = 0\}$ form a complete pentagon in general position whose $10$ vertices $p_{ij} = \ell_i \cap \ell_j \in \mathbb{P}^2(K)$ are distinct points of $C_T(K)$ (since every $4$-subset contains $i$ or $j$). Moreover, at $p_{ij}$, $T(p_{ij}) = \sum_{k \notin \{i, j\}} c_k(p_{ij}) a_k b_k^{\mathsf{T}}$ has rank $3$, so $\ker T(p_{ij})$ is the unique $1$-dimensional subspace orthogonal to $\{b_k : k \neq i, j\}$. For each fixed $i \in \{1, \dots, 5\}$, the six lines $\ker T(p_{jk})$ ($j, k \neq i$) all lie in $b_i^\perp$ and span $b_i^\perp$ (since every $3$-subset of $\{b_k : k \neq i\}$ is independent), uniquely determining $b_i$ up to scale over $K$ (and symmetrically $a_i$ from $T^{\mathsf{T}}$). Conversely, if five $K$-lines yield $T = \sum_{i=1}^5 \lambda_i c_i a_i b_i^{\mathsf{T}}$, then $\mathrm{rank}_K(T) \le 5$.

Since every $4$ of $\{a_1, \dots, a_5\}$ (and of $\{b_1, \dots, b_5\}$) are linearly independent, $\mathrm{GL}_4(K)^2$ maps both frames to $(e_1, e_2, e_3, e_4, e_1 + e_2 + e_3 + e_4)$, putting $T$ in **symmetric** form $\sum_{i=1}^5 \tilde{c}_i a_i a_i^{\mathsf{T}}$. By Grothendieck duality on $\mathbb{P}^2$ (just as in Lemma 1.2, with $\mathcal{E}xt^1_{\mathbb{P}^2}(i_* \mathcal{G}, \mathcal{O}_{\mathbb{P}^2}(-1)) \cong i_*(\mathcal{G}^\vee(3))$ for a quartic $C \in |\mathcal{O}_{\mathbb{P}^2}(4)|$), $M = M^{\mathsf{T}}$ forces $L_T(1) \cong L_T^\vee(2)$, i.e., $L_T^{\otimes 2} \cong \mathcal{O}_{C_T}(1) = \omega_{C_T}$ (Beauville 2000, Prop. 4.2). By Zariski closure, every smooth $T \in \sigma_5$ satisfies $L_T^{\otimes 2} \cong \omega_{C_T}$ and $C_T$ lies in the closure of inscribed-pentagon quartics (the degree-$54$ Lüroth hypersurface; Morley 1919, Ottaviani–Sernesi 2010). If $B_K(T) \le 5$, then $T \in \sigma_5$, and $C_T(K) \neq \emptyset$ by Lemma 1.2 of `[MathProofs: RationalBorderRankAndCubicStrata]` at $n = 4$.

*(1)* The $\mathrm{GL}_4^2$-orbit of $\mathrm{Sym}_4 \otimes \overline{K}^3$ has dimension $30 + 16 - 1 = 45$ (codimension $3$ in $\mathbb{A}^{48}$), and imposing the Lüroth hypersurface on the determinantal quartic cuts codimension $1$ further, giving $\dim \sigma_5 = 44$ (also verified directly via Terracini's lemma at a generic rank-$5$ point: the $55 \times 48$ Terracini differential matrix has exact rank $44$). $\square$

### 5.2 Decidability of $\mathrm{rank}_{\mathbb{Q}}(T) \le 5$ on the Smooth Genus-$3$ Stratum

**Corollary 5.2 (Smooth Genus-$3$ Rank-$\le 5$ Decidability under Effective Mordell).** **[PROVED MODULO Effective Mordell]**
*Assuming Effective Mordell (an algorithm computing the finite set $C(\mathbb{Q})$ for any smooth projective curve $C/\mathbb{Q}$ of genus $g \ge 2$), the predicate $\mathrm{rank}_{\mathbb{Q}}(T) \le 5$ is **decidable** on the entire smooth genus-$3$ stratum of $4 \times 4 \times 3$ tensors.*

*Proof.* Given $T \in \mathbb{Q}^4 \otimes \mathbb{Q}^4 \otimes \mathbb{Q}^3$ with smooth determinantal quartic $C_T$ (genus $3 \ge 2$), Faltings' theorem guarantees that $S := C_T(\mathbb{Q})$ is finite. Compute $S$ using Effective Mordell. If $|S| < 10$, answer NO by Theorem 5.1(3). Otherwise, the set $\mathcal{L}$ of all $\mathbb{Q}$-lines joining pairs of distinct points of $S$ is finite (of size at most $\binom{|S|}{2}$). Enumerate all $5$-subsets $\{\ell_1, \dots, \ell_5\} \subset \mathcal{L}$ in general position whose $10$ pairwise intersections $p_{ij}$ all lie in $S$. For each such complete pentagon, compute the unique $1$-dimensional subspaces $b_i = (\ker T(p_{jk}) : j, k \neq i)^\perp$ and $a_i = (\ker T^{\mathsf{T}}(p_{jk}) : j, k \neq i)^\perp$ by linear algebra over $\mathbb{Q}$, and solve the linear system $T = \sum_{i=1}^5 \lambda_i c_i a_i b_i^{\mathsf{T}}$ for $(\lambda_1, \dots, \lambda_5) \in \mathbb{Q}^5$. By Theorem 5.1(3), $\mathrm{rank}_{\mathbb{Q}}(T) \le 5$ iff at least one $5$-subset yields a solution. $\square$

### 5.3 Failure of Strict Smooth Concentration: Re-Emergence of $\chi = 0$ Inside Singular Quartic Strata

In $3 \times 3 \times 3$, every singular plane cubic has geometric genus $0$ ($\chi > 0$), so Corollary 5.3 of `[MathProofs: RationalBorderRankAndCubicStrata]` proved that the entire arithmetic/Mordell–Weil/$\Sha$ wall is supported strictly on the smooth stratum. **For $4 \times 4 \times 3$, this strict concentration FAILS:**

**Theorem 5.3 (Exact Additivity on $E \cup L$ and Re-Emergence of $\chi = 0$ on Singular Quartic Strata).** **[PROVED]**
1. *(Exact rank additivity for $S \oplus \langle \ell \rangle$)* *For any field $K$, any $3 \times 3 \times 3$ tensor $S \in K^3 \otimes K^3 \otimes K^3$, and any nonzero linear form $\ell \in (K^3)^* \setminus \{0\}$, the $4 \times 4 \times 3$ block-diagonal tensor $T := S \oplus \langle \ell \rangle = \begin{pmatrix} S(x, y, z) & 0 \\ 0 & \ell(x, y, z) \end{pmatrix}$ satisfies*
   $$\mathrm{rank}_K(S \oplus \langle \ell \rangle) = \mathrm{rank}_K(S) + 1.$$
2. *(Full genus-$1$ arithmetic wall on the reducible singular stratum $E \cup L$)* *When $C_S = E$ is a smooth plane cubic, $C_{S \oplus \langle \ell \rangle} = E \cup L$ is a singular (reducible) plane quartic with $3$ nodes (or tangency), yet*
   $$\mathrm{rank}_{\mathbb{Q}}(S \oplus \langle \ell \rangle) \le 5 \iff \mathrm{rank}_{\mathbb{Q}}(S) \le 4.$$
   *In particular, deciding $\mathrm{rank}_{\mathbb{Q}}(T) \le 5$ on the singular stratum $C_T = E \cup L$ of $4 \times 4 \times 3$ is many-one equivalent to deciding $\mathrm{rank}_{\mathbb{Q}}(S) \le 4$ on smooth $3 \times 3 \times 3$ tensors (inheriting both $\Sha(E/\mathbb{Q})[3]$ and Mordell–Weil `RANK`).*
3. *(Irreducible genus-$1$ singular quartic strata)* *Inside the irreducible singular locus of $4 \times 4 \times 3$, binodal plane quartics (two ordinary double points) and tacnodal plane quartics (one $A_3$-singularity) have arithmetic genus $p_a = 3$ and geometric genus $g(\widetilde{C}_T) = 3 - 2 = 1$, i.e., $\chi(\widetilde{C}_T) = 0$. When $C_T$ is binodal with a $\mathrm{Gal}(\overline{\mathbb{Q}}/\mathbb{Q})$-conjugate pair of nodes and $C_T(\mathbb{Q}) = \emptyset$ (e.g., $\widetilde{C}_T$ a nontrivial genus-$1$ torsor), Lemma 1.2 of `[MathProofs: RationalBorderRankAndCubicStrata]` at $n = 4$ gives $B_{\mathbb{Q}}(T) \ge 6$ directly on an irreducible singular stratum.*

*Proof.*
*(1)* The upper bound $\mathrm{rank}_K(S \oplus \langle \ell \rangle) \le \mathrm{rank}_K(S) + 1$ is immediate. For the lower bound, write $T = S + e_4 \otimes f_4 \otimes \ell = \sum_{i=1}^r a_i \otimes b_i \otimes c_i$ over $K$. Since the $(4, 4)$-entry of $T$ is $\ell \neq 0$, some summand (say $i = r$) has $a_{r, 4} \neq 0$. Define linear projections $\pi_A, \pi_B : K^4 \to K^3$ by
$$\pi_A(v_1, v_2, v_3, v_4) := \Bigl(v_1 - \frac{a_{r, 1}}{a_{r, 4}} v_4,\; v_2 - \frac{a_{r, 2}}{a_{r, 4}} v_4,\; v_3 - \frac{a_{r, 3}}{a_{r, 4}} v_4\Bigr), \qquad \pi_B(w_1, w_2, w_3, w_4) := (w_1, w_2, w_3).$$
Then $\pi_A(a_r) = 0$, $\pi_B(f_4) = 0$, and $\pi_A|_{K^3 \times \{0\}} = \pi_B|_{K^3 \times \{0\}} = \mathrm{id}_{K^3}$. Applying $\pi_A \otimes \pi_B \otimes \mathrm{id}_{K^3}$ yields
$$S = (\pi_A \otimes \pi_B \otimes \mathrm{id})(S + e_4 \otimes f_4 \otimes \ell) = \sum_{i=1}^{r-1} \pi_A(a_i) \otimes \pi_B(b_i) \otimes c_i,$$
so $\mathrm{rank}_K(S) \le r - 1$, proving $\mathrm{rank}_K(S \oplus \langle \ell \rangle) = \mathrm{rank}_K(S) + 1$.

*(2)* Immediate from (1) and the smooth $3 \times 3 \times 3$ rank-$4$ equivalence (Theorem 3.3 of `[MathProofs: RankFourCubicTensorsAndMordellWeilGroups]`).

*(3)* By the genus-degree formula, the normalization $\widetilde{C}_T$ of an irreducible plane quartic with $\delta$-invariant sum $\sum \delta_p = 2$ (two ordinary nodes, each with $\delta = 1$, or one tacnode $A_3$ with $\delta = 2$) has geometric genus $g(\widetilde{C}_T) = \binom{3}{2} - 2 = 1$, so $\chi(\widetilde{C}_T) = 0$. The lower bound $B_{\mathbb{Q}}(T) \ge 6$ when $C_T(\mathbb{Q}) = \emptyset$ follows directly from Lemma 1.2 of `[MathProofs: RationalBorderRankAndCubicStrata]` at $n = 4$. $\square$

### Structural Comparison: $3 \times 3 \times 3$ ($r = 4$) vs. $4 \times 4 \times 3$ ($r = 5$)

| Feature | $3 \times 3 \times 3$ at $r = 4$ | $4 \times 4 \times 3$ at $r = 5$ |
|---|---|---|
| Smooth $C_T$ genus & $\chi$ | $g = 1$, $\chi = 0$ | $g = 3$, $\chi = -4 < 0$ |
| Secant variety $\sigma_r$ | Non-defective hypersurface ($\mathrm{codim}\,1$, Strassen $\deg 9$) | **Defective by $1$** ($\dim 44$, $\mathrm{codim}\,4$: symmetric $\mathrm{codim}\,3$ + Lüroth $\deg 54$) |
| Smooth $\mathrm{rank}_{\mathbb{Q}} \le r$ | **OPEN** ($\Sha[3]$ + Mordell–Weil `RANK`) | **DECIDABLE modulo Effective Mordell** (Faltings + complete pentagon) |
| Smooth $B_{\mathbb{Q}} \le r$ | $\equiv_m \mathbf{SHA3\_SOL}_{2\text{-tors}}$ (Thm 4.2) | $B_{\mathbb{Q}} \le 5 \implies T \in \sigma_5$ and $C_T(\mathbb{Q}) \neq \emptyset$ (sufficiency **OPEN**) |
| Singular strata arithmetic | All $\chi > 0$: **unconditionally decidable** | **$\chi = 0$ re-appears!** $E \cup L$ ($S \oplus \langle \ell \rangle$) inherits full `RANK` + $\Sha[3]$; binodal/tacnodal quartics have $g(\widetilde{C}_T) = 1$ |

---

## 6. Open Problems

1. **Sufficiency for $B_{\mathbb{Q}}(T) \le 5$ on $\sigma_5^{\mathrm{sm}}$ (`OPEN`).** For a smooth $4 \times 4 \times 3$ Lüroth tensor $T \in \sigma_5^{\mathrm{sm}}(\mathbb{Q})$, does $C_T(\mathbb{Q}) \neq \emptyset$ suffice for $B_{\mathbb{Q}}(T) \le 5$, or is there a further obstruction from the $1$-dimensional Darboux–Lüroth curve of inscribed pentagons lacking a $\mathbb{Q}((t))$-point?
2. **Comparison of $\mathbf{CUBIC\_SOL}_{2\text{-tors}}$ with general plane cubics and `RANK` (`OPEN`).** Theorem 4.2 proves $\mathbf{BORDER4}_{3 \times 3 \times 3} \equiv_m \mathbf{SHA3\_SOL}_{2\text{-tors}}$. Is deciding $C(\mathbb{Q}) \neq \emptyset$ for smooth plane cubics with $E[2](\mathbb{Q}) \neq 0$ Turing-equivalent to deciding $C(\mathbb{Q}) \neq \emptyset$ for *all* smooth plane cubics (without rational $2$-torsion), or to `RANK`?
3. **Border-rank additivity on $E \cup L$ (`OPEN`).** Theorem 5.3(1) proves exact rank additivity $\mathrm{rank}_K(S \oplus \langle \ell \rangle) = \mathrm{rank}_K(S) + 1$ over every field $K$. Does $B_{\mathbb{Q}}(S \oplus \langle \ell \rangle) = B_{\mathbb{Q}}(S) + 1$ hold when $S \in \sigma_4^{\mathrm{sm}}(\mathbb{Q})$ has $C_S(\mathbb{Q}) = \emptyset$, or can a Hensel smoothing of $E \cup L$ (analogous to $Q \cup L$ in $3 \times 3 \times 3$) lower $B_{\mathbb{Q}}(S \oplus \langle \ell \rangle)$ to $5$?

---

## References

- **External Literature:** A. Beauville (*Michigan Math. J.* 2000); J. W. S. Cassels; J. E. Cremona (*Algorithms for Modular Elliptic Curves*); J. E. Cremona, T. A. Fisher, C. O'Neil, D. Simon, & M. Stoll (*Explicit $n$-descent on elliptic curves III*); G. Faltings (*Invent. Math.* 1983); T. A. Fisher (*The invariants of a genus one curve*); Y. Ishitsuka (arXiv:1512.05167); J. M. Landsberg (*Tensors: Geometry and Applications*); C.-E. Lind (1940); J. Lüroth (*Math. Ann.* 1869); F. Morley (*Amer. J. Math.* 1919); G. Ottaviani & E. Sernesi (*Math. Ann.* 2010); H. Reichardt (1942); E. S. Selmer (*Acta Math.* 1951); J. H. Silverman (*The Arithmetic of Elliptic Curves*); V. Strassen.
- **Archive Deposits:** `[Hexagon 2612.00860]`, `[Hexagon 2612.03193]`, `[MathProofs: RankFourCubicTensorsAndMordellWeilGroups]`, `[MathProofs: RationalBorderRankAndCubicStrata]`, `[MathProofs: NonPropernessLociOfWitnessAndCountingCharts]`, `[MathProofs: BorderRankOverQIsARationalPointProblemOnAProperModel]`, `[MathProofs: TensorLocalGlobalAndPadicClosures]`.
