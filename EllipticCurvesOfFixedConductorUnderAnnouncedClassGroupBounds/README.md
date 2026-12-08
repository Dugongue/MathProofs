# EllipticCurvesOfFixedConductorUnderAnnouncedClassGroupBounds

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

L. Alpöge and coauthor announced (December 2026, alpo.ge/statements_only.tar.gz; full proof not yet public), in
ClassGroupsAndFields.lean, the ℓ-torsion conjecture for class groups in every degree with explicit constants:
|Cl(K)[ℓ]| ≤ C(d, ℓ, g) · |disc K|^(1/(g+1)) for every number field K of degree d and all ℓ, g ≥ 1, with
C(d, ℓ, g) = tower₅(2^(7((d+1)ℓ+4)⁴) (g+1)⁶). The ℓ-torsion conjecture was first raised by Brumer and Silverman
precisely in order to count elliptic curves of fixed conductor. This package records what it now gives for elliptic
curves, combined with the announced Szpiro inequality (SzpiroConjecture.lean) where a bound in terms of the conductor
is needed.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | (Brumer–Silverman conjecture) The number of elliptic curves over Q with conductor q, up to Q-isomorphism, is ≤ C_ε q^ε for every ε > 0, with C_ε effectively computable | PROVED from ClassGroupsAndFields.lean (KNOWN-IMPLICATION: Brumer–Silverman 1996) |
| Thm 2 | The number of elliptic curves over Q with good reduction outside a finite set S of primes is ≤ C_ε N_S^ε, N_S = ∏_{p∈S} p | PROVED from ClassGroupsAndFields.lean (KNOWN-IMPLICATION) |
| Thm 3 | For E: y² = x³ + Ax + B with A, B ∈ Z and Δ ≠ 0, the number of integral points is ≤ C_ε \|Δ\|^ε; in particular y² = x³ + k has ≤ C_ε \|k\|^ε integral points | PROVED from ClassGroupsAndFields.lean (KNOWN-IMPLICATION via Helfgott–Venkatesh; Bhargava et al. 2020 remark) |
| Thm 4 | For every E/Q of conductor N and every η > 0: rank E(Q) ≤ 3ω(6N) + η log N + C(η), C(η) explicit; hence rank E(Q) = o(log N), at an effective iterated-logarithmic rate (corrected: an earlier version wrongly claimed (4.16 + o(1)) log N / log log N) | PROVED from ClassGroupsAndFields.lean + SzpiroConjecture.lean `OverRationals` (the shape "ℓ-torsion ⇒ strong rank bounds" is noted by Ellenberg–Venkatesh; the explicit combination with Szpiro is written here) |
| Thm 5 | For every number field K: the number of elliptic curves over K with conductor of norm q is ≤ C(K, ε) q^ε | PROVED (sketch) from ClassGroupsAndFields.lean, following Brumer–Silverman with Evertse–Silverman over K |
| Rem 6 | Mestre's rank ≪ log N/log log N requires the Riemann hypothesis for L(E, s) together with rank ≤ analytic rank; the announced ERH does not cover L(E, s). Thm 4 does not reach that order; it improves the unconditional rank ≪ log N to o(log N) by a different route | KNOWN (comparison) |

## Known versus new

Known: the implications themselves. Brumer–Silverman (1996) proved #E(q) ≪ q^(1/2+ε) by bounding the count by
q^ε · max |Cl(Q(√−a))[3]| and raised the ℓ-torsion question for this purpose; Helfgott–Venkatesh (2006) and Bhargava,
Shankar, Taniguchi, Thorne, Tsimerman, Zhao (2020) improved the unconditional exponents and noted that ℓ-torsion
bounds give |Δ|^ε for integral points; Pierce, Turnage-Butterbaugh and Wood (2019) quantify these relations.
New here: the status change (these named conjectures now follow from an announced statement, with effectively
computable constants), the explicit rank bound of Theorem 4 combining the announced class-group bound with the
announced Szpiro inequality, and the number-field version (Theorem 5) uniform in the degree of the auxiliary fields.

## Weakest step

Theorem 5 is a sketch: it uses the Evertse–Silverman bound for S-integral solutions of Y³ = X² + a over a number
field in the shape "≤ A^(|S|+1) · |Cl(L)[3]|, A depending only on [L:Q]", L = K(√−a), as Brumer–Silverman do over Q;
the exact exponents in Evertse–Silverman were not rechecked. Theorems 1–4 follow published reductions verbatim.

## Open questions

1. The conjectured order of magnitude E(q) ≤ exp(c log q/log log q)-type bounds (Watkins' heuristics) are not reached;
   only q^ε is.
2. An explicit numerical constant C_ε in Theorem 1 (all ingredients are effective; nobody has assembled them).
3. Abelian surfaces of fixed conductor: the analogous count needs integral points on higher-dimensional moduli; does
   the announced class-group bound suffice for genus 2 curves via Igusa invariants?

## Credits

L. Alpöge and coauthor, announced statements, December 2026 (alpo.ge/statements_only.tar.gz): ClassGroupsAndFields,
SzpiroConjecture. A. Brumer, J. H. Silverman; J.-H. Evertse, J. H. Silverman; H. A. Helfgott, A. Venkatesh;
M. Bhargava, A. Shankar, T. Taniguchi, F. Thorne, J. Tsimerman, Y. Zhao; J. Ellenberg, A. Venkatesh; L. B. Pierce,
C. L. Turnage-Butterbaugh, M. M. Wood; A. Brumer, K. Kramer; J.-F. Mestre; G. Robin.
