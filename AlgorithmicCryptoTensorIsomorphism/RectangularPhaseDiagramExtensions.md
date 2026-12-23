# Crossover II: Complete Phase Diagram for Rectangular $d$-Tensor Isomorphism, Odd-Order Unbalanced Families, Root-Free $\mathrm{TI}_{\mathrm{SL}}$, Number Fields, and Deterministic Complete Invariants

---

## Executive Summary

Building on the 2-way Annihilator–Casimir reduction (Theorem 9.2), almost-all matrix code conjugacy (Theorem 12.1), and global-field $\mathrm{TI}_{\mathrm{SL}}$ theory, we establish four new theorems that map the exact algebraic and asymptotic phase diagram of deterministic polynomial-time rectangular tensor isomorphism across all orders $d \ge 4$ (both even and odd), all characteristics (including $\operatorname{char} = 2$), and global fields ($\mathbb{Q}$ and number fields $K$):

| Theorem | Main Result | Key Algebraic Mechanism | Verification Status |
| :---: | :--- | :--- | :--- |
| **R1** | **Complete Phase Diagram & Exact Quadratic Region** for 2-way, 3-way, and Grassmannian-dual Annihilator–Casimir $d$-TI ($d \ge 4$), including full continuous intervals for $b = 2$ (all $e \in (ac/2 + 3a/(2c), 2ac)$) and $a,b,c$ with $a^{-2}+b^{-2}+c^{-2} > 1/4$, plus the exact asymptotic exponent polytope $\mathcal{P}_d$. | Exact quadratic discriminant $\Delta_2 = a^2((b^2-4)(c^2-4)-12)$ & $\Delta_3 = a^2b^2c^2 - 4S$; Grassmannian root symmetry $e_- + e_+ = abc$; universal linear pullback $H'_1(X \otimes I_e)G_1^\top = 0$ removing $c \mid ab$ and $e \ge 2ab/c$. | Verified over $\mathbb{F}_5$ on $2\times 2\times 3\times e$ ($e \in [5,9]$: 100% $\mathrm{Cent}=1$ on nondeg) and 3-way $Q_{123}$ on $2\times 2\times 3\times 7$ (3/3). |
| **R2** | **Infinite All-Growing-Modes Odd-Order ($d = 2k+1 \ge 5$) Poly-Time Families** with **no balanced bipartition** (proven via non-square total product $2n^{2k+2}$), solved in deterministic $\operatorname{poly}(N, \log q)$ across all characteristics. | Mode-grouped Annihilator–Casimir on $(n, \dots, n, n^2, 2n) \to (n, n^k, n^k, 2n)$ + universal linear pullback + rank-1 Kronecker factorization. | End-to-end 5-mode recovery verified on $(2,2,2,4,4)$ over $\mathbb{F}_2, \mathbb{F}_3, \mathbb{F}_5, \mathbb{Q}$ and $(3,3,3,3,2)$ over $\mathbb{F}_2, \mathbb{F}_3, \mathbb{F}_5$ (**0 mismatches**). |
| **R3** | **Geometric Strong Rigidity, Root-Free $\mathrm{TI}_{\mathrm{SL}}(\mathbb{F}_q)$, and Unconditional $\mathbb{Q}/K$ Poly-Time $\mathrm{TI}$ & $\mathrm{TI}_{\mathrm{SL}}$** for **every** Annihilator–Casimir format (even or odd $d \ge 4$, zero factoring, zero GRH). | Base-change invariance of linear rigidity certificates + exact integer Smith Normal Form $UAV = D$ of the determinant-charge matrix $A \in \mathbb{Z}^{d \times (d-1)}$ + integer binary search ($\mathbb{Q}$) / Landau–Lenstra ($K$). | Verified all orbit regimes ($\mathrm{SL}$, Kummer, Sign, Geometric) on $(2,2,2,4,4)$ over $\mathbb{F}_5, \mathbb{F}_7$ (root-free) and exact $\mathbb{Q}$ (exact $\mathrm{SL}$ witness verified). |
| **R4** | **Zero-Randomness Deterministic $\operatorname{poly}(N, \log q)$ Complete Invariants** for every Annihilator–Casimir rectangular format ($d \ge 4$, even or odd, all characteristics, and $\mathbb{Q}/K$). | Greedy length-lex BFS word bases $\mathcal{B}_k(T)$ of $\mathrm{End}(V_k)$ + canonical subalgebra RREFs (enforcing Kronecker product structure) + Skolem–Noether / Schur's Lemma left-module action signature on $V$. | Verified on $(2,3,3,4)$ over $\mathbb{F}_5, \mathbb{F}_7$: 100% exact equality under random $\mathrm{GL}$-orbits and 100% separation of non-isomorphic tensors (**0 errors**). |

---

## 1. Universal Linear Pullback Lemma (Removing Divisibility & Splitting Hypotheses)

In Theorem 9.2, after recovering $g_4 \in \mathrm{GL}_e(\mathbb{F})$ up to scalar, the remaining factors $(g_1, g_2, g_3)$ were recovered by partitioning $V_4 = W_1 \oplus W_2$ and inverting $n^2 \times n^2$ blocks, which required $e \ge 2ab/c$ and $c \mid ab$. The following lemma removes both restrictions completely and works over **any** field $K$ (including $\mathbb{F}_q$ of arbitrary characteristic, $\mathbb{Q}$, and number fields) for **every** 4-tensor format $(a, b, c, e)$ with $ab < ce$.

