# Barriers to Schanuel's Conjecture: the twist barrier and existential undecidability

**Status: NO-GO (proved barriers, full informal proofs in Proof.md). The Σ⁰₁-hardness in Theorem C is prior art (Laczkovich 2003; see Kirby, arXiv 1407.1068); our route via ℚ and Bhargava–Burungale (arXiv 2611.16130) is an alternative proof, not a new result. Schanuel's Conjecture remains open.**

For c ∈ ℂ^× let E_c(z) = exp(cz), and let SC_c be Schanuel's statement for E_c: if z ∈ ℂ^n is ℚ-linearly independent, then trdeg_ℚ ℚ(z, E_c(z)) ≥ n. SC_1 is Schanuel's Conjecture.

## Results

| # | Statement | Status |
|---|---|---|
| Theorem A | (Twist counterexamples.) If e^c is algebraic, for example c = log 3 or c = 2πi, then SC_c is false: z = 1 gives trdeg ℚ(1, e^c) = 0 < 1. SC implies SC_c exactly for algebraic c, and with defect at most 1 for every c. | proved (elementary) |
| Theorem B | (Twist invariance.) Each of the following holds for E_c iff it holds for exp, for every c ≠ 0, or for every real c ≠ 0 where marked: (1) Ax's functional Schanuel theorem; (2) Ax–Schanuel for the graph; (3) exponential-algebraic closedness (EAC); (4) quasiminimality and every property of the structure that is invariant under interdefinability with parameters; (5, real c) o-minimality, model completeness, decidability of the complete theory, and Khovanskii-type finiteness, because (ℝ, E_c) and ℝ_exp are interdefinable over ∅; (6) ignition: the kernel (2πi/c)ℤ is a definable infinite cyclic additive subgroup, so the DiscreteTrapLaw applies to (ℂ, E_c) for all c. Any statement purely about subvarieties of 𝔾_m^n, such as Zilber–Pink for tori, does not involve exp at all. | proved |
| Corollary B′ | (NO-GO.) No conjunction of the properties (1)–(6), together with Zilber–Pink for tori (proved or announced), implies SC as a principle valid for all exponentials E_c. Any proof of SC must use a property of exp that fails for 3^z, for example the Schneider–Lang input that d/dz preserves ℚ̄[z, e^z]. In particular: o-minimality of (ℝ, E) does not imply real SC_E (unconditionally: (ℝ, 3^x) is o-minimal). "Th(ℝ, E) decidable ⇒ real SC_E" fails for E = 3^x as soon as Th(ℝ_exp) is decidable, which Macintyre–Wilkie derive from real SC. Ignition laws cannot detect transcendence. | proved |
| Theorem C | (Existential undecidability, twist-invariant.) ℚ is existentially definable without parameters in (ℂ, E_c): x ∈ ℚ ⇔ ∃y ∃t (E_c(y) = 1 ∧ yt = 1 ∧ E_c(xy) = 1). Hence H10(ℚ) ≤_m ∃Th(ℂ, E_c), and by Bhargava–Burungale the existential theory of ℂ_exp, and of every (ℂ, E_c), is Σ⁰₁-hard. It lies in Σ⁰₂. | proved, using 2611.16130 |

## Reading

The barrier splits the available tools into two classes. *Geometric* tools are statements about the ℂ-geometry of the exponential graph, or about first-order properties of the structure with parameters. Twisting z ↦ cz preserves all of them, while it turns SC from (conjecturally) true into false. *Arithmetic* tools are Siegel's lemma, Schneider–Lang, Baker's method and Nesterenko's method. They use that the derivative of exp at 0 is the rational number 1, so that the ring ℚ̄[z, e^z] is stable under d/dz. Twisting by a transcendental c breaks exactly this. Every known unconditional special case of SC (Lindemann–Weierstrass, Gelfond–Schneider, Baker, Nesterenko) is proved by arithmetic tools. The project tools covered by Theorem B (ignition and trap laws, comparison law, decidability and o-minimality transfers) are geometric or logical in this sense, and therefore cannot reach SC on their own.

Zilber's characterisation ℂ_exp ≅ 𝔹_exp ⇔ SC + strong EAC is consistent with this: strong EAC refers to generic points over finite sets of parameters measured by transcendence degree over ℚ, which is arithmetic and not twist-invariant. Indeed (ℂ, E_{log 3}) is not ≅ 𝔹_exp, because SC fails in it.

## Refuted candidate barrier

"Real SC is not determined by the first-order theory of ℝ_exp" is false. By LogicalFormOfSchanuelsConjecture, Theorem 3, real SC is equivalent to a scheme of first-order sentences true in ℝ_exp, one for each variety. The correct statement is the twist barrier: *which* sentences hold matters, *structural* properties of the theory do not.

## Open questions

1. Is ∃Th(ℂ_exp) Σ⁰₁ (so Σ⁰₁-complete), or genuinely Σ⁰₂? Upward this is the same atypical-intersection issue as in the logical-form package.
2. Is there a natural *arithmetic* invariant of exponential fields, not twist-invariant, that the project's decidability machinery can compute? The candidate is the predimension δ(z) = trdeg ℚ(z, e^z) − ldim_ℚ z restricted to computable points, but no decision method for its sign is known.
3. Does Theorem C hold for the restricted exponential on a bounded strip? There the kernel is finite and the ℚ-definition fails.

## Credits

Ax, "On Schanuel's conjectures" (Annals 1971). Zilber, pseudo-exponentiation (2005). Bays–Kirby, "Pseudo-exponential maps, variants, and quasiminimality". Wilkie (JAMS 1996). Macintyre–Wilkie (1996). Khovanskii, *Fewnomials* (1991). Bhargava–Burungale, ℤ Diophantine in ℚ (arXiv 2611.16130). Schneider–Lang criterion (Lang 1966). The existential definition of ℚ in Theorem C is elementary. **Correction:** an earlier version of this package said we had not found the Σ⁰₁-hardness statement in print. It is known: Laczkovich (2003) and Kirby (arXiv 1407.1068); the ℤ-definition there needs no Bhargava–Burungale. What is new here is only the twist-invariance remark. Project packages (github.com/Dugongue/MathProofs): DiscreteTrapLaw (86ecd8f), ComparisonLawForIndependentScales (d1a51e5), ExistentialTransmissionTheorem (1b04a44), OperationLawsIndex (a59358e), LogicalFormOfSchanuelsConjecture (this campaign).
