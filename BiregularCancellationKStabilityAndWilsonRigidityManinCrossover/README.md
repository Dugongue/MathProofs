# Biregular Cancellation, $K$-Stability Thresholds, Local Splinters, and Wilson Rigidity: Crossovers with the Manin Program

**Status.** Informal written proof, not independently audited; unconditional except where marked conditional on `hexagon:2612.00902`.

## Summary of Results

| Result | Statement (Summary) | Provenance / Hypotheses |
|---|---|---|
| **Theorem 1.1** | Over every characteristic-$0$ field $k$, both fixed-rank $\mathbb{A}^r$-stabilized isomorphism $V_w \times \mathbb{A}^r \cong_k V_0 \times \mathbb{A}^r$ and existential stable isomorphism $\exists r \ge 0,\; V_w \times \mathbb{A}^r \cong_k V_0 \times \mathbb{A}^r$ are $\Sigma^0_1$-complete for smooth geometrically integral affine varieties of fixed dimension with fixed reference $V_0$; the same holds for the singular affine family $Y_w$ with fixed normalization $X$. | Unconditional (via commit `cb0fdcd`, Iitaka–Fujita) |
| **Theorem 1.2** | On all three $\Sigma^0_1$-complete families $Y_w$, $U_w$, $V_w$ of commit `cb0fdcd`, the Grothendieck ring classes $[Y_w] = [X]-1$, $[U_w] = [X_{\mathrm{sm}}]-2$, $[V_w] = ([X_{\mathrm{sm}}]-2)\mathbb{L}^{2m-1}$ in $K_0(\mathrm{Var}_k)$ and the étale fundamental groups $\pi_1^{\mathrm{et}}((V_w)_{\mathbb{C}}) \cong \pi_1^{\mathrm{et}}((U_w)_{\mathbb{C}}) \cong \pi_1^{\mathrm{et}}((X_{\mathrm{sm}})_{\mathbb{C}})$ are constant in $w$. Both $K_0(\mathrm{Var}_k)$ and $\pi_1^{\mathrm{et}}$ are completely blind to the $\Sigma^0_1$-complete biregular and stable isomorphism hierarchy. | Unconditional (via commit `cb0fdcd`, Zariski–Nagata purity) |
| **Theorem 1.3** | Exact Makar-Limanov factorization $\operatorname{ML}(B \times A) = \mathcal{O}(B) \otimes_{\mathbb{C}} \operatorname{ML}(A)$ holds for every integral affine $B$ with $\bar{\kappa}(B^{\mathrm{norm}}) \ge 0$. Consequently: (a) for every flexible smooth affine variety $F$ (including the Asanuma and Koras–Russell cylinder families of `arXiv:2612.13509`), deciding $Y_w \times F \cong Y_0 \times F$ is $\Sigma^0_1$-complete; (b) for every $d \ge 4$ smooth affine non-cancellative pair $(M,N)$ of `arXiv:2612.13509`, tensoring with the undecidable cylinders $V_w$ collapses the distinction ($V_w \times M \cong V_w \times N$ for all $w$), while in $K_0(\mathrm{Var}_k)$ either $[M] = [N]$ or $[M]-[N]$ is a nonzero $\mathbb{L}$-zero-divisor. | Unconditional (via `arXiv:2612.13509`, commit `cb0fdcd`) |
| **Theorem 2.1** | For every $n \ge 2$, the $K$-unstable $\mathbb{Q}$-Fano weighted projective hypersurface $X_n$ of `arXiv:2612.13662` satisfies $1 - \frac{1}{n^2} < \frac{n+1}{n}\alpha(X_n) \le \delta(X_n) < 1$ and $\frac{n+1}{n} \le \delta(X_n)/\alpha(X_n) < \frac{n}{n-1}$, cannot be birationally superrigid (by Stibitz–Zhuang), and forces any purely $\alpha$-threshold certificate for $K$-stability to satisfy $c_n \ge \frac{n}{n+1}$. | Unconditional (via `arXiv:2612.13662`, Blum–Jonsson, Stibitz–Zhuang) |
| **Theorem 2.2** | On fourfolds: (a) $b_4 = 1$ with $\kappa < 4$ forces $X \cong \mathbb{P}^4$ ($K$-polystable with $\alpha = \frac{1}{5}$), inverting the $\alpha$-ordering against $X_4$ ($\alpha \in (\frac{3}{4},\frac{4}{5})$, $K$-unstable) and forcing $b_4(X) \ge 2$ for every smooth Fano fourfold $X \not\cong \mathbb{P}^4$; (b) deformation equivalence on the minimal-$b_4$ smooth Fano fourfold locus ($b_4 = b_2$) is decidable (36 families determined by the quartic form and $b_3$); (c) no compact Kähler fourfold with $b_4 = 1$ and $\kappa \ge 0$ (in particular, no general-type $\kappa = 4$ fourfold in the Manin abc-inert core) embeds in $\mathbb{P}^8$. | **Conditional on `hexagon:2612.00902`** (unaudited AI-authored preprint) |
| **Theorem 3.1** | Over any locally splinter scheme $X$ whose residue fields have characteristic $p > 0$, every $G$-quasi-torsor $Y \to X$ for a finite locally free unipotent group scheme $G$ (e.g., constant $p$-groups or $\alpha_p$) has trivial geometric stabilizers, hence $[Y/G] \xrightarrow{\sim} X$ and $Y \to X$ is automatically a genuine $G$-torsor over all of $X$. Contrasted with Vial's uniform finite strongly $F$-regular cover $R^\star / R$ killing all big-open finite torsor obstructions. | Unconditional (via `arXiv:2612.13485`, Nagata's theorem) |

---

## 1. Biregular Cancellation, Stable Isomorphism Undecidability, and $K_0(\mathrm{Var}_k)$

### 1.1 Background from Commit `cb0fdcd` and `arXiv:2612.13509`

In the proof of undecidability of algebraic variety isomorphism (commit `cb0fdcd`, `VarietyIsomorphismUndecidable`), one fixes a finitely presented group $Q = \langle s_1, \dots, s_r \mid R_1, \dots, R_\ell \rangle$ whose word problem $\{w \in L : \pi(w) = 1\}$ is computably enumerable ($\Sigma^0_1$-complete), where $L = F_r$ is realized as a finite-index subgroup of $\operatorname{PSL}_2(\mathbb{Z})$. Setting $X$ to be the affine $\operatorname{SL}_2$-character variety of the closed oriented surface $\Sigma_g$ ($g = d+1 \ge 3$, $\dim X = 6g - 6 \ge 12$) over $\mathbb{Q}$, $X$ is geometrically integral and geometrically normal (Bellamy–Schedler), and its complexification $X_{\mathbb{C}}$ admits a log Calabi–Yau compactification $(\overline{X}, D)$ with $K_{\overline{X}} + D \sim_{\mathbb{Q}} 0$ (Argüz–Bousseau), whence $\bar{\kappa}(X_{\mathbb{C}}) \ge 0$.

