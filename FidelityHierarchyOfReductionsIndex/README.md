# The fidelity hierarchy of reductions — index

Status: informal, not independently audited.

## The question
A study of a Σ¹₁ "compiler" (D. Ganz, Hexagon 2612.00734) found that compiling a problem into a ring transferred nothing usable. Diagnosis: the usual hierarchies rank *problems* by the complexity of the yes/no question. The bridges that actually solved problems preserve the *structure of the solution space*. Proposal: rank *reductions* by fidelity n, meaning preservation of the n-truncation of the solution space uniformly in the instance. There are three strengths of uniformity (pointwise, effective, natural) and a structure axis (∞⁺) for group, Galois and measure data. This index collects one study of the foundations and four test cases.

## Overall verdict
**Partly. The hierarchy works as a classifier and a no-go generator, not as a solver.**
- **The definitions are a renaming.** They are fibrewise homotopy-type-theory truncation. Level −1 is many-one reducibility, level 0 is parsimonious reducibility, and natural fidelity is fibrewise equivalence of families.
- **At the computability level, finite-type problems collapse.** Fidelity-n reducibility is exactly inclusion of n-spectra, and pointwise fidelity equals effective fidelity.
- **Pointwise fidelity also collapses on homotopy-discrete torsors.** Williams' problem is an example. So the induced or natural version must be taken as primary.
- **What survives is the following:**
  - the structure axis (genuine vs Borel), which is decisive for hyperfiniteness and for Galois twists;
  - the split between pointwise and effective fidelity for c.e. solution spaces. For example, MRDP at fidelity 0 is exactly Matiyasevich's single-fold question;
  - natural strictness examples at every level;
  - a family of honest no-gos for whole classes of bridges.
- **No open problem was solved.** In each case study the remaining difficulty turned out to be one of the following, none of them a truncation level:
  - effectivity (Williams);
  - a length or metric axis (Andrews–Curtis);
  - genuine rational points (inverse Galois);
  - the topological position of ℕ in ℤ̂ (Skolem);
  - faithfulness of the measure bridge (hyperfiniteness).

## Packages
| Package | Content | Status | sha |
|---|---|---|---|
| FidelityHierarchyOfReductionsFoundations | Rigorous definitions, settling indexing, structure (genuine vs Borel), naturality and transfer direction. One-way transfer and its correct converse ("recoded fidelity"). Conservation (universal targets satisfy no tier-n constraint). Natural strict separations: SAT→3COL is fid −1 and no fid-0 reduction exists; colourings up to renaming; real quadrics; Joyal species. Exact comparison with prior notions | PROVED (elementary); the definitions are a renaming | bd1036c7cb631398fd3b81a3d4f0762df8bf30fc |
| FidelityReducibilityArithmeticalComplexityAndBlindness | n-equivalence of finite simplicial sets is Σ⁰₁. Finite type: pointwise ⟺ spectrum inclusion ⟺ effective, and the relation is Π⁰₂-complete. Degree lattices L(E_n): level 0 ≅ c.e. sets, level 1 not. For c.e. presentations, pointwise fid ∞ does not give effective fid 0. MRDP vs single-fold. Certification–discrimination blindness, which contains the Andrews–Curtis tier-blindness | PROVED; fid-0 MRDP and fid-0 Σ¹₁ compiler OPEN | 58a0aabc7ff825c3ca843ae882d25852601d7cca |
| SizeBoundsForStrongShiftEquivalenceAreComponentStability | Decidability of SSE over ℤ₊ ⟺ effective stabilisation of π₀ of the size filtration of Wagoner's complex. The tier-1 analogue fails over {0,1}, and over ℤ₊ it is equivalent to finite generation of Aut/Simp | PROVED modulo Williams/Wagoner; CORRECTION of the "Π₁-finiteness" guess | 1b11f301cc7005872d09f4d224d405873f653e92 |
| FidelityOfTheBridgesForWilliamsProblem | Index shift for path spaces. Pointwise collapse on primitive pairs. Fidelity table of the known bridges, with SSE(R)→SE(R) at fid −1 ⟺ NK₁(R) = 0. The complete obstruction is a relative H₁ cocycle, and Kim–Roush sgc₂ is one such cocycle | PROVED modulo cited theorems | 7ad2aadf3bf77567a345ff3ecb4c0444cb11988f |
| AndrewsCurtisMovesInTheFidelityHierarchy | The homotopy bridge is never fid 0 and is fid −1 iff AC holds. Out(F_n) acts on AC classes. Handlebody bridge fibre-constancy. The 3-manifold bridge is a tier −1 backward map. Metric no-go. CORRECTION: the "4-manifold bridge" is 3-dimensional | PROVED / CORRECTION | cf5db170af4d173d349a8089877ea09d55cc4ca6 |
| HurwitzSpacesAndTheFidelityOfTheInverseGaloisBridge | The stack bridge is an equivalence. The coarse bridge is fid −1 and not 0 for (ℤ/2, 2). Twist no-go: P¹ vs conic, a natural genuine-vs-Borel example. Homological stability transfers 𝔽_q counts and component counts, never ℚ-points | PROVED (one row modulo recalled results) | 865783e3c0bcee2e0037dfa3288af357408e4d13 |
| MeasureHyperfinitenessIsPiOneOneCompleteAndTheMissingCertificate | Measure-hyperfiniteness is Π¹₁-complete. HYP = MHYP would settle the union problem and Weiss's question. Forgetful tiers are totally blind. CORRECTION: cost and ℓ²-Betti numbers are structured tier-0 invariants | PROVED; one equivalence conditional on an open problem | ce756405df51cbeb4d5dd0dfbc49f8c2df529496 |
| SkolemProblemTierCollapseAndProfiniteBlindness | Deciding, counting and locating zeros of a linear recurrence are Turing-equivalent. The p-adic bridge is lax tier 0. Profinite blindness no-go: yes- and no-instances are p-adically inseparable at finitely many primes | PROVED; NO-GO | fe6d66d8aaf9c331214d8897ace74a4cc0ca3fc5 |

## Where the hierarchy earns its existence
1. **Structure axis.** Hyperfiniteness (forgetful tiers are blind, the measure bridge carries everything) and the Galois twist no-go in inverse Galois are the two cases where the genuine-vs-Borel distinction does real work.
2. **No-go theorems for classes of bridges:**
   - conservation for universal targets;
   - certification–discrimination blindness (Andrews–Curtis at all tiers);
   - profinite blindness for Skolem;
   - homological stability never yields ℚ-points.
3. **Natural strictness:**
   - SAT→3COL;
   - coarse vs stack Hurwitz;
   - SSE({0,1})→SSE(ℤ₊), which is fid −1 and not 0;
   - colourings up to renaming.

## Where it does not
- Finite-type problems at the computability level, where everything reduces to spectrum inclusion.
- Discrete solution sets (Skolem).
- Problems whose residual difficulty is effectivity, length or genuine points.

## Open cells
- Williams' stabilisation modulus.
- Finite generation of Aut/Simp.
- Out(F_n)-triviality on AC classes.
- A length-filtered fidelity theory.
- HYP = MHYP.
- Fidelity-0 MRDP for the halting set.
- A fidelity-0 Σ¹₁ compiler.
- Resource-bounded degree structure for n ≥ 1.

## Credits
The run started from the Σ¹₁ compiler of D. Ganz, Hexagon 2612.00734. Results here were obtained with AI assistance; the prior art is credited in each package.
