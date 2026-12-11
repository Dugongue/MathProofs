# The linear-shadow law for geometric decision problems

Status: informal, not independently audited. Proofs are in `Proof.md`. The law has a proved part (erasure, localisation, transport, the torsor criterion in K₀, conditional decidability of jump loci), a schema (the rigid side) and a conjecture (the rigid side for all linearisable problems). Each item is labelled.

## The question

Many results in this collection say that some geometric or arithmetic existence problem is decidable, and many others say that a fixed object realises every c.e. set. Which invariants does a reduction between geometry, arithmetic and logic preserve, and when is a problem Murphy-universal rather than rigid? This package proposes one answer. It is tested against the known examples, including one (Kim–Roush) that forces a correction of the first candidate.

## First candidate, and why it fails

"Properties of X ⊗ ℚ̄ are rigid; properties of X over ℚ are universal." This fails in both directions.
- Over ℂ(t₁, t₂), existence of sections of families over a surface base is a property of the family over ℚ̄, and Hilbert's tenth problem there is undecidable (Kim–Roush, cited by name).
- Positive rank of quadratic twists of an elliptic curve is an arithmetic property, and it is decidable wherever Ш is finite.

Base change is therefore not the dividing line. The next statement replaces it.

## The law

Call a **linear shadow** of an existence problem a computable map w ↦ cl(w) from witnesses to a finitely generated abelian group or a finite-dimensional ℚ-vector space M(X), together with
1. an existence criterion that reads the subgroup Λ(X) = ⟨cl(witnesses)⟩ (for example "gcd of D·F over NS equals 1", "the class is 0 in H¹", "the rank is positive"), and
2. upper certificates for Λ(X): a computable sequence of upper bounds that converges under a named finiteness hypothesis. Examples are Tate classes for NS, Selmer groups for Mordell–Weil, and Hodge or Tate classes for cycles.

**(L1) Rigid side (schema, with proved instances).** A problem with a linear shadow is decidable modulo the finiteness hypothesis attached to its upper certificates. Unconditionally, its answer function changes its mind at most rank M(X) times. Instances:
- Néron–Severi and Picard numbers: Tate (Poonen–Testa–van Luijk, Theorem 8.15).
- Rank of twists of abelian varieties: finiteness of an ℓ-primary part of Ш.
- Torsors under connected linear groups: unconditional, classical.
- Codimension-p Hodge classes: Tate, with hom = num and HC.
- Rational points on torsors under abelian varieties, and equality of their classes with the class of the group in K₀(Var_k) (Theorem C).

**(L2) Universal side (proved).** If the witnesses are points over a field with a Diophantine copy of ℤ (ℚ, totally real fields) on varieties with no group structure, then one fixed object realises every c.e. set. The universality can be packed into one ℚ̄-isomorphism class (Theorem A, from TwistUniversalityAndTheLocalGlobalGap). There the Galois-cohomological shadow (the twist class in H¹(ℚ, Aut)) is known exactly and is useless: every linear shadow is constant or computable on the family.

**(L3) Localisation (proved).** On such a twist family, everywhere-local solubility is decidable, and the universal content is a Tate–Shafarevich set of twists that is Π⁰₁, infinite and not c.e.

**(L4) Transport (proved, formal).** A reduction that factors through base change to ℚ̄, or through any linear shadow with decidable values, transports no universality. A reduction transports universality only if it preserves the existence of non-linearisable witnesses, that is, only if it has fidelity at least −1 on the witnesses themselves, in the sense of the fidelity hierarchy.

**(L5) Conjecture (rigidity).** Every problem with a linear shadow whose upper certificates come from cohomology of varieties over a finitely generated field is decidable. Under Tate and standard conjecture D this holds for all cycle-rank problems (Theorem B). Under finiteness of Ш it holds for Mordell–Weil and torsor problems.

## Recovery table

| Earlier local law (package) | Recovered as |
|---|---|
| Murphy's law, level table and tame witness domains (MurphysLawForGeometricDecisionProblems) | L2 for the universal rows. Tame domains (ℂ, ℝ, ℚ_p) are the degenerate case with no infinite discrete witnesses |
| Murphy's law for the topology of rational points (Σ⁰₃ / Σ¹₁ on one fixed variety) | L2 with topological test sets; the twist form adds that the variety can be fixed up to ℚ̄-isomorphism |
| Hodge class recognition: membership decidable, dimension ≡ TOR2 (HodgeClassRecognitionLaw) | L1 for cycles. Membership is the existence criterion; the dimension needs the upper certificate, which is exactly the finiteness hypothesis |
| Hodge sandwich: bounded-witness loci Zariski closed; generic HC is Σ⁰₁ (HodgeSandwichAndUniformWitnessReductions) | L1: the lower half of the shadow is a countable union of ℚ̄-closed loci |
| Curve layer of H10(ℂ(t)) ≡ RHO; Hasse principle iff χ ≤ 1 (HilbertTenthForCurvesOverCtAndPicardNumbers, UnconditionalGenusOneDecidabilityOverCt) | L1: genus one over ℂ(t) linearises through NS (Shioda–Tate), so it is rigid modulo Tate |
| ρ of all varieties ≤ TOR2 (PicardNumbersFromTorsorPointsOverCt) | L1 between two linear shadows (NS and 2-Selmer) |
| Mazur's conjecture holds for groups, homogeneous spaces, orbits of linear groups and Brauer–Manin varieties, and fails for fibred non-unirational varieties (WhereMazurConjectureSurvives, MazurConjectureFailsForSmoothProjectiveVarieties) | L1 versus L2: the positive classes are exactly those with group-like structure |
| BSD is Π⁰₁ (TheBirchSwinnertonDyerConjectureIsPiOne) | L1 shape: Mordell–Weil plus Selmer certificates |
| Ш(E) embeds in the local–global kernel of K₀ (GenusOneTorsorsGiveSquareZeroClassesInTheGrothendieckRing) | L1 + Theorem C: K₀ equality on torsors is the torsor point problem |
| Desargues Δ = 3 wall: realisability ≡ Th_∃(K) (DesarguesForcingAndTheConcurrenceWallAtThree) | L2 when K = ℚ; decidable for K = ℝ, ℂ (tame) |
| Mnëv–Vakil Murphy's law (every singularity type on moduli spaces) | **Not** L2. Realisation universality over ℚ̄ is compatible with decidability; decision universality needs an arithmetic witness field. The law separates the two notions |
| Supersymmetric brane spectra decidable (SupersymmetricBraneSpectraAreDecidable) | integral witnesses confined by a positivity bound: a finite search, outside both L1 and L2 (adelic compactness) |
| Fidelity hierarchy: Galois twist no-go, "the remaining difficulty is genuine rational points" (FidelityHierarchyOfReductionsIndex) | L4. The residual difficulty named there is exactly the non-linearisable part |
| Ghost hierarchy: realisation rank is a renaming (GhostFramesFoundations) | not recovered; consistent with L4 (frames that factor through linear data transport nothing universal) |

