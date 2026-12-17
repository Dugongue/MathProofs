# Simultaneous Realization of the Nilradical of $K_0(\mathrm{Var}_{\mathbb{Q}})$ Across Bounded-Degree Kontsevich Moduli Spaces of Smooth Projective Hypersurfaces

## Proofs

## 1. Proof of Proposition 2.1

Because nodal genus-$0$ curves are connected, we reduce clopenly to a single smooth projective abelian variety $Z = A$.
1. Given an $S$-point $(a : S \to A)$ and $(\pi : \mathcal{C} \to S, \sigma_\bullet, g : \mathcal{C} \to \mathbb{P}^1_k)$ of degree $d$, $f := (a \circ \pi, g) : \mathcal{C} \to A \times_k \mathbb{P}^1_k$ is constant in $A$ on geometric fibres, so its Segre degree equals $\deg(g^*\mathcal{O}_{\mathbb{P}^1}(1)|_{\mathcal{C}_{\bar{s}}}) = d$ and stability is preserved. This defines $\Psi$.
2. Conversely, let $(\pi : \mathcal{C} \to S, \sigma_\bullet, f = (f_A, f_{\mathbb{P}^1}))$ be an $S$-point of $\overline{\mathcal{M}}_{0,n}(A \times_k \mathbb{P}^1_k, d)$ over an arbitrary (possibly non-reduced) $k$-scheme $S$. Every geometric fibre $\mathcal{C}_{\bar{s}}$ is a connected tree of $\mathbb{P}^1$'s, and every morphism $\mathbb{P}^1 \to A$ is constant, so $f_A(\mathcal{C}_{\bar{s}})$ is a single point. Since $\pi$ is flat and proper with $H^0(\mathcal{C}_{\bar{s}}, \mathcal{O}) = \overline{k(s)}$ and $H^1(\mathcal{C}_{\bar{s}}, \mathcal{O}) = 0$, cohomology and base change gives $\pi_* \mathcal{O}_{\mathcal{C}} = \mathcal{O}_S$ universally. For each $s \in S$, choosing an affine open $U = \mathrm{Spec}\,R \subseteq A$ containing $f_A(\mathcal{C}_s)$ and setting $V := S \setminus \pi(\mathcal{C} \setminus f_A^{-1}(U))$ (open since $\pi$ is proper), $f_A|_{\pi^{-1}(V)} : \pi^{-1}(V) \to \mathrm{Spec}\,R$ corresponds to $R \to H^0(\pi^{-1}(V), \mathcal{O}_{\mathcal{C}}) = H^0(V, \mathcal{O}_V)$, defining a unique $a_V : V \to U \subseteq A$ with $f_A|_{\pi^{-1}(V)} = a_V \circ \pi|_{\pi^{-1}(V)}$. Gluing yields a unique $a : S \to A$ with $f_A = a \circ \pi$, whence $\deg(f_{\mathbb{P}^1}^*\mathcal{O}_{\mathbb{P}^1}(1)|_{\mathcal{C}_{\bar{s}}}) = d$ and stability transfers, giving $\Psi^{-1}$.
3. Since $\mathrm{char}(k) = 0$, DM stacks over $k$ are tame and coarse moduli space formation commutes with products, giving $\overline{\Psi}$. $\square$

---

## 2. Proofs of Proposition 3.1, Lemma 3.2, and Corollary 3.3

