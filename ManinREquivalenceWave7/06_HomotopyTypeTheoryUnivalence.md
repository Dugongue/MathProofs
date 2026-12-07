# Chapter 6: Homotopy Type Theory, Univalent Foundations, and Higher Inductive Types for Manin $R$-Quotients

## Preliminaries and Foundations

We work throughout in standard **Book HoTT** (Univalent Foundations Program, *Homotopy Type Theory: Univalent Foundations of Mathematics*, 2013): intensional Martin-Löf Type Theory equipped with $\Sigma$-types, $\Pi$-types, identity types $=_A$, finite types $\mathbf{0}, \mathbf{1}, \mathbf{2}, \mathsf{Fin}(k)$, the natural numbers $\mathbb{N}$, a cumulative hierarchy of univalent universes $\mathcal{U}_0 : \mathcal{U}_1 : \cdots$ (satisfying the Univalence Axiom $\mathsf{UA}$, hence function extensionality and propositional extensionality $\mathsf{PropExt} : (P \leftrightarrow Q) \simeq (P =_{\mathsf{Prop}} Q)$), propositional truncation $\|-\|_{-1}$, $0$-truncation $\|-\|_0$, set quotients, and $1$-dimensional graph higher inductive types (homotopy coequalizers). We write $\mathsf{Prop}_{\mathcal{U}_0} := \sum_{A : \mathcal{U}_0} \mathsf{isProp}(A)$ and $\mathsf{Set}_{\mathcal{U}_0} := \sum_{A : \mathcal{U}_0} \mathsf{isSet}(A)$.

For independence results, we use two standard semantic models of Book HoTT + Univalence:
1. The **classical simplicial-set model** $\mathbf{sSet}$ (Kapulkin–Lumsdaine–Voevodsky, *The Simplicial Model of Univalent Foundations*, J. Eur. Math. Soc. 2021), constructed in classical $\mathsf{ZFC}$ with Grothendieck universes, which validates Book HoTT + $\mathsf{UA}$ together with the Law of Excluded Middle ($\mathsf{LEM}$) and the Axiom of Choice for h-sets ($\mathsf{AC}$).
2. The **cubical-assembly realizability model** $\mathbf{cAsm}$ over Kleene's first combinatory algebra $\mathcal{K}_1$ (Uemura, *Cubical Assemblies, a Univalent and Impredicative Universe and a Failure of Propositional Resizing*, TYPES 2019; Swan–Uemura, *On Church's Thesis in Cubical Assemblies*, Math. Log. Q. 2022), which validates Book HoTT + $\mathsf{UA}$, propositional truncation, set quotients, and **Church's Thesis** ($\mathsf{CT}_0$: every function $f : \mathbb{N} \to \mathbb{N}$ is computed by some Turing machine index $e : \mathbb{N}$).

We begin with a standard constructive lemma from HoTT that will be used in Theorems 2 and 3.

