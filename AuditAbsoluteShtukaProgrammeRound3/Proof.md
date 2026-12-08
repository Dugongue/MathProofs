# Adversarial audit of a programme to construct an absolute Frobenius-plus-derivation structure: proofs

Status: written argument, not independently audited; the main conjectures (abc, ERH, ...) remain OPEN. No package
audited here claims a main conjecture, and none is proved here.

Context: L. Alpöge and coauthor, announcement and statements, December 2026, alpo.ge/statements_only.tar.gz
(announced, statements only). A reconstruction (index package AlpogeCommonProofReconstruction) proposed one
structure on Spec O_F (Adams-type Frobenii φ_m and a log-derivation N with N φ_m = m φ_m N, Hodge metric at
infinity) with four interface axioms (trace, Riemann–Roch, Cartier, Kodaira–Spencer). Five packages then tried to
construct the object and to prove the implications:

- AdamsFixedPointsForceLegs (construction tests on the Habiro line, the Borger torus, the Tate object);
- ArithmeticKodairaSpencerSzpiroAbc (Kodaira–Spencer axiom ⇔ abc ⇔ Szpiro);
- BuiumGluingWieferichObstruction (Buium p-derivations as the Kodaira–Spencer datum);
- TwistedStepanovBoundsEquivalentToERH (the twist step over Q);
- ArithmeticStepanovInterfacesQLine (Stepanov chain over Spec O_K, q-line model, interface list);

and one obstruction package (ObstructionsAbsoluteFrobeniusDerivation). This note records the audit verdicts
(Section 1), one new inconsistency theorem found during the audit (Section 2) and the list of features any working
construction is now forced to have, each with its proof location (Section 3).

---

## 1. Verdicts (each claim re-derived; "PASS" means the written proof was checked line by line)

