# The collapse dichotomy for analytic conjectures

**Status: informal, not independently audited.**

Many open problems in analysis, dynamics and topology quantify over uncountable objects: functions, operators, measures, compact sets, curves, groups. At face value they are therefore $\Sigma^1_1$, $\Pi^1_1$ or higher statements. This package shows exactly when such a quantifier collapses to the arithmetical hierarchy, and when it does not. It also shows that nothing more than an upper bound can be proved for a single sentence.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | **Cell theorem.** For one block of quantifiers over a computable Polish witness space, these cases are arithmetical: $\exists$ with open matrix ($\Sigma^0_1$); $\forall$ with closed matrix ($\Pi^0_1$); compact witness space with open or closed matrix ($\Sigma^0_1$/$\Pi^0_1$); $\sigma$-compact witness space with $\exists$ and $F_\sigma$ matrix ($\Sigma^0_2$) or $\forall$ and $G_\delta$ matrix ($\Pi^0_2$). Every other cell is $\Sigma^1_1$- or $\Pi^1_1$-complete for suitable computable instance families: $\exists$-closed over $\mathbb N^{\mathbb N}$ or $\ell^2$, and $\exists$-$G_\delta$ already over $2^{\mathbb N}$ or $[0,1]$. | PROVED |
| Rem 1.2 | In the collapsing cells a counterexample, if one exists, can be chosen low. In the complete cells there are instances whose only witnesses are non-hyperarithmetical. | PROVED (low basis theorem; Kleene) |
| Thm 2 | **Density transfer.** A conjecture with a closed matrix that is known on a dense set is proved. So an open conjecture known on a dense class (e.g. the square peg problem for smooth curves) has a non-closed matrix | PROVED (elementary) |
| Thm 3 | (a) A lower bound on the level of a *single* sentence, relative to a theory $T$, implies that the sentence is independent of $T$. (b) There is no uniform computable translation of $\Sigma^1_1$ sentences into arithmetical (or hyperarithmetical) ones; every collapse is problem-specific | PROVED |
| Thm 4 | **Own-family triviality.** If $\forall x\,Q(x)$ is true, the family $\{e:Q(x_e)\}$ is all of $\mathbb N$. Any completeness lower bound for a conjecture's own instance family refutes the conjecture | PROVED (elementary) |
| Thm 5 | For computable continuous families $\Phi_e:2^{\mathbb N}\to\mathcal K([0,1])$, "some member has Hausdorff dimension $\le\log2/\log10$" is $\Sigma^1_1$-complete (with a dimension gap: the members not meeting the bound all have dimension $\log9/\log10$). "Some member has upper box dimension $<c$" is $\Sigma^0_2$ for every such family | PROVED |
| Cor 5.1 | Upper-Minkowski Kakeya is $\Pi^0_2$. Hausdorff (and lower-Minkowski) Kakeya is face-value $\Pi^1_1$, and its negation lies in a cell that is $\Sigma^1_1$-complete for dimension questions | PROVED |
| Prop 6 | Every face-value $\Sigma^1_2$/$\Pi^1_2$ census item is Shoenfield-absolute. The face-value $\Pi^1_3$ Banach–Mazur rotation problem is the one item not covered | RESTATED (prior art) |

## Relation to the thesis

This tests **claim 2**, the claim that famous open problems carry hidden $\Sigma^1_1$ structure that analysts have not classified.

* Theorem 1 is the general *collapse lemma*. The analytic content of a problem (compactness, $\sigma$-compactness, continuity of the defining condition) decides whether the face-value projective quantifier is real. The companion census package applies it to 40 named problems: 29 collapse to $\Pi^0_1$–$\Pi^0_4$.
* Theorems 3 and 4 **correct** the methodology of claim 2. "Auditing a famous problem for hidden $\Sigma^1_1$ structure" can only produce upper bounds, or completeness for a *relaxed* family. A lower bound for the sentence itself is an independence proof. A lower bound for the conjecture's own instance family is a disproof.
* Theorem 5 is a positive kernel. Where a problem genuinely sits in a complete cell (Hausdorff dimension minimisation over compact families, the form of the Kakeya conjecture), the relaxed family is $\Sigma^1_1$-complete. Such a family can be compiled into the $\Sigma^1_1$-complete rings of the project. The arithmetical box-dimension version cannot be complete in that sense.

## Prior art

The cell theorem consists of standard facts of effective descriptive set theory: Kleene normal form and hierarchy theorem; König/compactness; Jockusch–Soare low basis theorem; Hurewicz-type closed embeddings of Baire space. Π¹₁-complete sets arising in analysis have been studied for a long time: Mazurkiewicz (differentiable functions), Hurewicz (countable compact sets), Kechris–Louveau (sets of uniqueness), Kechris–Louveau–Woodin, Becker, Bourgain and Bossard (classes of Banach spaces), Mattila–Mauldin (Borel class of Hausdorff dimension). Kechris's *Classical Descriptive Set Theory* collects many of these. That literature refutes the sociological half of claim 2. T. Tao's quantitative reformulation of periodic Navier–Stokes regularity (arXiv 0710.1604, Theorem 1.4, opened) is a problem-specific collapse of exactly the kind Theorem 3(b) says is necessary. Our own LogicalFormOfDecidabilityQuestions and SetTheoreticIndependenceVersusTheDecidabilityHierarchy (absoluteness) and LogicalFormOfSchanuelsConjecture ($\Pi^0_3$) are used as prior art.

New here, as far as we know: the cell table stated as a collapse criterion for conjectures; the density-transfer reading of "known on a dense class"; the own-family triviality as a correction to the audit programme; the $\Sigma^1_1$-completeness with dimension gap in Theorem 5, contrasted with the $\Sigma^0_2$ box-dimension version. Each of these is short, and some may be folklore.

## Open questions

1. Is the Hausdorff Kakeya conjecture ZFC-provably equivalent to an arithmetical sentence (e.g. via a discretised multi-scale estimate)? Theorem 5 shows that no argument using only "dimension over a compact family" can give this. It must use the geometry of segments.
2. Multi-block version of Theorem 1: a sharp criterion for $\forall\exists$ blocks over Polish spaces (the shape of the invariant subspace problem).
3. Kakeya-specific completeness: is "the $\Pi^0_1$ subclass $P_e\subseteq\mathfrak K_n$ contains a set of Hausdorff dimension $<n$" $\Sigma^1_1$-complete as $e$ varies?

## Credits

S. C. Kleene; C. Jockusch and R. Soare; W. Hurewicz; J. Shoenfield; P. A. P. Moran and J. Hutchinson (self-similar dimension); P. Mattila and R. D. Mauldin; A. S. Kechris, A. Louveau, W. H. Woodin; H. Becker; T. Tao. Project context: D. Ganz, Hexagon 2612.00734 (the analytic hierarchy of Diophantine problems).

Files: [Proof.md](Proof.md).
