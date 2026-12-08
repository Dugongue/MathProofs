# Random Nullstellensatz instances and Smale's 17th problem

Status: written proof, not independently audited.

Degree-bounded Hilbert's tenth problem over C[z] and Manin's bilinear problem over C are both polynomial-time equivalent to Hilbert's Nullstellensatz problem HN (companion packages). This package asks what random instances look like, and what Smale's 17th problem (approximate zeros of random systems in average polynomial time) actually gives for the *decision* problem.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | Zero–one law: at every fixed shape (HN, DegBd-H10(C[z]) at fixed D, Manin's problem over C), the density of solvable instances in a height box tends to 0 or 1, at rate O(1/H) | PROVED |
| 1.2 | Over R the limit density exists and equals the volume fraction of a semialgebraic cone | PROVED |
| 2.1 | Dense HN, s equations in N unknowns: solvable with probability ≥ 1 − (Σ_i Π_{j≠i} d_j)/(2H+1) if s ≤ N; unsolvable with the analogous bound if s > N | PROVED (KNOWN in substance) |
| 3.1 | Kostlan distribution, BSS model, s ≤ N: always-correct algorithm with certified affine zero, average polynomial time | PROVED from KNOWN (Beltrán–Pardo, Bürgisser–Cucker, Lairez) |
| 3.2 | s ≥ C(N+d, d): errorless polynomial-time NO answers by linearisation, failing on a fraction ≤ C(N+d,d)/(2H+1) | PROVED (technique KNOWN) |
| 3.3 | For N + 1 generic equations in N unknowns the least Nullstellensatz certificate degree is exactly Σ(d_i − 1) + 1, so the Macaulay certificate has size ≥ d^N | PROVED (KNOWN in substance, Macaulay) |
| 3.4 | Errorless average polynomial time for N < s < C(N+d, d); certified solvability for integer (height box) inputs with s ≤ N | OPEN |
| 4.1 | Real dense systems: s > N density 0; s ≤ N with all degrees odd density 1 (Borsuk–Ulam); s ≤ N with some even degree, the limit density lies strictly in (0, 1) | PROVED |
| 5.1 | Native random DegBd-H10(C[z]): m ≥ Σ(e_i+1) ⟹ density 1 (constant solutions); e_i ≥ D−1, m < Σ(e_i+1), m(D+1) < Σ(e_i + d_iD + 1) ⟹ density 0 | PROVED |
| 5.2 | The remaining "Tsen–Lang" shapes (they force m > Σ d_i) | OPEN |

## The seed, checked

"Smale's 17th problem gives average polynomial time for random degree-bounded H10 over C[z]" is **corrected**. Smale's 17th problem concerns *finding* an approximate zero of a square system that always has zeros, under the Bombieri–Weyl Gaussian distribution, in the BSS model. For *deciding* solvability the generic answer is a single bit fixed by the shape (Theorem 2.1: s ≤ N), so a trivial rule is already coarse. The real content is errorless certification. Smale's 17th problem certifies the YES side for Gaussian inputs (Theorem 3.1). Linearisation certifies the NO side only for very overdetermined systems (Theorem 3.2). The Nullstellensatz degree shows the linear-algebra route is exponential at s = N + 1 (Theorem 3.3). For integer inputs and for the middle range nothing is proved. Over R the picture changes completely: the density of solvable instances is strictly between 0 and 1 as soon as one degree is even (Theorem 4.1).

## Known versus new

Known: Smale's 17th problem and its solutions; resultants; Macaulay's regularity for complete intersections; Borsuk–Ulam; the Hsieh–Kothari refutation threshold for real systems (cited as the closest related result). Not found in the literature in this form: the zero–one and volume laws stated for these problems, the exact errorless/coarse split for HN, the real density trichotomy 4.1, and the native C[z] density bounds 5.1. All are short consequences of standard tools.

## Weakest step

Theorem 3.1 assembles certification (Smale's α-test) and expected-cost bounds from the literature rather than re-deriving them.

## Open questions

1. Errorless average polynomial time for HN with N < s < C(N+d, d) (Kostlan or height box).
2. Polynomial bounds on the mean square condition number for integer-coefficient (lattice-supported) random systems, which would transfer Theorem 3.1 to the height box.
3. Average polynomial time for real feasibility of random dense systems.
4. The generic answer for native DegBd-H10(C[z]) in the Tsen–Lang range (a strong-approximation question for polynomial curves).

## Credits

C. Beltrán, L. M. Pardo; P. Bürgisser, F. Cucker; P. Lairez; I. Briquel, F. Cucker, J. Peña, V. Roshchina; M. Shub, S. Smale; F. S. Macaulay; R. Fröberg; F. Cucker, T. Krick, G. Malajovich, M. Wschebor; J.-T. Hsieh, P. K. Kothari; H. Davenport; Q. Chen, Y. Zhu.
