# Menelaus frames and the abelian row

Status: informal, not independently audited.

## Question

Restrict planar point–line schemes to *frames*:
- **Menelaus schemes**: all points on the sides of a declared triangle, all lines transversal;
- **additive frames**: all points on three declared concurrent lines.

Their coordinates are the multiplicative group K^* and the additive group K⁺. Does either alone carry the field-type wall of the Desargues theorem?

## Answer

No. Each alone is linear algebra (up to roots of unity). Gluing the two groups brings the field back.

| | Statement | Status |
|---|---|---|
| Prop 1.1 | Menelaus schemes are realisable in P²(K) iff the corresponding 3-node frame scheme is K^*-realisable (Menelaus' theorem). Additive frames are linear systems over K⁺. | proved |
| Thm 2.1 | Decision procedure for conj-Th_∃⁰ of abelian groups: torsion-free (P, independent of the group), torsion-free ⊕ bounded torsion (reduces to the torsion part), infinite elementary abelian (P). | proved |
| Cor 2.2 | Additive frames and FRAME_{K⁺} are in P for every infinite K. | proved |
| Cor 2.3 | FRAME_{K^*}, and Menelaus schemes, are in P when μ(K) = {±1} (ℚ, ℝ, real fields, ℚ₂, ℚ₃, F₃(t)) or μ(K) = 1. FRAME_{K^*} is NP-complete when μ(K) is finite of order ≥ 3, and NP-hard when μ(K) is infinite. | proved |
| Prop 3.1 | AGL₁(K) = K⁺ ⋊ K^*: conj-Th_∃⁰ ≡ Th_∃⁰(K) for every infinite K. So frame schemes over the affine group at dart degree 3 carry the full field. | proved |

## Relation to the Desargues Δ = 3 theorem

Over ℝ, point degree 3 is ∃ℝ-complete, but its Menelaus and additive sub-classes are in P. The field-type wall needs both coordinate structures interacting:
- in the plane, through configurations that leave the frame (Desargues, von Staudt);
- in frame geometries, through a non-abelian gain group, either AGL₁(K) (conjugation scales translations) or H₃(K) (the commutator multiplies; HeisenbergFramesAndTheWallAtThree).

This is the abelian, "locally modular" row of the trichotomy: no wall, because the theory itself is linear.

## Prior art

- Menelaus' theorem; Dowling geometries Q_n(K^*) as frame matroids of K^*-gain graphs.
- Lift matroids of K⁺-gain graphs (Zaslavsky).
- B. H. Neumann's covering lemma; Prüfer–Baer on bounded pure subgroups; Szmielew's analysis of abelian groups.
- NP-completeness of m-colouring (Karp, m ≥ 3).

## Open

1. Menelaus schemes over ℂ on 3 nodes, with no torsion forced: NP-hard?
2. AGL₁(K) frames at degree 2.
3. A planar point–line model of AGL₁(K)-frames.

## Credits

Menelaus of Alexandria; T. A. Dowling; T. Zaslavsky; B. H. Neumann; H. Prüfer, R. Baer; W. Szmielew; R. M. Karp; G. Desargues.
