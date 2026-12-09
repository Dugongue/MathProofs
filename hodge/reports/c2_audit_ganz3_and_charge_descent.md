# C2 Audit of `Ganz3`: Verdict Ledger, Coprime Charge Descent, and Explicit Frobenius Suppliers

**Verification script:** `work/c2_audit_ganz3.py` (exact SymPy / rational / finite-field arithmetic; runs in ~1.6 s, exits 0).  
**Scope:** Independent audit of `incoming/Ganz3/` (`README.md`, `MASTER_REPORT.md`, `01_geometry.md`–`07_audit_roadmap.md`, `verify.py`, `verification.txt`), cross-checked against the B0 route plan and B3 arithmetic/lifting audit.  
**Verdict tags:** `CONFIRMED`, `CONFIRMED WITH CORRECTIONS`, `CONDITIONAL`, `FALSE`, `OUT OF SCOPE`.

---

## 1. Audit of `incoming/Ganz3/verify.py`

Running `verify.py` exits 0 and reproduces `verification.txt` verbatim. However, inspecting its 22 lines shows that it tests **only elementary algebraic identities** and performs **no independent geometric verification**:

| Lines | What `verify.py` actually tests | What it does NOT test |
|---|---|---|
| 4–7 | Truncated Taylor series in $\mathbb{Q}[x]/(x^5)$ for $12\cos(x)$ and $6\sin(x)$ | Geometric realizability by sheaves, semistability, or deformation |
| 8–11 | $4\times 4$ Vandermonde linear solve for nodes $[0, 1, 2, -1/3]$ matching $\mathrm{Re}(i^k)$ ($k=0..4$) | Impossibility of $\le 3$ real nodes or symmetric 4-node choices (now proved and checked in `c2_audit_ganz3.py`) |
| 12–15 | $2\times 2$ eigenprojector determinant for $J = \begin{pmatrix}0 & -1 \\ 1 & -1\end{pmatrix}$, yielding $2(-1/3)^n$ and $\det G = 1/2187$ | Actual isogeny degree $m$ or lattice saturation index $I$ on $A_6, A_8$ |
| 16 | Evaluates $(\lfloor 2\sqrt{p}\rfloor + 1)^4$ for seven primes | Ordinarity, $K$-conjugation, or polarization type $h^8$ |
| 17–19 | Evaluates two hardcoded degree-8 polynomials `fs`, `fn` at $x=-5$ and divides by $625$ (`1296`, `162`) | Whether `fs`, `fn` are the true Frobenius polynomials of $A_8^{\rm s}, A_8^{\rm ns}$, or the sign of $D_S^8/h^8$ |
| 20–22 | Geometric-series identity $y^N x^N - (xy-1)\sum_{j=0}^{N-1}(xy)^j = 1$ for $N=1..11$ | Any geometric Nullstellensatz or proof-complexity lower bound |

To its credit, `07_audit_roadmap.md` explicitly acknowledges these limits. `work/c2_audit_ganz3.py` extends these checks to exact exterior-algebra contractions, $T^1_K$-projector construction, Rosati-eigenvalue Pfaffian signs, independent $\mathbb{F}_{25}$ character-sum traces, and Newton/Hilbert identities.

---

## 2. Verdict Table (`01`–`06`, `MASTER_REPORT`, and `07` Corrections)

Note: `MASTER_REPORT.md` is the verbatim concatenation of `README.md` and `01`–`07`. All 14 self-corrections in `07_audit_roadmap.md` were checked; they are sound and accurately flag prior overclaims.

