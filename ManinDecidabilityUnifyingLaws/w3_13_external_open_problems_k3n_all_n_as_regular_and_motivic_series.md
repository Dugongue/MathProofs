# Parameter-Free Existential Undecidability of $\mathbb{Z}((s))$ and Motivic Completions, Arbitrary-Dimension $\mathrm{K3}^{[n]}$-Type Hyperkähler Decidability, and Algorithmic Classification of 3-Dimensional Artin–Schelter Regular Algebras

## Abstract

We establish three unconditional decidability and undecidability results addressing open algorithmic problems arising from classical published frameworks in arithmetic logic, hyperkähler geometry, and noncommutative projective geometry:

1. **Parameter-Free Existential Theory of $\mathbb{Z}((s))$ and Kontsevich's Motivic Completion $\widehat{\mathcal{M}}_k$:** Using the anisotropic quaternary quadratic form $y^2 + z^2 + w^2 = 7x^2 + 2$ together with Legendre's Three-Square Theorem and Popescu's General Néron Desingularization, we prove that the parameter-free positive existential theory $\mathrm{Eq}(\mathbb{Z}((s)))$ in the pure language of rings $\{0, 1, +, \cdot\}$ is **$\Sigma^0_1$-complete** (and $\mathrm{Eq}(\mathbb{Z}[[s]])$ is likewise $\Sigma^0_1$-complete). Pulling back along the continuous Hodge–Deligne / weight specialization homomorphism $\Phi : \widehat{\mathcal{M}}_k \to \mathbb{Z}((s))$, we deduce that the **parameter-free** positive existential theory $\mathrm{Eq}(\widehat{\mathcal{M}}_k)$ of Kontsevich's motivic completion (without naming $\mathbb{L}^{-1}$ or any other constant) is **$\Sigma^0_1$-hard**, hence **undecidable**, for every field $k$ of characteristic $0$ and every finite field $\mathbb{F}_q$.
2. **Arbitrary-Dimension $\mathrm{K3}^{[n]}$-Type Hyperkähler Manifolds ($n \ge 2$):** Combining Verbitsky's and Markman's Global Torelli Theorems (Markman 2011), Bayer–Hassett–Tschinkel's characterization of Mori cones (2015), André's Mumford–Tate theorem (1996), Charles's / Poonen–Testa–van Luijk's Néron–Severi algorithm (2014–2015), and Grunewald–Segal's algorithms for arithmetic groups (1980), we prove that **both birational equivalence and isomorphism** of smooth projective $\mathrm{K3}^{[n]}$-type hyperkähler manifolds over $\overline{\mathbb{Q}}$ are **unconditionally decidable** for **unmarked** varieties whenever $n - 1$ is a prime power (including $n = 2, 3, 4, 5, 6, 8, 9, 10, 12, \dots$), and for **all** $n \ge 2$ when equipped with Markman's canonical Mukai-embedding orbit $[\iota_X]$ (a finite $2^{\rho(n-1)-1}$-valued invariant, first nontrivial at $n = 7$). We also pin down the exact open index-$2$ orientation boundary for unmarked $\mathrm{Kum}_2$-type fourfolds (Mongardi 2016; Markman 2023).
3. **Algorithmic Classification of 3-Dimensional Artin–Schelter Regular Algebras:** Contrasting the $\Sigma^0_1$-completeness of $\mathrm{QGr}$-equivalence for general finitely presented connected graded algebras, we prove that for **all** $3$-dimensional Artin–Schelter regular algebras generated in degree $1$ over $\overline{\mathbb{Q}}$ (Artin–Schelter 1987; Artin–Tate–Van den Bergh 1990), graded algebra isomorphism $A_1 \cong_{\mathrm{gr}} A_2$ is **unconditionally decidable** (both quadratic and cubic types), and **graded module category equivalence** $\mathrm{Gr}(A_1) \simeq \mathrm{Gr}(A_2)$ — equivalently, Zhang-twist equivalence and polarized $\mathrm{QGr}$-equivalence (Zhang 1996) — is **unconditionally decidable** for all $3$-dimensional quadratic AS-regular algebras over $\overline{\mathbb{Q}}$ (covering the linear case $E = \mathbb{P}^2$, all smooth elliptic / Sklyanin algebras via $3$-torsion twists, and all singular cubic divisor cases via Noetherian stabilization of conjugate subgroups in $\mathrm{Aut}(E)$).

---

## Part I: Parameter-Free Existential Undecidability of $\mathbb{Z}((s))$ and $\widehat{\mathcal{M}}_k$

### 1.1 Background and Motivation

For a commutative unital ring $R$, let $\mathrm{Eq}(R)$ denote its **parameter-free positive existential theory** in the pure language of rings $\mathcal{L}_{\mathrm{ring}} = \{0, 1, +, \cdot\}$, i.e., the set of finite systems of multivariate polynomial equations with coefficients in $\mathbb{Z}$ that admit a solution in $R$. By the Matiyasevich–Robinson–Davis–Putnam (MRDP) theorem, $\mathrm{Eq}(\mathbb{Z})$ is $\Sigma^0_1$-complete.

In formal Laurent series rings $\mathbb{Z}((s)) = \mathbb{Z}[[s]][s^{-1}]$, proving undecidability of $\mathrm{Eq}(\mathbb{Z}((s)))$ **without naming the uniformizer $s$ as a constant** faces an apparent obstruction: for every integer $N \ge 1$, the substitution $\sigma_N : \mathbb{Z}((s)) \hookrightarrow \mathbb{Z}((s))$, $s \mapsto s^N$, is an injective unital ring endomorphism, so no existential $\mathcal{L}_{\mathrm{ring}}$-formula can pin down an element of $s$-adic valuation $1$. Nevertheless, $\sigma_N$ preserves the sign of the $s$-adic valuation $v_s$ ($v_s(\sigma_N(f)) = N v_s(f)$), and we show that a single parameter-free anisotropic quaternary quadratic equation traps every coordinate inside $\mathbb{Z}[[s]]$ while covering all of $\mathbb{Z}$.

### 1.2 The Anisotropic Legendre Gadget and $\Sigma^0_1$-Completeness of $\mathrm{Eq}(\mathbb{Z}((s)))$

**Lemma 1.1 (Anisotropic Legendre Trap).**
*Define the parameter-free $\mathcal{L}_{\mathrm{ring}}$-existential subset of $\mathbb{Z}((s))$:*
$$S := \bigl\{ x \in \mathbb{Z}((s)) : \exists y, z, w \in \mathbb{Z}((s)), \;\; y^2 + z^2 + w^2 = 7 x^2 + 2 \bigr\}.$$
*Then*
$$\mathbb{Z} \subseteq S \subseteq \mathbb{Z}[[s]].$$

*Proof.*
**($\mathbb{Z} \subseteq S$):** Let $x \in \mathbb{Z}$. Then $7 x^2 + 2 \ge 2 > 0$. Reducing modulo $8$:
- If $x$ is even, then $x^2 \equiv 0 \text{ or } 4 \pmod 8$, so $7 x^2 + 2 \equiv 2 \text{ or } 6 \pmod 8$.
- If $x$ is odd, then $x^2 \equiv 1 \pmod 8$, so $7 x^2 + 2 \equiv 1 \pmod 8$.

In every case, $7 x^2 + 2 \equiv 1, 2, \text{ or } 6 \pmod 8$. In particular, $7 x^2 + 2$ is never divisible by $4$ and never congruent to $7 \pmod 8$, so it is not of the form $4^a(8b + 7)$ ($a, b \in \mathbb{Z}_{\ge 0}$). By Legendre's Three-Square Theorem (1798), there exist $y, z, w \in \mathbb{Z} \subset \mathbb{Z}((s))$ such that $y^2 + z^2 + w^2 = 7 x^2 + 2$. Hence $\mathbb{Z} \subseteq S$.

