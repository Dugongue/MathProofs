# The Base-Sensitivity vs. Geometric-Immunity Duality: Ind-Schemes, Discrete-Invariant Trapping, and the Characteristic-$p$ Frobenius Obstruction

## Abstract

A central structural phenomenon across algorithmic algebra, algebraic geometry, and topology is the stark bifurcation between **base-sensitive (chameleon)** decision problems—such as Hilbert's Tenth Problem $\mathrm{HT}(k)$, projective $\Delta=3$ incidence realisability over $k$, and rank-$3$ partial matrix completion $B_3(k)$, which realise every Turing degree as $k$ varies over algebraic fields yet collapse to decidable over $\overline{\mathbb{Q}}$ and $\mathbb{C}$—and **base-immune (rigid)** problems, such as affine variety isomorphism, which remain $\Sigma^0_1$-hard over every nonzero commutative $\mathbb{Q}$-algebra (including $\mathbb{C}$), as well as base-field-free topological problems such as smooth immersions ($m \ge 2c+2$), Poincaré domination, and mapping degree sets.

We uncover and prove the exact structural law governing this dichotomy by reframing all such problems in terms of their **witness functors** $\mathcal{W}_w : \mathbf{CRing} \to \mathbf{Set}$ (or $\mathbf{Grpd}$):

1. **Finite-Type ACF-Collapse Theorem (UNCONDITIONAL):** Whenever $\mathcal{W}_w$ is effectively represented by a finite-type scheme, constructible set, or finite-type Artin stack, the problem collapses to decidable over every algebraically closed field $K$ (in any characteristic), and (for finite-type constructible sets) over $\mathbb{R}$, $\mathbb{Q}_p$, and $\mathbb{F}_q$. As immediate applications, we prove unconditional decidability over $\overline{\mathbb{Q}}, \mathbb{C}, \overline{\mathbb{F}}_p, \mathbb{R}$ for **polarized projective scheme isomorphism** (even for arbitrary singular, non-reduced projective schemes), over $\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}$ for **canonically polarized** and **Fano** smooth projective variety isomorphism, and over $\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}$ for **1-connected finite-dimensional CDGA quasi-isomorphism** (complex rational homotopy equivalence).
2. **Discrete-Invariant Ind-Scheme Trapping Theorem (UNCONDITIONAL):** Whenever $\mathcal{W}_w = \varinjlim_d \mathcal{W}_{w,d}$ is a finitely presented ind-scheme whose complex witnesses map into a discrete invariant trapping a $\Sigma^0_1$-complete set $S$ (with rational completeness), the problem is $\Sigma^0_1$-hard over **every** nonzero commutative $\mathbb{Q}$-algebra $R$, and the minimal witness degree $\delta(w)$ over $\overline{\mathbb{Q}}$ cannot be bounded by any total computable function.
3. **Cross-Domain Base-Immune Undecidability Theorems:** Using a self-contained homological Truncation Lemma, we prove that for reduced affine Noetherian schemes, $k$-linear triangulated equivalence $D^b(\mathrm{Coh}(X)) \simeq_k D^b(\mathrm{Coh}(Y))$ is equivalent to $X \cong_k Y$, yielding **unconditional base-immune undecidability of derived equivalence** over every field of characteristic $0$ (including $\mathbb{C}$). We likewise establish base-immune undecidability for **connective CDGA / derived affine scheme / $A_\infty$-algebra quasi-isomorphism** (UNCONDITIONAL), **Goldman algebraic symplectomorphism** of smooth quasi-affine varieties (UNCONDITIONAL), and **exact algebraic symplectomorphism** of cotangent bundles $T^* V_w$ (CONDITIONAL on the log Calabi–Yau compactification of character varieties).
4. **The Characteristic-$p$ Frobenius-Orbit Obstruction Theorem (UNCONDITIONAL):** Pinpointing the exact obstruction to transferring characteristic-$0$ base-immunity to $\overline{\mathbb{F}}_p$, we prove that for *any* finite-type scheme $X$ over $\overline{\mathbb{F}}_p$ and *any* finitely generated subgroup $\Gamma \le \mathrm{Aut}_{\overline{\mathbb{F}}_p}(X)$, every $\Gamma$-orbit on finite point-sets of $X(\overline{\mathbb{F}}_p)$ is **finite**, and the corresponding point-pinching and point-removal isomorphism problems collapse to **decidable**.
5. **Dual Obstruction Analysis for Open Problem 6 (Smooth Projective Isomorphism):** Combining our results isolates the two walls—the *Finite-Type Wall* and the *Arithmetic-Group Wall*—that any undecidability proof for unpolarized smooth projective varieties over $\overline{\mathbb{Q}}$ must simultaneously breach.

---

## 1. The Witness-Functor Framework and the Main Dichotomy

Let $\Sigma^*$ be a countable effective index set of problem instances (words over a finite alphabet). A **geometric realization problem** is specified by a family of functors
$$
\mathcal{W}_w : \mathbf{CRing}_{R_0} \longrightarrow \mathbf{Set} \quad (\text{or } \mathbf{Grpd}), \qquad w \in \Sigma^*,
$$
over a base ring $R_0 \in \{\mathbb{Z}, \mathbb{Q}, \mathbb{F}_p\}$. For any $R_0$-algebra $R$, the decision problem over $R$ is
$$
\mathcal{P}(R) := \{ w \in \Sigma^* : \mathcal{W}_w(R) \neq \emptyset \}.
$$

This framework uniformly encompasses:
- **Point-existence / Diophantine problems:** $\mathcal{W}_w(R) = X_w(R)$ for an affine $R_0$-scheme $X_w$, or $C_w(R)$ for a constructible subset $C_w \subseteq \mathbb{A}^{n(w)}_{R_0}$ (capturing $\mathrm{HT}(R)$, projective $\Delta=3$ incidence realisability, and rank-$3$ partial matrix completion $B_3(R)$).
- **Categorical morphism and isomorphism problems:** $\mathcal{W}_w(R) = \mathrm{Hom}_{\mathcal{C}_R}(X_w \otimes R, Y_w \otimes R)$ or $\mathrm{Isom}_{\mathcal{C}_R}(X_w \otimes R, Y_w \otimes R)$ for varieties, algebras, CDGAs, derived categories, or symplectic varieties.
- **Stack orbit problems:** $\mathcal{W}_w(R) = ([X_w / G_w])(R)$ for a group scheme action, or the transporter functor $\mathrm{Transp}_G(P, P')$.
- **Topological mapping and lifting problems:** $\mathcal{W}_w(\mathbb{Z}) = [M_w, N_w]_{\mathrm{rel}}$ (or rank-$c$ bundle lifts $[M_w, \mathrm{BSO}(c)]_{\nu}$), whose rationalisation $\mathcal{W}_w(\mathbb{Q})$ is governed by Sullivan minimal models.

The fundamental divide between chameleon behaviour and base-immunity is controlled by whether $\mathcal{W}_w$ is **effectively of finite type** or an **infinite-type ind-scheme trapping a discrete invariant**.

---

### Theorem 1 (Finite-Type ACF-Collapse Theorem — UNCONDITIONAL)

Let $\mathcal{P}$ be a geometric realization problem over $R_0 = \mathbb{Z}$ (resp. $R_0 = \mathbb{Q}$ or $\mathbb{F}_p$).

1. **(Finite-type algebraic stacks over algebraically closed fields):** Suppose there is a computable map sending each $w \in \Sigma^*$ to an explicit presentation of a finite-type $R_0$-scheme $U_w$ admitting a smooth surjective morphism $U_w \to \mathcal{Z}_w$ to a finite-type algebraic stack $\mathcal{Z}_w$ over $R_0$ such that $\mathcal{W}_w(K) \neq \emptyset \iff \mathcal{Z}_w(K) \neq \emptyset$ for every algebraically closed field $K$ over $R_0$. Then $\mathcal{P}(K)$ is **decidable** for every algebraically closed field $K$ over $R_0$, and depends only on $\mathrm{char}(K)$.
2. **(Finite-type constructible sets over real closed, $p$-adic, and finite fields):** Suppose there is a computable map sending $w \in \Sigma^*$ to a finite-type constructible subset $C_w \subseteq \mathbb{A}^{n(w)}_{R_0}$ (a Boolean combination of polynomial zero loci) such that $\mathcal{W}_w(k) \neq \emptyset \iff C_w(k) \neq \emptyset$ for every field $k$ over $R_0$. Then $\mathcal{P}(k)$ is **decidable** for $k \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p\}$ (when $\mathrm{char}(R_0) = 0$) and for $k \in \{\overline{\mathbb{F}}_p, \mathbb{F}_q\}$ (when $p \mid \mathrm{char}(R_0)$ or $R_0 = \mathbb{Z}$).

