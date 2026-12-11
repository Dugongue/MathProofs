# Fixed families of varieties and moving invariants

Status: informal, not independently audited. Theorem 1 is proved modulo Poonen, arXiv 0712.1782, Theorem 1.3 (opened), together with Bhargava–Burungale (ℤ is Diophantine in ℚ, arXiv 2611.16130). Theorem 2 is proved in full. Theorem 3 is proved modulo the standard effectivity of p^k-Selmer groups (cited by name, not opened). Propositions 4–5 are conditional on the named hypotheses.

## The question

Can a single fixed geometric object over ℚ carry a universal decision problem in arithmetic geometry? Candidates are a fixed variety whose fibres, quadratic twists or base changes have rational points exactly along a computably enumerable pattern, and a fixed curve family whose Mordell–Weil ranks, or a fixed surface family whose Picard numbers, encode one. In the language of LocalityAndTheFixedObjectHierarchy: which arithmetic families are *programmable*?

## Answer in one table

| Fixed object, varying datum | Programmable (all c.e. sets)? | Status |
|---|---|---|
| fibres Y_{(e,n)} of one regular projective variety Y → (ℙ¹)² over ℚ; question: Y_{(e,n)}(ℚ) ≠ ∅ | **yes** | Theorem 1 (Poonen + Bhargava–Burungale) |
| quadratic twists V^{(d)} of one affine variety with an involution; question: V^{(d)}(ℚ) ≠ ∅, equivalently a ι-anti-invariant point over ℚ(√d) | **yes** | Theorem 2 (proved) |
| one elliptic family E_t, or one abelian variety over a computable family of number fields; question: rank ≥ k | **no**, unless infinitely many members have Sha[p^∞] infinite for every prime p | Theorem 3 (descent) |
| families whose fibres are curves; question: rational point | no, under the curve-layer hypothesis | Proposition 4 |
| families of Châtelet surfaces; conics; quadrics | no (decidable uniformly) | Proposition 4(b), modulo cited theorems |
| geometric Picard numbers of a family of surfaces | no, whenever Néron–Severi groups are computable (e.g. under the Tate conjecture) | Proposition 5 |

So in arithmetic geometry, fixed-object universality lives exactly in the *existence of rational points on higher-dimensional varieties*. Every **moving invariant** (rank, Sha-controlled descent data, Picard number) is computable fibre by fibre under the standard finiteness conjectures. A universal fixed family of moving invariants would therefore refute one of those conjectures.

## Theorems

**Theorem 1 (one fixed proper family).** There is a regular projective variety Y over ℚ and a morphism q : Y → ℙ¹ × ℙ¹ such that for all e, n ∈ ℕ:

  the fibre q^{−1}(e, n) has a ℚ-point ⟺ n ∈ W_e.

So for this one family the index-set table holds: "only finitely many fibres over the line e × ℕ have rational points" is Σ⁰₂-complete, "cofinitely many" is Σ⁰₃-complete, and so on. The same holds over every totally real number field (Bhargava–Burungale, arXiv 2612.08971). One fibre coordinate alone gives a fixed family over ℙ¹ whose set of fibres with rational points over ℕ is Σ⁰₁-complete.

**Theorem 2 (one fixed variety, quadratic twists).** There is an affine variety V over ℚ with an involution ι, and an injective computable map c : ℕ² → {squarefree integers ≥ 6}, such that the twist V^{(d)} of V by ι and ℚ(√d)/ℚ satisfies

  V^{(c(e,n))}(ℚ) ≠ ∅ ⟺ n ∈ W_e.

Equivalently: V has a point P over ℚ(√c(e, n)) with σ(P) = ι(P) iff n ∈ W_e. Also V(ℚ) = ∅.

**Theorem 3 (ranks are moving invariants).** Let (A_t, K_t)_{t∈ℕ} be a computable family of abelian varieties A_t over number fields K_t, for instance the fibres of an elliptic surface over integer points, or one fixed elliptic curve over a computable family of fields. If for all but finitely many t there is some prime p (depending on t) with Sha(A_t/K_t)[p^∞] finite, then t ↦ rank A_t(K_t) is computable. Consequently, if {t : rank A_t(K_t) ≥ 1} is not computable, and in particular if it is Σ⁰₁-complete, then **infinitely many A_t have Sha[p^∞] infinite for every prime p simultaneously**.

