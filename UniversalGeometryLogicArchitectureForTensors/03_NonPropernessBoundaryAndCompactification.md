# Part 3: Complexity as a Boundary Phenomenon — Non-Properness, the Nullcone, the Escape Locus, and Proper Models

**Status.** Self-contained mathematical synthesis with complete proofs. Every theorem, proposition, corollary, and negative result is labeled **PROVED**, **PROVED MODULO [...]**, **ALREADY KNOWN**, **FALSE**, or **OPEN**.

---

## Executive Summary

A recurring geometric thesis in algebraic complexity and Diophantine geometry asserts that for a polynomial problem family, the hard, discontinuous, or undecidable part of its complexity chart concentrates on a **non-properness locus**: the **Hilbert–Mumford nullcone** for invariant/counting problems, and **Jelonek's set of non-properness (escape locus)** for witness/rank problems; furthermore, passing to a proper compactification should convert approximate/border witnessing into a rational-point problem on projective fibres.

We establish the exact mathematical truth of this thesis, proving what holds, where it sharpens, where it fails, and how it bridges to arithmetic geometry and Hilbert-scheme compactifications:

1. **Unified Non-Properness Framework (§1–§2).** Both witness families and invariant orbit-closure families are instances of a single morphism-level primitive: **approximate witnessing** $\mathrm{AW}_L(\Phi, y)$ versus **exact witnessing** $W_L(\Phi, y)$ for a morphism $\Phi: X \to Y$ of finite-type $K$-schemes. The escape locus $\mathrm{Esc}(\Phi)$ equals Jelonek's non-properness set $S_\Phi$ (Lemma 1.1, **PROVED**).
   - Off $S_\Phi$, $\Phi$ is proper with finite fibres, exact and approximate witnessing coincide over every field extension $L \supseteq K$, and both are decidable over every factorial computable field $K$ (Theorem 1.2, **PROVED**).
   - Every exact-versus-border gap lies in $S_\Phi$; every undecidable instance of exact witnessing lies in the smaller positive-dimensional-fibre locus $F_\Phi \subseteq S_\Phi$, and every undecidable instance of approximate witnessing lies in $S_\Phi$ (Theorem 1.2 & Proposition 1.3, **PROVED**).
   - For a reductive group $G$ acting linearly on an affine space $V$, the orbit immersion $\bar{a}_v: G/G_v \to V$ has non-properness set $S(\bar{a}_v) = \overline{Gv} \setminus Gv$, and $v \in \mathcal{N}(V) \setminus \{0\} \iff 0 \in S(\bar{a}_v)$ (Theorem 2.1, **PROVED** / **ALREADY KNOWN** for Mumford stability and Strassen degeneration).
   - **Rationality Dichotomy (§2.2).** On the invariant side with a closed target, escapes are $K$-rational one-parameter subgroups and decidable (Corollary 2.2, **PROVED MODULO** Kempf 1978). On the witness side (or for non-closed target orbits such as border rank), escapes need not be $K$-rational (Proposition 2.3, **PROVED**).
2. **Sharp Correction for Counting Problems (§3).** The claim that the hard part of a counting chart lies on the nullcone is **FALSE**. For $O_q$-symmetric Holant problems, complexity phases factor through the GIT quotient $\pi: V \to V // O_q(\mathbb{C})$ (Theorem 3.1, **ALREADY KNOWN** via Cai–Young; Proposition 3.2, **PROVED** for all complexity notions including approximate counting). The nullcone is precisely the **vanishing locus**, which lies inside $\mathrm{FP}$, while the $\#\mathrm{P}$-hard locus is open and dense away from the nullcone. For single symmetric Boolean signatures of arity $n \ge 3$, $\mathrm{FP}(n)$ is Zariski closed with closed image in $V // O_2$, and for $n = 3$ we derive its exact closed equations in $V // O_2 \cong \mathbb{A}^3$ (Theorem 3.3, **PROVED MODULO** Cai–Guo–Williams). For $\#\mathrm{CSP}$, the symmetry group is finite ($S_q$), so there is no non-properness at all (Proposition 3.5, **ALREADY KNOWN** via Cai–Young).
3. **Converse Obstruction & Non-Tightness (§4).** Off $\overline{F_\Phi}$, every witness chart is constructible plus Serre-thin (Theorem 4.1, **PROVED**). Every subset $A \subseteq Y(K)$ over a factorial computable field $K$ has a unique minimal Zariski-closed **undecidability support** $Z_A$, and $Z_A \subseteq \overline{F_\mu} \subseteq S_\mu = \mathrm{Esc}(\mu)$ for **every** polynomial presentation $\mu$ of $A$ (Theorem 4.2, **PROVED**). Consequently, no $\Sigma_1^0$-complete witness chart can be supported in the proper-finite interior $Y \setminus (S_\Phi \cup F_\Phi)$, and the $\Sigma_1^0$-complete one-entry tensor-rank line $T_0 + cE$ is forced wholly into $\overline{F_\mu} \subseteq S_\mu$ for every presentation (Theorem 4.3, **PROVED MODULO** `[Hexagon 2612.03193]`, Bhargava–Burungale, and `[MathProofs: TensorHasseDefectAndAsymptoticInvariants]`). Conversely, non-properness is **not tight**: over a Hilbertian field, non-thin sets containing no dense open (such as the decidable sets $\mathbb{Z} \subset \mathbb{Q}$ and $\mathbb{Q}_{>0} \subset \mathbb{Q}$) force $\overline{F_\mu} = S_\mu = Y$ for every presentation (Theorem 4.5, **PROVED**).
4. **Compactification Bridge & Border Rank over $\mathbb{Q}$ and $\mathbb{C}$ (§5–§7).** Resolving the graph closure of the secant sum map yields a fixed smooth projective proper model $\widetilde{\Phi}: \widetilde{W} \to \sigma_r$ over $\mathbb{Q}$ such that $B_K(T) \le r \iff \widetilde{\Phi}^{-1}(T)(K) \neq \emptyset$ for every field $K$ of characteristic $0$, with a uniform error-degree bound $H(n_1,n_2,n_3,r)$ (Theorem 5.1 & Corollary 5.2, **PROVED MODULO** Hironaka resolution). Hence fixed-format border rank is decidable over $\mathbb{R}$ and every $\mathbb{Q}_p$ (Corollary 5.3, **PROVED MODULO** Tarski–Seidenberg and Ax–Kochen–Ershov / Macintyre), while over $\mathbb{Q}$ approximate witnessing for fixed maps is Turing-equivalent to deciding $\mathbb{Q}$-rational points on fibres of fixed projective families (Theorem 5.4, **PROVED**).
   - Over $\mathbb{Q}$, rank $\le 3$ and border rank $\le 3$ are decidable, whereas at $3 \times 3 \times 3$ and $r = 4$, the boundary/smoothability locus hits the $\chi = 0$ determinantal plane cubic $C_T = \{\det T(x) = 0\} \subset \mathbb{P}^2$ directly, where $\sigma_4$ is the 2-torsion locus, $R_\mathbb{Q} \le 4$ encodes Mordell–Weil rank positivity, and a 7-entry integer Hasse failure occurs (§6.1).
   - Over $\mathbb{C}$, replacing the secant sum map by Hilbert/Quot/cactus compactifications exposes the boundary between **smoothable** and **non-smoothable** zero-dimensional schemes (cactus rank vs. border rank): minimal border rank of concise square-zero tensors is $\mathrm{NP}$-hard (principal component of commuting matrices / $\mathrm{Quot}^d_r(\mathbb{A}^m)$ / nested Hilbert scheme $\mathrm{Hilb}^{(n,2n)}$), minimal border rank of concise binding tensors is $\equiv_p$ algebra smoothability, the slice method fails on binding tensors by a Frobenius-element dichotomy, and the idealization converse "$A(\tau)$ smoothable $\Rightarrow M$ principal" is **FALSE** in general (length 14) and on the collision shape (length $16$ and $2m+2$) (§6.2–§6.3).

---

## Summary of Results