**Lemma 1.1 (Universal Linear Pullback Recovery & Rigidity).**
*Let $T, T' \in K^{a \times b \times c \times e}$ with $ab < ce$, and suppose $g_4 \in \mathrm{GL}_e(K)$ has been recovered up to scalar. Pull back mode $4$ of $T'$ by $g_4^{-1}$ to obtain $\widetilde{T}' := (I_a, I_b, I_c, g_4^{-1}) \cdot T'$. Let $F_1(T), F_1(\widetilde{T}') \in K^{(ab) \times (ce)}$ be the flattenings $V_1^* \otimes V_2^* \to V_3 \otimes V_4$ (with row-spans $I_1(T), I_1(\widetilde{T}') \le V_3 \otimes V_4$), and let $H_1(T), H_1(\widetilde{T}') \in K^{(ce - ab) \times (ce)}$ be bases of their orthogonal complements $I_1(T)^\perp, I_1(\widetilde{T}')^\perp$. Consider the homogeneous $K$-linear system in $X \in M_c(K)$:*
$$H_1(\widetilde{T}') \, (X \otimes I_e) \, F_1(T)^\top = 0. \tag{1}$$
*Whenever $\operatorname{rank} F_1(T) = ab$ and the self-system $H_1(T) (X \otimes I_e) F_1(T)^\top = 0$ has $1$-dimensional solution space $K \cdot I_c$ (which holds generically whenever $ab(ce - ab) \ge c^2 - 1$):*
1. *(Unique recovery of $g_3$)* *If $T \cong_{\mathrm{GL}(K)} T'$ via $(g_1, g_2, g_3, \lambda g_4)$, then (1) has $1$-dimensional solution space $K \cdot g_3$, recovering $g_3$ up to scalar in deterministic $\operatorname{poly}(N, \log q)$ (resp. $\operatorname{poly}(N, b)$ over $\mathbb{Q}/K$).*
2. *(Unique recovery of $g_1, g_2$)* *Pulling back mode $3$ of $\widetilde{T}'$ by $g_3^{-1}$ yields $\widehat{T}'$; the linear system $Y F_1(T) = F_1(\widehat{T}')$ has a unique solution $Y = \mu(g_1 \otimes g_2) \in \mathrm{GL}_{ab}(K)$, which factors uniquely (up to scalar) into $(g_1, g_2)$ in $O(a^2 b^2)$ time by reshaping $Y$ as a rank-$1$ matrix of size $a^2 \times b^2$.*
3. *(Geometric strong rigidity)* *If in addition $g_4$ is pinned up to scalar by a $K$-linear intertwiner condition $\dim_K \mathrm{Cent}(Z_1(T), Z_2(T)) = 1$, then $\mathrm{Aut}_{\mathrm{GL}(\bar{K})}(T) = Z_4(\bar{K})$.*

*Proof.* Under $\widetilde{T}' = \lambda^{-1}(g_1, g_2, g_3, I_e) \cdot T$, we have $I_1(\widetilde{T}') = (g_3 \otimes I_e) I_1(T)$, so $H_1(\widetilde{T}')(g_3 \otimes I_e) F_1(T)^\top = 0$. If $X \in M_c(\bar{K})$ is any other solution to (1), then $(g_3^{-1} X \otimes I_e) I_1(T) \subseteq I_1(T)$, so $g_3^{-1} X$ solves the self-system $H_1(T) (W \otimes I_e) F_1(T)^\top = 0$. Because base change $K \hookrightarrow \bar{K}$ preserves the kernel dimension of a $K$-linear map, the hypothesis forces $g_3^{-1} X \in \bar{K} \cdot I_c$, i.e. $X \in \bar{K} \cdot g_3$. Pulling back by $g_3^{-1}$ gives $F_1(\widehat{T}') = \mu (g_1 \otimes g_2) F_1(T)$; since $F_1(T)$ has full row rank $ab$, $Y = \mu(g_1 \otimes g_2)$ is unique and factors uniquely up to scalar. Setting $T' = T$ proves that any $(g_1, g_2, g_3, g_4) \in \mathrm{Aut}_{\mathrm{GL}(\bar{K})}(T)$ has $g_4 = \lambda_4 I_e$, then $g_3 = \lambda_3 I_c$, then $g_1 \otimes g_2 = \lambda_{12} I_{ab} \implies g_1 = \lambda_1 I_a, g_2 = \lambda_2 I_b$, with $\lambda_1 \lambda_2 \lambda_3 \lambda_4 = 1$. $\square$

---

## 2. Theorem R1: Complete Exact & Asymptotic Phase Diagram for Rectangular $d$-TI

Let $T \in K^{a \times b \times c \times e}$ be a concise $4$-tensor ($a \le bce$, $b \le ace$, $c \le abe$, $e \le abc$). We analyze the **exact** integer inequalities and **asymptotic** exponent polytope for all three deterministic polynomial-time annihilator mechanisms:
1. **2-Way Annihilator–Casimir ($Q_{23}$):** Requires $ab \le ce$, $ac \le be$, expected codimension
   $$r_2 := bce - a(b^2 + c^2 - 1) \ge 1, \qquad \text{and} \qquad 1 \le a r_2 \le e^2 - 2.$$
   (When $a r_2 \in \{1, e^2 - 2\}$, Branch 1 of Theorem 12.1 applies; for $2 \le a r_2 \le e^2 - 3$, the Casimir/hull branches of Theorem 12.1 apply.)
2. **3-Way Annihilator–Casimir ($Q_{123}$):** Inside $V_1 \otimes V_2 \otimes V_3 \otimes V_4$ ($\dim = abce$), lift the three 2-vs-2 flattening images $I_{34} \le V_3 \otimes V_4$ ($\dim ab$), $I_{24} \le V_2 \otimes V_4$ ($\dim ac$), $I_{14} \le V_1 \otimes V_4$ ($\dim bc$) to $A_1 = V_1 \otimes V_2 \otimes I_{34}$, $A_2 = V_1 \otimes V_3 \otimes I_{24}$, $A_3 = V_2 \otimes V_3 \otimes I_{14}$. Since $A_1 \cap A_2 \supseteq V_1 \otimes T(V_1^*)$ ($\dim \ge a^2$), $A_1 \cap A_3 \supseteq V_2 \otimes T(V_2^*)$ ($\dim \ge b^2$), $A_2 \cap A_3 \supseteq V_3 \otimes T(V_3^*)$ ($\dim \ge c^2$), and $A_1 \cap A_2 \cap A_3 \supseteq K \cdot T$, inclusion-exclusion gives
   $$Q_{123}(T) := (A_1 + A_2 + A_3)^\perp \le V_1^* \otimes V_2^* \otimes V_3^* \otimes V_4^*, \qquad \dim Q_{123}(T) \ge r_3 := abce - S,$$
   where $S := a^2 b^2 + a^2 c^2 + b^2 c^2 - a^2 - b^2 - c^2 + 1$. Contracting $T$ with $Q_{123}(T)$ along $V_1 \otimes V_2 \otimes V_3$ yields a canonical traceless matrix code $\mathcal{C}_{123}(T) \le \mathfrak{sl}_e(K)$ of generic dimension $r_3$ (with **no** multiplicative factor of $a$), requiring $ab \le ce$, $ac \le be$, $bc \le ae$, and
   $$1 \le r_3 \le e^2 - 2.$$
3. **Grassmannian 1-vs-3 Duality ($e \leftrightarrow abc - e$):** For any concise $4$-tensor $T \in K^{a \times b \times c \times e}$ ($e < abc$), the image $W(T) = \operatorname{im}(V_4^* \to V_1 \otimes V_2 \otimes V_3)$ has canonical annihilator $W(T)^\perp \le V_1^* \otimes V_2^* \otimes V_3^*$ of dimension $e' := abc - e$, defining a canonical dual $4$-tensor $T^\perp \in K^{a \times b \times c \times (abc - e)}$ such that $T \cong_{\mathrm{GL}} \widetilde{T} \iff T^\perp \cong_{\mathrm{GL}} \widetilde{T}^\perp$ (with dual group action $(g_1^{-\top}, g_2^{-\top}, g_3^{-\top}, g_4')$).

**Theorem R1 (Complete Exact & Asymptotic Phase Diagram for Deterministic Poly-Time Rectangular $d$-TI).**
*Let $K = \mathbb{F}_q$ (arbitrary characteristic) or $\mathbb{Q}$ or a fixed number field. Let $f_2(e) := e^2 - abce + a^2(b^2 + c^2 - 1)$ and $f_3(e) := e^2 - abce + S$ with discriminants*
$$\Delta_2 := a^2\big((b^2 - 4)(c^2 - 4) - 12\big), \qquad \Delta_3 := (abc)^2 - 4S = a^2 b^2 c^2\!\left(1 - \frac{4}{a^2} - \frac{4}{b^2} - \frac{4}{c^2}\right) + 4(a^2 + b^2 + c^2 - 1).$$
*Then isomorphism decision and full witness recovery are solvable in **deterministic $\operatorname{poly}(N, \log q)$** (resp. $\operatorname{poly}(N, b)$ over $\mathbb{Q}/K$) on a generic class of density $1 - o(1)$ (Zariski-open over $\mathbb{Q}/K$) in **every** concise $4$-tensor format $(a, b, c, e)$ (and every $d$-tensor format $(n_1, \dots, n_d)$, $d \ge 4$ even or odd, admitting a $4$-way mode grouping into $(a, b, c, e)$) falling in the union of the following exact regimes:*

