# Independence for ring solvability, done correctly: proofs

Status: informal, not independently audited.

The claim under test: "many conjectures resist proof because they sit at $\Pi^1_1$ or $\Sigma^1_2$ and may be ZFC-independent; the reductions to Diophantine problems over $\Sigma^1_1$-complete rings would prove unprovability." We separate the two meanings of independence, determine which occurs for ring solvability and where, and state the corrected claim as a theorem.

Throughout, "the Witt ring" is $(W(\mathbb Z);+,\cdot,F_2,V_2)$ in the ghost formalization of the companion package OrdinalCalibrationOfUnsolvableWittSystems, and "the analytic ring" is $\mathcal O(\mathbb C^2)$ with $z_1,z_2,e^{2\pi iz_1},e^{2\pi iz_2}$ (companion package AnalyticCompletenessOfDiophantineProblemsInTwoVariables). Both have $\Sigma^1_1$-complete $\mathrm{H10}$.

## 1. The absoluteness ceiling (restated)

**Theorem 1.1.** Let $(R,L)$ have a $\Gamma$-presentation with real parameter $p$ (Ceiling package, §1), and let $\Phi$ be a system over $\mathbb Z[L]$.
(a) $\Gamma=\Sigma^1_1$: "$\Phi$ is solvable in $R$" is equivalent, provably in ZF and uniformly in $\Phi$, to a $\Sigma^1_1(p)$ sentence. Its truth value is the same in $V$ and in every transitive model of ZF (even of a weak fragment containing $\omega$) that contains $p$, in particular in $L[p]$, in all forcing extensions and in all countable transitive models.
(b) $\Gamma=\Sigma^1_2$: the same with $\Sigma^1_2(p)$ and transitive models containing $p$ and $\omega_1$ (Shoenfield).
(c) For $\omega$-models of second-order arithmetic only the upward direction holds: if $\Phi$ has a solution coded in an $\omega$-model $M$, it has one in $V$; the converse fails (for the Witt ring, any computable tree with paths but no arithmetical path gives a system solvable in $V$ and unsolvable in the $\omega$-model ARITH).

*Proof.* (a), (b): Ceiling package Theorem 1, with Mostowski absoluteness for $\Sigma^1_1$ and Shoenfield absoluteness for $\Sigma^1_2$. This is prior art in our repository (LogicalFormOfDecidabilityQuestions, Theorem 6; Ceiling package, Theorem 1). (c): the witness is a set satisfying an arithmetical condition, absolute for $\omega$-models; the counterexample is the companion Theorem 1.1 applied to such a tree. $\square$

So for every ring of our $\Sigma^1_1$ stock, every solvability statement and every unsolvability statement has one truth value in all models of ZFC that agree on $\omega$ and contain the parameters. **No forcing or inner-model independence is possible.** What remains is unprovability in a fixed theory (Gödel-type), which by (c) is the same as failure in some $\omega$-model or some nonstandard model of that theory.

## 2. Where Gödel-type independence lives

**Theorem 2.1 (arithmetical rings: one side only).** Let $R$ be a ring whose solvability statements are $\Sigma^0_1$ in the natural coding (e.g. $\mathbb Z$, rings of integers, $W(\mathbb Z)$ in the ring language). Every true solvability statement is provable in Robinson's arithmetic Q. For every consistent c.e. $T\supseteq\mathrm{EA}$ there is a system over $\mathbb Z$ that is unsolvable, and $T$ does not prove it unsolvable.

*Proof.* A true $\Sigma^0_1$ sentence is provable in Q by exhibiting the witness and computing. For the second part take the MRDP equation for "there is a $T$-proof of $0=1$"; it is unsolvable, and its unsolvability is $\mathrm{Con}(T)$ provably in EA, so $T$ does not prove it (Gödel II). $\square$

**Theorem 2.2 (the $\Sigma^1_1$ rings: both sides).** Let $T$ be a consistent c.e. theory in the language of second-order arithmetic with $T\supseteq\mathrm{ACA}_0$.
(a) There is a parameter-free system $\Phi_T$ over the Witt ring (and one over the analytic ring) such that $\mathrm{ACA}_0\vdash(\Phi_T\text{ solvable}\leftrightarrow\omega\text{-}\mathrm{Mod}(T))$, where $\omega\text{-}\mathrm{Mod}(T)$ says "there is a countable coded $\omega$-model of $T$".
(b) $T\nvdash$ "$\Phi_T$ solvable".
(c) If $T$ has an $\omega$-model, $\Phi_T$ is solvable. If moreover $T$ is $\Pi^1_1$-sound, then $T\nvdash$ "$\Phi_T$ unsolvable". Both hypotheses hold for $\mathrm{ACA}_0$, $\mathrm{ATR}_0$, $\Pi^1_1\text{-}\mathrm{CA}_0$, $\mathrm{Z}_2$ (true in the full standard model).
So for these $T$, $\Phi_T$ is a true solvability statement that $T$ neither proves nor refutes. By Theorem 2.1 this cannot happen over $\mathbb Z$.

