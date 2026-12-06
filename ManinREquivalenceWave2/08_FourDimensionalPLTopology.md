# Crossover Theorems: 4D PL 2-Complex & Surface Extension vs. Manin $R$-Equivalence

Below are three self-checked, complete informal theorems bridging `FourDimensionalPLSurfaces` and `FourDimensionalEmbeddingConnectors` with `EightManinClassTheorems` and `UniversalManinREquivalence` (`2612.00539v1`), followed by a table of candidates examined and killed.

---

## Theorem 1: Quantitative Bridge Between 4D Fixed-Obstacle PL Disk Complexity, Manin $R$-Chain Length, and Stable-Map Degree

### Statement

Let $A \subset \mathbb{R}^4$ be a fixed finite rational PL polyhedron with connected complement $U = \mathbb{R}^4 \setminus A$. Let $P = \langle x_1, \dots, x_r \mid r_1, \dots, r_s \rangle$ be the finite presentation of $\pi_1(U)$ and $\gamma_w \colon S^1 \hookrightarrow U$ ($w \in F_r$) be the effective rational polygonal embeddings from `FourDimensionalPLSurfaces/DehnComplexity.md`, augmented if necessary by dummy generators with trivial relators so that $r \ge 2$, and with any freely trivial relators discarded. Let $H = \{(u,v) \in F_r \times F_r : q(u) = q(v)\}$ be the Mihailova subgroup for $q \colon F_r \twoheadrightarrow \pi_1(U)$, with symmetric generating set
$$S_H = \bigl\{(x_i, x_i)^{\pm 1} : 1 \le i \le r\bigr\} \cup \bigl\{(r_j, 1)^{\pm 1} : 1 \le j \le s\bigr\}.$$

Then there exist:
- a smooth projective, geometrically simply connected, canonically polarized variety $Y_A/\mathbb{Q}$ with an explicit very ample polarization $A_{\mathrm{pol}}$,
- a rational anchor $a \in Y_A(\mathbb{Q})$, a closed embedding $j \colon E^8 \hookrightarrow Y_A$ (for $E \colon y^2 = x^3 - 2$, $P_0 = (3,5)$), and an effective map $w \mapsto A_w b \in E^8(\mathbb{Q})$,
- a constant $C > 0$, and a total computable function $\Phi \colon \mathbb{N}^2 \to \mathbb{N}$,

such that for **every** characteristic-zero field $K/\mathbb{Q}$ and **every** word $w$ in $P$:

1. **(Exact equivalence over every $K/\mathbb{Q}$):**
   $$\gamma_w \text{ bounds an embedded PL disk in } \mathbb{R}^4 \setminus A \quad \Longleftrightarrow \quad j(A_w b) \in [a]_{R, Y_A(K)}.$$
2. **(Exact metric and stable-map degree identification):**
   Whenever these hold, the minimum $R$-chain length $\ell_{Y_A, K}(w)$ (the least number of $\mathbb{P}^1_K$-steps joining $a$ to $j(A_w b)$ in $Y_A(K)$) is independent of $K/\mathbb{Q}$ and equals the exact word length $\|(w, 1)\|_{S_H}$ in $H$. Moreover, if $w$ does not freely reduce to $1$ in $F_r$, then the minimum $A_{\mathrm{pol}}$-degree $d_{\min}(w)$ of a $K$-rational point in the two-point evaluation fibre $M^{(d)}_{Y_A}(w) \subset \overline{M}_{0,2}(Y_A, d)$ over $(a, j(A_w b))$ is likewise independent of $K/\mathbb{Q}$ and satisfies the exact identity
   $$d_{\min}(w) = 2\,\ell_{Y_A, K}(w) = 2\,\|(w, 1)\|_{S_H}.$$
3. **(Quantitative comparison with 4D PL disk triangle count):**
   Whenever $w = 1$ in $\pi_1(U)$, letting $D_A(w)$ be the minimum number of triangles in an embedded PL disk in $\mathbb{R}^4 \setminus A$ bounding $\gamma_w$, we have
   $$\ell_{Y_A, K}(w) \le C\bigl(D_A(w) + |w| + 1\bigr)^2 \qquad \text{and} \qquad D_A(w) \le \Phi\bigl(|w|,\, \ell_{Y_A, K}(w)\bigr).$$
