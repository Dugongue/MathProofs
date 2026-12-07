# DiophantineInterpretabilityBetweenRings

**Status: internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed.** Statements marked BB assume Bhargava–Burungale (arXiv 2611.16130): Z is Diophantine in Q.

Among undecidable rings, a finer tier than Turing degree is *what the ring can model positive-existentially*. Write M ≤_D S when M has a Diophantine model (positive-existential interpretation: tuples, Diophantine equality, Diophantine graphs) in S. This package sorts the standard undecidable rings by ≤_D. It proves the invariants that are monotone under ≤_D and shows that two candidate invariants are not. It also settles the case of Q((t)).

## Results

| # | Statement | Status |
|---|---|---|
| 1.2 | Collapse: every listable ring with a Diophantine model of Z is ≡_D Z. So Z, Z[i], O_K, F_q[t], F_q(t), Q(t) (with the usual constants), and Q under BB, form one class | KNOWN (Pasten, arXiv 2012.14054, Thm 3.13, plus the cited definability theorems) |
| 1 | "DPRM holds" versus "models Z" is p.e. bi-interpretability versus mutual interpretability with N, not a ≤_D distinction | KNOWN framework (Pasten Thm 4.10); placement of the list here |
| 1.3–1.4 | Z[i] and every O_K with Aut(K) ≠ 1, in the plain ring language: Z is ∅-Diophantine but DPRM fails. Automorphism-invariant Diophantine sets of O_K need no parameters | PROVED (elementary) |
| 2.1–2.2 | Algebraic parameters can be eliminated: Th∃(R, ā) ≤_1 Th∃(R) for ā algebraic over the prime ring of a domain R | PROVED (antichain of existential types of roots) |
| 2.3 | An algebraic field whose H10 does not compute 0′ has no Diophantine model of Z, even with parameters. This covers the computable fields of intermediate c.e. degree and Haar-almost-all / comeager-many Q̄(σ) | PROVED |
| 2.4 | The algebraicity is needed: H10(R(t)) is decidable, yet Z ≤_D R(t) with the constant t | PROVED from Pop, Tarski, Denef |
| 3.1 | If K is henselian with residue field Q (e.g. Q((t)), Hahn and Puiseux series over Q), then Q ≤_D K without parameters (via the residue map; m = {x ∈ O : 1 + x⁴ is a square}), and BB gives Z ≤_D K without parameters, linked | PROVED (uses Anscombe–Fehm's existential definition of O) |
| 3.2 | Z is not a Diophantine subset of such K, even with parameters | KNOWN ingredients (Fehm; Pop) |
| 4.2 | Orbit counting: a finitely generated C-algebra or field over C (C[z], C(t), C(t₁,t₂), …) cannot interpret, even first-order with finitely many parameters, any uncountable rigid structure. Hence R, R(t), Q_p, Q((t)) are not ≤_D any of them | PROVED |
| 5 | Hasse diagram on Z, Z[i], O_K, Q, F_q[t], F_q(t), R, C, R(t), C(t), C(t₁,t₂), C[z], Q((t)), with the remaining comparisons marked OPEN | PROVED / KNOWN / OPEN per row |

Strongest new statement: Q((t)) has a parameter-free, linked Diophantine model of Z (BB), although Z is not a Diophantine subset even with parameters. So Q((t)) is not an example of "undecidable without any model of Z". Fields of that kind do exist: algebraic fields below 0′ (Cor. 2.3), and pseudo-finite fields of every degree in the companion package GaloisSourcesOfUndecidability.

Non-invariants: characteristic is not monotone (F_p ≤_D Z, and Q ≤_D F_q(t)). The parameter-free H10 degree is not monotone either (Prop. 2.4).

## Known versus new

- KNOWN: Pasten's listability and DPRM transference theorems. Anscombe–Fehm's characterisation of Diophantine henselian valuation rings (Q has no embedded residue, Prop. 6.1(6)). Fehm's subfield theorem for large fields. Pop's theorem that henselian fields are large. The Diophantine definitions and models due to Denef, Denef–Lipshitz, Koymans–Pagano, Alpöge–Bhargava–Ho–Shnidman, Demeyer, Pheidas, Videla, Kim–Roush and Koenigsmann.
- Not found stated: Theorem 3.1 as a statement about Diophantine models of Z (it is immediate from Anscombe–Fehm plus BB), the explicit Fermat-quartic definition of m, Theorem 2.2 for tuples in domains (the single-element field case is in HilbertTenthResidueCores), Corollary 2.3 with parameters, and Theorem 4.2.

## Audit (2026-12-07)

Each proof was re-derived independently, and a refutation was attempted first. No statement was found false.

| # | Verdict | Notes |
|---|---|---|
| 0.2, 1.4, 2.1, 2.2, 2.3, 4.1, 4.2 | VERIFIED | Proofs re-derived. For 2.2 the antichain-of-types argument was checked for tuples in domains. Scope: Th∃ allows inequations. The positive-existential version H10(R, ā) ≤ H10(R) needs ≠ to be Diophantine in R, which holds for fields, Z, O_K and D[T]. For 4.1–4.2: each tuple of S is determined by finitely many coefficients in C. Its orbit under Aut(C/k), with k countable, is determined by their type over k, so there are countably many orbits. A rigid interpretable M has each class fixed, so |M| ≤ #orbits. |
| 1.3 | VERIFIED-MODULO [Koymans–Pagano, arXiv 2412.01768, Thm 1.2; source read] | Corrected: this row needs Z as a Diophantine *subset* of O_K. Alpöge–Bhargava–Ho–Shnidman Cor. 1.2 states only a Diophantine *model*. That is enough for the ≡_D rows but not for 1.3 as stated. |
| 3.1 | VERIFIED-MODULO [Anscombe–Fehm, arXiv 1602.01233, Thm 3.11, Prop. 6.1(6), Cor. 6.2; Bhargava–Burungale, arXiv 2611.16130, Thm A; sources read] | The A–F uniformity covers henselian fields with residue field ≡ Q, so it includes the trivially valued case. BB's definition is parameter-free with integer coefficients, as used. BB is an unrefereed preprint. |
| 1.2 | VERIFIED-MODULO-UNREAD (Pasten Thm 3.13) | |
| 2.4 | VERIFIED-MODULO-UNREAD (Pop; Denef on R(t)) | |
| 3.2 | VERIFIED-MODULO-UNREAD (Fehm's subfield theorem) | |
| 3.3 | VERIFIED-MODULO-UNREAD (residue-cores package, Thm 5; Anscombe–Fehm) | |
| §5 rows citing Koenigsmann (C ∅-Diophantine in C(t), C(t_1,t_2); R ≤_D R(t)) | VERIFIED-MODULO-UNREAD (Koenigsmann) | |

Classification: 1.2 and 3.2 are KNOWN. Theorem 3.1 as a statement about models is FOLKLORE-LIKELY (it is immediate from A–F plus BB). Theorems 2.2 for tuples and 4.2 are NOT-FOUND-IN-LITERATURE.

## Weakest step

Theorem 3.1(a) cites Anscombe–Fehm Cor. 6.2 for the parameter-free existential definition of the valuation ring. The uniformity class used there (henselian nontrivially valued fields with residue field Q) was read from the paper's statements, and its proof was not re-derived. With the constant t the step is elementary: O = {x : 1 + t x² is a square}. The rows of the Hasse diagram for R(t) and C(t₁,t₂) rely on the published constructions of Denef and Kim–Roush, as they are recorded in the literature. These were not re-read.

## Open questions

Is there a rigid listable domain with a Diophantine model of Z for which DPRM fails? (Candidates: F_q(t) and Q(t) with constant t.) Does every field between Q and Q((t)) model Z? How are C(t₁,t₂), C[z], R(t) and Q((t)) mutually ordered? Proof.md §6 has these, plus one conjecture.

## Credits

Davis, Putnam, Robinson, Matiyasevich. Pasten (DPRM for listable structures). Anscombe and Fehm. Fehm. Pop. Denef. Denef and Lipshitz. Koymans and Pagano. Alpöge, Bhargava, Ho and Shnidman. Bhargava and Burungale. Demeyer. Pheidas. Videla. Kim and Roush. Koenigsmann. Faltings. Fermat (quartic case).
