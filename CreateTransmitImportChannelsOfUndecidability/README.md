# Create, transmit, import: the three channels through which undecidability enters

**Status:** informal, not independently audited. Theorem 1 (transmission law) is proved from two cited ingredients, an upper-bound functor and a universality statement, and its instances are proved results of earlier packages. Theorem 2 (import law) is proved for finite-type commutative rings by combining earlier results, and shown false for finitely presented groups by a classical example. The channel classification is a sweeping observation with an instance table. Nothing here is Lean.

## Summary

Every undecidability result of the Manin programme that we have checked enters through one of three channels.

- **Create.** The base data are decidable, and the structure interprets the minimal ignition model (Z², +, C) of [BilinearReadOutIgnitionLaw](../BilinearReadOutIgnitionLaw/). Examples: free group glued onto Z², 𝔹[Z²], real continuous functions on R², entire functions of two variables. The result is always 0′ (Σ⁰₁-complete) or higher, never an intermediate degree.
- **Transmit.** The problem is many-one equivalent, uniformly in a base field or ring K, to the existential theory of K. The geometry or algebra adds nothing and removes nothing. Examples: the concurrence wall, Murphy's law, the conic wall, the left-unknown threshold, valuated matroids.
- **Import.** The degree is copied from an arbitrary set coded into infinitely many local types of the presentation (stalks, square classes, algebraic part). Examples: Pierce stalk rings R_Y, pseudo-finite F_X, PRC fields K_A, computable locally finite semilattices. Every Turing degree of a c.e. set occurs.

Three laws make this precise. Transmission is degree-exact (Theorem 1). Import needs infinitely many local types, which finite-type commutative rings never have but finitely presented groups can (Theorem 2). Creation is invisible to local data (Theorem 3).

---

## 1. Transmission law

**Setting.** A *realisation problem* assigns to each combinatorial input Γ (a configuration, a program of incidences, a valuated matroid, a bilinear system with r left unknowns) and each field K a set Real_Γ(K) of K-points of a scheme X_Γ.

**Theorem 1 (transmission).** Suppose:
- (U) *upper bound*: Γ ↦ X_Γ is a computable map to affine schemes of finite type over Z (finitely many integer polynomial equations); and
- (M) *Murphy universality*: there is a computable map f ↦ Γ_f from finite systems f of integer polynomials such that X_{Γ_f} ≅ G × Spec Z[t]/(f) over Z, with G a smooth scheme having a K-point for every infinite field K.

Then for every infinite field K the realisation problem over K is ≡_m Th_∃⁰(K), the positive-existential parameter-free theory of K, uniformly in K. In particular it is decidable iff Th_∃⁰(K) is. No realisation problem satisfying (U) and (M) has a wall of its own; it copies the base.

*Proof.* By (U), Γ ↦ "X_Γ(K) ≠ ∅" is an instance of Th_∃⁰(K). By (M), f has a K-point iff X_{Γ_f}(K) ≠ ∅, because G(K) ≠ ∅. Both maps are computable and independent of K. □

**Instances.**

| result (package, commit) | (U) | (M) | consequence |
|---|---|---|---|
| bounded point-degree ≤ 4 incidence configurations (BoundedDegreeConcurrenceUniversality, 60aced4; RelativeConcurrenceWallEveryField, 133cec5) | realisation spaces are incidence varieties | explicit K-independent reduction F ↦ S_F | Real_{≤4}(K) ≡_m Th_∃⁰(K). No wall over ACF, RCF, Q_p, F_q((t)) or Q^tr; ≡ H10 over number fields and Q^ab; over F_p(t) ≡ the open Th_∃⁰(F_p(t)) |
| one-assertion von Staudt programs in every rank (ModularCutConcurrenceWallInEveryRank, 5e724bc) and m-assertion programs (MurphysLawAtTheConcurrenceWall, d896afd) | same | realisations PGL₃ × Spec Z[t]/(f₁, …, f_m), over every ring | one non-constructive incidence carries all of Th_∃⁰(K) |
| one line–conic step of residual degree 2 (CurvedIncidenceWallAtTwo, 893b336) | same | PGL₃(k) × {f = 0} when the prime field has a non-square | ≡ H10(k); over quadratically closed k, (M) fails at two objects and the wall returns to 3 |
| Q-valuated matroids over k((t^Q)) (TropicalConcurrenceWall, 85a7245) | valuated realisation | residue-level universality | ≡_T Th_∃⁰(k): transmission from the residue field |
| integer bilinear systems with r left unknowns (FewLeftUnknowns, 62bb01f); base ring Z instead of a field, same argument | BLIN_r is a Z-point problem | BLIN_{n+1} contains H10 over Z in n unknowns | BLIN_r inherits every threshold of H10(Z) by unknown count. The r-threshold is H10's unknown threshold, shifted by one |
| realisation spaces of configurations over Q (Sturmfels 1987; InfiniteConcurrenceAnalyticalHierarchy, fd386c0, and ConcurrenceWallInTheTiersOfUndecidability, 55d3bf3, for the correction) | yes | Mnëv/Sturmfels | finite degree-3 realisability over Q is ≡ H10(Q), not unconditionally undecidable |