4. **(Simultaneous nonrecursive blowup and Turing equivalence):**
   The extremal growth functions $n \mapsto \max_{|w| \le n,\, w = 1} D_A(w)$, $n \mapsto \max_{|w| \le n,\, w = 1} \ell_{Y_A, K}(w)$, and $n \mapsto \max_{|w| \le n,\, w = 1} d_{\min}(w)$ are pairwise Turing-equivalent (each Turing-equivalent to the word problem of $\pi_1(U)$). In particular, when $A \subset \mathbb{R}^4$ is the rational PL genus-$18$ ribbon surface of `FourDimensionalPLSurfaces/DehnComplexity.md` (via Gordon's Theorem 1.3), none of these functions admits a computable upper bound, whereas for any fixed bound $B$, both $D_A(w) \le B$ and $d_{\min}(w) \le B$ are uniformly decidable.

### Sources Combined
- `FourDimensionalPLSurfaces/DehnComplexity.md` (quantitative van Kampen area vs. PL disk triangle count; Gordon's genus-$18$ ribbon surface).
- `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix: graph variety $Z \subset Y$, Fermat-type hypersurface $D$ without rational curves through $p$, Mihailova action on $B_0 = E^8$, §8 polarization $A_{\mathrm{pol}}$).
- `UniversalManinREquivalence/UniversalRChains.md` (§4: Galois descent from coarse moduli points of $\overline{M}_{0,2}(Y,d)$ to $R$-chains).
- Standard literature: Lyndon–Schupp (*Combinatorial Group Theory*, Ch. V, van Kampen lemma); Mihailova (1958); Hudson (*Piecewise Linear Topology*, Ch. 6); Gordon (Theorem 1.3).

### Proof

**Step 1 (Presentation normalization and van Kampen–Mihailova metric comparison).**
Discarding any relator $r_j$ that freely reduces to $1$ in $F_r$ does not change $\pi_1(U)$ or $\operatorname{Area}_P(w)$ (since a trivial relator contributes no nontrivial boundary). If the original presentation from `DehnComplexity.md` has fewer than $2$ generators, adjoin dummy generators $y_1, y_2$ with relators $y_1, y_2$; for every word $w$ in the original generators, $\operatorname{Area}_P(w)$ is unchanged (deleting dummy letters from any van Kampen diagram yields a valid diagram over the original presentation with no more $2$-cells). Thus $r \ge 2$ and every $r_j$ is nontrivial in $F_r$. Let $L_P = \max(1, \max_{1 \le j \le s} |r_j|)$.

We claim that for every $w \in F_r$ with $q(w) = 1$ in $\pi_1(U)$,
$$\operatorname{Area}_P(w) \;\le\; \|(w, 1)\|_{S_H} \;\le\; L_P\bigl(\operatorname{Area}_P(w) + |w| + 1\bigr)^2.$$

*Lower bound:* Write $(w, 1) = s_1 \cdots s_L$ with $s_t \in S_H$ and $L = \|(w, 1)\|_{S_H}$. Grouping consecutive diagonal generators $(x_i, x_i)^{\pm 1}$ yields
$$(w, 1) = (u_0, u_0)(r_{j_1}^{\varepsilon_1}, 1)(u_1, u_1) \cdots (r_{j_k}^{\varepsilon_k}, 1)(u_k, u_k),$$
where $k \le L$ is the number of relator-generator factors and $u_0, \dots, u_k \in F_r$. Comparing the second coordinates gives $u_0 u_1 \cdots u_k = 1$ in $F_r$. Setting $g_\alpha = u_0 u_1 \cdots u_{\alpha - 1}$ for $1 \le \alpha \le k$, we have $(u_0 \cdots u_{k-1})^{-1} = u_k$ in $F_r$, so the product telescopes in the first coordinate to
$$w = u_0 r_{j_1}^{\varepsilon_1} u_1 \cdots r_{j_k}^{\varepsilon_k} u_k = \prod_{\alpha=1}^k g_\alpha r_{j_\alpha}^{\varepsilon_\alpha} g_\alpha^{-1} \quad \text{in } F_r.$$
(If $k = 0$, then $w = u_0 = 1$ in $F_r$ and $\operatorname{Area}_P(w) = 0 \le L$.) By van Kampen's lemma, $\operatorname{Area}_P(w) \le k \le L = \|(w, 1)\|_{S_H}$.

*Upper bound:* Let $k = \operatorname{Area}_P(w)$. If $k = 0$, then $w = 1$ in $F_r$, so $\|(w,1)\|_{S_H} = 0$ and the bound holds. For $k \ge 1$, take a reduced van Kampen diagram $\Delta$ for $w$ with $k$ bounded $2$-cells and outer boundary walk of length $|w|$. Each edge of $\Delta$ has two sides, each lying either on the outer boundary walk or on the boundary of a bounded $2$-cell, so
$$2\,E(\Delta) = |w| + \sum_{f} |\partial f| \le |w| + k L_P \implies E(\Delta) \le \tfrac{1}{2}(k L_P + |w|).$$
Choose a spanning tree $T$ of the $1$-skeleton $\Delta^{(1)}$ rooted at the basepoint $v_0$ of the outer boundary walk. By standard boundary-peeling induction along a dual spanning tree of $\Delta$, we express $w = \prod_{\alpha=1}^k g_\alpha r_{j_\alpha}^{\varepsilon_\alpha} g_\alpha^{-1}$ in $F_r$, where each $g_\alpha$ is read along the unique simple path in $T$ from $v_0$ to a boundary vertex of the $\alpha$-th $2$-cell. Thus $|g_\alpha| \le E(T) \le E(\Delta) \le \frac{1}{2}(k L_P + |w|)$. In $H$,
$$(w, 1) = \prod_{\alpha=1}^k (g_\alpha, g_\alpha)(r_{j_\alpha}, 1)^{\varepsilon_\alpha}(g_\alpha, g_\alpha)^{-1},$$
which has $S_H$-word length at most
$$\sum_{\alpha=1}^k \bigl(2|g_\alpha| + 1\bigr) \le k\bigl(k L_P + |w| + 1\bigr) \le L_P\bigl(k + |w| + 1\bigr)^2.$$

**Step 2 (Construction of $Y_A/\mathbb{Q}$ and exact $R$-chain length).**
Follow the Appendix of `EightManinClassTheorems/EightManinClassTheorems.md` using $B_0 = E^8$ (with $E \colon y^2 = x^3 - 2$, $P_0 = (3,5)$ of infinite order, and $b = ((P_0, O), (O, P_0)) \oplus ((P_0, O), (O, P_0)) \in E^8(\mathbb{Q})$), the faithful embedding $F_r \hookrightarrow \mathrm{SL}_2(\mathbb{Z})$ generated by $V_1^i U V_1^{-i}$ ($1 \le i \le r$), the coordinatewise action of $D_0 = F_r \times F_r$ on $B_0 = E^8$, and the finite nonempty list of automorphisms
$$S_H^+ = \bigl\{(x_i, x_i) : 1 \le i \le r\bigr\} \cup \bigl\{(r_j, 1) : 1 \le j \le s\bigr\}$$
(omitting the $E^2$ factor and scalar isogenies). Let $Z \subset \mathbb{P}^m$ be the resulting graph variety with vertex subvariety $j \colon B_0 \hookrightarrow Z$, and let $Y_A \subset \mathbb{P}^m \times D$ be the smooth projective, geometrically simply connected, canonically polarized variety containing $Z = Y_A \cap (\mathbb{P}^m \times \{p\})$ scheme-theoretically, polarized by $A_{\mathrm{pol}} = (\mathcal{O}_{\mathbb{P}^m}(1) \boxtimes H_0)|_{Y_A}$ (as in `EightManinClassTheorems.md`, Appendix). Set $a = j(b) \in Y_A(\mathbb{Q})$, and write $A_w$ for the action of $(w, 1) \in D_0$ on $B_0$.

Fix any field $K/\mathbb{Q}$. Because $D$ has no nonconstant rational curves through $p$ over any extension of $\mathbb{Q}$ (and in particular over $\overline{K}$), every rational curve in $Y_{A, K}$ meeting $Z_K$ lies entirely in $Z_K$. By the Appendix of `EightManinClassTheorems.md`, every nonconstant $\mathbb{P}^1_K \to Z_K$ stays in a single edge image $C_{s, x}$ ($s \in S_H^+$, $x \in B_0(K)$), and distinct edge interiors are disjoint. Since $P_0$ has infinite order in $E(K)$ and $b$ encodes two copies of the $2 \times 2$ identity matrix, the orbit map $D_0 \to B_0(K)$, $h \mapsto h \cdot b$, is injective. Because every $s \in S_H^+$ is a nontrivial element of $D_0$, $s$ has no fixed points in $D_0 \cdot b$. Hence every edge $C_{s, x}$ incident to a vertex $j(x)$ with $x \in H \cdot b$ has distinct endpoints $j(x) \neq j(sx)$ and is an embedded smooth conic of $A_{\mathrm{pol}}$-degree $2$, isomorphic to $\mathbb{P}^1_K$ over $K$ (since it has a $\mathbb{Q}$-rational endpoint).

Now let $f_1, \dots, f_L \colon \mathbb{P}^1_K \to Y_{A, K}$ be any $R$-chain of nonconstant steps from $a = j(b)$ to $j(A_w b)$. Because distinct edge interiors are disjoint, any maximal contiguous block of steps whose junction points lie in the interior of a single edge $C_{s, x}$ starts and ends at vertices in $\{j(x), j(sx)\}$ and thus accounts for at most one undirected edge step in the Cayley graph $\operatorname{Cay}(H, S_H)$ identified with $H \cdot b$. Consequently, $j(A_w b) \in [a]_{R, Y_A(K)}$ if and only if $(w, 1) \in H$, i.e., $q(w) = 1$ in $\pi_1(U)$, which by `DehnComplexity.md` holds if and only if $\gamma_w$ bounds an embedded PL disk in $\mathbb{R}^4 \setminus A$. Moreover, $\|(w, 1)\|_{S_H} \le L$. Conversely, any shortest word of length $L = \|(w, 1)\|_{S_H}$ in $S_H$ gives a chain of $L$ smooth conics over $\mathbb{Q}$ joining $a$ to $j(A_w b)$. Thus $\ell_{Y_A, K}(w) = \|(w, 1)\|_{S_H}$, independent of $K/\mathbb{Q}$.

**Step 3 (Exact stable-map degree identity).**
Assume $w$ does not freely reduce to $1$ in $F_r$, so $A_w b \neq b$ and $L := \ell_{Y_A, K}(w) \ge 1$. A shortest walk in $(H \cdot b, S_H^+)$ of length $L$ consists of $L$ smooth conics over $\mathbb{Q}$ of $A_{\mathrm{pol}}$-degree $2$; gluing them into a chain of $L$ copies of $\mathbb{P}^1_{\mathbb{Q}}$ with the two endpoints marked gives a genus-zero stable map over $\mathbb{Q}$ of degree $2L$, hence a point of $M^{(2L)}_{Y_A}(w)(\mathbb{Q}) \subset M^{(2L)}_{Y_A}(w)(K)$. Thus $d_{\min}(w) \le 2L$.

Conversely, suppose $M^{(d)}_{Y_A}(w)(K) \neq \varnothing$. A $K$-point of the coarse moduli space gives a Galois-invariant isomorphism class of a geometric stable map $f \colon C \to Y_{A, \overline{K}}$ of $A_{\mathrm{pol}}$-degree $d$ with marked points mapping to $a$ and $j(A_w b)$. As in `UniversalRChains.md` §4, let $C_{i_1}, \dots, C_{i_t}$ be the nonconstant components along the unique ordered path in the dual tree of $C$ joining the two marked components. Since $f$ starts at $a \in Z_{\overline{K}}$, every $f(C_{i_\alpha})$ lies in $Z_{\overline{K}}$ and therefore maps nonconstantly onto a single edge conic $C_{s_\alpha, x_\alpha}$ of $A_{\mathrm{pol}}$-degree $2$ (as all vertices visited lie in $H \cdot b$, where no edge is a loop). Hence $\deg_{A_{\mathrm{pol}}}(f|_{C_{i_\alpha}}) \ge 2$ for each $\alpha$, so $d \ge 2t$. On the other hand, collapsing contiguous blocks inside the same edge conic yields a walk in $\operatorname{Cay}(H, S_H)$ of length at most $t$ from $1$ to $(w, 1)$, so $L = \|(w, 1)\|_{S_H} \le t \le d/2$, i.e., $d \ge 2L$. Therefore $d_{\min}(w) = 2L = 2\,\|(w, 1)\|_{S_H}$ over every $K/\mathbb{Q}$.

**Step 4 (Quantitative comparison and nonrecursive blowup).**
By `DehnComplexity.md`, there exist a constant $C_1 > 0$ and a total computable function $F \colon \mathbb{N}^2 \to \mathbb{N}$ such that for every null word $w$ of $P$,
$$\operatorname{Area}_P(w) \le C_1\bigl(D_A(w) + |w| + 1\bigr) \qquad \text{and} \qquad D_A(w) \le F\bigl(|w|,\, \operatorname{Area}_P(w)\bigr).$$
In `DehnComplexity.md`, $F(n, s)$ is defined as the maximum of $D_A(u)$ over the finite set of null words $u$ with $|u| \le n$ and $\operatorname{Area}_P(u) \le s$, so $F(n, s)$ is monotone nondecreasing in $s$. Combining this with Step 1 and Step 2 gives
$$\ell_{Y_A, K}(w) \le L_P\bigl(C_1(D_A(w) + |w| + 1) + |w| + 1\bigr)^2 \le C\bigl(D_A(w) + |w| + 1\bigr)^2$$
for $C := L_P(C_1 + 1)^2$, and
$$D_A(w) \le F\bigl(|w|,\, \operatorname{Area}_P(w)\bigr) \le F\bigl(|w|,\, \ell_{Y_A, K}(w)\bigr),$$
giving (3) with $\Phi = F$.

For (4), fix $B \in \mathbb{N}$: deciding $D_A(w) \le B$ is computable by Tarski's decision procedure for real closed fields (`DehnComplexity.md`), and deciding $d_{\min}(w) \le B$ reduces to testing whether $(w, 1)$ appears among the finitely many words of length $\le \lfloor B/2 \rfloor$ in $S_H$ (freely reducing both coordinates in $F_r$). Hence an oracle for any of the three extremal growth functions decides the word problem of $\pi_1(U)$, and conversely an oracle for the word problem computes all three by finding all null words of length $\le n$ and applying the bounded decision tests. For Gordon's genus-$18$ ribbon surface, $\pi_1(U)$ has unsolvable word problem (`DehnComplexity.md`), so none of the three functions has a computable upper bound. $\blacksquare$

### Why New
Rather than merely noting that both 4D PL disk extension and Manin $R$-equivalence can be undecidable, Theorem 1 constructs a direct, unconditional, functorial bridge $A \mapsto Y_A$ valid for *every* rational PL obstacle $A \subset \mathbb{R}^4$ and *every* characteristic-zero field $K/\mathbb{Q}$, proving that the Mihailova subgroup word metric simultaneously controls 4D PL disk triangle count $D_A(w)$ (quadratically below, computably above), Manin $R$-chain length $\ell_{Y_A, K}(w)$ (exact equality), and minimal stable-map degree $d_{\min}(w)$ (exact factor of $2$).

### Weakest Step
The upper bound $D_A(w) \le \Phi(|w|, \ell_{Y_A, K}(w))$ inherits the non-explicit total computable function $\Phi = F$ from `DehnComplexity.md` (which searches over triangulations via real-closed-field quantifier elimination), whereas the reverse bound $\ell_{Y_A, K}(w) \le C(D_A(w) + |w| + 1)^2$ is explicit and quadratic. Making $\Phi$ primitive recursive or elementary would require an effective bound on PL isotopy extension in codimension three.

---

## Theorem 2: Direct Manin-Incidence and Commuting-Unipotent Realization of the Minimum-Genus Spectrum in Class-Two Nilpotent 4-Manifolds

### Statement

Let $Y/\mathbb{Q}$ be the fixed smooth projective, geometrically simply connected, canonically polarized variety of `EightManinClassTheorems/EightManinClassTheorems.md`, with rational anchor $a \in Y(\mathbb{Q})$ and square-orbit embedding $i \colon E^2 \hookrightarrow Y$ (for $E \colon y^2 = x^3 - 2$, $P = (3,5)$). Fix an integer $r \ge 2$ and a sublattice $K \subset \bigwedge^2 \mathbb{Z}^r \cong \operatorname{Alt}_r(\mathbb{Z})$ of rank $q \ge 0$ with $\mathbb{Z}$-basis $K_1, \dots, K_q$. For each integer $g \ge 0$, set
$$d_g := 2gr + q + 2g\binom{r}{2}, \qquad N_g := 2gr + q + (4g+1)\binom{r}{2}.$$

Then there exists an explicit closed subvariety
$$\mathcal{F}_{r, K, g} \subset Y^{N_g} \times E^{\binom{r}{2}},$$
constructed directly from bilinear wedge relations (without Matiyasevich's theorem), smooth and proper over $E^{\binom{r}{2}}$, isomorphic over $E^{\binom{r}{2}}$ to $E^{2d_g} \times E^{\binom{r}{2}}$, whose fibres in $(E^2)^{N_g} \subset Y^{N_g}$ are translates of a single connected abelian subvariety, such that:

1. **(Field-independent alternating rank-completion locus):**
   For **every** characteristic-zero field $K'/\mathbb{Q}$, the Manin-incidence parameter locus
   $$\Sigma_{r, K, g}(K') := \left\{ t \in E^{\binom{r}{2}}(K') : \mathcal{F}_{r, K, g, t}(K') \cap [a^{N_g}]_{R, Y^{N_g}(K')} \neq \varnothing \right\}$$
   is independent of $K'/\mathbb{Q}$, consists exclusively of $\mathbb{Q}$-rational points in $(\mathbb{Z} P)^{\binom{r}{2}}$, and equals
   $$\Sigma_{r, K, g}(K') = \left\{ Z \cdot P : Z \in \operatorname{Alt}_r(\mathbb{Z}),\; (Z + K) \cap \operatorname{Alt}_r^{\le 2g}(\mathbb{Z}) \neq \varnothing \right\},$$
   where $\operatorname{Alt}_r^{\le 2g}(\mathbb{Z})$ denotes integral alternating $r \times r$ matrices of rational rank at most $2g$.
2. **(Exact minimum-genus readout in free and non-free class-two nilpotent 4-manifolds):**
   - *Free case ($\pi_1(U) \cong N_{r,2}$):* For any fixed subgroup $L = \sum_{j=1}^\ell \mathbb{Z} v_j \subset \mathbb{Z}^r$ with $\sum_{j=1}^\ell v_j = 0$, taking $K = \mathbb{Z}^r \wedge L$, the minimum genus $g_{\min}(Z; L)$ of a connected oriented embedded PL surface in $U$ bounding a disjoint interior link with abelian classes $v_1, \dots, v_\ell$ and central product $Z \in \bigwedge^2 \mathbb{Z}^r$ is
     $$g_{\min}(Z; L) = \min \left\{ g \in \{0, 1, \dots, \lfloor r/2 \rfloor\} : Z \cdot P \in \Sigma_{r, \mathbb{Z}^r \wedge L, g}(K') \right\},$$
     and every locus $\Sigma_{r, \mathbb{Z}^r \wedge L, g}(K')$ is **computably decidable**.
   - *Non-free case ($\pi_1(M_G) \cong G = N_{r,2}/K$):* Realizing $G = N_{r,2}/K$ as the fundamental group of the interior of a compact PL 4-dimensional $0,1,2$-handlebody $M_G$, the minimum genus $g_{\min}(\gamma_Z; M_G)$ of an embedded connected oriented PL surface in $M_G$ bounding a single interior PL circle $\gamma_Z$ representing $Z + K \in [G, G]$ is
     $$g_{\min}(\gamma_Z; M_G) = \min \left\{ g \in \{0, 1, \dots, \lfloor r/2 \rfloor\} : Z \cdot P \in \Sigma_{r, K, g}(K') \right\}.$$
3. **(Exact alignment of the genus-$0$/genus-$1$ topological cutoff with the rank-$1$/rank-$2$ commuting-unipotent cutoff):**
   For every $r, K, g$, there exist a finite-dimensional $\mathbb{Q}$-vector space $W_g$, an integral vector $b_0 \in W_g$, pairwise commuting integral matrices $U_i = I + N_i$ with $N_i^2 = 0$, a fixed rational subspace $V_g \subset W_g$, a fixed vector $v_0 \in W_g$, and an explicit linear map $\Lambda_g \colon \operatorname{Alt}_r(\mathbb{Q}) \to W_g$, such that for all $Z \in \operatorname{Alt}_r(\mathbb{Z})$ and every $K'/\mathbb{Q}$,
   $$Z \cdot P \in \Sigma_{r, K, g}(K') \quad \Longleftrightarrow \quad \bigl\{U_1^{a_1} \cdots U_m^{a_m} b_0 : a_i \in \mathbb{Z}\bigr\} \cap \bigl(v_0 + \Lambda_g(Z) + V_g\bigr) \neq \varnothing$$
   (and equivalently with $a_i \in \mathbb{N}$), where:
   - at **$g = 0$** (embedded PL disk), every $N_i$ satisfies **$\operatorname{rank}(N_i) \le 1$** (and $\mathcal{F}_{r, K, 0}$ has no multiplication slots), placing it in the decidable linear/Presburger regime of `EightManinClassTheorems.md` Appendix;
   - at **$g \ge 1$** (embedded genus-$g$ surface), every $N_i$ satisfies **$\operatorname{rank}(N_i) \le 2$**;
   - when $K = K_{\mathrm{Rom}}$ is the central relation sublattice of Roman'kov's class-two nilpotent group (`AlternatingCompletion.md`), $\Sigma_{r, K_{\mathrm{Rom}}, 0}(K')$ is **decidable** (rank-$1$ unipotent / disk extension) whereas $\Sigma_{r, K_{\mathrm{Rom}}, 1}(K')$ is **undecidable** (rank-$2$ unipotent / once-punctured-torus extension).

### Sources Combined
- `FourDimensionalPLSurfaces/AlternatingCompletion.md` (alternating Smith form, computable minimum genus in $N_{r,2}$ complements, Roman'kov's undecidable rank-$2$ completion and genus-$0$ vs. genus-$1$ 4-manifold dichotomy).
- `EightManinClassTheorems/EightManinClassTheorems.md` (§1: square-orbit slot encoding on $Y^N$; Appendix: commuting square-zero unipotent matrix realization and rank-$1$ vs. rank-$2$ cutoff).
- Standard literature: Newman / alternating Smith normal form; Roman'kov (2016); Hudson (*Piecewise Linear Topology*, Ch. 6).

### Proof

**Step 1 (Direct Manin-incidence family $\mathcal{F}_{r, K, g}$).**
By alternating Smith form (`AlternatingCompletion.md`), an integral alternating $r \times r$ matrix has rational rank at most $2g$ if and only if it is a sum of $g$ elementary wedges $\sum_{s=1}^g x^{(s)} \wedge y^{(s)}$ with $x^{(s)}, y^{(s)} \in \mathbb{Z}^r$. Hence $(Z + K) \cap \operatorname{Alt}_r^{\le 2g}(\mathbb{Z}) \neq \varnothing$ if and only if there exist integers $n_1, \dots, n_q$, $x^{(s)}_\alpha, y^{(s)}_\alpha$ ($1 \le s \le g$, $1 \le \alpha \le r$), and auxiliary product integers $p_{s, \alpha, \beta}$ ($1 \le s \le g$, $1 \le \alpha \neq \beta \le r$) satisfying
$$p_{s, \alpha, \beta} = x^{(s)}_\alpha y^{(s)}_\beta \qquad (1 \le s \le g,\; \alpha \neq \beta)$$
and
$$Z_{\alpha\beta} + \sum_{c=1}^q n_c (K_c)_{\alpha\beta} - \sum_{s=1}^g \bigl(p_{s, \alpha, \beta} - p_{s, \beta, \alpha}\bigr) = 0 \qquad (1 \le \alpha < \beta \le r).$$

There are $d_g = 2gr + q + 2g\binom{r}{2}$ integer variables in total. Take independent pairs $(z_h, w_h) \in E^2$ ($1 \le h \le d_g$) indexing these variables (written $z_{n_c}, z_{x^{(s)}_\alpha}, z_{y^{(s)}_\alpha}, z_{p_{s,\alpha,\beta}}$ and their partner $w$-coordinates), and take base coordinates $t = (t_{\alpha\beta})_{1 \le \alpha < \beta \le r} \in E^{\binom{r}{2}}$. Define the morphism $\psi \colon E^{2d_g} \times E^{\binom{r}{2}} \to (E^2)^{N_g} \times E^{\binom{r}{2}}$ (with $N_g = d_g + 2g\binom{r}{2} + \binom{r}{2} = 2gr + q + (4g+1)\binom{r}{2}$) whose $N_g$ slots in $E^2$ are:
1. the $d_g$ variable slots $(z_h, w_h)$ ($1 \le h \le d_g$);
2. the $2g\binom{r}{2}$ multiplication slots
   $$\bigl(z_{x^{(s)}_\alpha} + z_{y^{(s)}_\beta},\; w_{x^{(s)}_\alpha} + w_{y^{(s)}_\beta} + 2 z_{p_{s, \alpha, \beta}}\bigr) \qquad (1 \le s \le g,\; \alpha \neq \beta);$$
3. the $\binom{r}{2}$ affine-linear slots
   $$\left(O,\; t_{\alpha\beta} + \sum_{c=1}^q (K_c)_{\alpha\beta} z_{n_c} - \sum_{s=1}^g \bigl(z_{p_{s,\alpha,\beta}} - z_{p_{s,\beta,\alpha}}\bigr)\right) \qquad (1 \le \alpha < \beta \le r),$$
   where integer coefficients act as elliptic multiplication maps on $E$.

Set $\mathcal{F}_{r, K, g} := (i^{N_g} \times \mathrm{id})(\psi(E^{2d_g} \times E^{\binom{r}{2}})) \subset Y^{N_g} \times E^{\binom{r}{2}}$. Because the projection of $\psi$ onto its first $d_g$ slots and the base $E^{\binom{r}{2}}$ is the identity, $\psi$ is a graph morphism and hence a closed immersion; since $i \colon E^2 \hookrightarrow Y$ is a closed embedding, $\mathcal{F}_{r, K, g}$ is closed in $Y^{N_g} \times E^{\binom{r}{2}}$, smooth and proper over $E^{\binom{r}{2}}$, and isomorphic to $E^{2d_g} \times E^{\binom{r}{2}}$ over $E^{\binom{r}{2}}$. Each slot map is a homomorphism of abelian varieties plus a translation by $t$ in the last $\binom{r}{2}$ slots, so every fibre in $(E^2)^{N_g}$ is a translate of the single connected abelian subvariety $\psi(E^{2d_g} \times \{O\})$. (Note that this holds verbatim even in the edge case $g = 0, q = 0$, where $d_0 = 0$, $N_0 = \binom{r}{2}$, and $\mathcal{F}_{r, 0, 0}$ is the graph of $t \mapsto (i(O, t_{\alpha\beta}))_{\alpha < \beta}$.)

Now let $K'/\mathbb{Q}$ be any characteristic-zero field. As in `EightManinClassTheorems.md` §1, Manin $R$-equivalence in $Y^{N_g}(K')$ is coordinatewise, and $i(x, y) \in [a]_{R, Y(K')} \iff (x, y) = (mP, m^2 P)$ for a unique $m \in \mathbb{Z}$. Thus a point of $\mathcal{F}_{r, K, g, t}(K')$ lies in $[a^{N_g}]_{R, Y^{N_g}(K')}$ if and only if:
- by slots (1), each $(z_h, w_h) = (m_h P, m_h^2 P)$ for a unique integer $m_h \in \mathbb{Z}$;
- by slots (2), $2(m_{x^{(s)}_\alpha} m_{y^{(s)}_\beta} - m_{p_{s, \alpha, \beta}})P = O$, which is equivalent to $m_{p_{s, \alpha, \beta}} = m_{x^{(s)}_\alpha} m_{y^{(s)}_\beta}$ because $P \in E(\mathbb{Q}) \subset E(K')$ has infinite order;
- by slots (3), since $i(O, v) \in [a]_{R, Y(K')} \iff v = O$, we have
  $$t_{\alpha\beta} = \left(\sum_{s=1}^g \bigl(m_{x^{(s)}_\alpha} m_{y^{(s)}_\beta} - m_{x^{(s)}_\beta} m_{y^{(s)}_\alpha}\bigr) - \sum_{c=1}^q m_{n_c}(K_c)_{\alpha\beta}\right) P.$$

In particular, any $t \in \Sigma_{r, K, g}(K')$ is automatically of the form $Z \cdot P$ with $Z \in \operatorname{Alt}_r(\mathbb{Z})$ satisfying $(Z + K) \cap \operatorname{Alt}_r^{\le 2g}(\mathbb{Z}) \neq \varnothing$, and conversely any such $Z$ yields an explicit $\mathbb{Q}$-rational witness in $\mathcal{F}_{r, K, g, Z \cdot P}(\mathbb{Q}) \cap [a^{N_g}]_{R, Y^{N_g}(\mathbb{Q})}$. This proves (1).

**Step 2 (Minimum-genus readout in class-two nilpotent 4-manifolds).**
For the free class-two nilpotent 4-manifold $U$ ($\pi_1(U) \cong N_{r,2}$) and a link with abelian classes $v_1, \dots, v_\ell$ summing to $0$ and spanning $L = \sum \mathbb{Z} v_j$, `AlternatingCompletion.md` proves that an embedded connected oriented PL surface of genus $g$ bounding the link exists in $U$ if and only if $(Z + \mathbb{Z}^r \wedge L) \cap \operatorname{Alt}_r^{\le 2g}(\mathbb{Z}) \neq \varnothing$, and gives a decision algorithm for every $g \ge 0$ (even when $L$ is nonsaturated). Since every $Z \in \operatorname{Alt}_r(\mathbb{Z})$ has rank $\le 2\lfloor r/2 \rfloor$, $g_{\min}(Z; L) \le \lfloor r/2 \rfloor$.

For a non-free central quotient $G = N_{r,2}/K$ realized as $\pi_1(M_G)$ of a compact PL 4-dimensional $0,1,2$-handlebody interior $M_G$, let $\gamma_Z \subset M_G$ represent $h = Z + K \in [G, G] \le Z(G)$. Because $h$ is central in $G$, all its conjugates equal $h$. If $\gamma_Z$ bounds an embedded oriented surface $\Sigma_{g, 1} \subset M_G$, then $h$ is a product of $g$ commutators in $G$; lifting the commutator factors to $N_{r,2}$ shows $Z + K$ contains a sum of $g$ elementary wedges, i.e., a matrix in $\operatorname{Alt}_r^{\le 2g}(\mathbb{Z})$. Conversely, any matrix in $(Z + K) \cap \operatorname{Alt}_r^{\le 2g}(\mathbb{Z})$ is a sum of $g$ elementary wedges by alternating Smith form, giving a homomorphism $\pi_1(\Sigma_{g, 1}) \to G$ sending $\partial \Sigma_{g, 1}$ to $h$, which is realized by an embedded PL surface in $M_G$ bounding $\gamma_Z$ via graph-spine thickening and codimension-three PL isotopy extension (`AlternatingCompletion.md`). Combining with (1) proves (2).

**Step 3 (Commuting-unipotent realization and rank-$1$ vs. rank-$2$ cutoff).**
*Case $g = 0$:* Take $W_0 = \mathbb{Q} e_0 \oplus \operatorname{Alt}_r(\mathbb{Q})$ with $b_0 = v_0 = e_0$, $V_0 = \{0\}$, and $\Lambda_0(Z) = -Z$. For each $1 \le c \le q$, define $N_c \in \operatorname{End}(W_0)$ by $N_c(e_0) = K_c$ and $N_c|_{\operatorname{Alt}_r(\mathbb{Q})} = 0$. Then $N_c N_{c'} = 0$ for all $c, c'$ (so $U_c = I + N_c$ pairwise commute and $N_c^2 = 0$), $\operatorname{rank}(N_c) \le 1$, and
$$U_1^{n_1} \cdots U_q^{n_q} e_0 = e_0 + \sum_{c=1}^q n_c K_c,$$
which hits $e_0 - Z$ if and only if $Z + \sum_{c=1}^q n_c K_c = 0$, i.e., $Z \in K$. (For $a_i \in \mathbb{N}$, include both $I + N_c$ and $I - N_c$; all still pairwise commute, have square zero, and have rank $\le 1$.)

*Case $g \ge 1$:* Use the block construction of `EightManinClassTheorems.md` Appendix. Assign a $2$-dimensional block $(e_0, e_1)$ (rank-$1$, square-zero) to each of the $q + 2gr$ variables $n_c, x^{(s)}_\alpha, y^{(s)}_\alpha$, and a $4$-dimensional clock block $(e_0, e_1, e_2, e_{12})$ (with two commuting rank-$2$, square-zero operators $N_a, N_b$) to each of the $2g\binom{r}{2}$ products $p_{s, \alpha, \beta} = x^{(s)}_\alpha y^{(s)}_\beta$ ($1 \le s \le g$, $\alpha \neq \beta$). (For $a_i \in \mathbb{N}$, represent each signed variable as $p_h - q_h$ using two $2$-dimensional blocks and four $4$-dimensional blocks per product, as in `EightManinClassTheorems.md` Appendix.) Set $b_0$ to the sum of the $e_0$-vectors of all blocks. On the ambient coordinates of $W_g$, impose the linear target equations matching each clock block's $(e_1, e_2)$-coordinates to $(x^{(s)}_\alpha, y^{(s)}_\beta)$ and, for each $1 \le \alpha < \beta \le r$,
$$Z_{\alpha\beta} + \sum_{c=1}^q (K_c)_{\alpha\beta} n_c - \sum_{s=1}^g \bigl(p_{s, \alpha, \beta} - p_{s, \beta, \alpha}\bigr) = 0.$$
Every input-matching equation pivots on the clock block's $e_1$- or $e_2$-coordinate, and each $(\alpha, \beta)$-equation pivots uniquely on $p_{1, \alpha, \beta}$ (coefficient $-1$), which occurs in no other equation. Setting all remaining free coordinates to $0$ yields $v_0 + \Lambda_g(Z)$ (with $v_0 = b_0$ and $\Lambda_g(Z)$ placing $Z_{\alpha\beta}$ in the $p_{1, \alpha, \beta}$-coordinate) plus the fixed homogeneous solution subspace $V_g$. Orbit intersection holds if and only if the bilinear wedge system is solvable in $\mathbb{Z}$, i.e., $Z \cdot P \in \Sigma_{r, K, g}(K')$.

Finally, for Roman'kov's sublattice $K = K_{\mathrm{Rom}}$ (`AlternatingCompletion.md`), deciding $Z \in K_{\mathrm{Rom}}$ is decidable (linear lattice membership / decidable word problem of finitely generated nilpotent groups), while deciding $(Z + K_{\mathrm{Rom}}) \cap \operatorname{Alt}_r^{\le 2}(\mathbb{Z}) \neq \varnothing$ is undecidable. $\blacksquare$

### Why New
Theorem 2 bypasses Matiyasevich's theorem completely to construct an explicit, low-complexity smooth proper family $\mathcal{F}_{r, K, g} \subset Y^{N_g} \times E^{\binom{r}{2}}$ realizing the exact minimum-genus spectrum of embedded PL surfaces in class-two nilpotent 4-manifolds over *every* $K'/\mathbb{Q}$, and proves that the topological genus-$0$ vs. genus-$1$ decidability jump in Roman'kov's 4-manifold aligns *precisely* with the rank-$1$ vs. rank-$2$ commuting-unipotent cutoff of `EightManinClassTheorems.md` Appendix.

### Weakest Step
In the non-free case $G = N_{r,2}/K$, `AlternatingCompletion.md` realizes $G$ as $\pi_1(M_G)$ of an abstract compact PL 4-dimensional $0,1,2$-handlebody interior $M_G$, not necessarily embedded in $\mathbb{R}^4$. Whether an undecidable rank-$2$ alternating completion sublattice $K$ can arise from a complement in $\mathbb{R}^4$ remains open.

---

## Theorem 3: Linear Height-to-Triangulation Lower Bound Between 4D PL Word-Cylinder Extensions and Degree-4 Manin Stable-Map Witnesses

### Statement

Let $A_0 \subset \mathbb{R}^4$ be the fixed rational PL genus-$2$ capped anchor with anchor spheres $S_A, S_B \subset A_0$, fixed interior probe circles $\alpha, \beta$ (of period vectors $(1,0)$ and $(0,1)$), and fixed sequence of small contractible interior circles $\{c_\nu\}_{\nu \ge 1}$ from `FourDimensionalPLSurfaces/WordCylinders.md`. Let $M_0$ be the number of $2$-simplices in the fixed triangulation of $S_A$.

1. **(Unconditional height-to-triangulation bound):**
   For every polynomial $P \in \mathbb{Z}[X_1, \dots, X_n]$, let $K_P$ be the word-cylinder 2-complex of `WordCylinders.md` (collapsing onto a bouquet graph $\Gamma_P$). Then $K_P$ admits a PL embedding in $\mathbb{R}^4$ extending $A_0 \sqcup \alpha \sqcup \beta \sqcup \{c_\nu\}_{\nu=1}^k$ if and only if $P$ has a rational zero $\mathbf{x} \in \mathbb{Q}^n$. Moreover, whenever such an extension exists, letting $E_{\min}(K_P)$ be the minimum number of edges in a triangulation of $K_P$ admitting a simplexwise-linear extension, there exists a rational zero $\mathbf{x} = (X_1/B, \dots, X_n/B) \in \mathbb{Q}^n$ of $P$ ($X_i \in \mathbb{Z}$, $B \in \mathbb{Z} \setminus \{0\}$) with naive projective height bounded linearly by $E_{\min}(K_P)$:
   $$H(\mathbf{x}) := \max\bigl(|B|, |X_1|, \dots, |X_n|\bigr) \;\le\; M_0 \cdot E_{\min}(K_P).$$
   Conversely, there is a total computable function $\Psi$ (depending only on $A_0, \alpha, \beta, \{c_\nu\}$) such that
   $$E_{\min}(K_P) \;\le\; \Psi\!\left(P,\; \min_{\mathbf{x} \in V(P)(\mathbb{Q})} H(\mathbf{x})\right).$$

2. **(Degree-$4$ Manin witnesses vs. nonrecursive 4D PL triangulation complexity):**
   Assume that $\mathbb{Z}$ is Diophantine in $\mathbb{Q}$ (as in `UniversalManinREquivalence/UniversalRChains.md`), and let $Y_{\mathrm{univ}}/\mathbb{Q}$, $j \colon A \hookrightarrow Y_{\mathrm{univ}}$, $P_i = j((i+1)P)$, and the degree-$4$ coarse stable-map evaluation fibres $M_{P_i, P_j}$ be as in `UniversalRChains.md`. Let $F_{i,j}(\mathbf{u}) := \sum_\mu f_{i,j,\mu}(\mathbf{u})^2 \in \mathbb{Z}[\mathbf{u}]$ be the single sum-of-squares polynomial consolidating the defining rational polynomial system of the witness fibre of $W_D \to A^2$ over $((i+1)P, (j+1)P)$. Then for every $(i, j) \in \mathbb{N}^2$,
   $$P_i \sim_{R, Y_{\mathrm{univ}}(\mathbb{Q})} P_j \quad \Longleftrightarrow \quad M_{P_i, P_j}(\mathbb{Q}) \neq \varnothing \quad \Longleftrightarrow \quad K_{F_{i,j}} \text{ admits a PL extension in } \mathbb{R}^4 \setminus A_0,$$
   exhibiting a sharp geometric-vs.-arithmetic complexity inversion:
   - on $Y_{\mathrm{univ}}$, every equivalent pair $(P_i, P_j)$ is witnessed at **constant geometric degree $4$** (and chain length $4$), while every $M_{P_i, P_j}$ has an étale Brauer–Manin adelic point and a zero-cycle of degree $1$, and the complexity is forced entirely into the **arithmetic height** $\min_{\mathbf{u} \in V(F_{i,j})(\mathbb{Q})} H(\mathbf{u})$, which admits no computable upper bound in $(i, j)$;
   - on the 4D PL side, $E_{\min}(K_{F_{i,j}}) \ge M_0^{-1} \min_{\mathbf{u} \in V(F_{i,j})(\mathbb{Q})} H(\mathbf{u})$ likewise admits no computable upper bound in $(i, j)$—and in fact, because bounded-triangulation PL extension is decidable over $\mathbb{R}$, *every* computable many-one reduction from $M_{P_i, P_j}(\mathbb{Q}) \neq \varnothing$ to fixed-obstacle 4D PL extension forces nonrecursive triangulation complexity.

### Sources Combined
- `FourDimensionalPLSurfaces/WordCylinders.md` (fixed genus-$2$ capped anchor $A_0$, fixed probes $\alpha, \beta$ of periods $(1,0), (0,1)$, simultaneous mapping-cylinder extension).
- `FourDimensionalEmbeddingConnectors/Compiler.md` (single-commutator Heisenberg compiler and homogenized four-square denominator system).
- `UniversalManinREquivalence/UniversalRChains.md` (§1–5: degree-$4$ universal $R$-equivalence, étale Brauer–Manin points, zero-cycles of degree $1$).
- Standard literature: Bhargava–Burungale (Theorem A, used only in Part 2); Tarski's decision procedure for real closed fields.

### Proof

**Step 1 (Linear linking-number bound from a fixed PL 3-chain).**
Choose a fixed point $p_0 \in \mathbb{R}^4 \setminus S_A$ and form the PL cone $\Sigma_A = p_0 * S_A \subset \mathbb{R}^4$. Then $\Sigma_A$ is a compact oriented PL $3$-chain with $\partial \Sigma_A = S_A$, triangulated by exactly $M_0$ flat $3$-simplices $\sigma_1, \dots, \sigma_{M_0}$ (one for each $2$-simplex of $S_A$).

Let $\gamma \subset \mathbb{R}^4 \setminus S_A$ be any oriented PL $1$-cycle consisting of $t$ straight edges $e_1, \dots, e_t$. Since $\gamma$ is compact and disjoint from $S_A$, it has positive Euclidean distance $\varepsilon > 0$ from $S_A$. Perturbing the vertices of $\gamma$ generically by less than $\varepsilon/2$ yields an oriented PL $1$-cycle $\gamma'$ homologous to $\gamma$ in $\mathbb{R}^4 \setminus S_A$, with $t$ straight edges $e'_1, \dots, e'_t$, such that no vertex of $\gamma'$ lies on the affine hyperplane $H_m$ spanned by any $\sigma_m$ and no edge $e'_i$ meets $\partial \sigma_m$. Then $\gamma'$ intersects $\Sigma_A$ transversely in finitely many interior points of the $\sigma_m$. Because each $e'_i$ is a straight segment with endpoints outside $H_m$, it meets $H_m$ (and hence $\sigma_m$) in at most $1$ point, contributing at most $1$ in absolute value to the algebraic intersection number $\gamma' \cdot \Sigma_A$. Therefore
$$|\operatorname{lk}(\gamma, S_A)| = |\operatorname{lk}(\gamma', S_A)| = |\gamma' \cdot \Sigma_A| \le \sum_{i=1}^t \sum_{m=1}^{M_0} |e'_i \cap \sigma_m| \le M_0 \cdot t.$$

**Step 2 (Proof of Part 1).**
The equivalence between PL extendability of $K_P$ and rational solvability of $P(\mathbf{x}) = 0$ is proved in `WordCylinders.md`. Now let $f \colon K_P \hookrightarrow \mathbb{R}^4$ be a simplexwise-linear embedding on a triangulation of $K_P$ with $E(f) = E_{\min}(K_P)$ edges, extending $A_0 \sqcup \alpha \sqcup \beta \sqcup \{c_\nu\}_{\nu=1}^k$. By `WordCylinders.md`, the Heisenberg lift $\pi_1(\mathbb{R}^4 \setminus A_0) \to H(\mathbb{Z})$ sends every loop $\gamma$ to $(\operatorname{lk}(\gamma, S_A), \operatorname{lk}(\gamma, S_B), t(\gamma))$, and the two probe cylinders make the probe loops $f(a), f(b)$ in $f(\Gamma_P)$ freely homotopic in $\mathbb{R}^4 \setminus A_0$ to the fixed probes $\alpha, \beta$. Since free homotopy preserves linking numbers, $\pi(f(a)) = (1, 0)$ and $\pi(f(b)) = (0, 1)$ *exactly*.

By `Compiler.md`, the commutator equations $[U_i, a] = [V_i, b] = [ab, U_i V_i] = 1$ force $\pi(f(U_i)) = (x_i, 0)$ and $\pi(f(V_i)) = (0, x_i)$ with $x_i = \operatorname{lk}(f(U_i), S_A) \in \mathbb{Z}$ (integral because $\det(\pi(f(a)), \pi(f(b))) = 1$). The constant, addition, and multiplication commutator equations enforce the homogenized register system
$$P^h(X_1, \dots, X_n, B) = 0, \qquad B^2 = 1 + s_1^2 + s_2^2 + s_3^2 + s_4^2$$
on these integer register values $x_i$, so $B \in \mathbb{Z} \setminus \{0\}$ and $\mathbf{x} = (X_1/B, \dots, X_n/B) \in \mathbb{Q}^n$ is a rational zero of $P$. Each register loop $f(U_i)$ is an embedded closed polygon in $f(\Gamma_P) \subset f(K_P)$ with at most $E(f)$ edges, so Step 1 yields
$$H(\mathbf{x}) = \max\bigl(|B|, |X_1|, \dots, |X_n|\bigr) \le \max_i |\operatorname{lk}(f(U_i), S_A)| \le M_0 \cdot E_{\min}(K_P).$$

For the converse bound, define $\Psi(P, H)$ as follows: test the finitely many rational tuples $\mathbf{x} = (X_1/B, \dots, X_n/B)$ with $1 \le B \le H$ and $|X_i| \le H$. If none satisfies $P(\mathbf{x}) = 0$, output $0$. If one does, then $K_P$ admits a PL extension; enumerate finite triangulations of $K_P$ by edge count $E = 1, 2, \dots$ and test simplexwise-linear embeddability extending $A_0 \sqcup \alpha \sqcup \beta \sqcup \{c_\nu\}$ by Tarski's decision procedure for real closed fields (`WordCylinders.md`), outputting the first successful $E$. This search always terminates, so $\Psi$ is total computable and $E_{\min}(K_P) \le \Psi(P, \min_{\mathbf{x} \in V(P)(\mathbb{Q})} H(\mathbf{x}))$.

**Step 3 (Proof of Part 2).**
Because $\mathbb{Q} \subset \mathbb{R}$ is formally real, $F_{i,j}(\mathbf{u}) = \sum_\mu f_{i,j,\mu}(\mathbf{u})^2 = 0$ has the exact same rational solution set in $\mathbb{Q}^m$ as the defining system $\{f_{i,j,\mu}(\mathbf{u}) = 0\}_\mu$ of the witness fibre of $W_D \to A^2$ over $((i+1)P, (j+1)P)$ in `UniversalRChains.md` §1. (If $i = j$, the diagonal pair is always equivalent and $F_{i,i}$ has a rational zero.) Combining `UniversalRChains.md` with Part 1 gives the displayed equivalence and $E_{\min}(K_{F_{i,j}}) \ge M_0^{-1} \min_{\mathbf{u} \in V(F_{i,j})(\mathbb{Q})} H(\mathbf{u})$.

If $\min_{\mathbf{u} \in V(F_{i,j})(\mathbb{Q})} H(\mathbf{u})$ admitted a computable upper bound $B(i, j)$ on equivalent pairs, then testing the finitely many rational tuples $\mathbf{u}$ of height $\le B(i, j)$ would decide $P_i \sim_{R, Y_{\mathrm{univ}}(\mathbb{Q})} P_j$, contradicting its c.e.-universality (`UniversalRChains.md`). Hence neither $\min H(\mathbf{u})$ nor $E_{\min}(K_{F_{i,j}})$ admits a computable upper bound in $(i, j)$. More generally, for *any* computable many-one reduction $(i, j) \mapsto \mathcal{I}_{i,j}$ from $M_{P_i, P_j}(\mathbb{Q}) \neq \varnothing$ to a fixed-obstacle 4D PL extension problem, a computable upper bound on the minimum triangulation size of $\mathcal{I}_{i,j}$ would yield a decision procedure for $M_{P_i, P_j}(\mathbb{Q}) \neq \varnothing$ via Tarski's real-closed-field quantifier elimination, again a contradiction. $\blacksquare$

### Why New
Theorem 3 proves an *unconditional* linear lower bound $H(\mathbf{x}) \le M_0 \cdot E_{\min}(K_P)$ showing that in the Heisenberg word-cylinder 4D PL extension problem, triangulation edge count directly controls the naive rational height of Diophantine witnesses through a fixed $3$-chain intersection bound. Pairing this with `UniversalRChains.md` reveals a concrete structural contrast: over $\mathbb{Q}$, universal Manin $R$-equivalence can collapse geometric degree to the constant $4$ by pushing all nonrecursive complexity into rational witness height, whereas over $\mathbb{R}$, 4D PL extension cannot absorb nonrecursive complexity into real coordinates and must blow up combinatorial triangulation size.

### Weakest Step
Part 2 depends on the hypothesis that $\mathbb{Z}$ is Diophantine in $\mathbb{Q}$ (inherited from `UniversalRChains.md`), whereas Part 1 is completely unconditional. Also, the height bound in Part 1 applies to the affine Diophantine witness $\mathbf{u}$ on $W_D$ (which constructs the degree-$4$ stable map in $M_{P_i, P_j}(\mathbb{Q})$), rather than directly to an intrinsic Arakelov height on the coarse moduli scheme $\overline{M}_{0,2}(Y_{\mathrm{univ}}, 4)$.

---

## Candidates Examined and Killed

| Candidate | Why Examined | Reason Killed |
|---|---|---|
| **1. Vacuous c.e.-completeness mutual reduction** between Gordon's fixed-obstacle 4D PL disk extension (`DehnComplexity.md`) and Manin $R$-equivalence (`EightManinClassTheorems.md` / `UniversalRChains.md`) | Natural first guess for linking the two undecidability papers. | **False/unjustified + vacuous:** `DehnComplexity.md` only proves *unsolvability* (not c.e.-completeness / m-completeness) for Gordon's genus-$18$ ribbon surface complement, and a black-box reduction would erase all topological and algebro-geometric invariants. Replaced by the quantitative functorial bridge in Theorem 1. |
| **2. Direct slot compilation of `ConnectorReduction.md` circuits into $Y^N$ (`EightManinClassTheorems.md` §1)** | Both use addition/multiplication circuits over $\mathbb{Z}$ (with odd scale $\lambda$ in `ConnectorReduction.md`). | **Too thin:** `ConnectorReduction.md` already compiles polynomials into arithmetic circuits, so feeding those circuits into `EightManinClassTheorems.md` §1 merely repeats the proof of Theorem 1 of `EightManinClassTheorems.md` without extracting any new topological invariant. |
| **3. Analogy between decidable pinned-block network balance (`OrdinaryBalance.md`) and bounded-degree Manin $R$-equivalence over $\mathbb{Q}$ (`UniversalRChains.md`)** | Tempting to pair "decidable restricted PL embedding" with "decidable bounded-degree $R$-equivalence." | **Misaligned dichotomy:** Bounded-degree $R$-equivalence over $\mathbb{Q}$ is *already undecidable at degree $4$* in `UniversalRChains.md` (it is only decidable over $\mathbb{R}/\mathbb{C}$ or on locally finite graph varieties like $Y_A$). Pinned-block network balance is decidable because it is *linear* (totally unimodular), which properly aligns with the genus-$0$ / rank-$1$ unipotent regime in Theorem 2, while bounded-triangulation vs. degree-$4$ height is captured in Theorem 3. |
| **4. $\Sigma^1_1$-complete real-closure readout (`EightManinClassTheorems.md` §6) on Gordon's genus-$18$ obstacle** | Tempting to lift `DehnComplexity.md` to analytical $\Sigma^1_1$-completeness. | **Blocked by missing uniformity:** `DehnComplexity.md` provides a single fixed group $\pi_1(\mathbb{R}^4 \setminus A)$ with unsolvable word problem rather than a uniform family of c.e. sets $W_e$, and realizing a Higman-universal group as a single PL surface complement in $\mathbb{R}^4$ is not established in the repo. |
