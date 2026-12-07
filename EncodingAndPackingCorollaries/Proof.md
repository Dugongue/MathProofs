# Encoding and packing corollaries: proofs

**Status: written proof, not independently audited.**

## 1. ExactlyOne with one long clause

Notation follows Hexagon 2612.00621. Fix inputs S = {x_1, …, x_n} inside a variable set V. A CNF φ over V *encodes* a constraint P on S if an input assignment α: S → {0,1} extends to a model of φ exactly when P(α) holds. Let c(n) be the least size of a 2-CNF encoding of AtMostOne on n inputs. By Theorem 1 and Remark 11 of 2612.00621, c(n) ≥ 2n + 4√n − ln n − 51 for n ≥ 1. Chen's product encoding gives c(n) ≤ 2n + 4√n + O(n^{1/4}). I read the full proof of that theorem and found no gap; it uses only majority closure of 2-CNF models.

**Theorem 1.** Let n ≥ 3, and let φ encode ExactlyOne on S. Suppose every clause of φ with at least three literals consists only of positive input literals. Then the long clauses of φ are exactly the single clause {x_1, …, x_n}, and

 |φ| ≥ c(n) + 1 ≥ 2n + 4√n − ln n − 50.

The bound is attained up to the error term of Chen's encoding, by that encoding together with the clause x_1 ∨ … ∨ x_n. So the least size of such an encoding is exactly c(n) + 1 = 2n + 4√n + o(√n).

*Proof.* Let ψ be the set of clauses of φ with at most two literals, and L the rest. For each i, choose a model σ_i of φ whose only true input is x_i.

(i) *The long clauses.* A clause Q ∈ L is satisfied by σ_i. It contains only positive input literals, and x_i is the only input that σ_i makes true, so x_i ∈ Q. This holds for every i, so Q = {x_1, …, x_n}. Hence |L| ≤ 1.

(ii) *ψ encodes AtMostOne.* For a single true input x_i, σ_i is a model of ψ. For the all-false input, take μ = maj(σ_1, σ_2, σ_3). It satisfies ψ, because models of a 2-CNF are closed under coordinatewise majority (Lemma 2 of 2612.00621), and every input is true in at most one of the three. Now suppose τ ⊨ ψ makes x_i and x_j true, with i ≠ j. Then ν = maj(τ, σ_i, σ_j) satisfies ψ. It makes x_i true (via τ and σ_i) and x_j true (via τ and σ_j), and every other input false (false in both σ_i and σ_j). It satisfies the long clause, which contains x_i, so ν ⊨ φ with two true inputs. This contradicts the ExactlyOne encoding.

(iii) *L is nonempty.* Otherwise μ from (ii) would be a model of φ with no true input.

So |φ| = |ψ| + 1 ≥ c(n) + 1. ∎

*Remark.* The hypothesis on long clauses cannot simply be dropped: with 3-clauses, AtMostOne already has encodings of size 2n + 2√(2n) + O(n^{1/3}) (Krapivin–Przybocki–Subercaseaux, SAT 2026). Kučera–Savický–Vorel note that their earlier, weaker lower bounds also apply to ExactlyOne. Theorem 1 is the corresponding transfer of the sharp constant 4 within the natural class "2-CNF plus an at-least-one clause".

**Remark (AtMost-k).** For 2 ≤ k < n, AtMost-k on n inputs has no 2-CNF encoding of any size. The projection of the models of a 2-CNF to the inputs is closed under coordinatewise majority. With |B| = k − 2 and a, b, c distinct elements outside B, the weight-k vectors 1_{B∪{a,b}}, 1_{B∪{b,c}}, 1_{B∪{a,c}} satisfy AtMost-k, but their majority 1_{B∪{a,b,c}} has weight k + 1.

## 2. Disjoint representatives: subexponential packing algorithms

Hexagon 2612.00667 (§2) proves the following. Let F_1, …, F_p be families of subsets of a universe U, where all members of F_i have the same size k_i ≤ d. Put K = Σ k_i. Whether pairwise disjoint representatives S_i ∈ F_i exist can be decided deterministically, in polynomial space and time

 2^{O(K √d · log log K / (log K)^{1/4})} · poly(input),

