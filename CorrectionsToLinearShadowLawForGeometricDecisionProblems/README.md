# Corrections to the linear-shadow law, and an audit of two companion claims

**Status:** informal, not independently audited. This is an audit of three statements of an earlier synthesis that their authors marked as the most likely to be wrong. One correction is substantive. Two corrections are minor, and the two companion claims pass. Proofs are in `Proof.md`.

Audited packages:
- LinearShadowLawForGeometricDecisionProblems (b488373), whose rigid side is L1 and L5;
- TwistUniversalityAndTheLocalGlobalGap (1191b8a), Theorem 1, Step 5 (resolution);
- OneTermBilinearSystemsSeparateCountingFromDecision (4439f18), Corollary 5(e) (mod 120 on E₈).

## 1. Verdicts

| # | claim audited | verdict | what changes |
|---|---|---|---|
| C1 | L1: "unconditionally, its answer function changes its mind at most rank M(X) times" | **false as stated** for criteria that read the index of Λ(X), not only its rational span | Correct bound (Prop. 1): monotone criteria change at most once. Criteria that depend only on Λ ⊗ ℚ, or with Λ(X) saturated in a computable lattice (NS in H², by Lefschetz (1,1)), change at most rank M(X) times. In general the number of changes is not bounded by any function of rank M(X) (Example 2) |
| C2 | Theorem B(1): the jump set J = {t : ρ(t) > ρ_gen} is c.e. "uniformly" | c.e. holds; uniformity is **not proved** | J is c.e. for each fixed family. An index for J is computable from the family together with ρ_gen. Unconditionally ρ_gen is only lower semicomputable: apply PTvL to the generic fibre over the finitely generated field k(B). It is computable under T¹ for that generic fibre |
| C3 | L5 (rigidity conjecture for all linear-shadow problems) | **fails the not-a-renaming test** | For every listed instance, L5 follows from L1 and the named finiteness conjecture (Tate, finiteness of Ш, hom = num, HC). No instance is given where L5 predicts more. L5 is retired as a law and kept as a summary of those conjectures |
| V1 | Twist theorem, Step 5: functorial resolution commutes with the Galois twist and is an isomorphism over the regular locus | **passes** | The citation is upgraded to Kollár, arXiv math/0508332, Theorem 36 (opened), together with Poonen, arXiv 0712.1782, Theorem 1.3 (opened) |
| V2 | mod-120 congruence for E₈ box counts via unit icosians | **passes** | All that is needed is that the E₈ form, in the icosian model, is a ℤ-linear function of the reduced norm. Check: every shell count 240σ₃(n) of E₈ is ≡ 0 mod 120 |

## 2. The corrected rigid side

**Proposition 1 (mind changes, corrected).** Take a linear-shadow problem as in L1. Let Λ_k be the subgroup spanned by the first k enumerated witness classes, and a_k = criterion(Λ_k).
1. If the criterion is monotone (Λ ⊆ Λ′ and criterion(Λ) = yes imply criterion(Λ′) = yes), (a_k) changes at most once. This covers every pure existence criterion.
2. If the criterion depends only on Λ ⊗ ℚ, (a_k) changes at most rank M(X) times. The same holds if each Λ_k is replaced by its saturation Λ_k^sat = (Λ_k ⊗ ℚ) ∩ M(X), where M(X) is a lattice with Λ(X) saturated in it.
3. In general the number of changes is at most rank M(X) + log₂[Λ(X) : Λ_{k₀}], where k₀ is the first stage of full rank. No bound depending on rank M(X) alone exists (Example 2).

For Néron–Severi, NS(X)/tors is saturated in H²(X, ℤ)/tors, because it is the intersection with H^{1,1}. So for Picard-number and NS-lattice criteria the original bound holds. For Mordell–Weil lattices it holds only for rank criteria.

**Status of L5 after the audit.** "Rigid modulo the finiteness conjecture attached to the upper certificates" is what L1 proves. That is the content of the rigid side. L5 adds nothing testable beyond Tate, Ш-finiteness, hom = num and HC, so it is retired. The proved parts of the law (erasure, localisation, transport, the torsor criterion in K₀, conditional jump loci) are unaffected.

## 3. Recovery table (what each audited statement becomes)

| earlier statement (package) | after audit |
|---|---|
| L1 mind-change clause (LinearShadowLaw…) | Proposition 1: three cases. The original bound is correct for NS and for rank criteria |
| Theorem B(1) uniformity (LinearShadowLaw…) | non-uniform c.e.; uniform given ρ_gen |
| L5 (LinearShadowLaw…) | retired as a law: a restatement of the standard finiteness conjectures |
| Theorem 1, Step 5 (TwistUniversality…) | proved, modulo Kollár Thm 36 and Poonen Thm 1.3, both opened |
| Theorem 3, Loc decidable (TwistUniversality…) | unchanged. The splitting field L of the components is unramified outside M, because π₀ of a smooth proper model is finite étale over ℤ[1/M] |
| Cor. 5(e), mod 120 on E₈ (OneTermBilinear…) | proved, modulo the icosian model of E₈ (Conway–Sloane) |

## 4. Consequences

| statement | field | status |
|---|---|---|
| The twist-universality theorem (one ℚ̄-isomorphism class of smooth projective varieties over ℚ whose quadratic twists realise every c.e. set) stands, with every external input opened | arithmetic geometry | proved modulo Poonen Thm 1.3 and Kollár Thm 36 |
| The rigid side of the geometric law is exactly "two semi-algorithms meet under a finiteness conjecture". The only new law-level content of the geometric side is on the universal side (erasure, transport, localisation) | arithmetic geometry | proved (audit) |
| Box counts of E₈-intersection-form realisations are ≡ [c = 0] mod 120 | 4-manifolds, lattices | proved modulo Conway–Sloane |

## 5. Prior art

- Poonen, B., *Existence of rational points on smooth projective varieties*, arXiv 0712.1782, Theorem 1.3 and Remark 1.2(a) (opened).
- Kollár, J., *Resolution of singularities – Seattle lecture*, arXiv math/0508332, §4, 34.1–34.2, Theorem 36 (opened).
- Poonen, Testa, van Luijk, arXiv 1210.3720, §8: the "lower bound meets upper bound" strategy, which L1 abstracts.
- Conway, J. H., Sloane, N. J. A., *Sphere packings, lattices and groups*, ch. 8 (icosians and E₈), cited by name.
- The orbit-counting argument is standard.

## 6. Open questions

1. A geometrically integral version of the twist family. Poonen's Proposition 6.2 provides geometrically integral fibres in his key case, so the obstruction is only in Step 1.
2. A linear-shadow problem whose rigidity does **not** follow from a standard finiteness conjecture. That would give L5 real content. The natural candidate is the Mordell–Lang criterion Λ ∩ Z ≠ ∅, where the criterion itself is the open problem (effective Mordell–Lang).
3. An unconditional upper bound for ρ_gen of a family. Without one, the jump set has no uniform c.e. index.

## 7. Credits

Audited packages and their companions as listed above. External authors as cited.
