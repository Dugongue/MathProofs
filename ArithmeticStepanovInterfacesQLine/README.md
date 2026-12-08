# The Stepanov–Bombieri chain over Spec O_K: formal steps proved, interfaces stated, natural suppliers killed

Status: written argument, not independently audited; the main conjectures (abc, ERH, ...) remain OPEN unless this
package states a complete proof. This package does NOT prove ERH.

Context: L. Alpöge and coauthor announced (December 2026, statements only, alpo.ge/statements_only.tar.gz) a proof of
ERH "via Stepanov". No proof has been released. Here we write the steps S1–S5 of Bombieri's version of Stepanov's
method over Spec O_K, prove the steps that are formal, state the missing ones as precise interfaces, and prove that
the most natural candidates for those interfaces fail. The twist step S6 is treated in the companion package
TwistedStepanovBoundsEquivalentToERH (one-sided twisted Chebotarev bounds ⇔ ERH).

## Results

| # | Statement | Status |
|---|-----------|--------|
| 1 | Arithmetic linear algebra: pigeonhole on Euclidean lattices replaces S2's linear algebra with loss log 2 in the degree | PROVED |
| 2 | Degree bound S4 via the product formula | PROVED |
| 3 | Abstract arithmetic Stepanov theorem: a "Stepanov datum" of multiplicity μ gives θ_S ≤ (D + log 2R)/μ | PROVED |
| 4 | Calibration: data with multiplicity x^α and degree μ((\|C\|/\|G\|)x + O(x^{1−α})) for all classes give a zero-free half-plane Re s > 1 − α; α = 1/2 for all L/Q gives ERH; any α > 0 would be new | PROVED (with companion Theorem A) |
| 5 | On Spec O_K alone (auxiliary elements of O_K) the method is tautological: Minkowski gives the exact value μθ_S up to log √\|d_K\| | PROVED |
| 6 | Rank growth: auxiliary spaces of bounded rank have log-counts additive in the degrees, so one factor of the "square" must be geometric (A^1 over O_K / q-line type), not Spec(O_K ⊗ O_K) | PROVED |
| 7 | Multiplicity cannot come from power maps in characteristic 0: additivity of a ↦ a^m forces m = 1, and Frobenius lifts / Witt congruences give only valuation ≈ log_p(exponent); a derivation killing second-factor pullbacks is required | PROVED / KNOWN (Dwork–Witt congruence) |
| 8 | q-line identities: log Φ_n(1) = Λ(n); ψ(x) = Σ_{Farey a/m, m ≤ x} log\|2 sin(πa/m)\| | PROVED (classical) |
| 9 | The naive q-line / Habiro Frobenius q ↦ q^n meets the diagonal q = 1 in log n exactly; its zeta function would be exp(ζ(s) − 1), with no zeros. It cannot supply the Frobenius-twisted diagonal; the RH content sits in the primitive parts (Möbius inversion, Mertens) | KILLED |
| 10 | q-line extremal problem: ψ(x) ≤ E(x,μ) := inf (1/μ) log sup_{\|q\|=1}\|P\| over P ∈ Z[q] divisible by ∏_{2≤m≤x} Φ_m^μ with P(1) ≠ 0; log\|∏Φ_m(q)\| = Σ_{d≤x} M(x/d) log\|1 − q^d\| − log\|1 − q\|; Gaussian binomials recover Chebyshev | PROVED |
| 11 | Whether lim_μ E(x,μ) = ψ(x): if yes, "E ≤ x + O(x^{1/2+ε})" is a restatement of RH; if the weighted integer-Chebyshev gap is ≫ x, the route is capped like Gelfond–Schnirelman–Nair. Heuristic (Sudler products) suggests the trivial choice fails | OPEN |
| 12 | Precise interfaces (RR*), (S1*)–(S4*) for a candidate square that would make S1–S5 go through and, with the twist step, give ERH | STATED; none known for any object |

## Known versus new

Known: Stepanov's method and Bombieri's exposition; Minkowski's theorem; lattice-point counting; the Dwork/Witt
congruence; log Φ_n(1) = Λ(n); Gaussian binomials and Chebyshev's method; Sudler products; the integer Chebyshev
barrier for the Gelfond–Schnirelman–Nair method.

New here (to our knowledge): the formulation of the chain as a "Stepanov datum" with the calibration to zero-free
half-planes, the tautology and rank-growth lemmas as constraints on any arithmetic square, the power-map obstruction
to S3, the kill of the naive q-line Frobenius via Z = exp(ζ − 1), and the q-line extremal problem with its Mertens
formula.

## Weakest steps

1. Lemma 6's consequence ("the square must have a geometric direction") is a constraint on how the counting is
   organised, not a theorem about all conceivable objects: an object whose sections are not lattices of bounded rank
   in each bidegree escapes it by design.
2. Kill 9 kills the naive Frobenius preimages only; an object whose twisted diagonal isolates primitive orbits
   (for instance via Galois action on roots of unity) is not covered.
3. Open 11 is unresolved; the Sudler heuristic for S(x) − ψ(x) ≫ x ignores cancellation from the other d-ranges.

## Open questions

- Decide Open 11 (weighted Fekete–Szegő on the unit circle with weight |∏Φ_m|/∏Φ_m(1)).
- Find any object satisfying (S2*) and (S3*) for a single prime-power range, even with multiplicity x^α for tiny α.

## Credits

S. A. Stepanov; E. Bombieri (Séminaire Bourbaki 430, 1973); H. Minkowski; B. Dwork; E. Witt; P. L. Chebyshev;
A. O. Gelfond, L. G. Schnirelman, M. Nair; H. L. Montgomery; P. Borwein, C. Pinner, I. Pritsker (integer Chebyshev
constant); P. Erdős and G. Szekeres, C. Sudler, E. M. Wright (Sudler products); M. Fekete and G. Szegő; A. Buium
(p-derivations); J. Borger (λ-rings); K. Habiro; G. van der Geer and R. Schoof. L. Alpöge and coauthor, announcement
and statements, December 2026, alpo.ge/statements_only.tar.gz (statements only, cited as motivation).

Proofs: [Proof.md](Proof.md). Companion: TwistedStepanovBoundsEquivalentToERH.