**Proposition 4 (curves and rationally connected fibres).**
(a) Assume the curve-layer hypothesis CH: there is an algorithm deciding whether a curve over ℚ (any, possibly affine or singular) has a rational point. CH follows from finiteness of Sha for Jacobians together with computability of Faltings sets, by CurveLayerMovingInvariantsAndBrauerFiniteness. Then every family whose fibres over the ports have dimension ≤ 1 has a decidable answer set. So universal fixed families need fibre dimension ≥ 2.
(b) Unconditionally, families of conics, of quadrics, and of Châtelet surfaces have decidable answer sets, uniformly. Quadrics: Hasse–Minkowski. Châtelet surfaces: the Brauer–Manin obstruction is the only one (Colliot-Thélène–Sansuc–Swinnerton-Dyer, as cited in Poonen 0712.1782 §6), and it is effectively computable for them (cited by name, not opened). Under Colliot-Thélène's conjecture (Brauer–Manin is the only obstruction for rationally connected varieties) and effectivity of that obstruction, the same holds for all families of smooth projective rationally connected varieties.

**Proposition 5 (Picard numbers).** If there is an algorithm computing the geometric Néron–Severi rank of a smooth projective variety over a number field (Poonen–Testa–van Luijk give one under the Tate conjecture; cited by name, not opened), then for every family the function t ↦ ρ(X_t ⊗ ℚ̄) is computable. In particular no fixed family realises a non-computable set as a Picard-jump locus over ℤ-points. Through the Lefschetz (1,1) theorem the same applies to Hodge classes of type (1,1).

## Corollary table

| Prior result | Relation |
|---|---|
| Poonen, arXiv 0712.1782, Thm 1.1 and 1.3 (opened): rational points on regular projective varieties are as hard as on arbitrary varieties | Theorem 1 is the fixed-family form, with Bhargava–Burungale |
| Bhargava–Burungale 2611.16130: H10(ℚ) undecidable | Theorem 1: undecidability is carried by one family of proper varieties |
| FixedObjectUniversalityForDecisionProblems, FixedMatroidUniversality (fixed objects: CW pairs, lattices, matroids) | Theorems 1–2 add arithmetic geometry: proper families and quadratic twists |
| CurveLayerMovingInvariantsAndBrauerFiniteness, CurveLayerTowerLawForFunctionFields | Proposition 4(a): the curve layer is not programmable under CH. Universality lives in dimension ≥ 2 |
| BilinearInterfacesOverArbitraryRings (partial height-pairing data on one rational elliptic surface are universal) | contrast with Theorem 3: *pairing data with unknowns* are programmable, while *ranks* are not unless Sha misbehaves |
| Classical p-descent; Goldfeld-type rank statistics | Theorem 3 makes "rank families are computable under Sha finiteness" uniform over a family |

## What is new

1. A single proper (regular projective) family over ℚ whose fibrewise rational-point existence realises every c.e. set, with the index-set consequences.
2. The twist form: one fixed variety, varying only the quadratic twist.
3. The **moving-invariant no-go**: ranks and Picard numbers of fixed families can be programmable only if Sha or Tate fails infinitely often. So the arithmetic veil can be pierced only through points on varieties of dimension ≥ 2 (conditionally on CH), never through moving invariants.

## Open questions

1. **Fibre dimension 2.** Is there a fixed family of surfaces over ℚ that is programmable? Equivalently, up to the reduction of Theorem 1, is the existence of rational points on surfaces over ℚ undecidable? It cannot be done with conics, quadrics or Châtelet surfaces (Proposition 4(b)). Under the Brauer–Manin conjectures for K3 surfaces (Skorobogatov) and rationally connected surfaces, it could only be done with surfaces of Kodaira dimension 1 or 2, or with surfaces for which Brauer–Manin is known to be insufficient (Skorobogatov's bielliptic surface, cited by name).
2. **Varying number fields.** For a fixed variety V over ℚ, is {d squarefree : V(ℚ(√d)) ≠ ∅} ever Σ⁰₁-complete? By Weil restriction it is always c.e., and Theorem 2 gives the anti-invariant version. The full version needs a Diophantine definition of ℚ in ℚ(√d) that is uniform in d.
3. **Projective twists.** Can Theorem 2 be made smooth projective? This needs an ι-equivariant version of Poonen's construction.

## Credits

B. Poonen (arXiv 0712.1782); M. Bhargava and A. Burungale (2611.16130, 2612.08971); Davis, Putnam, Robinson, Matiyasevich (DPRM); J.-L. Colliot-Thélène, J.-J. Sansuc, P. Swinnerton-Dyer (Châtelet surfaces); A. Kresch and Yu. Tschinkel (effectivity of the Brauer–Manin obstruction); B. Poonen, D. Testa, R. van Luijk (computing Néron–Severi groups); J. W. S. Cassels, E. Schaefer, M. Stoll, J. Cremona, T. Fisher, C. O'Neil, D. Simon (descent); A. Skorobogatov.