| Sec | Main Claim | Verdict | Audit Notes |
|---|---|---|---|
| `01` | Ordinary inert square theorem ($A \sim B^2$ over $\mathbb{F}_{p^2}$ with regular $K$-action) | `CONFIRMED WITH CORRECTIONS` | Conclusion holds. Minor fix: $F_i = \mathbb{Q}(\pi^2)$ is central in $\mathrm{End}^0(B_i^{m_i})$ and fixed by $\pi$-conjugation, so $K$ cannot embed *centrally* in $F_i$; the split case $F_i \otimes K \cong F_i \times F_i$ occurs via a *non-central* embedding of $K$ in $M_{m_i}(F_i)$. B3's Tate-divisor proof is simpler and avoids $B^2$. |
| `01` | Rosati escape ($\deg_h Y \le h^g (T/2)^r / \binom{g}{r}$; norms escape if char-0 $A$ is simple) | `CONFIRMED` | Valid bound; Maclaurin's inequality improves it to $h^g (T/(2g))^r$ (a $2048/35 \approx 58.5\times$ sharper constant for $g=8, r=4$). |
| `01` | Graph norm $Q(PF(e),PF(e)) = 2(-1/3)^n$ and Gram determinant $1/2187$ ($n=4$) | `CONFIRMED` | Re-derived and checked in `c2_audit_ganz3.py`. |
| `01` | Uniform nef-diagonal intersection bound $Q(Z,Y) \le \frac{2^{2n}\binom{2n}{n}}{h^{2n}}\deg_h Z \deg_h Y$ | `CONFIRMED` | Clean, rigorous proof via $\delta^*h + \sigma^*h \equiv 2(p_1^*h + p_2^*h)$ and Kleiman nefness. |
| `01` | Intrinsic Gram rational reconstruction, discriminant index bound $\lfloor \log_4(D^4\Delta)\rfloor$, stable norm | `CONFIRMED` | Sound; `07` rightly notes this gives lower bounds, not upper bounds on first witnesses. |
| `01` | Eisenstein positive cancellation $J_*Z + J_*^2 Z$ represents $-PZ$ ($n=4$) | `CONFIRMED WITH CORRECTIONS` | True for $n=4$ ($\omega^8 = \omega^2$ satisfies $t^2+t+1=0$), and for $n \not\equiv 0 \pmod 3$. **Fails for $n=3$ ($A_6$)** where $\omega^6 = 1$ acts trivially on $W_K$. |
| `01` | Bounded divisor obstruction & residual-intersection criterion | `CONFIRMED` | Conditional on finite-type/constructible presentation (as in B3 §3.4). |
| `02` | Complexity separation (expressivity / witness size / foundational strength) & hardness laundering on $(\mathbb{P}^2)^m$ | `CONFIRMED` | Genuine logic/artifact results; R2 fixed-ambient universality is `OUT OF SCOPE` (not re-checked). |
| `02` | Finite saturation theorem ($\le N$ steps, $\le (N+1)\sum N^{k_i}$ evaluations) | `CONFIRMED` | Genuine linear-algebra theorem for total multilinear/polynomial operations; does not cover partial geometric admissibility. |
| `02` | Proof-complexity transfer & Nullstellensatz encoding-inflation ($x^N=0, xy-1=0$) | `CONFIRMED` / `OUT OF SCOPE` | General PC transfer and NS degree-$N$ optimality are `CONFIRMED`; specific `BoundedManinProofComplexity` bounds are `OUT OF SCOPE`. |
| `02` | Low-rank bundle barrier ($\mathrm{rk}(E) < n \implies P(\mathrm{ch}_n)=0$; $P(\mathrm{ch}_4) = -P(c_4)/6$), product/diagonal/Fourier–Mukai barriers | `CONFIRMED` | Genuine geometric theorems under the stated Hodge-generic hypotheses ($\mathrm{Hdg}^{<n} = \mathrm{Lef}^{<n}$). |
| `03` | R6 numerical micro-window ($D(A^2+B^2)=1$, $\mathrm{ext}^1 \le 11$) | `CONDITIONAL` | Arithmetic `CONFIRMED`; geometric inputs ($\chi = 8D(A^2+B^2)$, $\mathrm{ext}^1 \ge 8$, target dim $28$) are unverified R6 inputs. |
| `03` | No smooth cosine surface ($c_1(N)=0 \implies N$ trivial $\implies c_2(N)=0 \neq 6D$) & no pure smooth-theta sine sheaf | `CONFIRMED` | Both proofs are complete and rigorous; Hilbert polynomials $6m^2-1$ and $4m^3-4m$ verified. |
| `03` | Spinor target-plane correction & 4-node real exponential minimum (not 5) | `CONFIRMED` | Verified $\exp(\pm i\theta)$ span $U$; 3-node impossibility holds specifically because real-rooted $p(t)$ has $|p(i)|^2 = \prod(1+x_j^2) \ge 1 > 0$. |
| `03` | Dominance vs formal sections & Ganz elimination sandwich | `CONFIRMED` / `CONDITIONAL` | Elimination equivalence is `CONFIRMED`; actual R6 Kuranishi/class-testing equations are `CONDITIONAL` (missing). |
| `04` | Twelve realization laws, halting-slope counterexample, proper-family Baire dichotomy, arbitrarily slow escape | `CONFIRMED` | All mathematically sound; halting-slope self-correction in `07` is exact. Z2/BMS ordinal claims are `OUT OF SCOPE`. |
| `05` | Projective amplification, odd tensor rigidity (rational $\alpha$ with $q \neq 0$), finite stabilizer determination | `CONFIRMED` | Exact; note odd tensor rigidity applies to rational $w = u+v$, not to isotropic $u \in E_+$. |
| `05` | Coprime charge descent (charges 2 and 3 $\implies$ Weil class algebraic) & Smith normal form | `CONFIRMED` | Strengthened below to arbitrary pure-charge classes on $A^m$; Galois conjugation on $K$-coefficients is automatic. |
| `05` | Connectedness / torsion-motive triviality ($L^{\otimes m} \cong \mathbb{Q} \implies L \cong \mathbb{Q}$) | `CONDITIONAL` | Correctly flagged as open/conjectural in `05` and `07`. |
| `06` | Explicit Frobenius divisor $D_S = (1+\pi)^*h - (1+p)h$, $Q(P D_S^n, P D_S^n) = \frac{2}{\binom{2n}{n}} D_S^{2n}$, $O(p^{n/2})$ effective bound | `CONFIRMED` | Strengthened below with exact sign $(-1)^n f_+(-p)/p^n$, independent $\mathbb{F}_{25}$ check, and Weil discriminant detection mod $\mathrm{Nm}(K^\times)$. |

