# Manin's Conjecture 7.2 over other base rings: a decidability table

**Status.** Informal, not independently audited. Each row is labelled *proved*, *proved modulo a named result*, *sketch* or *open*.

**Problem addressed.** F. Manin, *Rational homotopy type and computability*, arXiv:2007.10632, §7. Conjecture 7.2 is stated over Z. Remark 7.10(1) says it transfers to "any PID in which Hilbert's tenth problem is undecidable", and the paragraph after the conjecture links it to Hilbert's tenth problem over number rings. Here we determine, base ring by base ring, where Q-BLIN(B) is decidable.

## Conventions

S is the base ring and B: Z^m × Z^n → Z^p is a nonzero integral bilinear map. Q-BLIN_S(B) has unknowns u_i ∈ S^m and v_j ∈ S^n, integer coefficients, and right sides in S^p given by finite data. The *literal* column restricts the right sides to Z^p. The two readings differ (see [LiteralRingCoefficientsParameterFree](../LiteralRingCoefficientsParameterFree/README.md)).

**Lemma T (coefficients versus constants).** With right sides in S allowed, coefficients in S can be traded for integer coefficients (Proof.md §1). So the main column is also "H10-style with S-coefficients".

## The table

| Base S | Q-BLIN_S(B), constants in S | Literal (constants in Z) | Label |
|---|---|---|---|
| Z | undecidable for every B ≠ 0 | same | proved (Conjecture 7.2, [BilinearDiophantineUndecidability](../BilinearDiophantineUndecidability/PROOF.md)) |
| Z[1/N] | undecidable for every B ≠ 0 | same (the two readings coincide) | proved (Prop. 2) |
| O_K, O_{K,S} | undecidable for every B ≠ 0 | p = 1 or a rank-one output slice: undecidable; general B: open | proved (finite-image dichotomy, [PortfolioTop30/ManinExtensions.md](../PortfolioTop30/ManinExtensions.md)); literal p = 1 by [RingCoefficientsAndOutputSize.md](../ManinExtensionComplexityAndFibrewise/RingCoefficientsAndOutputSize.md) (c) |
| Q | undecidable when p = 1 or B has a rank-one output slice. For B = B_{O_K} it is equivalent to H10(K), hence undecidable for K totally real. A given B is undecidable if H10(L) is undecidable for some residue field L of its centroid; the conjecture over Q for all B holds iff H10(L) is undecidable for every number field L | same as main column (Q-constants scale to Z) | p = 1, slices, B_{O_K} ≡ H10(K): proved modulo Bhargava–Burungale; "iff": ⟹ proved, ⟸ sketch |
| number field K | as for Q, with H10(K) in place of H10(Q) | — | same labels |
| Z_p, Q_p | decidable for every B | decidable | proved modulo Ax–Kochen/Ershov (cited by name) |
| R, C, any real closed or algebraically closed field, Q̄ | decidable | decidable | proved modulo Tarski (cited by name) |
| Z̄ (all algebraic integers) | decidable | decidable | proved modulo Rumely's theorem (H10 over Z̄ decidable; cited by name, not opened) |
| Z/N, any finite ring | decidable | decidable | trivial |
| F_p[t] | undecidable iff B ⊗ F_p ≠ 0 | always decidable (retract t ↦ 0) | proved (dichotomy for f.g. rings; Prop. 4) |
| F_p(t) | undecidable iff B ⊗ F_p ≠ 0, for p = 1 and for rank-one output slices mod p; general B: sketch | parameter-free existential theory of F_p(t): open | proved modulo Pheidas (p odd), Videla (p = 2), cited via Eisenträger arXiv:math/0310224 §1 |
| Integer unknowns; B, coefficients and constants real or complex with effectively known Q-linear relations | undecidable for every B ≠ 0 | — | proved (Prop. 6: reduces to the integral case) |

## Main statements

**Proposition 2 (S-integers).** For finite S of primes, Q-BLIN_{Z[1/S]}(B) is undecidable for every nonzero B, in both readings.

**Proposition 3 (rationals).** Each of the following holds:
- (a) For p = 1, and for every B with a rank-one output slice, Q-BLIN_Q(B) ≡ H10(Q), which is undecidable (Bhargava–Burungale, arXiv:2611.16130, cited by name).
- (b) Q-BLIN_Q(B_{O_K}) ≡_m H10(K) for every number field K. So Conjecture 7.2 over Q for all B implies that H10(K) is undecidable for every number field K. It holds for totally real K (Bhargava–Burungale, arXiv:2612.08971, cited by name).
- (c) (sketch) For every B, Q-BLIN_Q(B) ≥ H10(L) for every residue field L of the centre of the adjoint algebra of the nondegenerate quotient of B ⊗ Q. Hence Conjecture 7.2 over Q holds for all B iff H10(L) is undecidable for every number field L. This is the field analogue of Manin's remark that the conjecture implies Denef–Lipshitz.

**Proposition 4 (F_p[t]).** With constants in F_p[t]^p, the problem is undecidable iff B ⊗ F_p ≠ 0. With constants in F_p^p it is always decidable.

**Proposition 5 (local, real, closed fields).** Over Z_p, Q_p, R, C, Q̄ and Z̄, Q-BLIN(B) is decidable for every B.

**Proposition 6 (real and complex coefficients, integer unknowns).** Let B take values in C^p with entries, coefficients and constants in a finite-dimensional Q-subspace of C with an effectively given Q-basis. Then the problem is equivalent to Q-BLIN(B′) for an integral B′ that is nonzero when B is, so it is undecidable.

## Where Q-BLIN(B) is decidable: summary

- Decidable for every B: local fields and their rings of integers, real closed and algebraically closed fields, Z̄, finite rings, and the literal reading over F_p[t].
- Undecidable for every nonzero B: Z, Z[1/N], O_{K,S}, and integer unknowns with real or complex data.
- Over Q and number fields, the question is exactly Hilbert's tenth problem over number fields; it is settled for totally real fields.
- In characteristic p, undecidable iff B ⊗ F_p ≠ 0 (rings; fields modulo the sketch).

## Open questions

1. H10(K) for number fields K that are not totally real. By Proposition 3(b) this is the same as Conjecture 7.2 over Q for B = B_{O_K}.
2. Turn the sketch in Proposition 3(c) and in the F_p(t) row into full proofs. This means transferring the centre compiler of PortfolioTop30/ManinExtensions.md from finitely generated rings to fields.
3. The literal reading over F_p(t): the parameter-free existential theory of F_p(t).

## Credits

F. Manin (arXiv:2007.10632); P. Koymans and C. Pagano (arXiv:2412.01768, Theorem 1.1, opened); K. Eisenträger (arXiv:math/0310224, introduction, opened). Cited by name and not opened: Bhargava–Burungale (arXiv:2611.16130 and 2612.08971), Ax–Kochen and Ershov, Tarski, Rumely, Pheidas, Videla. Repository packages as linked.
