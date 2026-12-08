# Three-product systems: search bounds, and exactly where the Riemann hypothesis enters

Status: **written proof, not independently audited; conditional results depend on the cited GRH statements.**
See [Proof.md](Proof.md).

H_3 (a linear system over Z plus three constraints l·l' = l'') is decided on its free stratum and on its ternary
stratum (α ≠ 0, h ≢ 0) by criteria of the form "an exceptional fibre (an H_2 instance) is solvable, or local
conditions at finitely many bad primes hold". The sufficiency proofs build one fibre q = gP from a local certificate,
an auxiliary prime, and a Dirichlet prime P. Product × Pell is decided on its Lucas branches, and on its non-Lucas
branches modulo an Artin-type hypothesis. This package asks what the two available GRH statements change.

GRH labels: **[D-GRH]** = uses GRH for Dirichlet L-functions, Lean-verified (Alpöge with Claude, Nov 2026), not
human-checked. **[ERH]** = CONDITIONAL on the announced statement ExtendedRiemannHypothesis.lean (Alpöge and coauthor,
Dec 2026; statement released without proof).

## Results

| Statement | Status |
|---|---|
| The auxiliary Schur prime of the ternary procedure can be found by an elementary Euclid-type argument, polynomially small; no Chebotarev bound and no GRH needed | PROVED |
| The inert steering prime of the real-quadratic case is O((log disc)²) | KNOWN-IMPLICATION, [D-GRH] suffices (Ankeny, Bach) |
| Least Dirichlet prime P: ≤ (φ(M) log M)² | KNOWN-IMPLICATION, [D-GRH] suffices (Lamzouri–Li–Soundararajan) |
| Same, unconditionally ≪ M⁵ | KNOWN (Linnik, Xylouris) |
| Search bound: an instance solvable on a non-exceptional fibre has a solution with log size ≤ C₀(log H + log M), M the local-certificate modulus | PROVED, unconditional (Linnik + Dietmann's small solutions + Colliot-Thélène–Xu) |
| [D-GRH] improves only the prime-step exponent (5 → 2 + o(1)); the dominant exponent comes from small solutions of ternary/quaternary quadratic equations, untouched by any GRH | PROVED |
| Exceptional fibres contain Pell equations, so no polynomial witness bound for the whole stratum | KNOWN (Pell) |
| Product × Pell, Lucas branches: no GRH needed | KNOWN (earlier package) |
| Product × Pell, non-Lucas branches: decided | CONDITIONAL on [ERH] (earlier package) |
| [D-GRH] does not yield the Artin-type hypothesis by the Hooley–Lenstra method: the Kummer fields K(ζ_q, ε^{1/q}) are non-abelian, so their zeta functions are not products of Dirichlet L-functions | PROVED (about the method) |
| Does GRH settle product × Pell in general (constant terms, linear terms in the Pell equation)? No: those obstructions are not of Frobenius type | answer: no; the cases remain OPEN |

## Known vs new

Known: all GRH-to-bound implications listed (Ankeny, Bach, Bach–Sorenson, Lamzouri–Li–Soundararajan, Linnik,
Xylouris), Dietmann's and Kornhauser's small-solution bounds, Schur's theorem. New: their assembly into a search bound
for the decided strata of H_3, the elementary replacement of the Chebotarev step, and the exact accounting showing
that GRH never changes the decidability or the polynomial-versus-exponential character of these procedures.

## Weakest step

The reduction of a fibre with congruence conditions to a single quadratic polynomial of polynomial height (written,
not in coordinates), and Dietmann's bound quoted from a survey statement.

## Open questions

- Is the precision of the local certificate (log M) polynomial in the input size? Then non-exceptional solvability of
  these strata would have polynomial-size witnesses.
- An unconditional or [D-GRH]-only proof of the Artin-type hypothesis for product × Pell (only one prime per Frobenius
  class is needed).
- Product × Pell with constant or linear terms.

## Credits

- L. Alpöge with Claude, Lean proof of RH and GRH for Dirichlet L-functions, November 2026.
- L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz.
- R. Dietmann (Proc. LMS 2003); S. Kornhauser; C. L. Siegel; L. Fukshansky (survey arXiv:1204.1938).
- U. V. Linnik; T. Xylouris; E. Bach and J. Sorenson; Y. Lamzouri, X. Li and K. Soundararajan; N. C. Ankeny.
- I. Schur; C. Hooley; H. W. Lenstra Jr.; P. Moree and P. Stevenhagen; A. Schinzel.
- J.-L. Colliot-Thélène and F. Xu (Compositio Math. 2009).
- Builds on FreeThreeProductSystemsDecidable, ThreeProductTernaryFibresDecidable, ThreeProductTernaryRealPlace,
  ThreeProductTernaryRealQuadraticCase and the ProductPell* packages.
