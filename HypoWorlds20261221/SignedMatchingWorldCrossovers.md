# Crossing true and false edge worlds in a transporter count

Fix a zero-one n-by-n matrix A. Over the binary field, stabilizing triples of the diagonal cubic tensor are in bijection with permutations. Restrict attention to permutations pi with A[i,pi(i)]=1 for every row. For an edge e=(i,j), its **true world** requires pi(i)=j; its **false world** requires pi(i) != j. These are literal complementary predicates on the same finite transporter set.

For clarity, the stabilizer bijection has a short direct proof. Write D=Σ_l e_l⊗e_l⊗e_l. If invertible (P,Q,R) fixes D, the slice at third output coordinate h is `P diag(R[h,*]) Q^T=E[h,h]`. The rows of R span all diagonal vectors, so each nonzero rank-one matrix `P E[l,l] Q^T` is diagonal. Its two nonzero factor columns must therefore have the same singleton support. Invertibility makes these supports a permutation of the coordinates. Over the binary field every nonzero scalar is 1, hence P=Q is that permutation matrix; the slice identities force R to be the same matrix. Conversely every common permutation triple fixes D.

## Mixed-world counting theorem

Let F be a set of true-edge commitments and B a set of false-edge commitments. Set A\B to the matrix obtained from A by zeroing every entry indexed by B. If F and B overlap, or F has two edges sharing a row or a column, or F contains an edge outside the support of A, then no transporter meets the commitments. Otherwise let M be the submatrix of A\B obtained by deleting the rows and columns used by F. Then the number of compatible triples is exactly perm(M). In particular, the commitments are jointly consistent if and only if M has a perfect matching; Hall's condition on M is a sufficient and necessary certificate.

**Proof.** Every compatible permutation must use F, avoid B, and match every unused row to an unused column through a nonzero entry of A\B. Conversely each perfect matching of M extends uniquely by the disjoint edges F. The empty-matrix permanent is 1.

With A, F and B supplied as input, the theorem makes existence of any specified mixed crossing decidable in polynomial time by bipartite matching. Exact counting of mixed crossings belongs to #P by guessing one permutation and checking all constraints; it is #P-hard under counting reductions since the special case F=B=empty is the zero-one permanent. Thus consistent-world detection and witness multiplicity have different computational status in this model.

There is also a direct crossing formula in terms of true-only counts. Let C_A(S) count supported permutations containing every edge of S, with C_A(S)=0 for conflicting S. Then

    C_A(F true, B false) = sum_{S subset B} (-1)^|S| C_A(F union S).

**Proof.** For each supported permutation satisfying F, expand product_{e in B}(1-1[e occurs]). The product is one exactly when no forbidden edge occurs. Summing over permutations and interchanging the two finite sums yields the formula. It remains valid when B overlaps F, giving cancellation to zero. Thus all mixed true/false crossings are Möbius transforms of the true-only crossing counts.

## A minimal contradiction involving only false worlds

Take A to be the all-ones n-by-n matrix, n >= 3, and let B_r={(1,1),...,(1,r)} for 0<=r<=n. There are exactly (n-r)(n-1)! permutations satisfying all r false-edge commitments: row 1 has n-r allowed images, and each choice extends in (n-1)! ways. Therefore every proper subset of the n false worlds is jointly consistent, while all n false worlds are inconsistent. Every pair is compatible for n >= 3. The n forbidden edges form a minimal blocker of perfect matchings.

This differs quantitatively from the companion true-edge star example: its minimal incompatible family has n-1 true worlds in an n-by-n system, whereas the all-ones support has n false worlds with the displayed exact counts. Across unbounded n, neither positive-only nor negative-only pairwise compatibility suffices to infer global consistency.

## The same world signatures can hide different witness counts

Fix k >= 3. Define the (k+1)-square binary star matrix A_k by putting ones on its first k diagonal entries and on the edges from each of the first k rows to the last column and from the last row to each of the first k columns; put zero elsewhere, including the bottom-right entry. Compare its k true diagonal-edge predicates with the k false predicates `pi(1) != i` in the full k-by-k matrix. In the star model a witness is indexed by its unique omitted diagonal j: the last row uses column j, row j uses the last column, and all other rows use their diagonals. Its k-bit truth signature is one in every position except j. In the full-matrix model a witness has the same signature, with j=pi(1), but there are (k-1)! witnesses for each j.

Consequently both models realize **exactly the same set of k-bit truth assignments** for these selected worlds: the k vectors with one zero and k-1 ones. Every Boolean crossing result agrees. Their unnormalized joint counts differ by the constant factor (k-1)!, while their joint probabilities under uniform random witnesses agree exactly. This is an explicit observational-equivalence example: existence-only crossings, and even normalized probabilities of the chosen world predicates, do not recover how many transporters lie in each signature fiber.

## Prior work and status

The graph-theoretic concept behind a minimal collection of forbidden edges is a *minimal blocker* of perfect matchings. [Boros, Elbassioni and Gurvich, *Transversal hypergraphs to perfect matchings in bipartite graphs: Characterization and generation algorithms*](https://onlinelibrary.wiley.com/doi/abs/10.1002/jgt.20180), *Journal of Graph Theory* 53 (2006), 209–232, study such blockers. Counting hardness uses [Valiant, *The Complexity of Computing the Permanent*](https://www.cs.bu.edu/faculty/gacs/courses/cs535/papers/Valiant_permanent.pdf), *Theoretical Computer Science* 8 (1979), 189–201. The theorems above are elementary informal derivations for the diagonal-tensor transporter interpretation, not novelty claims about matching blockers and not an independent Lean kernel audit.