### Proof of Proposition 3.1
It suffices to prove $k$-rationality of the dense open locus $M_{0,n}(\mathbb{P}^1_k, d)$:
- **$d = 1$, all $n \ge 0$**: Every degree-$1$ stable map has a unique degree-$1$ component rigidified by $f$ and all contracted components have $\ge 3$ special points, so $\overline{\mathcal{M}}_{0,n}(\mathbb{P}^1_k, 1) = \overline{M}_{0,n}(\mathbb{P}^1_k, 1)$ is smooth (convexity of $\mathbb{P}^1$). For $n = 0$ it is $\mathrm{Spec}\,k$; for $n \ge 1$, $\mathrm{ev} : \overline{M}_{0,n}(\mathbb{P}^1_k, 1) \to (\mathbb{P}^1_k)^n$ is an isomorphism over the complement of diagonals, hence rational over $k$.
- **$d \ge 1$, $n \ge 3$**: Rigidifying $(p_1, p_2, p_3) = (0, 1, \infty)$ uniquely identifies $M_{0,n}(\mathbb{P}^1_k, d) \cong_k (\mathbb{P}^{2d+1}_k \setminus V(\mathrm{Res}_d)) \times_k U_{n-3}$, rational over $k$.
- **$d \ge 1$, $n = 2$**: Rigidify $(p_1, p_2) = (0, \infty)$; $\mathbb{G}_m$ acts by $z \mapsto \lambda z$ on $[P(z) : Q(z)] \in \mathbb{P}^{2d+1}_k \setminus V(\mathrm{Res}_d)$, $P(z) = \sum_{j=0}^d a_j z^j$. The open locus $a_d \ne 0, a_{d-1} \ne 0$ is nonempty (contains $[z^d + z^{d-1} : 1]$) and dense. Scaling $a_d = 1$ uniquely, $z \mapsto \lambda z$ (rescaled by $\lambda^{-d}$) sends $a_{d-1} \mapsto \lambda^{-1} a_{d-1}$, uniquely fixing $\lambda = a_{d-1}$ to normalize $a_{d-1} = 1$. The remaining $2d$ coordinates identify this dense open with an open subset of $\mathbb{A}^{2d}_k$.
- **$d = 2$, $n \in \{0, 1\}$**: For $(2, 0)$, the branch divisor gives $\overline{M}_{0,0}(\mathbb{P}^1_k, 2) \xrightarrow{\sim} \mathrm{Sym}^2(\mathbb{P}^1_k) \cong \mathbb{P}^2_k$, smooth and rational over $k$. For $(2, 1)$, on the dense open locus where $p_1$ is unramified, $(f, p_1) \mapsto (\text{branch divisor } \{b_1, b_2\},\; q = f(p_1))$ is an isomorphism over $k$ onto $\{(\{b_1, b_2\}, q) : q \notin \{b_1, b_2\}\} \subset (\mathbb{P}^2_k \setminus C) \times_k \mathbb{P}^1_k$: indeed, specifying a $k$-point $p_1$ over $q \in \mathbb{P}^1(k)$ uniquely pins down the quadratic-twist class of the double cover $y^2 = c \cdot B(x)$ (forcing $c \equiv B(q)^{-1} \pmod{(k^\times)^2}$) and splits the domain conic over $k$, while the $k$-rational deck involution swaps the two preimages of $q$. $\square$

### Proof of Lemma 3.2
Let $\mathcal{Z} = \bigsqcup_{c \ge 0} \mathcal{Z}_c \subset \mathcal{X}$ be the $\mu_2$-stabilizer substack, decomposed into smooth closed substacks of pure codimension $c$. Blow up $\mathcal{Z}_{\ge 2} = \bigsqcup_{c \ge 2} \mathcal{Z}_c$ to obtain $\widetilde{\mathcal{X}} := \mathrm{Bl}_{\mathcal{Z}_{\ge 2}}(\mathcal{X})$. Étale-locally on $[U/\mu_2]$, $\tau$ acts as $-1$ on $N_{U^\tau / U}$ and hence acts as a reflection across the exceptional divisor $\mathbb{P}(N_{U^\tau / U})$. By Chevalley–Shephard–Todd, the coarse moduli space $\widetilde{X}$ of $\widetilde{\mathcal{X}}$ is smooth over $k$, and $\pi : \widetilde{X} \to X$ is a proper birational resolution that is an isomorphism outside $Z_{\ge 2} = \bigsqcup_{c \ge 2} Z_c$.

Because each $\mathcal{Z}_c \to Z_c$ ($c \ge 2$) is a **trivial** $\mu_2$-gerbe ($\mathcal{Z}_c \cong Z_c \times B\mu_2$), the normal bundle $N_{\mathcal{Z}_c / \mathcal{X}}$ is the pullback of a rank-$c$ vector bundle $N_c$ on $Z_c$ twisted by the sign character of $\mu_2$. Its projectivization $\mathbb{P}(N_{\mathcal{Z}_c / \mathcal{X}})$ has trivial $\mu_2$-action and descends to the Zariski-locally trivial $\mathbb{P}^{c-1}$-bundle $E_c := \pi^{-1}(Z_c) \cong \mathbb{P}(N_c) \to Z_c$. Therefore $[E_c] = (1 + \mathbb{L} + \cdots + \mathbb{L}^{c-1})[Z_c]$, and
$$[\widetilde{X}] - [X] = \sum_{c \ge 2} \bigl([E_c] - [Z_c]\bigr) = \sum_{c \ge 2} (\mathbb{L} + \cdots + \mathbb{L}^{c-1})[Z_c] \in (\mathbb{L}) = \ker(\Phi),$$
yielding $\Phi([X]) = \Phi([\widetilde{X}]) = [\widetilde{X}]_{\mathrm{sb}}$. $\square$

### Proof of Corollary 3.3
For $d = 1$, $\overline{M}_{0,n}(\mathbb{P}^1_k, 1)$ is smooth and $k$-rational by Proposition 3.1(1), so $\Phi = 1$.

For $d = 2$ and $n = 0$, $\overline{M}_{0,0}(\mathbb{P}^1_k, 2) \cong_k \mathbb{P}^2_k$ is smooth and $k$-rational, so $\Phi = 1$. For $d = 2$ and $n \ge 1$, every geometric point $(C, p_1, \dots, p_n, f)$ of $\overline{\mathcal{M}}_{0,n}(\mathbb{P}^1_k, 2)$ has stabilizer of order $1$ or $2$: contracted components have $\ge 3$ special points and hence trivial automorphisms fixing their special points; the non-contracted locus is either (i) a single degree-$2$ component $C_0 \cong \mathbb{P}^1$ (whose automorphisms over $\mathbb{P}^1$ lie in the deck group $\mu_2$), or (ii) two degree-$1$ components $C_1, C_2$ (whose only possible nontrivial automorphism swaps $C_1$ and $C_2$).

