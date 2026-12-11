# Announced Alpöge statements assumed jointly × the Manin programme, round two: index

**Status: informal, not independently audited.**

**Label.** Given the announced Alpöge statements (Dec 2026; proofs not public), used jointly as listed per package. Derivations are proved. Results marked "unconditional" use no announced input.

This round attacks the cells that AnnouncedStatementsJointlyAssumedManinProgrammeIndex left open:
- non-split Cartan levels;
- a theorem that needs both ERH and Subspace;
- infinite algebraic fields;
- locally trivial twists in K₀(Var);
- the logical status of the conjunction.

## Packages (12)

| # | Package | Statements | Main theorem | Score |
|---|---|---|---|---|
| 1 | [UniformAdelicGaloisIndexOverFieldsOfBoundedDegree](../UniformAdelicGaloisIndexOverFieldsOfBoundedDegree/) | 33; 33 + 20 | The adelic Galois index of every non-CM elliptic curve over every field of degree ≤ d is ≤ I(d). I(d) is computable given 20. Non-split/ramified Cartan levels are uniformly bounded, closing the round-one cell | 6.5 |
| 2 | [UniformTorsionOverAbelianClosuresOfBoundedDegreeFields](../UniformTorsionOverAbelianClosuresOfBoundedDegreeFields/) | 33 (+ 20) | #E(K^ab)_tors ≤ (π²/6)J(d) for non-CM E; points of order N have degree ≥ (6/π²)N²/I(d), and the exponent 2 is sharp | 6 |
| 3 | [EffectiveProgramBForGaloisImagesUnderAnnouncedStatements](../EffectiveProgramBForGaloisImagesUnderAnnouncedStatements/) | 33 + 14 / 20 / 23 | Over ℚ the sporadic j-invariants form a finite computable set; analogues for every degree d; per-field counts | 6 |
| 4 | [UnitEquationsOverNumberFieldsInTheInputAreInNPAndCoNP](../UnitEquationsOverNumberFieldsInTheInputAreInNPAndCoNP/) | 1 + 13 | S-unit equations over a field given in the input lie in NP ∩ coNP. In 13's linear heights, 13 bounds the search; ERH (1) certifies the unit group. Neither statement suffices alone | 6 |
| 5 | [LocallyTrivialTwistOfAGenusSeventeenCurveOverTheRationals](../LocallyTrivialTwistOfAGenusSeventeenCurveOverTheRationals/) | unconditional | An explicit genus-17 curve over ℚ with a twist that is everywhere locally but not globally isomorphic; a non-nilpotent class of Ш_K₀(ℚ) | 6 |
| 6 | [BrodyHyperbolicityIsSigmaTwoAndTheRemainingAnnouncedClauses](../BrodyHyperbolicityIsSigmaTwoAndTheRemainingAnnouncedClauses/) | about the conjunction | Brody hyperbolicity over ℚ̄ is Σ⁰₂; logical-complexity table for all remaining clauses; four redundancies among them | 5 |
| 7 | [TorsionOverFieldsOfBoundedLocalDegreeAndIsotropicReduction](../TorsionOverFieldsOfBoundedLocalDegreeAndIsotropicReduction/) | 33 + 23; structural part unconditional | Uniform elliptic torsion over infinite Galois fields of bounded local degree at one prime. A converse shows a global input of this kind is necessary | 5 |
| 8 | [DivisionHullPointsOverTheCMCompositumUniformly](../DivisionHullPointsOverTheCMCompositumUniformly/) | 32 + 23; 32 + 28 | Rank-free uniform count of points of C(K·ℚ^CM) in the division hull of J(K); same on hyperbolic subvarieties | 5 |
| 9 | [ThreeTermExponentialUnitSystemsAreNPCompleteWhenSixIsAUnit](../ThreeTermExponentialUnitSystemsAreNPCompleteWhenSixIsAUnit/) | 13 (membership only) | Three-term exponential unit systems are NP-hard if 6 is a unit or ζ₃ ∈ O (unconditional), and in P if the unit group is {±1} | 5 |
| 10 | [FixedFieldSUnitAndThueMahlerEquationsWithPrimesInTheInputAreDeterministic](../FixedFieldSUnitAndThueMahlerEquationsWithPrimesInTheInputAreDeterministic/) | 13; 1 + 13 | Over a fixed field with the primes in the input: ZPP given 13, deterministic FP given 1 + 13 | 4.5 |
| 11 | [GaloisSmallPointsOfBoundedDegreeOnHyperbolicSubvarieties](../GaloisSmallPointsOfBoundedDegreeOnHyperbolicSubvarieties/) | 31 + 23; 31 + 28 | Rank-free count of bounded-degree points near the division hull | 4.5 |
| 12 | [NonImplicationBarriersForTheAnnouncedConjunction](../NonImplicationBarriersForTheAnnouncedConjunction/) | about the conjunction | No non-implication from the conjunction is a ZFC theorem. Forcing cannot separate the arithmetical targets. The Π⁰₁ core has PA's provably recursive functions | 4 |

## What round two settles

- **Non-split Cartan.** Closed. The joint step uses finiteness of bounded-degree points across all fields at once (gonality plus Faltings on W_e), where round one only counted points over a single field.
- **ERH + Subspace.** Two genuinely joint complexity theorems (packages 4 and 10): 13 bounds the search and 1 certifies or derandomises it.
- **Infinite fields.** The conjunction gives uniform torsion over K^ab, over fields of bounded local degree and over K·ℚ^CM. It gives no point-finiteness for curves over any infinite field.
- **K₀(Var).** Locally trivial nontrivial twists of genus ≥ 2 curves exist over ℚ itself (genus 17).

## Still open

- The size of I(d): a tower now, polynomial conjecturally.
- Elkies' question for X₀*(N) with ω(N) unbounded.
- Abelian varieties of dimension ≥ 2: no large-image statement among the 41.
- Ranks, Schanuel and special varieties.
- The least genus of a locally trivial twist over ℚ.
- Whether hereditary general type is decidable.
- Signs of sparse exponential sums.

## Most likely wrong

- Packages 4, 9 and 10 rest on Theorem A of LinearHeightUnitEquationsAndTheSubspaceComplexityMap (derived from 13, unaudited).
- The effectivity chain in package 1 cites explicit Jacobian presentations and height comparisons by name.
- Several logical-complexity rows are shape-level readings of the statements.
- The ineffective core of package 1 may be folklore (Arai, Cadoret–Tamagawa for fixed ℓ).

## Credits

The announced statements are by L. Alpöge (Dec 2026; statements only). Opened inputs: Lombardo (arXiv 1403.3813), Grenié–Molteni (1607.02430), Belabas–Friedman (1305.0035), Hidalgo–Kontogeorgis–Leyton-Álvarez–Paramantzoglou (1409.3063). Cited by name: Abramovich, Faltings, Frey, Serre, Buchmann, Rónyai, Hell–Nešetřil, Brody, Moret-Bailly, Gao–Ge–Kühne.
