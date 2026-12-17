# Dimension-Free Impossibility for $k = 3$ and Complete Classification of Pauli-Stabilizer $3$-Fold Unbiased Triples

## Proofs

## 1. Proofs of Theorem 1 and Corollary 1.1

### Proof of Theorem 1
Orthogonality of Row $0$ and Row $1$ gives $I_r + U_{11} + U_{12} = 0$, so $U_{12} = -I_r - U_{11}$. Since $U_{11}, U_{12} \in U(r)$,
$$I_r = U_{12}^\dagger U_{12} = (-I_r - U_{11}^\dagger)(-I_r - U_{11}) = 2I_r + U_{11} + U_{11}^\dagger \implies U_{11} + U_{11}^\dagger = -I_r.$$
Setting $X := U_{11}$ gives $X^2 + X + I_r = 0$ and $U_{12} = -I_r - X = X^\dagger$. Orthogonality of Column $0$ with Columns $1$ and $2$ forces $U_{21} = -I_r - X = X^\dagger$ and $U_{22} = -I_r - X^\dagger = X$. $\square$

### Proof of Corollary 1.1
Left-multiplying rows of $U$ by $\operatorname{diag}(U_{00}^\dagger, U_{10}^\dagger, U_{20}^\dagger)$ (preserving $A_a$) sets $U_{a0} = I_r$; right-multiplying columns of $U$ by $\operatorname{diag}(I_r, U_{01}^\dagger, U_{02}^\dagger)$ (preserving $B_b$) sets $U_{0b} = I_r$; Theorem 1 yields $U$. Right-multiplying columns of $V$ sets $V_{0c} = I_r$, and applying Theorem 1 to $\operatorname{diag}(I_r, D_1^\dagger, D_2^\dagger) V$ ($D_a := V_{a0}$) yields $V$. Direct multiplication gives $W_{abc} = 3^{3/2} A_a C_c B_b A_a = V_{ac} T_{bc}^\dagger U_{ab}^\dagger$ on $\operatorname{ran}(A_a)$. $\square$

---

## 2. Proofs of Theorem 2 and Proposition 2.1

### Proof of Theorem 2
Suppose $(A, B, C)$ is a $3$-outcome $3$-fold unbiased triple on $\mathbb{C}^{3r}$ ($r \ge 1$) in canonical form (Corollary 1.1), so $W_{abc} + W_{abc}^\dagger = \frac{2}{\sqrt{3}} I_r$ for all $a, b, c$.

