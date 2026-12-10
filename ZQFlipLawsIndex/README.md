# ℤ/ℚ flips: laws, phase diagrams and a vetted catalogue (index)

**Status:** informal, not independently audited. This index summarises six packages and adds no new proofs beyond the consistency checks in `Proof.md`. Inputs treated as proved throughout: Bhargava–Burungale (ℤ is Diophantine in ℚ, arXiv 2611.16130; totally real fields, arXiv 2612.08971), Koymans–Pagano (arXiv 2412.01768), MRDP.

## The question

Rank-two matrix completion is decidable (NP-complete) over ℤ and undecidable over ℚ. This is the reverse of the familiar pattern, in which ℝ is decidable (Tarski) and ℤ is not (Matiyasevich). Which other problems flip like this? What general laws govern when ℤ and ℚ flip? And can the "phase diagram" of decidability over number systems and size parameters be made precise?

## Packages

| package | main theorem in one line |
|---|---|
| **ZVersusQFlipCatalogue** | Vetted table of every genuine flip found (F1–F7), the controls, the reverse flips after Bhargava–Burungale, and verdicts on four circulating examples. |
| **UnitDilationLaw** | A linear algebraic group over a number field that has a torus acting by an infinite character on a commutative unipotent subgroup (condition (SD)) interprets the field. Over ℤ every such scale is ±1. So DP flips for Aff, B₂, SL₂, GL₂, PGL₂ and isotropic ternary SO(q), but never in higher rank. |
| **DiophantineSetsOverSubringsOfQ** | X ⊆ ℕ is Diophantine over ℤ[S⁻¹] iff X is enumeration reducible to S, so H10(ℤ[S⁻¹]) ≅ K_S. This gives an MRDP theorem for every ring between ℤ and ℚ. |
| **PhaseDiagramOfSubringsOfQ** | Sandwich law: S ≤ P(R_S) ≤ K_S for every existential problem that sees units. The decidable region is countable, null and meagre, and its boundary is the whole Cantor axis. Decidability is non-monotone along ℤ ⊂ R ⊂ ℚ. Triple points occur in the (rank, terms) plane. |
| **AdelicCompactnessLawForBoundedEquations** | A box on ℚ gives a decidable bounded problem iff it bounds every place (iff it has bounded height). With the archimedean box, every ℤ[U⁻¹] with U ≠ ∅ has Box ≡ H10, so ℤ is the only decidable point. Height-bounded problems are NP-complete over every subring. In rational dynamics, height is space. |
| **ScaleSetsAndTheMasterFlipLaw** | Flips are read off a scale set: units (M1) or boxes (M2). Both are {0, ±1} over ℤ, and they have different boundaries on the subring axis. Rank-2 completion over ℤ_(7) is undecidable. Rings finitely generated as abelian groups never flip. No two-key "iff" law holds without a class restriction. |

## The laws

**Law 1: the units law (M1).** UnitDilationLaw (Theorem B, Proposition D); ScaleSetsAndTheMasterFlipLaw (Theorems 2.2, 2.4).
Over ℚ a torus stretches a unipotent coordinate by a group of scales containing all N-th powers. The rational stretches then rebuild multiplication, via an equational dilation lemma and a Waring-type sum. Over ℤ the scales are ±1, because a lattice can only be stretched by ±1. Over an intermediate ring R the invariant is not whether R^× is finite. It is whether units generate R additively in boundedly many steps:
- if every element is a difference of two units (semilocal rings whose residue fields are not too small, e.g. ℤ_(p)), the ring is interpreted and the problem is undecidable;
- for ℤ[1/S] with S finite, the units are infinite but additively sparse (S-unit theorem). The unit-gate fragment is then decidable, while Aff(ℤ[1/S]) is open, at least as hard as linear S-unit equations.

