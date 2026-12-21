# The permanent as a weighted diagonal-tensor stabilizer count

For `n≥0`, let `Dₙ=∑_{i=1}^n e_i⊗e_i⊗e_i` over `F₂`. Let `Sₙ` be the set of triples `(P,Q,R)∈GLₙ(F₂)³` satisfying `(P⊗Q⊗R)Dₙ=Dₙ`. For an explicit `n×n` binary matrix `A`, put

`Zₙ(A)=∑_{(P,Q,R)∈Sₙ} ∏_{i,j:P_{ij}=1} A_{ij}`.

The empty product is one. This is an integer sum: `F₂` specifies the matrices and stabilizer relation, while the weights and output are in the nonnegative integers.

**Theorem.** `Zₙ(A)=perm(A)` exactly. In particular, exact evaluation of this weighted stabilizer count is `#P`-complete under polynomial-time counting reductions, while its positivity, parity, and randomized relative approximation admit the respective known algorithms for the `0–1` permanent.

**Stabilizer proof.** Fix `(P,Q,R)∈Sₙ`. For each output third coordinate `k`, the corresponding matrix slice of `(P⊗Q⊗R)Dₙ` is `P diag(R_{k,1},…,R_{k,n})Qᵀ=E_{kk}`. The rows of `R` span `F₂ⁿ`, so every `P E_{ll} Qᵀ` is diagonal. This matrix is the outer product of column `l` of `P` and column `l` of `Q`, and is nonzero of rank one. A nonzero rank-one diagonal matrix has exactly one nonzero diagonal entry. Thus those two columns both equal `e_{σ(l)}` for some index `σ(l)`, since the only nonzero scalar in `F₂` is one. Invertibility makes `σ` a permutation; hence `P=Q=Π_σ`. Substitution into the slice equation gives `R=Π_σ` as well. Conversely `(Π_σ,Π_σ,Π_σ)` fixes `Dₙ` for every permutation. Therefore `Sₙ` consists of exactly one common triple per permutation.

For the triple indexed by `σ`, the product defining `Zₙ` is `∏_{j=1}^n A_{σ(j),j}`. Summing over permutations is the permanent formula. Every triple can be guessed and its stabilizer equation checked in polynomial time, so `Z∈#P`; Valiant's theorem makes it `#P`-hard.

**HypoWorld crossover.** A deterministic polynomial-time exact evaluator for `Z` exists exactly when `P = PP`. A uniform bounded-error quantum polynomial-time algorithm returning its exact integer value exists exactly when `BQP = PP`. The former uses binary search over `PP` threshold predicates; the latter uses the same search with amplification and `BQP⊆PP`. These are sufficient and equivalent exact-output conditions, not claims of either equality.

Toda's inclusion `PH ⊆ P^PP` adds two further consequences. A deterministic exact evaluator for `Z` gives `PH=P`. A bounded-error quantum exact-output evaluator gives `PH ⊆ BQP`, since `PP=BQP` and polynomially many adaptive BQP oracle calls can be simulated with amplification. The quantum consequence does not assert `P=BQP`.

The choice of `F₂` removes a scalar multiplicity that appears over larger fields. It is essential that the sum be interpreted in the integers: reducing the output modulo two gives `det(A)` and loses the exact count.

The loss is concrete at size three. For `A=diag(J₂,[1])`, where `J₂` is the all-ones `2×2` matrix, `Z₃(A)=2`; for `B=J₃`, `Z₃(B)=6`. Both have positive value and even parity. Thus positivity and parity together do not determine the exact weighted stabilizer count.

## Fixed finite-field extension

For any fixed finite field F_q, the same slice argument shows that a stabilizer triple of Dₙ has one common permutation σ and nonzero column scalars a_j,b_j,c_j with a_j b_j c_j=1. Each permutation therefore has exactly (q−1)^(2n) stabilizer triples: a_j and b_j are free nonzero choices, and c_j is forced. Define the integer weight of a triple to be the product of A(i,j) over positions where P_ij is nonzero, so it depends only on the support of P and equals ∏_j A(σ(j),j). Its sum is (q−1)^(2n) perm(A). Division by this explicit nonzero factor recovers the permanent. For fixed q, a nondeterministic machine guesses the three matrices using O(n²) field symbols and checks their stabilizer equation and selected weights in polynomial time. Thus the integer-valued function is in #P, with O(n²) output bits, and exact evaluation is #P-complete under polynomial-time counting reductions. The F₂ case is the unique one with unit multiplicity.

If the same weighted sum is taken inside F_q instead of the integers, its scalar multiplicity becomes (q−1)^(2n)·1_Fq = (−1)^(2n) = 1. Hence the field-valued weighted stabilizer polynomial equals the permanent polynomial over F_q. In characteristic two that polynomial equals the determinant, even though the integer-valued count on binary inputs retains #P-complete exact-output complexity. The coefficient ring is an essential coordinate of the HypoWorld.

In particular, this supplies an explicit family of nonnegative integer polynomials whose coefficient reduction modulo two has uniform polynomial-size arithmetic circuits over `F₂`, while exact integer evaluation on binary inputs is `#P`-complete. A circuit upper bound after reducing coefficients modulo two therefore cannot be read as an exact integer counting algorithm.

## Restricted circuit crossover

If the entries `A(i,j)` are formal commuting variables over a nonnegative coefficient semiring, the same stabilizer sum is the permanent polynomial. Jerrum and Snir's exponential monotone arithmetic circuit lower bound therefore applies to this weighted stabilizer polynomial. This argument rules out polynomial-size monotone arithmetic circuits but says nothing by itself about general circuits with cancellation. A separate November 2026 preprint reports the broader `VP ≠ VNP` separation; this run did not independently audit it.

## References

- L. G. Valiant, [The Complexity of Computing the Permanent](https://www.cs.bu.edu/faculty/gacs/courses/cs535/papers/Valiant_permanent.pdf), *Theoretical Computer Science* 8 (1979), 189–201.
- L. M. Adleman, J. DeMarrais and M.-D. Huang, [Quantum Computability](https://epubs.siam.org/doi/10.1137/S0097539795293639), *SIAM Journal on Computing* 26 (1997), 1524–1540.
- M. Jerrum, A. Sinclair and E. Vigoda, [A polynomial-time approximation algorithm for the permanent of a matrix with nonnegative entries](https://www.inf.ed.ac.uk/publications/report/0460.html), *Journal of the ACM* 51 (2004), 671–697.
- M. Jerrum and M. Snir, [Some exact complexity results for straight-line computations over semirings](https://projects.csail.mit.edu/jacm/References/jerrums1982%3A874.html), *Journal of the ACM* 29 (1982), 874–897.
- S. J. Berkowitz, [On computing the determinant in small parallel time using a small number of processors](https://www.sciencedirect.com/science/article/pii/0020019084900188), *Information Processing Letters* 18 (1984), 147–150.
- S. Toda, [PP is as Hard as the Polynomial-Time Hierarchy](https://epubs.siam.org/doi/abs/10.1137/0220053), *SIAM Journal on Computing* 20 (1991), 865–877.
- OpenAI, [Paths, trees and grids separate Valiant's hierarchy](https://github.com/openai/math/tree/main/preprints/Paths-trees-and-grids-separate-Valiants-hierarchy-November-24-2026) (2026).

