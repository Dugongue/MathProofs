# ArithmeticKodairaSpencerSzpiroAbc

A precisely stated Kodaira–Spencer axiom over number fields, the proof that it gives uniform abc and Szpiro with the
announced constants, and the exact strength of that axiom.

Status: written argument, not independently audited; the main conjectures (abc, Szpiro, ...) remain OPEN. This
package states no proof of them.

Context: L. Alpöge and coauthor, announcement and statements, December 2026 (statements only, cited only as
announced), alpo.ge/statements_only.tar.gz. A reconstruction of their method predicts a function-field
Kodaira–Spencer (Mason–Szpiro) argument transported to Spec O_K. This package makes that transport rigorous as an
implication and measures what the needed axiom is worth.

## Results

| # | statement | status |
|---|---|---|
| 1 | Axiom KS_K (finite local calculus K1 + archimedean log-derivative lemma K2 + degree formula K3, error ε(h + δ_K) + C) ⇒ h(x) ≤ (1 + O(ε))(N¹(x) + δ_K) + C', the announced abc shape | PROVED |
| 2 | Conversely abc_K(ε) ⇒ KS_K(3ε): as a statement about numbers the axiom is exactly abc; its content must come from a construction proving K1 and K3 separately | PROVED |
| 3 | abc_K(ε) ⇔ Szpiro SZ_K (h(j) ≤ (6 + ε')(N¹(E) + δ_K) + C), explicit transfers ε' = 36ε/(1 − 5ε) and ε = ε'/6; read as one arithmetic Schwarz lemma invariant under the orbifold-étale Legendre cover X(2) → X(1) of degree 6 | PROVED |
| 4 | abc_K ⇒ classical semistable Szpiro and the g = 1 Arakelov inequality h_F ≤ (1/2 + ε)(N¹ + δ_K) + C | PROVED from cited inputs |
| 5 | The discriminant coefficient in uniform abc must be ≥ 1 − O(ε), already for quadratic fields Q(√rad(2^m(2^m − 1))); ≥ 6 − O(ε) in Szpiro. The announced shape is optimal in both coefficients | PROVED |
| 6 | Any KS axiom over Q with error o(√h / log h), in particular the verbatim function-field axiom (bounded error) or a Nevanlinna-strength log-derivative lemma (O(log h)), is false | KILLED (from Stewart–Tijdeman) |
| 7 | Via the Katz–Mazur isomorphism ω² ≅ Ω¹_{X(N)}(log cusps), Szpiro is the statement deg P^*Ω¹_X(log) ≤ (1 + ε)(N¹ + δ_K)·d: "the point is contracting", the arithmetic form of what df ≠ 0 gives over function fields | PROVED (reformulation) |
| 8 | The classical derivative of a point, dP: P^*Ω_{X/Z} → Ω_{O_K/Z}, is torsion-valued, of total size exactly log|D_K| and zero over Q: the one missing datum is a torsion-free absolute cotangent line of degree log|D_K| | PROVED |
| — | the axiom for any actual object; abc; Szpiro | OPEN |

## Known versus new

Known: Mason–Stothers and Szpiro over function fields; abc ⇔ modified Szpiro over Q (Oesterlé, Frey); Vojta's
uniform abc with discriminant; necessity of a discriminant term (Masser); Stewart–Tijdeman lower bounds; Katz–Mazur
Kodaira–Spencer. New here (as far as checked): the precise axiom and its exact equivalence with abc (Theorems 1–2);
the j-height/tame-conductor equivalence with explicit constant transfer uniform in the field (Theorem 3); the
elementary quadratic family pinning the discriminant coefficient at 1 (Theorem 5); the location of the needed
error (at least √h / log h, in K2 or K3).

## Weakest step

Corollary 4 uses the comparison 12 h_F = h(j) + O(log(2 + h(j))) for semistable curves, cited rather than
re-derived; the constants at the places above 2 and 3 in Theorem 3 are crude.

## Open questions

- Is there any object for which (K1) is a local theorem at all primes and (K3) a global theorem? The companion
  package BuiumGluingWieferichObstruction shows the naive gluing of Buium p-derivations fails.
- The error must be ≥ √h / log h infinitely often: which of K2, K3 carries it in a natural construction?

## Credits

L. Alpöge and coauthor (announced statements, December 2026). Mason, Stothers, Szpiro, Vojta, Oesterlé, Frey,
Masser, Stewart–Tijdeman, Katz–Mazur, Silverman, Hindry–Silverman.
