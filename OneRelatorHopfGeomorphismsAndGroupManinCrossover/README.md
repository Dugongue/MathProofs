# One-Relator SQ-Universality, Fixed-Target Geomorphisms, and Logarithmic Free Spectra in the Group-Manin Hierarchy

> **Status**: Informal written proof, not independently audited; unconditional modulo the cited arXiv preprints (`arXiv:2612.13546`, `arXiv:2612.12762`, `arXiv:2612.13383`) and house facts.

---

## Summary of Main Results

This package establishes sharp, unconditional crossover theorems uniting three December 2026 group-theory preprints with the Manin project's noncommutative Diophantine hierarchy, fixed-target map-extension cutoffs (`hexagon:2612.00484`), and finite-variety word-equation complexity walls:

| Theorem | Input Preprint(s) | Core Statement | Status / Hypotheses |
|---|---|---|---|
| **Theorem 1A** (Amenable vs. SQ-Universal Quotient-Diophantine Dichotomy) | `arXiv:2612.13546` (Nyberg-Brodda) + Magnus (1932) | Every finitely generated subgroup $H$ of a one-relator group has decidable word problem, and the following are equivalent: (i) $H$ is non-amenable, (ii) $H$ is SQ-universal, (iii) $H^2_b(H,\mathbb{R})\neq 0$, (iv) $\dim_{\mathbb{R}} H^2_b(H,\mathbb{R})=\infty$, (v) $H$ is quotient-universal for all countable groups (realizing every $\Sigma^0_1$-complete group Diophantine degree and every finite-group word-map variety in quotients $H/N$). | Unconditional modulo `arXiv:2612.13546` |
| **Theorem 1B** (Unbounded-Genus Commutator Wall & Hyperbolic Shadow) | `arXiv:2612.13546` + Bavard (1991) + Epstein–Fujiwara (1997) + Bouarich (1995) + Dahmani–Guirardel (2010) | Every finitely presented non-amenable subgroup $H$ of a one-relator group satisfies $\dim_{\mathbb{R}} \widetilde{Q}(H)/\operatorname{Hom}(H,\mathbb{R})=\infty$, possesses $g\in [H,H]$ with $\operatorname{scl}_H(g)>0$, and has infinite commutator width $\operatorname{cw}(H)=\infty$ (yielding an unconditional fixed-genus obstruction for $\prod_{i=1}^m [x_i,y_i]=g^k$). Every ascending HNN extension of $F_r$ ($r\ge 2$) admits a finite-index subgroup $H_0$ simultaneously surjecting onto a non-elementary hyperbolic group $\Gamma$ with decidable $\operatorname{Th}_\exists(\Gamma)$ and satisfying $\operatorname{cw}(H_0)=\infty$. | Unconditional modulo `arXiv:2612.13546` |
| **Theorem 2A** ($\Sigma^0_1$-Completeness of Fixed-Target Geomorphism-Image Realizability) | `arXiv:2612.12762` (Hausmann) + Rabin (1958) + Mikhailova (1958) | For any closed oriented $n$-manifold $M$ ($n\ge 4$) with $\pi_1(M)\cong G$, a finitely generated subgroup $H=\langle S\rangle\le G$ is the image $\varphi(\Gamma)$ of a geomorphism $\varphi : \Gamma\to G$ toward $M$ iff $[G:H]<\infty$. Consequently, for $G=F_2\times F_2$ (or any $G$ containing $F_2\times F_2$ of finite index), the Fixed-Target Geomorphism-Image Realizability Problem is $\Sigma^0_1$-complete (contrasting with polynomial-time decidability for finitely generated abelian targets). | Unconditional |
| **Theorem 2B** (Undecidable Kernel-Triviality for Degree-$1$ Geomorphisms & Non-Hopfian Wildness Witness) | `arXiv:2612.12762` + `arXiv:2612.13546` | For *every* closed oriented $n$-manifold $M$ ($n\ge 4$), deciding whether a promised degree-$1$ geomorphism $\varphi : \Gamma\twoheadrightarrow\pi_1(M)$ is an isomorphism is $\Sigma^0_1$-hard (and $\Sigma^0_1$-complete on the free-product family $\pi_1(M)*P\twoheadrightarrow\pi_1(M)$). Combining `arXiv:2612.13546` and `arXiv:2612.12762`, $\mathrm{BS}(2,3)$ simultaneously witnesses SQ-universality, $\dim_{\mathbb{R}} H^2_b=\infty$, $\operatorname{cw}=\infty$, and non-Hopfian geomorphism realizability (impossible for any residually finite target). | Unconditional modulo `arXiv:2612.13546`, `arXiv:2612.12762` |
| **Theorem 3A** (Exponential-Polynomial Bit-Entropy Law & Spectral Gap) | `arXiv:2612.13383` (Xue–Yang–Yao) | For every nontrivial finite group $G$, the word-map bit-entropy $\log_2 f_G(n)$ satisfies $\log_2 f_G(n) = \sum_{k=1}^{|G|} Q_k(n)\, k^n$ for $n\ge N_0$ with $Q_k\in\mathbb{R}[n]$, hence $\log_2 f_G(n)=\Theta(n^{c(G)} d(G)^n)$ for a unique integer $d(G)\in\{1,\dots,|G|\}$ and $c(G)\in\mathbb{Z}_{\ge 0}$, ruling out all intermediate growth rates. Moreover, each $p$-adic valuation $v_p(f_G(n))$ satisfies a constant-coefficient linear recurrence over $\mathbb{Z}$. | Unconditional modulo `arXiv:2612.13383` |
| **Theorem 3B** (Nilpotent vs. Non-Nilpotent Spectral, Circuit, and Equation-Solvability Dichotomy) | `arXiv:2612.13383` + Goldmann–Russell (2002) | For every nontrivial finite group $G$: $G$ is nilpotent $\iff d(G)=1 \iff$ worst-case straight-line program (group-circuit) complexity $C_G(n)$ of $n$-ary word functions is polynomial ($O(n^c)$), whereas $G$ is non-nilpotent $\iff d(G)\ge 2 \iff C_G(n)=\Omega(n^{c(G)-1} d(G)^n)$ (unconditionally exponential), aligning exactly with the Goldmann–Russell $\mathrm{P}$ vs. $\mathrm{NP}$-complete dichotomy for $\mathsf{EQN}(G)$. Furthermore, $d(\mathbb{F}_p\rtimes C_q)\ge q$ for every prime $q$ and prime $p\equiv 1\pmod q$, so the integer growth base $d(G)$ is unbounded. | Unconditional modulo `arXiv:2612.13383` |

---

## 1. Pillar I: One-Relator SQ-Universality, Bounded Cohomology, and the Noncommutative Diophantine Hierarchy

### 1.1 Cited Results from `arXiv:2612.13546`

In `arXiv:2612.13546` (*"SQ-universality and bounded cohomology of subgroups of one-relator groups"*), Carl-Fredrik Nyberg-Brodda proves:

