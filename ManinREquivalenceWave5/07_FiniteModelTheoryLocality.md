# Finite Model Theory, Trakhtenbrot's Theorem, Locality, and Asymptotic Theories of Mod-$p$ Manin $R$-Equivalence Structures

## Setup and Notation

Fix the smooth projective geometrically simply connected variety $Y/\mathbb{Q}$ with ample canonical bundle, rational anchor $a \in Y(\mathbb{Q})$, polarization $A = \mathcal{O}_{\mathbb{P}^m}(1) \boxtimes \mathcal{O}_D(b)$ ($b \ge 3$), elliptic curve $E : y^2 = x^3 - 2$ with infinite-order point $P = (3, 5)$, abelian variety $B = B_0 \times E^2$ ($B_0 = E^8$), and graph subvariety $Z \subset Y$ constructed in `EightManinClassTheorems/EightManinClassTheorems.md` (§8 and Appendix).

Spreading out the smooth projective model of $Y$, the anchor $a$, $E$, $P$, $B$, $Z$, and the finite generating list $S$ of morphisms on $B$ over $\mathbb{Z}[1/M]$ for a fixed positive integer $M$ (chosen divisible by $6$ so every good prime satisfies $p \ge 5$), let
$$\mathcal{P}_{\mathrm{good}} := \{p \text{ prime} : p \nmid M\}, \qquad \mathcal{P}_{\mathrm{good}}' := \{p \in \mathcal{P}_{\mathrm{good}} : N_p \ge 3\},$$
where $P_p \in E(\mathbb{F}_p)$ is the reduction of $P$ and $N_p := \operatorname{ord}_{E(\mathbb{F}_p)}(P_p)$. Since $P$ has infinite order in $E(\mathbb{Q})$, each fixed value of $N_p$ occurs at only finitely many primes; hence $\mathcal{P}_{\mathrm{good}} \setminus \mathcal{P}_{\mathrm{good}}'$ is finite and $N_p \to \infty$ as $p \to \infty$.

Fix a projective embedding $Y \hookrightarrow \mathbb{P}^K$ over $\mathbb{Z}[1/M]$ and represent each point of $Y(\mathbb{F}_p)$ by its unique normalized homogeneous coordinate tuple in $\mathbb{F}_p^{K+1}$ whose first nonzero entry is $1$. For each $p \in \mathcal{P}_{\mathrm{good}}$, let $U_a^{\le 2}(\mathbb{F}_p) \subseteq \mathbb{F}_p^{K+1}$ denote the $(K+1)$-ary relation holding on the normalized coordinate tuples of points in the bounded-degree Manin $R$-equivalence class $[a_p]_{R^{\le 2}, Y(\mathbb{F}_p)}$ (points connected to $a_p$ by finite chains of $\mathbb{F}_p$-rational curves of $A$-degree at most $2$). Define the finite structure
$$\mathcal{M}_p := \bigl(\mathbb{F}_p, +, \cdot, 0, 1, U_a^{\le 2}(\mathbb{F}_p)\bigr)$$
in the finite signature $\mathcal{L} := \{+, \cdot, 0, 1, U_a^{\le 2}\}$.

By `EightManinClassTheorems/EightManinClassTheorems.md` §8, for every $p \in \mathcal{P}_{\mathrm{good}}$:
1. Every chain of $\mathbb{F}_p$-rational curves of $A$-degree $\le 2$ starting at $a_p$ stays inside $Z_{\mathbb{F}_p}$.
2. On the arithmetic slice $i_p : E_{\mathbb{F}_p}^2 \hookrightarrow Y_{\mathbb{F}_p}$ (with $B_0$-coordinate $b_p$), the trace $S_p(x, y) \iff i_p(x, y) \in U_a^{\le 2}(\mathbb{F}_p)$ is given exactly by
   $$S_p(x, y) \iff \exists n \in \mathbb{Z}\ \bigl(x = nP_p \ \wedge\ y = n^2 P_p\bigr).$$
3. Using doubled codes $2nP_p \in E(\mathbb{F}_p)$, a single parameter-free positive existential $\mathcal{L}$-interpretation uniformly interprets the finite cyclic ring
   $$R_p := \mathbb{Z} / m_p \mathbb{Z}, \qquad m_p := \frac{N_p}{\gcd(N_p, 2)},$$
   in $\mathcal{M}_p$, with domain $D_p = \{2x : x \in E(\mathbb{F}_p),\ \exists y\, S_p(x, y)\} = \langle 2P_p \rangle \subseteq E(\mathbb{F}_p)$, zero $O$, one $2P_p$, addition given by the elliptic group law on $E(\mathbb{F}_p)$, and multiplication $u \odot v = z$ defined by
   $$\exists x, y, x_2, y_2, s_2 \in E(\mathbb{F}_p)\ \bigl(2x = u \wedge 2y = v \wedge S_p(x, x_2) \wedge S_p(y, y_2) \wedge S_p(x + y, s_2) \wedge z = s_2 - x_2 - y_2\bigr).$$
4. By Silverman's primitive divisor theorem, there exists $n_0 \in \mathbb{N}$ such that for every integer $m \ge n_0$, there is a good prime $p \in \mathcal{P}_{\mathrm{good}}$ with $N_p = 2m$, and hence $m_p = m$.

---

## Theorem 1 (Geometric Trakhtenbrot Theorem for Mod-$p$ Manin $R$-Structures)

**Statement.**
1. The common first-order theory $\operatorname{Th}(\{\mathcal{M}_p : p \in \mathcal{P}_{\mathrm{good}}\})$ in the language $\mathcal{L} = \{+, \cdot, 0, 1, U_a^{\le 2}\}$ is **$\Pi^0_1$-complete** under computable many-one reductions.
2. Equivalently, the finite satisfiability problem $\{\varphi \in \operatorname{Sent}(\mathcal{L}) : \exists p \in \mathcal{P}_{\mathrm{good}}\,(\mathcal{M}_p \models \varphi)\}$ is **$\Sigma^0_1$-complete** under computable many-one reductions.
3. In particular, $\operatorname{Th}(\{\mathcal{M}_p : p \in \mathcal{P}_{\mathrm{good}}\})$ is undecidable, even though both component theories $\operatorname{Th}(\{\mathbb{F}_p : p \text{ prime}\})$ (Ax 1968) and $\operatorname{Th}(\{R_p : p \in \mathcal{P}_{\mathrm{good}}\})$ (Derakhshan–Macintyre 2023) — as well as the theory of all disjoint pairs $\{(\mathbb{F}_p, \mathbb{Z}/m\mathbb{Z}) : p \text{ prime},\ m \ge 1\}$ — are decidable.