#### Proof

1. Let $K$ be an algebraically closed field over $R_0$. We claim $\mathcal{Z}_w(K) \neq \emptyset \iff U_w(K) \neq \emptyset$. The implication ($\Leftarrow$) is immediate by composing $\mathrm{Spec}\, K \to U_w \to \mathcal{Z}_w$. Conversely, given a $K$-point $x : \mathrm{Spec}\, K \to \mathcal{Z}_w$, the fibre product $V := U_w \times_{\mathcal{Z}_w} \mathrm{Spec}\, K$ is a nonempty algebraic space smooth and surjective over $\mathrm{Spec}\, K$. Choosing an étale (hence smooth) surjection $V' \to V$ from a nonempty finite-type $K$-scheme $V'$, Hilbert's Nullstellensatz yields a $K$-point of $V'$, whose image in $U_w$ lies in $U_w(K)$. Since $U_w$ is covered by computably many affine opens of finite type over $R_0$, the condition $U_w(K) \neq \emptyset$ is a computable existential first-order sentence $\varphi_w$ in the language of rings. By quantifier elimination for $\mathrm{ACF}_0$ (resp. $\mathrm{ACF}_p$), the truth of $\varphi_w$ in $K$ depends only on $\mathrm{char}(K)$ and is uniformly decidable.
2. The condition $C_w(k) \neq \emptyset$ is a computable existential first-order sentence in the language of rings. Decidability follows from quantifier elimination for $\mathrm{ACF}_0$, $\mathrm{ACF}_p$, $\mathrm{RCF}$ (Tarski–Seidenberg), and $\mathrm{Th}(\mathbb{Q}_p)$ (Macintyre / Ax–Kochen–Ershov), and from finite exhaustion over $\mathbb{F}_q$. $\blacksquare$

> **Remark (Why Artin stacks require $K = \overline{K}$ in Part 1).** Over a non-algebraically closed field $k$ (such as $\mathbb{R}$ or $\mathbb{Q}_p$), a $k$-point of a finite-type Artin stack $\mathcal{Z}_w$ need not lift to a $k$-point of a smooth atlas $U_w$ because of nontrivial torsors over $k$ (e.g., $\mathrm{Spec}\, \mathbb{R} \to B\mathrm{SO}_3$). Part 1 therefore requires $K = \overline{K}$, while Part 2 applies to schemes and constructible sets over all of the listed fields.

---

### Theorem 2 (Discrete-Invariant Ind-Scheme Trapping Theorem — UNCONDITIONAL)

Let $\{\mathcal{W}_w\}_{w \in \Sigma^*}$ be a computable family of witness functors $\mathcal{W}_w : \mathbf{CRing}_{\mathbb{Q}} \to \mathbf{Set}$, and let $S \subseteq \Sigma^*$ be a $\Sigma^0_1$-complete set. Assume the following four axioms:
1. **(Base-change functoriality):** For every homomorphism of commutative $\mathbb{Q}$-algebras $R \to R'$, $\mathcal{W}_w(R) \neq \emptyset \implies \mathcal{W}_w(R') \neq \emptyset$.
2. **(Finite presentation / descent to finitely generated subfields):** For every field $k$ of characteristic $0$, every witness $\alpha \in \mathcal{W}_w(k)$ descends to a finitely generated subfield $k_0 \subseteq k$ (i.e., $\mathcal{W}_w(k) = \varinjlim_{k_0 \subseteq k \text{ f.g.}} \mathcal{W}_w(k_0)$).
3. **(Rational completeness):** $w \in S \implies \mathcal{W}_w(\mathbb{Q}) \neq \emptyset$.
4. **(Complex discrete-invariant soundness):** $\mathcal{W}_w(\mathbb{C}) \neq \emptyset \implies w \in S$ (typically witnessed via a discrete invariant $\Phi : \mathcal{W}_w(\mathbb{C}) \to \mathcal{D}$ independent of $\mathbb{C}$).

Then:
1. **(Universal characteristic-$0$ base-immunity):** For **every** nonzero commutative $\mathbb{Q}$-algebra $R$ (not necessarily computable, Noetherian, reduced, a domain, or a field), $\mathcal{P}(R) = S$. In particular, $\mathcal{P}(R)$ is $\Sigma^0_1$-hard and undecidable for every nonzero $\mathbb{Q}$-algebra $R$.
2. **(Ind-scheme degree explosion):** Suppose $\mathcal{W}_w = \varinjlim_{d \ge 0} \mathcal{W}_{w, d}$ is presented as a computable filtered colimit of finite-type $\mathbb{Q}$-schemes (or finite-type Artin stacks). Define the minimal geometric witness degree
   $$
   \delta(w) := \min \{ d \in \mathbb{N} : \mathcal{W}_{w, d}(\overline{\mathbb{Q}}) \neq \emptyset \} \qquad (w \in S).
   $$
   Then $\delta(w)$ is **not bounded above by any total computable function** $f : \Sigma^* \to \mathbb{N}$.

#### Proof

1. If $w \in S$, then $\mathcal{W}_w(\mathbb{Q}) \neq \emptyset$ by (3), and base change along the unique ring map $\mathbb{Q} \to R$ gives $\mathcal{W}_w(R) \neq \emptyset$ by (1). Conversely, suppose $\mathcal{W}_w(R) \neq \emptyset$. Since $R \neq 0$, Zorn's lemma gives a maximal ideal $\mathfrak{m} \subset R$, so $k := R/\mathfrak{m}$ is a field of characteristic $0$ and $\mathcal{W}_w(k) \neq \emptyset$ by (1). By (2), some witness descends to a finitely generated subfield $k_0 \subseteq k$. Since $\mathrm{tr.deg}_{\mathbb{Q}}(k_0) < \infty$, there exists a field embedding $k_0 \hookrightarrow \mathbb{C}$. By (1), $\mathcal{W}_w(\mathbb{C}) \neq \emptyset$, so $w \in S$ by (4).
2. Suppose for contradiction that $\delta(w) \le f(w)$ for all $w \in S$, where $f : \Sigma^* \to \mathbb{N}$ is total computable. Since $\mathcal{W}_{w, d}(\overline{\mathbb{Q}}) \subseteq \mathcal{W}_w(\overline{\mathbb{Q}})$, we obtain $w \in S \iff \mathcal{W}_{w, f(w)}(\overline{\mathbb{Q}}) \neq \emptyset$. Because $w \mapsto \mathcal{W}_{w, f(w)}$ is a computable family of finite-type $\mathbb{Q}$-schemes (or stacks), Theorem 1 implies that $S$ is decidable, contradicting the $\Sigma^0_1$-completeness of $S$. $\blacksquare$

