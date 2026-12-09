# Round 21 Report (Slot 4): Single-Prime MTC Certification for Explicit Weil Sixfolds & Eightfolds + Exact Arithmetic-Hierarchy & Reverse-Math Calibration of Grothendieck's Generalized Hodge Conjecture ($\mathrm{GHC}_{\overline{\mathbb{Q}}}$)

**Role:** Slot 4 (Logic, Complexity & Obstruction Theorist — Round 21)  
**Companion Verification Script:** `work/r21_single_prime_mtc_and_ghc_complexity.py`  
**Prior-Round & Literature Anchors:** `reports/r20_a4_ito_zou_oberdieck_gw_urbanik.md` (Theorem 1.1: Rank-Drop Miracle), `reports/r16_a4_proof_theoretic_bounds_and_zoo.md` (Theorem 1.1), `w_l2_generalized_hodge_coniveau_complexity.md` (§§2–3).  
**Epistemic Standard:** Every mathematical statement is tagged `PROVED`, `VERIFIED BY SYMPY`, `CONDITIONAL`, `OPEN`, or `NO-GO`; zero floating-point heuristics are used in any certificate.

---

## Executive Verdict

1. **Exact Single-Prime MTC Certification for Ordinary Weil Sixfolds ($n=3$) & Eightfolds ($n=4$) (`PROVED / VERIFIED BY SYMPY`):**
   - **Galois–Slope Multiplicative-Rank Theorem (Theorem 1.1):** For any imaginary quadratic field $K$, split prime $p\mathcal{O}_K = \mathfrak{p}_+\mathfrak{p}_-$, and degree-$2n$ unitary Weil $p$-polynomial $f_+(T) \in \mathcal{O}_K[T]$ with $f_+(0) = p^n$, ordinary $(n,n)$ Newton polygon at $\mathfrak{p}_+$, and **$2$-transitive** Galois group $\mathrm{Gal}(f_+/K) \le S_{2n}$, the Frobenius torus achieves the **exact maximum reductive rank** $\mathrm{rk}(T_{\mathfrak{p}}) = 2n$ in $\mathrm{MT}(A_{2n}) = \mathbb{G}_m \cdot \mathrm{SU}(n,n)$ (derived rank $2n - 1 = \mathrm{rk}(\mathrm{SU}(n,n))$). Because *every* proper irreducible reductive subgroup $H \subsetneq \mathrm{SL}_{2n}$ (even without assuming $H$ minuscule!) has $\mathrm{rk}(H) \le n$, this single prime unconditionally kills **all** fake $\ell$-adic subgroups.
   - **Weil Sixfold Certificate ($n=3, K=\mathbb{Q}(\omega), p=7$):** For $f_+(T) = T^6 + (1+\omega)T^5 + T^4 + T^3 + 7T^2 - 49\omega T + 343$, exact Sturm root counting certifies $|\alpha_j| = \sqrt{7}$ ($6/6$ real roots of $Q(X)$ in $(-10583/2000, 10583/2000) \subset (-2\sqrt{7}, 2\sqrt{7})$), $v_{\mathfrak{p}_+}(a_k) = (0,0,0,0,1,2,3)$ certifies ordinary $(3,3)$ slopes, and Dedekind factorization at $q \in \{19, 61, 157\}$ certifies $\mathrm{Gal}(f_+/\mathbb{Q}(\omega)) = S_6$. Hence $\mathrm{rk}(T_7) = \mathbf{6}$ (derived rank $5$), unconditionally killing both fake subgroups $\mathrm{SO}_6$ and $\mathrm{SL}_2 \times \mathrm{SL}_3$ in $A_5$.
   - **Weil Eightfold Certificate ($n=4, K=\mathbb{Q}(i), p=5$):** For the newly constructed ordinary Weil eightfold polynomial $f_+(T) = T^8 + (1+i)T^7 + T^6 + T^5 + T^4 + 5T^3 + 25T^2 + 125(1-i)T + 625$, exact Sturm root counting certifies $|\alpha_j| = \sqrt{5}$ ($8/8$ real roots of $Q(X)$ in $(-44721/10000, 44721/10000) \subset (-2\sqrt{5}, 2\sqrt{5})$), $v_{\mathfrak{p}_+}(a_k) = (0,0,0,0,0,1,2,3,4)$ certifies ordinary $(4,4)$ slopes, and Dedekind factorization at $q \in \{53, 137, 181\}$ certifies $\mathrm{Gal}(f_+/\mathbb{Q}(i)) = S_8$. Hence $\mathrm{rk}(T_5) = \mathbf{8} \ge 7$ (derived rank $7$), unconditionally killing **all five** fake subgroups $\mathrm{SO}_8, \mathrm{Spin}_7, \mathrm{SL}_2\times\mathrm{SL}_4, \mathrm{SL}_2\times\mathrm{Sp}_4, \mathrm{SL}_2^3$ in $A_7$.
   - **Complexity of Explicit MTC Certification (Theorem 1.3):** For any explicit abelian Weil $2n$-fold $A/L$ with $\mathrm{End}_{\overline{\mathbb{Q}}}(A) = \mathcal{O}_K$, MTC certification is in **$\Sigma^0_1$** (halting at the first good prime with $\mathrm{rk}(T_{\mathfrak{p}}) \ge n+3$, or $\ge n+2$ in $\mathrm{GSU}(n,n)$), and is **$\Delta^0_1$** on the Zariski-dense / Dirichlet-density-$1$ maximal-torus locus.