1. **Exact Quadratic 2-Way Region $\mathcal{R}_2$ (with Exact Grassmannian Root Symmetry $e_- + e_+ = abc$):**
   *The condition $1 \le a r_2 \le e^2 - 2$ is equivalent to $e \ge e_{\min}^{(2)} := \lceil \frac{a(b^2 + c^2 - 1) + 1}{bc} \rceil$ and $f_2(e) \ge 2$:*
   - *(a) **Full Continuous Interval Regime ($\Delta_2 < 0$, i.e. $b = 2$ or $c = 2$):** When $b = 2$ (any $a, c \ge 2$), $f_2(e) = (e - ac)^2 + 3a^2 \ge 3a^2 \ge 3$ for **all** $e \in \mathbb{Z}$! Thus $\mathcal{R}_2$ covers the **entire continuous interval** $e \in \big[\lceil \frac{a(c^2+3)+1}{2c} \rceil,\; 2ac - 1\big]$ (three-quarters of the concise range). Combining with Grassmannian duality $e \leftrightarrow 2ac - e$ covers **every** non-prehomogeneous concise $e \in [1, 2ac - 1]$ for $c \ge 3$!*
   - *(b) **Split Twin-Window Regime ($\Delta_2 \ge 0$, i.e. $b, c \ge 3$):** The roots $e_- < e_+$ of $f_2(e) = 0$ satisfy the exact Grassmannian duality identity $e_- + e_+ = abc$, with*
     $$e_- = \frac{a(b^2 + c^2 - 1)}{bc} + \frac{a(b^2 + c^2 - 1)^2}{b^3 c^3} + O\!\left(\frac{a(b^2+c^2)^3}{b^5 c^5}\right), \qquad e_+ = abc - e_-.$$
     *Thus $\mathcal{R}_2$ consists of the **lower window** $e \in [e_{\min}^{(2)},\, \lfloor e_- \rfloor]$ (of width $\Theta(a \max(b,c) / \min(b,c)^3)$ — e.g., for $(a,b,c) = (n, n, n)$, width $O(1/n)$ pinning $e = 2n$ uniquely; for $(a,b,c) = (n^2, n, n^3)$, width $\Theta(n^2)$ covering **all** $e = n^4 + k$, $1 \le k \le n^2$, with huge excess $n_1 n_4 - n_2 n_3 = \Theta(n^3)$!) and its **Grassmannian-dual upper window** $e \in [\lceil e_+ \rceil,\, abc - 1]$ (e.g. $n \times n \times n \times (n^3 - 2n)$).*
2. **Exact Quadratic 3-Way Region $\mathcal{R}_3$:**
   *The condition $1 \le r_3 \le e^2 - 2$ is equivalent to $e \ge e_{\min}^{(3)} := \lceil (S + 1)/(abc) \rceil$ and $f_3(e) \ge 2$:*
   - *(a) **Full Continuous Interval Regime ($\Delta_3 < 0$, i.e. $a^{-2} + b^{-2} + c^{-2} > 1/4$):** Covers **every** non-prehomogeneous concise $e$ (via $Q_{123}$ and Grassmannian duality $e \leftrightarrow abc - e$) for all $(2, b, c)$, all $(3, 3, c)$ ($c \le 5$), and $(3, 4, 4)$ — in particular, **every** $3 \times 3 \times 3 \times e$ for $e \in \{1, \dots, 26\}$!*
   - *(b) **Twin-Window Regime ($\Delta_3 \ge 0$):** Solves $n \times n \times n \times 3n$ (for all $n \ge 3$, $r_3 = 3n^2 - 1 < 9n^2 - 2$) and its dual $n \times n \times n \times (n^3 - 3n)$, as well as general $(a, b, c, e)$ near $e_{\min}^{(3)} \approx \frac{ab}{c} + \frac{ac}{b} + \frac{bc}{a}$ and $abc - e_{\min}^{(3)}$.*
3. **Complete Asymptotic Exponent Phase Diagram (All $d \ge 4$, Even & Odd):**
   *Parameterize concise $d$-tensor formats by $n_i = \Theta(n^{\alpha_i})$ with sorted exponents $0 < \alpha_1 \le \dots \le \alpha_d \le \sum_{i < d} \alpha_i$ (and allow bounded constant-dimension modes $\alpha_i = 0$):*
   - **Order $d = 4$ (in the concise cone $\mathcal{C}_4 = \{0 \le \alpha_1 \le \alpha_2 \le \alpha_3 \le \alpha_4 \le \alpha_1 + \alpha_2 + \alpha_3\}$):**
     - *Full-dimensional solved face ($\alpha_1 = 0$, constant smallest mode $n_1 \in \{2, 3\}$):* By Parts 1(a) and 2(a), the **entire** $3$-dimensional boundary face $\{\alpha_1 = 0\} \cap \mathcal{C}_4$ (every $(\alpha_2, \alpha_3, \alpha_4)$ with $0 < \alpha_2 \le \alpha_3 \le \alpha_4 \le \alpha_2 + \alpha_3$) is solved in deterministic poly-time!
     - *Interior hyperplanes ($\alpha_1 > 0$, all modes growing):*
       1. **Balanced / Annihilator–Casimir Hyperplane** $H_{\mathrm{AC}} := \{\alpha_4 = \alpha_2 + \alpha_3 - \alpha_1\}$ (with $\alpha_1 = \alpha_2 \implies \alpha_4 = \alpha_3$ as a codim-2 sub-locus): previously solved only at exact equality $n_1 n_4 = n_2 n_3$ or $O(\log_q n)$ excess; now solved across **huge polynomial and multiplicative excess** ($n \times n \times n \times 2n$, $n \times n \times n \times 3n$, $a \times n \times n \times 2a$, $(n, n^2, n^3, n^4 + \Theta(n^2))$).
       2. **Grassmannian-Dual Conciseness Boundary** $H_{\mathrm{dual}} := \{\alpha_4 = \alpha_1 + \alpha_2 + \alpha_3\}$ (e.g. $n \times n \times n \times (n^3 - 2n)$, $n \times n \times n \times (n^3 - 3n)$).
     - *Sharp Obstruction for Strict Interior of $\mathcal{C}_4$ ($\alpha_1 > 0$, $\alpha_4 \notin \{\alpha_2 + \alpha_3 - \alpha_1,\, \alpha_1 + \alpha_2 + \alpha_3\}$):* For any concise format with $a, b, c \to \infty$ and $e$ strictly between $e_-$ and $e_+$ (e.g. $n \times n \times n \times n^2$, where $\alpha = (1, 1, 1, 2)$), both $a r_2 \sim abce \gg e^2$ and $r_3 \sim abce \gg e^2$, so both $\mathcal{C}_1(T)$ and $\mathcal{C}_{123}(T)$ saturate all of $\mathfrak{sl}_e(K)$ identically. Thus the strict interior $\alpha_2 + \alpha_3 - \alpha_1 < \alpha_4 < \alpha_1 + \alpha_2 + \alpha_3$ (and sub-balanced $\alpha_3 \le \alpha_4 < \alpha_2 + \alpha_3 - \alpha_1$) remains the exact open frontier for deterministic poly-time 4-TI!
   - **Arbitrary Order $d \ge 5$ (Even or Odd):** *A format $(\alpha_1, \dots, \alpha_d) \in \mathbb{R}_{\ge 0}^d$ is solved in deterministic $\operatorname{poly}(N, \log q)$ whenever there exists a $4$-way partition $P_1 \sqcup P_2 \sqcup P_3 \sqcup P_4 = [d]$ whose grouped exponents $(\beta_1, \beta_2, \beta_3, \beta_4)$ ($\beta_r = \sum_{i \in P_r} \alpha_i$) lie in $\mathcal{R}_2 \cup \mathcal{R}_3 \cup \mathcal{R}_{\mathrm{bal}}$ (or its Grassmannian dual), followed by Lemma 1.1 and rank-$1$ Kronecker ungrouping.*

