# SolvabilityProbabilitiesAndStrongReducibilities

**Status: written proof, not independently audited.**

Encode the instances of a c.e. problem A by a prefix-free code of computable measure, and let Ω(A) be the probability that a random code word names a yes-instance. It was known (earlier package SolvabilityProbabilitiesAreNotRandom) that A ≤_wtt Ω(A) and Ω(A) ≤_T A. Whether Ω(A) ≤_wtt A was left open. This package settles it in both directions.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | Every left-c.e. real is wtt-equivalent to the c.e. set of its prefix changes | KNOWN (standard; proof included) |
| 1.2 | If A is wtt-complete (in particular for every Σ₁-complete Diophantine problem: H10 over Z, over rings of integers, over Q assuming Bhargava–Burungale (arXiv 2611.16130), product and fixed-shape fragments), then Ω(A) ≡_wtt A under every computable-measure code | PROVED |
| 2.1(a) | There is a c.e. set X inside the complete code {1^m 0 w : \|w\| = m} with Ω(X) ≰_wtt X | PROVED (finite-injury priority argument) |
| 2.1(b) | The same X satisfies X ≰_tt Ω(X) | PROVED |
| 3 | Exact table: A ≤_wtt Ω(A) and Ω(A) ≤_T A always; Ω(A) ≤_wtt A iff the change set of Ω(A) is wtt-below A; both strong reductions can fail for incomplete A | PROVED |
| 3' | A ≤_tt Ω(A) for wtt-complete A (e.g. H10(Z) under a complete code) | OPEN |

## Ideas

- *Carry push (2.1(a)).* Park Ω just below a multiple of 2^{−n}, wait for the wtt-reduction to commit to the n-digit prefix with a known use bound, then cross the boundary with code words lying beyond that use bound. The obstacle anticipated earlier, that fine adjustment needs light code words while crossing needs capacity, is met by using levels j, 2j, 4j, …. The error left by one level is exactly the capacity of the next.
- *Mimic (2.1(b)).* One code word of level j weighs as much as the whole level 2j. Enumerating x, or the level-2j block instead of x, moves Ω by the same amount. So the truth table can be consulted on the final value before deciding whether x enters.
- *Complete problems (1.2).* The question is trivial for them, because Ω(A) is wtt-equivalent to a c.e. set.

## Known versus new

Known and cited: Lemma 1.1 (standard). Calude–Nies (1997): Chaitin's Ω is wtt- but not tt-complete. Downey–LaForte (2002): there are non-computable left-c.e. reals all of whose presentations are computable, which shows the computable-measure ambient code is needed even for Turing reducibility. We did not find 1.2, 2.1(a) or 2.1(b) in the literature. 2.1(b) is the analogue, for non-random measures inside a computable-measure code, of the Calude–Nies non-tt-completeness.

## Weakest step

The bookkeeping in Theorem 2.1 (budgets, protection values, the disjoint level sets S_r, and the waiting protection of the wtt strategy, which may be held forever). It was checked once adversarially.

## Open question

Is H10(Z) tt-reducible to its own solvability probability under some, or every, complete computable code? The mimic trick still makes Ω's final value independent of the choice. But the uncontrolled part of A makes the verdict a limit, while the choice is an irreversible Σ₁ event (Proof.md §3).

## Credits

C. Calude, A. Nies; R. Downey, G. LaForte; R. Downey, D. Hirschfeldt (Algorithmic Randomness and Complexity, background); G. Barmpalias (survey "Aspects of Chaitin's Omega", used for orientation).

Files: Proof.md.