**($S \subseteq \mathbb{Z}[[s]]$):** Suppose $x, y, z, w \in \mathbb{Z}((s))$ satisfy $y^2 + z^2 + w^2 = 7 x^2 + 2$. Let
$$m := \min\bigl(v_s(x), v_s(y), v_s(z), v_s(w)\bigr) \in \mathbb{Z} \cup \{+\infty\},$$
and suppose for contradiction that $m < 0$. Write
$$x = a s^m + O(s^{m+1}), \quad y = b s^m + O(s^{m+1}), \quad z = c s^m + O(s^{m+1}), \quad w = d s^m + O(s^{m+1}),$$
where $(a, b, c, d) \in \mathbb{Z}^4 \setminus \{(0, 0, 0, 0)\}$. Since $m < 0$, we have $2m \le -2 < 0$, so the constant term $2$ contributes $0$ to the coefficient of $s^{2m}$. Equating coefficients of $s^{2m}$ gives
$$b^2 + c^2 + d^2 = 7 a^2.$$
Dividing by $g = \gcd(a, b, c, d) \ge 1$ yields a primitive integer solution $(a', b', c', d') \in \mathbb{Z}^4$ with $\gcd(a', b', c', d') = 1$ and $b'^2 + c'^2 + d'^2 = 7 a'^2$:
- If $a'$ is odd, then $7 a'^2 \equiv 7 \pmod 8$, which is impossible because every square modulo $8$ lies in $\{0, 1, 4\}$, so no sum of three squares is congruent to $7 \pmod 8$.
- If $a'$ is even, then $b'^2 + c'^2 + d'^2 = 7 a'^2 \equiv 0 \pmod 4$. Since every square modulo $4$ lies in $\{0, 1\}$, this forces $b', c', d'$ to be even, contradicting $\gcd(a', b', c', d') = 1$.

Thus $m \ge 0$, and in particular $v_s(x) \ge m \ge 0$, so $x \in \mathbb{Z}[[s]]$. $\square$

**Theorem 1.2 (Parameter-Free $\Sigma^0_1$-Completeness of $\mathrm{Eq}(\mathbb{Z}((s)))$ and $\mathrm{Eq}(\mathbb{Z}[[s]])$).**
*Both $\mathrm{Eq}(\mathbb{Z}((s)))$ and $\mathrm{Eq}(\mathbb{Z}[[s]])$ are $\Sigma^0_1$-complete in the pure language of rings $\{0, 1, +, \cdot\}$ (with no parameters).*

*Proof.*
**Step 1 ($\Sigma^0_1$-hardness).** Given any multivariate polynomial $P(x_1, \dots, x_k) \in \mathbb{Z}[x_1, \dots, x_k]$, consider the parameter-free polynomial system
$$\Sigma_P :\quad P(x_1, \dots, x_k) = 0, \qquad y_i^2 + z_i^2 + w_i^2 = 7 x_i^2 + 2 \quad (i = 1, \dots, k).$$
- If $P(a_1, \dots, a_k) = 0$ has a solution in $\mathbb{Z}^k$, then by Lemma 1.1 ($\mathbb{Z} \subseteq S$), $\Sigma_P$ has a solution in $\mathbb{Z}^{4k} \subset \mathbb{Z}[[s]]^{4k} \subset \mathbb{Z}((s))^{4k}$.
- Conversely, if $\Sigma_P$ has a solution $(x_i, y_i, z_i, w_i)$ in $\mathbb{Z}((s))^{4k}$, then by Lemma 1.1 ($S \subseteq \mathbb{Z}[[s]]$), every $x_i$ lies in $\mathbb{Z}[[s]]$. Applying the constant-term ring homomorphism $\mathrm{ev}_0 : \mathbb{Z}[[s]] \to \mathbb{Z}$, $f(s) \mapsto f(0)$, yields $P(x_1(0), \dots, x_k(0)) = 0$ in $\mathbb{Z}$.

Hence $P(\vec{x}) = 0$ is solvable in $\mathbb{Z}$ if and only if $\Sigma_P$ is solvable in $\mathbb{Z}((s))$ (and likewise if and only if $P(\vec{x}) = 0$ is solvable in $\mathbb{Z}[[s]]$). By MRDP, $\mathrm{Eq}(\mathbb{Z}((s)))$ and $\mathrm{Eq}(\mathbb{Z}[[s]])$ are $\Sigma^0_1$-hard.