## Consequences

| | Statement | Field | Status |
|---|---|---|---|
| A | Quadratic twists of one fixed smooth projective variety over ℚ realise every c.e. set; every invariant of X ⊗ ℚ̄ is constant on the family | arithmetic geometry, Hodge theory, motives | proved modulo Poonen's Theorem 1.3 and functorial resolution (companion package) |
| B | For a smooth projective family over a number field, the Noether–Lefschetz jump set {t : ρ(X_t) > ρ_gen} restricted to t ∈ B(ℚ̄) is c.e. and decidable under the Tate conjecture for divisors. The same holds for jumps of dim Hdg^p under Tate T^p, hom = num and HC_p. This answers, conditionally, open question 3 of MurphysLawForGeometricDecisionProblems: rational points of a Noether–Lefschetz locus of a fixed family cannot be undecidable unless Tate fails | Hodge loci | proved modulo Tate (PTvL Theorem 8.15 opened) |
| C | For an abelian variety A over a field k of characteristic 0 and an A-torsor P: [P] = [A] in K₀(Var_k) ⟺ P(k) ≠ ∅. Hence a decision procedure for equality in K₀(Var_ℚ) would decide rational points on all genus-one curves over ℚ | Grothendieck ring of varieties | proved (Larsen–Lunts, Lang–Nishimura, cited by name). The genus-one analogue of Kollár's criterion for conics |
| D | Twist problems split by group structure: universal for general X, rigid modulo Ш for abelian varieties (the congruent-number type) and classical for linear groups | descent, local–global principles | proved / modulo Ш |
| E | KZ does not obviously give dimensions of Hodge spaces. It makes the relation space of a finite tuple of periods a decidable subspace of ℚ^N, but decidable subspaces need not have computable dimension. A first attempt in this run used KZ to make ρ and TOR2 decidable, and it fails at exactly this step | periods | proved (negative) |

**Not-a-renaming test.** Consequences A, B, C and D are stated in none of the source packages. A refutes the natural expectation that universal families must vary in moduli. C turns the K₀-equality question into a torsor question, which by L5 is expected to be decidable. B settles an open question of the Murphy package conditionally. The law passes the test, although its rigid side (L1, L5) is a schema with conditional instances rather than a theorem.

## Prior art

- B. Poonen, D. Testa, R. van Luijk (arXiv 1210.3720; abstract, Corollary 8.14, Theorem 8.15, Proposition 7.13 and Remark 7.12 opened): computability of NS and Num^p under Tate.
- C. Simpson (2008, cited via PTvL): HC implies decidability of algebraicity of a class.
- J. Kollár ("Conics in the Grothendieck ring"): [C] = [ℙ¹] iff C has a point, the genus-zero case of C.
- M. Larsen, V. Lunts (stable birational classes); S. Lang, H. Nishimura (Lang–Nishimura lemma).
- K. H. Kim, F. Roush: H10 over ℂ(t₁, t₂) is undecidable (cited by name, not opened).
- N. Mnëv, R. Vakil (Murphy's law in the sense of moduli spaces).
- B. Mazur, K. Rubin (twists and Selmer ranks); P. Koymans, C. Pagano (arXiv 2412.01768).
- M. Bhargava, A. Burungale (arXiv 2611.16130, 2612.08971); B. Poonen (arXiv 0712.1782).
- That "group-like objects are decidable modulo Ш/Tate, general varieties are universal" is folklore among experts in the form of examples. We found no statement of it as a law with the twist-erasure and transport parts.

## Open questions

1. Prove L5 for one non-classical shadow without a finiteness conjecture, for example ρ of all surfaces of a fixed geometric genus.
2. Is equality in K₀(Var_ℚ) decidable? Consequence C shows it is at least as hard as genus-one points. Is it reducible to a linear-shadow problem at all?
3. Kim–Roush says sections over a two-dimensional base are universal. Over ℂ(t), the genus-one layer is rigid modulo Tate. Is there a non-linearisable layer of H10(ℂ(t)) (fibres of dimension ≥ 2, not group-like) that is universal?
4. Can the universal family of Consequence A be a family of surfaces, and of which Kodaira dimension?
5. A Π⁰₁ upper certificate for dim Hdg^p from periods alone (KZ plus a height bound on period relations) would settle E positively.

## Credits

Source packages of this collection listed in the recovery table, and companion package TwistUniversalityAndTheLocalGlobalGap. Cited authors as above. Results obtained with AI assistance.