- **(NB-1)** Every ascending HNN extension of a finitely generated non-abelian free group virtually surjects onto a non-elementary hyperbolic group.
- **(NB-2)** *(Resolution of P. M. Neumann's 1969 Conjecture)* Every finitely generated subgroup of a one-relator group is either amenable or SQ-universal.
- **(NB-3)** *(Answer to Grigorchuk's 1996 Question)* Every non-amenable finitely generated subgroup of a one-relator group has infinite-dimensional second bounded cohomology $H^2_b(H, \mathbb{R})$.

Recall that a countable group $H$ is **SQ-universal** if every countable group $C$ embeds as a subgroup of a quotient $H/N$ of $H$.

---

### 1.2 Theorem 1A (Amenable vs. SQ-Universal Quotient-Diophantine Dichotomy)

**Theorem 1A.** *Let $G$ be a one-relator group and let $H \le G$ be a finitely generated subgroup. Then:*
1. *$H$ has a decidable word problem.*
2. *The following five conditions are equivalent:*
   - *(i) $H$ is non-amenable;*
   - *(ii) $H$ is SQ-universal;*
   - *(iii) $H^2_b(H, \mathbb{R}) \neq 0$;*
   - *(iv) $\dim_{\mathbb{R}} H^2_b(H, \mathbb{R}) = \infty$;*
   - *(v) $H$ is **quotient-universal for countable Diophantine and finite-variety degrees**: for every countable group $C$ (in particular, for every finitely presented group with $\Sigma^0_1$-complete word problem, every group with $\Sigma^0_1$-complete existential theory such as $\mathrm{Heis}_3(\mathbb{Z})$, the Higman universal finitely presented group $\mathcal{U}$, and every finite group $K$ of arbitrary logarithmic free-spectrum base $d(K)$), there exists $N \trianglelefteq H$ such that $C \hookrightarrow H/N$.*

**Proof.**

*Part 1.* By Magnus's theorem (1932), every one-relator group $G = \langle X \mid r = 1 \rangle$ has a decidable word problem. If $H = \langle w_1, \dots, w_m \rangle \le G$ is finitely generated, then to decide whether a word $u(y_1, \dots, y_m)$ in the generators of $H$ represents the identity of $H$, one substitutes $y_i \mapsto w_i$ and applies the word-problem decision procedure of $G$. Hence $H$ has a decidable word problem.

*Part 2.*
- **(i) $\Rightarrow$ (ii)** and **(i) $\Rightarrow$ (iv)**: Direct consequences of **(NB-2)** and **(NB-3)** (`arXiv:2612.13546`).
- **(iv) $\Rightarrow$ (iii)**: Immediate.
- **(iii) $\Rightarrow$ (i)**: By the classical vanishing theorem of Johnson (1972) and Trauber/Gromov (1982), every amenable group $A$ satisfies $H^n_b(A, \mathbb{R}) = 0$ for all $n \ge 1$. Taking the contrapositive at $n = 2$ gives $H^2_b(H, \mathbb{R}) \neq 0 \implies H$ is non-amenable.
- **(ii) $\Rightarrow$ (v)**: Immediate from the definition of SQ-universality, since all listed groups $C$ are countable.
- **(v) $\Rightarrow$ (i)**: Amenability is preserved under quotients and subgroups (von Neumann 1929; Day 1957). If $H$ were amenable, then for every normal subgroup $N \trianglelefteq H$, every subgroup $C \le H/N$ would be amenable. Taking $C = F_2$ (the free group of rank $2$, which is non-amenable) contradicts (v). Hence $H$ is non-amenable. $\square$

**Remark (Quotient-Diophantine Ignition).** If $C \hookrightarrow H/N$ is a subgroup with undecidable existential (Diophantine) theory $\operatorname{Th}_\exists(C)$ (for example, $C = \mathrm{Heis}_3(\mathbb{Z})$, whose existential theory interprets $(\mathbb{Z}, +, \cdot)$ via Mal'cev's commutator coding and is therefore $\Sigma^0_1$-complete by DPRM; or a Novikov–Boone finitely presented group with $\Sigma^0_1$-complete word problem), then the word problem or existential theory of $H/N$ with parameters from $C$ is automatically undecidable. Thus Theorem 1A separates finitely generated subgroups of one-relator groups cleanly into amenable subgroups (whose quotients remain forever amenable) and non-amenable subgroups (which simultaneously have decidable base word problem and quotient-universality for every countable Diophantine degree).

---

### 1.3 Theorem 1B (Unbounded-Genus Commutator Wall and Hyperbolic Shadow)

For a group $H$, let $\widetilde{Q}(H)$ denote the $\mathbb{R}$-vector space of **homogeneous quasimorphisms** $\phi : H \to \mathbb{R}$ (functions satisfying $\phi(g^k) = k \phi(g)$ for all $g \in H, k \in \mathbb{Z}$ and having finite defect $D(\phi) = \sup_{x, y \in H} |\phi(xy) - \phi(x) - \phi(y)| < \infty$). For $g \in [H, H]$, let $\operatorname{cl}_H(g)$ be the commutator length (the minimum $m \ge 0$ such that $g = \prod_{i=1}^m [x_i, y_i]$ has a solution in $H^{2m}$), $\operatorname{scl}_H(g) = \lim_{k \to \infty} \operatorname{cl}_H(g^k)/k$ the stable commutator length, and $\operatorname{cw}(H) = \sup_{g \in [H, H]} \operatorname{cl}_H(g)$ the commutator width of $H$.

**Theorem 1B.**
1. *(Unbounded-Genus Commutator Wall for Finitely Presented Non-Amenable Subgroups of One-Relator Groups)* Let $H$ be any **finitely presented** non-amenable subgroup of a one-relator group $G$. Then:
   - $\dim_{\mathbb{R}} \widetilde{Q}(H) / \operatorname{Hom}(H, \mathbb{R}) = \infty$;
   - there exists $g \in [H, H]$ with $\operatorname{scl}_H(g) > 0$;
   - $\operatorname{cw}(H) = \infty$, and for every fixed genus $m \ge 1$ the commutator equation
     $$[x_1, y_1][x_2, y_2] \cdots [x_m, y_m] = g^k$$
     has **no solution** in $H^{2m}$ whenever $k > m / \operatorname{scl}_H(g)$.
2. *(Decidable Hyperbolic Shadow with Unbounded Commutator Width for Ascending HNN Extensions of $F_r$)* Let $H = \langle F_r, t \mid t w t^{-1} = \varphi(w)\ (w \in F_r) \rangle$ be any ascending HNN extension of a finitely generated non-abelian free group $F_r$ ($r \ge 2$) by an injective endomorphism $\varphi : F_r \hookrightarrow F_r$. Then $H$ admits a finite-index subgroup $H_0 \le H$ such that:
   - $H_0$ surjects onto a non-elementary hyperbolic group $\Gamma$ whose existential (Diophantine) theory $\operatorname{Th}_\exists(\Gamma)$ (with constants) is **decidable**; and
   - $H_0$ is finitely presented with $\dim_{\mathbb{R}} H^2_b(H_0, \mathbb{R}) = \infty$, $\dim_{\mathbb{R}} \widetilde{Q}(H_0)/\operatorname{Hom}(H_0, \mathbb{R}) = \infty$, and $\operatorname{cw}(H_0) = \infty$.

**Proof.**

*Part 1.* By **(NB-3)** (`arXiv:2612.13546`), $\dim_{\mathbb{R}} H^2_b(H, \mathbb{R}) = \infty$. Recall the canonical exact sequence relating homogeneous quasimorphisms and bounded cohomology (e.g., Frigerio, *Bounded Cohomology of Discrete Groups*, Theorem 2.10):
$$0 \longrightarrow \operatorname{Hom}(H, \mathbb{R}) \longrightarrow \widetilde{Q}(H) \xrightarrow{\;d\;} H^2_b(H, \mathbb{R}) \xrightarrow{\;c\;} H^2(H, \mathbb{R}),$$
where $c$ is the comparison map. Since $H$ is finitely presented, $H$ admits a classifying space $K(H, 1)$ with finite $2$-skeleton, so $\dim_{\mathbb{R}} H^2(H, \mathbb{R}) < \infty$. Because $\dim_{\mathbb{R}} H^2_b(H, \mathbb{R}) = \infty$, it follows that
$$\dim_{\mathbb{R}} \big(\widetilde{Q}(H) / \operatorname{Hom}(H, \mathbb{R})\big) = \dim_{\mathbb{R}} \ker(c) = \infty.$$

In particular, there exists a homogeneous quasimorphism $\phi \in \widetilde{Q}(H) \setminus \operatorname{Hom}(H, \mathbb{R})$, with $D(\phi) > 0$. We verify that $\phi$ cannot vanish identically on $[H, H]$: for any $x, y \in H$ and any integer $n \ge 1$, the element $c_n := (x^n y^n)^{-1} (xy)^n$ lies in $[H, H]$ (as its image in $H/[H, H]$ is trivial), so $(xy)^n = x^n y^n c_n$. Applying the defect inequality $|\phi(uv) - \phi(u) - \phi(v)| \le D(\phi)$ twice yields
$$|\phi((xy)^n) - \phi(x^n) - \phi(y^n) - \phi(c_n)| \le 2 D(\phi).$$
If $\phi([H, H]) = \{0\}$, then $\phi(c_n) = 0$ and by homogeneity $n \, |\phi(xy) - \phi(x) - \phi(y)| \le 2 D(\phi)$ for all $n \ge 1$. Dividing by $n$ and letting $n \to \infty$ forces $\phi(xy) = \phi(x) + \phi(y)$ for all $x, y \in H$, contradicting $\phi \notin \operatorname{Hom}(H, \mathbb{R})$.

Hence there exists $g \in [H, H]$ with $\phi(g) \neq 0$. By Bavard's Duality Theorem (1991),
$$\operatorname{scl}_H(g) = \sup_{\psi \in \widetilde{Q}(H) \setminus \operatorname{Hom}(H, \mathbb{R})} \frac{|\psi(g)|}{2 D(\psi)} \ge \frac{|\phi(g)|}{2 D(\phi)} > 0.$$
Since $\operatorname{cl}_H$ is subadditive ($\operatorname{cl}_H(g^{jk}) \le j \operatorname{cl}_H(g^k)$), we have $\operatorname{cl}_H(g^k) \ge k \operatorname{scl}_H(g)$ for every $k \ge 1$. Therefore $\operatorname{cw}(H) \ge \sup_{k \ge 1} \operatorname{cl}_H(g^k) = \infty$, and for any fixed $m \ge 1$, if $k > m / \operatorname{scl}_H(g)$ then $\operatorname{cl}_H(g^k) > m$, so $[x_1, y_1] \cdots [x_m, y_m] = g^k$ has no solution in $H^{2m}$.

*Part 2.* By **(NB-1)** (`arXiv:2612.13546`), $H$ has a finite-index subgroup $H_0 \le H$ with an epimorphism $\pi : H_0 \twoheadrightarrow \Gamma$ onto a non-elementary hyperbolic group $\Gamma$.
- By Dahmani–Guirardel (2010) (extending Makanin 1982, Razborov 1985, and Rips–Sela 1995), the existential (Diophantine) theory $\operatorname{Th}_\exists(\Gamma)$ with constants of every hyperbolic group $\Gamma$ is decidable.
- By Epstein–Fujiwara (1997), every non-elementary hyperbolic group $\Gamma$ satisfies $\dim_{\mathbb{R}} H^2_b(\Gamma, \mathbb{R}) = \infty$. By Bouarich's injectivity theorem (1995), any epimorphism $\pi : H_0 \twoheadrightarrow \Gamma$ induces an injection $\pi^* : H^2_b(\Gamma, \mathbb{R}) \hookrightarrow H^2_b(H_0, \mathbb{R})$, so $\dim_{\mathbb{R}} H^2_b(H_0, \mathbb{R}) = \infty$.
- Since $H$ is finitely presented ($r + 1$ generators and $r$ relators) and $[H : H_0] < \infty$, $H_0$ is finitely presented by the Reidemeister–Schreier theorem, so $\dim_{\mathbb{R}} H^2(H_0, \mathbb{R}) < \infty$. Repeating the exact argument of Part 1 for $H_0$ gives $\dim_{\mathbb{R}} \widetilde{Q}(H_0)/\operatorname{Hom}(H_0, \mathbb{R}) = \infty$ and $\operatorname{cw}(H_0) = \infty$. $\square$

**Remark (The Manin Two-Keys Contrast in Noncommutative Groups).** Theorem 1B sharply separates the two ignition mechanisms in noncommutative group Diophantine theory:
- **Arithmetic / Bounded-Generation Key** (e.g., $\mathrm{SL}_n(\mathbb{Z})$ for $n \ge 3$): finite commutator width, $H^2_b = 0$ (Burger–Monod), and $\Sigma^0_1$-complete existential theory via direct interpretation of $(\mathbb{Z}, +, \cdot)$.
- **Hyperbolic / Free-Like Key** (finitely presented non-amenable subgroups of one-relator groups): $\dim_{\mathbb{R}} H^2_b = \infty$, unbounded genus wall $\operatorname{cw} = \infty$, decidable hyperbolic shadows, and SQ-universal quotient explosion.

---

## 2. Pillar II: Fixed-Target Geomorphisms, Hopf Rigidity, and the Manin Map-Extension Cutoff

### 2.1 Cited Framework and Results from `arXiv:2612.12762`

In `arXiv:2612.12762` (*"On geomorphisms with a fixed target and Hopf problems"*), J.-C. Hausmann studies the following fixed-target geometric realization problem:

- **(H-1)** Let $\varphi : \Gamma \to G$ be a homomorphism between finitely presented groups and let $M$ be a closed oriented $n$-manifold with $\pi_1(M) \cong G$. Then $\varphi$ is a **geomorphism toward $M$** if there exists a closed oriented $n$-manifold $N$ with $\pi_1(N) \cong \Gamma$ and a continuous map $f : N \to M$ of nonzero degree ($\deg(f) \neq 0$) such that $\pi_1(f) = \varphi$.
- **(H-2)** Hausmann establishes necessary and sufficient conditions for $\varphi$ to be a geomorphism toward $M$, and proves that the historical non-Hopfian epimorphisms (in particular, Baumslag–Solitar's non-Hopfian epimorphism $\mathrm{BS}(2, 3) \twoheadrightarrow \mathrm{BS}(2, 3)$ and Higman's non-Hopfian epimorphism) are geomorphisms.

In the Manin programme (`hexagon:2612.00484`), fixed-target map-extension and morphism-solvability problems sit at the sharp cutoff between decidability and $\Sigma^0_1$-completeness. We establish two exact complexity cutoffs for fixed-target geomorphisms.

---

### 2.2 Theorem 2A ($\Sigma^0_1$-Completeness of Fixed-Target Geomorphism-Image Realizability)

Fix a closed oriented $n$-manifold $M$ ($n \ge 4$) with $\pi_1(M) \cong G$. Define the **Fixed-Target Geomorphism-Image Realizability Problem** $\mathsf{GeomImg}(M)$:
- *Input*: A finite tuple $S = (g_1, \dots, g_r)$ of elements of $G$ (given as words in a fixed finite presentation of $G$).
- *Question*: Does there exist a finitely presented group $\Gamma$ and a geomorphism $\varphi : \Gamma \to G$ toward $M$ with image $\varphi(\Gamma) = \langle S \rangle$?

**Theorem 2A.**
1. *(Exact Finite-Index Criterion)* For every closed oriented $n$-manifold $M$ ($n \ge 4$) with $\pi_1(M) \cong G$ and every finite subset $S \subset G$,
   $$S \in \mathsf{GeomImg}(M) \iff [G : \langle S \rangle] < \infty.$$
2. *(Decidable Abelian Regime)* If $G = \pi_1(M)$ is finitely generated abelian (e.g., $M = T^n$), then $\mathsf{GeomImg}(M)$ is decidable in polynomial time.
3. *($\Sigma^0_1$-Complete Cutoff)* If $G = \pi_1(M)$ contains $F_2 \times F_2$ as a finite-index subgroup (in particular, for any closed oriented $n$-manifold $M$, $n \ge 4$, with $\pi_1(M) \cong F_2 \times F_2$), then $\mathsf{GeomImg}(M)$ is **$\Sigma^0_1$-complete**.

**Proof.**

*Part 1.*
- $(\Rightarrow)$ Suppose $\varphi : \Gamma \to G$ is a geomorphism toward $M$ with $\varphi(\Gamma) = H := \langle S \rangle$, realized by a continuous map $f : N \to M$ between closed oriented $n$-manifolds with $\deg(f) \neq 0$ and $\pi_1(f) = \varphi$. Let $p : \widetilde{M}_H \to M$ be the connected covering space corresponding to $H = f_*(\pi_1(N)) \le \pi_1(M) = G$. By the lifting criterion, $f$ lifts to a continuous map $\tilde{f} : N \to \widetilde{M}_H$ with $p \circ \tilde{f} = f$. If $[G : H] = \infty$, then $\widetilde{M}_H$ is a non-compact connected $n$-manifold, so $H_n(\widetilde{M}_H; \mathbb{Z}) = 0$. Consequently,
  $$f_*([N]) = p_*(\tilde{f}_*([N])) = p_*(0) = 0 \in H_n(M; \mathbb{Z}) \cong \mathbb{Z},$$
  contradicting $\deg(f) \neq 0$. Thus $[G : H] < \infty$.
- $(\Leftarrow)$ Conversely, suppose $d := [G : H] < \infty$. Since $G$ is finitely presented and $[G : H] < \infty$, $H$ is finitely presented by the Reidemeister–Schreier theorem. The corresponding $d$-sheeted covering space $p : \widetilde{M}_H \to M$ is a closed oriented $n$-manifold with $\pi_1(\widetilde{M}_H) \cong H$, $\deg(p) = d > 0$, and $\pi_1(p)$ equal to the inclusion $\iota : H \hookrightarrow G$. Thus $\iota : H \hookrightarrow G$ is a geomorphism toward $M$ with image $H = \langle S \rangle$.

*Part 2.* If $G \cong \mathbb{Z}^k \oplus T$ ($T$ finite), then $[G : \langle S \rangle] < \infty$ holds if and only if the images of $S$ in $\mathbb{Q}^k = G \otimes_{\mathbb{Z}} \mathbb{Q}$ span $\mathbb{Q}^k$, which is decidable in polynomial time by Gaussian elimination.

*Part 3.*
- **Membership in $\Sigma^0_1$**: For any finitely presented group $G$ and finite subset $S \subset G$, $[G : \langle S \rangle] < \infty$ is semi-decidable by Todd–Coxeter coset enumeration (which terminates if and only if $[G : \langle S \rangle] < \infty$).
- **$\Sigma^0_1$-hardness**: Let $Q$ be a fixed finitely presented infinite group with $\Sigma^0_1$-complete word problem (Novikov 1955; Boone 1958). By Rabin's construction (1958), there is a fixed integer $m \ge 2$ and a computable map sending each word $w \in Q$ to a finite presentation $P_w = \langle a_1, \dots, a_m \mid R_w \rangle$ (with the same $m$ generators for all $w$) such that:
  - if $w = 1$ in $Q$, then $P_w = \{1\}$;
  - if $w \neq 1$ in $Q$, then $Q \hookrightarrow P_w$, so $|P_w| = \infty$.

  Consider the Mikhailova subgroup (Mikhailova 1958)
  $$M_{P_w} := \{ (u, v) \in F_m \times F_m \mid u =_{P_w} v \} \le F_m \times F_m,$$
  which is generated by the explicitly computable finite set
  $$S_w := \{ (a_j, a_j) : 1 \le j \le m \} \cup \{ (r, 1) : r \in R_w \} \subset F_m \times F_m.$$
  The map $(u, v) \mapsto \overline{u v^{-1}} \in P_w$ induces a bijection between the cosets $(F_m \times F_m) / M_{P_w}$ and $P_w$, so $[F_m \times F_m : M_{P_w}] = |P_w|$.

  Now fix an embedding $F_m \hookrightarrow F_2$ of finite index $m - 1$ (e.g., the kernel of a surjection $F_2 \twoheadrightarrow \mathbb{Z}/(m-1)\mathbb{Z}$), giving an embedding $F_m \times F_m \hookrightarrow F_2 \times F_2$ of finite index $(m - 1)^2$. Since $F_2 \times F_2 \le G$ has finite index $D := [G : F_2 \times F_2] < \infty$, viewing $S_w$ inside $G$ yields
  $$[G : \langle S_w \rangle] = D (m - 1)^2 |P_w|.$$
  Therefore, by Part 1,
  $$S_w \in \mathsf{GeomImg}(M) \iff [G : \langle S_w \rangle] < \infty \iff |P_w| < \infty \iff P_w = \{1\} \iff w = 1 \text{ in } Q.$$
  Since the word problem for $Q$ is $\Sigma^0_1$-complete, $\mathsf{GeomImg}(M)$ is $\Sigma^0_1$-complete. (Note that closed oriented $n$-manifolds $M$ with $\pi_1(M) \cong F_2 \times F_2$ exist for every $n \ge 4$, by $1$-surgery on $\#_4 (S^1 \times S^{n-1})$ along the $4$ commutator relators.) $\square$

---

### 2.3 Theorem 2B (Undecidable Kernel-Triviality for Degree-$1$ Geomorphisms and Non-Hopfian Wildness)

**Theorem 2B.**
1. *(Universal Undecidability of Kernel-Triviality for Degree-$1$ Geomorphisms)* Let $M$ be **any** closed oriented $n$-manifold ($n \ge 4$) with $\pi_1(M) \cong G$. For any finite presentation of a group $P$, the projection $\varphi_P : G * P \twoheadrightarrow G$ ($\varphi_P|_G = \mathrm{id}_G$, $\varphi_P|_P = 1$) is **always** a degree-$1$ geomorphism toward $M$. Yet deciding whether a promised degree-$1$ geomorphism $\varphi : \Gamma \twoheadrightarrow G$ toward $M$ is an isomorphism ($\ker \varphi = \{1\}$) is **$\Sigma^0_1$-hard** (and $\Sigma^0_1$-complete on the free-product family $\{G * P \twoheadrightarrow G\}$).
2. *(Simultaneous Wildness Witness: Crossing `arXiv:2612.13546` $\times$ `arXiv:2612.12762`)*
   - If $G = \pi_1(M)$ is **residually finite** (e.g., $G$ finitely generated abelian, free, surface, nilpotent, or linear over a field), then $G$ is Hopfian (Mal'cev 1940), so **no** non-injective surjective geomorphism $\varphi : G \twoheadrightarrow G$ toward $M$ exists.
   - By contrast, the one-relator group $G = \mathrm{BS}(2, 3) = \langle a, t \mid t a^2 t^{-1} = a^3 \rangle$ simultaneously witnesses **all four** Manin wildness phenomena:
     1. It has decidable word problem (Magnus 1932), yet is **SQ-universal** (`arXiv:2612.13546`, Theorem 1A);
     2. It has $\dim_{\mathbb{R}} H^2_b(\mathrm{BS}(2, 3), \mathbb{R}) = \infty$ (`arXiv:2612.13546`);
     3. It has $\dim_{\mathbb{R}} \widetilde{Q}(\mathrm{BS}(2, 3))/\operatorname{Hom} = \infty$ and **infinite commutator width** $\operatorname{cw}(\mathrm{BS}(2, 3)) = \infty$ (Theorem 1B); and
     4. Its Baumslag–Solitar non-Hopfian epimorphism $\varphi : \mathrm{BS}(2, 3) \twoheadrightarrow \mathrm{BS}(2, 3)$ is a **geomorphism** toward a closed oriented manifold $M$ with $\pi_1(M) \cong \mathrm{BS}(2, 3)$ (`arXiv:2612.12762`), generating an infinite strictly ascending tower of nontrivial normal subgroups $\{1\} \subsetneq \ker(\varphi) \subsetneq \ker(\varphi^2) \subsetneq \cdots$ with $\mathrm{BS}(2, 3)/\ker(\varphi^k) \cong \mathrm{BS}(2, 3)$.

**Proof.**

*Part 1.* For any finitely presented group $P$ and any $n \ge 4$, standard $1$-surgery on a connected sum of copies of $S^1 \times S^{n-1}$ produces a closed oriented $n$-manifold $N_P$ with $\pi_1(N_P) \cong P$. Forming the connected sum $N := M \# N_P$, Seifert–van Kampen (since $S^{n-1}$ is simply connected for $n \ge 4$) gives $\pi_1(N) \cong G * P$. The collapse map $f : M \# N_P \to M$ crushing $N_P \setminus D^n$ to a point has $\deg(f) = 1$ and $\pi_1(f) = \varphi_P$. Thus $\varphi_P$ is always a degree-$1$ geomorphism toward $M$.

Now $\ker(\varphi_P) = \{1\}$ holds if and only if $P = \{1\}$. Applying this to the Rabin family $P_w$ from the proof of Theorem 2A ($P_w = \{1\} \iff w = 1$ in $Q$) shows that deciding $\ker(\varphi_P) = \{1\}$ is $\Sigma^0_1$-hard (and $\Sigma^0_1$-complete on the family $\{G * P \twoheadrightarrow G\}$, since $P = \{1\}$ is $\Sigma^0_1$ by enumerating derivations of the generators of $P$ from its relators).

*Part 2.* If $G$ is finitely generated and residually finite, Mal'cev's theorem (1940) implies $G$ is Hopfian: every epimorphism $G \twoheadrightarrow G$ is an isomorphism, so no non-Hopfian geomorphism with target $G$ exists. For $G = \mathrm{BS}(2, 3)$, $G$ is a finitely presented one-relator group that is non-amenable: by Britton's lemma in the HNN presentation $\mathrm{BS}(2, 3) = \langle a, t \mid t a^2 t^{-1} = a^3 \rangle$, since $a^{\pm 1} \notin \langle a^2 \rangle \cup \langle a^3 \rangle$, no nontrivial reduced word in $x = t$ and $y = a t a^{-1}$ contains a $t$-pinch (every transition between a power of $x$ and a power of $y$ inserts $a^{\pm 1}$ between two $t$-letters), so $\langle t, a t a^{-1} \rangle \cong F_2$ and hence $\mathrm{BS}(2, 3)$ is non-amenable. Applying Theorems 1A, 1B (via `arXiv:2612.13546`) and **(H-2)** (`arXiv:2612.12762`) gives (1)–(4). Since $\varphi$ is surjective and $\ker \varphi \neq \{1\}$, induction on $k$ shows $\ker(\varphi^k) \subsetneq \ker(\varphi^{k+1})$ (if $x \in \ker(\varphi^k) \setminus \ker(\varphi^{k-1})$ and $y \in G$ satisfies $\varphi(y) = x$, then $y \in \ker(\varphi^{k+1}) \setminus \ker(\varphi^k)$). $\square$

---

## 3. Pillar III: Logarithmic Free Spectra of Finite Groups and Word-Equation Complexity Walls

### 3.1 Cited Results from `arXiv:2612.13383`

For a finite group $G$, let $f_G(n) := |F_n(\mathrm{Var}(G))|$ denote the order of the relatively free group of rank $n$ in the variety $\mathrm{Var}(G)$ generated by $G$ (equivalently, the number of distinct $n$-ary word functions $G^n \to G$). In `arXiv:2612.13383` (*"The logarithmic free spectrum of a finite group"*), Guangqi Xue, Jiang Yang, and Rongyan Yao prove:

- **(XYY-1)** *(Resolution of Kourovka Notebook Problem 21.102)* For every finite group $G$, $(\log f_G(n))^{1/n}$ converges to an integer $d(G)$. For nontrivial $G$, the ratio $\log f_G(n+1) / \log f_G(n)$ converges to the same integer $d(G)$.
- **(XYY-2)** More precisely, for each prime $p$ dividing $|G|$, the generating function
  $$\Phi_{G, p}(z) := \sum_{n=0}^{\infty} v_p(f_G(n)) \, z^n$$
  is a **rational function** of $z$ whose poles all lie among $\{1/k : 1 \le k \le |G|\}$.

---

### 3.2 Theorem 3A (Exact Exponential-Polynomial Bit-Entropy Law and Spectral Gap)

**Theorem 3A.** *Let $G$ be a nontrivial finite group. Then:*
1. *(Exact Bit-Entropy Expansion)* *There exist an integer $N_0 \ge 0$ and polynomials $P_{p, k}(n) \in \mathbb{Q}[n]$ (for each prime $p \mid |G|$ and each $k \in \{1, \dots, |G|\}$) such that for all $n \ge N_0$,*
   $$v_p(f_G(n)) = \sum_{k=1}^{|G|} P_{p, k}(n) \, k^n, \qquad \log_2 f_G(n) = \sum_{k=1}^{|G|} Q_k(n) \, k^n,$$
   *where $Q_k(n) := \sum_{p \mid |G|} P_{p, k}(n) \log_2 p \in \mathbb{R}[n]$.*
2. *(Exact Asymptotics & No-Intermediate-Growth Gap)* *The Xue–Yang–Yao integer limit $d(G) \in \{1, \dots, |G|\}$ equals $\max \{ k : Q_k \not\equiv 0 \}$, and*
   $$\log_2 f_G(n) = \Theta\!\left(n^{c(G)} \, d(G)^n\right),$$
   *where $c(G) := \max \{ \deg(P_{p, d(G)}) : p \mid |G| \} \in \mathbb{Z}_{\ge 0}$. In particular, no finite group can have intermediate word-map bit-entropy: either $d(G) = 1$ (polynomial bit-entropy $\Theta(n^{c(G)})$) or $d(G) \ge 2$ (exponential bit-entropy $\Omega(2^n)$).*
3. *(Linear-Recurrence Computability)* *For each prime $p \mid |G|$, the sequence $(v_p(f_G(n)))_{n \ge 0}$ satisfies a constant-coefficient linear recurrence over $\mathbb{Z}$ of bounded order, and hence the exact prime factorization of $f_G(n)$ is computable in time polynomial in $n$.*

**Proof.**

*Part 1.* By **(XYY-2)** (`arXiv:2612.13383`), $\Phi_{G, p}(z) \in \mathbb{Q}(z)$ has all its poles in $\{1/k : 1 \le k \le |G|\}$. Partial-fraction decomposition over $\mathbb{Q}$ writes
$$\Phi_{G, p}(z) = R_p(z) + \sum_{k=1}^{|G|} \sum_{j=1}^{m_{p, k}} \frac{c_{p, k, j}}{(1 - k z)^j}$$
with $R_p(z) \in \mathbb{Q}[z]$ and $c_{p, k, j} \in \mathbb{Q}$. Using $(1 - kz)^{-j} = \sum_{n=0}^{\infty} \binom{n+j-1}{j-1} k^n z^n$, for all $n > \deg(R_p)$ we obtain $v_p(f_G(n)) = \sum_{k=1}^{|G|} P_{p, k}(n) k^n$ with $P_{p, k}(n) = \sum_{j=1}^{m_{p, k}} c_{p, k, j} \binom{n+j-1}{j-1} \in \mathbb{Q}[n]$. Since $f_G(n) = \prod_{p \mid |G|} p^{v_p(f_G(n))}$, taking $\log_2$ gives $\log_2 f_G(n) = \sum_{k=1}^{|G|} Q_k(n) k^n$.

*Part 2.* Since $f_G(n) \ge |G|^n > 1$ for nontrivial $G$, at least one $P_{p, k}$ is nonzero. Let $d := \max \{ k \in \{1, \dots, |G|\} : \exists\, p \mid |G|,\ P_{p, k} \not\equiv 0 \}$ and $c := \max \{ \deg(P_{p, d}) : p \mid |G| \}$. Because $v_p(f_G(n)) \ge 0$ for all $n$, the leading coefficient of $P_{p, d}(n)$ (whenever $\deg(P_{p, d}) = c$) must be strictly positive, and hence the leading coefficient of $Q_d(n)$ is strictly positive (as $\log_2 p > 0$ for every prime $p$). Therefore $\log_2 f_G(n) = \Theta(n^c d^n)$, which yields $\lim_{n \to \infty} (\log f_G(n))^{1/n} = d = d(G)$. Since $d(G) \in \mathbb{Z}_{\ge 1}$, either $d(G) = 1$ or $d(G) \ge 2$, ruling out all intermediate growth rates.

*Part 3.* A rational generating function with denominator dividing $\prod_{k=1}^{|G|} (1 - k z)^{m_{p, k}} \in \mathbb{Z}[z]$ corresponds to a constant-coefficient linear recurrence over $\mathbb{Z}$ of order $L_p = \sum_k m_{p, k}$ (after a finite initial transient). Evaluating the $n$-th term via binary exponentiation of the $L_p \times L_p$ companion matrix requires $O(\log n)$ matrix multiplications on integers of bit-length $O(n)$, hence $\mathrm{poly}(n)$ bit operations. $\square$

---

### 3.3 Theorem 3B (Nilpotent vs. Non-Nilpotent Spectral, Circuit, and Equation-Solvability Dichotomy)

Define a **group straight-line program (group circuit)** of size $L$ in $n$ variables $x_1, \dots, x_n$ as a sequence of $L$ instructions, each either inverting a previous wire/input or multiplying two previous wires/inputs. Let $C_G(n)$ be the minimum $L$ such that every $n$-ary word function $w \in F_n(\mathrm{Var}(G))$ is computed by a group circuit of size at most $L$.

**Theorem 3B.** *Let $G$ be a nontrivial finite group. Then:*
1. *(Unconditional Spectral–Circuit Dichotomy)* *The following are equivalent:*
   - *(i) $G$ is nilpotent;*
   - *(ii) The Xue–Yang–Yao integer growth base satisfies $d(G) = 1$;*
   - *(iii) $C_G(n) = O(n^c)$ is polynomial in $n$ (where $c$ is the nilpotency class of $G$).*
   *Equivalently, $G$ is non-nilpotent if and only if $d(G) \ge 2$, in which case $C_G(n)$ is unconditionally exponential:*
   $$C_G(n) = \Omega\!\left(n^{c(G) - 1} \, d(G)^n\right).$$
2. *(Alignment with the Goldmann–Russell Equation-Solvability Dichotomy)* *Assuming $\mathrm{P} \neq \mathrm{NP}$, conditions (i)–(iii) are also equivalent to:*
   - *(iv) The Equation Solvability Problem $\mathsf{EQN}(G)$ (deciding solvability of finite systems of equations with constants over $G$) lies in $\mathrm{P}$ (Goldmann–Russell 2002: $\mathsf{EQN}(G) \in \mathrm{P}$ for nilpotent $G$, and $\mathsf{EQN}(G)$ is $\mathrm{NP}$-complete for non-nilpotent $G$).*
3. *(Unboundedness of the Integer Growth Base)* *For every prime $q$ and every prime $p \equiv 1 \pmod q$ (infinitely many exist by Dirichlet's theorem), the metacyclic group $G_{p, q} := \mathbb{F}_p \rtimes C_q$ (with $C_q$ acting faithfully on $\mathbb{F}_p$) satisfies $d(G_{p, q}) \ge q$. Hence $\{ d(G) : G \text{ finite} \}$ is unbounded.*

**Proof.**

*Part 1.*
- **(i) $\Rightarrow$ (iii) and (i) $\Rightarrow$ (ii)**: Suppose $G$ is nilpotent of class $c$ and exponent $e$. Then $F := F_n(\mathrm{Var}(G))$ is nilpotent of class $\le c$ and exponent dividing $e$. For each $1 \le j \le c$, the lower central quotient $\gamma_j(F)/\gamma_{j+1}(F)$ is an abelian group of exponent dividing $e$ generated by the basic commutators of weight $j$ in $x_1, \dots, x_n$, of which there are at most $n^j$. Hence every element of $F$ can be written as a product of at most $\sum_{j=1}^c n^j = O(n^c)$ powers (with exponents in $\{0, \dots, e - 1\}$) of weight-$\le c$ commutators. Each weight-$\le c$ commutator is computed by $O(1)$ multiplications/inversions (since $c$ is fixed), and each $e$-th power by $O(\log e) = O(1)$ gates, so $C_G(n) = O(n^c)$. Moreover, $f_G(n) = \prod_{j=1}^c |\gamma_j(F)/\gamma_{j+1}(F)| \le e^{\sum_{j=1}^c n^j}$, so $\log_2 f_G(n) = O(n^c)$, forcing $d(G) = \lim_{n \to \infty} (\log f_G(n))^{1/n} = 1$.

- **$\neg$(i) $\Rightarrow d(G) \ge 2$**: Suppose $G$ is finite and non-nilpotent. Let $S \le G$ be a minimal non-nilpotent subgroup (a Schmidt group; Schmidt 1924). Then $S = P \rtimes \langle b \rangle$, where $P$ is a normal Sylow $p$-subgroup of $S$ and $b$ is a $q$-element ($q \neq p$) acting nontrivially on $P / \Phi(P)$. Quotienting by $\Phi(P)$ and $\langle b^q \rangle$ (which acts trivially on $P/\Phi(P)$ by minimality of $S$), $S$ surjects onto a semidirect product $V \rtimes C_q$, where $V \cong \mathbb{F}_p^r$ is a nontrivial irreducible $C_q$-module on which the generator $t$ of $C_q$ acts by an automorphism $\tau \in \mathrm{GL}(V)$ of order $q$. Since $\gcd(p, q) = 1$, Maschke's theorem gives $V = (1 - \tau)(V) \oplus \ker(1 - \tau)$; by irreducibility and $\tau \neq 1$, $\ker(1 - \tau) = 0$, so $1 - \tau \in \mathrm{GL}(V)$ is invertible.

  Since $V \rtimes C_q$ is a quotient of a subgroup of $G$, we have $V \rtimes C_q \in \mathrm{Var}(G)$, hence $f_G(n) \ge f_{V \rtimes C_q}(n)$. Fix $v \in V \setminus \{0\}$. For each subset $I = \{i_1 < \dots < i_m\} \subseteq \{2, \dots, n\}$, define the iterated commutator word
  $$w_I(x_1, \dots, x_n) := [\dots [[x_1, x_{i_1}], x_{i_2}], \dots, x_{i_m}].$$
  For each subset $J \subseteq \{2, \dots, n\}$, define the tuple $\mathbf{g}_J := \big((v, 1),\, (0, t^{\mathbf{1}_{2 \in J}}),\, \dots,\, (0, t^{\mathbf{1}_{n \in J}})\big) \in (V \rtimes C_q)^n$. Since $[(u, 1), (0, 1)] = (0, 1)$ and $[(u, 1), (0, t)] = ((1 - \tau)(u), 1)$ for all $u \in V$, we obtain
  $$w_I(\mathbf{g}_J) = \begin{cases} ((1 - \tau)^{|I|}(v),\, 1) & \text{if } I \subseteq J, \\ (0, 1) & \text{if } I \not\subseteq J. \end{cases}$$
  Since $1 - \tau$ is invertible and $v \neq 0$, the vector $u_I := (1 - \tau)^{|I|}(v) \in V$ is nonzero for every $I \subseteq \{2, \dots, n\}$. For any choice of exponents $\epsilon_I \in \{0, 1, \dots, p-1\}$, the product $W_{\boldsymbol{\epsilon}} := \prod_{I \subseteq \{2, \dots, n\}} w_I^{\epsilon_I}$ evaluates on $\mathbf{g}_J$ to $\big(\sum_{I \subseteq J} \epsilon_I u_I,\, 1\big) \in V \times \{1\}$. If $W_{\boldsymbol{\epsilon}}$ and $W_{\boldsymbol{\epsilon}'}$ define the same word function on $V \rtimes C_q$, then $\sum_{I \subseteq J} (\epsilon_I - \epsilon'_I) u_I = 0$ in $V$ for every $J$; by induction on $|J|$, a minimal $J$ with $\epsilon_J \neq \epsilon'_J$ would satisfy $(\epsilon_J - \epsilon'_J) u_J = 0$ in $V \cong \mathbb{F}_p^r$, contradicting $u_J \neq 0$. Thus all $p^{2^{n-1}}$ products $W_{\boldsymbol{\epsilon}}$ represent distinct elements of $F_n(\mathrm{Var}(V \rtimes C_q))$, giving
  $$f_G(n) \ge f_{V \rtimes C_q}(n) \ge p^{2^{n-1}} \implies d(G) = \lim_{n \to \infty} (\log f_G(n))^{1/n} \ge 2.$$

- **$d(G) \ge 2 \Rightarrow C_G(n) = \Omega(n^{c(G)-1} d(G)^n)$**: In a group circuit of size $L$ on $n$ inputs, each of the $L$ gates chooses either inversion of one of at most $n + L$ wires or multiplication of an ordered pair of at most $n + L$ wires, giving at most $\big((n + L)^2 + (n + L)\big)^L \le \big(2(n + L)^2\big)^L$ distinct circuits of size $L$. To compute all $f_G(n)$ distinct $n$-ary word functions, $L = C_G(n)$ must satisfy
  $$L \log_2\!\big(2(n + L)^2\big) \ge \log_2 f_G(n) = \Theta\!\left(n^{c(G)} d(G)^n\right)$$
  (by Theorem 3A). Since $L \ge \log_2 f_G(n) / \log_2(2(n+L)^2)$ and $\log_2(2(n+L)^2) = O(n \log d(G))$ at the threshold $L = \Theta(n^{c(G)-1} d(G)^n / \log d(G))$, this forces $C_G(n) = \Omega\!\left(n^{c(G)-1} d(G)^n\right)$, which is super-polynomial (exponential) in $n$. This also closes **(iii) $\Rightarrow$ (i)** and **(ii) $\Rightarrow$ (i)**.

*Part 2.* Direct combination of Part 1 with Goldmann–Russell (2002, Theorem 4 & Theorem 5).

*Part 3.* Let $q$ be prime, $p \equiv 1 \pmod q$ prime, and $\alpha \in \mathbb{F}_p^\times$ an element of order $q$, so that $G_{p, q} = \mathbb{F}_p \rtimes C_q$ has multiplication $(u_1, t^{k_1})(u_2, t^{k_2}) = (u_1 + \alpha^{k_1} u_2, t^{k_1 + k_2})$. For each $\mathbf{k} = (k_2, \dots, k_n) \in \{0, \dots, q-1\}^{n-1}$, define the word
$$w_{\mathbf{k}}(x_1, x_2, \dots, x_n) := (x_2^{k_2} \cdots x_n^{k_n}) \, x_1 \, (x_2^{k_2} \cdots x_n^{k_n})^{-1}.$$
For each $\mathbf{j} = (j_2, \dots, j_n) \in \{0, \dots, q-1\}^{n-1}$, let $\mathbf{g}_{\mathbf{j}} := \big((1, 1),\, (0, t^{j_2}),\, \dots,\, (0, t^{j_n})\big) \in G_{p, q}^n$. Then
$$w_{\mathbf{k}}(\mathbf{g}_{\mathbf{j}}) = \big(\alpha^{\mathbf{k} \cdot \mathbf{j}},\, 1\big) \in \mathbb{F}_p \times \{1\}.$$
For $\boldsymbol{\epsilon} \in \mathbb{F}_p^{q^{n-1}}$, the product $W_{\boldsymbol{\epsilon}} := \prod_{\mathbf{k}} w_{\mathbf{k}}^{\epsilon_{\mathbf{k}}}$ evaluates on $\mathbf{g}_{\mathbf{j}}$ to $\big(\sum_{\mathbf{k}} \epsilon_{\mathbf{k}} \alpha^{\mathbf{k} \cdot \mathbf{j}},\, 1\big)$. The $q^{n-1} \times q^{n-1}$ matrix $M_{n-1} := (\alpha^{\mathbf{k} \cdot \mathbf{j}})_{\mathbf{j}, \mathbf{k}}$ over $\mathbb{F}_p$ is the $(n-1)$-fold Kronecker product $D^{\otimes (n-1)}$ of the $q \times q$ Vandermonde matrix $D = (\alpha^{kj})_{0 \le j, k < q}$. Since $1, \alpha, \dots, \alpha^{q-1} \in \mathbb{F}_p$ are distinct, $\det(D) = \prod_{0 \le a < b < q} (\alpha^b - \alpha^a) \neq 0$ in $\mathbb{F}_p$, so $M_{n-1}$ is invertible over $\mathbb{F}_p$. Hence all $p^{q^{n-1}}$ products $W_{\boldsymbol{\epsilon}}$ represent distinct word functions on $G_{p, q}$, yielding $f_{G_{p, q}}(n) \ge p^{q^{n-1}}$ and $d(G_{p, q}) \ge q$. $\square$

---

## 4. Unified Group-Manin Hierarchy

Combining Theorems 1A–3B yields a four-tier classification across the group-equation, fixed-target geomorphism, and finite-variety Manin hierarchy:

| Tier | Group Class | Free-Spectrum / Word-Map Complexity | Equation / Diophantine & Geomorphism Complexity | Bounded Cohomology & Rigidity |
|---|---|---|---|---|
| **Tier 0** | Finite nilpotent $G$ | $d(G)=1$; $\log_2 f_G(n)=\Theta(n^{c(G)})$; $C_G(n)=O(n^c)$ | $\mathsf{EQN}(G)\in\mathrm{P}$ (Goldmann–Russell); $\mathsf{GeomImg}(M)$ trivial | $H^2_b=0$; Hopfian |
| **Tier 1** | Finite non-nilpotent $G$ | $d(G)\in\{2,\dots,|G|\}$ (unbounded: $d(\mathbb{F}_p\rtimes C_q)\ge q$); $C_G(n)=\Omega(n^{c(G)-1}d(G)^n)$ | $\mathsf{EQN}(G)$ $\mathrm{NP}$-complete; $\mathsf{GeomImg}(M)$ trivial | $H^2_b=0$; Hopfian |
| **Tier 2** | Infinite residually finite ($\mathbb{Z}^d$, $\Gamma$ hyperbolic, $F_2\times F_2$) | Infinite $F_n(\mathrm{Var}(G))$; hyperbolic $\Gamma$ has $\operatorname{Th}_\exists(\Gamma)$ decidable | $\mathsf{GeomImg}(M)$ in $\mathrm{P}$ for $\mathbb{Z}^d$, $\Sigma^0_1$-complete for $F_2\times F_2$ (Thm 2A); kernel-triviality $\Sigma^0_1$-hard for all $M$ (Thm 2B) | Hopfian (Mal'cev); $\dim H^2_b(\Gamma,\mathbb{R})=\infty$ for non-elem. hyperbolic |
| **Tier 3** | Non-amenable f.g. subgroups of one-relator groups (e.g., $\mathrm{BS}(2,3)$) | Quotients $H/N$ embed every finite $G$ (all $d(G)\ge q$) and every countable Diophantine degree | Decidable base word problem; SQ-universal (Thm 1A); unbounded commutator genus wall $\operatorname{cw}=\infty$ (Thm 1B); non-Hopfian geomorphisms realized on $\mathrm{BS}(2,3)$ (Thm 2B) | Non-Hopfian possible; $\dim_{\mathbb{R}} H^2_b(H,\mathbb{R})=\infty$ (`arXiv:2612.13546`) |

---

## 5. Open Questions

1. **Effective SQ-Universality of One-Relator Subgroups**: For a non-amenable finitely generated subgroup $H$ of a one-relator group (`arXiv:2612.13546`), does every finitely presented group $Q$ embed into a *finitely presented* (or recursively presented) quotient of $H$ with an effective bound on the relator length, and does this upgrade Theorem 1A to a uniform $\Sigma^0_1$-completeness theorem for finitely presented quotients of $H$?
2. **Exact Arithmetic Complexity of Full $\mathsf{Geom}(M)$**: Theorem 2A proves $\Sigma^0_1$-completeness of the image-realizability problem $\mathsf{GeomImg}(M)$ for $\pi_1(M) \cong F_2 \times F_2$, and Theorem 2B proves $\Sigma^0_1$-hardness of kernel-triviality for degree-$1$ geomorphisms. What is the exact arithmetical degree (in $\Sigma^0_1$ / $\Pi^0_1$ / $\Sigma^0_2$) of the full Fixed-Target Geomorphism Problem $\mathsf{Geom}(M)$ when $M$ is a closed oriented $4$-manifold with $\pi_1(M) \cong \mathrm{BS}(2, 3)$?
3. **Exact Value of $d(G)$ vs. Equation-Counting Complexity ($\#\mathsf{EQN}(G)$)**: Theorem 3B shows $d(G) = 1 \iff G$ nilpotent $\iff \mathsf{EQN}(G) \in \mathrm{P}$ (under $\mathrm{P} \neq \mathrm{NP}$). Does the exact Xue–Yang–Yao integer base $d(G) \in \{2, \dots, |G|\}$ (`arXiv:2612.13383`) govern the fine-grained exponential base of the counting problem $\#\mathsf{EQN}(G)$ or of word-map identity testing over $G$?

---

## References and Provenance

- **Carl-Fredrik Nyberg-Brodda**, *SQ-universality and bounded cohomology of subgroups of one-relator groups*, `arXiv:2612.13546` (2026).
- **J.-C. Hausmann**, *On geomorphisms with a fixed target and Hopf problems*, `arXiv:2612.12762` (2026).
- **Guangqi Xue, Jiang Yang, Rongyan Yao**, *The logarithmic free spectrum of a finite group*, `arXiv:2612.13383` (2026).
- **Manin Project Context**: Fixed-target map-extension / solvability cutoffs (`hexagon:2612.00484`), Bhargava–Burungale (`arXiv:2611.16130`, `arXiv:2612.08971`), and the noncommutative Diophantine hierarchy.
- **Classical Foundations**: C. Bavard (1991), *Longueur stable des commutateurs*; W. W. Boone (1958); A. Bouarich (1995); F. Dahmani & V. Guirardel (2010); D. B. A. Epstein & K. Fujiwara (1997); M. Goldmann & A. Russell (2002), *The complexity of solving equations over finite groups*; G. Higman (1951, 1967); B. E. Johnson (1972); W. Magnus (1932); A. I. Mal'cev (1940); K. A. Mikhailova (1958); P. S. Novikov (1955); M. O. Rabin (1958); O. Yu. Schmidt (1924).
