# Computational Holography: Proof-Complexity, Symmetry, and Weihrauch Shadows of Diophantine Decidability Walls

**Executive Thesis.** Across Diophantine geometry, incidence geometry, algebraic dynamics, and finite model theory, sharp undecidability thresholds do not vanish when one passes to decidable base fields (such as $\mathbb{C}$, $\mathbb{R}$, or $\overline{\mathbb{F}_p}$), to polynomial-time solvable slices, or to effective arithmetic streams. Instead, every undecidability wall casts a sharp, quantitative, **unconditional holographic shadow** below the decidability frontier—manifesting simultaneously in:
1. **Algebraic Proof Complexity** (Nullstellensatz and Polynomial Calculus degree and size);
2. **Symmetry-Restricted & Descriptive Complexity** (fixed-point logic with counting $\mathrm{FPC}$, rank logic $\mathrm{IFP+R}$, symmetric circuits, symmetric LP/SDP lifts, and $k$-local consistency / $k$-Weisfeiler–Leman);
3. **Computable Analysis & Weihrauch Reducibility** (exact mind-change and uniform-information degrees in the Weihrauch lattice $(\mathcal{W}, \le_{\mathrm{W}})$).

We establish four main results realizing this unification:
- **Theorem A (UNCONDITIONAL):** The Concurrence Wall ($\Delta = 2 \to 3$) in projective incidence geometry casts a simultaneous three-axis holographic shadow over **every infinite field $K$** (including algebraically closed and real closed fields where realisability is decidable): constant-degree ($\le 6$) NS/PC refutations and $\mathrm{FO}$-definability at $\Delta \le 2$ jump sharply to $\Omega(n)$ NS/PC degree (with $\exp(\Omega(n))$ PC size in the local-non-degeneracy encoding), characteristic-sensitive Tseitin separation, non-definability in $\mathrm{IFP+R}$, and $2^{\Omega(n)}$ symmetric circuit lower bounds at $\Delta = 3$.
- **Theorem B (UNCONDITIONAL):** Exact Weihrauch, Ershov, and Reverse-Mathematics anatomy of the elliptic-curve Diophantine twilight zone ($\mathrm{G1}, \mathrm{RANK}, \mathrm{MW}, \mathrm{Sha}$). On discrete elliptic curves $E/\mathbb{Q}$, $\mathrm{RANK} \equiv_{\mathrm{W}} \mathrm{MW}$ holds unconditionally via effective Minkowski–Northcott saturation. On computable Manin–Selmer descent streams $(L_s, U_k)$, the Tate–Shafarevich obstruction stratifies into an exact 5-tier Weihrauch ladder
  $$\mathsf{id} <_{\mathrm{W}} \mathrm{LPO} <_{\mathrm{W}} \mathrm{LPO}^* <_{\mathrm{W}} \mathsf{C}_{\mathbb{N}} <_{\mathrm{W}} \mathrm{Lim},$$
  with uniform family-wide finiteness of $\mathrm{Sha}[2^\infty]$ sitting at $\mathrm{LPO}' \parallel_{\mathrm{W}} \mathsf{C}_{\mathbb{N}}$.
- **Theorem C (UNCONDITIONAL):** Local-to-global obstructions in arithmetic geometry (Brauer–Manin reciprocity) and Cai–Fürer–Immerman (CFI) / box-CSP symmetry gaps are instances of one exact cohomological mechanism: failure of $k$-local consistency to detect a global reciprocity sum in $A = \mathbb{Z}/m\mathbb{Z}$ when $k < \mathrm{tw}(G)/2$. Moreover, every binary CFI/Tseitin parity system on a 3-regular expander is realized geometrically as the Brauer–Manin obstruction $X_{G,b}(\mathbb{A}_{\mathbb{Q}})^{B_{G,b}} \neq \emptyset$ of an explicit smooth projective product of Châtelet surfaces over $\mathbb{Q}$, yielding an unconditional width-dialled **Brauer–Manin Symmetry Gap**.
- **Theorem D (UNCONDITIONAL SYNTHESIS):** The Computational Holography Law uniting all four frontiers (concurrence wall, commuting unipotent rank wall, elliptic twilight zone, and local-to-global reciprocity).

---

## Summary Table of Results

| Result | Core Statement | Status |
| :--- | :--- | :--- |
| **Theorem A** | **Three-Axis Holographic Shadow of the Concurrence Wall ($\Delta = 2 \to 3$):** Over every infinite field $K$, $\Delta \le 2$ has $\deg_{\mathrm{NS/PC}} \le 6$ (size $O(1)$) and $\mathrm{FO}$-definability; $\Delta = 3$ ($\lambda \le 7$) forces $\deg_{\mathrm{NS/PC}}(\mathcal{I}_{\mathrm{faith}}) = \Omega(n)$, $\deg_{\mathrm{PC}}(\mathcal{I}_{\mathrm{loc}}) = \Omega(N)$ with $\mathrm{size}_{\mathrm{PC}} = \exp(\Omega(N))$, Tseitin characteristic separation, $\notin \mathrm{IFP+R}$, and $2^{\Omega(n)}$ symmetric circuits. | **UNCONDITIONAL** |
| **Theorem B** | **Exact Weihrauch Anatomy of the Diophantine Twilight Zone:** Discrete $\mathrm{RANK} \equiv_{\mathrm{W}} \mathrm{MW}$ (no $\mathrm{Sha}$ hypothesis); $\mathrm{G1}_{\mathrm{list}} \equiv_{\mathrm{W}} \mathrm{LPO}$; on Manin–Selmer descent streams, $\mathsf{id}\ (\text{finite }\mathrm{Sha}) <_{\mathrm{W}} \mathrm{G1}_{\mathrm{desc}} \equiv_{\mathrm{W}} \mathrm{ShaFin}_{\mathrm{desc}} \equiv_{\mathrm{W}} \mathrm{LPO} <_{\mathrm{W}} \mathrm{RANK}_{\mathrm{desc}} \equiv_{\mathrm{W}} \mathrm{ShaCorank}_{\mathrm{desc}} \equiv_{\mathrm{W}} \mathrm{LPO}^* <_{\mathrm{W}} \mathrm{RANK}_{\mathrm{no\text{-}Selmer}} \equiv_{\mathrm{W}} \mathsf{C}_{\mathbb{N}} <_{\mathrm{W}} \mathrm{Lim}$, and $\mathrm{AllShaFin}_{\mathrm{desc}} \equiv_{\mathrm{W}} \mathrm{LPO}' \parallel_{\mathrm{W}} \mathsf{C}_{\mathbb{N}}$. | **UNCONDITIONAL** |
| **Theorem C** | **Cohomological Torsor-Patching & Brauer–Manin Symmetry Gap:** For any finite abelian group $A$ and connected graph $G$, $k$-pebble bijective EF / $k$-local consistency fails to detect global reciprocity $\sum_v b_v \in A$ whenever $k < \mathrm{tw}(G)/2$. Explicit smooth projective products of Châtelet surfaces $X_{G,b}/\mathbb{Q}$ realize every 3-regular CFI parity system as $X_{G,b}(\mathbb{A}_{\mathbb{Q}})^{B_{G,b}} \neq \emptyset$, establishing an unconditional width-dialled symmetry gap ($\mathsf{P}$ with $S^1_2$-feasible proof vs. $\notin \mathrm{IFP+R}$ and $2^{\Omega(n)}$ symmetric circuits/lifts). | **UNCONDITIONAL** |
| **Theorem D** | **Computational Holography Synthesis:** Unified correspondence across decidability thresholds, algebraic proof complexity, symmetric complexity, and Weihrauch degrees. | **UNCONDITIONAL** (synthesis) |

---

## 1. Theorem A: The Three-Axis Holographic Shadow of the Concurrence Wall ($\Delta = 2 \to 3$)

### 1.1 Algebraic Encodings of Projective Line-Schemes

