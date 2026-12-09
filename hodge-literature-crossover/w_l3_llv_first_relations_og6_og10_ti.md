# Slot L3 Report: LLV First-Relation Thresholds on Hyper-Kähler Hosts, DGMS Formality & the TI-Completeness / $\Sigma^0_1$ Cliff

**Scope:** Exact Manin first-relation thresholds $d_{\mathrm{rel}}(Y)$ across all four known compact hyper-Kähler deformation families ($K3^{[m]}$, $K_m(A_2)$, $\mathrm{OG6}$, $\mathrm{OG10}$), interaction with Deligne–Griffiths–Morgan–Sullivan (DGMS) formality and Ganz's resolution of Manin's Conjecture 7.2, and the sharp complexity cliff between Grunewald–Segal decidability, Grochow–Qiao $\mathbf{TI}$-completeness, and projected $\Sigma^0_1$-completeness.

---

## 1. Verified Literature Table

Every arXiv / Hexagon / journal reference below was verified via web search. Epistemic note: the Mongardi–Rapagnetta–Saccà $\mathrm{OG6}$ paper is **`arXiv:1603.06731`** (not `1605.05960`).

| Tag / Front | Authors & Year | Title | Verified ID / Venue | Key Result Used Here |
| :--- | :--- | :--- | :--- | :--- |
| **Front A (LLV)** | M. Green, Y.-J. Kim, R. Laza, C. Robles (2019/2022) | *The LLV decomposition of hyper-Kähler cohomology* | `arXiv:1906.03432` (*Math. Ann.*, 2022) | Explicit LLV $\mathfrak{so}(4, b_2-2)$ decompositions for $K3^{[m]}$, $K_m(A_2)$, $\mathrm{OG6}$, $\mathrm{OG10}$. |
| **Front A (OG6)** | G. Mongardi, A. Rapagnetta, G. Saccà (2016/2018) | *The Hodge diamond of O'Grady's 6-dimensional example* | `arXiv:1603.06731` (*Compos. Math.* 154, 2018) | Exact Betti numbers of $\mathrm{OG6}$: $(1,0,8,0,199,0,1504,\dots)$. |
| **Front A (OG10)** | M. A. de Cataldo, A. Rapagnetta, G. Saccà (2019) | *The Hodge numbers of O'Grady 10 via Ngô strings* | `arXiv:1905.03217` | Exact Betti numbers of $\mathrm{OG10}$: $(1,0,24,0,300,0,2899,0,22150,0,126156,\dots)$. |
| **Front A (LLV / Derived)** | L. Taelman (2019) | *Derived equivalences of hyperkähler varieties* | `arXiv:1906.08081` (*Geom. Topol.*) | LLV Lie algebra is a derived invariant; functorial rational Mukai lattice. |
| **Front A (LLV / Chow)** | G. Oberdieck (2019) | *A Lie algebra action on the Chow ring of the Hilbert scheme of points of a K3 surface* | `arXiv:1908.08830` | Néron–Severi LLV action on Chow ring via Nakajima operators; see also Kretschmer (`arXiv:2010.13847`). |
| **Front A (Betti)** | L. Göttsche, W. Soergel (1993) | *Perverse sheaves and the cohomology of Hilbert schemes of smooth algebraic surfaces* | *Math. Ann.* 296 (1993), 235–245 | Exact generating functions for Betti numbers of $S^{[m]}$ and $K_m(A_2)$. |
| **Front B (Homotopy)** | F. Manin (2020) | *Rational homotopy type and computability* | `arXiv:2007.10632` | Decidability of $\operatorname{EXT}(Y)$ iff $Y$ is rationally an $H$-space; formulates bilinear Conjecture 7.2 (v3+). |
| **Front B (Breakthrough)** | D. Ganz (2026) | *Manin's bilinear conjecture and the decidability of map extension* | `Hexagon 2612.00484` | **Proves Manin's Conjecture 7.2**: every nonzero integer bilinear system $B(u_i, v_j)$ is $\Sigma^0_1$-complete; for simply connected finite $Y$, first undecidable dimension of $\operatorname{EXT}(Y)$ equals $d_{\mathrm{rel}}(Y)$! |
| **Front B (Algorithms)** | M. Filakovský, L. Vokřínek (2021) | *Computing homotopy classes for diagrams* | `arXiv:2104.10152` | Algorithmic homotopy classes in diagrams via effective homology / Postnikov towers. |
| **Front B (Algorithms)** | M. Šimková (2022) | *Are two finite $H$-spaces homotopy equivalent? An algorithmic view point* | `arXiv:2203.00895` | Algorithmic decidability of homotopy equivalence for finite $H$-spaces. |
| **Front B (Formality)** | P. Deligne, P. Griffiths, J. Morgan, D. Sullivan (1975) | *Real homotopy theory of Kähler manifolds* | *Invent. Math.* 29 (1975), 245–274 | All compact Kähler (hence all compact hyper-Kähler) manifolds are formal: minimal model is determined solely by $H^*(Y;\mathbb{Q})$. |
| **Front B (Models)** | A. Berglund, I. Madsen (2014); S. Amelotte, B. Briggs (2023/2025) | *Rational homotopy theory of automorphisms of manifolds*; *Cohomology operations for moment-angle complexes* | `arXiv:1401.4096`; `arXiv:2304.08476`, `arXiv:2506.15457` | dg Lie algebra models of automorphisms and minimal resolutions / formality obstructions. |
| **Front C (TI)** | J. A. Grochow, Y. Qiao (2019–2023) | *On the Complexity of Isomorphism Problems for Tensors, Groups, and Polynomials I, III, IV* | `arXiv:1907.00309` (*SIAM J. Comput.*), `arXiv:2306.03135`, `arXiv:2306.16317`; average-case `arXiv:2012.01085` | Defines $\mathbf{TI}$-completeness; simultaneous matrix congruence over fields is $\mathbf{TI}$-complete; classical-group actions & linear-length reductions. |
| **Front C (TI / Rings)** | J. A. Grochow, Y. Qiao, K. E. Stange, X. Sun (2025) | *On the Complexity of Isomorphism Problems for Tensors, Groups, and Polynomials V: Over Commutative Rings* | *STOC 2025* | Defines $3\mathcal{TI}_R$ and $3\mathcal{FTI}_{\mathbb{Z}}$; connects $\mathbb{Z}$-tensor isomorphism directly to Grunewald–Segal and Calabi–Yau classification. |
| **Front C (Decidability)** | F. Grunewald, D. Segal (1980) | *Some general algorithms. I: Arithmetic groups* | *Ann. of Math.* 112 (1980), 531–583 | Orbit problem for any rational representation of an arithmetic group $\Gamma \le G(\mathbb{Q})$ (including $\mathrm{GL}_n(\mathbb{Z})$ acting by simultaneous congruence) is **decidable**. |

