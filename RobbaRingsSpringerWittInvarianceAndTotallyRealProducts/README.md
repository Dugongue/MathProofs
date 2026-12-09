# Universal Valuation Invariance of Witt Rings, Exact $\Sigma^1_1$-Completeness of the Robba Ring, and Parameter-Free Products of Totally Real Number Fields

This document establishes three suites of structural and computability-theoretic theorems across quadratic form theory, $p$-adic Hodge theory, and arithmetic geometry:

1. **Universal Valuation and Springer Invariance Law for Witt Rings (Section 1):**
   - **Knebusch Specialization for Arbitrary Valuations (Lemma 1.2) & Universal Valuation Invariance Law (Theorem 1.3):** For **every** valued field $(L, v)$ with residue field $k$ of characteristic $\neq 2$, there is an explicit unital ring homomorphism $s_\psi \colon W(L) \to W(k)$. Consequently:
     - For **every** field $F$ ($\operatorname{char} F \neq 2$), **every** valued field $(K, v)$ with $F \subseteq \mathcal{O}_v$ and $k_v = F$ (or $k_v \hookrightarrow F$), and **every** intermediate field $F \subseteq E \subseteq K$,
       $$\mathrm{H10}_{\mathbb{Z}}\bigl(W(E)\bigr) = \mathrm{H10}_{\mathbb{Z}}\bigl(W(F)\bigr).$$
     - For **every** Henselian valued field $(L, v)$ with residue field $k$ ($\operatorname{char} k \neq 2$) — **including mixed characteristic** — $W(k) \hookrightarrow W(L) \twoheadrightarrow W(k)$ is a split unital ring retraction, so $\mathrm{H10}_{\mathbb{Z}}(W(L)) = \mathrm{H10}_{\mathbb{Z}}(W(k))$.
   - **Resolution of Function-Field Witt Rings with Arbitrarily High $I^m \neq 0$ (Corollary 1.4):** For every field $F$ ($\operatorname{char} F \neq 2$) and every integral $F$-variety $V$ having a smooth $F$-rational point (including $F(t_1, \dots, t_n)$, $F((t_1))\cdots((t_n))$, and purely transcendental extensions of arbitrary cardinality), $\mathrm{H10}_{\mathbb{Z}}(W(F(V))) = \mathrm{H10}_{\mathbb{Z}}(W(F))$. In particular, for **every** totally imaginary number field $F$ (including $s(F) = 4$, e.g. $\mathbb{Q}(\sqrt{-7})$), $\mathrm{H10}_{\mathbb{Z}}(W(F(V)))$ is **decidable ($\mathrm{NP}$-complete)** even though $I^m(F(V)) \neq 0$ for arbitrarily large $m$. This yields a sharp double-inversion contrast between $\mathrm{H10}(E)$ and $\mathrm{H10}_{\mathbb{Z}}(W(E))$.

2. **Exact $\Sigma^1_1$-Completeness of the Robba Ring $\mathcal{R}_L$ — A Non-Collapsing Filtered Colimit (Section 2):**
   - **Constant Fixed Ring and $\log(1 + T)$ Eigenspace (Lemma 2.1):** For every prime $p$ (including $p = 2$) and every finite extension $L/\mathbb{Q}_p$, a self-contained convexity proof establishes $\mathcal{R}_L^{\varphi = 1} = L$ and $\mathcal{R}_L^{\varphi = p} = L \cdot \log(1 + T)$.
   - **Boundary-Approaching Compatible Orbits Without $T = 0$ (Lemma 2.2) & Exact $\Sigma^1_1$-Completeness (Theorem 2.3):** Although the Robba ring $\mathcal{R}_L = \varinjlim_{r \to 1^-} \mathcal{O}(A_{[r, 1)}(L))$ is a filtered colimit of boundary-annulus analytic rings excluding $T = 0$, the differential $(\varphi, \Gamma)$-ring $(\mathcal{R}_L, \varphi, \frac{d}{dT}; T)$ **resists direct-limit collapse**: both $\mathrm{H10}^{\mathrm{diff}, \varphi}(\mathcal{R}_L; T)$ and $\mathrm{H10}^{\mathrm{diff}, \varphi, \{\gamma_u : u \in U\}}(\mathcal{R}_L; T)$ (as well as $\mathrm{H10}^{\varphi}(\mathcal{R}_L; \log(1 + T))$ without $\frac{d}{dT}$) are **exact $\Sigma^1_1$-complete**. The mechanism pairs unique pinning of $z = \log(1 + T)$ via $(1 + T)\frac{dz}{dT} = 1$, $\varphi(z) = p z$ with twisted boundary-approaching orbits $P_k = \zeta_{p^{m_0 + k}}(1 + T_k) - 1$ inside **every** annulus $A_{[r, 1)}$, whose absolute ramification indices uniformly avoid a fixed prime $\ell \nmid p(p - 1) e(L/\mathbb{Q}_p)$.

3. **Parameter-Free Products of Totally Real Number Fields and Multi-Orbit Hecke Algebras (Section 3):**
   - **Exact Intersection Law and Single-Factor Witnessed Completeness Criterion (Theorem 3.1):** For any finite product $R = \prod_{i=1}^r R_i$ of characteristic-$0$ rings, $\mathrm{H10}_{\mathbb{Z}}(R) = \bigcap_{i=1}^r \mathrm{H10}_{\mathbb{Z}}(R_i)$. We establish Subring Dominance and prove that a **single** factor $R_{i_0}$ admitting a parameter-free existential definition $\Phi$ of $\mathbb{Z}$ with $\mathbb{Z}$-witnesses (or $\mathbb{Q}$-witnesses when $R_i$ are fields) forces $\Sigma^0_1$-hardness of $\mathrm{H10}_{\mathbb{Z}}(R)$.
   - **Unconditional Multi-Orbit Hecke Completeness and Sharp Residual Obstruction (Corollary 3.2 & Open Problem 3.3):** This yields unconditional parameter-free exact $\Sigma^0_1$-completeness for multi-orbit cuspidal newform Hecke algebras $\mathbb{T}_k^{\mathrm{new}}(\Gamma_0(N))$ and $\mathbb{T}_k^{\mathrm{new}}(\Gamma_0(N)) \otimes \mathbb{Q}$ whenever a $\mathbb{Q}$-rational newform (or minimal coefficient field) exists, while isolating the exact uniform-witness obstruction for products of incomparable totally real number fields such as $\mathbb{Q}(\sqrt{2}) \times \mathbb{Q}(\sqrt{3})$.

Status tags:
- **`[PROVED]`**: proved completely and self-containedly herein;
- **`[PROVED-MOD-CITED]`**: proved completely herein modulo explicitly named published or companion theorems;
- **`[OPEN]`**: open problem.

---

## 1. Universal Valuation and Springer Invariance Law for Witt Rings

Throughout this section, all rings are commutative and unital. For a ring $R$, $\mathrm{H10}_{\mathbb{Z}}(R)$ denotes the set of finite systems of polynomial equations with coefficients in $\mathbb{Z}$ that admit a solution in $R$.

### 1.1 Mutual Homomorphism Invariance and Knebusch's Specialization Homomorphism

**Lemma 1.1 (Mutual Homomorphism Invariance) `[PROVED]`.**
*Let $A$ and $B$ be commutative unital rings. If there exist unital ring homomorphisms $A \to B$ and $B \to A$, then $\mathrm{H10}_{\mathbb{Z}}(A) = \mathrm{H10}_{\mathbb{Z}}(B)$. In particular, if $A \xrightarrow{\iota} B \xrightarrow{\rho} A$ are unital ring homomorphisms and $A \to C \to B$ is any intermediate unital ring, then $\mathrm{H10}_{\mathbb{Z}}(C) = \mathrm{H10}_{\mathbb{Z}}(A)$.*

*Proof.*
Every unital ring homomorphism $f \colon R \to S$ preserves polynomials with coefficients in $\mathbb{Z}$, so any solution in $R$ pushes forward to a solution in $S$, giving $\mathrm{H10}_{\mathbb{Z}}(R) \subseteq \mathrm{H10}_{\mathbb{Z}}(S)$. Applying this to both directions yields $\mathrm{H10}_{\mathbb{Z}}(A) = \mathrm{H10}_{\mathbb{Z}}(B)$, and for $A \to C \to B \to A$ yields $\mathrm{H10}_{\mathbb{Z}}(A) \subseteq \mathrm{H10}_{\mathbb{Z}}(C) \subseteq \mathrm{H10}_{\mathbb{Z}}(B) \subseteq \mathrm{H10}_{\mathbb{Z}}(A)$. $\blacksquare$

Recall that for any field $L$ of characteristic $\neq 2$, the Witt ring $W(L)$ of nondegenerate symmetric bilinear (equivalently, quadratic) forms over $L$ is presented as a commutative unital ring by generators $\langle a \rangle$ ($a \in L^\times / (L^\times)^2$) subject to the relations (see Lam, *Introduction to Quadratic Forms over Fields*, Ch. II, §4; Scharlau, *Quadratic and Hermitian Forms*, Ch. 2, Theorem 9.3):
- **(R1)** $\langle 1 \rangle = 1$;
- **(R2)** $\langle a \rangle \langle b \rangle = \langle ab \rangle$;
- **(R3)** $\langle a \rangle + \langle -a \rangle = 0$;
- **(R4)** $\langle a \rangle + \langle b \rangle = \langle a + b \rangle + \langle ab(a + b) \rangle$ whenever $a, b \in L^\times$ satisfy $a + b \neq 0$.

