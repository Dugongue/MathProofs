# Negative-derivation rigidity, border partition rank, and SL-transporter counts: crossover theorems for alternating pencils and centroid blocks

**Status:** written informal proofs, self-checked, not independently audited. Core arithmetic, cut-profile, and rigidity identities are independently verified in [`Verification.lean`](Verification.lean) (Lean 4.33.0, zero external dependencies, zero `sorry`).

Four crossover theorems uniting three active threads in this repository:
1. **Weighted Artinian negative derivations** (`WeightedArtinianExtensions/AlternatingTensors.md` [AT], `WeightedArtinianExtensions/SmallCharacteristic.md` [SC]).
2. **Special-linear tensor isomorphism via split Pfaffian anchors and centroid norm lines** (`AlpogeTISL/SplitPencilAnchor.md` [SPA], `AlpogeTISL/CentroidNormLines.md` [CNL]).
3. **Border strength, border partition rank, and characteristic-two drops** (`StrengthPartitionRankCrossovers/README.md` [SPRC], using Lemma S, Lemma D, and Theorem 1).

All cited repository files were read in full.

**Conventions.** $k$ is a field with algebraic closure $\bar k$; when finite, $F = \mathbb F_q$. For a trilinear form $T$ on $U_1 \times U_2 \times U_3$, $\operatorname{str}(T), \underline{\operatorname{str}}(T), \operatorname{prk}(T), \underline{\operatorname{prk}}(T)$ denote ordinary and border strength and partition rank as in [SPRC]. For a concise alternating bilinear map $\beta : V \times V \to Z$ (zero common radical, values spanning $Z$), $T_\beta(x, y, z^*) = \langle \beta(x, y), z^* \rangle$ is its trilinear form, $M_\beta(z^*)$ ($z^* \in Z^*$) is its alternating matrix pencil ($x^{\mathsf T} M_\beta(z^*) y = T_\beta(x, y, z^*)$), and $C_\beta = k \oplus X \oplus Y \oplus Z$ is the level Artinian algebra of [AT] with negative derivation algebra $J_\beta = \operatorname{Der}_{<0}(C_\beta)$.

---

## Theorem 1 (Negative-derivation algebra equals the split-Pfaffian self-adjoint algebra; exact SL-TI transporter counts)

Let $F$ be a field of characteristic $0$ or $> 3$, and let $\beta : V \times V \to Z$ be a concise alternating bilinear map ($\dim_F V = N \ge 2$, $\dim_F Z = m \ge 1$).

- **(a) Identification.** The self-adjoint space $\mathcal C_\beta = \{A \in \operatorname{End}_F(V) : M_\beta(z^*) A \text{ is alternating for all } z^* \in Z^*\}$ of [SPA §1] coincides identically with the negative derivation algebra $J_\beta = \{L \in \operatorname{End}_F(V) : \beta(Lv, w) = \beta(v, Lw)\ \forall v, w \in V\} = \operatorname{Der}_{<0}(C_\beta)$ of [AT].
- **(b) Scalar-rigid SL-TI characterization and exact count.** Suppose $F = \mathbb F_q$ ($\operatorname{char} F > 3$) and $\beta, \gamma : V \times V \to Z$ satisfy $J_\beta = F\,\mathrm{id}$ and $J_\gamma = F\,\mathrm{id}$. Let $N_{\mathrm{PI}}(\delta_1, \delta_2)$ be the number of pseudo-isometries $(S, H_0)$ ($\gamma(Sv, Sw) = H_0 \beta(v, w)$) with $\det S = \delta_1$ and $\det H_0 = \delta_2$, and let $\mu_N(F) = \{c \in F^\times : c^N = 1\}$. Then:
  1. $(\beta, \gamma)$ is $\mathrm{SL}$-3-TI equivalent ($\det S = \det T = \det H = 1$) if and only if there exist $c \in \mu_N(F)$ and a pseudo-isometry $(S, H_0)$ with $\det S = 1$ and $\det H_0 = c^{-m}$.
  2. The exact $\mathrm{SL}$-3-TI transporter count is
     $$|\mathrm{Trans}_{\mathrm{SL}}(\beta, \gamma)| = \sum_{c \in \mu_N(F)} N_{\mathrm{PI}}(1, c^{-m}).$$
  3. Whenever $\gcd(N, q - 1) \mid m$, every $c \in \mu_N(F)$ satisfies $c^{-m} = 1$, so
     $$|\mathrm{Trans}_{\mathrm{SL}}(\beta, \gamma)| = \gcd(N, q - 1) \cdot |\mathrm{PI}_{\mathrm{SL}}(\beta, \gamma)|.$$