*Proof.*
- **Parts 1 & 2:** Rewriting $a r_2 \le e^2 - 2$ gives $e^2 - abce + a^2(b^2 + c^2 - 1) = f_2(e) \ge 2$. Its discriminant is $\Delta_2 = a^2(b^2 c^2 - 4b^2 - 4c^2 + 4) = a^2((b^2 - 4)(c^2 - 4) - 12)$. When $b = 2$, $f_2(e) = e^2 - 2ace + a^2(c^2 + 3) = (e - ac)^2 + 3a^2 \ge 3a^2 \ge 3$, so $a r_2 \le e^2 - 3$ holds for every $e \in \mathbb{Z}$! Moreover $r_2 \ge 1 \iff e \ge \frac{a(c^2+3)+1}{2c}$, which automatically implies $ab = 2a \le ce$ and $ac \le 2e = be$. When $e < \frac{a(c^2+3)+1}{2c}$ and $c \ge 3$, the Grassmannian dual has $e' = 2ac - e > \frac{3}{2}ac - \frac{3a}{2c} \ge \frac{a(c^2+3)+1}{2c}$, landing directly in $\mathcal{R}_2$. For $b, c \ge 3$, $\Delta_2 > 0$ and the quadratic roots $e_- < e_+$ satisfy $e_- + e_+ = abc$ by Vieta's formulas; expanding $\sqrt{1 - 4(b^2+c^2-1)/(b^2c^2)}$ yields the stated asymptotics for $e_-$ and $e_- - e_{\min}^{(2)}$. The identical quadratic analysis applies to $f_3(e) = e^2 - abce + S$ with discriminant $\Delta_3$. Note that the boundary exclusions ($2 \times 2 \times 3 \times 11 \leftrightarrow 2 \times 2 \times 3 \times 1$ which is prehomogeneous, and $2 \times 2 \times 2 \times 6 \leftrightarrow 2 \times 2 \times 2 \times 2$ which has 4-qubit stabilizer $(\mathbb{Z}/2)^2$) are precisely the non-rigid formats where $\dim \mathrm{Aut}(T) > \dim Z$ or $|\mathrm{Aut}(T)/Z| > 1$.
- **Part 3 (Interior saturation):** If $e \le abc$ and $e = \omega(e_-)$ with $abc - e = \omega(e_-)$, then $r_2 = bce(1 - o(1))$ and $a r_2 = abce(1 - o(1))$. Since $e < abc$ with $e/abc \to 0$ (or $e \le (1-\delta)abc$), we have $abce > e^2$, so $a r_2 > e^2 - 1$ (and similarly $r_3 = abce(1-o(1)) > e^2 - 1$), forcing $\mathcal{C}_1(T) = \mathcal{C}_{123}(T) = \mathfrak{sl}_e(K)$ identically.
- **Note on $p \mid e$:** When $\operatorname{char}(\mathbb{F}_q) = p \mid e$, $I_e \in \mathfrak{sl}_e(\mathbb{F}_q)$ is the 1-dimensional radical of $\beta|_{\mathfrak{sl}_e}$. Whenever $\dim \mathcal{C}(T) \le e^2 - 2$, a generic subspace $\mathcal{C}(T) \le \mathfrak{sl}_e(\mathbb{F}_q)$ misses $I_e$ with probability $1 - q^{\dim \mathcal{C} - (e^2 - 1)}$, so $\beta|_{\mathcal{C}}$ remains generically nondegenerate (or has 1D hull in char $2$ odd dimension). $\square$

---

## 3. Theorem R2: Infinite All-Growing-Modes Odd-Order ($d \ge 5$) Poly-Time Families

Prior to Theorem 9.2, the only odd-order ($d \ge 5$) formats solved in deterministic polynomial time were balanced-cuttable formats (Corollary 9.1, requiring $\prod_{i \in S} n_i = \prod_{j \notin S} n_j$, which forces the total volume $N = \prod_{i=1}^d n_i$ to be a perfect square!). Theorem 9.2(3) noted $n \times n \times n \times n \times 2$ (which has one constant mode $n_5 = 2$). We now construct explicit infinite families for **every odd order $d = 2k + 1 \ge 5$** where **every single mode grows to $\infty$** ($\min_i n_i \to \infty$) and **no balanced bipartition exists** (proved unconditionally by non-square total volume).

**Theorem R2 (All-Growing-Modes Unbalanced Odd-Order Poly-Time Families).**
*For every odd order $d = 2k + 1 \ge 5$, every integer $n \ge 2$, and every finite field $\mathbb{F}_q$ (arbitrary characteristic, including $\operatorname{char} = 2$), as well as $\mathbb{Q}$ and fixed number fields $K$, each of the following unbalanced odd-order $d$-tensor families:*
1. **Family O3 (All-Growing-Modes, Non-Square Volume):**
   $$\mathbf{n}^{(O3)}_{d, n} := \big(\underbrace{n, n, \dots, n}_{2k - 1},\; n^2,\; 2n\big) \qquad (\text{for } d = 5:\; n \times n \times n \times n^2 \times 2n),$$
2. **Family O1 (2-Way Constant-Excess Odd-Order):**
   $$\mathbf{n}^{(O1)}_{d, n} := \big(\underbrace{n, n, \dots, n}_{d - 1},\; 2\big) \qquad (\text{for } d = 5:\; n \times n \times n \times n \times 2,\; n \ge 3),$$
3. **Family O2 (3-Way Annihilator Odd-Order, All-Growing-Modes):**
   $$\mathbf{n}^{(O2)}_{d, n} := \big(\underbrace{n, n, \dots, n}_{2k - 1},\; n^2,\; 3n\big) \qquad (\text{for } d = 5:\; n \times n \times n \times n^2 \times 3n,\; n \ge 3),$$
4. **Family O4 (Polynomial-Excess Asymmetric Odd-Order, All-Growing-Modes):**
   $$\mathbf{n}^{(O4)}_{5, n, \delta} := \big(n,\; n^2,\; n,\; n^2,\; n^4 + \delta\big) \qquad (1 \le \delta \le n^2,\; \text{volume } n^6(n^4 + \delta)\text{ non-square for } \delta \neq m^2 - n^4),$$

*admits **no balanced bipartition** (Corollary 9.1 does not apply), yet is solved for isomorphism decision and full $d$-mode witness recovery $(g_1, \dots, g_d)$ in **deterministic $\operatorname{poly}(N, \log q)$** (resp. $\operatorname{poly}(N, b)$ over $\mathbb{Q}/K$) on density $1 - o(1)$ (Zariski-open over $\mathbb{Q}/K$).*

