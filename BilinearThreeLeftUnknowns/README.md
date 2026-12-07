# Integer bilinear systems with three left unknowns (BLIN_3)

BLIN_3 asks: given integer matrices A_1, A_2, A_3 and a vector c, are there x ∈ Z³ and y ∈ Z^N with (x_1A_1 + x_2A_2 + x_3A_3)y = c? It is open whether this is decidable. This folder continues [FewLeftUnknownsThreeToFive](../FewLeftUnknownsThreeToFive) (Part III there) and [FewLeftUnknownsPinning](../FewLeftUnknownsPinning). Full statements and proofs: [Proof.md](Proof.md).

**Status: informal written proofs, not independently audited. BLIN_3 is not settled.**

## Results
- **Exact class (C).** For every r, BLIN_r ≡_m RGD_r ("gcd of forms divides gcd of forms at a primitive point"), with the same left unknowns. For r = 3, BLIN_3 is many-one equivalent to integral points on arithmetic log pairs: a blow-up of P²_Z with an effective Cartier boundary. Inside it:
  - LGD_3 is the subclass without horizontal centres. It is strictly smaller as a family of definable sets; the set {x_1 | x_2} has no local description.
  - PolyLin_2 is exactly the subclass whose boundary contains a line.

  Correction to FewLeftUnknownsThreeToFive Theorem 4: on the main stratum H₁ is always a constant.
- **Degree ≤ 2 is decidable (B).** A BLIN_3 instance whose determinantal data has degree ≤ 2 (with W = ∅ when D₁ is a conic) is decidable. Conics with base locus are handled by arithmetic purity of strong approximation for Spin (Cao–Huang, arXiv 1906.06967, Thm 1.6(i), quoted) plus one Brauer–Manin bit checked by Hilbert reciprocity. This removes the earlier strong-approximation condition.
  - The generic case W ≠ ∅ (by Bezout) with conic data reduces to integral points on a log Fano conic bundle. It is CONDITIONAL on strong approximation with Brauer–Manin obstruction.
  - Markoff–Hurwitz shapes with unit diagonal are decidable by Vieta descent.
  - Degree ≥ 3 is exactly "a form represents a bounded value with local conditions". The minimal open case is three cubes.
- **Curve strata (D).** Reduction to rational points on the normalisation with clopen local conditions and integrality, for every singularity type.
  - Genus 0: decidable.
  - Genus 1 with an integrality condition: decidable (Baker–Coates). Otherwise conditional on finiteness of Sha.
  - Genus ≥ 2: decidable conditional on Stoll's Main Conjecture, plus computability of C(Q) for isolated points.
- **Relative theorem (D).** LGDC_3 ≤_m BLIN_3 ≤_T LOGRAT ⊕ CURVE. Equivalence needs two named lemmas (curve avoidance, W ≠ ∅ strata). The irreducible core is log Kodaira dimension 0 or 1. There, Markoff-type surfaces are decidable through their infinite automorphism groups; three cubes, with a finite automorphism group, is not.
- **Lucas no-go (A).** Inside BLIN_3 a variable-base Lucas pair leaves no free integer. Its index is visible only modulo a fixed polynomial in the base, with a constant window. Exponent reading, Matiyasevich–Robinson, digit masking and register-machine routes are killed. What remains is equivalent to a Landau/Schinzel-type problem on prime factors of polynomial values.

## Open
- BLIN_3 itself.
- BLIN_3 ≤ PolyLin_2 (test case: three cubes).
- BLIN_3 ≡_T LGD_3.
- Conic data with W ≠ ∅ unconditionally.
- Complex cubic norm forms.
- The residual Lucas channel.

## Credits
Cao–Huang (arXiv 1906.06967, 2003.07287); Cao–Huang–Zhang (arXiv 2509.23320); Colliot-Thélène–Xu (Compositio 2009); Ghosh–Sarnak; Loughran–Mitankin; Stoll (2007); Baker–Coates; Bugeaud; Booker–Sutherland (three cubes); Harpaz.