**Step 2 ($\Sigma^0_1$-membership via Popescu's General Néron Desingularization).**
Since $\mathbb{Z}((s))$ is uncountable, $\Sigma^0_1$-membership is nontrivial and does not follow from brute-force enumeration of $\mathbb{Z}((s))$. Let $F_1(\vec{x}) = \dots = F_r(\vec{x}) = 0$ be a finite system of polynomial equations over $\mathbb{Z}$ in variables $\vec{x} = (x_1, \dots, x_n)$.
1. Clearing poles: $(x_1, \dots, x_n) \in \mathbb{Z}((s))^n$ is a solution if and only if there exists $N \in \mathbb{Z}_{\ge 0}$ and $(y_1, \dots, y_n) \in \mathbb{Z}[[s]]^n$ such that $x_i = s^{-N} y_i$ satisfies the cleared polynomial system $G_{j, N}(\vec{y}) := s^{N \deg F_j} F_j(s^{-N} y_1, \dots, s^{-N} y_n) = 0$ in $\mathbb{Z}[[s]]$.
2. Applying Popescu's Theorem (Popescu 1986, *Nagoya Math. J.* 104, Thm. 1.3; Swan 1998; Stacks Project Tag `07GC` / `0AH4`): because $\mathbb{Z}[s]$ is an excellent Noetherian ring, its $(s)$-adic completion map $\mathbb{Z}[s] \to \mathbb{Z}[[s]]$ is a **regular homomorphism**, hence $\mathbb{Z}[[s]]$ is a filtered colimit of smooth finitely presented $\mathbb{Z}[s]$-algebras.
3. Consequently, the finitely presented $\mathbb{Z}[s]$-algebra $C_N := \mathbb{Z}[s][y_1, \dots, y_n]/(G_{1,N}, \dots, G_{r,N})$ admits a $\mathbb{Z}[s]$-algebra homomorphism $C_N \to \mathbb{Z}[[s]]$ **if and only if** there exist:
   - a smooth finitely presented $\mathbb{Z}[s]$-algebra $B = \mathbb{Z}[s][T_1, \dots, T_m]/(h_1, \dots, h_q)$,
   - a $\mathbb{Z}[s]$-algebra homomorphism $\alpha : C_N \to B$, and
   - a $\mathbb{Z}[s]$-algebra homomorphism $\beta : B \to \mathbb{Z} = \mathbb{Z}[s]/(s)$ (i.e., a tuple $(c_1, \dots, c_m) \in \mathbb{Z}^m$ with $h_\ell(0, c_1, \dots, c_m) = 0$).

   Indeed, $(\Rightarrow)$ follows by factoring $C_N \to \mathbb{Z}[[s]]$ through some smooth $\mathbb{Z}[s]$-algebra $B$ in the filtered colimit and composing with $\mathrm{ev}_0 : \mathbb{Z}[[s]] \to \mathbb{Z}$; $(\Leftarrow)$ follows because any smooth $\mathbb{Z}[s]$-algebra $B$ is formally smooth over $\mathbb{Z}[s]$, so $\beta : B \to \mathbb{Z}[[s]]/(s)$ lifts inductively modulo $s^2, s^3, \dots$ to a homomorphism $\widetilde{\beta} : B \to \mathbb{Z}[[s]]$, and $\widetilde{\beta} \circ \alpha$ solves $G_{j,N} = 0$ in $\mathbb{Z}[[s]]$.
4. Smoothness of $B$ over $\mathbb{Z}[s]$ is witnessed by a finite affine open cover $\mathrm{Spec}(B) = \bigcup_{\nu=1}^L D(g_\nu)$ (certified by an identity $\sum_\nu u_\nu g_\nu = 1$ in $B$) on which each $B_{g_\nu}$ is standard smooth with an invertible Jacobian minor, together with explicit polynomial lifts for $\alpha$ and an integer tuple $\vec{c} \in \mathbb{Z}^m$ for $\beta$. All such witnesses form a computably enumerable set, proving $\mathrm{Eq}(\mathbb{Z}((s))) \in \Sigma^0_1$ and $\mathrm{Eq}(\mathbb{Z}[[s]]) \in \Sigma^0_1$. $\square$

### 1.3 Parameter-Free Undecidability of Kontsevich's Motivic Completion $\widehat{\mathcal{M}}_k$

Let $k$ be a field of characteristic $0$ (or a finite field $\mathbb{F}_q$), and let $\widehat{\mathcal{M}}_k = \varprojlim_m \mathcal{M}_k / F^m \mathcal{M}_k$ be Kontsevich's dimensional completion of the localized Grothendieck ring of varieties $\mathcal{M}_k = K_0(\mathrm{Var}_k)[\mathbb{L}^{-1}]$, where $F^m \mathcal{M}_k$ is the subgroup generated by classes $[X]\mathbb{L}^{-r}$ with $\dim X - r \le -m$.

**Theorem 1.3 (Parameter-Free Undecidability of $\mathrm{Eq}(\widehat{\mathcal{M}}_k)$).**
*For every field $k$ of characteristic $0$ and every finite field $k = \mathbb{F}_q$, the parameter-free positive existential theory $\mathrm{Eq}(\widehat{\mathcal{M}}_k)$ (in the pure language of rings $\{0, 1, +, \cdot\}$, without naming $\mathbb{L}^{-1}$ or any other constant) is $\Sigma^0_1$-hard, hence undecidable.*

*Proof.*
By Bittner's presentation (Bittner 2004, *Compos. Math.* 140) and Deligne's mixed Hodge theory (for $\operatorname{char} k = 0$, reducing to a finitely generated subfield embeddable in $\mathbb{C}$ via the Hodge–Deligne $E$-polynomial $E(X; u, v)$ specialized at $u = v = t$), or via the $\ell$-adic Frobenius weight polynomial $\sum_i (-1)^i \dim \mathrm{Gr}^W_i H_c^*(X_{\overline{\mathbb{F}}_q}, \mathbb{Q}_\ell) t^i$ (for $k = \mathbb{F}_q$), there is a unital ring homomorphism $W : K_0(\mathrm{Var}_k) \to \mathbb{Z}[t]$ satisfying $W(\mathbb{L}) = t^2$ and $\deg_t W([X]) = 2 \dim X$ for every nonempty variety $X$.

Setting $s := t^{-1}$, $W$ sends $F^m \mathcal{M}_k$ into $s^{2m} \mathbb{Z}[[s]]$, and therefore extends uniquely to a continuous unital ring homomorphism
$$\Phi : \widehat{\mathcal{M}}_k \longrightarrow \mathbb{Z}((s)), \qquad \Phi(\mathbb{L}^{-1}) = s^2.$$
For any polynomial $P(x_1, \dots, x_k) \in \mathbb{Z}[x_1, \dots, x_k]$, consider the parameter-free system $\Sigma_P$ of Theorem 1.2 over $\widehat{\mathcal{M}}_k$:
- If $P(\vec{a}) = 0$ has a solution in $\mathbb{Z}^k$, then $\Sigma_P$ has a solution in $\mathbb{Z}^{4k} \subset \widehat{\mathcal{M}}_k^{4k}$.
- Conversely, if $\Sigma_P$ has a solution in $\widehat{\mathcal{M}}_k^{4k}$, applying the unital ring homomorphism $\Phi : \widehat{\mathcal{M}}_k \to \mathbb{Z}((s))$ produces a solution of $\Sigma_P$ in $\mathbb{Z}((s))^{4k}$, whence Lemma 1.1 and $\mathrm{ev}_0$ yield a solution of $P(\vec{x}) = 0$ in $\mathbb{Z}^k$.

Thus $\mathrm{Eq}(\mathbb{Z}) \le_m \mathrm{Eq}(\widehat{\mathcal{M}}_k)$, proving $\Sigma^0_1$-hardness and undecidability. $\square$

*(Remark: Unlike $\mathbb{Z}((s))$, $\widehat{\mathcal{M}}_k$ is not known to be Noetherian or to satisfy Popescu approximation over a countable computably enumerable subring, so we record $\Sigma^0_1$-hardness rather than claiming $\Sigma^0_1$-completeness for $\mathrm{Eq}(\widehat{\mathcal{M}}_k)$.)*

**Proposition 1.4 (Parameter-Free Existential Definition of $s\mathbb{Z}[[s]]$ in $\mathbb{Z}((s))$).**
*For every $t \in \mathbb{Z}((s))$,*
$$t \in s\mathbb{Z}[[s]] \iff \exists u_1, u_2 \in \mathbb{Z}((s)) \;\bigl((1 + 2t)u_1 = 1 \;\land\; (1 + 3t)u_2 = 1\bigr).$$

*Proof.* An element $f = \sum_{k \ge m} a_k s^k \in \mathbb{Z}((s))$ ($a_m \neq 0$) is a unit in $\mathbb{Z}((s))$ iff $a_m \in \{\pm 1\}$. If $v_s(t) < 0$, the leading coefficient of $1 + 2t$ is $2 a_m \notin \{\pm 1\}$, so $1 + 2t \notin \mathbb{Z}((s))^\times$. If $v_s(t) = 0$ with constant term $a_0 \neq 0$, then $1 + 2a_0 \in \{\pm 1\}$ forces $a_0 = -1$, whence $1 + 3a_0 = -2 \notin \{\pm 1\}$, so $1 + 3t \notin \mathbb{Z}((s))^\times$. Conversely, if $t \in s\mathbb{Z}[[s]]$, both $1 + 2t$ and $1 + 3t$ have constant term $1 \in \{\pm 1\}$, hence are units in $\mathbb{Z}[[s]] \subset \mathbb{Z}((s))$. $\square$

---

## Part II: Arbitrary-Dimension $\mathrm{K3}^{[n]}$-Type Hyperkähler Manifolds ($n \ge 2$) and $\mathrm{Kum}_n$-Type

### 2.1 Verified External Theorems and Discriminant Arithmetic

Let $X$ be a smooth projective irreducible holomorphic symplectic (hyperkähler) manifold of $\mathrm{K3}^{[n]}$-type ($n \ge 2$), of complex dimension $2n$. Its second integral cohomology $H^2(X, \mathbb{Z})$, equipped with the Beauville–Bogomolov–Fujiki (BBF) quadratic form $q_X$, is isometric to the lattice
$$L_n := U^{\oplus 3} \oplus E_8(-1)^{\oplus 2} \oplus \langle -2(n-1) \rangle,$$
with discriminant group $A_{L_n} = L_n^\vee / L_n \cong \mathbb{Z}/(2n-2)\mathbb{Z}$ and discriminant quadratic form $q_{L_n}(1) = -\frac{1}{2(n-1)} \pmod{2\mathbb{Z}}$.

We rely on the following published theorems:
- **Verbitsky (2013, *Duke Math. J.* 162) & Markman (2011, *Complex and Differential Geometry*, Springer Proc. Math. 8, arXiv:1101.4606, Theorem 1.3):** Two projective hyperkähler manifolds $X_1, X_2$ of the same deformation type are birational iff there exists a parallel-transport Hodge isometry $g : H^2(X_1, \mathbb{Z}) \xrightarrow{\sim} H^2(X_2, \mathbb{Z})$, and are isomorphic iff $g$ additionally maps an ample class of $X_1$ into $\mathrm{Amp}(X_2)$.
- **Markman (2011, Theorem 9.1, Lemma 9.2, Theorem 9.8):** Every $X$ of $\mathrm{K3}^{[n]}$-type ($n \ge 2$) carries a canonical $O(\widetilde{\Lambda})$-orbit $[\iota_X]$ of primitive isometric embeddings $\iota_X : H^2(X, \mathbb{Z}) \hookrightarrow \widetilde{\Lambda} := U^{\oplus 4} \oplus E_8(-1)^{\oplus 2}$ with orthogonal complement $\mathbb{Z} v$, $v^2 = 2n-2$. An orientation-preserving isometry $g \in O^+(H^2(X_1, \mathbb{Z}), H^2(X_2, \mathbb{Z}))$ is a parallel-transport operator iff $\iota_{X_2} \circ g \in O(\widetilde{\Lambda}) \cdot \iota_{X_1}$. In particular, $\mathrm{Mon}^2(X) = \ker\bigl(O^+(H^2(X, \mathbb{Z})) \to O(A_{L_n}, q_{L_n}) / \{\pm 1\}\bigr)$.
- **Bayer–Hassett–Tschinkel (2015, *Ann. Sci. ÉNS* 48, Theorem 1):** For any polarized $(X, h)$ of $\mathrm{K3}^{[n]}$-type ($n \ge 2$), the Mori cone $\overline{\mathrm{NE}}(X) \subset \mathrm{NS}(X)_\mathbb{R}$ is generated by the closure of the positive cone $\overline{\mathcal{C}}_X$ together with the orthogonal projections $\theta^\vee(a)$ of the lattice vectors
  $$\mathcal{W}_X := \bigl\{ a \in \widetilde{\Lambda}_{\mathrm{alg}} : a^2 \ge -2, \;\; |(a, v)| \le n - 1, \;\; (h, \theta^\vee(a)) > 0 \bigr\},$$
  where $\widetilde{\Lambda}_{\mathrm{alg}} = (\mathbb{Z} v \oplus \mathrm{NS}(X))^{\mathrm{sat}} \subset \widetilde{\Lambda}$.
- **André (1996, *J. Reine Angew. Math.* 476, Theorem 1.6.1) + Charles (2014, *Compos. Math.* 150, Theorem 1) / Poonen–Testa–van Luijk (2015, *Compos. Math.* 151, Theorem 1.2):** The Mumford–Tate conjecture holds for $H^2(X)$ of every projective hyperkähler variety of $\mathrm{K3}^{[n]}$-type (and $\mathrm{Kum}_n$-type) over a number field $K$, rendering $\mathrm{NS}(X_{\overline{\mathbb{Q}}})$ unconditionally computable from defining polynomial equations.
- **Grunewald–Segal (1980, *Ann. of Math.* 112, Theorem A & Algorithms A–B):** Isomorphism, congruence-coset membership, and finite rational polyhedral fundamental domains for arithmetic subgroups of orthogonal groups of integral quadratic forms are unconditionally computable.

**Lemma 2.1 (Discriminant Orthogonal Group of $L_n$).**
*Let $\rho(m)$ denote the number of distinct prime factors of $m \ge 1$. For every $n \ge 2$:*
$$\bigl|O(A_{L_n}, q_{L_n})\bigr| = \begin{cases} 1 & \text{if } n = 2, \\ 2^{\rho(n-1)} & \text{if } n \ge 3. \end{cases}$$
*In particular, $O(A_{L_n}, q_{L_n}) = \{\pm 1\}$ if and only if $n = 2$ or $n - 1$ is a prime power (i.e., $n \in \{2, 3, 4, 5, 6, 8, 9, 10, 12, 14, 17, 18, 20, \dots\}$). The smallest $n$ with $|O(A_{L_n}, q_{L_n})| > 2$ is $n = 7$ ($n - 1 = 6$, $|O(A_{L_7})| = 4$).*

*Proof.* An element $r \in (\mathbb{Z}/(2n-2)\mathbb{Z})^\times$ preserves $q_{L_n}$ iff $r^2 \equiv 1 \pmod{4(n-1)}$. By the Chinese Remainder Theorem on $4(n-1)$: for each odd prime power $p^k \parallel (n-1)$, $r^2 \equiv 1 \pmod{p^k}$ has $2$ solutions ($\pm 1 \pmod{p^k}$); for $2^k \parallel (n-1)$ with $k \ge 1$, $r^2 \equiv 1 \pmod{2^{k+2}}$ has $2$ solutions modulo $2^{k+1}$ ($\pm 1 \pmod{2^{k+1}}$); for $k = 0$ ($n-1$ odd), $r \equiv 1 \pmod 2$ is unique. Thus $|O(A_{L_n}, q_{L_n})| = 2^{\rho(n-1)}$ for $n \ge 3$ and $1$ for $n = 2$. $\square$

### 2.2 Effective BHT Wall-and-Chamber Graph and Decidability Theorems

**Lemma 2.2 (Exactness and Boundedness of the BHT Wall Decomposition).**
*Let $(X, h)$ be a polarized $\mathrm{K3}^{[n]}$-type manifold ($n \ge 2$) with algebraic Mukai lattice $\widetilde{\Lambda}_{\mathrm{alg}}$. Define the set of BHT walls*
$$\mathcal{H}_{\mathrm{BHT}}(X) := \bigl\{ \theta^\vee(a)^\perp \cap \mathcal{C}_X : a \in \widetilde{\Lambda}_{\mathrm{alg}}, \;\; a^2 \ge -2, \;\; |(a, v)| \le n - 1, \;\; \theta^\vee(a)^2 < 0 \bigr\}.$$
*Then:*
1. *Every wall vector satisfies the explicit negative-square bound $-\frac{n+3}{2} \le \theta^\vee(a)^2 < 0$.*
2. *No wall in $\mathcal{H}_{\mathrm{BHT}}(X)$ intersects $\mathrm{Amp}(X)$, and $\mathrm{Amp}(X)$ is precisely the connected component of $\mathcal{C}_X \setminus \bigcup \mathcal{H}_{\mathrm{BHT}}(X)$ containing $h$.*

*Proof.*
(1) From the orthogonal decomposition $a = \theta^\vee(a) + \frac{(a, v)}{2n-2} v$ in $\widetilde{\Lambda}_\mathbb{Q}$ with $v^2 = 2n-2$,
$$\theta^\vee(a)^2 = a^2 - \frac{(a, v)^2}{2n-2} \ge -2 - \frac{(n-1)^2}{2(n-1)} = -\frac{n+3}{2}.$$
(2) Suppose $a \in \widetilde{\Lambda}_{\mathrm{alg}}$ satisfies $a^2 \ge -2$, $|(a, v)| \le n-1$, and $\theta^\vee(a)^2 < 0$ (so $\theta^\vee(a) \neq 0$). Since $\mathrm{Amp}(X)$ is an open cone in $\mathrm{NS}(X)_\mathbb{R}$, we may perturb $h$ to an ample class $h' \in \mathrm{Amp}(X) \cap \mathrm{NS}(X)$ with $(h', \theta^\vee(a)) \neq 0$; replacing $a$ by $-a$ if necessary, $(h', \theta^\vee(a)) > 0$. By Bayer–Hassett–Tschinkel (2015, Theorem 1) applied to $(X, h')$, we have $\theta^\vee(a) \in \overline{\mathrm{NE}}(X) \setminus \{0\}$. By Kleiman's ampleness criterion, $(x, \theta^\vee(a)) > 0$ for every $x \in \mathrm{Amp}(X)$. Conversely, any $a \in \mathcal{W}_X$ with $\theta^\vee(a)^2 \ge 0$ lies in $\overline{\mathcal{C}}_X \setminus \{0\}$ and is automatically positive on all of $\mathcal{C}_X$. Hence $\mathrm{Amp}(X)$ is the exact connected component of $\mathcal{C}_X \setminus \bigcup \mathcal{H}_{\mathrm{BHT}}(X)$ containing $h$. $\square$