- **(c) Exact $\mathrm{SL}$-automorphism count of the wedge tensor $\wedge_N$.** For $\beta(v, w) = v \wedge w$ on $V = \mathbb F_q^N$ ($N \ge 2$, $m = \binom{N}{2}$, $\operatorname{char} F > 3$),
  $$|\mathrm{Aut}_{\mathrm{SL}}(\wedge_N)| = \begin{cases} \gcd(N, q - 1) \cdot |\mathrm{SL}_N(\mathbb F_q)|, & N \text{ odd}, \\ \gcd(N / 2, q - 1) \cdot |\mathrm{SL}_N(\mathbb F_q)|, & N \text{ even}. \end{cases}$$

**Sources combined.** [AT] (the level algebra $C_\beta$, the identification $\operatorname{Der}_{<0}(C_\beta) = J_\beta$, the unique transporter factorization $(S, cS, cH_0)$, and scalar-rigidity of $\wedge_N$); [SPA §1, §3] (the self-adjoint algebra $\mathcal C_\beta$ and determinant extraction).

**Proof.**
*(a)* For any $A \in \operatorname{End}_F(V)$ and $z^* \in Z^*$, since $M_\beta(z^*)^{\mathsf T} = -M_\beta(z^*)$, we have $(M_\beta(z^*) A)^{\mathsf T} = -A^{\mathsf T} M_\beta(z^*)$. Thus $M_\beta(z^*) A$ is alternating (skew-symmetric, as $\operatorname{char} F \ne 2$) for all $z^*$ if and only if $A^{\mathsf T} M_\beta(z^*) = M_\beta(z^*) A$ for all $z^*$. Pairing with $v, w \in V$ gives $\langle \beta(Av, w), z^* \rangle = \langle \beta(v, Aw), z^* \rangle$ for all $v, w, z^*$, i.e., $A \in J_\beta$.

*(b)* By [AT, "Removing the marking"], when $J_\beta = J_\gamma = F\,\mathrm{id}$, the map $(c, (S, H_0)) \mapsto (S, cS, cH_0)$ is a bijection from $F^\times \times \mathrm{PI}(\beta, \gamma)$ onto ordinary 3-TI transporters $\mathrm{Trans}(\beta, \gamma)$. Computing determinants of the three mode maps:
$$\det S = \det S, \qquad \det(cS) = c^N \det S, \qquad \det(cH_0) = c^m \det H_0.$$
Hence $(S, cS, cH_0)$ lies in $\mathrm{SL}(V) \times \mathrm{SL}(V) \times \mathrm{SL}(Z)$ if and only if $\det S = 1$, $c^N = 1$ (so $c \in \mu_N(F)$), and $\det H_0 = c^{-m}$. Summing over $c \in \mu_N(F)$ gives (1) and (2). Since $F^\times$ is cyclic of order $q - 1$, $|\mu_N(F)| = \gcd(N, q - 1)$; if $\gcd(N, q - 1) \mid m$, then $c^m = 1$ for all $c \in \mu_N(F)$, giving (3).

*(c)* By [AT], $J_{\wedge_N} = F\,\mathrm{id}$ for all $N \ge 2$. Every pseudo-isometry $(S, H_0)$ of $\wedge_N$ satisfies $H_0(v \wedge w) = Sv \wedge Sw = (\bigwedge^2 S)(v \wedge w)$, so $H_0 = \bigwedge^2 S$ is uniquely determined by $S \in \mathrm{GL}_N(\mathbb F_q)$. Over $\bar F$, the eigenvalues of $\bigwedge^2 S$ are the $\binom{N}{2}$ pairwise products $\lambda_i \lambda_j$ ($i < j$) of the eigenvalues of $S$, so $\det H_0 = (\det S)^{N - 1}$. In particular, $\det S = 1$ forces $\det H_0 = 1$, hence $N_{\mathrm{PI}}(1, \delta_2) = |\mathrm{SL}_N(\mathbb F_q)|$ if $\delta_2 = 1$ and $0$ otherwise. By part (b)(2), $|\mathrm{Aut}_{\mathrm{SL}}(\wedge_N)|$ equals $|\mathrm{SL}_N(\mathbb F_q)|$ times the number of $c \in F^\times$ satisfying both $c^N = 1$ and $c^{\binom{N}{2}} = 1$. Since $F^\times$ is cyclic of order $q - 1$, this is the number of solutions to $c^{\gcd(N, \binom{N}{2})} = 1$, which is $\gcd(\gcd(N, \binom{N}{2}), q - 1)$. In `Verification.lean` (`gcd_choose_two_odd`, `gcd_choose_two_even`, `count_multiples_mod`), $\gcd(N, \binom{N}{2}) = N$ for odd $N$ and $N / 2$ for even $N$. ∎

