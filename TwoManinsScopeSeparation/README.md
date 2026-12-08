# Two conjectures named for Manin: the counting counterexamples do not touch the solvability reformulation

**Status: written proof, not independently audited.**

Three recent papers produce counterexamples and refinements to *Manin's conjecture
on rational points of bounded height* (the Franke–Manin–Tschinkel / Batyrev–Manin /
Peyre height-counting conjecture):

* **2611.31562**, "On the leading constant in Manin's conjecture" (disproves a
  conjecture of Batyrev and Tschinkel on the leading constant; the transcendental
  Brauer group enters the Manin–Peyre leading constant);
* **2611.08890**, "A counterexample to Manin's Conjecture for almost Fano varieties"
  (a smooth rational — hence rationally connected — threefold with big anticanonical
  divisor failing the *thin-set* version of Manin's conjecture);
* **2610.23024**, "The geometric exceptional set for Fano threefolds" (a description
  of which accumulating subvarieties must be removed before counting).

Our project's *Manin master theorem* (the arithmetic-solvability reformulation,
projective-scheme solvability ⟺ HTP over all number fields) and our formalized
**Manin's Conjecture 7.2** (the Q-BLIN bilinear-*solvability* statement of [Man23])
are statements about the **existence / Diophantine** content of rational points, not
about the **height-counting function**. These are two logically different conjectures
that happen to carry Manin's name.

This note separates the two, proves that none of the three counterexamples bears on
the solvability reformulation, and records the honest negative that none of the
counterexample varieties yields a new Diophantine encoding for our project.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | The solvability reformulation (master theorem) and Manin 7.2 quantify only over the existence predicate `X(k) ≠ ∅` / its HTP content; the counting function `N_{U,H}(B)`, Peyre's constant, thin sets and the exceptional set never occur in them. Hence each of 2611.31562, 2611.08890, 2610.23024 is **logically independent** of them: it modifies exactly the objects the reformulation omits, and neither implies nor contradicts the reformulation. | PROVED |
| Cor 1 | Our formalized "Manin 7.2 unconditional" result is immune to all three counterexamples; its scope is unchanged. | PROVED |
| Thm 2 | **No new encoding.** None of the three counterexample varieties yields a new undecidability/Diophantine-encoding instance: the 2611.08890 variety is rationally connected over a number field, so its `k`-points are Zariski-dense and `X(k) ≠ ∅` is decidably *true*; the 2611.31562 and 2610.23024 corrections concern leading constants and accumulating subvarieties of Fano varieties whose relevant members have dense points. Encoding power in our project comes from general-type / positive-genus input, which these Fano / almost-Fano counterexamples do not provide. | PROVED (negative) |
| Rem 3 | The transcendental Brauer group's *new* role is in the counting leading constant; for the *existence* question our HTP/Brauer–Manin reformulation already carries the full `Br(X)`, algebraic and transcendental, so nothing new arises there. | REMARK |

## Known versus new

* KNOWN / cited: the three counting counterexamples (2611.31562, 2611.08890,
  2610.23024) exactly as stated by their authors; the Manin–Peyre counting conjecture
  and Peyre's constant; that a rationally connected variety with a rational point over
  a number field has Zariski-dense rational points.
* NEW (this note): the explicit scope separation (Thm 1 / Cor 1) and the honest
  negative that these counterexamples give no new encoding (Thm 2), with the
  transcendental-Brauer remark (Rem 3).

No step depends on any hexagon (AI-produced) result; the three inputs are
refereed-track arXiv papers used only for the statements they prove.

## Open questions

* Does *any* counting-side refinement (e.g. a Brauer–Manin correction to the leading
  constant) ever carry decidability content for the existence problem? Rem 3 says the
  object is already present on the existence side; a genuine new obstruction would
  have to come from a variety without dense points.
* Is there a Fano / almost-Fano family whose *exceptional set* is itself an undecidable
  geometric invariant? (Separate from point existence; not addressed here.)

## Credits

* "On the leading constant in Manin's conjecture", arXiv:2611.31562.
* "A counterexample to Manin's Conjecture for almost Fano varieties", arXiv:2611.08890.
* "The geometric exceptional set for Fano threefolds", arXiv:2610.23024.
* [Man23] = Manin's Conjecture 7.2 (the Q-BLIN bilinear-solvability statement), as
  used in our solvability reformulation.

Full argument in [Proof.md](Proof.md).
