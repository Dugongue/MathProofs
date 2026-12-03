# The absolute order of all minors and a staircase determinant identity

See also: [MaximalMinorOrdering](../MaximalMinorOrdering/README.md) contains the maximal-minor case of the same ordering question.

[The full classification of absolute minor orderings](AllMinorOrderings.md) gives a complete proof over every ordered field. Every affirmative case admits rational witnesses. The general dimension and rank reductions are written out in the note. There are separate Lean proofs of [the 2×4 construction](MinorOrderSharp24.lean), [the 2×5 obstruction](MinorOrderObstruction25.lean), and [the 3×4 obstruction](MinorOrderObstruction34.lean).

[The staircase determinant question](StaircaseQ2.md) gives the Gram and Cauchy–Binet proof of Question 2 of MathOverflow 324744 and credits Di Francesco’s earlier identity. Its [Lean proof](StaircaseQ2.lean) handles all sizes and includes an adapted Cauchy–Binet lemma under its [original Apache license](CauchyBinet-APACHE-2.0.txt).

All four Lean files were independently checked with Lean 4.33.1 and use only propext, Classical.choice, and Quot.sound.