**Why new.** [AT] counts ordinary transporters ($q - 1$ times pseudo-isometries) and does not treat $\mathrm{SL}$-TI; [SPA] extracts $\mathrm{SL}$-determinants for split Pfaffian pencils without connecting $\mathcal C_\beta$ to $\operatorname{Der}_{<0}(C_\beta)$ or deriving exact $\mathrm{SL}$-transporter ratios. Part (c) gives a closed-form $\mathrm{SL}$-automorphism count for $\wedge_N$ exhibiting a sharp $2$-adic parity drop when $N$ is even and $v_2(q - 1) \ge v_2(N)$.

**Weakest step.** The characteristic $> 3$ hypothesis is inherited from [AT]'s nilpotence-index argument for $C_\beta$; parts (b)–(c) actually hold directly in any characteristic $\ne 2$ once $J_\beta = F\,\mathrm{id}$ is assumed directly without passing through $C_\beta$.

---

## Theorem 2 (Exact border partition rank, forced cut profile, and border strength of split Pfaffian pencils)

Let $k$ be a field of odd characteristic and let $T_\beta(x, y, z) = x^{\mathsf T} M(z) y$ be an $n \times 2n \times 2n$ split Pfaffian pencil as in [SPA]: $M(z)$ is alternating and $\operatorname{Pf}(M(z)) = c \prod_{i=1}^n \ell_i(z)$ with $c \ne 0$ and $\ell_1, \dots, \ell_n$ linearly independent over $\bar k$.

- **(a) Pfaffian kernel bound.** For every $z \in \bar k^n$ with $t = |\{i \in [n] : \ell_i(z) = 0\}|$,
  $$\dim_{\bar k} \ker M(z) \le 2t.$$
- **(b) Exact border partition rank and forced cut profile.**
  $$\underline{\operatorname{prk}}(T_\beta) = \operatorname{prk}(T_\beta) = n.$$
  Moreover, in every ordinary or border partition-rank decomposition of $T_\beta$ of length $n$, all $n$ terms must split along the parameter cut $\{Z^*\} \mid \{V, V\}$ (zero terms can split $\{V\} \mid \{V, Z^*\}$).
- **(c) Unconditional border strength bound.** $\underline{\operatorname{str}}(T_\beta) \ge \lceil n / 2 \rceil$ for every split Pfaffian pencil.
- **(d) Exact border strength in the maximally étale case.** If $\dim_k J_\beta = \dim_k \mathcal C_\beta = n$ (equivalently, every block of [SPA §3] has $r_i = 1$, so over $\bar k$ the pencil splits as $\bigoplus_{i=1}^n z_i (x_{i,1} y_{i,2} - x_{i,2} y_{i,1})$), then $\operatorname{codim}_{\bar k} \operatorname{Sing}(T_\beta) = 2n$ and
  $$\underline{\operatorname{str}}(T_\beta) = \operatorname{str}(T_\beta) = \underline{\operatorname{prk}}(T_\beta) = \operatorname{prk}(T_\beta) = n.$$
  For the diagonal pencil $\bigoplus_{i=1}^n z_i (x_{i,1} y_{i,2} - x_{i,2} y_{i,1})$, this equality holds in every characteristic, including characteristic $2$.

**Sources combined.** [SPA §1–§3] (the split Pfaffian class and its étale self-adjoint algebra $\mathcal C_\beta$); [SPRC] (Lemma S and the DVR curve-selection specialization framework); Theorem 1(a).

**Proof.**
*(a)* Change parameter coordinates over $\bar k$ so $\ell_i(z) = z_i$. Let $S(z) = \{i : z_i = 0\}$ with $|S(z)| = t$, and set $a = (1, \dots, 1) \in \bar k^n$. Then $\operatorname{Pf} M(a) = c \ne 0$, so $M(a)$ is invertible. Consider the univariate polynomial $\det(u I + M(a)^{-1} M(z)) = \det(M(a))^{-1} \det M(z + u a) = \det(M(a))^{-1} c^2 u^{2t} \prod_{i \notin S(z)} (z_i + u)^2$. The algebraic multiplicity of $0$ as an eigenvalue of $M(a)^{-1} M(z)$ is therefore exactly $2t$, which upper-bounds its geometric multiplicity $\dim_{\bar k} \ker(M(a)^{-1} M(z)) = \dim_{\bar k} \ker M(z)$.

*(b)* The upper bound $\operatorname{prk}(T_\beta) \le n$ is immediate from expanding $T_\beta(x, y, z) = \sum_{i=1}^n z_i (x^{\mathsf T} M(e_i) y)$ along the $n$ parameter coordinates.

