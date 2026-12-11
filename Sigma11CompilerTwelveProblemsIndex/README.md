# Twelve open problems through the Σ¹₁ compiler: index

**Status: informal, not independently audited.** This is an index of twelve packages that test, problem by problem, a proposed method for twelve famous problems:

1. extract the infinite existential witness, ∃f ∈ ℕ^ℕ ∀n R(f, n);
2. compile R into Diophantine equations over a Σ¹₁-complete ring (entire functions on ℂ² with z_j and e^{2πiz_j}, from D. Ganz, Hexagon 2612.00734; big Witt vectors with Frobenius/Verschiebung; sequence rings);
3. apply geometry (Nevanlinna theory, rigidity, p-adic Hodge theory) to the compiled system.

The pasted list claimed a "Σ¹₁ / Π¹₁ logical signature" for all twelve problems.

**No problem was solved. All twelve remain OPEN** (the Normal Moore Space Conjecture was already known to be ZFC-independent).

## Headline findings

- **Step 1 is the content.** Every one of the twelve problems is mislabelled by the "Σ¹₁/Π¹₁" signature.
  - Nine are arithmetical: Π⁰₁ to Π⁰₃.
  - The Invariant Subspace Problem is Π¹₂, but Shoenfield-absolute.
  - Qualitative Corona is Π¹₁ (with bounds, Π⁰₃).
  - The hyperfiniteness problems are Σ¹₂/Π¹₃, with graphic groups at Π¹₄.
  - The Normal Moore Space Conjecture is not projective at all.
- **Step 2 found genuine Σ¹₁ content in only two places.** Unrestricted infinite Galois towers have a Σ¹₁ upper bound and are Π⁰₃-hard. Schanuel's conjecture has an exact characterisation by explicit existential sentences in the compiler ring. Everywhere else, Montel- or Tychonoff-type compactness, uniqueness or computability of the witness, or a finite certificate collapses the witness.
- **Step 3 never decided a problem.** The packages prove why: barriers from compactness, many-one degree preservation, simple-homotopy invariance, Mostowski absoluteness, and a CH-sensitivity barrier.
- **The new mathematics is in the attacks on the problems themselves.** Highlights:
  - abelian profinite realisability over ℚ is Π⁰₃-complete;
  - Grothendieck–Katz reduces to P¹∖{0,1,∞} over ℚ;
  - DML: point-hitting is decidable iff DML is effective;
  - SSE is decidable iff there is a computable size bound;
  - the finite-dimensional core of ISP is Σ⁰₂-complete;
  - the split between Ax-provable and SC-hard tuples is exactly "the span contains a nonzero constant";
  - Drużkowski non-injectivity is a cubic kernel equation;
  - Corona(Ω × D) gives bounds on Ω;
  - bounded ACC ⇔ ACC + Magnus decidability, plus an AK(3) correction;
  - hyperfiniteness is Π¹₁-hard, and a Π¹₁ certificate exists iff FSV Question 0.1 holds, which would solve the union problem;
  - (S)NMSC is equivalent to no L(ℝ)-statement.

## Table