---

## 3. Deep Analysis of Retained High-Level Ideas

### 3(a). Pure $U(1)_K$-Determinant Charge on $A^m$ and Coprime Charge Descent (`05_tensor_symmetry`)

#### Precise Formulation
Let $A/\mathbb{C}$ be an abelian variety of dimension $2n$ of Weil type for $K = \mathbb{Q}(\sqrt{-D})$, with $H^1(A,\mathbb{Q}) \otimes_{\mathbb{Q}} K = V_+ \oplus V_-$ ($\dim_K V_\pm = 2n$). The norm-1 torus $T^1_K = \ker(\mathrm{Nm}_{K/\mathbb{Q}}: \mathrm{Res}_{K/\mathbb{Q}}\mathbb{G}_m \to \mathbb{G}_m)$ acts on $V_+$ with weight $+1$ and on $V_-$ with weight $-1$. On $H^*(A^m, K) = \bigoplus_{p,q} \bigwedge^p(V_+^{\oplus m}) \otimes \bigwedge^q(V_-^{\oplus m})$, a class has **pure $U(1)_K$-determinant charge $c \in \mathbb{Z}$** if it lies in the $T^1_K$-eigenspace of weight $2nc$ (i.e. $p - q = 2nc$). In particular, $W_K(A) \otimes K = E_+ \oplus E_-$ with $E_\pm = \bigwedge^{2n}_K V_\pm$ of charge $\pm 1$, and $u^{\otimes c} \in E_+^{\otimes c} \subset H^{2cn}(A^c, K)$ has charge $c$.

