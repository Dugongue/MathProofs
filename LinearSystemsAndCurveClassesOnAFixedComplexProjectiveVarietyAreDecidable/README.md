# Linear systems and curve classes on a fixed complex projective variety are decidable

Status: informal, not independently audited. Theorem 1 and Proposition 2 are proved in `Proof.md` modulo standard algorithms of computational algebraic geometry: coherent cohomology, finite-type Hom schemes and Chow varieties, and quantifier elimination for algebraically closed fields. These are cited by name. In substance the decidability statements are KNOWN consequences of those algorithms. What is added is their reading as a rigidity theorem for fixed objects, and the boundary of what they cover: nefness of classes of square zero on surfaces, and bigness and movability in general, are left OPEN.

## Question

Does one fixed smooth projective variety X over ℂ, with integer markings in its Picard or Néron–Severi group, carry a fixed-object universal decision problem? The candidates are effectivity, curves in a class, nef and movable classes. Compare FixedFamiliesOfVarietiesAndMovingInvariants, where one fixed variety over ℚ *is* universal through rational points.

## Answer

No, for every problem whose witnesses are algebraic objects of bounded degree over ℂ. Along any linear port L_{e,n} = L_0 ⊗ L_1^e ⊗ L_2^n, the following answer sets are decidable, uniformly in all the data:
- the dimensions h^i(X, L_{e,n});
- effectivity;
- existence of an integral divisor in |L_{e,n}|;
- existence of a rational curve, or of an integral curve, of prescribed degrees against fixed divisors.

The reason is that each instance asks for a point of a finite-type scheme over an algebraically closed field, computable from the instance. This is the tame-witness row of MurphysLawForGeometricDecisionProblems, now applied with markings. Fixed-object universality in complex algebraic geometry therefore needs witnesses of *unbounded* degree. Examples are nefness (all curves), bigness and movability (all multiples), and rational points over a non-closed field.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | X smooth projective over a finitely generated field k ⊂ ℂ, line bundles L_0, L_1, L_2 and a fixed ample A. Each of: (a) h^i(X, L_{e,n}) = r; (b) L_{e,n} effective; (c) |L_{e,n}| contains an integral divisor; (d) there is a nonconstant f: ℙ¹ → X with deg f*A = e and deg f*L_2 = n; (e) the same for integral curves of any genus — is decidable, uniformly in (X, L_i, A, e, n, r) | PROVED modulo the cited algorithms |
| Cor | For one fixed X no marked problem of Theorem 1 is fixed-object universal: its answer sets are uniformly decidable | PROVED |
| Prop 2 | On a surface: L with L² < 0 is not nef, and for L² > 0 nefness is decidable. Non-nefness, bigness, movability and semiampleness are Σ⁰₁ on any X | PROVED |
| Prop 3 | Fixed compact orientable 3-manifold M with torus boundary: for every property P of closed 3-manifolds that is decidable uniformly (homeomorphic to a fixed Y; hyperbolic; Seifert fibred; given H_1), the slope set {s : M(s) ∈ P} is decidable. For hyperbolic M and P = "hyperbolic", it is the complement of a computable finite set | PROVED modulo Kuperberg's homeomorphism algorithm and the 6-theorem (Agol; Lackenby), cited |
| — | Nefness of square-zero classes on surfaces; bigness and movability in dimension ≥ 3; whether any of these can be universal on a fixed X | OPEN |

## Dichotomy table (fixed geometric objects)

| Fixed object, marking | Witness | Universal? |
|---|---|---|
| complex projective X, line-bundle markings: h^i, effectivity, integral members, curves of given degrees | bounded-degree algebraic over ℂ | no (Thm 1) |
| complex projective surface, nefness of L with L² ≠ 0 | finitely many fixed curves | no (Prop 2) |
| complex projective X, nef / big / movable in general | unbounded degree | OPEN |
| variety over ℚ, rational points of fibres or twists | ℚ-points | yes (FixedFamiliesOfVarietiesAndMovingInvariants) |
| fixed 3-manifold, Dehn-filling slopes, decidable 3-manifold properties | geometric decomposition | no (Prop 3) |
| fixed CW pair, map extension with degrees | homotopy classes | yes (FixedObjectUniversalityForDecisionProblems 5.2) |
| fixed torus target, degree sets | cohomology classes, one readout | no (FixedTargetDegreeSetsAreClosedUnderSelfDegreesAndAreSubgroupsForTori) |
| Aut(F_2), fixed subgroup, membership | words | yes (SubgroupMembershipIsUndecidableInAutF2AndOutF3) |

## Open questions

1. Is there a fixed smooth projective X over ℂ and a linear port along which nefness, or bigness, or movability, realises every c.e. set? Nefness is Π⁰₁ and bigness Σ⁰₁, so neither is ruled out by the level. Lesieutre's and Cutkosky's examples of pathological cones are the natural place to look.
2. Domination along Dehn fillings: for a fixed hyperbolic knot complement M and a fixed closed Y, is {s : D(M(s), Y) ≠ {0}} decidable?

## Credits

A. Grothendieck (EGA IV, constructibility); D. Bayer, D. Mumford, D. Eisenbud, W. Decker (computational cohomology); G. Gotzmann (Hilbert scheme bounds); J. Kollár (Hom schemes and Chow varieties); A. Tarski, C. Chevalley (quantifier elimination for ACF); O. Zariski (decomposition on surfaces); S. Kleiman; G. Kuperberg; I. Agol; M. Lackenby; W. Thurston; J. Lesieutre; S. D. Cutkosky.
