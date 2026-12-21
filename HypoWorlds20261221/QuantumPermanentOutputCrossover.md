# Exact permanent output and the PP versus BQP world

Let QB mean that a uniform bounded-error polynomial-time quantum algorithm outputs the exact integer permanent of every explicit 0–1 matrix, with success probability at least 2/3 on every input. Let R mean equality of the total-language classes BQP and PP.

**Theorem.** QB is equivalent to R, using the standard polynomial-time counting reduction from #P functions to the 0–1 permanent and the inclusion BQP ⊆ PP.

**Proof.** If QB holds, a PP machine's #P acceptance count can be recovered from the permanent by a classical polynomial-time counting reduction, running the quantum output algorithm on each permanent query with sufficient amplification. Comparing the recovered count to the PP threshold is a BQP decision procedure. Hence PP ⊆ BQP, and the standard reverse inclusion gives R.

Conversely, assume R. For any #P function f and any integer t of polynomial bit length, the threshold predicate f(x) ≥ t belongs to PP and hence to BQP. The value of a 0–1 permanent lies between 0 and n!, so it has O(n log n) bits. Use binary search on this interval with polynomially many threshold queries, amplifying each BQP decision so the total failure probability is at most 1/3. This produces the exact permanent with bounded error, establishing QB.

The algorithm in QB outputs an exact integer with bounded probability of a wrong output; it is not an exact quantum computation in the EQP sense. This is a class equivalence and does not establish either side unconditionally. It is distinct from the classical P = PP crossover: a quantum permanent evaluator implies BQP = PP, while a deterministic one implies P = PP.

## Attribution

Valiant's 0–1 permanent theorem supplies the counting reduction: [The Complexity of Computing the Permanent](https://www.cs.bu.edu/faculty/gacs/courses/cs535/papers/Valiant_permanent.pdf), Theoretical Computer Science 8 (1979), 189–201. The inclusion BQP ⊆ PP is due to Adleman, DeMarrais and Huang: [Quantum Computability](https://epubs.siam.org/doi/10.1137/S0097539795293639), SIAM Journal on Computing 26 (1997), 1524–1540.
