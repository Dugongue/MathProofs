# UniformDegreeRationalUndecidabilityWithTwentySevenUnknowns

**In the ℤℚ Diophantine Project's own convention (uniform degree, retained premises), its unrestricted-degree undecidability rows 47 / 48 / 49 / 50 drop to 27 / 28 / 29 / 30. The drop comes from feeding the Sun–Xie five-integer source into the project's direct-index transfers. The specified 29 is an explicit family. Sun's 27 is a different kind of bound: its degree grows with the instance.**

Status: written proof, not independently audited.

## Summary

The project's direct-index transfers turn any fixed integer source Q(a, Z_1, …, Z_k) into a uniform-degree rational family with 4k + 7, 4k + 8, 4k + 9 or 4k + 10 unknowns. The project applies them at k = 10 (Sun's ten-integer theorem). The Sun–Xie theorem (Hexagon 2612.00568) supplies k = 5 over ℤ, and the transfers need nothing else from the source. So every row drops by 20.

We also typecheck Sun's 27 (arXiv:2610.20691v5) against the table's convention. Its queries contain cutoff exclusions over a box [−T, T]⁵. Sun states that their degree may depend on a and T, and in any many-one version T grows with a. So Sun's 27 bounds HTP_27(ℚ) in the classical sense but is not a uniform-degree family. That is a reason the table could keep 47 without contradicting Sun.

Effectivity: the specified routes give an explicit family at 29, and 30 for the independent-pole route. No explicit family at 27 is known.

## Main theorems

- **Theorem 2.1.** Under the premises retained in the project's transfers, every r.e. set many-one reduces to rational solvability of a computable family of uniformly bounded degree. The family has 27 unknowns (mixed-class poles), 28 (independent BB poles), 29 (mixed class, specified) or 30 (independent, specified).
- **Proposition 3.1.** The 29 and 30 families are algorithmically specified, with no unknown constant. In particular a fixed Σ⁰₁ sentence is equivalent to the solvability of one explicit polynomial in 29 rational unknowns, under the same inputs.
- **Section 0 (typecheck).** Sun's 27 is not a uniform-degree family.

## Comparison with the recorded rows

| Regime | Their best | Ours | Status |
|---|---|---|---|
| Unrestricted degree, mixed-class poles (retained premises) | 47 | **27** | new record in their convention; written proof, inputs named |
| Unrestricted degree, independent BB poles | 48 | **28** | same |
| Specified, mixed-class poles | 49 | **29** | same; explicit family |
| Specified, independent BB poles | 50 | **30** | same |
| Any degree, unconditional modulo Sun's inputs | (not listed) | 27 (Sun 2610.20691; many-one in our earlier package) | literature, degree depends on the instance |
| Ordinary abc | 36 | 22 | companion package HilbertTenthOverQUnderAbcWithTwentyTwoUnknowns |
| Quartic | 508 / 540 / 286 | none | OPEN: no circuit for the Sun–Xie polynomial |

## Relation to the literature

- J. Brox et al., ℤℚ Diophantine Project improvements repository (snapshot of 11 December 2026). We use the direct-index transfers undecidability/direct_index_transfer_v111 and undecidability/direct_index_mixed_poles_20261202, as named inputs with all their retained premises.
- Z.-W. Sun and J. Xie, Hexagon 2612.00568: five integer unknowns, effectively constructible.
- Z.-W. Sun, arXiv:2610.20691v5 (27 unknowns over ℚ) and arXiv:2609.01594 (ten integer unknowns, the project's current source).
- E. Glazer, github.com/elliotglazer/diophantine-z-q.
- Repository: HilbertTenthOverQIsManyOneCompleteWithTwentySevenUnknowns (Sun's 27 is many-one complete).

The transfers are not ours. What is new: the substitution k = 5, the check that the transfers need nothing else from the source, the uniform-degree typecheck of Sun's 27, and the effectivity statement.

## Open questions

1. An explicit family at 27, or any family below 27.
2. An index sign gadget, which would give 23 from the ℤ³ × ℕ source.
3. A quartic count from a five-integer source.

## Credits

The ℤℚ Diophantine Project contributors, E. Glazer and J. Brox (direct-index and mixed-pole transfers); Z.-W. Sun; Z.-W. Sun and J. Xie (Hexagon 2612.00568); M. Bhargava and A. Burungale; J. Myhill. The bbchallenge wiki for the surrounding record tables.
