# The planted bilinear map: attacks, uniqueness, and a reduction from LWE with binary errors

Status: written proof, not independently audited.

The planted map sends a random coefficient tensor a and a secret box assignment x = (u, v) to (a, F_a(x)), where F_a(x)_q = Σ_{i,j} a^{(q)}_{ij} B(u_i, v_j) mod Q, s rows, r left and r right unknowns. It is the planted distribution of bounded B-systems. Is it a one-way function family?

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | s ≥ r² + t: inverted in polynomial time with probability 1 − Q^{−t}/(Q−1), for every B. | PROVED (linearisation, technique KNOWN) |
| 1.2 | s ≥ r(r − k) + t: inverted in time Q^{nk}·poly, for every B. Polynomial for s ≥ r² − O(r) when Q is polynomial. | PROVED (Goubin–Courtois kernel attack, made rigorous) |
| 2.1 | For anisotropic B and s just above the satisfiability threshold s* = r(m+n) log σ/(p log Q), the planted preimage is unique up to box-preserving automorphisms of B, with high probability. | PROVED |
| 3.1 | p = 1, B(u, v) = uᵀMv nondegenerate mod Q, box {0, 1}: an inverter for the planted map gives an inverter for the uniform binary knapsack e ↦ He mod Q with s rows and rm columns. | PROVED |
| 3.3 | Hence, for s = Θ(rm / log(rm)) and a suitable polynomial prime Q, inverting the planted map is at least as hard as approximating worst-case lattice problems on Θ(n/log n)-dimensional lattices within Õ(√n·Q) (n = rm − s). | CONDITIONAL on worst-case lattice hardness; via Micciancio–Mol duality (KNOWN) and Micciancio–Peikert 2013 Theorem 1.2 (KNOWN) |
| 3.4 | General anisotropic B: inverting the planted map is at least as hard as inverting a structured knapsack u ↦ (Σ_i B(u_i, w_{qi}))_q; for number-field multiplication this is a module knapsack. | PROVED (reduction); hardness of the module knapsack not claimed |
| — | Collision resistance; one-wayness for r/log r ≪ s ≪ r² − O(r); non-anisotropic B | OPEN |

Known versus new: linearisation, the kernel attack, knapsack–LWE duality and the hardness of LWE with binary errors are known. The embedding of a uniform knapsack into the planted bilinear map (sample the right inputs yourself, then solve for the coefficient tensor) and the resulting conditional one-wayness of bounded bilinear systems were not found in the literature.

## Weakest step

The exact hypotheses of Micciancio–Peikert Theorem 1.2: the constant in m = n(1 + Ω(1/log n)) and whether arbitrarily large polynomial moduli are allowed. Read from the theorem statement, not re-proved. Everything else is elementary linear algebra over Z_Q plus the counting lemmas of the companion threshold package.

## Open questions

- Is the planted map one-way in the large middle range r/log r ≪ s ≪ r² − O(r)? The attacks here stop at r² − O(r) and the reduction covers only s ≈ r/log r.
- Is F_a collision resistant (a compressing variant for s below threshold)? Collisions with a common v are SIS solutions, but general collisions are not obviously so.
- Is the planted map no harder than the knapsack (a converse reduction)?

## Credits

D. Micciancio and P. Mol (knapsack–LWE duality); D. Micciancio and C. Peikert (LWE with small errors); O. Regev; C. Peikert; Z. Brakerski, A. Langlois, C. Peikert, O. Regev, D. Stehlé (LWE hardness); D. Aharonov and O. Regev (NP ∩ coNP); L. Goubin and N. Courtois (kernel attack); A. Kipnis and A. Shamir (linearisation); S. Arora and R. Ge (why the sample count must be limited).