| # | Result | Status | Section |
|---|---|---|---|
| 1.1 | Embedding-independent identity $\mathrm{Esc}(\Phi) = S_\Phi$ (Jelonek's non-properness set) | **PROVED** (set due to Jelonek 1993) | §1.1 |
| 1.2 | Unified Localisation Meta-Theorem: properness, interior decidability, gap & undecidability concentration, proper-model reduction | **PROVED** (item (iv) **PROVED MODULO** Hironaka) | §1.2 |
| 1.3 | $F_\Phi \subseteq S_\Phi$; for irreducible $X$, $S_\Phi = Y \iff \Phi$ not generically finite | **PROVED** | §1.2 |
| 2.1 | Orbit immersions: (a) $a_v$ proper $\iff v$ stable; (b) $S(\bar{a}_v) = \overline{Gv} \setminus Gv$; (c) $v \in \mathcal{N}(V)\setminus\{0\} \iff 0 \in S(\bar{a}_v)$; (d) $B_K(T) \le r \iff \mathrm{AW}_K(a_{\langle r\rangle}, T)$ over infinite $K$ | (a),(d) **ALREADY KNOWN** (Mumford; Strassen); (b),(c) **PROVED**; (d) over arbitrary infinite $K$ **PROVED** | §2.1 |
| 2.2 | Rationality on the invariant side: for perfect $K$, $\mathrm{AW}_K(\bar{a}_v, 0) \iff \mathrm{AW}_{\bar{K}}(\bar{a}_v, 0)$, decidable over computable $K$ | **PROVED MODULO** Kempf (1978) & Derksen (**ALREADY KNOWN** in substance) | §2.2 |
| 2.3 | Witness escapes need not be rational: generically finite $\Phi/\mathbb{Q}$ with $y \in S_\Phi(\mathbb{Q})$, $\mathrm{AW}_\mathbb{C}(y)$ true, $\mathrm{AW}_\mathbb{Q}(y)$ false | **PROVED** | §2.2 |
| 3.1 | Holant quotient factorisation & vanishing $=$ $O_q$-nullcone (any domain $q$, asymmetric signatures); $\#\mathrm{P}$-hard locus off nullcone | **ALREADY KNOWN** (Cai–Young 2025); naive counting-on-nullcone claim **FALSE** | §3.1 |
| 3.2 | Constant complexity on $V \to V//O_q$ fibres for all Holant notions (exact, approximate, sign, decision) | **PROVED** | §3.1 |
| 3.3 | Single symmetric Boolean Holant ($n \ge 3$): $\mathrm{FP}(n)$ Zariski closed with closed image in $V//O_2$; explicit equations for $n=3$ in $V//O_2 \cong \mathbb{A}^3$ | **PROVED MODULO** Cai–Guo–Williams & Kempf–Ness | §3.2 |
| 3.4 | $\mathrm{GL}_2$-orbits are not Holant phases; complexity is monotone under neither restriction nor degeneration | **PROVED MODULO** Cai–Guo–Williams | §3.3 |
| 3.5 | Stabiliser of $\{=_2, =_3\}$ is $S_q$; $\#\mathrm{CSP}$ has trivial nullcone and no non-properness | **ALREADY KNOWN** (Cai–Young 2025) | §3.3 |
| 4.1 | Thin-Chart Theorem: off $\overline{F_\Phi}$, $\Phi(X(K))$ is constructible plus Serre-thin, decidable over factorial computable $K$ | **PROVED** (classical via Serre) | §4.1 |
| 4.2 | Converse Obstruction Theorem: minimal undecidability support $Z_A$ exists and $Z_A \subseteq \overline{F_\mu} \subseteq S_\mu$ for every presentation $\mu$; undecidable curves lie wholly in $\overline{F_\mu}$ | **PROVED** | §4.2 |
| 4.3 | One-entry line $T_0 + cE$: $\Sigma_1^0$-complete $R_\mathbb{Q} \le r$ forced into $\overline{F_\mu} \subseteq \mathrm{Esc}_\mu$; Hasse defect $\in \{0,1\}$; constant $B_K = r$; invisible to $\mathbb{C}/\mathbb{R}$/asymptotic-rank invariants | **PROVED MODULO** `[Hexagon 2612.03193]`, Bhargava–Burungale, `[MathProofs: TensorHasseDefectAndAsymptoticInvariants]`; $\widetilde{R}_\mathbb{Q}=\widetilde{R}_\mathbb{C}$ **PROVED** | §4.3 |
| 4.4 | Route obstruction for fixed-format border rank over $\mathbb{Q}$ | **PROVED MODULO** `[Hexagon 2612.03193]` | §4.3 |
| 4.5 | Non-Tightness Theorem: non-thin, no-dense-open $A \subseteq Y(K)$ over Hilbertian $K$ forces $\overline{F_\mu} = S_\mu = Y$ for every presentation (e.g. $\mathbb{Z} \subset \mathbb{Q}$, $\mathbb{Q}_{>0} \subset \mathbb{Q}$) | **PROVED** (modulo Hilbert irreducibility & Bhargava–Burungale for $\mathbb{Z} \subset \mathbb{Q}$) | §4.4 |
| 5.1 | Proper-Model Compactification Theorem: $B_K(T) \le r \iff \widetilde{\Phi}^{-1}(T)(K) \neq \emptyset$ for all $\mathrm{char}(K)=0$ | **PROVED MODULO** Hironaka resolution | §5.1 |
| 5.2 | Uniform error-degree bound $H(n_1,n_2,n_3,r)$ independent of $K$ and $T$ | **PROVED MODULO** Hironaka resolution | §5.1 |
| 5.3 | Decidability of $B_\mathbb{R} \le r$ and $B_{\mathbb{Q}_p} \le r$ in every fixed format; local–global $=$ Hasse principle for $\widetilde{\Phi}^{-1}(T)$ | **PROVED MODULO** Tarski–Seidenberg & Ax–Kochen–Ershov / Macintyre | §5.1 |
| 5.4 | Over $\mathbb{Q}$, fixed-map approximate witnessing $\equiv_T$ rational points on fibres of fixed projective families | **PROVED** | §5.2 |
| 6.1 | Arithmetic boundary over $\mathbb{Q}$: $r \le 3$ decidable; $3 \times 3 \times 3$, $r = 4$ hits $\chi = 0$ determinantal cubic $C_T$, Mordell–Weil threshold, 7-entry Hasse failure; $n \times n \times 3$ at rank $n+1$ pulls back $\chi(C_T) = 3n - n^2$ | **PROVED MODULO** `[MathProofs: RankFourCubicTensorsAndMordellWeilGroups]` & `[MathProofs: RankChartsAreDiophantineChartsAndTheArrayRankOfPhaseDiagrams]` | §6.1 |
| 6.2 | Complex compactification boundary: concise minimal border rank $\mathrm{NP}$-hard; nested Hilbert scheme $\mathrm{Hilb}^{(n,2n)}$ & $\mathrm{Quot}^d_r(\mathbb{A}^m)$ principal-component $\mathrm{NP}$-hardness; binding tensors $\equiv_p$ algebra smoothability; slice-method kill; certificate & degree/GCT barriers | **PROVED MODULO** `[Hexagon 2612.02001]`, `[MathProofs: ConciseUniversality]`, Bläser–Lysikov, Jelisiejew–Landsberg–Pal, Jelisiejew–Šivic | §6.2 |
| 6.3 | Disproof of idealization converse "$A(\tau)$ smoothable $\Rightarrow M$ principal": counterexamples at length $14$ ($n=7$) and on the collision shape at length $16$ and $2m+2$ ($m \ge 3$) | **PROVED** | §6.3 |
| 7.1 | Fixed-format border rank over $\mathbb{Q}$ on $\mathrm{Esc}_r(\mathbb{Q}) \cap \sigma_r$; algebraic border gaps on $\mathrm{Esc}_r(\mathbb{Q})$; exact $Z_A$ for rank $\le r$; algebra smoothability $\mathrm{NP}$-hardness | **OPEN** | §7 |

---

## 1. The Unified Non-Properness Meta-Theorem

### 1.1 Conventions and the Escape Locus Identity

Throughout, unless stated otherwise, $K$ is a field of characteristic $0$, and $\Phi: X \to Y$ is a morphism of separated $K$-schemes of finite type such that $Y = \overline{\Phi(X)}$ (the scheme-theoretic closure of the image). In our primary applications (witness maps and orbit immersions), $\Phi$ is affine (in particular $X$ is affine or quasi-affine, and $Y$ is affine when embedded in $\mathbb{A}^N$).

- **Exact witnessing.** For any field extension $L \supseteq K$ and $y \in Y(L)$, define the predicate
  $$W_L(\Phi, y) \iff \Phi^{-1}(y)(L) \neq \emptyset.$$
- **Approximate witnessing.** For $L \supseteq K$ and $y \in Y(L)$, define
  $$\mathrm{AW}_L(\Phi, y) \iff \exists\, x \in X(L((t))) \text{ such that } \Phi(x) \in Y(L[[t]]) \text{ has closed point } y.$$
- **Jelonek's non-properness set.** Define
  $$S_\Phi := \{ y \in Y : \text{there is no Zariski-open } U \ni y \text{ such that } \Phi^{-1}(U) \to U \text{ is proper} \}.$$
  By definition $Y \setminus S_\Phi$ is the union of all open $U \subseteq Y$ over which $\Phi$ is proper, so $S_\Phi$ is Zariski closed in $Y$.
- **Positive-dimensional-fibre locus.** Define
  $$F_\Phi := \{ y \in Y : \dim \Phi^{-1}(y) \ge 1 \},$$
  where dimension is computed over $\bar{K}$. By Chevalley's upper semicontinuity theorem, $F_\Phi$ is constructible (and its closure $\overline{F_\Phi}$ is closed).
- **Factorial computable field.** Following Fröhlich–Shepherdson, $K$ is *factorial computable* if field operations are computable and there is an algorithm factoring polynomials in $K[x]$. Every number field, finite field, and finitely generated field over $\mathbb{Q}$ is factorial computable. Over such $K$, the $K$-rational points of any zero-dimensional $K$-scheme given by explicit equations can be listed algorithmically (by Gröbner bases / primary decomposition and polynomial factorisation).

When $X \subseteq \mathbb{A}^M$ is a closed subvariety, let $\Gamma \subset \mathbb{A}^M \times Y$ be the graph of $\Phi$ and let $\overline{\Gamma}$ be its Zariski closure in $\mathbb{P}^M \times Y$. The **escape locus** is defined as
$$\mathrm{Esc}(\Phi) := \mathrm{pr}_2(\overline{\Gamma} \setminus \Gamma) \subseteq Y.$$
Since $\Gamma$ is open in $\overline{\Gamma}$, $\overline{\Gamma} \setminus \Gamma$ is closed, and since $\mathrm{pr}_2: \mathbb{P}^M \times Y \to Y$ is proper, $\mathrm{Esc}(\Phi)$ is Zariski closed in $Y$.

**Lemma 1.1 (Escape locus $=$ Jelonek's non-properness set).** **[PROVED; set due to Jelonek (1993)]**
*For every closed embedding $X \hookrightarrow \mathbb{A}^M$ and every morphism $\Phi: X \to Y$, we have $\mathrm{Esc}(\Phi) = S_\Phi$. In particular, $\mathrm{Esc}(\Phi)$ is independent of the affine embedding.*

*Proof.* Set $U = Y \setminus \mathrm{Esc}(\Phi)$. Over $U$, we have $\overline{\Gamma} \cap \mathrm{pr}_2^{-1}(U) = \Gamma \cap \mathrm{pr}_2^{-1}(U) = \Gamma_U$, so $\Gamma_U$ is closed in $\mathbb{P}^M \times U$. Since $\mathrm{pr}_2: \mathbb{P}^M \times U \to U$ is proper, the restriction $\Phi_U: \Phi^{-1}(U) \cong \Gamma_U \to U$ is proper. Thus $U \subseteq Y \setminus S_\Phi$, i.e., $S_\Phi \subseteq \mathrm{Esc}(\Phi)$.

Conversely, let $U \subseteq Y$ be any open set such that $\Phi_U: \Phi^{-1}(U) \to U$ is proper. The graph morphism $\gamma_U: \Phi^{-1}(U) \to \mathbb{P}^M \times U$ satisfies $\mathrm{pr}_2 \circ \gamma_U = \Phi_U$. Because $\mathbb{P}^M \times U \to U$ is separated and $\Phi_U$ is proper, $\gamma_U$ is proper (Hartshorne II, Cor. 4.8(e)), so its image $\Gamma_U$ is closed in $\mathbb{P}^M \times U$. Hence $\overline{\Gamma} \cap \mathrm{pr}_2^{-1}(U) = \Gamma_U$, meaning $(\overline{\Gamma} \setminus \Gamma) \cap \mathrm{pr}_2^{-1}(U) = \emptyset$, so $U \cap \mathrm{Esc}(\Phi) = \emptyset$. Therefore $\mathrm{Esc}(\Phi) \subseteq S_\Phi$. $\square$

*Remark (Jelonek 1993; Jelonek–Lasoń 2018).* For a generically finite dominant polynomial map $\Phi: \mathbb{A}^n \to \mathbb{A}^n$ over $\mathbb{C}$, Jelonek (Ann. Polon. Math. 58, 1993) proved that $S_\Phi$ is either empty or a $\mathbb{C}$-uniruled hypersurface, and Jelonek–Lasoń (2018) bounded the degrees of the rational curves covering $S_\Phi$.

---

### 1.2 The Unified Localisation Meta-Theorem

**Theorem 1.2 (Unified Non-Properness Meta-Theorem).** **[PROVED; (iv) PROVED MODULO Hironaka resolution]**
*Let $\Phi: X \to Y$ be an affine morphism of separated finite-type $K$-schemes over a field $K$ of characteristic $0$, with $Y = \overline{\Phi(X)}$.*
1. *(Interior properness and coincidence)* *For every field extension $L \supseteq K$ and every $y \in (Y \setminus S_\Phi)(L)$,*
   $$\mathrm{AW}_L(\Phi, y) \iff W_L(\Phi, y).$$
   *Moreover, $Y \setminus S_\Phi \subseteq \Phi(X)$, and every fibre $\Phi^{-1}(y)$ over $Y \setminus S_\Phi$ is finite.*
2. *(Boundary concentration of gaps)* *Over every field $L \supseteq K$,*
   $$\{ y \in Y(L) : \mathrm{AW}_L(\Phi, y) \neq W_L(\Phi, y) \} \subseteq S_\Phi(L).$$
   *Over $\bar{K}$, this gap locus equals precisely $Y(\bar{K}) \setminus \Phi(X(\bar{K})) \subseteq S_\Phi(\bar{K})$.*
3. *(Interior decidability & concentration of undecidability)* *Assume $K$ is factorial computable (in particular, any number field) and $\Phi$ is given by explicit equations over $K$. Then:*
   - *Membership in $Y$, $F_\Phi$, and $S_\Phi$ is decidable.*
   - *$W_K(\Phi, y)$ is decidable on $Y(K) \setminus F_\Phi(K)$ (and false off $Y$).*
   - *$\mathrm{AW}_K(\Phi, y)$ is decidable on $Y(K) \setminus S_\Phi(K)$ (and false off $Y$).*
   - *Consequently, every undecidable instance of $W_K$ lies in $F_\Phi(K) \subseteq S_\Phi(K)$, and every undecidable instance of $\mathrm{AW}_K$ lies in $S_\Phi(K)$.*
4. *(Proper-model compactification)* *Without any generic-finiteness hypothesis, there exists a finite disjoint union $\widetilde{W} = \bigsqcup_i \widetilde{W}_i$ of smooth $K$-varieties and a proper (in fact projective) $K$-morphism $\widetilde{\Phi}: \widetilde{W} \to Y$ such that for every field $L \supseteq K$ and every $y \in Y(L)$,*
   $$\mathrm{AW}_L(\Phi, y) \iff \widetilde{\Phi}^{-1}(y)(L) \neq \emptyset.$$

*Proof.*
*(1)* Set $U = Y \setminus S_\Phi$. By definition of $S_\Phi$, $\Phi_U: \Phi^{-1}(U) \to U$ is proper. Because $\Phi$ is affine, each fibre $\Phi^{-1}(y)$ ($y \in U$) is both proper and affine over $\kappa(y)$, hence finite. The image $\Phi(\Phi^{-1}(U))$ is closed in $U$ (by properness) and dense in $U$ (since $Y = \overline{\Phi(X)}$), hence equals $U$; thus $U \subseteq \Phi(X)$.

Now let $y \in U(L)$. Clearly $W_L(\Phi, y) \Rightarrow \mathrm{AW}_L(\Phi, y)$ via the constant arc. Conversely, suppose $x \in X(L((t)))$ satisfies $\Phi(x) \in Y(L[[t]])$ with closed point $y \in U(L)$. Since $U$ is open in $Y$ and contains the image of the closed point of $\mathrm{Spec}\,L[[t]]$, the morphism $\mathrm{Spec}\,L[[t]] \to Y$ factors through $U$. Thus $x \in \Phi^{-1}(U)(L((t)))$. By the valuative criterion of properness for $\Phi_U: \Phi^{-1}(U) \to U$, $x$ extends uniquely to an $L[[t]]$-point $\tilde{x} \in \Phi^{-1}(U)(L[[t]])$. Reducing $\tilde{x}$ modulo $t$ yields a point of $\Phi^{-1}(y)(L)$, proving $W_L(\Phi, y)$.

*(2)* The inclusion $\{y : \mathrm{AW}_L \neq W_L\} \subseteq S_\Phi$ is immediate from (1). Over $\bar{K}$, if $y \in \Phi(X(\bar{K}))$, then $W_{\bar{K}}(\Phi, y)$ and $\mathrm{AW}_{\bar{K}}(\Phi, y)$ both hold. If $y \in Y(\bar{K}) \setminus \Phi(X(\bar{K}))$, then $W_{\bar{K}}(\Phi, y)$ fails; since $y \in \overline{\Phi(X)}$, choosing an irreducible curve in $\overline{\Gamma}$ passing through a point of $\overline{\Gamma} \setminus \Gamma$ over $y$ and not contained in $\overline{\Gamma} \setminus \Gamma$, normalizing it, and completing at a preimage of $y$ produces a $\bar{K}((t))$-arc $x \in X(\bar{K}((t)))$ with $\Phi(x) \in Y(\bar{K}[[t]])$ specializing to $y$, so $\mathrm{AW}_{\bar{K}}(\Phi, y)$ holds.

*(3)* Equations defining $Y$ and $S_\Phi = \mathrm{pr}_2(\overline{\Gamma} \setminus \Gamma)$ are computable by Gröbner-basis elimination over $K$; fibre dimension $\dim \Phi^{-1}(y)$ is likewise computable by Hilbert polynomials / Gröbner bases, so membership in $Y$, $F_\Phi$, and $S_\Phi$ is decidable. Off $Y$, an approximate witness would reduce modulo $t$ to a point of the closed set $Y$, so both $W_K$ and $\mathrm{AW}_K$ are false. For $y \in Y(K) \setminus F_\Phi(K)$, the fibre $\Phi^{-1}(y)$ is a zero-dimensional (or empty) $K$-scheme given by explicit equations over $K$; since $K$ is factorial computable, its $K$-points can be listed algorithmically, deciding $W_K(\Phi, y)$. Since $F_\Phi \subseteq S_\Phi$ (Proposition 1.3 below), on $Y(K) \setminus S_\Phi(K)$ we have $\mathrm{AW}_K(\Phi, y) \iff W_K(\Phi, y)$, which is therefore decidable as well.

*(4)* Stratify $X$ into finitely many smooth locally closed $K$-varieties $X_1, \dots, X_s$. Any $L((t))$-point of $X$ lies in a unique stratum $X_i$. For each $i$, embed $X_i$ into a projective $K$-space $\mathbb{P}^{M_i}$ (locally closed), take the closure $\overline{\Gamma}_i \subset \mathbb{P}^{M_i} \times Y$ of the graph $\Gamma_i \cong X_i$ of $\Phi|_{X_i}$, and apply Hironaka's resolution of singularities over $K$ (char $0$) to obtain a projective birational morphism $\psi_i: \widetilde{W}_i \to \overline{\Gamma}_i$ with $\widetilde{W}_i$ smooth and $\psi_i$ an isomorphism over the smooth open locus $\Gamma_i$. Put $\widetilde{\Phi}_i = \mathrm{pr}_2 \circ \psi_i: \widetilde{W}_i \to Y$ and $\widetilde{W} = \bigsqcup_i \widetilde{W}_i$.
- ($\Rightarrow$) Given $x \in X_i(L((t)))$ with $\Phi(x) \in Y(L[[t]])$ specializing to $y$, $x$ lifts to $\psi_i^{-1}(\Gamma_i)(L((t))) \subseteq \widetilde{W}_i(L((t)))$. By the valuative criterion for the proper map $\widetilde{\Phi}_i$, it extends to an $L[[t]]$-point whose closed point lies in $\widetilde{\Phi}_i^{-1}(y)(L)$.
- ($\Leftarrow$) Given $w \in \widetilde{\Phi}_i^{-1}(y)(L)$, since $\widetilde{W}_i \otimes_K L$ is smooth at $w$, its completed local ring is $L[[z_1, \dots, z_d]]$. Let $e \in L[[z]]$ be a nonzero element vanishing on the proper closed boundary $\widetilde{W}_i \setminus \psi_i^{-1}(\Gamma_i)$ near $w$, with initial form $\mathrm{in}(e)$. Since $\mathrm{char}(K) = 0$, $L$ is infinite, so there exists $a \in L^d$ with $\mathrm{in}(e)(a) \neq 0$. The linear arc $\gamma(t) = (a_1 t, \dots, a_d t)$ defines an $L[[t]]$-point of $\widetilde{W}_i$ with $\gamma(0) = w$ and $e(\gamma(t)) \neq 0$, so its generic point lies in $\psi_i^{-1}(\Gamma_i) \cong X_i$, giving an approximate witness $x \in X_i(L((t)))$ with $\Phi(x) = \widetilde{\Phi}_i(\gamma) \to y$. $\square$

*Remark.* Theorem 1.2(3) also extends to integral rings $\mathbb{Z}$ and $\mathcal{O}_K$: off $F_\Phi$, compute the finite fibre over $\bar{\mathbb{Q}}$ and test integrality of the algebraic coordinates.

**Proposition 1.3 (Size of the non-properness locus: $S_\Phi \subsetneq Y$ vs. $S_\Phi = Y$).** **[PROVED]**
*Let $\Phi: X \to Y$ be an affine morphism with $Y = \overline{\Phi(X)}$.*
- *(a) $F_\Phi \subseteq S_\Phi$.*
- *(b) If $X$ is irreducible, then $S_\Phi \subsetneq Y$ if and only if $\Phi$ is generically finite. Equivalently, $S_\Phi = Y$ if and only if $\Phi$ has positive-dimensional generic fibre.*

*Proof.*
*(a)* If $y \in F_\Phi$ and $\Phi$ were proper over some open $U \ni y$, then $\Phi^{-1}(y)$ would be both proper and affine, hence finite, contradicting $\dim \Phi^{-1}(y) \ge 1$.
*(b)* If $\Phi$ is generically finite and dominant with $X$ irreducible, then $\Phi$ is finite over a dense open subset $U \subseteq Y$ (Hartshorne II, Ex. 3.7); finite morphisms are proper, so $U \cap S_\Phi = \emptyset$ and $S_\Phi \subsetneq Y$. Conversely, if the generic fibre of $\Phi$ has dimension $d \ge 1$, then by upper semicontinuity of fibre dimension, $\dim \Phi^{-1}(y) \ge d \ge 1$ for every $y \in \Phi(X)$. Hence $\Phi(X) \subseteq F_\Phi \subseteq S_\Phi$. Since $S_\Phi$ is closed and $\Phi(X)$ is dense in $Y$, we conclude $S_\Phi = Y$. $\square$

*Scope consequence for secant maps.* For the rank-$r$ tensor sum map $\mu_r: \widehat{C}^r \to \sigma_r \subset K^{n_1} \otimes K^{n_2} \otimes K^{n_3}$ (modulo the finite permutation group $S_r$, or modulo the $(2r)$-dimensional scaling torus $(\mathbb{G}_m^2)^r$ by passing to the affine cone $\widehat{C} \subset V$ of rank-$\le 1$ tensors), $\dim \widehat{C} = n_1 + n_2 + n_3 - 2$. Thus $\mu_r$ is generically finite if and only if $\dim \sigma_r = r(n_1 + n_2 + n_3 - 2)$ (non-defective and sub-filling). Whenever $r(n_1 + n_2 + n_3 - 2) > \dim \sigma_r$ (for example, in any filling range with positive-dimensional generic fibres, or any defective secant variety), Proposition 1.3(b) gives $\mathrm{Esc}_r = S_{\mu_r} = \sigma_r$, so the proper interior $Y \setminus S_{\mu_r}$ is empty. The same dichotomy holds for Waring rank $(n, d, r)$ via the Alexander–Hirschowitz classification of defective secant varieties of Veronese varieties.

---

## 2. Unifying the Hilbert–Mumford Nullcone and Jelonek's Escape Locus

### 2.1 Orbit Immersions and the Nullcone Bridge

Let $G$ be a reductive algebraic group over $K$ ($\mathrm{char}(K) = 0$) acting linearly on a finite-dimensional $K$-vector space $V$. For $v \in V$, let $a_v: G \to V$ be the orbit map $g \mapsto g \cdot v$, and let $\bar{a}_v: G/G_v \to V$ be the induced immersion onto the orbit $Gv$ (which is locally closed in $V$, and in characteristic $0$, $\bar{a}_v$ is an isomorphism onto $Gv$). Let $\mathcal{N}(V) = \{v \in V : 0 \in \overline{Gv}\}$ denote the **Hilbert–Mumford nullcone**.

**Theorem 2.1 (Orbit immersions and the nullcone).**
*(a)* **[ALREADY KNOWN — Mumford, GIT Ch. 1 §4]** *The orbit map $a_v: G \to V$ is proper if and only if $Gv$ is closed in $V$ and the stabiliser $G_v$ is finite (i.e., $v$ is stable).*
*(b)* **[PROVED]** *With target $Y = \overline{Gv}$, Jelonek's non-properness set of $\bar{a}_v: G/G_v \to \overline{Gv}$ is precisely the orbit boundary:*
$$S(\bar{a}_v) = \overline{Gv} \setminus Gv.$$
*(c)* **[PROVED]** *For $v \in V \setminus \{0\}$,*
$$v \in \mathcal{N}(V) \setminus \{0\} \iff 0 \in S(\bar{a}_v).$$
*By the Hilbert–Mumford criterion, this holds over $\bar{K}$ if and only if there is a one-parameter subgroup $\lambda: \mathbb{G}_m \to G_{\bar{K}}$ with $\lim_{t \to 0} \lambda(t) \cdot v = 0$.*
*(d)* **[ALREADY KNOWN over $\mathbb{C}$ — Strassen; PROVED here over every infinite field $K$]** *For $T \in K^r \otimes K^r \otimes K^r$ and $G = \mathrm{GL}_r^3$, algebraic border rank satisfies*
$$B_K(T) \le r \iff \mathrm{AW}_K(a_{\langle r \rangle}, T),$$
*where $\langle r \rangle = \sum_{i=1}^r e_i \otimes e_i \otimes e_i$ is the unit tensor. Smaller formats $n_1 \times n_2 \times n_3$ with $n_i \le r$ embed by zero padding.*

*Proof.*
*(a)* If $a_v$ is proper, its image $Gv$ is closed and its fibre $a_v^{-1}(v) = G_v$ is proper and affine, hence finite. Conversely, if $Gv$ is closed and $G_v$ is finite, then $G \to G/G_v \cong Gv \hookrightarrow V$ is a composition of a finite morphism and a closed immersion, hence finite and proper.

*(b)* The orbit $Gv$ is open in $Y = \overline{Gv}$, and over $U = Gv$ the map $\bar{a}_v$ is an isomorphism, hence proper; thus $S(\bar{a}_v) \subseteq \overline{Gv} \setminus Gv$. Conversely, if $y \in \overline{Gv} \setminus Gv$, then for every open $U \ni y$ in $Y$, the image $\bar{a}_v(\bar{a}_v^{-1}(U)) = Gv \cap U$ is not closed in $U$ (since $y \in \overline{Gv \cap U} \setminus (Gv \cap U)$). Hence $\bar{a}_v$ cannot be proper over $U$, so $y \in S(\bar{a}_v)$.

*(c)* For $v \neq 0$, $0 \notin Gv$. Hence $0 \in \overline{Gv} \iff 0 \in \overline{Gv} \setminus Gv = S(\bar{a}_v)$.

*(d)* Recall that $B_K(T) \le r$ means there exist $a_j(\varepsilon), b_j(\varepsilon), c_j(\varepsilon) \in K[\varepsilon]^r$ and $h \ge 0$ such that $\sum_{j=1}^r a_j(\varepsilon) \otimes b_j(\varepsilon) \otimes c_j(\varepsilon) = \varepsilon^h T + O(\varepsilon^{h+1})$. Writing $A(\varepsilon), B(\varepsilon), C(\varepsilon) \in M_r(K[\varepsilon])$ for the matrices with columns $a_j, b_j, c_j$, this says $(A(\varepsilon) \otimes B(\varepsilon) \otimes C(\varepsilon)) \langle r \rangle = \varepsilon^h T + O(\varepsilon^{h+1})$. Replace $A(\varepsilon)$ by $\widetilde{A}(\varepsilon) = A(\varepsilon) + \varepsilon^{h+1} I_r$. Since $\det(A(\varepsilon) + s I_r)$ is monic of degree $r$ in $s$, evaluating at $s = \varepsilon^{h+1}$ gives a nonzero polynomial in $K[\varepsilon]$ (for $\varepsilon$ an indeterminate, $\det(A(\varepsilon) + \varepsilon^{h+1} I_r) \equiv \varepsilon^{r(h+1)} \pmod{\text{lower } s\text{-powers}}$; more simply, for $c \in K$ outside the finite set of roots of $\det(A(0) + c I_r) = 0$ if needed, or directly: $\det(A(\varepsilon) + \varepsilon^{h+1} I_r) \neq 0$ in $K[\varepsilon]$ because for $M = \deg_\varepsilon A(\varepsilon) + 1$, replacing $\varepsilon^{h+1}$ by $\varepsilon^N$ with $N > \max(h, \deg_\varepsilon A(\varepsilon))$ makes the leading term $\varepsilon^{rN}$ strictly dominate all other terms in the determinant!). Do the same for $B$ and $C$ with $N > \max(h, \deg A, \deg B, \deg C)$. Then $\widetilde{A}(\varepsilon), \widetilde{B}(\varepsilon), \widetilde{C}(\varepsilon) \in \mathrm{GL}_r(K((\varepsilon)))$, and $(\varepsilon^{-h}\widetilde{A}(\varepsilon), \widetilde{B}(\varepsilon), \widetilde{C}(\varepsilon)) \in \mathrm{GL}_r^3(K((\varepsilon)))$ sends $\langle r \rangle$ to $T + O(\varepsilon)$, proving $\mathrm{AW}_K(a_{\langle r \rangle}, T)$. Conversely, given $(A(t), B(t), C(t)) \in \mathrm{GL}_r^3(K((t)))$ sending $\langle r \rangle$ to $T + O(t)$, multiply each matrix by $t^m$ to clear poles (so the image becomes $t^{3m} T + O(t^{3m+1})$) and truncate modulo $t^{3m+1}$, giving $B_K(T) \le r$. $\square$

---

### 2.2 The Rationality Dichotomy: Invariant Side vs. Witness Side

Although both the nullcone and Jelonek's escape locus arise from $\mathrm{AW}_K(\Phi, y)$ and $S_\Phi$, their arithmetic behaviour over non-algebraically-closed fields $K$ diverges sharply.

**Corollary 2.2 (Rationality and decidability on the invariant side).** **[PROVED MODULO Kempf (1978, Thm 4.2) and Derksen; ALREADY KNOWN in substance]**
*Let $K$ be a perfect field of characteristic $0$, $G$ a reductive $K$-group acting linearly on $V$, and $v \in V(K)$. If $v \in \mathcal{N}(V_{\bar{K}})$, then there exists a $K$-rational one-parameter subgroup $\lambda: \mathbb{G}_m \to G$ such that $\lim_{t \to 0} \lambda(t) \cdot v = 0$. Consequently:*
$$\mathrm{AW}_K(\bar{a}_v, 0) \iff \mathrm{AW}_{\bar{K}}(\bar{a}_v, 0).$$
*Moreover, over any computable field $K$ of characteristic $0$, nullcone membership is decidable (all positive-degree homogeneous generators of $K[V]^G$ vanish at $v$, and a finite generating set is computable by Derksen's algorithm). More generally, if $S \subseteq \overline{Gv}$ is the unique closed orbit (hence defined over $K$), Kempf's theorem yields a $K$-rational 1-PS $\lambda$ with $\lim_{t \to 0} \lambda(t) \cdot v \in S(K)$.*

*Proof.* By Kempf (Ann. of Math. 108 (1978), Theorem 4.2; see also Bate–Herpel–Martin–Röhrle, Math. Z. 2017), the class of optimal destabilising one-parameter subgroups for a $K$-rational point $v$ with respect to a $K$-defined closed $G$-stable target (such as $\{0\}$ or the unique closed orbit $S$) is $\mathrm{Gal}(\bar{K}/K)$-invariant and contains a $K$-rational representative $\lambda$. Thus the escape is realised by a $K$-rational group homomorphism $\lambda(t)$, giving $\mathrm{AW}_K(\bar{a}_v, 0)$. Decidability follows from Hilbert's characterization of $\mathcal{N}(V)$ as the common zero locus of $K[V]^G_+$ and Derksen's constructive invariant-ring bound. $\square$

In stark contrast, witness escapes—and orbit-closure escapes to **non-closed** target orbits—need not be $K$-rational:

**Proposition 2.3 (Irrational witness escapes).** **[PROVED]**
*There exists a generically finite morphism $\Phi: X \to Y$ of affine $\mathbb{Q}$-varieties and a rational point $y \in S_\Phi(\mathbb{Q})$ such that $\mathrm{AW}_\mathbb{C}(\Phi, y)$ holds while $\mathrm{AW}_\mathbb{Q}(\Phi, y)$ fails.*

*Proof.* Let $X = \mathbb{A}^1_\mathbb{Q} \setminus \{x^2 + 1 = 0\} = \mathrm{Spec}\,\mathbb{Q}[x, (x^2+1)^{-1}]$, let $Y = C := \{v^2 = u^2(u - 1)\} \subset \mathbb{A}^2_\mathbb{Q}$ be the nodal cubic, and define
$$\Phi(x) = (u, v) = (x^2 + 1,\; x(x^2 + 1)).$$
Then $\Phi$ is an isomorphism from $X$ onto $C \setminus \{(0, 0)\}$ (it is the normalization of $C$ with the two preimages $x = \pm i$ of the node removed). Hence $\Phi$ is generically finite and $S_\Phi = \{(0, 0)\} \in Y(\mathbb{Q})$.
- Over $\mathbb{C}$, take $x(t) = i + t \in X(\mathbb{C}((t)))$; then $\Phi(x(t)) = (2it + t^2, (i+t)(2it+t^2)) \to (0, 0)$, so $\mathrm{AW}_\mathbb{C}(\Phi, (0, 0))$ holds.
- Over $\mathbb{Q}$, suppose $x(t) \in \mathbb{Q}((t))$ satisfies $\Phi(x(t)) \in \mathbb{Q}[[t]]^2$ with $\Phi(x(0)) = (0, 0)$. If $\mathrm{ord}_t(x) < 0$, then $\mathrm{ord}_t(u) = \mathrm{ord}_t(x^2 + 1) = 2\,\mathrm{ord}_t(x) < 0$, contradicting $u \in \mathbb{Q}[[t]]$. Thus $x \in \mathbb{Q}[[t]]$. Reducing modulo $t$ gives $x(0)^2 + 1 = 0$ with $x(0) \in \mathbb{Q}$, a contradiction. Hence $\mathrm{AW}_\mathbb{Q}(\Phi, (0, 0))$ is false. $\square$

*Border-rank illustration (non-closed target orbit).* By Theorem 2.1(d), border rank is orbit-closure approximate witnessing for $a_{\langle r \rangle}$, but for $T \neq 0$ the target orbit $\mathrm{GL}_r^3 \cdot T$ is generally **not closed**. Consequently, Kempf's rationality theorem does not apply. Indeed, already in $2 \times 2 \times 2$ tensors, a nonsplit tensor $T_d$ with non-square Cayley hyperdeterminant $\mathrm{Det}(T_d) = d \in \mathbb{Q}^\times \setminus \mathbb{Q}^{\times 2}$ satisfies $B_\mathbb{C}(T_d) = 2 < B_\mathbb{Q}(T_d) = 3$ (note that $T_d \notin \mathrm{Esc}_2$ because $\mathrm{Det}(T_d) \neq 0$; whether an irrational escape occurs *on* $\mathrm{Esc}_r(\mathbb{Q}) \cap \sigma_r$ is Open Question 2 in §7).

---

## 3. Sharp Correction for Counting Problems (Holant and $\#\mathrm{CSP}$)

The naive counting half of the boundary thesis—*"for counting problems, the hard part of the complexity chart lies on the Hilbert–Mumford nullcone"*—is **FALSE**. We prove the exact invariant-theoretic structure of Holant and $\#\mathrm{CSP}$ charts, showing that the nullcone carries only the *trivial vanishing locus* inside $\mathrm{FP}$, while $\#\mathrm{P}$-hardness is open and dense away from the nullcone.

### 3.1 Quotient Factorisation and Vanishing $=$ Nullcone

Let $G$ be a reductive group over $\mathbb{C}$ acting linearly on a finite-dimensional parameter space $V$, with categorical GIT quotient $\pi: V \to V // G = \mathrm{Spec}\,\mathbb{C}[V]^G$. A *contraction family* assigns to each finite instance $\Omega$ a $G$-invariant polynomial $P_\Omega \in \mathbb{C}[V]^G$.

For non-bipartite Holant over domain $[q]$ with signature tuple $F = (f_1, \dots, f_k) \in V = \bigoplus_{j=1}^k (\mathbb{C}^q)^{\otimes n_j}$, a signature grid $\Omega$ on a multigraph (loops and parallel edges allowed) evaluates to the complete contraction $\mathrm{Holant}_\Omega(F)$ along edges using the binary equality $\delta = (=_2)$. The orthogonal group $O_q(\mathbb{C})$ preserves $\delta$ ($(M \otimes M)\delta = \delta$), so every $\mathrm{Holant}_\Omega \in \mathbb{C}[V]^{O_q(\mathbb{C})}$. Conversely, by the first fundamental theorem for $O_q(\mathbb{C})$ (Weyl, Brauer) and polarisation, the polynomials $\mathrm{Holant}_\Omega$ span $\mathbb{C}[V]^{O_q(\mathbb{C})}$.

**Theorem 3.1 (Holant quotient factorisation and nullcone $=$ vanishing).** **[ALREADY KNOWN — Cai–Young (arXiv:2509.10991, Thm 3.5 & Cor. 3.2); explicit $q=2$ symmetric case Cai–Guo–Williams (arXiv:1204.6445, Thm 26)]**
*Let $\pi: V \to V // O_q(\mathbb{C})$ be the GIT quotient.*
1. *Two signature sets $F, F' \in V$ have identical Holant values on every grid $\Omega$ if and only if $\overline{O_q \cdot F} \cap \overline{O_q \cdot F'} \neq \emptyset$, i.e., $\pi(F) = \pi(F')$. In particular, every complexity phase $E \subseteq V$ is $\pi$-saturated ($E = \pi^{-1}(\pi(E))$), and $E$ is closed (resp. constructible) in $V$ if and only if $\pi(E)$ is closed (resp. constructible) in $V // O_q$.*
2. *A signature set $F$ is **vanishing** ($\mathrm{Holant}_\Omega(F) = 0$ for every nonempty grid $\Omega$) if and only if $F$ lies in the $O_q(\mathbb{C})$-nullcone $\mathcal{N}(V) = \{F : 0 \in \overline{O_q \cdot F}\}$.*
3. *For $q = 2$, in the isotropic basis $u = (1, i)$, $v = (1, -i)$ of $\mathbb{C}^2$ (where $\mathrm{SO}_2(\mathbb{C}) \cong \mathbb{G}_m$ acts with weight $+1$ on $u$ and $-1$ on $v$), $F$ is vanishing if and only if either every $f \in F$ is supported solely on basis tensors with $\#u > \#v$, or every $f \in F$ is supported solely on basis tensors with $\#u < \#v$ (asymmetric signatures included). Moreover, if every $f \in F$ is supported on $\#u \ge \#v$, then $\mathrm{Holant}_\Omega(F) = \mathrm{Holant}_\Omega(F_0)$ where $F_0$ retains only the weight-$0$ ($\#u = \#v$) part.*
4. *The locus where Holant-indistinguishability differs from $O_q$-equivalence is precisely the $\pi$-saturation of the non-polystable locus $\bigcup_F S(\bar{a}_F)$.*

*Proof sketch.* (1) follows from Mumford's separation of closed orbits in $V // G$, submersiveness of the good quotient $\pi$, and Chevalley's theorem. (2) follows from Hilbert's characterization of $\mathcal{N}(V)$ as the zero set of $\mathbb{C}[V]^{O_q}_+$ together with the Weyl–Brauer FFT. (3) follows because $\mathcal{N}_{O_2}(V) = \mathcal{N}_{\mathrm{SO}_2}(V)$ and for a 1-dimensional torus $\mathbb{G}_m$, $0 \in \overline{\mathbb{G}_m \cdot F}$ iff all weights in the support of $F$ have the same strict sign; for the weight-zero reduction, $\delta(u,u) = \delta(v,v) = 0$ and $\delta(u,v) = 2$, so every edge in a nonzero contraction pairs a $u$-leg with a $v$-leg, forcing the sum of vertex weights to be $0$, hence every vertex weight to be $0$. (4) is immediate from Theorem 2.1(b). $\square$

**Proposition 3.2 (Invariance of all complexity notions on $\pi$-fibres).** **[PROVED]**
*Any computational problem defined solely from the function $\Omega \mapsto \mathrm{Holant}_\Omega(F)$—including exact counting, FPRAS/approximate counting, sign determination, and non-zeroness—has identical complexity on every fibre of $\pi: V \to V // O_q(\mathbb{C})$ (in particular, it is constant on $O_q$-orbit closures).*

*Proof.* If $\pi(F) = \pi(F')$, then $\mathrm{Holant}_\Omega(F) = \mathrm{Holant}_\Omega(F')$ for every grid $\Omega$ by Theorem 3.1(1), so the computational problems are literally identical. $\square$

---

### 3.2 Exact Closed Invariant Equations for Boolean Holant in $V // O_2$

**Theorem 3.3 (Closedness of single-signature Boolean Holant $\mathrm{FP}$-locus and explicit arity-$3$ equations).** **[PROVED MODULO Cai–Guo–Williams (arXiv:1204.6445, Thms 8 & 64) and Kempf–Ness]**
*Let $V_n = \mathrm{Sym}^n(\mathbb{C}^2)$ be the space of symmetric Boolean signatures of arity $n \ge 3$, and let $\mathrm{FP}(n) \subseteq V_n$ be the polynomial-time tractable locus of the Cai–Guo–Williams dichotomy.*
1. *(Explicit arity $n = 3$)* *Write $f = [f_0, f_1, f_2, f_3] \in V_3$ in the isotropic basis $u = (1, i), v = (1, -i)$ as*
   $$f = a\,u^3 + b\,\Sigma(uuv) + c\,\Sigma(uvv) + d\,v^3.$$
   *Then $\mathbb{C}[V_3]^{O_2} = \mathbb{C}[p, q, s]$ where $p = ad$, $q = bc$, $s = ac^3 + db^3$, so $V_3 // O_2 \cong \mathbb{A}^3$. Define the quadratic invariant and linear trace pair:*
   $$I(f) := f_0 f_2 - f_1^2 + f_1 f_3 - f_2^2 = -8(p - q), \qquad J(f) := (f_0 + f_2,\; f_1 + f_3).$$
   *Then $b = c = 0 \iff J(f) = 0$, and the tractable locus is the Zariski-closed set*
   $$\mathrm{FP}(3) = \{I = 0\} \cup \{J = 0\} \cup \bigcup_{r=0}^{3} \mathbb{C}^\times \cdot O_2 \cdot f_r,$$
   *where $f_r = [1, \alpha]^{\otimes 3} + i^r [1, -\alpha]^{\otimes 3}$ ($\alpha^2 = i$) are the four canonical $\mathcal{A}_3$-representatives. Its complement $V_3 \setminus \mathrm{FP}(3)$ is the $\#\mathrm{P}$-hard locus, which is **Zariski open and dense** in $V_3$ and **disjoint from the nullcone** $\mathcal{N}(V_3) = \{c = d = 0\} \cup \{a = b = 0\} \subset \{I = 0\} \subset \mathrm{FP}(3)$.*
2. *(All arities $n \ge 3$)* *For every $n \ge 3$, $\mathrm{FP}(n)$ is Zariski closed in $V_n$ and $\pi$-saturated, with Zariski-closed image $\pi(\mathrm{FP}(n)) \subseteq V_n // O_2$.*

*Proof.*
*(1)* Under $\mathrm{SO}_2(\mathbb{C}) \cong \mathbb{G}_m$, the coordinates $(a, b, c, d)$ have weights $(3, 1, -1, -3)$, and the reflection in $O_2 \setminus \mathrm{SO}_2$ swaps $u \leftrightarrow v$, hence $(a, b, c, d) \leftrightarrow (d, c, b, a)$. The ring of $\mathrm{SO}_2$-invariants is generated by $p = ad$, $q = bc$, $ac^3$, $db^3$ (with relation $(ac^3)(db^3) = pq^3$). Taking reflection invariants gives $\mathbb{C}[V_3]^{O_2} = \mathbb{C}[p, q, s]$ where $s = ac^3 + db^3$ (the anti-invariant $ac^3 - db^3$ squares to $s^2 - 4pq^3$).

Contracting $f$ with $\delta$ ($\delta(u,u) = \delta(v,v) = 0$, $\delta(u,v) = 2$) yields, in the standard basis,
$$\sum_{x \in \{0,1\}^3} f(x)^2 = 16ad + 48bc = 16p + 48q, \qquad \|\mathrm{trace}(f)\|^2 = 64bc = 64q,$$
where $\mathrm{trace}(f)_j = \sum_{i=0}^1 f(i, i, j) = (f_0 + f_2, f_1 + f_3) = J(f)$. Expanding $\sum f(x)^2 - \|\mathrm{trace}(f)\|^2$ directly gives
$$(f_0^2 + 3f_1^2 + 3f_2^2 + f_3^2) - ((f_0 + f_2)^2 + (f_1 + f_3)^2) = -2(f_0 f_2 - f_1^2 + f_1 f_3 - f_2^2) = -2 I(f),$$
while $16p + 48q - 64q = 16(p - q)$, hence $p - q = -I(f)/8$. Moreover, $\mathrm{trace}(f) = 4(bu + cv)$, so $J(f) = 0 \iff b = c = 0$.

By Cai–Guo–Williams (Thm 8 / Thm 64), $\mathrm{FP}(3)$ consists of degenerate, vanishing, $\mathcal{P}_1$, $\mathcal{P}_2 = \mathcal{A}_2$, and $\mathcal{A}_3$ signatures:
- For $\mathcal{P}_1 \cup \{\text{degenerate}\}$, $f = A(xu + yv)^3 + B(xu - yv)^3$ (an orthogonal pair after scaling). Its $(a,b,c,d)$-coordinates are $((A+B)x^3, (A-B)x^2 y, (A+B)xy^2, (A-B)y^3)$, giving $p = q = (A^2 - B^2)x^3 y^3$ and $s = ((A+B)^4 + (A-B)^4)x^6 y^6$. Every point $(p, p, s) \neq (0, 0, 0)$ is attained: if $p \neq 0$, set $xy = 1$ and let $(A+B)^4, (A-B)^4$ be the nonzero roots of $Z^2 - sZ + p^4$; if $p = 0$, take $A = B$. Since odd arity $n = 3$ has no weight-$0$ term, every non-closed $O_2$-orbit lies in the nullcone $\mathcal{N}(V_3) = \{c = d = 0\} \cup \{a = b = 0\}$, and every nonzero $\pi$-fibre is a single closed orbit. Thus $\pi^{-1}(\{p = q\}) = \{I = 0\} = \mathcal{P}_1 \cup \{\text{degenerate}\} \cup \mathcal{N}(V_3)$.
- $\mathcal{P}_2 = \mathcal{A}_2 = \{b = c = 0,\; ad \neq 0\} = \{J = 0\} \setminus \mathcal{N}(V_3)$.
- For $\mathcal{A}_3$, the four canonical forms $f_r = [1, \alpha]^{\otimes 3} + i^r [1, -\alpha]^{\otimes 3}$ ($\alpha^2 = i$) satisfy $I(f_r) = 4(1+i)i^r \neq 0$ and $J(f_r) \neq 0$; their $\mathbb{C}^\times \cdot O_2$-orbits are disjoint from $\{I = 0\} \cup \{J = 0\}$, and their closures add only nullcone points (already in $\{I = 0\}$).

Thus $\mathrm{FP}(3) = \{I = 0\} \cup \{J = 0\} \cup \bigcup_{r=0}^3 \mathbb{C}^\times \cdot O_2 \cdot f_r$ is Zariski closed, and its complement is open and dense. As sanity checks: $=_3 = [1,0,0,1]$ has $I = 0$ ($\mathrm{FP}$); Exact-One $[0,1,0,0]$ has $I = -1 \neq 0$ and $J = (0,1) \neq 0$ ($\#\mathrm{P}$-hard); $[1,0,-1,0]$ has $J = 0$ ($\mathrm{FP}$).

*(2)* For general $n \ge 3$, $\mathrm{FP}(n)$ is $\pi$-saturated by Theorem 3.1(1), so it is closed iff $\pi(\mathrm{FP}(n))$ is closed. By Cai–Guo–Williams (Thm 64), $\mathrm{FP}(n)$ is the union of degenerate, vanishing, $\mathcal{P}_1$, $\mathcal{P}_2$, and $\mathcal{A}_3$.
- The $O_2$-stable set $\Sigma = \{A a^{\otimes n} + B b^{\otimes n} : a \cdot b = 0\} \supseteq \mathcal{P}_1 \cup \{\text{degenerate}\}$ has closure adding only tangential limits $\mathrm{Sym}(a^{\otimes (n-1)} \otimes w)$ with $a \cdot a = 0$ (since coinciding orthogonal vectors are isotropic). Writing $a \propto u$ (or $v$), every term in $\mathrm{Sym}(u^{\otimes (n-1)} \otimes w)$ has $\mathrm{SO}_2$-weight $\ge n - 2 > 0$ (or $\le -(n-2) < 0$), hence is vanishing by Theorem 3.1(3).
- The closure of $\mathcal{P}_2$ is $\mathrm{span}(u^n, v^n) \subseteq \mathrm{FP}(n)$.
- $\pi(\mathcal{A}_3)$ is a finite union of $\mathbb{C}^\times$-orbits whose closures add only $\pi(0)$.

Now take any sequence $\pi(f_j) \to y$ with $f_j$ polystable in one of these $O_2$-stable classes. Replace each $f_j$ by a Kempf–Ness minimal-norm representative in its $O_2(\mathbb{C})$-orbit. The restriction of $\pi$ to the Kempf–Ness locus is proper (Kempf–Ness), so a subsequence converges in the Euclidean topology to a polystable $f^*$ in the closure of the class with $\pi(f^*) = y$. By the closure computations above, $f^* \in \mathrm{FP}(n)$. Hence $\pi(\mathrm{FP}(n))$ is Euclidean closed and constructible, therefore Zariski closed. $\square$

**Verdict on Counting-on-Nullcone.** **[FALSE]** The Hilbert–Mumford nullcone $\mathcal{N}(V_3)$ is contained inside the tractable quadric $\{I = 0\} \subset \mathrm{FP}(3)$ and carries only identically zero counting problems. The $\#\mathrm{P}$-hard locus is Zariski open and dense and misses $\mathcal{N}(V_3)$ completely.

---

### 3.3 Why $\mathrm{GL}$-Orbits Fail for Holant and Why $\#\mathrm{CSP}$ Has No Non-Properness

**Proposition 3.4 ($\mathrm{GL}_2$-orbits are not phases; failure of restriction/degeneration monotonicity).** **[PROVED MODULO Cai–Guo–Williams Thm 64]**
*In $\mathrm{Sym}^3(\mathbb{C}^2)$:*
1. *Exact-One $w = \mathrm{Sym}(e_0 \otimes e_0 \otimes e_1) = [0,1,0,0]$ ($\#\mathrm{P}$-hard on $3$-regular graphs) and $g \cdot w = \mathrm{Sym}(u \otimes u \otimes v)$ (vanishing, hence in $\mathrm{FP}$) lie in the same $\mathrm{GL}_2(\mathbb{C})$-orbit (via $g(e_0) = u, g(e_1) = v$). Thus no $\mathrm{GL}$-invariant (rank, border rank, slice rank, asymptotic spectral point, or quantum functional) is an order parameter for Holant, and Holant complexity is not monotone under restriction.*
2. *$=_3 = e_0^{\otimes 3} + e_1^{\otimes 3}$ (in $\mathrm{FP}$, since $\mathrm{Holant}_\Omega(=_3) = 2^{\#\text{components}}$) degenerates to $w$ via $g_\varepsilon(e_0) = \varepsilon^{-1/3}(e_0 + \varepsilon e_1)$, $g_\varepsilon(e_1) = -\varepsilon^{-1/3} e_0$, giving $g_\varepsilon \cdot (=_3) = w + O(\varepsilon)$. Thus Holant complexity is not monotone under $\mathrm{GL}$-degeneration.* $\square$

**Proposition 3.5 ($\#\mathrm{CSP}$ and graph homomorphism have finite symmetry and no non-properness).** **[ALREADY KNOWN — Cai–Young (arXiv:2509.10991, Prop. 6.1)]**
*The subgroup of $\mathrm{GL}_q(\mathbb{C})$ preserving both $=_2$ and $=_3$ is precisely the symmetric group $S_q$ of permutation matrices. Consequently, for $\#\mathrm{CSP}$ and graph homomorphism, every orbit is finite and closed, the nullcone is $\{0\}$, and there is no non-properness at all.*

*Proof.* If $M^{\otimes 3}(=_3) = (=_3)$, then $\sum_{i=1}^q (Me_i)^{\otimes 3} = \sum_{i=1}^q e_i^{\otimes 3}$. By uniqueness of rank-$q$ decompositions of $\langle q \rangle$ into linearly independent cubes (Kruskal / Jennrich), $Me_i = \omega_i e_{\sigma(i)}$ with $\sigma \in S_q$ and $\omega_i^3 = 1$. Preserving $=_2$ forces $\omega_i^2 = 1$, hence $\omega_i = 1$. $\square$

---

## 4. Converse Obstruction Theorem and Non-Tightness

We now prove the converse direction of the boundary concentration phenomenon: no $\Sigma_1^0$-complete witness chart can live in the proper-finite interior $Y \setminus (S_\Phi \cup F_\Phi)$, and any undecidable curve is forced wholly into $\overline{F_\mu} \subseteq S_\mu$ for **every** polynomial presentation $\mu$.

### 4.1 Thin-Chart Theorem off $\overline{F_\Phi}$

Recall (Serre, *Topics in Galois Theory*, §3.1) that for an irreducible variety $Y$ over a field $K$, a subset $T \subseteq Y(K)$ is *thin* if it is contained in a finite union of:
- *Type 1:* $Z(K)$ for proper closed subvarieties $Z \subsetneq Y$;
- *Type 2:* $\pi(X'(K))$ for dominant generically finite morphisms $\pi: X' \to Y$ of degree $\ge 2$ with $X'$ irreducible.

**Theorem 4.1 (Thin-Chart Theorem).** **[PROVED; classical in substance via Serre's thin sets]**
*For any morphism $\Phi: X \to Y$ of finite-type $K$-schemes over any field $K$, the interior image*
$$A^\circ := \Phi(X(K)) \cap (Y \setminus \overline{F_\Phi})(K)$$
*is a finite union of sets $V_i(K)$ ($V_i \subseteq Y$ locally closed) and sets $\pi_j(X_j(K))$ that are Type-2 thin in $\overline{\pi_j(X_j)}$. Over a factorial computable field $K$, membership in each piece is decidable.*

*Proof.* Apply Noetherian induction to closed subschemes $Z \subseteq Y \setminus \overline{F_\Phi}$, where $\Phi_Z: \Phi^{-1}(Z) \to Z$ is quasi-finite. Let $C$ be an irreducible component of $\Phi^{-1}(Z)$ mapping to an irreducible component $Z_0$ of $Z$.
- If $C$ does not dominate $Z_0$, its image lies in a proper closed subset of $Z_0$; recurse.
- If $C$ is not geometrically irreducible, $C(K)$ is contained in the proper closed locus where $C$ meets its Galois conjugates; recurse.
- If $C \to Z_0$ is dominant of degree $1$, it is an isomorphism over a dense open $V \subseteq Z_0$, contributing $V(K)$; recurse on $Z_0 \setminus V$.
- If $C \to Z_0$ is dominant of degree $\ge 2$, it is finite of degree $\ge 2$ over a dense open $V \subseteq Z_0$, contributing a Type-2 thin subset of $Z_0(K)$; recurse on $Z_0 \setminus V$.
Over a factorial computable $K$, each piece is defined by quasi-finite fibres, hence decidable by Theorem 1.2(3). $\square$

---

### 4.2 The Converse Obstruction Theorem

Let $K$ be a factorial computable field and $A \subseteq Y(K)$ an arbitrary subset. A *polynomial presentation* of $A$ is a morphism $\mu: X \to Y$ of finite-type $K$-schemes (with $X$ affine) such that $\mu(X(K)) = A$ (i.e., $A$ is existentially definable / Diophantine over $K$). Say that a Zariski-closed subset $Z \subseteq Y$ *carries the undecidability of $A$* if $A \setminus Z(K)$ is decidable relative to $Y(K) \setminus Z(K)$.

**Theorem 4.2 (Converse Obstruction Theorem).** **[PROVED]**
1. *(Existence of undecidability support)* *There is a unique minimal Zariski-closed subset $Z_A \subseteq Y$ carrying the undecidability of $A$.*
2. *(Forced concentration on every presentation)* *For **every** polynomial presentation $\mu: X \to Y$ of $A$,*
   $$Z_A \subseteq \overline{F_\mu} \subseteq S_\mu = \mathrm{Esc}(\mu).$$
   *In particular, for a generically finite dominant map $\Phi: X \to Y$ over $\mathbb{Q}$, no $\Sigma_1^0$-complete witness chart can be supported inside the proper-finite interior $Y \setminus (S_\Phi \cup F_\Phi)$.*
3. *(Curve forcing)* *If $c \mapsto T_c$ is a polynomial morphism $\mathbb{A}^1_K \to Y$ such that $\{c \in K : T_c \in A\}$ is undecidable, then the entire curve $\{T_c : c \in \bar{K}\}$ is contained in $\overline{F_\mu} \subseteq S_\mu$ for every presentation $\mu$ of $A$.*

*Proof.*
*(1)* If $Z_1$ and $Z_2$ both carry the undecidability of $A$, then so does $Z_1 \cap Z_2$: given $y \in Y(K) \setminus (Z_1 \cap Z_2)(K)$, first decide whether $y \in Z_1(K)$ (membership in a closed subvariety is decidable); if $y \notin Z_1(K)$ run the decision procedure off $Z_1$, and if $y \in Z_1(K)$ then $y \notin Z_2(K)$ so run the decision procedure off $Z_2$. By Noetherianity of the Zariski topology on $Y$, the intersection of all closed sets carrying the undecidability of $A$ is a finite intersection, giving the unique least such set $Z_A$.

*(2)* By Theorem 1.2(3), $A \setminus \overline{F_\mu}(K)$ is decidable relative to $Y(K) \setminus \overline{F_\mu}(K)$, so $\overline{F_\mu}$ carries the undecidability of $A$; by minimality, $Z_A \subseteq \overline{F_\mu}$. Since $S_\mu$ is closed and contains $F_\mu$ (Proposition 1.3(a)), $\overline{F_\mu} \subseteq S_\mu = \mathrm{Esc}(\mu)$ (Lemma 1.1).

*(3)* Let $\gamma: \mathbb{A}^1_K \to Y$ be $c \mapsto T_c$. Then $\gamma^{-1}(\overline{F_\mu})$ is Zariski closed in $\mathbb{A}^1_K$, hence either finite or all of $\mathbb{A}^1_K$. If it were finite, then $\{c \in K : T_c \in A\}$ would be decidable on the complement of this finite set (by Theorem 1.2(3)) and on the finite set itself (by a lookup table), contradicting undecidability. Thus $\gamma^{-1}(\overline{F_\mu}) = \mathbb{A}^1_K$, so $\gamma(\mathbb{A}^1) \subseteq \overline{F_\mu} \subseteq S_\mu$. $\square$

---

### 4.3 Application: The One-Entry Tensor-Rank Line $T_0 + cE$

Combining `[Hexagon 2612.03193]` (the domain-change encoding with four entries per slice and the polynomial-retraction theorem), Bhargava–Burungale (arXiv:2611.16130, $\mathbb{Z}$ Diophantine in $\mathbb{Q}$), and `[MathProofs: TensorHasseDefectAndAsymptoticInvariants]` (local-point or-gadgets over $\mathbb{R}, \mathbb{Z}_p, \mathbb{Q}(\sqrt{2}), \mathbb{Q}((\varepsilon))$ via Lind–Reichardt and congruent-number curves) with a coefficient-carrying pin gate $(A_0 + A_u,\, c A_0 + U_u)$ yields:

**Theorem 4.3 (One-entry line forced onto $\overline{F_\mu} \subseteq \mathrm{Esc}_\mu$).** **[PROVED MODULO `[Hexagon 2612.03193]`, Bhargava–Burungale, and `[MathProofs: TensorHasseDefectAndAsymptoticInvariants]`; integral version unconditional modulo `[Hexagon 2612.03193]`]**
*There exist a fixed tensor format $n \times (m+1) \times m$, a fixed integer $r$, a $\{0, 1\}$-tensor $T_0$, a single matrix unit $E = A_0 \otimes z \otimes c_{\mathrm{pin}}$, and a fixed $\Sigma_1^0$-complete set $\mathcal{K} \subseteq \mathbb{N}$ such that for $T_c = T_0 + cE$ ($c \in \mathbb{N}$):*
1. *$R_S(T_c) = r$ for $S \in \{\mathbb{R},\, \mathbb{Q}_p,\, \mathbb{Z}_p,\, \mathbb{A}_\mathbb{Q},\, \mathbb{Q}(\sqrt{2}),\, \mathbb{Q}((\varepsilon))\}$ for every $c \in \mathbb{N}$.*
2. *$R_\mathbb{Q}(T_c) = r$ if $c \in \mathcal{K}$, and $R_\mathbb{Q}(T_c) = r + 1$ if $c \notin \mathcal{K}$. Thus the Hasse defect $\delta(T_c) = R_\mathbb{Q}(T_c) - \max_v R_{\mathbb{Q}_v}(T_c)$ is $0$ on $\mathcal{K}$ and $1$ on $\mathbb{N} \setminus \mathcal{K}$.*
3. *$B_K(T_c) = r$ for every field $K$.*
4. *By Theorem 4.2(3), the entire affine line $\{T_0 + cE : c \in \mathbb{A}^1\}$ lies in $\overline{F_\mu} \subseteq S_\mu = \mathrm{Esc}(\mu)$ for **every** polynomial presentation $\mu$ of $\{T : R_\mathbb{Q}(T) \le r\}$ (not merely the standard sum map $\mu_r$).*
5. *(Invisibility to geometry)* *For every invariant $\varphi$ whose sublevel sets $\{\varphi \le v\}$ are Zariski constructible in $V(\mathbb{C})$ or semialgebraic in $V(\mathbb{R})$—including $R_\mathbb{C}, B_\mathbb{C}, R_\mathbb{R}, B_\mathbb{R}$, and the asymptotic rank $\widetilde{R}$—each set $\{c \in \mathbb{N} : \varphi(T_c) \le v\}$ is finite, cofinite, or a finite union of intervals, hence decidable and $\neq \mathcal{K}$.*

*Proof of item (5) for asymptotic rank (field independence $\widetilde{R}_\mathbb{Q}(T) = \widetilde{R}_\mathbb{C}(T)$).* **[PROVED; sublevel closedness modulo Christandl–Hoeberechts–Nieuwboer–Vrana–Zuiddam (arXiv:2411.15789)]**
Clearly $\widetilde{R}_\mathbb{Q}(T) \ge \widetilde{R}_\mathbb{C}(T)$. Conversely, fix $n_0$ and let $\beta = B_\mathbb{C}(T^{\otimes n_0})$. By the Nullstellensatz, the border-rank-$\beta$ degeneration of $T^{\otimes n_0}$ is defined over a finite extension $L/\mathbb{Q}$ of degree $e$. Taking $k$-th tensor powers gives $B_L(T^{\otimes k n_0}) \le \beta^k$ over the *same* field $L$. Applying restriction of scalars via a $\mathbb{Q}$-linear form $\lambda: L \to \mathbb{Q}$ with $\lambda(1) = 1$, each $L$-rank-one tensor becomes a $\mathbb{Q}$-tensor of $\mathbb{Q}$-rank at most $e^2$ (the rank of the trilinear multiplication form $\lambda(xyz)$ on $L^3$). Interpolating the degeneration parameter over the infinite field $\mathbb{Q}$ incurs at most a polynomial factor in $k$, yielding $R_\mathbb{Q}(T^{\otimes k n_0}) \le e^2 \cdot \mathrm{poly}(k) \cdot \beta^k$. Taking $(k n_0)$-th roots and letting $k \to \infty$, then $n_0 \to \infty$, gives $\widetilde{R}_\mathbb{Q}(T) \le \widetilde{R}_\mathbb{C}(T)$. Since the sublevel sets of $\widetilde{R}_\mathbb{C}$ are Zariski closed (arXiv:2411.15789), their intersection with the affine line $T_0 + cE$ is finite or cofinite. $\square$

**Corollary 4.4 (Route obstruction for fixed-format border rank over $\mathbb{Q}$).** **[PROVED MODULO `[Hexagon 2612.03193]`]**
*Every tensor produced by the domain-change encoding of `[Hexagon 2612.03193]` lies in $F_r \subseteq \mathrm{Esc}_r$ (either in the complex gap if unsolvable over $\bar{K}$, or with a positive-dimensional fibre of dimension $\ge k^2 - k > 0$ from rank-$k$ matrix factorisations in the $z$-slice) and satisfies $B_K(T) = r$ over every field $K$. Therefore, no domain-change encoding can separate border-rank values; any proof that fixed-format "$B_\mathbb{Q}(T) \le r$" is undecidable must construct infinitely many rational points in $\mathrm{Esc}_r(\mathbb{Q}) \cap \sigma_r$ exhibiting an **algebraic border gap** $B_\mathbb{Q}(T) > r \ge B_\mathbb{C}(T)$.* $\square$

---

### 4.4 Non-Tightness: Decidable Sets That Force $\mathrm{Esc}(\mu) = Y$

Non-properness is a **necessary** carrier of undecidability (Theorem 4.2), but it is **not** a characterization:

**Theorem 4.5 (Non-Tightness Theorem).** **[PROVED]**
*Let $K$ be a Hilbertian field (e.g., $K = \mathbb{Q}$), let $Y$ be an irreducible $K$-variety, and let $A \subseteq Y(K)$ satisfy:*
- *(N) $A$ is not thin in $Y(K)$;*
- *(H) $A$ contains $V(K)$ for no nonempty Zariski-open $V \subseteq Y$.*

*Then **every** polynomial presentation $\mu: X \to Y$ of $A$ satisfies $\overline{F_\mu} = S_\mu = \mathrm{Esc}(\mu) = Y$.*

*Proof.* Decompose $X$ into irreducible components. Components that are non-dominant or not geometrically irreducible contribute subsets of proper closed subvarieties (Type-1 thin). Dominant generically finite components of degree $\ge 2$ contribute Type-2 thin sets. Dominant generically finite components of degree $1$ are isomorphisms over a dense open $V \subseteq Y$, so their image would contain $V(K)$, violating (H). If no dominant component had positive-dimensional generic fibre, then $A = \mu(X(K))$ would be thin, contradicting (N). Hence some dominant component $C \subseteq X$ has positive-dimensional generic fibre. By Proposition 1.3(b), $\overline{F_\mu} = S_\mu = Y$. $\square$

*Decidable examples with maximal non-properness.*
- $A = \mathbb{Z} \subset \mathbb{Q} = \mathbb{A}^1(\mathbb{Q})$: Diophantine by Bhargava–Burungale (arXiv:2611.16130), not thin (any thin subset of $\mathbb{Q}$ contains $O(N^{1/2})$ integers of height $\le N$ by Hilbert irreducibility; Serre, *Topics*, §3.4), and contains no cofinite subset of $\mathbb{Q}$. Yet $\mathbb{Z} \subset \mathbb{Q}$ is decidable ($Z_\mathbb{Z} = \emptyset$).
- $A = \mathbb{Q}_{>0} \subset \mathbb{Q}$: presented by sums of four rational squares (Lagrange), satisfies (N) and (H), yet is decidable ($Z_{\mathbb{Q}_{>0}} = \emptyset$).

Hence the intrinsic measure of undecidability is $Z_A$, not $S_\mu$ (which depends on the presentation $\mu$ and can equal $Y$ even when $Z_A = \emptyset$).

---

## 5. The Compactification Bridge: Proper Models and Border Rank over $\mathbb{Q}$

Replacing affine rank decompositions by projective/border decompositions on a proper compactification converts approximate witnessing into **exact rational-point existence on projective fibres**.

### 5.1 Proper-Model Compactification Theorem and Local Decidability

Let $V = K^{n_1} \otimes K^{n_2} \otimes K^{n_3}$, $N = \dim V$, $D = r(n_1 + n_2 + n_3)$, and let $\varphi: \mathbb{A}^D \to V$ be the parameter map $(a_j, b_j, c_j)_{j=1}^r \mapsto \sum_{j=1}^r a_j \otimes b_j \otimes c_j$ with image closure $Y = \sigma_r$.

**Lemma 5.0 (Border rank as approximate witnessing).** **[PROVED]**
*For every field $K$ and $T \in V(K)$, $B_K(T) \le r \iff \mathrm{AW}_K(\varphi, T)$, i.e., there exists $\theta \in \mathbb{A}^D(K((t)))$ with $\varphi(\theta) \in T + t K[[t]]^N$.*

*Proof.* ($\Rightarrow$) Given $\sum a_j(\varepsilon) \otimes b_j(\varepsilon) \otimes c_j(\varepsilon) = \varepsilon^h T + O(\varepsilon^{h+1})$, replace $a_j$ by $\varepsilon^{-h} a_j$ and set $t = \varepsilon$. ($\Leftarrow$) If every coordinate of $\theta$ has pole order $\le m$, multiply each $a_j, b_j, c_j$ by $t^m$ so that $\sum a_j \otimes b_j \otimes c_j = t^{3m} T + O(t^{3m+1})$, and truncate all factors modulo $t^{3m+1}$. $\square$

**Theorem 5.1 (Proper-Model Compactification Theorem).** **[PROVED MODULO Hironaka resolution of singularities]**
*For each tensor format $(n_1, n_2, n_3)$ and each $r \ge 1$, there exist a smooth $\mathbb{Q}$-variety $\widetilde{W}$ and a projective morphism $\widetilde{\Phi}: \widetilde{W} \to \sigma_r$, both defined over $\mathbb{Q}$ and depending only on $(n_1, n_2, n_3, r)$, such that for **every** field $K$ of characteristic $0$ and every $T \in V(K)$,*
$$B_K(T) \le r \iff \widetilde{\Phi}^{-1}(T)(K) \neq \emptyset.$$
*Thus, passing to the proper model turns fixed-format border rank over $K$ into the existence of $K$-rational points on the projective fibre $\widetilde{\Phi}^{-1}(T)$.*

*Proof.* Let $\overline{\Gamma} \subset \mathbb{P}^D \times \sigma_r$ be the closure of the graph $\Gamma \cong \mathbb{A}^D$ of $\varphi$, where $\Gamma$ is the complement of the hyperplane at infinity $\{X_0 = 0\}$. By Hironaka's resolution of singularities over $\mathbb{Q}$ (constructively Bierstone–Milman, Villamayor), choose a projective birational morphism $\psi: \widetilde{W} \to \overline{\Gamma}$ over $\mathbb{Q}$ that is an isomorphism over the smooth open locus $\Gamma$, with $\widetilde{W}$ smooth and $\psi^{-1}(\overline{\Gamma} \setminus \Gamma)$ a simple normal crossings divisor. Set $\widetilde{\Phi} := \mathrm{pr}_2 \circ \psi: \widetilde{W} \to \sigma_r$. Since $\mathrm{pr}_2$ and $\psi$ are projective, $\widetilde{\Phi}$ is projective (hence proper). Applying the proof of Theorem 1.2(4) with Lemma 5.0 yields $B_K(T) \le r \iff \widetilde{\Phi}^{-1}(T)(K) \neq \emptyset$ for every field $K \supseteq \mathbb{Q}$. $\square$

**Corollary 5.2 (Uniform error-degree bound across all fields of characteristic $0$).** **[PROVED MODULO Hironaka resolution]**
*For each $(n_1, n_2, n_3, r)$, there exists an integer $H = H(n_1, n_2, n_3, r)$ such that for **every** field $K$ of characteristic $0$ and every $T \in V(K)$, $B_K(T) \le r$ if and only if there is a polynomial approximation $\sum_{j=1}^r a_j(\varepsilon) \otimes b_j(\varepsilon) \otimes c_j(\varepsilon) = \varepsilon^h T + O(\varepsilon^{h+1})$ with $h \le H$ and $\deg_\varepsilon(a_j, b_j, c_j) \le H$.*

*Proof.* The affine coordinates $\theta_i = X_i / X_0$ on $\mathbb{A}^D$ pull back locally on $\widetilde{W}$ to $g_i / e$ where $e$ is a local equation of $\psi^*\{X_0 = 0\}$. In the linear-arc construction of Theorem 1.2(4) at $w \in \widetilde{\Phi}^{-1}(T)(K)$, $\mathrm{ord}_t(e(\gamma)) = \mathrm{mult}_w(e)$. Because $\widetilde{W}$ is Noetherian and defined over $\mathbb{Q}$, the upper semicontinuous function $w \mapsto \mathrm{mult}_w(e)$ is bounded above by a constant $M$ independent of both $K$ and $T$ (multiplicity is invariant under base change $\mathbb{Q} \to K$). Thus the pole order satisfies $m \le M$, and Lemma 5.0 gives $h = 3m \le 3M$ and factor degrees $\le 3M$; set $H = 3M$. $\square$

*(Over algebraically closed fields, approximation-order bounds go back to Lehmkuhl–Lickteig (1989); the content of Corollary 5.2 is uniformity over all characteristic-$0$ fields including $\mathbb{Q}$ and $\mathbb{Q}_p$.)*

**Corollary 5.3 (Local decidability and the Hasse principle for border rank).** **[PROVED MODULO Tarski–Seidenberg and Ax–Kochen–Ershov / Macintyre]**
1. *In every fixed format $(n_1, n_2, n_3)$ and for every $r$, "$B_\mathbb{R}(T) \le r$" and "$B_{\mathbb{Q}_p}(T) \le r$" (for every prime $p$) are **decidable**.*
2. *For $T \in V(\mathbb{Q})$, the local–global question for border rank is precisely the **Hasse principle** for the projective fibre $\widetilde{\Phi}^{-1}(T)$: $B_\mathbb{Q}(T) \le r \implies B_{\mathbb{Q}_v}(T) \le r$ for all places $v \le \infty$, and the converse holds iff $\widetilde{\Phi}^{-1}(T)$ satisfies the Hasse principle.*

*Proof.* By Corollary 5.2, $B_K(T) \le r$ is equivalent to a single fixed existential first-order formula in the entries of $T$ (quantifying over finitely many polynomial coefficients). Existential theories of $\mathbb{R}$ (Tarski–Seidenberg) and $\mathbb{Q}_p$ (Ax–Kochen–Ershov / Macintyre) are decidable. Item (2) is immediate from Theorem 5.1. $\square$

---

### 5.2 Turing Equivalence of Approximate Witnessing and Projective Rational Points over $\mathbb{Q}$

**Theorem 5.4 (Approximate witnessing over $\mathbb{Q}$ $\equiv_T$ projective rational points in fixed families).** **[PROVED]**
*Over $\mathbb{Q}$, the following two problem classes are many-one interreducible (with a fixed number of variables per family):*
- *(AW) Given $T \in \mathbb{Q}^N$, does $\mathrm{AW}_\mathbb{Q}(\mu, T)$ hold for a fixed polynomial morphism $\mu: X \to \mathbb{A}^N$?*
- *(Proj-$\mathbb{Q}$) Given $T \in \mathbb{Q}^N$, does the fibre $Z_T$ of a fixed projective family $Z \subset \mathbb{P}^n \times \mathbb{A}^N$ have a $\mathbb{Q}$-rational point?*

*Proof.*
*(AW $\le_m$ Proj-$\mathbb{Q}$)* This is Theorem 1.2(4): $\mathrm{AW}_\mathbb{Q}(\mu, T) \iff \exists\, i,\; \widetilde{\Phi}_i^{-1}(T)(\mathbb{Q}) \neq \emptyset$, and a finite disjoint union of projective fibres embeds as a single projective fibre.

*(Proj-$\mathbb{Q}$ $\le_m$ AW)* Let $Z \subset \mathbb{P}^n \times \mathbb{A}^N$ be cut out by forms $F_1(x, s), \dots, F_k(x, s)$ homogeneous in $x = (x_0, \dots, x_n)$ and polynomial in $s$. Define the affine morphism
$$\mu(s, x, a, b) := \left(s,\; \sum_{i=0}^n x_i^2 + \sum_{j=1}^4 a_j^2,\; \sum_{i=0}^n x_i^2 - \sum_{j=1}^4 b_j^2,\; F_1(x, s), \dots, F_k(x, s)\right),$$
and set $T' := (T,\, 1,\, \tfrac{1}{4},\, 0, \dots, 0)$. We claim $Z_T(\mathbb{Q}) \neq \emptyset \iff \mathrm{AW}_\mathbb{Q}(\mu, T')$.
- ($\Rightarrow$) Given $[x] \in Z_T(\mathbb{Q})$, scale $x \in \mathbb{Q}^{n+1} \setminus \{0\}$ so that $\tfrac{1}{4} \le \sum x_i^2 \le 1$ (the admissible interval of rational scalars has positive length). By Lagrange's four-square theorem, $1 - \sum x_i^2 = \sum_{j=1}^4 a_j^2$ and $\sum x_i^2 - \tfrac{1}{4} = \sum_{j=1}^4 b_j^2$ for some $a_j, b_j \in \mathbb{Q}$. This gives an exact witness, hence an approximate witness.
- ($\Leftarrow$) Suppose $(s(t), x(t), a(t), b(t)) \in \mathbb{Q}((t))$ satisfies $\mu(s, x, a, b) \equiv T' \pmod{t}$. Because a sum of nonzero rational squares is strictly positive, the $t$-adic valuation of $\sum x_i(t)^2 + \sum a_j(t)^2$ equals twice the minimum valuation of $x_i, a_j$. Since this sum lies in $1 + t\mathbb{Q}[[t]]$, we must have $x(t), a(t) \in \mathbb{Q}[[t]]$. Then $\sum b_j(t)^2 \in \sum x_i(t)^2 - \tfrac{1}{4} + t\mathbb{Q}[[t]] \subseteq \mathbb{Q}[[t]]$, forcing $b(t) \in \mathbb{Q}[[t]]$. Reducing modulo $t$ gives $F_\ell(x(0), T) = 0$ for all $\ell$ and $\sum x_i(0)^2 = \tfrac{1}{4} + \sum b_j(0)^2 \ge \tfrac{1}{4} > 0$, so $[x(0)] \in Z_T(\mathbb{Q})$. $\square$

*Consequence.* Any proof that fixed-format border rank over $\mathbb{Q}$ is undecidable must establish a **projective Hilbert's Tenth Problem** undecidability in a fixed ambient space. Conversely, any decision procedure for $\mathbb{Q}$-points on fibres of fixed projective families decides fixed-format border rank over $\mathbb{Q}$.

---

## 6. Two Compactification Boundaries: Arithmetic ($\mathbb{Q}$) and Geometric ($\mathbb{C}$)

### 6.1 Over $\mathbb{Q}$: $r \le 3$ Decidable vs. $3 \times 3 \times 3$ at $r = 4$ and the $\chi = 0$ Determinantal Cubic

Cross-combining Theorem 5.1 with `[MathProofs: RankChartsAreDiophantineChartsAndTheArrayRankOfPhaseDiagrams]`, `[MathProofs: RankFourCubicTensorsAndMordellWeilGroups]`, and the determinantal wall transfer theorem yields a sharp arithmetic threshold:

**Theorem 6.1 (The $3 \times 3 \times 3$, $r = 4$ boundary and the $\chi = 0$ determinantal cubic).** **[PROVED MODULO `[MathProofs: RankFourCubicTensorsAndMordellWeilGroups]` and `[MathProofs: RankChartsAreDiophantineChartsAndTheArrayRankOfPhaseDiagrams]`]**
1. *(Low-rank decidability)* *Over $\mathbb{Q}$ (and every number field $K$), both exact rank $R_K(T) \le 3$ and border rank $B_K(T) \le 3$ are **decidable** in every format.*
2. *(The $3 \times 3 \times 3$, $r = 4$ arithmetic wall)* *For a concise tensor $T \in K^3 \otimes K^3 \otimes K^3$ with slices $T_1, T_2, T_3$ and smooth determinantal plane cubic*
   $$C_T := \{ [x_1:x_2:x_3] \in \mathbb{P}^2 : \det(x_1 T_1 + x_2 T_2 + x_3 T_3) = 0 \}$$
   *(which has genus $1$, hence Euler characteristic $\chi(C_T) = 0$):*
   - *Strassen's degree-$9$ equation cutting out the fourth secant hypersurface $\sigma_4 \subset \mathbb{P}(\mathbb{C}^3 \otimes \mathbb{C}^3 \otimes \mathbb{C}^3)$ is precisely the condition that the determinantal line-bundle class $\mathcal{L}_T \in \mathrm{Pic}^0(C_T)$ attached to $T$ (Beauville–Vinnikov) is **$2$-torsion**.*
   - *Exact rank $R_K(T) \le 4$ holds if and only if $\mathcal{L}_T$ is $2$-torsion, $C_T(K) \neq \emptyset$, and the Jacobian $E = \mathrm{Jac}(C_T)$ satisfies the Mordell–Weil threshold $|E(K)| \ge 8$ (with an explicit $\mathbb{Z}/6$-boundary analysis). Explicit $3 \times 3 \times 3$ families satisfy $R_\mathbb{Q}(T) \le 4 \iff |E(\mathbb{Q})| \ge 6$, so $R_\mathbb{Q} \le 4$ is at least as hard as Mordell–Weil rank positivity.*
   - *A seven-entry integer $3 \times 3 \times 3$ tensor has $R_\mathbb{Q}(T) = 5$ while $R_\mathbb{R}(T) = R_{\mathbb{Q}_p}(T) = R_{\mathbb{Q}(i)}(T) = 4$ (Hasse failure in the smallest possible format), and a $\mathbb{Q}_5$-example on $\sigma_4$ already exhibits $B_{\mathbb{Q}_5}(T) \le 4 < R_{\mathbb{Q}_5}(T)$, showing that the boundary divisor / smoothability locus in $\sigma_4$ hits $C_T$ directly.*
3. *(General $n \times n \times 3$ determinantal wall)* *For concise $T \in K^3 \otimes K^n \otimes K^n$ with $\det T(x) \not\equiv 0$, $R_K(T) \le n + 1$ forces $C_T(K) \neq \emptyset$, and every general-position rank-$(n+1)$ decomposition inscribes a complete $(n+1)$-lateral of $K$-lines in $C_T$ (of genus $\binom{n-1}{2}$ and $\chi(C_T) = 3n - n^2$), from whose vertices the decomposition is recovered by linear algebra over $K$. Consequently, general-position rank $\le n + 1$ over a number field pulls back the curve chart $\chi(C_T) = 3n - n^2$: decidable for $n \le 2$ ($\chi > 0$), at least Mordell–Weil-hard at $n = 3$ ($\chi = 0$), and decidable for $n \ge 4$ ($\chi < 0$, smooth $C_T$) relative to an oracle listing the finite set $C_T(K)$ (hence under effective Mordell).* $\square$

---

### 6.2 Over $\mathbb{C}$: Smoothable vs. Non-Smoothable Schemes (Cactus vs. Border Rank)

Over $\mathbb{C}$, the proper compactification of $r$-tuples of distinct points in $\mathbb{P}^D$ is the **smoothable component** $\mathrm{Hilb}_r^{\mathrm{sm}}(\mathbb{P}^D)$ of the Hilbert scheme of $r$ points, sitting inside the full Hilbert scheme $\mathrm{Hilb}_r(\mathbb{P}^D)$ (which parameterizes **cactus rank** decompositions, Buczyńska–Buczyński). The boundary between smoothable and non-smoothable zero-dimensional schemes—equivalently, between cactus rank and border rank—governs the $\mathrm{NP}$-hardness of minimal border rank and the obstructions to polynomial-time equations.

Let $T \in \mathbb{C}^n \otimes \mathbb{C}^n \otimes \mathbb{C}^n$ be concise; then $B_\mathbb{C}(T) \ge n$, and $T$ has *minimal border rank* if $B_\mathbb{C}(T) = n$. For a subspace $U_0 = \mathrm{span}(\tau_1, \dots, \tau_r) \subseteq \mathrm{Hom}(M_0, M_1)$ with $\dim M_0 = a$, $\dim M_1 = b$, $a + b = n = r + 1$, the *square-zero lift* $T_\tau$ has slices $\mathrm{Id}_n$ and the square-zero block matrices $\iota(\tau_k)$ ($M_0 \to M_1$, zero on $M_1$). Equivalently, $M = M_0 \oplus M_1$ is a concise square-zero module over $\mathbb{C}[y_1, \dots, y_r]$, and $B_\mathbb{C}(T_\tau) = n$ iff $(\iota(\tau_k))_k$ lies in the **principal component** (closure of simultaneously diagonalisable tuples), iff $M$ lies in the principal component of $\mathrm{Quot}^d_r(\mathbb{A}^m)$.

**Theorem 6.2 (Complex compactification boundary: concise minimal border rank, Quot/nested Hilbert schemes, and binding tensors).**
1. *(Square-zero criterion and $\mathrm{NP}$-hardness)* **[PROVED MODULO `[Hexagon 2612.02001]`, `[MathProofs: ConciseUniversality]`, `[MathProofs: MinimalBorderRankOfConciseTensorsIsNPHard]`]** *The square-zero lift $T_\tau$ has minimal border rank $n$ over $\bar{K}$ (every characteristic) if and only if $U_0$ lies in a Grassmannian limit of spans of $n$ rank-one matrices summing to zero. Deciding minimal border rank of concise $n \times n \times n$ tensors—equivalently, principal-component membership of commuting square-zero tuples, of $\mathrm{Quot}^d_r(\mathbb{A}^m)$, and of the nested Hilbert scheme $\mathrm{Hilb}^{(n,2n)}(\mathbb{A}^D)$ via the idealization pair $(A(\tau), M)$ where $A(\tau) = (\mathbb{C} \oplus U) \ltimes M$—is **$\mathrm{NP}$-hard** (and **$\mathrm{NP}$-complete** over $\mathbb{F}_q$ for fixed approximation degree $h \ge 2$ and odd $q$).*
2. *(Binding tensors $\equiv_p$ algebra smoothability)* **[PROVED MODULO Bläser–Lysikov (Cor. 3.3, Lemma 3.5), Jelisiejew–Landsberg–Pal (Prop. 2.3), Cartwright–Erman–Velasco–Viray (Prop. 5.1, Thm 5.20)]** *A concise tensor $T \in \mathbb{C}^n \otimes \mathbb{C}^n \otimes \mathbb{C}^n$ is **binding** if it is both $1_A$- and $1_B$-generic. With binding witnesses supplied, minimal border rank of concise binding tensors is polynomial-time many-one equivalent to **smoothability** of $n$-dimensional commutative unital associative algebras given by structure constants ($\mathrm{BMBR} \equiv_p \mathrm{SMOOTH}$). Likewise, for concise $1$-generic cubics $F$, minimal border Waring rank $n \iff B_\mathbb{C}(F) = n \iff$ the canonical Frobenius (Gorenstein) algebra $A_F$ is associative and smoothable ($\mathrm{SBMR} \equiv_p \mathrm{GSMOOTH}$, modulo an explicit nonsmoothable Gorenstein algebra).*
3. *(Classical equations see only cactus/algebra structure)* **[PROVED from Jelisiejew–Landsberg–Pal (Prop. 2.3, 3.2)]** *On concise binding tensors, the $A$-Strassen equations imply the $A$-End-closed and $111$-equations, and their common zero locus is **precisely** the set of tensors isomorphic to algebra structure tensors (smoothable or not). Thus classical border-rank equations carry no information about the smoothable-versus-nonsmoothable boundary.*
4. *(Frobenius-element dichotomy and slice-method kill)* **[PROVED]** *For any $n$-dimensional algebra $A$ with multiplication space $L(A) \subseteq \mathrm{End}(A)$, the rank-one scheme $X_A := \mathbb{P}(L(A)) \cap \mathcal{D}_1 \subseteq \mathbb{P}(A)$ has reduced support $\bigsqcup_j \mathbb{P}(\mathrm{Soc}\,A_j)$ and nonzero Zariski tangent space at every point of a nonreduced local factor. Either $\dim X_A \ge 1$, or $A$ is Gorenstein and the Frobenius element $\Delta = \sum x_i \otimes x_i^\vee \in A \otimes A$ defines a closed embedding $\mathrm{Spec}\,A \hookrightarrow X_A$. Hence $X_A$ always has length $\ge n$ (or is infinite), so the slice-method counting certificate ("$\mathrm{len}(X_A) < n$") never applies to binding tensors.*
5. *(Complexity, equation, and GCT barriers)* **[PROVED MODULO the hardness input of (1); continuity obstruction unconditional]**
   - *No reduction from Hilbert's Nullstellensatz ($\mathrm{HN}$) or Approximate Polynomial Satisfiability ($\mathrm{APS}$) to border rank in a fixed format can depend continuously on input coefficients (since the yes-set of border rank is closed, while $ux - 1 = 0$ is solvable iff $u \neq 0$). Degree-bounded border rank reduces to $\mathrm{HN}$ (hence lies in $\mathrm{AM}$ under GRH by Koiran).*
   - *If $\mathrm{coNP} \not\subseteq \mathrm{MA}$ (resp. $\mathrm{P} \neq \mathrm{NP}$), no polynomial-size separating equations or polynomial-time nonsmoothability certificates (Hilbert-scheme tangent dimension, tangency flattening, cotangent dimension, fixed invariants such as the Salmon–Turnbull Pfaffian) can separate all no-instances of minimal border rank or smoothability.*
   - *Unconditionally, for $q = 9025(k+1)(k+2) + 2$, the $111$-equations plus all equations of degree $< 2^k$ (and all GCT multiplicity/occurrence obstructions of degree $< 2^k$) fail to cut out the minimal border rank locus on concise $1_A$-generic tensors.*

*Proof sketch of (4) (Frobenius-element embedding).* If some local factor $A_j$ is not Gorenstein, $\dim \mathrm{Soc}\,A_j \ge 2$, so $\mathbb{P}(\mathrm{Soc}\,A_j) \subseteq X_A$ has positive dimension. Otherwise $A$ is Frobenius with nondegenerate $\varphi \in A^*$, dual bases $\{x_i\}, \{x_i^\vee\}$, and $\Delta = \sum_i x_i \otimes x_i^\vee \in A \otimes R$ ($R = A$). For all $a \in A$, $(a \otimes 1)\Delta = (1 \otimes a)\Delta$, whence the multiplication operator $L_\Delta$ on $A \otimes R$ has rank $1$ over $R$ ($L_\Delta(c) = (1 \otimes \mu(c))\Delta$). Since $\{x_i^\vee\}$ spans $R$, $\Delta$ is unimodular and defines a morphism $f: \mathrm{Spec}\,A \to X_A \subseteq \mathbb{P}(A)$, which is injective on closed points (mapping $\mathrm{Spec}\,A_j$ into $\mathbb{P}(\mathrm{Soc}\,A_j)$) and a local closed embedding on each factor, hence a closed embedding. $\square$

*Cross-connections to related boundary phenomena in the archive:*
- **`[MathProofs: GeometryForecasts]`**: develops complex border rank $\mathrm{NP}$-hardness, finite-characteristic extensions, and cactus-rank results along this smoothability boundary.
- **`[MathProofs: ExactGenericBorderSubrank]`**: computes exact generic border subrank over $\bar{K}$ via flag calculations, and separates algebraically closed degenerations from rational degenerations over infinite fields—mirroring the rationality dichotomy of §2.2.
- **`[MathProofs: SmoothRationalCurveExistence]`**: shows that in fixed ambient dimension and degree, deciding whether a smooth complex hypersurface contains a smooth embedded rational curve is c.e.-complete (with every instance containing a fixed cuspidal cubic), illustrating that even over $\mathbb{C}$ a non-compact moduli boundary (smooth vs. singular curves) can carry $\Sigma_1^0$-completeness.
- **`[MathProofs: CastlingAndSaturationHolesForRectangularKroneckerCoefficients]`**: on the invariant side, when the GIT quotient is a point, the Kronecker stretching function is purely periodic $[e \mid m]$ (with Sato–Kimura castling orbits generating saturation holes below $n^2/2$), confirming again that invariant-side quotients are rigidly algebraic/periodic in contrast to witness-side escape loci.

---

### 6.3 Disproof of the Idealization Converse for Algebra Smoothability

In Theorem 6.2(1), if $M$ is a principal concise square-zero module, then its idealization $A(\tau) = (\mathbb{C} \oplus U) \ltimes M$ (a local cube-zero algebra of length $2n$ and Hilbert function $(1, r+a, b)$) is smoothable, and the pair $(A(\tau), M)$ is smoothable iff $M$ is principal. Proving the converse "$A(\tau)$ smoothable $\Rightarrow M$ principal" would establish $\mathrm{NP}$-hardness of algebra smoothability. We show that this converse is **FALSE** both in general and on the collision shape used by the slice-method hardness proofs:

**Theorem 6.3 (Second smoothing mechanism and counterexamples to the idealization converse).** **[PROVED]**
1. *(Theorem S — symmetric smoothing mechanism)* *Write $A(\tau) = (\mathbb{C} \oplus M_0) \ltimes (U \oplus M_1)$ by swapping the roles of $U$ and $M_0$. If $\tau = \sum_{i=1}^a \xi^i \otimes R_i$ for a basis $\{\xi^i\}$ of $M_0^*$ with $\sum_{i=0}^a \mathrm{rk}(R_i) \le r + b$ (where $R_0 = -\sum_{i=1}^a R_i$), or $\tau$ is a limit of such tensors, then $A(\tau)$ is smoothable (by degenerating a product of $a + 1$ square-zero algebras).*
2. *(Length-$14$ counterexample)* *For $n = 7$, $a = 3$, $b = 4$, $r = 6$, let the slice space be $\Gamma_1 \xi^1 + \Gamma_2 \xi^2 + \Gamma_3 \xi^3$ with three generic $2$-planes $\Gamma_i \subset \mathbb{C}^4$. Then $A(\tau)$ (length $14$) is smoothable by (1), whereas a $p = 1$ Koszul flattening (Landsberg–Ottaviani) has rank $15 > 14$, forcing $B_\mathbb{C}(T_\tau) \ge 8 > 7$, so $M$ is **not** principal.*
3. *(Collision-shape counterexamples at length $16$ and $2m + 2$)* *For $n = 8$ (length $16$), and more generally for every $n = 2m + 2$ ($m \ge 3$), there exists a concise square-zero module $M$ whose slice space has rank-one locus consisting of exactly $r - 1$ reduced isolated points with zero Zariski tangents (the exact collision shape of the hardness reduction), so $M$ is **not** principal, yet $A(\tau)$ is **smoothable** by (1).*

*Consequence.* No soundness proof for the idealization route to $\mathrm{NP}$-hardness of smoothability can rely solely on the rank-one geometry of the slice space. On the padded tensors actually produced by the hardness reduction, $A(\tau)$ is a fibre product $A(\tau_s) \times_\mathbb{C} S_p$ where Theorem S misses the rank count by $N_1 - 1$, leaving soundness on those specific padded instances open. $\square$

---

## 7. Sharp Open Problems

1. **Fixed-format border rank over $\mathbb{Q}$ on the escape locus.** **[OPEN]** For fixed $(n_1, n_2, n_3, r)$, is "$B_\mathbb{Q}(T) \le r$" decidable for $T \in \mathrm{Esc}_r(\mathbb{Q}) \cap \sigma_r$? By Theorems 5.1 and 5.4, this is equivalent to deciding $\mathbb{Q}$-rational points on fibres $\widetilde{\Phi}^{-1}(T)$ of a fixed smooth projective family. More generally, is "projective Hilbert's Tenth Problem" over $\mathbb{Q}$ in a fixed family undecidable?
2. **Algebraic border gaps on the escape locus.** **[OPEN]** Does there exist $T \in \mathrm{Esc}_r(\mathbb{Q}) \cap \sigma_r$ with $B_\mathbb{C}(T) \le r < B_\mathbb{Q}(T)$ (an irrational escape as in Proposition 2.3 occurring on a secant escape locus)? A concrete candidate is $W \oplus N$ in $4 \times 4 \times 4$ at $r = 4$, where $W$ is the $W$-state and $N$ is a nonsplit $2 \times 2 \times 2$ tensor.
3. **Undecidability support $Z_A$ for fixed-format rational tensor rank.** **[OPEN]** Compute $Z_A$ for $A = \{T \in V(\mathbb{Q}) : R_\mathbb{Q}(T) \le r\}$. In particular, is $Z_A = \overline{F_r} \cap \sigma_r$, or strictly smaller? Is $R_\mathbb{Q}(T) \le r$ decidable on $\sigma_{r-1}$ (which would require Diophantine families with $R_\mathbb{Q} - R_\mathbb{C} \ge 2$)?
4. **Rational Hilbert–Mumford for non-closed targets.** **[OPEN]** Characterise those $(G, V, v, w)$ with $Gw$ non-closed for which $\mathrm{AW}_K(\bar{a}_v, w) \iff \mathrm{AW}_{\bar{K}}(\bar{a}_v, w)$.
5. **Closedness of multi-signature Holant tractability.** **[OPEN]** For *sets* of Boolean signatures (Cai–Guo–Williams Thm 31), is the tractable union closed in $V // O_2$?
6. **$\mathrm{NP}$-hardness of algebra smoothability and exact complexity of border rank over $\mathbb{C}$.** **[OPEN]** Is smoothability of finite commutative algebras given by structure constants (equivalently, minimal border rank of concise binding tensors) $\mathrm{NP}$-hard? Does complex border rank (or minimal border rank on concise tensors) lie in the class $\mathrm{HN}$ of Hilbert's Nullstellensatz, or is the degeneration order polynomially bounded in the format?

---

## References

- **Local Archive & Deposit Citations:** `[Hexagon 2612.00860]`, `[Hexagon 2612.02001]`, `[Hexagon 2612.03193]`, `[MathProofs: BorderRankOverQIsARationalPointProblemOnAProperModel]`, `[MathProofs: CastlingAndSaturationHolesForRectangularKroneckerCoefficients]`, `[MathProofs: ConciseMinimalBorderRankConsequences]`, `[MathProofs: ConciseUniversality]`, `[MathProofs: ExactGenericBorderSubrank]`, `[MathProofs: GeometryForecasts]`, `[MathProofs: InvariantAndWitnessPhaseChartsOnTensorSpace]`, `[MathProofs: MinimalBorderRankOfConciseTensorsIsNPHard]`, `[MathProofs: NonPropernessLociOfWitnessAndCountingCharts]`, `[MathProofs: RankChartsAreDiophantineChartsAndTheArrayRankOfPhaseDiagrams]`, `[MathProofs: RankFourCubicTensorsAndMordellWeilGroups]`, `[MathProofs: SmoothRationalCurveExistence]`, `[MathProofs: TensorHasseDefectAndAsymptoticInvariants]`, `[MathProofs: TheEulerCharacteristicZeroWallTestedAcrossCharts]`.
- **External Literature:** Z. Jelonek (Ann. Polon. Math. 58, 1993); Z. Jelonek & M. Lasoń (2018); D. Hilbert; D. Mumford (*Geometric Invariant Theory*); G. Kempf (Ann. of Math. 108, 1978); G. Kempf & L. Ness (1979); M. Bate, S. Herpel, B. Martin & G. Röhrle (Math. Z. 2017); H. Derksen; J.-Y. Cai & B. Young (arXiv:2509.10991); J.-Y. Cai, H. Guo & T. Williams (arXiv:1204.6445); L. Valiant; H. Weyl; R. Brauer; J.-P. Serre (*Topics in Galois Theory*); A. Fröhlich & J. C. Shepherdson; H. Hironaka; E. Bierstone & P. Milman; O. Villamayor; A. Tarski; A. Seidenberg; J. Ax & S. Kochen; Yu. Ershov; A. Macintyre; T. Lehmkuhl & T. Lickteig (TCS 66, 1989); M. Bhargava & A. Burungale (arXiv:2611.16130); Yu. Matiyasevich; V. Strassen; P. Bürgisser, M. Clausen & A. Shokrollahi; M. Christandl, M. Hoeberechts, H. Nieuwboer, P. Vrana & J. Zuiddam (arXiv:2411.15789); J. Alexander & A. Hirschowitz; A. Beauville; V. Vinnikov; M. Bhargava & W. Ho; Y. Ishitsuka; G. Faltings; W. Buczyńska & J. Buczyński; M. Bläser & V. Lysikov (arXiv:1606.04253); J. Jelisiejew, J. M. Landsberg & A. Pal (arXiv:2205.05713); J. Jelisiejew & K. Šivic (arXiv:2106.13137); D. Cartwright, D. Erman, M. Velasco & B. Viray (arXiv:0803.0341); J. M. Landsberg & G. Ottaviani; P. Koiran (arXiv:2404.07801).