The H10 field laws are transmission along field maps rather than from a fixed base. Transparency: for algebraic K, Root(K) ≤₁ H10(K) ≤_e Root(K) (AlgebraicFieldsHilbertTenthSpectrum, dbed916). Local–global transfer: H10(K) ≡_tt LData(K) for pseudo-S-closed K (TameFieldsHilbertTenthTransfer, 8391868). Residue inheritance: H10(F) ≤_m H10(L) along a valuation of L with residue field F (HilbertTenthResidueCores, 6b99cfd). In each, a field-theoretic map carries the degree, and the synthesis HilbertTenthOverFieldsLaws (62fe6c4) shows that no single cutoff exists.

**Prediction.** Any further geometric realisation problem satisfying (U) and (M) is ≡ the open Th_∃⁰(F_p(t)) over F_p(t) and ≡ the open H10(Q^ab) over Q^ab. A proof of a wall at a specific level for such a problem, distinct from the base's, would contradict Theorem 1. So walls in transmitted problems are statements about when (M) first holds (the level of universality), never about decidability itself. This is the correct reading of the "concurrence degree three" headline: the wall is at the first level where (M) holds, which is 3 or 4 (60aced4).

## 2. Import law

**Theorem 2 (import needs infinitely many local types).**
- (a) Let R be a commutative ring of finite type over Z. Then H10 over R with coefficients is decidable if R is finite and 1-complete otherwise. No intermediate degree is imported.
- (b) Let R be a commutative ring with only finitely many Pierce stalk theories, and a uniformly decidable computable family of them. Then H10(R) is the join of the H10 degrees of the minimal stalk theories, and R imports nothing beyond its stalks.
- (c) With infinitely many stalk types, every degree Y is realised by a countable ring whose stalks are all uniformly decidable.
- (d) Finite presentation alone does not prevent import outside commutative algebra. There are finitely presented groups whose word problem has any prescribed c.e. Turing degree (Fridman 1962, Clapham 1964, Boone 1966). Their equations with constants contain the word problem, so this degree enters through the presentation.

*Proof.* (a) is HilbertTenthCompleteForFinitelyGeneratedRings (ca83cad) for infinite R; finite R is decided by search. (b) and (c) are PierceStalkTransferForManinBilinearSystems (8d8ed83), parts (B) and (A). (d): the equation w = 1 with no variables is an instance. □

So import is exactly "infinitely many local types". In commutative finite type, Noetherianity bounds the types (DiophantineLatticeOfFinitelyPresentedRings, a15279c: H10 of a Noetherian ring ≡ join over minimal connected components). In groups, the relators of a finite presentation can code infinitely many types.

**Instances of import.**

| result (package, commit) | local types coding the set |
|---|---|
| ring R_Y with stalks F_p over a sparse set of primes plus Q̄, H10 of degree exactly Y (8d8ed83) | which stalks occur |
| pseudo-finite F_X: H10 ≡_T X, every bounded fragment decidable, no model of Z (GaloisSourcesOfUndecidability, a996de0) | absolute Galois data |
| computable algebraic PRC field K_A ⊇ Q^tr with decidable Root and H10 ≡_T A (RootAndHilbertTenthDegreePairsOfFields, 698bc8d) | orderings and algebraic part |
| H10 over computable fields realises every c.e. degree (HilbertTenthDegreesOfComputableFields, 5f66670) | algebraic part |
| computable locally finite semilattice with Σ⁰₁-complete equations (SemilatticeRowGadgetNoGo, ca29aa3) | the presentation of the semilattice |
| fragment jumps at any prescribed level over PAC fields (96aad9b, c121a09) | bounded root sets |
| K_Y[T], K_Y = Q(√p : p ∈ Y): 1-complete H10 with a fragment of intermediate degree (FragmentDichotomyFailsForLinkedModels, 20443d5) | square classes. This is a mixed instance: the whole problem is created (Denef) and one fragment is imported |

## 3. Creation is invisible to local data

**Theorem 3.** In each creation instance below, every component, stalk or residue structure is decidable, and the whole problem is Σ⁰₁-complete or higher. So creation is detected by no local invariant: the join rule "decidable iff every component is" fails exactly at a gluing that produces (Z², +, C).

