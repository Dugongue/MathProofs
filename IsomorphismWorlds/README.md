# Joint complexity profiles for graph and tensor isomorphism

What would a positive or negative complexity result for one comparison force for the others? We study graph isomorphism $G$, ordinary tensor isomorphism $T$, and special-linear tensor isomorphism $S$ with determinant one in every slot. Tensors have three ordered slots, dense input and an explicit finite field whose characteristic may vary in binary.

**Main classification.** Take seven questions at each position. Is the problem in P, in quasipolynomial time, or in UP? Is its complement in UP, in both EP and MNP, in EP, or in NP? Of the $2^{21}$ assignments, exactly **531** obey the stated transfer rules. Each occurs for a chain of abstract equivalence problems relative to one common oracle. For the actual problems this is an upper bound. Their algebra and geometry could force further restrictions.

A single example illustrates the difference between the two directions of a test. A unique certificate of nonisomorphism for $S$ would give unique certificates of **both** answers for graphs. It would also give error-free postselected transcripts for polynomially many adaptive queries mixing the three problems, with separate power-of-two and Mersenne survival guarantees. A unique certificate of positive special-linear comparison alone gives no such conclusion by these rules.

## Results

| Question | Proof |
| --- | --- |
| Which combinations of the 21 answers force a contradiction? | [Profiles](Profiles.md) counts by a sum of binomial coefficients. Without prescribing a degree diagram, a single path from a required yes to a required no detects every inconsistency in the abstract model. |
| How do the implications extend to other classes? | [Degrees](Degrees.md) covers every class closed under polynomial many-one preimages, with stronger versions for parallel and adaptive reductions. The three positions have 26 signed many-one diagrams, or 158 diagrams including both query partitions. |
| Which constraints survive simultaneous tests? | [Realization](Realization.md) proves necessity and joint sufficiency in an oracle model, including the cuts separating negative EP, negative EP intersect MNP, and coNP. The membership and reduction totals are different projections and cannot simply be multiplied. |
| Which assumptions would separate classes or collapse hierarchies? | [Implications](Implications.md) gives the 13 unambiguous profiles, exact lowness tests, consequences for randomized and quantum decisions and conditional collapse equivalences. |
| When are the one-sided tests error-free on whole adaptive histories? | [Acceptance](Acceptance.md) characterizes power counts by exact one-sided postselection, removes any fixed positive multiplier, and gives the necessary and sufficient negative-answer hypotheses. |
| When can quantum comparison queries be removed coherently? | [Quantum](Quantum.md) identifies the exact scale of each Fourier model. Separate coprime radices give SPP. Using both in one circuit gives the product radix, with a relative separation. This includes queries for factored counts. |
| How do placements propagate between fields? | [Fields](Fields.md) descends determinant triples after forcing the original matrices to lie in the input field. In fixed characteristic the extension degrees giving membership for special-linear comparison form a divisor-closed set. Finite-layer and characteristic-power tower placements agree. |

These are informal mathematical proofs for independent review. The degree and oracle arguments are independent of the matrix-group counting inputs. Applications to actual tensor counting rely on [positive and signed counting](../IsomorphismAndRestrictedCounts/Targets.md) and [order reports](../TripleCounts/Orders.md). The field arguments invoke earlier cube and tower results identified there. No unrelativized separation, unrestricted reverse tensor reduction or priority claim is made.