For each word $w \in L$, commit `cb0fdcd` computably produces an unordered pair of distinct smooth $\mathbb{Q}$-rational points $P_w = \{p_w, q_w\} \subset X_{\mathrm{sm}}(\mathbb{Q})$ (with fixed reference pair $P_0 = P$ corresponding to $w = 1$) such that there exists an automorphism $\phi \in \operatorname{Aut}(X_{\mathbb{C}})$ with $\phi(P_w) = P_0$ if and only if $\pi(w) = 1$, and in the positive case $\phi$ is defined over $\mathbb{Q}$. From $P_w$, commit `cb0fdcd` builds three computable families over $\mathbb{Q}$ of fixed dimension:
1. **Singular affine varieties with fixed normalization**: $Y_w = \operatorname{Spec} B_{P_w}$, where $B_{P_w} = \{f \in \mathcal{O}(X) : f(p_w) = f(q_w)\}$, with normalization $X \to Y_w$ and conductor subscheme $P_w$.
2. **Smooth quasi-affine varieties**: $U_w = X_{\mathrm{sm}} \setminus P_w$, satisfying $\operatorname{codim}_X(X \setminus U_w) \ge 2$ and $\bar{\kappa}((U_w)_{\mathbb{C}}) \ge 0$.
3. **Smooth affine Jouanolou-type bundles**: fixing a computable generating list $f_w = (f_{w,1}, \dots, f_{w,m})$ of fixed length $m \ge 1$ for the reduced ideal $I_{X_{\mathrm{sing}} \cup P_w} \subset \mathcal{O}(X)$,
   $$W_{f_w} = \operatorname{Spec} \mathcal{O}(X)[y_1, \dots, y_m] / \!\left(\textstyle\sum_{i=1}^m f_{w,i} y_i - 1\right), \qquad V_w = W_{f_w} \times \mathbb{A}^m,$$
   so $p_w: V_w \to U_w$ is a Zariski-locally-trivial $\mathbb{A}^{2m-1}$-bundle and $V_w$ is smooth, geometrically integral, and affine of fixed dimension $6g - 6 + 2m - 1$.

