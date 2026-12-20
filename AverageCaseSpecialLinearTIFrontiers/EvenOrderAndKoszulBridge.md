# Even-Order Lifting, Tensor Powers, and Sub-Koszul Flattenings for Special-Linear 3-Tensor Isomorphism

## Executive Summary

A sharp structural divide separates average-case tensor isomorphism for **even** orders $d = 2h \ge 4$ from **odd** order $d = 3$. For even $d = 2h \ge 4$, the balanced $h \mid h$ flattening $M(T)$ is an $n^h \times n^h$ square, linear, generically invertible matrix whose inverse $S(T) = M(T)^{-1}$ fuels both polynomial-time mode covariants and exact determinant-constrained decision. For $d = 3$, the only previously known square equivariant linear flattening is the central Koszul flattening $K_m(T) : \Lambda^m V_1 \otimes V_2^* \to \Lambda^{m+1} V_1 \otimes V_3$, which requires **odd** dimension $n = 2m+1$ and has **exponential** size $D = n\binom{2m+1}{m} = \Theta(\sqrt{n}\,2^n)$.

This document rigorously investigates every natural route to bridge these two regimes—tensor powers, symmetrized/exterior squares, multi-mode and bounded-degree Schur flattenings, double-Koszul maps, and higher-width Schur flattenings—and establishes both **sharp negative barriers** and a **positive resolution of the even-$n$ Koszul obstruction**:

| Construction / Question | Verdict | Exact Mathematical Statement |
| :--- | :--- | :--- |
| **Even tensor powers $T^{\otimes 2r}$** ($d = 2m+1$ odd) | **Obstructed** | Every cut $A \mid B$ factors as a Kronecker product with $\operatorname{rank} \le n^{2rm} < n^{r(2m+1)}$ (for $d=3, r=1$: rank $1$ or $\le n^2 < n^3$). |
| **Symmetrized / exterior squares** ($T^{+++}, T^{+--}$ as 6-tensors) | **Obstructed** | Every balanced $3 \mid 3$ cut has $\operatorname{rank} \le 3n^2 - 2 < n^3$ (for $n \ge 3$) or $\operatorname{rank} \le n^2 < n^3$ (exact generically). |
| **Uniform bounded-degree Schur flattenings** ($\operatorname{poly}(n)$ size) | **Obstructed** | Pieri's rule forces $\Delta\deg \in \{\pm 1, \pm 3\}$ (odd); $L(T)$ splits into $E_{\text{even}} \to F_{\text{odd}}$ and $E_{\text{odd}} \to F_{\text{even}}$, whose dimensions have opposite polynomial degree parity in $n$. |
| **Sub-exponential multi-mode $\operatorname{Sym}/\Lambda$ flattenings** (e.g. $n=s^2, m=s$) | **Obstructed** | Slices commute or anticommute in $\operatorname{Sym}^\bullet$ / $\Lambda^\bullet$, forcing Koszul syzygies or $T^2 = 0$ (e.g. at $n=4$: $400 \times 400$ has exact rank $308$, corank $\binom{4}{2}4^2 - \binom{4}{3} = 92$). |
| **Single-mode square Schur flattenings** ($S_\lambda V_1 \otimes V_2^* \to S_{\lambda+e_a} V_1 \otimes V_3$) | **Exponential barrier** | Unconditionally, $\dim S_{\lambda+e_a}(\mathbb{F}^n) = \dim S_\lambda(\mathbb{F}^n)$ forces $\dim S_\lambda(\mathbb{F}^n) = 2^{\Omega(n)}$ for all $n \ge 6$. |
| **Even-$n$ exterior Koszul flattenings** (padded or direct-summed) | **Obstructed** | By Pieri's rule, $\Lambda^{m-1} V_1 \otimes V_2^*$ is the *unique* equivariant linear predecessor of $\Lambda^m V_1 \otimes V_3$, so no padding or direct sum can ever be invertible. |
| **Even-$n$ quadratic double-Koszul map $Q_m(T)$** | **Obstructed for $n \ge 4$** | Factors through $\Lambda^m V_1 \otimes \Lambda^m V_3$; invertible at $n=2$ (Cayley hyperdeterminant, $2 \times 2$), but rank $\le \binom{2m}{m}^2 < 2m\binom{2m}{m-1}^2$ for all $n = 2m \ge 4$ (at $n=4$: exact rank $36/64$). |
| **Even-$n$ higher-width Schur flattenings** | **Positive (breaks even-$n$ barrier)** | Square single-mode Schur flattenings exist for **every** even $n \ge 4$ (universal 2-row family $(n-2,n-3)\to(n-2,n-2)$, rectangle-minus-1 family, and 2-column family). For $n=4$, $L_{(2,1)\to(2,2)}(T)$ ($80 \times 80$, weight $w=20$) is verified **generically invertible** in characteristic $2$ ($\mathbb{F}_{256}$) and $p \in \{5,7,1009\}$, extending the $\mathrm{TI}_{\mathrm{SL}}$ scalar readout to $4 \times 4 \times 4$ tensors over $\mathbb{F}_{2^k}$ ($4 \nmid k$). In characteristic $3$, $\Lambda^3 V_1 \subset S_{(2,1)} V_1$ forces exact modular rank $\le 68/80$. |

All numerical claims are verified exactly over finite fields in the companion script `verify_track3.py`.

---

## 1. Anatomy of the Even-Order Inverse-Flattening Covariant Engine

Let $k = \mathbb{F}_q$ and let $V_1, \dots, V_d$ be $n$-dimensional vector spaces over $k$. The group $G = \prod_{i=1}^d \mathrm{GL}(V_i)$ acts on $\bigotimes_{i=1}^d V_i$ by $(g_1, \dots, g_d) \cdot T$.

When $d = 2h \ge 4$ is **even**, the balanced $h \mid h$ flattening
$$M(T) : \bigl(V_1 \otimes \cdots \otimes V_h\bigr)^* \longrightarrow V_{h+1} \otimes \cdots \otimes V_{2h}$$
has three simultaneous properties that power the deterministic polynomial-time average-case algorithms for even-order $d$-$\mathrm{TI}$ and $d$-$\mathrm{TI}_{\mathrm{SL}}$:

1. **Squareness and linearity.** $M(T)$ is an $n^h \times n^h$ matrix whose entries are linear in the coordinates of $T$, with size polynomial in the dense input length $n^{2h}$.
2. **Generic invertibility in every characteristic.** Weighted permutation tensors (sum-preserving permutations of $(\mathbb{Z}/n)^h$) witness $\det M(T) \not\equiv 0$ over $\mathbb{Z}$ and hence over every field.
3. **Inner-product-free contravariant dual.** On the Zariski-open locus $\det M(T) \ne 0$, relabeling $M(T)^{-1}$ as a tensor $S(T) \in \bigotimes_{i=1}^{2h} V_i^*$ produces a rational covariant transforming by $(g_1^{-\top}, \dots, g_{2h}^{-\top})$. Contracting four copies of $T$ with four copies of $S(T)$ along a $2h$-edge-colored bipartite 4-regular diagram with one edge of color $i$ deleted yields a conjugation-equivariant mode endomorphism $A_i(T) \in \operatorname{End}(V_i)$ whose characteristic polynomial is generically squarefree simultaneously for all $i = 1, \dots, 2h$. Moreover, $\det M(T)$ itself is a $\mathrm{GL}_n^{2h}$-semi-invariant of uniform weight $n^{h-1}$, and on the connected spectral locus the ordinary stabilizer reduces to the scalar torus $\{(\lambda_i I) : \prod_i \lambda_i = 1\}$, making prescribed-determinant ($\mathrm{TI}_{\mathrm{SL}}$) decision and counting immediate.

