# The arithmetic surface Spec Z ×_{F₁} Spec Z and the Manin hierarchy

Status: §§1–3 unconditional (proved or reformulation, as marked); §4 conditional on the named properties of a
hypothetical F₁-curve structure (AS-KS, AS-W, AS-D, defined in FunctionFieldUndecidabilityTransportDictionary)
and, where stated, on the Mazur–Rubin hypothesis; informal, not independently audited.

Context. If Spec Z is a curve over the field with one element, then Spec Z ×_{F₁} Spec Z is the arithmetic surface
on which function-field arguments (Weil's proof of RH for curves, Kodaira–Spencer and Szpiro inequalities) should
run. Such a geometry was announced by L. Alpöge and coauthor (December 2026, statements only, no proof released).
This package asks what the existing Manin-hierarchy results (decidability and complexity of Diophantine and
bilinear systems) say about Diophantine geometry on that surface, with rational points read as sections.

## Results

| # | statement | status |
|---|---|---|
| 1 | The surface in the available models: collapses to Spec Z for Λ-rings (Borger) and generalized rings (Durov); in the multiplicative-monoid model the square is {0} ∪ ({±1}² × N^(P) × N^(P)), of infinite rank, not a surface; only the q-line Spec Z[q^{±1}] with Adams graphs is a genuine two-dimensional model | KNOWN (collapses) + PROVED (monoid square) |
| 2 | Sections of F₁-descended families: Z-points of a system defined over F₁ (binomial: monomial = monomial or = 0) are morphisms of monoids into (Z, ·); solvability is NP-complete over Z and in NP ∩ coNP over Q. Allowing one relation of blueprint length 3 gives all of H10 (Σ⁰₁-complete). The threshold is the first relation not defined over F₁ | PROVED (part (a) from MonoidSchemeShadowOfManinsTheorem; part (b) elementary) |
| 3 | The two-keys law and the concurrence-degree-3 spine in F₁ terms: undecidability ignites exactly when a relation not defined over F₁ (cancellative length 3) acts on an F₁-torus of rank ≥ 2. Neither key alone ignites; the idempotent (characteristic-one) length-3 relation does not ignite because it has no cancellation | reformulation of proved laws; no new theorem |
| 4a | (AS-KS) ⇒ effective abc over number fields ⇒ Z is existentially definable, so H10 is undecidable, in every multiquadratic number field | conditional on AS-KS; chain AS-KS ⇒ abc_K as cited |
| 4b | (AS-KS) + Mazur–Rubin over auxiliary fields ⇒ the same for every number field of prime degree | conditional |
| 4c | (AS-KS) ⇒ the Manin decidability and complexity map under effective abc (open part: genus-one layer and abc-inert surface cores; Mordell curves in NP, curve-type problems over Z decidable modulo a genus-one oracle) | conditional |
| 4d | (AS-W, AS-D) ⇒ ERH ⇒ Hilbert's Nullstellensatz over C is in AM (Koiran) | conditional; the Stepanov step is the open analytic heart |
| 4e | No AS property changes any row of the Manin map already proved undecidable (Σ⁰₁-complete rows, including every fixed non-zero bilinear form), and AS-KS gives nothing on the genus-one layer; the function-field analogue of that layer is the Tate conjecture for elliptic surfaces | 4e first half PROVED (soundness); second half heuristic dictionary reading |

## 1. The surface in the available models

- Λ-rings (Borger): Z is the initial Λ-ring, so the coproduct of Spec Z with itself over F₁ is Spec Z (KNOWN).
- Durov's generalized rings: Z ⊗_{F₁} Z = Z (KNOWN, Durov 2007).
- Monoid model (Deitmar): the multiplicative pointed monoid of Z is (Z, ·) ≅ {0} ∪ ({±1} × N^(P)), with N^(P) the free
  commutative monoid on the primes. The tensor product over F₁ of pointed monoids is the smash product, so
  (Z, ·) ∧ (Z, ·) ≅ {0} ∪ ({±1}² × N^(P) × N^(P)). PROVED: unique factorisation gives the first isomorphism; smash
  products of pointed monoids of the form {0} ∪ G are {0} ∪ (G × G'). Its spectrum has a prime ideal for every
  pair of subsets of primes, so the model is infinite-dimensional.
- Connes–Consani: the square of the arithmetic site (or scaling site) carries Frobenius correspondences Ψ(λ),
  λ ∈ Q_+^×, whose composition and intersection with the diagonal they study (KNOWN; cited, not used).
- q-line: Spec Z[q^{±1}] is a genuine arithmetic surface with diagonal Δ = {q = 1} ≅ Spec Z and Adams graphs.
  On it the curves C_n = {Φ_n(q) = 0} satisfy Δ · C_n = Λ(n) (identity in AbsoluteShtukaRequirementsAndCandidates),
  and the Adams Frobenius descends to Δ only as the identity (AdamsFrobeniusDescentAndTheArchimedeanGap,
  Theorem 3.1).

So any Diophantine statement "on the surface" is, with present technology, a statement on the q-line or a
statement conditional on an (AS) construction.

## 2. Sections of F₁-descended families

A system Σ of polynomial equations over Z is *defined over F₁* if each equation has the form m₁ = m₂ or m₁ = 0
with m₁, m₂ monomials with coefficient 1, i.e. Σ is the base change of a finitely presented pointed monoid M
(Deitmar). Its Z-points are the monoid morphisms M → (Z, ·), i.e. the sections over Spec Z of the base-changed
monoid scheme. Call the *blueprint length* of a system the largest number of monomials in one of its relations
(Lorscheid's blueprints: relations Σ aᵢ ≡ Σ bⱼ). F₁-defined systems have length ≤ 2.

**Theorem 2.** (a) For F₁-defined systems, solvability over Z is NP-complete, and over Q it is in NP ∩ coNP
(MonoidSchemeShadowOfManinsTheorem). (b) Systems of blueprint length ≤ 3 with coefficients ±1 already have
Σ⁰₁-complete solvability over Z.

*Proof of (b).* Every polynomial system over Z is equivalent, after introducing new unknowns, to a system of
relations x = 1, x + y = z and x y = z. These have lengths 2, 3 and 2. Undecidability follows from MRDP. ∎

Dictionary reading. "Defined over F₁" is the analogue of an isotrivial (constant) family over a function field. On
such families the absolute Kodaira–Spencer map of the (AS) structure must vanish (isotriviality clause of AS-KS).
Theorem 2 then says that the isotrivial part of Diophantine geometry over Spec Z is decidable, indeed in NP, and
that undecidability starts with the first non-isotrivial relation. The universal such relation is x + y = 1, the
equation of P¹ ∖ {0, 1, ∞}.

## 3. The two keys and the concurrence-degree-3 spine in F₁ terms

The laws of the Manin programme (LawsOfTheManinProgramme; LengthThreeClosingRelationLaw;
BilinearReadOutIgnitionLaw) say that creating undecidability needs two independent keys: a cancellative relation of
length 3, and a read-out of rank ≥ 2. The concurrence-degree-3 theorem says that hardness in point–line
realisability lives at points lying on at least three lines. A triple point is a linear relation of length 3 among
the three line vectors.

Reading (reformulation, no new theorem):
- Key 1 is exactly "a relation not defined over F₁" (Theorem 2: length 2 is F₁, length 3 is not).
- Key 2 is F₁-data, the rank of a split torus G_m^ρ over F₁. Alone it is harmless: F₁-defined systems on tori of
  every rank stay in NP (Theorem 2(a)).
- The tropical and idempotent correction in the length law (idempotent length 3 does not ignite) is the
  characteristic-one fact that there is no cancellation: in a semiring with 1 + 1 = 1 only 0 is additively
  invertible (AdamsFrobeniusDescentAndTheArchimedeanGap, Proposition 6.1).

So in F₁ language undecidability ignites exactly when a non-F₁, cancellative relation acts on an F₁-torus of rank at
least 2. Both keys are invisible from F₁ separately. Key 1 is not F₁ by definition, and key 2 is F₁ but harmless
alone.

## 4. Conditional consequences on the surface

Rational points as sections. A Z-point of a model 𝒳 → Spec Z is a section. In Vojta's dictionary its height is an
arithmetic intersection number with the section. AS-KS is a slope (arithmetic Bogomolov–Miyaoka–Yau) inequality for
sections of stable curve fibrations. By the known-implication chain recorded in
AbsoluteShtukaRequirementsAndCandidates (arithmetic BMY ⇒ Szpiro ⇒ abc, Parshin and Vojta), with explicit
constants, it yields effective abc over number fields (abc_K). That chain is cited there and not rechecked here.

- 4a. abc_K ⇒ Z existentially definable in every multiquadratic field (MultiquadraticFieldsHilbertTenthUnderAnnouncedAbc,
  using the theorem that Z is existentially definable in Q and in totally real fields, arXiv 2612.08971).
- 4b. abc_K + Mazur–Rubin over auxiliary fields ⇒ the same for fields of prime degree
  (PrimeDegreeFieldsAndTheReachOfRankStability).
- 4c. Effective abc gives the map in ManinProgrammeUnderABC: the open part is the genus-one layer (Sha) plus the
  abc-inert log-Calabi–Yau and dimension ≥ 2 cores. It also gives the complexity drops in
  EffectiveABCPutsHyperbolicThreeTermFamiliesInNP.
- 4d. AS-W with AS-D gives class-wise Stepanov upper bounds, hence ERH (K5 of ObstructionsAbsoluteFrobeniusDerivation).
  ERH gives Koiran's Hilbert Nullstellensatz in AM (RiemannHypothesesAndTheManinProjectIndex).
- 4e. (PROVED, soundness.) A true hypothesis cannot make an undecidable problem decidable. So every row of the Manin
  map already proved Σ⁰₁-complete is unchanged by any (AS) property. This includes Manin's Conjecture 7.2 rows:
  every fixed non-zero integral bilinear form. Existence of sections of those families is not decided by any
  computable intersection-theoretic criterion. (Heuristic.) The function-field analogue of the genus-one layer is
  finiteness of Sha for elliptic surfaces over F_q(t), which is equivalent to the Tate conjecture for the surface
  (Artin–Tate, Milne). AS-KS is a slope inequality and gives no Tate-type input. The dictionary therefore predicts
  that the genus-one layer needs the trace-formula property AS-W applied to E = H¹ of elliptic curves, i.e. an
  L-function (BSD-type) input, not a Kodaira–Spencer one.

## Open questions

1. Is there a two-dimensional model of Spec Z ×_{F₁} Spec Z, other than the q-line, on which binomial systems are
   exactly the systems with vanishing Kodaira–Spencer class?
2. Does Theorem 2 have a sharp function-field counterpart: are F_q(t)-points of systems with coefficients in F_q
   decidable, and in which complexity class?
3. Rank-1 cases (𝔹[Z], Clifford rank 1, small dot products) are the common open frontier of the laws. In F₁ terms
   they are "non-F₁ relation on a rank-1 F₁-torus". Does the q-line, a rank-1 F₁-torus, give a model in which they
   become decidable?

## Credits

J. Borger, N. Durov, A. Deitmar, O. Lorscheid, A. Connes and C. Consani (F₁-geometry); P. Vojta, A. N. Parshin,
L. Szpiro (Diophantine–Arakelov dictionary); M. Artin, J. Tate, J. S. Milne (Artin–Tate); B. Mazur and K. Rubin;
P. Koiran; the authors of arXiv 2612.08971. The trigger is the announcement by L. Alpöge and coauthor (December
2026; statements only). The Manin-programme results used are those in the cited packages of this repository.