*Proof.* (a) $\omega\text{-}\mathrm{Mod}(T)$ is: there are sets $M$ (coding a sequence of sets $M_0,M_1,\dots$) and $S$ such that $S$ satisfies the Tarski clauses for second-order formulas with set parameters among the $M_i$ and number parameters (number quantifiers range over $\mathbb N$, set quantifiers over the $M_i$), and $S$ contains every axiom of $T$ (a c.e. set). This is $\exists M,S\ \theta(M,S)$ with $\theta$ arithmetical. In $\mathrm{ACA}_0$, Skolem functions for $\theta$ exist (arithmetical comprehension), so $\exists M,S\,\theta$ is equivalent to "there is a function satisfying a $\Pi^0_1$ condition", i.e. to "a primitive recursive tree $S_T$ has a path" (the path codes $M,S$ and the Skolem functions; the tree is computable from an index of $T$). Companion Theorem 1.1 (Witt; provable in $\mathrm{RCA}_0$) gives $\mathrm{ACA}_0\vdash(\Psi_{S_T}\text{ solvable}\leftrightarrow\omega\text{-}\mathrm{Mod}(T))$; put $\Phi_T=\Psi_{S_T}$. For the analytic ring use the analytic reduction (whose provability in $\mathrm{ACA}_0$ is argued, not written out, in the Weihrauch package, Lemma 3.2; the Witt statement does not depend on it).
(b) $\mathrm{ACA}_0\vdash\omega\text{-}\mathrm{Mod}(T)\to\mathrm{Con}(T)$: given $(M,S)$, every closed instance of every line of a $T$-derivation lies in $S$, by induction on the derivation (an arithmetical induction in the parameters $M,S$, available in $\mathrm{ACA}_0$; logical axioms are valid under the Tarski clauses, and nonlogical axioms are in $S$), and $0=1\notin S$. If $T\vdash\Phi_T$ solvable, then $T\vdash\mathrm{Con}(T)$, contradicting Gödel II.
(c) If $T$ has an $\omega$-model, it has a countable one by the downward Löwenheim–Skolem theorem (an elementary submodel contains $\mathbb N$), which is coded with its satisfaction relation by sets; so $\omega\text{-}\mathrm{Mod}(T)$ is true and $\Phi_T$ solvable. A $\Pi^1_1$-sound $T$ proves no false $\Pi^1_1$ sentence, and "$\Phi_T$ unsolvable" is a false $\Pi^1_1$ sentence. $\square$

*Remark (ZFC).* The same construction with $\omega$-models of ZFC gives a Witt system $\Phi_{\mathrm{ZFC}}$; if there is a transitive set model of ZFC, then $\Phi_{\mathrm{ZFC}}$ is solvable, ZFC does not prove it solvable, and ZFC does not prove it unsolvable (a transitive model makes ZFC $\Pi^1_1$-sound by Mostowski absoluteness). This is a "ZFC-independent ring statement" in exactly Gödel's sense. Its truth value is absolute.

**Proposition 2.3 (unprovability cannot be proved outright).** For any system $\Phi$ over any ring, ZFC does not prove "ZFC $\nvdash$ $\Phi$ solvable" (unless ZFC is inconsistent), and likewise for "unsolvable". So every unprovability result about a ring statement, ours included, is relative to a consistency or soundness hypothesis.

*Proof.* "ZFC $\nvdash\chi$" implies $\mathrm{Con}(\mathrm{ZFC})$, provably in EA; apply Gödel II. $\square$

## 3. Compilation transports provability; it does not create unprovability

**Theorem 3.1.** Let $\chi$ be a sentence of second-order arithmetic and $\Phi$ a system over the Witt ring with $B\vdash(\chi\leftrightarrow\Phi\text{ solvable})$ for a base theory $B$. Then for every $T\supseteq B$: $T\vdash\chi\iff T\vdash$ "$\Phi$ solvable", and $T\vdash\neg\chi\iff T\vdash$ "$\Phi$ unsolvable". If $\chi$ is $\Sigma^1_1$, such a $\Phi$ exists with $B=\mathrm{ACA}_0$ (as in Theorem 2.2(a)); if $\chi$ is $\Sigma^0_1$, already a system over $\mathbb Z$ with $B=\mathrm{EA}$.

*Proof.* Immediate. $\square$

**Corollary 3.2.** Let $\chi$ be an arithmetical conjecture ($\Pi^0_1$ like Goldbach or RH, $\Pi^0_2$ like twin primes). Compiling it into any $\Sigma^1_1$-complete ring yields a statement that is provable, refutable or independent in each $T\supseteq\mathrm{ACA}_0$ exactly when $\chi$ is. The compilation carries no information about why $\chi$ resists proof. If $\chi$ is $\Pi^0_1$, it is moreover equivalent to the unsolvability of a single equation over $\mathbb Z$ (MRDP), so the passage to a $\Sigma^1_1$ ring adds nothing even in form.