**Theorem 2.3 (Unconditional Decidability for Prime-Power $n - 1$ Unmarked $\mathrm{K3}^{[n]}$ and All $n \ge 2$ Mukai-Marked $\mathrm{K3}^{[n]}$).**
1. *For every integer $n \ge 2$ such that $n - 1$ is a prime power (including $n = 2, 3, 4, 5, 6, 8, 9, 10, 12, \dots$), **both birational equivalence ($X_1 \approx_{\mathrm{bir}} X_2$) and isomorphism ($X_1 \cong X_2$)** for **unmarked** smooth projective $\mathrm{K3}^{[n]}$-type hyperkähler manifolds over $\overline{\mathbb{Q}}$ are unconditionally decidable.*
2. *For **every** integer $n \ge 2$ (including $n = 7, 11, 13, \dots$), **both birational equivalence and isomorphism** for smooth projective $\mathrm{K3}^{[n]}$-type hyperkähler manifolds over $\overline{\mathbb{Q}}$ equipped with their canonical Markman–Mukai embedding orbits $[\iota_{X_1}], [\iota_{X_2}]$ are unconditionally decidable.*

*Proof.*
Given smooth projective $X_1, X_2 \subset \mathbb{P}^{N_i}$ of $\mathrm{K3}^{[n]}$-type defined over a number field $K \subset \overline{\mathbb{Q}}$, with explicit ample hyperplane classes $h_i = c_1(\mathcal{O}_{X_i}(1))$:

