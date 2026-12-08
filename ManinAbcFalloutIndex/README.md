# Fallout of the laws and abc packages (index)

**Status: index of twelve packages and three correction commits, written 2026-12-08. Each result states its hypotheses separately: forms of abc, BSD (rank part), finiteness of Sha, GRH, Bombieri–Lang, Lang–Vojta, Heath-Brown's conjecture, the level-two conjecture, and announced statements. Nothing conditional is presented as unconditional. Informal, not independently audited.**

This series takes the two indices LawsOfTheManinProgramme (`7787540`) and ManinProgrammeUnderABC (`78b188b`) and works out what they left open, what they made possible, what follows from combining abc with the other standard hypotheses, and which of their statements were wrong. It works on four fronts: the genus-one layer, the abc-inert cores, complexity, and corrections and consistency.

## 1. Packages

### The genus-one layer

| Package | Commit | Main statement | Hypotheses | Status |
|---|---|---|---|---|
| GenusOneLayerTuringEquivalencesAndHypothesisLadder | `afb184d` | G1 (rational points on genus-one curves) ≡_T G1 in degree 2, 3 or 4 models ≡_T G1 with congruence conditions ≡_T homogeneous QS(4) ≡_T RANK ≡_T Mordell–Weil, with no Sha input. Ladder: "every E has some finite Sha[p^∞]" ⇒ decidable; the rank part of BSD ⇒ decidable; parity, abc and GRH do not change the degree. Contrapositive: if G1 is Σ⁰₁-complete, weak BSD fails | none for the equivalences | proved (classical ingredients); densities quoted |
| EuclideanSignaturesAndTheCMGenusOneLayer | `174198e` | Euclidean signatures live on j ∈ {0, 1728}; PRIM(2,4,4) ≡_T rank on y² = x³ + Dx; the j = 0 side only ≤. So "Euclidean ≡ G1" is not established. Positivity dictionaries for congruent numbers, x³ + y³ = n, Mordell curves; unconditional decided regions with quoted densities | none; weak BSD or Sha finite to close | proved |
| PerfectCuboidFaceQuotientsTwistPairsAndTorsion | `0d4c0fd` | The five quotients of the cuboid face curve: one always has positive rank, and one is the universal Z/2 × Z/8 family. Euler brick on a face ⟺ rank EB(a,b) ≥ 1. A perfect cuboid forces positive rank on three Euler-brick curves. Root numbers; decision ladder | none (ladder per row) | proved; heuristic labelled |

### The abc-inert cores

| Package | Commit | Main statement | Hypotheses | Status |
|---|---|---|---|---|
| InfMultiplicityInertnessOfAffineHypersurfaces | `4447df6` | For q = 0 and D smooth irreducible ample, every hyperbolic orbifold map on X̄ ∖ D comes from a fibration of X̄ (Bogomolov–Sommese). Hence all smooth tame surfaces in A³ of degree ≤ 4 or Picard number 1, and all smooth tame hypersurfaces in A^N for N ≥ 4, are inert in the strongest sense. Answers the inf-multiplicity question of `ad51da3` | none (one corollary: effective abc) | proved |
| CircleMethodWindowForInertHypersurfaces | `e5f5238` | Birch's theorem as a decision procedure: nonsingular leading form with n > (d − 1)2^d unknowns ⇒ decidable. These hypersurfaces are inert yet decidable, so inert ≠ hard. Window 3 ≤ n ≤ (d − 1)2^d; least undecidable degree δ(Z) ∈ {3, 4} | none | proved from quoted theorems |
| CoregularityOfLogCalabiYauDiophantineCores | `9c14cc7` | Log Calabi–Yau cores sorted by coregularity. The four-parameter Markoff-type family is uniformly decidable (Vieta descent): an inert log CY core that is decidable. Sums of three cubes reduce to QS(5) and are decidable under Heath-Brown's conjecture. Conjecture: the hard cores are coregularity one | uncond. theorem; Heath-Brown; effective abc + effective log Lang–Vojta + the conjecture for §5 | proved / conjecture / conditional |

### Complexity

| Package | Commit | Main statement | Hypotheses | Status |
|---|---|---|---|---|
| PellResidueClassesHaveShortCertificates | `7f886ab` | Pell equations in residue classes with primitivity are in NP, via a self-contained compact-representation lemma. This closes the Pell branch of BLIN_2 with no hypothesis. The fragment of BLIN_2 with only quadratic branches is NP-complete | none (Lagarias is prior art for the core mechanism) | proved |
| IneffectiveABCDecidesSquarefreeValues | `d59fd09` | Squarefree values of primitive squarefree polynomials: decision in P, the general problem in NP ∩ coNP, from *ineffective* abc. This is a third abc mechanism ("existence by density"), which reaches coNP without effectivity | ineffective abc (Granville); Poonen for several variables (sketch) | proved |
| RadicalDeficiencyAndPowerfulTriplesUnderABC | `47f4eb8` | Radical-deficiency law for witness length. abc is silent on primorials, yet p# + A = y² is decidable unconditionally and in P under GRH. Three powerful numbers in arithmetic progression and Fermat–Catalan with coefficients are in NP; three consecutive powerful numbers lie below exp(1.4·10⁹) | effective abc; Baker's explicit abc; GRH; none, per row | proved |

### Corrections, consistency and the hypothesis lattice