### Lemma (Minimal-Witness / Split-Support Lemma; Kraus–Escardó–Coquand–Altenkirch)
*In pure Book HoTT (without Choice, $\mathsf{LEM}$, or Markov's Principle), let $P : \mathbb{N} \to \mathsf{Prop}_{\mathcal{U}_0}$ be a decidable family of mere propositions, i.e., $\prod_{n : \mathbb{N}} (P(n) + \neg P(n))$. Then the type $\sum_{n : \mathbb{N}} P(n)$ has **split support**: there is an explicit function*
$$\mathrm{split}_P : \left\| \sum_{n : \mathbb{N}} P(n) \right\|_{-1} \longrightarrow \sum_{n : \mathbb{N}} P(n)$$
*forming a section of the propositional truncation map $|-|_{-1}$.*

**Proof.** Define the subtype of minimal witnesses:
$$M_P := \sum_{n : \mathbb{N}} \Bigl( P(n) \times \prod_{k : \mathbb{N}} (k < n \to \neg P(k)) \Bigr).$$
First, $M_P$ is a mere proposition: given $(n, p, \mu)$ and $(n', p', \mu')$ in $M_P$, trichotomy on $\mathbb{N}$ excludes $n < n'$ (else $\mu'(n, p)$ gives $\mathbf{0}$) and $n' < n$ (else $\mu(n', p')$ gives $\mathbf{0}$), so $n =_{\mathbb{N}} n'$; the remaining fields live in mere propositions, hence are equal.

Second, we construct a direct map $\mathrm{min}_P : \bigl(\sum_{n : \mathbb{N}} P(n)\bigr) \to M_P$. Prove by induction on $m : \mathbb{N}$ the auxiliary statement:
$$A(m) := \prod_{n : \mathbb{N}} \bigl(n \le m \to P(n) \to M_P\bigr).$$
For $m = 0$, $n \le 0$ implies $n = 0$, so $(0, p, \lambda k.\, \lambda h.\, \mathrm{absurd}(k < 0)) : M_P$. For the step $m \mapsto m + 1$, test decidability of $\sum_{k \le m} P(k)$ (a finite bounded search over $0, \dots, m$ using decidability of $P$): if some $k \le m$ satisfies $P(k)$, apply the induction hypothesis $A(m)$ to $(k, P(k))$; otherwise $\prod_{k \le m} \neg P(k)$ holds, so any $n \le m + 1$ with $P(n)$ must satisfy $n = m + 1$, yielding $(m + 1, p, \mu) : M_P$. Evaluating $A(n)$ at $(n, \mathrm{refl}_{\le}, p)$ gives $\mathrm{min}_P(n, p) : M_P$.

Since $M_P$ is a mere proposition, the recursion principle of propositional truncation lifts $\mathrm{min}_P$ to a map $\widetilde{\mathrm{min}}_P : \|\sum_{n : \mathbb{N}} P(n)\|_{-1} \to M_P$. Composing with the forgetful projection $\mathrm{pr}_1 : M_P \to \sum_{n : \mathbb{N}} P(n)$ yields $\mathrm{split}_P$. Because $\|\sum_{n : \mathbb{N}} P(n)\|_{-1}$ is a mere proposition, $|-|_{-1} \circ \mathrm{split}_P = \mathrm{id}$ holds automatically. $\blacksquare$

---

## Theorem 1: The Higher Inductive Manin $R$-Chain Groupoid $\mathcal{R}_Y$ and Its Exact Truncation Tower

### Geometric Setup
Let $Y/\mathbb{Q}$ be the smooth projective geometrically simply connected variety with ample canonical bundle constructed in `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix), containing the reduced graph variety $Z \subset Y$ over the vertex abelian variety $B = B_0 \times E^2$ ($B_0 = E^8$, $E : y^2 = x^3 - 2$, $P = (3, 5)$ of infinite order) and the slice $j : B_0 \hookrightarrow Y$ (setting the $E^2$-coordinates to $(O, O)$). Let $G$ be the fixed finitely presented Higman-universal group with quotient $q : F_r \twoheadrightarrow G$ ($r \ge 2$), Mihailova subgroup $H = \{(u, v) \in F_r \times F_r : q(u) = q(v)\}$ generated by the finite set $\{h_1, \dots, h_k\}$ (where $h_1 = (g_1, g_1)$ and $h_2 = (g_2, g_2)$ are the first two diagonal generator pairs), and let $S_0 := \{h_1, \dots, h_k, [2], [M_0]\} \simeq \mathsf{Fin}(k + 2)$ be the finite list of endomorphisms of $B_0$ defining the edges of $Z$ on the $B_0$-slice, with basepoint $b = ((P, O), (O, P); (P, O), (O, P)) \in B_0(\mathbb{Q})$ and $A_w$ the action of $(w, 1)$ on $B_0$.

Inside Book HoTT, represent $V := B_0(\mathbb{Q})$ as the countable h-set of normalized projective $\mathbb{Q}$-coordinate tuples satisfying the defining equations of $E^8$ (a decidable subtype of $\mathbb{N}$, hence an h-set with decidable equality). Set $E_\Gamma := V \times S_0$ (also an h-set with decidable equality), with computable source and target maps $\mathrm{src}(x, s) := x$ and $\mathrm{tgt}(x, s) := s(x)$ corresponding to the elementary degree-$\le 2$ rational curves (conics and lines) of $Z(\mathbb{Q})$ on $j(B_0(\mathbb{Q}))$. Define the **Higher Inductive Manin $R$-Chain Groupoid** $\mathcal{R}_Y : \mathcal{U}_0$ as the homotopy graph quotient:
$$\mathbf{HIT}\ \mathcal{R}_Y : \mathcal{U}_0 \quad \text{generated by} \quad \mathrm{pt} : V \to \mathcal{R}_Y, \qquad \mathrm{edge} : \prod_{e : E_\Gamma} \bigl(\mathrm{pt}(\mathrm{src}(e)) =_{\mathcal{R}_Y} \mathrm{pt}(\mathrm{tgt}(e))\bigr).$$

### Statement
In pure Book HoTT + Univalence (without Choice or $\mathsf{LEM}$):
1. **(Encode–Decode Path Classification):** For all $x_0, y : V$, there is an equivalence of types
   $$\bigl(\mathrm{pt}(x_0) =_{\mathcal{R}_Y} \mathrm{pt}(y)\bigr) \;\simeq\; \mathrm{RedWalk}(x_0, y),$$
   where $\mathrm{RedWalk}(x_0, y)$ is the h-set of reduced finite walks in the graph $\Gamma = (V, E_\Gamma, \mathrm{src}, \mathrm{tgt})$ from $x_0$ to $y$.
2. **(Exact Truncation Level and $K(\pi_1, 1)$ Components):** $\mathcal{R}_Y$ is a **$1$-type** (so $\mathcal{R}_Y \simeq \|\mathcal{R}_Y\|_1$). For every $x_0 : V$, the connected component $\mathcal{R}_Y^{(x_0)} := \sum_{z : \mathcal{R}_Y} \|\mathrm{pt}(x_0) =_{\mathcal{R}_Y} z\|_{-1}$ is an Eilenberg–MacLane space $K(\mathrm{RedWalk}(x_0, x_0), 1)$ with loop group $\pi_1(\mathcal{R}_Y, \mathrm{pt}(x_0)) \simeq \mathrm{RedWalk}(x_0, x_0)$.
3. **(Strict Non-$0$-Truncation via Explicit Free Loop Subgroup):** $\mathcal{R}_Y$ is provably **not $0$-truncated** ($\neg \mathsf{isSet}(\mathcal{R}_Y)$). Explicitly, the loop group $\pi_1(\mathcal{R}_Y, \mathrm{pt}(b))$ admits an injective group homomorphism $F_2 \hookrightarrow \pi_1(\mathcal{R}_Y, \mathrm{pt}(b))$ generated by explicit reduced rational-curve cycles of lengths $4$ and $6$ at $b$.
4. **($0$-Truncation and Higman-Universal Group):** The $0$-truncation $\|\mathcal{R}_Y\|_0$ is equivalent to the set-quotient $V / {\sim_\Gamma}$ (where $x \sim_\Gamma y := \|\mathrm{RedWalk}(x, y)\|_{-1}$). The map $u \mapsto |\mathrm{pt}(A_u b)|_0 : F_r \to \|\mathcal{R}_Y\|_0$ identifies $u, v \in F_r$ if and only if $q(u) = q(v)$ in $G$, thereby embedding the underlying h-set of the Higman-universal group $G$ into $\|\mathcal{R}_Y\|_0$ and matching the Manin $R$-equivalence classes on $j(B_0(\mathbb{Q})) \subset Y(\mathbb{Q})$.

### Sources Combined
- `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix: *Realising graph orbits by rational chains*, *A smooth simply connected target*, *The coupled group and arithmetic actions*; §8 for degree-$\le 2$ rational-curve exhaustion on $Z$).
- Univalent Foundations Program, *Homotopy Type Theory* (2013), Ch. 6 (HITs), §7.1–7.3 (truncation levels and Hedberg's theorem), §8.1 (encode–decode method), §10.1.3 (set quotients).

### Proof
**(1) Encode–Decode Classification.** An *oriented step* is a pair $(e, \sigma) : E_\Gamma \times \mathbf{2}$, with $(e, +)$ directed from $\mathrm{src}(e)$ to $\mathrm{tgt}(e)$ and $(e, -)$ directed from $\mathrm{tgt}(e)$ to $\mathrm{src}(e)$. A *walk* from $x_0$ to $y$ is a finite composable list of oriented steps starting at $x_0$ and ending at $y$. A walk is *reduced* if no two consecutive steps are mutually inverse pairs $(e, +), (e, -)$ or $(e, -), (e, +)$. Since $V$ and $E_\Gamma$ have decidable equality, the type $\mathrm{RedWalk}(x_0, y)$ of reduced walks is a decidable subtype of lists over $E_\Gamma \times \mathbf{2}$, hence has decidable equality, hence is an h-set by Hedberg's theorem (HoTT Book, Theorem 7.2.5).

For each $x_0 : V$ and each edge $e : E_\Gamma$ with $\mathrm{src}(e) = y$ and $\mathrm{tgt}(e) = y'$, define $\mathrm{cons}_{(e, +)} : \mathrm{RedWalk}(x_0, y) \to \mathrm{RedWalk}(x_0, y')$ using decidable equality on $E_\Gamma \times \mathbf{2}$:
- if $w = w' \cdot (e, -)$, return $w'$;
- otherwise, return $w \cdot (e, +)$.

Define $\mathrm{cons}_{(e, -)} : \mathrm{RedWalk}(x_0, y') \to \mathrm{RedWalk}(x_0, y)$ symmetrically (canceling a trailing $(e, +)$ if present, otherwise appending $(e, -)$). We verify $\mathrm{cons}_{(e, -)} \circ \mathrm{cons}_{(e, +)} = \mathrm{id}$:
- If $w = w' \cdot (e, -)$, then since $w$ is reduced, $w'$ cannot end in $(e, +)$; thus $\mathrm{cons}_{(e, -)}(\mathrm{cons}_{(e, +)}(w)) = \mathrm{cons}_{(e, -)}(w') = w' \cdot (e, -) = w$.
- If $w$ does not end in $(e, -)$, then $\mathrm{cons}_{(e, -)}(\mathrm{cons}_{(e, +)}(w)) = \mathrm{cons}_{(e, -)}(w \cdot (e, +)) = w$.

By symmetry, $\mathrm{cons}_{(e, +)} \circ \mathrm{cons}_{(e, -)} = \mathrm{id}$. Hence $\mathrm{cons}_{(e, +)}$ is an equivalence of h-sets.

Fix $x_0 : V$. Define the universal cover $\mathrm{Code}_{x_0} : \mathcal{R}_Y \to \mathsf{Set}_{\mathcal{U}_0}$ by HIT recursion on $\mathcal{R}_Y$:
$$\mathrm{Code}_{x_0}(\mathrm{pt}(y)) := \mathrm{RedWalk}(x_0, y), \qquad \mathrm{ap}_{\mathrm{Code}_{x_0}}(\mathrm{edge}(e)) := \mathrm{ua}(\mathrm{cons}_{(e, +)}).$$
Define $\mathrm{encode} : \prod_{z : \mathcal{R}_Y} (\mathrm{pt}(x_0) =_{\mathcal{R}_Y} z) \to \mathrm{Code}_{x_0}(z)$ by transport:
$$\mathrm{encode}(z, p) := \mathrm{transport}^{\mathrm{Code}_{x_0}}(p, \mathrm{nil}_{x_0}),$$
where $\mathrm{nil}_{x_0} : \mathrm{RedWalk}(x_0, x_0)$ is the empty walk.

Define $\mathrm{decode} : \prod_{z : \mathcal{R}_Y} \mathrm{Code}_{x_0}(z) \to (\mathrm{pt}(x_0) =_{\mathcal{R}_Y} z)$ by HIT induction on $z : \mathcal{R}_Y$:
- For $z = \mathrm{pt}(y)$, define $\mathrm{decode}_{\mathrm{pt}(y)}(w)$ by list recursion on $w : \mathrm{RedWalk}(x_0, y)$, sending $\mathrm{nil}_{x_0} \mapsto \mathrm{refl}_{\mathrm{pt}(x_0)}$, $w' \cdot (e, +) \mapsto \mathrm{decode}(w') \cdot \mathrm{edge}(e)$, and $w' \cdot (e, -) \mapsto \mathrm{decode}(w') \cdot \mathrm{edge}(e)^{-1}$.
- For $z = \mathrm{edge}(e)$ (from $y$ to $y'$), transport in $z \mapsto (\mathrm{Code}_{x_0}(z) \to (\mathrm{pt}(x_0) =_{\mathcal{R}_Y} z))$ along $\mathrm{edge}(e)$ sends $f$ to $\lambda w'.\, f(\mathrm{cons}_{(e, -)}(w')) \cdot \mathrm{edge}(e)$. By function extensionality and the equivalence $\mathrm{cons}_{(e, +)}$, the dependent path obligation reduces to showing that for every $w : \mathrm{RedWalk}(x_0, y)$,
  $$\mathrm{decode}_{\mathrm{pt}(y')}(\mathrm{cons}_{(e, +)}(w)) = \mathrm{decode}_{\mathrm{pt}(y)}(w) \cdot \mathrm{edge}(e).$$
  If $w = w' \cdot (e, -)$, the right-hand side is $(\mathrm{decode}(w') \cdot \mathrm{edge}(e)^{-1}) \cdot \mathrm{edge}(e) = \mathrm{decode}(w') = \mathrm{decode}(\mathrm{cons}_{(e, +)}(w))$ by path-groupoid laws; otherwise $\mathrm{cons}_{(e, +)}(w) = w \cdot (e, +)$, and both sides are definitionally equal.

Now verify that $\mathrm{encode}$ and $\mathrm{decode}$ are quasi-inverses:
- $\mathrm{decode}_z(\mathrm{encode}_z(p)) = p$ holds by path induction on $p : \mathrm{pt}(x_0) =_{\mathcal{R}_Y} z$ (at $p = \mathrm{refl}$, $\mathrm{decode}(\mathrm{nil}_{x_0}) = \mathrm{refl}$).
- $\prod_{w : \mathrm{Code}_{x_0}(z)} \mathrm{encode}_z(\mathrm{decode}_z(w)) = w$ is proved by HIT induction on $z : \mathcal{R}_Y$. At $z = \mathrm{pt}(y)$, induct on the length of $w : \mathrm{RedWalk}(x_0, y)$: for $\mathrm{nil}_{x_0}$ it is $\mathrm{refl}$; for $w = w' \cdot (e, \pm)$, using the computation rule for transport along $\mathrm{ua}(\mathrm{cons}_{(e, +)})$ and the induction hypothesis,
  $$\mathrm{encode}(\mathrm{decode}(w') \cdot \mathrm{edge}(e)^{\pm 1}) = \mathrm{transport}^{\mathrm{Code}_{x_0}}(\mathrm{edge}(e)^{\pm 1}, \mathrm{encode}(\mathrm{decode}(w'))) = \mathrm{cons}_{(e, \pm)}(w') = w.$$
  At $z = \mathrm{edge}(e)$, the target type $\prod_{w} \mathrm{encode}(\mathrm{decode}(w)) = w$ is a mere proposition because $\mathrm{Code}_{x_0}(\mathrm{pt}(y'))$ is an h-set, so the path-constructor coherence holds automatically. This proves (1).

**(2) Exact Truncation Level and $K(\pi_1, 1)$ Components.** To prove $\mathsf{is1Type}(\mathcal{R}_Y)$, we must show $\prod_{z_1, z_2 : \mathcal{R}_Y} \mathsf{isSet}(z_1 =_{\mathcal{R}_Y} z_2)$. Because $\mathsf{isSet}(A)$ is a mere proposition for any type $A$, double HIT induction on $z_1$ and $z_2$ requires checking only the point constructors $z_1 = \mathrm{pt}(x_0)$, $z_2 = \mathrm{pt}(y)$ (all edge-constructor obligations lie in mere propositions and are automatic). By (1), $(\mathrm{pt}(x_0) =_{\mathcal{R}_Y} \mathrm{pt}(y)) \simeq \mathrm{RedWalk}(x_0, y)$, which is an h-set. Hence $\mathcal{R}_Y$ is a $1$-type, so the unit $\mathcal{R}_Y \to \|\mathcal{R}_Y\|_1$ is an equivalence.

For any $x_0 : V$, the projection $\mathrm{pr}_1 : \mathcal{R}_Y^{(x_0)} \to \mathcal{R}_Y$ has propositional fibres, hence is an embedding (induces equivalences on all path spaces). Thus $\mathcal{R}_Y^{(x_0)}$ is a $0$-connected $1$-type with $\Omega(\mathcal{R}_Y^{(x_0)}, (\mathrm{pt}(x_0), |\mathrm{refl}|_{-1})) \simeq \Omega(\mathcal{R}_Y, \mathrm{pt}(x_0)) \simeq \mathrm{RedWalk}(x_0, x_0)$ (under which path concatenation corresponds to reduced walk concatenation). Hence $\mathcal{R}_Y^{(x_0)}$ is a $K(\mathrm{RedWalk}(x_0, x_0), 1)$.

**(3) Explicit Free Subgroup $F_2 \hookrightarrow \pi_1(\mathcal{R}_Y, \mathrm{pt}(b))$.** Since $r \ge 2$, the four elements $[2], [M_0], h_1, h_2 \in S_0$ are pairwise distinct, and $h_1, h_2$ are automorphisms of $B_0$ that commute with the scalar endomorphisms $[2]$ and $[M_0]$. Define two closed walks at $b \in V$:
$$\alpha := \bigl((b, [2]), +\bigr) \cdot \bigl((2b, [M_0]), +\bigr) \cdot \bigl((M_0 b, [2]), -\bigr) \cdot \bigl((b, [M_0]), -\bigr),$$
$$\beta := \bigl((b, h_1), +\bigr) \cdot \bigl((h_1 b, [2]), +\bigr) \cdot \bigl((2b, h_1), -\bigr) \cdot \bigl((2 h_2^{-1} b, h_2), -\bigr) \cdot \bigl((h_2^{-1} b, [2]), -\bigr) \cdot \bigl((h_2^{-1} b, h_2), +\bigr).$$
Every step matches its endpoints: for $\alpha$, $b \to 2b \to 2M_0 b = M_0(2b) \to M_0 b \to b$; for $\beta$, $b \to h_1 b \to 2h_1 b = h_1(2b) \to 2b = h_2(2h_2^{-1} b) \to 2h_2^{-1} b \to h_2^{-1} b \to b$. Moreover, the sequences of edge labels along $\alpha$ and $\beta$ are $([2], [M_0], [2], [M_0])$ and $(h_1, [2], h_1, h_2, [2], h_2)$, respectively, so no two adjacent steps share a label; hence $\alpha, \beta \in \mathrm{RedWalk}(b, b)$.

Inspecting the first and last edge labels of $\alpha, \alpha^{-1}, \beta, \beta^{-1}$:
- $\alpha$ begins with $[2]$ and ends with $[M_0]$; $\alpha^{-1}$ begins with $[M_0]$ and ends with $[2]$;
- $\beta$ begins with $h_1$ and ends with $h_2$; $\beta^{-1}$ begins with $h_2$ and ends with $h_1$.

In any reduced word $w \in F_2$ on the two generators, no adjacent pair of letters is mutually inverse, so every boundary between consecutive blocks in the image of $w$ under the induced group homomorphism $\varphi : F_2 \to \mathrm{RedWalk}(b, b)$ juxtaposes two distinct labels from $\{[2], [M_0], h_1, h_2\}$. Consequently, no cancellation occurs at any boundary, and every non-empty reduced word $w \in F_2$ maps to a reduced walk of length at least $4$, which is distinct from $\mathrm{nil}_b$. Thus $\varphi$ is injective. In particular, $\mathrm{decode}_b(\alpha) \neq \mathrm{refl}_{\mathrm{pt}(b)}$ in $\Omega(\mathcal{R}_Y, \mathrm{pt}(b))$, proving $\neg \mathsf{isSet}(\mathcal{R}_Y)$.

**(4) $0$-Truncation and the Higman-Universal Group.** Let $V / {\sim_\Gamma}$ be the set-quotient of $V$ by the equivalence relation $x \sim_\Gamma y := \|\mathrm{RedWalk}(x, y)\|_{-1}$. The map $\mathrm{pt} : V \to \mathcal{R}_Y$ composed with $|-|_0 : \mathcal{R}_Y \to \|\mathcal{R}_Y\|_0$ sends $\mathrm{src}(e)$ and $\mathrm{tgt}(e)$ to equal elements via $\mathrm{ap}_{|-|_0}(\mathrm{edge}(e))$, hence descends by set-quotient recursion to a map $F : V / {\sim_\Gamma} \to \|\mathcal{R}_Y\|_0$. Conversely, sending $\mathrm{pt}(x) \mapsto [x]$ and $\mathrm{edge}(e)$ to the quotient equality $[\mathrm{src}(e)] = [\mathrm{tgt}(e)]$ defines $\mathcal{R}_Y \to V / {\sim_\Gamma}$, which factors through $G_0 : \|\mathcal{R}_Y\|_0 \to V / {\sim_\Gamma}$ since $V / {\sim_\Gamma}$ is an h-set. Both $F \circ G_0 = \mathrm{id}$ and $G_0 \circ F = \mathrm{id}$ hold immediately by induction on the respective HITs (all path-constructor obligations live in propositions since both codomains are h-sets).

Finally, for words $u, v \in F_r$, any walk in $\Gamma$ from $A_u b$ to $A_v b$ yields positive integers $l, m'$ and $h \in H$ with $l h A_u b = m' A_v b$ (by induction on the walk, commuting the scalar endomorphisms $[2], [M_0]$ across the matrices of $H$). Because $P$ has infinite order in $E(\mathbb{Q})$, comparing the two identity columns of $b$ yields equality of integer matrices; taking determinants in a $2 \times 2$ block (as $H \subset \mathrm{SL}_2(\mathbb{Z})^2$) forces $l^2 = (m')^2$, hence $l = m'$, hence $h = (vu^{-1}, 1) \in H$, i.e., $q(u) = q(v)$ (`EightManinClassTheorems/EightManinClassTheorems.md`, Appendix). Conversely, $q(u) = q(v)$ implies $(vu^{-1}, 1) \in H$, supplying a walk in the $H$-edges from $A_u b$ to $A_v b$. By effectiveness of set quotients (HoTT Book, Lemma 10.1.8), $|\mathrm{pt}(A_u b)|_0 =_{\|\mathcal{R}_Y\|_0} |\mathrm{pt}(A_v b)|_0 \iff q(u) = q(v)$, so $u \mapsto |\mathrm{pt}(A_u b)|_0$ factors through an embedding $G \hookrightarrow \|\mathcal{R}_Y\|_0$. $\blacksquare$

### Why New
Classical treatments of Manin $R$-equivalence pass immediately to the set of connected components $Y(K)/R$, discarding the higher-dimensional structure of $R$-chains. Theorem 1 lifts the rational-curve graph of the universal Manin variety $Y$ to a genuine higher inductive $1$-type $\mathcal{R}_Y$ in constructive Book HoTT and computes its entire homotopy truncation tower ($\pi_0$ recovering the Higman-universal group $G$ and $\pi_1$ containing an explicit non-abelian free subgroup $F_2$) **without contracting a spanning tree**—a classical step that is constructively blocked because spanning-tree construction would decide the word problem of $G$.

### Weakest Step
The bridge identifying graph connectivity $\sim_\Gamma$ on $V = B_0(\mathbb{Q})$ with geometric Manin $R$-equivalence on $j(B_0(\mathbb{Q})) \subset Y(\mathbb{Q})$ relies on the external algebraic-geometric construction of `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix: exhaustion of nonconstant $\mathbb{P}^1_{\mathbb{Q}} \to Y_{\mathbb{Q}}$ through vertices by the edge conics and lines of $Z$). Inside Book HoTT, all homotopy-theoretic, encode–decode, and group-theoretic assertions are proved directly from the explicit graph $\Gamma$.

---

## Theorem 2: Effectiveness, Decidable-Equality–Section Equivalence, and Constructive Independence for the Manin Set-Quotient $Q_R$

### Setup
Fix a standard computable bijection $u \mapsto w_u : \mathbb{N} \xrightarrow{\sim} F_r$, and let $\mathrm{Chain}_R : \mathbb{N} \times \mathbb{N} \times \mathbb{N} \to \mathsf{Prop}_{\mathcal{U}_0}$ be the primitive recursive (hence decidable in Book HoTT) predicate asserting that $w : \mathbb{N}$ encodes a valid finite walk in $\Gamma$ (equivalently, a finite chain of degree-$\le 2$ rational curves in $Z(\mathbb{Q}) \subset Y(\mathbb{Q})$) from $A_{w_u} b$ to $A_{w_v} b$. Define the mere equivalence relation
$$u \sim_{R_{\mathrm{wp}}} v \;:=\; \left\| \sum_{w : \mathbb{N}} \mathrm{Chain}_R(u, v, w) \right\|_{-1} : \mathsf{Prop}_{\mathcal{U}_0},$$
and form the **Manin set-quotient** $Q_R := \mathbb{N} / {\sim_{R_{\mathrm{wp}}}} : \mathsf{Set}_{\mathcal{U}_0}$ with quotient map $q_R : \mathbb{N} \to Q_R$.

### Statement
1. **(Effectiveness of $Q_R$ in Pure Book HoTT + Univalence):** $Q_R$ is an h-set, and for all $u, v : \mathbb{N}$,
   $$\bigl(q_R(u) =_{Q_R} q_R(v)\bigr) \;\simeq\; \left\| \sum_{w : \mathbb{N}} \mathrm{Chain}_R(u, v, w) \right\|_{-1}.$$
2. **(Equivalence of Decidable Equality, Splitting, and Embeddability):** In pure Book HoTT + Univalence (without Choice or $\mathsf{LEM}$), the following three statements are mutually equivalent:
   - **(i) Decidable equality:** $\mathsf{isDecEq}(Q_R) := \prod_{x, y : Q_R} \bigl((x =_{Q_R} y) + \neg(x =_{Q_R} y)\bigr)$;
   - **(ii) Section / Splitting of $q_R$:** $\sum_{s : Q_R \to \mathbb{N}} \prod_{x : Q_R} \bigl(q_R(s(x)) =_{Q_R} x\bigr)$;
   - **(iii) Embeddability into $\mathbb{N}$:** $\sum_{f : Q_R \to \mathbb{N}} \mathsf{isEmb}(f)$.
3. **(Independence from Book HoTT + Univalence):** Statements (i)–(iii) are **independent** of Book HoTT + Univalence: they are **true** in the classical simplicial-set model $\mathbf{sSet}$, yet **provably false (refutable)** in the cubical-assembly realizability model $\mathbf{cAsm}$ (where their negations hold internally).

### Sources Combined
- `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix: Higman-universal group $G$ and its word-problem readout on $j(B_0(\mathbb{Q}))$).
- `UniversalManinREquivalence/UniversalRChains.md` (§1, §4: bounded-length-4 universal $R$-quotient comparison).
- Univalent Foundations Program, *Homotopy Type Theory* (2013), §7.2 (Hedberg's theorem) and §10.1.3 (effectiveness of set quotients via $\mathsf{PropExt}$).
- Kraus–Escardó–Coquand–Altenkirch, *Notions of Anonymous Existence in Martin-Löf Type Theory*, LMCS 13(1) (2017).
- Kapulkin–Lumsdaine–Voevodsky (2021) for $\mathbf{sSet}$; Uemura (2019) and Swan–Uemura (2022) for $\mathbf{cAsm}$ and $\mathsf{CT}_0$.

### Proof
**(1) Effectiveness.** That $Q_R$ is an h-set is part of the set-quotient HIT specification. Reflexivity, symmetry, and transitivity of $\sim_{R_{\mathrm{wp}}}$ follow immediately from the empty walk, walk reversal, and walk concatenation (lifted through $\|-\|_{-1}$). Fix $u : \mathbb{N}$ and define $R_u : Q_R \to \mathsf{Prop}_{\mathcal{U}_0}$ by set-quotient recursion: $R_u(q_R(v)) := (u \sim_{R_{\mathrm{wp}}} v)$. For $v \sim_{R_{\mathrm{wp}}} v'$, symmetry and transitivity give $(u \sim_{R_{\mathrm{wp}}} v) \leftrightarrow (u \sim_{R_{\mathrm{wp}}} v')$, which yields a path $(u \sim_{R_{\mathrm{wp}}} v) =_{\mathsf{Prop}} (u \sim_{R_{\mathrm{wp}}} v')$ by $\mathsf{PropExt}$; set-truncation coherence is automatic because $\mathsf{Prop}_{\mathcal{U}_0}$ is an h-set. Now if $p : q_R(u) =_{Q_R} q_R(v)$, transporting the reflexivity witness $r_u : R_u(q_R(u))$ along $p$ yields $R_u(q_R(v)) \equiv (u \sim_{R_{\mathrm{wp}}} v)$. Conversely, the quotient path constructor gives $(u \sim_{R_{\mathrm{wp}}} v) \to (q_R(u) =_{Q_R} q_R(v))$. Since both sides are mere propositions (as $Q_R$ is an h-set), these two maps form an equivalence.

**(2) Equivalence of (i), (ii), (iii).**
- **(ii) $\Rightarrow$ (iii):** Given a section $s : Q_R \to \mathbb{N}$ with $q_R(s(x)) = x$ for all $x : Q_R$, if $s(x) =_{\mathbb{N}} s(y)$ then $x = q_R(s(x)) = q_R(s(y)) = y$. Since $Q_R$ and $\mathbb{N}$ are h-sets, any injective map $Q_R \to \mathbb{N}$ has propositional fibres: given $(x, p), (y, q) : \sum_{z : Q_R} s(z) = n$, injectivity yields $x = y$, and the path components match because $\mathbb{N}$ is an h-set. Hence $\mathsf{isEmb}(s)$.
- **(iii) $\Rightarrow$ (i):** Given an embedding $f : Q_R \to \mathbb{N}$, injectivity gives $(x =_{Q_R} y) \leftrightarrow (f(x) =_{\mathbb{N}} f(y))$ for all $x, y : Q_R$. Deciding $f(x) =_{\mathbb{N}} f(y)$ (by decidable equality on $\mathbb{N}$) therefore decides $x =_{Q_R} y$.
- **(i) $\Rightarrow$ (ii):** Assume $\mathsf{isDecEq}(Q_R)$. First, $q_R$ is a surjection: $\prod_{x : Q_R} \|\sum_{n : \mathbb{N}} q_R(n) =_{Q_R} x\|_{-1}$ follows by set-quotient induction (at $x = q_R(n)$, take $|(n, \mathrm{refl})|_{-1}$; the target is a mere proposition, so path and set-truncation coherences are automatic). For each $x : Q_R$, the predicate $P_x(n) := (q_R(n) =_{Q_R} x)$ is a family of mere propositions (since $Q_R$ is an h-set) and is decidable by $\mathsf{isDecEq}(Q_R)$. Applying the Minimal-Witness Lemma to $P_x$ and the surjectivity witness $\|\sum_{n : \mathbb{N}} P_x(n)\|_{-1}$ produces a canonical minimal representative $(s(x), \eta_x) : \sum_{n : \mathbb{N}} (q_R(n) =_{Q_R} x)$. Thus $s : Q_R \to \mathbb{N}$ is a section of $q_R$.

**(3) Independence.** In $\mathbf{sSet}$, $\mathsf{LEM}$ holds for all mere propositions, so $\mathsf{isDecEq}(Q_R)$ holds (and $Q_R$ is interpreted as the classical discrete set $\mathbb{N}/{\sim_{R_{\mathrm{wp}}}}$), validating (i)–(iii).

Conversely, we prove in Book HoTT + $\mathsf{UA}$ + $\mathsf{CT}_0$ that $\neg \mathsf{isDecEq}(Q_R)$ holds (hence (i)–(iii) are all refuted in $\mathbf{cAsm}$, where $\mathsf{CT}_0$ is valid by Swan–Uemura 2022). Suppose $\mathsf{isDecEq}(Q_R)$ holds. By (1), this yields a decision function $d : \mathbb{N} \times \mathbb{N} \to \mathbf{2}$ such that $d(u, v) = 1 \leftrightarrow (u \sim_{R_{\mathrm{wp}}} v)$. As proved in Theorem 1(4), $u \sim_{R_{\mathrm{wp}}} v \leftrightarrow q(w_u) = q(w_v)$ in the Higman-universal group $G$. Since word equality in $G$ is a universal c.e. equivalence relation (`EightManinClassTheorems/EightManinClassTheorems.md`, §4 and Appendix), there is a fixed primitive recursive reduction $e \mapsto u_e : \mathbb{N} \to \mathbb{N}$ from the diagonal halting predicate $K(e) := \|\sum_{t : \mathbb{N}} T(e, e, t)\|_{-1}$ (where $T$ is Kleene's $T$-predicate) to $u_e \sim_{R_{\mathrm{wp}}} u_0$ (where $w_{u_0} = 1$). Then $h(e) := d(u_e, u_0) : \mathbb{N} \to \mathbf{2}$ satisfies $h(e) = 1 \leftrightarrow K(e)$. By $\mathsf{CT}_0$, $h$ is computable, so we can construct a Turing machine index $e_* : \mathbb{N}$ that on input $e$ computes $h(e)$, halts if $h(e) = 0$, and diverges if $h(e) = 1$. Then $K(e_*) \leftrightarrow (h(e_*) = 0)$, contradicting $h(e_*) = 1 \leftrightarrow K(e_*)$ by case analysis on $h(e_*) : \mathbf{2}$. Thus $\neg \mathsf{isDecEq}(Q_R)$ holds in $\mathbf{cAsm}$. $\blacksquare$

*Remark (Comparison with Bounded-Length Universal Chains).* Conditional on $\mathbb{Z}$ being Diophantine in $\mathbb{Q}$, the variety $Y'/\mathbb{Q}$ of `UniversalManinREquivalence/UniversalRChains.md` (Theorem, item 1) realizes a universal c.e. equivalence relation on marked rational points $P_i \in j(A)(\mathbb{Q})$ with uniform shortest $R$-chain length $4$. Replacing $\mathrm{Chain}_R(u, v, w)$ by the decidable predicate coding a degree-$4$ rational coarse stable map in $M_{a_u, a_v}(\mathbb{Q})$ yields a set-quotient $Q_{R'}$ satisfying the exact same statements (1)–(3): bounding the geometric chain length to $4$ does not bound the rational height of the witness $w \in W_D(\mathbb{Q})$, so $Q_{R'}$ remains an h-set whose decidable equality and quotient splitting are independent of Book HoTT + Univalence.

### Why New
Hedberg's theorem shows that decidable equality implies $0$-truncation ($\mathsf{isDecEq}(A) \to \mathsf{isSet}(A)$). Theorem 2 uses the universal Manin $R$-quotient $Q_R$ to exhibit a canonical algebraic-geometric h-set for which the converse of Hedberg's theorem, the splitting of a countable surjection $q_R : \mathbb{N} \twoheadrightarrow Q_R$ (a weak form of countable Choice), and embeddability into $\mathbb{N}$ are all mutually equivalent in pure Book HoTT and simultaneously independent of Book HoTT + Univalence.

### Weakest Step
The refutation in $\mathbf{cAsm}$ invokes the soundness of Book HoTT + $\mathsf{UA}$ + $\mathsf{CT}_0$ in cubical assemblies (Swan–Uemura 2022) together with the Higman–Nies–Sorbi universality of the word problem of $G$. Every internal implication in (1)–(2) and the internal refutation $\mathsf{CT}_0 \to \neg \mathsf{isDecEq}(Q_R)$ are completely self-contained.

---

## Theorem 3: Univalent Classification of the Universal Manin Incidence Family $\Phi_L$, Constructive Split Support, and Exact Calibration of $\Sigma^0_1$-$\mathsf{LEM}$ and $\mathsf{WLPO}$

### Setup
Let $L \subset Y^N \times E^2$ be the fixed smooth proper family over $E^2$ and $a^N \in Y^N(\mathbb{Q})$ the rational anchor constructed in `EightManinClassTheorems/EightManinClassTheorems.md` (§1), satisfying over every $K/\mathbb{Q}$ and for all $e, n \in \mathbb{N}$:
$$L_{eP, nP}(K) \cap [a^N]_{R, Y^N(K)} \neq \varnothing \;\Longleftrightarrow\; n \in W_e,$$
with every positive instance witnessed over $\mathbb{Q}$. Here $W_e = \{n \in \mathbb{N} : \exists t\, T(e, n, t)\}$ is the standard Kleene enumeration of all c.e. subsets of $\mathbb{N}$.

Inside Book HoTT, let $\mathrm{Inc}_L : \mathbb{N} \times \mathbb{N} \times \mathbb{N} \to \mathsf{Prop}_{\mathcal{U}_0}$ be the decidable predicate asserting that $w : \mathbb{N}$ encodes an integer solution $(m_1, \dots, m_d) \in \mathbb{Z}^d$ of the fixed Diophantine gate system defining $L_{eP, nP}(\mathbb{Q})$ together with the explicit coordinatewise $T$-chains in $Z^N(\mathbb{Q})$ connecting $a^N$ to the resulting rational point of $L_{eP, nP}(\mathbb{Q})$. Define the **Manin incidence witness type**, the **Manin incidence proposition**, and the **universal Manin incidence family**:
$$\mathrm{Wit}_L(e, n) := \sum_{w : \mathbb{N}} \mathrm{Inc}_L(e, n, w) : \mathcal{U}_0, \qquad P_L(e, n) := \|\mathrm{Wit}_L(e, n)\|_{-1} : \mathsf{Prop}_{\mathcal{U}_0},$$
$$\Phi_L : \mathbb{N} \to (\mathbb{N} \to \mathsf{Prop}_{\mathcal{U}_0}), \qquad \Phi_L(e) := \lambda n.\, P_L(e, n).$$
Define the type of **computably enumerable ($\Sigma^0_1$) propositions** and the type of **$\Sigma^0_1$-subtypes of $\mathbb{N}$**:
$$\mathsf{Prop}_{\Sigma^0_1} := \sum_{Q : \mathsf{Prop}_{\mathcal{U}_0}} \left\| \sum_{e, n : \mathbb{N}} \Bigl( Q =_{\mathsf{Prop}_{\mathcal{U}_0}} \bigl\|\sum_{t : \mathbb{N}} T(e, n, t)\bigr\|_{-1} \Bigr) \right\|_{-1},$$
$$\mathcal{P}_{\Sigma^0_1}(\mathbb{N}) := \sum_{S : \mathbb{N} \to \mathsf{Prop}_{\mathcal{U}_0}} \left\| \sum_{e : \mathbb{N}} \Bigl( S =_{\mathbb{N} \to \mathsf{Prop}_{\mathcal{U}_0}} \lambda n.\, \bigl\|\sum_{t : \mathbb{N}} T(e, n, t)\bigr\|_{-1} \Bigr) \right\|_{-1}.$$

### Statement
In pure Book HoTT + Univalence (without Choice, $\mathsf{LEM}$, or Markov's Principle):
1. **(Constructive Witness Extraction / Split Support):** For all $e, n : \mathbb{N}$, the witness type $\mathrm{Wit}_L(e, n)$ admits **split support**: there is an explicit constructive section
   $$\mathrm{extract}_{e, n} : P_L(e, n) \longrightarrow \mathrm{Wit}_L(e, n)$$
   of $|-|_{-1}$. Thus, from the mere truncated truth of $L_{eP, nP}(\mathbb{Q}) \cap [a^N]_{R, Y^N(\mathbb{Q})} \neq \varnothing$, pure HoTT constructively extracts a concrete rational point $y \in L_{eP, nP}(\mathbb{Q})$ and an explicit rational $R$-chain from $a^N$ to $y$.
2. **(Univalent Classification of $\Sigma^0_1$-Subtypes):** The geometric family $\Phi_L$ is path-equal in $\mathbb{N} \to (\mathbb{N} \to \mathsf{Prop}_{\mathcal{U}_0})$ to the Kleene universal enumeration $\lambda e.\, \lambda n.\, \|\sum_t T(e, n, t)\|_{-1}$, and its image $\mathrm{Im}(\Phi_L) := \sum_{S : \mathbb{N} \to \mathsf{Prop}_{\mathcal{U}_0}} \|\sum_{e : \mathbb{N}} \Phi_L(e) = S\|_{-1}$ is equivalent to $\mathcal{P}_{\Sigma^0_1}(\mathbb{N})$.
3. **(Exact Calibration with $\Sigma^0_1$-$\mathsf{LEM}$ and Refutation of $\mathsf{WLPO}$ in Realizability HoTT):** Let
   $$\mathsf{Dec}(P_L) := \prod_{e, n : \mathbb{N}} \bigl(P_L(e, n) + \neg P_L(e, n)\bigr), \qquad \mathsf{WDec}(P_L) := \prod_{e, n : \mathbb{N}} \bigl(\neg P_L(e, n) + \neg\neg P_L(e, n)\bigr).$$
   Then in pure Book HoTT + Univalence:
   - $\mathsf{Dec}(P_L)$ is logically equivalent to $\Sigma^0_1\text{-}\mathsf{LEM} := \prod_{(Q, -) : \mathsf{Prop}_{\Sigma^0_1}} (Q + \neg Q)$;
   - $\mathsf{LPO} \implies \mathsf{Dec}(P_L) \implies \mathsf{WDec}(P_L)$ and $\mathsf{WLPO} \implies \mathsf{WDec}(P_L)$, where $\mathsf{LPO}$ and $\mathsf{WLPO}$ are the Limited and Weak Limited Principles of Omniscience.
   - All of $\mathsf{LPO}, \mathsf{WLPO}, \mathsf{Dec}(P_L), \mathsf{WDec}(P_L)$ are **true** in $\mathbf{sSet}$, whereas even the weakest principle $\mathsf{WDec}(P_L)$ (and hence $\mathsf{WLPO}$, $\mathsf{Dec}(P_L)$, $\Sigma^0_1\text{-}\mathsf{LEM}$, and $\mathsf{LPO}$) is **provably false (refutable)** in $\mathbf{cAsm}$ (without requiring Markov's Principle).

### Sources Combined
- `EightManinClassTheorems/EightManinClassTheorems.md` (§1: *A smooth proper family whose Manin incidences enumerate every c.e. set*).
- Univalent Foundations Program, *Homotopy Type Theory* (2013), §3.3 (mere propositions), §3.7 (propositional truncation), §3.10 (univalence on $\mathsf{Prop}$).
- Kraus–Escardó–Coquand–Altenkirch (2017) for split support of decidable predicates on $\mathbb{N}$.
- Larchey-Wendling–Forster, *Hilbert's Tenth Problem in Coq*, FSCD 2019 (constructive validity of the DPRM representation in intensional type theory).
- Kapulkin–Lumsdaine–Voevodsky (2021) for $\mathbf{sSet}$; Swan–Uemura (2022) for $\mathbf{cAsm}$ and $\mathsf{CT}_0$.

### Proof
**(1) Constructive Witness Extraction.** Fix $e, n : \mathbb{N}$. The predicate $\mathrm{Inc}_L(e, n, -) : \mathbb{N} \to \mathsf{Prop}_{\mathcal{U}_0}$ is decidable, so the Minimal-Witness Lemma immediately produces an explicit section
$$\mathrm{extract}_{e, n} := \mathrm{split}_{\mathrm{Inc}_L(e, n, -)} : P_L(e, n) = \left\|\sum_{w : \mathbb{N}} \mathrm{Inc}_L(e, n, w)\right\|_{-1} \longrightarrow \sum_{w : \mathbb{N}} \mathrm{Inc}_L(e, n, w) = \mathrm{Wit}_L(e, n).$$
Decoding the witness $w$ yields an explicit rational point $y \in L_{eP, nP}(\mathbb{Q})$ and a finite rational $R$-chain in $Z^N(\mathbb{Q}) \subset Y^N(\mathbb{Q})$ from $a^N$ to $y$.

**(2) Univalent Classification.** By the constructive DPRM theorem (giving an explicit Diophantine polynomial representing Kleene's $T$-predicate) and the algebraic slot verification of `EightManinClassTheorems/EightManinClassTheorems.md` (§1, which uses only integer arithmetic, Lagrange's four-square theorem, and the infinite order of $P$), we have for all $e, n : \mathbb{N}$ a constructive logical equivalence
$$P_L(e, n) \;\longleftrightarrow\; \left\| \sum_{t : \mathbb{N}} T(e, n, t) \right\|_{-1}.$$
By Univalence on $\mathsf{Prop}_{\mathcal{U}_0}$ ($\mathsf{PropExt}$), this lifts to a path $p_{e, n} : P_L(e, n) =_{\mathsf{Prop}_{\mathcal{U}_0}} \|\sum_t T(e, n, t)\|_{-1}$ for all $e, n : \mathbb{N}$. Applying function extensionality twice yields an identity
$$\Phi_L =_{\mathbb{N} \to (\mathbb{N} \to \mathsf{Prop}_{\mathcal{U}_0})} \lambda e.\, \lambda n.\, \left\|\sum_{t : \mathbb{N}} T(e, n, t)\right\|_{-1}.$$
Transporting along this identity immediately gives an equivalence $\mathrm{Im}(\Phi_L) \simeq \mathcal{P}_{\Sigma^0_1}(\mathbb{N})$.

**(3) Calibration with $\Sigma^0_1$-$\mathsf{LEM}$ and Refutation of $\mathsf{WDec}(P_L)$ in $\mathbf{cAsm}$.**
- **$\mathsf{Dec}(P_L) \iff \Sigma^0_1\text{-}\mathsf{LEM}$:** Assume $\mathsf{Dec}(P_L)$ and let $(Q, h) : \mathsf{Prop}_{\Sigma^0_1}$. By (2), $h$ transports to a witness of $\|\sum_{e, n : \mathbb{N}} (Q =_{\mathsf{Prop}} P_L(e, n))\|_{-1}$. Because $Q$ and $\neg Q$ are disjoint mere propositions, $Q + \neg Q$ is itself a mere proposition (HoTT Book, Lemma 3.3.3). By propositional truncation recursion, we may assume given $e, n : \mathbb{N}$ and $q : Q =_{\mathsf{Prop}} P_L(e, n)$; transporting the witness of $P_L(e, n) + \neg P_L(e, n)$ along $q^{-1}$ gives $Q + \neg Q$. Conversely, given $\Sigma^0_1\text{-}\mathsf{LEM}$, every $P_L(e, n)$ lies in $\mathsf{Prop}_{\Sigma^0_1}$ via $p_{e, n}$, so $P_L(e, n) + \neg P_L(e, n)$ follows immediately.
- **Implications from $\mathsf{LPO}$ and $\mathsf{WLPO}$:** For each $e, n : \mathbb{N}$, define the binary sequence $\alpha_{e, n} : \mathbb{N} \to \mathbf{2}$ by $\alpha_{e, n}(w) = 1 \leftrightarrow \mathrm{Inc}_L(e, n, w)$. Then $\left\|\sum_w \alpha_{e, n}(w) = 1\right\|_{-1} \leftrightarrow P_L(e, n)$ and $\left(\prod_w \alpha_{e, n}(w) = 0\right) \leftrightarrow \neg P_L(e, n)$. Applying $\mathsf{LPO}$ to $\alpha_{e, n}$ directly gives $\mathsf{Dec}(P_L)$; applying $\mathsf{WLPO}$ (in the form $\prod_{\alpha : \mathbb{N} \to \mathbf{2}} (\prod_k \alpha(k) = 0) + \neg(\prod_k \alpha(k) = 0)$) directly gives $\mathsf{WDec}(P_L)$ (since $\neg(\prod_w \alpha_{e, n}(w) = 0) \leftrightarrow \neg\neg P_L(e, n)$). Trivially $\mathsf{Dec}(P_L) \implies \mathsf{WDec}(P_L)$ since $P_L(e, n) \to \neg\neg P_L(e, n)$.
- **Truth in $\mathbf{sSet}$ and Refutation in $\mathbf{cAsm}$:** In $\mathbf{sSet}$, $\mathsf{LEM}$ implies $\mathsf{LPO}$ and hence all weaker principles. Now work in Book HoTT + $\mathsf{UA}$ + $\mathsf{CT}_0$ (which holds in $\mathbf{cAsm}$) and suppose $\mathsf{WDec}(P_L)$ holds. Evaluating $\mathsf{WDec}(P_L)$ on the diagonal $(e, e)$ yields a function $g : \mathbb{N} \to \mathbf{2}$ such that for every $e : \mathbb{N}$,
  $$g(e) = 0 \implies \neg P_L(e, e), \qquad g(e) = 1 \implies \neg\neg P_L(e, e).$$
  By $\mathsf{CT}_0$, $g$ is computed by some total Turing machine $c$. Construct the Turing machine $e_0 : \mathbb{N}$ that on input $e$ simulates $c(e)$ and halts if and only if $c(e) = 0$. Since $c$ is total, $\|\sum_t T(e_0, e, t)\|_{-1} \leftrightarrow (g(e) = 0)$ holds constructively for all $e : \mathbb{N}$. Combining with (2) gives
  $$P_L(e_0, e) \;\longleftrightarrow\; (g(e) = 0) \qquad (\forall e : \mathbb{N}).$$
  Evaluate at $e = e_0$ and split on $g(e_0) : \mathbf{2}$:
  - If $g(e_0) = 0$, then $P_L(e_0, e_0)$ holds by the displayed equivalence, while $\neg P_L(e_0, e_0)$ holds by definition of $g$, yielding $\mathbf{0}$.
  - If $g(e_0) = 1$, then $\neg\neg P_L(e_0, e_0)$ holds by definition of $g$. On the other hand, if $P_L(e_0, e_0)$ held, then $g(e_0) = 0$, contradicting $g(e_0) = 1$; thus $\neg P_L(e_0, e_0)$ holds, contradicting $\neg\neg P_L(e_0, e_0)$ and yielding $\mathbf{0}$.

  Therefore $\neg \mathsf{WDec}(P_L)$ is provable in Book HoTT + $\mathsf{UA}$ + $\mathsf{CT}_0$, refuting $\mathsf{WDec}(P_L)$, $\mathsf{Dec}(P_L)$, $\Sigma^0_1\text{-}\mathsf{LEM}$, $\mathsf{WLPO}$, and $\mathsf{LPO}$ in $\mathbf{cAsm}$. $\blacksquare$

### Why New
Theorem 3 uncovers a sharp constructive dichotomy in Homotopy Type Theory for the universal Manin incidence family $L \subset Y^N \times E^2$: *witness extraction* from a single Manin incidence proposition ($P_L(e, n) \to \mathrm{Wit}_L(e, n)$) is **constructively provable** in pure Book HoTT (even without Choice or Markov's Principle), whereas *deciding* the incidence—or even deciding its double negation ($\mathsf{WDec}(P_L)$)—is **constructively refutable** in realizability HoTT ($\mathbf{cAsm}$) and calibrates $\Sigma^0_1\text{-}\mathsf{LEM}$ via Univalence on $\mathsf{Prop}_{\mathcal{U}_0}$.

### Weakest Step
Part (2) depends on the internal constructive validity of the DPRM representation of Kleene's $T$-predicate (which is provable in Heyting Arithmetic and formalized in intensional Martin-Löf Type Theory by Larchey-Wendling–Forster 2019) combined with the explicit algebraic slot equivalence of `EightManinClassTheorems/EightManinClassTheorems.md` (§1).

---

## Candidates Examined and Killed

| Candidate Theorem / Idea | Reason Examined | Why Killed / Fatal Barrier |
|---|---|---|
| **1. Equivalence of $\mathsf{Dec}(P_L)$ with full $\mathsf{LPO}$ in pure Book HoTT** | Natural attempt to lift $\Sigma^0_1$-completeness of $P_L$ to full $\mathsf{LPO}$. | **False without $\mathsf{CT}_0$.** $\mathsf{LPO}$ quantifies over *arbitrary* sequences $\alpha : \mathbb{N} \to \mathbf{2}$, not just computable ones. In a relative realizability model over an oracle $X \ge_T \emptyset'$, $\mathsf{Dec}(P_L)$ holds while $\mathsf{LPO}$ fails for $X'$-sequences. Sharpened to the exact equivalence $\mathsf{Dec}(P_L) \iff \Sigma^0_1\text{-}\mathsf{LEM}$ in Theorem 3(3). |
| **2. Bounded chain length $4$ on $Y'$ (`UniversalRChains.md`) makes $\mathcal{R}_{Y'}$ $0$-truncated or makes $Q_{R'}$ have decidable equality** | Tempting geometric conjecture that uniform chain-length bound $4$ simplifies the homotopy type or decidability. | **False on both counts.** Distinct witnesses $w_1 \neq w_2 \in W_D(\mathbb{Q})$ over the same pair $(a_i, a_j)$ produce non-trivial reduced $4$-step loops in $\Omega(\mathcal{R}_{Y'}, \mathrm{pt}(a_i))$, so $\mathcal{R}_{Y'}$ is still a non-$0$-truncated $1$-type. Moreover, bounding chain length to $4$ does not bound the rational height of $w \in W_D(\mathbb{Q})$, so $Q_{R'}$ still has undecidable equality in $\mathbf{cAsm}$. |
| **3. $\mathrm{Wit}_L(e, n) \simeq P_L(e, n)$ (the witness type is a mere proposition)** | Tempting overstatement of the split-support phenomenon for $\mathrm{Wit}_L(e, n)$. | **False.** Whenever $n \in W_e$, $\mathrm{Wit}_L(e, n)$ has infinitely many distinct witnesses (e.g., distinct four-square decompositions or padded $R$-chains), so $\mathrm{Wit}_L(e, n)$ is a non-subsingleton h-set. Only *split support* (a section $P_L(e, n) \to \mathrm{Wit}_L(e, n)$ of $|-|_{-1}$) holds constructively (Theorem 3(1)). |
| **4. Defining $\mathcal{R}_Y$ on all of $Y(\mathbb{Q})$ with a path constructor for every morphism $f : \mathbb{P}^1_{\mathbb{Q}} \to Y_{\mathbb{Q}}$** | Most naive "intrinsic" HIT for Manin $R$-equivalence. | **Blocked / non-minimal.** Without $2$-cells for $\mathrm{PGL}_2(\mathbb{Q})$-reparametrizations and compositions, the HIT acquires massive spurious free loops; with $2$-cells, it becomes a general $2$-complex whose $\pi_1$ word problem is uncomputable and resists direct encode–decode classification. Restricting to the canonical minimal edge graph $\Gamma$ of $Z$ (which exhausts all nonconstant rational curves through vertices) makes the encode–decode classification exact (Theorem 1). |
| **5. Computing $\pi_1(\mathcal{R}_Y, \mathrm{pt}(b))$ via a spanning tree of $\Gamma$ and Seifert–van Kampen** | Classical algebraic-topology proof that $\pi_1$ of a graph is free. | **Constructively blocked.** Constructing a spanning tree of the connected component of $b$ in $\Gamma$ requires deciding membership in that component, which is the undecidable word problem of $G$ (constructively impossible in $\mathbf{cAsm}$). Our direct encode–decode proof via $\mathrm{RedWalk}(x_0, y)$ in Theorem 1 bypasses spanning trees entirely and requires only decidable equality on $E_\Gamma$. |