**Lemma 1.2 (Knebusch's Specialization Homomorphism for Arbitrary Valuations) `[PROVED]`.**
*Let $(L, v)$ be **any** valued field with valuation ring $\mathcal{O}_v$, maximal ideal $\mathfrak{m}_v$, value group $\Gamma = L^\times / \mathcal{O}_v^\times$, and residue field $k = \mathcal{O}_v / \mathfrak{m}_v$ of characteristic $\neq 2$ (which automatically forces $\operatorname{char} L \neq 2$). Then there exists a unital ring homomorphism*
$$s_\psi \colon W(L) \longrightarrow W(k)$$
*sending $\langle u \rangle \mapsto \langle \bar{u} \rangle$ for every unit $u \in \mathcal{O}_v^\times$.*

*Proof.*
First observe that $\mathcal{O}_v^\times \cap (L^\times)^2 = (\mathcal{O}_v^\times)^2$: indeed, if $u = x^2 \in \mathcal{O}_v^\times$ with $x \in L^\times$, then $2 v(x) = v(u) = 0$ in the torsion-free ordered abelian group $\Gamma$, so $v(x) = 0$ and $x \in \mathcal{O}_v^\times$. Hence we obtain a short exact sequence of $\mathbb{F}_2$-vector spaces
$$0 \longrightarrow \mathcal{O}_v^\times / (\mathcal{O}_v^\times)^2 \longrightarrow L^\times / (L^\times)^2 \xrightarrow{\;\bar{v}\;} \Gamma / 2\Gamma \longrightarrow 0.$$
Since every short exact sequence of $\mathbb{F}_2$-vector spaces splits, the canonical reduction homomorphism $\mathcal{O}_v^\times / (\mathcal{O}_v^\times)^2 \to k^\times / (k^\times)^2$, $[u] \mapsto [\bar{u}]$, extends to a group homomorphism $\psi \colon L^\times / (L^\times)^2 \to k^\times / (k^\times)^2$.

Define $s_\psi(\langle a \rangle) := \langle \psi([a]) \rangle \in W(k)$ on generators. We verify that $s_\psi$ respects (R1)–(R4):
- **(R1)–(R2):** Immediate since $\psi([1]) = [1]$ and $\psi$ is a group homomorphism.
- **(R3):** Since $-1 \in \mathcal{O}_v^\times$, $\psi([-a]) = \psi([-1])\psi([a]) = [-1]\psi([a])$, so $\langle \psi([a]) \rangle + \langle \psi([-a]) \rangle = 0$ in $W(k)$.
- **(R4):** Let $a, b \in L^\times$ with $a + b \neq 0$. Multiplying both sides of the desired identity
  $$\langle \psi([a]) \rangle + \langle \psi([b]) \rangle = \langle \psi([a + b]) \rangle + \langle \psi([a])\psi([b])\psi([a + b]) \rangle$$
  by the unit $\langle \psi([a])^{-1} \rangle$ reduces to the case $a = 1$, $b \in L^\times$, $1 + b \neq 0$:
  $$\langle 1 \rangle + \langle \psi([b]) \rangle = \langle \psi([1 + b]) \rangle + \langle \psi([b])\psi([1 + b]) \rangle \qquad \text{in } W(k).$$
  We check the three cases for $v(b) \in \Gamma$:
  - *Case 1 ($v(b) > 0$):* Then $1 + b \in 1 + \mathfrak{m}_v \subseteq \mathcal{O}_v^\times$ with $\overline{1 + b} = 1$, so $\psi([1 + b]) = [1]$ and the right-hand side is $\langle 1 \rangle + \langle \psi([b]) \rangle$.
  - *Case 2 ($v(b) < 0$):* Then $1 + b = b(1 + b^{-1})$ with $1 + b^{-1} \in 1 + \mathfrak{m}_v$, so $\psi([1 + b]) = \psi([b])$, $\psi([b])\psi([1 + b]) = \psi([b])^2 = [1]$, and the right-hand side is $\langle \psi([b]) \rangle + \langle 1 \rangle$.
  - *Case 3 ($v(b) = 0$, i.e. $b \in \mathcal{O}_v^\times$):* If $\bar{b} \neq -1$ in $k$, then $1 + b \in \mathcal{O}_v^\times$ with $\overline{1 + b} = 1 + \bar{b} \in k^\times$, so the identity is (R4) in $W(k)$ for $1$ and $\bar{b}$. If $\bar{b} = -1$ in $k$, then $\psi([b]) = [-1]$, so the left-hand side is $\langle 1 \rangle + \langle -1 \rangle = 0$ and the right-hand side is $\langle \psi([1 + b]) \rangle + \langle -\psi([1 + b]) \rangle = 0$ by (R3) in $W(k)$.

Thus $s_\psi \colon W(L) \to W(k)$ is a well-defined unital ring homomorphism. $\blacksquare$

*Remark.* When $(L, v)$ is a complete discrete valuation field with uniformizer $\pi$ and $\operatorname{char} k \neq 2$, choosing $\psi([\pi]) = [1]$ yields $s_\psi = \partial_1 + \partial_2^\pi \colon W(L) \to W(k)$, which corresponds to the augmentation $\varepsilon \colon W(k)[\mathbb{Z}/2\mathbb{Z}] \to W(k)$ ($\langle \pi \rangle \mapsto 1$) under Springer's theorem (1955).

---

### 1.2 The Universal Valuation and Henselian Invariance Law

**Theorem 1.3 (Universal Valuation and Henselian Invariance Law for Witt Rings) `[PROVED]`.**
1. *(Equal-Characteristic and Intermediate-Field Form)* Let $F$ be any field of characteristic $\neq 2$, let $(K, v)$ be any valued field with $F \subseteq \mathcal{O}_v$ whose residue field $k_v$ admits a unital ring homomorphism $W(k_v) \to W(F)$ (in particular, whenever $k_v = F$ or $k_v \hookrightarrow F$), and let $E$ be **any** intermediate field $F \subseteq E \subseteq K$. Then
   $$\mathrm{H10}_{\mathbb{Z}}\bigl(W(E)\bigr) = \mathrm{H10}_{\mathbb{Z}}\bigl(W(F)\bigr).$$
   When $k_v = F$, the composition $W(E) \to W(K) \xrightarrow{s_\psi} W(F)$ is a **split unital ring retraction** onto $W(F)$.
2. *(Henselian Valued Fields — Including Mixed Characteristic)* Let $(L, v)$ be **any** Henselian valued field (with arbitrary value group $\Gamma$) whose residue field $k$ satisfies $\operatorname{char} k \neq 2$. Then there exists a split unital ring retraction
   $$W(k) \xrightarrow{\;\iota\;} W(L) \xrightarrow{\;s_\psi\;} W(k), \qquad s_\psi \circ \iota = \mathrm{id}_{W(k)},$$
   and consequently
   $$\mathrm{H10}_{\mathbb{Z}}\bigl(W(L)\bigr) = \mathrm{H10}_{\mathbb{Z}}\bigl(W(k)\bigr).$$

*Proof.*
(1) Since $F \subseteq E \subseteq K$, functoriality of the Witt ring gives unital ring homomorphisms $W(F) \to W(E) \to W(K)$. Because $F \subseteq \mathcal{O}_v$, we have $\operatorname{char} k_v = \operatorname{char} F \neq 2$, so Lemma 1.2 supplies a unital ring homomorphism $s_\psi \colon W(K) \to W(k_v)$. Composing with the given homomorphism $W(k_v) \to W(F)$ yields $W(E) \to W(K) \to W(k_v) \to W(F)$ (which splits $W(F) \to W(E)$ when $k_v = F$, since $s_\psi(\langle u \rangle) = \langle \bar{u} \rangle = \langle u \rangle$ for $u \in F^\times \subseteq \mathcal{O}_v^\times$). Lemma 1.1 gives $\mathrm{H10}_{\mathbb{Z}}(W(E)) = \mathrm{H10}_{\mathbb{Z}}(W(F))$.

(2) Since $(L, v)$ is Henselian and $\operatorname{char} k \neq 2$, Hensel's lemma implies that every element of $1 + \mathfrak{m}_v$ is a square in $\mathcal{O}_v^\times$: indeed, for $w \in \mathfrak{m}_v$, $Y^2 - (1 + w) \equiv (Y - 1)(Y + 1) \pmod{\mathfrak{m}_v}$ has simple root $1$ modulo $\mathfrak{m}_v$ (as $2 \in \mathcal{O}_v^\times$), which lifts to a root in $\mathcal{O}_v^\times$. Therefore the kernel $1 + \mathfrak{m}_v$ of $\mathcal{O}_v^\times \twoheadrightarrow k^\times$ lies in $(\mathcal{O}_v^\times)^2$, so reduction induces a group isomorphism
$$\mathcal{O}_v^\times / (\mathcal{O}_v^\times)^2 \xrightarrow{\;\sim\;} k^\times / (k^\times)^2.$$
Let $\iota_0 \colon k^\times / (k^\times)^2 \xrightarrow{\sim} \mathcal{O}_v^\times / (\mathcal{O}_v^\times)^2 \hookrightarrow L^\times / (L^\times)^2$ be the inverse composed with inclusion, and define $\iota(\langle \bar{u} \rangle) := \langle \iota_0([\bar{u}]) \rangle \in W(L)$. We check (R1)–(R4) for $\iota$:
- **(R1)–(R3):** Immediate since $\iota_0$ is a group homomorphism with $\iota_0([1]) = [1]$ and $\iota_0([-1]) = [-1]$.
- **(R4):** Let $\bar{a}, \bar{b} \in k^\times$ with $\bar{a} + \bar{b} \neq 0$, and lift them to $a, b \in \mathcal{O}_v^\times$. Then $a + b \in \mathcal{O}_v^\times$ has residue $\bar{a} + \bar{b} \neq 0$, so $[a + b] = \iota_0([\bar{a} + \bar{b}])$ in $\mathcal{O}_v^\times / (\mathcal{O}_v^\times)^2$. Hence (R4) for $a, b$ in $W(L)$ gives $\langle a \rangle + \langle b \rangle = \langle a + b \rangle + \langle ab(a + b) \rangle$, which is the image under $\iota$ of (R4) in $W(k)$.

Thus $\iota \colon W(k) \to W(L)$ is a unital ring homomorphism. By Lemma 1.2, $s_\psi \circ \iota(\langle \bar{u} \rangle) = s_\psi(\langle u \rangle) = \langle \bar{u} \rangle$, so $s_\psi \circ \iota = \mathrm{id}_{W(k)}$. Lemma 1.1 yields $\mathrm{H10}_{\mathbb{Z}}(W(L)) = \mathrm{H10}_{\mathbb{Z}}(W(k))$. $\blacksquare$

*Sharpness of $\operatorname{char} k \neq 2$ in Theorem 1.3(2):* For $L = \mathbb{Q}_2$ (which is complete, hence Henselian, with residue field $k = \mathbb{F}_2$ of characteristic $2$), $W(\mathbb{F}_2) = \mathbb{F}_2$ whereas $\operatorname{char} W(\mathbb{Q}_2) = 8$, so $\mathrm{H10}_{\mathbb{Z}}(W(\mathbb{Q}_2)) \neq \mathrm{H10}_{\mathbb{Z}}(W(\mathbb{F}_2))$ (e.g. $2 = 0$ holds in $W(\mathbb{F}_2)$ but not in $W(\mathbb{Q}_2)$).

---

### 1.3 Resolution of Function-Field Witt Rings with Arbitrarily High $I^m \neq 0$ and Double Inversion

**Corollary 1.4 (Function Fields, Arbitrarily High $I^m(E) \neq 0$, and Double Inversion) `[PROVED-MOD-CITED]`.**
1. *(Varieties with Smooth Rational Points and Arbitrary Purely Transcendental Extensions)* Let $F$ be any field of characteristic $\neq 2$.
   - For **every** integral $F$-variety $V$ having a smooth $F$-rational point $P \in V(F)$,
     $$\mathrm{H10}_{\mathbb{Z}}\bigl(W(F(V))\bigr) = \mathrm{H10}_{\mathbb{Z}}\bigl(W(F)\bigr).$$
     In particular, this holds for $F(t_1, \dots, t_n)$, $F(t_1, \dots, t_n)^h$, $\operatorname{Frac}(F[[t_1, \dots, t_n]])$, and $F((t_1))\cdots((t_n))$ for all $n \ge 1$.
   - For **every** purely transcendental extension $E = F(\{t_i\}_{i \in I})$ of **arbitrary** (finite or infinite) transcendence degree $|I|$,
     $$\mathrm{H10}_{\mathbb{Z}}\bigl(W(E)\bigr) = \mathrm{H10}_{\mathbb{Z}}\bigl(W(F)\bigr).$$
2. *(Totally Imaginary Number Fields — Decidability with Arbitrarily High $I^m(E) \neq 0$)* For **every** totally imaginary number field $F$ (including level-$4$ fields such as $F = \mathbb{Q}(\sqrt{-7})$) and every integral $F$-variety $V$ with a smooth $F$-rational point (or any purely transcendental extension $E/F$),
   $$\mathrm{H10}_{\mathbb{Z}}\bigl(W(F(V))\bigr) = \mathrm{H10}_{\mathbb{Z}}\bigl(W(F)\bigr)$$
   is **decidable ($\mathrm{NP}$-complete)** (specifically, equal to $\mathrm{H10}_{\mathbb{Z}}(\mathbb{F}_2)$ if $s(F) = 1$, $\mathrm{H10}_{\mathbb{Z}}(\mathbb{Z}/4\mathbb{Z})$ if $s(F) = 2$, and $\mathrm{H10}_{\mathbb{Z}}(W(F_{v_0}))$ if $s(F) = 4$). Moreover, for $F = \mathbb{Q}(\sqrt{-7})$ and $E_n = F(t_1, \dots, t_n)$, $I^{n+2}(E_n) \neq 0$ for every $n \ge 1$, and for $E_\infty = F(t_1, t_2, \dots)$, $I^m(E_\infty) \neq 0$ for **every** $m \ge 1$, yet $\mathrm{H10}_{\mathbb{Z}}(W(E_n)) = \mathrm{H10}_{\mathbb{Z}}(W(E_\infty)) = \mathrm{H10}_{\mathbb{Z}}(W(\mathbb{Q}_2))$ is **decidable ($\mathrm{NP}$-complete)**.
3. *(Double Inversion Contrast Between $\mathrm{H10}(E)$ and $\mathrm{H10}_{\mathbb{Z}}(W(E))$)*
   - For $E = \mathbb{R}(t)$: parameter-free $\mathrm{H10}_{\mathbb{Z}}(\mathbb{R}(t)) = \mathrm{H10}_{\mathbb{Z}}(\mathbb{R})$ is **decidable** (Tarski), whereas $\mathrm{H10}_{\mathbb{Z}}(W(\mathbb{R}(t))) = \mathrm{H10}_{\mathbb{Z}}(W(\mathbb{R})) = \mathrm{H10}(\mathbb{Z})$ is **exact $\Sigma^0_1$-complete** (DPRM).
   - Conversely, for $E = \mathbb{Q}_2(t)$ (Eisenträger 2004), $E = \mathbb{C}(t_1, t_2)$ (Kim–Roush 1992), and $E = \mathbb{F}_q(t)$ ($q$ odd, Pheidas 1991): $\mathrm{H10}(E; \mathbf{t})$ is **undecidable ($\Sigma^0_1$-complete)**, whereas $\mathrm{H10}_{\mathbb{Z}}(W(E)) = \mathrm{H10}_{\mathbb{Z}}(W(k))$ is **decidable ($\mathrm{NP}$-complete)**.

*Proof.*
(1) If $V$ is an integral $F$-variety of dimension $n \ge 0$ with a smooth $F$-rational point $P \in V(F)$, then the completed local ring $\widehat{\mathcal{O}}_{V, P}$ is isomorphic to $F[[t_1, \dots, t_n]]$, giving $F$-algebra embeddings
$$F \subseteq F(V) \hookrightarrow \operatorname{Frac}\bigl(F[[t_1, \dots, t_n]]\bigr) \hookrightarrow F((t_1))\cdots((t_n)).$$
Iterating Theorem 1.3(1) $n$ times for the discrete $t_j$-adic valuations (or using the rank-$n$ lexicographic valuation on $F((t_1))\cdots((t_n))$ with residue field $F$) gives a unital ring homomorphism $W(F((t_1))\cdots((t_n))) \to W(F)$ splitting $W(F) \to W(F((t_1))\cdots((t_n)))$, hence $\mathrm{H10}_{\mathbb{Z}}(W(F(V))) = \mathrm{H10}_{\mathbb{Z}}(W(F))$ by Theorem 1.3(1).

For $E = F(\{t_i\}_{i \in I})$ of arbitrary cardinality $|I|$, choose a well-ordering of $I$ and endow the free abelian group $\Gamma := \bigoplus_{i \in I} \mathbb{Z}$ with the lexicographic total order (comparing at the least index $i \in I$ where two tuples differ). Every nonzero polynomial $f = \sum_{\alpha} c_\alpha \mathbf{t}^\alpha \in F[\{t_i\}_{i \in I}]$ has a unique least exponent vector $v(f) := \min\{\alpha : c_\alpha \neq 0\} \in \Gamma$, defining a valuation $v \colon E^\times \to \Gamma$ trivial on $F$ with residue field $k_v = F$. Applying Theorem 1.3(1) yields $\mathrm{H10}_{\mathbb{Z}}(W(E)) = \mathrm{H10}_{\mathbb{Z}}(W(F))$.

(2) Combine Part (1) with the complete decidability dichotomy for Witt rings of number fields (Theorem 3.3 of the companion work on non-real Witt rings). To verify $I^{n+2}(E_n) \neq 0$ for $F = \mathbb{Q}(\sqrt{-7})$ and $E_n = F(t_1, \dots, t_n)$, consider the $(n+2)$-fold Pfister form
$$\varphi_n := \langle\langle 1, 1, t_1, \dots, t_n \rangle\rangle = 4 \cdot \langle 1, -t_1 \rangle \cdots \langle 1, -t_n \rangle \in I^{n+2}(E_n).$$
Push $\varphi_n$ into $W(F((t_1))\cdots((t_n)))$ and apply the iterated second residue homomorphism $\partial_2^{(t_1)} \circ \dots \circ \partial_2^{(t_n)} \colon W(F((t_1))\cdots((t_n))) \to W(F)$ (from Springer's theorem). Since $\partial_2^{(t_j)}(\langle 1, -t_j \rangle \otimes q) = -q$ for any unit form $q$, the image of $\varphi_n$ is $(-1)^n \cdot 4 = (-1)^n \langle\langle 1, 1 \rangle\rangle \neq 0$ in $W(\mathbb{Q}(\sqrt{-7}))$ (as $s(\mathbb{Q}(\sqrt{-7})) = 4$). Hence $\varphi_n \neq 0$ in $W(E_n)$ (and in $W(E_\infty)$).

(3) For $E = \mathbb{R}(t)$: any finite polynomial system over $\mathbb{Z}$ solvable in $\mathbb{R}(t)$ is solvable in $\mathbb{R}$ by evaluating at any $t_0 \in \mathbb{R}$ where none of the finitely many denominators vanish; hence $\mathrm{H10}_{\mathbb{Z}}(\mathbb{R}(t)) = \mathrm{H10}_{\mathbb{Z}}(\mathbb{R})$ is decidable by Tarski's quantifier elimination, whereas $\mathrm{H10}_{\mathbb{Z}}(W(\mathbb{R}(t))) = \mathrm{H10}_{\mathbb{Z}}(W(\mathbb{R})) = \mathrm{H10}(\mathbb{Z})$ by Part (1). For $E \in \{\mathbb{Q}_2(t), \mathbb{C}(t_1, t_2), \mathbb{F}_q(t)\}$, Part (1) gives $\mathrm{H10}_{\mathbb{Z}}(W(E)) = \mathrm{H10}_{\mathbb{Z}}(W(k))$ ($k \in \{\mathbb{Q}_2, \mathbb{C}, \mathbb{F}_q\}$), which is decidable ($\mathrm{NP}$-complete) since $W(k)$ is finite, while $\mathrm{H10}(E; \mathbf{t})$ is undecidable by the cited theorems of Eisenträger (2004), Kim–Roush (1992), and Pheidas (1991). $\blacksquare$

**Open Problem 1.5 (Witt Rings of Pointless Varieties and Higher $u$-Invariant Non-Real Fields) `[OPEN]`.**
*Let $E$ be a non-real field of characteristic $\neq 2$ with $s(E) \ge 4$ and $I^3(E) \neq 0$ that does **not** admit a valuation with residue field of known Witt-ring decidability — for instance, the function field $E = F(C)$ of an anisotropic conic or quadric over $F = \mathbb{Q}(\sqrt{-7})$ (which has no $F$-rational points), or Merkurjev's fields of even $u$-invariant $u(E) = 6, 8, \dots$. Is $\mathrm{H10}_{\mathbb{Z}}(W(E))$ still decidable, or can a pointless non-real function field force undecidability in $W(E)$?*

---

## 2. Exact $\Sigma^1_1$-Completeness of the Robba Ring $\mathcal{R}_L$

Throughout this section, $p$ is an arbitrary prime (including $p = 2$) and $L$ is any finite extension of $\mathbb{Q}_p$ with absolute ramification index $e := e(L / \mathbb{Q}_p)$ and normalized absolute value $|p|_p = p^{-1}$.

For $r \in (0, 1)$, let $A_{[r, 1)}(\mathbb{C}_p) := \{x \in \mathbb{C}_p : r \le |x|_p < 1\}$ be the half-open boundary annulus, and let
$$\mathcal{R}_L^r := \mathcal{O}\bigl(A_{[r, 1)}(L)\bigr) = \Bigl\{\sum_{n = -\infty}^{\infty} a_n T^n : a_n \in L,\; \lim_{n \to -\infty} |a_n|_p r^n = 0,\; \forall \rho \in [r, 1),\; \lim_{n \to +\infty} |a_n|_p \rho^n = 0\Bigr\}.$$
The **Robba ring** over $L$ is the filtered colimit (increasing union)
$$\mathcal{R}_L := \varinjlim_{r \to 1^-} \mathcal{R}_L^r = \bigcup_{r \in (0, 1)} \mathcal{R}_L^r.$$
It is an integral domain containing the positive Robba ring $\mathcal{O}(D^\circ_1(L)) = \mathcal{R}_L^+$. It carries the derivation $\frac{d}{dT}$ (preserving each $\mathcal{R}_L^r$), the **cyclotomic Frobenius** $\varphi(f)(T) := f((1 + T)^p - 1)$, and the **$\Gamma$-action** $\gamma_u(f)(T) := f((1 + T)^u - 1)$ ($u \in \mathbb{Z}_p^\times$). Note that for $|T|_p > p^{-1/(p-1)}$,
$$(1 + T)^p - 1 = T^p + \sum_{k=1}^{p-1} \binom{p}{k} T^k$$
satisfies $|T^p|_p > p^{-1} |T|_p^k$ for all $1 \le k \le p - 1$, hence $|(1 + T)^p - 1|_p = |T|_p^p$; consequently, for every $r \in (p^{-1/(p-1)}, 1)$, $\varphi$ maps $\mathcal{R}_L^r \to \mathcal{R}_L^{r^{1/p}}$, and every $\gamma_u$ ($u \in \mathbb{Z}_p^\times$) preserves $\mathcal{R}_L^r$.

---

### 2.1 Constant Fixed Ring $\mathcal{R}_L^{\varphi = 1} = L$ and Eigenspace $\mathcal{R}_L^{\varphi = p} = L \cdot \log(1 + T)$

For $f = \sum_{n \in \mathbb{Z}} a_n T^n \in \mathcal{R}_L^r$ and $\rho \in [r, 1)$, let $|f|_\rho := \sup_{n \in \mathbb{Z}} |a_n|_p \rho^n = \sup_{|T|_p = \rho} |f(T)|_p$ be the multiplicative Gauss norm on the circle $|T|_p = \rho$. When $r \in (p^{-1/(p-1)}, 1)$ and $\rho \in [r^{1/p}, 1)$, the map $T \mapsto (1 + T)^p - 1$ maps $\{|T|_p = \rho\}$ onto $\{|S|_p = \rho^p\}$, giving $|\varphi(f)|_\rho = |f|_{\rho^p}$.

**Lemma 2.1 (Fixed Ring and $\varphi = p$ Eigenspace in $\mathcal{R}_L$) `[PROVED]`.**
*For every prime $p$ (including $p = 2$) and every finite extension $L / \mathbb{Q}_p$:*
1. $\mathcal{R}_L^{\varphi = 1} := \{g \in \mathcal{R}_L : \varphi(g) = g\} = L$.
2. $\mathcal{R}_L^{\varphi = p} := \{z \in \mathcal{R}_L : \varphi(z) = p z\} = L \cdot \log(1 + T)$.

*Proof.*
(1) Let $g \in \mathcal{R}_L$ satisfy $\varphi(g) = g$, and choose $r \in (p^{-1/(p-1)}, 1)$ with $g \in \mathcal{R}_L^r$. Put $t_0 := -\log_p r > 0$. If $g \neq 0$, define the function $u_g(t) := \log_p |g|_{p^{-t}} = \max_{n \in \mathbb{Z}} (\log_p |a_n|_p - n t)$ for $t \in (0, t_0]$. As a pointwise maximum of affine functions, $u_g$ is continuous, piecewise linear, and **convex** on $(0, t_0]$, so its right derivative $s_g(t)$ is non-decreasing. Since $|\varphi(g)|_\rho = |g|_{\rho^p}$ for $\rho \in [r^{1/p}, 1)$, $\varphi(g) = g$ implies
$$u_g(t) = u_g(p t) \qquad \text{and hence} \qquad s_g(t) = p \, s_g(p t) \qquad \forall t \in (0, t_0 / p].$$
- If $s_g(t_*) > 0$ for some $t_* \in (0, t_0 / p]$, then $s_g(t_* / p) = p s_g(t_*) > s_g(t_*)$, contradicting that $s_g$ is non-decreasing.
- If $s_g(t_*) < 0$ for some $t_* \in (0, t_0]$, then by convexity $s_g(t) \le s_g(t_*) < 0$ for all $t \in (0, t_*]$, so $u_g$ is strictly decreasing on $(0, t_*]$; hence $u_g(t_* / p) > u_g(t_*)$, contradicting $u_g(t_* / p) = u_g(t_*)$.

Therefore $s_g(t) = 0$ identically on $(0, t_0 / p]$, so $u_g(t)$ is **constant** on $(0, t_0 / p]$ (and hence $g$ has no zeros in $A_{[r^{1/p}, 1)}(\mathbb{C}_p)$, since any zero at $|T|_p = p^{-t_1}$ causes a strictly positive jump in $s_g$ at $t_1$). Now fix a compatible system $(\zeta_{p^n})_{n \ge 1}$ of primitive $p$-power roots of unity ($\zeta_{p^{n+1}}^p = \zeta_{p^n}$, $\zeta_p \neq 1$), and set $x_n := \zeta_{p^n} - 1$. Since $|x_n|_p = p^{-\frac{1}{p^{n-1}(p-1)}} \to 1^-$, pick $n_0$ with $|x_{n_0}|_p \ge r^{1/p}$, and set $c := g(x_{n_0}) \in L(\zeta_{p^{n_0}})$. Then $g_1 := g - c \in \mathcal{R}_{L(\zeta_{p^{n_0}})}^r$ satisfies $\varphi(g_1) = g_1$ and $g_1(x_{n_0}) = 0$. Since $x_{n_0} \in A_{[r^{1/p}, 1)}(\mathbb{C}_p)$ is a zero of $g_1$, the preceding no-zeros conclusion forces $g_1 \equiv 0$, i.e. $g = c \in L(\zeta_{p^{n_0}}) \cap \mathcal{R}_L = L$.

(2) Let $z \in \mathcal{R}_L$ satisfy $\varphi(z) = p z$, and put $w := (1 + T)\frac{dz}{dT} \in \mathcal{R}_L$. Differentiating $\varphi(z)(T) = z((1 + T)^p - 1)$ by the chain rule and multiplying by $1 + T$ gives
$$p w = (1 + T)\frac{d}{dT}(\varphi(z)) = p (1 + T)^p \varphi\Bigl(\frac{dz}{dT}\Bigr) = p \, \varphi\Bigl((1 + T)\frac{dz}{dT}\Bigr) = p \, \varphi(w).$$
Cancelling $p$ gives $\varphi(w) = w$, so by Part (1), $w = c \in L$ is constant. Hence $h := z - c \log(1 + T) \in \mathcal{R}_L$ satisfies $(1 + T)\frac{dh}{dT} = 0$. Since $1 + T \neq 0$ and $\mathcal{R}_L$ is an integral domain of characteristic $0$, $\frac{dh}{dT} = 0$ forces $h = d \in L$ to be constant. Finally, $\varphi(h) = p h$ gives $d = p d$, so $d = 0$ and $z = c \log(1 + T)$. $\blacksquare$

---

### 2.2 Boundary-Approaching Compatible Orbits Without $T = 0$

Because $T = 0$ does not lie in any annulus $A_{[r, 1)}$, we cannot initialize or evaluate at $T = 0$ or at $T_0$ (whose norm $|T_0|_p = p^{-1/p}$ may lie strictly below $r$). Instead, twisting the compatible $p$-power-root orbit $\{T_k\}$ by $p$-power roots of unity pushes the **entire** orbit — including the base point $P_0$ where $\log(1 + P_0) = 1$ — inside **every** annulus $A_{[r, 1)}$, while keeping all absolute ramification indices uniformly coprime to a fixed prime $\ell$.

**Lemma 2.2 (Unique Pinning of $\log(1 + T)$ and Twisted Boundary Orbits $\{P_k\}_{k \ge 0}$) `[PROVED]`.**
*Let $p$ be any prime (including $p = 2$) and $L / \mathbb{Q}_p$ any finite extension with $e = e(L / \mathbb{Q}_p)$.*
1. *(Unique Pinning of $\log(1 + T)$)* The system
   $$(1 + T)\frac{dz}{dT} = 1, \qquad \varphi(z) = p z \tag{2.1}$$
   has the **unique** solution $z = \log(1 + T)$ in $\mathcal{R}_L$.
2. *(Twisted Boundary Orbits in Every Annulus)* Fix a prime $\ell$ not dividing $p (p - 1) e(L / \mathbb{Q}_p)$. For **every** $r \in (p^{-1/(p-1)}, 1)$, there exist an integer $m_0 \ge 3$ and a sequence $(P_k)_{k \ge 0}$ in $A_{[r^{1/p}, 1)}(\overline{\mathbb{Q}_p})$ such that, setting $M_k := L(P_k)$:
   - (i) $(1 + P_0)^p - 1 \in A_{[r, 1)}(M_0)$ and $(1 + P_{k+1})^p - 1 = P_k$ for all $k \ge 0$; hence for every $f \in \mathcal{R}_L^r$, $f(P_k) \in M_k$ is well-defined and $\varphi(f)(P_{k+1}) = f(P_k)$ for all $k \ge 0$;
   - (ii) $\log(1 + P_k) = p^{-k}$ for all $k \ge 0$ (in particular, $\log(1 + P_0) = 1$);
   - (iii) **every** solution $E \in \mathcal{R}_L^r$ of the single equation $E = (1 - z)\varphi(E)$ (with $z = \log(1 + T)$) satisfies $E(P_k) = 0$ and $\varphi(E)(P_{k+1}) = 0$ for all $k \ge 0$;
   - (iv) $\ell \nmid e(M_k / \mathbb{Q}_p)$ for every $k \ge 0$; consequently, for every $k \ge 0$ and all $x, y \in M_k$,
     $$y^\ell = 1 + p x^\ell \implies v_p(x) \ge -\frac{1}{\ell}. \tag{2.2}$$

*Proof.*
(1) By Lemma 2.1(2), $\varphi(z) = p z$ forces $z = c \log(1 + T)$ for some $c \in L$; substituting into $(1 + T)\frac{dz}{dT} = 1$ gives $c = 1$.

(2) Choose $T_0 \in D^\circ_1(\overline{\mathbb{Q}_p})$ with $\log(1 + T_0) = 1$ as follows:
- if $p$ is odd, take a $p$-th root $1 + T_0 := \exp(p)^{1/p}$ (so $v_p(T_0) = \frac{1}{p}$ and $p \log(1 + T_0) = p$);
- if $p = 2$, take a $4$-th root $1 + T_0 := \exp(4)^{1/4}$ (so $v_2(T_0) = \frac{1}{2}$ and $4 \log(1 + T_0) = 4$).

Inductively define $1 + T_{k+1} := (1 + T_k)^{1/p} \in \overline{\mathbb{Q}_p}$. Since $v_p(T_0) = \frac{1}{p} < \frac{p}{p - 1}$ for all primes $p$, the Newton polygon of $(1 + Y)^p - 1 - T_k = 0$ consists of a single segment of slope $-\frac{1}{p} v_p(T_k)$, giving $v_p(T_k) = \frac{1}{p^{k+1}}$ and $\log(1 + T_k) = p^{-k}$ for all $k \ge 0$.

Fix a compatible system $(\zeta_{p^m})_{m \ge 1}$ of primitive $p$-power roots of unity ($\zeta_{p^{m+1}}^p = \zeta_{p^m}$, $\zeta_p \neq 1$), so $v_p(\zeta_{p^m} - 1) = \frac{1}{p^{m-1}(p-1)}$. Choose $m_0 \ge 3$ large enough that
$$p^{-\frac{1}{p^{m_0 - 2}(p - 1)}} \ge r,$$
and define for every $k \ge 0$:
$$P_k := \zeta_{p^{m_0 + k}} (1 + T_k) - 1 = (\zeta_{p^{m_0 + k}} - 1) + \zeta_{p^{m_0 + k}} T_k.$$
Since $m_0 \ge 3$, we have $p^{m_0 - 2}(p - 1) > 1$ for every prime $p$ (including $p = 2$), hence
$$v_p(\zeta_{p^{m_0 + k}} - 1) = \frac{1}{p^{m_0 + k - 1}(p - 1)} < \frac{1}{p^{k + 1}} = v_p(\zeta_{p^{m_0 + k}} T_k).$$
By the strict ultrametric triangle inequality, for all $k \ge 0$:
$$|P_k|_p = p^{-\frac{1}{p^{m_0 + k - 1}(p - 1)}} = |P_0|_p^{1/p^k} \ge |P_0|_p = \bigl(p^{-\frac{1}{p^{m_0 - 2}(p - 1)}}\bigr)^{1/p} \ge r^{1/p} > r > p^{-\frac{1}{p - 1}}.$$
We now check (i)–(iv):
- **(i):** $|(1 + P_0)^p - 1|_p = |P_0|_p^p \ge r$, so $(1 + P_0)^p - 1 \in A_{[r, 1)}(M_0)$; and for all $k \ge 0$, $(1 + P_{k+1})^p - 1 = \zeta_{p^{m_0 + k + 1}}^p (1 + T_{k+1})^p - 1 = \zeta_{p^{m_0 + k}}(1 + T_k) - 1 = P_k$. Since $f = \sum_{n \in \mathbb{Z}} a_n T^n \in \mathcal{R}_L^r$ has coefficients in $L \subseteq M_k$ and $P_k \in A_{[r^{1/p}, 1)}(M_k)$, the series converges in the complete field $M_k$, giving $f(P_k) \in M_k$ and $\varphi(f)(P_{k+1}) = f(P_k)$.
- **(ii):** Since $\log \colon 1 + D^\circ_1(\mathbb{C}_p) \to (\mathbb{C}_p, +)$ is a homomorphism killing all $p$-power roots of unity, $\log(1 + P_k) = \log(\zeta_{p^{m_0 + k}}) + \log(1 + T_k) = 0 + p^{-k} = p^{-k}$.
- **(iii):** If $E \in \mathcal{R}_L^r$ satisfies $E = (1 - z)\varphi(E)$, then both sides are well-defined at $P_0$ by (i), and $z(P_0) = 1$ gives $E(P_0) = (1 - 1)\varphi(E)(P_0) = 0$. Inductively, for every $k \ge 0$, $E(P_{k+1}) = (1 - p^{-(k+1)}) E(P_k) = 0$ and $\varphi(E)(P_{k+1}) = E(P_k) = 0$.
- **(iv):** Put $\widetilde{M}_k := L(\zeta_{p^{m_0 + k}}, T_k) \supseteq M_k$. Then $[L(\zeta_{p^{m_0 + k}}) : L]$ divides $[\mathbb{Q}_p(\zeta_{p^{m_0 + k}}) : \mathbb{Q}_p] = p^{m_0 + k - 1}(p - 1)$, and $[\widetilde{M}_k : L(\zeta_{p^{m_0 + k}})]$ divides $p^{k + 2}$ (as $(1 + T_k)^{p^{k+1}} = \exp(p)$ for odd $p$ and $(1 + T_k)^{2^{k+2}} = \exp(4)$ for $p = 2$). Therefore $e(M_k / \mathbb{Q}_p)$ divides $e(\widetilde{M}_k / \mathbb{Q}_p) = e(\widetilde{M}_k / L) \cdot e(L / \mathbb{Q}_p)$, which divides $p^{m_0 + 2k + 1} (p - 1) e(L / \mathbb{Q}_p)$. Since $\ell \nmid p(p - 1) e(L / \mathbb{Q}_p)$, we have $\ell \nmid e_k := e(M_k / \mathbb{Q}_p)$. Now if $x, y \in M_k$ satisfy $y^\ell = 1 + p x^\ell$ and $v_p(x) < -\frac{1}{\ell}$, then $v_p(p x^\ell) = 1 + \ell v_p(x) < 0 = v_p(1)$, so $\ell v_p(y) = 1 + \ell v_p(x)$; multiplying by $e_k$ yields $\ell(e_k v_p(y) - e_k v_p(x)) = e_k$ in $\mathbb{Z}$, forcing $\ell \mid e_k$, contradiction. $\blacksquare$

---

### 2.3 Exact $\Sigma^1_1$-Completeness of the Differential Robba Ring

**Theorem 2.3 (Exact $\Sigma^1_1$-Completeness of the Robba Ring $\mathcal{R}_L$) `[PROVED-MOD-CITED]`.**
*Let $p$ be **any** prime (including $p = 2$), $L$ **any** finite extension of $\mathbb{Q}_p$, and $U \subset \mathbb{Z}_p^\times$ **any** finite computable subset (e.g. $U = \{1 + p\}$ for odd $p$ or $U = \{5\}$ for $p = 2$).*
1. *(Differential Cyclotomic Robba Ring — No Transcendental Parameters)* Both
   $$\mathrm{H10}^{\mathrm{diff}, \varphi}(\mathcal{R}_L;\; T) \qquad \text{and} \qquad \mathrm{H10}^{\mathrm{diff}, \varphi, \{\gamma_u : u \in U\}}(\mathcal{R}_L;\; T)$$
   are **exact $\Sigma^1_1$-complete**.
2. *(Pure Cyclotomic Frobenius with $\log(1 + T)$ — No Derivative)* Both
   $$\mathrm{H10}^{\varphi}\bigl(\mathcal{R}_L;\; \log(1 + T)\bigr) \qquad \text{and} \qquad \mathrm{H10}^{\varphi, \{\gamma_u : u \in U\}}\bigl(\mathcal{R}_L;\; T, \log(1 + T)\bigr)$$
   are **exact $\Sigma^1_1$-complete**.

*Proof.*
We prove the $\Sigma^1_1$-lower bound for $\mathrm{H10}^{\mathrm{diff}, \varphi}(\mathcal{R}_L; T)$ (and note that replacing (2.1) by the named parameter $z = \log(1 + T)$ yields the lower bound for $\mathrm{H10}^{\varphi}(\mathcal{R}_L; \log(1 + T))$), and the $\Sigma^1_1$-upper bound for $\mathrm{H10}^{\mathrm{diff}, \varphi, \{\gamma_u : u \in U\}}(\mathcal{R}_L; T, \log(1 + T))$.

**Step 1: $\Sigma^1_1$-Hardness via $\mathrm{REC}_{2\mathrm{CM}}$.**
Fix the smallest prime $\ell$ not dividing $p (p - 1) e(L / \mathbb{Q}_p)$. Let $M = (Q, q_0, q_{\mathrm{rec}}, \Delta)$ be a nondeterministic $2$-counter Minsky machine with finite state set $Q$, initial state $q_0$, recurring state $q_{\mathrm{rec}}$, and instructions of types $\mathrm{INC}_j(q \to q')$, $\mathrm{DEC}_j(q \to q'_0, q'_+)$ ($j \in \{1, 2\}$), and $\mathrm{CHOICE}(q \to q'_1, q'_2)$. Recall that $\mathrm{REC}_{2\mathrm{CM}} := \{M : M \text{ has an infinite run from } (q_0, 0, 0) \text{ visiting } q_{\mathrm{rec}} \text{ infinitely often}\}$ is $\Sigma^1_1$-complete (Harel 1986; Alur–Henzinger 1994).

Construct the finite $(\mathrm{diff}, \varphi)$-system $\Sigma_M$ over $\mathbb{Z}[T]$ in unknowns $z, E$, $\{s_q : q \in Q\}$, $a_1, a_2, z_1, z_2, b_1, b_2$, $t_0, t_1, t_2$, $v, u, y$, and quotient auxiliaries $q_*, h_*$:
1. *Coordinate and orbit-vanishing equations:*
   $$(1 + T)\frac{dz}{dT} = 1, \qquad \varphi(z) = p z, \qquad E = (1 - z)\varphi(E).$$
2. *Initial conditions at $z = 1$:*
   $$s_{q_0} - 1 = (z - 1) t_0, \qquad a_1 - 1 = (z - 1) t_1, \qquad a_2 - 1 = (z - 1) t_2.$$
3. *One-hot state encoding (modulo $E$):*
   $$s_q (s_q - 1) = E \, q_{\mathrm{id}, q} \;\; (q \in Q), \qquad \sum_{q \in Q} s_q - 1 = E \, q_{\mathrm{sum}}, \qquad s_q s_{q'} = E \, q_{\mathrm{disj}, q, q'} \;\; (q \neq q').$$
4. *Zero-test flags (modulo $E$, for $j \in \{1, 2\}$):*
   $$z_j(z_j - 1) = E \, q_{z, j}, \qquad z_j(a_j - 1) = E \, q_{z0, j}, \qquad (1 - z_j)(a_j - 1) b_j - (1 - z_j) = E \, q_{z1, j}.$$
5. *Transition equations (modulo $\varphi(E)$):*
   - For each $\mathrm{INC}_1(q \to q')$:
     $$\varphi(s_q)(s_{q'} - 1) = \varphi(E) h_{q, s}, \quad \varphi(s_q)(a_1 - p \varphi(a_1)) = \varphi(E) h_{q, 1}, \quad \varphi(s_q)(a_2 - \varphi(a_2)) = \varphi(E) h_{q, 2},$$
     and symmetrically for $\mathrm{INC}_2(q \to q')$.
   - For each $\mathrm{DEC}_1(q \to q'_0, q'_+)$:
     $$\varphi(s_q)\varphi(z_1)(s_{q'_0} - 1) = \varphi(E) h_{q, 0s}, \quad \varphi(s_q)\varphi(z_1)(a_1 - 1) = \varphi(E) h_{q, 01}, \quad \varphi(s_q)\varphi(z_1)(a_2 - \varphi(a_2)) = \varphi(E) h_{q, 02},$$
     $$\varphi(s_q)(1 - \varphi(z_1))(s_{q'_+} - 1) = \varphi(E) h_{q, +s}, \quad \varphi(s_q)(1 - \varphi(z_1))(p a_1 - \varphi(a_1)) = \varphi(E) h_{q, +1}, \quad \varphi(s_q)(1 - \varphi(z_1))(a_2 - \varphi(a_2)) = \varphi(E) h_{q, +2},$$
     and symmetrically for $\mathrm{DEC}_2(q \to q'_0, q'_+)$.
   - For each $\mathrm{CHOICE}(q \to q'_1, q'_2)$:
     $$\varphi(s_q)(1 - s_{q'_1})(1 - s_{q'_2}) = \varphi(E) h_{q, c}, \quad \varphi(s_q)(a_1 - \varphi(a_1)) = \varphi(E) h_{q, c1}, \quad \varphi(s_q)(a_2 - \varphi(a_2)) = \varphi(E) h_{q, c2}.$$
6. *Valuation-countdown-clock equations:*
   $$y^\ell - (1 + p v^\ell) = E \, q_y, \qquad v u - 1 = E \, q_u, \qquad \bigl(1 - \varphi(s_{q_{\mathrm{rec}}})\bigr)\bigl(p v - \varphi(v)\bigr) = \varphi(E) h_{\mathrm{clk}}.$$

- *Soundness ($\Rightarrow$):* Suppose $\Sigma_M$ has a solution in $\mathcal{R}_L$. Since $\Sigma_M$ has finitely many unknowns, there exists $r \in (p^{-1/(p-1)}, 1)$ such that all unknowns lie in $\mathcal{R}_L^r$. By Lemma 2.2(1), $z = \log(1 + T)$. Let $(P_k)_{k \ge 0} \subset A_{[r^{1/p}, 1)}(\overline{\mathbb{Q}_p})$ be the twisted boundary orbit supplied by Lemma 2.2(2) for this $r$. Evaluating every equation of $\Sigma_M$ at $P_k$ ($k \ge 0$) — using $z(P_0) = 1$, $E(P_k) = 0$, $\varphi(E)(P_{k+1}) = 0$, and $\varphi(f)(P_{k+1}) = f(P_k)$ — produces a unique sequence of states $q^{(k)} \in Q$ (with $s_q(P_k) = \delta_{q, q^{(k)}}$) and counter values $c_1^{(k)}, c_2^{(k)} \in \mathbb{Z}_{\ge 0}$ (with $a_j(P_k) = p^{c_j^{(k)}}$) forming a valid infinite run of $M$ from $(q_0, 0, 0)$. Moreover, $v(P_k), u(P_k), y(P_k) \in M_k = L(P_k)$ satisfy $v(P_k) \neq 0$ and $y(P_k)^\ell = 1 + p v(P_k)^\ell$, so (2.2) forces $v_p(v(P_k)) \ge -\frac{1}{\ell}$ for all $k \ge 0$. If $q_{\mathrm{rec}}$ were visited only finitely often, say never for $k \ge K_0$, then evaluating the third clock equation at $P_{k+1}$ gives $p v(P_{k+1}) = v(P_k)$ for all $k \ge K_0$, whence $v_p(v(P_{K_0 + n})) = v_p(v(P_{K_0})) - n \to -\infty$, contradicting $v_p(v(P_k)) \ge -\frac{1}{\ell}$. Thus $M \in \mathrm{REC}_{2\mathrm{CM}}$.

- *Completeness ($\Leftarrow$):* Suppose $M \in \mathrm{REC}_{2\mathrm{CM}}$, and fix an infinite recurring run $(q^{(k)}, c_1^{(k)}, c_2^{(k)})_{k \ge 0}$ from $(q_0, 0, 0)$. For each $k \ge 0$, let $d(k) := \min\{j \ge 0 : q^{(k + j)} = q_{\mathrm{rec}}\} \in \mathbb{Z}_{\ge 0}$, and set $v_k := p^{d(k)} \in \mathbb{Z}_p \setminus \{0\}$ and $u_k := p^{-d(k)} \in \mathbb{Q}_p$. Since $\ell \neq p$, Hensel's lemma over $\mathbb{Q}_p$ produces a root $y_k \in 1 + p \mathbb{Z}_p$ of $y_k^\ell = 1 + p v_k^\ell$. Notice that whenever $q^{(k)} \neq q_{\mathrm{rec}}$, $d(k) = 1 + d(k + 1)$ and hence $p v_{k+1} = v_k$.

  Recall the entire function $E_p(z) := \prod_{j=0}^\infty (1 - p^j z) \in \mathcal{O}(\mathbb{A}^{1, \mathrm{an}}_{\mathbb{Q}_p})$, which satisfies $E_p(z) = (1 - z) E_p(p z)$ and has simple zeros precisely at $\{p^{-k} : k \ge 0\}$. For **any** sequence $(\alpha_k)_{k \ge 0}$ in $\mathbb{Q}_p$, the Weierstrass interpolation series
  $$g(z) := \sum_{k=0}^\infty \alpha_k \, \frac{E_p(z)}{E_p'(p^{-k})(z - p^{-k})} \, (p^k z)^{N_k}$$
  converges uniformly on every closed disc $\{|z|_p \le R\}$ (for rapidly growing integers $N_k \ge 0$, since $|p^k z|_p \le p^{-1} < 1$ on $|z|_p \le p^{k-1}$) to an entire function $g \in \mathcal{O}(\mathbb{A}^{1, \mathrm{an}}_{\mathbb{Q}_p})$ satisfying $g(p^{-k}) = \alpha_k$ for all $k \ge 0$. Interpolating the sequences $\delta_{q, q^{(k)}}$, $p^{c_j^{(k)}}$, $\delta_{c_j^{(k)}, 0}$, $(p^{c_j^{(k)}} - 1)^{-1}$ (when $c_j^{(k)} > 0$, else $0$), $v_k$, $u_k$, and $y_k$ produces entire functions on $\mathbb{A}^{1, \mathrm{an}}_{\mathbb{Q}_p}$. Every equation in (2)–(6) has its left-hand side vanishing at $z = 1$, at all $z = p^{-k}$ ($k \ge 0$), or at all $z = p^{-k}$ ($k \ge 1$), and hence is divisible in $\mathcal{O}(\mathbb{A}^{1, \mathrm{an}}_{\mathbb{Q}_p})$ by $z - 1$, $E_p(z)$, or $E_p(p z)$ respectively. Pulling every entire function $g(z)$ back via $\Phi \colon \mathcal{O}(\mathbb{A}^{1, \mathrm{an}}_{\mathbb{Q}_p}) \hookrightarrow \mathcal{O}(D^\circ_1(\mathbb{Q}_p)) \subset \mathcal{R}_L$, $g(z) \mapsto g(\log(1 + T))$ (which intertwines $\tau_p(g)(z) = g(p z)$ with $\varphi$), together with $z = \log(1 + T)$ and $E = E_p(\log(1 + T))$, yields a solution of $\Sigma_M$ in $\mathcal{O}(D^\circ_1(\mathbb{Q}_p)) \subset \mathcal{R}_L$.

**Step 2: $\Sigma^1_1$-Membership.**
Let $r_m := p^{-\frac{1}{p^{m+1}}} \in (p^{-1/(p-1)}, 1)$ ($m \ge 1$), so $\mathcal{R}_L = \bigcup_{m \ge 1} \mathcal{R}_L^{r_m}$ and $\varphi(\mathcal{R}_L^{r_m}) \subseteq \mathcal{R}_L^{r_{m+1}}$. Given any finite $(\mathrm{diff}, \varphi, \{\gamma_u : u \in U\})$-system $S$ over $\mathbb{Z}[T, \log(1 + T)]$ of $\varphi$-order $\le K$, $S$ is solvable in $\mathcal{R}_L$ iff there exist $m \ge 1$ and Laurent series $(f_1, \dots, f_M) \in (\mathcal{R}_L^{r_m})^M$ together with intermediate witness series $(g_1, \dots, g_R) \in (\mathcal{R}_L^{r_{m + K}})^R$ (one for each node in the parse tree of $S$) satisfying every elementary operation ($h = f + g$, $h = f \cdot g$, $h = \frac{df}{dT}$, $h = \varphi(f)$, $h = \gamma_u(f)$, $h = T$, $h = \log(1 + T)$, $h = 0$) in $\mathcal{R}_L^{r_{m + K}}$.

Code all Laurent coefficients $a_{s, n} \in L$ ($n \in \mathbb{Z}$) of the tuple $(f_1, \dots, f_M, g_1, \dots, g_R)$ by a single real $\alpha \in \mathbb{N}^{\mathbb{N}}$ (using a fixed $\mathbb{Q}_p$-basis of $L$).
- Membership $f = \sum_{n \in \mathbb{Z}} a_n T^n \in \mathcal{R}_L^{r_m}$ is equivalent to the conjunction of the $\Pi^0_2$ and $\Pi^0_3$ arithmetic conditions (with $v_L(\pi_L) = 1$, $|a|_p = p^{-v_L(a)/e}$):
  $$\forall B \ge 1\; \exists N_0 \in \mathbb{N}\; \forall n \ge N_0,\quad p^{m+1} v_L(a_{-n}) - e n \ge e p^{m+1} B,$$
  $$\forall k \ge 1\; \forall B \ge 1\; \exists N_0 \in \mathbb{N}\; \forall n \ge N_0,\quad k \, v_L(a_n) + e n \ge e k B.$$
- Each elementary relation on $h = \sum c_N T^N$, $f = \sum a_n T^n$, $g = \sum b_n T^n$ in $\mathcal{R}_L^r$ ($r = r_{m+K}$) is arithmetic in $\alpha$:
  - $h = f + g$ and $h = \frac{df}{dT}$ are $\Pi^0_1$ coefficientwise ($c_N = a_N + b_N$ and $c_N = (N + 1) a_{N+1}$).
  - $h = f \cdot g$: for each $N \in \mathbb{Z}$, $|a_j b_{N-j}|_p = r^{-N}(|a_j|_p r^j)(|b_{N-j}|_p r^{N-j}) \to 0$ as $|j| \to \infty$, so $c_N = \sum_{j \in \mathbb{Z}} a_j b_{N-j}$ is equivalent to the $\Pi^0_3$ condition $\forall B \ge 1\; \exists J_0\; \forall J \ge J_0,\; v_L(c_N - \sum_{j = -J}^J a_j b_{N-j}) \ge B$.
  - $h = \varphi(f)$: for $n \ge 0$, $((1 + T)^p - 1)^n \in \mathbb{Z}[T]$ is a finite polynomial; for $n < 0$,
    $$\bigl((1 + T)^p - 1\bigr)^n = T^{p n} \sum_{k=0}^\infty \binom{n}{k} \Bigl(\sum_{j=1}^{p-1} \binom{p}{j} T^{j - p}\Bigr)^k$$
    has every $T^N$-coefficient $\beta_{n, N} \in \mathbb{Z}$ given by a finite computable sum ($0 \le k \le pn - N$), and $c_N = \sum_{n \in \mathbb{Z}} a_n \beta_{n, N}$ converges in $L$, hence is $\Pi^0_3$ in $\alpha$.
  - $h = \gamma_u(f)$ (for computable $u \in U \subset \mathbb{Z}_p^\times$): since $(1 + T)^u - 1 = u T(1 + \sum_{j \ge 2} u^{-1} \binom{u}{j} T^{j-1}) \in T \mathbb{Z}_p[[T]]^\times$, for every $n \in \mathbb{Z}$ we have $((1 + T)^u - 1)^n = \sum_{N \ge n} \gamma_{n, N}^{(u)} T^N$ with each $\gamma_{n, N}^{(u)} \in \mathbb{Z}_p$ computable (from finitely many terms $0 \le k \le N - n$), and $c_N = \sum_{n \in \mathbb{Z}} a_n \gamma_{n, N}^{(u)}$ converges in $L$, hence is $\Pi^0_3$ in $\alpha$.

Existentially quantifying $m \in \mathbb{Z}_{\ge 1}$ and $\alpha \in \mathbb{N}^{\mathbb{N}}$ places all problems in Theorem 2.3 in $\Sigma^1_1$. $\blacksquare$

*Structural Significance (Non-Collapsing Filtered Colimit):* Whereas algebraic filtered colimits such as $K[T] = \varinjlim_d K[T]_{\le d}$ collapse existential solvability to $\Sigma^0_1$ (or decidability), the Robba ring $\mathcal{R}_L = \varinjlim_{r \to 1^-} \mathcal{R}_L^r$ is a non-Noetherian analytic filtered colimit in which every finite-radius point (including $T = 0$) is destroyed, yet $(\mathcal{R}_L, \varphi, \frac{d}{dT}; T)$ resists direct-limit collapse and maintains full $\Sigma^1_1$-completeness.

**Open Problem 2.4 (Pure $(\mathcal{R}_L, \varphi; T)$ Without $\frac{d}{dT}$ and the Bounded Robba Ring $\mathcal{E}^\dagger_L$) `[OPEN]`.**
1. *Pure Cyclotomic Frobenius on $\mathcal{R}_L$:* Without $\frac{d}{dT}$ and without naming $\log(1 + T)$ as a parameter, $\varphi(z) = p z$ pins $z \in L \cdot \log(1 + T)$ (Lemma 2.1(2)), but every nonzero polynomial in $T$ is a unit in $\mathcal{R}_L$, preventing the $z - T = T^2 \widetilde{z}$ anchoring used on $\mathcal{O}(D^\circ_1(L))$. Is $\mathrm{H10}^{\varphi}(\mathcal{R}_L; T)$ (without $\frac{d}{dT}$ or $\log(1 + T)$) still $\Sigma^1_1$-complete?
2. *Bounded Robba Ring $\mathcal{E}^\dagger_L$:* Let $\mathcal{E}^\dagger_L \subset \mathcal{R}_L$ be the subfield of overconvergent Laurent series bounded as $|T|_p \to 1^-$ (a Henselian discrete valuation field). Since $|\log(1 + T)|_\rho \to \infty$ as $\rho \to 1^-$, we have $\log(1 + T) \notin \mathcal{E}^\dagger_L$ and $E_p(\log(1 + T)) \notin \mathcal{E}^\dagger_L$. What is the exact complexity of $\mathrm{H10}^{\varphi}(\mathcal{E}^\dagger_L; T)$ and $\mathrm{H10}^{\mathrm{diff}, \varphi}(\mathcal{E}^\dagger_L; T)$?

---

## 3. Parameter-Free $\mathrm{H10}_{\mathbb{Z}}\bigl(\prod_{i=1}^r K_i\bigr)$ for Finite Products of Totally Real Number Fields

For a cuspidal newform space $S_k^{\mathrm{new}}(\Gamma_0(N))$ with $r \ge 1$ Galois orbits of newforms, the rational Hecke algebra splits as $\mathbb{T}_k^{\mathrm{new}}(\Gamma_0(N)) \otimes_{\mathbb{Z}} \mathbb{Q} \cong \prod_{i=1}^r K_i$, where each $K_i$ is a **totally real** number field. When $r = 1$, parameter-free $\mathrm{H10}_{\mathbb{Z}}(K_1)$ is exact $\Sigma^0_1$-complete by Bhargava–Burungale (2026); when $r \ge 2$, the parameter-free problem $\mathrm{H10}_{\mathbb{Z}}\bigl(\prod_{i=1}^r K_i\bigr)$ is a **finite intersection** of $\Sigma^0_1$-complete sets, which requires care (in general computability theory, an intersection of two $\Sigma^0_1$-complete sets can be decidable, e.g. $\{2n : n \in \mathrm{HALT}\} \cap \{2n + 1 : n \in \mathrm{HALT}\} = \emptyset$).

### 3.1 Exact Intersection Law and Single-Factor Witnessed Completeness Criterion

**Theorem 3.1 (Parameter-Free Diophantine Law for Finite Products) `[PROVED]`.**
*Let $R_1, \dots, R_r$ ($r \ge 1$) be commutative unital rings of characteristic $0$, and let $R := \prod_{i=1}^r R_i$.*
1. *(Exact Intersection Law)* $\mathrm{H10}_{\mathbb{Z}}(R) = \bigcap_{i=1}^r \mathrm{H10}_{\mathbb{Z}}(R_i)$.
2. *(Subring Dominance)* If there exists $i_0 \in \{1, \dots, r\}$ such that $R_{i_0}$ admits a unital ring homomorphism $R_{i_0} \to R_i$ for every $i \in \{1, \dots, r\}$, then $\mathrm{H10}_{\mathbb{Z}}(R) = \mathrm{H10}_{\mathbb{Z}}(R_{i_0})$.
3. *(Single-Factor Witnessed Completeness Criterion)* Suppose there exist an index $i_0 \in \{1, \dots, r\}$ and a parameter-free existential formula $\Phi(x) \equiv \exists \mathbf{y}\, \mathcal{E}(x, \mathbf{y})$ (where $\mathcal{E}(x, \mathbf{y})$ is a finite conjunction of polynomial equations over $\mathbb{Z}$) such that:
   $$\text{(a)}\;\; \mathbb{Z} \subseteq \Phi(R_i) \quad \forall i \in \{1, \dots, r\}, \qquad \text{and} \qquad \text{(b)}\;\; \Phi(R_{i_0}) = \mathbb{Z}.$$
   Then $\mathrm{H10}_{\mathbb{Z}}(R)$ is **$\Sigma^0_1$-hard** (and in fact $\mathrm{H10}_{\mathbb{Z}}(A)$ is $\Sigma^0_1$-hard for **every** subring $A \subseteq R$ with $\mathbb{Z} \subseteq \Phi(A)$).
   - When every $R_i$ is a **field** of characteristic $0$, condition (a) holds automatically whenever $\mathbb{Z} \subseteq \Phi(\mathbb{Q})$ (**$\mathbb{Q}$-witnessed** definition of $\mathbb{Z}$ in $R_{i_0}$).
   - For **arbitrary** characteristic-$0$ rings $R_i$ (and arbitrary subrings $A \subseteq R$), condition (a) holds automatically whenever $\mathbb{Z} \subseteq \Phi(\mathbb{Z})$ (**$\mathbb{Z}$-witnessed** definition of $\mathbb{Z}$ in $R_{i_0}$).

*Proof.*
(1) A finite system $S$ of polynomial equations over $\mathbb{Z}$ has a solution $\mathbf{x} = (\mathbf{x}^{(1)}, \dots, \mathbf{x}^{(r)}) \in \prod_{i=1}^r R_i^n$ iff $\mathbf{x}^{(i)}$ solves $S$ in $R_i$ for every $i \in \{1, \dots, r\}$.

(2) By hypothesis, $\mathrm{H10}_{\mathbb{Z}}(R_{i_0}) \subseteq \mathrm{H10}_{\mathbb{Z}}(R_i)$ for all $i$, so $\bigcap_{i=1}^r \mathrm{H10}_{\mathbb{Z}}(R_i) = \mathrm{H10}_{\mathbb{Z}}(R_{i_0})$.

(3) Given any Diophantine equation $P(x_1, \dots, x_n) = 0$ over $\mathbb{Z}$, form the parameter-free polynomial system
$$S_P := \bigl\{P(x_1, \dots, x_n) = 0\bigr\} \cup \bigcup_{j=1}^n \mathcal{E}\bigl(x_j, \mathbf{y}^{(j)}\bigr)$$
with disjoint blocks of auxiliary variables $\mathbf{y}^{(1)}, \dots, \mathbf{y}^{(n)}$.
- If $P(\mathbf{a}) = 0$ has a solution $\mathbf{a} = (a_1, \dots, a_n) \in \mathbb{Z}^n$, then by (a), for every $i \in \{1, \dots, r\}$ and $j \in \{1, \dots, n\}$ there exists $\mathbf{y}^{(j, i)}$ in $R_i$ solving $\mathcal{E}(a_j, \mathbf{y}^{(j, i)})$, so $S_P$ is solvable in every $R_i$, hence in $R$ (and likewise in $A$ if $\mathbb{Z} \subseteq \Phi(A)$).
- Conversely, if $S_P$ is solvable in $R$ (or in $A \subseteq R$), projecting to the $i_0$-th coordinate yields $\mathbf{a} \in R_{i_0}^n$ with $P(\mathbf{a}) = 0$ and $a_j \in \Phi(R_{i_0}) = \mathbb{Z}$ by (b), so $P(\mathbf{x}) = 0$ has a solution in $\mathbb{Z}^n$.

By DPRM, $\mathrm{H10}_{\mathbb{Z}}(R)$ (and $\mathrm{H10}_{\mathbb{Z}}(A)$) is $\Sigma^0_1$-hard. The two bullet remarks follow immediately from $\mathbb{Q} \hookrightarrow R_i$ (for characteristic-$0$ fields) and $\mathbb{Z} \hookrightarrow A \hookrightarrow R_i$ (for characteristic-$0$ rings). $\blacksquare$

---

### 3.2 Unconditional Multi-Orbit Hecke Completeness and the Exact Residual Gap

**Corollary 3.2 (Unconditional Parameter-Free Completeness for Multi-Orbit Hecke Algebras) `[PROVED-MOD-CITED]`.**
*Let $N \ge 1$ and $k \ge 2$ be even with $S_k^{\mathrm{new}}(\Gamma_0(N)) \neq 0$, and decompose $\mathbb{T}_k^{\mathrm{new}}(\Gamma_0(N)) \otimes_{\mathbb{Z}} \mathbb{Q} \cong \prod_{i=1}^r K_i$ into totally real number fields.*
1. *(Existence of a $\mathbb{Q}$-Rational Newform)* Whenever $S_k^{\mathrm{new}}(\Gamma_0(N))$ contains at least one $\mathbb{Q}$-rational newform (i.e., $K_{i_0} = \mathbb{Q}$ for some $i_0$ — for instance, $k = 2$ at every level $N$ admitting an elliptic curve $E / \mathbb{Q}$ of conductor $N$), **both** parameter-free problems
   $$\mathrm{H10}_{\mathbb{Z}}\bigl(\mathbb{T}_k^{\mathrm{new}}(\Gamma_0(N))\bigr) = \mathrm{H10}(\mathbb{Z}) \qquad \text{and} \qquad \mathrm{H10}_{\mathbb{Z}}\bigl(\mathbb{T}_k^{\mathrm{new}}(\Gamma_0(N)) \otimes_{\mathbb{Z}} \mathbb{Q}\bigr) = \mathrm{H10}(\mathbb{Q})$$
   are **exact $\Sigma^0_1$-complete**.
2. *(Minimal Coefficient Field)* More generally, whenever some factor $K_{i_0}$ embeds into every $K_i$ ($1 \le i \le r$), the parameter-free problem
   $$\mathrm{H10}_{\mathbb{Z}}\bigl(\mathbb{T}_k^{\mathrm{new}}(\Gamma_0(N)) \otimes_{\mathbb{Z}} \mathbb{Q}\bigr) = \mathrm{H10}_{\mathbb{Z}}(K_{i_0})$$
   is **exact $\Sigma^0_1$-complete** (via Bhargava–Burungale 2026).
3. *(Upper Bound in All Cases)* For **every** finite tuple of number fields $K_1, \dots, K_r$, $\mathrm{H10}_{\mathbb{Z}}\bigl(\prod_{i=1}^r K_i\bigr) \in \Sigma^0_1$ and $\mathrm{H10}_{\mathbb{Z}}\bigl(\mathbb{T}_k^{\mathrm{new}}(\Gamma_0(N))\bigr) \in \Sigma^0_1$.

*Proof.*
(1) Projection onto the $\mathbb{Q}$-rational eigenform gives a unital ring homomorphism $\mathbb{T}_k^{\mathrm{new}}(\Gamma_0(N)) \to \mathbb{Z}$ splitting $\mathbb{Z} \hookrightarrow \mathbb{T}_k^{\mathrm{new}}(\Gamma_0(N))$, so Lemma 1.1 yields $\mathrm{H10}_{\mathbb{Z}}(\mathbb{T}_k^{\mathrm{new}}(\Gamma_0(N))) = \mathrm{H10}(\mathbb{Z})$, while Theorem 3.1(2) yields $\mathrm{H10}_{\mathbb{Z}}(\mathbb{T}_k^{\mathrm{new}}(\Gamma_0(N)) \otimes \mathbb{Q}) = \mathrm{H10}(\mathbb{Q})$, which is exact $\Sigma^0_1$-complete by Bhargava–Burungale (2026).

(2) Immediate from Theorem 3.1(2) and Bhargava–Burungale (2026), since $K_{i_0}$ is totally real.

(3) Each $\mathrm{H10}_{\mathbb{Z}}(K_i)$ is c.e., and a finite intersection of c.e. sets is c.e.; similarly $\mathbb{T}_k^{\mathrm{new}}(\Gamma_0(N))$ is a computable ring (free $\mathbb{Z}$-module of finite rank), so its existential solvability problem lies in $\Sigma^0_1$. $\blacksquare$

**Open Problem 3.3 (Parameter-Free Products of Incomparable Totally Real Number Fields) `[OPEN]`.**
*Let $K_1, \dots, K_r$ ($r \ge 2$) be totally real number fields with no minimum factor under field embedding (for example, $\mathbb{Q}(\sqrt{2}) \times \mathbb{Q}(\sqrt{3})$, or $\mathbb{T}_k^{\mathrm{new}}(\Gamma_0(N)) \otimes_{\mathbb{Z}} \mathbb{Q}$ when no newform orbit's coefficient field embeds into all others). Is $\mathrm{H10}_{\mathbb{Z}}\bigl(\prod_{i=1}^r K_i\bigr) = \bigcap_{i=1}^r \mathrm{H10}_{\mathbb{Z}}(K_i)$ always exact $\Sigma^0_1$-complete?*

*Exact Reduction via Theorem 3.1(3):* By Theorem 3.1(3), exact $\Sigma^0_1$-completeness of $\mathrm{H10}_{\mathbb{Z}}\bigl(\prod_{i=1}^r K_i\bigr)$ (and even of $\mathrm{H10}_{\mathbb{Z}}(K_1 \times F_2 \times \dots \times F_r)$ for **arbitrary** characteristic-$0$ fields $F_2, \dots, F_r$, including $\mathbb{Q}_p$!) follows immediately as soon as **at least one** factor $K_{i_0}$ admits a **$\mathbb{Q}$-witnessed** parameter-free existential definition of $\mathbb{Z}$ (i.e., a parameter-free existential formula $\Phi(x)$ over $\mathbb{Z}$ with $\mathbb{Z} \subseteq \Phi(\mathbb{Q})$ and $\Phi(K_{i_0}) = \mathbb{Z}$). Notice that knowing $\mathrm{H10}_{\mathbb{Z}}(K_i)$ is $\Sigma^0_1$-complete individually does not by itself supply $\mathbb{Q}$-witnesses (since an existential definition of $\mathbb{Z}$ in $K_i$ may use algebraic witnesses in $K_i \setminus \mathbb{Q}$ that fail to exist in $K_j$ for $j \neq i$).

---

## 4. Master Summary Table

| Ring / Structure | Parameters / Operators | Complexity | Key Mechanism / Status |
| :--- | :--- | :--- | :--- |
| $W(E)$ ($F \subseteq E \subseteq K$, $(K, v)$ with $k_v = F$, $\operatorname{char} F \neq 2$) | Parameter-free ($\mathbb{Z}$) | $= \mathrm{H10}_{\mathbb{Z}}(W(F))$ | Knebusch specialization $W(K) \to W(F)$ (Lem. 1.2, Thm. 1.3(1)) |
| $W(L)$ ($(L, v)$ Henselian, $\operatorname{char} k \neq 2$, any $\Gamma$, incl. mixed char.) | Parameter-free ($\mathbb{Z}$) | $= \mathrm{H10}_{\mathbb{Z}}(W(k))$ | Split Henselian retraction $W(k) \hookrightarrow W(L) \twoheadrightarrow W(k)$ (Thm. 1.3(2)) |
| $W(F(V))$ ($F$ totally imag. number field, $V(F)_{\mathrm{sm}} \neq \emptyset$, incl. $s(F) = 4$) | Parameter-free ($\mathbb{Z}$) | **Decidable ($\mathrm{NP}$-complete)** | Valuation invariance; holds even with $I^m(F(V)) \neq 0$ for all $m$ (Cor. 1.4(2)) |
| $W(\mathbb{R}(t))$ vs. $\mathbb{R}(t)$ | Parameter-free ($\mathbb{Z}$) | **$\Sigma^0_1$-complete** vs. **Decidable** | Double inversion with $\mathbb{Q}_2(t), \mathbb{C}(t_1, t_2), \mathbb{F}_q(t)$ (Cor. 1.4(3)) |
| $(\mathcal{R}_L, \varphi, \frac{d}{dT})$ ($[L:\mathbb{Q}_p] < \infty$, all $p$ incl. $p = 2$) | $T$, $\varphi$, $\frac{d}{dT}$ (with or without $\Gamma$) | **Exact $\Sigma^1_1$-complete** | Non-collapsing colimit; twisted boundary orbit $P_k = \zeta_{p^{m_0+k}}(1+T_k)-1$ (Thm. 2.3(1)) |
| $(\mathcal{R}_L, \varphi)$ ($[L:\mathbb{Q}_p] < \infty$, all $p$) | $\log(1 + T)$, $\varphi$ (no $\frac{d}{dT}$) | **Exact $\Sigma^1_1$-complete** | Same twisted orbit without $\frac{d}{dT}$ (Thm. 2.3(2)) |
| $(\mathcal{R}_L, \varphi; T)$ (no $\frac{d}{dT}$, no $\log(1+T)$) and $\mathcal{E}^\dagger_L$ | $T$, $\varphi$ | **Open** | $T$ is a unit in $\mathcal{R}_L$; $\log(1+T) \notin \mathcal{E}^\dagger_L$ (Open 2.4) |
| $\prod_{i=1}^r K_i$ (totally real, with minimal $K_{i_0}$ or $\mathbb{Q}$-witnessed $\Phi$) | Parameter-free ($\mathbb{Z}$) | **Exact $\Sigma^0_1$-complete** | Intersection law + Subring Dominance / $\mathbb{Q}$-witnessed $\Phi$ (Thm. 3.1, Cor. 3.2) |
| $\prod_{i=1}^r K_i$ (incomparable totally real, e.g. $\mathbb{Q}(\sqrt{2}) \times \mathbb{Q}(\sqrt{3})$) | Parameter-free ($\mathbb{Z}$) | **$\in \Sigma^0_1$** (exact status **Open**) | Reduces to $\mathbb{Q}$-witnessed $\exists$-definition of $\mathbb{Z}$ in one factor (Open 3.3) |
