# Lean proofs for the November 28 open-problem answers

| Result | Kernel-checked scope |
| --- | --- |
| [Gerling's converse](GerlingMultiorbitalC30.lean) | Two faithful actions of the cyclic group of order 30 on the same 242-leaf star. The bivariate multiorbital polynomials agree and the orbital polynomials differ. |
| [Maximum graph-polynomial exponents](GraphPolynomialMaxRad.lean) | General degeneracy and maximum-degree bounds, with equality for finite regular graphs over every nonzero commutative ring. |
| [Minimum graph-polynomial exponents](GraphPolynomialMinRad.lean) | The eight-vertex Möbius ladder is cubic and 3-chromatic and has a supported monomial with only one distinct positive exponent. |
| [Chen's Conjecture 4](ChenCongruenceCounterexample.lean) | The original cosine-sign permanents have residues 6 and 24 modulo 27 at the two orders in the counterexample. |
| [Chen's Conjecture 2 at p = 2](ChenPrimeTwo.lean) | The period-two congruence for the original sequence modulo two and the exact parity of every positive order. |
| [Signed Laplacian permanent](SignedLaplacianBound.lean) | The unweighted spanning-tree lower bound for every finite simple signed graph. |
| [Positive boundary moments](PositiveMomentCounterexample.lean) | Question 4 of MathOverflow 229107, with the original continuous arclength density condition and every positive moment equal to zero. |
| [Schatten prefixes at p = 4](SchattenP4Prefixes.lean) | The simultaneous prefix bound for finite rectangular complex matrices with pairwise orthogonal ranges. |

Each Lean file imports Mathlib only. For the complete informal arguments, including broader scopes, see [the original proofs](../FurtherOpenProblemAnswersNovember28/README.md).
