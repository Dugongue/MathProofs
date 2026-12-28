# Proof audit of signed isomorphism tests and semisymmetric graphs

**Verdict.** The revised integer correction gives exactly the decision bit if its local counts have the stipulated encodings. The old derived-factor criterion fails even at order eight. The replacement extension argument accounts for the missing relations. The graph quotient and its binary refinement have direct mathematical proofs independent of signed counting.

This is a proof review of the named manuscripts. **Established** below means a cited result or a mathematical implication checked here. **Conditional** identifies a dependency accepted for that inference, including lemmas proposed elsewhere in the series. **Open here** means that the arguments under review do not decide the question. This terminology makes no priority claim.

| Question | Established in the review | Remaining dependency or limit |
|---|---|---|
| [Uniform TI and special-linear TI](Counting.md) | A common coset argument and exact integer correction | Uniform realization of every local count in the dense input model |
| [Sylow selection and normalizers](Counting.md) | Weighted flags isolate an order label. Relative weights change with the orbit relation | Canonical codes and section tests. Equality tests and restricted outputs have different hypotheses |
| [Permutation sections](Extensions.md) | Intrinsic faithful action of the radical quotient with trivial centralizer | Complete lists, signed permutation comparison and simultaneous layer tests |
| [Solvable extensions](Extensions.md) | Failure of factor matching and validity of the relator and fibre arguments | Uniform control of the entire lift transcript and separate large-prime results |
| [Semisymmetric graphs](Graphs.md) | Split comparison projection, with a 2-group kernel in the rigid binary version | Cospectrality uses a separate construction. Signed consequences require the tensor results |

## Conventions that affect the conclusions

A GapP expression sums polynomial-time signs over polynomial-length strings. SPP requires the characteristic function itself as this **integer** sum. For WPP the positive value can be a nonzero efficiently specified input-dependent multiplier. LWPP restricts that multiplier to the length. A signed bit can be used inside a bounded transcript by multiplying independent copies of the bit or its complement for guessed answers. The first incorrect answer has total weight zero. Polynomial total expanded length is essential. This argument cannot simply substitute a WPP value for a bit. See [Fenner, Fortnow and Kurtz](https://www.cse.sc.edu/~fenner/papers/gaps.pdf).

A decision statement about a specified language does not give a comparison, a canonical form, or a reduction between two orbit problems. In particular common membership in SPP does not settle the comparison of reduction classes in [Chen et al., Question 1.9](https://arxiv.org/pdf/2306.03135#page=10).

The audit concerns mathematical proofs. No experiments or formal verification enter the conclusions. The general recovery questions for large simple factors and nonunique encodings are outside the review.