**Law 2: the compactness law (M2) and its correction.** AdelicCompactnessLawForBoundedEquations (Theorems 2.1, 2.5, 3.1, 4.1, 5.1).
Bounded problems over ℤ are finite searches. Over ℚ, a box at one place is not compact in the adelic sense. Density plus an irrational real point (the nonzero gadget with g = (w² − 13)(w² − 17)(w² − 221)) rebuilds all of ℚ from the box. Measured by height, i.e. at all places, the flip disappears: both sides are NP-complete for equations and PSPACE-complete for piecewise-affine dynamics. **M2 is an artefact of the metric. M1 is intrinsic.**

**Law 3: two keys over a scalar ring.** ScaleSetsAndTheMasterFlipLaw (Theorem 1.1, Theorem 5.1); ExistentialTransmissionTheorem.
A rank-2 free Λ-module with the read-out v ∈ Λu pe-interprets the ring Λ. A forward flip happens when the ℚ-structure reads a scale set that rebuilds ℚ (the key over Λ = ℚ) while the ℤ-structure reads its finite shadow {0, ±1}. In M2 the ℤ-side loses key 1, since everything is finite. In M1 it loses key 2, since the read-out becomes v = ±u. Proved for the two scale-set families. For algebraic-group, box and one-term constructions it is conjectured to be the only source of forward flips (Conjecture 5.2). It is false for arbitrary uniform constructions: undecidability can be imported without either key (Theorem 4.1).

**Law 4: no forward flip for rings.** ScaleSetsAndTheMasterFlipLaw (Theorem 3.1).
If A is finitely generated as an abelian group and D(A) is decidable, then A² is finite (Garreta–Miasnikov–Ovchinnikov), so A ⊗ ℚ has zero multiplication and is decidable. Forward flips need non-ring structure: a torus inside a group, a partial structure (a box), or a one-term interface (rank-2 completion, single-commutator systems).

**Law 5: reverse flips have collapsed.** ZVersusQFlipCatalogue (Proposition D).
Since ℤ is Diophantine in ℚ, no reverse flip survives for full Diophantine problems. The surviving ones are in fragments too small to absorb the degree-4 definition: LP vs ILP, and ax² + by = c.

## The phase diagram, made precise

- **Ring axis (2^P, R_S = ℤ[S⁻¹]).** The yes/no phase has no geometry. For every unit-sensitive existential problem the decidable region is countable with boundary equal to the whole axis (PhaseDiagramOfSubringsOfQ, Theorem B). The geometry lives in degrees: S ≤ P(R_S) ≤ K_S, both ends attained, and every degree ≥ 0′ occurs on the H10 fibre (DiophantineSetsOverSubringsOfQ).
- **Where the two mechanisms sit in the sandwich.** Height-bounded equations attain the bottom (≡_T S). Archimedean-bounded equations attain the top (≡_m K_S) for every S ≠ ∅, and are decidable at S = ∅ only (AdelicCompactnessLawForBoundedEquations, Theorem 2.5, Proposition 4.2).
- **Non-monotonicity.** Linear systems are D/U/D along ℤ ⊂ R_S ⊂ ℚ for any noncomputable S. The H10 degree along ℤ ⊂ R_{P∖K} ⊂ ℚ is 0′, 0″, 0′ (PhaseDiagramOfSubringsOfQ, Theorem C).
- **Different boundaries for M1 and M2.** The boxed scale set becomes undecidable at the first inverted prime. The unit scale set stays decidable for every finite S and becomes undecidable for cofinite S whose non-inverted primes are ≥ 7 (ScaleSetsAndTheMasterFlipLaw, Theorems 2.1, 2.2, 2.4).
- **Rank and terms axes.** The boundaries are sharp. Over ℤ, the cells (rank 1, one term) P, (rank 2, one term) NP-complete and (rank 1, two terms) undecidable meet at a triple point, assuming P ≠ NP (PhaseDiagramOfSubringsOfQ, Theorem E). The ring direction has codimension 0. The rank and terms directions are discrete.

## Rank-2 completion along the subring axis (current state)

