# Prime ratios and counting problems

Four written proofs address questions collected by Left to Solve. The notes link to the precise statements and acknowledge the earlier reductions. No Lean certification or historical priority is claimed.

* [Prime ratios](Ratios/README.md) gives a common prime denominator for any fixed number of intervals and four exact ranges for the least denominator bound. The [chain verifier](Ratios/cover.cpp) uses integer arithmetic.
* [Quasi-fixed points](QuasiFixedPoints.md) proves rationality for all polynomial self-maps over finite fields. For general correspondences it identifies eventual periodicity of the indices with infinite solution sets.
* [Equal window sums](Windows/README.md) gives a rectangular counting polynomial and the square specialization A146126. The [verifier](Windows/verify.py) calls the [finite enumerator](Windows/count.cpp).
* [Growth of distinct words](Growth.md) bounds language growth by geometric means over cycles and gives a randomized relative approximation scheme, including a matrix-weighted extension.
