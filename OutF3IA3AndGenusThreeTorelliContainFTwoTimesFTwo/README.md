# Out(F₃), IA₃ and the genus-three Torelli group contain F₂ × F₂

Status: informal, not independently audited. Full proofs in `Proof.md`. Self-score: 4.5/10. This package is mainly a **correction** to SubgroupMembershipIsUndecidableInAutF2AndOutF3 (9a88048, part of Top-20 item 9). It also records the membership thresholds for the Torelli-type subgroups.

## Summary

The package 9a88048 claimed that undecidable subgroup membership in Out(F₃) was new, and said it had not settled whether F₂ × F₂ embeds in Out(F₃). It does, by an explicit and elementary subgroup. Fix a, b, c as a basis of F₃ and let L = ⟨a, b⟩. The automorphisms

  φ_{u,v}: a ↦ a, b ↦ b, c ↦ u c v   (u, v ∈ L)

form a copy of F₂ × F₂ in Aut(F₃). It meets Inn(F₃) trivially, so it embeds in Out(F₃). When u, v range over [L, L] it lies in IA₃, and it still contains F₂ × F₂. The Aut(F₃) version of this subgroup is the one used by Bogopolski–Martino–Ventura (arXiv 0712.3104). By Mikhailova, Out(F₃) therefore has undecidable membership for classical reasons. The Out(F_n) threshold (n ≥ 3) of 9a88048 is not new.

What survives of 9a88048: Aut(F₂) (equivalently B₄/Z(B₄)), where F₂ × F₂ is not known to embed and the pentagon route is needed. The fixed-subgroup and free-generation forms also survive.

## Results

| # | Statement | Status |
|---|---|---|
| Prop 1 | {φ_{u,v}} ≅ F₂ × F₂ in Aut(F₃); it injects into Out(F₃); with u, v ∈ [L, L] it lies in IA₃ and its image lies in the Torelli subgroup IO₃ of Out(F₃), and it still contains F₂ × F₂ | PROVED (elementary) |
| Cor 2 | Membership is undecidable (Mikhailova) in Out(F_n) for n ≥ 3, in IA_n and IO_n for n ≥ 3. It is decidable in IA₂ = Inn(F₂) ≅ F₂ and in IO₂ = 1. So the thresholds are n ≥ 3 for IA_n and IO_n | PROVED |
| Prop 3 | F₂ × F₂ embeds in the Johnson kernel K(S_g) ≤ I(S_g) for every g ≥ 3, by separating twists in the two halves of a bounding pair | PROVED modulo Ishida/Koberda (twists on curves meeting at least twice generate F₂ after powers) |
| Cor 4 | Membership in the Torelli group I(S_g), and in the Johnson kernel, is decidable iff g ≤ 2. Genus 2 uses Mess (I(S₂) is free) | PROVED modulo Mess 1992 and Prop 3 |
| Correction | 9a88048 "What is new", bullet on Out(F₃): retract. Out(F_n), n ≥ 3, is KNOWN-type (Mikhailova + the subgroup of Prop 1). The README there should be amended | — |

## Which Top-20 items are combined

Item 9 (corrected: its Out(F_n) part). Item 10's caveat: Mikhailova subgroups are power-marked weakly universal only (5d37fb2).

## Prior art

| Item | Source |
|---|---|
| F₂ × F₂ ≤ Aut(F₃) and orbit undecidability | Bogopolski–Martino–Ventura, arXiv 0712.3104 |
| Mikhailova's subgroup | K. A. Mikhailova 1958 |
| I(S₂) is free of infinite rank | G. Mess, Topology 31 (1992) |
| Two twists about curves with intersection number ≥ 2 generate F₂ | A. Ishida 1996; T. Koberda, arXiv 1007.1118 |

The Torelli and IA thresholds are elementary consequences. They are probably folklore, though we found no source stating them.

## Open questions

1. Does F₂ × F₂ embed in Aut(F₂) ≅ (B₄/Z) ⋊ ℤ/2? (It does not embed in B₄, by Akimenkov.)
2. Free generation of tuples in I(S₃): co-c.e.-complete? (The pentagon tuple construction needs A(C₅) * ℤ² inside it.)

## Credits

O. Bogopolski, A. Martino, E. Ventura; K. A. Mikhailova; G. Mess; A. Ishida; T. Koberda; D. Johnson; W. Magnus (IA_n finitely generated).