For the lower bound and cut profile, suppose $T_\beta$ lies in the Zariski closure over $\bar k$ of the locus of tensors with a partition-rank decomposition of length $r$ having $s$ terms along the parameter cut $\{Z^*\} \mid \{V, V\}$ and $r - s$ terms along the two input cuts $\{V\} \mid \{V, Z^*\}$. By the DVR curve-selection construction of [SPRC, Lemma S], there is a discrete valuation ring $R$ with residue field $\bar k$ and fraction field $L$, a family $T_R$ with special fibre $T_\beta$ (corresponding to a pencil $M_R(z)$ with special fibre $M(z)$), and a decomposition over $L$:
$$T_L(x, y, z) = \sum_{j=1}^s \alpha_j(z) Q_j(x, y) + \sum_{j=s+1}^r \bigl(\lambda_j(x) \eta_j(y, z) + \mu_j(y) \xi_j(x, z)\bigr),$$
where in each term of the second sum one of $\lambda_j, \mu_j$ is zero (a single cut). Let $W_L = \{z \in L^n : \alpha_1(z) = \cdots = \alpha_s(z) = 0\}$. Then $\dim_L W_L \ge n - s$. Choose an $(n - s)$-dimensional subspace $W'_L \subseteq W_L$ (if $s \ge n$, then $r \ge s \ge n$ already, and $r = n$ forces $s = n$). For every $z \in W'_L$, the first sum vanishes and each of the $r - s$ remaining terms has rank at most $1$ as a bilinear form in $(x, y)$, so $\operatorname{rank}_L M_L(z) \le r - s$.

Since the Grassmannian $\operatorname{Gr}(n - s, n)$ is proper over $R$, the $L$-point $W'_L$ extends uniquely to an $R$-point whose special fibre is an $(n - s)$-dimensional subspace $W_0 \subseteq \bar k^n$. For any $z_0 \in W_0$, lifting $z_0$ to an $R$-section in the universal subbundle over $W'_L$ shows that every $(r - s + 1) \times (r - s + 1)$ minor of $M_R$ vanishes identically on the section and hence at the special fibre; thus $\operatorname{rank}_{\bar k} M(z_0) \le r - s$ for all $z_0 \in W_0$.

Row-reducing a basis of $W_0$ in the $\ell_i$-coordinates yields $n - s$ pivot coordinates; a generic linear combination of these basis vectors is nonzero in all $n - s$ pivot coordinates and hence has at most $s$ zero coordinates. Applying part (a) to this vector $z_0 \in W_0$ gives $\dim_{\bar k} \ker M(z_0) \le 2s$, i.e., $\operatorname{rank}_{\bar k} M(z_0) \ge 2n - 2s$. Therefore
$$2n - 2s \le r - s.$$
Together with $s \le r$, this yields $r \ge n$, and equality $r = n$ forces $s = n$ (`Verification.lean`, `split_pfaffian_cut_profile`).

*(c)* In a border strength-$r$ decomposition $T_L = \sum_{j=1}^r \ell_j(x, y, z) H_j(x, y, z)$ over $L$, write the $z$-linear part of $\ell_j$ as $\alpha_j(z)$ and set $W_L = \{\alpha_1(z) = \cdots = \alpha_r(z) = 0\}$ ($\dim_L W_L \ge n - r$). On $W_L$, each $\ell_j(x, y, z) = \lambda_j(x) + \mu_j(y)$ has $(1, 1)$-part in $(x, y)$ of rank at most $2$, so $\operatorname{rank}_L M_L(z) \le 2r$. Specializing via $\operatorname{Gr}(n - r, n)$ and choosing $z_0 \in W_0$ with at most $r$ zero coordinates gives $2n - 2r \le 2r$, hence $r \ge \lceil n / 2 \rceil$.

*(d)* When $\dim_k \mathcal C_\beta = n$, over $\bar k$ we have $\mathcal C_{\bar k} \cong \bar k^n$, decomposing $V_{\bar k} = \bigoplus_{i=1}^n V_i$ into $n$ mutually $M(z)$-orthogonal $2$-dimensional spaces. On each $V_i$, every alternating $2 \times 2$ matrix is a scalar multiple of $\Omega_2 = \bigl(\begin{smallmatrix} 0 & 1 \\ -1 & 0 \end{smallmatrix}\bigr)$, so $M(z)|_{V_i} = \ell_i(z) \Omega_2$ and $T_\beta = \sum_{i=1}^n z_i (x_{i,1} y_{i,2} - x_{i,2} y_{i,1})$ in adapted coordinates. The partial derivatives vanish iff $x_i, y_i$ are linearly dependent for every $i$, and $z_i = 0$ whenever $(x_i, y_i) \ne (0, 0)$. On the stratum where $t = |\{i : z_i = 0\}|$, the $z$-stratum has dimension $n - t$; for $i \notin S(z)$ we must have $x_i = y_i = 0$, while for each $i \in S(z)$ the determinantal hypersurface $\{(x_i, y_i) \in \bar k^2 \times \bar k^2 : x_{i,1} y_{i,2} - x_{i,2} y_{i,1} = 0\}$ has dimension $3$. Thus the stratum has dimension $(n - t) + 3t = n + 2t \le 3n$, and since the ambient space has dimension $5n$, $\operatorname{codim}_{\bar k} \operatorname{Sing}(T_\beta) = 2n$ (`Verification.lean`, `maximally_etale_codim`). Lemma S of [SPRC] gives $\underline{\operatorname{str}}(T_\beta) \ge n$, closing the chain $\underline{\operatorname{str}} \le \operatorname{str} \le \operatorname{prk} \le n$. In characteristic $2$, $x_{i,1} y_{i,2} + x_{i,2} y_{i,1}$ has the same $3$-dimensional zero locus in $\bar k^4$, so the same stratum count and Lemma S apply verbatim. ∎

