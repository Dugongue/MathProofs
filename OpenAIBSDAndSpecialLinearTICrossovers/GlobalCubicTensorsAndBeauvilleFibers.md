# Global $3 \times 3 \times 3$ and $n \times n \times 3$ Determinantal Tensors over $\mathbb{Q}$, Arithmetic Beauville Fibers, and the QS(4) $\Gamma$-Core under BSD Rank Equality and Abelian-Variety $\Sha$-Finiteness

> **Epistemic Status & Conditional Hypotheses.**
> This note separates **unconditional** algebraic-geometric and arithmetic results from **conditional** consequences of the unrefereed OpenAI Family 386 preprints (`openai/math`, Dec 19, 2026), which claim:
> - **(F386-Rank)** For every elliptic curve $E/\mathbb{Q}$, $\operatorname{rank} E(\mathbb{Q}) = \operatorname{ord}_{s=1} L(E, s)$.
> - **(F386-$\Sha$)** For every abelian variety $A$ over every number field $K$, the Tate–Shafarevich group $\Sha(A/K)$ is finite (and for every prime $p$, the $p$-primary Selmer corank equals $\operatorname{rank} A(K)$).
>
> Every theorem below that invokes **(F386-Rank)** or **(F386-$\Sha$)** is explicitly tagged as **conditional on the unrefereed OpenAI Family 386 preprints**.

---

## 1. Setup: Determinantal Pencils and the Arithmetic Beauville Fiber over $\mathbb{Q}$

Let $n \ge 3$ and let $T \in \mathbb{Q}^{n \times n \times 3}$ be a $3$-tensor with matrix slices $M_1, M_2, M_3 \in \operatorname{Mat}_n(\mathbb{Q})$. Its linear matrix pencil and determinantal ternary form are
\[
M_T(x, y, z) = x M_1 + y M_2 + z M_3 \in \operatorname{Mat}_n\bigl(\mathbb{Q}[x, y, z]_1\bigr), \qquad
D_T(x, y, z) = \det\bigl(M_T(x, y, z)\bigr) \in \mathbb{Q}[x, y, z]_n.
\]
We say $T$ is **smooth** if $C_T = V(D_T) \subset \mathbb{P}^2_{\mathbb{Q}}$ is a smooth plane curve of degree $n$ (and hence genus $g = \binom{n-1}{2}$). Under $(A, B, C) \in \mathrm{GL}_n(\mathbb{Q}) \times \mathrm{GL}_n(\mathbb{Q}) \times \mathrm{GL}_3(\mathbb{Q})$, the transformed pencil $S = (A, B, C) \cdot T$ satisfies
\[
M_S(x) = A \, M_T(C^{\mathsf{T}} x)\, B^{\mathsf{T}}, \qquad D_S(x) = (\det A)(\det B)\, D_T(C^{\mathsf{T}} x).
\]
Two tensors $T, S$ with the same curve $V(D_T) = V(D_S)$ are **strictly equivalent** (or $\mathrm{GL}_n(\mathbb{Q})^2$-equivalent) if there exist $A, B \in \mathrm{GL}_n(\mathbb{Q})$ such that $A M_T(x) B^{\mathsf{T}} = M_S(x)$ identically. Define the **arithmetic Beauville fiber** of a smooth plane curve $C = V(D) \subset \mathbb{P}^2_{\mathbb{Q}}$ of degree $n$ by
\[
\mathcal{B}_{\mathbb{Q}}(C) := \bigl\{ M \in \operatorname{Mat}_n\bigl(\mathbb{Q}[x, y, z]_1\bigr) : \det M = D \bigr\} \big/ \bigl(\mathrm{GL}_n(\mathbb{Q}) \times \mathrm{GL}_n(\mathbb{Q})\bigr).
\]
(Equivalently, one may take all $M$ with $\det M \in \mathbb{Q}^\times D$ modulo $\mathrm{GL}_n(\mathbb{Q})^2$, since rescaling a single row of $M$ normalizes $\det M$ to $D$.)

### 1.1 Unconditional Arithmetic Beauville Correspondence over Any Field $K$

Let $\operatorname{Pic}^d(C)$ denote the set of isomorphism classes of **$K$-rational line bundles** of degree $d$ on $C$, and let $\operatorname{Pic}^d_{C/K}(K)$ denote the $K$-points of the Picard scheme (Galois-invariant line bundle classes on $C_{\overline{K}}$). Denote by $\Theta = \{\mathcal{L} \in \operatorname{Pic}^{g-1}_{C/K} : h^0(C, \mathcal{L}) > 0\}$ the canonical theta divisor (for $n = 3$, $g = 1$ and $\Theta = \{\mathcal{O}_C\}$).

**Theorem 1.1 (Arithmetic Beauville Correspondence, Unconditional).**
*Let $C = V(D) \subset \mathbb{P}^2_K$ be a smooth plane curve of degree $n \ge 3$ and genus $g = \binom{n-1}{2}$ over an arbitrary field $K$.*
1. *(Bijection)* The map $M \mapsto \mathcal{L}_M := \operatorname{coker}(M)(-1)$ induces a bijection
   \[
   \mathcal{B}_K(C) \;\xrightarrow{\;\sim\;}\; \operatorname{Pic}^{g-1}(C) \setminus \Theta(K).
   \]
2. *(Scalar Strict Stabilizer)* Every $M \in \mathcal{B}_K(C)$ has scalar strict endomorphism algebra $E_M = \{(X, Y) \in \operatorname{Mat}_n(K)^2 : X M = M Y\} = K \cdot (I_n, I_n)$.
3. *(Transpose = Serre Duality Involution)* Slice-wise transposition $M \mapsto M^{\mathsf{T}}$ acts on $\operatorname{Pic}^{g-1}(C) \setminus \Theta(K)$ via $\mathcal{L} \mapsto \omega_C \otimes \mathcal{L}^{-1}$. For $n = 3$ ($\omega_C \cong \mathcal{O}_C$), $M \mapsto M^{\mathsf{T}}$ is inversion $\mathcal{L} \mapsto \mathcal{L}^{-1}$ in $\operatorname{Pic}^0(C)$, so $M$ is strictly equivalent to $M^{\mathsf{T}}$ (i.e., equivalent to a symmetric determinantal representation) if and only if $\mathcal{L}_M \in \operatorname{Pic}^0(C)[2] \setminus \{\mathcal{O}_C\}$.