Note on the algebraic weight projector: for any $a \in \mathcal{O}_K$ with $a/\bar a$ not a root of unity, the eigenvalues $a^p \bar a^q$ on $H^{2r}(A^m, K)$ ($p+q = 2r$) are all distinct, so the projector $P_{2r, 2nc}$ onto the charge-$c$ summand is a $K$-polynomial in $\Delta(a)^*$, hence an algebraic correspondence. *(Pitfall caught by script: for $K = \mathbb{Q}(\omega)$, $a = 2+\omega$ has $a/\bar a = -\omega$, a 6th root of unity, so it FAILS to separate weights for $n \ge 3$; use $a = 3+\omega$, where $\mathrm{Nm}(a) = 7$.)*

#### Theorem A (Strengthened Coprime Charge Descent — PROVED)
Let $A$ be a Weil-type abelian $2n$-fold over $\mathbb{C}$.
1. **Reduction from arbitrary $A^m$ to $A^c$ (for Hodge-generic $A$, or for any class in the $\mathrm{SU}(V_+)$-invariant subring):** Suppose there exists a nonzero algebraic class $Z_c \in \mathrm{CH}^r(A^m)_{\mathbb{Q}} \otimes K$ of pure charge $c \ge 1$. Then $u^{\otimes c} \in E_+^{\otimes c} \subset H^{2cn}(A^c, K)$ is algebraic (with $K$-coefficients).
2. **Coprime charge descent (unconditional for all Weil-type $A$):** If $u^{\otimes a} \in H^{2an}(A^a, K)$ and $u^{\otimes b} \in H^{2bn}(A^b, K)$ are algebraic for $a, b \ge 1$, then $u^{\otimes \gcd(a,b)} \in H^{2\gcd(a,b)n}(A^{\gcd(a,b)}, K)$ is algebraic. In particular, **algebraicity of pure charges 2 and 3 forces algebraicity of $W_K(A)_{\mathbb{Q}}$**.

**Proof.**
*(1)* For $p - q = 2cn$ with $0 \le p, q \le 2mn$, we automatically have $2cn \le 2r = p+q \le 4mn - 2cn$. By the First and Second Fundamental Theorems of Invariant Theory for $\mathrm{SL}(2n) = \mathrm{SU}(V_+)_{\mathbb{C}}$ (where $V_- \cong V_+^\vee$ and $\det_+ \cdot \det_-$ reduces via Cauchy–Binet to charge-0 pairings), every $\mathrm{SL}(2n)$-invariant of charge $-c$ in $H^{4mn-2r}(A^m, K)$ is a linear combination of $\Lambda \cup \det_{-,\mathbf{b}^{(1)}} \wedge \dots \wedge \det_{-,\mathbf{b}^{(c)}}$, where $\Lambda \in \mathrm{Lef}^{2mn-cn-r}(A^m)$ is algebraic. As $M = (t_{jk})$ varies over $M_{c \times m}(\mathbb{Z})$, the pullbacks $\Psi_M^*(v^{\otimes c})$ along $\Psi_M: A^m \to A^c$ span all products of $c$ mixed $\det_-$ tensors by polynomial interpolation. By nondegeneracy of the $\mathrm{SL}(2n)$-equivariant Poincaré pairing, there exist $\Lambda$ and $M$ with
$$\int_{A^c} (\Psi_M)_*(Z_c \cup \Lambda) \cup v^{\otimes c} = \int_{A^m} Z_c \cup \Lambda \cup \Psi_M^*(v^{\otimes c}) \neq 0.$$
Now $(\Psi_M)_*(Z_c \cup \Lambda)$ is an algebraic class in $H^{2cn}(A^c, K)$ of $T^1_K$-weight $2cn$, hence lies in $\bigwedge^{2cn}_K(V_+^{\oplus c}) = E_+^{\otimes c}$, which is **1-dimensional**. Thus $u^{\otimes c}$ is algebraic.