| result (package, commit) | decidable local pieces | what creates I₂ |
|---|---|---|
| F₂ ⊔ Z² (CliffordGluingCreatesBilinearHardness, 5840f41), and every torsion-free hyperbolic group glued along a basis-compatible map (BilinearReadOutIgnitionLaw, Prop. 5) | F_k (Makanin; Rips–Sela), Z² | cyclic centralisers + rank-2 shadow |
| 𝔹[Z²] (c817a36) | 𝔹, Z² | chain lemma + independent t, s |
| real C⁰, C^k, C^∞, C^ω, Nash on R^n, n ≥ 2 (RealFunctionRingsHilbertTenth, 22299be; 733a8cc) | R (Tarski); all one-dimensional restrictions (a16c5ec) | two-dimensional base: open target g > 0 + circle boundary data |
| O(Cⁿ), n ≥ 2, and the sandwich between Q[z₁, z₂] and C(C², C) (52eb7e9, 8ea4eab) | C (ACF); one-variable continuous ring (7baa59b) | cup product / theorem-of-the-cube lift |
| continuous germs at points of local dimension ≥ 3 (ContinuousGermProblemsAtSingularPoints, 3491b9e) | links of dimension ≤ 1 (4c0fc43) | two-dimensional link |

The push-down lemma (CliffordSemilatticeBackEnds, 654d426) is the converse inside virtually nilpotent components: without a gluing that creates I₂, the strong semilattice is decidable iff its components are.

## 4. The channel classification (sweeping observation)

**Observation.** Every undecidability theorem of the programme that we have checked is in exactly one channel, or is a composite. In a composite, created hardness occurs at the whole level and imported hardness inside a fragment (20443d5). The degree behaves as follows:
- created: always ≥ 0′, and Σ⁰₁-complete for c.e. problems;
- transmitted: equal to the degree of the base theory, uniformly;
- imported: any c.e. degree, and higher (Σ¹₁-type) only through infinite configurations or function-space witnesses. Those belong to the create channel lifted by an index shift (InstrumentTierMapForHilbertTenth, 62e9cc1, Axis B; InfiniteConcurrenceAnalyticalHierarchy, fd386c0).

**Conjecture 4 (channel completeness).** For every problem in the programme with finite-type commutative data, the degree is 0 or 0′. A degree strictly between them requires import, hence infinitely many local types. This is consistent with Theorem 2(a). It is open for fragments (the fragment dichotomy FD_fg of 20443d5, open even over Z) and for non-commutative finite-type data beyond groups.

**Relation to the instrument map.** InstrumentTierMapForHilbertTenth (62e9cc1) splits H10 hardness into Axis A (a coordinate-local single-copy pin, which ignites Σ⁰₁) and Axis B (an index-shift operator, which lifts to Σ¹₁). In the present terms, Axis A is the create channel's local mechanism and Axis B is its lift to infinite witnesses. Transmission and import do not appear in that map, because it studies function rings over a fixed decidable constant field.

## 5. Predictions

1. **O(C), one variable.** C is decidable and O(C) has no local types to import from, so if H10 over O(C) (with z named) is undecidable, the undecidability is created. By BilinearReadOutIgnitionLaw it then needs a rank-2 read-out. The available one-variable discrete read-outs (orders of zeros, winding numbers of units) give rank 1 per point, and Theorem 3 of that package bounds what they alone can do. This matches the known reduction: O(C) is undecidable if the exponential family {(c, e^{cz})} is Diophantine (ExponentialsAndTorusFibresOverEntireFunctions, 093ebd7), which would supply the second direction. Prediction (conjecture): every proof of undecidability for one-variable O(C) defines a second independent discrete read-out. Equivalently, Diophantine-ness of the exponential family is necessary as well as sufficient. No proof.
2. **Transmitted problems over F_p(t) and Q^ab** are ≡ the respective open base problems (Theorem 1). No configuration-level work can settle them.
3. **Non-commutative finite type.** Conjecture 4 fails for finitely presented groups by Theorem 2(d). We predict it also fails for finitely presented non-commutative rings, by coding a Boone–Clapham group into a group ring. We have not checked that coefficient equations in the group ring see the word problem at the right degree.

## Open questions

1. Conjecture 4 for fragments (FD_fg over Z).
2. Is there a natural (not constructed) problem in the programme of intermediate c.e. degree?
3. Prediction 1 for O(C).

## Credits

Mnëv and Sturmfels for universality of realisation spaces; Fridman, Clapham and Boone for word problems of arbitrary c.e. degree; Denef; Makanin; Rips–Sela; Tarski; Anscombe–Fehm; Fehm and coauthors for Q^tr; Koymans–Pagano; Bhargava–Burungale (arXiv 2611.16130). Programme packages cited by name and commit.