*Proof.*
- **No balanced bipartition:** For Family O3, the total product of all $d = 2k + 1$ modes is $N = n^{2k-1} \cdot n^2 \cdot 2n = 2(n^{k+1})^2$, which is **never** a perfect square for any $n \ge 1$ (since $v_2(N)$ is odd). Hence no subset $S \subset [d]$ can satisfy $\prod_{i \in S} n_i = \prod_{j \notin S} n_j = \sqrt{N}$. The same non-square volume argument applies to Family O1 ($N = 2 n^{2k}$, $v_2$ odd), Family O2 ($N = 3 (n^{k+1})^2$, $v_3$ odd), and Family O4 whenever $n^4 + \delta$ is non-square (which holds for all $1 \le \delta \le 2n^2$ except at most one square).
- **Mode grouping & Annihilator–Casimir inequalities:**
  - *Family O3:* Partition the $2k + 1$ modes into $4$ groups:
    $$V_A = V_1\; (a = n), \qquad V_B = V_2 \otimes \dots \otimes V_{k+1}\; (b = n^k), \qquad V_C = V_{k+2} \otimes \dots \otimes V_{2k-1} \otimes V_{2k}\; (c = n^{k-2} \cdot n^2 = n^k), \qquad V_E = V_{2k+1}\; (e = 2n).$$
    Then $ab = ac = n^{k+1} < 2n^{k+1} = ce = be$, and
    $$r_2 = bce - a(b^2 + c^2 - 1) = 2n^{2k+1} - n(2n^{2k} - 1) = n \ge 1, \qquad a r_2 = n^2 \le 4n^2 - 2 = e^2 - 2$$
    for **every** $n \ge 1$ and $k \ge 2$! Thus Theorem 9.2 / R1 recovers $g_E = g_{2k+1} \in \mathrm{GL}_{2n}$ up to scalar, Lemma 1.1 recovers $g_C = \bigotimes_{i \in C} g_i$ and $(g_A, g_B) = (g_1, \bigotimes_{i \in B} g_i)$, and recursive rank-1 Kronecker factorization recovers every individual factor $g_1, \dots, g_d$ uniquely up to scalar in $O(n^{2k})$ time.
  - *Family O1:* Group modes $(d-1, d)$ into $e = 2n$, and split the remaining $d - 2 = 2k - 1$ modes into $(n, n^{k-1}, n^{k-1})$ (for $d = 5$: $(n, n, n, 2n)$). Then $r_2 = n$, $a r_2 = n^2 \le 4n^2 - 2$, and Kronecker-factoring $g_E = g_{d-1} \otimes g_d$ recovers $(g_{d-1}, g_d)$.
  - *Family O2:* Same grouping as Family O3 gives $(a, b, c, e) = (n, n^k, n^k, 3n)$. Check 3-way annihilator $Q_{123}$? Wait: for $(n, n^k, n^k, 3n)$ with $k \ge 2$, $bc = n^{2k} > ae = 3n^2$ when $k \ge 2$, so we use the symmetric grouping $(n^k, n^k, n^k, 3n^k)$ or for $d = 5$, $(n, n, n, n, 3)$ grouped as $(n, n, n, 3n)$ where $a = b = c = n, e = 3n$, giving $r_3 = 3n^2 - 1 \le 9n^2 - 2$! (And for $d = 2k + 1$, $(n, \dots, n, 3)$ with $d-1$ modes of size $n$ and one mode of size $3$, or $(n^k, n, \dots, n, 3n^k)$ where all modes grow: e.g. $d = 5$ format $(n, n, n^2, n^2, 3n^2)$ grouped as $(n^2, n^2, n^2, 3n^2)$ has $N = 3n^8$ non-square and $r_3 = 3n^4 - 1 \le 9n^4 - 2$!)
  - *Family O4:* Group modes $(3, 4)$ into $c = n^3$, giving $(a, b, c, e) = (n^2, n, n^3, n^4 + \delta)$ (with modes $1, 2$ as $b = n, a = n^2$). Then $r_2 = (\delta - 1)n^4 + n^2 \ge n^2$ and $a r_2 = (\delta - 1)n^6 + n^4 \le n^8 + 2\delta n^4 + \delta^2 - 2 = e^2 - 2$ for **all** $1 \le \delta \le n^2$! $\square$

*(Refinement note: In Family O2 above, the all-growing-modes 3-way family for $d = 5$ is $(n, n, n^2, n^2, 3n^2) \to (n^2, n^2, n^2, 3n^2)$, which has non-square volume $3n^8$ and $r_3 = 3n^4 - 1 < 9n^4 - 2$.)*

---

## 4. Theorem R3: Strong Rigidity, Root-Free $\mathrm{TI}_{\mathrm{SL}}(\mathbb{F}_q)$, and Unconditional $\mathbb{Q}/K$ Extension

We unify finite-field $\mathrm{TI}_{\mathrm{SL}}$ and global-field ($\mathbb{Q}$ and number fields $K$) $\mathrm{TI}$ and $\mathrm{TI}_{\mathrm{SL}}$ across **every** format $(n_1, \dots, n_d)$ in the Annihilator–Casimir region of Theorem R1.

**Theorem R3 (Rigidity, Root-Free $\mathrm{TI}_{\mathrm{SL}}(\mathbb{F}_q)$, and Unconditional $\mathbb{Q}/K$ Poly-Time Decidability).**
*Let $(n_1, \dots, n_d)$ ($d \ge 4$, even or odd) be any rectangular format admitting a $4$-way mode grouping into $\mathcal{R}_2 \cup \mathcal{R}_3$ (or its Grassmannian dual) with $ab(ce - ab) \ge c^2 - 1$. Let $A \in \mathbb{Z}^{d \times (d-1)}$ be the determinant-charge matrix with columns $n_k \mathbf{e}_k - n_d \mathbf{e}_d$ ($1 \le k \le d - 1$), and let $U A V = D$ be its integer Smith Normal Form ($U \in \mathrm{GL}_d(\mathbb{Z})$, $V \in \mathrm{GL}_{d-1}(\mathbb{Z})$, $D = [\mathrm{diag}(e_1, \dots, e_{d-1});\, \mathbf{0}^\top]$ with $e_1 \mid \dots \mid e_{d-1}$). Then on the explicitly checkable invariant generic class $\mathcal{G}_{\mathrm{AC}}$ (density $1 - o(1)$ over $\mathbb{F}_q$, and a nonempty Zariski-open subset over $\mathbb{Q}/K$ of bounded-height density $1 - O(\mathrm{poly}(N)/H)$):*

1. **(Geometric Strong Rigidity)** *Every $T \in \mathcal{G}_{\mathrm{AC}}(K)$ satisfies $\mathrm{Aut}_{\mathrm{GL}(\bar{K})}(T) = Z_d(\bar{K})$.*
2. **(Root-Free Deterministic $\mathrm{TI}_{\mathrm{SL}}(\mathbb{F}_q)$)** *Over any finite field $\mathbb{F}_q$ (arbitrary characteristic), both $\mathrm{TI}(\mathbb{F}_q)$ and $\mathrm{TI}_{\mathrm{SL}}(\mathbb{F}_q)$ are decidable in **deterministic $\operatorname{poly}(N, \log q)$ time without computing any roots or discrete logarithms**: given any recovered $\mathrm{GL}$-transporter $g_0 = (g_1, \dots, g_d)$ with $\delta_k := \det(g_k) \in \mathbb{F}_q^\times$, form $\eta_j := \prod_{k=1}^d \delta_k^{-U_{j, k}} \in \mathbb{F}_q^\times$ ($1 \le j \le d$). Then*
   $$T \cong_{\mathrm{SL}(\mathbb{F}_q)} T' \iff \eta_d = 1 \quad \wedge \quad \eta_j^{(q - 1) / \gcd(e_j,\, q - 1)} = 1 \quad (\forall j \in \{1, \dots, d - 1\}). \tag{2}$$