---

### The Hidden Thread: Extrinsic vs. Intrinsic Discreteness

Theorems 1 and 2 reveal that discrete undecidability enters geometry in exactly **two** structurally distinct ways:

| Regime | Witness space $\mathcal{W}_w$ | Source of discreteness | Effect of base change to $\mathbb{C}$ | Representative problems |
| :--- | :--- | :--- | :--- | :--- |
| **Base-Sensitive (Extrinsic)** | Finite-type scheme / constructible set | Base ring $R$ ($\mathbb{Z}$, arithmetic field $k$) | **Collapses to decidable** (Theorem 1) | $\mathrm{HT}(k)$, $\Delta=3$ incidences, $B_3(k)$, quadratic twists $E_{p_i} \cong_k E_{p_j}$, polarized projective isomorphism, 1-connected rational homotopy equivalence |
| **Topological (Extrinsic $\mathbb{Z}$)** | Mapping space whose rationalisation is finite-type | Integral cohomology / homotopy lattice $\mathbb{Z}^n$ | **Rationalisation over $\mathbb{C}$ collapses to decidable** | Smooth immersions ($m \ge 2c+2$), mapping degree sets $D(M_G, Y)$, Poincaré domination |
| **Base-Immune (Intrinsic)** | Infinite-type ind-scheme $\varinjlim_d \mathcal{W}_{w,d}$ | Component lattice $\pi_0(\mathcal{W}_w(\mathbb{C}))$ / non-arithmetic $\mathrm{Aut}(X_\mathbb{C})$ | **Survives over every nonzero $\mathbb{Q}$-algebra $R$** (Theorem 2) | Affine variety isomorphism, derived equivalence $D^b(\mathrm{Coh})$, connective CDGA / $A_\infty$ quasi-isomorphism, algebraic symplectomorphism |

In the topological problems (immersions, mapping degrees), the underlying Diophantine equations $u^2 = p_{c/2}(\nu_M)$ or $Q_k(w) = 0$ are finite-type quadratic systems over $\mathbb{Z}$: they are base-field-free because their coefficient ring is hard-wired to $\mathbb{Z}$ via $H^*(M; \mathbb{Z})$, whereas their complexifications immediately collapse under Theorem 1. By contrast, in affine variety isomorphism and its derived/symplectic/CDGA avatars, the discrete non-arithmetic group $\mathrm{Out}(\pi_1 \Sigma_g)$ is **internalized into $\pi_0(\underline{\mathrm{Isom}}_{\mathbb{C}})$**, causing uncomputable degree explosion (Theorem 2(2)) that no field extension can dissolve.

---

## 2. Sharp Decidability Applications of Theorem 1

### Theorem 3 (Polarized, Canonically Polarized, and Fano Projective Isomorphism — UNCONDITIONAL)

1. **(Arbitrary polarized projective schemes):** Let $k_0 \in \{\mathbb{Q}, \mathbb{F}_p\}$. There is an algorithm which, given homogeneous ideals $I_X \subseteq k_0[x_0, \dots, x_N]$ and $I_Y \subseteq k_0[y_0, \dots, y_M]$ defining arbitrary projective $k_0$-schemes $X \subseteq \mathbb{P}^N$ and $Y \subseteq \mathbb{P}^M$ (possibly singular, reducible, or non-reduced), decides whether there exists a **polarized isomorphism** $\phi : X_K \xrightarrow{\sim} Y_K$ satisfying $\phi^* \mathcal{O}_{Y_K}(1) \cong \mathcal{O}_{X_K}(1)$ over $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p\}$ (for $k_0 = \mathbb{Q}$) or $K \in \{\overline{\mathbb{F}}_p, \mathbb{F}_q\}$ (for $k_0 = \mathbb{F}_p$).
2. **(Unpolarized canonically polarized and Fano smooth projective varieties):** There is an algorithm which, given two smooth projective $\mathbb{Q}$-varieties $X, Y$ that are both canonically polarized ($K_X, K_Y$ ample) or both Fano ($-K_X, -K_Y$ ample), decides whether $X_K \cong Y_K$ (unpolarized!) for $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p\}$.

#### Proof