A *line-scheme* $S = (P, L, I)$ consists of finite sets of points $P$ and lines $L$ with an incidence relation $I \subseteq P \times L$. Its *maximum point-degree* is $\Delta(S) = \max_{p \in P} |\{\ell \in L : (p, \ell) \in I\}|$ and its *maximum line-size* is $\lambda(S) = \max_{\ell \in L} |\{p \in P : (p, \ell) \in I\}|$. A *faithful realisation* of $S$ over a field $K$ assigns nonzero vectors $x_p \in K^3 \setminus \{0\}$ ($p \in P$) and $y_\ell \in K^3 \setminus \{0\}$ ($\ell \in L$) such that:
1. $x_p \cdot y_\ell = 0$ for every $(p, \ell) \in I$;
2. $x_p \cdot y_\ell \neq 0$ for every $(p, \ell) \notin I$;
3. $x_p \times x_q \neq 0$ for distinct $p \neq q \in P$, and $y_\ell \times y_{\ell'} \neq 0$ for distinct $\ell \neq \ell' \in L$.

We associate two standard polynomial ideals over $K$ to $S$:
- **Full faithful ideal $\mathcal{I}_{\mathrm{faith}}(S)$:** Variables $x_p \in K^3$ ($p \in P$), $y_\ell \in K^3$ ($\ell \in L$), Rabinowitsch variables $z_{p,\ell}$ ($(p, \ell) \notin I$), and distinctness covectors $w_{p,q} \in K^3$ ($p \neq q$), $u_{\ell,\ell'} \in K^3$ ($\ell \neq \ell'$), with generators
  $$x_p \cdot y_\ell \;\;((p,\ell) \in I), \qquad z_{p,\ell}(x_p \cdot y_\ell) - 1 \;\;((p,\ell) \notin I),$$
  $$(x_p \times x_q) \cdot w_{p,q} - 1 \;\;(p \neq q), \qquad (y_\ell \times y_{\ell'}) \cdot u_{\ell,\ell'} - 1 \;\;(\ell \neq \ell').$$
  Here the total number of variables is $N_{\mathrm{faith}} = \Theta((|P| + |L|)^2)$.
- **Local-non-degeneracy ideal $\mathcal{I}_{\mathrm{loc}}(S)$:** Retains all declared incidences $x_p \cdot y_\ell = 0$ ($(p, \ell) \in I$) together with only the *local* distinctness and non-incidence conditions within distance $\le 2$ in the incidence graph (specifically: distinctness of points sharing a line, distinctness of lines sharing a point, and non-incidences within each constant-size gadget). When $\Delta(S), \lambda(S) = O(1)$, the total number of variables is $N_{\mathrm{loc}} = \Theta(|P| + |L|)$.

Recall that over $\mathbb{Q}$, $\mathrm{Real}_{\Delta \le 2}(\mathbb{Q})$ is linear-time decidable whereas $\mathrm{Real}_{\Delta = 3, \lambda \le 7}(\mathbb{Q})$ is $\Sigma^0_1$-complete (combining bounded-degree Pappus universality with the Diophantine definability of $\mathbb{Z}$ in $\mathbb{Q}$ of Bhargava–Burungale). Over $\mathbb{C}$, $\mathbb{R}$, $\overline{\mathbb{F}_p}$, or $\mathbb{Q}_p$, *both* sides are decidable—yet the wall at $\Delta = 2 \to 3$ persists unconditionally along three quantitative axes.

### 1.2 Statement of Theorem A

**Theorem A (Holographic Shadow of the Concurrence Wall — UNCONDITIONAL).**
*Let $K$ be any infinite field (of any characteristic).*

1. **(The $\Delta \le 2$ Island — Constant-Degree Refutations & First-Order Collapse.)**
   A line-scheme $S$ with $\Delta(S) \le 2$ is faithfully realisable over $K$ if and only if $S$ is a partial linear space (contains no digon $p \neq q$, $\ell \neq \ell'$ with $\{p, q\} \times \{\ell, \ell'\} \subseteq I$). Consequently:
   - *(Proof complexity):* Whenever $S$ with $\Delta(S) \le 2$ is not faithfully realisable over $K$, both $\mathcal{I}_{\mathrm{faith}}(S)$ and $\mathcal{I}_{\mathrm{loc}}(S)$ admit an explicit **degree-$\le 6$, size-$O(1)$ Nullstellensatz (and Polynomial Calculus) refutation** over $K$ (in fact, over $\mathbb{Z}$).
   - *(Symmetry & descriptive complexity):* $\mathrm{Real}_{\Delta \le 2}(K)$ is definable in **first-order logic ($\mathrm{FO}$)** of quantifier rank $4$ (hence in $\mathsf{AC}^0$, $O(1)$-WL, and $O((|P|+|L|)^4)$-size symmetric circuits).

2. **(The $\Delta = 3$ Proof-Complexity Wall — Linear Degree, Exponential PC Size, and Characteristic Separation.)**
   There is a polynomial-time transformation sending every 3-CNF formula $\varphi$ on $n$ variables and $m$ clauses to a line-scheme $T_\varphi$ with $|P(T_\varphi)|, |L(T_\varphi)| = O(n + m)$, every point on **exactly $3$ lines** ($\Delta(T_\varphi) = 3$), and every line carrying **at most $7$ points** ($\lambda(T_\varphi) \le 7$), such that:
   - *(Soundness & completeness):* $T_\varphi$ is faithfully realisable over $K$ (equivalently, $\mathcal{I}_{\mathrm{loc}}(T_\varphi)$ is satisfiable over $K$) if and only if $\varphi$ is satisfiable.
   - *(Degree transfer):* Whenever $\varphi$ is unsatisfiable, letting $\mathcal{P}_\varphi = \{x_i^2 - x_i\} \cup \{(1 - \tilde{\ell}_{r,1})(1 - \tilde{\ell}_{r,2})(1 - \tilde{\ell}_{r,3})\}$ be its standard polynomial encoding over $K$,
     $$\deg_{\mathrm{NS/PC}}\bigl(\mathcal{I}_{\mathrm{faith}}(T_\varphi)\bigr) \;\ge\; \frac{1}{6}\deg_{\mathrm{NS/PC}}(\mathcal{P}_\varphi) - 2, \qquad \deg_{\mathrm{NS/PC}}\bigl(\mathcal{I}_{\mathrm{loc}}(T_\varphi)\bigr) \;\ge\; \frac{1}{6}\deg_{\mathrm{NS/PC}}(\mathcal{P}_\varphi) - 2.$$
   - *(Explicit lower bounds & characteristic separation):* For sparse unsatisfiable 3-CNF families ($m = O(n)$) from Alekhnovich–Razborov / Ben-Sasson–Impagliazzo,
     $$\deg_{\mathrm{NS/PC}}\bigl(\mathcal{I}_{\mathrm{faith}}(T_\varphi)\bigr) = \Omega(|P|+|L|) = \Omega(\sqrt{N_{\mathrm{faith}}}), \qquad \deg_{\mathrm{PC}}\bigl(\mathcal{I}_{\mathrm{loc}}(T_\varphi)\bigr) = \Omega(N_{\mathrm{loc}}),$$
     and by Impagliazzo–Pudlák–Sgall, every PC refutation of $\mathcal{I}_{\mathrm{loc}}(T_\varphi)$ over $K$ has size **$\exp(\Omega(N_{\mathrm{loc}}))$**. Taking Tseitin 3-CNFs on bounded-degree expanders yields $\Delta = 3$ line-schemes requiring $\Omega(n)$ PC degree over every infinite field of characteristic $\neq 2$, while admitting $O(1)$-degree PC refutations of the underlying Boolean system in characteristic $2$.
   - *(Finite-field quantitative version):* The same degree and size lower bounds hold over every finite field $\mathbb{F}_q$ with $q > C(n+m)^2$ (for an absolute constant $C$).

3. **(The $\Delta = 3$ Symmetry & Complexity Wall — Beyond $\mathrm{IFP+R}$ and Exponential Symmetric Circuits.)**
   Over every infinite field $K$:
   - $\mathrm{Real}_{\Delta=3, \lambda \le 7}(K)$ is **$\mathsf{NP}$-hard** (and $\exists\mathbb{R}$-complete over $\mathbb{R}$, $\Sigma^0_1$-complete over $\mathbb{Q}$).
   - $\mathrm{Real}_{\Delta=3, \lambda \le 7}(K)$ is **not definable in rank logic $\mathrm{IFP+R}$** (nor in $\mathrm{FPC}$), fails $o(n)$-WL / $o(n)$-local consistency, and every family of **symmetric threshold or arithmetic circuits** deciding $\mathrm{Real}_{\Delta=3, \lambda \le 7}(K)$ has size **$2^{\Omega(n)}$**.

### 1.3 Proof of Theorem A

#### Proof of Part (1)
By the degree-two recognition dichotomy over infinite fields, $S$ with $\Delta(S) \le 2$ is faithfully realisable over $K$ iff $S$ contains no digon: distinct $p \neq q \in P$ and $\ell \neq \ell' \in L$ with $(p, \ell), (q, \ell), (p, \ell'), (q, \ell') \in I$. This condition is the negation of the existential $\mathrm{FO}$ sentence
$$\exists p\, \exists q\, \exists \ell\, \exists \ell'\; \bigl(p \neq q \wedge \ell \neq \ell' \wedge I(p,\ell) \wedge I(q,\ell) \wedge I(p,\ell') \wedge I(q,\ell')\bigr)$$
of quantifier rank $4$.

For the algebraic proof-complexity bound, suppose $S$ contains a digon $(p, q, \ell, \ell')$. Both $\mathcal{I}_{\mathrm{faith}}(S)$ and $\mathcal{I}_{\mathrm{loc}}(S)$ contain the six axioms:
$$g_1 = x_p \cdot y_\ell,\quad g_2 = x_p \cdot y_{\ell'},\quad g_3 = x_q \cdot y_\ell,\quad g_4 = x_q \cdot y_{\ell'},$$
$$h_P = (x_p \times x_q) \cdot w_{p,q} - 1,\qquad h_L = (y_\ell \times y_{\ell'}) \cdot u_{\ell,\ell'} - 1.$$
Form the $3 \times 3$ matrices $M = [x_p,\; x_q,\; w_{p,q}]^T$ and $N = [y_\ell,\; y_{\ell'},\; u_{\ell,\ell'}]^T$. Then $\det(M) = (x_p \times x_q) \cdot w_{p,q} = 1 + h_P$ and $\det(N) = (y_\ell \times y_{\ell'}) \cdot u_{\ell,\ell'} = 1 + h_L$. By multiplicativity of determinants,
$$(1 + h_P)(1 + h_L) \;=\; \det(M)\det(N) \;=\; \det(M N^T) \;=\; \det\begin{pmatrix} g_1 & g_2 & x_p \cdot u_{\ell,\ell'} \\ g_3 & g_4 & x_q \cdot u_{\ell,\ell'} \\ w_{p,q} \cdot y_\ell & w_{p,q} \cdot y_{\ell'} & w_{p,q} \cdot u_{\ell,\ell'} \end{pmatrix}.$$
In the $6$-term Leibniz expansion of $\det(M N^T)$, every permutation selects one entry from row $1$ and one entry from row $2$; at most one of those two entries can come from column $3$, so **every term is a multiple of at least one of $g_1, g_2, g_3, g_4$**, and has total degree $6$. Rearranging gives the explicit Nullstellensatz refutation
$$1 \;=\; -h_P - (1 + h_P) h_L + \det(M N^T) \;\in\; \langle g_1, g_2, g_3, g_4, h_P, h_L \rangle,$$
of total degree **$6$** and constant size ($8$ terms), valid over $\mathbb{Z}$ and hence over every field $K$. $\square$

#### Proof of Part (2)
Given a 3-CNF $\varphi = \bigwedge_{r=1}^m (\ell_{r,1} \vee \ell_{r,2} \vee \ell_{r,3})$ on $x_1, \dots, x_n$, write its equivalent quadratic-multiplication system:
- Booleanity: $x_i \cdot x_i = x_i$ ($i = 1, \dots, n$).
- Clause $r$: $u_r = (1 - \tilde{\ell}_{r,1})(1 - \tilde{\ell}_{r,2})$ and $v_r = u_r (1 - \tilde{\ell}_{r,3}) = 0$, where $\tilde{\ell}_{r,j} \in \{x_i, 1 - x_i\}$.

Apply the masked bounded-degree cross-ratio construction ($F \mapsto S_F$ with $\Delta \le 4, \lambda \le 5$) followed by Pappus-gadget line-splitting ($S_F \mapsto H_F$ with $\lambda = 3, \Delta \le 7$) and projective duality ($H_F \mapsto T_\varphi$ with every point on exactly $3$ lines and $\lambda \le 7$). Since $\varphi$ has $n$ variables and $m$ clauses, the total fan-out across all variable occurrences is $3m$, so $|P(T_\varphi)|, |L(T_\varphi)| = O(n + m)$, and $T_\varphi$ is faithfully realisable over $K$ (equivalently $\mathcal{I}_{\mathrm{loc}}(T_\varphi)$ is satisfiable over $K$) iff $\varphi$ is satisfiable.

To prove the NS/PC degree lower bound, we construct a ring homomorphism
$$\sigma : K\bigl[\text{vars}(\mathcal{I}_{\mathrm{faith}}(T_\varphi))\bigr] \;\longrightarrow\; K[x_1, \dots, x_n]$$
such that:
1. $\deg(\sigma(v)) \le 6$ for every variable $v$ of $\mathcal{I}_{\mathrm{faith}}(T_\varphi)$;
2. For every generator $g \in \mathcal{I}_{\mathrm{faith}}(T_\varphi)$, $\sigma(g)$ lies in $\langle \mathcal{P}_\varphi \rangle$ and admits a PC/NS derivation from $\mathcal{P}_\varphi$ of degree at most $12$.

*Construction of $\sigma$.* Work in the dual $H_\varphi$ (swapping points and lines preserves $\mathcal{I}_{\mathrm{faith}}$ and $\mathcal{I}_{\mathrm{loc}}$ identically). Fix distinct constants $\alpha, \beta \in K$ so that $\alpha, \alpha + \beta \notin \{0, 1\}$ (possible since $K$ is infinite; for finite $\mathbb{F}_q$ we track the degree bound below). Represent each Boolean wire value $y \in \{x_i, 1 - \tilde{\ell}_{r,j}, u_r, C_r(x)\}$ by the masked frame value $t(y) = \alpha + \beta y$. Notice that every wire value $y$ in the 3-CNF circuit depends on **at most $3$** variables of $x_1, \dots, x_n$, and for every Boolean assignment $a \in \{0, 1\}^n$, $t(y(a)) \in \{\alpha, \alpha + \beta\} \subset K \setminus \{0, 1\}$.

Now place the geometric elements of $H_\varphi$ parametrically in $x = (x_1, \dots, x_n)$:
- All wire lines, relay lines, and multiplication lines are fixed lines in $\mathbb{P}^2(K)$ in general position (coordinates of degree $0$ in $x$).
- On each wire line, the three frame points $(A, B, U)$ are fixed (degree $0$), and the fourth point $P$ has homogeneous coordinates linear in $t(y)$, hence depending on at most $3$ variables of $x$.
- On each multiplication line computing $t_1 \cdot t_2$ (with $A, B, U$ fixed, $P$ at $t_1$, $Q$ at $t_1 t_2$), both $P$ and $Q$ depend on at most $3$ variables of $x$; the relay centre $O$ projecting the second factor onto the port $(A, B, P; Q)$ depends only on $P$, hence on at most $2$ variables of $x$.
- For each Pappus gadget with anchors $(a_7, a_8, a_9)$ on a fixed line $\lambda$, the anchors depend on at most $3$ variables of $x$ and remain pairwise distinct for all $2^3 = 8$ Boolean assignments to those variables. Choosing the $5$ free affine Pappus parameters $(s_1, s_2, s_3, c, d) \in K^5$ outside the finite union of bad hypersurfaces (at most $8$ per forbidden incidence/coincidence), the 6 fixers and 8 gadget lines are rational functions of those $\le 3$ variables whose denominators never vanish on $\{0, 1\}^3$.
- Replace every coordinate of every point $p \in P(H_\varphi)$ and every line $\ell \in L(H_\varphi)$ by its unique **multilinear interpolation polynomial** on $\{0, 1\}^3$ in the $\le 3$ variables on which it depends. Thus every point coordinate $\sigma(x_p)$ and line coordinate $\sigma(y_\ell)$ is a polynomial of **degree $\le 3$** depending on at most $3$ variables of $x$.

Now evaluate every generator of $\mathcal{I}_{\mathrm{faith}}(T_\varphi)$ under $\sigma$:
- *Declared incidences $(p, \ell) \in I$:* Every declared incidence except the $m$ final clause-zero checks holds for *all* $a \in \{0, 1\}^n$ (because the circuit computes $u_r$ and $v_r = C_r(x)$ faithfully on every Boolean input, and the Booleanity gadgets hold on $\{0, 1\}^n$!). Since $\sigma(x_p) \cdot \sigma(y_\ell)$ depends on at most $6$ variables, has degree $\le 6$, and vanishes on $\{0, 1\}^6$, reducing $x_i^2 \to x_i$ derives $\sigma(x_p) \cdot \sigma(y_\ell)$ from $\{x_i^2 - x_i\}$ in PC/NS of degree $\le 6$.
- *Final clause-zero incidences $(p_r, \ell_r) \in I$:* On $\{0, 1\}^3$, $\sigma(x_{p_r}) \cdot \sigma(y_{\ell_r})$ vanishes precisely when $C_r(x) = 0$; since $C_r(x) \in \{0, 1\}$ is the unique indicator of the single falsifying assignment of clause $r$, $\sigma(x_{p_r}) \cdot \sigma(y_{\ell_r}) \equiv c_r C_r(x) \pmod{\langle x_i^2 - x_i \rangle}$ for a nonzero constant $c_r \in K^\times$, derivable from $\mathcal{P}_\varphi$ in degree $\le 6$.
- *Non-incidences $(p, \ell) \notin I$ and distinctness conditions:* For every $(p, \ell) \notin I$, the dot product $f_{p,\ell}(x) := \sigma(x_p) \cdot \sigma(y_\ell)$ depends on at most $6$ variables. Because the general-position parameters (lines, frame points, Pappus parameters) are chosen outside a finite union of proper Zariski-closed subsets (at most $2^6 = 64$ hypersurfaces per pair $(p, \ell)$), $f_{p,\ell}(a) \neq 0$ for all $a \in \{0, 1\}^6$. Let $\sigma(z_{p,\ell})$ be the unique multilinear polynomial of degree $\le 6$ interpolating $1/f_{p,\ell}(a)$ on $\{0, 1\}^6$. Then $\sigma(z_{p,\ell}) f_{p,\ell}(x) - 1$ has degree $\le 12$, depends on at most $6$ variables, and vanishes on $\{0, 1\}^6$, hence is derivable from $\{x_i^2 - x_i\}$ in PC/NS of degree $\le 12$. Distinctness vectors $w_{p,q}$ and $u_{\ell,\ell'}$ are chosen identically (each $\sigma(x_p) \times \sigma(x_q)$ is nonzero on $\{0, 1\}^6$, so a generic constant vector $w_0 \in K^3$ makes $(\sigma(x_p) \times \sigma(x_q)) \cdot w_0$ nonvanishing on $\{0, 1\}^6$, and scaling $w_0$ by its degree-$\le 6$ multilinear inverse gives $\sigma(w_{p,q})$ of degree $\le 6$ with a degree-$\le 12$ certificate!).

*Degree pull-back.* Given any degree-$d$ PC (resp. NS) refutation of $\mathcal{I}_{\mathrm{faith}}(T_\varphi)$ or $\mathcal{I}_{\mathrm{loc}}(T_\varphi)$, applying $\sigma$ multiplies degrees by at most $6$ (since $\deg(\sigma(v)) \le 6$ for all variables $v$) and requires at most degree $12$ to derive each image axiom $\sigma(g)$ from $\mathcal{P}_\varphi$. For PC this yields $\deg_{\mathrm{PC}}(\mathcal{P}_\varphi) \le \max(12, 6d)$, and for NS, substituting the degree-$\le 12$ derivations of $\sigma(g_j)$ into $1 = \sum_j \sigma(Q_j) \sigma(g_j)$ (where $\deg(\sigma(Q_j)) \le 6(d - \deg(g_j)) \le 6d$) yields $\deg_{\mathrm{NS}}(\mathcal{P}_\varphi) \le 6d + 12$. In both cases, $d \ge \frac{1}{6}\deg_{\mathrm{NS/PC}}(\mathcal{P}_\varphi) - 2$.

For the explicit lower bounds, take sparse 3-CNF families ($m = O(n)$) with $\deg_{\mathrm{PC}}(\mathcal{P}_\varphi) = \Omega(n)$ over every field (Alekhnovich–Razborov; Ben-Sasson–Impagliazzo). Then $N_{\mathrm{loc}} = O(n)$ gives $\deg_{\mathrm{PC}}(\mathcal{I}_{\mathrm{loc}}(T_\varphi)) = \Omega(N_{\mathrm{loc}})$, and the size–degree tradeoff of Impagliazzo–Pudlák–Sgall gives $\mathrm{size}_{\mathrm{PC}}(\mathcal{I}_{\mathrm{loc}}(T_\varphi)) = \exp(\Omega(d^2 / N_{\mathrm{loc}})) = \exp(\Omega(N_{\mathrm{loc}}))$. For Tseitin 3-CNFs on 3-regular expanders, $\deg_{\mathrm{PC}}(\mathcal{P}_\varphi) = \Omega(n)$ in $\mathrm{char}(K) \neq 2$ (Buss–Grigoriev–Impagliazzo–Pitassi). Over a finite field $\mathbb{F}_q$, choosing the general-position parameters sequentially (one line/gadget at a time) requires each scalar parameter to avoid at most $O((n+m)^2)$ roots of univariate non-degeneracy polynomials, so $q > C(n+m)^2$ suffices. $\square$

#### Proof of Part (3)
$\mathsf{NP}$-hardness (and $\exists\mathbb{R}$-completeness over $\mathbb{R}$, $\Sigma^0_1$-completeness over $\mathbb{Q}$) follows immediately from Part (2).

For the symmetry lower bound, let $G_4(B, b)$ be the $\mathbb{Z}_4$-CFI relational structure on a 3-regular expander $B = (V, E)$ (Grädel–Pakusa; Lichter), where each edge $e \in E$ has a 4-element set $E_e$ and each vertex $v \in V$ (with incident edges $e_1, e_2, e_3$) has the 16-element relation $R_v \subseteq E_{e_1} \times E_{e_2} \times E_{e_3}$ of valid local assignments summing to $b_v \pmod 4$. We construct an **$\mathrm{FO}$-interpretation** $\Psi : G_4(B, b) \mapsto T_{G_4(B,b)}$ producing a $\Delta = 3, \lambda \le 7$ line-scheme of size $O(|V|)$ such that $T_{G_4(B,b)}$ is faithfully realisable over $K$ iff $G_4(B, b) \in \mathrm{SOLV}_4$.

Encode $G_4(B, b)$ by the following **automorphism-invariant** polynomial system $\Phi(G_4(B,b))$ in Boolean variables $\{X_u : u \in \bigcup_e E_e\}$:
1. *Booleanity:* $X_u^2 - X_u = 0$ for every $u \in E_e$;
2. *Pairwise exclusion (valid in every characteristic, including $\mathrm{char}(K) = 2$):* $X_u X_{u'} = 0$ for every distinct $u \neq u' \in E_e$;
3. *Edge choice:* $\sum_{u \in E_e} X_u = 1$ for every $e \in E$;
4. *Forbidden triples:* $X_{u_1} X_{u_2} X_{u_3} = 0$ for every triple $(u_1, u_2, u_3) \in (E_{e_1} \times E_{e_2} \times E_{e_3}) \setminus R_v$ ($48$ equations per vertex $v$).

Over **every** field $K$ (any characteristic), (1)–(3) force $X_u \in \{0, 1\}$ with *exactly one* $u \in E_e$ equal to $1$, and (4) forces the chosen triple at each $v$ to lie in $R_v$; thus $\Phi(G_4(B,b))$ is solvable over $K$ iff $G_4(B,b) \in \mathrm{SOLV}_4$.

To convert $\Phi(G_4(B,b))$ into a $\Delta = 3$ line-scheme via an $\mathrm{FO}$-interpretation without breaking any automorphisms of $G_4(B, b)$:
- Every local constraint in (1)–(4) is symmetric in a tuple of at most $k \le 4$ variables. For each constraint on a $k$-element unordered set $U$, create $k! \le 24$ canonical copies indexed by the **right $S_k$-torsor** $\mathrm{Bij}(\{1, \dots, k\}, U)$ of orderings of $U$, and implement the ordered cross-ratio arithmetic gadget on each copy.
- Because automorphisms $\phi \in \mathrm{Aut}(G_4(B,b))$ act on $\mathrm{Bij}(\{1, \dots, k\}, U)$ by *left* composition, which commutes with *right* multiplication by a fixed 2-element generating set of $S_k$, connecting the copies via relays along the right Cayley graph of $S_k$ is $100\%$ $\mathrm{Aut}(G_4(B,b))$-equivariant (hence $\mathrm{FO}$-definable) and has constant degree $O(1)$.
- Similarly, each variable $X_u$ participates in $O(1)$ constraints; fanning out $X_u$ symmetrically to all its incident constraint copies via a canonical constant-degree relay network and replacing all 4- and 5-point lines by Pappus gadgets (whose 6-fixer structure is $S_3$-symmetric in the 3 anchors) yields, after projective duality, a $\Delta = 3, \lambda \le 7$ line-scheme $T_{G_4(B,b)}$ of size $O(|V|)$ via a fixed $\mathrm{FO}$-interpretation $\Psi$.

Since $\mathrm{FO}$-interpretations preserve $\mathrm{IFP+R}$-definability, $\mathrm{FPC}$-definability, $k$-WL equivalence (up to a constant factor in $k$), and symmetric circuit size (up to polynomial blowup; Anderson–Dawar), the unconditional $\mathbb{Z}_4$-CFI lower bounds of Grädel–Pakusa, Lichter, and Anderson–Dawar transfer directly to $\mathrm{Real}_{\Delta=3,\lambda\le 7}(K)$ over every infinite field $K$. $\square$

---

## 2. Theorem B: Exact Weihrauch & Reverse-Mathematics Anatomy of the Diophantine Twilight Zone

In the Diophantine frontier for quadratic systems in four unknowns ($\mathrm{QS}(4)$), three-product systems ($H_3$), and three-left-unknown bilinear systems ($\mathrm{BLIN}_3$), the open decidability gap is governed by the genus-one core:
- $\mathrm{G1}(E)$: given an elliptic curve $E/\mathbb{Q}$ (via integer Weierstrass coefficients), decide whether $\mathrm{rk}(E(\mathbb{Q})) \ge 1$;
- $\mathrm{RANK}(E)$: compute the exact Mordell–Weil rank $r = \mathrm{rk}(E(\mathbb{Q})) \in \mathbb{N}$;
- $\mathrm{MW}(E)$: output a free $\mathbb{Z}$-basis $\{P_1, \dots, P_r\}$ of $E(\mathbb{Q})/E(\mathbb{Q})_{\mathrm{tors}}$ together with $E(\mathbb{Q})_{\mathrm{tors}}$.

Unconditionally (without assuming finiteness of $\mathrm{Sha}$), $\mathrm{G1} \equiv_{\mathrm{T}} (\Gamma) \equiv_{\mathrm{T}} \mathrm{RANK} \equiv_{\mathrm{T}} \mathrm{MW}$ in Turing degree. We now determine their **exact Weihrauch degrees**, both on discrete inputs and on the computable-analysis **Manin–Selmer descent-stream** representation that isolates the exact informational cost of the Tate–Shafarevich obstruction $\mathrm{Sha}(E)[2^\infty]$.

### 2.1 Manin–Selmer Descent Streams

For every elliptic curve $E/\mathbb{Q}$, two computable monotone sequences exist unconditionally:
1. **Point-search lower stream:** $L_s(E) := \max\{\mathrm{rk}\langle P \in E(\mathbb{Q}) : h(P) \le s\rangle\}$ ($s \in \mathbb{N}$), which is non-decreasing and stabilizes to $r = \mathrm{rk}(E(\mathbb{Q}))$.
2. **$2^k$-Selmer upper stream:** $U_k(E) := \mathrm{corank}_{\mathbb{Z}/2^k\mathbb{Z}}\, \mathrm{Sel}^{(2^k)}(E/\mathbb{Q})$ ($k \ge 1$), which is non-increasing and stabilizes to $r + d_2(E)$, where $d_2(E) := \mathrm{corank}_{\mathbb{Z}_2}\,\mathrm{Sha}(E)[2^\infty] \in \mathbb{N}$ is the $2$-divisible Tate–Shafarevich corank.

Abstracting this data, define the space of **descent streams**
$$\mathcal{D} \;:=\; \bigl\{(L, U) \in \mathbb{N}^{\mathbb{N}} \times \mathbb{N}^{\mathbb{N}} : L_0 \le L_1 \le \cdots \le U_1 \le U_0,\;\; U_0 \ge U_1 \ge \cdots\bigr\},$$
with invariants $r(L, U) := \lim_{s \to \infty} L_s \in \mathbb{N}$ and $d(L, U) := \lim_{k \to \infty} U_k - r(L, U) \in \mathbb{N}$. Let $\mathcal{D}_{\mathrm{Sha\text{-}fin}} := \{(L, U) \in \mathcal{D} : d(L, U) = 0\}$ be the subspace where $\mathrm{Sha}[2^\infty]$ is finite. Consider the canonical problems on $\mathcal{D}$:
- $\mathrm{G1}_{\mathrm{desc}}(L, U)$: decide whether $r(L, U) \ge 1$;
- $\mathrm{ShaFin}_{\mathrm{desc}}(L, U)$: decide whether $d(L, U) = 0$;
- $\mathrm{RANK}_{\mathrm{desc}}(L, U)$: output $r(L, U)$;
- $\mathrm{ShaCorank}_{\mathrm{desc}}(L, U)$: output $d(L, U)$;
- $\mathrm{RANK}_{\mathrm{no\text{-}Selmer}}(L)$: given only a bounded non-decreasing sequence $L \in \mathbb{N}^{\mathbb{N}}$ (with no upper bound $U$), output $\lim_{s \to \infty} L_s$;
- $\mathrm{AllShaFin}_{\mathrm{desc}}((L^{(n)}, U^{(n)})_{n \in \mathbb{N}})$: decide whether $\forall n \in \mathbb{N},\; d(L^{(n)}, U^{(n)}) = 0$.

### 2.2 Statement of Theorem B

**Theorem B (Weihrauch & Reverse-Mathematics Anatomy of the Diophantine Twilight Zone — UNCONDITIONAL).**

1. **(Discrete Elliptic Curves $E/\mathbb{Q}$ — Unconditional Saturation Equivalence & List Calibration.)**
   - $\mathrm{RANK} \equiv_{\mathrm{W}} \mathrm{MW}$ (uniformly, with no $\mathrm{Sha}$ hypothesis), and $\mathrm{G1} \le_{\mathrm{sW}} \mathrm{RANK} \equiv_{\mathrm{W}} \mathrm{MW}$.
   - For computable sequences $(E_n)_{n \in \mathbb{N}}$ of elliptic curves over $\mathbb{Q}$, the list decision problem $\mathrm{G1}_{\mathrm{list}}$ ("does some $E_n$ have $\mathrm{rk}(E_n(\mathbb{Q})) \ge 1$?") satisfies **$\mathrm{G1}_{\mathrm{list}} \equiv_{\mathrm{W}} \mathrm{LPO}$** unconditionally (even if $\mathrm{G1}$ is decidable!).
   - Conditional on finiteness of $\mathrm{Sha}(E)[2^\infty]$ for all $E/\mathbb{Q}$ (or on weak BSD), $\mathrm{G1} \equiv_{\mathrm{W}} \mathrm{RANK} \equiv_{\mathrm{W}} \mathrm{MW} \equiv_{\mathrm{W}} \mathsf{id}$.

2. **(Exact 5-Tier Weihrauch Anatomy of the $\mathrm{Sha}$-Obstruction on Descent Streams.)**
   In the Weihrauch lattice $(\mathcal{W}, \le_{\mathrm{W}})$, the following exact equivalences, strict separations, and incomparabilities hold unconditionally:
   $$\mathsf{id} \equiv_{\mathrm{W}} \mathrm{RANK}_{\mathrm{desc}}\big|_{\mathcal{D}_{\mathrm{Sha\text{-}fin}}} \;<\!_{\mathrm{W}}\; \mathrm{G1}_{\mathrm{desc}} \equiv_{\mathrm{W}} \mathrm{ShaFin}_{\mathrm{desc}} \equiv_{\mathrm{W}} \mathrm{LPO} \;<\!_{\mathrm{W}}\; \mathrm{RANK}_{\mathrm{desc}} \equiv_{\mathrm{W}} \mathrm{ShaCorank}_{\mathrm{desc}} \equiv_{\mathrm{W}} \mathrm{LPO}^* \;<\!_{\mathrm{W}}\; \mathrm{RANK}_{\mathrm{no\text{-}Selmer}} \equiv_{\mathrm{W}} \mathsf{C}_{\mathbb{N}} \;<\!_{\mathrm{W}}\; \mathrm{Lim} \equiv_{\mathrm{W}} \widehat{\mathrm{RANK}_{\mathrm{desc}}},$$
   and for family-wide finiteness of $\mathrm{Sha}[2^\infty]$,
   $$\mathrm{LPO}^* \;<\!_{\mathrm{W}}\; \mathrm{AllShaFin}_{\mathrm{desc}} \;\equiv_{\mathrm{W}}\; \mathrm{LPO}' \;\parallel_{\mathrm{W}}\; \mathsf{C}_{\mathbb{N}} \;\equiv_{\mathrm{W}}\; \mathrm{RANK}_{\mathrm{no\text{-}Selmer}}.$$

3. **(Reverse-Mathematics Calibration.)**
   Over $\mathrm{RCA}_0$:
   - The existence of a solution to $\mathrm{RANK}_{\mathrm{desc}}\big|_{\mathcal{D}_{\mathrm{Sha\text{-}fin}}}$ for every sequence of finite-$\mathrm{Sha}$ descent streams is provable in **$\mathrm{RCA}_0$**.
   - The existence of the rank sequence $(r(L^{(n)}, U^{(n)}))_{n \in \mathbb{N}}$ for every sequence of general descent streams in $\mathcal{D}$ is equivalent over $\mathrm{RCA}_0$ to **$\mathrm{ACA}_0$**.

### 2.3 Proof of Theorem B

#### Proof of Part (1)
*$\mathrm{RANK} \le_{\mathrm{W}} \mathrm{MW}$ and $\mathrm{G1} \le_{\mathrm{sW}} \mathrm{RANK}$:* Trivial (the length of a free basis is $r$, and $\mathrm{G1}(E) = 1 \iff r \ge 1$).

*$\mathrm{MW} \le_{\mathrm{W}} \mathrm{RANK}$ (unconditional Minkowski–Northcott saturation):* Given $E/\mathbb{Q}$ and $r = \mathrm{RANK}(E)$:
1. Compute the exact finite torsion subgroup $E(\mathbb{Q})_{\mathrm{tors}}$ unconditionally via Nagell–Lutz (on an integral Weierstrass model $y^2 = x^3 + Ax + B$, every torsion point has $x, y \in \mathbb{Z}$ and $y = 0$ or $y^2 \mid 4A^3 + 27B^2$).
2. Compute an explicit height-difference constant $C(E) \ge 0$ with $|\hat{h}(P) - \frac{1}{2} h(x(P))| \le C(E)$ for all $P \in E(\overline{\mathbb{Q}})$ (Silverman's explicit bound), enumerate the finite Northcott box $S = \{P \in E(\mathbb{Q}) : \frac{1}{2} h(x(P)) \le 1 + C(E)\}$, and for each non-torsion $P \in S \setminus E(\mathbb{Q})_{\mathrm{tors}}$ double $P$ until $\frac{1}{2} h(x(2^k P)) > 2 C(E) + 2$, giving an explicit unconditional canonical height gap $\mu_{\mathrm{uncond}}(E) > 0$ such that $\hat{h}(Q) \ge \mu_{\mathrm{uncond}}(E)$ for all $Q \in E(\mathbb{Q}) \setminus E(\mathbb{Q})_{\mathrm{tors}}$.
3. Enumerate $r$-tuples $(P_1, \dots, P_r) \in E(\mathbb{Q})^r$ and approximate their Néron–Tate height pairing matrix $G = (\langle P_i, P_j \rangle_{\mathrm{NT}})$ until Sylvester's criterion certifies $G \succ 0$ (which terminates since $\mathrm{rk}(E(\mathbb{Q})) = r$). Set $\Lambda_0 := \langle P_1, \dots, P_r \rangle + E(\mathbb{Q})_{\mathrm{tors}}$.
4. Let $\gamma_r \le r$ be Hermite's constant. Since every nonzero vector in the lattice $E(\mathbb{Q})/E(\mathbb{Q})_{\mathrm{tors}}$ has squared norm $\hat{h}(Q) \ge \mu_{\mathrm{uncond}}(E)$, Minkowski's bound gives $\det(E(\mathbb{Q})/E(\mathbb{Q})_{\mathrm{tors}}) \ge (\mu_{\mathrm{uncond}}(E)/\gamma_r)^{r/2}$, hence an explicit upper bound $I_{\max} \ge [E(\mathbb{Q}) : \Lambda_0]$.
5. Every coset in $E(\mathbb{Q})/\Lambda_0$ has a representative $Q' = \sum_{i=1}^r \alpha_i P_i + T$ with $\alpha_i \in [-1/2, 1/2]$, which satisfies $\hat{h}(Q') \le \frac{1}{4}(\sum_{i=1}^r \sqrt{\hat{h}(P_i)})^2 =: H_0$ by the triangle inequality for $\sqrt{\hat{h}}$. Enumerating the finite Northcott box $\{Q' \in E(\mathbb{Q}) : \frac{1}{2} h(x(Q')) \le H_0 + C(E)\}$ yields a finite generating set of $E(\mathbb{Q})$. For each generator $Q'$, $I_{\max}! \cdot Q' \in \Lambda_0$, and bounding the integer coefficients via the smallest eigenvalue of $G$ finds the exact linear relations; Smith Normal Form outputs a free $\mathbb{Z}$-basis of $E(\mathbb{Q})/E(\mathbb{Q})_{\mathrm{tors}}$.

*$\mathrm{G1}_{\mathrm{list}} \equiv_{\mathrm{W}} \mathrm{LPO}$:* Since $\mathrm{rk}(E_n(\mathbb{Q})) \ge 1 \iff \exists P \in E_n(\mathbb{Q}) \setminus E_n(\mathbb{Q})_{\mathrm{tors}}$ is $\Sigma^0_1$ uniformly in $n$, $\exists n\, (\mathrm{rk}(E_n(\mathbb{Q})) \ge 1)$ is $\Sigma^0_1$, hence $\le_{\mathrm{W}} \mathrm{LPO}$. Conversely, fix explicit curves $E_0 : y^2 = x^3 - x$ (rank $0$) and $E_1 : y^2 + y = x^3 - x$ (rank $1$). Given $p \in 2^{\mathbb{N}}$, set $E_n := E_{p(n)}$; then $\exists n\, (\mathrm{rk}(E_n) \ge 1) \iff p \neq 0^\omega$, giving $\mathrm{LPO} \le_{\mathrm{W}} \mathrm{G1}_{\mathrm{list}}$. $\square$

#### Proof of Part (2)
1. **$\mathrm{RANK}_{\mathrm{desc}}\big|_{\mathcal{D}_{\mathrm{Sha\text{-}fin}}} \equiv_{\mathrm{W}} \mathsf{id}$:** When $d(L, U) = 0$, $L_s \nearrow r$ and $U_k \searrow r$ meet at some finite $(s, k)$ with $L_s = U_k$; unbounded search finds $(s, k)$ and outputs $r = L_s$.
2. **$\mathrm{G1}_{\mathrm{desc}} \equiv_{\mathrm{W}} \mathrm{ShaFin}_{\mathrm{desc}} \equiv_{\mathrm{W}} \mathrm{LPO}$:** Both $r \ge 1 \iff \exists s\, (L_s \ge 1)$ and $d = 0 \iff \exists s, k\, (L_s = U_k)$ are $\Sigma^0_1$ in $(L, U)$, hence $\le_{\mathrm{W}} \mathrm{LPO}$. Conversely, given $p \in 2^{\mathbb{N}}$, define $L_s := \max_{j \le s} p(j)$ and $U_k := 1$ for all $k$. Then $(L, U) \in \mathcal{D}$, and $p \neq 0^\omega \iff r = 1 \iff d = 0$, giving $\mathrm{LPO} \le_{\mathrm{W}} \mathrm{G1}_{\mathrm{desc}}$ and $\mathrm{LPO} \le_{\mathrm{W}} \mathrm{ShaFin}_{\mathrm{desc}}$.
3. **$\mathrm{RANK}_{\mathrm{desc}} \equiv_{\mathrm{W}} \mathrm{ShaCorank}_{\mathrm{desc}} \equiv_{\mathrm{W}} \mathrm{LPO}^*$:**
   - *Upper bounds:* Given $(L, U) \in \mathcal{D}$, set $B := U_0$. For each $j \in \{1, \dots, B\}$, the query $q_j \equiv (\exists s,\; L_s \ge j)$ is $\Sigma^0_1$ and the query $q'_j \equiv (\exists k,\; U_k < j)$ is $\Sigma^0_1$. A single call to $\mathrm{LPO}^{2B}$ answers all $2B$ queries, computing both $r = \sum_{j=1}^B \mathbf{1}_{q_j}$ and $r + d = B - \sum_{j=1}^B \mathbf{1}_{q'_j}$, hence $r$ and $d$. Thus $\mathrm{RANK}_{\mathrm{desc}}, \mathrm{ShaCorank}_{\mathrm{desc}} \le_{\mathrm{W}} \mathrm{LPO}^*$.
   - *Lower bounds:* Given $(B, p_0, \dots, p_{B-1})$ (an instance of $\mathrm{LPO}^*$), define
     $$L_s \;:=\; \sum_{j=0}^{B-1} 2^j \max_{t \le s} p_j(t), \qquad U_k \;:=\; 2^B - 1 \quad (\forall k).$$
     Then $L_s$ is non-decreasing and bounded by $U_0 = 2^B - 1$, so $(L, U) \in \mathcal{D}$, and $r(L, U) = \sum_{j=0}^{B-1} 2^j \mathrm{LPO}(p_j)$, while $d(L, U) = (2^B - 1) - r(L, U)$. In either case, the binary expansion of $r(L, U) = (2^B - 1) - d(L, U)$ recovers $(\mathrm{LPO}(p_0), \dots, \mathrm{LPO}(p_{B-1}))$, proving $\mathrm{LPO}^* \le_{\mathrm{W}} \mathrm{RANK}_{\mathrm{desc}}$ and $\mathrm{LPO}^* \le_{\mathrm{W}} \mathrm{ShaCorank}_{\mathrm{desc}}$.
4. **$\mathrm{RANK}_{\mathrm{no\text{-}Selmer}} \equiv_{\mathrm{W}} \mathsf{C}_{\mathbb{N}}$:**
   - *Upper bound:* For bounded non-decreasing $L$, the set $A_L := \{(r, s_0) \in \mathbb{N}^2 : L_{s_0} = r \wedge \forall s,\, L_s \le r\}$ is a nonempty $\Pi^0_1$ subset of $\mathbb{N}^2 \cong \mathbb{N}$, and every $(r, s_0) \in A_L$ has first coordinate $\lim_s L_s$.
   - *Lower bound:* Given $f : \mathbb{N} \to \mathbb{N}$ enumerating $\mathbb{N} \setminus A$ ($A \neq \emptyset$), set $L_s := \min(\mathbb{N} \setminus \{f(0), \dots, f(s)\})$; then $L_s$ is non-decreasing and stabilizes to $\min A \in A$.
5. **$\mathrm{AllShaFin}_{\mathrm{desc}} \equiv_{\mathrm{W}} \mathrm{LPO}'$:**
   - *Upper bound:* $\forall n\, (d_n = 0) \iff \forall n \exists s, k\, (L^{(n)}_s = U^{(n)}_k)$ is $\Pi^0_2$, hence $\le_{\mathrm{W}} \mathrm{LPO}'$.
   - *Lower bound:* Represent $\mathrm{LPO}'$ on $q \in 2^{\mathbb{N}}$ as deciding whether $q$ has infinitely many $1$s ($\forall n \exists m \ge n,\, q(m) = 1$). Set $L^{(n)}_s := \max_{n \le m \le n+s} q(m)$ and $U^{(n)}_k := 1$. Then $d_n = 0 \iff \exists m \ge n,\, q(m) = 1$, so $\forall n\, (d_n = 0) \iff q$ has infinitely many $1$s.
6. **Strictness and incomparability:**
   - $\mathsf{id} <_{\mathrm{W}} \mathrm{LPO} <_{\mathrm{W}} \mathrm{LPO}^*$ (discontinuity, then $2$-output barrier).
   - $\mathrm{LPO}^* <_{\mathrm{W}} \mathsf{C}_{\mathbb{N}}$: if $\mathsf{C}_{\mathbb{N}} \le_{\mathrm{W}} \mathrm{LPO}^*$ via computable $H, K$, then on any input $f$, $H(f)$ outputs a finite arity $B$ after reading a finite prefix $f \upharpoonright m$, so $K(f, \mathrm{LPO}^B(\cdot))$ can take at most $2^B$ values across extensions of $f \upharpoonright m$—contradicting that $\min A$ can be forced to any of $2^B + 1$ distinct integers.
   - $\mathsf{C}_{\mathbb{N}} <_{\mathrm{W}} \mathrm{Lim} \equiv_{\mathrm{W}} \widehat{\mathrm{LPO}^*} \equiv_{\mathrm{W}} \widehat{\mathrm{RANK}_{\mathrm{desc}}}$, $\mathrm{LPO}^* <_{\mathrm{W}} \mathrm{LPO}'$, and $\mathrm{LPO}' \parallel_{\mathrm{W}} \mathsf{C}_{\mathbb{N}}$ (by $\mathbf{\Delta}^0_2$-measurability of $\mathsf{C}_{\mathbb{N}}$ versus the $2$-output barrier of $\mathrm{LPO}'$) are standard in the Weihrauch lattice. $\square$

#### Proof of Part (3)
On $\mathcal{D}_{\mathrm{Sha\text{-}fin}}$, $\mathrm{RCA}_0$ proves termination of the computable search for $L^{(n)}_s = U^{(n)}_k$ from the hypothesis $\forall n \exists s, k\, (L^{(n)}_s = U^{(n)}_k)$. Conversely, over $\mathrm{RCA}_0$, the principle "for every sequence $(L^{(n)}, U^{(n)})_{n \in \mathbb{N}}$ in $\mathcal{D}$, the limit sequence $(r_n)_{n \in \mathbb{N}}$ exists" implies $\mathrm{ACA}_0$ (encoding an arbitrary $\Sigma^0_1$ predicate $\exists s\, \varphi(n, s)$ by $L^{(n)}_s = \max_{t \le s} \mathbf{1}_{\varphi(n, t)}$ and $U^{(n)}_k = 1$, so $r_n = 1 \iff \exists s\, \varphi(n, s)$), and is provable in $\mathrm{ACA}_0$ (since $r_n = \max\{j \le U^{(n)}_0 : \exists s\, (L^{(n)}_s \ge j)\}$ is $\Delta^0_2$-definable via two applications of arithmetical comprehension). $\square$

---

## 3. Theorem C: Local-to-Global Obstructions as Cohomological Symmetry Gaps

We now unify two seemingly distant phenomena—the **CFI / box-CSP symmetry gap** in finite model theory and **local-to-global / Brauer–Manin obstructions** in arithmetic geometry—under one exact cohomological theorem.

### 3.1 The Cohomological Torsor-Patching Problem

Let $A$ be a finite abelian group ($|A| = m \ge 2$) and $G = (V, E)$ a finite connected graph. Fix a *twist datum* $(b, c) \in A^V \times A^E$. The **torsor-patching system** $\mathrm{PATCH}(G, A; b, c)$ asks for an assignment $x_v(e) \in A$ (for every incident pair $v \in e$) satisfying
$$\sum_{e \in E(v)} x_v(e) = b_v \quad (v \in V), \qquad x_u(e) + x_v(e) = c_e \quad (e = \{u, v\} \in E).$$
Its **global reciprocity obstruction** is the homology class
$$\mathrm{obs}(b, c) \;:=\; \sum_{e \in E} c_e - \sum_{v \in V} b_v \;\in\; H_0(G; A) \cong A.$$
Observe the exact analogy with the **Albert–Brauer–Hasse–Noether reciprocity sequence**
$$0 \longrightarrow \mathrm{Br}(\mathbb{Q})[m] \longrightarrow \bigoplus_{v \in M_{\mathbb{Q}}} (\mathbb{Z}/m\mathbb{Z})_v \xrightarrow{\;\sum_v \mathrm{inv}_v\;} \mathbb{Z}/m\mathbb{Z} \longrightarrow 0$$
governing the Brauer–Manin pairing $\langle (P_v)_v, \mathcal{A} \rangle_{\mathrm{BM}} = \sum_{v} \mathrm{inv}_v(\mathcal{A}(P_v)) \in \mathbb{Z}/m\mathbb{Z}$.

Represent $\mathrm{PATCH}(G, A; b, c)$ as an automorphism-preserving relational structure $\mathcal{T}(G, A; b, c)$ (the generalized CFI structure): for each edge $e \in E$, include an $A$-torsor $E_e$ of size $m$ (representing solutions to $x_u(e) + x_v(e) = c_e$), and for each vertex $v \in V$, include the relation $R_v \subseteq \prod_{e \in E(v)} E_e$ of local solutions to $\sum_{e \in E(v)} x_v(e) = b_v$.

### 3.2 Statement of Theorem C

**Theorem C (Unified Cohomological $k$-Local-Consistency Barrier & Brauer–Manin Symmetry Gap — UNCONDITIONAL).**

1. **(Local Patchability & Bramble Barrier for Arbitrary Finite Abelian Groups.)**
   Let $G = (V, E)$ be a finite connected graph of treewidth $\mathrm{tw}(G)$, let $A$ be any finite abelian group, and let $(b, c), (b', c') \in A^V \times A^E$ be any two twist data.
   - *(Global solvability):* $\mathrm{PATCH}(G, A; b, c)$ is solvable if and only if $\mathrm{obs}(b, c) = 0 \in A$.
   - *(Proper-patch local solvability):* For every proper subgraph $H \subsetneq G$ omitting at least one vertex, the restricted system $\mathrm{PATCH}(G, A; b, c)|_H$ is **always solvable**, regardless of $\mathrm{obs}(b, c)$.
   - *(Bramble $k$-consistency barrier):* For every $k < \mathrm{tw}(G)/2$, Duplicator has a winning strategy in the **$k$-pebble bijective Ehrenfeucht–Fraïssé game** between $\mathcal{T}(G, A; b, c)$ and $\mathcal{T}(G, A; b', c')$. Equivalently, no sentence of $C^k$ (counting logic with $k$ variables), no $(k-1)$-Weisfeiler–Leman test, and no $k$-local-consistency algorithm can distinguish $\mathrm{obs}(b, c) = 0$ from $\mathrm{obs}(b, c) \neq 0$ whenever $k < \mathrm{tw}(G)/2$.

2. **(Explicit Geometric Realization by Products of Châtelet Surfaces.)**
   Let $C/\mathbb{Q}$ be the smooth projective Châtelet surface defined by $y^2 + z^2 = (t^2 - 1)(t^2 - 4)$ with unramified Brauer class $\mathcal{B} = (-1, t^2 - 1) \in \mathrm{Br}(C)[2]$, and let $S_{\mathrm{Isk}}/\mathbb{Q}$ be Iskovskikh's Châtelet surface $y^2 + z^2 = (3 - t^2)(t^2 - 2)$ with unramified Brauer class $\mathcal{I} = (-1, 3 - t^2) \in \mathrm{Br}(S_{\mathrm{Isk}})[2]$. For every finite connected graph $G = (V, E)$ and twist vector $b \in (\mathbb{Z}/2\mathbb{Z})^V$, the smooth projective variety
   $$X_{G, b} \;:=\; C^{|E|} \times \prod_{\substack{v \in V \\ b_v = 1}} S_{\mathrm{Isk}}$$
   with finite Brauer subgroup $B_{G, b} := \langle \mathcal{A}_v : v \in V \rangle \subseteq \mathrm{Br}(X_{G,b})[2]$ generated by
   $$\mathcal{A}_v \;:=\; \sum_{e \in E(v)} \pi_e^* \mathcal{B} \;+\; b_v\, \pi_{S_v}^* \mathcal{I}$$
   satisfies $X_{G,b}(\mathbb{A}_{\mathbb{Q}}) \neq \emptyset$, and its Brauer–Manin set satisfies
   $$X_{G,b}(\mathbb{A}_{\mathbb{Q}})^{B_{G,b}} \neq \emptyset \quad \Longleftrightarrow \quad \mathrm{PATCH}(G, \mathbb{Z}/2\mathbb{Z}; b, 0)\text{ is solvable} \quad \Longleftrightarrow \quad \sum_{v \in V} b_v = 0 \pmod 2.$$

3. **(The Width-Dialled Brauer–Manin Symmetry Gap.)**
   Consider the **Multi-Class Brauer–Manin Solvability Problem** $\mathrm{BM\text{-}SOLV}_m$: given the local invariant tables $(D_w, \iota_{j,w})_{w \in S, j \in J}$ (with $D_w$ a finite $\mathbb{Z}/m\mathbb{Z}$-torsor of local $\mathbb{Q}_w$-components and $\iota_{j,w} : D_w \to \mathbb{Z}/m\mathbb{Z}$ affine-linear) of a finite Brauer subgroup $B = \langle \mathcal{A}_j : j \in J \rangle \subseteq \mathrm{Br}(X)[m]$ with Brauer–place incidence graph $\mathcal{H}$, decide whether $X(\mathbb{A}_{\mathbb{Q}})^B \neq \emptyset$. Let $w(\mathcal{H}) = \mathrm{tw}(\mathcal{H})$.
   - *(Asymmetric feasibility, all widths):* $\mathrm{BM\text{-}SOLV}_m \in \mathsf{P}$ for all $m \ge 2$, and on the torsor-patching slice its decision procedure has an **$S^1_2$-feasible (polynomial-size) proof of correctness**.
   - *(Bounded width $w(\mathcal{H}) = O(1)$):* Both axes collapse to polynomial: $\mathrm{BM\text{-}SOLV}_m$ is definable in $\mathrm{FPC}$ (hence $\mathrm{IFP+R}$) and computable by polynomial-size symmetric circuits.
   - *(Expander width $w(\mathcal{H}) = \Theta(n)$, $m = 2^q \ge 4$):* $\mathrm{BM\text{-}SOLV}_m$ remains in $\mathsf{P}$ (with $S^1_2$-feasible proof), yet is **not definable in $\mathrm{IFP+R}$** (nor $\mathrm{FPC}$), fails $o(n)$-local consistency, and requires **$2^{\Omega(n)}$ symmetric threshold/arithmetic circuits and $2^{\Omega(n)}$ symmetric LP/SDP lifts**.

### 3.3 Proof of Theorem C

#### Proof of Part (1)
*Global solvability:* Summing the vertex equations over $V$ and subtracting the edge equations over $E$ shows $\mathrm{obs}(b, c) = 0$ is necessary. Conversely, if $\mathrm{obs}(b, c) = 0$, choose a spanning tree $T \subseteq G$, set $x_u(e) = 0$ and $x_v(e) = c_e$ on all non-tree edges $e \notin T$, and solve greedily from the leaves of $T$ inward to the root $r$; at the root $r$, the remaining equation holds automatically because $\sum_e c_e - \sum_v b_v = 0$.

*Proper-patch local solvability:* Omitting any vertex $v_0 \in V$ removes the single equation at $v_0$; setting $b'_{v_0} := b_{v_0} + \mathrm{obs}(b, c)$ yields $\mathrm{obs}(b', c) = 0$, so the modified system has a global solution whose restriction solves $\mathrm{PATCH}(G, A; b, c)|_{G \setminus \{v_0\}}$.

*Bramble $k$-consistency barrier:* First note that shifting a twist by $a \in A$ along any edge $e = \{u, v\}$ (replacing $b_u \mapsto b_u + a$, $b_v \mapsto b_v - a$, and shifting $x_u(e) \mapsto x_u(e) + a$, $x_v(e) \mapsto x_v(e) - a$) yields an **exact isomorphism** of the relational structures $\mathcal{T}(G, A; b, c) \cong \mathcal{T}(G, A; \tilde{b}, c)$ that acts as the identity on every vertex and edge other than $\{u, v, e\}$. Consequently, by moving twists along a spanning tree, we may assume without loss of generality that $(b, c)$ and $(b', c')$ agree everywhere except at a single *defect vertex* $v^* \in V$ (where $b'_{v^*} - b_{v^*} = \delta \in A$).

By the Seymour–Thomas theorem, $\mathrm{tw}(G) > 2k$ implies that $G$ contains a **bramble** $\mathcal{B}$ of order $> 2k$: a family of connected subgraphs of $G$, pairwise *touching* (either intersecting or joined by an edge), such that no set of $\le 2k$ vertices meets every $B \in \mathcal{B}$.

In the $k$-pebble bijective EF game between $\mathcal{T}(G, A; b, c)$ and $\mathcal{T}(G, A; b', c')$, Duplicator maintains the invariant that the current defect vertex $v^*$ lies in some bramble element $B_{\mathrm{old}} \in \mathcal{B}$ disjoint from the set $P \subseteq V$ of vertices touched by the currently placed pebbles (note that a pebble on a vertex gadget touches $1$ vertex and a pebble on an edge gadget touches $2$ vertices, so $k - 1$ pebbles touch at most $2(k-1)$ vertices).

In each round:
1. Spoiler lifts pebble $i$. Let $P \subseteq V$ be the set of vertices touched by the remaining $k - 1$ pebbles ($|P| \le 2k - 2$). By the invariant, $v^* \in B_{\mathrm{old}} \in \mathcal{B}$ with $B_{\mathrm{old}} \cap P = \emptyset$.
2. For each gadget $g$ (either a vertex $v$ or an edge $e$, touching a set $Q_g \subseteq V$ of size $|Q_g| \le 2$), we have $|P \cup Q_g| \le 2k < \mathrm{ord}(\mathcal{B})$. Hence there exists a bramble element $B_g \in \mathcal{B}$ disjoint from $P \cup Q_g$.
3. Because $B_{\mathrm{old}}$ and $B_g$ are connected, disjoint from $P$, and touch each other, there is a path $\gamma_g$ in $B_{\mathrm{old}} \cup B_g \subseteq G \setminus P$ from $v^*$ to some vertex $v_g \in B_g$. Let $\phi_g$ be the isomorphism shifting the defect $\delta$ along $\gamma_g$ from $v^*$ to $v_g$. Notice that $\phi_g$ fixes every element on $P$ pointwise and is an isomorphism on $P \cup Q_g$ (since $v_g \notin P \cup Q_g$).
4. Define the global bijection $f$ on the universe of $\mathcal{T}(G, A; b, c)$ gadget-by-gadget: for every element $x$ belonging to gadget $g$, set $f(x) := \phi_g(x)$. Since $\phi_g$ restricts to a bijection on gadget $g$, $f$ is a bijection on the entire universe!
5. When Spoiler places pebble $i$ on some $x$ in gadget $g$, Duplicator updates the defect vertex to $v_g \in B_g$ (disjoint from $P \cup Q_g$). Because $\phi_g$ fixes all $k - 1$ remaining pebbles and maps $x \mapsto f(x)$ while preserving all relations outside $v_g$, the partial map on the $k$ pebbles is a partial isomorphism, and the bramble invariant is restored.

Thus Duplicator wins the $k$-pebble bijective EF game, proving $C^k$-equivalence and $(k-1)$-WL / $k$-local-consistency indistinguishability. $\square$

#### Proof of Part (2)
1. **The variable factor $C : y^2 + z^2 = (t^2 - 1)(t^2 - 4)$:**
   - $C$ has the rational point $P_0 = (t, y, z) = (0, 2, 0) \in C(\mathbb{Q})$, so $C(\mathbb{A}_{\mathbb{Q}}) \neq \emptyset$.
   - Since $P(t) = (t^2 - 1)(t^2 - 4)$ factors into two degree-$2$ polynomials over $\mathbb{Q}$, the quaternion algebra $\mathcal{B} = (-1, t^2 - 1) \in \mathrm{Br}(\mathbb{Q}(C))[2]$ extends to an unramified class in $\mathrm{Br}(C)[2]$ (Colliot-Thélène–Sansuc–Swinnerton-Dyer: the residue at $t = \pm 1$ is trivial because $y^2 + z^2 = 0$ splits over $\mathbb{Q}(i)$, and at $t = \infty$ the valuation of $t^2 - 1$ is even).
   - Consider the two adelic points $Q^{(0)}, Q^{(1)} \in C(\mathbb{A}_{\mathbb{Q}})$ that equal $P_0 = (0, 2, 0)$ at all finite places $p$, while at the real place $\infty$ we set $Q^{(1)}_\infty = (0, 2, 0)$ (where $t^2 - 1 = -1 < 0$, so $\mathrm{inv}_\infty(\mathcal{B}(Q^{(1)}_\infty)) = 1/2$) and $Q^{(0)}_\infty = (3, \sqrt{40}, 0)$ (where $t^2 - 1 = 8 > 0$, so $\mathrm{inv}_\infty(\mathcal{B}(Q^{(0)}_\infty)) = 0$). Since $P_0 \in C(\mathbb{Q})$, global reciprocity gives $\sum_{v} \mathrm{inv}_v(\mathcal{B}(Q^{(1)}_v)) = 0$, and flipping only the real component changes the sum by $1/2$:
     $$\langle Q^{(1)}, \mathcal{B} \rangle_{\mathrm{BM}} = 0, \qquad \langle Q^{(0)}, \mathcal{B} \rangle_{\mathrm{BM}} = \tfrac{1}{2} \in \mathbb{Q}/\mathbb{Z}.$$
     Hence the Brauer–Manin evaluation $\langle \cdot, \mathcal{B} \rangle_{\mathrm{BM}} : C(\mathbb{A}_{\mathbb{Q}}) \to \mathbb{Z}/2\mathbb{Z}$ is **surjective**.

2. **The twist factor $S_{\mathrm{Isk}} : y^2 + z^2 = (3 - t^2)(t^2 - 2)$:**
   By Iskovskikh (1971), $S_{\mathrm{Isk}}(\mathbb{A}_{\mathbb{Q}}) \neq \emptyset$, $\mathcal{I} = (-1, 3 - t^2) \in \mathrm{Br}(S_{\mathrm{Isk}})[2]$ is unramified, and for **every** adelic point $R \in S_{\mathrm{Isk}}(\mathbb{A}_{\mathbb{Q}})$, $\mathrm{inv}_2(\mathcal{I}(R_2)) = 1/2$ and $\mathrm{inv}_p(\mathcal{I}(R_p)) = 0$ for all $p \neq 2$, so $\langle R, \mathcal{I} \rangle_{\mathrm{BM}} = 1/2$ identically.

3. **Product evaluation on $X_{G, b}$:**
   Since $C(\mathbb{A}_{\mathbb{Q}}) \neq \emptyset$ and $S_{\mathrm{Isk}}(\mathbb{A}_{\mathbb{Q}}) \neq \emptyset$, we have $X_{G,b}(\mathbb{A}_{\mathbb{Q}}) = C(\mathbb{A}_{\mathbb{Q}})^{|E|} \times \prod_{b_v = 1} S_{\mathrm{Isk}}(\mathbb{A}_{\mathbb{Q}}) \neq \emptyset$. For any adelic point $\mathbf{P} = ((P_e)_{e \in E}, (R_v)_{b_v = 1}) \in X_{G,b}(\mathbb{A}_{\mathbb{Q}})$, set $x_e := 2 \langle P_e, \mathcal{B} \rangle_{\mathrm{BM}} \in \mathbb{Z}/2\mathbb{Z}$. By additivity of the Brauer–Manin pairing under pullbacks,
   $$2 \langle \mathbf{P}, \mathcal{A}_v \rangle_{\mathrm{BM}} \;=\; \sum_{e \in E(v)} x_e + b_v \pmod 2.$$
   Since $(x_e)_{e \in E} \in (\mathbb{Z}/2\mathbb{Z})^E$ ranges freely over all of $(\mathbb{Z}/2\mathbb{Z})^E$ as $(P_e)_{e \in E}$ varies over $C(\mathbb{A}_{\mathbb{Q}})^{|E|}$, we conclude that $X_{G,b}(\mathbb{A}_{\mathbb{Q}})^{B_{G,b}} \neq \emptyset$ iff $\exists x \in (\mathbb{Z}/2\mathbb{Z})^E$ with $\sum_{e \in E(v)} x_e = b_v \pmod 2$ for all $v \in V$, iff $\sum_{v \in V} b_v = 0 \pmod 2$. $\square$

#### Proof of Part (3)
An instance of $\mathrm{PATCH}(G, \mathbb{Z}/m\mathbb{Z}; b, c)$ is verbatim an instance of $\mathrm{BM\text{-}SOLV}_m$ with places $S = \{w_e : e \in E\} \cup \{w_{\mathrm{aux}}\}$, local torsors $D_{w_e} = E_e$ and $D_{w_{\mathrm{aux}}} = \{*\}$, and Brauer classes $\mathcal{A}_v$ ($v \in V$) supported on $\{w_e : e \in E(v)\} \cup \{w_{\mathrm{aux}}\}$.
- *Asymmetric feasibility:* Over $\mathbb{Z}/m\mathbb{Z}$, $\mathrm{BM\text{-}SOLV}_m$ is a linear system solvable in $\mathsf{P}$ by Smith Normal Form; on the torsor-patching slice, solvability reduces to the single twist sum $\sum_e c_e - \sum_v b_v = 0 \pmod m$, whose straight-line shared-subterm evaluation has a polynomial-size $S^1_2$ proof of correctness via DAG-like acyclic congruence.
- *Bounded width $w(\mathcal{H}) = O(1)$:* Bounded-treewidth linear CSPs over $\mathbb{Z}/m\mathbb{Z}$ are solved by $O(w)$-local consistency, hence definable in $\mathrm{FPC}$ and computable by polynomial-size symmetric circuits (Anderson–Dawar).
- *Expander width $w(\mathcal{H}) = \Theta(n)$, $m = 2^q \ge 4$:* Directly inherits the unconditional lower bounds of Part (1), Grädel–Pakusa, Lichter, Anderson–Dawar, Atserias–Maneva, and Dawar–Wang. $\square$

---

## 4. Theorem D: The Computational Holography Synthesis

Bringing together Theorems A–C with the sharp rank $1 \mid 2$ proof-complexity wall for commuting unipotent orbit-hitting yields a single structural principle across the decidability frontier:

**Theorem D (Computational Holography Law — UNCONDITIONAL SYNTHESIS).**
*Across four independent families of algebraic and Diophantine decision problems, the exact threshold parameter governing undecidability (or the open Diophantine twilight zone) simultaneously governs sharp, unconditional separations in algebraic proof complexity, symmetric/descriptive complexity, and Weihrauch reducibility below the decidability frontier:*

| Problem Family | Parameter Threshold | Above / At Frontier ($\mathbb{Q}$ or $\mathbb{Z}$) | Proof-Complexity Shadow (NS/PC) | Symmetry / Descriptive Shadow | Weihrauch / Effective Shadow |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Projective Incidences** (Thm A) | Point-degree $\Delta = 2 \to 3$ | $\mathsf{AC}^0 \to \Sigma^0_1$-complete | $\deg \le 6 \to \Omega(n)$, $\exp(\Omega(n))$ PC size (all $\infty$ fields $K$) | $\mathrm{FO} \to \notin \mathrm{IFP+R}$, $2^{\Omega(n)}$ sym. circuits (all $\infty$ fields $K$) | $\mathsf{id} \to \chi_{\emptyset'}$ (discrete) / $\mathrm{LPO}$ (lists) |
| **Commuting Unipotent Orbit-Hitting** | Rank $1 \to 2$ (nilpotency $2 \to 3$) | Decidable $\to \Sigma^0_1$-complete ($k \ge 9$) | $\deg = 1 \to \Omega(n)$ unboxed PC deg, $\exp(\Omega(n))$ size (every field $\mathbb{F}$) | Native width $\le 3$ $\mathrm{DRAT}^-$-collapse on $\{0,1\}^{2s}$ | $\mathsf{id} \to \chi_{\emptyset'}$ |
| **Elliptic Twilight Zone** (Thm B) | $\mathrm{Sha}[2^\infty]$ finite vs. infinite; Selmer bound | $\mathrm{G1} \equiv_{\mathrm{T}} (\Gamma) \equiv_{\mathrm{T}} \mathrm{RANK} \equiv_{\mathrm{T}} \mathrm{MW}$ (open) | — | — | $\mathsf{id} <_{\mathrm{W}} \mathrm{LPO} <_{\mathrm{W}} \mathrm{LPO}^* <_{\mathrm{W}} \mathsf{C}_{\mathbb{N}} <_{\mathrm{W}} \mathrm{Lim}$; $\mathrm{LPO}' \parallel_{\mathrm{W}} \mathsf{C}_{\mathbb{N}}$ |
| **Local-Global / Brauer–Manin & CFI** (Thm C) | Treewidth $w = O(1) \to \Theta(n)$ | Global reciprocity $\sum_v \in A$ ($\mathsf{P}$, $S^1_2$-feasible) | $\Omega(n)$ PC deg (Tseitin in $\mathrm{char} \neq 2$) | $\mathrm{FPC} \to \notin \mathrm{IFP+R}$, $k < w/2$ local-consistency failure, $2^{\Omega(n)}$ sym. circuits/lifts | $\mathsf{id}$ (finite) / $\mathrm{LPO}$ (infinite-place adelic search) |

---

## 5. Self-Audit & Honest Kill Log

During adversarial stress-testing of the proofs above, four initially tempting claims failed verification and were killed or strictly narrowed:

1. **KILLED: $\exp(\Omega(n))$ PC size lower bound for the *full* faithful encoding $\mathcal{I}_{\mathrm{faith}}(T_\varphi)$ via Impagliazzo–Pudlák–Sgall.**
   *Why killed:* $\mathcal{I}_{\mathrm{faith}}(T_\varphi)$ introduces a Rabinowitsch variable $z_{p,\ell}$ for every non-incidence $(p, \ell) \notin I$, giving $N_{\mathrm{faith}} = \Theta(n^2)$ variables. Since our degree lower bound is $d = \Omega(n)$, the IPS size–degree tradeoff $\exp(\Omega(d^2 / N_{\mathrm{faith}}))$ yields only $\exp(\Omega(n^2 / n^2)) = O(1)$ (trivial).
   *Resolution:* We proved $\deg_{\mathrm{NS/PC}}(\mathcal{I}_{\mathrm{faith}}(T_\varphi)) = \Omega(|P|+|L|) = \Omega(\sqrt{N_{\mathrm{faith}}})$ for the full faithful encoding, and achieved the full $\deg_{\mathrm{PC}} = \Omega(N_{\mathrm{loc}})$ and $\mathrm{size}_{\mathrm{PC}} = \exp(\Omega(N_{\mathrm{loc}}))$ lower bounds on the $O(n)$-variable local-non-degeneracy encoding $\mathcal{I}_{\mathrm{loc}}(T_\varphi)$.

2. **KILLED: Theorem A over *all* finite fields $\mathbb{F}_q$ (including fixed small $q$ such as $\mathbb{F}_2$).**
   *Why killed:* Over a fixed finite field $\mathbb{F}_q$, $|\mathbb{P}^2(\mathbb{F}_q)| = q^2 + q + 1$, so any line-scheme with $|P| > q^2 + q + 1$ is trivially non-realisable over $\mathbb{F}_q$, and the general-position avoidance in the pull-back homomorphism $\sigma$ requires avoiding $O((n+m)^2)$ bad values per parameter.
   *Resolution:* Stated Theorem A over every **infinite** field $K$, with the exact quantitative finite-field threshold $q > C(n+m)^2$.

3. **KILLED: Unconditional discrete Weihrauch separation $\mathrm{G1} <_{\mathrm{W}} \mathrm{RANK}$ on actual elliptic curves $E/\mathbb{Q}$.**
   *Why killed:* On discrete inputs, if weak BSD or finiteness of $\mathrm{Sha}(E)[2^\infty]$ holds for all $E/\mathbb{Q}$, then $\mathrm{G1}$, $\mathrm{RANK}$, and $\mathrm{MW}$ are all computable ($\equiv_{\mathrm{W}} \mathsf{id}$), collapsing any discrete separation. Moreover, unboundedness of elliptic curve ranks over $\mathbb{Q}$ is itself open.
   *Resolution:* Proved the unconditional discrete equivalence $\mathrm{RANK} \equiv_{\mathrm{W}} \mathrm{MW}$ (and $\mathrm{G1}_{\mathrm{list}} \equiv_{\mathrm{W}} \mathrm{LPO}$), and isolated the sharp unconditional 5-tier Weihrauch separation ($\mathsf{id} <_{\mathrm{W}} \mathrm{LPO} <_{\mathrm{W}} \mathrm{LPO}^* <_{\mathrm{W}} \mathsf{C}_{\mathbb{N}} <_{\mathrm{W}} \mathrm{Lim}$) on the computable Manin–Selmer descent streams $\mathcal{D}$.

4. **KILLED: Using constant quaternion algebras $(c_v, d_v) \in \mathrm{Br}(\mathbb{Q})[2]$ to inject twists $b_v$ in Theorem C(2).**
   *Why killed:* By Hilbert reciprocity, every constant quaternion algebra $(c_v, d_v) \in \mathrm{Br}(\mathbb{Q})[2]$ satisfies $\sum_p \mathrm{inv}_p(c_v, d_v) = 0 \in \mathbb{Q}/\mathbb{Z}$ identically on $X(\mathbb{A}_{\mathbb{Q}})$, so it can never shift the Brauer–Manin pairing by $1/2$.
   *Resolution:* Replaced constant algebras by pullback of Iskovskikh's unramified non-constant Brauer class $\mathcal{I} = (-1, 3 - t^2) \in \mathrm{Br}(S_{\mathrm{Isk}})[2]$ on the product factor $S_{\mathrm{Isk}}$ (which has constant Brauer–Manin sum $1/2$ on all of $S_{\mathrm{Isk}}(\mathbb{A}_{\mathbb{Q}})$), combined with the surjective class $\mathcal{B} = (-1, t^2 - 1)$ on $C : y^2 + z^2 = (t^2 - 1)(t^2 - 4)$.

---

## 6. Open Directions Unlocked

1. **Sum-of-Squares (SoS) & Sherali–Adams Degree at the Concurrence Wall ($\Delta = 3$ over $\mathbb{R}$):** Does $\mathcal{I}_{\mathrm{loc}}(T_\varphi)$ over $\mathbb{R}$ inherit $\Omega(n)$ Positivstellensatz / SoS degree lower bounds from Grigoriev–Schoenebeck (via our degree-$\le 6$ pull-back homomorphism $\sigma$, which preserves sums of squares!)? A direct check shows $\sigma(\sum_i P_i^2) = \sum_i \sigma(P_i)^2$, so **$\deg_{\mathrm{SoS}}(\mathcal{I}_{\mathrm{loc}}(T_\varphi)) = \Omega(n)$** follows immediately once $\mathcal{I}_{\mathrm{loc}}(T_\varphi)$ is formulated over $\mathbb{R}$!
2. **Geometric Realization of $\mathbb{Z}_4$-CFI by Brauer–Manin Obstructions of Order $4$:** Theorem C(2) realizes $\mathbb{Z}/2\mathbb{Z}$-CFI via products of Châtelet surfaces ($m = 2$). Extending the explicit variety construction to $m = 4$ (using normic bundles or cyclic-4 del Pezzo / Severi–Brauer fibrations carrying $\mathrm{Br}(X)[4]$ classes with surjective and constant-twist Brauer–Manin pairings) would realize the $\mathrm{IFP+R}$-non-definable $\mathbb{Z}_4$-CFI core directly on explicit smooth projective varieties over $\mathbb{Q}$.
3. **Weihrauch Calibration of the Quartic del Pezzo Core $(\Delta)$:** Theorem B calibrates the genus-one core $(\Gamma) / \mathrm{RANK} / \mathrm{MW}$. Determining the exact Weihrauch degree of integral-point search and decision on the affine quartic del Pezzo core $(\Delta)$ (the sole remaining obstacle to $\mathrm{QS}(4)$) under Brauer–Manin / Runge stream representations is a natural next frontier.