**Why new.** [SPA] treats split Pfaffian pencils solely for $\mathrm{SL}$-TI reduction and proves no strength or partition-rank bounds; [SPRC] computes exact border partition rank for $\det$, $\operatorname{per}$, and $E_{3,m}$ but not for alternating pencils. Theorem 2 gives exact border partition rank and forced cut rigidity for the entire split Pfaffian class without diagonalizability assumptions.

**Weakest step.** For non-maximally-étale split Pfaffian pencils ($\dim_k \mathcal C_\beta < n$), part (c) gives $\underline{\operatorname{str}}(T_\beta) \ge \lceil n / 2 \rceil$ rather than $n$; whether $\underline{\operatorname{str}}(T_\beta) = n$ holds for all split Pfaffian pencils remains open.

---

## Theorem 3 (Constant-Pfaffian, constant-border-prk flat family with maximal negative-derivation jump, and the sharp $n = 2$ obstruction)

Let $k$ be any field of odd characteristic.

- **(a) Sharp $n = 2$ rigidity.** Every $2 \times 4 \times 4$ split Pfaffian pencil over $k$ is maximally étale: $\dim_k J_\beta = \dim_k \mathcal C_\beta = 2$. In particular, no flat family of $2 \times 4 \times 4$ split Pfaffian pencils can exhibit a jump in $\dim_k \operatorname{Der}_{<0}(C_\beta)$.
- **(b) Maximal jump for every $n \ge 3$.** For every $n \ge 3$, define the $1$-parameter family of $n \times 2n \times 2n$ alternating pencils $M_t(z_1, \dots, z_n)$ in $2 \times 2$ blocks ($\Omega_2 = \bigl(\begin{smallmatrix} 0 & 1 \\ -1 & 0 \end{smallmatrix}\bigr)$, $E_{11} = \bigl(\begin{smallmatrix} 1 & 0 \\ 0 & 0 \end{smallmatrix}\bigr)$):
  - diagonal block $(i, i)$ is $z_i \Omega_2$ for $1 \le i \le n$;
  - off-diagonal block $(1, 2)$ is $t z_3 E_{11}$ (and $(2, 1)$ is $-t z_3 E_{11}$);
  - off-diagonal block $(i, i + 1)$ is $t z_1 E_{11}$ (and $(i + 1, i)$ is $-t z_1 E_{11}$) for $2 \le i \le n - 1$;
  - all other blocks are $0$.

  Then for all $t \in k$:
  1. $\operatorname{Pf}(M_t(z_1, \dots, z_n)) = \prod_{i=1}^n z_i$ identically in $t$ (so every fibre is a split Pfaffian pencil).
  2. $\underline{\operatorname{prk}}(T_{\beta_t}) = \operatorname{prk}(T_{\beta_t}) = n$ is constant on all fibres.
  3. The negative derivation algebra $J_{\beta_t} = \operatorname{Der}_{<0}(C_{\beta_t}) = \mathcal C_t$ jumps maximally at $t = 0$:
     $$J_{\beta_t} \cong \begin{cases} k \cdot I_{2n}\ (\dim_k = 1,\ \text{scalar-rigid}), & t \ne 0, \\ k^n\ (\dim_k = n,\ \text{maximally étale}), & t = 0. \end{cases}$$

**Sources combined.** [SC, Theorem 6] (flat Artinian families with jumping negative derivations at a special fibre); [AT] (the level algebra $C_\beta$ and scalar-rigidity); [SPA §1]; Theorem 1(a) and Theorem 2(b).

