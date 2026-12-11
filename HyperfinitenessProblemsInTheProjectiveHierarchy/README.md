# Hyperfiniteness problems in the projective hierarchy: exact positions, a compiler equivalence, and what "graphic Polish group" means

**Status: informal, not independently audited.** Written proofs in [Proof.md](Proof.md). No Lean, no computation. The union problem, Weiss's question, the Borel boundedness question and the graphic-groups question all remain **OPEN**. Nothing here settles them.

## Summary

The pasted problem list gives countable Borel equivalence relations (CBERs) a "Σ¹₁ / Π¹₁ signature". In fact every question in this area quantifies over Borel codes **and** over Borel witnesses. The questions sit at Σ¹₂ (one relation), Π¹₃ (the conjectures) and Π¹₄ (graphic groups). We prove the following.

* **Hyperfiniteness is not Σ¹₁.** The set of codes of hyperfinite CBERs is Σ¹₂ and Π¹₁-hard. So no uniform encoding of the form "E is hyperfinite ⇔ a compiled analytic system is solvable" can exist.
* **Compiler equivalence.** A uniform encoding "E is hyperfinite ⇔ a compiled system is *unsolvable*" exists **iff** hyperfinite CBERs form a Π¹₁ set (Question 0.1 of Frisch–Shinko–Vidnyánszky). By their Theorem 0.3 it would then follow that increasing unions of hyperfinite CBERs are hyperfinite. So the Σ¹₁ method, used at full strength, is equivalent to an open problem that is at least as hard as the union problem.
* **Weiss's question for one group is a Σ¹₂ statement**, and is therefore immune to forcing. For all amenable groups at once it is Π¹₃. Shoenfield and Martin–Solovay then give precise absoluteness consequences.
* **Reductions between the open problems.** "Every CBER is Borel bounded" is the single Π¹₃ sentence "E_∞ is Borel bounded" and implies the union problem. The union problem reduces Weiss's question to finitely generated groups. Weiss's property passes to subgroups.
* **"Every Polish group graphic"** is the open question of Arant–Kechris–Lutz (arXiv 2409.08624, §4): is every Polish group *graphic*, meaning that every orbit equivalence relation of a Borel action is the connectedness relation of a Borel graph? It is a Π¹₄ sentence. Graphability of a single analytic relation can be ZFC-independent (their Theorem 14), so this question lives where independence is possible, far beyond any Σ¹₁ encoding.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | HYP = {codes of hyperfinite CBERs} is Σ¹₂ (FSV §1.2, via DJK94) and Π¹₁-hard. Hence HYP is not Σ¹₁ and not Borel. The same holds for smoothness | PROVED (elementary reduction from well-founded trees) |
| 2 | There is no Borel map c ↦ S_c into instances of a Σ¹₁ solvability problem with E_c hyperfinite ⇔ S_c solvable | PROVED (from 1) |
| 3 | A Borel map with E_c hyperfinite ⇔ S_c unsolvable (S_c in the O(ℂ²) problem of D. Ganz, Hexagon 2612.00734) exists iff HYP is Π¹₁ on CBER codes (FSV Question 0.1). Such a map would give a positive answer to the union problem | PROVED in pointclass form; ring form PROVED MODULO a relativisation of the compiler (oracle supplied as one entire coefficient; sketched in Proof.md, not audited); implication from FSV Theorem 0.3 (opened) |
| 4 | For a countable group Γ, Weiss's conclusion (all Borel Γ-actions hyperfinite) ⇔ the shift E(Γ, (2^ℕ)^Γ) is hyperfinite. So "Weiss(Γ)" is Σ¹₂ in a code of Γ and absolute between transitive models containing Γ. Weiss for all countable amenable groups, and the union problem, are Π¹₃ sentences | PROVED |
| 5 | Absoluteness: any forcing extension and any inner model containing Γ agree on Weiss(Γ). A counterexample to Weiss's question (or to the union problem) in an inner model is a counterexample in V. If every set has a sharp, both questions are invariant under set forcing | PROVED (Shoenfield; Martin–Solovay for the last clause) |
| 6 | Weiss(Γ) ⇒ Weiss(Δ) for every subgroup Δ ≤ Γ | PROVED (induced action) |
| 7 | Union problem positive ⇒ (Weiss for all countable amenable groups ⇔ Weiss for all finitely generated amenable groups) | PROVED (folklore) |
| 8 | "Every CBER is Borel bounded" ⇔ "E_∞ is Borel bounded", a single Π¹₃ sentence, and it implies a positive answer to the union problem | PROVED from Boykin–Jackson (as stated by Coskey–Schneider, Thm 1.3 and Prop 3.4, opened) |
| 9 | Chain: [E_∞ Borel bounded] ⇒ [union positive] ⇐ [HYP is Π¹₁] ⇔ [a Π¹₁ compiler certificate exists] | PROVED (assembly of 3 and 8) |
| 10 | "G is graphic" is Π¹₄ in a code of G, and so is "every Polish group is graphic". Borel graphability is Σ¹₃ and, by AKL Corollary 16, not ZFC-provably equivalent to any Π¹₃ formula. Graphability of the analytic relation F₁ is equivalent to "there is a non-constructible real" (AKL Theorem 14) | PROVED (placement); cited results opened |
| 11 | Corrections to the pasted list: Weiss for polynomial growth is Jackson–Kechris–Louveau 2002 (not the asymptotic-dimension paper, which does polycyclic groups and free actions of a class including the lamplighter); for Gromov hyperbolic groups what is known is hyperfiniteness of *boundary* actions, not of all actions (Bernoulli actions of non-amenable groups are not hyperfinite) | CORRECTION |