**Step 1 (Effective Lattice and Period Extraction).**
Compute the integral cohomology $H^2(X_i, \mathbb{Z}) \cong \mathbb{Z}^{23}$ and top cup-product form $\int_{X_i} \alpha^{2n} = (2n-1)!! \, q_{X_i}(\alpha)^n$ via effective triangulation of the real algebraic manifold $X_i(\mathbb{C})$ (Hironaka / Collins CAD), recovering the integral BBF lattice $(H^2(X_i, \mathbb{Z}), q_{X_i})$. Compute the exact Néron–Severi lattice $\mathrm{NS}(X_i) \subset H^2(X_i, \mathbb{Z})$ and transcendental lattice $T(X_i) = \mathrm{NS}(X_i)^\perp$ unconditionally via André (1996) + Charles (2014) / Poonen–Testa–van Luijk (2015). Compute the holomorphic $2$-form period line $[\sigma_i] = H^{2,0}(X_i) \subset T(X_i)_\mathbb{C}$ to arbitrary certified precision via effective algebraic de Rham cohomology and certified numerical integration.

**Step 2 (Finite Candidate Pool $\mathcal{F}$ via the Positive-Definite Weil Metric).**
Let $P_i := (H^{2,0}(X_i) \oplus H^{0,2}(X_i)) \cap T(X_i)_\mathbb{R}$ be the oriented positive-definite $2$-plane in $T(X_i)_\mathbb{R}$, and define the positive-definite Weil/Hodge quadratic form
$$Q_i^+(w) := q_{X_i}(w_{P_i}) - q_{X_i}(w_{P_i^\perp}) \qquad (w \in T(X_i)_\mathbb{R}).$$
Every Hodge isometry $g_T : T(X_1) \xrightarrow{\sim} T(X_2)$ preserves $P_i$ and $P_i^\perp$, hence is an isometry $(T(X_1), Q_1^+) \xrightarrow{\sim} (T(X_2), Q_2^+)$. Using certified interval arithmetic on $\sigma_1, \sigma_2$, compute explicit upper bounds $B_j \in \mathbb{Q}_{>0}$ on $Q_1^+(e_j)$ for a $\mathbb{Z}$-basis $\{e_j\}$ of $T(X_1)$ and a positive-definite lower bound on $Q_2^+$, yielding an explicit **finite** set $\mathcal{F} \subset \mathrm{Isom}_{\mathbb{Z}}(T(X_1), T(X_2))$ containing all orientation-preserving Hodge isometries $T(X_1) \xrightarrow{\sim} T(X_2)$.

**Step 3 (Exact Lattice Extension Test for Each $g_T \in \mathcal{F}$).**
For each $g_T \in \mathcal{F}$:
- *(Birationality extension):* By Nikulin's glueing theorem and Markman (2011, Theorem 9.8), $g_T$ extends to an orientation-preserving parallel-transport operator $g : H^2(X_1, \mathbb{Z}) \xrightarrow{\sim} H^2(X_2, \mathbb{Z})$ iff there exists an isometry $g_N : \mathrm{NS}(X_1) \xrightarrow{\sim} \mathrm{NS}(X_2)$ mapping $\mathcal{C}_{X_1} \to \mathcal{C}_{X_2}$ that satisfies the finite discriminant-group congruence dictated by $g_T$ (and, when $n-1$ is not a prime power, matches the Mukai embedding orbits $[\iota_{X_1}] \mapsto [\iota_{X_2}]$; when $n - 1$ is a prime power, Lemma 2.1 shows $O(A_{L_n}) = \{\pm 1\}$, so this orbit condition is automatic!). By Grunewald–Segal (1980, Theorem A), deciding existence of $g_N$ — and producing one explicit parallel-transport extension $g_0$ when it exists — is unconditionally decidable.
- *(Isomorphism / ample-cone extension):* When a parallel-transport extension $g_0$ exists, every other parallel-transport extension of $g_T$ has the form $\gamma \circ g_0$ with $\gamma \in G_2 := \{ \gamma \in \mathrm{Mon}^2(X_2) : \gamma|_{T(X_2)} = \mathrm{id} \} \subseteq O^+(\mathrm{NS}(X_2))$, an explicit congruence subgroup of $O^+(\mathrm{NS}(X_2))$. Thus $g_T$ extends to an ample-preserving parallel-transport operator iff $G_2 \cdot g_0(h_1)$ intersects $\mathrm{Amp}(X_2)$.
  Compute a finite rational polyhedral fundamental domain $\mathcal{D} \subset \overline{\mathcal{C}}_{X_2}$ for $G_2$ together with its finite set of side-pairing elements (Grunewald–Segal 1980, Algorithm A). By Lemma 2.2(1), the $G_2$-invariant wall arrangement $\mathcal{H}_{\mathrm{BHT}}(X_2)$ has bounded negative square $-\frac{n+3}{2} \le \theta^\vee(a)^2 < 0$, so only finitely many walls of $\mathcal{H}_{\mathrm{BHT}}(X_2)$ intersect $\mathcal{D}$ (including finitely many passing through cusps modulo parabolic stabilizers), and they are effectively computable. Cutting $\mathcal{D}$ along these walls decomposes $\mathcal{D}$ into finitely many rational polyhedral pieces $P_1, \dots, P_M$. Form the finite graph $\mathcal{G}$ on $\{P_1, \dots, P_M\}$ joining $P_i$ and $P_j$ whenever they share a codimension-$1$ face (interior to $\mathcal{D}$ or glued by a side-pairing of $G_2$) that is **not** a wall in $\mathcal{H}_{\mathrm{BHT}}(X_2)$. By Lemma 2.2(2), $G_2 \cdot g_0(h_1)$ intersects $\mathrm{Amp}(X_2)$ iff the $G_2$-reduced translates $\gamma_1(g_0(h_1)) \in \mathcal{D}$ and $\gamma_2(h_2) \in \mathcal{D}$ lie in pieces belonging to the **same connected component** of $\mathcal{G}$!

**Step 4 (Two-Sided Halting Architecture).**
Let $\mathcal{F}_{\mathrm{ext}} \subseteq \mathcal{F}$ be the finite subset of candidates passing Step 3 (for birationality, resp. isomorphism). Run two semi-algorithms in parallel:
- **YES-branch ($\Sigma^0_1$):** Enumerate rational maps $f : X_1 \dashrightarrow X_2$, $g : X_2 \dashrightarrow X_1$ (resp. morphisms) over $\overline{\mathbb{Q}}$ and verify $f \circ g = \mathrm{id}$, $g \circ f = \mathrm{id}$ via Gröbner bases.
- **NO-branch:** Increase certified numerical precision on $\sigma_1, \sigma_2$ and eliminate each $g_T \in \mathcal{F}_{\mathrm{ext}}$ as soon as interval arithmetic certifies $g_T(\sigma_1) \wedge \sigma_2 \neq 0$ in $\bigwedge^2 T(X_2)_\mathbb{C}$. Halt and output NO if every $g_T \in \mathcal{F}_{\mathrm{ext}}$ is eliminated.