*(2)* Applying $\sigma \in \mathrm{Gal}(K/\mathbb{Q})$ to the $K$-coefficients of $\mathrm{CH}^{bn}(A^b)_{\mathbb{Q}} \otimes K$ automatically shows $v^{\otimes b} = \sigma(u^{\otimes b}) \in E_-^{\otimes b}$ is algebraic (no extra hypothesis needed). For $a > b$, the algebraic correspondence $\mathrm{pr}_{1*} \circ (\mathrm{id}_{A^{a-b}} \times \Delta_{A^b})^*$ applied to $u^{\otimes a} \times v^{\otimes b}$ yields $\left(\int_A u \cup v\right)^b u^{\otimes(a-b)}$. Since $T^1_K$-equivariance makes $E_+$ and $E_-$ isotropic and complementary, $\int_A u \cup v \neq 0$, so $u^{\otimes(a-b)}$ is algebraic. Repeating Euclidean subtraction gives $u^{\otimes \gcd(a,b)}$. For $\gcd(a,b)=1$, writing $u = w_1 \otimes 1 + w_2 \otimes \sqrt{-D}$ gives a nonzero algebraic class in $W_K(A)_{\mathbb{Q}}$, and the $K$-correspondence action spans $W_K(A)_{\mathbb{Q}}$. $\square$

#### Structural Classification & Characteristic-0 Reality Check
For Hodge-generic $A$, $\mathrm{MT}(A) = \{g \in \mathrm{GU}(V_+, \phi) : \det_{V_+}(g) = \mu(g)^n\}$ has codimension 1 in $\mathrm{GU}(V_+, \phi)$, with quotient
$$\mathrm{GU}(V_+, \phi) / \mathrm{MT}(A) \xrightarrow{\;\sim\;} \mathbb{G}_m, \qquad g \mapsto \chi(g) := \det_{V_+}(g)\mu(g)^{-n}.$$
Since all divisor classes are algebraic, the stabilizer $G_{\mathrm{alg}}(A)$ of all algebraic cycles on all $A^m$ satisfies $\mathrm{MT}(A) \subseteq G_{\mathrm{alg}}(A) \subseteq \mathrm{GU}(V_+, \phi)$. Hence $G_{\mathrm{alg}}(A)/\mathrm{MT}(A)$ is a closed subgroup of $\mathbb{G}_m$: either $\mathbb{G}_m$ (algebraic charge subgroup $0$) or $\mu_c$ (charge subgroup $c\mathbb{Z}$).
- **Important distinction:** For a *rational* Weil class $w = u+v$, $\int_A w^2 \neq 0$, so odd tensor rigidity already gives $w^{\boxtimes 3}$ algebraic $\implies w$ algebraic (no charge 2 needed). Coprime charges 2 and 3 are needed specifically for *pure* $E_+$-tensors $u^{\otimes a}$, because $\int_A u^2 = 0$.
- **Does any known characteristic-0 construction produce a pure charge $c \ge 2$ class on $A^m$ for Hodge-generic Weil $2n$-folds ($n \ge 3$)?** **No.** Every standard algebraic construction on $A^m$ — divisors, endomorphisms, Poincaré bundles, Fourier–Mukai transforms, Chern classes of tautological bundles, and Abel–Jacobi / small-diagonal pushforwards from $\mu_6$-curves $C \to A$ (whose 1-cycle class $\phi_*[C] \propto h^{2n-1}$ is charge 0) — is $\mathrm{GU}(V_+, \phi)$-invariant, hence has **charge 0**. Conversely, every known characteristic-0 construction of a nonzero charge class (CM points, Schoen/van Geemen/Markman for $n=2$, $\mathrm{SU}(2,1)$ threefolds) already yields **charge 1** directly.

---

