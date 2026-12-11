# The universality ladder and the independence property

**Status:** informal, not independently audited. Full proofs in `Proof.md`. Theorems 1, 2, 4 and 5 are proved (elementary). Theorem 3 is proved modulo the named NIP-transfer theorem for henselian fields (Delon; Gurevich–Schmitt), cited by name and not opened. Theorem 6 is proved modulo the cited concurrence-wall reduction (DesarguesForcingAndTheConcurrenceWallAtThree, with its corrections). Nothing here uses computation.

## Question

The Manin / Hexagon programme produced many "universal iff …" laws (product read-out, interface degree, ignition, rank 3, point-degree 3, two keys, field interpretation). They are stated with three different meanings of *universal*, and several candidate unifications only work for one of them. Which meaning is intrinsic, which model-theoretic property does it force, and what does each candidate law have to be restricted to?

## The ladder

For a computable structure M (finite signature) define, for existential formulas:

- **(U1) Σ⁰₁-complete diagram.** The existential theory of M with parameters is Σ⁰₁-complete.
- **(U2) Fixed-instance universal.** There are one existential formula φ(x; y), an infinite existentially definable set A ⊆ Mᵏ with a computable bijection ν : ℕ → A, such that every c.e. set W ⊆ ℕ is cut out as ν(W) = A ∩ φ(M; b) for some parameter b. ("One fixed gadget realises every c.e. set.")
- **(U3) Geometrically universal (Murphy).** Realisation spaces of the problem class over a field K realise every affine K-variety, up to the usual stable equivalence (Mnëv / Vakil type).

## Theorems

| # | Statement | Status |
|---|---|---|
| 1 | **Creation needs IP.** If M is (U2) via φ, then φ shatters every finite subset of A. Hence no NIP structure is (U2): stable (modules, ACF, DCF₀, separably closed, free and torsion-free hyperbolic groups, open projective planes), bounded-degree relational structures, o-minimal, Presburger, ordered abelian groups, p-adically closed and henselian NIP fields. Even with first-order φ. | proved |
| 2 | **(U1) is not structural: the affine level carries every Turing degree.** For a set S of primes let G_S = ℤ[1/p : p ∈ S] with (+, 0, 1). Then Th_∃(G_S) ≡_T S. G_S is a module (stable, one-based, affine level). For S c.e. it is computable; taking S = {p_e : e ∈ K} gives a computable one-based structure with Σ⁰₁-complete existential theory and no (U2). | proved |
| 3 | **An NIP field with undecidable existential theory in one constant.** For S as above, the henselian field K_S = ℂ((t^{G_S})) (or its countable algebraic-over-ℚ̄ variant) is NIP and Th_∃(K_S, t) ≥_m S (x^p = t is solvable iff p ∈ S). So "field interpretation" cannot be the dividing line for (U1) either. | proved modulo Delon / Gurevich–Schmitt (NIP transfer), cited |
| 4 | **(U2) with a pairing is arithmetic.** If M has an existentially definable injective pairing π on A compatible with the Cantor pairing under ν, then M is (U2) iff M existentially interprets (ℕ, +, ×) on A with parameters. | proved |
| 5 | **Transmission.** Existential interpretations transport (U2) (and (U1)); interpretations into an NIP structure can never produce (U2). | proved |
| 6 | **Murphy is field-relative.** For every infinite field K, point–line realisability at point-degree ≥ 3 over K is (U2) iff K is (U2). Over ℝ, ℂ, ℚ_p it is (U3) (Mnëv/Vakil) but never (U2) (Theorem 1). So (U3) ⇏ (U2), and the concurrence wall transports exactly the coordinate field's own universality. | proved modulo the cited reduction |

Implications: (U2) ⇒ (U1) for computable M; (U2) ⇒ IP; (U1) ⇏ (U2) (Theorems 2, 3 and the bounded-degree algebra of ExistentialTransmissionTheorem 4.2); (U3) ⇏ (U2) (Theorem 6).

## The law in one sentence

**Universality that a structure creates (one fixed gadget realising every c.e. set) is an independence-property phenomenon, and with a definable pairing it is exactly existential interpretation of arithmetic; Σ⁰₁-completeness of the existential theory is not a property of the structure's geometry at all and occurs in one-based modules and NIP fields.**

## Recovery table (earlier local laws, read on the ladder)