*Proof.*
(1) Given $M \in \operatorname{Mat}_n(K[x,y,z]_1)$ with $\det M = D$, smoothness of $C$ implies $\operatorname{rank} M(p) = n - 1$ at every $p \in C(\overline{K})$ (otherwise all $(n-1) \times (n-1)$ minors vanish at $p$, forcing $\nabla D(p) = 0$). Hence $\mathcal{F} = \operatorname{coker}(M)$ sits in the exact sequence
\[
0 \longrightarrow \mathcal{O}_{\mathbb{P}^2_K}(-1)^{\oplus n} \xrightarrow{\;M\;} \mathcal{O}_{\mathbb{P}^2_K}^{\oplus n} \longrightarrow \mathcal{F} \longrightarrow 0
\]
and is a $K$-rational line bundle on $C$. Twisting by $\mathcal{O}_{\mathbb{P}^2}(-1)$ and using $H^i(\mathbb{P}^2_K, \mathcal{O}(-1)) = H^i(\mathbb{P}^2_K, \mathcal{O}(-2)) = 0$ for all $i$ gives $H^0(C, \mathcal{F}(-1)) = H^1(C, \mathcal{F}(-1)) = 0$. By Riemann–Roch, $\deg(\mathcal{F}(-1)) = g - 1$, so $\mathcal{L}_M := \mathcal{F}(-1) \in \operatorname{Pic}^{g-1}(C) \setminus \Theta(K)$.

Conversely, let $\mathcal{L} \in \operatorname{Pic}^{g-1}(C)$ with $H^0(C, \mathcal{L}) = 0$ (hence $H^1(C, \mathcal{L}) = 0$ by Riemann–Roch), and set $\mathcal{F} = \mathcal{L}(1)$. Then $H^0(\mathcal{F}(m)) = 0$ for $m \le -1$ and $H^1(\mathcal{F}(m)) = 0$ for $m \ge -1$ (for $m \ge 0$, $\deg(\mathcal{F}(m)) = g - 1 + (m+1)n > 2g - 2$ since $n \ge 3$). Hence $\mathcal{F}$ is $0$-regular in the sense of Castelnuovo–Mumford (cohomology commutes with flat base change $K \to \overline{K}$), so $H^0(C, \mathcal{F}) \otimes_K \mathcal{O}_{\mathbb{P}^2_K} \to \mathcal{F}$ is surjective with $h^0(C, \mathcal{F}) = \chi(C, \mathcal{F}) = n$. Its kernel $\mathcal{K}$ is a rank-$n$ vector bundle on $\mathbb{P}^2_K$ with $H^0(\mathbb{P}^2_K, \mathcal{K}(1)) = \ker\bigl(H^0(\mathcal{O}(1))^n \to H^0(\mathcal{F}(1))\bigr)$ of dimension $3n - 2n = n$. Over $\overline{K}$, Beauville (2000, Prop. 3.1) shows $\mathcal{K}_{\overline{K}} \cong \mathcal{O}_{\mathbb{P}^2_{\overline{K}}}(-1)^{\oplus n}$, so the natural $K$-morphism
\[
H^0\bigl(\mathbb{P}^2_K, \mathcal{K}(1)\bigr) \otimes_K \mathcal{O}_{\mathbb{P}^2_K}(-1) \longrightarrow \mathcal{K}
\]
becomes an isomorphism after faithfully flat base change to $\overline{K}$, and is therefore an isomorphism over $K$. Choosing $K$-bases of $H^0(\mathbb{P}^2_K, \mathcal{K}(1))$ and $H^0(C, \mathcal{F})$ represents $\mathcal{K} \hookrightarrow H^0(C, \mathcal{F}) \otimes_K \mathcal{O}_{\mathbb{P}^2_K}$ by a linear matrix $M \in \operatorname{Mat}_n(K[x,y,z]_1)$ with $\det M \in K^\times D$, rescalable to $\det M = D$. Any two choices of bases differ by $\mathrm{GL}_n(K)^2$; conversely, an isomorphism $\mathcal{F} \cong \mathcal{F}'$ lifts uniquely to an isomorphism of their minimal free resolutions on $\mathbb{P}^2_K$, giving strict equivalence.

(2) Any $(X, Y) \in E_M$ induces an endomorphism of the line bundle $\mathcal{F} = \operatorname{coker}(M)$ on the smooth geometrically connected projective curve $C$, and $\operatorname{End}_{\mathcal{O}_C}(\mathcal{F}) = H^0(C, \mathcal{O}_C) = K$, forcing $(X, Y) = \lambda (I_n, I_n)$.

(3) Applying $\mathcal{H}om_{\mathcal{O}_{\mathbb{P}^2}}(-, \mathcal{O}_{\mathbb{P}^2}(-1))$ to the resolution of $\mathcal{F}$ yields $\operatorname{coker}(M^{\mathsf{T}}) \cong \mathcal{E}xt^1_{\mathcal{O}_{\mathbb{P}^2}}(\mathcal{F}, \mathcal{O}_{\mathbb{P}^2}(-1)) \cong \mathcal{F}^{-1}(n - 1)$ by Grothendieck duality ($\omega_C \cong \mathcal{O}_C(n-3)$). Twisting by $\mathcal{O}(-1)$ gives $\mathcal{L}_{M^{\mathsf{T}}} = \mathcal{F}^{-1}(n-2) = \mathcal{L}_M^{-1}(n-3) = \omega_C \otimes \mathcal{L}_M^{-1}$. $\square$

