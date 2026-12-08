# Degree-bounded Hilbert's tenth problem over polynomial rings

**Status: written proof, not independently audited.**

## Question

Hilbert's tenth problem over C[z] is undecidable (Denef 1978). What happens when the witness degree is bounded by a number D given in the input (in unary)? How does this compare with NP = D over Z, with complexity over the reals and complexes (BSS model, ∃R), and with fixed-shape problems?

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | For **every** commutative ring A, degree-bounded H10 over A[z] is polynomial-time equivalent to solvability of finite integer polynomial systems over A (same reduction for all A) | PROVED |
| Cor 2.1 | Over C[z] (or Q̄[z]) it is equivalent to Hilbert's Nullstellensatz problem HN: NP-hard, in PSPACE, in the counting hierarchy | PROVED from KNOWN (Andrews–Garg–Schost for CH) |
| Cor 2.1.4 | Over C[z] it lies in AM | PROVED from announced ExtendedRiemannHypothesis.Statement (announced December 2026, full proof not yet public), via Koiran 1996 |
| Cor 2.2 | BSS model: NP_C-complete over C, NP_R-complete over R | PROVED from KNOWN (Blum–Shub–Smale) |
| Cor 2.3 | Over R[z]: ∃R-complete | PROVED from KNOWN (Schaefer) |
| Cor 2.4 | Over F_q[z]: NP-complete | PROVED |
| Cor 2.5 | Over Z[z]: Σ⁰₁-complete; over Q[z]: Σ⁰₁-complete given Bhargava–Burungale (Z Diophantine in Q) | PROVED / CONDITIONAL on BB |
| Thm 3.1 | Fixed polynomial shape and fixed D: over C[z] and R[z] the integer parameter sets are Q-constructible / Q-semialgebraic, so decidable in polynomial time; over Z a fixed shape is already NP-complete (Manders–Adleman) or undecidable | PROVED |
| Prop 3.2 | Fixed shape, D in unary: in AM (from ERH); with no parameter it is a tally set, so not NP-hard unless P = NP; with ≥ 1 parameter | PROVED / **OPEN** |
| Prop 4.1 | H10 over any ring of complex-valued (real-valued) functions containing the constants is HN-hard (∃R-hard). Applies to the decidable rings C(C,C), C^∞(C), C^ω(C): their decision procedures are NP-hard | PROVED |

The check of the announced statement: ExtendedRiemannHypothesis.Statement asserts that for every number field F, (s − 1)ζ_F(s) (ζ_F = Mathlib's Dedekind zeta function) continues to an entire function whose zeros with Re s > 0 lie on Re s = 1/2. That is GRH for all Dedekind zeta functions, the hypothesis of Koiran's theorem.

## Known versus new

KNOWN and cited: HN is NP-hard and in PSPACE; HN ∈ AM under GRH (Koiran 1996); HN in the counting hierarchy (Andrews–Garg–Schost 2026); NP_C- and NP_R-completeness (Blum–Shub–Smale 1989); ∃R-completeness of real feasibility (Schaefer); Denef's undecidability over polynomial rings; Manders–Adleman; Berman and Mahaney on sparse NP-hard sets. Not found in the literature: the explicit transfer theorem for degree-bounded H10 over A[z] for arbitrary A (it is an elementary coefficient-extraction argument and is likely folklore), the ring-by-ring table it gives, the fixed-shape collapse over C[z] and R[z] contrasted with Z, and the use of the announced ERH to make the AM bound unconditional within this repository.

## Weakest step

That Koiran's AM proof uses GRH only for Dedekind zeta functions of number fields. This is taken from Koiran's statement and Rojas's restatement (arXiv math/0301111); the 1996 proof was not re-read line by line.

## Open questions

1. A fixed shape over C[z] with an integer parameter and a unary degree bound that is NP-hard (Prop 3.2.4).
2. HN ∈ NP?
3. HN over F̄_p in AM?

## Credits

P. Koiran; J. M. Rojas; R. Andrews, A. Garg, É. Schost; L. Blum, M. Shub, S. Smale; M. Schaefer, D. Štefankovič; J. Denef; K. Manders, L. Adleman; P. Berman; S. Mahaney; M. Bhargava, A. Burungale; J. Yu (NP = D); C. Chevalley; A. Tarski, A. Seidenberg; J. Lagarias, A. Odlyzko.

See [Proof.md](Proof.md).
