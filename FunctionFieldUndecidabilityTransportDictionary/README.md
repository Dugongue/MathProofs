# The transport dictionary F_q(t) ↔ Q for Hilbert's tenth problem

Status: dictionary and reductions unconditional; statements marked (AS) are conditional on the named property list
of a hypothetical F₁-curve structure on Spec Z; statements marked (abc_K) are conditional on the announced abc
inequality over number fields; informal, not independently audited.

**Hypothesis (AS).** "An F₁-curve (absolute-shtuka) structure on Spec O_K with properties X", where X is a subset
of the properties AS-F, AS-P, AS-∞, AS-D, AS-W, AS-KS, AS-Def listed in §2. A geometry of this kind, with an
announced proof of the extended Riemann hypothesis, was announced by L. Alpöge and coauthor (December 2026,
statements only, no proof released). No result below treats it as proved.

**Theorem used as known.** Z is existentially definable in Q and in every totally real number field
(arXiv 2612.08971). With MRDP this makes H10(Q) undecidable.

## Results

| # | statement | status |
|---|---|---|
| D | Tool-by-tool dictionary between the function-field undecidability proofs and Spec Z, with the (AS) property each tool needs and whether it exists unconditionally over Q (§2) | dictionary; known facts cited |
| A1 | Of the tools used over F_q(t), the valuation, constant, order, local-global and elliptic-curve tools all exist over number fields unconditionally. The Frobenius, Artin–Schreier, Cartier and integer-order-at-∞ tools exist over no number field | PROVED from known results and AdamsFrobeniusDescentAndTheArchimedeanGap |
| A2 | One-relation reduction: for any number field K and finite prime 𝔭, H10(K) is undecidable as soon as the single relation D_m(𝔭) = {(x, y) : v_𝔭(y) = m^s v_𝔭(x) for some s ≥ 0} is existentially definable in K (m a prime covered by Pheidas's theorem). Unconditional fallback: the same holds with the relation v_𝔭(z) = v_𝔭(x) v_𝔭(y) | PROVED (fallback); PROVED modulo the recalled form of Pheidas's theorem (main form) |
| A3 | H10(Q) is not AS-conditional: it is a theorem (arXiv 2612.08971 + MRDP). AS would give at most a second proof, and by A1 that proof cannot run inside Q | PROVED |
| A4 | Which conclusions follow from which AS properties (table in §4): H10(O_K) needs nothing (theorem); H10(K), K totally real, needs nothing (theorem); multiquadratic K follows from AS-KS via abc_K; general K needs exactly AS-Def (equivalently D_m definable); Q^ab is reached by none of the listed properties | reductions PROVED; implications through AS-KS conditional (AS-KS ⇒ abc_K as cited) |
| A5 | Q^ab sits in the F̄_q(t) column: Q^ab = Q ⊗ F_{1^∞} as F̄_q(t) = F_q(t) ⊗ F̄_q; Br(Q^ab) = 0 as Br(F̄_q(t)) = 0 (Tsen), so the norm-form and quaternion channels die in both; the Adams Frobenius acts on Q^ab only as Galois with finite orbits. H10 is open on both sides | facts KNOWN/PROVED; "transport cannot settle Q^ab" is a heuristic barrier |

Details and proofs: [Dictionary.md](Dictionary.md).

## The answer to "is H10(Q) undecidable AS-conditional?"

No, because it is already a theorem. The useful question is which number fields the function-field method could
reach, and A2 reduces that to one relation. The Frobenius channel of Pheidas's proof exists to produce the
exponent relation "v(y) = p^s v(x)". Over a number field K, valuations, orders, constants and the additive
structure of exponents are already existentially available. So the only missing input is the relation D_m(𝔭), and
H10(K) is undecidable as soon as D_m(𝔭) is existentially definable. Every geometric AS property can contribute to
H10(K) only by producing such a definition. The companion package shows that no Frobenius on K or on any subring of
K can produce it directly (AdamsFrobeniusDescentAndTheArchimedeanGap, requirement G3).

## Open questions

1. Is D_m(𝔭) existentially definable in Q(i), or in any number field that is not totally real, without first
   making Z existentially definable?
2. Does the relation v_𝔭(y) ∈ {m^s v_𝔭(x)} follow from a Diophantine description of an infinite cyclotomic or
   Kummer tower over K (a number-field substitute for p^s-th powers)?
3. Can the dictionary barrier for Q^ab (A5) be made a theorem: does every existential definition that transports
   from function fields to Q^ab also transport to F̄_q(t)?

## Credits

T. Pheidas, C. Videla, A. Shlapentokh, K. Eisenträger, J. Denef, K. H. Kim and F. W. Roush, L. Moret-Bailly
(function-field undecidability); J. Robinson, R. Rumely (valuation rings in number fields); B. Mazur and K. Rubin,
P. Koymans and C. Pagano, L. Alpöge, M. Bhargava, W. Ho and A. Shnidman (rings of integers); the authors of
arXiv 2612.08971; J. Borger, M. Kapranov and A. Smirnov, A. Connes and C. Consani (F₁); Tsen; Albert, Brauer,
Hasse and Noether. The dictionary organisation, the one-relation reduction and the Q^ab column are new here in
this form.