for d + 1 ≤ √(log K)/3. The reduction to set cover in §2 (perfect hashing plus padding elements) is elementary and was checked. The running time rests on Theorem 1.2 of Koana–Kumabe–Nederlof (arXiv 2612.05927): set cover with sets of size at most d is solvable in subexponential time. **Everything in this section is CONDITIONAL on that theorem.** For fixed d the bound is 2^{O(K log log K/(log K)^{1/4})} = 2^{o(K)}.

**Corollary 2 (full rainbow matching).** Given a multigraph whose edges are coloured with p colours, one can decide whether there is a matching that uses every colour exactly once in time 2^{o(p)}·poly. The time is subexponential in the number of *colours*, whatever the number of edges.

*Proof.* Take F_c = the edge set of colour c, viewed as 2-element vertex sets. Then d = 2 and K = 2p. ∎

For an n × n array with symbols (for example a Latin square), a transversal is a full rainbow matching of K_{n,n}, with cells as edges and symbols as colours. Deciding whether one exists therefore takes time 2^{o(n)}·poly.

**Corollary 3 (generalized Sudoku and Latin square completion).** A partially filled N × N Sudoku grid (N = b², with b × b boxes) with m empty cells, possibly with lists of allowed symbols per cell, can be completed or shown incompletable in time 2^{o(m)}·poly(N). The same holds for partial Latin squares, which is the bipartite list edge colouring case of 2612.00667.

*Proof.* Remove from each empty cell's list every symbol already present in its row, column or box. For an empty cell (r, c) in box B, let F_{(r,c)} = {{(row r, s), (col c, s), (box B, s)} : s in the list}, the three elements being tagged so that the three kinds are disjoint. Two chosen sets intersect iff two cells in a common row, column or box receive the same symbol. Here d = 3 and K = 3m. ∎

**Corollary 4 (list edge colouring of hypergraphs of bounded rank).** For fixed r, list edge colouring of hypergraphs with edges of size at most r is decidable in time 2^{o(m)}·poly, where m is the number of edges. Edges sharing a vertex must get different colours.

*Proof.* Take F_e = {{(v, c) : v ∈ e} : c ∈ L(e)}. All members of F_e have size |e| ≤ r, and K ≤ rm. ∎

These corollaries are direct applications of the general packing statement, which 2612.00667 itself applies to graphs (and mentions in the rainbow-matching form). They are recorded because they are subexponential in parameters (number of colours, number of empty cells) that the graph statement does not cover directly.

## 3. Chvátal–Sankoff constant (routine)

Let L_n be the length of a longest common subsequence of two independent uniform binary strings of length n. Hexagon 2612.00653 certifies γ = lim E L_n/n > 0.8001; the certificate was checked by an independent verifier.

**Corollary 5.** The insertion–deletion distance satisfies D_n = 2n − 2L_n exactly, so E D_n / n → 2 − 2γ < 0.3998. The Levenshtein distance d_n satisfies n − L_n ≤ d_n ≤ 2(n − L_n). So lim sup E d_n/n ≤ 2(1 − γ) < 0.3998, and lim inf E d_n/n ≥ 1 − γ_upper, where γ_upper is any proved upper bound on γ.

*Proof.* An optimal indel script keeps an LCS and deletes or inserts all other symbols. For Levenshtein distance, aligning along an LCS and substituting or indelling the gaps costs at most 2(n − L_n). Conversely, each edit operation can reduce the length of an alignment's common part by at most one. ∎ (Routine. Recorded only because the numerical constant is new.)

## References

- Hexagon 2612.00621, L. V. H. Le, *Every 2-CNF Encoding of AtMostOne Has at Least 2n + 4√n − o(√n) Clauses*.
- Hexagon 2612.00667, O. Zamir, *Subexponential-Time Algorithms for Edge Coloring and Total Coloring*.
- Hexagon 2612.00653, *Certified lower bounds above 0.8 for the Chvátal–Sankoff constant via a symmetric dynamic-programming automaton*.
- P. Kučera, P. Savický, V. Vorel, A lower bound on CNF encodings of the at-most-one constraint, Theor. Comput. Sci. 762 (2019).
- A. Krapivin, B. Przybocki, B. Subercaseaux, Near-optimal encodings of cardinality constraints, SAT 2026 (arXiv:2603.28954).
- J.-C. Chen, A new SAT encoding of the at-most-one constraint, ModRef 2010.
- T. Koana, S. Kumabe, J. Nederlof, arXiv:2612.05927.