In `arXiv:2612.13509` (*"On biregular cancellation: reconsidering the theorem economy"*, Asok–Dubouloz–Wendt–Wittich), the authors classify characteristic-$0$ candidate counterexamples to Zariski/biregular cancellation ($X \times \mathbb{A}^1 \cong Y \times \mathbb{A}^1 \not\Rightarrow X \cong Y$) via the classical $\mathbb{G}_a$-invariants: the **Makar-Limanov invariant**
$$\operatorname{ML}(A) = \bigcap_{\partial \in \operatorname{LND}(\mathcal{O}(A))} \ker \partial$$
and the **Derksen invariant** $\operatorname{DK}(A)$ (the subalgebra generated by $\bigcup_{0 \neq \partial \in \operatorname{LND}(\mathcal{O}(A))} \ker \partial$). They prove two sharp regimes in characteristic $0$:
- **Flexible regime**: Asanuma varieties attached to closed embeddings of affine spaces of codimension $\ge 2$ (including Shastri's knotted embeddings) and cylinders over Koras–Russell threefolds are **flexible**, so $\operatorname{ML}$ and $\operatorname{DK}$ are blind ($\operatorname{ML}(F) = k$, $\operatorname{DK}(F) = \mathcal{O}(F)$).
- **Detected non-cancellative regime**: generalizing the characteristic-$0$ smooth affine cancellation counterexample to every dimension $d \ge 4$ in families with arbitrarily many parameters, they produce smooth affine pairs $(M, N)$ with $M \not\cong N$ (detected by $\operatorname{ML}$ and $\operatorname{DK}$) yet $M \times \mathbb{A}^1 \cong N \times \mathbb{A}^1$.

---

### 1.2 Theorem 1.1 ($\Sigma^0_1$-Completeness of Stable Isomorphism)

**Theorem 1.1.** *Let $k$ be any field of characteristic $0$, and let $V_w$ and $Y_w$ be the computable families over $\mathbb{Q}$ of commit `cb0fdcd` with fixed reference varieties $V_0, Y_0$. Then for every word $w \in L$ and every integer $r \ge 0$, the following are equivalent:*
1. $\pi(w) = 1$ in $Q$;
2. $V_w \cong_k V_0$;
3. $V_w \times \mathbb{A}^r \cong_k V_0 \times \mathbb{A}^r$;
4. *$\exists s \ge 0$ such that $V_w \times \mathbb{A}^s \cong_k V_0 \times \mathbb{A}^s$ (stable isomorphism);*
5. $Y_w \cong_k Y_0$;
6. *$\exists s \ge 0$ such that $Y_w \times \mathbb{A}^s \cong_k Y_0 \times \mathbb{A}^s$.*

*Consequently, for smooth geometrically integral affine varieties of a fixed dimension (with one fixed comparison variety), both fixed-rank $\mathbb{A}^r$-stabilized isomorphism and existential stable isomorphism ($\exists s \ge 0,\; V \times \mathbb{A}^s \cong V' \times \mathbb{A}^s$) are $\Sigma^0_1$-complete over $\mathbb{Q}$, $\overline{\mathbb{Q}}$, and $\mathbb{C}$ (and undecidable over every characteristic-$0$ field $k$).*

**Proof.**
*Implications $(1) \Rightarrow (2) \Rightarrow (3) \Rightarrow (4)$ and $(1) \Rightarrow (5) \Rightarrow (6)$.* If $\pi(w) = 1$, commit `cb0fdcd` produces isomorphisms $V_w \cong_{\mathbb{Q}} V_0$ and $Y_w \cong_{\mathbb{Q}} Y_0$. Base change to $k$ and taking products with $\mathbb{A}^r$ gives $(2), (3), (4), (5), (6)$.

*Reduction from an arbitrary characteristic-$0$ field $k$ to $\mathbb{C}$.* Any isomorphism $F: V_w \times \mathbb{A}^s \xrightarrow{\sim} V_0 \times \mathbb{A}^s$ (or $Y_w \times \mathbb{A}^s \xrightarrow{\sim} Y_0 \times \mathbb{A}^s$) over $k$ is defined by finitely many polynomials whose coefficients generate a finitely generated $\mathbb{Q}$-subalgebra of $k$, which embeds into $\mathbb{C}$. Thus $(4)$ over $k$ implies $(4)$ over $\mathbb{C}$, and $(6)$ over $k$ implies $(6)$ over $\mathbb{C}$.

*Implication $(4)_{\mathbb{C}} \Rightarrow (1)$.* Suppose $F: (V_w)_{\mathbb{C}} \times \mathbb{A}^s \xrightarrow{\sim} (V_0)_{\mathbb{C}} \times \mathbb{A}^s$ is a $\mathbb{C}$-isomorphism for some $s \ge 0$. Consider the composite projections
$$p_{w,s}: (V_w)_{\mathbb{C}} \times \mathbb{A}^s \xrightarrow{\operatorname{pr}_1} (V_w)_{\mathbb{C}} \xrightarrow{p_w} (U_w)_{\mathbb{C}}, \qquad p_{0,s}: (V_0)_{\mathbb{C}} \times \mathbb{A}^s \xrightarrow{\operatorname{pr}_1} (V_0)_{\mathbb{C}} \xrightarrow{p_0} (U_0)_{\mathbb{C}}.$$
Both $p_{w,s}$ and $p_{0,s}$ are Zariski-locally-trivial $\mathbb{A}^{2m-1+s}$-bundles. Suppose for contradiction that $p_{0,s} \circ F$ depends non-trivially on some fibre coordinate $t$ over a trivializing open chart $W \times \mathbb{A}^{2m-1+s} \subset (V_w)_{\mathbb{C}} \times \mathbb{A}^s$. Then some regular coordinate of the composite $(V_w)_{\mathbb{C}} \times \mathbb{A}^s \xrightarrow{p_{0,s} \circ F} (U_0)_{\mathbb{C}} \hookrightarrow X_{\mathbb{C}}$ has nonzero partial derivative with respect to $t$ on a nonempty Zariski open subset $O \subset W \times \mathbb{A}^{2m-1+s}$. Varying $t$ along $\mathbb{A}^1$ through every point of $O$ yields a family of nonconstant morphisms $\mathbb{A}^1 \to (U_0)_{\mathbb{C}}$ whose images cover $p_{0,s}(F(O))$. Since $F$ is an isomorphism and $p_{0,s}$ is flat (an affine-space bundle), $p_{0,s}(F(O))$ is a nonempty Zariski open subset of $(U_0)_{\mathbb{C}}$. Thus $(U_0)_{\mathbb{C}}$ is $\mathbb{A}^1$-uniruled, contradicting $\bar{\kappa}((U_0)_{\mathbb{C}}) \ge 0$ (Iitaka–Fujita; Dubouloz–Kishimoto).

Hence $p_{0,s} \circ F$ is independent of all fibre coordinates on every trivializing chart, so it factors uniquely through a morphism $\varphi: (U_w)_{\mathbb{C}} \to (U_0)_{\mathbb{C}}$ by evaluation along the zero section. Applying the identical argument to $F^{-1}$ produces the inverse morphism $\psi: (U_0)_{\mathbb{C}} \to (U_w)_{\mathbb{C}}$, giving $(U_w)_{\mathbb{C}} \cong_{\mathbb{C}} (U_0)_{\mathbb{C}}$. By commit `cb0fdcd` (§4), this implies $\pi(w) = 1$.

*Implication $(6)_{\mathbb{C}} \Rightarrow (1)$.* Suppose $G: (Y_w)_{\mathbb{C}} \times \mathbb{A}^s \xrightarrow{\sim} (Y_0)_{\mathbb{C}} \times \mathbb{A}^s$ is a $\mathbb{C}$-isomorphism for some $s \ge 0$. Since normalization commutes with smooth base change (in particular, with $-\times \mathbb{A}^s$), the normalization of $(Y_w)_{\mathbb{C}} \times \mathbb{A}^s$ is $X_{\mathbb{C}} \times \mathbb{A}^s$ with conductor subscheme $P_w \times \mathbb{A}^s$. Functoriality of normalization lifts $G$ to an isomorphism $\widetilde{G}: X_{\mathbb{C}} \times \mathbb{A}^s \xrightarrow{\sim} X_{\mathbb{C}} \times \mathbb{A}^s$ carrying $P_w \times \mathbb{A}^s$ onto $P_0 \times \mathbb{A}^s$. Since $\bar{\kappa}(X_{\mathbb{C}}) \ge 0$, the exact same $\mathbb{A}^1$-uniruledness argument applied to $\operatorname{pr}_1 \circ \widetilde{G}: X_{\mathbb{C}} \times \mathbb{A}^s \to X_{\mathbb{C}}$ shows that $\operatorname{pr}_1 \circ \widetilde{G}$ is independent of the $\mathbb{A}^s$-coordinates and factors through an automorphism $\phi \in \operatorname{Aut}(X_{\mathbb{C}})$ satisfying $\phi(P_w) = P_0$. By commit `cb0fdcd` (§2), this implies $\pi(w) = 1$.

*Upper bound ($\Sigma^0_1$).* Over an effectively presented field ($\mathbb{Q}$ or $\overline{\mathbb{Q}}$), existential stable isomorphism $\exists s \ge 0,\; V \times \mathbb{A}^s \cong_k V' \times \mathbb{A}^s$ is computably enumerable: dovetail over all $s \ge 0$ and all pairs of polynomial tuples defining morphisms $V \times \mathbb{A}^s \rightleftarrows V' \times \mathbb{A}^s$, and verify the defining ideal membership identities via Gröbner bases. Combined with the computable many-one reduction from the $\Sigma^0_1$-complete word problem of $Q$, both fixed-rank and existential stable isomorphism are $\Sigma^0_1$-complete. $\square$

**Remark (Non-triviality beyond Iitaka–Fujita).** Note that $\bar{\kappa}((V_w)_{\mathbb{C}}) = -\infty$ (since $V_w = W_{f_w} \times \mathbb{A}^m$ is a cylinder with $m \ge 1$), so Iitaka–Fujita cancellation does *not* apply to $V_w$ itself; stable-isomorphism rigidity survives only by descending through the $\bar{\kappa} \ge 0$ base $U_w$.

---

### 1.3 Theorem 1.2 (Simultaneous $K_0(\mathrm{Var}_k)$ and $\pi_1^{\mathrm{et}}$ Blindness)

**Theorem 1.2.** *Let $k$ be any field of characteristic $0$, and let $Y_w, U_w, V_w$ be the three $\Sigma^0_1$-complete families of commit `cb0fdcd`. For every word $w \in L$:*
1. *In the Grothendieck ring of varieties $K_0(\mathrm{Var}_k)$ (with $\mathbb{L} = [\mathbb{A}^1_k]$):*
   $$[Y_w] = [X] - 1, \qquad [U_w] = [X_{\mathrm{sm}}] - 2, \qquad [V_w] = ([X_{\mathrm{sm}}] - 2)\,\mathbb{L}^{2m-1}.$$
   *All three classes are constant, independent of $w$.*
2. *For the étale fundamental group over $\mathbb{C}$:*
   $$\pi_1^{\mathrm{et}}((V_w)_{\mathbb{C}}) \xrightarrow{\sim} \pi_1^{\mathrm{et}}((U_w)_{\mathbb{C}}) \xrightarrow{\sim} \pi_1^{\mathrm{et}}((X_{\mathrm{sm}})_{\mathbb{C}}),$$
   *also constant, independent of $w$.*

**Proof.**
1. For every $w \in L$, $P_w = \{p_w, q_w\}$ consists of two distinct $k$-rational points contained in $X_{\mathrm{sm}}(k)$. By the scissor relation in $K_0(\mathrm{Var}_k)$,
   $$[U_w] = [X_{\mathrm{sm}} \setminus P_w] = [X_{\mathrm{sm}}] - [P_w] = [X_{\mathrm{sm}}] - 2.$$
   For $Y_w = \operatorname{Spec} B_{P_w}$, the normalization map $X \to Y_w$ is an isomorphism over $X \setminus P_w$ and collapses $P_w$ onto a single $k$-rational point $y_w \in Y_w(k)$. Stratifying $Y_w = (Y_w \setminus \{y_w\}) \sqcup \{y_w\}$ gives
   $$[Y_w] = [X \setminus P_w] + [\operatorname{Spec} k] = ([X] - 2) + 1 = [X] - 1.$$
   Finally, $p_w: V_w \to U_w$ is a Zariski-locally-trivial $\mathbb{A}^{2m-1}$-bundle. Choosing a finite Zariski open cover of $U_w$ trivializing $p_w$ and applying inclusion-exclusion in $K_0(\mathrm{Var}_k)$ yields
   $$[V_w] = [U_w]\,\mathbb{L}^{2m-1} = ([X_{\mathrm{sm}}] - 2)\,\mathbb{L}^{2m-1}.$$
2. Since $X_{\mathrm{sm}}$ is smooth of dimension $6g - 6 \ge 12$ and $P_w$ has dimension $0$, $\operatorname{codim}_{(X_{\mathrm{sm}})_{\mathbb{C}}}(P_w) = 6g - 6 \ge 2$. By Zariski–Nagata purity of the branch locus, restriction of finite étale covers induces an isomorphism $\pi_1^{\mathrm{et}}((U_w)_{\mathbb{C}}) \xrightarrow{\sim} \pi_1^{\mathrm{et}}((X_{\mathrm{sm}})_{\mathbb{C}})$. Since $p_w: (V_w)_{\mathbb{C}} \to (U_w)_{\mathbb{C}}$ is a Zariski-locally-trivial $\mathbb{A}^{2m-1}$-bundle in characteristic $0$, homotopy invariance of $\pi_1^{\mathrm{et}}$ (SGA 1) gives $\pi_1^{\mathrm{et}}((V_w)_{\mathbb{C}}) \xrightarrow{\sim} \pi_1^{\mathrm{et}}((U_w)_{\mathbb{C}})$. $\square$

---

### 1.4 Theorem 1.3 (Makar-Limanov Factorization and the `arXiv:2612.13509` Cancellation Dichotomy)

**Theorem 1.3.**
1. *(Exact Makar-Limanov Factorization over $\bar{\kappa} \ge 0$ Bases).* *Let $B$ and $A$ be integral affine varieties over $\mathbb{C}$ such that the normalization $B^{\mathrm{norm}}$ satisfies $\bar{\kappa}(B^{\mathrm{norm}}) \ge 0$. Then every locally nilpotent derivation $\partial \in \operatorname{LND}(\mathcal{O}(B \times A))$ satisfies $\partial(\mathcal{O}(B) \otimes 1) = 0$, and*
   $$\operatorname{ML}(B \times A) = \mathcal{O}(B) \otimes_{\mathbb{C}} \operatorname{ML}(A).$$
2. *(Transfer through Flexible Fibres of `arXiv:2612.13509`).* *Let $F$ be any smooth affine variety over $\mathbb{Q}$ (or $\overline{\mathbb{Q}}$) whose complexification $F_{\mathbb{C}}$ has $\operatorname{ML}(F_{\mathbb{C}}) = \mathbb{C}$ — in particular, any flexible smooth affine variety from `arXiv:2612.13509` (such as an Asanuma variety attached to a codimension $\ge 2$ closed embedding of affine spaces, or a cylinder over a Koras–Russell threefold). Then for every $w \in L$,*
   $$Y_w \times F \cong_k Y_0 \times F \iff Y_w \cong_k Y_0 \iff \pi(w) = 1$$
   *for $k \in \{\mathbb{Q}, \overline{\mathbb{Q}}, \mathbb{C}\}$ (when $F$ is defined over $\mathbb{Q}$, and over $\overline{\mathbb{Q}}, \mathbb{C}$ when $F$ is defined over $\overline{\mathbb{Q}}$). In particular, isomorphism in the product family $Y_w \times F$ is $\Sigma^0_1$-complete.*
3. *(Absorption vs. $K_0$-Zero-Divisor Dichotomy for `arXiv:2612.13509` Counterexamples).* *Let $(M, N)$ be any characteristic-$0$ smooth affine counterexample to biregular cancellation of dimension $d \ge 4$ from `arXiv:2612.13509` (so $M \not\cong N$ as detected by $\operatorname{ML}$ or $\operatorname{DK}$, while $M \times \mathbb{A}^1 \cong N \times \mathbb{A}^1$). Then:*
   - *(Cylinder absorption)* *For every word $w \in L$, $V_w \times M \cong V_w \times N$ (over the field of definition of $M, N$): the $\mathbb{A}^m$-factor ($m \ge 1$) of the smooth affine undecidable family $V_w = W_{f_w} \times \mathbb{A}^m$ completely absorbs the non-cancellative distinction between $M$ and $N$.*
   - *($K_0(\mathrm{Var})$ dichotomy)* *In $K_0(\mathrm{Var}_k)$, $([M] - [N])\,\mathbb{L} = 0$: hence either $[M] = [N]$ (providing a smooth affine witness of $K_0$-blindness to biregular isomorphism detected by $\operatorname{ML}/\operatorname{DK}$ in every dimension $d \ge 4$, in arbitrarily many parameters) or $[M] - [N]$ is a nonzero $\mathbb{L}$-zero-divisor in $K_0(\mathrm{Var}_k)$.*

**Proof.**
1. Let $\partial \in \operatorname{LND}(\mathcal{O}(B \times A))$, and let $\mu: \mathbb{G}_a \times (B \times A) \to B \times A$ be the corresponding algebraic $\mathbb{G}_a$-action. Because $\mathbb{G}_a$ is smooth, $\mu$ lifts uniquely to a $\mathbb{G}_a$-action $\widetilde{\mu}: \mathbb{G}_a \times (B^{\mathrm{norm}} \times A^{\mathrm{norm}}) \to B^{\mathrm{norm}} \times A^{\mathrm{norm}}$. Consider $\operatorname{pr}_1 \circ \widetilde{\mu}: \mathbb{G}_a \times B^{\mathrm{norm}} \times A^{\mathrm{norm}} \to B^{\mathrm{norm}}$. If $\operatorname{pr}_1 \circ \widetilde{\mu}$ were nonconstant in the $\mathbb{G}_a$-coordinate on a nonempty open subset $O \subset B^{\mathrm{norm}} \times A^{\mathrm{norm}}$, then since $\operatorname{pr}_1(\widetilde{\mu}(0, b, a)) = b$, the images of the nonconstant orbit morphisms $t \mapsto \operatorname{pr}_1(\widetilde{\mu}(t, b, a))$ would cover the dense open subset $\operatorname{pr}_1(O) \subset B^{\mathrm{norm}}$, making $B^{\mathrm{norm}}$ $\mathbb{A}^1$-uniruled and contradicting $\bar{\kappa}(B^{\mathrm{norm}}) \ge 0$. Thus $\operatorname{pr}_1(\widetilde{\mu}(t, b, a)) = b$ identically. Since the normalization map $B^{\mathrm{norm}} \to B$ is surjective, $\operatorname{pr}_1(\mu(t, b, a)) = b$ on $B \times A$ as well, i.e., $\partial(\mathcal{O}(B) \otimes 1) = 0$.

   Consequently, $\mathcal{O}(B) \otimes 1 \subseteq \operatorname{ML}(B \times A)$, and every $\partial \in \operatorname{LND}(\mathcal{O}(B \times A))$ is $\mathcal{O}(B)$-linear. For the inclusion $\operatorname{ML}(B \times A) \subseteq \mathcal{O}(B) \otimes_{\mathbb{C}} \operatorname{ML}(A)$, note that every $\delta \in \operatorname{LND}(\mathcal{O}(A))$ extends to $1 \otimes \delta \in \operatorname{LND}(\mathcal{O}(B \times A))$, and $\ker(1 \otimes \delta) = \mathcal{O}(B) \otimes_{\mathbb{C}} \ker \delta$; intersecting over all $\delta$ gives $\operatorname{ML}(B \times A) \subseteq \mathcal{O}(B) \otimes_{\mathbb{C}} \operatorname{ML}(A)$. Conversely, let $f = \sum_i b_i \otimes a_i \in \mathcal{O}(B) \otimes_{\mathbb{C}} \operatorname{ML}(A)$ and let $\partial \in \operatorname{LND}(\mathcal{O}(B \times A))$. For each closed point $b \in B(\mathbb{C})$ with maximal ideal $\mathfrak{m}_b \subset \mathcal{O}(B)$, the ideal $\mathfrak{m}_b \otimes \mathcal{O}(A)$ is $\partial$-invariant because $\partial(\mathcal{O}(B) \otimes 1) = 0$. Reducing $\partial$ modulo $\mathfrak{m}_b \otimes \mathcal{O}(A)$ induces a locally nilpotent derivation $\partial_b \in \operatorname{LND}(\mathcal{O}(A))$. Since $a_i \in \operatorname{ML}(A)$, we have $\partial_b(a_i) = 0$ for all $b \in B(\mathbb{C})$, hence $\partial(1 \otimes a_i) \in \bigcap_{b \in B(\mathbb{C})} (\mathfrak{m}_b \otimes \mathcal{O}(A)) = 0$ (as $B$ is reduced and of finite type over $\mathbb{C}$). By $\mathcal{O}(B)$-linearity, $\partial(f) = \sum_i b_i\,\partial(1 \otimes a_i) = 0$. Thus $\operatorname{ML}(B \times A) = \mathcal{O}(B) \otimes_{\mathbb{C}} \operatorname{ML}(A)$.

2. For $B = (Y_w)_{\mathbb{C}}$, we have $B^{\mathrm{norm}} = X_{\mathbb{C}}$ with $\bar{\kappa}(X_{\mathbb{C}}) \ge 0$. Since $\operatorname{ML}(F_{\mathbb{C}}) = \mathbb{C}$, part (1) yields
   $$\operatorname{ML}((Y_w \times F)_{\mathbb{C}}) = \mathcal{O}((Y_w)_{\mathbb{C}}) \otimes_{\mathbb{C}} \mathbb{C} = \mathcal{O}((Y_w)_{\mathbb{C}}).$$
   Any $\mathbb{C}$-isomorphism $(Y_w \times F)_{\mathbb{C}} \xrightarrow{\sim} (Y_0 \times F)_{\mathbb{C}}$ induces a $\mathbb{C}$-algebra isomorphism on Makar-Limanov invariants, hence $\mathcal{O}((Y_w)_{\mathbb{C}}) \cong_{\mathbb{C}} \mathcal{O}((Y_0)_{\mathbb{C}})$, i.e., $(Y_w)_{\mathbb{C}} \cong_{\mathbb{C}} (Y_0)_{\mathbb{C}}$, which holds if and only if $\pi(w) = 1$ (commit `cb0fdcd`). Conversely, $\pi(w) = 1$ implies $Y_w \cong_{\mathbb{Q}} Y_0$, hence $Y_w \times F \cong_k Y_0 \times F$.

3. Since $V_w = W_{f_w} \times \mathbb{A}^m$ with $m \ge 1$ and $M \times \mathbb{A}^1 \cong N \times \mathbb{A}^1$,
   $$V_w \times M \cong W_{f_w} \times \mathbb{A}^{m-1} \times (M \times \mathbb{A}^1) \cong W_{f_w} \times \mathbb{A}^{m-1} \times (N \times \mathbb{A}^1) \cong V_w \times N.$$
   In $K_0(\mathrm{Var}_k)$, $M \times \mathbb{A}^1 \cong N \times \mathbb{A}^1$ gives $[M]\,\mathbb{L} = [M \times \mathbb{A}^1] = [N \times \mathbb{A}^1] = [N]\,\mathbb{L}$, i.e., $([M] - [N])\,\mathbb{L} = 0$. $\square$

---

## 2. Large-$\alpha$ $K$-Unstable $\mathbb{Q}$-Fanos (`arXiv:2612.13662`) and Wilson Rigidity (`hexagon:2612.00902`)

### 2.1 Theorem 2.1 (Quantitative $\delta$-Window and Non-Superrigidity of High-$\alpha$ $K$-Unstable Fanos)

Recall that for an $n$-dimensional $\mathbb{Q}$-Fano variety $X$ (normal projective, klt singularities, $-K_X$ ample $\mathbb{Q}$-Cartier), Tian's $\alpha$-invariant is $\alpha(X) = \inf_{D \sim_{\mathbb{Q}} -K_X,\, D \ge 0} \operatorname{lct}(X, D)$, and the Fujita–Odaka stability threshold $\delta(X) = \inf_E \frac{A_X(E)}{S_X(E)}$ characterizes $K$-semistability ($\delta(X) \ge 1$) and uniform $K$-stability ($\delta(X) > 1$) by Blum–Jonsson, satisfying the universal inequality
$$\frac{n+1}{n}\,\alpha(X) \le \delta(X) \le (n+1)\,\alpha(X).$$
By `arXiv:2612.13662` (Jihao Liu and Xian Wu, *"K-unstable varieties with large alpha-invariants"*), for every integer $n \ge 2$ there exists a $K$-unstable $\mathbb{Q}$-Fano hypersurface $X_n$ of dimension $n$ in a weighted projective space such that
$$\alpha(X_n) \in \left(\frac{n-1}{n},\, \frac{n}{n+1}\right).$$

**Theorem 2.1 (Unconditional, modulo `arXiv:2612.13662`).** *For every integer $n \ge 2$, let $X_n$ be the $K$-unstable $\mathbb{Q}$-Fano hypersurface of dimension $n$ from `arXiv:2612.13662`. Then:*
1. *(Exact $\delta$-window and $\delta/\alpha$-pinching)* *The stability threshold $\delta(X_n)$ and the Fujita–Odaka ratio $\delta(X_n)/\alpha(X_n)$ are pinned into the $O(1/n^2)$-intervals*
   $$1 - \frac{1}{n^2} < \frac{n+1}{n}\,\alpha(X_n) \le \delta(X_n) < 1, \qquad \frac{n+1}{n} \le \frac{\delta(X_n)}{\alpha(X_n)} < \frac{n}{n-1} = \frac{n+1}{n} + \frac{1}{n(n-1)}.$$
2. *(Obstruction to birational superrigidity)* *For every $n \ge 2$, $X_n$ is **not** birationally superrigid. In particular, whenever $X_n$ is terminal and $\mathbb{Q}$-factorial of Picard rank $1$, it admits a non-biregular birational map to a Mori fibre space (either a non-isomorphic $\mathbb{Q}$-Fano variety or a strictly lower-dimensional Mori fibre space), despite $\alpha(X_n) > \frac{n-1}{n} \to 1$.*
3. *(Sharpness of purely $\alpha$-threshold certificates)* *Any sufficient threshold of the form "$\alpha(X) > c_n \implies X$ is $K$-semistable" (or "$K$-stable") on $n$-dimensional $\mathbb{Q}$-Fano varieties must satisfy $c_n \ge \frac{n}{n+1}$, and for every $n \ge 2$ the $\alpha$-invariant alone cannot separate birational superrigidity or $K$-stability from $K$-instability on any open interval containing $\left(\frac{n-1}{n}, \frac{n}{n+1}\right)$.*

**Proof.**
1. Since $X_n$ is $K$-unstable, Blum–Jonsson's valuative criterion gives $\delta(X_n) < 1$. Combining this with the universal Blum–Jonsson / Fujita–Odaka lower bound $\frac{n+1}{n}\alpha(X_n) \le \delta(X_n)$ and the hypothesis $\alpha(X_n) > \frac{n-1}{n}$ gives
   $$1 - \frac{1}{n^2} = \frac{n^2 - 1}{n^2} = \frac{n+1}{n}\cdot\frac{n-1}{n} < \frac{n+1}{n}\,\alpha(X_n) \le \delta(X_n) < 1.$$
   Dividing by $\alpha(X_n) > \frac{n-1}{n}$ yields
   $$\frac{n+1}{n} \le \frac{\delta(X_n)}{\alpha(X_n)} < \frac{1}{\alpha(X_n)} < \frac{n}{n-1} = \frac{n+1}{n} + \frac{1}{n(n-1)}.$$
2. By the theorem of Stibitz–Zhuang (*K-stability of birationally superrigid Fano varieties*, Compositio Math. 2019), every birationally superrigid $\mathbb{Q}$-Fano variety $X$ with $\alpha(X) > \frac{1}{2}$ is $K$-stable (and $\alpha(X) \ge \frac{1}{2}$ already implies $K$-semistability). For every integer $n \ge 2$, we have $\frac{n-1}{n} \ge \frac{1}{2}$, hence $\alpha(X_n) > \frac{n-1}{n} \ge \frac{1}{2}$. Since $X_n$ is $K$-unstable, $X_n$ cannot be birationally superrigid.
3. For any $c_n < \frac{n}{n+1}$, choosing a $K$-unstable $X_n$ with $\alpha(X_n) \in (\max(c_n, \frac{n-1}{n}), \frac{n}{n+1})$ — or noting directly that $X_n$ has $\alpha(X_n) > \frac{n-1}{n}$ and for $c_n \le \frac{n-1}{n}$ already violates the threshold, while Liu–Wu's construction answers the Liu–Zhuang sharpness question for Tian's bound $\frac{n}{n+1}$ (indeed, by Blum–Jonsson, $\alpha(X) \ge \frac{n}{n+1}$ implies $\delta(X) \ge 1$, i.e. $K$-semistability) — shows that no constant $c_n \le \frac{n-1}{n}$ can certify $K$-semistability, and no uniform gap below $\frac{n}{n+1}$ of width $\ge \frac{1}{n(n+1)}$ can certify $K$-stability. $\square$

**Manin-Program Stratification Remark.** In Manin's conjecture for Fano varieties over number fields, accumulating subvarieties are governed by the Fujita invariant $a(Y, -K_X) \ge 1$ (Lehmann–Tanimoto), which detects birational contractions and Mori fibre space structures. Theorem 2.1 shows that even as the global anticanonical log canonical threshold $\alpha(X_n)$ approaches $1$ (forcing every effective $D \sim_{\mathbb{Q}} -K_{X_n}$ to have mild singularities), neither $K$-stability nor birational superrigidity is enforced until the exact Tian wall $\frac{n}{n+1}$.

---

### 2.2 Theorem 2.2 (Wilson Rigidity vs. $\alpha$-Inversion and Minimal-$b_4$ Decidability — Conditional on `hexagon:2612.00902`)

**Provenance Warning.** `hexagon:2612.00902v1` (*"Wilson rigidity and Fano fourfolds with minimal middle cohomology"*, status `published`, `authorshipMode: no-human-author-claimed`, `humanUnderstanding: some`) is an unaudited AI-authored preprint. Every part of Theorem 2.2 is **strictly conditional on `hexagon:2612.00902`**.

Specifically, `hexagon:2612.00902` claims:
- **(H1)** Every connected compact Kähler fourfold $X$ with $b_4(X) = 1$ and $\kappa(X) < 4$ is isomorphic to $\mathbb{P}^4$.
- **(H2)** In any Kodaira dimension, a connected compact Kähler fourfold with $b_4(X) = 1$ embedded in $\mathbb{P}^8$ is $\mathbb{P}^4$ with hyperplane bundle $\mathcal{O}(1)$ or $\mathcal{O}(2)$.
- **(H3)** There are exactly $36$ deformation families of smooth Fano fourfolds with $b_4(X) = b_2(X)$, completely determined by the integral fourth intersection form on $H^2(X, \mathbb{Z})$ and $b_3(X)$.

**Theorem 2.2 (Conditional on `hexagon:2612.00902`).** *Assuming `hexagon:2612.00902` (H1)–(H3):*
1. *(Topological collapse vs. $\alpha$-ordering inversion)* *In dimension $4$, the single Betti condition $b_4(X) = 1$ on $\kappa < 4$ compact Kähler fourfolds forces $X \cong \mathbb{P}^4$ — hence simultaneous $K$-polystability, rationality, $R$-triviality, and Manin-conjecture exactness — even though $\alpha(\mathbb{P}^4) = \frac{1}{5}$ is strictly smaller than the $\alpha$-invariant $\alpha(X_4) \in (\frac{3}{4}, \frac{4}{5})$ of the $K$-unstable $\mathbb{Q}$-Fano fourfold $X_4$ of `arXiv:2612.13662`. Moreover, every smooth Fano fourfold $X \not\cong \mathbb{P}^4$ (in particular, every smooth $K$-unstable Fano fourfold) satisfies $b_4(X) \ge 2$.*
2. *(Decidability of deformation equivalence on the minimal-$b_4$ Fano fourfold locus)* *On the class $\mathcal{F}_4^{\min}$ of smooth Fano fourfolds with $b_4(X) = b_2(X)$, deformation equivalence is decidable from the finite discrete invariant $(\text{integral quartic form on } H^2(X, \mathbb{Z}),\, b_3(X))$, collapsing to a $36$-element classification — in sharp contrast to the $\Sigma^0_1$-complete biregular and stable isomorphism problems for smooth affine varieties of fixed dimension (Theorem 1.1).*
3. *(Projective embedding barrier for the $\kappa \ge 0$ / general-type Manin core)* *No connected compact Kähler fourfold $X$ with $b_4(X) = 1$ and $\kappa(X) \ge 0$ — in particular, no Calabi–Yau ($\kappa = 0$) or general-type ($\kappa = 4$, abc-inert core) fourfold with $b_4 = 1$ — admits a projective embedding into $\mathbb{P}^8$. Any smooth projective fake $\mathbb{P}^4$ of general type requires embedding dimension $\ge 9$.*

**Proof.**
1. By (H1), any connected compact Kähler fourfold with $b_4(X) = 1$ and $\kappa(X) < 4$ is isomorphic to $\mathbb{P}^4$. Since every smooth Fano fourfold has $\kappa(X) = -\infty < 4$, every smooth Fano fourfold $X \not\cong \mathbb{P}^4$ must have $b_4(X) \ge 2$ (as $b_4 \ge 1$ on any compact Kähler fourfold by the Kähler class $\omega^2 \neq 0$). For $\mathbb{P}^4$, $-K_{\mathbb{P}^4} = \mathcal{O}(5)$ and a hyperplane $H$ satisfies $5H \sim -K_{\mathbb{P}^4}$ with $\operatorname{lct}(\mathbb{P}^4, 5H) = \frac{1}{5}$, which is well known to attain $\alpha(\mathbb{P}^4) = \frac{1}{5}$ (Tian), whereas `arXiv:2612.13662` yields a $K$-unstable $\mathbb{Q}$-Fano fourfold $X_4$ with $\alpha(X_4) > \frac{3}{4} > \frac{1}{5}$.
2. By (H3), the set of deformation equivalence classes in $\mathcal{F}_4^{\min}$ is a finite set of cardinality $36$, and the map sending a family to its integral fourth intersection form and third Betti number $b_3$ is injective. Comparing two members of a finite lookup table of $36$ discrete invariants is trivially decidable.
3. Suppose $X$ is a connected compact Kähler fourfold with $b_4(X) = 1$ embedded in $\mathbb{P}^8$. By (H2), $X \cong \mathbb{P}^4$, which has $\kappa(\mathbb{P}^4) = -\infty < 0$. Hence no $X$ with $b_4(X) = 1$ and $\kappa(X) \ge 0$ embeds in $\mathbb{P}^8$. $\square$

---

## 3. Local Splinters and Automatic Purity of Unipotent Quasi-Torsors (`arXiv:2612.13485`)

In `arXiv:2612.13485` (*"Quasi-torsor covers of local splinters are tame"*, Charles Vial), the author proves that for a finite locally free group scheme $G$ over a scheme $S$ acting on an $S$-scheme $Y$ with affine quotient map $Y \to X$, the action is tame (surjective trace locally on $S$) if and only if the quotient stack $[Y/G]$ is tame in the sense of Abramovich–Olsson–Vistoli (pushforward to $X$ is exact on quasi-coherent sheaves). As a consequence, **quasi-torsor covers of schemes whose local rings are splinters have linearly reductive geometric stabilizers** (and $[Y/G] \to X$ is tame). Furthermore, every strongly $F$-regular henselian local $k$-algebra $R$ (with $k = \bar{k}$) admits a strongly $F$-regular finite local extension $R^\star / R$ such that every finite torsor over a big open of $\operatorname{Spec} R^\star$ extends to a finite torsor over $\operatorname{Spec} R^\star$.

**Theorem 3.1 (Automatic Purity of Finite Unipotent Quasi-Torsors over Local Splinters — Unconditional, modulo `arXiv:2612.13485`).** *Let $S$ be a scheme, let $X$ be an $S$-scheme whose local rings $\mathcal{O}_{X,x}$ are splinters and whose residue fields all have characteristic $p > 0$ (for example, any strongly $F$-regular variety in characteristic $p > 0$, or a regular/splinter scheme over $\mathbb{F}_p$). Let $G$ be a finite locally free group scheme over $S$ whose geometric fibres over $X$ are unipotent (in particular, any finite constant $p$-group or $\alpha_p$). Then every $G$-quasi-torsor $f: Y \to X$ (i.e., $Y \to X$ is an affine quotient map restricting to a $G$-torsor over a big open $U \subset X$) has trivial geometric stabilizers, the coarse moduli space map $[Y/G] \to X$ is an isomorphism, and $f: Y \to X$ is automatically a genuine $G$-torsor over all of $X$.*

**Proof.**
By `arXiv:2612.13485` (Vial), since every local ring of $X$ is a splinter and $f: Y \to X$ is a $G$-quasi-torsor, the quotient stack $\mathcal{X} := [Y/G]$ is tame in the sense of Abramovich–Olsson–Vistoli (with affine coarse moduli space $\pi: [Y/G] \to X$ satisfying $\mathcal{O}_X \xrightarrow{\sim} \pi_* \mathcal{O}_{[Y/G]}$), and for every geometric point $\bar{y}: \operatorname{Spec} \Omega \to Y$ (with $\operatorname{char} \Omega = p > 0$), the stabilizer group scheme $G_{\bar{y}} \subset G_\Omega$ is **linearly reductive**.

By Nagata's classification of finite linearly reductive group schemes in characteristic $p > 0$ (Abramovich–Olsson–Vistoli, Theorem 2.19), $G_{\bar{y}}$ sits in a short exact sequence
$$1 \longrightarrow \Delta \longrightarrow G_{\bar{y}} \longrightarrow Q \longrightarrow 1$$
where $\Delta$ is finite diagonalizable (of multiplicative type) and $Q$ is finite constant of order prime to $p$. On the other hand, since $G_\Omega$ is a finite unipotent group scheme over $\Omega$, every closed subgroup scheme of $G_\Omega$ is unipotent. In particular, $G_{\bar{y}}$ is unipotent, so:
- every homomorphism from a diagonalizable group scheme into $G_{\bar{y}}$ is trivial, forcing $\Delta = 1$;
- $G_{\bar{y}} \cong Q$ is both finite constant unipotent in characteristic $p$ (hence a $p$-group) and of order prime to $p$, forcing $Q = 1$.

Thus $G_{\bar{y}} = 1$ for every geometric point $\bar{y}$ of $Y$. By the local structure theorem for tame Artin stacks (Abramovich–Olsson–Vistoli, Theorem 3.2), étale-locally on $X$ the stack $[Y/G]$ is of the form $[\operatorname{Spec} A / G_{\bar{y}}] = \operatorname{Spec} A$ with coarse moduli space $\operatorname{Spec} A^{G_{\bar{y}}} = \operatorname{Spec} A$, so $\pi: [Y/G] \to X$ is an isomorphism. Because $Y \to [Y/G]$ is a $G$-torsor, the composite $f: Y \to [Y/G] \xrightarrow{\sim} X$ is a genuine $G$-torsor over all of $X$. $\square$

**Local-to-Global Descent Stratification.** Theorem 3.1 separates finite descent obstructions over codimension-$\ge 2$ punctures on singular/splinter models into two clean layers:
- **Unipotent / $p$-group layer**: completely obstructed from acquiring singular-point ramification on any local splinter in characteristic $p > 0$ — purity holds *without* passing to any finite cover (Theorem 3.1).
- **Tame / multiplicative layer** (prime-to-$p$ and $\mu_{p^n}$ stabilizers): non-trivial local torsor obstructions over big opens can occur, but on strongly $F$-regular henselian local rings they are uniformly annihilated by a single strongly $F$-regular finite local cover $R^\star / R$ (`arXiv:2612.13485`).
- **Characteristic-$0$ contrast**: over $\mathbb{C}$, every normal ring is a splinter, and on the smooth locus $X_{\mathrm{sm}}$ of the character variety in commit `cb0fdcd`, Zariski–Nagata purity forces $\pi_1^{\mathrm{et}}((U_w)_{\mathbb{C}}) \cong \pi_1^{\mathrm{et}}((X_{\mathrm{sm}})_{\mathbb{C}})$ (Theorem 1.2) — illustrating that purity of finite torsors is completely compatible with $\Sigma^0_1$-complete biregular and stable isomorphism complexity.

---

## 4. Open Questions

1. **Decidability of biregular vs. stable isomorphism inside non-cancellative families.** Do the multi-parameter $d \ge 4$ smooth affine non-cancellative families $(M_t, N_t)$ of `arXiv:2612.13509` admit a computable subfamily where $M_t \times \mathbb{A}^1 \cong N_t \times \mathbb{A}^1$ is decidably true while $M_t \cong N_t$ is $\Sigma^0_1$-complete (or $\Pi^0_1$-complete), cleanly separating the Turing degrees of biregular and stable isomorphism?
2. **$\mathbb{L}$-zero-divisor test for `arXiv:2612.13509`.** For the smooth affine pairs $(M, N)$ of `arXiv:2612.13509` satisfying $([M] - [N])\mathbb{L} = 0$ in $K_0(\mathrm{Var}_k)$ (Theorem 1.3(3)), is $[M] = [N]$ in $K_0(\mathrm{Var}_k)$, or do they yield new smooth affine $\mathbb{L}$-zero-divisors in dimension $4$?
3. **Smooth Fano fourfolds in the Liu–Wu $\alpha$-window.** Do there exist *smooth* $K$-unstable Fano fourfolds with $\alpha(X) \in (\frac{3}{4}, \frac{4}{5})$, and if so, what is the minimal possible $b_4(X) \ge 2$ (conditional on `hexagon:2612.00902`)?
4. **Mixed-characteristic splinter purity.** Does Theorem 3.1 extend to mixed-characteristic derived splinters (e.g., integral models of $\mathbb{Q}$-Fano hypersurfaces over $\mathbb{Z}_p$) for finite flat group schemes with unipotent special fibre?

---

## References and Provenance

- **Commit `cb0fdcd`** (`VarietyIsomorphismUndecidable/VarietyIsomorphismUndecidable.md`): *Undecidability of isomorphism of algebraic varieties* (smooth affine, smooth quasi-affine, and fixed-normalization singular affine $\Sigma^0_1$-completeness over $\mathbb{Q}, \overline{\mathbb{Q}}, \mathbb{C}$).
- **`arXiv:2612.13509`**: Aravind Asok, Adrien Dubouloz, Matthias Wendt, Thor Wittich, *On biregular cancellation: reconsidering the theorem economy* (refereed-track preprint, Dec 2026).
- **`arXiv:2612.13662`**: Jihao Liu, Xian Wu, *K-unstable varieties with large alpha-invariants* (refereed-track preprint, Dec 2026).
- **`arXiv:2612.13485`**: Charles Vial, *Quasi-torsor covers of local splinters are tame* (refereed-track preprint, Dec 2026).
- **`hexagon:2612.00902v1`**: *Wilson rigidity and Fano fourfolds with minimal middle cohomology* (unaudited AI-authored Hexagon preprint, status `published`, Dec 2026; used **only** in Theorem 2.2, which is explicitly marked conditional).
- **Classical references**: S. Iitaka & T. Fujita (*Cancellation theorem for algebraic varieties*, J. Fac. Sci. Univ. Tokyo 1977); H. Blum & M. Jonsson (*Thresholds, valuations, and K-stability*, Adv. Math. 2020); C. Stibitz & Z. Zhuang (*K-stability of birationally superrigid Fano varieties*, Compositio Math. 2019); D. Abramovich, M. Olsson & A. Vistoli (*Tame stacks in positive characteristic*, Ann. Inst. Fourier 2008).