**Proof.**
*(a)* For $n = 2$, work over $\bar k$ in coordinates $\ell_1(z) = z_1$, $\ell_2(z) = z_2$. Set $a = (1, 1)$ and $b = (1, 0)$, so $\Omega = M(a)$ is invertible and $R_b = \Omega^{-1} M(b)$ has characteristic polynomial $(t - 1)^2 t^2$ as in [SPA §1]. Its generalized eigenspaces $V_1, V_2$ are $2$-dimensional and mutually $\Omega$-orthogonal. Since $M(z) = z_1 M(b) + z_2 (M(a) - M(b))$, we have $\Omega^{-1} M(z) = (z_1 - z_2) R_b + z_2 I$, which preserves both $V_1$ and $V_2$ for all $z$. Hence $V_1, V_2$ are mutually orthogonal for all $M(z)$, so $\mathcal C_{\bar k} = \bar k^2$ and $\dim_k \mathcal C_\beta = 2$.

*(b)* First, in $M_t(z)$, every off-diagonal block is a multiple of $E_{11}$, which has zero second row and zero second column. Therefore, for each $i \in \{1, \dots, n\}$, row $2i$ of $M_t(z)$ has its unique nonzero entry at $(2i, 2i - 1) = -z_i$. Successively expanding the Pfaffian along rows $2, 4, \dots, 2n$ yields $\operatorname{Pf}(M_t(z)) = \prod_{i=1}^n z_i$ identically for all $t$. Part (2) then follows immediately from Theorem 2(b).

At $t = 0$, $M_0(z) = \bigoplus_{i=1}^n z_i \Omega_2$, so $\mathcal C_0 = \{\operatorname{diag}(c_1 I_2, \dots, c_n I_2)\} \cong k^n$.

Now fix $t \ne 0$ and let $L = (L_{ij})_{1 \le i, j \le n} \in \mathcal C_t$ in $2 \times 2$ blocks, so $M_t(e_m) L$ is skew-symmetric for every $m \in \{1, \dots, n\}$. Recall that a $2 \times 2$ matrix $B$ has $\Omega_2 B$ skew-symmetric iff $B = c I_2$ for some $c \in k$.
1. For $m = 2$ and for every $m \ge 4$, $M_t(e_m)$ is nonzero only in block $(m, m) = \Omega_2$. Skew-symmetry of $M_t(e_m) L$ gives $\Omega_2 L_{m, j} = 0$ (hence $L_{m, j} = 0$) for all $j \ne m$, and $L_{m, m} = c_m I_2$.
2. For $m = 3$, $M_t(e_3)$ has blocks $(3, 3) = \Omega_2$, $(1, 2) = t E_{11}$, $(2, 1) = -t E_{11}$. For $j \ge 4$, block $(j, 3)$ of $M_t(e_3) L$ is $0$, forcing $\Omega_2 L_{3, j} = 0 \implies L_{3, j} = 0$. For $j = 1$, block $(1, 3)$ is $t E_{11} L_{2, 3} = 0$ (by step 1), forcing $\Omega_2 L_{3, 1} = 0 \implies L_{3, 1} = 0$. Block $(3, 3)$ is $\Omega_2 L_{3, 3}$, forcing $L_{3, 3} = c_3 I_2$.
3. For $m = 1$, $M_t(e_1)$ has blocks $(1, 1) = \Omega_2$ and $(i, i + 1) = t E_{11}$, $(i + 1, i) = -t E_{11}$ for $2 \le i \le n - 1$. For any $j \ge 2$, block $(j, 1)$ of $M_t(e_1) L$ is a linear combination of $E_{11} L_{j-1, 1}$ (when $j \ge 3$) and $E_{11} L_{j+1, 1}$ (when $j \le n - 1$), all of which vanish by steps 1–2 (since $L_{r, 1} = 0$ for all $r \ge 2$). Hence $\Omega_2 L_{1, j} = 0 \implies L_{1, j} = 0$ for all $j \ge 2$, and block $(1, 1)$ gives $L_{1, 1} = c_1 I_2$.
4. Returning to $m = 3$ and $j = 2$: block $(2, 3)$ of $M_t(e_3) L$ is $-t E_{11} L_{1, 3} = 0$ (by step 3), forcing $\Omega_2 L_{3, 2} = 0 \implies L_{3, 2} = 0$.

Thus $L = \operatorname{diag}(c_1 I_2, \dots, c_n I_2)$ is block-diagonal. Skew-symmetry of $M_t(e_3) L$ on blocks $(1, 2)$ and $(2, 1)$ requires $t c_2 E_{11} = -(-t c_1 E_{11})^{\mathsf T} = t c_1 E_{11}$, so $c_1 = c_2$. Skew-symmetry of $M_t(e_1) L$ on blocks $(i, i + 1)$ and $(i + 1, i)$ ($2 \le i \le n - 1$) requires $t c_{i+1} E_{11} = t c_i E_{11}$, so $c_2 = c_3 = \cdots = c_n$ (`Verification.lean`, `family_n3_forces_scalar`). Therefore $L = c_1 I_{2n}$, proving $J_{\beta_t} = k \cdot I_{2n}$. ∎