| R | rank 2 |
|---|---|
| ℤ | NP-complete |
| ℤ[1/S], S finite nonempty | open (the unit-gate fragment is decidable, so "units always embed" gives nothing) |
| R_S, S infinite co-infinite | open |
| semilocal R_S, non-inverted primes all ≥ 7 (e.g. ℤ_(7)) | **undecidable (new: ScaleSetsAndTheMasterFlipLaw, Corollary 2.3)**; previously residue fields ≥ 8 were needed |
| semilocal with 2, 3 or 5 not inverted (ℤ_(2), ℤ_(3), ℤ_(5)) | open |
| ℚ | undecidable |

## Vetted catalogue (summary of ZVersusQFlipCatalogue)

| | flip | mechanism |
|---|---|---|
| F1 | rank-2 completion | M1 |
| F2 | single-commutator systems in the Heisenberg group | M1 (one-term bilinear interface) |
| F3 | partial cross-Gram data of the hyperbolic plane | M1 |
| F4 | equations in Aff, B, SL₂, GL₂ (and ℤ_(p), p ≥ 5) | M1 |
| F5 | line reachability in P¹ under a matrix semigroup (SL₂(ℤ) decidable; det ±p generators undecidable, preprint) | M1 + M3 |
| F6 | polynomial systems in a box | M2 + M4 (vanishes under height) |
| F7 | piecewise-affine reachability in a box, d = 2 | M2 (vanishes under height) |

The non-flips include 2 × 2 mortality (the same problem over ℤ and ℚ), linear loop termination, a single quadratic equation, and the Diophantine problems of GL_n, SL_n (n ≥ 3) and higher-rank Chevalley groups. F5 is the only case in which denominators (M3) make ℚ harder, and there M3 is M1 seen through the p-adic valuation.

## Verdicts on the outside list

1. **Piecewise-affine maps.** Half wrong. d = 2 is undecidable over ℚ. d = 1 is **open**, not undecidable. The ℤ-side is decidable only because of the box. Under a height bound both sides are PSPACE-complete.
2. **Bounded polynomial systems.** The conclusion is correct and the stated reason is wrong. y ↦ 2y/(1 + y²) maps ℚ *into* the box and is two-to-one, with a non-surjective image. What works is a map from the box *onto* ℚ with an irrational pole. Under bounded height the flip vanishes.
3. **(ℝ, +, <, ℤ) vs (ℝ, +, <, ℚ).** False. Both are decidable. The second is a dense pair (van den Dries).
4. **"Linear loop termination with fractional parts", citing arXiv 2611.06562.** Misattributed. That paper proves undecidability of 2 × 2 integer mortality, which does not flip. The flip it does contain is F5.

## New results across the six packages (as claimed by their authors; all unaudited)

- Theorem B of UnitDilationLaw ((SD) ⇒ the field is interpreted by equations), and the undecidability of DP(SL₂(ℚ)), DP(B₂(ℚ)), DP(Aff(ℚ)), DP(SL₂(ℤ_(p))) (p ≥ 5).
- MRDP over every ℤ[S⁻¹] in terms of enumeration degree; the complement law; HTP-complete = total. Miller's conditional measure theorems become unconditional.
- The sandwich law; a decidable region with full boundary; D/U/D chains; the Aff⁺ row; triple points.
- Box(ℤ[U⁻¹]) ≡_m H10(ℤ[U⁻¹]) for every U ≠ ∅; the adelic compactness law; height-bounded NP-completeness on every subring; height = space for rational dynamics.
- Two keys over any scalar ring; the two scale-set boundaries; rank-2 completion over ℤ_(7) undecidable; no forward flip for rings f.g. as abelian groups; a flip without keys.
- Catalogue: boxed H10(ℚ) via an explicit surjection; one-dimensional integer piecewise-affine reachability with interval pieces is decidable; the rank-one group lemma; reverse flips collapsed.

## Prior art

