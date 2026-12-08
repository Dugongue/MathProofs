# Artin and Hecke GRH from the announced Extended Riemann Hypothesis

Status: written proof, not independently audited; conditional results depend on the cited GRH statements.

Two different inputs are used and never conflated:
- **DGRH-Lean**: L. Alpöge with Claude, Lean proof of RH and GRH for Dirichlet L-functions, November 2026 (Lean-verified, not human-checked).
- **ERH-ann** (and **AH-ann**): L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz, files `ExtendedRiemannHypothesis.lean` (and `ArtinHolomorphy.lean`), released without proof. Statements using them are CONDITIONAL on the announced statement.

## Results

| # | Statement | Input | Status |
|---|---|---|---|
| A | Every finite-order Hecke L-function (primitive or not) over every number field has all zeros with Re s > 0 on Re s = 1/2 | ERH-ann only (no Artin holomorphy) | KNOWN-IMPLICATION, proof written |
| B | Every Artin L-function L(s,ρ) has all zeros **and poles** in Re s > 0 on Re s = 1/2 (apart from s = 1, order −⟨ρ,1⟩) | ERH-ann only | KNOWN-IMPLICATION (Brauer + A) |
| C | GRH for every Artin L-function of an irreducible nontrivial ρ (entire, zeros on the line) | ERH-ann + AH-ann | KNOWN-IMPLICATION |
| — | Under ERH-ann, AH-ann is equivalent to "no Artin L-function of an irreducible nontrivial ρ has a pole on Re s = 1/2"; the same holds for the announced Dedekind-quotient statement | ERH-ann | PROVED (short) |
| E | Lagarias–Odlyzko / LMO effective Chebotarev and least-prime bounds, and the effective prime ideal theorem for non-Galois fields, need ERH for the relevant field only; Artin holomorphy enters only the Murty–Murty–Saradha refinement | ERH-ann | KNOWN |
| F | For L/Q abelian and any K ⊆ L, all Hecke/Artin L-functions of Gal(L/K) satisfy GRH; boundary listed exactly (ring/ray class fields of quadratic fields, Kummer fields, non-abelian splitting fields are NOT covered) | DGRH-Lean (+ Kronecker–Weber on paper) | KNOWN-IMPLICATION |
| G | Imaginary quadratic fields with class group of exponent dividing e have log D ≤ c(1 + e log(e+1)); finite computable list | DGRH-Lean only | KNOWN-IMPLICATION (Weinberger 1973), now resting on the Lean-verified theorem |

What neither input gives: GRH for L(E,s), for modular or automorphic L-functions, for Rankin–Selberg or symmetric-power L-functions, or for Grössencharacters of infinite type.

## Known vs new

Theorems A–C and E–G are classical implications (Hecke, Brauer, Artin, Lagarias–Odlyzko, Weinberger). New here: the exact bookkeeping of which input each needs, the reading of the announced Lean statements (fidelity notes in Proof.md §0), the observation that the announced Artin holomorphy statement is, given ERH-ann, purely a statement about poles on the critical line, and the verification that Weinberger's bounded-exponent theorem needs only Dirichlet L-functions.

## Weakest step

The identification, with exact ramified Euler factors, of 1-dimensional Artin L-functions with primitive Hecke L-functions (class field theory; cited, not re-derived). For G, the explicit constant in the least split prime bound (cited).

## Open questions

- Does ERH-ann alone exclude poles of Artin L-functions on the critical line for some class of groups beyond those where Artin's conjecture is known (monomial, nilpotent-by-abelian, odd 2-dimensional)?
- Is there a natural decision or complexity statement in arithmetic that needs Artin holomorphy and not merely ERH-ann?

## Credits

L. Alpöge with Claude, Lean proof of RH and GRH for Dirichlet L-functions, November 2026. L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. E. Hecke; E. Artin; R. Brauer (induction theorem, 1947); H. Aramata; J. C. Lagarias and A. M. Odlyzko (1977); J. C. Lagarias, H. L. Montgomery and A. M. Odlyzko (1979); E. Bach (1990); E. Bach and J. Sorenson (1996); J.-P. Serre (1981); M. R. Murty, V. K. Murty and N. Saradha (1988); P. J. Weinberger (1973); Y. Lamzouri, X. Li and K. Soundararajan (2015); A. R. Booker (2006). Axiom's November 2026 release on ERH for totally real and CM fields is mentioned for comparison.
