# Cross-field equivalences for the Manin programme, ranked

Status: this is an index of six packages. Each is a written proof, not independently audited. No entry reaches the 7 band.

These packages prove exact equivalences of the form "law P of the Manin / decidability programme holds for S ⇔ a classical property Q holds for an explicit translation F(S)". Each equivalence comes with an instance table and a newly proved case. Packages are ranked by score, then by bizarreness. Score scale: 10 means a famous problem is settled, 7–8 a standing question many would cite, 5–6 a named specialist question. Bizarreness, from 1 to 5, measures how far apart the two fields are.

| # | Package | Equivalence | Status | Score / Bizarre |
|---|---|---|---|---|
| 1 | [CommutatorSystemsDecidableIffDehnFunctionCubic](../CommutatorSystemsDecidableIffDehnFunctionCubic/) | Take finitely generated class-2 nilpotent groups whose commutator subgroup has Hirsch length 1. Prescribed-commutator systems are decidable ⇔ the Dehn function is cubic ⇔ the group is quasi-isometric to H₃(ℤ)×ℤᵏ. Otherwise one fixed system is universal and the Dehn function is quadratic. So decidability is a quasi-isometry invariant on this class. New: universality persists when γ₂ has torsion (example: γ₂ ≅ ℤ×ℤ/2) | PROVED | 5 / 3 |
| 2 | [ManinDecidabilityIsStabilityOfTheBilinearStructure](../ManinDecidabilityIsStabilityOfTheBilinearStructure/) | Take a bilinear map B between finitely generated modules over a commutative ring of finite type. Manin's problem for B is decidable ⇔ the image is finite ⇔ (U,V,W;+,B) is stable ⇔ it is NIP. Otherwise the structure interprets arithmetic. New: in a class-2 nilpotent group, the commutator-map problem is decidable ⇔ the group is virtually abelian ⇔ its theory is stable | PROVED (interpretation step cites Noskov and Aschenbrenner–Khélif–Naziazeno–Scanlon) | 4 / 2 |
| 3 | [CountdownHardnessIsVanishingOfTheRealHolomorphyRadical](../CountdownHardnessIsVanishingOfTheRealHolomorphyRadical/) | Take a char-0 field K with Pythagoras number ≤ 4. The countdown Σ¹₁ reduction of Hexagon 2612.00734 works over K ⇔ the Jacobson radical of the real holomorphy ring of K is 0, i.e. K is formally real with no element infinitesimal in every ordering. Otherwise every countdown system is solvable. New: shift-sequence H10 over ℝ(x₁,…,xₙ) is Σ¹₁-complete | PROVED | 4 / 3 |
| 4 | [CliffordDecompositionIsExactlyTheBlpAipSplit](../CliffordDecompositionIsExactlyTheBlpAipSplit/) | For equations over a finite monoid: solved by BLP ⇔ semilattice ⇔ bounded width. Solved by AIP ⇔ abelian group ⇔ Maltsev. For commutative monoids, solved by BLP+AIP ⇔ union of groups. Arity rule: a symmetric n-ary polymorphism exists ⇔ every subgroup has order coprime to n. New: equations mod 15 need BLP+AIP, and neither relaxation alone solves them | PROVED (Clifford ⇔ BLP+AIP credited to Larrauri–Živný, ICALP 2024) | 4 / 2 |
| 5 | [RealScalingDecidableIffCircleRotationSelfInduced](../RealScalingDecidableIffCircleRotationSelfInduced/) | For irrational α, Th(ℝ,<,+,ℤ,x↦αx) is decidable ⇔ the rotation by α is self-induced (nested first-return maps are rescaled copies) ⇔ α is quadratic. The equivalence fails one dimension up: the Tribonacci translation is self-induced, but its two-scale structure is undecidable | PROVED (logic side via Hieronymi, arXiv 1505.08055; Rauzy; Hieronymi–Tychonievich) | 3 / 3 |
| 6 | [ShiftCompactnessIsNotAClassificationDividingLine](../ShiftCompactnessIsNotAClassificationDividingLine/) | No-go: the compactness trichotomy (decidable / Π⁰₁ / Σ¹₁) is not stable / NIP / IP. Two witnesses: ℝ and a saturated real closed field share a theory but sit at different levels, and F₂^ℕ has IP but a decidable level. Every real closed field whose value group has finite rank fails the Π⁰₁ cap; countable real closed fields satisfy it | PROVED | 3 / 1 |

## Reading
- The best link is geometric. On the Heisenberg class, decidability of commutator equations is visible at large scale as the Dehn-function exponent: cubic means decidable, quadratic means universal.
- Manin 7.2 has a clean model-theoretic face. For finitely generated bilinear structures, "finite image" is exactly stability, and also exactly NIP.
- The analytic-hierarchy trichotomy does **not** align with classification-theory dividing lines. Package 6 records this as a no-go result.

## Killed
- Two-scale ignition ⇔ Furstenberg ×a×b rigidity: prior art (Villemaire, Büchi–Bruyère, Adamczewski–Bell).
- Manin finiteness ⇔ zero entropy, and Th(ℝ,exp) ≤_T 0′ ⇔ a dynamical property: there is no class over which to state an iff.
- Z/Q flip ⇔ p-adic vs real dynamics: a renaming of the units law.
- Full equation decidability in nilpotent groups ⇔ quasi-isometric to ℤᵈ: a composition of known results.
- Rank law ⇔ property (T) / virtually free automorphism group: both sides depend only on rank.
- Manin 7.2 ⇔ bounded conjugacy classes: immediate in class 2.
- Clifford ⇔ Taylor, and Clifford ⇔ BLP+AIP: Larrauri–Živný.
- Clifford law ⇔ bounded width: false.
- Cap ⇔ ω-stability for modules: ⊕ℤ/p is a counterexample. Cap ⇔ non-Archimedean, and cap ⇔ ℵ₁-saturation: both false.
- A Hurewicz version: already in Hexagon 2612.00734.

## Open questions
- Does the Dehn-function equivalence extend beyond Hirsch length 1? Test cases: free class-2 nilpotent groups of rank ≥ 3, and Heisenberg groups over real quadratic integers. Is decidability equivalent to a nonzero first Lipschitz homotopy group of the asymptotic cone?
- The trilinear (class-3) version of the stability equivalence.
- The compactness-trichotomy level of the real closure of ℚ(t), of ℝ((t)) and of ℚ_p. Is Stage(RCF) decidable? Does some stable theory have a Π⁰₁-complete Stage set?
- Does (ℝ,<,+,ℤ,αℤ) define multiplication on ℤ for every non-quadratic α? Is there a k-dimensional translation property that matches decidability with k scales?
- A 5-ary polymorphism collapse for non-commutative monoids; infinite finitely generated monoids.
- Quantum correlation sets, Wang tiles and Weisfeiler–Leman were not attempted.

## Credits
D. Ganz, Hexagon 2612.00484, 2612.00734, 2612.00860. Noskov; Aschenbrenner–Khélif–Naziazeno–Scanlon; Larrauri–Živný; Hieronymi; Hieronymi–Tychonievich; Rauzy; Prestel–Schwartz–Wright; Gromov; Allcock; Villemaire; Büchi–Bruyère; Adamczewski–Bell.