| package | claim | verdict |
|---|---|---|
| AdamsFixedPointsForceLegs | Habiro ring stable under F_m and θ = q d/dq | PASS |
| | cocycle + regular common fixed point ⇒ commuting fibre Frobenii | PASS |
| | commuting Frobenii on H¹_dR(E/Q) with crystalline characteristic polynomials: one Frobenius field; density 0 (no CM), upper density ≤ 1/2 (CM) | PASS (uses Serre's open image and Chebotarev; checked the product-of-local-factors bound) |
| | global q-de Rham Frobenius on H¹ regular at q = 1 for a positive-density set of primes | KILLED, PASS, under the stated hypothesis of a rational fibre Frobenius at q = 1 |
| | continuous derivations with D F_m = m F_m D are c·θ; θ transversal to q = 1 | PASS |
| | Adams-fixed first-order deformations have torsion Kodaira–Spencer class | PASS |
| | trace axiom on the q-line is the Farey identity for ψ; full Arakelov intersection 0 | PASS |
| | Borger torus: Δ·Γ_m = μ_{m−1}, genus 0, killed as Stepanov surface | PASS |
| | Tate object: global (φ_m, N) with Kodaira–Spencer isomorphism, but Z[[q]] → O_F kills q | PASS (minor wording: non-split multiplicative places also carry Tate parameters after an unramified quadratic extension) |
| ArithmeticKodairaSpencerSzpiroAbc | Kodaira–Spencer axiom ⇒ abc in the announced shape | PASS |
| | abc ⇒ the axiom (so the axiom is numerically equivalent to abc) | PASS |
| | abc ⇔ Szpiro, constants 1 ↔ 6, uniform in the degree | PASS (constants rechecked) |
| | discriminant coefficient ≥ (1 − ε)/(1 + ε) in uniform abc, via Q(√(2·rad(2^m − 1))) | PASS |
| | error o(√h / log h) in the axiom over Q is impossible (Stewart–Tijdeman) | PASS |
| | Szpiro as a Schwarz lemma on X(N) via Katz–Mazur | GAP: the O_N(1) comparison ignores places over N, where the discrepancy can grow with ord(Δ) when the point reduces into a cusp, and the log-singular Petersson metric; not load-bearing |
| | classical point-derivative is torsion-valued | PASS |
| BuiumGluingWieferichObstruction | Buium δ_p realises the local axiom exactly at unramified primes; constants = roots of unity; nothing at ramified primes | PASS |
| | glued degree over Q = log|c| − log rad(abc) + (weighted Wieferich sum) | PASS |
| | the glued datum forces finitely many Wieferich primes in every base; killed if base-2 Wieferich primes are infinite | PASS (conditional kill correctly labelled) |
| TwistedStepanovBoundsEquivalentToERH | one-sided bounds for every Chebotarev class ⇔ ERH_θ and Artin holomorphy on Re s > θ | PASS (independently found in the obstruction package) |
| | untwisted bounds cannot exclude Siegel zeros; sign lemma | PASS |
| | calibration: error x^{1−α} ⇒ zero-free half-plane Re s > 1 − α | PASS; the sentence translating "multiplicity x^α" into this error is heuristic |
| ArithmeticStepanovInterfacesQLine | pigeonhole lemma, product-formula degree bound, Stepanov datum theorem | PASS |
| | on Spec O_K alone the auxiliary-element method is tautological (Minkowski) | PASS |
| | power maps and Frobenius lifts give only logarithmic extra multiplicity | PASS |
| | ψ(x) ≤ E(x, μ) (q-line extremal problem), Mertens formula for log|∏Φ_m| | PASS |
| | interface list (RR*), (S1*)–(S4*) with errors uniform in x | FAIL as stated: jointly inconsistent (Theorem 2.1 below) |

Barrier checks applied to every construction: (i) no global Frobenius lift on O_F (passed: all constructions put
Frobenius on auxiliary objects); (ii) Z ⊗_{F_1} Z collapse (passed: no construction uses it); (iii) ε in abc
(passed: P2 proves the necessity); (iv) Hodge index (not reached by any construction); (v) no residue field at
infinity (all constructions leave the archimedean lemma as an open interface).

## 2. A new inconsistency: Stepanov interfaces with scale-independent losses cannot hold

**Theorem 2.1 (PROVED, from Littlewood).** Let L/Q be Galois with group G. There is no family of Stepanov-type
data (in the sense of the Q-line interface package) producing, for every conjugacy class C and all large x,

    ψ(x; C) ≤ (|C|/|G|) x + B x^{1/2}                                             (★)

with B independent of x. In particular the interface list "(RR*) with g_K = log √|d_K| + O(1) uniformly in x, (S1*)–
(S4*) with errors O(1) and O(log ‖F‖)", whose output via S5 is (★) with B = O(g_L + 1), is jointly false.

*Proof.* Summing (★) over the classes and adding the ramified prime powers (O_L(log x)) gives
ψ(x) ≤ x + h(G)·B x^{1/2} + O(log x) for all large x. Littlewood (1914) proved ψ(x) − x = Ω_+(x^{1/2} log log log x):
there are arbitrarily large x with ψ(x) − x > c x^{1/2} log log log x. Contradiction. ∎

The same holds for the identity class alone when L = Q (then (★) is ψ(x) ≤ x + B x^{1/2}), and with ψ replaced by
θ(x) = Σ_{p ≤ x} log p, since θ(x) − x = Ω_±(x^{1/2} log log log x) as well.

**Corollary 2.2 (PROVED).** In any Stepanov transport, at least one of the inputs (Riemann–Roch for the auxiliary
space, the agreement step, the multiplicity step, the archimedean degree bound) must lose a quantity that grows with
the scale: the total loss must exceed c·log log log x infinitely often, and ERH requires it to stay ≤ C·log² x. In
Bombieri's proof over F_q the corresponding loss is the genus, a constant. So the "genus" of the arithmetic square
must grow with the size of the Frobenius, which is a structural prediction for any candidate square: it cannot be a
fixed object of finite genus with a family of Frobenius correspondences, as a curve over F_q is.

*Proof.* Theorem 2.1, together with the equivalence RH ⇔ ψ(x) = x + O(x^{1/2} log² x) (von Koch). ∎

Remark. The analogous statement on the Diophantine side is the Stewart–Tijdeman kill (proved in the Kodaira–Spencer
package): the error in the arithmetic Kodaira–Spencer inequality must be at least √h / log h infinitely often,
whereas the function-field inequality has no error. Both halves of the reconstructed structure therefore need a
growing archimedean loss of the same shape (square root of the main term, up to logarithms) where the function-field
proofs have a constant. This symmetry is itself a constraint: the archimedean component of the structure must produce
an error of size roughly (main term)^{1/2} in both applications.

## 3. Features now forced on any construction (with proof locations)

1. Frobenius lifts exist only on auxiliary objects, never on O_F; at ramified primes not even locally
   (Obstructions K1; Buium package Prop. 3). The discriminant term log|D_F| must come from the primes where Frobenius
   fails (both packages note this exact coincidence).
2. The diagonal q = 1 must be a leg of the Frobenius maps (Adams package, Thm A and Prop. C, from both the Frobenius
   and the Kodaira–Spencer side).
3. The only Adams-compatible derivation of the q-line is θ, transversal to the diagonal; a log-derivation along the
   diagonal loses the weight factor m (Adams package, Prop. B and Lemma B.2).
4. The Cartier relation gives no net global saving under the product formula (Obstructions K3; Adams package Prop. E);
   any saving must come from a non-standard archimedean structure.
5. The arithmetic Kodaira–Spencer axiom is numerically equivalent to abc (KS package, Thms 1–2): only a construction
   in which the local calculus and the degree formula are proved independently has content. The one classical local
   calculus (Buium) has the wrong global degree (Wieferich sum).
6. Archimedean losses of size about (main term)^{1/2} are unavoidable on both sides (Section 2; KS package Thm 6).
7. The Stepanov route must bound every twisted Chebotarev class; untwisted bounds cannot see Siegel zeros (twist
   package, Thms A, B).
8. A Stepanov proof through an exact trace formula proves a Hodge-index inequality (Obstructions K7).

None of these refutes the programme; together they say that every candidate tested (Habiro line, Borger torus, Tate
object, Buium gluing, Spec O_K alone) fails for a proved reason, and they specify the archimedean component as the
place where any working definition must be new.

References. Littlewood, Sur la distribution des nombres premiers (C. R. 1914); von Koch (1901); Bombieri, Counting
points on curves over finite fields (Sém. Bourbaki 1973); Stewart–Tijdeman (1986); Serre (1972, 1981); Katz–Mazur
(1985); Buium (2005); the six packages listed above.
