# Roots of short integer programs and threshold circuits

> **Status.** Informal written proofs, self-checked and checked once more by hand, not independently audited. **NEXP ⊄ TC⁰ is not proved here and remains open**, as does every polynomial-size depth-two case (THR∘THR, even against E^NP).

A *k-operation program* is a straight-line program of at most k operations +, −, ×, ⌊/⌋ on an input x < 2^n and integer constants, all values of polynomial length. By [BoundedIntegerOperations](../BoundedIntegerOperations/README.md), non-uniform TC⁰ is exactly the class of functions computed by k-operation programs for a bounded k. This package studies the problem ROOT(k) (does a given program have a zero?) and its counting versions as a route to circuit lower bounds.

## Results

1. **The operation count at which roots become hard is exactly 3.** [OperationThreshold](OperationThreshold.md).
   - k ≤ 2: the zero set is a union of at most 20 intervals; ROOT, counting and exact sums are polynomial-time.
   - k = 3: N − x·⌊(N+r)/x⌋ has as roots the divisors of N in (r, 2^n). ROOT(3) is NP-complete under randomized (Las Vegas) parsimonious reductions, with no Riemann hypothesis (primes in short intervals by Baker–Harman–Pintz). The published randomized reduction of Schulz–Telha (arXiv 2007.09045) assumes RH.
   - k = 5: (x² + e) mod b. ROOT(5) is NP-complete under deterministic parsimonious reductions and #ROOT(5) is #P-complete (Manders–Adleman's construction, arranged so that the bound x < 2^n costs nothing).
   - Division-free programs, and programs with constant divisors and no product of two input-dependent values, are polynomial-time for any fixed number of floors. Hardness needs one floor together with one nonlinear operation.
2. **A lower bound for digit parity.** A program on the integer x < 2^n with s floor divisions by constants, no product of two x-dependent values, and otherwise unlimited additions, constant multiples and constants of any size, does not compute the parity of the binary digits of x once n ≥ (s+3)(2^{s(s+2)}+1); a 0/1-valued one errs on at least 2^{n−s−7} inputs. So parity needs at least ½√(log₂ n) such floors. On spread input it takes 4 operations, so the difficulty is spreading the bits. [ConstantDivisors](ConstantDivisors.md), Theorem 2.
3. **Threshold depth versus programs.** [DepthTwo](DepthTwo.md).
   - Every THR∘THR circuit is a threshold of residue tests [(α·x+β) mod d_l ≥ R] of a single linear form with pairwise coprime moduli, and conversely.
   - Programs with +, −, ×constant, ⌊/constant⌋ on the bits: floor depth j with a sign test is exactly threshold depth j+1, and with 0/1 output exactly SUM∘THR_j.
   - One threshold layer costs 9 operations (previously 14); THR∘MAJ costs 17 with one computed divisor.
   - Inner product is ⌊X²/(2B^{2n−1})⌋ mod 2 on spread input: 5 operations, so no dictionary can count divisions alone.
   - One computed divisor gives exactly the modular thresholds [P(α·x+β) mod E ≥ t] of a polynomial of one linear form; degree 2 already contains inner product, strictly beyond THR∘MAJ.
4. **Transfer theorems with explicit operation counts.** [Transfer](Transfer.md). From the algorithmic method (Williams; Jahanjou–Miles–Viola; Chen–Williams; Murray–Williams):
   - ROOT for programs of 3k + c_D + 36 operations in time 2^N/N^{c₀} implies some language in E^NP has no k-operation program.
   - Approximate counting for programs of 2k + 2c_π + 1 operations in time 2^N/N^{ω(1)} implies NEXP has no k-operation programs. Nondeterministic algorithms suffice.
   - c_π and c_D are absolute constants (the cost of rewiring input bits), not numerically certified. In the integer language the Boolean gluing is nearly free; the overhead is entirely wiring.
5. **State of the art, verified.** Best known: E^NP ⊄ THR∘THR with n^{2.5−ε} gates (Chen–Tal–Wang, ECCC TR26-039); NQP ⊄ ACC⁰∘THR. No nontrivial satisfiability or approximate counting is known for polynomial-size THR∘THR.

## Killed routes

Coppersmith-type lattices on the near-constant divisor (the near-divisibility holds for every input); Chinese-remainder product structure of the root set; black-box root finding (dead at 5 operations); equidistribution for the general construction (savings vanish at degree log N, and the interpolation polynomials take values in a structured Chinese-remainder set); natural-proof-type arguments at a fixed number of operations with computed divisors (pseudorandom functions under subexponential DDH); a multiplication trick for parity under constant divisors without products.

## Open

- A nontrivial (2^N/N^{ω(1)}) deterministic or nondeterministic root or approximate-counting algorithm for programs of a fixed number of operations with computed divisors. It must be white-box and cannot algebrize.
- Depth two: after meet-in-the-middle, THR∘THR satisfiability is weighted partial dominance between two sets of 2^{n/2} points in Z^K; nothing is known for K ≥ n.
- Parity against constant-divisor programs *with* products (upper bound O(log n) operations, no lower bound).
- Deterministic NP-hardness of ROOT(3) and ROOT(4) (needs deterministic primes in short intervals).

## Files

- [Transfer.md](Transfer.md): frontier, transfer theorems, converse and barriers.
- [OperationThreshold.md](OperationThreshold.md): the classification by operation count.
- [ConstantDivisors.md](ConstantDivisors.md): the parity lower bound and the equidistribution analysis.
- [DepthTwo.md](DepthTwo.md): the threshold-depth dictionary and the depth-two obstruction.