### 1.2 The Brauer Obstruction over $\mathbb{Q}$ and Exact Relationship to $J(C)(\mathbb{Q})$

Let $K = \mathbb{Q}$ and let $J = \operatorname{Jac}(C) = \operatorname{Pic}^0_{C/\mathbb{Q}}$ be the Jacobian of a smooth plane curve $C = V(D) \subset \mathbb{P}^2_{\mathbb{Q}}$ of degree $n \ge 3$. The Leray spectral sequence for $C \to \operatorname{Spec} \mathbb{Q}$ and $\mathbb{G}_m$ yields the exact sequence
\[
0 \longrightarrow \operatorname{Pic}^0(C) \longrightarrow J(\mathbb{Q}) \xrightarrow{\;\beta\;} \operatorname{Br}(\mathbb{Q}) \longrightarrow \operatorname{Br}(C).
\]

**Proposition 1.2 (Finite Index of $\operatorname{Pic}^0(C)$ in $J(\mathbb{Q})$, Unconditional).**
*Let $C \subset \mathbb{P}^2_{\mathbb{Q}}$ be a smooth plane curve of degree $n \ge 3$, and let $S_{\mathrm{bad}}(C)$ be the finite computable set of places $v$ of $\mathbb{Q}$ where $C(\mathbb{Q}_v) = \emptyset$.*
1. *For every place $v \notin S_{\mathrm{bad}}(C)$, the local Brauer obstruction $\beta_v: J(\mathbb{Q}_v) \to \operatorname{Br}(\mathbb{Q}_v)$ is zero. In particular, if $C$ is **everywhere locally soluble** (for $n = 3$, this includes every non-trivial torsor $[C] \in \Sha(J/\mathbb{Q})[3]$ with $C(\mathbb{Q}) = \emptyset$!), then $\beta = 0$ by Hasse–Brauer–Noether and $\operatorname{Pic}^0(C) = J(\mathbb{Q})$.*
2. *In general, $\beta$ factors through $\bigoplus_{v \in S_{\mathrm{bad}}(C)} \operatorname{Br}(\mathbb{Q}_v)[n] \cong (\mathbb{Z}/n\mathbb{Z})^{|S_{\mathrm{bad}}(C)|}$. Hence $\operatorname{Pic}^0(C) = \ker \beta$ is an effectively computable finite-index subgroup of $J(\mathbb{Q})$ of index dividing $n^{|S_{\mathrm{bad}}(C)|}$ (and containing $n J(\mathbb{Q})$). In particular, $\operatorname{rank} \operatorname{Pic}^0(C) = \operatorname{rank} J(\mathbb{Q})$.*

*Proof.*
(1) A point $P_v \in C(\mathbb{Q}_v)$ defines a section of $C_{\mathbb{Q}_v} \to \operatorname{Spec} \mathbb{Q}_v$, splitting $\operatorname{Br}(\mathbb{Q}_v) \to \operatorname{Br}(C_{\mathbb{Q}_v})$, so $\beta_v = 0$. By Hasse–Brauer–Noether, $\operatorname{Br}(\mathbb{Q}) \hookrightarrow \bigoplus_v \operatorname{Br}(\mathbb{Q}_v)$, so $\beta = (\beta_v)_v = 0$ whenever $S_{\mathrm{bad}}(C) = \emptyset$.
(2) The hyperplane section $\mathcal{O}_C(1)$ is a $\mathbb{Q}$-rational divisor of degree $n$, so the index $I(C_{\mathbb{Q}_v})$ divides $n$ at every place $v$. By corestriction along a zero-cycle of degree $n$, $\ker(\operatorname{Br}(\mathbb{Q}_v) \to \operatorname{Br}(C_{\mathbb{Q}_v})) \subseteq \operatorname{Br}(\mathbb{Q}_v)[n] \cong \mathbb{Z}/n\mathbb{Z}$ (and for $v = \infty$, $n$ odd implies $C(\mathbb{R}) \neq \emptyset$, while for $n$ even $\operatorname{Br}(\mathbb{R})[n] \cong \mathbb{Z}/2\mathbb{Z}$). For every good prime $p > 4 g^2$ (and for $n = 3$, **every** good prime $p \ge 2$, since $p + 1 - 2\sqrt{p} > 0$), $C(\mathbb{F}_p) \neq \emptyset$ by Hasse–Weil and lifts to $C(\mathbb{Q}_p)$ by Hensel's lemma, so $S_{\mathrm{bad}}(C)$ is finite and computable. Each local map $\beta_v: J(\mathbb{Q}_v) \to \operatorname{Br}(\mathbb{Q}_v)[n]$ is a homomorphism computable on any given $P \in J(\mathbb{Q})$ (via the local Tate–Lichtenbaum pairing or by testing whether $P$ lifts to a $\mathbb{Q}_v$-rational divisor on $C_{\mathbb{Q}_v}$). Hence $\operatorname{Pic}^0(C) = \ker \beta$ has index dividing $n^{|S_{\mathrm{bad}}(C)|}$ in $J(\mathbb{Q})$, preserving the rank. $\square$

### 1.3 Closed-Form Beauville Pencil for Weierstrass Cubics and $\mathrm{GL}_3^3$ vs. $\mathrm{SL}_3^3$ Splitting

When $C = E/\mathbb{Q}$ is a smooth Weierstrass cubic $D(x, y, z) = y^2 z - x^3 - a x z^2 - b z^3 = 0$ with flex $O = [0:1:0]$, Theorem 1.1 admits a universal closed-form realization via the Hilbert–Burch resolution of the degree-$3$ scheme $Z_P = 2O + P$ for any $P = (x_0, y_0) \in E(\mathbb{Q}) \setminus \{O\}$. Setting $X = x - x_0 z$, $Y = y - y_0 z$, $Z = z$, the $2 \times 2$ minors of the top two rows of
\[
M_P(x, y, z) = \begin{pmatrix} Z & X & 0 \\ 0 & Y & X \\ -(X + 3 x_0 Z) & (3 x_0^2 + a) Z & Y + 2 y_0 Z \end{pmatrix}
\]
are $(X^2,\; -ZX,\; ZY)$, which generate $I(2O + P)_2$; expanding along the third row gives $\det M_P(x, y, z) = D(x, y, z)$ identically, and $\mathcal{L}_{M_P} \cong \mathcal{O}_E(P - O)$.

