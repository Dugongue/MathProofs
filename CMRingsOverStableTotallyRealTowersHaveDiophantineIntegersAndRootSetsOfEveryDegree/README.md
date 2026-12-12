# CM rings over stable totally real towers have Diophantine integers and root sets of every degree

**Status: written proof, not independently audited. Partial result:** the existential top for these CM rings is reduced to one definability question, which stays open.

## Summary

For every set D ⊆ ℕ, the companion package RingsOfIntegersOfTotallyRealAlgebraicFieldsRealiseEveryHilbertTenthDegreeAboveZeroJump builds a computable-in-D totally real tower L_D on which the curve 37a1 keeps rank 1. Here we pass to the CM fields F = L_D(√−m), m ≥ 1 squarefree.

- E(L_D) is finitely generated: the torsion is finite, because torsion points of large prime order have orbits of even size, and points of large p-power order need p² in the degree, while the degrees in the tower are odd and squarefree. So ℤ is Diophantine over O_F by Mazur–Rubin–Shlapentokh (Corollary 18.2).
- Root(F) ≡_T D and is total. Roots in F are a + b√−m with a, b roots, in L_D, of polynomials computable from f; and real-rooted polynomials have a root in F iff they have one in L_D.
- D ⊕ ∅′ ≤_T HTP(O_F) ≤_m D′. For low D this pins HTP(O_F) ≡_T ∅′, even though Root(F) is not computable when D is not.
- The top HTP(O_F) ≡_m D′ holds as soon as O_F has a Diophantine bounded-house predicate, and that follows if O_{L_D} is Diophantine over O_F.

## Main results

| # | Statement |
|---|---|
| Lemma 1.1 | E(L_D) ≅ ℤ ⊕ finite for every D. |
| Cor 1.2 | ℤ is Diophantine over O_F for every quadratic extension F of L_D. |
| Prop 2.1 | Root(L_D(√−m)) ≡_T D and is total. |
| Thm 3.1 | D ⊕ ∅′ ≤_T HTP(O_F) ≤_m D′; HTP(O_F) ≡_T ∅′ for low D; c.e. ⊆ Diophantine ⊆ c.e. in D. |
| Props 4.1–4.2 | O_{L_D} Diophantine over O_F ⇒ bounded-house predicate ⇒ HTP(O_F) ≡_m D′ and Diophantine = c.e. in D. |

## What changed versus earlier packages

- **DiophantineSetsOverRingsOfIntegersOfTotallyRealAlgebraicFieldsAreEnumerableFromTheRootSet**, remark 2, left quadratic extensions of totally real fields untreated. They are now located up to the gap [D ⊕ ∅′, D′], closed for low D, and the remaining gap is reduced to one predicate.
- **RingsOfIntegersOfTotallyRealAlgebraicFieldsAttainTheExistentialTopInEveryDegreeAboveZeroJump** listed the CM case as open; this is a partial answer.

## Open questions

1. Is O_{L_D} Diophantine over O_{L_D(√−m)}? (For number fields this is Denef's theorem.) Equivalently for our purposes: a Diophantine bounded-house predicate over these CM rings.
2. HTP(O_F) ≡_m D′ for non-low D.
3. Field versions: ℤ Diophantine in L_D or in F.

## Credits

B. Mazur, K. Rubin, A. Shlapentokh (arXiv 2208.09963); B. Mazur, K. Rubin (diophantine stability); J. Denef (CM fields over totally real number fields); C. L. Siegel; J.-P. Serre. Alpöge et al. (Dec 2026, confirmed) and Bhargava–Burungale (2612.08971) frame the series.