**Step 1 (Clifford structure of $D_1, D_2$):** Set $D_0 := I_r$ and $Q_a := W_{a00} = D_a T_{00}^\dagger \in U(r)$, where $T_{00} = \frac{1}{\sqrt{3}}(I_r + D_1 + D_2) \in U(r)$. Since $Q_a + Q_a^\dagger = \frac{2}{\sqrt{3}} I_r$, write $Q_a = \frac{1}{\sqrt{3}}I_r + i\sqrt{\frac{2}{3}} J_a$ with $J_a = J_a^\dagger$ and $J_a^2 = I_r$. Summing gives $Q_0 + Q_1 + Q_2 = \sqrt{3}\,T_{00} T_{00}^\dagger = \sqrt{3}\,I_r$, forcing $J_0 + J_1 + J_2 = 0$, hence $(J_0 + J_1)^2 = (-J_2)^2 = I_r \implies J_0 J_1 + J_1 J_0 = -I_r$ (and symmetrically for all $a \ne a'$).

Computing $D_1 = Q_1 Q_0^\dagger = \frac{1}{3}I_r + \frac{2}{3}J_1 J_0 + i\frac{\sqrt{2}}{3}(J_1 - J_0)$ yields $D_1 + D_1^\dagger = \frac{2}{3}I_r + \frac{2}{3}(J_1 J_0 + J_0 J_1) = 0$; identically $D_2 + D_2^\dagger = 0$, so $D_1^2 = D_2^2 = -I_r$. Unitarity of $T_{00}$ gives $3I_r = (I_r - D_1 - D_2)(I_r + D_1 + D_2) = 3I_r - (D_1 D_2 + D_2 D_1)$, so $D_1 D_2 + D_2 D_1 = 0$. Defining $E_1 := iD_1$, $E_2 := iD_2$, $E_3 := -i E_1 E_2 = i D_1 D_2$, we have $E_j = E_j^\dagger$, $\{E_j, E_\ell\} = 2\delta_{j\ell} I_r$, and $D_1 = -i E_1$, $D_2 = -i E_2$, $D_1 D_2 = -i E_3$.

**Step 2 (Clifford anticommutation contradiction with $X$):** Write $X = -\frac{1}{2}I_r + i\frac{\sqrt{3}}{2} K$ where $K = \frac{1}{i\sqrt{3}}(X - X^\dagger)$ satisfies $K = K^\dagger$ and $K^2 = I_r$. Using $T_{10} = \frac{1}{\sqrt{3}}(I_r + X^\dagger D_1 + X D_2)$, $W_{010} = T_{10}^\dagger$, $W_{110} = D_1 T_{10}^\dagger X^\dagger = \frac{1}{\sqrt{3}}(I_r + D_1 X^\dagger - D_1 D_2 X)$, and $W_{210} = D_2 T_{10}^\dagger X = \frac{1}{\sqrt{3}}(I_r + D_2 X + D_1 D_2 X^\dagger)$, taking Hermitian parts gives:
$$\sqrt{3}(T_{10} + T_{10}^\dagger) - 2I_r = -\frac{\sqrt{3}}{2}\{K, E_1\} + \frac{\sqrt{3}}{2}\{K, E_2\}, \tag{2.1}$$
$$\sqrt{3}(W_{110} + W_{110}^\dagger) - 2I_r = -\frac{\sqrt{3}}{2}\{K, E_1\} - \frac{\sqrt{3}}{2}\{K, E_3\}, \tag{2.2}$$
$$\sqrt{3}(W_{210} + W_{210}^\dagger) - 2I_r = +\frac{\sqrt{3}}{2}\{K, E_2\} - \frac{\sqrt{3}}{2}\{K, E_3\}. \tag{2.3}$$
Setting all three right-hand sides to $0$ yields $-\{K, E_3\} = \{K, E_1\} = \{K, E_2\} = +\{K, E_3\}$, hence $\{K, E_1\} = \{K, E_2\} = \{K, E_3\} = 0$. But $K E_1 = -E_1 K$ and $K E_2 = -E_2 K$ imply $K E_3 = K(-i E_1 E_2) = +E_3 K$, so $0 = \{K, E_3\} = 2 K E_3$, forcing $K = 0$ and contradicting $K^2 = I_r$ ($r \ge 1$). $\square$

### Proof of Proposition 2.1
Since $E_1, E_2, E_3$ generate a faithful representation of $M_2(\mathbb{C})$ on $\mathbb{C}^r \cong \mathbb{C}^{r/2} \otimes \mathbb{C}^2$, decompose $K = K_0 \otimes I_2 + K_1 \otimes E_1 + K_2 \otimes E_2 + K_3 \otimes E_3$ with arbitrary (possibly non-commuting) Hermitian matrices $K_j = K_j^\dagger \in M_{r/2}(\mathbb{C})$. Taking traces of $K^2 = I_r$ gives $r = 2\sum_{j=0}^3 \|K_j\|_{\mathrm{HS}}^2$, i.e., $\sum_{j=0}^3 \|K_j\|_{\mathrm{HS}}^2 = \frac{r}{2}$.

Since $\{K, I_{r/2} \otimes E_j\} = 2(K_0 \otimes E_j + K_j \otimes I_2)$ for $j \in \{1, 2, 3\}$, Equations (2.1)–(2.3) give
$$\Big\|T_{10} + T_{10}^\dagger - \frac{2}{\sqrt{3}}I_r\Big\|_{\mathrm{HS}}^2 = 2\big(2\|K_0\|_{\mathrm{HS}}^2 + \|K_2 - K_1\|_{\mathrm{HS}}^2\big),$$
$$\Big\|W_{110} + W_{110}^\dagger - \frac{2}{\sqrt{3}}I_r\Big\|_{\mathrm{HS}}^2 = 2\big(2\|K_0\|_{\mathrm{HS}}^2 + \|K_1 + K_3\|_{\mathrm{HS}}^2\big),$$
$$\Big\|W_{210} + W_{210}^\dagger - \frac{2}{\sqrt{3}}I_r\Big\|_{\mathrm{HS}}^2 = 2\big(2\|K_0\|_{\mathrm{HS}}^2 + \|K_2 - K_3\|_{\mathrm{HS}}^2\big).$$
The $b = 2$ terms $(T_{20}, W_{120}, W_{220})$ correspond to $X \leftrightarrow X^\dagger$ ($K \mapsto -K$) and contribute the identical three squared Hilbert–Schmidt norms. Summing all six terms and using the exact Hilbert–Schmidt identity
$$\|K_2 - K_1\|_{\mathrm{HS}}^2 + \|K_1 + K_3\|_{\mathrm{HS}}^2 + \|K_2 - K_3\|_{\mathrm{HS}}^2 = \|K_1\|_{\mathrm{HS}}^2 + \|K_2\|_{\mathrm{HS}}^2 + \|K_3\|_{\mathrm{HS}}^2 + \|K_1 - K_2 + K_3\|_{\mathrm{HS}}^2$$
yields unconditionally
$$\mathcal{E}_6(X) = 24\|K_0\|_{\mathrm{HS}}^2 + 4\big(\|K_1\|_{\mathrm{HS}}^2 + \|K_2\|_{\mathrm{HS}}^2 + \|K_3\|_{\mathrm{HS}}^2\big) + 4\|K_1 - K_2 + K_3\|_{\mathrm{HS}}^2 \ge 4\sum_{j=0}^3 \|K_j\|_{\mathrm{HS}}^2 = 2r,$$
with equality when $K_0 = 0$, $K_1 = K_2 = \frac{1}{\sqrt{2}}I_{r/2}$, $K_3 = 0$ (i.e., $K = \frac{1}{\sqrt{2}}(E_1 + E_2)$). $\square$

---

## 3. Proofs of Lemma 3.1 and Theorem 3

### Proof of Lemma 3.1
(1) $A_a B_b A_a = 2^{-m}\sum_{h \in G_B} \chi_B(h) A_a \hat{h} A_a$ equals $2^{-m} A_a$ for all characters iff $A_a \hat{h} A_a = 0$ for all $h \in G_B \setminus \{0\}$, i.e., $G_A^\perp \cap G_B = \{0\}$.
(2) $A_a B_b C_c A_a + A_a C_c B_b A_a = 2^{-2m}\sum_{h \in G_B, k \in G_C} \chi_B(h)\chi_C(k) A_a(\hat{h}\hat{k} + \hat{k}\hat{h})A_a$. A term $(h, k) \ne (0, 0)$ survives iff $\langle h, k \rangle = 0$ and $h + k \in G_A^\perp$. Since $G_A^\perp \cap G_B = G_A^\perp \cap G_C = \{0\}$, this equals $2^{1-2m} A_a$ for all characters iff no commuting nonzero pair $(h, k) \in G_B \times G_C$ has $h + k \in G_A^\perp$. $\square$

### Proof of Theorem 3
Since $G_A, G_B$ are $m$-dimensional isotropic subspaces with $G_A^\perp \cap G_B = \{0\}$, symplectic Gram–Schmidt over $\mathbb{F}_2$ puts them in the form $G_A = \{(0, 0 \mid z, 0)\}$, $G_B = \{(x, 0 \mid 0, 0)\}$ on the first $m$ qubits (with $n - m$ ancillas). Writing the $m$ generators of $G_C$ as $(M_X, P_X \mid M_Z, P_Z)$, $G_A^\perp \cap G_C = \{0\} \iff M_X \in \mathrm{GL}_m(\mathbb{F}_2)$ and $G_B^\perp \cap G_C = \{0\} \iff M_Z \in \mathrm{GL}_m(\mathbb{F}_2)$. Left-multiplying by $M_X^{-1}$ puts $G_C$ in the form $(I_m, P_X' \mid S, P_Z')$ with $S := M_X^{-1} M_Z \in \mathrm{GL}_m(\mathbb{F}_2)$.

For $b = (u, 0 \mid 0, 0) \in G_B \setminus \{0\}$ and $c = (v, v P_X' \mid v S, v P_Z') \in G_C \setminus \{0\}$:
- $b + c \in G_A^\perp \iff u + v = 0 \iff u = v$ (independent of $P_X', P_Z'$);
- for $u = v$, $\langle b, c \rangle = v S v^T \pmod 2$ (also independent of $P_X', P_Z'$).

Hence Lemma 3.1(2) requires $Q(v) := v S v^T \equiv 1 \pmod 2$ for every $v \in \mathbb{F}_2^m \setminus \{0\}$. If $m \ge 3$, pick linearly independent $e_1, e_2, e_3 \in \mathbb{F}_2^m$; the associated bilinear form $B(u, v) = Q(u + v) + Q(u) + Q(v)$ satisfies $B(e_i, e_j) = 1 + 1 + 1 \equiv 1 \pmod 2$ for $i \ne j$, whence
$$Q(e_1 + e_2 + e_3) = \sum_{i=1}^3 Q(e_i) + \sum_{1 \le i < j \le 3} B(e_i, e_j) \equiv 6 \equiv 0 \pmod 2,$$
contradiction! Conversely, $m = 1$ ($S = (1)$, $n = 1$) gives $(Z, X, Y)$ on $\mathbb{C}^2$, and $m = 2$ ($S = \begin{pmatrix} 1 & 1 \\ 0 & 1 \end{pmatrix}$, $n = 3$) gives $\langle ZII, IZI \rangle, \langle XII, IXI \rangle, \langle IYX, YXY \rangle$ on $\mathbb{C}^8$. $\square$
