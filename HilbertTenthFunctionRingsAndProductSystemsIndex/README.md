# Hilbert's Tenth Problem for Function Rings, Product Systems and Degree Sets — Index

**Status: index of written proofs, none independently audited.** Each linked package states its own status, cited inputs and open questions. This page groups 60 packages, all written on one day, that extend the bilinear undecidability programme (BilinearDiophantineUndecidability) and the earlier sandwich theorem (HilbertTenthSandwichFunctionRings).

## Headline picture

| Setting | Status |
|---|---|
| Continuous complex functions of one variable C(C,C) | decidable (ContinuousComplexFunctionsOneVariable) |
| Smooth complex functions of one variable C^∞(C), constant z | decidable (SmoothSolutionsAllFibreDimensions) |
| Real-analytic functions of one complex variable C^ω(C) | decidable (RealAnalyticSolutionsOneComplexVariableDecidable) |
| Entire functions O(C) | OPEN; decidable on curve fibres (conditional on effective function-field Mordell) and on all torus-supported systems; would be undecidable if {(c, e^{cz})} were Diophantine |
| Solvability chain | Sol(C[z]) ⊊ Sol(O(C)) ⊊ Sol(C^ω) ⊊ Sol(C^∞) ⊊ Sol(C(C,C)), all strict |
| C[z] by generic fibre dimension | decidable in dim ≤ 1 (conditional), undecidable in dim 11 (9 conditional on a preprint) |
| Real C^k on real algebraic curves (any singularities, plane or space) | decidable |
| Real analytic / Nash on singular curves | decidable |
| Continuous germs at a point of a semialgebraic set | decidable iff local dimension ≤ 2 |
| Two-product systems H_2 | decidable; two products cannot define N (τ_+ = 3) |
| Three-product systems H_3 | OPEN; decidable for 6 independent arguments and for the generic 5-argument stratum; integral Hasse failures explained by (descent) Brauer–Manin |
| Undecidability thresholds | H_n ≥ 99, Q_k ≥ 51 (conditional on Sun's system) |
| Mapping degree sets | new mixed-sign classes, union lemma, half-cofinite set; Z_{≤1} OPEN (all circle bundles over surface × torus excluded as targets) |
| Continuous sections of algebraic families over curves | decidable over affine bases, abelian fibre groups, ≤ 2 degenerations over P¹, finite monodromy; infinite monodromy OPEN |

## Packages by theme

**One complex variable.** ContinuousComplexFunctionsOneVariable · SmoothEntireFunctionsOneComplexVariable · RealAnalyticVersusSmoothOneComplexVariable · SmoothSectionsHolomorphicGermCriterion · SmoothSolutionsFibreDimensionOne · SmoothSolutionsAllFibreDimensions · RealAnalyticSectionsHolomorphicGermCriterion · RealAnalyticSolutionsOneComplexVariableDecidable

**Entire functions.** EntireSolutionsOfTranscendenceDegreeOne · PellEquationsOverEntireFunctions · PolynomialSectionsOfHyperbolicCurveFamilies · ExponentialsAndTorusFibresOverEntireFunctions · WindingNumbersOfEntirePellSolutions · EntireSectionsOfTwistedToriAreCosets · SplitGroupActionsAndRigidEntireWitnesses · TwistedFormsAndRigidEntireWitnesses · EntirePointsOnTwistedToriLocalGlobal · EntirePointsOnSubvarietiesOfTwistedTori

**Polynomial rings by fibre dimension.** PolynomialPointsOnTwistedTori · ProductsOfPellToriOverPolynomialRings · PellExponentialLinksOverPolynomialRings

**Sections of algebraic families.** ContinuousSectionsOverCurves · SectionsOverTheSphereWithOneDegeneration · SectionsOverTheSphereWithTwoDegenerations · SectionsWithFiniteMonodromyOverCurves · SectionsOfCurveFamiliesWithInfiniteMonodromy · SecondSectionsOfNodalEllipticSurfaces · SectionsThroughCuspidalFibres

**Real function rings.** RealFunctionRingsSingularCurves · AnalyticNashSingularCurvesAndRigidGerms · DifferentiableFunctionsOnCuspsAndTacnodes · DifferentiableFunctionsOnPlaneCurveSingularities · DifferentiableFunctionsOnSpaceCurves · SmoothFunctionsOnSingularCurves · HomogeneousGermProblemsInThePlane · ContinuousGermProblemsInThePlane · ContinuousGermProblemsOnSurfaceSingularities · ContinuousGermProblemsAtSingularPoints

**Product systems.** ThreeProductSystemsStrata · ThreeProductGenusOneCurves · ProductPellReciprocityObstruction · ProductPellBrauerManinAndDivisorClasses · ProductPellLucasBranches · ProductPellNonLucasBranches · ProductPellNonLucasBadPrimes · ProductPellOrderFourDescentObstruction · ProductPellSurfaceBrauerGroupInsufficient · FreeThreeProductSystemsDecidable · ThreeProductTernaryFibresDecidable · ThreeProductTernaryRealPlace · ProductThresholdSignSavings · CubicFormsNeedFourProducts · TwoProductPositivityGenericCase · TwoProductsCannotDefineTheNaturals

**Mapping degree sets.** SignSelectingDegreeSets · DegreeSetUnionsOverAsphericalTargets · CircleBundleTargetsOverSurfaceTimesTorus · FiniteDegreeSetsIntoSurfaceTimesTorusCircleBundles · MixedEulerClassCircleBundlesDegreeDichotomy · CircleBundlesOverSurfaceTimesTorusDegreeClassification

## Main open questions

1. Hilbert's tenth problem over entire functions O(C): is {(c, e^{cz})} Diophantine? Remaining witness types: non-isotrivial semi-abelian fibres, non-squarefree twisted Danielewski surfaces, A¹-fibrations over complete bases.
2. Exact first undecidable generic fibre dimension over C[z] (between 2 and 9 or 11).
3. H_3 in full: real quadratic constant splitting field in the 5-argument stratum, the remaining product × Pell forms (Artin-type hypothesis), and congruent numbers / three cubes with genuine product equations; true threshold between 3 and 99.
4. Z_{≤1} as a mapping degree set.
5. C^k germs in the plane and at singular points of dimension ≥ 3; C^k functions of one complex variable.
6. Continuous sections with infinite monodromy; elliptic surfaces with only multiplicative degenerations I_n (n ≥ 2).

## Credits

The packages cite and build on work by, among others, Denef; Pheidas and Vidaux; Chompitaki, Garcia-Fritz, Pasten, Pheidas and Vidaux; Pasten; Colliot-Thélène and Xu; Kresch and Tschinkel; Lagarias; Moree and Stevenhagen; Sun; Coste; Fefferman and Luli; Bierstone and Campesato; Imayoshi; Noguchi; Brownawell and Masser; Dahmani and Guirardel; Baykur and Hamada; Hillman and Pedrotti; Brooks and Goldman; Derbez, Liu, Sun and Wang; Neofytidis, Sun, Tian, Wang and Wang; Costoya, Muñoz, Valverde-Morales and Viruel.
