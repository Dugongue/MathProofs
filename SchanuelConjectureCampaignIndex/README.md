# Schanuel's Conjecture campaign: index

**Status: INDEX. Schanuel's Conjecture remains open.** No package in this campaign proves Schanuel's Conjecture, real Schanuel, the algebraic independence of e and π, or any new transcendence statement about a specific number. The campaign produced logical reductions, decidability results, special-case ledgers and proved barriers. Every package is informal and not independently audited.

**Headline.** Schanuel's Conjecture is an arithmetical (Π⁰₃) statement whose truth value cannot be changed by forcing. Every tool in this repository other than arithmetic transcendence methods is provably blind to it. Ax–Schanuel, exponential-algebraic closedness, o-minimality, decidability, quasiminimality, ignition laws, statements about the field ℂ, and the announced Zilber–Pink are all preserved by twists of the exponential (exp(cz), or exp(λx + iy)) for which Schanuel fails trivially. What remains is arithmetic: holomorphy together with the rationality of exp′(0), which is exactly what Schneider–Lang-type arguments use. On the decidability side, Th(ℝ, exp) ≤_T 0′ unconditionally, and its decidability is exactly the uniform certifiability of zeros at Khovanskii points (Weak Schanuel).

## Packages (repo github.com/Dugongue/MathProofs)

| Package | Commit | Status | One line |
|---|---|---|---|
| [RealExponentialDecidabilityIsZeroRecognition](../RealExponentialDecidabilityIsZeroRecognition/) | e09a24c | PARTIAL | Th(ℝ, exp) ≡_T KCP₀, the Π⁰₁ problem of recognising vanishing at interval-certified Khovanskii points, unconditionally (via Berarducci–Gallinaro model completeness, 2603.08365). So Th(ℝ, exp) ≤_T 0′ and has c.e. degree. Decidable ⇔ KCP₀ decidable ⇔ Weak Schanuel. Ignition map of exponential structures. |
| [OneExponentialVariableFragmentDecidable](../OneExponentialVariableFragmentDecidable/) | 569b0c1 | PROVED (fragment) | Sentences Qx ψ(x, e^{p(x)}) are decidable using Hermite–Lindemann alone (prior art for p = x: Achatz–McCallum–Weispfenning). Frontier: two exponentiated variables already encode P(log 2, log 3) = 0. |
| [GenericSchanuelPropertyAndCountableFibres](../GenericSchanuelPropertyAndCountableFibres/) | d66abe2 | PARTIAL | Full transcendence degree 2n at very general points; sharp Ax-type bound on analytic families; exact fibre theorem (the defect drops by one off a countable set). Barrier: genericity never reaches a prescribed point. |
| [SchanuelProvedInstancesLedger](../SchanuelProvedInstancesLedger/) | 1baebd7 | PARTIAL | Every tuple where Schanuel is unconditionally known, with derivations (Lindemann–Weierstrass, Nesterenko pairs, Gelfond–Diaz half, density-one families from 2612.00773, very general tuples). A concatenation criterion shows why known instances do not combine; (1, iπ) is exactly the e, π problem. |
| [ExistentialTheoriesOfComplexAndPseudoExponentiation](../ExistentialTheoriesOfComplexAndPseudoExponentiation/) | b9bedd9 | PROVED + CONDITIONAL | ∃Th(ℂ_exp) and ∃Th(𝔹_exp) are Σ⁰₁-hard (known: Laczkovich, Kirby) and lie in Σ⁰₂ (new, unconditional). SC ⇒ ∃Th(ℂ_exp) ⊆ ∃Th(𝔹_exp), and EAC ⇒ ⊇. Under the announced Zilber–Pink (statements only): SC ⇔ ∃Th(ℂ_exp) ⊆ ∃Th(𝔹_exp). |
| [ZilberPinkCannotReachSchanuelExactGap](../ZilberPinkCannotReachSchanuelExactGap/) | 43ca038 | NO-GO | E_λ(x + iy) = exp(λx + iy) is real-analytic with kernel 2πiℤ and satisfies every statement about the field ℂ, including Zilber–Pink. For λ = log 2 it fails Schanuel at n = 1. Holomorphy is the input any proof must use. Conditional gap map under Zilber–Pink. |
| [LogicalFormOfSchanuelsConjecture](../LogicalFormOfSchanuelsConjecture/) | 192007c | PROVED (logical form) | A counterexample, if one exists, can be taken computable, so SC and real SC are ZFC-equivalent to Π⁰₃ sentences. Real SC is a first-order scheme over ℝ_exp and transfers to all models of Th(ℝ_exp). Its truth value is absolute under forcing and inner models. |
| [BarriersToSchanuelsConjecture](../BarriersToSchanuelsConjecture/) | bb8f6b9 | NO-GO | Twist barrier: SC fails for exp(cz) whenever e^c is algebraic, while Ax–Schanuel, EAC, o-minimality, decidability, quasiminimality and ignition are twist-invariant. So none of these, alone or together with Zilber–Pink for tori, implies SC uniformly. **Correction below for its Theorem C.** |

