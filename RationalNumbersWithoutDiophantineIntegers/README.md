# What survives over Q without "Z is Diophantine in Q"

**Status: internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed.** Informal mathematics. Full text: [Paper.md](Paper.md).

Bhargava–Burungale (arXiv 2611.16130, preprint; "BB") announce that Z is a Diophantine subset of Q. This note sorts the invariants of Diophantine undecidability over Q into three groups: unconditional, needing BB, and refuted by BB.

## Results

| # | Statement | Hypothesis | Verdict |
|---|---|---|---|
| Q1 | At every shape with n + 1 > (d − 1)2^d, H10(Q) is decidable for all f whose homogenisation is nonsingular, and so generically decidable. Method: Birch's theorem in a box around a real zero with x_0 ≠ 0; Chevalley–Warning plus Hensel off the discriminant | none | VERIFIED-MODULO-UNREAD (Birch 1962, classical) |
| Q2 | Inclusion and equality of Diophantine subsets of Q^m are co-H10(Z)-hard and in Π2. Method: Koenigsmann's Diophantine definition of Q ∖ Z | none | VERIFIED-MODULO-UNREAD (Koenigsmann 2016) |
| Q3 | Inclusion of zero sets over Q is ≡_m co-H10(Q). So projection, not zero-set inclusion, is what detects Z unconditionally | none | VERIFIED |
| Q4 | "Infinitely many rational points on P(x, y) = 0" is Σ1 (Faltings, Mazur's torsion bound); decidable if Ш is finite | none for Σ1 | VERIFIED (Σ1, with classical inputs); decidability VERIFIED-MODULO-UNREAD |
| Q5 | BB refutes Mazur's conjecture on real closures of rational points for all varieties, for smooth quasi-projective varieties, and in its semialgebraic form. The smooth projective form is not refuted by this argument | BB | VERIFIED-MODULO [BB Thm A; Cornelissen–Zahidi Conj. 2.1; sources read] |
| Q6 | H10(Z[S^{-1}]) is 1-complete for every finite S | none | VERIFIED-MODULO-UNREAD (classical Diophantine definitions of Z_(p) in Q) |

Paper.md §7 gives the full table: invariant × {unconditional over Q, needs BB, refuted by BB}.

## Known versus new

Q3, Q4 and Q6 assemble classical facts. Q1 is a direct consequence of Birch's theorem, and Q2 a one-line consequence of Koenigsmann's theorem; neither was found stated as such. In Q5, the implication from Mazur's conjecture to "no Diophantine model of Z in Q" is Cornelissen–Zahidi Thm 3.6. Its contrapositive under BB, and the smooth and semialgebraic refinements, are immediate; they were not found stated.

## Open

The smooth projective form of Mazur's conjecture under BB. An unconditionally undecidable fixed shape over Q. Unconditional Π2-completeness of inclusion. Inf on genus-one plane curves without finiteness of Ш.

## Credits

M. Bhargava and A. Burungale. J. Koenigsmann. B. Poonen. B. J. Birch. B. Mazur. G. Cornelissen and K. Zahidi. J.-L. Colliot-Thélène, A. Skorobogatov and P. Swinnerton-Dyer. G. Faltings. Yu. I. Manin. S. Anscombe and A. Fehm. J. Myhill.