Moreover, every codimension-$\ge 2$ $\mu_2$-gerbe $\mathcal{Z}_c \to Z_c$ is **canonically trivial**:
- In case (i), every marked point (or attachment node of a contracted tree) must be fixed by the deck involution, hence must lie at one of the two ramification points of $C_0 \to \mathbb{P}^1$. Since $n \ge 1$, the first marked point $p_1$ (or the contracted tree containing $p_1$) canonically distinguishes one ramification point $r_1$ from the other $r_2$, ordering the branch points $(b_1, b_2) = (f(r_1), f(r_2))$; the explicit cover $z \mapsto \frac{b_1 z^2 + b_2}{z^2 + 1}$ (sending $0 \mapsto b_1$, $\infty \mapsto b_2$) splits the $\mu_2$-gerbe globally over $Z_c$.
- In case (ii), all $n$ marked points must lie on a contracted tree attached at the unique node $q = C_1 \cap C_2$, and swapping the two identical copies of $\mathbb{P}^1$ glued at $f(q)$ gives the trivial gerbe $Z_c \times B\mu_2 \to Z_c$.

Applying Lemma 3.2 and Proposition 3.1(2) yields $\Phi([\overline{M}_{0,n}(\mathbb{P}^1_k, 2)]) = [\widetilde{M}_{0,n}(\mathbb{P}^1_k, 2)]_{\mathrm{sb}} = [\mathbb{P}^{n+2}_k]_{\mathrm{sb}} = 1$. $\square$

---

## 3. Proof of Theorem 4.1

Choose $m$ pairs $(A_i, B_i)$ from Input Theorem B, set $Z_1 := \bigsqcup_{i=1}^m B_i$, $Z_2 := \bigsqcup_{i=1}^m A_i$, and $W_j := Z_j \times_{\mathbb{Q}} \mathbb{P}^1_{\mathbb{Q}}$ (Segre embedded). Input Theorem A provides smooth projective hypersurfaces $X_1 \subset \mathbb{P}^{M_1}_{\mathbb{Q}}$, $X_2 \subset \mathbb{P}^{M_2}_{\mathbb{Q}}$ of degree $\ge 3$ such that for all $1 \le d \le D$ and $n \ge 0$,
$$\overline{M}_{0,n}(X_j, d) \cong_{\mathbb{Q}} \overline{M}_{0,n}(W_j, d) \cong_{\mathbb{Q}} Z_j \times_{\mathbb{Q}} \overline{M}_{0,n}(\mathbb{P}^1_{\mathbb{Q}}, d)$$
by Proposition 2.1.

- *Abstract non-isomorphism*: At $(d, n) = (1, 0)$, $F_1(X_j) \cong_{\mathbb{Q}} Z_j$ with $\dim Z_j \ge 2 \ge 1$ and $Z_1 \not\cong_{\mathbb{Q}} Z_2$, so Input Theorem C(2) forces $M_1, M_2 \ge 4$ and $X_1 \not\cong_{\mathbb{Q}} X_2$.
- *(1)*: Since $[Z_1] - [Z_2] = y$, $\Delta_{d, n} = y \cdot [\overline{M}_{0,n}(\mathbb{P}^1_{\mathbb{Q}}, d)]$ and $\Delta_{d, n}^{m+1} = y^{m+1}[\overline{M}_{0,n}(\mathbb{P}^1_{\mathbb{Q}}, d)]^{m+1} = 0$.
- *(2)*: For $d \in \{1, 2\} \cap [1, D]$ and $n \ge 0$, Corollary 3.3 gives $\Phi([\overline{M}_{0,n}(\mathbb{P}^1_{\mathbb{Q}}, d)]) = 1$, so $\Phi(\Delta_{d, n}^m) = m!\,\Phi(x_1 \cdots x_m) \ne 0$ (as $\mathbb{Z}[\mathrm{SB}_{\mathbb{Q}}]$ is torsion-free), forcing $\Delta_{d, n}^m \ne 0$.
- *(3)*: For any $(d, n)$ in Proposition 3.1, $\widetilde{M}_{0,n}(\mathbb{P}^1_{\mathbb{Q}}, d)$ is smooth, projective, and $\mathbb{Q}$-rational, so $\Phi([\widetilde{M}_{0,n}(\mathbb{P}^1_{\mathbb{Q}}, d)]) = 1$, giving $\Phi(\widetilde{\Delta}_{d, n}^m) = m!\,\Phi(x_1 \cdots x_m) \ne 0$ and $\widetilde{\Delta}_{d, n}^{m+1} = 0$. $\square$
