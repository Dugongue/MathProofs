# The three Left to Solve Lean statements of 2026-12-11 are faithful: an independent audit

Status: written proof, not independently audited.

## Summary

On 2026-12-11 Left to Solve accepted three Lean results. Two of them are marked "statement being verified". This package is an independent fidelity audit of all three statements against their sources, done by reading the merged statement files and the merged proof files (read only; nothing was built or run).

Verdict: **no mistranslation in any of the three.** Each Lean statement says what its source says, the edge cases agree, and each proof proves exactly the stated `main` (or its negation). The audit does record four points that a reader of the Lean statements should know, listed below as findings F1 to F4.

| Result | Source | Lean statement | Verdict |
|---|---|---|---|
| Rosenfeld's generalization of Vizing's theorem is false | Open Problem Garden, "A generalization of Vizing's Theorem?" | `OMA.S_opg_a_generalization_of_vizings_theorem.main`, refuted by `OMA.disproof : ¬ main` | faithful |
| Egan's bound is beaten for every n > 7 | Wikipedia "Superpermutation", open question after the n = 7 records | `OMA.S_wp_superpermutation.main`, proved by `OMA.solution` | faithful (the question was already stale, F3) |
| Bondy's conjecture for all graphs | arXiv 2606.03696, Conjecture 1 (Bondy 1980) | `Arxiv.«2606.03696».bondy_conjecture` (formal-conjectures), proved by `OMA.solution` | faithful |

## Main theorem (audit statement)

**Theorem.** (1) For every finite simple d-uniform hypergraph and every r, the Lean hypotheses and conclusion of the Rosenfeld statement are equivalent to Rosenfeld's, for d ≥ 2; the excluded case d = 1 is true, and a finite refutation refutes the conjecture for infinite hypergraphs too. Hence `¬ main` is exactly "Rosenfeld's conjecture is false".
(2) `IsSuperpermutation` and `eganBound` are the textbook notions for every n > 7, with no truncated subtraction.
(3) `IsKConnected`, `circumference`, `offWalk`, the real-valued degree bound and the `+ 1 ≤ k` form together express Bondy's Conjecture 1 exactly, including k = 1 (Dirac) and all degenerate graphs.

## Findings

- **F1 (Rosenfeld: the numbers live in the proof, not in the statement).** The exported Lean facts are `¬ main` and `grid_exists`, which is existential. The parameters d = 2^128, n = 2^192, r = 3·2^190, independence bound 608·2^{192(2^128−1)−10} and the colour lower bound χ ≥ (16/19)·2^192 are read from the proof term. They are checked by Lean but are not part of any checked statement. Anyone citing "χ ≥ 1.12 r" should cite the proof, not the statement.
- **F2 (Rosenfeld: the coloured objects).** The Lean colouring is a function on all finsets; only its values on edges matter, so it is the OPG notion. `(e ∩ e').card = d − 1` with `e ≠ e'` is "share d − 1 vertices", because distinct d-sets meet in at most d − 1 points.
- **F3 (superpermutations: the question, not the statement).** The statement is the faithful universal reading of the open question the Wikipedia page poses. The site files it as a known result, now formalized. That label is right: sub-Egan constructions for n ≥ 8 had been posted before this PR (see the companion package SuperpermutationSubEganExactLength in this repository). Independently of that package, the invariants of the Lean construction (`total_short`, `cycles_count`) give a word of length n! + (n−1)! + (n−2)! + (4/5)(n−3)! + (2n−7)(n−4)!/40, so the margin below Egan is about (3/20)(n−3)!.
- **F4 (Bondy: no hidden `sorry` route).** The proof imports the formal-conjectures file, whose `variants` (k = 1, 2, 3, 4, large n) are `sorry`. The merged proof does not call any of them: it re-proves k = 1, 2, 3 itself (`OMA.BondySmall.one/two/three`) and reaches `bondy_conjecture` through its own `catalogue_of_cut_path_bills`. In particular the Lean proof does not use the Ma–Ning–Zhao large-n theorem. This is a reading of the source, not an axiom printout.

## Comparison

| Question | Previous | Ours | Status |
|---|---|---|---|
| Is the Rosenfeld Lean statement the OPG conjecture? | "statement being verified" | yes; d = 1 exclusion harmless; finite refutes infinite | written check |
| Which (d, r) does the refutation use? | "grid of size 2^192" | d = 2^128, r = 3·2^190, χ ≥ (16/19)·2^192 ≥ (64/57) r (read from the proof) | read from Lean proof |
| Is the superpermutation statement faithful? | site: known result | yes; stale as a question, faithful as a statement | written check |
| Margin of the Lean superpermutation | — | (6n−17)(n−4)!/40 + n − 3 ≈ (3/20)(n−3)! | agrees with companion package |
| Is the Bondy Lean statement Conjecture 1? | "statement being verified" | yes, including k = 1 and acyclic graphs | written check |
| Does the Bondy proof lean on sorried variants? | — | no call found | source reading |

## Open questions

- An axiom printout of the three `OMA.solution`/`OMA.disproof` declarations in a clean environment, to turn F4 from a source reading into a check.
- Whether the formal-conjectures `variants.four` attribution (Fan 1990 with Theorem 6.1 of 2606.03696) matches the source; it is outside the merged statement and was not audited here.

## Credits

Rosenfeld (conjecture, via the Open Problem Garden); the Lean refutation by GitHub user bufoproover, submitted by @deetilya, Left to Solve PR github.com/lefttosolve2/open-math-agents/pull/252142, statement by @ishaanzee. Egan (2018 bound); Pantone and Raudvere (2026 constructions); the Lean proof by @aleph-rho, PR github.com/lefttosolve2/open-math-agents/pull/252005. Bondy (1980 conjecture); Ma, Ning and Zhao, arXiv 2606.03696; the Lean proof by @zaileron, PR github.com/lefttosolve2/open-math-agents/pull/197934; the statement from google-deepmind/formal-conjectures.