| # | Problem | True hierarchy position (proved) | Compiler verdict | Best new result | Package | sha |
|---|---|---|---|---|---|---|
| 1 | Inverse Galois (incl. profinite / Shafarevich) | per group Σ⁰₁; IGP and regular IGP Π⁰₂; Shafarevich's conjecture Π⁰₂; towers with finite S Π⁰₁; general towers Π⁰₃-hard, ≤ Σ¹₁ | only unrestricted towers keep Σ¹₁ content; hardness barrier otherwise | abelian profinite A is Gal(K/ℚ) iff each A_ℓ/cl(tors) is procyclic; realisability of computable abelian profinite groups is Π⁰₃-complete | AbelianGaloisTowersAndTheHierarchyOfInverseGaloisProblems | 4423720c76275cac480078b8270db828959dbc51 |
| 2 | Sha finiteness / p-divisible towers | Sha[p^∞] finite Σ⁰₁; "Sha finite" Σ⁰₂ uniformly; "always finite" Π⁰₃; the infinite-branch tree is finitely branching (König), so CORRECTION of Σ¹₁ | compact side of the Witt dichotomy; no Σ¹₁ content | Σ⁰₂ criterion via Selmer ranks for p > N | TateShafarevichFinitenessIsSigmaTwo | 759d4baf0932f2247c9bfc3b72341733e59707c4 |
| 3 | Grothendieck–Katz p-curvature | hypothesis Σ⁰₂, conclusion decidable; GK is Π⁰₂ | Witt/Frobenius hook NO-GO (detects nilpotence, not vanishing) | GK over number fields ⇔ GK on P¹∖{0,1,∞} over ℚ; rank-one density-one variant false over K ≠ ℚ, true over ℚ in genus 0 | PCurvatureConjectureReducesToTheThreePuncturedLineOverQ | 8d7bb21c21a72df74fd4c9e8ebb8b7ebd1a42c84 |
| 4 | Schanuel / functional analogues | SC Π⁰₃ (earlier campaign); "functional Schanuel" = Ax 1971, proved (CORRECTION); uniform Ax is Π⁰₂ and DCF₀-decided | SC ⇔ no explicit linear-size existential Ψ_{n,V} holds in the compiler ring; Nevanlinna growth NO-GO | splitting theorem: Ax decides exactly the tuples whose ℚ-span has no nonzero constant; SC over O(U) ⇔ SC | SchanuelConjectureInsideTheAnalyticCompilerRing | 6ddb3de8621b3e63fb556602e17ee0da308993ac |
| 5 | Jacobian / Dixmier | JC(n,d) is an ACF₀ sentence, so JC is Π⁰₁; DC(n,d) Σ⁰₁ unconditionally and decidable with Bavula's bound, so DC is Π⁰₁ | nothing to compile (unique computable witness) | Drużkowski kernel equation s + A((3γ²+s²)∘s) = 0; square-cone criterion | JacobianAndDixmierConjecturesArePiZeroOne | cedd5bdaa264c316659a63f306efb695f1b07f25 |
| 6 | Corona in ball / polydisc | qualitative Π¹₁ and absolute; bounded Π⁰₃ | Montel compactness cap; no genuine Σ¹₁ witness | Corona(Ω × D) ⇒ uniform bounds on Ω; polydisc ladder makes "Corona(Dⁿ) ∀n" a single Π⁰₃ sentence | CoronaProblemInTheBallAndPolydiscLogicalForm | ff79db53af7482466e018e34252fa75c68e1b6e0 |
| 7 | Dynamical Mordell–Lang | per instance Σ⁰₂; uniform DML Π⁰₃; apparent Π¹₁ collapses (CORRECTION) | NO-GO / not applicable (p-adic interpolation is the real geometry) | on DML classes closed under powers and shifts: point-hitting decidable ⇔ effective DML; linear case ≡ Skolem | DynamicalMordellLangArithmeticalPositionAndEffectivity | dfd023fedef03c3cb670b9920c5f163605bbf7da |
| 8 | Williams' problem (SSE) | SSE over ℤ₊ is Σ⁰₁ (CORRECTION of Σ¹₁); not known decidable or complete | nothing to compile | SSE decidable ⇔ computable size bound (modulo Williams decomposition); ℤ^d SFT conjugacy (d ≥ 2) Σ⁰₁-complete | StrongShiftEquivalenceArithmeticalPosition | 895200b2e58795a4550f49ec104f26aefe5c7ece |
| 9 | Invariant subspace problem | Π¹₂ on ℓ², Shoenfield-absolute | NO-GO; weak compactness reaches only power-compact T | finite-dim/finite-codim invariant subspace core is Σ⁰₂-complete on computable weighted shifts | InvariantSubspaceProblemLogicalFormAndArithmeticalCore | 1ba33d27ee51843a5aed8251f4543ed10ed3d425 |
| 10 | Andrews–Curtis | Π⁰₂ (stable version too); single AK(n) Σ⁰₁ | NO-GO: Σ⁰₁ family, MRDP only; simple-homotopy barrier | bounded ACC ⇔ ACC + Magnus decidability, bound beats every tower; ACC ⇔ every presentation AC-equivalent to a thickenable one; CORRECTION: AK(3) neither AC- nor stably AC-trivial on record (2024 stable claim withdrawn) | AndrewsCurtisConjectureLogicalFormAndStatusOfAkThree | 870c601035f26e2cb37df7e82e8754a003c5b25a |
| 11 | CBERs: union problem, Weiss, Borel boundedness, graphic groups | hyperfiniteness Σ¹₂ and Π¹₁-hard; Weiss(Γ) Σ¹₂ (forcing-immune); conjectures Π¹₃; "every Polish group graphic" (Arant–Kechris–Lutz) Π¹₄ | NO Σ¹₁ representation; Π¹₁ certificate ⇔ FSV Q0.1 ⇒ union positive | Π¹₁-hardness reduction; Weiss passes to subgroups; union reduces Weiss to f.g. groups; [E_∞ Borel bounded] ⇒ union ⇐ [HYP Π¹₁] | HyperfinitenessProblemsInTheProjectiveHierarchy | 6fa4a2d56d5e9c54c5a4887dfc3480bc0a496cae |
| 12 | Normal Moore Space / projective partitions | NMSC Π₂ over all sets; separable NMSC ⇔ no uncountable Q-set (Π²₂); "Σ¹_n sets Ramsey" Π¹_{n+3} | NO-GO (proved): compiled systems are Mostowski-absolute | CH-sensitivity barrier: CH-decided φ equivalent to an L(ℝ)-statement must be ZFC-provable; hence (S)NMSC equivalent to no projective statement | NormalMooreSpaceConjectureIsNotAProjectiveStatement | d096e6c9953b05d979dabc148a52ee3aace9c94c |