Bhargava–Burungale; Koymans–Pagano; Matiyasevich–Robinson–Davis–Putnam; Garreta–Miasnikov–Ovchinnikov (1805.02573); Shlapentokh (nonzero elements Diophantine); Miller and Kramer–Miller (the HTP operator on 2^P); Eisenträger–Miller–Park–Shlapentokh; Dahmani–Guirardel; Diekert–Elder; Bunina–Myasnikov–Plotkin; Myasnikov–Sohrabi; Shitov (rank-3 completion); Potapov–Semukhin; Diekert–Potapov–Semukhin; Koiran–Cosnard–Garzon; Ghahremani–Kelmendi–Ouaknine; van den Dries; Hieronymi; Mahler, Baker, Evertse–Győry (S-unit equations); Northcott; Tarski; Conway; Minsky. A correction: Kharlampovich–López–Myasnikov (1903.10068 v3) withdrew the general decidability of DP(BS(1, k)); only quadratic equations are proved decidable. The rank-two packages already in this collection are RankTwoIntegerMatrixCompletionIsDecidable, RankTwoRationalMatrixCompletionIsUndecidable, RankTwoCompletionAndTheUnitsOfTheRing and ExistentialTransmissionTheorem.

## Open cells

1. **ℤ[1/p].** DP(BS(1, p)), DP(Aff(ℤ[1/p])), DP(SL₂(ℤ[1/p])) and rank-2 completion over ℤ[1/p]. Does a single unit suffice? For |S| ≥ 2, deciding Aff(ℤ[1/S]) would decide linear S-unit equations.
2. **Small residue fields.** UGATE and rank-2 completion over ℤ_(2), ℤ_(3), ℤ_(5).
3. **Infinite co-infinite S.** Unit scale structures, Aff⁺ and COMPL₂. This is a question in additive number theory: are bounded signed sums of S-units cofinal?
4. **Anisotropic groups.** DP(SL₁(D)(ℚ)) and DP(SO₃(ℚ)) for anisotropic forms. M1 is unavailable there, and the master conjecture predicts no forward flip.
5. **Real quadratic O_K.** Aff(O_K) contains a Sol lattice, and DP for Sol groups is open.
6. **Dimension one.** Rational piecewise-affine reachability on [0, 1], unbounded and height-bounded.
7. **ℤ[i] ⊂ ℚ(i).** Is this a reverse flip? It needs H10(ℚ(i)).
8. **Master flip law.** Conjecture 5.2 of ScaleSetsAndTheMasterFlipLaw for algebraic-group, box and one-term constructions.

## Assessment

Both of the user's intuitions are confirmed, and both need correcting. Genuine ℤ-decidable/ℚ-undecidable flips exist, and they all come from one of two places. The first is the unit group: ℤ cannot stretch, while ℚ stretches by every nonzero factor and thereby rebuilds multiplication. This is intrinsic, and it already happens at ℤ_(p) and ℤ_(7), which are not fields. The second is boxes: finite in ℤ, infinite in ℚ. This is an artefact of measuring rationals at only one place, and it disappears under the arithmetic height. The "bizarre phase boundary" is real but has to be stated in degrees, not in yes/no. In the yes/no picture, every unit-sensitive problem has a decidable region that is a countable dense set of rings, so the boundary fills the whole ring axis. In degrees, everything is squeezed between S and K_S. Non-monotone chains (D/U/D) and every degree above 0′ are realised. In the rank and terms directions the boundary is sharp, with a P/NP-complete/undecidable triple point. The most important open problem is the ℤ[1/p] layer. There the units are infinite but additively sparse, and the question coincides with the well-known open Diophantine problem of BS(1, p). The weakest links are unaudited same-collection inputs, chiefly the rank-2 completion packages, the semilocal Theorem 2 there, and the F5 preprint, together with the effective S-unit input to the finite-S decidability theorem.

## Credits

Every author listed under prior art. The six packages indexed here were produced together and cross-checked against each other's notes.
