# Proof complexity of bounded Manin bilinear systems

Status: written proof, not independently audited.

For every fixed nonzero integral bilinear form B, the feasible Manin compiler turns a 3-CNF φ into a B-system S_φ whose box solutions are the satisfying assignments of φ, up to Aut(B) and lifts. This package shows that the compiler is also a proof-complexity equivalence. Refuting "S_φ has no solution in the box [−N, N]" costs the same as refuting φ, up to constant factors in degree, in Nullstellensatz and Polynomial Calculus over every field, in bounded-depth Frege, and in the Ideal Proof System. So box-bounded Manin systems inherit every known lower bound for 3-CNFs, and every known upper bound too.

| # | Statement | Status |
|---|---|---|
| 2.1 | (deg(φ) − c)/3 ≤ deg(Box encoding of S_φ) ≤ c′·deg(φ) + c, for NS and PC over every field (Boolean encoding), and over char 0 or large char (algebraic encoding) | PROVED |
| 2.2a | Explicit and random B-systems with O(n) unknowns, no integer solution, PC degree Ω(n) and PC size exp(Ω(n)) over every field | PROVED, using cited 3-CNF lower bounds |
| 2.2b | Bounded-depth Frege refutations of the box encoding need size exp(n^{ε_d}) | PROVED, using Ben-Sasson's Tseitin bound |
| 2.2c | Field dependence transfers exactly: Tseitin-derived B-systems are easy for PC over F_2 and need linear degree in characteristic ≠ 2 | PROVED, using cited bounds |
| 2.3 | IPS size of the box encoding and of φ are polynomially related; superpolynomial IPS lower bounds for box B-systems hold iff for 3-CNFs | PROVED |
| 3.1 | Without the box, S_φ is unsolvable over every characteristic-0 field when φ is unsatisfiable; so it has Nullstellensatz refutations over Q, of degree ≥ (deg(φ) − c)/3 | PROVED |
| 3.2 | Degree upper bound for unboxed refutations | OPEN |

Known versus new. That local gadget reductions preserve algebraic proof degree is a standard technique (substitution of constant-degree polynomials). The specific transfer for Manin B-systems, the characteristic-0 unsolvability of the unboxed systems S_φ, and the IPS equivalence for this family were not found in the literature.

Weakest step. The lower bounds in 2.2 are quoted from the literature (Alekhnovich–Razborov for PC over every field, Ben-Sasson for bounded-depth Frege, Buss–Grigoriev–Impagliazzo–Pitassi for Tseitin in odd characteristic), not re-proved. Constants are not made explicit.

Open questions.
- Degree of Nullstellensatz refutations of the unboxed integer systems S_φ over Q. The frame ranges over the infinite group Aut(B)(Q), so the local completeness argument fails.
- Integer (cutting-planes-type) refutations of unboxed systems for which rational solutions exist.

Credits. The B-system language is Manin's (Conjecture 7.2 of arXiv:2007.10632). The cited lower bounds are due to Alekhnovich–Razborov, Ben-Sasson–Impagliazzo, Ben-Sasson, Buss–Grigoriev–Impagliazzo–Pitassi, and Impagliazzo–Pudlák–Sgall. The Ideal Proof System and its link to VP versus VNP are due to Grochow–Pitassi.

[Proof](Proof.md)