## 4. The corrected claim

**Theorem 4.1 (corrected claim 3).**
1. *(No forcing independence below $\Sigma^1_3$.)* For every ring with a $\Sigma^1_2$-presentation, in particular every Polish ring, $W(\mathbb Z)$ with $F,V$ and $\mathcal O(\mathbb C^2)$ with exponentials, and for every product ring $W(\mathbb Z^{\mathbb N^{\mathbb N}})$ with a tautological element (companion package ProjectiveFlagRingsOfWittVectors), every solvability statement is forcing-absolute. A statement at $\Pi^1_1$ or $\Sigma^1_2$ (more generally $\Pi^1_2$ or $\Sigma^1_2$) is never ZFC-independent by forcing or inner models.
2. *(Gödel independence, both sides.)* Over the $\Sigma^1_1$-complete rings, unprovability in a fixed c.e. theory occurs for solvability (Theorem 2.2, impossible over $\mathbb Z$) and for unsolvability (Theorem 2.1 already over $\mathbb Z$).
3. *(Calibration.)* For unsolvability over the Witt ring, the obstruction to $T$-provability is bounded by the $\Pi^1_1$ ordinal: if $T\vdash$ "$\Phi$ unsolvable" then the solution tree of $\Phi$ has rank $<|T|_{\Pi^1_1}$, and the supremum is attained (companion OrdinalCalibration, Theorem 3.2). The condition is not sufficient (ibid., Proposition 3.4).
4. *(Transport, not creation.)* A reduction proves a ring statement unprovable in $T$ exactly when it imports a known unprovability of the source statement (Theorem 3.1), and only relative to consistency hypotheses (Proposition 2.3).
5. *(Genuine set-theoretic independence.)* It first becomes possible at $\Sigma^1_3$, for two-sorted flag rings (companion ProjectiveFlagRings, Corollaries 4.2–4.3, including inaccessible strength). It never reaches CH or SH for rings with projective solvability (ibid., Theorem 5.1). For CH, Sierpiński's non-projective ring is needed (Ceiling package, Proposition 4).

**Counterexamples to the claim as stated.**
* *$\Pi^1_1$ is not independent.* Kruskal's theorem is a $\Pi^1_1$ statement unprovable in $\mathrm{ATR}_0$ (Simpson 1985, Satz 2.8), yet it is proved in $\Pi^1_1\text{-}\mathrm{TI}_0$ (ibid., Bemerkung 2.9) and true in every model of ZFC. Its Witt compilation $\Psi_{\mathrm{KT}}$ is unsolvable in every model of ZFC.
* *Complexity is not the source of independence (direction 1).* Over $\mathbb Z$, with $\Sigma^0_1$ solvability, there are equations whose unsolvability is $\mathrm{Con}(\mathrm{ZFC})$ (Theorem 2.1). No $\Sigma^1_1$ structure is involved.
* *Complexity is not the source of independence (direction 2).* The Sierpiński ring has $\mathrm{H10}$ equal to either a decidable set or the set of all systems, and which one is independent of ZFC by forcing (Ceiling package, Proposition 4). Meanwhile the $\Sigma^1_1$-complete rings have no forcing independence at all (Theorem 1.1).
* *Arithmetical conjectures.* Most famous open problems are arithmetical ($\Pi^0_1$, $\Pi^0_2$). By Corollary 3.2 their ring compilations have exactly their own proof-theoretic status. The thesis's mechanism does not apply to them.

**What survives.** Over $\Sigma^1_1$-complete rings: (i) existence statements can be true and unprovable, which is impossible over $\mathbb Z$; (ii) unsolvability carries an ordinal scale, and natural independence results (Kruskal, extended Kruskal, well-ordering of $\Gamma_0$, $\psi_0(\Omega_\omega)$) become single polynomial systems over an $\mathrm{RCA}_0$-provable reduction. Above the ceiling: forcing independence and large-cardinal strength appear exactly when the ring acquires a second sort over uncountably many fibres.

## References

* J. Shoenfield, The problem of predicativity (1961); A. Mostowski (absoluteness).
* K. Gödel (incompleteness).
* S. G. Simpson, Nichtbeweisbarkeit von gewissen kombinatorischen Eigenschaften endlicher Bäume, Arch. Math. Logik 25 (1985); opened: Satz 2.8, Bemerkung 2.9.
* Our packages: CeilingTheoremsForHilbertTenthProblems (Thm 1, Prop 4); LogicalFormOfDecidabilityQuestions (Thm 6); SetTheoreticIndependenceVersusTheDecidabilityHierarchy; WeihrauchAndReverseMathematicsOfDiophantineProblems (Lemma 3.2); DiophantineProblemsOverWittVectors; AnalyticCompletenessOfDiophantineProblemsInTwoVariables; and the companions OrdinalCalibrationOfUnsolvableWittSystems, ProjectiveFlagRingsOfWittVectors.