By Verbitsky–Markman's Global Torelli Theorem: if $X_1 \approx_{\mathrm{bir}} X_2$ (resp. $X_1 \cong X_2$), the YES-branch halts; if not, then no $g_T \in \mathcal{F}_{\mathrm{ext}}$ can be a Hodge isometry, so $g_T(\sigma_1) \wedge \sigma_2 \neq 0$ for every $g_T \in \mathcal{F}_{\mathrm{ext}}$, and the NO-branch halts in finite time. $\square$

### 2.3 Honest Open Boundaries: Unmarked $\mathrm{K3}^{[n]}$ ($n \ge 7$ non-prime-power) and Unmarked $\mathrm{Kum}_n$-Type

1. **Unmarked $\mathrm{K3}^{[n]}$-type when $n - 1$ has $\ge 2$ distinct prime factors (first case $n = 7$):** The sole remaining step is effectively computing the finite $2^{\rho(n-1)-1}$-valued Markman–Mukai orbit $[\iota_X]$ directly from the polynomial equations of $X$ (e.g., via integral constraints on the full cohomology ring $H^*(X, \mathbb{Z})$ and $c_2(X)$).
2. **Unmarked $\mathrm{Kum}_2$-type (and $\mathrm{Kum}_n$-type):** By Mongardi (2016, *Algebraic Geometry* 3, Theorem 2.3) and Markman (2023, *J. Eur. Math. Soc.*, Theorem 1.4), $\mathrm{Mon}^2(\mathrm{Kum}_2) = \ker(\chi : O^+(H^2(X, \mathbb{Z})) \to \{\pm 1\})$ has index $2$ in $O^+(H^2(X, \mathbb{Z}))$, governed by the orientation/spin representation on $H^3(X, \mathbb{Z}) \cong \mathbb{Z}^8$. For **marked** $\mathrm{Kum}_n$-type ($n \ge 2$), the exact same algorithm as Theorem 2.3 (using Mongardi 2015 / Yoshioka 2016 wall divisors) gives unconditional decidability; upgrading to **unmarked** $\mathrm{Kum}_2$-type reduces to effectively extracting this index-$2$ Markman–Mongardi parallel-transport coset from $H^*(X, \mathbb{Z})$.

---

## Part III: Algorithmic Classification of 3-Dimensional Artin–Schelter Regular Algebras

### 3.1 Background: Artin–Schelter, Artin–Tate–Van den Bergh, and Zhang Twists

For arbitrary finitely presented connected graded algebras, equivalence of noncommutative projective schemes $\mathrm{QGr}(A_1) \simeq \mathrm{QGr}(A_2)$ is $\Sigma^0_1$-complete. In sharp contrast, we show that the foundational geometric class of **$3$-dimensional Artin–Schelter (AS) regular algebras generated in degree $1$** over $\overline{\mathbb{Q}}$ (Artin–Schelter 1987, *Adv. Math.* 66; Artin–Tate–Van den Bergh 1990, *Grothendieck Festschrift* I, pp. 33–85; 1991, *Invent. Math.* 106) admits unconditional decision procedures.

By Artin–Schelter (1987, Theorem 1.5), every $3$-dimensional AS-regular algebra $A = T(V)/(R)$ generated in degree $1$ over $\overline{\mathbb{Q}}$ is either:
- **Type Q (Quadratic):** $\dim V = 3$, $\dim R = 3$ with $R \subset V^{\otimes 2}$, Hilbert series $(1-t)^{-3}$ (noncommutative $\mathbb{P}^2$s, including all $3$-dimensional Sklyanin algebras).
- **Type C (Cubic):** $\dim V = 2$, $\dim R = 2$ with $R \subset V^{\otimes 3}$, Hilbert series $(1-t)^{-2}(1-t^2)^{-1}$ (noncommutative $\mathbb{P}^1 \times \mathbb{P}^1$s).

**Theorem 3.1 (Decidability of Graded Algebra Isomorphism).**
*Given two $3$-dimensional AS-regular algebras $A_1 = T(V_1)/(R_1)$ and $A_2 = T(V_2)/(R_2)$ generated in degree $1$ over $\overline{\mathbb{Q}}$ (Type Q or Type C), deciding whether $A_1 \cong_{\mathrm{gr}} A_2$ as graded $\overline{\mathbb{Q}}$-algebras is unconditionally decidable.*

*Proof.* A graded algebra isomorphism $\phi : A_1 \xrightarrow{\sim} A_2$ exists iff $\dim V_1 = \dim V_2 = d \in \{2, 3\}$ (same type, relation degree $r \in \{2, 3\}$) and there exists $\phi_1 \in \mathrm{GL}(V_1, V_2)$ such that $\phi_1^{\otimes r}(R_1) = R_2$ inside $V_2^{\otimes r}$. Expressing $\phi_1^{\otimes r}(R_1) \subseteq R_2$ via the vanishing of determinants against a basis of $R_2^\perp$ and enforcing $\det(\phi_1) \cdot y = 1$ yields a finite system of polynomial equations over $\overline{\mathbb{Q}}$, which is unconditionally decidable by Hilbert's Nullstellensatz and Buchberger's Gröbner basis algorithm. $\square$

### 3.2 Unconditional Decidability of $\mathrm{Gr}(A_1) \simeq \mathrm{Gr}(A_2)$ (Zhang-Twist / Polarized $\mathrm{QGr}$-Equivalence)

By Zhang (1996, *Proc. London Math. Soc.* (3) 72, Theorems 1.1 and 3.5), for connected graded algebras $A_1, A_2$ generated in degree $1$:
$$\mathrm{Gr}(A_1) \simeq \mathrm{Gr}(A_2) \iff (\mathrm{QGr}(A_1), \mathcal{O}_1, s_1) \simeq (\mathrm{QGr}(A_2), \mathcal{O}_2, s_2) \iff A_2 \cong_{\mathrm{gr}} A_1^\tau$$
for a normalized algebraic twisting system $\tau = \{\tau_n\}_{n \in \mathbb{Z}}$ ($\tau_0 = \mathrm{id}$) on $A_1$.

Let $A_1 = T(V_1)/(R_1)$ be a $3$-dimensional **quadratic** AS-regular algebra over $\overline{\mathbb{Q}}$. By Artin–Tate–Van den Bergh (1990), its point scheme $E_1 \subset \mathbb{P}(V_1^*) \cong \mathbb{P}^2$ and automorphism $\sigma_1 \in \mathrm{Aut}(E_1)$ are effectively computable from the $3 \times 3$ matrix $M(x)$ of linear forms representing $R_1$: $E_1 = V(\det M(x))$ (either $\mathbb{P}^2$ or a cubic divisor in $\mathbb{P}^2$), and the graph $\Gamma_{\sigma_1} = \{(p, \sigma_1(p)) : p \in E_1\} \subset \mathbb{P}^2 \times \mathbb{P}^2$ is the exact zero locus of $R_1$. Let $G_{E_1} := \mathrm{Aut}_{\mathbb{P}^2}(E_1) \subseteq \mathrm{PGL}_3(\overline{\mathbb{Q}})$ be the closed linear algebraic subgroup of projective linear transformations preserving $E_1$.

**Lemma 3.2 (Exact Twisting-System Cocycle Criterion for Quadratic 3D AS-Regular Algebras).**
*Let $A_1 = T(V_1)/(R_1)$ be a $3$-dimensional quadratic AS-regular algebra with point scheme $E_1 \subset \mathbb{P}^2$ and automorphism $\sigma_1 \in \mathrm{Aut}(E_1)$. A linear map $g_1 \in \mathrm{GL}(V_1)$ (inducing $a_1 := g_1^* \in \mathrm{PGL}_3(\overline{\mathbb{Q}})$) is the degree-$1$ component of a normalized twisting system $\tau = \{\tau_n\}$ on $A_1$ **if and only if** $a_1$ lies in the closed algebraic subgroup*
$$H_\infty(E_1, \sigma_1) := \bigcap_{k \in \mathbb{Z}} \sigma_1^{-k} G_{E_1} \sigma_1^k \subseteq G_{E_1}.$$
*In that case, the twisted algebra $A_1^\tau$ is canonically $T(V_1)/\bigl((\mathrm{id}_{V_1} \otimes g_1^{-1})(R_1)\bigr)$.*

