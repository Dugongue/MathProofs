# Indefinite ternary quadric families are in NP ∩ coNP; the quadric dichotomy

Status: **written proof, not independently audited.** Details in [Proof.md](Proof.md).

Question: for fixed-shape families Q_a(ȳ) = n(a) (integral quadratic form whose coefficients are polynomials in the parameters), how does the complexity of "is there an integer solution?" depend on the rank and the real type? Rank ≥ 4 indefinite diagonal families were known to be in NP ∩ coNP and definite families of every rank ≥ 2 can be NP-hard; indefinite ternary families, where spinor exceptions break the integral Hasse principle, were open.

| # | Statement | Status |
|---|---|---|
| A | Indefinite ternary families: S ∩ Ω_ind ∈ NP ∩ coNP ∩ ZPP^FACT; not NP-hard unless NP = coNP | PROVED, modulo polynomial-time evaluation of Schulze-Pillot's local conditions (cited) |
| 2.2 | Criterion: L represents n iff local signs ε_v ∈ A_v = ψ_v(θ(X_v)) with product +1 exist; non-representation iff every A_v is a singleton and the product is −1; only ∞ and primes dividing 2dn·den(x0) contribute | PROVED (Kneser's mechanism, made explicit) |
| 2.1(b) | For indefinite ternary lattices, spinor exceptions need −dn > 0 | PROVED |
| B | Rank ≥ 4, any (non-diagonal) Gram matrix, indefinite: NP ∩ coNP, P given the primes of 2dn | PROVED |
| C | Dichotomy: rank ≥ 3, indefinite ⇒ NP ∩ coNP, definite ⇒ NP-hard families; rank 2 ⇒ NP-hard families in every real type | PROVED (definite rank 3 and rank 2 non-split from the announced ExtendedRiemannHypothesis, earlier and companion packages) |
| – | Seed "NP-hard iff strong approximation fails at the real place" | confirmed for rank ≥ 3; KILLED for tori (split and Pell-type tori are non-compact and NP-hard) |

Known versus new: strong approximation and class = spinor genus (Eichler, Kneser), spinor exceptions and their local criteria (Kneser, Hsia, Schulze-Pillot, Earnest–Hsia), the integral Brauer–Manin description (Colliot-Thélène–Xu), small solutions (Cassels, Dietmann) are known. The complexity statements A, B, C and the explicit "which half" evaluation with one global point were not found in the literature.

Weakest step: evaluating Schulze-Pillot's local conditions (θ(O^+(L_p)) ⊆ N_p(E), θ(L_p, n) = N_p(E)) from a Jordan splitting in polynomial time, especially his p = 2 case list, which is cited, not re-derived. Theorem B does not use it.

Open questions:
1. Inhomogeneous ternary families (representations by lattice cosets).
2. Derandomise or remove the factoring oracle: P given only the primes of 2dn needs a global point x0 whose denominator is controlled.
3. Is there a bounded-obstruction theorem beyond quadrics (homogeneous spaces of semisimple groups with toric stabilizers of bounded Picard group)?

Credits: M. Eichler; M. Kneser; J. S. Hsia; R. Schulze-Pillot; A. G. Earnest; O. T. O'Meara; J.-L. Colliot-Thélène and F. Xu; M. Borovoi; J. W. S. Cassels; R. Dietmann; D. Simon; K. Manders and L. Adleman. The announced ExtendedRiemannHypothesis is due to L. Alpöge (announced December 2026, full proof not yet public).