**Sources Combined.**
- `EightManinClassTheorems/EightManinClassTheorems.md` §8 (good reduction mod $p$, uniform doubled-code interpretation of $R_p = \mathbb{Z}/m_p\mathbb{Z}$, Silverman's primitive divisor theorem).
- B. A. Trakhtenbrot (1950), *Impossibility of an algorithm for the decision problem in finite classes*, Dokl. Akad. Nauk SSSR 70, 569–572.
- A. Weil (1948), *On some exponential sums*, Proc. Nat. Acad. Sci. USA 34, 204–207 (specifically the character-sum bound for square-free polynomials over $\mathbb{F}_p$; cf. W. M. Schmidt, *Equations over Finite Fields*, Theorem 2C).
- H. Hasse (1936), Riemann hypothesis for elliptic curves over $\mathbb{F}_p$ ($|E(\mathbb{F}_p)| \le (\sqrt{p} + 1)^2$).
- J. Ax (1968), *The elementary theory of finite fields*, Ann. of Math. 88; J. Derakhshan and A. Macintyre (2023), *Decidability of the theory of the ring of adeles of $\mathbb{Q}$ and Ax's Problem 5*, Forum Math. Sigma 11.

**Proof.**

*Step 1: Verification of well-definedness of $R_p$ and the $\Pi^0_1$ / $\Sigma^0_1$ upper bound.*
We first confirm that the doubled-code multiplication $\odot$ on $D_p = \langle 2P_p \rangle$ is well-defined even when $N_p$ is even. If $2x = 2nP_p$ and $S_p(x, x_2)$, then $x = kP_p$ and $x_2 = k^2 P_p$ for some $k \in \mathbb{Z}$ with $2k \equiv 2n \pmod{N_p}$, whence $k \equiv n \pmod{m_p}$. Similarly, $y = \ell P_p$ and $y_2 = \ell^2 P_p$ with $\ell \equiv m \pmod{m_p}$, and $S_p(x + y, s_2)$ gives $s_2 = r^2 P_p$ for some $r \equiv k + \ell \pmod{N_p}$, so $r^2 \equiv (k + \ell)^2 \pmod{N_p}$. Thus
$$s_2 - x_2 - y_2 = \bigl((k + \ell)^2 - k^2 - \ell^2\bigr)P_p = 2k\ell P_p.$$
Since $k \equiv n \pmod{m_p}$ and $\ell \equiv m \pmod{m_p}$, we have $k\ell \equiv nm \pmod{m_p}$, hence $2k\ell \equiv 2nm \pmod{2m_p}$. Because $N_p \mid 2m_p$ in both parities of $N_p$, it follows that $2k\ell P_p = 2nm P_p$, independent of the witnesses $x, y$. Thus $(D_p, +, \odot, O, 2P_p) \cong R_p = \mathbb{Z}/m_p\mathbb{Z}$.

For the upper bound, $\mathcal{P}_{\mathrm{good}} = \{p \text{ prime} : p \nmid M\}$ is computable. For each $p \in \mathcal{P}_{\mathrm{good}}$, the finite set $Y(\mathbb{F}_p)$ of normalized coordinate tuples in $\mathbb{F}_p^{K+1}$ is effectively computable from $p$. Moreover, a morphism $\mathbb{P}^1_{\mathbb{F}_p} \to Y_{\mathbb{F}_p}$ of $A$-degree $\le 2$ is specified by a finite tuple of homogeneous polynomials in $\mathbb{F}_p[s, t]$ of degree $\le 2$ with no common projective zero over $\overline{\mathbb{F}}_p$ (checkable by resultant/gcd) whose image lies in $Y_{\mathbb{F}_p}$. Since $\mathbb{F}_p$ is finite, there are finitely many such morphisms, all effectively enumerable from $p$. Taking the reflexive-transitive closure of single-curve adjacency starting from $a_p$ computes $U_a^{\le 2}(\mathbb{F}_p)$ effectively from $p$. Hence the relation $\mathcal{M}_p \models \varphi$ is uniformly computable in $(p, \varphi)$. Consequently,
$$\{\varphi \in \operatorname{Sent}(\mathcal{L}) : \exists p \in \mathcal{P}_{\mathrm{good}}\,(\mathcal{M}_p \models \varphi)\} \in \Sigma^0_1,$$
and its complement $\operatorname{Th}(\{\mathcal{M}_p : p \in \mathcal{P}_{\mathrm{good}}\})$ lies in $\Pi^0_1$.

*Step 2: Uniform parametric interpretation of finite graphs in $\mathcal{M}_p$.*
Inside the interpreted ring $R_p$, define the parameter-free $\mathcal{L}$-definable set of **odd minimal idempotents**:
$$\operatorname{At}_{\mathrm{odd}}(R_p) := \bigl\{u \in R_p : u^2 = u \ \wedge\ u \ne 0 \ \wedge\ (\exists w \in R_p\,(2w = u)) \ \wedge\ \forall v \in R_p\,(v^2 = v \wedge uv = v \to (v = 0 \vee v = u))\bigr\}.$$
By the Chinese Remainder Theorem, $R_p \cong \prod_{q^e \| m_p} \mathbb{Z}/q^e\mathbb{Z}$. The idempotents of $R_p$ are precisely the tuples with entries in $\{0, 1\}$, and the minimal nonzero idempotents are the standard basis vectors $e_q$ ($1$ in the $\mathbb{Z}/q^e\mathbb{Z}$-factor and $0$ elsewhere), one for each prime divisor $q \mid m_p$. Since $2$ is a unit in $\mathbb{Z}/q^e\mathbb{Z}$ if and only if $q$ is odd, $\exists w \in R_p\,(2w = e_q)$ holds if and only if $q$ is odd. Thus $\operatorname{At}_{\mathrm{odd}}(R_p) = \{e_q : q \mid m_p,\ q \text{ odd prime}\}$, and $|\operatorname{At}_{\mathrm{odd}}(R_p)| = \omega_{\mathrm{odd}}(m_p)$, the number of distinct odd prime divisors of $m_p$.

Now, for parameters $d \in R_p$ and $c \in \mathbb{F}_p$, define the vertex set and edge relation:
$$V_p(d) := \{u \in \operatorname{At}_{\mathrm{odd}}(R_p) : u \odot d = u\},$$
$$E_p(d, c) := \bigl\{(u, v) \in V_p(d)^2 : u \ne v \ \wedge\ u + v \ne O \ \wedge\ \exists z \in \mathbb{F}_p^\times\,(x(u + v) - c = z^2)\bigr\},$$
where $u + v$ denotes addition in $R_p$ (equivalently, elliptic addition in $E(\mathbb{F}_p)$) and $x(\cdot) \in \mathbb{F}_p$ is the affine $x$-coordinate on $E : y^2 = x^3 - 2$. Both $V_p(d)$ and $E_p(d, c)$ are defined by fixed $\mathcal{L}$-formulas $\delta(u; d)$ and $\eta(u, v; d, c)$ independent of $p$. Because $u + v = v + u$ and $u \ne v$ is explicitly required, for **every** $p \in \mathcal{P}_{\mathrm{good}}$ and **every** $(d, c) \in R_p \times \mathbb{F}_p$ with $V_p(d) \ne \varnothing$, the structure $G_p(d, c) := (V_p(d), E_p(d, c))$ is a nonempty finite simple undirected graph.

*Step 3: Realization of every finite graph via Silverman + Hasse + Weil.*
We claim that for every nonempty finite simple undirected graph $H = (\{1, \dots, k\}, E_H)$ ($k \ge 1$), for **every** good prime $p \in \mathcal{P}_{\mathrm{good}}$ satisfying
$$\omega_{\mathrm{odd}}(m_p) \ge k \qquad \text{and} \qquad p > \bigl(N \cdot 2^{N+1}\bigr)^2 \quad \text{where } N := \binom{k}{2}, \tag{$\star$}$$
there exist $d \in R_p$ and $c \in \mathbb{F}_p$ such that $G_p(d, c) \cong H$.

To prove the claim, let $p \in \mathcal{P}_{\mathrm{good}}$ satisfy ($\star$). Choose $k$ distinct odd prime divisors $q_1, \dots, q_k$ of $m_p$, with corresponding odd minimal idempotents $e_1, \dots, e_k \in \operatorname{At}_{\mathrm{odd}}(R_p)$, and set $d := e_1 + \cdots + e_k \in R_p$. Since $e_i e_j = \delta_{ij} e_i$, we have $V_p(d) = \{e_1, \dots, e_k\}$, of cardinality $k$.

- If $k = 1$, then $E_p(d, c) = \varnothing$ for any $c \in \mathbb{F}_p$, giving $G_p(d, c) \cong H$.
- If $k = 2$, then $e_1 + e_2 \ne O$ in $R_p$; since $p \ge 5$, $\mathbb{F}_p^\times$ contains both squares and non-squares, so choosing $c \in \mathbb{F}_p$ with $x(e_1 + e_2) - c$ a nonzero square (if $\{1, 2\} \in E_H$) or a non-square (if $\{1, 2\} \notin E_H$) yields $G_p(d, c) \cong H$.
- Suppose $k \ge 3$ (so $N = \binom{k}{2} \ge 3$). Consider the $N$ elements $e_i + e_j \in R_p$ ($1 \le i < j \le k$). In the CRT decomposition $R_p \cong \prod_{q^e \| m_p} \mathbb{Z}/q^e\mathbb{Z}$, the element $e_i + e_j$ has coordinate $1$ at $q_i$ and $q_j$, and $0$ elsewhere. In particular, $e_i + e_j \ne 0$, and for any two unordered pairs $\{i, j\}$ and $\{i', j'\}$:
  - $e_i + e_j = e_{i'} + e_{j'} \implies \{i, j\} = \{i', j'\}$;
  - $e_i + e_j \ne -(e_{i'} + e_{j'})$, because at $q_i \ge 3$, $e_i + e_j$ has coordinate $+1 \pmod{q_i^{e_i}}$ whereas $-(e_{i'} + e_{j'})$ has coordinate $0$ or $-1 \pmod{q_i^{e_i}}$, and $+1 \not\equiv 0, -1 \pmod{q_i^{e_i}}$.

  Since $R_p \hookrightarrow E(\mathbb{F}_p)$ is an injective group homomorphism and two nonzero points $Q_1, Q_2 \in E(\mathbb{F}_p)$ have $x(Q_1) = x(Q_2)$ if and only if $Q_1 = \pm Q_2$, it follows that the $N$ field elements
  $$a_{\{i, j\}} := x(e_i + e_j) \in \mathbb{F}_p \qquad (1 \le i < j \le k)$$
  are **pairwise distinct**. Let $S := \{a_{\{i, j\}} : 1 \le i < j \le k\} \subset \mathbb{F}_p$, and define $\varepsilon_{\{i, j\}} := +1$ if $\{i, j\} \in E_H$ and $-1$ otherwise. Let $\chi : \mathbb{F}_p \to \{-1, 0, 1\}$ be the quadratic character $\chi(t) = \left(\frac{t}{p}\right)$ (with $\chi(0) = 0$). Then the number $M(H)$ of $c \in \mathbb{F}_p \setminus S$ satisfying $\chi(a_{\{i, j\}} - c) = \varepsilon_{\{i, j\}}$ for all $1 \le i < j \le k$ is
  $$M(H) = \frac{1}{2^N} \sum_{c \in \mathbb{F}_p \setminus S} \prod_{1 \le i < j \le k} \bigl(1 + \varepsilon_{\{i, j\}} \chi(a_{\{i, j\}} - c)\bigr) = \frac{p - N}{2^N} + \frac{1}{2^N} \sum_{\varnothing \ne I \subseteq S} \Bigl(\prod_{a \in I} \varepsilon_a\Bigr) \sum_{c \in \mathbb{F}_p \setminus S} \chi(f_I(c)),$$
  where $f_I(T) := \prod_{a \in I} (a - T) \in \mathbb{F}_p[T]$. Because the elements of $S$ are pairwise distinct, each $f_I(T)$ is square-free of degree $|I| \ge 1$. By Weil's character-sum bound,
  $$\left|\sum_{c \in \mathbb{F}_p} \chi(f_I(c))\right| \le (|I| - 1)\sqrt{p} \le N\sqrt{p}.$$
  Omitting the at most $N$ terms $c \in S$ alters each inner sum by at most $N$, so
  $$M(H) \ge \frac{p - N}{2^N} - \frac{2^N - 1}{2^N}\bigl(N\sqrt{p} + N\bigr) > \frac{p}{2^N} - N\sqrt{p} - 2N.$$
  Since $\sqrt{p} > N \cdot 2^{N+1}$ and $N \ge 3$, we obtain
  $$\frac{p}{2^N} - N\sqrt{p} = \sqrt{p}\left(\frac{\sqrt{p}}{2^N} - N\right) > \bigl(N \cdot 2^{N+1}\bigr) \cdot N = N^2 \cdot 2^{N+1} > 2N,$$
  so $M(H) > 0$. Picking any such $c \in \mathbb{F}_p \setminus S$ gives $G_p(d, c) \cong H$, proving the claim.

Finally, to see that a good prime $p \in \mathcal{P}_{\mathrm{good}}$ satisfying ($\star$) exists for every $k \ge 1$: choose $k$ distinct odd primes $q_1, \dots, q_k$ whose product satisfies $m := q_1 \cdots q_k \ge \max\bigl(n_0,\ (N \cdot 2^{N+1} + 1)^2\bigr)$. By Silverman's primitive divisor theorem (`EightManinClassTheorems/EightManinClassTheorems.md` §8), there exists $p \in \mathcal{P}_{\mathrm{good}}$ with $N_p = 2m$, hence $m_p = m$ and $\omega_{\mathrm{odd}}(m_p) = k$. By Hasse's bound,
$$m < 2m = N_p \le |E(\mathbb{F}_p)| \le p + 1 + 2\sqrt{p} = (\sqrt{p} + 1)^2,$$
whence $\sqrt{p} > \sqrt{m} - 1 \ge N \cdot 2^{N+1}$, so $p$ satisfies ($\star$).

*Step 4: Reduction from Trakhtenbrot's Theorem.*
For any first-order sentence $\sigma$ in the language of graphs, let $\sigma^{\mathrm{tr}}(d, c)$ be the $\mathcal{L}$-formula obtained by relativizing all quantifiers to $\delta(\cdot; d)$ and replacing the edge symbol by $\eta(\cdot, \cdot; d, c)$, and set
$$\widehat{\sigma} := \exists d \in R_p\,\exists c \in \mathbb{F}_p\,\Bigl(\bigl(\exists u\,\delta(u; d)\bigr) \wedge \sigma^{\mathrm{tr}}(d, c)\Bigr).$$
The map $\sigma \mapsto \widehat{\sigma}$ is total computable. By Steps 2 and 3, $\sigma$ has a nonempty finite simple undirected graph model if and only if there exists $p \in \mathcal{P}_{\mathrm{good}}$ with $\mathcal{M}_p \models \widehat{\sigma}$. By Trakhtenbrot's Theorem (1950), finite satisfiability in the language of simple undirected graphs is $\Sigma^0_1$-complete. Hence $\{\varphi : \exists p \in \mathcal{P}_{\mathrm{good}}\,(\mathcal{M}_p \models \varphi)\}$ is $\Sigma^0_1$-complete, and taking negations ($\sigma \mapsto \neg\widehat{\sigma}$) shows that $\operatorname{Th}(\{\mathcal{M}_p : p \in \mathcal{P}_{\mathrm{good}}\})$ is $\Pi^0_1$-complete.

For part (3), Ax (1968) proves $\operatorname{Th}(\{\mathbb{F}_p : p \text{ prime}\})$ is decidable, Derakhshan–Macintyre (2023) proves $\operatorname{Th}(\{\mathbb{Z}/m\mathbb{Z} : m \ge 1\})$ (and hence $\operatorname{Th}(\{R_p : p \in \mathcal{P}_{\mathrm{good}}\})$, since only finitely many moduli are omitted by Silverman's primitive divisor theorem) is decidable, and the disjoint two-sorted product theory of $\{(\mathbb{F}_p, \mathbb{Z}/m\mathbb{Z})\}$ is therefore decidable by the Feferman–Vaught theorem. $\square$

**Why New.**
Existing results on $Y/\mathbb{Q}$ (`EightManinClassTheorems/EightManinClassTheorems.md` §§2–5) establish high logical complexity over *infinite* characteristic-zero fields ($\mathbb{C}, \mathbb{R}, \mathbb{Q}_p$), where $U_a$ interprets the *actual* standard integers $\mathbb{N}$. Over finite fields $\mathbb{F}_p$, the interpreted rings $R_p = \mathbb{Z}/m_p\mathbb{Z}$ have a *decidable* common theory (§8), and pure finite fields have a *decidable* common theory (Ax 1968). Theorem 1 shows that the *geometric coupling* between $R_p$ and $\mathbb{F}_p$ induced by the elliptic $x$-coordinate $u \mapsto x(u)$ breaks decidability completely, producing the first natural family of mod-$p$ algebraic-geometric $R$-equivalence structures with a $\Pi^0_1$-complete first-order theory.

**Weakest Step.**
The reliance on Silverman's primitive divisor theorem (`EightManinClassTheorems/EightManinClassTheorems.md` §8) and Weil's character-sum bound to realize every finite graph $H$ uniformly; both are classical, unconditional theorems, and the exact threshold $\sqrt{p} > N \cdot 2^{N+1}$ is verified with explicit constants. (Note: the theorem does *not* require knowing whether $\{(\mathbb{F}_p, R_p) : p \in \mathcal{P}_{\mathrm{good}}\}$ without the map $x(\cdot)$ is decidable.)

---

## Theorem 2 (Gaifman–Hanf Locality Impossibility and $\mathrm{FO} \subsetneq \mathrm{MSO} \cap \mathrm{LFP}$ on Mod-$p$ Manin $R$-Chain Graphs)

**Setup.**
For each $p \in \mathcal{P}_{\mathrm{good}}' = \{p \in \mathcal{P}_{\mathrm{good}} : N_p \ge 3\}$, consider the finite simple undirected graphs (with adjacency = a single nonconstant $\mathbb{F}_p$-rational curve step of $A$-degree $\le 2$ in $Y_{\mathbb{F}_p}$ between distinct vertices of $B(\mathbb{F}_p) = B_0(\mathbb{F}_p) \times E(\mathbb{F}_p)^2$):
- The **arithmetic $R$-chain graph** $\mathcal{G}_p^{\mathrm{arith}} := (E(\mathbb{F}_p)^2, E_p^{\mathrm{arith}})$, where $(x, y)$ is adjacent to $T^{\pm 1}(x, y)$ for $T(x, y) = (x + P_p, y + 2x + P_p)$; let $\mathcal{C}_p^{\mathrm{arith}}$ be the connected component of $(O, O)$ in $\mathcal{G}_p^{\mathrm{arith}}$.
- The **Mihailova (group-layer) $R$-chain graph** $\mathcal{G}_p^{\mathrm{grp}} := (B_0(\mathbb{F}_p), E_p^{\mathrm{grp}})$, where distinct $u, v \in B_0(\mathbb{F}_p) = E(\mathbb{F}_p)^8$ are adjacent if $v = s(u)$ or $u = s(v)$ for one of the generators $s$ of $H \le F_r \times F_r \le \mathrm{SL}_2(\mathbb{Z})^2$ or one of the scalar isogenies $[2], [M_0]$.
- The **full vertex $R$-chain graph** $\mathcal{G}_p^{\mathrm{full}} := (B(\mathbb{F}_p), E_p^{\mathrm{full}}) = \mathcal{G}_p^{\mathrm{grp}} \square \mathcal{G}_p^{\mathrm{arith}}$ (Cartesian product of graphs, since the generators of $S$ act independently on $B_0$ and $E^2$).

**Statement.**
1. **(Gaifman locality impossibility for $R^{\le 2}$-equivalence):** There is no first-order formula $\varphi(x, y)$ in the language of graphs $\{E\}$ that defines the bounded-degree Manin $R$-equivalence relation (graph connectivity) uniformly over $\{\mathcal{G}_p^{\mathrm{arith}} : p \in \mathcal{P}_{\mathrm{good}}'\}$, nor over $\{\mathcal{G}_p^{\mathrm{grp}} : p \in \mathcal{P}_{\mathrm{good}}'\}$, nor over $\{\mathcal{G}_p^{\mathrm{full}} : p \in \mathcal{P}_{\mathrm{good}}'\}$.
2. **(Hanf locality impossibility for parity on anchor cycles):** For every $p \in \mathcal{P}_{\mathrm{good}}'$, $\mathcal{C}_p^{\mathrm{arith}} \cong C_{N_p}$, and there is no first-order sentence $\psi$ in $\{E\}$ such that $\mathcal{C}_p^{\mathrm{arith}} \models \psi \iff 2 \mid N_p$ for all $p \in \mathcal{P}_{\mathrm{good}}'$.
3. **(Strict separation $\mathrm{FO} \subsetneq \mathrm{MSO} \cap \mathrm{LFP}$ and field-enrichment contrast):**
   - On all three families $\{\mathcal{G}_p^{\mathrm{arith}}\}$, $\{\mathcal{G}_p^{\mathrm{grp}}\}$, $\{\mathcal{G}_p^{\mathrm{full}}\}$, the $R^{\le 2}$-equivalence relation is uniformly definable in both monadic second-order logic ($\mathrm{MSO}$) and least fixed point logic ($\mathrm{LFP}$, in fact $\mathrm{FO}(\mathrm{TC})$).
   - On $\{\mathcal{C}_p^{\mathrm{arith}}\}$, parity ($2 \mid N_p$) is definable in both $\mathrm{MSO}$ and $\mathrm{LFP}$ (even without a linear order), and is also $\mathrm{FO}$-definable in the field-enriched structure $\mathcal{M}_p$ of Theorem 1.

**Sources Combined.**
- `EightManinClassTheorems/EightManinClassTheorems.md` §8 and Appendix (explicit action of $T$ on $E^2$, explicit generators $V_1^i U V_1^{-i}$ of $F_r \le \mathrm{SL}_2(\mathbb{Z})$ and $H \le F_r \times F_r$, scalar isogenies $[2], [M_0]$ on $B_0 = E^8$).
- H. Gaifman (1982), *On local and non-local properties*, Logic Colloquium '81, North-Holland, 105–135.
- W. Hanf (1965), *Model-theoretic methods in the study of elementary logic*, Symposium on the Theory of Models, 132–145.
- L. Libkin (2004), *Elements of Finite Model Theory*, Ch. 3–4 & 10 (Gaifman/Hanf locality, $\mathrm{MSO}$, $\mathrm{LFP}$).
- Chebotarev's Density Theorem (applied to $\mathbb{Q}(E[\ell])/\mathbb{Q}$).

**Proof.**

*Part (1a): Impossibility on $\mathcal{G}_p^{\mathrm{arith}}$ and $\mathcal{G}_p^{\mathrm{full}}$.*
First observe the component structure of $\mathcal{G}_p^{\mathrm{arith}}$ for any $p \in \mathcal{P}_{\mathrm{good}}'$. By induction on $n \in \mathbb{Z}$,
$$T^n(x_0, y_0) = \bigl(x_0 + nP_p,\ y_0 + 2nx_0 + n^2 P_p\bigr).$$
In particular, $T^n(O, O) = (nP_p, n^2 P_p)$ and $T^n(O, P_p) = (nP_p, P_p + n^2 P_p)$. Both orbits return to their starting point precisely when $N_p \mid n$, so since $N_p \ge 3$, the connected components $\mathcal{C}_p^{\mathrm{arith}} = \operatorname{Comp}(O, O)$ and $\operatorname{Comp}(O, P_p)$ are each isomorphic to the cycle graph $C_{N_p}$. Moreover, they are **disjoint**: if $T^n(O, P_p) = T^m(O, O)$, then $nP_p = mP_p$ implies $N_p \mid (n - m)$, hence $n^2 \equiv m^2 \pmod{N_p}$, whence $n^2 P_p = m^2 P_p$ and therefore $P_p = O$, contradicting $N_p \ge 3$.

Let $\varphi(x, y)$ be any $\mathrm{FO}$ formula in $\{E\}$ of quantifier rank $q$. By Gaifman's Locality Theorem (1982), there exists $r = r(q) \in \mathbb{N}$ (specifically $r \le 7^q$) such that in any graph $G$, if pairs $(u_1, v_1)$ and $(u_2, v_2)$ satisfy $\operatorname{dist}_G(u_i, v_i) > 2r$ ($i = 1, 2$) and the pointed $r$-balls satisfy $(B_r^G(u_1), u_1) \cong (B_r^G(u_2), u_2)$ and $(B_r^G(v_1), v_1) \cong (B_r^G(v_2), v_2)$, then
$$G \models \varphi(u_1, v_1) \iff G \models \varphi(u_2, v_2).$$
Since $N_p \to \infty$ as $p \to \infty$, choose $p \in \mathcal{P}_{\mathrm{good}}'$ with $N_p > 4r + 2$. In $\mathcal{G}_p^{\mathrm{arith}}$, set
$$u_1 := (O, O), \qquad v_1 := T^{2r+1}(O, O), \qquad v_2 := (O, P_p).$$
Because $\operatorname{Comp}(u_1) \cong C_{N_p}$ has length $N_p > 4r + 2$, we have $\operatorname{dist}_{\mathcal{G}_p^{\mathrm{arith}}}(u_1, v_1) = 2r + 1 > 2r$ and $u_1 \sim_{R^{\le 2}} v_1$. Meanwhile, $v_2$ lies in the disjoint component $\operatorname{Comp}(O, P_p) \cong C_{N_p}$, so $\operatorname{dist}_{\mathcal{G}_p^{\mathrm{arith}}}(u_1, v_2) = \infty > 2r$ and $u_1 \not\sim_{R^{\le 2}} v_2$. Yet $(B_r(v_1), v_1) \cong (B_r(v_2), v_2) \cong (P_{2r+1}, \text{midpoint})$. By Gaifman's theorem, $\mathcal{G}_p^{\mathrm{arith}} \models \varphi(u_1, v_1) \leftrightarrow \varphi(u_1, v_2)$, so $\varphi$ does not define connectivity on $\mathcal{G}_p^{\mathrm{arith}}$.

For $\mathcal{G}_p^{\mathrm{full}} = \mathcal{G}_p^{\mathrm{grp}} \square \mathcal{G}_p^{\mathrm{arith}}$, set $U_1 := (b_p, u_1)$, $V_1 := (b_p, v_1)$, and $V_2 := (b_p, v_2)$. Because graph distance in a Cartesian product is the sum of the component distances, $\operatorname{dist}_{\mathcal{G}_p^{\mathrm{full}}}(U_1, V_1) = 2r + 1 > 2r$ (same component) and $\operatorname{dist}_{\mathcal{G}_p^{\mathrm{full}}}(U_1, V_2) = \infty > 2r$ (different components). If $\psi : B_r^{\mathcal{G}_p^{\mathrm{arith}}}(v_1) \xrightarrow{\sim} B_r^{\mathcal{G}_p^{\mathrm{arith}}}(v_2)$ is the pointed $r$-ball isomorphism, then $(w, z) \mapsto (w, \psi(z))$ is a pointed $r$-ball isomorphism $(B_r^{\mathcal{G}_p^{\mathrm{full}}}(V_1), V_1) \xrightarrow{\sim} (B_r^{\mathcal{G}_p^{\mathrm{full}}}(V_2), V_2)$. By Gaifman's theorem, $\mathcal{G}_p^{\mathrm{full}} \models \varphi(U_1, V_1) \leftrightarrow \varphi(U_1, V_2)$, so $\varphi$ does not define connectivity on $\mathcal{G}_p^{\mathrm{full}}$.

*Part (1b): Impossibility on $\mathcal{G}_p^{\mathrm{grp}}$.*
First note that $\mathcal{G}_p^{\mathrm{grp}}$ has **uniformly bounded maximum degree** $\Delta$ independent of $p$: if $H$ has $t$ fixed automorphism generators, each contributes at most $2$ neighbors (forward and backward) per vertex, while $[2]$ contributes at most $1 + |B_0(\mathbb{F}_p)[2]| \le 1 + 2^{16}$ and $[M_0]$ contributes at most $1 + M_0^{16}$ neighbors per vertex. Thus $\Delta \le 2t + 2 + 2^{16} + M_0^{16}$.

Given any $\mathrm{FO}$ formula $\varphi(x, y)$ with Gaifman locality radius $r$, choose a prime
$$\ell > \max\bigl(M_0,\ 5,\ \Delta^{2r+2}\bigr).$$
By Chebotarev's Density Theorem applied to $\mathbb{Q}(E[\ell])/\mathbb{Q}$, there exist infinitely many primes $p \in \mathcal{P}_{\mathrm{good}}'$ that split completely in $\mathbb{Q}(E[\ell])$ (with $p \ne \ell$). Fix one such $p$. Then $E(\mathbb{F}_p)[\ell] \cong (\mathbb{Z}/\ell\mathbb{Z})^2$. Decompose the finite abelian group $E(\mathbb{F}_p) = A_\ell \oplus A'$ into its $\ell$-Sylow subgroup $A_\ell$ and prime-to-$\ell$ subgroup $A'$. Since $E(\overline{\mathbb{F}}_p)[\ell^k] \cong (\mathbb{Z}/\ell^k\mathbb{Z})^2$, we have
$$A_\ell \cong \mathbb{Z}/\ell^a\mathbb{Z} \times \mathbb{Z}/\ell^b\mathbb{Z} \qquad \text{with } a \ge b \ge 1.$$
Define the group automorphism $\alpha : A_\ell \xrightarrow{\sim} A_\ell$ by $\alpha(x, y) := (x + \ell^{a-b} y,\ y)$ (well-defined because $y \equiv 0 \pmod{\ell^b} \implies \ell^{a-b} y \equiv 0 \pmod{\ell^a}$, with inverse $(x, y) \mapsto (x - \ell^{a-b} y, y)$). Extend $\alpha$ to the group automorphism $\tilde{\alpha} := \alpha \oplus \mathrm{id}_{A'}$ of $E(\mathbb{F}_p)$, and let $\Phi := \tilde{\alpha}^{\oplus 8} \in \operatorname{Aut}(B_0(\mathbb{F}_p))$. Because every generating map of $\mathcal{G}_p^{\mathrm{grp}}$ on $B_0(\mathbb{F}_p) = E(\mathbb{F}_p)^8$ is $\mathbb{Z}$-linear, $\Phi$ commutes with all generators (forward and backward) and is therefore a **graph automorphism** of $\mathcal{G}_p^{\mathrm{grp}}$.

Let $e_1 := (0, \ell^{b-1}) \in A_\ell[\ell] \setminus \{0\}$. Then $\alpha(e_1) = (\ell^{a-1}, \ell^{b-1}) \in A_\ell[\ell] \setminus \langle e_1 \rangle$, so $\langle e_1 \rangle \cap \langle \alpha(e_1) \rangle = \{0\}$. Recall from `EightManinClassTheorems/EightManinClassTheorems.md` Appendix that $F_r \le \mathrm{SL}_2(\mathbb{Z})$ ($r \ge 2$) is generated by $g_i := V_1^i U V_1^{-i}$ ($i = 1, \dots, r$) where $U = \bigl(\begin{smallmatrix} 1 & 2 \\ 0 & 1 \end{smallmatrix}\bigr)$ and $V_1 = \bigl(\begin{smallmatrix} 1 & 0 \\ 2 & 1 \end{smallmatrix}\bigr)$, and the diagonal elements $(g_1, g_1), (g_2, g_2)$ are generators of $H$. Set
$$u_1 := \bigl((e_1, 2e_1), (O, O);\ (O, O), (O, O)\bigr) \in B_0(\mathbb{F}_p),$$
whose first two-component column is $V_1 (e_1, O)^T$ and whose remaining three columns are $(O, O)$. For each $k \in \{0, 1, \dots, \ell - 1\}$, the element $(g_1, g_1)^k (g_2, g_2) \in H$ fixes the last three columns and maps the first column to
$$g_1^k g_2 V_1 \begin{pmatrix} e_1 \\ O \end{pmatrix} = V_1 U^k (V_1 U V_1^{-1}) \begin{pmatrix} e_1 \\ O \end{pmatrix} = V_1 \begin{pmatrix} 1 & 2k \\ 0 & 1 \end{pmatrix} \begin{pmatrix} -3 & 2 \\ -8 & 5 \end{pmatrix} \begin{pmatrix} e_1 \\ O \end{pmatrix} = V_1 \begin{pmatrix} (-3 - 16k)e_1 \\ -8e_1 \end{pmatrix}.$$
Since $V_1 \in \mathrm{SL}_2(\mathbb{Z})$ is invertible and $\gcd(16, \ell) = 1$, these $\ell$ points are pairwise distinct and all lie in $\operatorname{Comp}(u_1)$. Hence $|\operatorname{Comp}(u_1)| \ge \ell > \Delta^{2r+2}$. Because a ball of radius $2r$ in a graph of maximum degree $\Delta$ has at most $1 + \Delta + \Delta^2 + \cdots + \Delta^{2r} < \Delta^{2r+2}$ vertices, there exists $v_1 \in \operatorname{Comp}(u_1)$ with $\operatorname{dist}_{\mathcal{G}_p^{\mathrm{grp}}}(u_1, v_1) > 2r$.

Now set $v_2 := \Phi(v_1)$. Since $\Phi$ is a graph automorphism of $\mathcal{G}_p^{\mathrm{grp}}$, we have $(B_r(v_1), v_1) \cong (B_r(v_2), v_2)$. We claim $v_2 \notin \operatorname{Comp}(u_1)$. Indeed, let $\pi_\ell : B_0(\mathbb{F}_p) \to A_\ell^8$ be the projection onto the $\ell$-Sylow part. Because $\gcd(\ell, 2M_0) = 1$, multiplication by $2$ and $M_0$ are automorphisms of $A_\ell^8$, and every generator of $H$ acts by an invertible integer matrix on $A_\ell^8$. Thus every forward and backward edge in $\mathcal{G}_p^{\mathrm{grp}}$ preserves both the subgroup $\langle e_1 \rangle^8 \subseteq A_\ell^8$ and its complement of $\{\mathbf{0}\}$. Since $\pi_\ell(u_1) \in \langle e_1 \rangle^8 \setminus \{\mathbf{0}\}$, we have $\pi_\ell(v_1) \in \langle e_1 \rangle^8 \setminus \{\mathbf{0}\}$, and therefore $\pi_\ell(v_2) = \alpha^{\oplus 8}(\pi_\ell(v_1)) \in \langle \alpha(e_1) \rangle^8 \setminus \{\mathbf{0}\}$. Since $\langle e_1 \rangle^8 \cap (\langle \alpha(e_1) \rangle^8 \setminus \{\mathbf{0}\}) = \varnothing$, it follows that $v_2 \notin \operatorname{Comp}(u_1)$, so $\operatorname{dist}(u_1, v_2) = \infty > 2r$ and $u_1 \not\sim_{R^{\le 2}} v_2$. By Gaifman's theorem, $\mathcal{G}_p^{\mathrm{grp}} \models \varphi(u_1, v_1) \leftrightarrow \varphi(u_1, v_2)$, completing Part (1).

*Part (2): Hanf locality impossibility for parity on $\{\mathcal{C}_p^{\mathrm{arith}}\}$.*
Let $\psi$ be any $\mathrm{FO}$ sentence in $\{E\}$ of quantifier rank $q$, and set $r := 3^q$. By Silverman's primitive divisor theorem (or directly by Theorem 3(1) below, which yields infinitely many $p_1 \in \mathcal{P}_{\mathrm{good}}'$ with $2 \mid N_{p_1}$ and infinitely many $p_2 \in \mathcal{P}_{\mathrm{good}}'$ with $2 \nmid N_{p_2}$, together with $N_p \to \infty$), there exist $p_1, p_2 \in \mathcal{P}_{\mathrm{good}}'$ with $N_{p_1} > 2^{q+1}$ even and $N_{p_2} > 2^{q+1}$ odd. In both $\mathcal{C}_{p_1}^{\mathrm{arith}} \cong C_{N_{p_1}}$ and $\mathcal{C}_{p_2}^{\mathrm{arith}} \cong C_{N_{p_2}}$, every vertex has $r$-ball isomorphic to $P_{2r+1}$, and the number of vertices exceeds $q \cdot (2r + 1)$ (in fact, a direct $q$-round Ehrenfeucht–Fraïssé game establishes $C_{N_{p_1}} \equiv_q C_{N_{p_2}}$: Duplicator maintains the invariant that after $k$ rounds, for any two pebbled vertices $a_i, a_j$ and their counterparts $b_i, b_j$, either $\operatorname{dist}(a_i, a_j) = \operatorname{dist}(b_i, b_j) \le 2^{q-k}$ or both distances exceed $2^{q-k}$, which is always maintainable because each cycle has length $> 2^{q+1}$). Hence $\mathcal{C}_{p_1}^{\mathrm{arith}} \models \psi \iff \mathcal{C}_{p_2}^{\mathrm{arith}} \models \psi$, so $\psi$ cannot define $2 \mid N_p$.

*Part (3): Definability in $\mathrm{MSO}$ and $\mathrm{LFP}$.*
- **Connectivity** on any finite graph is defined in $\mathrm{LFP}$ by
  $$\mathrm{Conn}(x, y) :\equiv \bigl[\mathbf{lfp}_{R, z}\,\bigl(z = x \vee \exists w\,(R(w) \wedge E(w, z))\bigr)\bigr](y)$$
  (positive in $R$, also expressible in $\mathrm{FO}(\mathrm{TC})$), and in $\mathrm{MSO}$ by
  $$\mathrm{Conn}(x, y) :\equiv \forall X\,\Bigl(\bigl(X(x) \wedge \forall u \forall v\,(X(u) \wedge E(u, v) \to X(v))\bigr) \to X(y)\Bigr).$$
- **Cycle parity ($2 \mid N_p$)** on $\{\mathcal{C}_p^{\mathrm{arith}} \cong C_{N_p}\}$ is defined in $\mathrm{MSO}$ by $2$-colorability:
  $$\exists X\,\forall u \forall v\,\bigl(E(u, v) \to (X(u) \leftrightarrow \neg X(v))\bigr),$$
  and in $\mathrm{LFP}$ (without any order!) by picking a basepoint $u$ and forming the least fixed point of even-distance reachability from $u$:
  $$\mathrm{Even}_u(x) :\equiv \bigl[\mathbf{lfp}_{R, x}\,\bigl(x = u \vee \exists y \exists z\,(R(y) \wedge E(y, z) \wedge E(z, x))\bigr)\bigr](x),$$
  which is positive in $R$; on $C_n$, $\mathrm{Even}_u$ is an independent set if and only if $2 \mid n$ (for odd $n$, traversing the cycle changes parity, so $\mathrm{Even}_u = V(C_n)$). Hence
  $$2 \mid N_p \iff \mathcal{C}_p^{\mathrm{arith}} \models \exists u\,\forall x \forall y\,\bigl(\mathrm{Even}_u(x) \wedge \mathrm{Even}_u(y) \to \neg E(x, y)\bigr).$$
- Finally, in the field-enriched structure $\mathcal{M}_p$, $2 \mid N_p$ is $\mathrm{FO}$-definable by $\sigma_{\mathrm{even}} \equiv \exists x \in E\,(x \ne O \wedge 2x = O \wedge \exists y\, S(x, y))$ (see Theorem 3). $\square$

**Why New.**
This theorem gives the first finite-model-theoretic descriptive-complexity analysis of bounded-degree Manin $R$-equivalence graphs in good reduction. In particular, Part (1b) proves Gaifman locality impossibility on the non-abelian Mihailova layer $\mathcal{G}_p^{\mathrm{grp}}$ unconditionally — without needing expansion or strong approximation — by constructing an explicit global $\ell$-Sylow graph automorphism $\Phi$ and an explicit $\ell$-element orbit inside the $\mathrm{SL}_2(\mathbb{Z})$-action of `EightManinClassTheorems/EightManinClassTheorems.md`. Moreover, comparing Part (2) with $\sigma_{\mathrm{even}}$ in $\mathcal{M}_p$ isolates the exact logical mechanism by which ambient algebraic-geometric operations break Hanf locality.

**Weakest Step.**
In Part (1b), the lower bound $|\operatorname{Comp}(u_1)| \ge \ell$ relies on the specific generator choice $g_i = V_1^i U V_1^{-i}$ from the Appendix of `EightManinClassTheorems/EightManinClassTheorems.md`; any other Zariski-dense subgroup of $\mathrm{SL}_2(\mathbb{Z})$ would work equally well (for all sufficiently large $\ell$), but the explicit matrix computation for $g_1^k g_2$ keeps the proof completely elementary and effective.

---

## Theorem 3 (Sharp Failure of the 0–1 Law and Undecidability of the Almost-Sure and Cofinite Theories of $\{\mathcal{M}_p\}$)

**Setup.**
For any $\mathcal{L}$-sentence $\varphi$, define its lower and upper natural densities over $\mathcal{P}_{\mathrm{good}}$ by
$$\underline{d}(\varphi) := \liminf_{X \to \infty} \frac{\#\{p \in \mathcal{P}_{\mathrm{good}} : p \le X,\ \mathcal{M}_p \models \varphi\}}{\pi(X)}, \qquad \overline{d}(\varphi) := \limsup_{X \to \infty} \frac{\#\{p \in \mathcal{P}_{\mathrm{good}} : p \le X,\ \mathcal{M}_p \models \varphi\}}{\pi(X)},$$
where $\pi(X) = \#\{p \text{ prime} : p \le X\}$. Define the **cofinite (eventual) theory** and **almost-sure theory** of $\{\mathcal{M}_p\}$ by
$$\operatorname{Th}_{\mathrm{cof}}(\{\mathcal{M}_p\}) := \{\varphi \in \operatorname{Sent}(\mathcal{L}) : \exists P_0\,\forall p \in \mathcal{P}_{\mathrm{good}}\,(p \ge P_0 \to \mathcal{M}_p \models \varphi)\},$$
$$\operatorname{Th}_{\mathrm{a.s.}}(\{\mathcal{M}_p\}) := \{\varphi \in \operatorname{Sent}(\mathcal{L}) : \underline{d}(\varphi) = 1\}.$$

**Statement.**
1. **(Sharp failure of the 0–1 law):** The parameter-free $\mathcal{L}$-sentence
   $$\sigma_{\mathrm{even}} :\equiv \exists x \in E\,\bigl(x \ne O \ \wedge\ 2x = O \ \wedge\ \exists y \in E\, S(x, y)\bigr)$$
   satisfies $\mathcal{M}_p \models \sigma_{\mathrm{even}} \iff 2 \mid N_p$ for every $p \in \mathcal{P}_{\mathrm{good}}$, and its natural truth density is strictly bounded away from both $0$ and $1$:
   $$\frac{1}{8} \le \underline{d}(\sigma_{\mathrm{even}}) \le \overline{d}(\sigma_{\mathrm{even}}) \le \frac{2}{3}.$$
2. **(Undecidability of the cofinite and almost-sure theories):** Every set of sentences $\mathcal{T} \subseteq \operatorname{Sent}(\mathcal{L})$ satisfying
   $$\operatorname{Th}(\{\mathcal{M}_p : p \in \mathcal{P}_{\mathrm{good}}\}) \subseteq \mathcal{T} \subseteq \operatorname{Th}_{\mathrm{a.s.}}(\{\mathcal{M}_p\})$$
   — in particular, both $\operatorname{Th}_{\mathrm{cof}}(\{\mathcal{M}_p\})$ and $\operatorname{Th}_{\mathrm{a.s.}}(\{\mathcal{M}_p\})$ — is **$\Pi^0_1$-hard**, hence **undecidable**. Moreover, $\operatorname{Th}_{\mathrm{cof}}(\{\mathcal{M}_p\}) \in \Sigma^0_2$.

This contrasts sharply with Fagin's 0–1 law for finite graphs (where the almost-sure theory is complete and decidable) and with pure finite fields (where every $\mathrm{FO}$ sentence has a computable rational Chebotarev density by Ax 1968 and Chatzidakis–van den Dries–Macintyre 1992, making the almost-sure theory decidable).

**Sources Combined.**
- `EightManinClassTheorems/EightManinClassTheorems.md` §8 (uniform definition of $S_p(x, y)$ and $R_p$, curve $E : y^2 = x^3 - 2$, $P = (3, 5)$).
- Theorem 1 above (uniform parametric graph interpretation $G_p(d, c)$ and Weil character-sum realization threshold ($\star$)).
- Chebotarev's Density Theorem.
- J.-P. Serre (1972), *Propriétés galoisiennes des points d'ordre fini des courbes elliptiques*, Invent. Math. 15 (§4.5, CM case: surjectivity of $\operatorname{Gal}(K(E[\ell])/K) \to (\mathcal{O}/\ell\mathcal{O})^\times$ for all sufficiently large $\ell$).
- K. A. Ribet (1979), *Kummer theory on extensions of abelian varieties by tori*, Duke Math. J. 46, 745–761 (Theorem 1.2: $\operatorname{Gal}(K(E[\ell], \ell^{-1}P)/K(E[\ell])) \cong E[\ell]$ for all sufficiently large $\ell$; cf. M. Bashmakov 1970).
- R. Fagin (1976), *Probabilities on finite models*, J. Symbolic Logic 41; Z. Chatzidakis, L. van den Dries, and A. Macintyre (1992), *Definable sets over finite fields*, J. Reine Angew. Math. 427.

**Proof.**

*Part (1): Density bounds for $\sigma_{\mathrm{even}}$.*
For every $p \in \mathcal{P}_{\mathrm{good}}$, the set $\{x \in E(\mathbb{F}_p) : \exists y\, S_p(x, y)\}$ is precisely the cyclic subgroup $\langle P_p \rangle \subseteq E(\mathbb{F}_p)$ of order $N_p$. A finite cyclic group contains an element of exact order $2$ if and only if its order is even; hence $\mathcal{M}_p \models \sigma_{\mathrm{even}} \iff 2 \mid N_p$.

- *Upper bound ($\overline{d}(\sigma_{\mathrm{even}}) \le 2/3$):* If $2 \mid N_p$, then $E(\mathbb{F}_p)[2] \ne \{O\}$, so $x^3 - 2$ has a root in $\mathbb{F}_p$. The splitting field $L_2 := \mathbb{Q}(E[2]) = \mathbb{Q}(\sqrt[3]{2}, \zeta_3)$ has $\operatorname{Gal}(L_2/\mathbb{Q}) \cong S_3$. For $p \nmid 6$, $x^3 - 2$ has a root in $\mathbb{F}_p$ if and only if $\operatorname{Frob}_p \in S_3$ fixes at least one root, which holds for $4$ of the $6$ elements of $S_3$ (the identity and the three transpositions). By Chebotarev's Density Theorem, the set of such primes has natural density $4/6 = 2/3$, whence $\overline{d}(\sigma_{\mathrm{even}}) \le 2/3$.

- *Lower bound ($\underline{d}(\sigma_{\mathrm{even}}) \ge 1/8$):* Let $M_2 := L_2(2^{-1} P)$ be the $2$-division field of $P = (3, 5)$ over $L_2$. By $2$-descent on $E : y^2 = x^3 - 2$, letting $e_1, e_2, e_3$ be the three roots of $x^3 - 2$ in $L_2$, $M_2$ is generated over $L_2$ by $\sqrt{3 - e_1}, \sqrt{3 - e_2}, \sqrt{3 - e_3}$, subject to the relation $(3 - e_1)(3 - e_2)(3 - e_3) = 3^3 - 2 = 25 = 5^2$. Thus $[M_2 : L_2] \mid 4$.

  We verify that $3 - e_i$ is not a square in $L_2$ by reducing modulo $p = 31$ (which is unramified in $M_2$, since $31 \nmid 2 \cdot \Delta_E = -2^7 3^3$). Because $31 \equiv 1 \pmod 3$, $\zeta_3 \in \mathbb{F}_{31}$, and the roots of $x^3 - 2$ in $\mathbb{F}_{31}$ are $4, 7, 20$ (indeed $4^3 = 64 \equiv 2$, $7^3 = 343 \equiv 2$, $20^3 = 8000 \equiv 2 \pmod{31}$). Thus $31$ splits completely in $L_2$. At the root $4$, we have $3 - 4 = -1 \pmod{31}$, which is a non-square in $\mathbb{F}_{31}$ since $31 \equiv 3 \pmod 4$. Therefore $3 - e_1$ is not a square in $L_2$.

  Since $\operatorname{Gal}(L_2/\mathbb{Q}) \cong S_3$ permutes $3 - e_1, 3 - e_2, 3 - e_3$ transitively, if $[M_2 : L_2] = 2$ then all three $3 - e_i$ would lie in the same nontrivial square class of $L_2^\times/(L_2^\times)^2$; then $(3 - e_1)(3 - e_2)$ would be a square in $L_2$, forcing $3 - e_3 = 5^2 / ((3 - e_1)(3 - e_2))$ to be a square in $L_2$, a contradiction. Hence $[M_2 : L_2] = 4$, and $[M_2 : \mathbb{Q}] = 6 \cdot 4 = 24$.

  Now observe the elementary group-theoretic fact: in any finite abelian group $A$, if $g \in A$ and a prime $\ell$ does not divide $\operatorname{ord}(g)$, then $\gcd(\ell, \operatorname{ord}(g)) = 1$ implies $g \in \ell A$; contrapositively, $g \notin \ell A \implies \ell \mid \operatorname{ord}(g)$. For any prime $p \in \mathcal{P}_{\mathrm{good}}$ unramified in $M_2$ whose Frobenius $\operatorname{Frob}_p \in \operatorname{Gal}(M_2/\mathbb{Q})$ lies in the normal subset $\operatorname{Gal}(M_2/L_2) \setminus \{1\}$:
  - $\operatorname{Frob}_p$ fixes $L_2 = \mathbb{Q}(E[2])$, so $E(\mathbb{F}_p)[2] = E[2]$;
  - if $P_p = 2Q_p$ for some $Q_p \in E(\mathbb{F}_p)$, then $\operatorname{Frob}_p$ would fix $Q_p$ and every point of $E[2]$, hence would fix all of $2^{-1} P_p$, contradicting $\operatorname{Frob}_p \ne 1$ on $M_2$.

  Thus $P_p \notin 2E(\mathbb{F}_p)$, whence $2 \mid N_p$ and $\mathcal{M}_p \models \sigma_{\mathrm{even}}$. Since $\operatorname{Gal}(M_2/L_2) \setminus \{1\}$ is closed under conjugation in $\operatorname{Gal}(M_2/\mathbb{Q})$ and has cardinality $3$, Chebotarev's Density Theorem yields $\underline{d}(\sigma_{\mathrm{even}}) \ge 3/24 = 1/8$.

*Part (2): $\Pi^0_1$-hardness of all theories between $\operatorname{Th}(\{\mathcal{M}_p\})$ and $\operatorname{Th}_{\mathrm{a.s.}}(\{\mathcal{M}_p\})$.*
The upper bound $\operatorname{Th}_{\mathrm{cof}}(\{\mathcal{M}_p\}) \in \Sigma^0_2$ is immediate from the definition $\exists P_0\,\forall p \in \mathcal{P}_{\mathrm{good}}\,(p \ge P_0 \to \mathcal{M}_p \models \varphi)$, since $\mathcal{M}_p \models \varphi$ is uniformly computable in $(p, \varphi)$ (Theorem 1, Step 1).

For $\Pi^0_1$-hardness, we show that for every integer $k \ge 1$, the set of primes
$$\mathcal{Q}_k := \{p \in \mathcal{P}_{\mathrm{good}} : \omega_{\mathrm{odd}}(m_p) \ge k\}$$
has **strictly positive lower natural density** $\delta_k > 0$.

Indeed, $E : y^2 = x^3 - 2$ has complex multiplication by $\mathcal{O} = \mathbb{Z}[\zeta_3]$, the ring of integers of $K := \mathbb{Q}(\zeta_3)$, via $[\zeta_3](x, y) = (\zeta_3 x, y)$. By Serre (1972, §4.5) and Ribet (1979, Theorem 1.2), there exists $\ell_0 \ge 5$ such that for every prime $\ell \ge \ell_0$:
1. $\operatorname{Gal}(K(E[\ell])/K) \cong (\mathcal{O}/\ell\mathcal{O})^\times$, and
2. $\operatorname{Gal}(K(E[\ell], \ell^{-1} P) / K(E[\ell])) \cong E[\ell] \cong (\mathbb{Z}/\ell\mathbb{Z})^2$.

Fix $k$ distinct primes $\ell_1, \dots, \ell_k \ge \ell_0$, and set
$$F := K(E[\ell_1 \cdots \ell_k]), \qquad M_i := K(E[\ell_i], \ell_i^{-1} P) \quad (1 \le i \le k), \qquad L_k := F(\ell_1^{-1} P, \dots, \ell_k^{-1} P).$$
By the main theorem of complex multiplication, $F/K$ is an **abelian** extension. On the other hand, for each $i$, we have $\operatorname{Gal}(M_i/K) \cong E[\ell_i] \rtimes (\mathcal{O}/\ell_i\mathcal{O})^\times$. Because $-1 \in (\mathcal{O}/\ell_i\mathcal{O})^\times$ acts as multiplication by $-1$ on $E[\ell_i]$ and $\ell_i \ge 5$ is odd, every $v \in E[\ell_i]$ is a commutator $[-1, (-2)^{-1} v]$ in $\operatorname{Gal}(M_i/K)$. Thus the commutator subgroup satisfies
$$[\operatorname{Gal}(M_i/K), \operatorname{Gal}(M_i/K)] = E[\ell_i] = \operatorname{Gal}(M_i / K(E[\ell_i])),$$
so the maximal abelian subextension of $M_i/K$ is $K(E[\ell_i])$. Since $F/K$ is abelian and $K(E[\ell_i]) \subseteq F$, it follows that $F \cap M_i = K(E[\ell_i])$, and hence
$$\operatorname{Gal}(F(\ell_i^{-1} P)/F) \cong \operatorname{Gal}(M_i / K(E[\ell_i])) \cong E[\ell_i] \cong (\mathbb{Z}/\ell_i\mathbb{Z})^2.$$
Because the degrees $|E[\ell_i]| = \ell_i^2$ ($1 \le i \le k$) are pairwise coprime, the extensions $F(\ell_1^{-1} P), \dots, F(\ell_k^{-1} P)$ are linearly disjoint over $F$, giving
$$\operatorname{Gal}(L_k / F) \cong \prod_{i=1}^k E[\ell_i].$$
Notice that $L_k/\mathbb{Q}$ is Galois (as $E, P$ are defined over $\mathbb{Q}$ and $K/\mathbb{Q}$ is Galois). Let $C_k \subseteq \operatorname{Gal}(L_k / F)$ be the subset of elements whose projection to $E[\ell_i]$ is **nonzero** for every $i = 1, \dots, k$. Then $C_k$ is nonempty ($|C_k| = \prod_{i=1}^k (\ell_i^2 - 1) \ge 1$) and closed under conjugation in $\operatorname{Gal}(L_k/\mathbb{Q})$ (since $\operatorname{Gal}(L_k/F) \triangleleft \operatorname{Gal}(L_k/\mathbb{Q})$ and conjugation by $\operatorname{Gal}(L_k/\mathbb{Q})$ acts on each $E[\ell_i]$ by invertible $\mathbb{F}_{\ell_i}$-linear automorphisms).

For every prime $p \in \mathcal{P}_{\mathrm{good}}$ unramified in $L_k$ (and $p \nmid \ell_1 \cdots \ell_k$) with $\operatorname{Frob}_p \in C_k$:
- $\operatorname{Frob}_p$ fixes $F \supseteq \mathbb{Q}(E[\ell_i])$, so $E(\mathbb{F}_p)[\ell_i] = E[\ell_i]$;
- $\operatorname{Frob}_p$ acts nontrivially on $\ell_i^{-1} P$, so $P_p \notin \ell_i E(\mathbb{F}_p)$ for every $i = 1, \dots, k$;
- hence $\ell_i \mid N_p$ for every $i = 1, \dots, k$. Because $\ell_1, \dots, \ell_k$ are distinct odd primes, $\ell_1 \cdots \ell_k \mid m_p$, so $\omega_{\mathrm{odd}}(m_p) \ge k$ and $p \in \mathcal{Q}_k$.

By Chebotarev's Density Theorem applied to $L_k/\mathbb{Q}$, the set $\mathcal{Q}_k$ has lower natural density
$$\delta_k := \frac{|C_k|}{[L_k : \mathbb{Q}]} > 0.$$

Now let $\sigma \mapsto \neg\widehat{\sigma}$ be the computable reduction from Theorem 1 (Step 4).
- If $\sigma$ has **no** nonempty finite simple undirected graph model, then by Theorem 1, $\mathcal{M}_p \models \neg\widehat{\sigma}$ for **every** $p \in \mathcal{P}_{\mathrm{good}}$. Hence $\neg\widehat{\sigma} \in \operatorname{Th}(\{\mathcal{M}_p : p \in \mathcal{P}_{\mathrm{good}}\}) \subseteq \mathcal{T}$.
- If $\sigma$ **has** a nonempty finite simple undirected graph model $H$ on $k \ge 1$ vertices, let $N := \binom{k}{2}$. By Theorem 1 (Step 3), $\mathcal{M}_p \models \widehat{\sigma}$ for every $p \in \mathcal{Q}_k$ with $p > (N \cdot 2^{N+1})^2$. Since excluding finitely many primes does not alter natural density, we obtain $\underline{d}(\widehat{\sigma}) \ge \delta_k > 0$, whence $\overline{d}(\neg\widehat{\sigma}) = 1 - \underline{d}(\widehat{\sigma}) \le 1 - \delta_k < 1$. Therefore $\neg\widehat{\sigma} \notin \operatorname{Th}_{\mathrm{a.s.}}(\{\mathcal{M}_p\})$, and hence $\neg\widehat{\sigma} \notin \mathcal{T}$.

Thus $\sigma \mapsto \neg\widehat{\sigma}$ is a computable many-one reduction from the $\Pi^0_1$-complete set of graph sentences with no finite model to $\mathcal{T}$, proving that every such $\mathcal{T}$ is $\Pi^0_1$-hard and undecidable. $\square$

**Why New.**
In finite model theory and arithmetic geometry, the almost-sure theories of both Erdős–Rényi random graphs (Fagin 1976) and pure finite fields (Ax 1968; Chatzidakis–van den Dries–Macintyre 1992) are decidable, and the eventual theory of the cyclic rings $R_p$ alone is also decidable (`EightManinClassTheorems/EightManinClassTheorems.md` §8). Theorem 3 shows that for the mod-$p$ Manin structures $\mathcal{M}_p$, not only does the 0–1 law fail explicitly via $2 \mid N_p$, but **every** asymptotic theory between $\operatorname{Th}(\{\mathcal{M}_p\})$ and $\operatorname{Th}_{\mathrm{a.s.}}(\{\mathcal{M}_p\})$ is $\Pi^0_1$-hard — achieved by fusing CM Kummer theory (to guarantee positive Chebotarev density for $\omega_{\mathrm{odd}}(m_p) \ge k$) with the Weil–Trakhtenbrot graph encoding of Theorem 1.

**Weakest Step.**
The $\Pi^0_1$-hardness of $\operatorname{Th}_{\mathrm{cof}}(\{\mathcal{M}_p\})$ leaves open its exact arithmetical degree between $\Pi^0_1$ and the trivial $\Sigma^0_2$ upper bound (see Candidate 3 below). On the proof side, the CM Kummer step invokes Serre (1972) and Ribet (1979) for $\ell \ge \ell_0$; both are classical unconditional theorems, and the linear disjointness over $F$ is proved completely via the commutator subgroup $[\operatorname{Gal}(M_i/K), \operatorname{Gal}(M_i/K)] = E[\ell_i]$.

---

## Candidates Examined and Killed

| Candidate Idea | Verdict | Reason Killed / Exact Barrier |
| :--- | :---: | :--- |
| **1. Proving $\Pi^0_1$-completeness of $\operatorname{Th}(\{\mathcal{M}_p\})$ via DPRM inside the interpreted cyclic rings $R_p = \mathbb{Z}/m_p\mathbb{Z}$ alone.** | **KILLED (False)** | By Derakhshan–Macintyre (2023, Theorem 3.1) — already cited in `EightManinClassTheorems/EightManinClassTheorems.md` §8 — both $\operatorname{Th}(\{\mathbb{Z}/m\mathbb{Z} : m \ge n_0\})$ and its eventual theory are **decidable**. Without an order or cross-ring map, Diophantine equations mod $m_p$ suffer from wrap-around and cannot encode halting. Replaced by our Weil + idempotent + Trakhtenbrot coupling between $R_p$ and $\mathbb{F}_p$ in Theorem 1. |
| **2. Proving $\Pi^0_1$-completeness of $\operatorname{Th}(\{\mathcal{M}_p\})$ by reducing the universal word problem of $G$ via $\forall p\,(j_p(A_w b_p) \in U_a^{\le 2}(\mathbb{F}_p))$ on the Mihailova slice.** | **KILLED (Blocked)** | By McKinsey's algorithm, any finitely presented group $G$ with unsolvable word problem is **not residually finite**. Non-identity words in the profinite kernel of $G$ can map into $H_p \le \mathrm{SL}_2(\mathbb{Z}/N_p\mathbb{Z})^2$ for all good primes $p$ (and if $G$ is simple, $H_p$ collapses to the full image of $F_r \times F_r$ for all sufficiently large $p$). Thus the mod-$p$ Mihailova slice does not faithfully separate $q(w) = 1$ from $q(w) \ne 1$. |
| **3. Proving $\Sigma^0_2$-completeness of the cofinite theory $\operatorname{Th}_{\mathrm{cof}}(\{\mathcal{M}_p\})$ via a halting-time cutoff $m_p > t$.** | **KILLED (Blocked)** | While $\operatorname{Th}_{\mathrm{cof}}(\{\mathcal{M}_p\}) \in \Sigma^0_2$, bounding computation time by $m_p$ requires a definable linear order (or actual-$\mathbb{N}$ readout) on $R_p$ without wrap-around, which is unavailable in finite fields (unlike $\mathbb{R}$ or $\mathbb{Q}_p$). Theorem 3 instead establishes sharp $\Pi^0_1$-hardness for all theories from $\operatorname{Th}(\{\mathcal{M}_p\})$ up to $\operatorname{Th}_{\mathrm{a.s.}}(\{\mathcal{M}_p\})$. |
| **4. Using cycle parity ($2 \mid N_p$) on $\{\mathcal{C}_p^{\mathrm{arith}}\}$ to separate $\mathrm{MSO}$ from $\mathrm{LFP}$.** | **KILLED (False)** | Although parity is not $\mathrm{LFP}$-definable on *pure sets*, on **unordered cycles** $C_n$ parity *is* $\mathrm{LFP}$-definable (and even $\mathrm{FO}(\mathrm{TC})$-definable) via the least fixed point $\mathrm{Even}_u(x)$ of $2$-step reachability from a chosen vertex $u$ (Theorem 2(3)). Parity separates $\mathrm{FO}$ from $\mathrm{MSO} \cap \mathrm{LFP}$, not $\mathrm{MSO}$ from $\mathrm{LFP}$. |
| **5. Proving Gaifman locality impossibility on $\mathcal{G}_p^{\mathrm{grp}}$ by assuming expansion of $\{\mathcal{G}_p^{\mathrm{grp}}\}$ or by isolating the $\ell$-torsion $B_0(\mathbb{F}_p)[\ell]$ as a union of components.** | **KILLED (Flawed / Unneeded)** | First, proving $\{\mathcal{G}_p^{\mathrm{grp}}\}$ is an expander family requires heavy strong-approximation/Bourgain–Gamburd machinery unnecessary for locality. Second, $B_0(\mathbb{F}_p)[\ell]$ is *not* closed under backward $[2]$-edges whenever $2 \mid |E(\mathbb{F}_p)|$. Theorem 2(1b) avoids both issues cleanly via a global $\ell$-Sylow automorphism $\alpha(x, y) = (x + \ell^{a-b} y, y)$ of $E(\mathbb{F}_p)$ and an explicit $\ell$-element orbit under $(g_1, g_1)^k (g_2, g_2)$. |
