# Ghost frames: corrected foundations

**Status: informal, not independently audited.**

The ghost hierarchy ranks a problem by the existence of *ghosts* rather than witnesses. A ghost is a normalised linear functional on an observer's filtered observables that is non-negative on a sound cone. This package is the citable definition. It repairs the ill-posed points of the first draft, proves the basic theorems with their exact hypotheses, and states plainly what the framework can and cannot express. The companion packages are RealizationRankIsObstructionRankOfCuts (realization rank reduces to obstruction rank) and NoveltyAuditOfTheGhostHierarchy (dictionary to existing theories, verdict).

## Definitions (corrected, minimal)

* **Instance.** $I=(W,C)$ with $C\subseteq W$. The candidates $W$ carry a topology only when the measure form of realization is used.
* **Frame.** $\mathfrak F=(A,\mathbf 1,\mathrm{ev},(A_\alpha,K_\alpha)_{\alpha<\Lambda})$. Here $A$ is a real vector space, $\mathrm{ev}: W\to A^\sharp$ (algebraic dual) satisfies $\mathrm{ev}_w(\mathbf 1)=1$, $(A_\alpha)$ increases and contains $\mathbf 1$, and $K_\alpha\subseteq A_\alpha$ are increasing convex cones with $\mathrm{ev}_w(k)\ge 0$ for $w\in C$, $k\in K_\alpha$ (soundness). The **top level** is $A_\Lambda=\bigcup A_\alpha$, $K_\Lambda=\bigcup K_\alpha$. *Continuity convention:* at limit $\lambda<\Lambda$ we require $A_\lambda=\bigcup_{\alpha<\lambda}A_\alpha$ and $K_\lambda=\bigcup_{\alpha<\lambda}K_\alpha$. Without this, nothing below breaks except Theorem 2.
* **Order-unit hypothesis (OU) at α.** For every $a\in A_\alpha$ there is $\lambda\ge0$ with $\lambda\mathbf 1-a\in K_\alpha$. This hypothesis carries every compactness statement.
* **Topology on ghosts.** Each $A_\alpha^\sharp$ gets the weak-* topology $\sigma(A_\alpha^\sharp,A_\alpha)$. When closures in $A_\alpha$ are needed, $A_\alpha$ gets the *finest locally convex topology*, whose continuous dual is the whole algebraic dual. This removes the ambiguity "closure in which topology" in the original T1.
* **Ghosts, phantoms.** $G_\alpha(I)=\{E\in A_\alpha^\sharp: E(\mathbf 1)=1,\ E|_{K_\alpha}\ge0\}$ for $\alpha\le\Lambda$. A **phantom** is an element of $G_\Lambda$ when $C=\emptyset$. With the continuity convention this is the same thing as a compatible family in $\varprojlim G_\alpha$.
* **Obstruction rank.** $\rho(I)=\min\{\alpha\le\Lambda: G_\alpha=\emptyset\}$, and $\infty$ if there is none. The top level is included.
* **Realization rank.** Fix the base level $A_0$. Let $S(C)=\{\mathrm{ev}_w|_{A_0}:w\in C\}$ and let $H(C)$ be the **weak-* closed convex hull** of $S(C)$ in $A_0^\sharp$. Then $r(I)=\min\{\alpha\le\Lambda:\ \pi_0(G_\alpha)\subseteq H(C)\}$, where $\pi_0$ is restriction to $A_0$, and $r=\infty$ if there is none. The definition applies to *every* instance. If $C=\emptyset$ then $H=\emptyset$ and $r=\rho$.
* **Measure form (Prop. 3).** Under (OU) at level 0, $H(C)$ is the set of barycentres of Radon probability measures on the compact set $\overline{S(C)}\subseteq G_0$, the "$A_0$-compactification" of $C$. If $W$ is a topological space, $C$ is compact and every $w\mapsto \mathrm{ev}_w(a)$ ($a\in A_0$) is continuous, then $H(C)=\{a\mapsto\int_C \mathrm{ev}_w(a)\,d\mu(w)\}$ with $\mu$ ranging over Radon probability measures on $C$. Without these hypotheses the hull contains mass at infinity and differs from the measure-representable set (Example 3).
* **Ghost transfer (corrected D5).** A unital linear map $\varphi: A'\to A$ and a monotone $h$ with $\varphi(A'_\alpha)\subseteq A_{h(\alpha)}$ and $\varphi(K'_\alpha)\subseteq K_{h(\alpha)}$. A **ghost reduction** adds a map $f:W\to W'$ with $f(C)\subseteq C'$ and $\mathrm{ev}_{f(w)}=\mathrm{ev}_w\circ\varphi$. The original T5 uses only the transfer: the map on candidates plays no role in moving ghosts.

## Theorems

| # | Statement | Status |
|---|---|---|
| 1 | (T1 corrected) (a) Under (OU) at α: $G_\alpha=\emptyset\iff-\mathbf 1\in K_\alpha$, with no closure needed, and $G_\alpha$ is weak-* compact convex. (b) In general: $G_\alpha=\emptyset\iff-\mathbf 1\in\overline{K_\alpha}$, closure in the finest locally convex topology (Euclidean closure if $\dim A_\alpha<\infty$). (c) Closure cannot be dropped without (OU): $A=\mathrm{span}\{\mathbf 1,y\}$, $K=\mathrm{cone}\{y-n\mathbf 1:n\in\mathbb N\}$ has no ghost and $-\mathbf 1\notin K$. | proved |
| 2 | (Phantoms) (a) Under (OU) at every level, if $G_\alpha\neq\emptyset$ for all $\alpha<\Lambda$ then a phantom exists. (b) Without (OU) this fails: the frame of 1(c) spread over levels $K_n=\mathrm{cone}\{y-m:m\le n\}$ has ghosts at every finite level and none at level ω. So "ρ = ∞ at finite levels" does not by itself give a phantom, and the draft's D3/D6 needs (OU) or the top level included in ρ. | proved |
| 3 | (Measure form of realization) as stated above, with Example 3 ($C=[0,\infty)$, $A_0=\mathrm{span}\{1,x,x^2\}$, omniscient cone): the functional $(1,0,1)$ lies in $H(C)$ but is not the moment vector of any measure on $C$. So $r^{\rm cl}=0$ while the measure-based variant is $\infty$. | proved |
| 4 | (T2 corrected) Let a class have uniformly c.e. cones at finite levels, (OU), continuity at ω, and c.e. undecidable solvability. Then some unsolvable instance has a phantom at level ω. Without (OU) the statement is false: there is a uniformly c.e. family of 2-dimensional frames in which every unsolvable instance has $\rho=1$ (Example 4). | proved |
| 5 | (Functoriality) A transfer induces weak-* continuous affine maps $G_{h(\alpha)}(I)\to G_\alpha(I')$, $E\mapsto E\circ\varphi$, compatible with restriction. Hence $\rho(I)\le h(\rho(I'))$ in the sense $G_\alpha(I')=\emptyset\Rightarrow G_{h(\alpha)}(I)=\emptyset$ (the original T5). For finite-dimensional levels with (OU) and Archimedean cones, unital positive maps $A'_\alpha\to A_{h(\alpha)}$ correspond bijectively to continuous affine maps of the state spaces (Kadison duality). Ghost transfers are exactly the morphisms of that duality, with a level shift. | proved |
| 6 | (Universality) Every decreasing ordinal-indexed family of sound over-approximations $X_\alpha\supseteq C$ of subsets of $W$ is a frame with (OU): take $A_\alpha=\ell^\infty(W)$ and $K_\alpha=\{f: f|_{X_\alpha}\ge0\}$. Then $\rho=\min\{\alpha:X_\alpha=\emptyset\}$, $r=\min\{\alpha:X_\alpha\subseteq C\}$, and every map of over-approximation systems is a ghost reduction. | proved |
| 7 | (Omniscient frame) For every instance, $K_0=\{a\in A_0: a\ge0\text{ on }C\}$ gives $\rho\le 0$ if $C=\emptyset$ and $r=0$. Every ordinal is the rank of some instance in some frame. | proved |
| 8 | (Boolean frames) If $A_\alpha$ is spanned by indicators of a Boolean algebra $B_\alpha$ and $K_\alpha$ is generated by the indicators and by $\pm 1_U$ for $U$ in an ideal $N_\alpha$ of sets known to miss $C$, then $G_\alpha$ is the space of Radon probability measures on the Stone space of $B_\alpha/N_\alpha$. Extreme ghosts are ultrafilters (complete types). $G_\alpha\neq\emptyset$ iff $W\notin N_\alpha$. Convexity adds nothing in these rows. | proved |
| 9 | (Calculus frames: the answer to the trivial-frame objection) In a calculus frame (definition in Proof §9), $\{I:\rho(I)\le n\}$ is uniformly c.e. So on any class with c.e. undecidable solvability the omniscient frame is not a calculus frame, and Theorem 4 makes ranks unbounded. Under a polynomial size bound per level, bounded ρ on an NP-complete class of unsatisfiable instances gives NP ⊆ coNP. A calculus frame is a proof system and ρ is its rank or degree measure. | proved |

## The trivial-frame objection

Take $A=\mathbb R^W$ and $K=\{f: f|_C\ge0\}$. This frame gives every problem rank 0 or 1 (Theorem 7), so D2 alone gives ranks no meaning. **Conceded.** The definition is universal (Theorem 6), so being a frame carries no information. Ranks become meaningful only relative to a **calculus**: a fixed space of formal observables and a fixed finite set of inference rules, each sound uniformly over the class (not instance by instance). The cone $K_\alpha(I)$ must be generated from the instance's presented axioms by α rounds of these rules. This excludes the omniscient frame on every undecidable class (Theorem 9), but then the obstruction side *is* the proof complexity of that calculus. No restriction gives a frame-free rank: the T3 example (random 3-XOR versus Gaussian elimination) shows that two calculi can disagree arbitrarily. Fixing the *size* of the cone rather than the calculus is extension complexity (Yannakakis; Fiorini–Massar–Pokutta–Tiwary–de Wolf; Lee–Raghavendra–Steurer). That answers open question 4 of the draft with existing theory: see the audit package.

## Relation to the ghost hierarchy

* **Repairs:** closure and topology in T1; (OU) in T2; phantom versus ρ = ∞; r extended to all instances with $r=\rho$ on $C=\emptyset$; realization defined through the weak-* closed hull (Radon measures on the $A_0$-compactification); D5 reduced to its working part.
* **Reduces to known theory:** frames are filtered ordered unit spaces and ghosts are their states (Kadison, Alfsen). In probabilistic language, ghosts are coherent previsions for a set of desirable gambles (de Finetti; Walley), and T1 is the "avoiding sure loss" separation theorem. Boolean frames are Stone duality.
* **Refutes:** the claim that the single definition is informative by itself (Theorems 6–7).

## Prior art

Kadison's representation of order unit spaces; Alfsen, *Compact convex sets and boundary integrals*; Choquet theory (Krein–Milman, Milman's converse). de Finetti's coherence and Walley's desirable gambles. Stone duality, with Riesz representation for finitely additive measures. Lasserre's generalized moment problem. Cook–Reckhow proof systems. Yannakakis and successors on extension complexity. Gouveia–Parrilo–Thomas, *Theta bodies for polynomial ideals* (arXiv 0809.3480), Definition 1.4 (theta-rank, the realization rank for linear base observables), Lemma 1.5 and Example 1.6 (the closure gap that appears in Theorem 1(b) here).

## Open questions

1. Is there a natural calculus-free restriction, for instance closure under a fixed family of ghost transfers, under which some rank is canonical up to bounded distortion?
2. Theorem 6 makes any over-approximation chain a frame. Which cross-row transfers (descent frame to SoS frame, logical frame to flag frame) exist with bounded $h$? Only those could yield statements that no single field already makes.

## Credits

Definitions follow the ghost hierarchy draft (D1–D6), corrected here. The corrections, the counterexamples and Theorems 6–9 are from this package. The standard results used are credited above.