1. Let $R = k_0[x_0, \dots, x_N]$ with irrelevant ideal $\mathfrak{m} = (x_0, \dots, x_N)$. Compute the saturation $I_X^{\mathrm{sat}} = (I_X : \mathfrak{m}^\infty)$ via Gröbner bases and set $S_X = R / I_X^{\mathrm{sat}}$. Since $S_X$ is saturated, $H^0_{\mathfrak{m}}(S_X) = 0$, and the exact sequence
   $$
   0 \longrightarrow S_X \longrightarrow \bigoplus_{d \in \mathbb{Z}} H^0(X, \mathcal{O}_X(d)) \longrightarrow H^1_{\mathfrak{m}}(S_X) \longrightarrow 0
   $$
   expresses the failure of linear normality via $H^1_{\mathfrak{m}}(S_X)$. By graded local duality, $H^1_{\mathfrak{m}}(S_X)_d \cong \mathrm{Ext}^N_R(S_X, R(-N-1))_{-d}^*$. Computing a minimal graded free resolution of $S_X$ over $R$ yields the finitely generated graded module $E := \mathrm{Ext}^N_R(S_X, R(-N-1))$ and an explicit integer $r_0 \ge 1$ such that $\mathfrak{m}^{r_0} \cdot E = 0$, hence $\mathfrak{m}^{r_0} \cdot H^1_{\mathfrak{m}}(S_X) = 0$. Therefore,
   $$
   H^0(X, \mathcal{O}_X(1)) \cong \mathrm{Hom}_R(\mathfrak{m}^{r_0}, S_X)_1
   $$
   is a finite-dimensional, explicitly computable $k_0$-vector space, and formation of $H^0(X, \mathcal{O}_X(1))$ commutes with flat base change $k_0 \to K$.
   Since $\mathcal{O}_X(1)$ is already very ample, choosing a basis $s_0, \dots, s_D$ of $H^0(X, \mathcal{O}_X(1))$ defines the complete-linear-system closed immersion $X \hookrightarrow \mathbb{P}^D$, whose saturated homogeneous ideal $J_X \subseteq k_0[u_0, \dots, u_D]$ is computable by elimination. Perform the same computation for $Y$, obtaining $Y \hookrightarrow \mathbb{P}^{D'}$ with saturated ideal $J_Y$.
   - If $D \neq D'$, no polarized isomorphism exists over any $K$.
   - If $D = D'$, then a polarized isomorphism $\phi : X_K \xrightarrow{\sim} Y_K$ with $\phi^* \mathcal{O}_{Y_K}(1) \cong \mathcal{O}_{X_K}(1)$ induces an isomorphism $H^0(Y_K, \mathcal{O}_{Y_K}(1)) \xrightarrow{\sim} H^0(X_K, \mathcal{O}_{X_K}(1))$, hence is uniquely the restriction of a linear automorphism $[g] \in \mathrm{PGL}_{D+1}(K)$ satisfying $g^*(J_Y) = J_X$. Let $d_{\max}$ be the maximum degree of a finite generating set of $J_X$ and $J_Y$. Then $g^*(J_Y) = J_X$ holds if and only if $g^*((J_Y)_d) = (J_X)_d$ for all $1 \le d \le d_{\max}$ (which is equivalent to $\dim_K (J_Y)_d = \dim_K (J_X)_d$ and $g^*((J_Y)_d) \subseteq (J_X)_d$ for $1 \le d \le d_{\max}$).
   This defines a computable finite-type affine $k_0$-scheme $\mathcal{I} \subseteq \mathrm{GL}_{D+1, k_0}$ whose $K$-points are nonempty iff $(X_K, \mathcal{O}_{X_K}(1)) \cong (Y_K, \mathcal{O}_{Y_K}(1))$. Decidability now follows from Theorem 1(2).

2. Let $X, Y \subseteq \mathbb{P}^N$ be smooth projective $\mathbb{Q}$-varieties with $K_X, K_Y$ ample (the Fano case is identical with $-K_X, -K_Y$). Compute the canonical sheaves $\omega_X = \mathcal{E}xt^{N-\dim X}_{\mathcal{O}_{\mathbb{P}^N}}(\mathcal{O}_X, \mathcal{O}_{\mathbb{P}^N}(-N-1))$ and $\omega_Y$ from free resolutions of $S_X$ and $S_Y$. Since $K_X$ and $K_Y$ are ample, there exists $m \ge 1$ such that $\omega_X^{\otimes m}$ and $\omega_Y^{\otimes m}$ are very ample. We find such an $m$ computably by testing $m = 1, 2, 3, \dots$ and verifying (via Gröbner bases and the Jacobian criterion on the image) that the complete linear systems $|\omega_X^{\otimes m}|$ and $|\omega_Y^{\otimes m}|$ define closed immersions $X \hookrightarrow \mathbb{P}^{D_m}$ and $Y \hookrightarrow \mathbb{P}^{D'_m}$. Because $\omega_X$ is an intrinsic invariant of $X$, any isomorphism $\phi : X_K \xrightarrow{\sim} Y_K$ automatically satisfies $\phi^*(\omega_{Y_K}^{\otimes m}) \cong \omega_{X_K}^{\otimes m}$. Hence $X_K \cong Y_K$ iff $(X_K, \omega_{X_K}^{\otimes m}) \cong (Y_K, \omega_{Y_K}^{\otimes m})$, which is decidable by Part 1. $\blacksquare$

---

### Theorem 4 (Collapse of 1-Connected Rational Homotopy Equivalence over $\mathbb{C}$ — UNCONDITIONAL)

Let $A, B$ be finite-dimensional $1$-connected commutative differential graded algebras (CDGAs) over $\mathbb{Q}$, meaning $A^0 = B^0 = \mathbb{Q}$, $A^1 = B^1 = 0$, and $A^k = B^k = 0$ for all $k > N$ (in particular, rational models of finite simply connected CW complexes of dimension $\le N$). Then for $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p\}$, it is **decidable** whether $A \otimes_{\mathbb{Q}} K$ and $B \otimes_{\mathbb{Q}} K$ are quasi-isomorphic as CDGAs over $K$.

#### Proof

Inductively over degrees $k = 2, 3, \dots, N+1$, we computably construct the $(N+1)$-th minimal Sullivan stage $\rho : (\Lambda V^{\le N+1}, d) \to A$ inducing an isomorphism on $H^{\le N}$ and an injection on $H^{N+1}$: at each degree $k$, $V^k$ is built by adding closed generators mapping onto a basis of $\mathrm{coker}(H^k(\Lambda V^{<k}) \to H^k(A))$ and generators mapping to $0$ in $A^k$ whose differentials map onto a basis of $\ker(H^{k+1}(\Lambda V^{<k}) \to H^{k+1}(A))$. Because $A$ is $1$-connected and finite-dimensional, $V^{\le N+1}$ is finite-dimensional and completely computable by linear algebra over $\mathbb{Q}$.

We claim that $A_K \simeq_{\mathrm{qis}} B_K$ if and only if there exists a CDGA morphism $f : (\Lambda V^{\le N+1}, d)_K \to B_K$ inducing an isomorphism on $H^{\le N}$.
- ($\Rightarrow$) By Sullivan's lifting property, $A_K \simeq_{\mathrm{qis}} B_K$ gives a quasi-isomorphism $\tilde f : (\Lambda V, d)_K \to B_K$ from the full minimal model of $A_K$. Since $V^{\ge N+2}$ lies in degrees $\ge N+2$, the inclusion $\Lambda V^{\le N+1} \hookrightarrow \Lambda V$ is an isomorphism in degrees $\le N+1$, hence induces an isomorphism on $H^{\le N}$. Thus $f := \tilde f|_{\Lambda V^{\le N+1}}$ induces an isomorphism on $H^{\le N}$.
- ($\Leftarrow$) Given $f : (\Lambda V^{\le N+1}, d)_K \to B_K$ inducing an isomorphism on $H^{\le N}$, extend $f$ inductively to $V^k$ for $k \ge N+2$: for any generator $v \in V^k$, we have $dv \in (\Lambda V^{<k})^{k+1}$, so $f(dv) \in B_K^{k+1} = 0$ because $k+1 \ge N+3 > N$. Setting $f(v) = 0$ defines a CDGA morphism $\tilde f : (\Lambda V, d)_K \to B_K$ inducing an isomorphism on $H^{\le N}$. Since $H^{>N}(\Lambda V) = H^{>N}(A_K) = 0$ and $H^{>N}(B_K) = 0$, $\tilde f$ is a quasi-isomorphism, giving $A_K \xleftarrow{\sim} (\Lambda V, d)_K \xrightarrow{\sim} B_K$.

A CDGA morphism $f : (\Lambda V^{\le N+1}, d)_K \to B_K$ is uniquely determined by a degree-preserving linear map $f_0 : V^{\le N+1}_K \to B_K$ satisfying the finite polynomial system $d_B(f_0(v)) = f(dv)$ for a basis of $V^{\le N+1}$. The condition that $f$ induces an isomorphism on $H^{\le N}$ is a finite conjunction of nonvanishing determinant conditions. Thus the witness functor is a computable finite-type quasi-affine $\mathbb{Q}$-scheme $\mathcal{Q}_{A, B}$, and Theorem 1(2) yields decidability over $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p\}$. $\blacksquare$

---

## 3. New Base-Immune Undecidability Theorems across Derived, Homotopical, and Symplectic Geometry

We recall the affine isomorphism families from the companion paper (Section on Isomorphism of Varieties): fix a finitely presented group $Q$ with $\Sigma^0_1$-complete word problem $\mathcal{W} = \{w : w =_Q 1\}$. Let $X = \mathrm{Hom}(\pi_1 \Sigma_g, \mathrm{SL}_2)/\!/\mathrm{SL}_2$ be the $\mathrm{SL}_2$-character variety of a closed oriented surface $\Sigma_g$ ($g \ge 4$), which is geometrically integral and geometrically normal over $\mathbb{Q}$, with $\mathrm{Aut}(X_{\mathbb{C}}) \cong H^1(\Sigma_g; \mathbb{Z}/2) \rtimes \mathrm{Out}(\pi_1 \Sigma_g)$ (Marché–Simon). There are computable families of pairs of smooth rational points $P_w \subset X(\mathbb{Q})$ giving:
- **Pinched affine varieties** $Y_w = \mathrm{Spec}\, B_w$ (geometrically integral, fixed normalisation $X$; **UNCONDITIONAL**);
- **Smooth quasi-affine varieties** $U_w = X_{\mathrm{sm}} \setminus P_w$ (**UNCONDITIONAL**);
- **Smooth affine varieties** $V_w = W_{f_w} \times \mathbb{A}^m$ of one fixed dimension (**CONDITIONAL** on the log Calabi–Yau compactification of $X_{\mathbb{C}}$ ensuring $\bar\kappa((U_w)_{\mathbb{C}}) \ge 0$),