For **odd** order $d = 3$, no partition of $\{1, 2, 3\}$ into two subsets has equal cardinalities: every naive flattening $F_{ab \mid c}(T) : V_c^* \to V_a \otimes V_b$ has shape $n^2 \times n$, which has no two-sided inverse and no determinant. To emulate the even-order engine for 3-tensors, one must construct an equivariant map $T \mapsto L(T) \in \operatorname{Hom}(E, F)$ that is **square** ($\dim E = \dim F$) and **generically invertible** ($\det L(T) \not\equiv 0$), ideally of polynomial size in $n$.

---

## 2. Universal Rank Deficiency of Tensor Powers and Symmetrized/Exterior Squares

The most direct attempt to convert a 3-tensor $T \in V_1 \otimes V_2 \otimes V_3$ into an even-order tensor is to pass to its tensor square $T^{\otimes 2}$ (a 6-tensor), a higher even power $T^{\otimes 2r}$ (a $6r$-tensor), or its symmetrized/exterior projections. We prove that every such construction is universally rank-deficient.

### Theorem 2.1 (Universal Rank Deficiency of Odd-Order Tensor Powers)

Let $T \in \bigotimes_{i=1}^{2m+1} V_i$ be any odd-order tensor of side dimension $n \ge 2$ over any field $\mathbb{F}$, and let $r \ge 1$. Consider the even-order tensor $T^{\otimes 2r}$ of order $2r(2m+1)$ with modes $\{(j, i) : 1 \le j \le 2r, \; 1 \le i \le 2m+1\}$. For **every** bipartition $A \mid B$ of the $2r(2m+1)$ modes (whether balanced or unbalanced), the corresponding flattening factors as a Kronecker product
$$M_{A \mid B}(T^{\otimes 2r}) = \bigotimes_{j=1}^{2r} M_{A_j \mid B_j}(T)$$
(up to row and column permutations), where $A_j \mid B_j$ is the induced partition on the $j$-th copy of $T$, and satisfies
$$\operatorname{rank} M_{A \mid B}(T^{\otimes 2r}) = \prod_{j=1}^{2r} \operatorname{rank} M_{A_j \mid B_j}(T) \le n^{2rm} < n^{r(2m+1)}.$$
In particular, for a 3-tensor $T \in V_1 \otimes V_2 \otimes V_3$ ($m = 1$) and $r = 1$ ($T^{\otimes 2}$ as a 6-tensor), none of the $\frac{1}{2}\binom{6}{3} = 10$ balanced $3 \mid 3$ flattenings is invertible:
- The $1$ unmixed cut $\{1,2,3\} \mid \{1',2',3'\}$ is the outer product $\operatorname{vec}(T)\operatorname{vec}(T)^\top$ of rank $\le 1$.
- Each of the $9$ mixed cuts $\{a,b,x'\} \mid \{c,y',z'\}$ is the Kronecker product $F_{ab \mid c}(T) \otimes F_{x' \mid y'z'}(T)$ of rank $\le n \cdot n = n^2 < n^3$.

**Proof.** Ordering the indices of $A$ by copy $j = 1, \dots, 2r$ (and similarly for $B$), the entry of $M_{A \mid B}(T^{\otimes 2r})$ at multi-index $(I_1, \dots, I_{2r}; J_1, \dots, J_{2r})$ is $\prod_{j=1}^{2r} (M_{A_j \mid B_j}(T))_{I_j, J_j}$, which is the Kronecker product $\bigotimes_{j=1}^{2r} M_{A_j \mid B_j}(T)$. Because matrix rank is multiplicative under Kronecker products,
$$\operatorname{rank} M_{A \mid B}(T^{\otimes 2r}) = \prod_{j=1}^{2r} \operatorname{rank} M_{A_j \mid B_j}(T).$$
For each copy $j$, put $a_j = |A_j| \in \{0, 1, \dots, 2m+1\}$. Since $2m+1$ is odd, $\min(a_j, 2m+1 - a_j) \le m$ for every $j$. Thus $\operatorname{rank} M_{A_j \mid B_j}(T) \le n^{\min(a_j, 2m+1-a_j)} \le n^m$, and multiplying over $j = 1, \dots, 2r$ yields $\operatorname{rank} M_{A \mid B}(T^{\otimes 2r}) \le n^{2rm}$. Since $n \ge 2$ and $r \ge 1$, $n^{2rm} < n^{r(2m+1)}$, so every balanced $r(2m+1) \mid r(2m+1)$ flattening of size $n^{r(2m+1)} \times n^{r(2m+1)}$ is strictly rank-deficient. $\square$

### Theorem 2.2 (Exact Flattening Rank Bounds for Symmetrized and Exterior Squares)

Let $W = V_1 \otimes V_2 \otimes V_3$ with $\dim V_i = n \ge 3$ over a field $\mathbb{F}$ of characteristic $\ne 2$.

1. **Global squares in $W^{\otimes 2}$.** As a vector in $W$, $\Lambda^2(T) = T \wedge T = 0$ identically, while $\operatorname{Sym}^2(T) = T^{\otimes 2}$ reduces to Theorem 2.1.
2. **Mode-wise $S_2$-isotypic components.** Decomposing $V_i \otimes V_i = \operatorname{Sym}^2(V_i) \oplus \Lambda^2(V_i)$ gives
   $$W^{\otimes 2} = \bigoplus_{\varepsilon_1, \varepsilon_2, \varepsilon_3 \in \{+,-\}} S^{\varepsilon_1}(V_1) \otimes S^{\varepsilon_2}(V_2) \otimes S^{\varepsilon_3}(V_3),$$
   where $S^+ = \operatorname{Sym}^2$ and $S^- = \Lambda^2$. Since $T^{\otimes 2}$ is invariant under the simultaneous swap $(1,1')(2,2')(3,3')$, the four odd-parity components ($\varepsilon_1\varepsilon_2\varepsilon_3 = -1$) vanish identically on $T^{\otimes 2}$. The four surviving components are $T^{+++} \in \operatorname{Sym}^2 V_1 \otimes \operatorname{Sym}^2 V_2 \otimes \operatorname{Sym}^2 V_3$ and $T^{+--}, T^{-+-}, T^{--+}$ (e.g., $T^{+--} \in \operatorname{Sym}^2 V_1 \otimes \Lambda^2 V_2 \otimes \Lambda^2 V_3$). Embedded as 6-tensors in $V_1^{\otimes 2} \otimes V_2^{\otimes 2} \otimes V_3^{\otimes 2}$:
   - On the cut $\{1,2,3\} \mid \{1',2',3'\}$ and any cut $\{a,b,c'\} \mid \{c,a',b'\}$ with $\{a,b,c\} = \{1,2,3\}$,
     $$\operatorname{rank} M(T^{\varepsilon_1 \varepsilon_2 \varepsilon_3}) \le 3n^2 - 2 < n^3 \qquad (\forall n \ge 3).$$
   - On any cut $\{a,b,a'\} \mid \{c,b',c'\}$ that places a matched pair $\{a, a'\}$ on one side and $\{c, c'\}$ on the other,
     $$\operatorname{rank} M(T^{\varepsilon_1 \varepsilon_2 \varepsilon_3}) \le n^2 < n^3 \qquad (\forall n \ge 2).$$

**Proof.** Up to a nonzero scalar factor $1/4$, each surviving component $T^{\varepsilon_1 \varepsilon_2 \varepsilon_3}$ is the signed sum of four mode-swapped copies of $T^{\otimes 2}$:
$$4 T^{\varepsilon_1 \varepsilon_2 \varepsilon_3} = S_0 + \varepsilon_1 S_1 + \varepsilon_2 S_2 + \varepsilon_3 S_3,$$
where $(S_0)_{ijk,i'j'k'} = T_{ijk} T_{i'j'k'}$, $(S_1)_{ijk,i'j'k'} = T_{i'jk} T_{ij'k'}$, $(S_2)_{ijk,i'j'k'} = T_{ij'k} T_{i'jk'}$, and $(S_3)_{ijk,i'j'k'} = T_{ijk'} T_{i'j'k}$. (Here we use $\varepsilon_1 \varepsilon_2 \varepsilon_3 = +1$, so swapping two modes equals swapping the third.)

*Case 1: Cut $\{1,2,3\} \mid \{1',2',3'\}$.* Let $U_0 = \operatorname{span}\{T\} \subset V_1 \otimes V_2 \otimes V_3$ be the column space of $S_0$, and define the three subspaces
$$U_1 = V_1 \otimes \operatorname{im} F_{23 \mid 1}(T), \qquad U_2 = V_2 \otimes \operatorname{im} F_{13 \mid 2}(T), \qquad U_3 = V_3 \otimes \operatorname{im} F_{12 \mid 3}(T)$$
(with factors permuted into $V_1 \otimes V_2 \otimes V_3$). For each $r \in \{1,2,3\}$, the column space of $S_r$ is contained in $U_r$, and $\dim U_r \le n \cdot n = n^2$. Crucially, $T$ itself belongs to all three subspaces $U_1, U_2, U_3$: for instance, $T = \sum_{i=1}^n e_i \otimes T_{i,\cdot,\cdot} \in V_1 \otimes \operatorname{im} F_{23 \mid 1}(T) = U_1$, and symmetrically $T \in U_2 \cap U_3$. Therefore $U_0 \subset U_1 \cap U_2 \cap U_3$, and by repeated application of $\dim(A + B) = \dim A + \dim B - \dim(A \cap B)$,
$$\dim(U_0 + U_1 + U_2 + U_3) = \dim(U_1 + U_2 + U_3) \le \dim U_1 + \dim U_2 + \dim U_3 - 2\dim U_0 \le 3n^2 - 2$$
(for $T \ne 0$, and trivially $0 \le 3n^2 - 2$ for $T = 0$). Since $n^3 - (3n^2 - 2) = (n-1)(n^2 - 2n - 2) > 0$ for all $n \ge 3$, every such flattening is rank-deficient. Because $T^{\varepsilon_1\varepsilon_2\varepsilon_3}$ is $\pm$-invariant under swapping $(c, c')$, the cut $\{a,b,c'\} \mid \{c,a',b'\}$ has the exact same matrix up to row/column signs and hence the same rank bound $3n^2 - 2$.

*Case 2: Cut $\{1, 2, 1'\} \mid \{3, 2', 3'\}$ (and permutations).* Write the four terms grouped into two pairs:
$$(S_0 + \varepsilon_3 S_3)_{i,j,i';\, k,j',k'} = T_{ijk} T_{i'j'k'} + \varepsilon_3 T_{ijk'} T_{i'j'k},$$
$$(\varepsilon_1 S_1 + \varepsilon_2 S_2)_{i,j,i';\, k,j',k'} = \varepsilon_1\bigl(T_{i'jk} T_{ij'k'} + \varepsilon_3 T_{i'jk'} T_{ij'k}\bigr)$$
(using $\varepsilon_2 = \varepsilon_1 \varepsilon_3$). For every fixed $(i, j, i')$, both vectors in $V_3 \otimes V_{2'} \otimes V_{3'}$ lie in the image of the linear symmetrization/antisymmetrization map $\Pi_{3,3'}^{\varepsilon_3} : x_{k,j',k'} \mapsto x_{k,j',k'} + \varepsilon_3 x_{k',j',k}$ restricted to the subspace $V_3 \otimes \operatorname{im} F_{2'3' \mid 1'}(T)$ (spanned by $e_k \otimes T_{a, \cdot, \cdot}$ for $1 \le k, a \le n$). Since $\dim\bigl(V_3 \otimes \operatorname{im} F_{2'3' \mid 1'}(T)\bigr) \le n^2$, the entire row space has dimension at most $n^2 < n^3$. $\square$

Numerical verification over $\mathbb{F}_{1009}$ for $n = 3, 4, 5$ confirms that both bounds are **exact** generically: $\operatorname{rank} = 25, 46, 73$ (i.e. $3n^2 - 2$) on Case 1 cuts and $\operatorname{rank} = 9, 16, 25$ (i.e. $n^2$) on Case 2 cuts.

---

## 3. Obstructions for Polynomial-Size and Sub-Exponential Linear Flattenings

We now turn to general $G$-equivariant linear flattenings
$$L(T) : E \longrightarrow F, \qquad L \in \operatorname{Hom}_G\bigl(V_1 \otimes V_2 \otimes V_3,\; \operatorname{Hom}(E, F)\bigr),$$
where $G = \mathrm{GL}(V_1) \times \mathrm{GL}(V_2) \times \mathrm{GL}(V_3)$ and $E, F$ are finite-dimensional rational representations of $G$.

### 3.1 Preliminaries: Pieri's Rule and the Weyl Dimension Ratio

Every irreducible rational representation of $\mathrm{GL}_n$ is a Schur module $S_\lambda V$ indexed by a nonincreasing integer tuple $\lambda = (\lambda_1 \ge \lambda_2 \ge \dots \ge \lambda_n) \in \mathbb{Z}^n$, where shifting all entries by a constant $c$ twists by $(\det V)^c$ without changing dimension. By Pieri's rule (in characteristic $0$, or for Weyl filtrations in arbitrary characteristic), $\operatorname{Hom}_{\mathrm{GL}_n}(S_\lambda V \otimes V, S_{\lambda'} V) \ne 0$ if and only if $\lambda' = \lambda + e_a$ for some addable row $a \in \{1, \dots, n\}$ (meaning $a = 1$ or $\lambda_{a-1} > \lambda_a$).

Setting $h_i = \lambda_i + n - i$ ($h_1 > h_2 > \dots > h_n$), the Weyl dimension formula
$$\dim S_\lambda(\mathbb{F}^n) = \prod_{1 \le i < j \le n} \frac{h_i - h_j}{j - i}$$
yields the exact one-box dimension ratio:
$$R(\lambda \to \lambda + e_a) := \frac{\dim S_{\lambda + e_a}(\mathbb{F}^n)}{\dim S_\lambda(\mathbb{F}^n)} = \prod_{j < a} \left(1 - \frac{1}{h_j - h_a}\right) \cdot \prod_{j > a} \left(1 + \frac{1}{h_a - h_j}\right). \tag{1}$$
For an irreducible flattening $L(T) : S_\lambda V_1 \otimes S_\mu V_2 \otimes S_\nu V_3 \to S_{\lambda+e_a} V_1 \otimes S_{\mu+e_b} V_2 \otimes S_{\nu+e_c} V_3$, squareness ($\dim E = \dim F$) is equivalent to
$$R(\lambda \to \lambda + e_a) \cdot R(\mu \to \mu + e_b) \cdot R(\nu \to \nu + e_c) = 1. \tag{2}$$

### Theorem 3.1 (Degree-Parity Obstruction for Bounded-Degree Uniform Flattenings)

Let $E_n = \bigoplus_{\alpha} M_{\alpha, n}$ and $F_n = \bigoplus_{\beta} N_{\beta, n}$ be a uniform family of rational $G$-representations built from a finite, $n$-independent collection of **bounded-degree** rational Schur functors $S_{\lambda^+, \lambda^-} V_1 \otimes S_{\mu^+, \mu^-} V_2 \otimes S_{\nu^+, \nu^-} V_3$ (where each positive/negative partition pair $(\lambda^+, \lambda^-)$ has fixed total box count $|\lambda^+| + |\lambda^-| \le C$ independent of $n$, with $n$-independent multiplicities). Then for all sufficiently large $n$, **no** $G$-equivariant linear flattening $L_n(T) : E_n \to F_n$ can be square and generically invertible.

**Proof.** For any fixed rational Schur functor $S_{\lambda^+, \lambda^-} V$ of $\mathrm{GL}_n$, the dimension $\dim S_{\lambda^+, \lambda^-}(\mathbb{F}^n)$ is a polynomial in $n$ of exact degree $|\lambda^+| + |\lambda^-|$ with strictly positive leading coefficient. Hence each irreducible summand $M$ has polynomial dimension of degree
$$\deg(M) := |\lambda^+| + |\lambda^-| + |\mu^+| + |\mu^-| + |\nu^+| + |\nu^-|.$$
By Pieri's rule, adding one box to a bounded-degree rational weight $(\lambda^+, \lambda^-)$ either adds one box to $\lambda^+$ (changing $|\lambda^+| + |\lambda^-|$ by $+1$) or removes one box from $\lambda^-$ (changing $|\lambda^+| + |\lambda^-|$ by $-1$). Since $T \in V_1 \otimes V_2 \otimes V_3$ adds one box in each of the three modes simultaneously, every nonzero equivariant block $M \to M'$ satisfies
$$\deg(M') - \deg(M) \in \{-3, -1, +1, +3\} \equiv 1 \pmod 2.$$
Splitting $E_n = E_n^{\text{even}} \oplus E_n^{\text{odd}}$ and $F_n = F_n^{\text{even}} \oplus F_n^{\text{odd}}$ by the parity of $\deg(M)$, any $G$-equivariant linear flattening decomposes into two uncoupled blocks:
$$L_n(T) = \begin{pmatrix} 0 & L_n^{\text{odd}\to\text{even}}(T) \\ L_n^{\text{even}\to\text{odd}}(T) & 0 \end{pmatrix}.$$
Invertibility of $L_n(T)$ requires $\dim E_n^{\text{even}} = \dim F_n^{\text{odd}}$ and $\dim E_n^{\text{odd}} = \dim F_n^{\text{even}}$. However, $\dim E_n^{\text{even}}$ is a polynomial in $n$ of **even** degree (with positive leading coefficient, whenever nonzero) whereas $\dim F_n^{\text{odd}}$ is a polynomial in $n$ of **odd** degree (with positive leading coefficient, whenever nonzero). Two nonzero polynomials of different degrees cannot be equal for large $n$. $\square$

*Remark (Multiplicity padding).* Allowing $n$-dependent multiplicities on bounded-degree summands does not circumvent this obstruction on individual blocks: by Schur's lemma, any $G$-equivariant map $M^{\oplus a} \otimes (V_1 \otimes V_2 \otimes V_3) \to N^{\oplus b}$ when $\dim \operatorname{Hom}_G(M \otimes V_1 \otimes V_2 \otimes V_3, N) = 1$ is a Kronecker product $C \otimes L_{M \to N}(T)$ for a constant $b \times a$ scalar matrix $C$, whose rank is bounded by $\min(a, b) \cdot \min(\dim M, \dim N) < a \dim M$ whenever $\dim M \ne \dim N$ and $a \dim M = b \dim N$.

### Theorem 3.2 (Algebraic Syzygy Obstruction for Multi-Mode $\operatorname{Sym}/\Lambda$ Flattenings)

To bypass the degree-parity obstruction of Theorem 3.1 while remaining **sub-exponential** in $n$, a natural candidate is to allow two modes to grow at rate $\sqrt{n}$. Indeed, for every perfect square $n = s^2 \ge 4$ and $m = s$, the map
$$L^{\operatorname{Sym}}(T) : \operatorname{Sym}^m V_1 \otimes \operatorname{Sym}^m V_2 \otimes V_3^* \longrightarrow \operatorname{Sym}^{m+1} V_1 \otimes \operatorname{Sym}^{m+1} V_2$$
satisfies the exact squareness equation (2):
$$R_1 R_2 R_3 = \left(\frac{n + m}{m + 1}\right)^2 \cdot \frac{1}{n} = \left(\frac{s^2 + s}{s + 1}\right)^2 \cdot \frac{1}{s^2} = 1,$$
with sub-exponential size $\dim E = s^2 \binom{s^2 + s - 1}{s}^2 = \exp\bigl(\Theta(\sqrt{n}\log n)\bigr)$ (at $n = 4, s = 2$: size $400 \times 400$).

**Obstruction.** Every such multi-mode symmetric or exterior flattening is **identically singular** for all $T$:
1. **Two-mode covariant + one-mode contraction** ($L(T) : A_{d_1}(V_1) \otimes B_{d_2}(V_2) \otimes V_3^* \to A_{d_1+1}(V_1) \otimes B_{d_2+1}(V_2)$ with $A, B \in \{\operatorname{Sym}, \Lambda\}$ and $d_1, d_2 \ge 1$): Viewing $T$ as $n$ slices $f_1, \dots, f_n \in A_1(V_1) \otimes B_1(V_2)$ acting by multiplication in the bigraded algebra $\mathcal{R} = A_\bullet(V_1) \otimes B_\bullet(V_2)$:
   - If $A = B = \operatorname{Sym}$ or $A = B = \Lambda$, elements of bidegree $(1,1)$ **commute** ($f_a f_b = f_b f_a$). For every pair $1 \le a < b \le n$ and every $h \in A_{d_1-1}(V_1) \otimes B_{d_2-1}(V_2)$, the Koszul syzygy $(f_b h) e_a - (f_a h) e_b$ lies in $\ker L(T)$.
   - If $A = \Lambda$ and $B = \operatorname{Sym}$ (or vice versa), elements of bidegree $(1,1)$ **anticommute** ($f_a f_b = -f_b f_a$, $f_a^2 = 0$), yielding syzygies $(f_a h) e_a$ and $(f_b h) e_a + (f_a h) e_b$ in $\ker L(T)$.
   In all cases, for $d_1, d_2 \ge 1$ and $n \ge 2$, $\ker L(T) \ne 0$ for every $T$. For $n = 4, m = 2$ ($A = B = \operatorname{Sym}$), the exact Koszul complex predicts
   $$\dim \ker L^{\operatorname{Sym}}(T) \ge \binom{4}{2} \dim(V_1 \otimes V_2) - \binom{4}{3} \cdot 1 = 6 \cdot 16 - 4 = 92,$$
   matching the verified generic rank $400 - 92 = 308$ over $\mathbb{F}_{1009}$.
2. **Three-mode covariant exterior** ($\Lambda^{k_1} V_1 \otimes \Lambda^{k_2} V_2 \otimes \Lambda^{k_3} V_3 \to \Lambda^{k_1+1} V_1 \otimes \Lambda^{k_2+1} V_2 \otimes \Lambda^{k_3+1} V_3$ with $k_1, k_2, k_3 \ge 1$): In the trigraded supercommutative algebra $\Lambda^\bullet V_1 \otimes \Lambda^\bullet V_2 \otimes \Lambda^\bullet V_3$, $T$ has odd total degree $3$, so $T \cdot T = 0$. Thus $L(T) \circ L(T) = 0$ (a chain complex differential), forcing $\operatorname{im} L(T) \subseteq \ker L(T)$ and hence rank deficiency for every $T$. $\square$

### Theorem 3.3 (Unconditional Exponential Dimension Barrier for Single-Mode Square Schur Flattenings)

To avoid the syzygies of Theorem 3.2, the canonical syzygy-free pattern fixes $V_2^* \to \mathbb{F}$ ($R_2 = 1/n$) and $\mathbb{F} \to V_3$ ($R_3 = n$), reducing squareness (2) to a single-mode condition $R(\lambda \to \lambda + e_a) = 1$, i.e.
$$\dim S_{\lambda + e_a}(\mathbb{F}^n) = \dim S_\lambda(\mathbb{F}^n). \tag{3}$$
**Theorem.** For every $n \ge 6$ and **every** partition $\lambda = (\lambda_1 \ge \dots \ge \lambda_n = 0)$ with an addable row $a \in \{1, \dots, n\}$ satisfying (3),
$$\dim S_\lambda(\mathbb{F}^n) \ge \min\!\left(\binom{n}{\lceil n/6 \rceil - 1},\; \left(\frac{7}{6}\right)^{n/2}\right) = 2^{\Omega(n)}.$$
Thus **no** single-mode irreducible square Schur flattening $S_\lambda V_1 \otimes V_2^* \to S_{\lambda+e_a} V_1 \otimes V_3$ can have polynomial or even sub-exponential size.

**Proof.** From (1), $a = 1$ gives $R = \prod_{j=2}^n (1 + \frac{1}{h_1 - h_j}) > 1$ and $a = n$ gives $R = \prod_{j=1}^{n-1} (1 - \frac{1}{h_j - h_n}) < 1$, so $2 \le a \le n-1$. Replacing $\lambda$ by its dual partition $\lambda^* = (\lambda_1 - \lambda_n, \dots, \lambda_1 - \lambda_1)$ in the $\lambda_1 \times n$ rectangle preserves $\dim S_\lambda(\mathbb{F}^n)$, maps $a \mapsto n + 1 - a$, and satisfies $R(\lambda^* \to \lambda^* + e_{n+1-a}) = R(\lambda \to \lambda + e_a)^{-1} = 1$. Thus we may assume without loss of generality that $2 \le a \le \lfloor (n+1)/2 \rfloor$.

*Case 1: $a \ge n/6$.* Since row $a$ is addable, $\lambda_{a-1} \ge \lambda_a + 1$, so $\lambda_i - \lambda_j \ge 1$ for all $1 \le i \le a-1$ and $a \le j \le n$. Every remaining factor in the Weyl dimension formula is $\ge 1$, so
$$\dim S_\lambda(\mathbb{F}^n) = \prod_{1 \le i < j \le n} \frac{\lambda_i - \lambda_j + j - i}{j - i} \ge \prod_{i=1}^{a-1} \prod_{j=a}^n \frac{j - i + 1}{j - i} = \binom{n}{a - 1} \ge \binom{n}{\lceil n/6 \rceil - 1},$$
using the telescoping identity $\prod_{j=a}^n \frac{j-i+1}{j-i} = \frac{n-i+1}{a-i}$. (For $6 \le n \le 12$, $a \ge 2 \ge n/6$, so Case 1 already covers all $a$.)

*Case 2: $2 \le a < n/6$ (hence $n \ge 13$).* For $j < a$, addability of row $a$ implies $h_j - h_a \ge (a - j) + 1$, so
$$\prod_{j < a} \left(1 - \frac{1}{h_j - h_a}\right) \ge \prod_{j=1}^{a-1} \frac{a - j}{a - j + 1} = \frac{1}{a}.$$
Set $d_j := \lambda_a - \lambda_j \ge 0$ for $j > a$; since $\lambda$ is nonincreasing, $d_j$ is nondecreasing in $j$. Put $k := \lfloor n/3 \rfloor$. Because $a + k < n/6 + n/3 = n/2 < n$, the condition $R(\lambda \to \lambda + e_a) = 1$ implies
$$a \ge \prod_{j=a+1}^n \left(1 + \frac{1}{d_j + j - a}\right) \ge \prod_{j=a+1}^{a+k} \left(1 + \frac{1}{d_{a+k} + j - a}\right) = \frac{d_{a+k} + k + 1}{d_{a+k} + 1}.$$
Rearranging gives $(a - 1) d_{a+k} \ge k + 1 - a > \frac{n}{3} - \frac{n}{6} = \frac{n}{6}$, so $d_{a+k} > \frac{n}{6(a-1)}$.

For every $i \in \{1, \dots, a-1\}$ and every $j \in \{a+k, \dots, n\}$, we have $j - i < n$ and $\lambda_i - \lambda_j \ge \lambda_{a-1} - \lambda_{a+k} \ge d_{a+k} + 1 > \frac{n}{6(a-1)}$. There are $n - a - k + 1 > n - \frac{n}{6} - \frac{n}{3} = \frac{n}{2}$ such indices $j$. Keeping only these $(a-1) \times (n - a - k + 1)$ pairs in the Weyl dimension formula yields
$$\dim S_\lambda(\mathbb{F}^n) \ge \prod_{i=1}^{a-1} \prod_{j=a+k}^n \left(1 + \frac{\lambda_i - \lambda_j}{j - i}\right) \ge \left(1 + \frac{1}{6(a-1)}\right)^{(a-1)\cdot (n/2)} \ge \left(\frac{7}{6}\right)^{n/2},$$
since $x \mapsto (1 + \frac{1}{6x})^x$ is strictly increasing on $x \ge 1$ and attains its minimum $7/6$ at $x = 1$. $\square$

---

## 4. Exact Obstructions for Even-$n$ Exterior Koszul and Double-Koszul Maps

For odd $n = 2m+1$, the central Koszul flattening $K_m(T) : \Lambda^m V_1 \otimes V_2^* \to \Lambda^{m+1} V_1 \otimes V_3$ is square of size $n\binom{2m+1}{m}$ and generically invertible in every characteristic. For **even** $n = 2m$, $\binom{2m}{k} = \binom{2m}{k+1}$ has no integer solution; the two closest maps $K_{m-1}(T)$ and $K_m(T)$ have rectangular shapes $2m\binom{2m}{m} \times 2m\binom{2m}{m-1}$ and $2m\binom{2m}{m-1} \times 2m\binom{2m}{m}$, with aspect ratios $\frac{m+1}{m}$ and $\frac{m}{m+1}$.

### Theorem 4.1 (Pieri Obstruction Against Padded or Direct-Summed Koszul Flattenings)

Let $n = 2m \ge 2$ be even.
1. **No equivariant padding of $K_{m-1}(T)$ or $K_m(T)$.** The irreducible $G$-module $\Lambda^{m-1} V_1 \otimes V_2^*$ is the **unique** irreducible $G$-module admitting a nonzero $G$-equivariant linear map $E' \otimes (V_1 \otimes V_2 \otimes V_3) \to \Lambda^m V_1 \otimes V_3$. Consequently, for *any* $G$-representation $E$, every $G$-equivariant linear map $L(T) : E \to \Lambda^m V_1 \otimes V_3$ has image contained in $\operatorname{im} K_{m-1}(T)$, hence
   $$\operatorname{rank} L(T) \le \dim(\Lambda^{m-1} V_1 \otimes V_2^*) = 2m\binom{2m}{m-1} < 2m\binom{2m}{m} = \dim(\Lambda^m V_1 \otimes V_3).$$
   Dually, $\Lambda^{m+1} V_1 \otimes V_3$ is the unique equivariant linear successor of $\Lambda^m V_1 \otimes V_2^*$, so no equivariant linear map out of $\Lambda^m V_1 \otimes V_2^*$ is ever injective.
2. **Direct sums across $k$ or modes.** Any direct sum of Koszul flattenings $K_{m-1}(T)$ and $K_m(T)$ (across $k$ or across permutations of the three modes) is block-diagonal in the irreducible decomposition (since distinct modes or non-adjacent exterior degrees have zero $\operatorname{Hom}_G$), so each rectangular block has strictly smaller rank than its larger dimension, and the direct sum is never invertible.

**Proof.** By Pieri's rule, $\operatorname{Hom}_G(E' \otimes (V_1 \otimes V_2 \otimes V_3),\, \Lambda^m V_1 \otimes V_3) \ne 0$ for an irreducible $G$-module $E' = S_\lambda V_1 \otimes S_\mu V_2 \otimes S_\nu V_3$ requires removing one box from each mode of $(\Lambda^m V_1, \mathbb{F}, V_3)$:
- Mode 2: removing one box from $(0^n)$ gives $(0^{n-1}, -1) = V_2^*$.
- Mode 3: removing one box from $(1, 0^{n-1})$ gives $(0^n) = \mathbb{F}$.
- Mode 1: the single-column partition $(1^m, 0^m)$ has **only one** removable box (at row $m$), uniquely forcing $\lambda = (1^{m-1}, 0^{m+1}) = \Lambda^{m-1} V_1$.

Thus $E' \cong \Lambda^{m-1} V_1 \otimes V_2^*$ uniquely, and $\dim \operatorname{Hom}_G(E' \otimes (V_1 \otimes V_2 \otimes V_3),\, \Lambda^m V_1 \otimes V_3) = 1$. Any equivariant map $E \to \Lambda^m V_1 \otimes V_3$ vanishes on all other isotypic components of $E$ and on the $E'$-isotypic component $(E')^{\oplus r}$ acts as $(c_1, \dots, c_r) \otimes K_{m-1}(T)$, whose image lies in $\operatorname{im} K_{m-1}(T)$. The dual statement follows by transposing. $\square$

### Theorem 4.2 (Factorization Obstruction for Quadratic Double-Koszul Maps)

For even $n = 2m$, passing to degree $2$ in $T$ allows a natural square exterior map using the component $T^{-+-} \in \Lambda^2 V_1 \otimes \operatorname{Sym}^2 V_2 \otimes \Lambda^2 V_3$:
$$Q_m(T) : \Lambda^{m-1} V_1 \otimes V_2^* \otimes \Lambda^{m-1} V_3 \longrightarrow \Lambda^{m+1} V_1 \otimes V_2 \otimes \Lambda^{m+1} V_3,$$
which is square of size $2m\binom{2m}{m-1}^2 \times 2m\binom{2m}{m-1}^2$ because $\binom{2m}{m-1} = \binom{2m}{m+1}$.

**Obstruction for $n \ge 4$.** For every $m \ge 1$, $Q_m(T)$ factors (up to a factor of $2$) as $Q_m(T) = B(T) \circ A(T)$ through the intermediate space $\Lambda^m V_1 \otimes \Lambda^m V_3$:
$$\Lambda^{m-1} V_1 \otimes V_2^* \otimes \Lambda^{m-1} V_3 \xrightarrow{\;A(T)\;} \Lambda^m V_1 \otimes \Lambda^m V_3 \xrightarrow{\;B(T)\;} \Lambda^{m+1} V_1 \otimes V_2 \otimes \Lambda^{m+1} V_3,$$
where $A(T)(\omega_1 \otimes \beta \otimes \omega_3) = \sum_{i,k} T_{i,\beta,k}(\omega_1 \wedge e_i) \otimes (\omega_3 \wedge e_k)$ and $B(T)(\eta_1 \otimes \eta_3) = \sum_{i,j,k} T_{ijk}(\eta_1 \wedge e_i) \otimes e_j \otimes (\eta_3 \wedge e_k)$. Consequently,
$$\operatorname{rank} Q_m(T) \le \dim(\Lambda^m V_1 \otimes \Lambda^m V_3) = \binom{2m}{m}^2.$$
Comparing the intermediate dimension to the matrix size gives the ratio
$$\frac{\binom{2m}{m}^2}{2m\binom{2m}{m-1}^2} = \frac{(m+1)^2}{2m^3}.$$
- For $m = 1$ ($n = 2$), the ratio is $4/2 = 2 \ge 1$: $Q_1(T)$ is a $2 \times 2$ quadratic matrix whose determinant is **Cayley's degree-$4$ hyperdeterminant** (generically invertible).
- For **every** $m \ge 2$ ($n = 2m \ge 4$), $(m+1)^2 < 2m^3$, so $Q_m(T)$ is **always rank-deficient**. At $n = 4$ ($m = 2$), $Q_2(T)$ is $64 \times 64$ with exact generic rank $\binom{4}{2}^2 = 36 < 64$. $\square$

---

## 5. Breaking the Even-$n$ Barrier via Higher-Width Schur Flattenings

Theorem 4.1 shows that **single-column** (exterior) Schur flattenings cannot be square for even $n = 2m$. Remarkably, allowing partitions of **width $\ge 2$** completely resolves the even-$n$ squareness obstruction for every even $n \ge 4$.

### Theorem 5.1 (Infinite Families of Square Single-Mode Schur Flattenings for Every Even $n \ge 4$)

For every integer $n \ge 3$, consider the single-mode Schur flattening
$$L_{\lambda \to \lambda + e_a}(T) : S_\lambda V_1 \otimes V_2^* \longrightarrow S_{\lambda + e_a} V_1 \otimes V_3,$$
which is square if and only if $R(\lambda \to \lambda + e_a) = 1$, and whose determinant $P(T) = \det L_{\lambda \to \lambda + e_a}(T)$ (whenever nonzero) is a $\mathrm{GL}_n^3$-semi-invariant of degree $D = n \dim S_\lambda(\mathbb{F}^n)$ and uniform weight $w = \dim S_\lambda(\mathbb{F}^n)$ in every mode:
$$P\bigl((g_1, g_2, g_3) \cdot T\bigr) = (\det g_1 \det g_2 \det g_3)^w P(T). \tag{4}$$

1. **Impossibility at $n = 2$.** For $n = 2$, $\dim S_{(\lambda_1, \lambda_2)}(\mathbb{F}^2) = \lambda_1 - \lambda_2 + 1$; adding one box changes the dimension by $\pm 1$, so no single-mode square Schur flattening exists at $n = 2$.
2. **Rectangle-minus-1 family (unifying odd-$n$ Koszul and even-$n$ Schur).** For any factorization $n - 1 = (c + 1) p$ with integers $c, p \ge 1$, the partition $\lambda = (c^p, c-1, 0^{cp})$ with $a = p + 1$ ($\lambda' = (c^{p+1}, 0^{cp})$) satisfies $R(\lambda \to \lambda') = 1$:
   - Setting $c = 1, p = m$ recovers the **odd-$n$ Koszul flattening** $\Lambda^m V_1 \to \Lambda^{m+1} V_1$ for $n = 2m + 1$.
   - Setting $p = 1, c = n - 2$ gives a **universal two-row square Schur flattening**
     $$L_n(T) : S_{(n-2, n-3, 0^{n-2})} V_1 \otimes V_2^* \longrightarrow S_{(n-2, n-2, 0^{n-2})} V_1 \otimes V_3$$
     for **every** $n \ge 3$ (even or odd!).
   - Whenever $n \equiv 1 \pmod 3$ (including even $n = 4, 10, 16, \dots$), setting $c = 2, p = (n-1)/3$ gives a much smaller 2-column flattening $(2^p, 1, 0^{2p}) \to (2^{p+1}, 0^{2p})$.
3. **Two-column family for $n + 2$ not a power of $2$.** Whenever $n + 2$ has an odd divisor $d = 2q + 3 \ge 3$ (all even $n$ except $n = 2^k - 2$, such as $n = 6$), setting $r = (q+1)(n+2)/d$ and $p = n - q - r$ gives a square two-column transition
   $$(2^p, 1^q, 0^r) \longrightarrow (2^p, 1^{q+1}, 0^{r-1}), \qquad a = p + q + 1.$$

**Proof.**
*Weight law (4).* For any partition $\lambda$ of $N = |\lambda|$ boxes, $\det(S_\lambda g) = (\det g)^{N \dim(S_\lambda) / n}$ (by computing on diagonal matrices: the trace of the $\mathfrak{gl}_n$-weight sum is symmetric across the $n$ coordinates). Since $\dim S_{\lambda'} = \dim S_\lambda = w$ and $|\lambda'| = N + 1$, the mode-1 weight of $\det L_{\lambda \to \lambda'}(T)$ is
$$n\left(\frac{(N+1)w}{n} - \frac{Nw}{n}\right) = w.$$
In mode 2 ($V_2^* \to \mathbb{F}$), dualization and the inverse on the right give weight $0 - (-w) = w$; in mode 3 ($\mathbb{F} \to V_3$), the weight is $w - 0 = w$. This proves (4).

*Squareness of the rectangle-minus-1 family.* For $\lambda = (c^p, c-1, 0^{cp})$ and $a = p + 1$:
- For $1 \le j \le p$, $h_j - h_a = 1 + (a - j) \in \{2, \dots, p+1\}$, so $\prod_{j < a} (1 - \frac{1}{h_j - h_a}) = \prod_{t=2}^{p+1} \frac{t-1}{t} = \frac{1}{p+1}$.
- For $p+2 \le j \le n$, $h_a - h_j = (c - 1) + (j - a) \in \{c, \dots, c + cp - 1\}$, so $\prod_{j > a} (1 + \frac{1}{h_a - h_j}) = \prod_{t=c}^{c(p+1)-1} \frac{t+1}{t} = \frac{c(p+1)}{c} = p + 1$.
Thus $R(\lambda \to \lambda') = \frac{1}{p+1} \cdot (p+1) = 1$.

*Squareness of the two-column family.* For $\lambda = (2^p, 1^q, 0^r)$ ($p+q+r = n$) and $a = p+q+1$:
- The $p$ rows of length $2$ contribute $\prod_{t=q+3}^{p+q+2} \frac{t-1}{t} = \frac{q+2}{p+q+2}$.
- The $q$ rows of length $1$ contribute $\prod_{t=2}^{q+1} \frac{t-1}{t} = \frac{1}{q+1}$.
- The $r-1$ rows of length $0$ below $a$ contribute $\prod_{t=1}^{r-1} \frac{t+1}{t} = r$.
Thus $R = \frac{r(q+2)}{(q+1)(p+q+2)} = \frac{r(q+2)}{(q+1)(n - r + 2)}$, which equals $1$ if and only if $r(2q+3) = (q+1)(n+2)$. Since $\gcd(2q+3, q+1) = 1$, this has an integer solution $r$ (with $p = n - q - r \ge 0$ for $d \ge 3$) whenever $d = 2q+3$ divides $n+2$. $\square$

### Theorem 5.2 (Explicit $80 \times 80$ Generic-Invertibility Certificate for Even $n = 4$ and $\mathrm{TI}_{\mathrm{SL}}$ Readout)

At the smallest even dimension $n = 4$, the universal two-row flattening is
$$L_{(2,1)\to(2,2)}(T) : S_{(2,1)} V_1 \otimes V_2^* \longrightarrow S_{(2,2)} V_1 \otimes V_3,$$
of size $80 \times 80$ ($\dim S_{(2,1)} = \dim S_{(2,2)} = 20$), with explicit integral realization:
- $S_{(2,1)} V_1 := \ker\bigl(\Lambda^2 V_1 \otimes V_1 \xrightarrow{\wedge} \Lambda^3 V_1\bigr)$ (dimension $6 \cdot 4 - 4 = 20$ over every field);
- $S_{(2,2)} V_1 := \ker\bigl(\operatorname{Sym}^2(\Lambda^2 V_1) \xrightarrow{\wedge} \Lambda^4 V_1\bigr)$ (dimension $\binom{6+1}{2} - 1 = 20$ over every field, defined by the single Plücker relation $e_{01}e_{23} - e_{02}e_{13} + e_{03}e_{12} = 0$);
- For $v \in V_1$ and $x = \sum (a \wedge b) \otimes c \in S_{(2,1)} V_1$, the action $v \cdot x := \sum (a \wedge b) \odot (v \wedge c) \in \operatorname{Sym}^2(\Lambda^2 V_1)$ automatically satisfies the Plücker relation because $\sum (a \wedge b) \wedge (v \wedge c) = -v \wedge \sum (a \wedge b \wedge c) = 0$.

Then $P_4(T) := \det L_{(2,1)\to(2,2)}(T)$ is a homogeneous polynomial of degree $D = 80$ transforming by
$$P_4\bigl((g_1, g_2, g_3) \cdot T\bigr) = (\det g_1 \det g_2 \det g_3)^{20} P_4(T),$$
and satisfies:
1. **Nonvanishing in characteristic $2$ and $p \in \{5, 7, 1009\}$ (and hence $\mathbb{Q}$).** Explicit finite-field witnesses establish $\operatorname{rank} L_{(2,1)\to(2,2)}(T) = 80$ over $\mathbb{F}_{256}$ (characteristic $2$), $\mathbb{F}_5$, $\mathbb{F}_7$, and $\mathbb{F}_{1009}$.
2. **Exact modular obstruction in characteristic $3$.** Over any field of characteristic $3$, $\operatorname{rank} L_{(2,1)\to(2,2)}(T) \le 68 < 80$ for **every** $4 \times 4 \times 4$ tensor $T$ (with generic rank $68$ over $\mathbb{F}_9$). Indeed, the antisymmetrization map $\iota : \Lambda^3 V_1 \hookrightarrow \Lambda^2 V_1 \otimes V_1$, $a \wedge b \wedge c \mapsto (a \wedge b)\otimes c - (a \wedge c)\otimes b + (b \wedge c)\otimes a$, satisfies $\wedge \circ \iota = 3 \cdot \operatorname{id}_{\Lambda^3 V_1} \equiv 0 \pmod 3$, so $\Lambda^3 V_1$ (dimension $4$) embeds as a $\mathrm{GL}_4$-submodule of $S_{(2,1)} V_1$. Under $v \cdot (-)$, this submodule maps into the 1-dimensional space $\Lambda^4 V_1$ (via $v \wedge \Lambda^3 V_1 \to \Lambda^4 V_1$), so $L_{(2,1)\to(2,2)}(T)$ maps the $16$-dimensional subspace $\Lambda^3 V_1 \otimes V_2^*$ into a $4$-dimensional subspace $\Lambda^4 V_1 \otimes V_3$, forcing $\dim \ker L_{(2,1)\to(2,2)}(T) \ge 16 - 4 = 12$ and $\operatorname{rank} \le 80 - 12 = 68$.

**Corollary (Determinant-One 3-TI Readout for Even $n = 4$ in Characteristic $2$).** Let $q = 2^k$ with $4 \nmid k$ (so $\gcd(4, q-1) = 1$ and $\gcd(20, q-1) = \gcd(5, 2^k - 1) = 1$). Using one ordinary 3-tensor isomorphism query and $O(80^3)$ field operations in $\mathbb{F}_q$, the scalar readout $P_4(T) = \det L_{(2,1)\to(2,2)}(T)$ deterministically decides $4 \times 4 \times 4$ $\mathrm{TI}_{\mathrm{SL}}$ from a uniform source to **every** target on the recognized source set $\{T : P_4(T) \ne 0\}$, which has density at least $1 - 80/q$ by Schwartz–Zippel.

**Proof of Corollary.** By Theorem 5.2(1), $P_4 \not\equiv 0$ over $\overline{\mathbb{F}}_2$, so Schwartz–Zippel bounds the zero locus over $\mathbb{F}_q$ by $\deg(P_4)/q = 80/q$. When $P_4(T) \ne 0$ and $(g_1, g_2, g_3) \cdot T = S$, the transformation law gives $P_4(S)/P_4(T) = (\det g_1 \det g_2 \det g_3)^{20}$. Since $\gcd(20, q-1) = 1$, $P_4(S) = P_4(T)$ holds if and only if $\det g_1 \det g_2 \det g_3 = 1$. Since $\gcd(4, q-1) = 1$, every element of $\mathbb{F}_q^\times$ has a unique $4$-th root, so scaling $g_1, g_2$ by $(\det g_1)^{-1/4}, (\det g_2)^{-1/4}$ and $g_3$ by their inverse product preserves $T$ and sets all three determinants to $1$. $\square$

---

## 6. Computational Verification Summary and Open Questions

The companion script `verify_track3.py` executes exact finite-field Gaussian elimination and determinant checks for every theorem above. Key verified outputs:

| Test | Parameters | Matrix Shape | Verified Exact Rank | Notes |
| :--- | :--- | :--- | :--- | :--- |
| $T^{\otimes 2}$ (unmixed / mixed) | $n = 3, 4, 5$, $\mathbb{F}_{1009}$ | $n^3 \times n^3$ | $1$ / $n^2$ | Matches Theorem 2.1 |
| $T^{+++}, T^{+--}$ (Case 1 / Case 2) | $n = 3, 4, 5$, $\mathbb{F}_{1009}$ | $n^3 \times n^3$ | $3n^2-2$ ($25,46,73$) / $n^2$ ($9,16,25$) | Matches Theorem 2.2 |
| Koszul $K_{(n-1)/2}(T)$ | $n = 3, 5$, $\mathbb{F}_{1009}$ | $9 \times 9$, $50 \times 50$ | $9$, $50$ | Equivariance $w = 3, 10$ verified |
| Koszul $K_{m-1}, K_m(T)$ | $n = 4, 6$, $\mathbb{F}_{1009}$ | $24 \times 16$, $120 \times 90$ | $16$, $90$ | Strictly rectangular (Theorem 4.1) |
| $\operatorname{Sym}^2 \otimes \operatorname{Sym}^2 \otimes V_3^* \to \operatorname{Sym}^3 \otimes \operatorname{Sym}^3$ | $n = 4$, $\mathbb{F}_{1009}$ | $400 \times 400$ | $308$ | Exact corank $92 = \binom{4}{2}4^2 - \binom{4}{3}$ (Theorem 3.2) |
| Double-Koszul $Q_m(T)$ | $n = 2, 4$, $\mathbb{F}_{1009}$ | $2 \times 2$, $64 \times 64$ | $2$, $36$ | $n=2$ Cayley; $n=4$ exact $\binom{4}{2}^2 = 36$ (Theorem 4.2) |
| Even-$n$ Schur $L_{(2,1)\to(2,2)}(T)$ | $n = 4$, $\mathbb{F}_{256}, \mathbb{F}_5, \mathbb{F}_7, \mathbb{F}_{1009}$ | $80 \times 80$ | $80$ | Full rank; equivariance $w = 20$ verified (Theorem 5.2) |
| Even-$n$ Schur $L_{(2,1)\to(2,2)}(T)$ | $n = 4$, $\mathbb{F}_9$ (char $3$) | $80 \times 80$ | $68$ | Exact modular corank $12 = 16 - 4$ (Theorem 5.2) |

### Honest Assessment of Open Questions

1. **Generic invertibility of even-$n$ Schur flattenings for $n \ge 6$.** Theorem 5.1 constructs square single-mode Schur flattenings for every even $n \ge 4$ (e.g. $n=6$: $(3,3,1,0,0,0) \to (3,3,1,1,0,0)$ of size $7056 \times 7056$, and universal 2-row $(4,3) \to (4,4)$ of size $10584 \times 10584$; $n=8$: 2-column $(2,2,2,1,0,0,0,0) \to (2,2,2,1,1,0,0,0)$ of size $18816 \times 18816$). Generic invertibility is proved here only at $n = 4$ (by explicit witnesses); constructing a uniform combinatorial witness (analogous to the weighted-matching Vandermonde proof for odd-$n$ Koszul flattenings) for all even $n \ge 6$—and characterizing which primes $p$ suffer modular-representation drops like $p = 3$ at $n = 4$—remains open.
2. **Bypassing the $2^{\Omega(n)}$ barrier for 3-$\mathrm{TI}_{\mathrm{SL}}$.** Theorems 2.1, 2.2, 3.1, 3.2, and 3.3 together show that *neither* even-order tensor powers *nor* uniform bounded-degree / single-mode equivariant linear flattenings can yield a polynomial-size (or even sub-exponential) invertible flattening for 3-tensors. Any polynomial-time algorithm for average-case 3-$\mathrm{TI}_{\mathrm{SL}}$ over finite fields must therefore depart from equivariant linear flattenings—for example, via non-linear (higher-degree) invariants, randomized slicing/pencils, or direct algebraic invariants of the 3-tensor action rather than $\det L(T)$ of a linear flattening.