### 3(b). Explicit Frobenius Supplier $D_S$ at Ordinary Inert Reductions (`06_frobenius`)

Let $A/\mathbb{F}_p$ be an ordinary abelian $2n$-fold with $\mathcal{O}_K$-action ($p$ inert in $K$, $\pi a = \bar a \pi$) and $K$-compatible polarization $h$ over $\mathbb{F}_p$ ($\pi^\dagger \pi = p$). Define
$$D_S := (1 + \pi)^* h - (1 + p) h \in \mathrm{Pic}(A/\mathbb{F}_p), \qquad S := \pi + \pi^\dagger = \pi + p\pi^{-1}.$$
All claims in `06_frobenius.md` are **CONFIRMED** and sharpened as follows:

1. **Integrality without principal polarization:** Even when $h$ is non-principal (as for the Pryms $A_6, A_8$), $D_S$ is an *integral* divisor over $\mathbb{F}_p$ with $\phi_{D_S} = \phi_h \circ S$ because $(1+\pi)^\dagger(1+\pi) = (1+p) + S$.
2. **Invertibility and pure $(2,0)+(0,2)$ form:** $Sa = \bar a S$ forces $\omega_{D_S} = u + v \in \bigwedge^2 V_+ \oplus \bigwedge^2 V_-$. Ordinarity forbids eigenvalues $\pi^2 = -p$ (slope $1/2$), so $S$ is invertible, $u^n \neq 0$, $v^n \neq 0$, and $P(D_S^n) = u^n + v^n$ detects both lines.
3. **Exact intersection extraction and sign (PROVED & VERIFIED):**
   $$Q(P D_S^n, P D_S^n) = \frac{2}{\binom{2n}{n}} D_S^{2n}, \qquad \frac{D_S^{2n}}{h^{2n}} = (-1)^n \frac{f_+(-p)}{p^n},$$
   where $f_+(T) = \det(T - \pi^2 | V_+)$ has $n$ conjugate root pairs $\{\beta_j, \bar\beta_j\}$ ($|\beta_j|=p$), giving $n$ opposite-sign Rosati eigenvalue pairs $\pm\lambda_j = \pm 2\mathrm{Re}(\sqrt{\beta_j})$ with $p\lambda_j^2 = (p+\beta_j)(p+\bar\beta_j)$, hence $\prod_{j=1}^n (-\lambda_j^2) = (-1)^n f_+(-p)/p^n$. Note the sign: **positive** for $n=4$ ($A_8$), **negative** for $n=3$ ($A_6$).
4. **NEW — Weil Discriminant Detection Theorem (PROVED & VERIFIED):**
   Since $\omega_{D_S} = u + \bar u$, $\mathrm{Pf}(\omega_{D_S}) = \mathrm{Nm}_{K/\mathbb{Q}}(\mathrm{Pf}(u)) \in \mathrm{Nm}(K^\times)$, while $\mathrm{Pf}(\omega_h) = \det(H) \equiv (-1)^n \delta \pmod{\mathrm{Nm}(K^\times)}$ where $\delta$ is the Weil discriminant of $(A, K, h)$. Therefore:
   $$\frac{f_+(-p)}{p^n} = (-1)^n \frac{D_S^{2n}}{h^{2n}} \equiv \delta \pmod{\mathrm{Nm}(K^\times)}.$$
   On the explicit R23 eightfolds at $p=5$ (with first trace independently re-verified by $\mathbb{F}_{25}$ character sums in `c2_audit_ganz3.py`):
   - **$A_8^{\rm s}$ (split, $\delta \equiv 1$):** $D_S^8 / h^8 = +810000/625 = +1296 = 36^2 \in \mathrm{Nm}(K^\times)$, $Q(P D_S^4)^2 = \frac{1296}{35} h^8$.
   - **$A_8^{\rm ns}$ (non-split, $\delta \equiv 2$):** $D_S^8 / h^8 = +101250/625 = +162 = 2 \cdot 9^2 \notin \mathrm{Nm}(K^\times)$ (class $2 \bmod \mathrm{Nm}(K^\times)$), $Q(P D_S^4)^2 = \frac{162}{35} h^8$.