## Corrections and cross-checks

1. **BarriersToSchanuelsConjecture, Theorem C is prior art.** The existential definition of ℚ in (ℂ, exp) is due to Kirby (arXiv 1407.1068). The Σ⁰₁-hardness of ∃Th(ℂ_exp) follows from Laczkovich's existential definition of ℤ (Proc. AMS 131, 2003) and does not need the Bhargava–Burungale theorem. The only addition in that package is the observation that the argument works verbatim for every twist exp(cz). This supersedes the novelty wording in that package.
2. The two twist barriers are complementary. ZilberPinkCannotReachSchanuelExactGap uses non-holomorphic twists that keep the kernel 2πiℤ and the field ℂ, so they defeat every statement about ℂ. BarriersToSchanuelsConjecture uses holomorphic twists exp(cz), which keep holomorphy, Ax–Schanuel and EAC but move the kernel, so they defeat every geometric statement over ℂ. Together they say that a proof must use holomorphy *and* the normalisation exp′(0) = 1.
3. Consistency of the complexity bounds. Th(ℝ, exp) ≤_T 0′ (RealExponentialDecidabilityIsZeroRecognition), combined with "real SC is Π⁰₂ relative to Th(ℝ_exp)" (LogicalFormOfSchanuelsConjecture, Theorem 3), gives real SC ∈ Π⁰₃, which matches the direct bound. ∃Th(ℂ_exp) ∈ Σ⁰₂ was proved independently in two packages: in full by slicing and logarithmic residues, and as a remark by compact nonemptiness.
4. Refuted candidate: "real SC is not a first-order matter". It is a first-order scheme over ℝ_exp. What fails is any *structural* property of the theory implying it.

## Status of the main question

Schanuel's Conjecture remains open. Nothing here improves the known unconditional cases, which are Lindemann–Weierstrass, Gelfond–Schneider, Baker, Nesterenko (π, e^π, Γ(1/4)), the density-one families of 2612.00773, and very general points. The honesty test was applied to every package: no conclusion concerns e + π, eπ, e^e, π^e or log 2·log 3, and each barrier states why it cannot prove those.

## Open questions carried forward

1. Is SC equivalent to a Π⁰₂ or a Π⁰₁ sentence? This needs a finite certificate for atypical exponential intersections.
2. Is KCP₀ decidable (equivalently Weak Schanuel, equivalently decidability of ℝ_exp)?
3. Is ∃Th(ℂ_exp) Σ⁰₁-complete?
4. Can an EAC exponential on ℂ with standard kernel fail Schanuel?
5. Is there an arithmetic invariant of exponential fields, not twist-invariant, that decidability machinery can compute?

## Credits

Schanuel; Ax (1971); Zilber (2005); Kirby–Zilber (1108.1075); Bays–Kirby; Macintyre–Wilkie (1996); Wilkie (1996); Berarducci–Gallinaro (2603.08365); D. J. Miller (1008.2789); Laczkovich (2003); Kirby (1407.1068); Brownawell–Masser; Aslanyan–Kirby–Mantova (2105.12679); Nesterenko (1996); Bhargava–Burungale (2611.16130); authors of 2612.00773. Announced Zilber–Pink (December 2026): statements only, used only in results labelled CONDITIONAL.