## Corrections to the pasted list (with proofs in the packages)

SSE is Σ⁰₁, not Σ¹₁. Jacobian and Dixmier are Π⁰₁. "Functional Schanuel" is Ax's theorem. The Sha "infinite branch" is a finitely branching Π⁰₁ tree. DML for all complex points collapses to Π⁰₃. AK(3) is not known AC-trivial, and its announced stable triviality was withdrawn. Polynomial-growth Weiss is due to Jackson–Kechris–Louveau. For hyperbolic groups only the boundary actions are known hyperfinite. NMSC is not projective. Shoenfield excludes forcing-independence, not Gödel-independence, of Σ¹₂/Π¹₂ sentences.

## Status note on the Invariant Subspace Problem

Row 9 treats the Invariant Subspace Problem for Hilbert space as open, and the package [InvariantSubspaceProblemLogicalFormAndArithmeticalCore](../InvariantSubspaceProblemLogicalFormAndArithmeticalCore) is written under that convention. A negative answer has been announced with a machine-checked Lean proof (repository `anthropics/formal-math`, folder `isp-hilbert-spaces`; its formal statement is the standard one: separable infinite-dimensional complex Hilbert space, closed subspace, neither zero nor everything). Three earlier packages in this repository, [InvariantSubspaceCrossovers](../InvariantSubspaceCrossovers), [InvariantSubspaceCrossoversII](../InvariantSubspaceCrossoversII) and [InvariantSubspacesManinLens](../InvariantSubspacesManinLens), build on that announced counterexample. The proof was not re-checked here. Nothing in row 9 depends on which way the problem goes: the Π¹₂ form, Shoenfield absoluteness, the Σ⁰₂-complete finite-dimensional core and the weak-compactness barrier hold either way. If the announcement stands, the status in row 9 should read "resolved negatively", and the Π¹₂ sentence is false.

## Where the Σ¹₁ method genuinely bites

1. Infinite towers in inverse Galois theory: Σ¹₁ upper bound, Π⁰₃ lower bound, exact position open.
2. Schanuel's conjecture: an exact equivalence with an explicit family of existential sentences in the compiler ring.
3. Hyperfiniteness: the method at full strength (a Π¹₁ certificate) is *equivalent* to an open descriptive-set-theory question, FSV Question 0.1.

## Most likely wrong (collected)

- The Williams decomposition, Bell–Ghioca–Tucker, Kato–Trihan, Iwasawa's criterion, Garnett's interpolation bounds and several set-theory classics (Fleissner, Nyikos, Bing/Heath, Martin–Solovay) are cited from memory, not re-opened.
- The relativisation of the O(ℂ²) compiler used in the ring form of the hyperfiniteness equivalence is only sketched.
- The stable status of AK(3) rests on the authors' retraction; the 2002 step was not re-derived.
- Corona Theorem 2 effectivity bookkeeping might need one more quantifier at the Π⁰₂ level.

## Open cells

General tower realisability (arithmetical or Σ¹₁-complete?); Sha finite Σ⁰₁ over number fields?; GK with density-one hypothesis in higher rank; finite-order witnesses for SC failure; existential definability of 2πi in (O(ℂ²), exp, z₁, z₂); square-cone closure for general Drużkowski A; Corona(B_{n+1}) ⇒ BC(B_n)?; point-hitting for one nonlinear map of 𝔸^d; decidability of SSE; Borel complexity of transitive contractions; Magnus's triviality problem; a non-simple-homotopy AC invariant; FSV Problem 5.2; whether "all Polish groups graphic" is ZFC-decided; the consistency strength of NMSC.

## Credits

D. Ganz, Hexagon 2612.00734 (analytic Σ¹₁-completeness). All other mathematics is credited inside the individual packages. Informal, not independently audited.
