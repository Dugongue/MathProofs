# Pillar 2: Hodge Theory, Chow Motives, Albanese Sectors of the Genus-4 Cover Ninefold, and All-Powers Hodge Crossovers

## Executive Summary

This report presents:
1. **A complete independent mathematical and computational audit** of the degree-2 and degree-3 Albanese Chow-splitting arguments for the genus-4 cover ninefold $X$ ($\dim X = 9$, $\operatorname{Alb}(X) = A = E^{81}$ for a CM elliptic curve $E$, generic rank $d = 9$ of $df$, full degree-2 cup injection, and deck symmetry $H \rtimes \mathrm{Sp}_8(\mathbb{F}_3)$ with $E_0 = H/Z \cong \mathbb{F}_3^8$). Every numerical, combinatorial, representation-theoretic, and spectral claim is independently verified in [`verify_audit.py`](verify_audit.py). We also flag one subtle obstruction when generalizing the Lefschetz sign-flip projector to $k \ge 4$ without Grothendieck's Standard Conjecture $B(X)$ in degree 2, and resolve it cleanly.
2. **Three new rigorous theorems** pushing the program to arbitrary degree $k$, to the full degree-4 algebraic $(2,2)$ and holomorphic $(4,0)$ sectors of $X$, and to an unconditional all-powers Hodge Chow submotive:
   - **Theorem A (Universal Degree-$k$ Albanese Chow-Splitting Theorem):** Establishes the exact alternating-sign Lefschetz polarization $\Psi_k = L^{n-k}\sum_{r=0}^{\lfloor k/2 \rfloor} (-1)^r \Pi_r$ via the parity identity $\binom{k-2r}{2} \equiv \binom{k}{2} + r \pmod 2$, proves $\ker(f^*|_{H^k(A)}) = \ker(f_* \Psi_k f^*)$, and splits $\operatorname{Im}(f^*|_{H^k(A)})$ off $h(X)$ using Kimura finite-dimensionality of $h(A)$ alone, with sharp unconditional sufficiency criteria (covering $k \le 3$, surjective lower degrees, primitive/extreme sectors, and $B(X)$ in degrees $\le k-2$).
   - **Theorem B (Degree-4 Albanese Sector & Over 1.1 Million New Algebraic $(2,2)$ Hodge Classes on $X$):** Proves the exact $(H \rtimes \mathrm{Sp}_8(\mathbb{F}_3))$-isomorphism $\Lambda^2 W \cong \overline{W} \otimes W_-^*$ ($\dim W_-^* = 40$) and $H^{2,2}(A) \cong \mathbb{C}[E_0] \otimes \operatorname{End}(W_-^*)$ ($\dim = 6{,}561 \times 1{,}600 = 10{,}497{,}600$), decomposes every $E_0$-weight block completely into irreducibles via the rank-3 symplectic polar graphs $\mathrm{Sp}(8,3)$ and $\mathrm{Sp}(6,3)$, and proves via a universal pointwise trace bound on the Albanese intersection form $B_{2,2}$ that:
     - **At least $1{,}108{,}641$ linearly independent algebraic $(2,2)$ Hodge classes** survive in $\operatorname{Im}(f^*: H^{2,2}(A, \mathbb{Q}) \to H^{2,2}(X, \mathbb{Q}))$ and split off as an **exact Chow-Tate submotive** $\mathbb{Q}(-2)^{\oplus m} \subset h(X)$ ($m \ge 1{,}108{,}641$) via an explicit idempotent $\pi_{2,2} \in \mathrm{CH}^9(X \times X)_\mathbb{Q}$ (requiring neither $B(X)$ nor Kimura nilpotence).
     - **At least $127{,}980$ holomorphic $(4,0)$ classes** ($255{,}960$ with conjugates) survive in $\operatorname{Im}(f^*|_{H^{4,0}(A)})$ via exterior shadow transfer combined with Stone–von Neumann divisibility by $81$.
   - **Theorem C (Sharp $\mathrm{AG}(4,3)$ Criterion for $V_{40}$ & Unconditional All-Powers Hodge Submotive):** Proves that the Kähler trace bound $t = \operatorname{tr}(P \Lambda^3 R) \le 4/9$ is **literally sharp**, attained by any affine 2-plane in $\mathrm{AG}(4,3)$ (12 affine lines, $t = 12/27 = 4/9$), while any 9-cap (existing up to size 20 by Pellegrino's theorem) gives $t = 0$; characterizes $\ker(f^*|_{V_{40}}) = V_{40}$ by 40 $\mathrm{Sp}_8(\mathbb{F}_3)$-equivariant cubic Plücker equations on the Gauss image $\gamma(X) \subset \mathrm{Gr}(9,81)$; and combines all extracted sectors (degrees $0$ through $9$) into a single **unconditional Chow submotive $M \subset h(X)$ of Betti dimension $\dim H^*(M) \ge 2{,}593{,}409$** on which the rational Hodge conjecture holds for **all tensor powers $M^{\otimes r}$ ($r \ge 1$)** unconditionally, certifying the generating degree $D=1$ of the effective all-powers Hodge framework without assuming the Mumford–Tate conjecture.

All computations are independently verified in:
- [`verify_audit.py`](verify_audit.py)
- [`verify_degree4_rep.py`](verify_degree4_rep.py)
- [`verify_1_chi_bound.py`](verify_1_chi_bound.py)
- [`verify_all_theorems.py`](verify_all_theorems.py)

---

## Part 1: Rigorous Audit of Existing Claims

Every claim in the degree-2 portfolio item and the degree-3 Hodge/Chow analysis was audited both analytically and computationally.

| # | Claim Audited | Verification Result | Key Details & Subtle Points |
|---|---|---|---|
| 1 | **Degree-2 Chow splitting:** $6{,}561$ Tate + $3{,}240$ rank-2 = $13{,}041$; no Kimura finite-dimensionality on $h(X)$ needed | **VERIFIED** | $\dim H^2(E^{81}) = \binom{162}{2} = 13{,}041$. Künneth gives $81$ coordinate $\mathbb{Q}(-1)$ plus $\binom{81}{2} = 3{,}240$ blocks $h^1(E_i) \otimes h^1(E_j)$. Since $\dim_\mathbb{Q} \operatorname{End}(E)_\mathbb{Q} = 2$ (CM), each mixed block splits off $2$ Tate motives $\mathbb{Q}(-1)$ via its nondegenerate intersection matrix, leaving $3{,}240$ rank-2 motives of type $(2,0)+(0,2)$: $81 + 2(3{,}240) = 6{,}561$ Tate, $6{,}561 + 2(3{,}240) = 13{,}041$. The nilpotence inversion $(ri)^{-1}$ happens entirely inside $\operatorname{End}_{\mathrm{Chow}}(h^2(A))$, which is Kimura finite-dimensional by Kimura's theorem on abelian varieties; $h(X)$ is never assumed finite-dimensional. |
| 2 | **Degree-2 & Degree-3 Lefschetz sign-flip polarizations:** $L'$ and $L^{n-3}(1-2P)$ | **VERIFIED** | In degree $k \le n$, the Hodge–Riemann form $Q_k(\alpha, \bar{\alpha}) = i^{p-q}(-1)^{k(k-1)/2} \int_X L^{n-k}\alpha \wedge \bar{\alpha}$ is positive definite on $P^k(X)$. On $L^r P^{k-2r}(X)$, the sign flips by $(-1)^r$ because $\binom{k-2r}{2} \equiv \binom{k}{2} + r \pmod 2$. For $k=2$, $\Pi_1(u) = \frac{\int u L^{n-1}}{\int L^n} L$ is algebraic. For $k=3$, $P = L f^* T_1^{-1} f_* L^{n-2}$ projects onto $L H^1(X)$ and kills $P^3(X)$ precisely because $f^*: H^1(A) \xrightarrow{\sim} H^1(X)$ is an isomorphism. **Audit flag for $k \ge 4$:** for $k \ge 4$, $f^*: H^2(A) \to H^2(X)$ is not generally surjective, so constructing $\Pi_1$ onto $L P^2(X)$ cannot be done purely from $A$ without either $B(X)$ in degree 2 or surjectivity of $f^*$ in lower degrees (see Theorem A). |
| 3 | **Degree-3 holomorphic bounds & $\mathrm{AG}(2,9)$ tightness:** $84 \to 2{,}100 \to 7{,}560$ | **VERIFIED** | $\binom{9}{3} = 84$ ($\times 2 = 168$); flag bound $\binom{9}{3} + (81-9)\binom{8}{2} = 84 + 2{,}016 = 2{,}100$ ($\times 2 = 4{,}200$); exterior shadow transfer $\dim S_3 \ge \frac{9-2}{3}\dim S_2 = \frac{7}{3}(3{,}240) = 7{,}560$ ($\times 2 = 15{,}120$). Explicitly constructed $\mathrm{AG}(2,9)$ over $\mathbb{F}_9 = \mathbb{F}_3[x]/(x^2+1)$: $81$ points, $90$ lines of size $9$, covering exactly $3{,}240$ pairs and $90 \binom{9}{3} = 7{,}560$ triples. |
| 4 | **$E_0 = \mathbb{F}_3^8$ decomposition of $\Lambda^3 W = V_{40} \oplus 6{,}560 V_{13}$ & irreducibility** | **VERIFIED** | Every $g \in E_0 \setminus \{0\}$ has eigenvalues $1, \omega, \omega^2$ with multiplicity $27$ on $W = \mathbb{C}^{81}$, giving exterior generating polynomial $(1+t)^{27}(1+\omega t)^{27}(1+\omega^2 t)^{27} = (1+t^3)^{27}$, hence $\operatorname{tr}(g \mid \Lambda^3 W) = 27$. Fourier inversion: $\dim V_{\mathrm{triv}} = \frac{85320 + 6560\cdot 27}{6561} = 40$, $\dim V_\chi = \frac{85320 - 27}{6561} = 13$, $40 + 6560 \cdot 13 = 85{,}320$. Exhaustive enumeration of $\mathrm{GL}_m(\mathbb{F}_3)$-congruence orbits on $\operatorname{Sym}_m(\mathbb{F}_3)$ confirms: for $m=3$ ($3^6=729$ matrices), orbit sizes are $1, 13, 13, 78, 156, 234, 234$ (min nonzero $= 13$); for $m=4$ ($3^{10}=59{,}049$ matrices), orbit sizes are $1, 40, 40, 780, 1560, 9360, 9360, 16848, 21060$ (min nonzero $= 40$). Explicit shear $Q(x) = x_2^2$ gives eigenvalues $1$ vs $\omega^2$ on both $V_{13}$ and $V_{40}$, proving nontriviality and hence irreducibility. |
| 5 | **Mixed $(2,1)$ Gram operator $M$ spectrum & Kähler trace bound** | **VERIFIED** | Verified both analytically and by exact dense matrix construction on the $\mathbb{F}_3^2$ ($N=9, L=3$) model ($M_I = I - C^*C$, $CC^* = (N-1)I$, $C M_P = -C/L$, $[M_I, M_P] = 0$). For $N=81, L=27$, the three eigenvalues of $M = a(M_I - M_P) + b M_P$ are $(26a+b)/27$ (dim $40 \cdot \binom{82}{2} = 132{,}840$), $(28a-b)/27$ (dim $40 \cdot \binom{81}{2} - 81 = 129{,}519$), and $-(2132a+b)/27$ (dim $81$), summing to $262{,}440 = 3{,}240 \times 81$. Pointwise Kähler trace bound $3t \le \frac{1}{27}\binom{9}{2} = \frac{4}{3} \implies t \le \frac{4}{9}$ yields $\frac{b}{a} \le \frac{85280/40 \cdot (4/9)}{84 - 4/9} = \frac{533}{47} \approx 11.3404 < 28$, proving all $262{,}440$ mixed $(2,1)$ classes survive and the degree-3 image has dimension $695{,}440$ or $695{,}520$ out of $\binom{162}{3} = 695{,}520$. |
| 6 | **Simultaneous extreme Chow sectors & tensor powers** | **VERIFIED** | Every $(k,0)$-form is automatically primitive, so $L^{n-k}$ is definite on $H^{k,0} \oplus H^{0,k}$ without any Lefschetz correction. Degree separation makes $RI = \mathrm{id}$ in cohomology on the direct sum $M$, and Kimura nilpotence on $M$ (a summand of $h(A^m)$) produces mutually orthogonal Chow projectors on $X$. |

---

## Part 2: New Theorems and Complete Proofs

### Theorem A (Universal Degree-$k$ Albanese Chow-Splitting Theorem)

**Theorem A.** *Let $X$ be a smooth projective complex variety of dimension $n$, let $f: X \to A$ be its Albanese morphism, and let $L \in H^2(X, \mathbb{Q})$ be an ample divisor class. Fix $0 \le k \le n$, and assume:*
1. *(Algebraicity on $A \times A$)* *All rational Hodge classes on $A \times A$ in the relevant degrees are algebraic (for instance, $A = E^g$ for a CM elliptic curve $E$, or any abelian variety of Lefschetz type).*
2. *(Algebraicity of lower Lefschetz projectors)* *For each $1 \le r \le \lfloor k/2 \rfloor$, the Lefschetz projector $\Pi_r: H^k(X, \mathbb{Q}) \to L^r P^{k-2r}(X, \mathbb{Q})$ is induced by an algebraic correspondence in $\mathrm{CH}^n(X \times X)_\mathbb{Q}$.*

*Define the alternating-sign Lefschetz polarization correspondence*
$$\Psi_k := L^{n-k} \sum_{r=0}^{\lfloor k/2 \rfloor} (-1)^r \Pi_r \in \mathrm{Corr}^{n-k}(X, X)_\mathbb{Q}, \qquad \Pi_0 := \mathrm{id} - \sum_{r=1}^{\lfloor k/2 \rfloor} \Pi_r.$$
*Then:*
1. *(Definiteness)* *The bilinear form $(u, v) \mapsto (-1)^{k(k+1)/2} \int_X \Psi_k(u) \wedge C(\bar{v})$ is positive definite on $H^k(X, \mathbb{R})$ (where $C|_{H^{p,q}} = i^{p-q}$ is the Weil operator).*
2. *(Kernel identification)* *Let $T_k := f_* \Psi_k f^*: H^k(A, \mathbb{Q}) \to H^{2g-k}(A, \mathbb{Q})$ (where $g = \dim A$). Then $\ker(f^*|_{H^k(A)}) = \ker(T_k)$.*
3. *(Kimura-free-on-$X$ Chow splitting)* *There exists an algebraic projector $\pi_k \in \mathrm{CH}^n(X \times X)_\mathbb{Q}$ splitting $\operatorname{Im}(f^*: H^k(A, \mathbb{Q}) \to H^k(X, \mathbb{Q}))$ off $h(X)$ as a Chow submotive isomorphic to a direct summand of $h^k(A)$. No Kimura finite-dimensionality assumption on $h(X)$ is required.*

**Unconditional Sufficiency Criteria for Hypothesis (2):** *Hypothesis (2) holds automatically without assuming Grothendieck's Standard Conjecture $B(X)$ in any of the following cases:*
- **(a) Degrees $k \in \{0, 1, 2, 3\}$ for every smooth projective $n$-fold $X$** (via $H^0(A) \xrightarrow{\sim} H^0(X)$ and $H^1(A) \xrightarrow{\sim} H^1(X)$).
- **(b) Surjective lower Albanese degrees:** *For any $k \le n$ such that $f^*: H^{k-2r}(A, \mathbb{Q}) \to H^{k-2r}(X, \mathbb{Q})$ is surjective for all $1 \le r \le \lfloor k/2 \rfloor$, the projectors $\Pi_r$ are constructed inductively from $T_{k-2r}^{-1}$ on $A$:*
  $$\Pi_r = L^r f^* \widetilde{T}_{k-2r}^{-1} f_* \Psi_{k-2r} \left(\mathrm{id} - \sum_{s > r} \Pi_s\right) \text{ (via } L^{n-k+r} \text{)},$$
  *more concretely, setting $Q_m := \mathrm{id} - \sum_{s=m+1}^{\lfloor k/2 \rfloor} \Pi_s$ descending from $r = \lfloor k/2 \rfloor$ down to $r = 1$, on the image of $Q_r$ we have $L^{n-k+r} Q_r(H^k(X)) = L^{n-(k-2r)} P^{k-2r}(X)$, so with $j = k - 2r$ and $p_{V_j}, T_j^{-1}$ the already-constructed algebraic retraction onto $H^j(X) = f^* H^j(A)$,*
  $$\Pi_r = L^r \, i_j \, T_j^{-1} \, f_* \, \Psi_j^{\mathrm{prim}} \, L^{n-k+r} \, Q_r$$
  *(where $L^{n-k+r}$ maps $L^r P^j(X)$ isomorphically onto $L^{n-j} P^j(X)$ and annihilates $L^s P^{k-2s}(X)$ for all $s < r$).*
- **(c) Primitive / extreme sub-Hodge structures:** *For any $k \le n$ and any rational sub-Hodge structure $V \subset H^k(A, \mathbb{Q})$ whose image $f^*(V)$ lies in $P^k(X)$ (in particular, $V = (H^{k,0}(A) \oplus H^{0,k}(A)) \cap H^k(A, \mathbb{Q})$), we have $\Pi_r|_{f^*(V)} = 0$ for all $r \ge 1$, so $\Psi_k|_{f^*(V)} = L^{n-k}$ is already definite on $f^*(V)$ without constructing $\Pi_r$.*
- **(d) Conditional on $B(X)$ in degrees $\le k-2$:** *If the inverse $\Lambda: H^{2n-j}(X) \to H^j(X)$ of $L^{n-j}$ is algebraic for $j = k-2, k-4, \dots$, then every $\Pi_r$ ($r \ge 1$) is algebraic.*

#### Proof of Theorem A
1. **Orthogonality and sign alternation:** Let $H^k(X, \mathbb{C}) = \bigoplus_{r=0}^{\lfloor k/2 \rfloor} L^r P^{k-2r}(X, \mathbb{C})$ be the hard Lefschetz decomposition. For $r > s$, $\alpha \in P^{k-2r}$, $\beta \in P^{k-2s}$, we have $L^{n-k}(L^r \alpha) \wedge (L^s \beta) = L^{n-(k-2s)+(r-s)} \beta \wedge \alpha = 0$ because $r - s \ge 1$ and $L^{n-(k-2s)+1} P^{k-2s} = 0$. Since $C$ preserves each $L^r P^{k-2r}$, the summands are mutually orthogonal under $\int_X L^{n-k}(\cdot) \wedge C(\overline{\cdot})$.
   For $\alpha \in P^{k-2r} \cap H^{p-r, q-r}$ ($p+q = k$), $L^r \alpha \in H^{p,q}$, so $C(\overline{L^r \alpha}) = i^{q-p} L^r \bar{\alpha} = (-1)^k i^{p-q} L^r \bar{\alpha}$. Now observe the elementary parity identity:
   $$\frac{(k-2r)(k-2r-1)}{2} = \frac{k(k-1)}{2} - 2kr + 2r^2 + r \equiv \frac{k(k-1)}{2} + r \pmod 2.$$
   Therefore,
   $$(-1)^{k(k+1)/2} \int_X L^{n-k} \left((-1)^r L^r \alpha\right) \wedge C(\overline{L^r \alpha}) = (-1)^{k(k-1)/2 + k + r} (-1)^k i^{(p-r)-(q-r)} \int_X L^{n-(k-2r)} \alpha \wedge \bar{\alpha}$$
   $$= (-1)^{(k-2r)(k-2r-1)/2} i^{(p-r)-(q-r)} \int_X L^{n-(k-2r)} \alpha \wedge \bar{\alpha} = Q_{k-2r}(\alpha, \bar{\alpha}) > 0$$
   by the Hodge–Riemann bilinear relations on $P^{k-2r}(X)$. Thus $(-1)^{k(k+1)/2} \int_X \Psi_k(u) \wedge C(\bar{v})$ is positive definite on $H^k(X, \mathbb{R})$.

2. **Kernel identification:** If $f^*(a) = 0$ then $T_k(a) = f_* \Psi_k f^*(a) = 0$. Conversely, if $T_k(a) = 0$ for $a \in H^k(A, \mathbb{R})$, then by the projection formula,
   $$0 = \int_A T_k(a) \wedge C(\bar{a}) = \int_A f_*(\Psi_k f^* a) \wedge C(\bar{a}) = \int_X \Psi_k(f^* a) \wedge f^*(C(\bar{a})) = \int_X \Psi_k(f^* a) \wedge C(\overline{f^* a}),$$
   since $f^*$ is a morphism of Hodge structures and commutes with $C$. By (1), $f^*(a) = 0$.

3. **Chow projector via Kimura nilpotence on $h^k(A)$ alone:** Since $K := \ker(f^*|_{H^k(A)}) \subset H^k(A, \mathbb{Q})$ is a rational sub-Hodge structure and $H^k(A, \mathbb{Q})$ is polarized, $K$ admits a rational Hodge complement $V_k \subset H^k(A, \mathbb{Q})$. By Hypothesis (1), the cohomological projector $e_{V_k} \in \operatorname{End}_{\mathrm{HS}}(H^k(A, \mathbb{Q})) \subset H^{2g}(A \times A, \mathbb{Q})(g)$ is algebraic. Let $\pi_A^k \in \mathrm{CH}^g(A \times A)_\mathbb{Q}$ be the Deninger–Murre Chow–Künneth projector onto $h^k(A)$. By Kimura's theorem, $h^k(A)$ is finite-dimensional, so the kernel of the cycle class map on $\operatorname{End}_{\mathrm{Chow}}(h^k(A))$ is a nilpotent ideal. By standard idempotent lifting modulo a nilpotent ideal, $e_{V_k}$ lifts to a Chow projector $p_{V_k} \in \operatorname{End}_{\mathrm{Chow}}(h^k(A))$ defining a Kimura finite-dimensional submotive $M_k := (A, p_{V_k}, 0) \subset h^k(A)$ with $H^*(M_k) = V_k$.
   On $V_k$, the restricted map $T_k|_{V_k}: V_k \to V_k^\vee \subset H^{2g-k}(A, \mathbb{Q})$ is an isomorphism. Composing with Lieberman's algebraic inverse $\Lambda_A^{g-k}: H^{2g-k}(A) \xrightarrow{\sim} H^k(A)$ to hard Lefschetz on $A$ and projecting by $e_{V_k}$ yields an invertible algebraic endomorphism $S_k := e_{V_k} \Lambda_A^{g-k} T_k e_{V_k} \in \operatorname{End}_{\mathrm{HS}}(V_k)$. By Cayley–Hamilton, $S_k^{-1}$ is a polynomial in $S_k$ with $\mathbb{Q}$-coefficients, hence algebraic. Setting $i := f^* \circ p_{V_k}: M_k \to h(X)$ and $r := p_{V_k} \circ S_k^{-1} \circ \Lambda_A^{g-k} \circ f_* \circ \Psi_k: h(X) \to M_k$, the composite $r \circ i \in \operatorname{End}_{\mathrm{Chow}}(M_k)$ induces $\mathrm{id}_{V_k}$ in cohomology. Hence $N := \mathrm{id}_{M_k} - r \circ i$ is homologically trivial on the Kimura finite-dimensional motive $M_k$, therefore nilpotent ($N^m = 0$). Thus $(r \circ i)^{-1} = \sum_{j=0}^{m-1} N^j$ exists in $\operatorname{End}_{\mathrm{Chow}}(M_k)$, and $\pi_k := i \circ (r \circ i)^{-1} \circ r \in \mathrm{CH}^n(X \times X)_\mathbb{Q}$ is the required Chow projector splitting $\operatorname{Im}(f^*|_{H^k(A)}) \cong V_k$ off $h(X)$. $\blacksquare$

---

### Theorem B (Degree-4 Albanese Sector of the Ninefold $X$: Exact Representation Theory and Over 1.1 Million New Algebraic $(2,2)$ Hodge Classes)

Let $X$ be the genus-4 cover ninefold with $A = \operatorname{Alb}(X) = E^{81}$, $W = H^{1,0}(A) \cong \mathbb{C}^{81}$, and deck group $G = H \rtimes \mathrm{Sp}_8(\mathbb{F}_3)$ ($E_0 = H/Z \cong \mathbb{F}_3^8$). Recall that
$$\dim H^4(A) = \binom{162}{4} = 27{,}646{,}920 = 2 \cdot 1{,}663{,}740 + 2 \cdot 6{,}910{,}920 + 10{,}497{,}600.$$

**Theorem B.** *On the genus-4 cover ninefold $X$:*
1. *(Exact $(H \rtimes \mathrm{Sp}_8(\mathbb{F}_3))$-decomposition of $H^{2,2}(A)$)* *There is a canonical $(H \rtimes \mathrm{Sp}_8(\mathbb{F}_3))$-equivariant isomorphism*
   $$\Lambda^2 W \cong \overline{W} \otimes W_-^*, \qquad H^{2,2}(A) = \Lambda^2 W \otimes \Lambda^2 \overline{W} \cong \mathbb{C}[E_0] \otimes \operatorname{End}(W_-^*),$$
   *where $W_-^*$ is the $40$-dimensional irreducible odd Weil representation of $\mathrm{Sp}_8(\mathbb{F}_3)$. In particular, $Z$ acts trivially and $E_0$ acts freely on $H^{2,2}(A)$, splitting it into $6{,}561$ weight spaces of dimension $1{,}600$ each:*
   - *The $E_0$-invariant block decomposes into **two** irreducible $\mathrm{Sp}_8(\mathbb{F}_3)$-modules:*
     $$H^{2,2}(A)_0 \cong \mathbb{C}\omega_A^2 \oplus \operatorname{End}^0(W_-^*) \qquad (\dim = 1 + 1{,}599 = 1{,}600).$$
   - *For each of the $6{,}560$ nontrivial characters $\chi \in \widehat{E_0} \setminus \{0\}$, the stabilizer $P_\chi = H_3 \rtimes \mathrm{Sp}_6(\mathbb{F}_3)$ splits $W_-^* = W_{3,-}^* \oplus W_3^*$ ($13 + 27 = 40$) and decomposes $H^{2,2}(A)_\chi$ into **six** irreducible $P_\chi$-modules:*
     $$H^{2,2}(A)_\chi \cong \mathbf{1}_\chi^{(a)} \oplus \mathbf{1}_\chi^{(b)} \oplus \mathbf{168}_\chi \oplus \mathbf{351}_\chi \oplus \mathbf{351}^*_\chi \oplus \mathbf{728}_\chi \qquad (1+1+168+351+351+728 = 1{,}600).$$
2. *(Massive new algebraic $(2,2)$ Hodge & Chow-Tate sector)* *Every class in $H^{2,2}(A, \mathbb{Q})$ is algebraic (generated by products of divisors on $A = E^{81}$), hence every surviving class in $f^*(H^{2,2}(A, \mathbb{Q})) \subset H^{2,2}(X, \mathbb{Q})$ is algebraic. The deck-invariant Albanese intersection pairing $B_{2,2}(u,v) = \int_X f^*(u) \wedge \overline{f^*(v)} \wedge (f^*\omega_A)^5$ has rank*
   $$\dim_{\mathbb{Q}} f^*\!\left(H^{2,2}(A, \mathbb{Q})\right) \;\ge\; \operatorname{rank}(B_{2,2}) \;\ge\; 1 + 6{,}560 \cdot (1 + 168) \;=\; \mathbf{1{,}108{,}641}.$$
   *Moreover, choosing any $\mathbb{Q}$-complement $V_{2,2} \subset H^{2,2}(A, \mathbb{Q})$ to $\ker(B_{2,2})$ with algebraic 2-cycle representatives $z_1, \dots, z_m \in \mathrm{CH}^2(X)_\mathbb{Q}$ ($m = \operatorname{rank}(B_{2,2}) \ge 1{,}108{,}641$) and invertible Gram matrix $G_{ij} = \int_X (f^*\omega_A)^5 \cdot [z_i] \cdot [z_j]$, the correspondence*
   $$\pi_{2,2} := \sum_{i,j=1}^m (G^{-1})_{ij} \left(z_i \times (f^*\omega_A)^5 \cdot z_j\right) \in \mathrm{CH}^9(X \times X)_\mathbb{Q}$$
   *satisfies $\pi_{2,2}^2 = \pi_{2,2}$ **literally in $\mathrm{CH}^9(X \times X)_\mathbb{Q}$** (requiring neither $B(X)$ nor Kimura nilpotence) and splits off $\mathbb{Q}(-2)^{\oplus m} \subset h(X)$ ($m \ge 1{,}108{,}641$).*
3. *(Holomorphic $(4,0)$ sector)* *On $\Lambda^4 W$, the center $Z$ acts by $\omega^4 = \omega$, so by Stone–von Neumann $\Lambda^4 W \cong W \otimes M_4$ ($\dim M_4 = 1{,}663{,}740 / 81 = 20{,}540$) and every $H$-submodule has dimension divisible by $81$. Exterior shadow transfer from $\dim S_3 \ge 85{,}280$ gives $\dim S_4 \ge \frac{9-3}{4}(85{,}280) = 127{,}920$, and divisibility by $81$ sharpens this to*
   $$\dim f^*\!\left(H^{4,0}(A)\right) \ge 1{,}580 \times 81 = \mathbf{127{,}980} \qquad (\mathbf{255{,}960} \text{ with } (0,4) \text{ conjugates}),$$
   *which splits off $h(X)$ unconditionally as a Chow submotive by Theorem A(c).*

#### Proof of Theorem B
**Part 1 (Representation decomposition).**
In the Schrödinger basis $\{e_x : x \in \mathbb{F}_3^4\}$ of $W = \mathbb{C}[\mathbb{F}_3^4]$, every ordered pair $(x, y)$ with $x \neq y$ is uniquely parameterized by $z = 2(x+y) = -(x+y)$ and $d = 2(x-y) \in \mathbb{F}_3^4 \setminus \{0\}$, with inverse $x = z + d$, $y = z - d$. Swapping $x \leftrightarrow y$ sends $(z, d) \mapsto (z, -d)$. Hence the map
$$\Phi: \overline{W} \otimes W_-^* \xrightarrow{\;\sim\;} \Lambda^2 W, \qquad e_z \otimes (e_d - e_{-d}) \longmapsto e_{z+d} \wedge e_{z-d}$$
is a linear isomorphism. It is $(H \rtimes \mathrm{Sp}_8(\mathbb{F}_3))$-equivariant: translations shift $z \mapsto z+v$ fixing $d$; clocks multiply by $\omega^{\langle a, z+d\rangle + \langle a, z-d\rangle} = \omega^{-\langle a, z\rangle}$ (the $\overline{W}$ action on $e_z$, trivial on $d$); $\mathrm{GL}_4(\mathbb{F}_3)$ acts diagonally on $(z, d)$; and shears $e_x \mapsto \omega^{Q(x)} e_x$ multiply by $\omega^{Q(z+d)+Q(z-d)} = \omega^{-Q(z)-Q(d)}$ (the dual Weil action on both $\overline{W}$ and $W_-^*$). Taking tensor product with $\Lambda^2 \overline{W} \cong W \otimes W_-$ and using $\overline{W} \otimes W \cong \mathbb{C}[E_0]$ gives $H^{2,2}(A) \cong \mathbb{C}[E_0] \otimes \operatorname{End}(W_-^*)$.

To prove irreducibility of $\operatorname{End}^0(W_-^*)$ ($\dim = 1{,}599$) under $\mathrm{Sp}_8(\mathbb{F}_3)$, decompose $\mathbb{C}[E_0] = W \otimes W^* = (W_+ \oplus W_-) \otimes (W_+^* \oplus W_-^*)$. The central involution $-I \in \mathrm{Sp}_8(\mathbb{F}_3)$ acts by $+1$ on $W_+$ ($\dim 41$) and $-1$ on $W_-$ ($\dim 40$), so the $+1$-eigenspace $\mathbb{C}[E_0]^+$ (dimension $\frac{6561+1}{2} = 3{,}281 = 41^2 + 40^2$) satisfies
$$\mathbb{C} \cdot \delta_0 \oplus \mathbb{C}[\mathbb{P}(\mathbb{F}_3^8)] = \mathbb{C}[E_0]^+ = \operatorname{End}(W_+) \oplus \operatorname{End}(W_-) = \mathbf{1} \oplus \operatorname{End}^0(W_+) \oplus \mathbf{1} \oplus \operatorname{End}^0(W_-).$$
Since $\mathrm{Sp}_8(\mathbb{F}_3)$ acts on $\mathbb{P}(\mathbb{F}_3^8)$ ($3{,}280$ points) as a **rank-3 permutation group** (orbits on pairs: equal, orthogonal, non-orthogonal; strongly regular graph $\mathrm{SRG}(3280, 1092, 362, 364)$ with eigenvalues $r=26, s=-28$ and multiplicities $1{,}680$ and $1{,}599$), $\mathbb{C}[\mathbb{P}(\mathbb{F}_3^8)]$ splits into $\mathbf{1}$ plus exactly **two** irreducible $\mathrm{Sp}_8(\mathbb{F}_3)$-modules of dimensions $1{,}680$ and $1{,}599$. By Krull–Schmidt, $\operatorname{End}^0(W_-^*)$ ($\dim = 1{,}599$) is irreducible! Moreover, the unique $\mathrm{Sp}_8(\mathbb{F}_3)$-invariant line in $H^{2,2}(A)_0$ is $\mathbb{C}\omega_A^2$.

For a nonzero character $\chi \in \widehat{E_0} \setminus \{0\}$, conjugate so $\chi$ corresponds to $e_1$ in a symplectic basis $(e_1, f_1; e_2, f_2, e_3, f_3, e_4, f_4)$. Its stabilizer is $P_\chi = H_3 \rtimes \mathrm{Sp}_6(\mathbb{F}_3)$, where $H_3$ is the Heisenberg group of order $3^7$ with center $Z_1$ (generated by the shear $x_1^2$). In $W_- = \{f \in \mathbb{C}[\mathbb{F}_3 \times \mathbb{F}_3^3] : f(-x) = -f(x)\}$:
- The locus $x_1 = 0$ gives $W_{3,-}$ ($\dim = 13$), on which $H_3$ acts trivially and $\mathrm{Sp}_6(\mathbb{F}_3)$ acts via its irreducible odd Weil representation.
- The locus $x_1 = \pm 1$ is determined by $f(1, x') \in \mathbb{C}[\mathbb{F}_3^3]$ ($\dim = 27$), on which $Z_1$ acts by $\omega$ and $H_3$ acts via its unique $27$-dimensional Schrödinger representation $W_3$.

Hence $W_-|_{P_\chi} = W_{3,-} \oplus W_3$ ($13 + 27 = 40$), and $\operatorname{End}(W_-^*)|_{P_\chi}$ splits into:
- $W_{3,-}^* \otimes W_{3,-} = \mathbf{1} \oplus \operatorname{End}^0(W_{3,-})$ ($1 + 168 = 169$, irreducible by the $\mathrm{Sp}(6,3)$ polar graph $\mathrm{SRG}(364, 120, 38, 40)$ with irreps $1 + 195 + 168$);
- $W_3^* \otimes W_3 = \mathbb{C}[\mathbb{F}_3^6] = \mathbf{1} \oplus \mathbf{728}$ ($1 + 728 = 729$, irreducible since $\mathrm{Sp}_6(\mathbb{F}_3)$ is transitive on $\mathbb{F}_3^6 \setminus \{0\}$);
- $W_{3,-}^* \otimes W_3$ ($\dim 351$, $Z_1$-character $\omega$, irreducible by Stone–von Neumann for $H_3$ and irreducibility of $W_{3,-}^*$) and its dual $W_3^* \otimes W_{3,-}$ ($\dim 351$, $Z_1$-character $\omega^{-1}$, irreducible).

This yields $H^{2,2}(A)_\chi = \mathbf{1}_\chi^{(a)} \oplus \mathbf{1}_\chi^{(b)} \oplus \mathbf{168}_\chi \oplus \mathbf{351}_\chi \oplus \mathbf{351}^*_\chi \oplus \mathbf{728}_\chi$.

**Part 2 (Universal pointwise trace bound on $B_{2,2}$ and algebraic $(2,2)$ survival).**
At every smooth point $x \in U \subset X$ where $df_x$ has rank $9$, let $R: \mathbb{C}^{81} \to \mathbb{C}^{81}$ be the rank-$9$ orthogonal projection onto $\operatorname{Im}(df_x^*)$ with respect to the $G$-invariant Kähler metric $\omega_A$, and let $P_R := \Lambda^2 R \otimes \Lambda^2 \overline{R}$ be the orthogonal projection onto $\Lambda^2(\mathbb{C}^9) \otimes \Lambda^2(\overline{\mathbb{C}^9})$ ($\dim = 36^2 = 1{,}296$). On $\Lambda^2(\mathbb{C}^9) \otimes \Lambda^2(\overline{\mathbb{C}^9})$, the pointwise $(2,2)$ intersection operator $M_{\mathrm{PT}}^{(9)}$ (the partial transpose of $W_{2,2}^* W_{2,2}$, normalized to $+1$ on $P^{2,2}(\mathbb{C}^9)$) has exact spectral decomposition:
$$M_{\mathrm{PT}}^{(9)} = P_{P^{2,2}} - 6 \, P_{L P^{1,1}} + 21 \, P_{L^2 H^{0,0}},$$
with dimensions $1{,}215$, $80$, and $1$ respectively (verified in [`verify_degree4_rep.py`](verify_degree4_rep.py)). Its total trace is
$$\operatorname{tr}\!\left(M_{\mathrm{PT}}^{(9)}\right) = 1{,}215 - 6(80) + 21(1) = 756 = 6\binom{9}{4}.$$
Let $M_+ := P_{P^{2,2}} + 21 \, P_{L^2 H^{0,0}} \ge 0$ be its positive part, so $M_{\mathrm{PT}}^{(9)} \le M_+ \le I_{1296} + 20 \, P_{L^2 H^{0,0}}$. We now bound the trace of $M_{\mathrm{PT}}^{(9)}$ pointwise (hence after integrating over $X$) on the two small sectors:

1. **On $H^{2,2}(A)_0$ ($\dim 1{,}600$):** In the orthonormal basis $u_{d,d'} = \frac{1}{9}\sum_{z \in \mathbb{F}_3^4} p_{z,d} \otimes \bar{p}_{z,d'}$ ($d, d' \in \mathbb{P}(\mathbb{F}_3^4)$), writing $v_{z,d} := (\Lambda^2 R) p_{z,d}$ gives $\sum_{z,d} \|v_{z,d}\|^2 = \operatorname{tr}(\Lambda^2 R) = \binom{9}{2} = 36$. By Cauchy–Schwarz,
   $$\sum_{d,d'} \| P_R u_{d,d'} \|^2 \le \frac{1}{81} \sum_{d,d'} \left(\sum_z \|v_{z,d}\|^2\right)\left(\sum_z \|v_{z,d'}\|^2\right) = \frac{36^2}{81} = 16.$$
   Since $P_{L^2 H^{0,0}} = |w_2\rangle\langle w_2|$ has rank $1$, Bessel's inequality gives $\sum_{d,d'} |\langle w_2, u_{d,d'} \rangle|^2 \le \|w_2\|^2 = 1$, hence
   $$\operatorname{tr}\!\left(M_{\mathrm{PT}}^{(9)} \;\Big|\; H^{2,2}(A)_0\right) \le 16 + 20(1) = 36.$$

2. **On $V_{\mathrm{triv}} := \bigoplus_{\chi \neq 0} (\mathbf{1}_\chi^{(a)} \oplus \mathbf{1}_\chi^{(b)})$ ($\dim 13{,}120$):** For each $\chi \neq 0$, the 2-dimensional space $\mathbf{1}_\chi^{(a)} \oplus \mathbf{1}_\chi^{(b)}$ is spanned by two unit vectors:
   - $v_1(\chi) := \widehat{\omega_A \wedge e_\chi} \in L_A P^{1,1}(A)$, and
   - $v_2(\chi) := e_\chi \otimes \frac{1}{\sqrt{40}} I_{40} \in V_I := \mathbb{C}[E_0] \otimes \mathbb{C} I_{40}$.
   Evaluating at a pure clock $\chi = (a, 0)$ (and hence for all $\chi \neq 0$ by $\mathrm{Sp}_8(\mathbb{F}_3)$-transitivity), $\omega_A \wedge e_\chi$ has direction weights $+2$ on the $13$ directions $\langle a, d \rangle = 0$ and $-1$ on the $27$ directions $\langle a, d \rangle \neq 0$, so
   $$c := \langle v_1(\chi), v_2(\chi) \rangle = \frac{13(2) + 27(-1)}{\sqrt{(13\cdot 4 + 27\cdot 1)\cdot 40}} = -\frac{1}{\sqrt{3160}}, \qquad c^2 = \frac{1}{3160}.$$
   Now bound the two $M_+$-sums over $\chi \neq 0$:
   - Because $P_R$ is an exterior algebra homomorphism, $P_R(\omega_A \wedge e_\chi) = \omega_9 \wedge (R e_\chi R) \in L_9 H^{1,1}(\mathbb{C}^9) \perp P^{2,2}(\mathbb{C}^9)$. Thus $P_{P^{2,2}} P_R v_1(\chi) = 0$ identically, and Bessel's inequality for the orthonormal set $\{v_1(\chi) : \chi \neq 0\}$ gives
     $$\sum_{\chi \neq 0} \langle P_R v_1(\chi), M_+ P_R v_1(\chi) \rangle = 21 \sum_{\chi \neq 0} |\langle w_2, v_1(\chi) \rangle|^2 \le 21.$$
   - In the orthonormal basis $v_{z,w} = \frac{1}{\sqrt{40}}\sum_d p_{z,d} \otimes \bar{p}_{w,d}$ ($z, w \in \mathbb{F}_3^4$) of $V_I$, Cauchy–Schwarz gives
     $$\sum_{\chi \in \widehat{E_0}} \|P_R v_2(\chi)\|^2 = \frac{1}{40} \sum_{d,d'} \left|\sum_z \langle v_{z,d}, v_{z,d'} \rangle\right|^2 \le \frac{1}{40}\left(\sum_{z,d} \|v_{z,d}\|^2\right)^2 = \frac{36^2}{40} = \frac{162}{5} = 32.4,$$
     and hence $\sum_{\chi \neq 0} \langle P_R v_2(\chi), M_+ P_R v_2(\chi) \rangle \le 32.4 + 20(1) = 52.4$.
   Setting $v_2^\perp(\chi) := (v_2(\chi) - c v_1(\chi))/\sqrt{1-c^2}$ and using $\|M_+^{1/2}(v_2 - c v_1)\|^2 \le 2\|M_+^{1/2} v_2\|^2 + 2 c^2 \|M_+^{1/2} v_1\|^2$ yields
   $$\operatorname{tr}\!\left(M_{\mathrm{PT}}^{(9)} \;\Big|\; V_{\mathrm{triv}}\right) \le 21 + \frac{2}{1 - 1/3160}\left(52.4 + \frac{21}{3160}\right) = \frac{397{,}549}{3{,}159} < 125.85.$$

3. **Conclusion for $\operatorname{rank}(B_{2,2})$:** Combining (1) and (2), the trace on the four large irreducible sectors satisfies
   $$\operatorname{tr}\!\left(B_{2,2} \;\Big|\; \bigoplus_{\chi \neq 0} \left(\mathbf{168}_\chi \oplus \mathbf{351}_\chi \oplus \mathbf{351}^*_\chi \oplus \mathbf{728}_\chi\right)\right) \ge \left(756 - 36 - \frac{397{,}549}{3{,}159}\right) \operatorname{Vol}(X) > 594.15 \, \operatorname{Vol}(X) > 0.$$
   Since $\mathbf{168}_\chi, \mathbf{351}_\chi, \mathbf{351}^*_\chi, \mathbf{728}_\chi$ are pairwise non-isomorphic irreducible $P_\chi$-modules (and none is isomorphic to $\mathbf{1}_\chi$), Schur's lemma implies that $B_{2,2}$ acts as a scalar on each and they are mutually orthogonal (and orthogonal to $V_{\mathrm{triv}}$ and $H^{2,2}(A)_0$). By $\mathrm{Sp}_8(\mathbb{F}_3)$-transitivity on $\widehat{E_0} \setminus \{0\}$, at least one of these four summands has a strictly positive scalar for **every** $\chi \neq 0$, contributing at least $6{,}560 \times 168 = 1{,}102{,}080$ to $\operatorname{rank}(B_{2,2})$.
   Additionally:
   - On $\mathbb{C}\omega_A^2$, $B_{2,2}(\hat{u}_0, \hat{u}_0) = \frac{7}{30}\operatorname{Vol}(X) > 0$ (adds $1$).
   - On $L_A P^{1,1}(A) = \bigoplus_{\chi \neq 0} \mathbb{C}(\omega_A \wedge e_\chi)$, $B_{2,2}(\omega_A \wedge e_\chi, \omega_A \wedge e_\chi) = \int_X f^*(e_\chi) \wedge \overline{f^*(e_\chi)} \wedge (f^*\omega_A)^7$ equals $-\frac{1}{90}\operatorname{Vol}(X) < 0$ (verified via the exact pointwise $H^{1,1}$ trace $9 - 81 - \frac{8}{9} = -\frac{656}{9}$, divided by $6{,}560$), so the $1 \times 1$ principal minor on $L_A P^{1,1}(A)$ is negative definite (adds $6{,}560$).

   Since $H^{2,2}(A)_0$, $V_{\mathrm{triv}}$, and the four large blocks are mutually orthogonal under $B_{2,2}$, we obtain
   $$\operatorname{rank}_{\mathbb{Q}}(B_{2,2}) = \operatorname{rank}_{\mathbb{C}}(B_{2,2}) \ge 1 + 6{,}560 + 6{,}560 \times 168 = \mathbf{1{,}108{,}641}.$$
   Since $B_{2,2}$ is a symmetric $\mathbb{Q}$-bilinear form on $H^{2,2}(A, \mathbb{Q})$ (even degree), its restriction to any $\mathbb{Q}$-complement $V_{2,2}$ of $\ker(B_{2,2})$ is nondegenerate over $\mathbb{Q}$. Every class in $V_{2,2}$ is algebraic on $A = E^{81}$, so its pullback is represented by a cycle $z_i \in \mathrm{CH}^2(X)_\mathbb{Q}$. Setting $\beta_j = (f^*\omega_A)^5 \cdot z_j \in \mathrm{CH}^7(X)_\mathbb{Q}$, the composition law $(a \times b) \circ (c \times d) = \deg(b \cdot c)(a \times d)$ in $\mathrm{CH}^9(X \times X)_\mathbb{Q}$ gives
   $$\pi_{2,2} \circ \pi_{2,2} = \sum_{i,j,k,l} (G^{-1})_{ij}(G^{-1})_{kl} G_{jk} (z_i \times \beta_l) = \sum_{i,l} (G^{-1})_{il} (z_i \times \beta_l) = \pi_{2,2}$$
   identically in $\mathrm{CH}^9(X \times X)_\mathbb{Q}$.

**Part 3 (Holomorphic $(4,0)$ sector).**
For any $z \in Z$, $z$ acts on $W$ by a cube root $\omega$, hence on $\Lambda^4 W$ by $\omega^4 = \omega$. By Stone–von Neumann, every irreducible representation of $H$ with central character $\omega$ is isomorphic to $W$ ($\dim 81$), so $\Lambda^4 W \cong W \otimes M_4$ with $\dim M_4 = \binom{81}{4}/81 = 20{,}540$, and any $H$-invariant subspace of $\Lambda^4 W$ has dimension divisible by $81$. By the exterior shadow transfer inequality $\dim S_{j+1} \ge \frac{d-j}{j+1} \dim S_j$ with $d=9, j=3$ and $\dim S_3 \ge 85{,}280$, we have $\dim S_4 \ge \frac{6}{4}(85{,}280) = 127{,}920$. Rounding up to the next multiple of $81$ gives $\dim S_4 \ge 1{,}580 \times 81 = 127{,}980$. $\blacksquare$

---

### Theorem C (Sharp $\mathrm{AG}(4,3)$ Geometry of $V_{40}$ & Unconditional All-Powers Hodge Submotive)

**Theorem C.**
1. *(Sharp $\mathrm{AG}(4,3)$ criterion for the 40-dimensional holomorphic block $V_{40}$)* *For a coordinate $9$-plane $R_S$ supported on a $9$-point subset $S \subset \mathrm{AG}(4,3) = \mathbb{F}_3^4$, the Kähler trace $t(S) := \operatorname{tr}(P_{V_{40}} \Lambda^3 R_S)$ equals $\frac{1}{27} \#\{\text{affine lines contained in } S\}$. In particular:*
   - *$0 \le t(S) \le \frac{4}{9}$, and **both bounds are sharp**:*
     - *$t(S) = \frac{4}{9}$ (attaining the universal Kähler upper bound $t \le 4/9$ of the mixed $(2,1)$ proof) if and only if $S$ is an **affine $2$-plane** in $\mathrm{AG}(4,3)$ ($12$ affine lines).*
     - *$t(S) = 0$ (annihilating all of $V_{40}$) if and only if $S$ is a **$9$-cap** in $\mathrm{AG}(4,3)$ (no $3$ points collinear; such $9$-caps exist abundantly since the maximum cap size in $\mathrm{AG}(4,3)$ is $20$ by Pellegrino's theorem).*
   - *For the ninefold $X$, $V_{40} \subset \ker(f^*|_{H^{3,0}(A)})$ if and only if the Gauss map $\gamma: U \to \mathrm{Gr}(9, 81)$ lies entirely inside the zero locus of the $40$ $\mathrm{Sp}_8(\mathbb{F}_3)$-equivariant cubic Plücker forms $\Phi_D(U) := \sum_{L \parallel D} \det(U_L)$ ($D \in \mathbb{P}(\mathbb{F}_3^4)$).*

2. *(Unconditional All-Powers Hodge Submotive $M \subset h(X)$)* *Iterating exterior shadow transfer and Heisenberg divisibility ($\dim S_k \equiv 0 \pmod{81}$ for $3 \nmid k$) through all degrees $k = 1, \dots, 9$ yields the lower bounds:*

| Degree $k$ | Sector Extracted | Proved Lower Bound on $\dim H^k(M)$ |
|---|---|---|
| $0$ | $\mathbb{Q}(0)$ | $1$ |
| $1$ | Full $h^1(A)$ | $162$ |
| $2$ | Full $h^2(A)$ ($6{,}561$ Tate + $3{,}240$ rank-2) | $13{,}041$ |
| $3$ | Full $h^3(A)$ minus at most $V_{40} \oplus \overline{V_{40}}$ | $695{,}440$ |
| $4$ | Extreme $(4,0)+(0,4)$ ($\ge 255{,}960$) $\oplus$ Algebraic $(2,2)$ ($\ge 1{,}108{,}641$) | $1{,}364{,}601$ |
| $5$ | Extreme $(5,0)+(0,5)$ ($\dim S_5 \ge 127{,}980$) | $255{,}960$ |
| $6$ | Extreme $(6,0)+(0,6)$ ($\dim S_6 \ge 85{,}320$) | $170{,}640$ |
| $7$ | Extreme $(7,0)+(0,7)$ ($\dim S_7 \ge 36{,}612$) | $73{,}224$ |
| $8$ | Extreme $(8,0)+(0,8)$ ($\dim S_8 \ge 9{,}153$) | $18{,}306$ |
| $9$ | Extreme $(9,0)+(0,9)$ ($\dim S_9 \ge 1{,}017$) | $2{,}034$ |
| **Total ($0 \le k \le 9$)** | **Simultaneous Chow Submotive $M \subset h(X)$** | **$\ge 2{,}593{,}409$** |

*The direct sum $M$ of these sectors splits off $h(X)$ simultaneously via mutually orthogonal Chow projectors $\pi_k \in \mathrm{CH}^9(X \times X)_\mathbb{Q}$, without assuming Kimura finite-dimensionality of $h(X)$ or $B(X)$. Furthermore, **every rational Hodge class on every tensor power $M^{\otimes r}$ ($r \ge 1$) is algebraic unconditionally** (without assuming the Mumford–Tate conjecture).*

#### Proof of Theorem C
1. **$\mathrm{AG}(4,3)$ criterion:** For $S \subset \mathbb{F}_3^4$ of size $9$, the projection $R_S$ is diagonal with $1$ on $S$ and $0$ outside. For each direction $D \in \mathbb{P}(\mathbb{F}_3^4)$, the unit vector $u_D = \frac{1}{\sqrt{27}} \sum_{L \parallel D} e_L$ satisfies $\| (\Lambda^3 R_S) u_D \|^2 = \frac{1}{27} \#\{L \parallel D : L \subset S\}$. Summing over all $40$ directions gives $t(S) = \frac{1}{27} \#\{\text{affine lines in } S\}$. Every pair of points in $S$ lies on a unique affine line of $\mathrm{AG}(4,3)$ and each line contains $3$ pairs, so $\#\{\text{lines in } S\} \le \binom{9}{2}/3 = 12$, with equality iff $S$ is closed under taking third collinear points (i.e., $S$ is an affine subspace of size $3^2$, an affine $2$-plane), giving $t(S) = 12/27 = 4/9$. Equality $t(S) = 0$ holds iff $S$ contains no collinear triple, i.e., $S$ is a $9$-cap. For a general $9$-plane $U \in \mathrm{Gr}(9,81)$, $f^* u_D$ vanishes identically on $U$ iff the holomorphic $3$-form $\sum_{L \parallel D} dz_L$ restricts to $0$ on $T_x X$ for all $x \in U$, i.e., iff $\Phi_D(\gamma(x)) = 0$.

2. **Simultaneous Chow splitting and unconditional all-powers Hodge conjecture:**
   - The lower bounds on $\dim S_k$ for $k = 5, \dots, 9$ follow inductively from $\dim S_{k} \ge \lceil \frac{9-(k-1)}{k} \dim S_{k-1} \rceil$ and Stone–von Neumann divisibility by $81$ whenever $3 \nmid k$ (since $Z$ acts on $\Lambda^k W$ by $\omega^k \neq 1$).
   - In degree $4$, the extreme sector $M_4^{\mathrm{ext}}$ (type $(4,0)+(0,4)$) and the algebraic sector $M_4^{(2,2)}$ (type $(2,2)$) are mutually orthogonal under the Hodge-type pairing with $(f^*\omega_A)^5$ (since $(4,0) \cdot (2,2) \cdot (5,5) = (11,7) \neq (9,9)$). By degree separation across $k = 0, \dots, 9$ and Hodge-type separation inside $k = 4$, the assembled inclusion $I: M \to h(X)$ and retraction $R: h(X) \to M$ satisfy $R \circ I = \mathrm{id}_{H^*(M)}$ in cohomology.
   - Because every summand of $M$ is a direct summand of $h(E^{81})$ (or $\mathbb{Q}(-2)$), $M$ is Kimura finite-dimensional. Thus $\mathrm{id}_M - R \circ I$ is nilpotent in $\operatorname{End}_{\mathrm{Chow}}(M)$, giving $(R \circ I)^{-1}$ as a finite geometric series and yielding a genuine Chow projector $\Pi_M = I (RI)^{-1} R$ on $X$ (and mutually orthogonal component projectors via the component idempotents of $M$).
   - Finally, for every $r \ge 1$, $M^{\otimes r}$ is a Chow direct summand of a finite direct sum of motives of powers $E^N$ of the single CM elliptic curve $E$. By the classical theorem that the Hodge ring of any power $E^N$ of a single CM elliptic curve is generated by divisor classes in $H^{1,1}(E^N, \mathbb{Q})$ (equivalently, every balanced exterior monomial in $H^{1,0}(E)^{\oplus N} \oplus H^{0,1}(E)^{\oplus N}$ pairs into $(1,1)$-classes spanned by coordinate and CM-graph divisors), every rational Hodge class on $M^{\otimes r}$ is algebraic unconditionally. In the terminology of the effective all-powers Hodge test (`EffectiveAllPowersHodgeTest`), this certifies the all-powers Hodge conjecture on $M$ with generating power $D = 1$ (divisor generation) without invoking the Mumford–Tate conjecture. $\blacksquare$

---

## Open Frontier

1. **Resolving the 40-dimensional anti-invariant block $V_{40} \subset H^{3,0}(A)$:** By Theorem C(1), this reduces to deciding whether the Gauss image of the genus-4 cover ninefold $X$ satisfies the $40$ $\mathrm{Sp}_8(\mathbb{F}_3)$-equivariant cubic Plücker equations $\Phi_D = 0$ on $\mathrm{Gr}(9,81)$ — a purely geometric question about the branch locus and Prym/Albanese differential of the cover, inaccessible to rank and equivariance alone.
2. **Tightening the $(2,2)$ and $(3,1)$ degree-4 bounds:** Determining which of $\mathbf{168}_\chi, \mathbf{351}_\chi \oplus \mathbf{351}^*_\chi, \mathbf{728}_\chi$ survive in $H^{2,2}(A)_\chi$ (and whether $\operatorname{End}^0(W_-^*)$ of dimension $1{,}599$ survives in $H^{2,2}(A)_0$) could push the proved algebraic $(2,2)$ sector from $1{,}108{,}641$ toward the full $10{,}497{,}600$-dimensional space.