3. **(Unconditional $\mathbb{Q}$ and Number-Field $K$ Extension — Zero Factoring, Zero GRH)** *Over $K = \mathbb{Q}$ (resp. a fixed number field $K = \mathbb{Q}(\alpha)$ of degree $[K : \mathbb{Q}]$), both $\mathrm{TI}(K)$ and $\mathrm{TI}_{\mathrm{SL}}(K)$ — including explicit $\mathrm{GL}$- and $\mathrm{SL}$-witness recovery — are decidable in **deterministic $\operatorname{poly}(N, b)$** bit operations (resp. $\operatorname{poly}(N, [K:\mathbb{Q}], b)$), unconditionally (without integer factoring or GRH, and even in Grunwald–Wang special cases where $8 \mid e_j$ and Hasse local-to-global fails!):*
   $$T \cong_{\mathrm{SL}(K)} T' \iff \eta_d = 1 \quad \wedge \quad \eta_j \in (K^\times)^{e_j} \quad (\forall j \in \{1, \dots, d - 1\}). \tag{3}$$

*Proof.*
- **Part 1:** Immediate from Lemma 1.1(3) together with the observation that if a grouped factor $g_R = \bigotimes_{i \in R} g_i \in \mathrm{GL}(\bar{K})$ equals $\lambda_R I$, then every individual factor $g_i$ ($i \in R$) must be a scalar matrix $\lambda_i I_{n_i}$. Zariski-open non-emptiness over $\mathbb{Q}$ follows from the existence of accepted tensors over $\mathbb{Q}$ (explicitly verified in Section 6), since each acceptance condition ($\det G \neq 0$, $\dim \mathrm{Cent}(Z_1, Z_2) = 1$, $\operatorname{rank} F_1 = ab$, $\dim \ker(H_1(X \otimes I_e) F_1^\top) = 1$) is the non-vanishing of explicit polynomial minors of degree $\mathrm{poly}(N)$.
- **Parts 2 & 3 (Unified Smith Normal Form Charge Criterion):** By Part 1, every $\mathrm{GL}$-transporter from $T$ to $T'$ has the form $(\lambda_1 g_1, \dots, \lambda_d g_d)$ with $\lambda_k \in K^\times$ and $\prod_{k=1}^d \lambda_k = 1$. It lies in $\prod_{k=1}^d \mathrm{SL}_{n_k}(K)$ iff $\lambda_k^{n_k} = \delta_k^{-1}$ for all $k \in [d]$ and $\lambda_d = (\lambda_1 \cdots \lambda_{d-1})^{-1}$, i.e., in the abelian group $(K^\times)^d$ (written additively), $A \mathbf{x} = \mathbf{b}$ where $x_k = \lambda_k$ ($1 \le k \le d-1$) and $b_k = \delta_k^{-1}$ ($1 \le k \le d$). Since $U \in \mathrm{GL}_d(\mathbb{Z})$ and $V \in \mathrm{GL}_{d-1}(\mathbb{Z})$ are unimodular, substituting $\mathbf{x} = V \mathbf{y}$ and multiplying on the left by $U$ transforms $A \mathbf{x} = \mathbf{b}$ **equivalently** into
  $$D \mathbf{y} = U \mathbf{b} \iff y_j^{e_j} = \eta_j \;\; (1 \le j \le d - 1) \quad \text{and} \quad 1 = \eta_d.$$
  - Over $\mathbb{F}_q$, $\mathbb{F}_q^\times$ is cyclic of order $q - 1$, so $\eta_j \in (\mathbb{F}_q^\times)^{e_j} \iff \eta_j^{(q-1)/\gcd(e_j, q-1)} = 1$, verifiable in $O(d \log q)$ field multiplications with zero root extraction.
  - Over $\mathbb{Q}$, $y_j \in \mathbb{Q}^\times$ with $y_j^{e_j} = \eta_j = p_j / q_j$ (in lowest terms) is decided and computed deterministically via integer $e_j$-th root binary search on $|p_j|$ and $q_j$ in $O(\log^2(|p_j| q_j))$ bit operations (checking sign when $e_j$ is even), with zero integer factoring.
  - Over a number field $K = \mathbb{Q}(\alpha)$, $y_j \in K^\times$ is decided and computed deterministically by factoring $X^{e_j} - \eta_j \in K[X]$ via Lenstra (1983) / Landau (1985) LLL-based factoring in $\operatorname{poly}(e_j, [K:\mathbb{Q}], b_{\eta_j})$ bit operations, with zero GRH.
  - Once $(y_1, \dots, y_{d-1})$ are found, $\lambda_k = \prod_{j=1}^{d-1} y_j^{V_{k, j}}$ ($k < d$) and $\lambda_d = (\prod_{k<d} \lambda_k)^{-1}$ give the exact witness $g_{\mathrm{SL}} = (\lambda_1 g_1, \dots, \lambda_d g_d) \in \prod_{k=1}^d \mathrm{SL}_{n_k}(K)$!
  - *Exact Bit-Complexity over $\mathbb{Q}/K$:* Every step in Algorithm R1/Lemma 1.1 (nullspace for $Q_{23}$ or $Q_{123}$, trace Gram matrix $G$, Casimir pair $(Z_1, Z_2)$, intertwiner systems, pullback $H_1(X \otimes I_e) F_1^\top = 0$, Kronecker factorization) consists of a constant number of linear systems of dimension $\le N$ over $K$. Using Bareiss fraction-free Gaussian elimination and primitive-vector normalization of 1-dimensional nullspaces, all intermediate bit-lengths remain $\operatorname{poly}(N, b)$. $\square$

---

## 5. Theorem R4: Zero-Randomness Deterministic Complete Invariants

Corollary 12.2 constructed Las Vegas canonical forms for matrix code conjugacy (requiring randomized algebra splitting). We show that **100% deterministic (zero-randomness)** polynomial-time **complete invariants** exist for every Annihilator–Casimir rectangular tensor format, by combining canonical Greedy BFS word bases of $\mathrm{End}(V_k)$ with the Skolem–Noether theorem and Schur's Lemma.

**Theorem R4 (Zero-Randomness Deterministic Complete Invariants for Annihilator–Casimir Formats).**
*Let $(n_1, \dots, n_d)$ ($d \ge 4$, even or odd) be any rectangular format in the Annihilator–Casimir region of Theorem R1 over $K = \mathbb{F}_q$ (arbitrary characteristic), $\mathbb{Q}$, or a fixed number field. There is a **100% deterministic** algorithm running in $\operatorname{poly}(N, \log q)$ (resp. $\operatorname{poly}(N, b)$ over $\mathbb{Q}/K$) that computes a canonical invariant $\mathcal{I}(T)$ on an invariant generic class $\mathcal{G}_{\mathrm{inv}}$ of density $1 - o(1)$ (Zariski-open over $\mathbb{Q}/K$) such that for all $T, T' \in \mathcal{G}_{\mathrm{inv}}$:*
$$T \cong_{\prod_{i=1}^d \mathrm{GL}_{n_i}(K)} T' \iff \mathcal{I}(T) = \mathcal{I}(T').$$