5. **Effective degree bound & lifting barrier:** $D = D_S + (\lfloor 2\sqrt{p}\rfloor + 1) h$ is ample with $D \cdot h^{2n-1} = m h^{2n}$ ($\mathrm{Tr}(S) = 0$), and Khovanskii–Teissier gives $\deg_h(D^n) \le m^n h^{2n} = O(p^{n/2})$ ($O(p^2)$ for $n=4$, $O(p^{3/2})$ for $n=3$). As proved in B3 §3.4 and `04_meta_laws`, any unbounded growth rate (even $O(\log\log p)$) cannot force characteristic-0 lifting; $D_S$ is a clean **explicit supplier** for the mod-$p$ / canonical-lift side, not a free lifting proof.

---

### 3(c). Ganz-Style Complexity Barriers (`02_kill_first`): Genuine Theorems vs. Artifacts

| Barrier / Mechanism | Classification | Verdict & Practical Meaning |
|---|---|---|
| **Low-rank bundle barrier** ($\mathrm{rk}(E) < n \implies P(\mathrm{ch}_n) = 0$) | **Genuine geometric theorem** | Eliminates all bundles of rank $\le 2$ on $A_6$ and rank $\le 3$ on $A_8$ (plus the $K_0$-subring they generate). Forces any bundle attack on $A_8$ to use rank $\ge 4$ with $P(c_4) \neq 0$. |
| **Product / diagonal / Fourier–Mukai closure** | **Genuine geometric theorem** | Eliminates Pontryagin products of factor morphisms $\prod Y_i \to A$ ($\dim Y_i < n$), $C^m$ diagonal monomials, and tautological Fourier–Mukai transforms. Confirms B3 §3.3. |
| **Finite saturation theorem** | **Genuine linear-algebra theorem** | Kills any fixed finite-dimensional closed tautological algebra in $\le (N+1)\sum N^{k_i}$ evaluations. **Limitation:** says nothing about partial/unbounded geometric families. |
| **Smooth cosine surface & pure smooth-theta sine exclusions** | **Genuine geometric theorem** | Forces R6 secant-sheaf candidates to be singular/nonreduced subschemes, non-pure sheaves, or genuine derived objects. |
| **Hardness laundering on $(\mathbb{P}^2)^m$** | **Artifact exposure** | Shows NP/DPRM hardness of restricted Manin encodings is an encoding artifact, not Hodge hardness. |
| **Nullstellensatz inflation ($x^N=0, xy-1=0$)** | **Artifact exposure** | Shows high PC/NS refutation degree can come purely from nilpotent/encoding inflation rather than geometric obstruction. |
| **Witness-growth vs. $\mathrm{Con}(T)$ / Z2 ordinal claims** | **Artifact / `OUT OF SCOPE`** | Extensional witness growth does not determine proof-theoretic strength; ordinal analysis cannot substitute for geometric existence. |

---

## 4. Top 3 Most Promising Cuts & Concrete Next Computations