**Proposition 1.3 ($\mathrm{GL}_3(\mathbb{Q})^2$ vs. $\mathrm{SL}_3(\mathbb{Q})^2$ and $\mathrm{SL}_3(\mathbb{Q})^3$ Obstructions, Unconditional).**
*Let $T, S \in \mathbb{Q}^{3 \times 3 \times 3}$ be smooth tensors with $D_T = D_S = D$.*
1. *(Fixed-curve $\mathrm{SL}_3^2$ splitting)* By Theorem 1.1(2), $E_T = \mathbb{Q}(I_3, I_3)$. If $A_0 M_T B_0^{\mathsf{T}} = M_S$ for $(A_0, B_0) \in \mathrm{GL}_3(\mathbb{Q})^2$, then $\det A_0 \det B_0 = 1$ and all strict equivalences have the form $(\lambda A_0, \lambda^{-1} B_0)$ ($\lambda \in \mathbb{Q}^\times$). Hence $T$ and $S$ are $\mathrm{SL}_3(\mathbb{Q})^2$-equivalent if and only if $\det B_0 \in (\mathbb{Q}^\times)^3$. In particular, every single point of the Beauville fiber $\mathcal{B}_{\mathbb{Q}}(C)$ splits into a $\mathbb{Q}^\times / (\mathbb{Q}^\times)^3$-torsor of infinitely many $\mathrm{SL}_3(\mathbb{Q})^2$-orbits.
2. *(Full $\mathrm{SL}_3^3$ criterion)* For any fixed $[P] \in \operatorname{Aut}_{\mathrm{PGL}_3(\mathbb{Q})}(C)$ with representative $C_0 = P^{\mathsf{T}}$ and strict equivalence $A_0 M_T(C_0^{\mathsf{T}} x) B_0^{\mathsf{T}} = M_S(x)$, there exists $(A, B, C) \in \mathrm{SL}_3(\mathbb{Q})^3$ with $[C^{\mathsf{T}}] = [P]$ and $(A, B, C) \cdot T = S$ if and only if
   \[
   \det A_0 \det B_0 \det C_0 = 1, \qquad \det B_0 \in (\mathbb{Q}^\times)^3, \qquad \det C_0 \in (\mathbb{Q}^\times)^3.
   \]
   In particular, for a Weierstrass cubic $E/\mathbb{Q}$ with $\operatorname{Aut}_{\mathrm{PGL}_3(\mathbb{Q})}(E) = \{[I_3], [\operatorname{diag}(1, -1, 1)]\}$ (e.g., $j(E) \notin \{0, 1728\}$ and $E(\mathbb{Q})[3] = \{O\}$) and any $P \in E(\mathbb{Q}) \setminus E(\mathbb{Q})[2]$, $M_P$ and $M_P^{\mathsf{T}} \sim_{\mathrm{GL}_3^2} M_{-P}$ are **$\mathrm{GL}_3(\mathbb{Q})^3$-equivalent** (via $C_{\mathrm{inv}} = \operatorname{diag}(1, -1, 1)$), yet **NOT $\mathrm{SL}_3(\mathbb{Q})^3$-equivalent** (because $\det A_0 \det B_0 \det C_{\mathrm{inv}} = -1 \neq 1$).

*Proof.* Immediate from Lemma 1.1 and Remark 1.3 of `DeterminantalHypersurfaces.md` applied over $\mathbb{Q}$ (using $\det(\alpha^{-1}\lambda A_0, \lambda^{-1} B_0, \alpha C_0) = (\alpha^{-3}\lambda^3 \det A_0, \lambda^{-3}\det B_0, \alpha^3 \det C_0)$), noting that $D(x, -y, z) = D(x, y, z)$ forces $\det A_0 \det B_0 = +1$ while $\det C_{\mathrm{inv}} = -1$. $\square$

---

## 2. Direct Fallout for $3 \times 3 \times 3$ Tensors over $\mathbb{Q}$ (Conditional on Family 386)

