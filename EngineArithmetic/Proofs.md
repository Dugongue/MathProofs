# Finding all 41 proofs

[Andrew Sutherland's verification report](https://math.mit.edu/~drew/alpoge-anon-claude/) covers the 15 Lean projects of Levent Alpöge, an anonymous collaborator and Claude. The [source index](https://math.mit.edu/~drew/alpoge-anon-claude/source/index.html) gives 14 archives. All 14 hashes were checked against the [MIT manifest](https://math.mit.edu/~drew/alpoge-anon-claude/source/tarballs.sha256) for this guide. The earlier December 7 statements alone do not contain the proofs.

**How to read the table.** Start with the published name, then open the indicated file under `Arithmetic/project-XX/src/Statements/`, substituting the project label for XX. The part link downloads the archive containing the bridge file. For the rest of a project use the second table. The bridge identifies the definitions and assembles the final theorem or a named part. Follow its imports within that project. A repeated identifier in a different project can refer to a different object.

The last column counts distinct local source modules reached from the bridge, including the bridge itself, by matching line-leading import statements and retaining modules in the same source tree. These figures measure reading scope. An imported module can contain many unused results. Only checking elaborated terms can establish exact theorem dependencies.

| Statement | Project | Proof file | Part | Local modules |
| --- | --- | --- | --- | ---: |
| `AbcInequalityFields` | 13 | `AbcInequalityFieldsProved.lean` | [12](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part12of14.tar.gz) | 3,173 |
| `AbcInequalityRationals` | 11 | `AbcInequalityRationalsProved.lean` | [11](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part11of14.tar.gz) | 2,511 |
| `AbcInequalityRelative` | 02 | `AbcInequalityRelativeProvedB.lean` | [4](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part4of14.tar.gz) | 3,475 |
| `AbcInequalityRelative` | 13 | `AbcInequalityRelativeProvedA.lean` | [12](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part12of14.tar.gz) | 3,163 |
| `ArtinHolomorphy` | zeros | `ArtinHolomorphyProved.lean` | [12](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part12of14.tar.gz) | 6,392 |
| `BogomolovMiyaokaYau` | 02 | `BogomolovMiyaokaYauProved.lean` | [4](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part4of14.tar.gz) | 8,257 |
| `BombieriLangConjecture` | 01 | `BombieriLangConjectureProvedB.lean` | [2](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part2of14.tar.gz) | 3,418 |
| `BombieriLangConjecture` | 05 | `BombieriLangConjectureProvedA.lean` | [7](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part7of14.tar.gz) | 3,503 |
| `BombieriLangHeights` | 04 | `BombieriLangHeightsProvedA.lean` | [6](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part6of14.tar.gz) | 6,203 |
| `BombieriLangHeights` | 05 | `BombieriLangHeightsProvedC.lean` | [7](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part7of14.tar.gz) | 3,503 |
| `BombieriLangHeights` | 09 | `BombieriLangHeightsProvedD.lean` | [10](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part10of14.tar.gz) | 4,235 |
| `BombieriLangHypersurface` | 04 | `BombieriLangHypersurfaceProved.lean` | [6](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part6of14.tar.gz) | 5,859 |
| `ClassGroupsAndFields` | 11 | `ClassGroupsAndFieldsProved.lean` | [11](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part11of14.tar.gz) | 3,011 |
| `DedekindConjecture` | zeros | `DedekindConjectureProvedC.lean` | [12](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part12of14.tar.gz) | 6,402 |
| `DedekindConjecture` | zeros | `DedekindConjectureProvedE.lean` | [12](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part12of14.tar.gz) | 6,402 |
| `EffectiveFaltings` | 02 | `EffectiveFaltingsProved.lean` | [4](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part4of14.tar.gz) | 3,873 |
| `EffectiveFaltingsCosets` | 05 | `EffectiveFaltingsCosetsProved.lean` | [7](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part7of14.tar.gz) | 3,876 |
| `EffectiveMordell` | 03 | `EffectiveMordellProved.lean` | [5](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part5of14.tar.gz) | 3,648 |
| `EffectiveMordellSharp` | 03 | `EffectiveMordellSharpProvedA.lean` | [5](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part5of14.tar.gz) | 2,963 |
| `EffectiveMordellSharp` | 06 | `EffectiveMordellSharpProvedB.lean` | [8](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part8of14.tar.gz) | 4,263 |
| `EffectiveRidout` | 03 | `EffectiveRidoutProved.lean` | [5](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part5of14.tar.gz) | 3,003 |
| `EffectiveRoth` | 11 | `EffectiveRothProved.lean` | [11](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part11of14.tar.gz) | 2,564 |
| `EffectiveShafarevich` | 02 | `EffectiveShafarevichProved.lean` | [4](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part4of14.tar.gz) | 3,268 |
| `EffectiveSubspace` | 11 | `EffectiveSubspaceProved.lean` | [11](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part11of14.tar.gz) | 2,716 |
| `ErdosSzemeredi` | 03 | `ErdosSzemerediProved.lean` | [5](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part5of14.tar.gz) | 3,736 |
| `ExtendedRiemannHypothesis` | zeros | `ExtendedRiemannHypothesisProvedB.lean` | [12](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part12of14.tar.gz) | 3,707 |
| `FourTermEquation` | 12 | `FourTermEquationProvedA.lean` | [11](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part11of14.tar.gz) | 3,282 |
| `FueterPolyaConjecture` | 05 | `FueterPolyaConjectureProvedB.lean` | [7](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part7of14.tar.gz) | 4,149 |
| `FueterPolyaConjecture` | 07 | `FueterPolyaConjectureProvedA.lean` | [8](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part8of14.tar.gz) | 3,800 |
| `FueterPolyaExplicit` | 03 | `FueterPolyaExplicitProved.lean` | [5](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part5of14.tar.gz) | 3,008 |
| `HeightConjecture` | 03 | `HeightConjectureProved.lean` | [5](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part5of14.tar.gz) | 6,211 |
| `LangSilvermanConjecture` | 01 | `LangSilvermanConjectureProved.lean` | [2](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part2of14.tar.gz) | 9,943 |
| `MordellPlaneCurves` | 11 | `MordellPlaneCurvesProved.lean` | [11](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part11of14.tar.gz) | 2,696 |
| `PolynomialValues` | 07 | `PolynomialValuesProvedA.lean` | [8](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part8of14.tar.gz) | 3,800 |
| `PolynomialValues` | 07 | `PolynomialValuesProvedB.lean` | [8](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part8of14.tar.gz) | 3,818 |
| `SerreUniformityQuestion` | 04 | `SerreUniformityQuestionProvedWB.lean` | [6](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part6of14.tar.gz) | 3,993 |
| `SerreUniformityQuestion` | 06 | `SerreUniformityQuestionProvedWA.lean` | [8](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part8of14.tar.gz) | 4,255 |
| `SerreUniformityQuestion` | 07 | `SerreUniformityQuestionProvedWD.lean` | [8](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part8of14.tar.gz) | 3,480 |
| `SerreUniformityQuestion` | 08 | `SerreUniformityQuestionProvedWC.lean` | [9](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part9of14.tar.gz) | 3,446 |
| `ShafarevichVarieties` | 01 | `ShafarevichVarietiesProvedA.lean` | [2](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part2of14.tar.gz) | 5,781 |
| `ShafarevichVarieties` | 01 | `ShafarevichVarietiesProvedB.lean` | [2](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part2of14.tar.gz) | 7,391 |
| `SharpMordellConjecture` | 02 | `SharpMordellConjectureProved.lean` | [4](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part4of14.tar.gz) | 7,575 |
| `SkolemPositivity` | 03 | `SkolemPositivityProved.lean` | [5](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part5of14.tar.gz) | 2,869 |
| `SkolemProblem` | 03 | `SkolemProblemProved.lean` | [5](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part5of14.tar.gz) | 3,109 |
| `SzpiroConjecture` | 05 | `SzpiroConjectureProvedA.lean` | [7](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part7of14.tar.gz) | 4,558 |
| `SzpiroConjecture` | 10 | `SzpiroConjectureProvedB.lean` | [10](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part10of14.tar.gz) | 4,074 |
| `SzpiroConjectureSharp` | 01 | `SzpiroConjectureSharpProvedF.lean` | [2](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part2of14.tar.gz) | 4,466 |
| `SzpiroConjectureSharp` | 10 | `SzpiroConjectureSharpProvedQ.lean` | [10](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part10of14.tar.gz) | 4,074 |
| `TorsionConjecture` | 01 | `TorsionConjectureProved.lean` | [2](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part2of14.tar.gz) | 6,566 |
| `UniformBombieriLang` | 04 | `UniformBombieriLangProved.lean` | [6](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part6of14.tar.gz) | 6,043 |
| `UniformMordellCount` | 08 | `UniformMordellCountProved.lean` | [9](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part9of14.tar.gz) | 3,740 |
| `UniformMordellCountSharp` | 03 | `UniformMordellCountSharpProvedC.lean` | [5](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part5of14.tar.gz) | 4,249 |
| `UniformMordellCountSharp` | 08 | `UniformMordellCountSharpProvedM.lean` | [9](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part9of14.tar.gz) | 3,739 |
| `VojtaConjecture` | 06 | `VojtaConjectureProved.lean` | [8](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part8of14.tar.gz) | 5,087 |
| `ZilberPinkConjecture` | zilber-pink | `ZilberPinkConjectureProvedC.lean` | [14](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part14of14.tar.gz) | 12,518 |
| `ZilberPinkHeights` | zilber-pink | `ZilberPinkHeightsProvedC.lean` | [14](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part14of14.tar.gz) | 12,525 |

## Archive map

| Project | All parts containing source | Source files under `src` |
| --- | --- | ---: |
| 01 | [1](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part1of14.tar.gz), [2](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part2of14.tar.gz) | 13,129 |
| 02 | [2](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part2of14.tar.gz), [3](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part3of14.tar.gz), [4](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part4of14.tar.gz) | 11,459 |
| 03 | [4](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part4of14.tar.gz), [5](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part5of14.tar.gz) | 8,043 |
| 04 | [5](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part5of14.tar.gz), [6](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part6of14.tar.gz) | 7,806 |
| 05 | [6](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part6of14.tar.gz), [7](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part7of14.tar.gz) | 7,093 |
| 06 | [7](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part7of14.tar.gz), [8](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part8of14.tar.gz) | 6,154 |
| 07 | [8](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part8of14.tar.gz) | 4,787 |
| 08 | [8](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part8of14.tar.gz), [9](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part9of14.tar.gz) | 4,667 |
| 09 | [9](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part9of14.tar.gz), [10](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part10of14.tar.gz) | 4,236 |
| 10 | [10](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part10of14.tar.gz) | 4,077 |
| 11 | [10](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part10of14.tar.gz), [11](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part11of14.tar.gz) | 3,435 |
| 12 | [11](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part11of14.tar.gz) | 3,283 |
| 13 | [11](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part11of14.tar.gz), [12](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part12of14.tar.gz) | 3,176 |
| zeros | [12](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part12of14.tar.gz) | 6,525 |
| zilber-pink | [12](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part12of14.tar.gz), [13](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part13of14.tar.gz), [14](https://math.mit.edu/~drew/alpoge-anon-claude/source/Arithmetic_part14of14.tar.gz) | 12,611 |

## Three routes into the mathematics

* For rational abc, start with project 11 and [follow the weighted constraints and prime selection](Rational.md). The same chapter gives a separate reduction using the effective subspace theorem.
* For Skolem, start with project 03 and [follow the residue split](Sequences.md). The [jet argument](Jets.md) uses another part of the same project.
* For the four-term equation, project 12 separates supports before applying its height argument. [The polynomial extension](Polynomial.md) counts solutions by support and depth over prime fields.

The upstream environment uses Lean 4.34.1 and Mathlib revision `d13f23b7`. Sutherland reports kernel acceptance for all 41 statements, with resource limits in some additional checkers. The intended interpretation of each formal statement is a separate mathematical question. The independent Lean supplements use Lean 4.33.0. The source map and written arguments do not claim an independent rebuild of the 15 upstream projects.