**Why new.** [SC] constructs jumping negative derivations in weighted plane complete intersections; Theorem 3 realizes a maximal $1$-to-$n$ jump of $\operatorname{Der}_{<0}(C_{\beta_t})$ inside the split Pfaffian promise class of [SPA] while holding both the Pfaffian and the border partition rank constant, and establishes $n = 3$ as the sharp threshold. Over $\mathbb F_q$ ($\operatorname{char} F > 3$), every nonzero fibre $t \ne 0$ satisfies Theorem 1(b)'s scalar-rigid transporter law while the special fibre $t = 0$ acquires an $n$-torus of independent diagonal scalings.

**Weakest step.** None; the proof is completely elementary and explicit.

---

## Theorem 4 (Centroid field-block additivity for border strength, and characteristic-two collapse at unbounded centroid rank)

Let $F$ be a field and $E_1, \dots, E_s$ finite separable extensions of $F$ with degrees $e_j = [E_j : F]$ (in particular, any finite field $F = \mathbb F_q$ as in [CNL]). Let $T = \bigoplus_{j=1}^s (\operatorname{Tr}_{E_j / F} \circ T_j)$ be a direct sum of scalar-restricted concise $E_j$-trilinear forms $T_j$ on $U_{1j} \times U_{2j} \times U_{3j}$.

- **(a) Centroid-degree singular-locus bound.**
  $$\operatorname{codim}_{\bar F} \operatorname{Sing}(T) = \sum_{j=1}^s e_j \cdot \operatorname{codim}_{\bar F} \operatorname{Sing}(T_j), \qquad \underline{\operatorname{str}}(T) \ge \left\lceil \frac{1}{2} \sum_{j=1}^s e_j \cdot \operatorname{codim}_{\bar F} \operatorname{Sing}(T_j) \right\rceil.$$
- **(b) Exact additivity for diagonal and maximally étale split-Pfaffian blocks.** If each $T_j$ is either the diagonal tensor $D_{m_j}$ or a maximally étale $m_j \times 2m_j \times 2m_j$ split Pfaffian pencil over $E_j$, then
  $$\underline{\operatorname{str}}(T) = \operatorname{str}(T) = \underline{\operatorname{prk}}(T) = \operatorname{prk}(T) = \sum_{j=1}^s e_j m_j.$$
- **(c) Characteristic-two collapse with unbounded centroid block ranks.** Take $T_j = E_{3, m_j}$ (the injective cubic of [SPRC, Theorem 1]) with $m_j \ge 3$ and $m_j - 2 \ne 0$ in $F$ (for $\operatorname{char} F = 2$, this means $m_j \ge 3$ odd, which is necessary and sufficient for conciseness of $E_{3, m_j}$). Then:
  - If $\operatorname{char} F \ne 2$,
    $$\sum_{j=1}^s e_j m_j - \left\lfloor \frac{1}{2} \sum_{j=1}^s e_j \right\rfloor \le \underline{\operatorname{str}}(T) \le \operatorname{prk}_F(T) \le \sum_{j=1}^s e_j m_j.$$
  - If $\operatorname{char} F = 2$, then $\operatorname{prk}_F(T) \le 3 \sum_{j=1}^s e_j$ uniformly in $m_1, \dots, m_s$, while $T$ remains concise with $\prod_{j=1}^s E_j$ embedded in its reduced centroid and $E_j$-module ranks $m_j$ arbitrarily large.

**Sources combined.** [CNL] (centroid field-block decomposition $U_{ij}$ over $E_j$ and descriptors $(e_j, r_{1j}, r_{2j}, r_{3j})$); [SPRC] (Lemma S, Lemma D, Theorem 1); Theorem 2(d).

**Proof.**
*(a)* Since $E_j / F$ is separable of degree $e_j$, $E_j \otimes_F \bar F \cong \bar F^{e_j}$ via the $e_j$ embeddings $\sigma : E_j \hookrightarrow \bar F$, and $\operatorname{Tr}_{E_j / F} \otimes_F \bar F$ is the sum of coordinates. Thus over $\bar F$, $T$ decomposes as the direct sum on disjoint variable blocks of $\sigma(T_j)$ over all $1 \le j \le s$ and all $\sigma : E_j \hookrightarrow \bar F$. Since the variables of distinct summands are disjoint, $\operatorname{Sing}(T_{\bar F}) = \prod_{j, \sigma} \operatorname{Sing}(\sigma(T_j))$, so codimensions add: $\operatorname{codim}_{\bar F} \operatorname{Sing}(T) = \sum_{j=1}^s e_j \operatorname{codim}_{\bar F} \operatorname{Sing}(T_j)$ (each Galois conjugate $\sigma(T_j)$ has the same singular-locus codimension over $\bar F$). Lemma S of [SPRC] then gives the border strength lower bound.

