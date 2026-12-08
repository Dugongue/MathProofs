# OkaFibresAndSemiAbelianTorsorsAreNotRigid

**Status: written proof, not independently audited.** Cited inputs: Forstnerič's Oka principle for sections of ramified maps (Forum Math. 15 (2003), Theorem 2.1), resolution of singularities, flexible ⇒ elliptic (Arzhantsev–Flenner–Kaliman–Kutzschebauch–Zaidenberg), Steinberg's theorem, Bloch–Ochiai–Kawamata and the Noguchi–Winkelmann–Yamanoi second main theorem, and the coset theorem for entire sections of twisted tori from this repository. No priority claimed.

## Question

Hilbert's tenth problem over the ring O(C) of entire functions (with the constant z) would be undecidable if the exponential family E = {(c, e^{cz})} were Diophantine. A Diophantine definition of E needs a witness of transcendence degree ≥ 2 that is *rigid*: its coordinate e^{cz} cannot be moved by another solution with the same jets at finitely many points. Earlier packages excluded witnesses whose closure carries split or twisted algebraic group actions, Danielewski and norm-form Danielewski varieties, tori and twisted tori, and constant semi-abelian varieties. This package looks for a rigid witness in two further natural classes and proves that neither contains one.

## Results

| Claim | Status |
|---|---|
| **Theorem 1 (Oka no-go).** If the resolved Zariski closure of a witness is spray-fibred over C minus a finite set (fibre-dominating holomorphic sprays locally over the base), the witness is rigid in no transcendental function, at any finite set and jet order | PROVED (Oka principle with jet interpolation, cited) |
| **Corollary 2.** Same conclusion for every family that becomes Gromov-elliptic after a finite extension of C(z): K-forms of smooth flexible affine varieties, of homogeneous spaces, of C^k and (C^*)^k, and twisted families whose split locally nilpotent derivations span the fibres, *whether or not these symmetries generate an algebraic group over C(z)* | PROVED |
| **Lemma 3.** For a constant abelian variety A_0 and a constant divisor D_0 with affine complement, every meromorphic point of A_0 ∖ D_0 with finitely many poles is constant | PROVED (Bloch–Ochiai, NWY cited) |
| **Theorem 4 / Corollary 5.** For a semi-abelian group scheme G = extension of A by a torus T over C(z) (T may be twisted, the extension may vary with z) and X = G minus π^{-1}(D_A) with A ∖ D_A affine: no witness with closure in X is rigid in a transcendental function, unconditionally when (A, D_A) is constant, and under the family big Picard hypothesis in general | PROVED / CONDITIONAL |
| Rigid witnesses: twisted forms of non-flexible varieties (Koras–Russell type), semi-abelian complements of divisors that are not torus-stable, fibres neither elliptic nor hyperbolic; is E Diophantine over O(C)? | OPEN |

Net effect: a rigid witness, if one exists, has a resolved closure that is not spray-fibred, so its general fibre is neither Gromov-elliptic (even after a finite twist) nor, conditionally, hyperbolic. No such witness was found.

## Method

Theorem 1: lift the witness to the resolution, change it continuously inside a small disc around a point z_1 so that it passes through a fibre point where the given function takes a different value, keep it unchanged near the finite exceptional set, and apply the Oka principle with interpolation on the finite set (exceptional points and z_1). Corollary 2: over a small disc the finite extension splits, so the twisted family is locally a trivial family with elliptic fibre, or carries complete fibre-tangent vector fields whose composed flows form a dominating spray. Theorem 4: torus-invariant functions push the witness down to the abelian part, where it is a rational point; the fibre over it is a torsor under the torus, trivial by Steinberg's theorem, so the closure is a torus coset, and the torus action moves every transcendental function.

## Open questions

1. Twisted forms of non-flexible affine varieties, e.g. the Koras–Russell cubic: is the Koras–Russell cubic elliptic or Oka, and can a twisted form of it carry a rigid entire witness?
2. Semi-abelian schemes G over C(z) with an effective divisor D that is not stable under the torus and G ∖ D affine: this needs a moving-target logarithmic Bloch–Ochiai theorem.
3. The family big Picard hypothesis for complements of ample divisors in non-constant abelian schemes.
4. Is the exponential family E Diophantine over O(C)?

## Credits

- F. Forstnerič (Oka principle for ramified maps); M. Gromov (elliptic manifolds); I. Arzhantsev, H. Flenner, S. Kaliman, F. Kutzschebauch, M. Zaidenberg (flexible varieties); H. Hironaka (resolution).
- R. Steinberg and J.-P. Serre (Galois cohomology of connected linear groups); C. Tsen.
- A. Bloch, T. Ochiai, Y. Kawamata; J. Noguchi, J. Winkelmann, K. Yamanoi (entire curves in abelian and semi-abelian varieties).
- Diophantine problems over entire functions: D. Chompitaki, N. Garcia-Fritz, H. Pasten, T. Pheidas, X. Vidaux (arXiv 2004.00612); H. Pasten (arXiv 2406.12791); N. Garcia-Fritz and H. Pasten (arXiv 2308.05714).
- Earlier packages of this repository: [SplitGroupActionsAndRigidEntireWitnesses](../SplitGroupActionsAndRigidEntireWitnesses/), [TwistedFormsAndRigidEntireWitnesses](../TwistedFormsAndRigidEntireWitnesses/), [NormFormDanielewskiEntireWitnesses](../NormFormDanielewskiEntireWitnesses/), [EntireSectionsOfTwistedToriAreCosets](../EntireSectionsOfTwistedToriAreCosets/), [EntireSolutionsInSprayFibredFamilies](../EntireSolutionsInSprayFibredFamilies/), [ExponentialsAndTorusFibresOverEntireFunctions](../ExponentialsAndTorusFibresOverEntireFunctions/).

See [Proof.md](Proof.md).