**Theorem 2.1 (Effective Arithmetic Structure of $3 \times 3 \times 3$ Determinantal Cubics, Conditional on Family 386).**
*Assume **(F386-$\Sha$)** (finiteness of $\Sha(E/\mathbb{Q})$ for elliptic curves $E/\mathbb{Q}$). Then for every smooth $3 \times 3 \times 3$ tensor $T \in \mathbb{Q}^{3 \times 3 \times 3}$ with determinantal plane cubic $C_T = V(\det M_T) \subset \mathbb{P}^2_{\mathbb{Q}}$ and Jacobian $J_T = \operatorname{Jac}(C_T)$:*
1. *(Point-Existence Decidability)* Whether $C_T(\mathbb{Q}) \neq \emptyset$ is **effectively decidable**.
2. *(Effective Mordell–Weil)* A complete generating set (and $\mathbb{Z}$-basis modulo torsion) of $J_T(\mathbb{Q})$ is **effectively computable**.
3. *(Effective Parameterization of the Arithmetic Beauville Fiber)* The finite-index subgroup $\operatorname{Pic}^0(C_T) \subseteq J_T(\mathbb{Q})$ is effectively computable as an explicit finitely generated abelian group $\mathbb{Z}^r \oplus T_0$, and the entire arithmetic Beauville fiber $\mathcal{B}_{\mathbb{Q}}(C_T) \cong \operatorname{Pic}^0(C_T) \setminus \{\mathcal{O}_{C_T}\}$ is **effectively parameterizable** (each element explicitly realized as a $3 \times 3$ linear matrix $M_{\mathcal{L}}(x, y, z)$ over $\mathbb{Q}$).
4. *(Exact Analytic Finiteness Criterion — additionally assuming **(F386-Rank)**)* The arithmetic Beauville fiber $\mathcal{B}_{\mathbb{Q}}(C_T)$ is finite if and only if
   \[
   \operatorname{ord}_{s=1} L(J_T, s) = 0.
   \]
   When $\operatorname{ord}_{s=1} L(J_T, s) = 0$, $C_T$ admits at most $15$ $\mathrm{GL}_3(\mathbb{Q})^2$-inequivalent determinantal representations over $\mathbb{Q}$ (exact count $|\operatorname{Pic}^0(C_T)_{\mathrm{tors}}| - 1 \le |J_T(\mathbb{Q})_{\mathrm{tors}}| - 1 \le 15$ by Mazur's torsion theorem). When $\operatorname{ord}_{s=1} L(J_T, s) \ge 1$, $C_T$ admits countably infinitely many $\mathrm{GL}_3(\mathbb{Q})^2$-inequivalent (and, since $\operatorname{Aut}_{\mathrm{PGL}_3(\mathbb{Q})}(C_T)$ is finite, countably infinitely many $\mathrm{GL}_3(\mathbb{Q})^3$-inequivalent) determinantal representations over $\mathbb{Q}$.

*Proof.*
First, from the ternary cubic $D_T \in \mathbb{Q}[x, y, z]_3$, an explicit Weierstrass model of $J_T = \operatorname{Jac}(C_T)$ is computed unconditionally via classical Aronhold invariants (An–Kim–Marshall–Marshall–McCallum–Perlis, 2001).

*(1) Deciding $C_T(\mathbb{Q}) \neq \emptyset$.* Test everywhere-local solubility $C_T(\mathbb{Q}_v) \neq \emptyset$ unconditionally (every real cubic has real points; every good prime $p \ge 2$ has smooth $\mathbb{F}_p$-points by Hasse–Weil lifting via Hensel; finitely many bad primes $p \mid \operatorname{Disc}(D_T)$ are decided by Hensel's lemma). If local solubility fails at some $p$, halt and output **NO**. Otherwise, the torsor class $[C_T]$ lies in $\Sha(J_T/\mathbb{Q})[3] \subseteq \Sha(J_T/\mathbb{Q})[3^\infty]$, represented by an explicitly computable class $\xi \in \operatorname{Sel}^{(3)}(J_T/\mathbb{Q})$. Run two semi-algorithms in parallel:
- *Search branch:* enumerate points of $C_T(\mathbb{Q})$ by increasing height; halt and output **YES** if a rational point is found.
- *Obstruction branch:* for $k = 1, 2, \dots$, effectively compute the finite Selmer group $\operatorname{Sel}^{(3^k)}(J_T/\mathbb{Q})$ and the image $I_k := \operatorname{im}\bigl(\operatorname{Sel}^{(3^k)}(J_T/\mathbb{Q}) \xrightarrow{3^{k-1}} \operatorname{Sel}^{(3)}(J_T/\mathbb{Q})\bigr)$. From the exact sequence
  \[
  0 \longrightarrow J_T(\mathbb{Q})/3 J_T(\mathbb{Q}) \longrightarrow I_k \longrightarrow 3^{k-1} \Sha(J_T/\mathbb{Q})[3^k] \longrightarrow 0,
  \]
  finiteness of $\Sha(J_T/\mathbb{Q})[3^\infty]$ under **(F386-$\Sha$)** guarantees an integer $k_0 \ge 1$ with $3^{k_0-1} \Sha(J_T/\mathbb{Q})[3^{k_0}] = 0$, so $I_{k_0} = J_T(\mathbb{Q})/3 J_T(\mathbb{Q})$. Hence $[C_T] \neq 0 \iff \xi \notin J_T(\mathbb{Q})/3 J_T(\mathbb{Q}) \iff \exists k \ge 1$ with $\xi \notin I_k$. Halt and output **NO** as soon as $\xi \notin I_k$.

Exactly one branch terminates, deciding $C_T(\mathbb{Q}) \neq \emptyset$.

*(2) Effective Mordell–Weil for $J_T(\mathbb{Q})$.* Compute $J_T(\mathbb{Q})_{\mathrm{tors}}$ unconditionally (Lutz–Nagell / Mazur). Run $2^k$-descent ($k = 1, 2, \dots$) to compute the decreasing chain of finite subgroups $I_k^{(2)} = \operatorname{im}(\operatorname{Sel}^{(2^k)}(J_T/\mathbb{Q}) \xrightarrow{2^{k-1}} \operatorname{Sel}^{(2)}(J_T/\mathbb{Q})) \supseteq J_T(\mathbb{Q})/2 J_T(\mathbb{Q})$ in parallel with enumerating points of $J_T(\mathbb{Q})$ of height $\le H$, whose images generate $W_H \subseteq J_T(\mathbb{Q})/2 J_T(\mathbb{Q}) \subseteq \operatorname{Sel}^{(2)}(J_T/\mathbb{Q})$. Under **(F386-$\Sha$)**, $\Sha(J_T/\mathbb{Q})[2^\infty]$ is finite, so $I_k^{(2)} = J_T(\mathbb{Q})/2 J_T(\mathbb{Q}) = W_H$ for sufficiently large $k, H$. Once $W_H = I_k^{(2)}$, we obtain exact coset representatives of $J_T(\mathbb{Q})/2 J_T(\mathbb{Q})$, and the standard effective Néron–Tate height-descent bound (Silverman) yields a full generating set of $J_T(\mathbb{Q})$.

*(3) Effective Parameterization of $\mathcal{B}_{\mathbb{Q}}(C_T)$.* By Proposition 1.2, $\operatorname{Pic}^0(C_T) = \ker(\beta: J_T(\mathbb{Q}) \to \bigoplus_{p \in S_{\mathrm{bad}}(C_T)} \mathbb{Z}/3\mathbb{Z})$. Evaluating $\beta$ on the computed generators of $J_T(\mathbb{Q})$ and taking the integer kernel (Hermite normal form) yields explicit generators of $\operatorname{Pic}^0(C_T) \cong \mathbb{Z}^r \oplus T_0$. For each $\mathcal{L} \in \operatorname{Pic}^0(C_T) \setminus \{\mathcal{O}_{C_T}\}$, $h^0(C_T, \mathcal{L}(1)) = 3$, so computing a $\mathbb{Q}$-basis of $H^0(C_T, \mathcal{L}(1))$ and resolving $\mathcal{F} = \mathcal{L}(1)$ on $\mathbb{P}^2_{\mathbb{Q}}$ (or applying the closed-form matrix $M_P$ of Section 1.3 whenever $C_T(\mathbb{Q}) \neq \emptyset$) produces an explicit $M_{\mathcal{L}} \in \operatorname{Mat}_3(\mathbb{Q}[x, y, z]_1)$ with $\det M_{\mathcal{L}} = D_T$.

*(4) Analytic Finiteness Criterion.* By Theorem 1.1(1) and Proposition 1.2(2), $|\mathcal{B}_{\mathbb{Q}}(C_T)| < \infty \iff \operatorname{rank} \operatorname{Pic}^0(C_T) = 0 \iff \operatorname{rank} J_T(\mathbb{Q}) = 0$. Under **(F386-Rank)**, $\operatorname{rank} J_T(\mathbb{Q}) = 0 \iff \operatorname{ord}_{s=1} L(J_T, s) = 0$. In the rank-$0$ case, $|\mathcal{B}_{\mathbb{Q}}(C_T)| = |\operatorname{Pic}^0(C_T)_{\mathrm{tors}}| - 1 \le |J_T(\mathbb{Q})_{\mathrm{tors}}| - 1 \le 15$ by Mazur's theorem ($|E(\mathbb{Q})_{\mathrm{tors}}| \le 16$). In the rank-$\ge 1$ case, $|\mathcal{B}_{\mathbb{Q}}(C_T)| = \aleph_0$, and since $\operatorname{Aut}_{\mathrm{PGL}_3(\mathbb{Q})}(C_T)$ is finite (Matsumura–Monsky, 1963), the quotient $\mathcal{B}_{\mathbb{Q}}(C_T) / \operatorname{Aut}_{\mathrm{PGL}_3(\mathbb{Q})}(C_T)$ remains countably infinite. $\square$

### 2.1 Contrast with Unconditional Decidability (Sarkisyan's Theorem)

It is essential to distinguish **pairwise isomorphism decision** from **global fiber structure**:
- **Unconditionally decidable (already known without Family 386):** Given two tensors $T, S \in \mathbb{Q}^{n \times n \times m}$, deciding $\mathrm{TI}_{\mathbb{Q}}(T, S)$ and $\mathrm{TI}_{\mathrm{SL},\mathbb{Q}}(T, S)$ is unconditionally decidable for all $n, m$ by Sarkisyan's theorem (1979) / Grunewald–Segal (1980) on rational orbits of reductive algebraic groups (and for smooth $n \times n \times 3$ tensors, even more elementarily: compute the finite set $\mathrm{Iso}_{\mathrm{PGL}_3(\mathbb{Q})}(D_T, D_S)$ from flexes, solve linear strict equivalence, and test $n$-th power conditions in $\mathbb{Q}^\times$ via Proposition 1.3).
- **What Family 386 newly supplies:** Sarkisyan's theorem says nothing about the global set $\mathcal{B}_{\mathbb{Q}}(C_T)$ of *all* inequivalent determinantal representations of $C_T$, whether $\mathcal{B}_{\mathbb{Q}}(C_T)$ is finite or infinite, or whether $C_T(\mathbb{Q}) \neq \emptyset$. Theorem 2.1 shows that **(F386-$\Sha$)** and **(F386-Rank)** completely resolve the global arithmetic structure of $\mathcal{B}_{\mathbb{Q}}(C_T)$, yielding effective parameterization and the exact analytic finiteness criterion $\operatorname{ord}_{s=1} L(J_T, s) = 0$.

---

## 3. Higher $n \times n \times 3$ Tensors over $\mathbb{Q}$ ($g = \binom{n-1}{2} \ge 3$) and Honest Limits

For $n \ge 4$, a smooth tensor $T \in \mathbb{Q}^{n \times n \times 3}$ defines a smooth plane curve $C_T = V(\det M_T) \subset \mathbb{P}^2_{\mathbb{Q}}$ of degree $n$ and genus $g = \binom{n-1}{2} \ge 3$, whose Jacobian $J(C_T)/\mathbb{Q}$ is a $g$-dimensional abelian variety.

### 3.1 What Abelian-Variety $\Sha$-Finiteness Buys

Because $T$ itself provides a basepoint $\mathcal{L}_T \in \operatorname{Pic}^{g-1}(C_T) \setminus \Theta(\mathbb{Q})$, translating by $\mathcal{L}_T^{-1}$ identifies $\operatorname{Pic}^{g-1}(C_T)$ with $\operatorname{Pic}^0(C_T) \subseteq J(C_T)(\mathbb{Q})$ and identifies the arithmetic Beauville fiber with
\[
\mathcal{B}_{\mathbb{Q}}(C_T) \;\cong\; \operatorname{Pic}^0(C_T) \setminus (\Theta - \mathcal{L}_T)(\mathbb{Q}).
\]

**Lemma 3.1 (Rank-0 Finiteness Criterion for All $n \ge 3$, Unconditional).**
*For every smooth $n \times n \times 3$ tensor $T/\mathbb{Q}$ ($n \ge 3$), $|\mathcal{B}_{\mathbb{Q}}(C_T)| < \infty$ if and only if $\operatorname{rank} J(C_T)(\mathbb{Q}) = 0$.*

*Proof.* Set $\Gamma = \operatorname{Pic}^0(C_T) \subseteq J(C_T)(\mathbb{Q})$. By Proposition 1.2(2), $\operatorname{rank} \Gamma = \operatorname{rank} J(C_T)(\mathbb{Q})$. If $\operatorname{rank} \Gamma = 0$, then $\Gamma$ is finite, hence $\mathcal{B}_{\mathbb{Q}}(C_T)$ is finite. Conversely, suppose $\operatorname{rank} \Gamma \ge 1$ and pick $P \in \Gamma$ of infinite order. Let $Z = \overline{\langle P \rangle} \subseteq J(C_T)$ be the Zariski closure of $\langle P \rangle$, and let $Z^0$ be its identity component (a positive-dimensional irreducible abelian subvariety containing $0$). Since $0 \notin \Theta - \mathcal{L}_T$ (as $\mathcal{L}_T \notin \Theta$), the closed subset $Z^0 \cap (\Theta - \mathcal{L}_T)$ is a **proper** closed subset of $Z^0$. Since $\langle P \rangle \cap Z^0$ is Zariski-dense in $Z^0$, infinitely many multiples $m P \in \Gamma \cap Z^0$ must avoid $\Theta - \mathcal{L}_T$ (otherwise $\langle P \rangle \cap Z^0$ would lie in the proper closed subset $(Z^0 \cap (\Theta - \mathcal{L}_T)) \cup F$ for a finite set $F$, contradicting Zariski-density). Thus $|\mathcal{B}_{\mathbb{Q}}(C_T)| = \infty$. $\square$

**Theorem 3.2 (Effective Mordell–Weil and Fiber Enumeration for $n \times n \times 3$, Conditional on Family 386).**
*Assume **(F386-$\Sha$)** (finiteness of $\Sha(A/\mathbb{Q})$ for all abelian varieties $A/\mathbb{Q}$). Then for every smooth $n \times n \times 3$ tensor $T \in \mathbb{Q}^{n \times n \times 3}$ ($n \ge 4$):*
1. *The Mordell–Weil group $J(C_T)(\mathbb{Q})$ (torsion plus a full set of generators of the free part) is **effectively computable** via terminating $2^k$-descent combined with height search and explicit Néron–Tate height bounds for abelian varieties.*
2. *The finite-index subgroup $\operatorname{Pic}^0(C_T) \subseteq J(C_T)(\mathbb{Q})$ is effectively computable, whether $|\mathcal{B}_{\mathbb{Q}}(C_T)|$ is finite or infinite is **effectively decidable** (by testing $\operatorname{rank} J(C_T)(\mathbb{Q}) = 0$ via Lemma 3.1), and $\mathcal{B}_{\mathbb{Q}}(C_T)$ is **effectively enumerable** (for each element $\mathcal{L} \in \operatorname{Pic}^{g-1}(C_T)$, checking $\mathcal{L} \notin \Theta$, i.e. $h^0(C_T, \mathcal{L}) = 0$, is a finite Riemann–Roch linear-algebra computation, and constructing $M_{\mathcal{L}}$ is finite linear algebra via Theorem 1.1(1)).*

### 3.2 What Family 386 Does **NOT** Buy (Honest Limits)

1. **No analytic rank-0 criterion for $n \ge 4$ ($g \ge 3$):** **(F386-Rank)** is claimed only for elliptic curves $E/\mathbb{Q}$, not for higher-dimensional Jacobians $J(C_T)$ ($g = \binom{n-1}{2} \ge 3$). For $n \ge 4$, Theorem 3.2 decides finiteness of $\mathcal{B}_{\mathbb{Q}}(C_T)$ via terminating descent on $J(C_T)$, NOT via $\operatorname{ord}_{s=1} L(J(C_T), s) = 0$.
2. **No effective Mordell–Lang for $\Gamma \cap (\Theta - \mathcal{L}_T)$:** While testing $\mathcal{L} \notin \Theta$ for any *individual* $\mathcal{L} \in \Gamma$ is elementary, $\Sha$-finiteness does not by itself compute the complete finite list of exceptional cosets $\Gamma \cap (\Theta - \mathcal{L}_T)$ predicted by Faltings' theorem.
3. **No removal of Grunwald–Wang $n$-th power obstructions at $n = 8$:** For global $\mathrm{TI}_{\mathrm{SL}}$ over a number field $K$, Proposition 1.2 of `DeterminantalHypersurfaces.md` (over $K$) reduces $\mathrm{SL}_n(K)^2$-equivalence at a fixed curve to testing $\det B_0 \in (K^\times)^n$. By the Grunwald–Wang theorem at $n = 8$:
   - Over $\mathbb{Q}$, $16 \in (\mathbb{Q}_v^\times)^8$ for every place $v \neq 2$ yet $16 \notin (\mathbb{Q}^\times)^8$ (failure of the almost-everywhere local-global principle).
   - Over $K = \mathbb{Q}(\sqrt{7})$, $16 \in (K_v^\times)^8$ for **every** place $v$ of $K$ (including $v \mid 2$, since $\mathbb{Q}_2(\sqrt{7}) = \mathbb{Q}_2(\sqrt{-1})$ where $16 = (1+i)^8$), yet $16 \notin (K^\times)^8$ (failure of the full Hasse principle for $\mathrm{TI}_{\mathrm{SL}, K}$ at $n = 8$).
   This obstruction lives in Kummer cohomology $H^1(K, \mu_n)$ (norm-$1$ tori), which is completely independent of $\Sha(J(C_T)/K)$; abelian-variety $\Sha$-finiteness does not remove it.
4. **No polynomial-time complexity bound:** Terminating $p^k$-descent yields *decidability / computability*, not polynomial-time algorithms.

---

## 4. Clean Discharge of the $\Sha$-Finiteness Hypothesis in the QS(4) $\Gamma$-Core

In the companion package `GammaCoreCongruenceFilterIsEffective` (`Proof.md`, Theorem A and Section 5), the QS(4) genus-one congruence core is:
- **$(\Gamma)$:** Given two quadratic forms in $X_0, \dots, X_3$ cutting out a smooth genus-one curve $E_0 \subset \mathbb{P}^3_{\mathbb{Q}}$, an integer $D \ge 1$, and $p \in \mathbb{Z}^4$: does there exist a primitive $w \in \mathbb{Z}^4$ with $[w] \in E_0(\mathbb{Q})$ and $p \in \mathbb{Z} \cdot w + D \cdot \mathbb{Z}^4$?

Theorem A of `GammaCoreCongruenceFilterIsEffective` proves **unconditionally** that $(\Gamma)$ reduces via an explicit primitive-recursive finite coset computation (with index bound $[\mathbb{Z}^r : \Lambda] \mid \prod_{\ell \mid D} \#(E_0(\mathbb{Q}_\ell)/H_\ell)$) to a **single oracle call**: deciding $E_0(\mathbb{Q}) \neq \emptyset$ and computing Mordell–Weil generators of $J(\mathbb{Q})$ for $J = \operatorname{Jac}(E_0)$. Section 5 isolates the **sole** conditional assumption required for that oracle to terminate: finiteness of $\Sha(J/\mathbb{Q})[2^\infty]$.

**Corollary 4.1 (Decidability of the QS(4) $\Gamma$-Core, Conditional on Family 386).**
*Assume **(F386-$\Sha$)** (even just for elliptic curves over $\mathbb{Q}$). Then $\Sha(J/\mathbb{Q})[2^\infty]$ is finite for every smooth genus-one quartic $E_0 \subset \mathbb{P}^3_{\mathbb{Q}}$, discharging the sole conditional hypothesis of `GammaCoreCongruenceFilterIsEffective`. Consequently, the entire QS(4) genus-one congruence core $(\Gamma)$ is **decidable** (removing the analytic-rank-$\le 1$ and trivial-$2$-Selmer restrictions of its unconditional subfamilies).*

*(Honest scope note: Corollary 4.1 settles only core $(\Gamma)$ of QS(4); the other two geometric cores of `QuadraticSystemsInFourUnknownsThreeHardCores` are unaffected.)*

---

## 5. Computational Verification over $\mathbb{Q}$

The script `verify_global_cubic_beauville.py` verifies the exact arithmetic Beauville correspondence, transpose-inversion duality, and $\mathrm{GL}_3(\mathbb{Q})^3$ vs. $\mathrm{SL}_3(\mathbb{Q})^3$ splitting in 100% exact rational arithmetic (`fractions.Fraction`) across four canonical elliptic curves of ranks $0$, $1$, and $2$:

| Curve (LMFDB) | Short Weierstrass model | Rank | $E(\mathbb{Q})$ | $|\mathcal{B}_{\mathbb{Q}}(E)|$ | Points tested | $\det M_P = D$ & $\dim E_{M_P} = 1$ | Pairwise distinct ($\mathrm{GL}_3^2$) | $M_P^{\mathsf{T}} \sim_{\mathrm{GL}_3^2} M_{-P}$ (sym iff $2P=O$) | $\mathrm{GL}_3^2$ vs. $\mathrm{SL}_3^2$ split | $C_{\mathrm{inv}}$: $\mathrm{GL}_3^3$-YES, $\mathrm{SL}_3^3$-NO |
| --- | --- | :---: | --- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `32.a3` | $y^2 z = x^3 - x z^2$ | $0$ | $(\mathbb{Z}/2\mathbb{Z})^2$ | $3$ | $3$ (all) | Pass | Pass | Pass (all $3$ sym) | Pass | Pass |
| `27.a3` (Fermat) | $y^2 z = x^3 - 432 z^3$ | $0$ | $\mathbb{Z}/3\mathbb{Z}$ | $2$ | $2$ (all) | Pass | Pass | Pass (neither sym) | Pass | Pass |
| `37.a1` | $y^2 z = x^3 - 16 x z^2 + 16 z^3$ | $1$ | $\mathbb{Z}$ | $\infty$ | $5$ ($P\dots 4P, -P$) | Pass | Pass | Pass (none sym) | Pass | Pass |
| `389.a1` | $v^2 z = u^3 - 3024 u z^2 + 46224 z^3$ | $2$ | $\mathbb{Z}^2$ | $\infty$ | $5$ ($P_1, P_2, P_1{\pm}P_2, 2P_1$) | Pass | Pass | Pass (none sym) | Pass | Pass |

Every assertion passed with zero error. In particular, the computation directly confirms:
1. On `32.a3` (rank $0$, $E(\mathbb{Q}) \cong (\mathbb{Z}/2\mathbb{Z})^2$), all $3$ Beauville classes are $2$-torsion and hence strictly equivalent to their own transposes (symmetric determinantal representations).
2. On the Fermat cubic `27.a3` ($X^3 + Y^3 + Z^3 = 0$, rank $0$, $E(\mathbb{Q}) \cong \mathbb{Z}/3\mathbb{Z}$), there are exactly $2$ $\mathrm{GL}_3(\mathbb{Q})^2$-classes, swapped by transposition ($M_P^{\mathsf{T}} \sim_{\mathrm{GL}_3^2} M_{-P}$).
3. On `37.a1` (rank $1$) and `389.a1` (rank $2$), all tested nonzero rational points yield pairwise $\mathrm{GL}_3(\mathbb{Q})^2$-inequivalent determinantal representations; moreover, for every $P \neq -P$, $M_P$ and $M_P^{\mathsf{T}} \sim_{\mathrm{GL}_3^2} M_{-P}$ are $\mathrm{GL}_3(\mathbb{Q})^3$-equivalent via $C_{\mathrm{inv}} = \operatorname{diag}(1, -1, 1)$ yet **not** $\mathrm{SL}_3(\mathbb{Q})^3$-equivalent ($\det A_0 \det B_0 \det C_{\mathrm{inv}} = -1 \neq 1$).