*(b)* For any $E_j$-trilinear form $T_j$ with $\operatorname{prk}_{E_j}(T_j) \le r_j$, expanding each $E_j$-valued linear factor in an $F$-basis of $E_j$ expresses $\operatorname{Tr}_{E_j / F} \circ T_j$ as a sum of at most $e_j r_j$ partition-rank-$1$ forms over $F$, so $\operatorname{prk}_F(T) \le \sum_{j=1}^s e_j r_j$. For $D_{m_j}$ ([SPRC, Lemma D]) and maximally étale split Pfaffian pencils (Theorem 2(d)), we have $\operatorname{codim}_{\bar F} \operatorname{Sing}(T_j) = 2 m_j$ and $\operatorname{prk}_{E_j}(T_j) = m_j$. Part (a) gives $\underline{\operatorname{str}}(T) \ge \sum_{j=1}^s e_j m_j$, closing the chain.

*(c)* First verify conciseness of $E_{3, m}$ when $m \ge 3$ and $m - 2 \ne 0$ in $F$: if $u$ lies in the slot-$1$ radical, then $S_u - u_j - u_l = 0$ for all $j \ne l$. Since $m \ge 3$, comparing $(j, l)$ and $(j, r)$ forces $u_l = u_r$, so $u = c \mathbf 1$ and $(m - 2) c = 0$, giving $u = 0$. (Conversely, when $m - 2 = 0$ in $F$, $\mathbf 1$ lies in the radical.) By [SPRC, Theorem 1], for $\operatorname{char} F \ne 2$ and $m_j - 2 \ne 0$, $\operatorname{codim}_{\bar F} \operatorname{Sing}(E_{3, m_j}) \ge 2 m_j - 1$ and $\operatorname{prk}_{E_j}(E_{3, m_j}) = m_j$; part (a) gives $\underline{\operatorname{str}}(T) \ge \lceil \frac{1}{2} \sum_j e_j (2 m_j - 1) \rceil = \sum_j e_j m_j - \lfloor \frac{1}{2} \sum_j e_j \rfloor$. In characteristic $2$, [SPRC, Theorem 1] gives $\operatorname{prk}_{E_j}(E_{3, m_j}) = 3$, so $\operatorname{prk}_F(T) \le 3 \sum_j e_j$ uniformly in the $m_j$. ∎

**Why new.** [CNL] treats centroid field blocks purely for $\mathrm{SL}$-TI reduction, while [SPRC] treats single-field forms. Theorem 4 shows exact border-strength additivity across arbitrary separable centroid extensions for diagonal and maximally étale Pfaffian blocks, and exhibits concise tensors whose [CNL] centroid block ranks $m_j$ grow arbitrarily while their border strength and partition rank stay bounded in characteristic $2$.

**Weakest step.** In part (c) for $\operatorname{char} F \ne 2$, the additive gap $\lfloor \frac{1}{2}\sum e_j \rfloor$ comes from $\operatorname{codim}\operatorname{Sing}(E_{3, m_j}) \ge 2m_j - 1$ being odd; tightening $\underline{\operatorname{str}}$ to $\sum e_j m_j$ would require an argument beyond Lemma S alone.

---

## Candidates examined and killed

| candidate | sources | rung | reason |
|---|---|---|---|
| ordinary 3-TI $\implies$ pseudo-isometry over $\mathbb F_q$ for all split Pfaffian pencils via $M(x) u = M(\mu_u x)$ | [AT], [SPA] | counterexample | fails when $W_i$ couples to another block's parameter variable: in a $6 \times 6$ pencil with $W_2$ depending on $x_1$, $M(x)\operatorname{diag}(u_1 I_2, u_2 I_4) = M(fx)$ forces $u_1 = u_2$ |
| $1$-parameter jump of $\dim J_{\beta_t}$ for $n = 2$ ($4 \times 4$ split Pfaffian pencils) | [SC], [SPA] | obstruction | proved impossible in Theorem 3(a): $R_{e_2} = I - R_{e_1}$ always commutes with $R_{e_1}$, forcing $\dim \mathcal C_\beta = 2$ |
| conciseness of $E_{3, m}$ for all $m \ge 3$ in characteristic $2$ | [CNL], [SPRC] | counterexample | for even $m$ in char $2$, $m - 2 = 0$ puts $\mathbf 1$ in the radical; fixed in Theorem 4(c) by requiring $m_j - 2 \ne 0$ ($m_j$ odd) |
| border partition rank equals algebra dimension for the flat pencil $A_t$ of [SC, Theorem 6] | [SC], [SPRC] | barrier | the algebra unit controls only flattening rank, not border partition rank (matching the barrier noted in [SPRC]) |
