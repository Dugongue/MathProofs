# A gap-two counterexample and tests for positive prime-pair counts

## A negative answer for arbitrary nonsplit pairs

The [counterexample](Counterexample.md) consists of two integer tensors of shape $27\times27\times54$. Their third slice lattices are both nonsaturated. The ranks are

| Tensor | Third flattening | Rational rank | Integral rank |
|---|---:|---:|---:|
| $A$ | 53 | 53 | 55 |
| $B$ | 53 | 53 | 55 |
| $A\oplus B$ | 106 | 106 | 109 |

The proof excludes every decomposition of an individual block with 54 terms, constructs a shared 109-term decomposition, and uses the [small total excess theorem](SmallExcess.md) for the matching lower bound on the sum. The key arithmetic step chooses a prime after restricting the possible products in a shorter list. A single reduction of either tensor would miss the obstruction.

The [construction and checks](Construction.md) include a generator, independent finite checks and a verifier for the [explicit tensor data](PairData.md). The proof of the lower bound is written mathematics. The programs confirm the required finite identities, including every entry of all 108 direct-sum slices. There is no claim of Lean verification or of a failure of additivity for these tensors over a field.

## Prime-pair positivity

For even $n\ge4$, $R(n)$ counts ordered prime pairs of sum $n$. The integer recovered by the [Taylor and congruence test](Congruences.md) is precisely $R(n)$. We study when this count must be positive.

* The [local criterion](LocalFactors.md) would force a prime pair if just one admissible interval and progression has enough complementary summands with factor count equal to one modulo three after sifting. A counterexample must have a simultaneous bias throughout all the specified intervals and small moduli. It must still admit many disjoint representations by a prime plus a product of two or three primes.
* The [rare prime class estimate](RareClass.md) treats a possible very close real zero of a Dirichlet $L$-function. Under its hypotheses the fixed signs are determined at every target in a specified range. Away from the adverse residue classes one obtains at least half the predicted prime-pair count.
* [Short segments of adverse progressions](AdverseIntervals.md) give a positive proportion of represented targets even in those classes, in every sufficiently long segment under the stated zero hypothesis. The hypothesis is conditional. A positive filter sign there can coexist with a positive prime-pair count.

The local bias has not been excluded and the adverse-class estimates allow individual zero counts. **Goldbach remains unresolved.** The [arithmetic checks](Checks.md) reproduce finite tests. The supporting sieve estimates and earlier filter definitions are included.