| Earlier statement | What the ladder says |
|---|---|
| ExistentialTransmissionTheorem (1b04a44) 5.4: NIP structures never interpret arithmetic | Theorem 1 is the intrinsic form: no NIP structure is (U2), with no interpretation hypothesis. |
| ExistentialTransmissionTheorem 4.1/4.2 (bounded-degree unary algebra, Σ⁰₁-complete) | Instance of (U1) without (U2); Theorem 2 gives an algebraic (abelian group) instance at the affine level. |
| CreateTransmitImportChannelsOfUndecidability (0eeaddc) | create = (U2); import = (U1) without (U2); Theorem 1: an NIP structure can only import. |
| ExistentialTrichotomyForThresholdProblems (1161ce6), level A row "decision problem = linear algebra" | Precision: linear algebra *relative to the module's divisibility data*; that data can have any Turing degree (Theorem 2). The level is a (U2)-invariant, not a (U1)-invariant. |
| ExistentialTrichotomyForThresholdProblems, level M ("never all c.e. sets") | Consistent; Theorem 1 shows the NIP part of level M is automatic, but (ℤ, +, \|) (IP, Lipshitz-decidable) shows level M is strictly larger than NIP. |
| FixedObjectUniversality (4d86d3f), FixedSystemUniversalityInNilpotentGroups (d43982c), FixedSystemsInArithmeticGroupsAndMinimality (f01887f) | These are (U2) statements; Theorem 1 gives the IP of H₃(ℤ)-, SL₃(ℤ)- and nilpotent-group equations as a by-product (known otherwise through interpretation of arithmetic). |
| DesarguesForcingAndTheConcurrenceWallAtThree (9365f5c), MurphysLawAtPointDegreeThree (339d7a4) | Theorem 6: wall theorems are statements about (U3) plus transport of the field's (U2). |
| AlgebraicFieldsHilbertTenthSpectrum (dbed916): every Turing degree is deg H10 of an algebraic PAC field | Additive analogue, Theorem 2: every Turing degree is the degree of Th_∃ of a rank-one torsion-free abelian group with one constant. |
| SubringsOfQAndTheEnumerationDegrees (6cd986e) | Theorem 2 is the additive, one-based shadow: for the group G_S the degree is exactly that of S, with no Diophantine coding needed. |
| UnifiedProductReadoutLaw (396b718), RankLawForIntegralBilinearForms (3c0fe10), SharpThresholdLawIndex (b0348d1) | Their "universal" is (U2) (fixed instance), which is the version that survives; they must not be read as (U1) statements. |

## Consequences outside the programme

| Consequence | Field | Status |
|---|---|---|
| For every set S of primes there is a henselian NIP field of residue characteristic 0 whose existential theory with one named constant t computes S (Theorem 3): once a constant of non-discrete value is named, the divisibility data of the value group enters the existential theory, independently of the (decidable) residue field | valuation theory | proved modulo cited NIP transfer |
| No parametric family definable in an o-minimal expansion of ℝ (for example fixed-architecture networks with sigmoid or ReLU activations) can, on an infinite input set, realise every c.e. set by a choice of weights — not even every finite set | learning theory (via Theorem 1) | proved; essentially known through finite VC dimension (Karpinski–Macintyre, Laskowski) |
| Realisation problems over ℝ, ℂ, ℚ_p: Murphy universality never yields a fixed undecidable gadget | real / p-adic geometry | proved (Theorem 6) |

## Not-a-renaming test

Passed partly. Theorem 2 (affine level carries every degree; corrects the trichotomy's level-A row), Theorem 3 (NIP field example) and Theorem 6 (Murphy field-relativity as an iff) are not stated in any source package. Theorem 1 is folklore-level model theory (a family containing all finite subsets has infinite VC dimension); its value is that it sharpens 1b04a44 5.4 from "interpretation of arithmetic" to "fixed-instance universality". Theorem 4 is a reformulation. The ladder is therefore a *correct frame*, not a deep new law.

## Prior art

Shelah (independence property, NIP); Laskowski (NIP ⇔ finite VC dimension of each formula); Pillay–Steinhorn, Knight–Pillay–Steinhorn (o-minimal ⇒ NIP); Gurevich–Schmitt (ordered abelian groups NIP); Delon (henselian fields of residue characteristic 0 are NIP iff the residue field is); Sela (stability of free groups); Hyttinen–Paolini (open projective planes stable); Gaifman (locality); Baur–Monk (pp-elimination in modules); Lipshitz (existential theory of (ℤ, +, |)); Matiyasevich–Robinson–Davis–Putnam; Mnëv; Vakil; Karpinski–Macintyre; Anscombe–Fehm (existential theory of equicharacteristic henselian fields). All cited by name; no theorem numbers are claimed. Earlier packages credited above by name.

## Open questions

1. Does (U2) without a definable pairing imply existential interpretation of arithmetic with parameters? (Theorem 4 needs the pairing.)
2. Is there an *algebraic* structure (finitely many operations, finitely generated) that is (U2) but interprets no infinite finitely generated ring? (Conjecture 5 of ExistentialTrichotomyForThresholdProblems predicts no, for bilinear interfaces.)
3. Is every (U1) structure in a finitely presented variety (U2) after naming finitely many constants? Theorem 2 says no for varieties of modules over ℤ with constants; the question is open for finitely presented algebras.

## Credits

Earlier packages of the Manin / Hexagon programme cited by name above; the Hexagon papers of D. Ganz for the bilinear master theorem behind the (U2) instances.
