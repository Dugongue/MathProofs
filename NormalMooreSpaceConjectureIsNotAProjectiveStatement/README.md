# The Normal Moore Space Conjecture is not a projective statement: a CH-sensitivity barrier, and what analytic encodings can reach

**Status: informal, not independently audited.** Written proofs in [Proof.md](Proof.md). No Lean, no computation.

## Summary

The pasted problem list treats the Normal Moore Space Conjecture (NMSC: every normal Moore space is metrizable) as a candidate for Σ¹₁ compilation, and mixes it with "projective partition problems". Both premises are wrong.

- NMSC is a statement about **all** topological spaces. It is ZFC-independent, relative to large cardinals: the Continuum Hypothesis refutes it (Fleissner), and the Product Measure Extension Axiom implies it (Nyikos).
- Its separable version (SNMSC) is independent relative to ZFC alone. It is equivalent to "there is no uncountable Q-set" (Bing, Heath).

We prove a general barrier and apply it to both.

**Theorem A (CH-sensitivity barrier).** Suppose ZFC + CH proves φ. If φ is ZFC-provably equivalent to a statement of the form "L(ℝ) ⊨ θ", for instance any projective sentence or any sentence of second-order arithmetic, then ZFC proves φ.

The proof is a σ-closed collapse of the continuum. It forces CH and adds no reals, so L(ℝ) does not change.

**Corollary B.** Exactly one of the following holds: (i) ZFC refutes NMSC; (ii) NMSC is not ZFC-equivalent to any statement about L(ℝ). Since Con(ZFC + PMEA) follows from the consistency of a strongly compact cardinal, (ii) holds under that hypothesis.

**Corollary C (unconditional).** If ZFC is consistent, SNMSC is not ZFC-equivalent to any statement about L(ℝ), and in particular to no projective sentence.

Every system produced by the Σ¹₁ compiler, whose solvability is a Σ¹₁ statement with a definable real parameter, is in particular a statement about L(ℝ). So **no compiled system is equivalent to NMSC or to SNMSC**. This is a theorem, not a heuristic. The compiler cannot even reach forcing-sensitive *projective* statements: by Mostowski and Shoenfield, a compiled statement with a recursive parameter has the same truth value in L and in all forcing extensions.

For "projective partition problems", read as Ramsey or perfect-set partition properties of projective colourings, we give the exact placement. The Σ¹₁ case is a ZFC theorem (Silver). The first independent level is Δ¹₂ (it fails in L, and holds under large cardinals). The quantifier count shows why this does not contradict Shoenfield: the statements involved are at least Π¹₄.

## Results

| # | Statement | Status |
|---|---|---|
| A | If ZFC + CH ⊢ φ and ZFC ⊢ φ ↔ (L(ℝ) ⊨ θ), then ZFC ⊢ φ. The same holds with ¬φ in place of φ | PROVED |
| B | NMSC is ZFC-equivalent to an L(ℝ)-statement iff ZFC ⊢ ¬NMSC. Under Con(ZFC + PMEA) it is equivalent to none | PROVED from Fleissner (CH ⇒ ¬NMSC) and Nyikos (PMEA ⇒ NMSC), both cited, not re-opened |
| C | SNMSC is not ZFC-equivalent to any L(ℝ)-statement, assuming only Con(ZFC) | PROVED from Heath, Bing and Martin–Solovay (cited) |
| C1 | An uncountable Q-set forces 2^ℵ₀ = 2^ℵ₁. Hence CH ⇒ no Q-set ⇒ SNMSC (with Heath) | PROVED (C1 itself, short) |
| D | SNMSC ⇔ "no uncountable Q-set" is a Π²₂ sentence of third-order arithmetic (∀ set of reals ∃ subset ∀ code). NMSC itself is a Π₂ statement of set theory over all cardinalities, not bounded by any level of third-order arithmetic in an obvious way | PROVED (placement) |
| E | A compiled solvability statement with a recursive parameter is Σ¹₁, hence absolute between L, V and all forcing extensions (Mostowski). No forcing-sensitive statement (CH, NMSC, SNMSC, "all Δ¹₂ sets are Ramsey") is ZFC-equivalent to one. Independence of a compiled statement can only be of the incompleteness kind | PROVED |
| F | Ramsey placement: "every Σ¹_n set is Ramsey" has form Π¹_{n+3}. n=1 is a ZFC theorem (Silver); "every Δ¹₂ set is Ramsey" fails in L and holds under a proper class of Woodin cardinals | PROVED (placement); cited classical results |
| G | Pasted-list corrections: NMSC is not projective (Thms A–C); "V=L ⇒ ¬NMSC" is right but follows already from CH (Fleissner); "PMEA ⇒ NMSC" is right (Nyikos); Shoenfield forbids *forcing*-independence of Σ¹₂/Π¹₂ sentences but not Gödel-type independence, which can occur already at Π⁰₁ | CORRECTION |

## What the Σ¹₁ method did and did not give

*Step 1.* NMSC has no infinite-witness prenex form over ℕ^ℕ. Its quantifiers range over arbitrary sets: every space, every pair of closed sets, every metric. Theorem A shows this is not a matter of presentation: no ZFC-equivalent statement about L(ℝ) exists.

*Step 2.* Not applicable to NMSC. For projective partition properties, a compiled system can express "this Borel/analytic colouring has a homogeneous set from a given Σ¹₁ family", but these instances are already ZFC theorems.

*Step 3.* The geometric invariants of compiled systems are absolute (Result E). They can see nothing that forcing changes, and the content of NMSC is exactly what forcing changes.

*Attack on the problem itself.* NMSC is settled modulo set theory: it is independent. The live questions are its exact consistency strength (between a measurable and a strongly compact cardinal, to our knowledge open) and fine variants. Theorem A gives a uniform tool: every CH-decided topological statement whose negation is consistent escapes all of second-order arithmetic. This covers SNMSC and NMSC.

## Prior art

Jones 1937 (separable normal Moore spaces under 2^ℵ₀ < 2^ℵ₁); Bing 1951 (Q-set ⇒ separable normal nonmetrizable Moore space); Heath 1964 (the converse); Silver and Tall (consistency of non-metrizable separable normal Moore spaces); Martin–Solovay 1970 (MA_ℵ₁ ⇒ every set of reals of size ℵ₁ is a Q-set); Nyikos 1980 (PMEA ⇒ NMSC; PMEA from a strongly compact cardinal, Kunen); Fleissner 1982 (CH ⇒ there is a normal nonmetrizable Moore space; NMSC has large-cardinal strength); Shoenfield, Mostowski (absoluteness); Silver 1970 (analytic sets are Ramsey); Galvin–Prikry (Borel sets are Ramsey); Feng–Magidor–Woodin (universally Baire sets). These classical sources were not re-opened for this note: we cite statements, not theorem numbers. Our earlier `SetTheoreticIndependenceVersusTheDecidabilityHierarchy` places CH-type independence above the Shoenfield ceiling; Theorem A sharpens it to "beyond all of L(ℝ)" for CH-decided statements.

## Open questions

- Exact consistency strength of NMSC.
- Is there a natural topological statement that is CH-sensitive *and* projective? Theorem A says it would have to be one that CH does not decide.
- For the Ramsey hierarchy: the exact large-cardinal threshold for "every Σ¹₂ set is Ramsey" in terms of transcendence over L[a] is classical (Judah–Shelah style characterisations). It is not reproduced here.

## Credits

Mathematics as cited. Theorem A, its corollaries as stated and the placements are ours, though the argument is in the folklore style of forcing proofs. Informal, not independently audited.
