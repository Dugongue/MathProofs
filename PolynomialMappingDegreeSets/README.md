# Mapping degree sets: polynomial images without a marking

**Status.** Informal written proof, checked once by hand, not independently audited. As first published, the main theorems were conditional on hypothesis (H_P) below. **Update:** (H_P) has been removed in [UnconditionalAndChiralDegreeSets](../UnconditionalAndChiralDegreeSets), so Theorems A and C hold given cited classical results. The conjecture that every computably enumerable set containing 0 is a mapping degree set remains open.

**Correction.** The first version said that {±n²} lies outside every class realised in the literature because it contains no infinite arithmetic progression. That was wrong: {0} ∪ {n²} = D(CP², CP²) is classical (arXiv 2303.11922, Example 1.6), and arXiv 2607.27993 realises norm-form value sets with no infinite progression. What is added here is {0} ∪ ±q(Z) for every one-variable integer polynomial q, including non-multiplicative sets such as ±{n² + 1}.

## Results

D(M,N) denotes the set of degrees of maps M → N between closed oriented connected manifolds of equal dimension.

| Statement | Status |
|---|---|
| **Theorem A (reduction).** For a closed oriented 3-manifold Y with torsion-free H₁ and classes η₁, η₂ ∈ H²(Y;Z), there are closed oriented 8-manifolds with D(M,N) = {0} ∪ {⟨ξ₁ξ₂ξ₃,[Y]⟩ : ξ₁∪ξ₂ = η₁, ξ₂∪ξ₃ = η₂}. | Proved (informal), conditional on (H_P) |
| **Theorem B (linear algebra).** An explicit alternating trilinear form whose value set under those two constraints is Q(Zⁿ) ∪ −Q(Zⁿ), for every integer polynomial Q whose coefficient of yᵐ is divisible by the multinomial coefficient of m. This includes every one-variable integer polynomial. | Proved (informal), unconditional |
| **Theorem C.** For every such Q, {0} ∪ Q(Zⁿ) ∪ −Q(Zⁿ) = D(M,N) for closed oriented 8-manifolds. In particular {±n² : n ∈ Z}. | Proved (informal), conditional on (H_P) and on Sullivan's realisation theorem |
| The target N has D(N,N) = {0, ±1}, so only symmetric sets arise. | Proved (informal) |
| {0} ∪ {squares}, {0} ∪ {primes}, general computably enumerable sets. | Open |

**(H_P).** There is a closed orientable hyperbolic 3-manifold with first Betti number 2 and trivial isometry group. A Dehn-filling route is sketched in the proof file; it was not checked against a source.

## Method

The target is a principal 2-torus bundle over P × T³ and the source one over P × Y. The rigid hyperbolic factor P and two fixed classes in H²(P) pin the fibre map to the identity, which replaces the marked sphere of [ManinLensExactRealizations](../ManinLensExactRealizations). Degrees then become values of the triple cup form of Y under two cup-product constraints, and Sullivan's theorem lets that form be any alternating trilinear form.

## Relation to earlier work

Neofytidis–Wang–Wang (arXiv 2303.11922) posed the realisation problem; Costoya–Muñoz–Viruel (arXiv 2301.13719) and Neofytidis–Sun–Tian–Wang–Wang (arXiv 2505.16285) realise every finite set containing 0; Costoya–Muñoz–Valverde-Morales–Viruel (arXiv 2607.27993) give closure properties and norm-form self-mapping degree sets. D(CPⁿ,CPⁿ) = {kⁿ} is classical. That degree sets are computably enumerable is due to Löh–Uschold. Sullivan (Topology, 1975) is cited from memory.

## Routes that fail (see the proof file for reasons)

A single circle bundle gives a constant degree. Prescribing all three cup products gives a finite set. Commuting operator designs give only polynomial images. Odd rank of the torus base forces symmetric sets. Nilmanifold or sphere-product targets force multiplicatively closed sets. Hyperbolic targets force finite sets.

## Open questions

- A source or proof for (H_P).
- Asymmetric sets: a four-coordinate variant with three pinned classes (proof file, §7).
- General computably enumerable sets: stated as an explicit problem about alternating trilinear forms (proof file, §8).

## Files

- [Proof.md](Proof.md)
