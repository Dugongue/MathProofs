# The concurrence wall over tropical semifields and valued fields

**Status: informal, not independently audited.** No computation is used as proof. Conditional steps are named in the table.

The concurrence wall (index `ConcurrenceWallExtensionsIndex`, `c71dba9`; field-by-field form in `RelativeConcurrenceWallEveryField`, `133cec5`) says that realisability of point–line configurations over an infinite field K is equivalent to Th_∃⁰(K), the parameter-free existential theory of K, once point-degree reaches the universal range. This package asks what happens when the field is replaced by an idempotent semifield (the tropical semifield T_Γ = (Γ ∪ {−∞}, max, +)), and when tropical data are lifted to a valued field.

**Answer.** Over every tropical semifield the wall disappears: realisability is the same problem for every nontrivial ordered abelian group Γ, it lies in NP, and realisation spaces are polyhedral, so Mnëv universality fails. Over a valued field, tropical data with constant coefficients move the wall from the field to its **residue field**. With a coefficient field this is exact; in mixed characteristic it is one-way. For Q-valuated matroids over a Hahn field k((t^Q)), realisability is Turing-equivalent to Th_∃⁰(k).

The dividing line is idempotence of addition. Von Staudt coordinatisation needs additive cancellation. In T_Γ the only operations are max and addition in Γ, so every incidence condition becomes a disjunction of linear conditions.

## Results

| # | Statement | Status |
|---|---|---|
| A | **Tropical semantics has no wall.** Fix a finite point–line incidence structure with prescribed incidences, prescribed non-incidences and prescribed distinctness. Realisability in the tropical plane TP²(Γ) does not depend on the nontrivial ordered abelian group Γ. It is decidable and in NP for every point-degree. | proved |
| A′ | Every tropical realisation space is a finite union of relatively open rational polyhedral cones, modulo the lineality space. Mnëv universality therefore fails tropically: no tropical incidence gadget defines a non-semilinear relation, so no von Staudt gadget defines field multiplication. | proved |
| A″ | **Positive incidences carry no information tropically.** Every incidence structure with only positive incidences plus pairwise distinctness of points and of lines is realisable over every T_Γ with Γ ≠ 0, including non-partial-linear spaces (two lines through two common points). Tropical realisability is a different semantics, not a relaxation that detects the wall. | proved |
| B | **Residue inheritance.** Let (K, v) be a valued field with residue field k. If a matroid M is realisable over K with all basis Plücker coordinates of equal valuation (constant-coefficient tropicalisation), then M is realisable over k. The converse holds when K has a coefficient field k ↪ O_K, for example every henselian field of residue characteristic 0, k((t)), k((t^Q)) and Puiseux series. The converse fails in mixed characteristic: the Fano matroid over (Q_2, v_2). | proved |
| B′ | Hence, over such K, constant-coefficient tropical realisability of configurations is equivalent to Th_∃⁰(k) in the universal point-degree range (`133cec5`). The tropical wall sits at the residue field, not at K. | proved from `133cec5` |
| C | **Valuated matroids over Hahn fields.** For K = k((t^Q)) with k of characteristic 0 and computable, realisability of Q-valuated matroids over K is Turing-equivalent to Th_∃⁰(k). Examples: decidable for k = C, R, Q_p and finite-field residues in the char-p analogue; undecidable for k = Q (H10(Q) undecidable, Bhargava–Burungale arXiv 2611.16130, through `133cec5`). Over algebraically closed valued fields realisability is decidable (Robinson's ACVF). | lower bound proved; upper bound from Anscombe–Fehm (2016), read as a uniform reduction of Th_∃(K, O) to Th_∃(k) for equicharacteristic henselian fields |
| D | **Below the wall, tropically.** For every valued field with infinite residue field, a configuration of point-degree ≤2 has a constant-coefficient tropical realisation iff it is a partial linear space. The tangent-line witness of `db9d776` lifts. | proved |
| E | **Mixed characteristic.** Over (Q_p, v_p), constant-coefficient realisability is decidable: it is first-order over Q_p. Over (Q, v_p) it is ≤_T H10(Q); a matching lower bound is open. | proved; lower bound open |

## Dividing line

| Semantics | Where the wall sits |
|---|---|
| Field K (ring realisation) | Th_∃⁰(K) (`133cec5`) |
| Tropical semifield T_Γ (idempotent addition) | nowhere: NP and Γ-independent |
| Tropical data over a valued field (K, v), constant coefficients | Th_∃⁰(residue field) when a coefficient field exists; one-way in mixed characteristic |
| Q-valuated matroids over k((t^Q)) | Th_∃⁰(k) |

## Open questions

1. Is every finite partial linear space realisable in TP²(Γ) with exactly its incidences? If yes, problem A drops to a combinatorial test. Tabera's tropical Pappus results (stable versus non-stable intersections) bear on this.
2. Is tropical realisability with non-incidences NP-hard? The analogous prevariety problem is NP-hard (Theobald 2006).
3. A tropical Mnëv theorem: does every rational polyhedral fan arise, up to stable equivalence, as a tropical realisation space?
4. A lower bound for constant-coefficient realisability over (Q, v_p): is it equivalent to H10(Q)?
5. Residue fields with open walls, such as Q^ab, give open tropical walls over Q^ab((t^Q)) by C. Does any extra tropical (value-group) structure help there?

See `PROOF.md`.

## Credits

Speyer, *Tropical linear spaces* (SIAM J. Discrete Math. 2008); Dress–Wenzel valuated matroids; Baker–Bowler, matroids over hyperfields; Tabera, tropical constructive Pappus (IMRN 2005); Theobald, *On the frontiers of polynomial computations in tropical geometry* (J. Symbolic Comput. 2006); Grigoriev–Podolskii, tropical linear systems; Robinson, ACVF quantifier elimination; Anscombe–Fehm, *The existential theory of equicharacteristic henselian valued fields* (Algebra & Number Theory 2016); Ax–Kochen–Ershov; Mnëv; Sturmfels (1987); Bhargava–Burungale (arXiv 2611.16130). Earlier packages in this repository: `RelativeConcurrenceWallEveryField` (`133cec5`), `ConcurrenceTwoStratumFieldFreeAndFeasible` (`db9d776`), `ConcurrenceWallExtensionsIndex` (`c71dba9`), `HilbertTenthOverFieldsLaws` (`62fe6c4`).
