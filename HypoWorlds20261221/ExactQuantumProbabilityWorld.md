# Exact quantum probability output and the PP world

For a uniformly encoded Hadamard–Toffoli circuit with computational-basis ancillas initialized to zero or one, final measurement only, and a specified acceptance bit, let `ExactProb` mean that a uniform polynomial-time quantum algorithm returns its **exact rational** acceptance probability with success probability at least `2/3` on every circuit. The basis-one ancillas allow Toffoli gates to implement NOT and CNOT for reversible Boolean evaluation. The answer has polynomial bit length because a circuit with `h` Hadamard gates has a probability of the form `N/2^h`, with `0≤N≤2^h` an integer. The algorithm may fail with bounded probability; `ExactProb` does not mean error-free `EQP` computation.

**Theorem.** `ExactProb` holds if and only if `BQP = PP` for total languages.

**Proof from exact output to class equality.** Given a Boolean formula on `m` variables, initialize an `m`-qubit uniform superposition with Hadamards, reversibly compute the formula value using Toffoli gates and clean ancillas, and measure that value. Its acceptance probability is exactly `#SAT(φ)/2^m`. `ExactProb` therefore gives the exact `#SAT` count with bounded output error. Standard parsimonious reductions from `#P` to `#SAT` let a quantum algorithm recover any `#P` count with bounded error. It can compare the count with a `PP` threshold, giving `PP ⊆ BQP`. The standard inclusion `BQP ⊆ PP` yields equality.

**Proof from class equality to exact output.** Fix a circuit with `h` Hadamards. A computational path chooses one output branch at each Hadamard and carries a sign in `{−1,+1}`. For every accepted final basis state `y`, the amplitude is `2^(−h/2)` times the signed sum of paths ending at `y`. Squaring and summing over accepted `y` shows that `N=2^h Pr[accept]` is the sum over pairs of paths ending at the same accepted state of the product of their signs. Counting positive-sign and negative-sign pairs separately expresses `N` as a difference of two `#P` functions. Thus, for any polynomial-bit threshold `t`, the predicate `N≥t` is in `PP` by the standard GapP sign characterization. If `BQP = PP`, amplify these threshold tests and binary-search the interval `[0,2^h]`; a union bound makes the probability that any test errs at most `1/3`. The resulting integer `N` gives the exact rational `N/2^h` with the required success probability.

**World crossover.** In the `BQP ≠ PP` world, `ExactProb` is impossible. In the `BQP = PP` world, it is available. This is the same boundary as bounded-error quantum exact output of the `0–1` permanent or the weighted diagonal-tensor stabilizer count, but it concerns probabilities of quantum computations rather than a combinatorial count. It does not settle which world holds.

## References

- L. M. Adleman, J. DeMarrais and M.-D. Huang, [Quantum Computability](https://epubs.siam.org/doi/10.1137/S0097539795293639), *SIAM Journal on Computing* 26 (1997), 1524–1540.
- L. Fortnow and J. Rogers, [Complexity Limitations on Quantum Computation](https://arxiv.org/abs/cs/9811023), *Journal of Computer and System Sciences* 59 (1999), 240–252.