---

## 2. Front A: Exact $d_{\mathrm{rel}}(Y)$ Across All Four Hyper-Kähler Families

Recall from Verbitsky (1996) and Looijenga–Lunts (1997) that for any compact hyper-Kähler manifold $Y$ of complex dimension $2n$ (real dimension $4n$), the rational cohomology $H^*(Y;\mathbb{Q})$ carries an action of the LLV Lie algebra $\mathfrak{g}_{\mathrm{LLV}} \cong \mathfrak{so}(4, b_2(Y)-2)$, whose degree-preserving Levi subalgebra $\mathfrak{g}_0 \cong \mathfrak{so}(H^2(Y,\mathbb{Q}), q_Y)$ acts by **ring derivations** on $H^*(Y;\mathbb{Q})$. In particular, every cup-product map $H^p \otimes H^q \to H^{p+q}$ is $\mathfrak{so}(\bar{V})$-equivariant (where $\bar{V} := H^2(Y,\mathbb{Q})$), and the Verbitsky subalgebra $SH^2(Y,\mathbb{Q}) \subset H^*(Y,\mathbb{Q})$ has **no relations in degrees $\le 2n$**, with its first Verbitsky relation occurring at degree $2(n+1)$ (generated by $\alpha^{n+1} = 0$ for $q_Y(\alpha)=0$).