2. **Exact Arithmetic-Hierarchy & Reverse-Math Calibration of $\mathrm{GHC}_{\overline{\mathbb{Q}}}$ (`PROVED / VERIFIED BY SYMPY`):**
   - **Exact Quantifier Placement (Theorem 2.1):** For fixed $(X/\overline{\mathbb{Q}}, k, c)$ and rational subspace $V \subseteq H^k(X, \mathbb{Q})$, being a sub-Hodge structure of coniveau $\ge c$ ($\mathrm{SubHS}_{\ge c}$) is **$\Pi^0_1$**, while geometric support $V \subseteq N^c H^k(X, \mathbb{Q})$ is **$\Sigma^0_1$** (via Deligne's MHS coincidence $N^c = \widetilde{N}^c_{\mathrm{strong}}$ + spreading-out to $\overline{\mathbb{Q}}$). Therefore $\mathrm{GHC}_{\overline{\mathbb{Q}}}$ is **$\Pi^0_2$** — and hence **Shoenfield-absolute** across all transitive models of $\mathrm{ZF}$, exactly like $\mathrm{RHC}_{\overline{\mathbb{Q}}}$!
   - **Post–GHC Dichotomy, $\Sigma^0_1$ Ceiling, and Degree Bound $B_{\mathrm{GHC}}$ (Theorem 2.2):**
     1. *On promised sub-Hodge structures* $(X, k, c, V)$ (and *unconditionally on abelian varieties* via André 1996 + Deligne 1982), $\mathrm{GHC}_{\overline{\mathbb{Q}}}$ collapses both Hodge-coniveau and geometric-coniveau membership to **$\Delta^0_1$** (Post's Theorem), with a **total computable** supporting-subvariety degree bound $B_{\mathrm{GHC}}(X, k, c, V)$.
     2. *Sharp Nuance for Arbitrary Single Classes $\alpha$ on General $X/\overline{\mathbb{Q}}$:* Without $V$ given, $\alpha \in \widetilde{N}^c H^k(X,\mathbb{Q})$ is **$\Sigma^0_2$** (existentially quantifying $V \ni \alpha$), so $\mathrm{GHC}_{\overline{\mathbb{Q}}}$ collapses $\widetilde{N}^c$ only from $\Sigma^0_2$ to **$\Sigma^0_1$** (not $\Delta^0_1$ in general, because $V \subseteq N^c H^k$ does not force $V$ to be a sub-Hodge structure!).
     3. *Proof-Theoretic Calibration:* By Parsons–Mints–Sieg $\Pi^0_2$-conservation, $\mathrm{WKL}_0 \vdash \mathrm{GHC}_{\overline{\mathbb{Q}}} \implies B_{\mathrm{GHC}}(X, k, c, V)$ is **primitive recursive** (and $\mathrm{ACA}_0 \vdash \mathrm{GHC}_{\overline{\mathbb{Q}}} \implies B_{\mathrm{GHC}} \preceq F_{\varepsilon_0}$).
   - **Reverse-Math Separation on Computable-Period Families (Theorem 2.3):** On the computable-period family $A_e = E_i \times E_{\tau_e}$ ($\tau_e = i + 2^{-s_e}\lambda$ if $\Phi_e(e)\downarrow_{s_e}$ with Liouville transcendental $\lambda = \sum_{k\ge 1} 10^{-k!}$, else $\tau_e = i$), $\dim_{\mathbb{Q}} N^1 H^2(A_e, \mathbb{Q})$ jumps from **$4$** ($e \notin 0'$) to **$2$** ($e \in 0'$). Hence **uniform coniveau-rank extraction on computable-period families is equivalent over $\mathrm{RCA}_0$ to $\mathrm{ACA}_0$** — in sharp contrast to $\overline{\mathbb{Q}}$-abelian varieties where it is $\Delta^0_1$!

---

## 1. Explicit Single-Prime MTC Certification via the Rank-Drop Miracle

### 1.1 Exact Center of $\mathrm{MT}(A_{2n})$ & The Galois–Slope Multiplicative-Rank Theorem (`PROVED / VERIFIED BY SYMPY`)

Let $(A_{2n}, K)$ be an abelian $2n$-fold of Weil type ($n \ge 2$) for an imaginary quadratic field $K$ with signature $(n, n)$ on $H^{1,0}(A_{2n}) = W_+ \oplus W_-$ ($\dim W_+ = \dim W_- = n$). On $V_+ \subset H^1(A_{2n}, \mathbb{C})$, the Hodge cocharacter $h(z)$ acts as $z$ on $W_+$ and $\bar{z}$ on $\overline{W_-}$, so
$$\det\!\big(h(z)\big|_{V_+}\big) \;=\; z^n \bar{z}^n \;=\; |z|^{2n} \;\in\; \mathbb{R}_{>0},$$
which is trivial on $U(1) \subset \mathbb{S}$. Consequently, the generic Mumford–Tate group of a signature-$(n,n)$ Weil $2n$-fold is the **special** unitary similitude group
$$\mathrm{MT}(A_{2n}) \;=\; \mathbb{G}_m \cdot \mathrm{SU}(n,n) \;=\; \mathrm{GSU}(n,n) \;\subset\; \mathrm{GU}(n,n)$$
of **exact reductive rank $2n$** (center $\mathbb{G}_m$ of rank $1$, derived group $\mathrm{SU}(n,n)$ of rank $2n-1$), which is precisely why $W_K = \bigwedge^{2n}_K H^1(A_{2n}, \mathbb{Q})$ is Hodge (trivial on $U(1)_K$).

**Lemma 1.0 (Universal Rank-Drop Without Minuscule Hypothesis) `[PROVED / VERIFIED BY SYMPY]`:**  
*For every $n \ge 2$, EVERY proper irreducible reductive subgroup $H \subsetneq \mathrm{SL}_{2n, \mathbb{C}}$ — whether minuscule or not — satisfies $\mathrm{rk}(H) \le n$.*

*Proof:* By Borel–de Siebenthal / Dynkin's classification of maximal reductive subgroups of $\mathrm{SL}_{2n}$ acting irreducibly on $\mathbb{C}^{2n}$, $H$ is contained in either:
1. a classical subgroup $\mathrm{SO}_{2n}$ or $\mathrm{Sp}_{2n}$ (both of rank $n$; $\mathrm{Sp}_{2n}$ is additionally killed by Faltings's $H^2$ Tate conjecture);
2. a tensor-product subgroup $\mathrm{SL}_a \otimes \mathrm{SL}_b$ ($ab = 2n$, $a,b \ge 2$), whose rank is $(a-1)+(b-1) = a + b - 2 \le 2 + n - 2 = n$ (`VERIFIED BY SYMPY` for $2 \le n \le 19$);
3. a simple group $S$ of rank $r$ in a non-standard irreducible representation $V$ of dimension $2n$: for $r \ge 4$, every non-standard irreducible rep of a simple group (excluding the classical $\mathrm{SO}_{2n}, \mathrm{Sp}_{2n}$ standard reps) has $\dim V \ge \binom{r+1}{2} > 2r \implies r < n$; for $r \le 3$, $r \le n$ holds automatically for $n \ge 3$ (and for $n=2$, $\mathrm{SL}_4$ has no rank-$3$ proper irreducible subgroup).

Consequently, inside $\mathrm{GSU}(n,n)$ every proper irreducible subgroup has rank $\le n + 1$ (sharp threshold $\mathrm{rk}(T_{\mathfrak{p}}) \ge n + 2$), and even inside the conservative ambient group $\mathrm{GU}(n,n)$ (center rank $2$) every proper irreducible subgroup has rank $\le n + 2$ (conservative threshold $\mathrm{rk}(T_{\mathfrak{p}}) \ge n + 3$). $\square$

**Theorem 1.1 (Exact Galois–Slope Multiplicative-Rank Certificate) `[PROVED]`:**  
*Let $K$ be an imaginary quadratic field, $p$ a rational prime splitting as $p\mathcal{O}_K = \mathfrak{p}_+\mathfrak{p}_-$, and $f_+(T) = T^{2n} + \sum_{k=1}^{2n} a_k T^{2n-k} \in \mathcal{O}_K[T]$ a monic polynomial with roots $\alpha_1, \dots, \alpha_{2n} \in \overline{\mathbb{Q}}$ satisfying:*
1. *(Unitary Weil $p$-number with $\det = p^n$):* $a_{2n} = p^n$, $\overline{f_+(T)} = (T^{2n}/p^n) f_+(p/T)$, and $|\alpha_j| = \sqrt{p}$ for all $j = 1, \dots, 2n$;
2. *(Ordinary $(n,n)$ Newton polygon at $\mathfrak{p}_+$):* $v_{\mathfrak{p}_+}(a_n) = 0$ and $v_{\mathfrak{p}_+}(a_{n+j}) \ge j$ for $j = 1, \dots, n$;
3. *($2$-transitive Galois group):* $\mathrm{Gal}(f_+/K) \le S_{2n}$ acts $2$-transitively on $\{\alpha_1, \dots, \alpha_{2n}\}$.

*Then the multiplicative relation space $R_p := \big\{(c_1,\dots,c_{2n}) \in \mathbb{Q}^{2n} : \exists m \ge 1, k \in \mathbb{Z},\; \prod_{j=1}^{2n} \alpha_j^{m c_j} \in \mu_\infty \cdot p^k\big\}$ equals $\mathbb{Q}\cdot(1,1,\dots,1)$, and the Frobenius torus $T_{\mathfrak{p}}$ has **exact maximal rank**:*
$$\mathrm{rk}(T_{\mathfrak{p}}) \;=\; \mathrm{rank}_{\mathbb{Z}}\!\left(\langle \alpha_1, \dots, \alpha_{2n}, p \rangle / \text{torsion}\right) \;=\; 2n, \qquad \mathrm{rk}\!\big(T_{\mathfrak{p}}^{\mathrm{der}}\big) \;=\; 2n - 1 \;=\; \mathrm{rk}(\mathrm{SU}(n,n)).$$

*Proof:* Since $G = \mathrm{Gal}(f_+/K)$ fixes $p \in \mathbb{Q}$ and preserves $\mu_\infty$, $R_p \subseteq \mathbb{Q}^{2n}$ is a $G$-invariant $\mathbb{Q}$-subspace. Because $G$ is $2$-transitive on $\{1, \dots, 2n\}$, the permutation representation splits into **exactly two** irreducible $\mathbb{Q}[G]$-representations: $\mathbb{Q}^{2n} = \mathbf{1} \oplus \mathrm{Std}_{2n-1}$, where $\mathbf{1} = \mathbb{Q}(1,\dots,1)$ and $\mathrm{Std}_{2n-1} = \{\sum c_j = 0\}$. By (1), $\prod_{j=1}^{2n} \alpha_j = p^n$, so $\mathbf{1} \subseteq R_p$. Hence either $R_p = \mathbf{1}$ (dim $1$) or $R_p = \mathbb{Q}^{2n}$ (dim $2n$).

Suppose for contradiction that $R_p = \mathbb{Q}^{2n}$. Then $(1, -1, 0, \dots, 0) \in R_p$, so for every pair $(i, j)$ there exist $m \ge 1, k \in \mathbb{Z}$ and $\zeta \in \mu_\infty$ with $(\alpha_i/\alpha_j)^m = \zeta \cdot p^k$. Taking archimedean absolute values via (1) gives $1 = |\alpha_i/\alpha_j|^m = p^k \implies k = 0$, so $\alpha_i/\alpha_j \in \mu_\infty$ for all $i, j$. Thus $v(\alpha_i) = v(\alpha_j)$ for every finite place $v$ of the splitting field $L$. However, by (2), the Newton polygon of $f_+(T)$ at $\mathfrak{p}_+$ has slope $0$ (length $n$) and slope $1$ (length $n$), so $n$ roots have $v_{\mathfrak{p}_+}(\alpha_i) = 0$ and $n$ roots have $v_{\mathfrak{p}_+}(\alpha_j) = 1$, a contradiction! Therefore $R_p = \mathbf{1}$, giving $\mathrm{rk}(T_{\mathfrak{p}}) = 1 + (2n - 1) = 2n$ and $\mathrm{rk}(T_{\mathfrak{p}}^{\mathrm{der}}) = 2n - 1$. $\square$

### 1.2 Explicit Certificates for Weil Sixfolds ($n=3, p=7$) and Weil Eightfolds ($n=4, p=5$) (`PROVED / VERIFIED BY SYMPY`)

To verify $|\alpha_j| = \sqrt{p}$ with **zero floating-point approximation**, we form the $p$-palindromic norm $P(T) = f_+(T)\overline{f_+(T)} = T^{2n} Q(T + p/T) \in \mathbb{Z}[T]$ ($\deg Q = 2n$): all $4n$ roots of $P(T)$ satisfy $|\alpha_j| = \sqrt{p}$ **if and only if** all $2n$ roots of $Q(X)$ are real and lie in $[-2\sqrt{p}, 2\sqrt{p}]$, which is certified exactly over $\mathbb{Q}$ by **Sturm's Theorem**. Furthermore, because $P(T)$ is irreducible over $\mathbb{Q}$ and ordinary ($v_p(a_{2n}(P)) = 0$), every local Brauer invariant of $\mathbb{Q}(\alpha)$ at $v \mid p$ is $v(\alpha)/v(p) \cdot [E_v:\mathbb{Q}_p] \in \mathbb{Z}$, so by the **Honda–Tate Theorem** $P(T)$ is realized by a simple ordinary abelian $2n$-fold $A_{2n}/\mathbb{F}_p$ on the ordinary $(n,n)$-signature locus of $\mathcal{M}_n(K, d)$.

| Invariant / Certificate | **Weil Sixfold ($n=3, K=\mathbb{Q}(\omega), p=7$)** | **Weil Eightfold ($n=4, K=\mathbb{Q}(i), p=5$)** |
| :--- | :--- | :--- |
| **Frobenius $f_+(T)$** | $T^6 + (1+\omega)T^5 + T^4 + T^3 + 7T^2 - 49\omega T + 343$ | $T^8 + (1+i)T^7 + T^6 + T^5 + T^4 + 5T^3 + 25T^2 + 125(1-i)T + 625$ |
| **Norm $P(T) \in \mathbb{Z}[T]$** | $T^{12}+T^{11}+3T^{10}+3T^9+16T^8+58T^7+652T^6+\dots+7^6$ (irred.) | $T^{16}+2T^{15}+4T^{14}+4T^{13}+5T^{12}+14T^{11}+63T^{10}+312T^9+1311T^8+\dots+5^8$ (irred.) |
| **Sturm $Q(X)$** | $X^6+X^5-39X^4-32X^3+373X^2+240X+36$ | $X^8+2X^7-36X^6-66X^5+385X^4+614X^3-1137X^2-1148X+1181$ |
| **Exact Sturm Bound** | $6/6$ real roots in $(-\frac{10583}{2000}, \frac{10583}{2000}) \subset (-2\sqrt{7}, 2\sqrt{7})$ | $8/8$ real roots in $(-\frac{44721}{10000}, \frac{44721}{10000}) \subset (-2\sqrt{5}, 2\sqrt{5})$ |
| **Ordinary Slopes** | $652 \equiv 1 \pmod 7$; $v_{\mathfrak{p}_+}(a_k)=(0,0,0,0,1,2,3) \implies (0^3, 1^3)$ | $1311 \equiv 1 \pmod 5$; $v_{\mathfrak{p}_+}(a_k)=(0,0,0,0,0,1,2,3,4) \implies (0^4, 1^4)$ |
| **Dedekind Witnesses** | $q=19$: $(6)$; $q=61$: $(1,5)$; $q=157$: $(1^4,2)$ $\implies \mathbf{S_6}$ | $q=137$: $(8)$; $q=181$: $(1,7)$; $q=53$: $(1^3,2,3)^3=(2)$ $\implies \mathbf{S_8}$ |
| **Certified $\mathrm{rk}(T_{\mathfrak{p}})$** | **$\mathbf{6}$** (derived rk **$5$**; beats $\mathrm{GSU}$ $5$ & $\mathrm{GU}$ $6$) | **$\mathbf{8}$** (derived rk **$7$**; beats $\mathrm{GSU}$ $6$ & $\mathrm{GU}$ $7$) |
| **Fake Subgroups Killed** | **All 2 in $A_5$:** $\mathrm{SO}_6$, $\mathrm{SL}_2\times\mathrm{SL}_3$ | **All 5 in $A_7$:** $\mathrm{SO}_8, \mathrm{Spin}_7, \mathrm{SL}_2\times\mathrm{SL}_4, \mathrm{SL}_2\times\mathrm{Sp}_4, \mathrm{SL}_2^3$ |

### 1.3 $\Sigma^0_1$ / $\Delta^0_1$ Complexity of Explicit Weil-Type MTC Certification (`PROVED`)

**Theorem 1.3 (Complexity of Single-Prime MTC Certification for Explicit Weil $2n$-Folds) `[PROVED]`:**  
*Let $A/L$ be an explicitly presented abelian Weil $2n$-fold ($n \ge 2$; in particular $n = 3, 4$) over a number field $L$ with $\mathrm{End}_{\overline{\mathbb{Q}}}(A) = \mathcal{O}_K$ ($K$ imaginary quadratic, signature $(n,n)$).*
1. *(Unconditional $\Sigma^0_1$ Certification):* Certifying $\mathrm{MTC}(A)$ (i.e., $G_\ell^\circ(A) = \mathrm{MT}(A)_{\mathbb{Q}_\ell} = \mathrm{GSU}(n,n)_{\mathbb{Q}_\ell}$) lies in **$\Sigma^0_1$**: enumerate good primes $\mathfrak{p}$ of $L$, compute $P_{\mathfrak{p}}(T) \in \mathbb{Z}[T]$ via effective point-counting on $A_{\mathfrak{p}}$, compute the exact multiplicative rank $\mathrm{rk}(T_{\mathfrak{p}})$ in $\Delta^0_1$ via Ge's algorithm (1993) for multiplicative relations in number fields (or the fast Dedekind $2$-transitive + ordinary-slope test of Theorem 1.1), and halt as soon as $\mathrm{rk}(T_{\mathfrak{p}}) \ge n + 2$ (or conservatively $\ge n + 3$ in $\mathrm{GU}(n,n)$). By Lemma 1.0 + Faltings (1983), halting is an **unconditional proof** of $\mathrm{MTC}(A)$.
2. *(Termination & $\Delta^0_1$ on the Maximal-Torus Locus):* Whenever $G_\ell^\circ(A) = \mathrm{GSU}(n,n)_{\mathbb{Q}_\ell}$, Serre's Frobenius-torus theorem (1981) guarantees that the set of primes $\mathfrak{p}$ of $L$ with $\mathrm{rk}(T_{\mathfrak{p}}) = 2n$ has **Dirichlet density $1$**, so the $\Sigma^0_1$ certifier **always terminates** at the first such good prime. On the Zariski-dense (and Hilbert-density-$1$ over $\mathbb{Q}$, by Zywina/Chavdarov) maximal-torus locus of $\mathcal{M}_n(K, d)$, single-prime certification is **$\Delta^0_1$**. $\square$

---

## 2. Exact Arithmetic-Hierarchy & Reverse-Math Calibration of $\mathrm{GHC}_{\overline{\mathbb{Q}}}$

### 2.1 Formalization & Exact $\Pi^0_2$ Quantifier Complexity (`PROVED`)

Let $X/\overline{\mathbb{Q}}$ be a smooth projective variety of dimension $d$ (effectively coded over $\overline{\mathbb{Q}}$ with a fixed computable embedding $\overline{\mathbb{Q}} \hookrightarrow \mathbb{C}$), and let $1 \le c \le \lfloor k/2 \rfloor$, $k \le 2d$. **Grothendieck's Generalized Hodge Conjecture over $\overline{\mathbb{Q}}$ ($\mathrm{GHC}_{\overline{\mathbb{Q}}}$)** asserts that for every rational sub-Hodge structure $V \subseteq H^k(X, \mathbb{Q})$ of Hodge coniveau $\ge c$ (i.e. $V_{\mathbb{C}} \subseteq \bigoplus_{p \ge c} H^{p, k-p}(X)$), there exists a closed subvariety $Z \subsetneq X$ of codimension $\ge c$ such that
$$V \;\subseteq\; \ker\!\big(H^k(X, \mathbb{Q}) \to H^k(X \setminus Z, \mathbb{Q})\big) \;\;=\;\; N^c H^k(X, \mathbb{Q}).$$

**Theorem 2.1 (Exact Arithmetic-Hierarchy Placement of $\mathrm{GHC}_{\overline{\mathbb{Q}}}$) `[PROVED]`:**  
*Fix $(X/\overline{\mathbb{Q}}, k, c)$ and a rational subspace $V = \mathrm{span}_{\mathbb{Q}}(v_1, \dots, v_r) \subseteq H^k(X, \mathbb{Q})$.*
1. *(Hodge-Coniveau Sub-HS Predicate is $\Pi^0_1$):* Checking $\mathrm{SubHS}_{\ge c}(X, k, c, V)$ — i.e., $V_{\mathbb{C}}$ is closed under the Hodge projections $P_{p,q}$ ($p+q=k$) AND $P_{p, k-p}(V_{\mathbb{C}}) = 0$ for all $p < c$ — reduces to a finite system of exact complex period vanishings $\langle w_j, P_{p,q}(v_i) \rangle = 0$ ($w_j$ a rational basis of $V^\perp$) and $P_{p, k-p}(v_i) = 0$ ($p < c$). Since the de Rham–Betti comparison matrix over $\overline{\mathbb{Q}}$ has computable complex entries, each vanishing is $\forall m \in \mathbb{N}\, (\|\cdot\| < 2^{-m})$, hence
   $$\mathrm{SubHS}_{\ge c}(X, k, c, V) \;\in\; \mathbf{\Pi^0_1}.$$
2. *(Geometric-Coniveau Support Predicate is $\Sigma^0_1$):* By Deligne's mixed Hodge theory (cf. Benoist–Ottem 2021), on smooth projective $X$ with $\mathbb{Q}$-coefficients, geometric coniveau equals strong coniveau: $V \subseteq N^c H^k(X, \mathbb{Q})$ iff there exists a smooth projective variety $\widetilde{Z}/\mathbb{C}$ of dimension $\le d - c$ and morphism $f: \widetilde{Z} \to X_{\mathbb{C}}$ with $V \subseteq \mathrm{im}(f_*: H^{k-2c}(\widetilde{Z}, \mathbb{Q})(-c) \to H^k(X, \mathbb{Q}))$. Spreading $(\widetilde{Z}, f)$ out over a smooth $\overline{\mathbb{Q}}$-base $S$ and specializing to $s \in S(\overline{\mathbb{Q}})$ descends $(\widetilde{Z}, f)$ to $\overline{\mathbb{Q}}$ without changing $\mathrm{im}(f_*)$. Enumerating $B \in \mathbb{N}$ and $\overline{\mathbb{Q}}$-points of $\mathrm{Chow}_{d-c, \le B}(X)$ + resolutions $\widetilde{Z} \to Z$ (with $\Delta^0_1$-computable rational Gysin matrix $f_*$) gives
   $$\mathrm{GeomSupp}_c(X, k, c, V) \;\equiv\; \big(V \subseteq N^c H^k(X, \mathbb{Q})\big) \;\in\; \mathbf{\Sigma^0_1}.$$
3. *(Global Complexity & Shoenfield Absoluteness):* Both the subspace-quantified and class-quantified forms collapse to **exact $\Pi^0_2$**:
   $$\mathrm{GHC}_{\overline{\mathbb{Q}}} \;\equiv\; \forall(X, k, c, V)\;\Big[\underbrace{\neg\mathrm{SubHS}_{\ge c}(X,k,c,V)}_{\Sigma^0_1} \;\vee\; \underbrace{\mathrm{GeomSupp}_c(X,k,c,V)}_{\Sigma^0_1}\Big] \;\in\; \mathbf{\Pi^0_2}.$$
   (For single classes $\alpha \in H^k(X,\mathbb{Q})$, $\alpha \in \widetilde{N}^c \iff \exists V \ni \alpha\,\mathrm{SubHS}_{\ge c}(V) \in \mathbf{\Sigma^0_2}$, yet $\neg\Sigma^0_2 \vee \Sigma^0_1 = \Pi^0_2$, so the global sentence remains $\Pi^0_2$!) By **Shoenfield's Absoluteness Theorem**, $\mathrm{GHC}_{\overline{\mathbb{Q}}}$ is **absolute across all transitive models of $\mathrm{ZF}$** (and immune to forcing independence over $\mathrm{ZFC}$, identically to $\mathrm{RHC}_{\overline{\mathbb{Q}}}$). $\square$

### 2.2 The Post–GHC Dichotomy, $\Sigma^0_1$ Ceiling & Proof-Theoretic Degree Bound $B_{\mathrm{GHC}}$ (`PROVED`)

**Theorem 2.2 (Post–GHC Dichotomy & Coniveau-Support Degree Bound) `[PROVED]`:**
1. *(Post's $\Delta^0_1$ Collapse on Promised Sub-Hodge Structures & Abelian Varieties):*
   - On the **promise class of sub-Hodge structures** $(X, k, c, V)$, "$V$ has Hodge coniveau $\ge c$" ($\Pi^0_1$) and "$V \subseteq N^c H^k(X,\mathbb{Q})$" ($\Sigma^0_1$) are equivalent under $\mathrm{GHC}_{\overline{\mathbb{Q}}}$. By **Post's Theorem** ($\Pi^0_1 \cap \Sigma^0_1 = \Delta^0_1$), both predicates collapse to **$\Delta^0_1$**.
   - **Unconditionally on abelian varieties $A/\overline{\mathbb{Q}}$** (with *no* promise on $V$ or $\alpha$), André (1996) + Deligne (1982) computes $\mathrm{MT}(A)$ and its canonical isotypic decomposition of $H^k(A,\mathbb{Q})$ in $\Delta^0_1$ (`w_l2` Thm 3.1), collapsing $\widetilde{N}^c H^k(A,\mathbb{Q})$ to $\Delta^0_1$; hence under $\mathrm{GHC}$ for abelian varieties, **both** $\widetilde{N}^c H^k(A,\mathbb{Q})$ and $N^c H^k(A,\mathbb{Q})$ are **$\Delta^0_1$**.
2. *(Sharp Non-Collapse Nuance for Arbitrary Single Classes on General $X/\overline{\mathbb{Q}}$):* For an arbitrary single class $\alpha \in H^k(X,\mathbb{Q})$ (or arbitrary non-sub-HS rational subspace $V$) on a general $X/\overline{\mathbb{Q}}$, $V \subseteq N^c H^k$ does **not** force $V$ to be a sub-Hodge structure (e.g., any $1$-dimensional rational line inside $N^1 H^3(X,\mathbb{Q})$). Thus $\mathrm{GHC}_{\overline{\mathbb{Q}}}$ collapses $\alpha \in \widetilde{N}^c H^k(X,\mathbb{Q})$ from $\Sigma^0_2$ only to **$\Sigma^0_1$**, not $\Delta^0_1$.
3. *(Computable & Primitive-Recursive Degree Bound $B_{\mathrm{GHC}}$):* Under $\mathrm{GHC}_{\overline{\mathbb{Q}}}$, dovetailing precision $m$ against $\neg\mathrm{SubHS}_{\ge c}(X,k,c,V)$ and degree $B$ against $\mathrm{Chow}_{d-c,\le B}(X)(\overline{\mathbb{Q}})$ yields a **total computable** degree bound $B_{\mathrm{GHC}}(X, k, c, V)$ on the supporting codimension-$c$ subvariety $Z \subset X$ whenever $\mathrm{SubHS}_{\ge c}(X,k,c,V)$ holds. By **Parsons–Mints–Sieg $\Pi^0_2$-conservation** ($\mathrm{WKL}_0$ is $\Pi^0_2$-conservative over $\mathrm{PRA}$),
   $$\mathrm{WKL}_0 \vdash \mathrm{GHC}_{\overline{\mathbb{Q}}} \;\implies\; B_{\mathrm{GHC}}(X, k, c, V) \text{ is \textbf{primitive recursive}!}$$
   (Likewise, $\mathrm{ACA}_0 \vdash \mathrm{GHC}_{\overline{\mathbb{Q}}} \implies B_{\mathrm{GHC}} \preceq F_{\varepsilon_0}$, extending `r16_a4` Theorem 1.1 from $\mathrm{RHC}$ to $\mathrm{GHC}$.) $\square$

### 2.3 Reverse-Math Separation: Uniform Coniveau-Rank Extraction on Computable-Period Families Reverses to $\mathrm{ACA}_0$ (`PROVED / VERIFIED BY SYMPY`)

**Theorem 2.3 (Exact $\mathrm{ACA}_0$-Equivalence of Uniform Coniveau-Rank Extraction on Computable-Period Families) `[PROVED / VERIFIED BY SYMPY]`:**  
*Over $\mathrm{RCA}_0$, the following are equivalent:*
1. $\mathrm{ACA}_0$;
2. *(Uniform Coniveau-Rank Extraction for Computable-Period Abelian Surfaces):* For every computable sequence $\{A_e\}_{e \in \mathbb{N}}$ of complex abelian surfaces given by computable period matrices $\Omega_e \in M_{2 \times 4}(\mathbb{C})$, there exists a function $f: \mathbb{N} \to \mathbb{N}$ such that $f(e) = \dim_{\mathbb{Q}} N^1 H^2(A_e, \mathbb{Q})$ for all $e \in \mathbb{N}$.

*Proof:*
- **($\mathrm{ACA}_0 \implies (2)$):** For any complex abelian surface $A_e$, Lefschetz $(1,1)$ gives $N^1 H^2(A_e, \mathbb{Q}) = \mathrm{NS}(A_e)_{\mathbb{Q}} = H^2(A_e, \mathbb{Q}) \cap H^{1,1}(A_e)$. Testing whether $r$ rational vectors in $\mathbb{Q}^6$ are linearly independent and orthogonal to the computable $(2,0)$-form $\omega_e \in H^{2,0}(A_e)$ is $\Pi^0_1$, so $\dim_{\mathbb{Q}} N^1 H^2(A_e, \mathbb{Q}) \ge r$ is $\Sigma^0_2$ (in fact $\Pi^0_1$-reducible to a finite-rank nullspace of a computable $2 \times 6$ real matrix, hence computable in $0'$). Thus $\mathrm{ACA}_0$ proves the existence of $f$.
- (**$(2) \implies \mathrm{ACA}_0$**, `VERIFIED BY SYMPY`): Let $\lambda := \sum_{k=1}^\infty 10^{-k!}$ be Liouville's computable transcendental real constant. For each $e \in \mathbb{N}$, define the computable upper-half-plane period $\tau_e \in \mathbb{H}$ by
  $$\tau_e \;=\; \begin{cases} i + 2^{-s_e}\lambda & \text{if } \Phi_e(e) \text{ halts at stage } s_e, \\ i & \text{if } \Phi_e(e)\uparrow, \end{cases}$$
  and set $A_e := E_i \times E_{\tau_e}$. In $H^2(A_e, \mathbb{Q}) = \mathbb{Q}[E_i \times \{0\}] \oplus \mathbb{Q}[\{0\} \times E_{\tau_e}] \oplus (H^1(E_i,\mathbb{Q}) \otimes H^1(E_{\tau_e},\mathbb{Q}))$, the two trivial factors always contribute dim $2$ to $N^1 H^2(A_e, \mathbb{Q})$, while a mixed rational class $(c_1, c_2, c_3, c_4) \in \mathbb{Q}^4$ lies in $H^{1,1}(A_e)$ iff $c_4 + c_1 i\tau_e - c_2 i - c_3 \tau_e = 0$:
  - If $e \notin 0'$ ($\tau_e = i$): $(c_4 - c_1) - (c_2 + c_3)i = 0 \implies c_4 = c_1,\; c_3 = -c_2$ ($2$-dimensional, $\mathrm{End}^0(E_i) = \mathbb{Q}(i)$), so **$\dim_{\mathbb{Q}} N^1 H^2(A_e, \mathbb{Q}) = 4$**.
  - If $e \in 0'$ ($\tau_e = i + \varepsilon$, $\varepsilon = 2^{-s_e}\lambda$ real transcendental): $(c_4 - c_1 - c_3\varepsilon) + (-c_2 - c_3 + c_1\varepsilon)i = 0$ forces $c_1 = c_2 = c_3 = c_4 = 0$ (as $1, \varepsilon$ are $\mathbb{Q}$-linearly independent, equivalently $\tau_e \notin \mathbb{Q}(i) \implies \mathrm{Hom}(E_i, E_{\tau_e}) = 0$), so **$\dim_{\mathbb{Q}} N^1 H^2(A_e, \mathbb{Q}) = 2$**.

  Hence $e \in 0' \iff f(e) = 2$, so $f$ computes the halting set $0'$, which over $\mathrm{RCA}_0$ is equivalent to $\mathrm{ACA}_0$. $\square$

---

## 3. Summary Table

| Result | Tag | Exact Mathematical Statement |
| :--- | :---: | :--- |
| Universal Rank-Drop & Galois–Slope Rank Certificate (Lem 1.0, Thm 1.1) | `PROVED / VERIFIED BY SYMPY` | Every proper irred. $H \subsetneq \mathrm{SL}_{2n}$ (minuscule or not) has $\mathrm{rk}(H) \le n$; $2$-transitive + ordinary $(n,n)$ slopes certifies $\mathrm{rk}(T_{\mathfrak{p}}) = 2n$ in $\mathrm{GSU}(n,n)$ |
| Explicit Weil Sixfold ($n=3, p=7$) & Eightfold ($n=4, p=5$) MTC Certificates | `PROVED / VERIFIED BY SYMPY` | Sturm + Dedekind ($S_6, S_8$) + ordinary slopes certify $\mathrm{rk}(T_7)=6$ (kills $\mathrm{SO}_6, \mathrm{SL}_2\times\mathrm{SL}_3$) and $\mathrm{rk}(T_5)=8 \ge 7$ (kills all 5 fake groups in $A_7$) |
| Complexity of Explicit Weil-$2n$-Fold MTC Certification (Thm 1.3) | `PROVED` | $\Sigma^0_1$ in general (single good prime with $\mathrm{rk}(T_{\mathfrak{p}}) \ge n+2$ in $\mathrm{GSU}$, $\ge n+3$ in $\mathrm{GU}$); $\Delta^0_1$ on the Zariski-dense / density-$1$ maximal-torus locus |
| Quantifier Placement of $\mathrm{GHC}_{\overline{\mathbb{Q}}}$ (Thm 2.1) | `PROVED` | $\mathrm{SubHS}_{\ge c} \in \Pi^0_1$, $\mathrm{GeomSupp}_c \in \Sigma^0_1 \implies \mathrm{GHC}_{\overline{\mathbb{Q}}} \in \mathbf{\Pi^0_2}$ (Shoenfield-absolute, identical to $\mathrm{RHC}_{\overline{\mathbb{Q}}}$) |
| Post–GHC Dichotomy & Degree Bound $B_{\mathrm{GHC}}$ (Thm 2.2) | `PROVED` | $\Delta^0_1$ collapse on promised sub-HS & all abelian varieties (André 1996); $\Sigma^0_1$ ceiling for arbitrary single $\alpha$; $\mathrm{WKL}_0 \vdash \mathrm{GHC}_{\overline{\mathbb{Q}}} \implies B_{\mathrm{GHC}}$ primitive recursive |
| Uniform Coniveau-Rank Extraction on Computable-Period Families (Thm 2.3) | `PROVED / VERIFIED BY SYMPY` | $A_e = E_i \times E_{\tau_e}$ ($\dim N^1 H^2 = 4$ iff $e \notin 0'$, $2$ iff $e \in 0'$) reverses uniform coniveau-rank extraction over $\mathrm{RCA}_0$ to **$\mathrm{ACA}_0$** |