such that in each case, $w \in \mathcal{W}$ implies isomorphism with the $w=1$ instance over $\mathbb{Q}$, while isomorphism over $\mathbb{C}$ implies $w \in \mathcal{W}$.

---

### 3.1 Derived Equivalence of Affine Varieties

To prove base-immune undecidability of $D^b(\mathrm{Coh}(X)) \simeq D^b(\mathrm{Coh}(Y))$ without assuming a tensor-triangulated structure or DG-enhancement, we first prove a completely self-contained homological lemma.

#### Lemma 5 (Truncation Nilpotence Lemma — UNCONDITIONAL)

Let $\mathcal{A}$ be an abelian category and let $K^\bullet \in D^b(\mathcal{A})$ have cohomology supported in $[a, b]$ (length $L = b - a + 1 \ge 1$). If $\alpha \in \mathrm{End}_{D^b(\mathcal{A})}(K^\bullet)$ induces the zero map on $H^i(K^\bullet)$ for every $i \in \mathbb{Z}$, then $\alpha^L = 0$ in $\mathrm{End}_{D^b(\mathcal{A})}(K^\bullet)$.

#### Proof

We induct on $L = b - a + 1$. For $L = 1$, $K^\bullet \simeq H^a(K^\bullet)[-a]$, so $\alpha = H^a(\alpha)[-a] = 0$. For $L \ge 2$, consider the canonical truncation distinguished triangle of the standard $t$-structure:
$$
\tau_{\le a} K^\bullet \xrightarrow{\;u\;} K^\bullet \xrightarrow{\;v\;} \tau_{\ge a+1} K^\bullet \longrightarrow (\tau_{\le a} K^\bullet)[1].
$$
By functoriality of $\tau_{\le a}$ and $\tau_{\ge a+1}$, the endomorphism $\alpha$ induces $\alpha_{\le a} := \tau_{\le a}(\alpha)$ and $\alpha_{\ge a+1} := \tau_{\ge a+1}(\alpha)$ with $\alpha \circ u = u \circ \alpha_{\le a}$ and $v \circ \alpha = \alpha_{\ge a+1} \circ v$. Since $\tau_{\le a} K^\bullet \simeq H^a(K^\bullet)[-a]$ and $H^a(\alpha) = 0$, we have $\alpha_{\le a} = 0$, hence $\alpha \circ u = 0$. Applying $\mathrm{Hom}_{D^b(\mathcal{A})}(-, K^\bullet)$ to the triangle, $\alpha$ factors as $\alpha = \beta \circ v$ for some $\beta : \tau_{\ge a+1} K^\bullet \to K^\bullet$. Moreover, $\alpha_{\ge a+1}$ induces $0$ on all cohomology of $\tau_{\ge a+1} K^\bullet$, which has amplitude $L - 1$, so $(\alpha_{\ge a+1})^{L-1} = 0$ by the inductive hypothesis. Therefore,
$$
\alpha^L = \alpha \circ \alpha^{L-1} = \beta \circ v \circ \alpha^{L-1} = \beta \circ (\alpha_{\ge a+1})^{L-1} \circ v = 0. \qquad \blacksquare
$$

#### Theorem 6 (Reconstruction and Base-Immune Undecidability of Derived Equivalence — UNCONDITIONAL / CONDITIONAL for smooth affine)

1. **(Affine Derived Reconstruction — UNCONDITIONAL):** Let $A, B$ be reduced commutative Noetherian $k$-algebras over a field $k$. Then $D^b(\mathrm{Coh}(\mathrm{Spec}\, A)) \simeq_k D^b(\mathrm{Coh}(\mathrm{Spec}\, B))$ as $k$-linear triangulated categories (without requiring compatibility with $\otimes^{\mathbb{L}}$) if and only if $A \cong_k B$.
2. **(Base-Immune Undecidability — UNCONDITIONAL):** For every field $k$ of characteristic $0$ (in particular $k \in \{\mathbb{Q}, \overline{\mathbb{Q}}, \mathbb{C}\}$), the derived equivalence problem $D^b(\mathrm{Coh}(X)) \simeq_k D^b(\mathrm{Coh}(Y))$ for geometrically integral affine $k$-varieties is $\Sigma^0_1$-hard and undecidable, witnessed by $w \mapsto Y_w \otimes_{\mathbb{Q}} k$ (and $\Sigma^0_1$-complete over $\mathbb{Q}, \overline{\mathbb{Q}}, \mathbb{C}$).
3. **(Smooth Affine Derived Equivalence — CONDITIONAL on the log-CY compactification of $X_{\mathbb{C}}$):** The same holds for smooth affine $k$-varieties of one fixed dimension, witnessed by $w \mapsto V_w \otimes_{\mathbb{Q}} k$.

#### Proof