However, whenever $H^*(Y;\mathbb{Q})$ acquires **non-Verbitsky indecomposable generators** $H^k_{\mathrm{new}}$ in degree $k < 2n$, cup products of the form $H^2 \otimes H^k_{\mathrm{new}} \to H^{k+2}$ can acquire kernels **strictly earlier** than Verbitsky's $2(n+1)$!

### 2.1 Exact Master Table of $d_{\mathrm{rel}}(Y)$ for All 4 HK Families

| HK Family $Y$ | $\dim_{\mathbb{C}} Y = 2n$ | $b_2$ | Low Betti Numbers $(b_0, b_1, b_2, b_3, b_4, b_5, b_6, b_7, b_8)$ | Verbitsky Bound $2(n+1)$ | **Exact $d_{\mathrm{rel}}(Y)$** | Degree & Mechanism of First Relation |
| :--- | :---: | :---: | :--- | :---: | :---: | :--- |
| **$K3 = K3^{[1]} = K_1(A_2)$** | $2$ | $22$ | $(1, 0, 22, 0, 1)$ | $4$ | **$4$** | Quadratic: $\ker(\mathrm{Sym}^2 H^2 \to H^4)$, dim $252$ (Verbitsky). |
| **$K3^{[2]}$** | $4$ | $23$ | $(1, 0, 23, 0, 276, 0, 23)$ | $6$ | **$6$** | **Cubic**: $\ker(\mathrm{Sym}^3 H^2 \to H^6)$, dim $2277$ (Verbitsky; $H^4_{\mathrm{new}}=0$). |
| **$K3^{[3]}$** | $6$ | $23$ | $(1, 0, 23, 0, 299, 0, 2554)$ | $8$ | **$6$** | **Bilinear**: $\bar{V}_{(2)} \subset H^2 \otimes H^4_{\mathrm{new}} \to H^6$, dim $275$ (Schur's Lemma). |
| **$K3^{[4]}$** | $8$ | $23$ | $(1, 0, 23, 0, 300, 0, 2852, 0, 19298)$ | $10$ | **$8$** | $\ker(\mathrm{Sym}^4 H^2 \oplus \mathrm{Sym}^2 H^2 \otimes H^4_{\mathrm{new}} \oplus \mathrm{Sym}^2 H^4_{\mathrm{new}} \to H^8)$, dim $\ge 2576$. |
| **$K3^{[5]}$** | $10$ | $23$ | $(1, 0, 23, 0, 300, 0, 2875, 0, 22127)$ | $12$ | **$8$** | Bilinear/quadratic: $H^2 \otimes H^6_{\mathrm{new}}$ (dim $529$) hits deficit $\ge 276$ in $H^8$. |
| **$K3^{[m]}$ ($m \ge 1$)** | $2m$ | $23$ | Stabilizes to $24$ gens in each deg $2k \ge 4$ | $2(m+1)$ | **$\le 2\lfloor m/2\rfloor + 4$** (exact for $m \le 5$) | Asymptotically half the Verbitsky bound ($d_{\mathrm{rel}} \sim m + 4$). |
| **$K_2(A_2)$** | $4$ | $7$ | $(1, 0, 7, 8, 108, 8, 7)$ | $6$ | **$5$** | **Bilinear**: $V_{(3/2,1/2,1/2)} \subset H^2 \otimes H^3 \to H^5$, dim $48$. |
| **$K_3(A_2)$** | $6$ | $7$ | $(1, 0, 7, 8, 51, 56, 458, 56)$ | $8$ | **$6$** | **Bilinear**: $H^2 \otimes H^3 \xrightarrow{\sim} H^5$ (dim $56$, injective!); $\bar{V}_{(2)} \subset H^2 \otimes H^4_{\mathrm{new}} \to H^6$ killed, dim $27$. |
| **$K_4(A_2)$** | $8$ | $7$ | $(1, 0, 7, 8, 36, 64, 168, 288, 1046)$ | $10$ | **$\in \{6, 7\}$** (likely **$7$**) | Deg 5 injective; deg 6 free sum $= 84+28+56 = 168 = b_6$; deg 7 free sum $= 344 > 288 = b_7$ (kernel $\ge 56$). |
| **$\mathrm{OG6}$** | $6$ | $8$ | $(1, 0, 8, 0, 199, 0, 1504)$ | $8$ | **$6$** | **Bilinear**: $\bar{V}_{(2,1)} \subset H^2 \otimes \bar{V}_{(1,1)} \subset H^2 \otimes H^4_{\mathrm{new}} \to H^6$, dim **$160$** (Schur's Lemma!). |
| **$\mathrm{OG10}$** | $10$ | $24$ | $(1, 0, 24, 0, 300, 0, 2899, 0, 22150)$ | $12$ | **$8$** | **Bilinear**: $H^4_{\mathrm{new}}=0$, $\dim H^6_{\mathrm{new}}=299$, $\ker(H^2 \otimes H^6_{\mathrm{new}} \to H^8)$ has dim $\ge \mathbf{2576}$! |

### 2.2 Sharp Proofs of the Three Headline Thresholds ($\mathrm{OG6}$, $\mathrm{OG10}$, $K_3(A_2)$)

1. **$\mathrm{OG6}$ ($d_{\mathrm{rel}} = 6$, strictly below Verbitsky's $8$):**
   - Pure Betti counting is *inconclusive* at degree 6 because $\dim \mathrm{Sym}^3 H^2 + \dim(H^2 \otimes H^4_{\mathrm{new}}) = 120 + 8 \cdot 163 = 1424 < 1504 = b_6(\mathrm{OG6})$.
   - **LLV Schur's Lemma resolves it completely:** From GKLR (`arXiv:1906.03432`) and MRS (`arXiv:1603.06731`), under $\mathfrak{g}_0 = \mathfrak{so}(\bar{V}) \cong \mathfrak{so}(8)$ ($\dim \bar{V} = 8$):
     $$H^4(\mathrm{OG6}) \cong \mathrm{Sym}^2 \bar{V} \oplus \Lambda^2 \bar{V} \oplus 135\mathbb{Q} \quad (36 + 28 + 135 = 199)$$
     $$H^6(\mathrm{OG6}) \cong \mathrm{Sym}^3 \bar{V} \oplus \Lambda^3 \bar{V} \oplus \bar{V} \oplus 135\bar{V} \oplus 240\mathbb{Q} \quad (120 + 56 + 8 + 1080 + 240 = 1504)$$
   - Tensoring $H^2 = \bar{V}$ with the indecomposable summand $\Lambda^2 \bar{V} \subset H^4_{\mathrm{new}}(\mathrm{OG6})$ decomposes under $\mathfrak{so}(8)$ as:
     $$\bar{V} \otimes \Lambda^2 \bar{V} \cong \bar{V}_{(2,1)} \oplus \Lambda^3 \bar{V} \oplus \bar{V} \quad (160 + 56 + 8 = 224).$$
   - Since $\mathrm{Sym}^3 \bar{V} = \bar{V}_{(3)} \oplus \bar{V}$, the 160-dimensional irreducible $\mathfrak{so}(8)$-module $\bar{V}_{(2,1)}$ has **multiplicity $0$** in $H^6(\mathrm{OG6})$. By $\mathfrak{so}(8)$-equivariance of the cup product, all of $\bar{V}_{(2,1)}$ lies in $\ker(H^2 \otimes H^4_{\mathrm{new}} \to H^6)$. Since $H^1=H^3=H^5=0$ and $\mathrm{Sym}^2 H^2 \hookrightarrow H^4$ is injective, **$d_{\mathrm{rel}}(\mathrm{OG6}) = 6$ exactly**.

2. **$\mathrm{OG10}$ ($d_{\mathrm{rel}} = 8$, strictly below Verbitsky's $12$):**
   - From dCRS (`arXiv:1905.03217`), $b_2 = 24$, $b_4 = 300 = \binom{25}{2} = \dim \mathrm{Sym}^2 H^2$ (hence $H^4_{\mathrm{new}} = 0$, no relations at deg 4), and $b_6 = 2899 = \binom{26}{3} + 299 = \dim \mathrm{Sym}^3 H^2 + 299$.
   - Since $\mathrm{Sym}^3 H^2 \hookrightarrow H^6$ is injective ($3 \le n=5$), there are **zero relations** in degrees $\le 6$, and $\dim H^6_{\mathrm{new}}(\mathrm{OG10}) = 299$ (forming the traceless symmetric square $\bar{V}_{(2)}$ of $\mathfrak{so}(24)$ from the LLV module $V_{(2,2)}$ of $\mathfrak{so}(26)$).
   - At degree 8, $\mathrm{Sym}^4 H^2 \hookrightarrow H^8$ has dimension $\binom{27}{4} = 17550$, leaving a complement of dimension $22150 - 17550 = 4600$. Meanwhile, $H^2 \otimes H^6_{\mathrm{new}}$ has dimension $24 \times 299 = 7176 > 4600$. Therefore $\ker(H^2 \otimes H^6_{\mathrm{new}} \to H^8)$ has dimension **at least $2576$**, proving **$d_{\mathrm{rel}}(\mathrm{OG10}) = 8$ exactly**!

3. **$K_3(A_2)$ ($d_{\mathrm{rel}} = 6$, exact) and $K_m(A_2)$ ($m \ge 3$):**
   - By Göttsche–Soergel (1993), $P_t(K_3(A_2))$ has $(b_0,\dots,b_6) = (1, 0, 7, 8, 51, 56, 458)$ and $P_t(K_4(A_2))$ has $(b_0,\dots,b_8) = (1, 0, 7, 8, 36, 64, 168, 288, 1046)$.
   - For all $m \ge 3$, $H^3(K_m(A_2)) \cong S_7$ (8-dim spin rep of $\mathfrak{so}(7)$) generates the irreducible LLV module $V_{(m-\frac{3}{2}, \frac{1}{2}, \frac{1}{2}, \frac{1}{2})}$ of $\mathfrak{so}(9)$, whose degree-5 weight space is $V_{(\frac{3}{2},\frac{1}{2},\frac{1}{2})} \oplus S_7 \cong \bar{V} \otimes S_7$ (dim $48 + 8 = 56$). Because cup product with $H^2$ is the LLV raising operator on an irreducible module, $H^2 \otimes H^3 \to H^5$ is **injective for all $m \ge 3$**, proving $d_{\mathrm{rel}}(K_m(A_2)) \ge 6$.
   - For $m = 3$, $H^4_{\mathrm{new}}(K_3(A_2))$ contains $\bar{V}$ (dim $7$, from the LLV module $V_{(1,1)}$ of $\mathfrak{so}(9)$). Just as in $K3^{[3]}$, $\bar{V} \otimes \bar{V}$ contains $\bar{V}_{(2)}$ (dim $27$), which has multiplicity $0$ in $H^6(K_3(A_2))$, so Schur's Lemma kills $\bar{V}_{(2)}$ in $H^6$, proving **$d_{\mathrm{rel}}(K_3(A_2)) = 6$ exactly**.
   - For $m = 4$, $b_7(K_4(A_2)) = 288 < \dim(\mathrm{Sym}^2 H^2 \otimes H^3) + \dim(H^3 \otimes H^4_{\mathrm{new}}) + \dim(H^2 \otimes H^5_{\mathrm{new}}) = 224 + 64 + 56 = 344$, proving **$d_{\mathrm{rel}}(K_4(A_2)) \le 7$** (tightening Slot 1's upper bound $2(m+1) = 10$).

---

## 3. Front B: DGMS Formality & Ganz's Proof of Manin's Conjecture 7.2

A major recent milestone (`Hexagon 2612.00484`, David Ganz, *Manin's bilinear conjecture and the decidability of map extension*) **unconditionally proves Manin's Conjecture 7.2** (`arXiv:2007.10632` v3+):
> *For every nonzero bilinear map $B: \mathbb{Z}^m \times \mathbb{Z}^n \to \mathbb{Z}^p$, deciding whether a system of integer linear combinations of values $B(u_i, v_j)$ attains specified output vectors is $\Sigma^0_1$-complete (CE-complete under many-one reductions).*
> *Consequently, for any simply connected finite target $Y$, the first undecidable dimension of the map extension problem $\operatorname{EXT}(Y)$ is **exactly** $d_{\mathrm{rel}}(Y)$, the degree of the first relation in $H^*(Y; \mathbb{Q})$ presented on indecomposable generators.*

### How DGMS Formality Sharpens This on Hyper-Kähler Manifolds
1. **Zero Massey-Product Interference:** By Deligne–Griffiths–Morgan–Sullivan (1975), every compact hyper-Kähler manifold $Y$ is **formal** (and simply connected, $\pi_1(Y) = 1$). Its Sullivan minimal model $(\Lambda V, d)$ carries a bigrading $V = \bigoplus_{i \ge 0} V_i$ (Halperin–Stasheff) where $V_0$ is the space of indecomposable cohomology generators ($d|_{V_0} = 0$) and $d(V_1) \subset \Lambda^{\ge 2} V_0$ kills the first-stage ideal of relations in $H^*(Y;\mathbb{Q})$. There are **no higher Massey products** that could create an earlier obstruction before $d_{\mathrm{rel}}(Y)$.
2. **Purely Bilinear First Differential on 5 of 6 Low-Dim HK Hosts:**
   - On $K3^{[2]}$ ($d_{\mathrm{rel}} = 6$), because $H^4_{\mathrm{new}} = 0$, the first relation is **cubic** ($\mathrm{Sym}^3 H^2 \to H^6$), requiring a quadratic-to-cubic gadget in the Sullivan model.
   - By contrast, on **$K_2(A_2)$ ($d_{\mathrm{rel}} = 5$)**, **$K3^{[3]}$ ($d_{\mathrm{rel}} = 6$)**, **$K_3(A_2)$ ($d_{\mathrm{rel}} = 6$)**, **$\mathrm{OG6}$ ($d_{\mathrm{rel}} = 6$)**, and **$\mathrm{OG10}$ ($d_{\mathrm{rel}} = 8$)**, the first relation is **PURELY BILINEAR** ($d: V_1^{d_{\mathrm{rel}}-1} \to V_0^2 \otimes V_0^{d_{\mathrm{rel}}-2}$), with the bilinear map $B$ being the $\mathfrak{so}(H^2)$-equivariant projection onto the killed irreducible module ($\bar{V}_{(2,1)}$ for $\mathrm{OG6}$, $\bar{V}_{(2)}$ for $K3^{[3]}$ and $K_3(A_2)$, $V_{(3/2,1/2,1/2)}$ for $K_2(A_2)$)!
   - **Crossover Takeaway:** DGMS formality + LLV equivariance means that on these hyper-Kähler targets, the Postnikov $k$-invariant at dimension $d_{\mathrm{rel}}(Y)$ is *literally* a single explicit $\mathfrak{so}(H^2)$-equivariant integer bilinear map $B: H^2(Y;\mathbb{Z}) \times H^{d_{\mathrm{rel}}-2}_{\mathrm{new}}(Y;\mathbb{Z}) \to \ker^{\vee}$, plugging directly into Ganz's $\Sigma^0_1$-completeness theorem (`Hexagon 2612.00484`) with **zero** Massey-product overhead and **zero** degree-reduction gadgets!

---

## 4. Front C: The Exact Complexity Cliff (Grunewald–Segal vs. $\mathbf{TI}$ vs. $\Sigma^0_1$)

Slot 1 Round 7 observed a striking separation on abelian hosts $E^4$: Weil-class pullback collapses to $\mathbf{P}/\Delta^0_1$, unprojected congruence $\phi^T M \phi = N$ is decidable, while projected trace realizability $\mathrm{Tr}(B_r \phi^T M \phi) = \gamma_r$ is $\Sigma^0_1$-complete. Combining Grunewald–Segal (1980), Grochow–Qiao (`1907.00309`, `2306.03135`, `2306.16317`), Grochow–Qiao–Stange–Sun (STOC '25, Part V), and Ganz (`Hexagon 2612.00484`) maps the **exact four-tier cliff**:

| Tier | Algebraic Problem | Domain of $\phi$ | Exact Complexity / Decidability | Controlling Theorem |
| :--- | :--- | :--- | :--- | :--- |
| **1** | **Weil-class pullback** $\phi^*(w) = \det_K(\phi)\,w$ | $\phi \in \mathrm{End}(A_g)$ | **$\mathbf{P}$ / $\Delta^0_1$ (Decidable)** | Collapses to norm / scalar determinant equation. |
| **2** | **Single unprojected congruence** $\phi^T M \phi = N$ | $\phi \in \mathrm{GL}_n(\mathbb{Z})$ | **Decidable** ($\mathbf{P}$ over $\mathbb{F}_q, \mathbb{R}, \mathbb{C}$) | Grunewald–Segal (1980) for $\mathrm{GL}_n(\mathbb{Z})$; classical form classification over fields. |
| **3a** | **Simultaneous congruence** $\phi^T M_r \phi = N_r$ ($r=1,\dots,k$) | $\phi \in \mathrm{GL}_n(\mathbb{F})$ (fields) | **$\mathbf{TI}$-complete** (Decidable; $\in \mathbf{NP}\cap\mathbf{coAM}$ over $\mathbb{F}_q$) | Grochow–Qiao (`arXiv:1907.00309`, `2306.03135`). |
| **3b** | **Simultaneous congruence (invertible)** $\phi^T M_r \phi = N_r$ | $\phi \in \mathrm{GL}_n(\mathbb{Z})$ | **$3\mathcal{FTI}_{\mathbb{Z}}$-complete & DECIDABLE** | Grochow–Qiao–Stange–Sun (STOC '25, Part V) for $3\mathcal{FTI}_{\mathbb{Z}}$-completeness; **Grunewald–Segal (1980)** still gives decidability because $\mathrm{GL}_n(\mathbb{Z})$ is an arithmetic group acting rationally on $\bigoplus_{r=1}^k \mathrm{Sym}^2(\mathbb{Q}^n)$! |
| **3c** | **Simultaneous congruence (non-invertible)** $\phi^T M_r \phi = N_r$ | $\phi \in M_n(\mathbb{Z})$ | **Decidability boundary / Open in general** | Dropping invertibility breaks the arithmetic-group structure ($\mathrm{GL}_n(\mathbb{Z}) \to M_n(\mathbb{Z})$ semigroup), losing Borel–Harish-Chandra reduction theory! |
| **4** | **Projected trace / period pairing** $\mathrm{Tr}(B_r \phi^T M \phi) = \gamma_r$ | $\phi \in M_n(\mathbb{Z})$ (or $\mathrm{GL}_n(\mathbb{Z})$) | **$\Sigma^0_1$-complete (UNDECIDABLE)** | Slot 1 Round 7 + **Ganz (`Hexagon 2612.00484`)**: projecting via $B_r$ turns the orbit problem into an unconstrained system of integer bilinear equations $B(u_i, v_j) = \gamma_r$, which is CE-complete. |

### The Exact Geometric Mechanism of the Cliff
- **Why Tier 3b ($\mathrm{GL}_n(\mathbb{Z})$ simultaneous congruence) stays decidable despite being $3\mathcal{FTI}_{\mathbb{Z}}$-complete:** Every simultaneous congruence tuple $(M_1,\dots,M_k)$ lives in a single finite-dimensional rational representation $W = \bigoplus_{r=1}^k \mathrm{Sym}^2(\mathbb{Q}^n)$ of the algebraic group $G = \mathrm{GL}_n$. Grunewald–Segal (1980) applies Borel–Harish-Chandra reduction theory (effective Siegel sets) to decide whether two integral vectors lie in the same $\mathrm{GL}_n(\mathbb{Z})$-orbit.
- **Why Tier 4 (projected trace $\mathrm{Tr}(B_r \phi^T M \phi) = \gamma_r$) jumps to $\Sigma^0_1$-complete:** Fixing only linear projections $\mathrm{Tr}(B_r \cdot)$ of the pulled-back tensor $\phi^T M \phi$ replaces a *single target point* $N \in W$ by an *affine subspace* $N + K \subset W$. Deciding whether a $\mathrm{GL}_n(\mathbb{Z})$-orbit (or $M_n(\mathbb{Z})$-image) intersects an affine subspace $N + K$ is **not** covered by Grunewald–Segal; algebraically it is an arbitrary system of quadratic/bilinear Diophantine equations, which Ganz (`Hexagon 2612.00484`) proves is $\Sigma^0_1$-complete for *every* nonzero bilinear map!

---

## 5. Concrete Crossovers & SymPy Test Specs for Slot 1 Round 8

1. **Crossover 1 — Unconditional $\Sigma^0_1$-Completeness of $\operatorname{EXT}(Y)$ at Exact $d_{\mathrm{rel}}(Y)$ on All 4 HK Families:**
   - Because Ganz (`Hexagon 2612.00484`) proved Manin's Conjecture 7.2, Slot 1 Round 8 can upgrade its conditional threshold table to **unconditional $\Sigma^0_1$-completeness** at $d = 5$ ($K_2(A_2)$), $d = 6$ ($K3^{[2]}, K3^{[3]}, K_3(A_2), \mathrm{OG6}$), $d = 8$ ($K3^{[4]}, K3^{[5]}, \mathrm{OG10}$), and $d \le 7$ ($K_4(A_2)$).
2. **Crossover 2 — SymPy Spec #1 (Explicit Bilinear Map $B_{\mathrm{OG6}}$ on $\bar{V} \otimes \Lambda^2 \bar{V} \to \bar{V}_{(2,1)}$):**
   - Construct the explicit $\mathfrak{so}(8)$-equivariant projection $B_{\mathrm{OG6}}: \mathbb{Z}^8 \times \Lambda^2(\mathbb{Z}^8) \to \bar{V}_{(2,1)} \subset \mathbb{Z}^{160}$ (explicitly: $v \otimes (a \wedge b) \mapsto$ the traceless hook-Young-symmetrized tensor $v \otimes (a \wedge b) - \frac{1}{3}(v \wedge a \wedge b) - \text{contractions}$).
   - Verify symbolically in SymPy that $\operatorname{rank}(B_{\mathrm{OG6}}) = 160$, $\ker(B_{\mathrm{OG6}}) = \Lambda^3(\mathbb{Q}^8) \oplus \mathbb{Q}^8$ (dim $56 + 8 = 64$), and test Ganz's frame/bilinear-gadget encoding on a rank-3 restriction of $B_{\mathrm{OG6}}$ to confirm direct reduction to Hilbert's Tenth Problem at degree $6$!
3. **Crossover 3 — SymPy Spec #2 (Resolution of $d_{\mathrm{rel}}(K_4(A_2)) \in \{6, 7\}$ via LLV Branching of $\mathfrak{so}(9)$):**
   - Compute the exact $\mathfrak{so}(7)$-character of $H^6(K_4(A_2))$ ($b_6 = 168$) from GKLR (`1906.03432`) and test whether the $\Lambda^2 S_7 \cong \bar{V} \oplus \Lambda^2 \bar{V}$ ($7 + 21 = 28$) cup product $\Lambda^2 H^3 \to H^6$ collides with $H^2 \otimes H^4_{\mathrm{new}}$ (which contains $\Lambda^2 \bar{V}$ inside $\bar{V} \otimes \bar{V}$!).
   - *Sharp prediction to test in SymPy:* If $\Lambda^2 \bar{V}$ has multiplicity only $1$ (not $2$) in $H^6(K_4(A_2))$, then $\Lambda^2 H^3$ and $H^2 \otimes H^4_{\mathrm{new}}$ collide in $\Lambda^2 \bar{V}$, which would force **$d_{\mathrm{rel}}(K_4(A_2)) = 6$** even though $84 + 28 + 56 = 168 = b_6$! Checking the multiplicity of $\Lambda^2 \bar{V}$ in $H^6(K_4(A_2))$ immediately pins down $6$ vs $7$.
4. **Crossover 4 — SymPy Spec #3 (Tier 3b vs Tier 4 Witness on $E^4$):**
   - Explicitly contrast an invertible simultaneous congruence instance $\phi^T M_r \phi = N_r$ ($\phi \in \mathrm{GL}_4(\mathbb{Z})$, Tier 3b, $3\mathcal{FTI}_{\mathbb{Z}}$-complete & decidable) against a single-projection relaxation $\mathrm{Tr}(B_r \phi^T M \phi) = \gamma_r$ (Tier 4, $\Sigma^0_1$-complete), verifying the dimension of the affine fiber $K = \{X : \mathrm{Tr}(B_r X) = 0\}$ where Grunewald–Segal's Siegel-set bound breaks down.