*Proof.*
By Zhang (1996, Definition 2.1 & Proposition 2.4), a normalized twisting system $\tau = \{\tau_n\}$ on $A_1$ is determined by its degree-$1$ restrictions $g_n := \tau_n|_{V_1} \in \mathrm{GL}(V_1)$ ($g_0 = \mathrm{id}$), which define a unique twisting system $\widetilde{\tau}_n$ on the free tensor algebra $T(V_1)$ via
$$\widetilde{\tau}_n(v_1 \otimes \dots \otimes v_m) = g_n(v_1) \otimes (g_{n+1} g_1^{-1})(v_2) \otimes \dots \otimes (g_{n+m-1} g_{m-1}^{-1})(v_m).$$
This twisting system descends to $A_1 = T(V_1)/(R_1)$ iff $\widetilde{\tau}_n$ preserves the two-sided ideal $(R_1)$ for all $n \in \mathbb{Z}$, which is equivalent to
$$\bigl((g_{n+k} g_k^{-1}) \otimes (g_{n+k+1} g_{k+1}^{-1})\bigr)(R_1) = R_1 \qquad \forall n, k \in \mathbb{Z}.$$
Since $R_1 = H^0(\mathbb{P}^2 \times \mathbb{P}^2, \mathcal{I}_{\Gamma_{\sigma_1}}(1, 1))$ is uniquely determined by $\Gamma_{\sigma_1}$ (Artin–Tate–Van den Bergh 1990), setting $a_m := g_m^* \in \mathrm{PGL}_3(\overline{\mathbb{Q}})$ (contravariant, so $(g_{n+k} g_k^{-1})^* = a_k^{-1} a_{n+k}$), this holds iff $a_k^{-1} a_{n+k} \in G_{E_1}$ and
$$a_{k+1}^{-1} a_{n+k+1} = \sigma_1 \circ (a_k^{-1} a_{n+k}) \circ \sigma_1^{-1} \qquad \text{on } E_1, \quad \forall n, k \in \mathbb{Z}.$$
Setting $k = 0$ ($a_0 = \mathrm{id}$) gives the recurrence $a_{n+1} = a_1 \sigma_1 a_n \sigma_1^{-1}$, whose unique solution is
$$a_n = (a_1 \sigma_1)^n \sigma_1^{-n} = a_1 (\sigma_1 a_1 \sigma_1^{-1}) \cdots (\sigma_1^{n-1} a_1 \sigma_1^{-(n-1)}).$$
Substituting this into $a_k^{-1} a_{n+k}$ yields the exact cocycle identity:
$$a_k^{-1} a_{n+k} = \sigma_1^k (a_1 \sigma_1)^{-k} (a_1 \sigma_1)^{n+k} \sigma_1^{-(n+k)} = \sigma_1^k (a_1 \sigma_1)^n \sigma_1^{-n} \sigma_1^{-k} = \sigma_1^k a_n \sigma_1^{-k}.$$
Consequently, $a_{k+1}^{-1} a_{n+k+1} = \sigma_1 (a_k^{-1} a_{n+k}) \sigma_1^{-1}$ holds **identically** for all $n, k \in \mathbb{Z}$, and the sole condition for $\{a_n\}$ to descend to $A_1$ is $\sigma_1^k a_n \sigma_1^{-k} \in G_{E_1}$ for all $n, k \in \mathbb{Z}$, which (since $a_n$ is a product of conjugates $\sigma_1^j a_1 \sigma_1^{-j}$) is equivalent to $\sigma_1^k a_1 \sigma_1^{-k} \in G_{E_1}$ for all $k \in \mathbb{Z}$, i.e., $a_1 \in H_\infty(E_1, \sigma_1)$. Finally, the twisted multiplication $x \star y = x \cdot g_1(y)$ on $V_1 \otimes V_1$ has relation space $(\mathrm{id}_{V_1} \otimes g_1^{-1})(R_1)$. $\square$

**Theorem 3.3 (Unconditional Decidability of $\mathrm{Gr}(A_1) \simeq \mathrm{Gr}(A_2)$ for All 3D Quadratic AS-Regular Algebras).**
*Given any two $3$-dimensional quadratic Artin–Schelter regular algebras $A_1, A_2$ over $\overline{\mathbb{Q}}$, deciding whether $\mathrm{Gr}(A_1) \simeq \mathrm{Gr}(A_2)$ (equivalently, whether $A_2$ is isomorphic to a Zhang twist of $A_1$, or whether $(\mathrm{QGr}(A_1), \mathcal{O}_1, s_1) \simeq (\mathrm{QGr}(A_2), \mathcal{O}_2, s_2)$) is unconditionally decidable.*

*Proof.*
Compute the point scheme $E_1 \subset \mathbb{P}^2$ and automorphism $\sigma_1 \in \mathrm{Aut}(E_1)$ from $R_1$ via Gröbner bases. We compute the closed algebraic subgroup $H_\infty(E_1, \sigma_1) \subseteq G_{E_1} \subseteq \mathrm{PGL}_3(\overline{\mathbb{Q}})$ in all three geometric cases:
1. **Linear case ($E_1 = \mathbb{P}^2$):** $G_{E_1} = \mathrm{PGL}_3(\overline{\mathbb{Q}})$, so $H_\infty = \mathrm{PGL}_3(\overline{\mathbb{Q}})$ (indeed, every linear Type Q algebra is a Zhang twist of $\overline{\mathbb{Q}}[x, y, z]$).
2. **Smooth elliptic curve ($E_1 \subset \mathbb{P}^2$ smooth cubic, including all 3D Sklyanin algebras):** By Artin–Tate–Van den Bergh (1990), $\sigma_1(P) = P + \tau_1$ is a translation on $E_1$, and $G_{E_1} = E_1[3] \rtimes \mathrm{Aut}(E_1, O)$ is an explicit finite group of order $18, 36,$ or $54$. For $\psi(P) = \zeta P + t \in G_{E_1}$, $\sigma_1^k \psi \sigma_1^{-k}(P) = \zeta P + t + k(1 - \zeta)\tau_1 \in G_{E_1}$ for all $k \in \mathbb{Z}$ iff $(1 - \zeta)\tau_1 \in E_1[3]$. Thus $H_\infty(E_1, \sigma_1)$ is computed explicitly in at most $54$ elliptic-curve group-law checks! (In particular, for two Sklyanin algebras $S(E_1, \tau_1)$ and $S(E_2, \tau_2)$, $\mathrm{Gr}(S_1) \simeq \mathrm{Gr}(S_2)$ iff there exists an isomorphism $\alpha : (E_1, O_1) \xrightarrow{\sim} (E_2, O_2)$ with $\alpha(\tau_1) - \tau_2 \in E_2[3]$.)
3. **Singular cubic divisor ($E_1 \subset \mathbb{P}^2$ singular or reducible cubic):** In every singular cubic case (nodal cubic, cuspidal cubic, conic + line, triangle, double line + line, triple line), $\mathrm{Aut}(E_1)$ is a finite-dimensional linear algebraic group and $G_{E_1} \subseteq \mathrm{Aut}(E_1)$ is an explicit closed algebraic subgroup. Form the descending chain of closed algebraic subgroups
   $$H_N := \bigcap_{k = -N}^{N} \sigma_1^{-k} G_{E_1} \sigma_1^k \subseteq G_{E_1} \qquad (N = 0, 1, 2, \dots).$$
   By Noetherianity of the Zariski topology on $G_{E_1}$, this chain stabilizes at some finite $N$ with $H_{N+1} = H_N$ (certified effectively by radical-ideal equality via Gröbner bases). Whenever $H_{N+1} = H_N$, we have $\sigma_1 H_N \sigma_1^{-1} = H_N$, whence $H_\infty(E_1, \sigma_1) = H_N$.