1. ($\Leftarrow$) is clear. For ($\Rightarrow$), let $F : D^b(\mathrm{mod}\text{-}A) \xrightarrow{\sim} D^b(\mathrm{mod}\text{-}B)$ be a $k$-linear triangulated equivalence with quasi-inverse $F^{-1}$. For each $a \in A$, multiplication by $a$ defines a natural endomorphism $\mu_a : \mathrm{Id}_{D^b(A)} \to \mathrm{Id}_{D^b(A)}$ commuting with $[1]$. Transporting via $F$ gives a natural endomorphism $\tilde\mu_a := F(\mu_a)$ of $\mathrm{Id}_{D^b(B)}$ commuting with $[1]$. Evaluating $\tilde\mu_a$ on the free module $B$ defines a $k$-algebra homomorphism
   $$
   \phi : A \longrightarrow \mathrm{End}_{D^b(B)}(B) = B, \qquad \phi(a) := (\tilde\mu_a)_B.
   $$
   Symmetrically, evaluating $F^{-1}(\mu_b)$ on $A$ defines a $k$-algebra homomorphism $\psi : B \to A$.
   Fix $a \in A$ and set $\delta := \tilde\mu_a - \mu_{\phi(a)}$, a natural endomorphism of $\mathrm{Id}_{D^b(B)}$ commuting with $[1]$ such that $\delta_B = 0$. Put $T' := F(A) \in D^b(\mathrm{mod}\text{-}B)$. For every $i \in \mathbb{Z}$ and every $g \in \mathrm{Hom}_{D^b(B)}(B, T'[i]) \cong H^i(T')$, naturality of $\delta$ gives $\delta_{T'[i]} \circ g = g \circ \delta_B = 0$. Since $\delta$ commutes with $[1]$, $\delta_{T'}$ induces $0$ on $H^i(T')$ for all $i \in \mathbb{Z}$. By Lemma 5, $(\delta_{T'})^L = 0$ in $\mathrm{End}_{D^b(B)}(T')$ where $L$ is the cohomological amplitude of $T'$. Because $\mathrm{End}_{D^b(B)}(T') \cong \mathrm{End}_{D^b(A)}(A) = A$ is **reduced**, it follows that $\delta_{T'} = 0$, i.e., $(\tilde\mu_a)_{T'} = \mu_{\phi(a), T'}$. Applying $F^{-1}$ gives
   $$
   a = \mu_{a, A} = F^{-1}((\tilde\mu_a)_{T'}) = F^{-1}(\mu_{\phi(a), T'}) = \psi(\phi(a)).
   $$
   Since $B$ is also reduced, symmetry gives $\phi(\psi(b)) = b$ for all $b \in B$. Thus $\phi : A \xrightarrow{\sim} B$ is a $k$-algebra isomorphism.
2. Since $Y_w$ is geometrically integral, $Y_w \otimes_{\mathbb{Q}} k$ is reduced and Noetherian for every field $k$ of characteristic $0$. By Part 1, $D^b(\mathrm{Coh}(Y_w \otimes k)) \simeq_k D^b(\mathrm{Coh}(Y_1 \otimes k)) \iff Y_w \otimes k \cong_k Y_1 \otimes k \iff w \in \mathcal{W}$ (by Theorem 2). For $k \in \{\mathbb{Q}, \overline{\mathbb{Q}}, \mathbb{C}\}$, Part 1 also transfers the $\Sigma^0_1$ upper bound from affine isomorphism to derived equivalence of reduced affine varieties.
3. Identical using $V_w$. $\blacksquare$

---

### 3.2 Connective CDGAs, Derived Affine Schemes, and $A_\infty$-Algebras

In stark contrast to Theorem 4 (where $1$-connected finite-dimensional CDGAs collapse to decidable over $\mathbb{C}$), dropping the $1$-connectedness / finite-dimensionality restriction immediately restores base-immunity.

#### Theorem 7 (Derived Affine Schemes, Connective CDGAs, and $A_\infty$-Algebras — UNCONDITIONAL)

Let $R$ be **any** nonzero commutative $\mathbb{Q}$-algebra. Then the following equivalence problems are $\Sigma^0_1$-hard and undecidable over $R$ (and $\Sigma^0_1$-complete for $R \in \{\mathbb{Q}, \overline{\mathbb{Q}}, \mathbb{C}\}$):
1. Quasi-isomorphism of finitely presented non-positively graded (connective) CDGAs over $R$ (equivalently, equivalence of finitely presented **derived affine $R$-schemes**);
2. Quasi-isomorphism of finitely presented **non-discrete** CDGAs over $R$ with nontrivial cohomology in arbitrary prescribed degrees $0$ and $n \ge 1$;
3. $A_\infty$-quasi-isomorphism of finitely presented $A_\infty$-algebras over $R$.

#### Proof

Let $B_w = \mathcal{O}(Y_w)$. For (1) and (3), view $B_w \otimes_{\mathbb{Q}} R$ as a discrete CDGA (resp. $A_\infty$-algebra with $m_k = 0$ for $k \neq 2$) concentrated in degree $0$. For (2), form the non-discrete CDGA $A_w := (B_w \otimes_{\mathbb{Q}} R) \otimes_{\mathbb{Q}} (\Lambda(e_n), d = 0)$ with $|e_n| = n \ge 1$ (if $n$ is even, use $\mathbb{Q}[e_n]/(e_n^2)$). In all three cases:
- If $w \in \mathcal{W}$, then $B_w \cong_{\mathbb{Q}} B_1$, inducing an isomorphism (hence quasi-isomorphism) over $\mathbb{Q}$ and therefore over $R$.
- Conversely, any CDGA or $A_\infty$ quasi-isomorphism induces an isomorphism of $R$-algebras on degree-$0$ cohomology $H^0$. Since $H^0(A_w) = B_w \otimes_{\mathbb{Q}} R$, we obtain $B_w \otimes_{\mathbb{Q}} R \cong_R B_1 \otimes_{\mathbb{Q}} R$, whence $w \in \mathcal{W}$ by Theorem 2. $\blacksquare$

---

### 3.3 Algebraic Symplectomorphism of Quasi-Affine and Exact Affine Varieties

#### Theorem 8 (Base-Immune Undecidability of Algebraic Symplectomorphism)

Let $R$ be **any** nonzero commutative $\mathbb{Q}$-algebra.
1. **(Smooth quasi-affine Goldman symplectic varieties — UNCONDITIONAL):** Equip $U_w = X_{\mathrm{sm}} \setminus P_w$ with the Goldman algebraic symplectic $2$-form $\omega_G$ (defined over $\mathbb{Q}$). Then $(U_w \otimes_{\mathbb{Q}} R, \omega_G) \cong_{\mathrm{symp}} (U_1 \otimes_{\mathbb{Q}} R, \omega_G)$ if and only if $w \in \mathcal{W}$. In particular, algebraic symplectomorphism of smooth quasi-affine symplectic varieties is $\Sigma^0_1$-hard over every nonzero $\mathbb{Q}$-algebra $R$ (and $\Sigma^0_1$-complete over $\mathbb{Q}, \overline{\mathbb{Q}}, \mathbb{C}$).
2. **(Exact smooth affine cotangent bundles — CONDITIONAL on the log-CY compactification of $X_{\mathbb{C}}$):** Equip the cotangent bundle $T^* V_w$ with its canonical exact algebraic symplectic form $\omega_{\mathrm{can}} = d\theta$. Then $(T^* V_w \otimes_{\mathbb{Q}} R, \omega_{\mathrm{can}}) \cong_{\mathrm{symp}} (T^* V_1 \otimes_{\mathbb{Q}} R, \omega_{\mathrm{can}})$ (and indeed $T^* V_w \otimes_{\mathbb{Q}} R \cong T^* V_1 \otimes_{\mathbb{Q}} R$ as abstract affine schemes) if and only if $w \in \mathcal{W}$.

#### Proof

1. The Goldman Poisson bracket on $\mathbb{Q}[X]$ is given on trace functions by $\{\mathrm{tr}_\alpha, \mathrm{tr}_\beta\} = \frac{1}{2} \sum_{p \in \alpha \cap \beta} \epsilon(p)(\mathrm{tr}_{\alpha_p \beta} - \mathrm{tr}_{\alpha_p \beta^{-1}})$, which is defined over $\mathbb{Q}$ and non-degenerate on the smooth locus $X_{\mathrm{sm}}$, defining a $\mathbb{Q}$-rational algebraic symplectic form $\omega_G$ on $X_{\mathrm{sm}}$ and hence on $U_w$.
   - If $w \in \mathcal{W}$, the automorphism $\theta \in \mathrm{Aut}(F_g)$ carrying $\tau_0$ to $\tau_w$ fixes $x_1, \dots, x_d$ and sends $x_g \mapsto x_g W(x_1, \dots, x_d)$. This is a product of elementary handle slides $x_g \mapsto x_g x_i^{\pm 1}$ ($i \neq g$), each of which is realized by an **orientation-preserving** diffeomorphism of the $3$-dimensional handlebody $H_g$, hence restricts to an orientation-preserving diffeomorphism $\psi \in \mathrm{Mod}^+(\Sigma_g)$ of $\Sigma_g = \partial H_g$. Because $\psi$ acts as $+1$ on $H_2(\Sigma_g; \mathbb{Z})$, the induced automorphism $\Phi \in \mathrm{Aut}_{\mathbb{Q}}(X)$ preserves $\omega_G$ ($\Phi^* \omega_G = \omega_G$) and maps $P$ onto $P_w$, restricting to a $\mathbb{Q}$-rational symplectomorphism $(U_1, \omega_G) \xrightarrow{\sim} (U_w, \omega_G)$, which base-changes to $R$.
   - Conversely, any symplectomorphism $(U_w \otimes R, \omega_G) \xrightarrow{\sim} (U_1 \otimes R, \omega_G)$ is in particular an isomorphism of $R$-schemes $U_w \otimes R \cong_R U_1 \otimes R$, which implies $w \in \mathcal{W}$ by Theorem 2.

2. If $w \in \mathcal{W}$, then $V_w \cong_{\mathbb{Q}} V_1$, whose cotangent lift is a canonical exact symplectomorphism $(T^* V_w, \omega_{\mathrm{can}}) \xrightarrow{\sim} (T^* V_1, \omega_{\mathrm{can}})$ over $\mathbb{Q}$, hence over $R$. Conversely, by Theorem 2 it suffices to show that an algebraic isomorphism $F : (T^* V_w)_{\mathbb{C}} \xrightarrow{\sim} (T^* V_1)_{\mathbb{C}}$ implies $(U_w)_{\mathbb{C}} \cong (U_1)_{\mathbb{C}}$. The composite projection
   $$
   \pi_w : T^* V_w \longrightarrow V_w \longrightarrow U_w
   $$
   is a Zariski-locally trivial $\mathbb{A}^{2m - 1 + \dim V_w}$-bundle over $U_w$. Since $\bar\kappa((U_w)_{\mathbb{C}}) \ge 0$ and $\bar\kappa((U_1)_{\mathbb{C}}) \ge 0$ (via the log-CY compactification of $X_{\mathbb{C}}$), the Iitaka logarithmic Kodaira dimension cancellation argument applies verbatim: if $\pi_1 \circ F$ were non-constant on some fibre of $\pi_w$, restricting $\pi_1 \circ F$ to $T \times \mathbb{A}^1$ for a smooth locally closed transversal $T$ of dimension $\dim U_1 - 1$ would yield a dominant morphism $T \times \mathbb{A}^1 \to (U_1)_{\mathbb{C}}$ of equidimensional varieties, forcing $\bar\kappa((U_1)_{\mathbb{C}}) \le \bar\kappa(T) + \bar\kappa(\mathbb{A}^1) = -\infty$, a contradiction. Thus $F$ descends to an isomorphism $(U_w)_{\mathbb{C}} \xrightarrow{\sim} (U_1)_{\mathbb{C}}$, whence $w \in \mathcal{W}$. $\blacksquare$

---

## 4. Characteristic $p$ and the Frobenius-Orbit Obstruction Theorem

A natural question is whether affine variety isomorphism remains undecidable over **every** field $k$ of **any** characteristic, including $\overline{\mathbb{F}}_p$ and finite fields $\mathbb{F}_q$.

First, note that for **noncommutative** finitely presented associative $R$-algebras, base-immunity holds in **all** characteristics unconditionally: by Adyan–Rabin, a word $w$ in $Q$ computably produces a finitely presented group $G_w$ with $G_w = \{1\} \iff w \in \mathcal{W}$, and for *every* nonzero commutative ring $R$ (any characteristic), $R[G_w] \cong_R R \iff G_w = \{1\}$ (since base-changing to a residue field $k = R/\mathfrak{m}$ gives $\dim_k k[G_w] = |G_w|$).

For **commutative** finitely generated $k$-algebras (affine varieties) over $\overline{\mathbb{F}}_p$, however, there is a **sharp structural obstruction** that kills *every* point-orbit encoding via a finitely generated discrete automorphism group.

### Theorem 9 (The Frobenius-Orbit Collapse Theorem over $\overline{\mathbb{F}}_p$ — UNCONDITIONAL)

Let $X$ be a scheme of finite type over $\overline{\mathbb{F}}_p$, and let $\Gamma \le \mathrm{Aut}_{\overline{\mathbb{F}}_p}(X)$ be any finitely generated subgroup.
1. **(Finite-field descent):** There exist a finite subfield $\mathbb{F}_q \subset \overline{\mathbb{F}}_p$ and a finite-type $\mathbb{F}_q$-model $X_0$ of $X$ such that $\Gamma \le \mathrm{Aut}_{\mathbb{F}_q}(X_0)$.
2. **(Finiteness of all point-set orbits):** For every finite subset (or finite tuple) $P \subset X(\overline{\mathbb{F}}_p)$, the orbit $\Gamma \cdot P$ is **finite**.
3. **(Decidability of point-pinching and point-removal over $\overline{\mathbb{F}}_p$):** Given explicit equations for $X$ and a finite generating set of $\Gamma = \mathrm{Aut}_{\overline{\mathbb{F}}_p}(X)$ over $\overline{\mathbb{F}}_p$, the $\mathrm{Aut}_{\overline{\mathbb{F}}_p}(X)$-orbit problem for finite subsets $P, P' \subset X(\overline{\mathbb{F}}_p)$ is **decidable**. In particular, when $X$ is a normal affine variety over $\overline{\mathbb{F}}_p$ with finitely generated $\mathrm{Aut}_{\overline{\mathbb{F}}_p}(X)$, isomorphism of pinched affine varieties $Y_P \cong Y_{P'}$ and point-removed quasi-affine varieties $U_P \cong U_{P'}$ is **decidable**.

#### Proof

1. Since $X$ is of finite type over $\overline{\mathbb{F}}_p$, its defining equations (on a finite affine open cover with gluing data) and the explicit formulas for a finite symmetric generating set $S = \{\gamma_1^{\pm 1}, \dots, \gamma_r^{\pm 1}\}$ of $\Gamma$ involve only finitely many elements of $\overline{\mathbb{F}}_p$. All of these lie in a single finite subfield $\mathbb{F}_q \subset \overline{\mathbb{F}}_p$, yielding a finite-type $\mathbb{F}_q$-model $X_0$ with $X \cong X_0 \otimes_{\mathbb{F}_q} \overline{\mathbb{F}}_p$ and $S \subset \mathrm{Aut}_{\mathbb{F}_q}(X_0)$, hence $\Gamma \le \mathrm{Aut}_{\mathbb{F}_q}(X_0)$.
2. Given any finite subset $P \subset X(\overline{\mathbb{F}}_p)$, the coordinates of the points of $P$ lie in some finite extension $\mathbb{F}_{q^d} \supseteq \mathbb{F}_q$. Because every $\gamma \in \Gamma$ is defined over $\mathbb{F}_q \subseteq \mathbb{F}_{q^d}$, $\gamma$ preserves the set $X_0(\mathbb{F}_{q^d})$. Since $X_0$ is of finite type over $\mathbb{F}_q$, the set $X_0(\mathbb{F}_{q^d})$ is **finite**. Therefore $\Gamma \cdot P$ is contained in the finite set of subsets of $X_0(\mathbb{F}_{q^d})$ of cardinality $|P|$, so $|\Gamma \cdot P| < \infty$.
3. Starting from $P$, perform breadth-first search by applying the finite generating set $S$ until no new subsets appear. By (2), this search terminates with the complete finite orbit $\Gamma \cdot P$, and we simply check whether $P' \in \Gamma \cdot P$. The pinching and point-removal lemmas (normalisation + conductor preservation, and Hartogs' lemma on a normal variety of dimension $\ge 2$) hold over any field, reducing $Y_P \cong Y_{P'}$ and $U_P \cong U_{P'}$ to $P' \in \mathrm{Aut}_{\overline{\mathbb{F}}_p}(X) \cdot P$. $\blacksquare$