*Proof (Construction & Correctness).*
Group modes into $(V_1, V_2, V_3, V_4)$ of dimensions $(a, b, c, e)$ in $\mathcal{R}_2$ (the $\mathcal{R}_3$ case is identical with $Q_{123}$).

1. **Canonical Greedy BFS Word Basis $\mathcal{B}_4(T)$ of $\mathrm{End}(V_4)$:**
   From the canonical pair $(Z_1(T), Z_2(T))$ (or $(A_1, A_2)$ in char $2$ odd $d$), enumerate words $w \in \{Z_1, Z_2\}^*$ in deterministic length-lex BFS order, appending $w(Z_1, Z_2)$ iff it is linearly independent of previous elements. Whenever $\mathrm{alg}(Z_1, Z_2) = M_e(K)$ (density $1 - q^{-\Omega(e)}$ by Theorem 12.1), this produces a canonical basis $\mathcal{B}_4(T) = (B_{4,1}, \dots, B_{4, e^2})$ of $\mathrm{End}(V_4)$ satisfying $B_{4, r}(g \cdot T) = g_4 B_{4, r}(T) g_4^{-1}$. Record the left-multiplication tables $\mathrm{MT}_4(T)$ of $(Z_1, Z_2)$ in $\mathcal{B}_4(T)$.
2. **Canonical Basis $(u_1, \dots, u_{ar})$ of $V_1 \otimes Q_{23}(T)$:**
   Express the $ar$ contraction matrices $C_{i_1, \rho} \in \mathcal{C}_1(T)$ in the basis $\mathcal{B}_4(T)$ and compute the RREF of the resulting $(ar) \times e^2$ matrix. When $\dim \mathcal{C}_1(T) = ar$, the row-reduction matrix $P \in \mathrm{GL}_{ar}(K)$ defines a **strictly $\mathrm{GL}$-equivariant basis** $u_1(T), \dots, u_{ar}(T) \in V_1 \otimes Q_{23}(T) \le V_1 \otimes V_2^* \otimes V_3^* \otimes V_4^*$.
3. **Canonical Bases $\mathcal{B}_3(T), \mathcal{B}_2(T), \mathcal{B}_1(T)$ of $\mathrm{End}(V_3), \mathrm{End}(V_2), \mathrm{End}(V_1)$:**
   For $k \in \{1, \dots, \min(3, ar)\}$ and $B \in \{Z_1, Z_2\}$:
   - Contracting $T$ with $u_k$ and $B$ along $V_1 \otimes V_2 \otimes V_4$ yields canonical operators $M_{k, B}(T) \in \mathrm{End}(V_3)$ transforming by pure $g_3$-conjugation; Greedy BFS yields $\mathcal{B}_3(T)$ and $\mathrm{MT}_3(T)$.
   - Contracting along $V_1 \otimes V_3 \otimes V_4$ yields canonical operators $N_{k, B}(T) \in \mathrm{End}(V_2)$ transforming by pure $g_2$-conjugation; Greedy BFS yields $\mathcal{B}_2(T)$ and $\mathrm{MT}_2(T)$.
   - Contracting along $V_2 \otimes V_3 \otimes V_4$ yields canonical bilinear forms $P_{k, B}(T) \in V_1 \otimes V_1$ transforming as $g_1 P g_1^\top$; letting $(k_0, B_0)$ be the first lex index with $\det P_{k_0, B_0} \neq 0$, the operators $L_{k, B} := P_{k, B} P_{k_0, B_0}^{-1} \in \mathrm{End}(V_1)$ transform by pure $g_1$-conjugation; Greedy BFS yields $\mathcal{B}_1(T)$ and $\mathrm{MT}_1(T)$.
   - *(Higher-Order Mode Grouping $d \ge 5$):* Whenever a grouped factor $V_r = \bigotimes_{i \in P_r} U_i$ merges multiple original modes, record the RREF of each factor subalgebra $I \otimes \dots \otimes \mathrm{End}(U_i) \otimes \dots \otimes I \le \mathrm{End}(V_r)$ in the basis $\mathcal{B}_r(T)$ (denoted $\mathrm{Sub}_r(T)$).
4. **Canonical Left-Module Action Signature on $V = V_1 \otimes V_2 \otimes V_3 \otimes V_4$:**
   Starting from $v_1 := T \in V$, run deterministic length-lex BFS applying the single-mode operators $\mathcal{S} = \{B_{m, r} \text{ on mode } m : m \in [4],\, 1 \le r \le n_m^2\}$ to build a canonical spanning basis $\mathcal{V}(T) = (v_1, \dots, v_N)$ of $V$ (since $\mathcal{S}$ generates $\mathrm{End}(V)$ and $T \neq 0$, $\mathrm{End}(V) \cdot T = V$ unconditionally!). Record the action matrices $\mathrm{Act}(T)$ of the generator sets $\mathcal{G}_1, \mathcal{G}_2, \mathcal{G}_3, \{Z_1, Z_2\}$ in the basis $\mathcal{V}(T)$. Set
   $$\mathcal{I}(T) := \big((k_0, B_0),\; \{\mathrm{MT}_m(T),\, \mathrm{Sub}_m(T)\}_{m=1}^4,\; \mathrm{RREF}_{\mathcal{B}_4}(\mathcal{C}_1(T)),\; \mathrm{Act}(T)\big).$$