## What the Σ¹₁ method did and did not give

*Step 1.* The infinite witness for hyperfiniteness is a Borel reduction to E₀, coded by a real. Checking it needs a universal quantifier over points, so a single relation is Σ¹₂, not Σ¹₁. The conjectures add a universal quantifier over codes and become Π¹₃.

*Step 2.* A Σ¹₁ compiler (O(ℂ²) with z_j and e^{2πiz_j}, or W(ℤ) with a Frobenius) can only represent a Σ¹₁ predicate as solvability, or a Π¹₁ predicate as unsolvability. Result 1 rules out the first for hyperfiniteness. Result 3 shows the second is *equivalent* to FSV's Question 0.1, which would also solve the union problem.

*Step 3.* So no Nevanlinna, rigidity or p-adic Hodge argument on compiled systems can decide hyperfiniteness uniformly unless Question 0.1 has a positive answer. Even then, a certificate of unsolvability is a proof of hyperfiniteness of one relation, which brings no uniform information.

*Problem-level content.* Results 4–9 are reductions and absoluteness facts about the open problems themselves. A counterexample to Weiss's question must also be invisible to measure (amenable actions are μ-hyperfinite for every μ, by Connes–Feldman–Weiss) and to category (every CBER is hyperfinite on an invariant comeager set, as cited in FSV §2). By Result 5 it cannot be produced by forcing over a model where Weiss(Γ) holds for that Γ.

## Prior art

Dougherty–Jackson–Kechris 1994; Weiss 1984; Jackson–Kechris–Louveau 2002; Gao–Jackson 2015; Schneider–Seward; Conley–Jackson–Marks–Seward–Tucker-Drob (arXiv 2009.06721); Grebík–Marks–Rozhoň–Shinko (arXiv 2608.22565); Frisch–Shinko–Vidnyánszky (arXiv 2409.16445, Questions 0.1, 0.2, Theorems 0.3, 0.5, Problems 5.1–5.3); Boykin–Jackson 2007; Coskey–Schneider (arXiv 1103.2312); Thomas (Martin's conjecture ⇒ not all CBERs Borel bounded, as cited there); Arant–Kechris–Lutz (arXiv 2409.08624: Definition 34, Theorems 14, 36, 37, Corollaries 16, 43, Question 3); Hartman–Mycielski; Shoenfield; Martin–Solovay; Marquis–Sabok and Huang–Sabok–Shinko (boundary actions). Our earlier packages `SetTheoreticIndependenceVersusTheDecidabilityHierarchy` and `AnalyticCompletenessOfDiophantineProblemsInTwoVariables` supply the absoluteness framing and the Σ¹₁-complete target.

## Open questions

- FSV Problem 5.2: if the union problem is positive, is HYP Π¹₁? By Result 3, a positive answer would make hyperfiniteness exactly a compiled unsolvability statement.
- Is "every Polish group is graphic" decided by ZFC? Is it even forcing-absolute without large cardinals? Graphability of F₁ shows that the level is right for independence.
- Is the set of codes of countable groups satisfying Weiss's conclusion Π¹₁-hard? By Result 6 it is closed under subgroups.

## Credits

Mathematics as cited. The placements, the reduction in Result 1, the compiler equivalence in Result 3 and the assembled chain are ours. Informal, not independently audited.