> **Remark (Double Obstruction in Characteristic $p$).** Even before applying Theorem 9, the character-variety construction of Section 3 fails over $\overline{\mathbb{F}}_p$ for a second independent reason: $\mathrm{SL}_2(\overline{\mathbb{F}}_p) = \bigcup_{n \ge 1} \mathrm{SL}_2(\mathbb{F}_{p^n})$ is **locally finite**, so no free group $F_2$ embeds in $\mathrm{SL}_2(\overline{\mathbb{F}}_p)$. Theorem 9 shows that this is not merely a quirk of $\mathrm{SL}_2$: **no** fixed variety $X$ over $\overline{\mathbb{F}}_p$ with finitely generated $\mathrm{Aut}_{\overline{\mathbb{F}}_p}(X)$ can encode an undecidable problem via point-pinching or point-removal. Any undecidability proof for affine variety isomorphism over $\overline{\mathbb{F}}_p$ must therefore either vary the global birational/algebraic geometry of $X_w$ itself, or exploit a non-finitely-generated / positive-dimensional automorphism group.

---

## 5. Dual Obstruction Analysis for Open Problem 6 (Smooth Projective Isomorphism)

For smooth projective varieties $X, Y$ over $\overline{\mathbb{Q}}$ or $\mathbb{C}$, the isomorphism functor decomposes as a countable disjoint union of finite-type schemes indexed by the Hilbert polynomial of the graph $\Gamma_\phi \subset X \times Y$:
$$
\underline{\mathrm{Isom}}_k(X, Y) = \bigsqcup_{P \in \mathbb{Q}[t]} \underline{\mathrm{Isom}}^P_k(X, Y).
$$
Combining Theorems 1, 2, and 3 with the Grunewald–Segal decision procedure for arithmetic groups isolates the **exact two walls** separating smooth projective isomorphism over $\overline{\mathbb{Q}}$ from the affine case:

