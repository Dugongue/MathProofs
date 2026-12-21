# Weighted-transporter counting and the permanent

Let `I = [n] ⊔ {a,b}` and work over `F₂`. Define a tensor `G : I³ → F₂` by its nonzero entries: `G(i,j,k)=1` when `i=j=k` are original indices; `G(i,a,k)=1` when `i=k` are original indices; `G(i,j,a)=1` when `i=j` are original indices; and `G(a,a,a)=G(a,a,b)=1`. All other entries are zero. A transporter is a triple `T=(T₀,T₁,T₂)` of invertible `I × I` matrices over `F₂` whose natural three-coordinate action fixes `G`.

For a binary weight table `w(d,u,v,e)`, with `d∈{0,1,2}`, `u,v∈I`, and `e∈F₂`, let `Wₙ(w)` be the sum over transporters `T` of the product of `w(d,u,v,T_d(u,v))` over all tags. Both the table size and output bit length are `O(n²)`.

**Theorem.** Exact evaluation of `W` on explicit binary weight tables is `#P`-complete under polynomial-time counting reductions. The map from the `0–1` permanent to `W` preserves the exact value.

**Membership.** Guess all entries of the three matrices. Gaussian elimination tests invertibility over `F₂`; direct contraction and comparison of the `(n+2)³` tensor entries tests whether the action fixes `G`. Accept exactly when every selected binary weight is one. Each accepted guess contributes one to `W`, so `W∈#P`.

**Value-preserving reduction.** Given an `n × n` binary matrix `A`, define `w_A` as follows. For original indices `i,j`, set `w_A(0,i,j,1)=A(i,j)` and all other original/original tag weights to one. At a tag with at least one index in `{a,b}`, set the weight to one precisely when the selected entry equals zero in a mixed original/extra position or equals the Kronecker delta in the extra/extra block; set it to zero otherwise. This explicit table is computable in polynomial time.

A transporter with nonzero weight must have `T_d=diag(P_d,I₂)` for each `d`; invertibility makes each `P_d` invertible. The original/original/original slice of `G` is the diagonal cubic tensor `D=∑_l e_l⊗e_l⊗e_l`. Hence `P=P₀`, `Q=P₁`, and `R=P₂` preserve `D`. For every output third coordinate `k`, the transformed matrix slice is `P diag(R_{k,1},…,R_{k,n}) Qᵀ=E_{kk}`. Since `R` is invertible, its rows span `F₂ⁿ`, so `P E_{ll} Qᵀ` is diagonal for each `l`. It is a nonzero rank-one diagonal matrix. Therefore column `l` of `P` and column `l` of `Q` have the same singleton support `σ(l)`. Column independence makes `σ` a permutation. The only nonzero scalar in `F₂` is one, so `P=Q` is its permutation matrix. The displayed slice equation then forces `R` to be that same permutation matrix.

Conversely, every common permutation block `diag(P,I₂)` preserves `G`: it permutes the diagonal cubic entries, preserves both Kronecker-delta slices, and fixes the two anchor entries. Thus every potentially nonzero summand comes from exactly one permutation `σ`. Its selected weights are all one except for the `n` tags `(0,σ(j),j,1)`, whose product is `∏_j A(σ(j),j)`. Therefore `Wₙ(w_A)=∑_σ ∏_j A(σ(j),j)=perm(A)`. Valiant's completeness theorem for the `0–1` permanent finishes the `#P`-hardness proof.

**HypoWorld consequences.** An exact deterministic polynomial-time evaluator for `W` exists exactly when `P = PP`; a bounded-error quantum polynomial-time algorithm that outputs the exact `W` value exists exactly when `BQP = PP`. These follow from `#P` completeness, polynomial output length, binary search with `PP` threshold predicates, amplification, and `BQP⊆PP`. The statements concern integer-valued weighted counting, not Boolean tensor-isomorphism decision or nonuniform algebraic `VP` membership.

On the permanent image `w_A`, positivity is decidable by bipartite matching, parity is `det(A)` over `F₂`, and randomized relative approximation is supplied by the Jerrum–Sinclair–Vigoda FPRAS. Exact evaluation of the same image remains `#P`-hard. No approximation claim is made for arbitrary `W` tables.

## References

- L. G. Valiant, [The Complexity of Computing the Permanent](https://www.cs.bu.edu/faculty/gacs/courses/cs535/papers/Valiant_permanent.pdf), *Theoretical Computer Science* 8 (1979), 189–201.
- L. M. Adleman, J. DeMarrais and M.-D. Huang, [Quantum Computability](https://epubs.siam.org/doi/10.1137/S0097539795293639), *SIAM Journal on Computing* 26 (1997), 1524–1540.
- M. Jerrum, A. Sinclair and E. Vigoda, [A polynomial-time approximation algorithm for the permanent of a matrix with nonnegative entries](https://www.inf.ed.ac.uk/publications/report/0460.html), *Journal of the ACM* 51 (2004), 671–697.
