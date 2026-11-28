# Schatten prefix ordering in Lean

The Lean theorem states that any nonempty finite family of Schatten-p operators with pairwise orthogonal ranges admits one permutation whose every prefix obeys the bound with exponent min(1/2, 1/p). It works for all real p ≥ 1 and arbitrary complex Hilbert spaces. It uses approximation numbers and expresses the estimate in p-th powers.

[Complete Lean proof](SchattenPrefixOrdering.lean) · [Informal proof and sharpness examples](../FurtherOpenProblemAnswersNovember28/SchattenPrefixRearrangement.md) · [Source question](https://mathoverflow.net/questions/490183/)

The standalone file imports Mathlib. The theorem schattenPrefixOrdering was checked with Lean 4.33.1 and depends only on the standard Lean axioms.