Once the defining equations of $H_\infty(E_1, \sigma_1) \subseteq \mathrm{PGL}_3(\overline{\mathbb{Q}})$ are computed, by Zhang (1996) and Lemma 3.2 we have $\mathrm{Gr}(A_1) \simeq \mathrm{Gr}(A_2)$ iff there exist $g_1 \in \mathrm{GL}_3(\overline{\mathbb{Q}})$ with $g_1^* \in H_\infty(E_1, \sigma_1)$ and $\alpha \in \mathrm{GL}_3(\overline{\mathbb{Q}})$ such that
$$(\alpha \otimes \alpha) \circ (\mathrm{id}_{V_1} \otimes g_1^{-1})(R_1) = R_2.$$
This is a finite polynomial system over $\overline{\mathbb{Q}}$, unconditionally decidable by Hilbert's Nullstellensatz and Gröbner bases. $\square$

*(Remark on Unpolarized $\mathrm{QGr}$-Equivalence: Theorem 3.3 decides polarized $\mathrm{QGr}$-equivalence $(\mathrm{QGr}(A_1), \mathcal{O}_1, s_1) \simeq (\mathrm{QGr}(A_2), \mathcal{O}_2, s_2)$. For unpolarized $\mathrm{QGr}(A_1) \simeq \mathrm{QGr}(A_2)$ without preserving the ample pair, generic Sklyanin algebras with infinite-order $\tau$ have rigid $K_0$-structure preserving $\mathcal{O}$ up to shift, whereas finite-order $\tau$ yields Azumaya algebras over $\mathbb{P}^2$ where unpolarized $\mathrm{QGr}$-equivalence involves Brauer equivalence of Azumaya sheaves — a subtle boundary that we leave explicitly distinguished.)*

---

## Part IV: Adversarial Kill Log and Sharp Open Boundaries

1. **Killed Attempt 1 (Using $s\mathbb{Z}[[s]]$ alone to trap variables in $\mathbb{Z}[[s]]$):** Proposition 1.4 gives a clean parameter-free existential definition of $s\mathbb{Z}[[s]]$ in $\mathbb{Z}((s))$, and choosing $t \in s\mathbb{Z}[[s]] \cap \mathbb{Z}((s))^\times$ forces $v_s(t) = m \ge 1$. However, requiring $t x_i \in s\mathbb{Z}[[s]]$ fails to prevent poles in $x_i$ because $m$ can be arbitrarily large (e.g., $t = s^{100}, x_i = s^{-10}$). **Resolution:** Replaced completely by the anisotropic quaternary Legendre trap $y_i^2 + z_i^2 + w_i^2 = 7x_i^2 + 2$ (Lemma 1.1), which blocks poles of *any* order without any auxiliary uniformizer $t$.
2. **Killed Attempt 2 (Claiming $\mathrm{Eq}(\mathbb{Z}((s))) \in \Sigma^0_1$ by naive enumeration, or $\mathrm{Eq}(\widehat{\mathcal{M}}_k) \in \Sigma^0_1$):** $\mathbb{Z}((s))$ is uncountable, so $\Sigma^0_1$-membership does not follow from enumerating elements. **Resolution:** Proved $\mathrm{Eq}(\mathbb{Z}((s))) \in \Sigma^0_1$ rigorously via Popescu's General Néron Desingularization ($\mathbb{Z}[s] \to \mathbb{Z}[[s]]$ is regular) and formal smoothness lifting; honestly restricted Theorem 1.3 for $\widehat{\mathcal{M}}_k$ to $\Sigma^0_1$-hardness (undecidability).
3. **Killed Attempt 3 (Assuming $n \ge 4$ already has nontrivial $O(A_{L_n})/\{\pm 1\}$, or using Frobenius polynomials to certify non-Hodge-isometry of $T(X_i)$):** Direct computation shows $O(A_{L_n}) = \{\pm 1\}$ holds for all prime-power $n - 1$, including $n = 2, 3, 4, 5, 6$, with $n = 7$ as the first nontrivial case! Moreover, two non-isometric transcendental lattices in the same $\mathbb{Q}$-isogeny class share identical Frobenius polynomials at every prime, so $\ell$-adic Frobenius polynomials cannot refute $T(X_1) \cong_{\mathrm{Hdg}} T(X_2)$. **Resolution:** Replaced by the positive-definite Weil metric finite candidate ball $\mathcal{F}$ + certified interval elimination of $g_T(\sigma_1) \wedge \sigma_2 \neq 0$ + two-sided halting.
4. **Killed Attempt 4 (Confusing $\mathrm{Gr}(A_1) \simeq \mathrm{Gr}(A_2)$ with unpolarized $\mathrm{QGr}(A_1) \simeq \mathrm{QGr}(A_2)$ for finite-order Sklyanin algebras, or dropping contravariance in the twisting cocycle):** Reversing composition order in $g_n^*$ initially produced a spurious conjugation discrepancy in the twisting-system descent check; restoring contravariance yielded the exact cocycle identity $a_k^{-1} a_{n+k} = \sigma_1^k a_n \sigma_1^{-k}$. We also explicitly separated polarized $\mathrm{QGr}$-equivalence (decided unconditionally by Theorem 3.3) from unpolarized $\mathrm{QGr}$-equivalence in the finite-order Azumaya regime.

---

## References

- Y. André, *On the Shafarevich and Tate conjectures for hyperkähler varieties*, J. Reine Angew. Math. **476** (1996), 199–226.
- M. Artin and W. F. Schelter, *Graded algebras of global dimension 3*, Adv. Math. **66** (1987), 171–216.
- M. Artin, J. Tate, and M. Van den Bergh, *Some algebras associated to automorphisms of elliptic curves*, in: The Grothendieck Festschrift, Vol. I, Progr. Math. **86**, Birkhäuser (1990), 33–85.
- M. Artin, J. Tate, and M. Van den Bergh, *Modules over regular algebras of dimension 3*, Invent. Math. **106** (1991), 335–388.
- M. Artin and J. J. Zhang, *Noncommutative projective schemes*, Adv. Math. **109** (1994), 228–287.
- A. Bayer, B. Hassett, and Y. Tschinkel, *Mori cones of holomorphic symplectic varieties of K3 type*, Ann. Sci. Éc. Norm. Supér. (4) **48** (2015), 941–950.
- F. Bittner, *The universal Euler characteristic for varieties of characteristic zero*, Compos. Math. **140** (2004), 1011–1032.
- F. Charles, *On the Picard number of K3 surfaces over number fields*, Compos. Math. **150** (2014), 1–18.
- F. Grunewald and D. Segal, *Some general algorithms. I: Arithmetic groups*, Ann. of Math. (2) **112** (1980), 531–583.
- E. Markman, *A survey of Torelli and monodromy results for holomorphic-symplectic varieties*, in: Complex and Differential Geometry, Springer Proc. Math. **8** (2011), 257–322 (arXiv:1101.4606).
- E. Markman, *The monodromy of generalized Kummer varieties and algebraic cycles on their intermediate Jacobians*, J. Eur. Math. Soc. (JEMS) **25** (2023), 231–321 (arXiv:1805.11574).
- G. Mongardi, *On the monodromy of irreducible symplectic manifolds*, Algebraic Geometry **3** (2016), 385–391.
- I. Mori, *Noncommutative projective schemes and point schemes*, in: Algebras, Rings and their Representations, World Scientific (2006), 199–215.
- B. Poonen, D. Testa, and R. van Luijk, *Computing Néron–Severi groups and cycle class groups*, Compos. Math. **151** (2015), 713–734.
- D. Popescu, *General Néron desingularization and approximation*, Nagoya Math. J. **104** (1986), 85–115.
- M. Verbitsky, *Mapping class group and a global Torelli theorem for hyperkähler manifolds*, Duke Math. J. **162** (2013), 2929–2986.
- J. J. Zhang, *Twisted graded algebras and equivalences of graded categories*, Proc. London Math. Soc. (3) **72** (1996), 281–311.
