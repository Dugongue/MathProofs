# Conditional reductions in Diophantine undecidability

**Status: internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed.** Informal mathematics. Full text: [Paper.md](Paper.md).

This note quarantines the conditional results of a group of packages on Diophantine undecidability. Each is stated as an explicit implication from a named hypothesis and proved in full. Nothing unconditional is claimed.

## Hypotheses

| Name | Statement | Source and status |
|---|---|---|
| FF | every c.e. subset of N has a finite-fold Diophantine representation over N | Matiyasevich's problem. Implied by SF |
| SF | the same, single-fold | announced in two 2026 preprints, one of them Cantone–Omodeo, arXiv 2611.38234. Unrefereed, and over N only |
| SF_Z | single-fold representations with integer unknowns | open. It follows from SF plus a single-fold Diophantine definition of N in Z, which is also open |
| BB | Z is a Diophantine subset of Q, parameter-free | Bhargava–Burungale, arXiv 2611.16130, Thm A (preprint) |
| Ш | Ш(E/Q) is finite for every elliptic curve E/Q | conjecture |

## Results

| # | Implication | Verdict |
|---|---|---|
| D1 | FF ⇒ Inf Π2-complete, Fin Σ2-complete, over N and Z | VERIFIED |
| D2 | SF ⇒ for every M, "number of solutions in N lies in M" ≡_m {e : W_e has size in M}. "Exactly k" is D_2-complete (k ≥ 1) | VERIFIED |
| D3 | SF_Z ⇒ the same over Z (SF alone does not visibly suffice) | VERIFIED |
| D4 | FF plus a finite-fold Diophantine model of N in a ring R (including the constant ι(1)) ⇒ Inf_R Π2-hard. Under SF, single-fold models transfer every count | VERIFIED |
| D5 | FF ⇒ a large field with a finite-fold model of N has existential theory not ≤_T 0′. In particular no computable large field has one | VERIFIED |
| D6 | BB ⇒ every subring of Q has H10 ≥_m H10(Z) (1-complete if c.e.); DPRM over Q; inclusion of Diophantine subsets of Q Π2-complete | VERIFIED-MODULO [BB Thm A, source read] |
| D7 | BB ⇒ Mazur's conjecture on real closures of rational points is false, already for smooth quasi-projective varieties (and in its semialgebraic form) | VERIFIED-MODULO [BB Thm A; Cornelissen–Zahidi Conj 2.1, sources read] |
| D8 | Ш ⇒ "infinitely many rational points on a plane curve" is decidable (the positive half is unconditionally semi-decidable) | VERIFIED-MODULO-UNREAD (rank computability and Manin's theorem under finite Ш) |

## Known versus new

D1 and D2 over N are folklore consequences of Matiyasevich's problems. D6 is largely stated by Bhargava–Burungale. D7 is immediate from BB. The implication from Mazur's conjecture to the non-existence of Diophantine models is Cornelissen–Zahidi, Thm 3.6. D8 is folklore. Not found stated: D2 for arbitrary M, the gap between SF and SF_Z (D3), D4 with the constant ι(1) made explicit, and D5.

## Open

A single-fold Diophantine definition of N in Z. A finite-fold Diophantine definition of Z in Q or in O_K. The smooth projective form of Mazur's conjecture under BB. Large fields with existential theory above 0′ carrying a finite-fold model of N.

## Credits

Yu. Matiyasevich (finite-fold and single-fold problems). M. Bhargava and A. Burungale. D. Cantone and E. G. Omodeo. B. Mazur. G. Cornelissen and K. Zahidi. J.-L. Colliot-Thélène, A. Skorobogatov and P. Swinnerton-Dyer. B. Poonen. F. Pop. J. Myhill. G. Faltings. Yu. I. Manin. J. W. S. Cassels.