1. **The Finite-Type Wall (Theorem 3):** Whenever $X$ admits an intrinsic ample class (curves, canonically polarized varieties, Fano varieties, or any polarized projective scheme), $\underline{\mathrm{Isom}}_k(X, Y)$ is effectively of finite type and collapses to **decidable** over $\overline{\mathbb{Q}}$ and $\mathbb{C}$. Thus any undecidable smooth projective family over $\overline{\mathbb{Q}}$ must have Kodaira dimension $\kappa(X) \in \{0, 1, \dots, \dim X - 1\}$ (or non-minimal / blown-up varieties) with **infinite** discrete quotient $\mathrm{Aut}(X)/\mathrm{Aut}^0(X)$.
2. **The Arithmetic-Group Wall:** Even when $\mathrm{Aut}(X)/\mathrm{Aut}^0(X)$ is infinite—as for abelian varieties $E^g$ (where $\mathrm{Aut}_{\mathrm{grp}}(E^g) = \mathrm{GL}_g(\mathbb{Z})$) or K3 surfaces (where $\mathrm{Aut}(X)$ is commensurable with an arithmetic group in $\mathrm{O}(\mathrm{NS}(X))$)—the orbit problem for an arithmetic group acting rationally on a linear representation or on $E^g(\mathbb{Q})$ is **decidable** (Grunewald–Segal 1980; Smith Normal Form for $E^g(\mathbb{Q})$).

Consequently, any undecidability proof for smooth projective variety isomorphism over $\overline{\mathbb{Q}}$ via a fixed ambient variety $X$ must use a smooth projective variety $X$ over $\overline{\mathbb{Q}}$ whose discrete automorphism group $\mathrm{Aut}(X)/\mathrm{Aut}^0(X)$ is both **infinite** and **non-arithmetic** (such as the Lesieutre / Dinh–Oguiso smooth projective varieties with non-finitely-generated $\mathrm{Aut}(X)$, or higher-dimensional birational/automorphism groups of Calabi–Yau manifolds).

---

## 6. Kill Log (Audited and Rejected Approaches)

1. **Compactifying $Y_w$ into a singular projective variety $\overline{Y}_w$ by pinching $P_w \subset X \subset \overline{X}$.**
   *Reason killed:* Elements of $\mathrm{Out}(\pi_1 \Sigma_g)$ act on the affine character variety $X$ by polynomial automorphisms of unbounded degree; on any fixed projective compactification $\overline{X}$, they are birational maps rather than regular automorphisms, so $\mathrm{Aut}(\overline{X})$ fails to witness the $w \in \mathcal{W}$ equivalences.
2. **Encoding Mihailova's subgroup membership problem into smooth projective isomorphism via $\mathrm{Aut}(E^g) = \mathrm{GL}_g(\mathbb{Z})$ and blow-ups of $E^g$.**
   *Reason killed:* Although $\mathrm{GL}_4(\mathbb{Z})$ contains Mihailova's subgroup $H$, the full group $\mathrm{GL}_g(\mathbb{Z})$ is arithmetic; its orbit problem on $E^g(\mathbb{Q})$ reduces to Smith Normal Form (decidable), and stabilizers of finite point-sets remain arithmetic (decidable by Grunewald–Segal).
3. **Transferring the character-variety proof of affine variety isomorphism to $\overline{\mathbb{F}}_p$.**
   *Reason killed:* Blocked by both the local finiteness of $\mathrm{SL}_2(\overline{\mathbb{F}}_p)$ (no $F_2$ subgroup) and Theorem 9 (Frobenius-Orbit Collapse: every finitely generated $\Gamma \le \mathrm{Aut}_{\overline{\mathbb{F}}_p}(X)$ has only finite orbits on $X(\overline{\mathbb{F}}_p)$).
4. **Conjecturing base-immune undecidability for $1$-connected rational homotopy equivalence (finite-dimensional CDGA quasi-isomorphism) over $\mathbb{C}$.**
   *Reason killed:* False—disproved unconditionally by Theorem 4, which shows that $(N+1)$-truncation of the Sullivan minimal model reduces complex rational homotopy equivalence to a finite-type $\mathbb{Q}$-scheme, collapsing it to decidable over $\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}$.
5. **Claiming $\mathcal{D}(V_w) \cong \mathcal{D}(V_1) \iff V_w \cong V_1$ for rings of algebraic differential operators.**
   *Reason killed:* False in general even for smooth affine curves (Cannings–Holland / Berest–Wilson); isomorphism of $\mathcal{D}(X)$ does not imply isomorphism of $X$ without additional rigidity hypotheses.

---

## 7. Next Directions Unlocked

1. **Affine Variety Isomorphism over $\overline{\mathbb{F}}_p$ via Varying Global Geometry:** Theorem 9 rules out fixed-ambient point-pinching over $\overline{\mathbb{F}}_p$, focusing attention on whether a family of *globally varying* affine $\mathbb{F}_p$-varieties (or an infinitely generated / positive-dimensional automorphism group in char $p$) can achieve undecidability over $\overline{\mathbb{F}}_p$, or whether affine variety isomorphism over $\overline{\mathbb{F}}_p$ is genuinely different from characteristic $0$.
2. **Smooth Projective Isomorphism via Non-Arithmetic $\mathrm{Aut}(X)$:** Attacking Open Problem 6 by testing whether Lesieutre-type or Dinh–Oguiso smooth projective varieties (which breach both the Finite-Type Wall and the Arithmetic-Group Wall) support a computable point-orbit encoding of a $\Sigma^0_1$-complete word problem over $\overline{\mathbb{Q}}$.
3. **Non-Reduced and Singular Projective Derived Equivalence:** Theorem 6 settles derived equivalence for all reduced affine varieties over char-$0$ fields; extending the dichotomy to **projective** derived equivalence (where Fourier–Mukai partners of abelian varieties and K3 surfaces are finite in number—suggesting a finite-type collapse modulo the arithmetic-group wall!) is a direct next target.