1. **Rank-2 Charge Descent on the 4D $\mathbb{B}^2 \times \mathbb{B}^2$ Subfamily (Merging B0/B1 with `05_tensor_symmetry`)**
   - *Why:* On the Hodge-generic 9D/16D Weil families, $\mathrm{GU}/\mathrm{MT} \cong \mathbb{G}_m$ has rank 1 and no known construction escapes charge 0. On the 4D $\mathbb{B}^2 \times \mathbb{B}^2$ subfamily of $A_6$ ($\mathrm{MT}^{\rm der} = \mathrm{Res}_{F/\mathbb{Q}}\mathrm{SU}(2,1)$), $V_+ = V_{1,+} \oplus V_{2,+}$ splits into two 3D pieces, so the determinant character group has **rank 2** ($\chi_1 = \det V_{1,+}$, $\chi_2 = \det V_{2,+}$, with Weil charge $\chi = \chi_1 \chi_2$). Here $\bigwedge^3 V_{i,+}$ has Hodge level 1 (coniveau-1 target), so constructing a correspondence $\Gamma_i \in \mathrm{CH}^2(E_{K'} \times A_6)$ — or even a *multiple* charge $(\chi_1^{a}, \chi_2^{b})$ via $G_{10}/G_6$ covers — immediately enters the Smith-normal-form / coprime-descent machinery.
   - *Next computation:* Compute the exact $\mathrm{SU}(2,1) \times \mathrm{SU}(2,1)$ weight decomposition and algebraic projector polynomials onto $\bigwedge^3 V_{1,+}$ and $\bigwedge^3 V_{2,+}$ on the explicit $\mu_{12}$ / $G_{10}$ cover family from R14, and test whether low-degree correspondences on $C^2$ or $C^3$ detect $(\chi_1, 0)$ or $(0, \chi_2)$ or a nonzero multiple $(a, b)$.

2. **Explicit Canonical-Lift Cycle $P_*(D_S^{\rm can, n})$ as a Deformation Seed for B2 (Merging B3 with `06_frobenius`)**
   - *Why:* $D_S = (1+\pi)^*h - (1+p)h$ lifts canonically to an explicit divisor $D_S^{\rm can}$ on the Serre–Tate canonical lift $A^{\rm can}$ (a CM point in the **same non-split PEL component**). This replaces abstract Tate-divisor existence in B3 with a **single explicit line bundle** $L_S^{\rm can}$ whose $n$-th self-intersection $P_*((L_S^{\rm can})^n)$ is a nonzero rational Weil class, and whose exact self-intersection is $\frac{2}{\binom{2n}{n}} (-1)^n \frac{f_+(-p)}{p^n} h^{2n}$.
   - *Next computation:* Compute $f_{+, p^2}(U)$ and $D_S^6 / h^6 = -f_+(-p)/p^3$ for $A_6$ at the smallest ordinary good inert prime $p=17$ (testing the discriminant detection theorem $f_+(-17)/17^3 \equiv -2 \pmod{\mathrm{Nm}(K^\times)}$), and compute the Kodaira–Spencer / Buchweitz–Flenner obstruction map for the virtual/sheaf class of $P_*((D_S^{\rm can})^3)$ (or a rank-4 bundle on $A_8^{\rm can}$ built from $L_S^{\rm can}$) along the PEL tangent space.

3. **Finite Moduli / Derived-Object Elimination for the R6 Micro-Window (`03_secant_deformation`, Priority Task 1)**
   - *Why:* `03` eliminated smooth cosine surfaces and pure smooth-theta sine sheaves, leaving singular/nonreduced subschemes of Hilbert polynomial $6m^2 - 1$ (degree 12, $\chi = -1$) and non-pure / derived complexes with $\mathrm{ch} = \cos\theta$ or $\sin\theta$ on a PPAV fourfold ($D=1$). The Ganz elimination sandwich shows that once an explicit finite family is written down, generic dominance is **decidable** (either a Nullstellensatz obstruction $h(t)$ or a generic-fiber solution).
   - *Next computation:* Construct the simplest singular/nonreduced surface $Z \subset A_4$ with Hilbert polynomial $6m^2 - 1$ (e.g., a union of two abelian/translate surfaces or a double structure on an elliptic-fibration surface) or a 2-term complex of line bundles from the verified 5-bundle virtual identity $12\cos\theta = 30 - 10(e^\theta + e^{-\theta}) + (e^{2\theta} + e^{-2\theta})$, and compute its exact $\mathrm{Ext}^1, \mathrm{Ext}^2$ and Atiyah class $a_E: H^1(T_X) \to \mathrm{Ext}^2(E,E)$ directly.
