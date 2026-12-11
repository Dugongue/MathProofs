# Realization rank is the obstruction rank of cuts

**Status: informal, not independently audited.**

The ghost hierarchy has two ranks: an obstruction rank ρ for problems with no witness, and a realization rank r for existence problems. The draft claimed r as the new half, on the grounds that "proof complexity has no counterpart for existence conjectures". This package shows that r reduces to ρ in full generality. It is the supremum of the obstruction ranks of the half-space cuts of the instance. Under an order unit it is the least level at which every valid base inequality, weakened by any ε, is derivable. In the linear-form case it is the theta-rank of Gouveia–Parrilo–Thomas, and in the cutting-plane case it is the Chvátal rank. Definitions are those of GhostFramesFoundations: the weak-* closed hull $H(C)$ of the witness states on the base level $A_0$, and $r=\min\{\alpha:\pi_0 G_\alpha\subseteq H(C)\}$.

## Theorems

For $a\in A_0$ and real $c<\inf_{w\in C}\mathrm{ev}_w(a)$ (any $c$ when $C=\emptyset$), the **cut** $(I[a,c],\mathfrak F[a,c])$ has no witnesses, the same observables, and cones $K_\alpha[a,c]=K_\alpha+\mathbb R_{\ge0}(c\mathbf 1-a)$.

| # | Statement | Status |
|---|---|---|
| A | **Cut formula.** $r(I)=\sup_{(a,c)}\rho(I[a,c];\mathfrak F[a,c])$, with $\sup$ including the value ∞. In particular $r=\rho$ when $C=\emptyset$. No hypotheses are needed beyond the definitions. | proved |
| B | **Proof form.** Under (OU) at α and $C\ne\emptyset$: $r\le\alpha$ iff for every $a\in A_0$ and every $c<\inf_Ca$, $a-c\mathbf 1\in K_\alpha$. Without (OU) but with $\dim A_\alpha<\infty$: iff $-\mathbf 1\in\overline{K_\alpha+\mathbb R_{\ge0}(c\mathbf 1-a)}$ for all such cuts. The strict inequality $c<\inf$ cannot be replaced by $c=\inf$. This is exactly the gap between "TH_k-exact" and "(1,k)-sos" (Gouveia–Parrilo–Thomas, arXiv 0809.3480, Lemma 1.5 and Example 1.6). | proved |
| C | **Exactness = uniform realization.** Call a class of (instance, frame) pairs cut-closed if it contains all cuts of its members. On a cut-closed class, the frame is exact at α iff $r\le\alpha$ for every member. On any class, uniform $r\le\alpha$ implies exactness at α. | proved |
| D | **Existence through realization is a universal statement.** If $G_\alpha(I)\ne\emptyset$ and $r(I)\le\alpha$ then $C\ne\emptyset$. The hypothesis $r\le\alpha$ is the conjunction, over all cuts, of "no level-α ghost". So an existence proof by realization is a ghost together with a family of refutations. | proved |
| E | **Choquet form.** Under (OU) at levels 0 and α: $r\le\alpha$ iff every extreme point of $\pi_0(G_\alpha)$ lies in $\overline{S(C)}$, i.e. it is a weak-* limit of witness states. (Krein–Milman and Milman's converse.) | proved |
| F | **Realization rank and the c.e. barrier.** Take a class with computable finite-dimensional levels, (OU), uniformly c.e. cones, and rational data. If the set of strictly valid base inequalities $\{(I,a,c): c<\inf_{C(I)}a\}$ is not c.e., then some member has $r\ge\omega$. | proved |
| G | **Recovers known identities.** (i) Let $A_k=\mathbb R[x]_{\le 2k}/J$, let $K_k=M_k(J)$ be the $k$-sos classes, and let $A_0$ be the affine-linear classes. Then $\pi_0G_k$ is GPT's modified Lasserre relaxation $Q_k(J)$ (their Definition 2.4). So $r\le k$ iff $\overline{Q_k(J)}=\overline{\mathrm{conv}}\,V_{\mathbb R}(J)$. TH_k-exactness implies $r\le k$ by their Prop. 2.6. The two are equal when $M_k(J)$ is closed (their Thm 2.8), in particular for real radical $J$ (their Cor. 2.9), in which case $r$ is the theta-rank (their Def. 1.4). (ii) With $K_t$ the inequalities of Chvátal–Gomory rank $\le t$ for a rational polytope $P$, $r$ is the Chvátal rank of $P$, and Theorem A becomes "Chvátal rank of $P$ = maximum Chvátal–Gomory rank of a valid inequality for $P_I$" (Chvátal; Chvátal–Cook–Hartmann for the proof-theoretic form). (iii) In Sherali–Adams and Lovász–Schrijver it is the integer-hull rank. | proved |

## Relation to the ghost hierarchy

**Refutes** the claim that realization rank is a new half with no proof-complexity counterpart. r is the proof complexity of the family of cuts: the rank, degree or closure rank needed to derive all valid base inequalities. In optimisation this is the classical "rank of a relaxation" or "level at which the hierarchy is exact". In real algebraic geometry it is the theta-rank and Lasserre finite convergence. In optimal control it is "no relaxation gap". **Repairs** D4: r is defined for all instances and generalises ρ, so the two ranks are one. **What survives** is the observation that existence conjectures of the form "every ghost is realized" (Connes embedding, Morrey's rank-one versus quasiconvexity problem, Hodge as a linear frame, Brauer–Manin sufficiency) are uniform refutation statements over a family. That observation is also known in each field (see NoveltyAuditOfTheGhostHierarchy).

## Prior art

Gouveia–Parrilo–Thomas, *Theta bodies for polynomial ideals* (arXiv 0809.3480): Definition 1.4 (TH_k-exact, theta-rank), Lemma 1.5 ((1,k)-sos implies TH_k-exact), Example 1.6 (converse false), Theorem 2.8 (closure condition), all opened. Chvátal (1973) and Chvátal–Cook–Hartmann (1989) on cutting-plane rank. Lovász–Schrijver, Sherali–Adams, Lasserre and Laurent's comparison of the three. Krein–Milman and Milman's converse. Lovász–Szegedy's weak Positivstellensatz for graphs (every valid linear density inequality plus ε is a sum of squares of labelled quantum graphs, as recalled): in this language, realization at level ω for the flag frame. Hatami–Norine (arXiv 1005.2382) Theorem 2.4 (a valid inequality that is not exactly a sum of squares) and Theorem 2.12 (validity undecidable), both opened. Their example is the ε-gap of Theorem B in that frame.

## Open questions

1. Theorem F needs strict validity to be non-c.e. In the flag frame, strict validity *is* c.e. by the weak Positivstellensatz while non-strict validity is undecidable. Is $r$ of the flag frame, with levels given by flag size, exactly ω?
2. Theorem A turns every bound on $r$ into a bound on ρ over a family. Is there any frame where a realization bound was proved *without* passing through the cut family, i.e. a genuinely constructive realization theorem (Curto–Fialkow flat extension, Nie's finite convergence) that Theorem A does not already reduce to refutations?

## Credits

Theorems A–F are proved here in the generality of ghost frames. They extend the classical rank identities credited above, and the arguments are routine Hahn–Banach. Definitions are from GhostFramesFoundations.
