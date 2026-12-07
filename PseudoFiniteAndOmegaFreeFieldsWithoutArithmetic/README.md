# Computable pseudo-finite fields with complete H10, and PAC fields that interpret no arithmetic

**Status: written proof, not independently audited.** "Assuming BB" means assuming Bhargava–Burungale (arXiv 2611.16130).

This package answers three questions left open by earlier packages on the sources of undecidability of Hilbert's tenth problem (H10) over fields. Proofs are in [Proof.md](Proof.md).

## Results

| # | Statement | Status |
|---|---|---|
| 1.2 | There is a **computable pseudo-finite field of characteristic 0** whose H10 is **1-complete** (computably isomorphic to H10(Z)), whose theory is supersimple, in which every bounded-shape fragment of H10 is decidable, and which interprets no Z. Construction: K_A = Q̄(σ^{𝐍_A}) from a recursive pseudo-finite Q̄(σ) (Jarden–Shlapentokh), with 𝐍_A the product of primes q_m, m ∈ A. Membership m ∈ A is detected by explicit polynomials h_{q_m} whose root orbits under σ all have length divisible by q_m. This answers the characteristic-0 case of the question (characteristic p was known from F_p^{(N_K)}). | PROVED (from Jarden–Shlapentokh's theorem) |
| 2.1 | Every abelian extension of P = Q^tr(√−1) is an ω-free PAC field with NSOP_1 theory, so it **interprets no Z**, even first-order with parameters. Hence the computable field K_X = P(2^{1/q_n} : n ∈ X) with 1-complete H10 has **no unlinked (or linked) Diophantine model of Z**. The computable PAC field with a Σ1-complete fragment (2 unknowns, degree 2) also interprets no Z. | PROVED from cited theorems (Weissauer, Kuyk, Fried–Völklein, Chatzidakis, Chernikov–Ramsey) |
| 3.1 | Every field L with Q ⊆ L ⊆ Q((t)) has exactly the projective rational-point problem of Q; hence H10(Q) ≤_T H10(L), unconditionally. | PROVED |
| 3.2 | Assuming BB: if every finitely generated subfield of L lies in a function field Q(V) ⊆ L with V rational, or V a curve with infinitely many rational points (more generally property (D)), then the Bhargava–Burungale formula defines Z in L, parameter-free. Examples: Q(t), purely transcendental subfields of Q((t)), Q(E) for an elliptic curve E of positive rank. These non-henselian fields have a linked arithmetic source. | PROVED assuming BB |
| 3.x | Q(C) for a curve of genus ≥ 2 with finitely many rational points (embedded in Q((t)) at one of them): Σ1-hard assuming BB, but whether it has any Diophantine model of Z is open. | OPEN |

## Known versus new

Known and used: Jarden–Shlapentokh (arXiv 1502.03885, Theorem 2); Fried–Jarden (algebraic extensions of PAC fields are PAC); Hrushovski, Chatzidakis–van den Dries–Macintyre (pseudo-finite fields are supersimple); Shelah (simple ⇒ no strict order property); Pop (Q^tr is PRC, Q^tr(√−1) is PAC); Weissauer (finite proper extensions of Q^tr are Hilbertian, as quoted by Fried–Haran–Völklein); Kuyk; Fried–Völklein; Chatzidakis, Chernikov–Ramsey and Kaplan–Ramsey (ω-free PAC fields are NSOP_1); Poonen (H10(Q) reduces to projective varieties); Siegel. Also the project packages GaloisSourcesOfUndecidability, BoundedGaloisDataGovernFixedShapeHilbertTenth, HilbertTenthDegreesOfComputableFields and HilbertTenthResidueCores.

Not found in the literature: Theorems 1.2, 2.1 (as applied to these coding fields) and 3.2. Searches covered computable pseudo-finite fields, the degree of their existential theory, and models of Z in PAC fields.

## Weakest step

Theorem 2.1 rests on NSOP_1 for the theory of every ω-free PAC field, cited and not re-derived. Theorem 1.2 rests on Jarden–Shlapentokh's existence of a recursive pseudo-finite Q̄(σ) with decidable theory.

## Open questions

1. Q(C), C of genus ≥ 2 with C(Q) finite: Diophantine model of Z?
2. A computable bounded PAC field of characteristic 0 with Gal ≅ F̂_e (e ≥ 2) and 1-complete H10: the same detector method applies if Q̄(σ_1, …, σ_e) has suitable open subgroups. Not written out.
3. Is there a PAC field with 1-complete H10 that does interpret Z?

## Credits

M. Jarden and A. Shlapentokh; M. Fried and M. Jarden; M. Fried, D. Haran and H. Völklein; H. Völklein; F. Pop; R. Weissauer; W. Kuyk; Z. Chatzidakis; A. Chernikov and N. Ramsey; I. Kaplan and N. Ramsey; E. Hrushovski; L. van den Dries and A. Macintyre; S. Shelah; B. Poonen; C. L. Siegel; S. Anscombe and A. Fehm; M. Bhargava and A. Burungale (where stated); J. Myhill.
