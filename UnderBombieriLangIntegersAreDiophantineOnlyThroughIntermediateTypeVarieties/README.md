# Under Bombieri–Lang, ℤ is Diophantine in ℚ only through varieties of intermediate type

**Status: written proof, not independently audited.**

## Summary

Bhargava–Burungale (arXiv 2611.16130) proved that ℤ = π(V(ℚ)) for some affine ℚ-variety V. We ask which varieties can carry such a definition, using a hypoworld (a hypothesis world: a hypothesis together with everything already proved). The world is BL ∧ RCM, where:
- BL is Bombieri–Lang: rational points on a variety of general type are not Zariski dense;
- RCM is the rationally connected case of Mazur's Conjecture 1: for a smooth projective rationally connected X over ℚ, the closure of X(ℚ) in X(ℝ) is a union of connected components. RCM follows from Colliot-Thélène's conjecture that the Brauer–Manin obstruction is the only one.

**Main theorem.** In the world BL ∧ RCM, every Diophantine definition of an infinite subset of ℤ inside ℚ passes through a geometrically irreducible variety W with the following properties:
- W(ℚ) is Zariski dense in W;
- W is not of general type;
- W is not rationally connected;
- its maximal rationally connected (MRC) quotient B has dim B ≥ 1, is not uniruled, is not of general type, and has B(ℚ) Zariski dense.

Unconditionally, W is not a curve, not an open subset of an abelian variety, and not birational to a ℚ-rational variety or to a homogeneous space of a connected linear group. BL is used only on the MRC base, and RCM only on W. So the arithmetic content of a definition of ℤ in ℚ is carried by the "intermediate" part of the classification: Kodaira dimension between 0 and dim − 1, or a non-uniruled base. Examples are K3 and Enriques surfaces, elliptic fibrations, and conic bundles over elliptic curves.

The package also records the other single and pair worlds of this run, for Schanuel, the period conjectures, abc and André–Oort, with their fallout or the reason they were killed.

## Worlds used

- BL, RCM, and the pair BL ∧ RCM; R1 (Bhargava–Burungale) is a theorem in every world.
- Kontsevich–Zagier (KZ) and ¬KZ; Grothendieck's period conjecture (GPC).
- Schanuel (SC) and weak Schanuel (WSC), and their negations; abc; effective André–Oort (AO), pure and mixed.

## Results

| Statement | Type | Status | Score |
|---|---|---|---|
| Thm 1: in BL ∧ RCM, W as above exists for every Diophantine definition of an infinite subset of ℤ; its MRC base is positive-dimensional, non-uniruled, not of general type, with dense rational points | D (joint consequence) | CONDITIONAL on BL ∧ RCM | 4.5 |
| Thm 1(u): unconditionally dim W ≥ 2, W is not an open subset of an abelian variety, and no smooth projective model of W satisfies (D) (closure of rational points = union of real components), so W is not birational to a ℚ-rational variety or to a homogeneous space of a connected linear group | A | PROVED (pieces prior: Faltings; the earlier repository package WhereMazurConjectureSurvives) | 3 |
| Cor 1.1: in BL ∧ RCM, dim W = 2 forces W to be a non-uniruled surface of Kodaira dimension 0 or 1, or a conic bundle over an elliptic curve whose generic fibre has no rational point | D | CONDITIONAL on BL ∧ RCM | 3.5 |
| Cor 1.2: (BL ∧ RCM) ⇒ some variety with dense rational points has a positive-dimensional non-uniruled MRC base that is not of general type | D | CONDITIONAL on BL ∧ RCM | 3 |
| Prop 2: KZ ⇒ equality of periods is decidable; unconditionally it is Π⁰₁ | D | PROVED (folklore) | 3 |
| Prop 3: KZ is a Π⁰₂ sentence, hence absolute between transitive models of ZFC with the same ω | — | PROVED | 2.5 |
| SC / ¬SC case split for Th(ℝ,exp) | A | KILLED: the world-independent bound Th(ℝ,exp) ≤_T 0′ is already in this repository (RealExponentialDecidabilityIsZeroRecognition) | — |
| WSC ⇔ Th(ℝ,exp) decidable | C | KILLED: Macintyre–Wilkie (1996); repository package above | — |
| KZ ⇔ GPC for all motives over ℚ̄; GPC for 1-motives ⇒ independence of logarithms | C/D | KILLED: Huber–Müller-Stach, Ayoub; Bertolin, André | — |
| Announced effective pure-Shimura Zilber–Pink ⇒ effective pure AO ⇒ trap-field downstairs decidable | D | KILLED: already stated in TheTrapFieldLawFinalDichotomy | — |
| abc × trap-field law | — | NO OUTPUT: abc gives height bounds on S-unit-type equations, while the downstairs rows need effective AO. That is unconditional for Y(1)ⁿ and open for mixed Shimura varieties, and abc is not known to give it | — |
| Announced uniform Bombieri–Lang × R1 | B attempt | NO CONTRADICTION: Diophantine definitions of ℤ need not pass through curve families, and Thm 1 shows they live on non-general-type W | — |

## Open questions

1. Can the MRC base B in Theorem 1 be an abelian variety? If W → A is a fibration in rationally connected varieties over an abelian variety, the real closure argument of Theorem 1 does not apply directly.
2. Is there an unconditional proof that W is not rationally connected, without RCM?
3. Is equality of periods Σ⁰₁-hard (equivalently, not decidable) in the ¬KZ world, or decidable in both worlds?

## Credits

The inputs are: Bhargava–Burungale (arXiv 2611.16130); Bombieri–Lang; Colliot-Thélène's conjecture; Mazur (1992, 1995); Kollár–Miyaoka–Mori and Campana for MRC quotients; Graber–Harris–Starr; Faltings; Kontsevich–Zagier (2001); Yoshinaga (arXiv 0805.0349) on the computability of periods; Macintyre–Wilkie (1996); Huber–Müller-Stach; Ayoub; Bertolin; André; Kühne, Bilu–Masser–Zannier and Binyamini on effective André–Oort. Earlier repository packages: WhereMazurConjectureSurvives, RealExponentialDecidabilityIsZeroRecognition, TheTrapFieldLawFinalDichotomy.
