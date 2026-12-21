# A uniformity crossover for the permanent world

Let U mean that the n × n permanent polynomials have a deterministic polynomial-time constructible family of polynomial-size, division-free arithmetic circuits over the integers, with integer constants of polynomial bit length. Let E mean that the permanent of every explicit 0–1 matrix is exactly evaluable in deterministic polynomial time. Let C mean P = PP for total languages.

**Current status (December 2026).** The November 2026 permanent arithmetic-circuit lower-bound preprint reports a separation over fields of characteristic different from two. **Assuming that reported theorem in its stated circuit model**, `U` and the nonuniform bounded-constant variant below are false: reduce any proposed integer circuit modulo three to contradict its permanent lower bound. This run did not independently audit that preprint. The implications here explain scope and do not propose `U` as a live open conjecture. [OpenAI, November 23 edition](https://github.com/openai/math/blob/main/preprints/VP-and-VNP-are-different-November-23-2026/README.md).

**Theorem (conditional crossover).** Assuming the standard polynomial-time counting-reduction #P completeness of the 0–1 permanent, U implies E, and E is equivalent to C. Consequently the world U and P ≠ PP closes by contradiction. The world P ≠ PP forces failure of U. These conclusions do not require a claim that ordinary nonuniform VP implies U.

**Proof.** Construct the arithmetic circuit for size n and evaluate it on a 0–1 matrix modulo M=2^B, where B=1+⌈log₂(n!)⌉. The permanent is a nonnegative integer at most n!<M, so its residue modulo M is the exact answer. The circuit has polynomially many gates, its constants have polynomial bit length, and M has O(n log n) bits; every modular gate operation takes polynomial time even if the corresponding integer intermediate value is huge. Thus U implies E.

For E implies C, the standard polynomial-time counting reduction to 0–1 permanent computes any #P function exactly in polynomial time. A PP threshold can then be decided in P. Conversely, under C, binary search for each #P value using PP threshold predicates. The count has polynomially many bits, so this is a polynomial-time algorithm; in particular E follows. Therefore E is equivalent to C.

**Scope guard.** If a weighted-transporter family is VNP-complete through a permanent projection, then its VP membership is equivalent to VP = VNP under the usual class closure assumptions. That VP is a nonuniform algebraic class. Its easy world alone does not give a polynomial-time circuit constructor, nor a bound on the binary length of arbitrary field constants. Thus the new contradiction attaches to U, not to bare WTI ∈ VP or bare VP = VNP. A uniform, bit-efficient realization of the easy world would activate this crossover.

There is also a nonuniform intermediate world. If polynomial-size division-free **integer** circuits with polynomial-bit constants compute the permanent family but no polynomial-time constructor is known, the same modular evaluation yields polynomial-size Boolean circuits for exact `0–1` permanent output. Valiant's counting reduction then gives `PP ⊆ P/poly` (and hence `NP ⊆ P/poly`). This conclusion is weaker than `P = PP`; it keeps the uniformity gap explicit. Arbitrary field constants in ordinary algebraic `VP` do not automatically satisfy the polynomial-bit condition.

This is a composition of standard counting facts and explicit circuit evaluation, not a proof of a conjecture. The logical closure gives no mathematical model of any remaining world.

## Attribution

The counting reduction uses Valiant's classical completeness theorem for the 0–1 permanent. The P = PP / exact #P counting equivalence follows from threshold comparison and binary search, as shown above.

## Positivity crossover and reduction guard

For a 0–1 matrix A, perm(A) > 0 exactly when its bipartite support graph has a perfect matching. This predicate is in P. Therefore a parsimonious reduction from #SAT to the 0–1 permanent would imply P = NP: a SAT formula has a solution exactly when the resulting permanent is positive. This is why the known #P-completeness reduction is a counting/metric reduction with arithmetic postprocessing, not a parsimonious one. Exact evaluation still has the full P = PP consequence above; positivity alone does not.

Reference: L. G. Valiant, [The Complexity of Computing the Permanent](https://www.cs.bu.edu/faculty/gacs/courses/cs535/papers/Valiant_permanent.pdf), Theoretical Computer Science 8 (1979), 189–201.

## Direct weighted-transporter bridge

Suppose there is a deterministic polynomial-time map T taking each 0–1 matrix A to an explicitly encoded integer input for a weighted-transporter enumerator W, with encoding length polynomial in |A|, and suppose W(T(A)) = perm(A) as integers. If W has a deterministic polynomial-time exact value algorithm on those encoded inputs, then E holds and therefore P = PP. The equality must be an integer-value identity with a bit-efficient input map; an abstract algebraic projection over an unspecified field is not enough to invoke this conclusion.

If a weighted-transporter projection has the following specialization, it activates this bridge. For the empty graph instance, its selector assigns each weight tag either 0, 1, or one matrix entry A(i,j); there are polynomially many tags. Evaluating the resulting weighted enumerator at those integer weights equals perm(A). Consequently a uniform polynomial-time exact integer evaluator for this one family of empty-graph weighted-transporter instances is sufficient for P = PP. This implication assumes that projection identity, and still does not follow from the bare nonuniform statement WTI ∈ VP.

## Three-axis logical lattice

Write QB for the existence of a uniform bounded-error quantum polynomial-time algorithm that outputs the exact 0–1 permanent. The two exact-output equivalences give U ⇒ E ⇔ (P = PP) ⇒ QB ⇔ (BQP = PP). Among the three Boolean axes U, P = PP, and BQP = PP, exactly four assignments satisfy these implications: (false, false, false), (false, false, true), (false, true, true), and (true, true, true). This is an exhaustive truth-table statement about the listed implications. It does not assert that each assignment has a complexity-theoretic model or oracle realization.

Assuming the reported November 2026 lower bound, the fourth assignment is ruled out because it has `U=true`. The remaining three assignments are logical possibilities under these implications, not claims of realized mathematical worlds.