| Package | Commit | Main statement | Hypotheses | Status |
|---|---|---|---|---|
| CubicThueAndTwoLeftUnknownSystemsUnderMinimalHypotheses | `5fae48f` | Cubic Thue equations are in NP under an effective polynomial Hall bound, which follows from effective abc over Q: the Hessian syzygy sends solutions to integral points on Y² = X³ − 432Dm². BLIN_2 is NP-complete under exactly one hypothesis, polynomial Thue bounds with the form in the input, which no standard form of abc is known to give | Hall bound; that one hypothesis | proved conditionally |
| ManinLawsAndAbcCorrectionsLedger | `20a050c` | All corrections, with proofs or sources (list in §2) | as in the originals | corrections proved or sourced |
| HypothesisLatticeOfTheManinProgramme | `57c2699` (wording `34c8e12`) | Hypothesis → rows table with minimal sufficient sets, and a 22-row consistency table of the law and abc series. Finite Sha[p^∞] or the BSD rank part decides the genus-one layer, and with effective abc all curves over Q, reducing QS(4) to Δ. The level-two conjecture forces BLIN_3 undecidable and ν(Z) ≤ 3, and with effective abc ν(Z) = 3 and d(Z) = 2 | per proposition | proved; one step uses an earlier sketch |

Correction commits to earlier packages: `8536a6f` (eight packages and two root entries), `d8f8091` (AbcCoreLawForDiophantineDecision), `34c8e12` (Γ-core proof, cuboid faces, three-term relations, abc index).

## 2. Corrections made in this series

| Statement | Was | Now | Source |
|---|---|---|---|
| Atom dichotomy (Conjecture D) | conjecture | Z-form false under BL for the Büchi surface; replaced by the interpretation form D\* | `81d2d2f`; notes in `33720e7`, `7787540` |
| Tensor products in the Diophantine lattice | strictly above the join | exactly the join | `930e733`; note in `a15279c` |
| "Every bounding device gives NP" | candidate law | false (11 counterexamples); never a package theorem | `1949efd` |
| d(Z) | ≤ 8 | ≤ 10 (the nine-unknown theorem is over N; Sun's eleven unknowns over Z) | ledger, `e5f5238`; notes in `c7e14e1`, `78b188b` |
| m\*(H) | ≤ 107 | ≤ 99 (same conditional input) | `dee84cd`; notes in `7c6bb1b`, `78b188b` |
| Pell branch of BLIN_2 | open, out of reach of abc | in NP unconditionally | `7f886ab`, `c7a092c`, Lagarias; notes in `ec1326f`, `db91ea4`, `78b188b` |
| "BLIN_2 in NP on 7/8 branches under abc" | abc only | silently used an announced bound; cubic branch needs only effective abc, the rest needs polynomial Thue bounds | `5fae48f` |
| Closing the Γ core | ⟺ uniform Sha[2^∞] bound; bound strictly weaker than generators | ⟺ computable ranks (also from weak BSD); bound, rank and generators Turing-equivalent per curve | `afb184d`; note in the Γ-core proof |
| Euclidean signatures | "≡ G1" in summaries | only ≤_T G1 | `174198e`; notes in `cffdd89`, `78b188b` |
| Cuboid-face heuristic | about 1/32 undecided | about 1/16, since one quotient always has positive rank | `0d4c0fd`; note in `16a61e1` |
| Inf-multiplicity case of Prop. B4 | open | answered (Bogomolov–Sommese) | `4447df6`; note in `ad51da3` |
| "abc gives no coNP" | stated generally | true for Diophantine families via the height route; ineffective abc gives NP ∩ coNP for squarefree values | `d59fd09` |
| Discriminant-free uniform abc | refuted in `c7e14e1` | correct, with prior art (Masser; two earlier packages); no package used that form | ledger |

## 3. What the series established

**Unconditional.**
- The genus-one layer is a single Turing degree: G1 ≡_T RANK ≡_T homogeneous QS(4), with no Sha hypothesis (`afb184d`; also `57c2699`, Prop. 2).
- Pell orbits in residue classes have polynomial certificates, which closes the branch of BLIN_2 that abc provably cannot touch (`7f886ab`).
- Inertness in the strongest sense for all smooth tame hypersurfaces in A^N, N ≥ 4, and for surfaces in A³ of degree ≤ 4 or Picard number 1 (`4447df6`).
- Two inert-but-decidable classes, Birch-range hypersurfaces and Markoff-type log Calabi–Yau surfaces, refute any reading of "inert" as "hard" (`e5f5238`, `9c14cc7`).
- On every cuboid face one elliptic quotient has positive rank (`0d4c0fd`).

**Conditional.**
- Effective abc over Q, plus either a finite Sha[p^∞] for every curve or the rank part of BSD: every curve-type problem of the programme is decidable, and QS(4) reduces to its log Calabi–Yau core Δ (`57c2699`, `afb184d`).
- Ineffective abc: squarefree values are decidable in P, the first abc-driven reach into coNP (`d59fd09`).
- Effective abc over Q (Hall bound): cubic Thue equations are in NP. Polynomial Thue bounds: BLIN_2 is NP-complete (`5fae48f`).
- The level-two conjecture plus effective abc: ν(Z) = 3 and d(Z) = 2 (`57c2699`).

**Still open under every hypothesis of the lattice.** QS(4) Δ and sums of three cubes; under Heath-Brown's conjecture three cubes becomes decidable. Also open: H_3, the log-special core of BLIN_3, ν(Z) ≥ 4, H10(Q), Conjecture D\* and the Pythagorean calculus, the j = 0 half of the Euclidean layer versus G1, and every NP-hardness question for Mordell curves, Thue equations, S-units and perfect-power differences (no reduction found).

## Credits

Lagarias; Buchmann, Thiel and Williams; Birch; Heath-Brown; Bogomolov and Sommese; Granville; Poonen; Cassels and Manin (descent and Sha); Gross–Zagier, Kolyvagin; Tunnell; Elkies; Büchi and Vojta; Masser; Matiyasevich, Davis, Putnam and Robinson; Z.-W. Sun. Full credits are in each package. Repository packages are cited by commit and are informal and unaudited.
