# Twist universality and the local–global gap

Status: informal, not independently audited. Full proofs are in `Proof.md`. The inputs are Bhargava–Burungale (ℤ is Diophantine in ℚ, arXiv 2611.16130), Poonen's Theorem 1.3 (arXiv 0712.1782, as quoted in the companion package MurphysLawForTheTopologyOfRationalPoints) and functorial resolution of singularities in characteristic 0 (cited by name). The affine version of Theorem 1 needs only the first input.

## The question

Every known proof that rational points on one fixed family are undecidable uses a family whose fibres vary in moduli. Is the variation needed? Equivalently: can any invariant of the geometric fibre X ⊗ ℚ̄ (Hodge numbers, the motive, the Néron–Severi group, the étale fundamental group, the class in K₀(Var_ℚ̄)) see the difference between yes- and no-instances of a universal problem?

## Main theorems

**Theorem 1 (twist universality; proved modulo Poonen's Theorem 1.3 and functorial resolution).** For every c.e. set W ⊆ ℕ there are a smooth projective variety X over ℚ and an involution σ of X, both computable from an index of W, with the following property. For a squarefree integer d let X^(d) be the quadratic twist of X by σ along ℚ(√d)/ℚ. Then

  X^(d)(ℚ) ≠ ∅ ⟺ d = p_n for some n ∈ W   (p_n the n-th prime).

All the X^(d) are isomorphic over ℚ(√d), hence over ℚ̄. With W the halting set, **deciding which quadratic twists of one fixed smooth projective variety have a rational point is undecidable.**

**Corollary 2 (geometric blindness).** Every invariant of X^(d) ⊗ ℚ̄ is constant in d. Every invariant of the Galois representations H^i_et(X^(d) ⊗ ℚ̄, ℚ_ℓ) is the twist of a fixed one by the quadratic character of d, hence computable from d. So no geometric invariant, and no reduction that factors through base change to ℚ̄, transports undecidability of rational points. Universality survives inside one ℚ̄-isomorphism class.

**Theorem 3 (the local part is decidable).** For the X of Theorem 1, and in fact for every smooth projective X over ℚ with an involution, the set Loc(X) = {d squarefree : X^(d)(ℚ_v) ≠ ∅ for every place v} is decidable.

**Theorem 4 (the universal content is a Tate–Shafarevich set).** Put Glob(X) = {d : X^(d)(ℚ) ≠ ∅} ⊆ Loc(X) and Ш(X) = Loc(X) ∖ Glob(X). If W is not decidable, then Ш(X) is Π⁰₁, not c.e., and infinite.

**Theorem 5 (where twist problems are rigid).** For twists of an abelian variety A by [−1], "A^(d)(ℚ) is infinite" is Σ⁰₁, and decidable for every d at which some ℓ-primary part of Ш(A^(d)) is finite (ℓ-descent then computes the rank). For twists of a torsor under a connected linear group the problem is decidable (classical Hasse principle and finiteness theorems, cited by name). So the dividing line is the group structure of the twisted object, not its moduli: on group-like objects the twist problem is rigid (modulo Ш), and on general varieties it is universal.

## Earlier local laws recovered

| Earlier result | How it sits here |
|---|---|
| Fixed-object universality, Murphy's law for decision problems (FixedObjectUniversalityForDecisionProblems; MurphysLawForGeometricDecisionProblems, Theorem 3) | strengthened: the fixed object can be one ℚ̄-isomorphism class, with only the Galois twist varying |
| Galois twist no-go, ℙ¹ versus a conic (HurwitzSpacesAndTheFidelityOfTheInverseGaloisBridge) | the same phenomenon at its universal extreme: geometric bridges are blind to twists, and here twists carry every c.e. set |
| Genus-one torsors give square-zero classes; Ш(E) embeds in the local–global kernel of K₀ (GenusOneTorsorsGiveSquareZeroClassesInTheGrothendieckRing, Theorem D) | Theorem 4 is the non-group analogue: the local–global kernel of the twist problem of one X is Π⁰₁ and not c.e. |
| Hasse principle for genus one over ℂ(t) iff χ ≤ 1 (UnconditionalGenusOneDecidabilityOverCt) | Theorem 5, rigid side: torsor problems are controlled by Ш |
| Mazur counterexamples are fibred and non-unirational (WhereMazurConjectureSurvives) | Theorem 1 shows that the arithmetic complexity need not show up in the geometry of the fibres at all |

## Consequences

| Consequence | Field | Status |
|---|---|---|
| The twist problem ("which quadratic twists have a point") is undecidable for one fixed smooth projective X over ℚ, while the corresponding problem for an elliptic curve (positive rank of twists, the congruent number problem for y² = x³ − x) is decidable wherever Ш is finite | arithmetic geometry | proved / proved modulo finiteness of Ш |
| No effective descent: there is a ℤ/2-torsor T → U over an open U of a fixed smooth projective variety Y with Y(ℚ) ⊆ U(ℚ), such that the image of the descent map U(ℚ) → H¹(ℚ, ℤ/2) = ℚ^×/ℚ^×2 is a prescribed c.e. set of primes. Immediate from the construction, recorded because it says descent by a fixed torsor cannot be made effective in general | descent theory | proved (immediate) |
| Ш-sets of twist families are Π⁰₁-complete in the sense of not being c.e.; for abelian varieties they are conjecturally decidable | local–global principles | proved |
| Every geometric invariant is constant on a universal family | Hodge theory, motives, K₀(Var_ℚ̄) | proved |
| The same over every totally real number field | number theory | proved modulo Bhargava–Burungale arXiv 2612.08971 and Poonen's theorem over number fields |

## Prior art and novelty

Twists and Selmer ranks of elliptic curves are the engine of conditional undecidability over rings of integers (Mazur–Rubin, Inventiones 2010) and of the unconditional result of Koymans–Pagano (arXiv 2412.01768). There the twisted object is an elliptic curve and the twist family is used to *define* ℤ. Here the direction is the opposite: the twist family is the *instance space*, and the point is that a universal instance space can be geometrically constant. A light web search found no statement of Theorem 1 or Theorem 4. The constructions are short once Bhargava–Burungale and Poonen's Theorem 1.3 are available, and experts may regard Theorem 1 as folklore.

## Open questions

1. Can X be taken geometrically integral (Poonen's Y is not asserted integral)?
2. Is there one fixed X for which Glob(X) is Σ⁰₁-complete and X is a surface? Of which Kodaira dimension?
3. K₀: for ℚ̄-isomorphic X, Y over ℚ, is [X] = [Y] in K₀(Var_ℚ) decidable? Theorem 1 gives no reduction, because [X^(d)] = [X^(1)] implies X^(d)(ℚ) ≠ ∅ (Larsen–Lunts and Lang–Nishimura) but not conversely.
4. Twists by finite groups G with no ℤ/2 quotient, and twists of curves of genus ≥ 2 (where Glob is expected to be decidable, but no proof is known).

## Credits

M. Bhargava, A. Burungale (arXiv 2611.16130, 2612.08971); B. Poonen (arXiv 0712.1782, Theorem 1.3); Davis–Putnam–Robinson–Matiyasevich; E. Bierstone, P. Milman, O. Villamayor, J. Włodarczyk, J. Kollár (functorial resolution); S. Lang, A. Weil (Lang–Weil estimates); N. Chebotarev; J. Ax, S. Kochen, Yu. Ershov (decidability over ℚ_p); B. Mazur, K. Rubin; P. Koymans, C. Pagano (arXiv 2412.01768); M. Kneser, G. Harder, V. Chernousov, J.-J. Sansuc (linear groups). Companion packages MurphysLawForTheTopologyOfRationalPoints, MurphysLawForGeometricDecisionProblems, GenusOneTorsorsGiveSquareZeroClassesInTheGrothendieckRing, HurwitzSpacesAndTheFidelityOfTheInverseGaloisBridge, UnconditionalGenusOneDecidabilityOverCt. Results obtained with AI assistance.