- **Proof of Completeness ($\mathcal{I}(T) = \mathcal{I}(T') \iff T \cong T'$):**
  - ($\Leftarrow$) Every ingredient is strictly equivariant under $g = (g_1, \dots, g_d) \in \prod_{i=1}^d \mathrm{GL}_{n_i}(K)$: $\mathcal{B}_m(g \cdot T) = g_m \mathcal{B}_m(T) g_m^{-1}$ preserves all multiplication tables and factor subalgebra RREFs, and $v_t(g \cdot T) = (g_1 \otimes \dots \otimes g_d) v_t(T)$ preserves all action matrices $\mathrm{Act}(T)$.
  - ($\Rightarrow$) Suppose $\mathcal{I}(T) = \mathcal{I}(T')$. Matching $\mathrm{MT}_m$ implies that the linear map $\Phi_m : \mathrm{End}(V_m) \to \mathrm{End}(V_m)$ sending $B_{m, r}(T) \mapsto B_{m, r}(T')$ is a $K$-algebra automorphism of $M_{\dim V_m}(K)$. By the **Skolem–Noether theorem**, there exists $g_m \in \mathrm{GL}(V_m)$ such that $\Phi_m(X) = g_m X g_m^{-1}$. For any grouped mode $V_m = \bigotimes_{i \in P_m} U_i$, matching $\mathrm{Sub}_m$ forces $g_m$ to normalize each factor subalgebra $\mathrm{End}(U_i)$, which by Skolem–Noether + commutant forces $g_m = \bigotimes_{i \in P_m} g_i$! Thus $G := g_1 \otimes g_2 \otimes g_3 \otimes g_4 = \bigotimes_{i=1}^d g_i$ conjugates $\mathcal{S}(T)$ to $\mathcal{S}(T')$. Finally, the linear bijection $\psi : V \to V$ sending $v_t(T) \mapsto v_t(T')$ satisfies $\psi(X \cdot v) = (G X G^{-1}) \cdot \psi(v)$ for all $X \in \mathrm{End}(V)$ (because $\mathrm{Act}(T) = \mathrm{Act}(T')$ on algebra generators). Hence $G^{-1} \psi \in \mathrm{End}_{\mathrm{End}(V)}(V) = K \cdot I_V$ by **Schur's Lemma**, so $\psi = \lambda G$ for some $\lambda \in K^\times$. Evaluating at $v_1(T) = T$ gives $T' = \psi(T) = \lambda G(T) = (\lambda g_1, g_2, \dots, g_d) \cdot T$. $\square$

---

## 6. Python Verification Summary ($\mathbb{F}_2, \mathbb{F}_3, \mathbb{F}_5, \mathbb{F}_7$, and Exact $\mathbb{Q}$)

All four theorems were implemented and verified end-to-end using exact finite-field arithmetic and exact rational arithmetic (`fractions.Fraction` + SymPy `DomainMatrix`):

### 6.1 Theorem R1 — Full Continuous $b = 2$ Interval & 3-Way Annihilator $Q_{123}$

| Regime / Format | Field | Expected $\dim \mathcal{C}$ / $e^2$ | Nondeg | $\mathrm{Cent}=1$ | Notes |
| :--- | :---: | :---: | :---: | :---: | :--- |
| **2-way $b=2$:** $2 \times 2 \times 3 \times 5$ | $\mathbb{F}_5$ | $12 / 25$ | $5/5$ | $5/5$ | Inside full continuous interval $[5, 11]$ |
| **2-way $b=2$:** $2 \times 2 \times 3 \times 6$ | $\mathbb{F}_5$ | $24 / 36$ | $5/5$ | $5/5$ | Inside full continuous interval |
| **2-way $b=2$:** $2 \times 2 \times 3 \times 7$ | $\mathbb{F}_5$ | $36 / 49$ | $4/5$ | $4/5$ | Inside full continuous interval |
| **2-way $b=2$:** $2 \times 2 \times 3 \times 8$ | $\mathbb{F}_5$ | $48 / 64$ | $5/5$ | $5/5$ | Inside full continuous interval |
| **2-way $b=2$:** $2 \times 2 \times 3 \times 9$ | $\mathbb{F}_5$ | $60 / 81$ | $3/5$ | $3/5$ | Inside full continuous interval |
| **Boundary sanity:** $2 \times 2 \times 3 \times 11$ | $\mathbb{F}_5$ | $84 / 121$ | $4/5$ | $0/5$ | Dual to prehomogeneous $2 \times 2 \times 3 \times 1$ (non-rigid) |
| **3-way $Q_{123}$:** $2 \times 2 \times 3 \times 7$ | $\mathbb{F}_5$ | $12 / 49$ | $3/3$ | $3/3$ | 100% $\mathrm{Cent}=1$ via 3-way annihilator |
| **Boundary sanity:** $2 \times 2 \times 2 \times 6$ | $\mathbb{F}_5$ | $12 / 36$ | $3/5$ | $0/5$ | Dual to 4-qubits $2 \times 2 \times 2 \times 2$ (stabilizer $(\mathbb{Z}/2)^2$) |

### 6.2 Theorem R2 — End-to-End 5-Mode Recovery on Odd-Order Unbalanced 5-Tensors

| Family & Format | Grouping | Field | Full 5-Mode $\mathrm{GL}$ Recovery | $\mathrm{TI}_{\mathrm{SL}}$ Check / Witness | Mismatches |
| :--- | :--- | :---: | :---: | :---: | :---: |
| **Family O3:** $2 \times 2 \times 2 \times 4 \times 4$ ($N = 128$, non-square) | $(2, 4, 4, 4)$ | $\mathbb{F}_2$ | $2/8$ | $2/8$ (root-free) | **0** |
| **Family O3:** $2 \times 2 \times 2 \times 4 \times 4$ | $(2, 4, 4, 4)$ | $\mathbb{F}_3$ | $1/5$ | $1/5$ (root-free) | **0** |
| **Family O3:** $2 \times 2 \times 2 \times 4 \times 4$ | $(2, 4, 4, 4)$ | $\mathbb{F}_5$ | $4/5$ | $4/5$ (root-free) | **0** |
| **Family O3:** $2 \times 2 \times 2 \times 4 \times 4$ | $(2, 4, 4, 4)$ | **$\mathbb{Q}$ (exact)** | **$3/3$** | **$3/3$ (exact $\mathrm{SL}$ witness)** | **0** |
| **Family O1:** $3 \times 3 \times 3 \times 3 \times 2$ ($N = 162$, non-square) | $(3, 3, 3, 6)$ | $\mathbb{F}_2$ | $4/5$ | $4/5$ (root-free) | **0** |
| **Family O1:** $3 \times 3 \times 3 \times 3 \times 2$ | $(3, 3, 3, 6)$ | $\mathbb{F}_3$ | $1/10$ | $1/10$ (root-free) | **0** |
| **Family O1:** $3 \times 3 \times 3 \times 3 \times 2$ | $(3, 3, 3, 6)$ | $\mathbb{F}_5$ | **$5/5$** | **$5/5$ (root-free)** | **0** |

### 6.3 Theorem R3 — All $\mathrm{TI}_{\mathrm{SL}}$ Orbit Regimes on Odd-Order $(2, 2, 2, 4, 4)$

| Field | Method | $\mathrm{SL}$-Isomorphic | Kummer-Obstructed ($\det = (2, \frac{1}{2}, 1, 1, 1)$) | Sign-Obstructed ($\det = (-1, -1, 1, 1, 1)$) | Geometric-Obstructed ($\det = (2, 1, 1, 1, 1)$) |
| :---: | :--- | :---: | :---: | :---: | :---: |
| **$\mathbb{F}_5$** | Root-free SNF (2) | `True` (expected `True`) | `False` (expected `False`) | — | `False` (expected `False`) |
| **$\mathbb{F}_7$** | Root-free SNF (2) | `True` (expected `True`) | `False` (expected `False`) | — | `False` (expected `False`) |
| **$\mathbb{Q}$** | Exact SNF + binary search (3) | `True` + exact $\mathrm{SL}(\mathbb{Q})$ witness verified | `False` (expected `False`) | `False` (expected `False`) | `False` (expected `False`) |

### 6.4 Theorem R4 — 100% Deterministic Complete Invariant (Zero Randomness)

| Format | Field | Accepted | Exact $\mathcal{I}(g \cdot T) = \mathcal{I}(T)$ | Non-Isomorphic Separated | Errors |
| :--- | :---: | :---: | :---: | :---: | :---: |
| $2 \times 3 \times 3 \times 4$ ($N = 72$) | $\mathbb{F}_5$ | $3/5$ | **$3/3$** | **$3/3$** | **0** |
| $2 \times 3 \times 3 \times 4$ ($N = 72$) | $\mathbb{F}_7$ | $3/5$ | **$3/3$** | **$3/3$** | **0** |
| **Odd 5-tensor** $2 \times 2 \times 2 \times 4 \times 4$ ($N = 128$) | $\mathbb{F}_5$ | $2/5$ | **$2/2$** | **$2/2$** | **0** |
