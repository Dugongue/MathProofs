# Further applications of the December results

This continuation contains fourteen research notes and a correction to the [original catalogue](README.md). The most direct Manin application is a decision boundary for polynomial Pell equations. A second group of results distinguishes systems that can be decided by looking at prime powers from systems that defeat every finite congruence check.

**Correction.** Use [Local lifting and recurrence zeros, revised item 4](LocalZeros.md) wherever the original guide links to local lifting. [Bacik, Ouaknine, Purser and Worrell, footnote 7 and Theorem 11](https://arxiv.org/pdf/2504.14413#page=10) give a counterexample to the broader conference lemma. With their hypotheses, common zeros of coprime polynomials in the index and power variables are rational. Allowing logarithm variables in general leaves only a linear relation among logarithms with coefficients affine in the zero.

## Manin and the location of multiplication

| Question | Conclusion | Main input |
|---|---|---|
| [How many Taylor coefficients may be tested?](PellJets.md) | For the common Pell equation away from branch points, arbitrary orders at nontorsion points and orders through two at torsion points are decidable. Order three at zero can express integer multiplication. | Elementary for the common base. Effective Zilber–Pink for a several-base extension under a lifting condition. |
| [Can one fixed test encode everything?](OneModulus.md) | Yes. One integral congruence modulo a fixed irreducible polynomial cubed, quadratic in the Pell variables and affine in the input, already gives a complete problem for computably enumerable sets. The square is decidable. | Pell identities and the Diophantine representation theorem. |
| [Can smoothness remove the obstruction?](SmoothDiagonal.md) | A fixed diagonal family has smooth geometrically integral affine fibers over a number field and two polynomial sections over localizations. Deciding which fibers have integral points remains complete. | The earlier Büchi square test via effective Vojta. |
| [Can every finite quotient miss an orbit obstruction?](Orbit.md) | Fixed commuting integral unipotent matrices and a fixed subspace exhibit this behavior. A second construction gives one hyperplane using tensor squares. | The smooth family, then explicit linear algebra. |

The Pell reduction is elementary even though the several-base algorithm uses a December input. In the integral reduction, the second-order coefficient of a product carries a product of integer indices. A single irreducible modulus of sufficiently high degree separates all the residual equations. This treats a particular encoding of [Manin’s systems](https://arxiv.org/pdf/2007.10632), leaving the general classification of bilinear maps separate.

## Local tests for coupled indices

* [A single prime](SinglePrime.md) suffices for multiplicatively independent rational principal units under the stated rank, dimension and valuation conditions. A projection algorithm lists all the solutions.
* [Pell recurrences](Pell.md) give a concrete case. For radicands $2,3,6$ with two indices, use $23$ whenever the linear equations determine the recurrence coordinates uniquely on every consistent geometric fiber. The three unit residues $13,9,6$ have order $11$. The local equivalence uses the p-adic Schanuel input. Only the stated general size estimate for the prime uses the zeta input.
* [Two-prime certificates](TwoPrimes.md) cover positive rational bases with a strict dimension bound on each index projection, allowing positive-dimensional fibers. A common tuple of residues for the two primes matters. The argument uses the p-adic Schanuel input and the cited results on twisted zeros.
* [A complete description of obstructing moduli](Moduli.md) for one family explains why tests at 7 and 29 can pass separately but fail together. Every failure there has a two-prime witness at depth one. This example is elementary.

## Algebraic dynamics and words

* [Weighted automata](WordTests.md) admit exact equality tests with bounded ambiguity on context-free inputs under the fixed torus hypotheses. The strict tests require the stated positivity and asymmetry.
* [Switching schedules](Schedules.md) give a Presburger description of all accepted durations for diagonalizable phases with a bound on the total distinct eigenvalue count across phases. The proof descends through rational function fields.
* [Quantum thresholds](Quantum.md) distinguish attaining a value from approaching it for the specified block products and monomial gates. Enforce equalities before taking the closure.

These algorithms retain the fixed dimension and supplementary data of the effective Zilber–Pink calculation. Schanuel supplies particular transcendental specializations and the exponential decision argument where used.

## Uniformity and decidable arithmetic fragments

* [Computing uniform bounds](UniformBounds.md) explains how to search for geometric certificates and then induct on dimension to compute a bound $B(d,g)$ for rational points on curves. It gives no practical complexity bound.
* [Möbius transforms of images](Mobius.md) give equality or a uniformly bounded intersection for the stated simply branched maps. Applications include fourth moments, sum and product sets and quantifier elimination.
* [Mixed powers and local tests](MixedPowers.md) add power predicates of exponents at least four and suitable polynomial images. Real and finite-place conditions may be mixed in this unary language. The fourth-moment estimate applies to arbitrary polynomial images of degree at least four.

The algorithmic arguments in this group use the effective Vojta manuscript. An existence theorem for the bound alone would leave the enumerations unfinished.

## Checks and scope

For $a=4^D$ in the moduli example, direct search over a common period agreed with the classification for all $1\le D\le8$ and odd $3\le m\le301$, giving 1,200 checks. In the one-modulus argument the identities for the normalization penalty and the first-order coordinates were also tested by exact polynomial division for $P=4z^2+2z-1$ and exponents $0,\pm5,\pm10,\pm15,\pm20$. These are sample checks. The proofs and hypotheses are in the linked notes.

The [original source index](Bibliography.md) covers the first catalogue. The continuation cites additional papers inline. All deductions here are informal. Results using the [December manuscripts](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/history.md) take their cited claims as inputs. This collection claims neither a complete literature search nor independent formal verification or priority.
