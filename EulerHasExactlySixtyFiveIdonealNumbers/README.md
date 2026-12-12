# Euler's 65 idoneal numbers are all of them

Status: written proof, not independently audited; uses the 41 statements of Alpöge et al. (Dec 2026) as theorems.

## Summary

The Wikipedia list asks: "Are there 65, 66, or 67 idoneal numbers?" Answer: **65**. Weinberger (1973) proved the known list complete under GRH for the L-functions of real quadratic characters. Those L-functions divide Dedekind zeta functions of quadratic fields, so ExtendedRiemannHypothesis (Alpöge et al., Dec 2026) supplies exactly the hypothesis needed. Section 3 records, with proofs or exact citations, the status of the other analytic-number-theory entries of the list under ExtendedRiemannHypothesis, DedekindConjecture and ArtinHolomorphy: which are settled, which are settled in a regime, and which are untouched and why.

## Main theorem

**Theorem 1.** The idoneal numbers (Euler's numeri idonei) are exactly

1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 12, 13, 15, 16, 18, 21, 22, 24, 25, 28, 30, 33, 37, 40, 42, 45, 48, 57, 58, 60, 70, 72, 78, 85, 88, 93, 102, 105, 112, 120, 130, 133, 165, 168, 177, 190, 210, 232, 240, 253, 273, 280, 312, 330, 345, 357, 385, 408, 462, 520, 760, 840, 1320, 1365, 1848.

Equivalently: the negative discriminants of the form −4n whose form class group has exponent dividing 2 (one class per genus) are exactly −4n for these 65 values of n.

**Theorem 2 (exponent bound, all exponents).** For every e ≥ 1 the imaginary quadratic fields whose class group has exponent dividing e form an explicitly bounded finite set (Weinberger's GRH bound log|D| ≪ e log(e + 1)).

## Table (entries of the list touched here)

| entry | status before | ours | basis |
|---|---|---|---|
| Are there 65, 66, or 67 idoneal numbers? | open (≤ 67 unconditionally) | SOLVED: exactly 65 | ExtendedRiemannHypothesis for imaginary quadratic fields + Weinberger 1973 |
| Artin's conjecture on primitive roots | open | SOLVED, with Hooley's density | ExtendedRiemannHypothesis for the Kummer fields ℚ(ζ_k, a^{1/k}) + Hooley 1967 |
| Do Siegel zeros exist? | open | SOLVED: no; L(1, χ) ≫ 1/log log q effectively | ExtendedRiemannHypothesis for quadratic fields + Littlewood 1928 |
| Lindelöf hypothesis | open | SOLVED, also for every ζ_K and Artin L-function | RH + Littlewood; ArtinHolomorphy for Artin L |
| Density hypothesis for ζ | open | SOLVED (N(σ, T) = 0 for σ > 1/2) | RH |
| Legendre, Brocard | open | PARTIAL (separate package LegendreBrocardOppermannAndricaFailAtMostLogCubedOften) | RH |
| Grand RH; GRH for the Selberg class | open | NOT REACHED beyond Artin L-functions | — |
| Class number problem (infinitely many real quadratic fields with class number 1) | open | NOT REACHED | — |
| Kummer–Vandiver; Siegel's regular-prime density e^{−1/2} | open | NOT REACHED | — |
| Montgomery pair correlation; Hilbert–Pólya; Keating–Snaith moments | open | NOT REACHED | — |

The entries "Riemann hypothesis", "Extended Riemann hypothesis" and "Generalized Riemann hypothesis" are among the 41 statements themselves and are not repackaged.

## Known vs new

Every implication used is classical (Weinberger, Hooley, Littlewood). New here: the check that each needs only Dedekind zeta functions (so ExtendedRiemannHypothesis, not a broader GRH), and the list-wide ledger of what the 41 statements do and do not reach in analytic number theory, with the obstruction named for each entry not reached.

## Weakest step

Theorem 1 cites Weinberger's GRH theorem together with the equivalence "n idoneal ⇔ one class per genus for discriminant −4n" (Gauss; Kani 2011, Corollary 23 and Remark 24). We did not re-run Weinberger's numerical verification.

## Open questions

1. Real quadratic fields of class number 1: is there any route from the 41 statements (for example through the uniform class-group bounds of ClassGroupsAndFields) to infinitely many? We found none; the statement is about fields with large regulator, where no L-function zero information decides the class number.
2. Lang–Trotter-type asymptotics for Frobenius traces need more than Artin holomorphy (only upper bounds follow, Murty–Murty–Saradha); is there a statement among the 41 that gives a lower bound?

## Credits

Alpöge et al. (Dec 2026), ExtendedRiemannHypothesis, DedekindConjecture, ArtinHolomorphy. L. Euler; C. F. Gauss; P. J. Weinberger (Acta Arith. 22 (1973) 117–124); E. Kani (Ann. Sci. Math. Québec 35 (2011)); C. Hooley (J. reine angew. Math. 225 (1967)); P. Moree (Integers 12A (2012), survey of Artin's conjecture); H. Lenstra, P. Moree and P. Stevenhagen (2014); J. E. Littlewood (1912, 1928); E. C. Titchmarsh (The Theory of the Riemann Zeta-Function, 2nd ed., 1986); Y. Lamzouri, X. Li and K. Soundararajan (Math. Comp. 84 (2015)); M. R. Murty, V. K. Murty and N. Saradha (Amer. J. Math. 110 (1988)); R. Brauer (1947).
