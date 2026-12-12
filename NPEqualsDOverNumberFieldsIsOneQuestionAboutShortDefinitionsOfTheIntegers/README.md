# NP = D over number fields is one question about short definitions of the integers

**Status: written proof, not independently audited.** Full proofs are in [Proof.md](Proof.md).

## Summary

NP = D over ℤ (J. Yu, Hexagon 2612.00279) says that every NP set of integers is the projection of one fixed polynomial equation whose members have polynomially short witnesses ("honest" Diophantine). Now that ℤ is Diophantine in every number field (Alpöge et al., Dec 2026, confirmed, with Bhargava–Burungale, arXiv 2612.08971), every c.e. set is Diophantine over every number field F and over every O_{F,S}. Does the short-witness version transfer?

We show that over each of these rings the question is exactly one question, and that the answers are ordered.

- **Theorem 1.** For R = F or R = O_{F,S} (S finite): NP = D over R ⟺ ℤ is honestly Diophantine in R.
- **Theorem 2(a).** An honest definition of ℤ in F gives one in every O_{F,S}, S finite. The denominator is supplied by Γ(s) = (s² − p)(s² − q)(s² − pq), which has no root in F and a root modulo every integer, with a short root.
- **Theorem 2(b).** An honest definition of ℤ in L gives one in every subfield F ⊆ L (Weil restriction with the non-square combiner).
- **Corollary 3.** The fields with NP = D are closed under subfields. NP = D over any single number field implies NP = D over ℚ, which is the open question whether ℤ is honestly Diophantine in ℚ. NP = D over F implies it over every O_{F,S} with S finite.

So (★) does not by itself give NP = D over any number field. The Bhargava–Burungale formula over ℚ is provably dishonest (ShortSolutionsPolynomialRings, Theorem 4), and by Theorem 2(b) any honest formula over a number field would yield an honest one over ℚ.

## What changed versus earlier packages

- **ShortSolutionsPolynomialRings**, Theorem 5(a) (NP = D over ℚ ⟺ ℤ honest in ℚ) is extended to every number field and every O_{F,S} with S finite, and the fields are compared. Its Theorem 5(b) (ℤ[1/N]) is the case F = ℚ of the ring statement.
- **ShortProofNPEqualsD / BoundedArithmeticNPEqualsD**: the ℤ statement is the base case. Nothing here changes the bounded-arithmetic results.

## Open questions

1. Is ℤ honestly Diophantine in ℚ? In some number field? (By Corollary 3 these are the same question unless the answer over ℚ is yes.)
2. Is ℤ honestly Diophantine in O_F for a single F ≠ ℚ? Known definitions use Pell equations or multiples of elliptic-curve points and have exponentially long witnesses.
3. Does an honest definition of ℤ in O_F give one in F?

## Credits

J. Yu (NP = D over ℤ, Hexagon 2612.00279). L. Alpöge et al. (Dec 2026, confirmed); M. Bhargava and A. Burungale (arXiv 2611.16130, 2612.08971). L. Adleman and K. Manders (the NP = D question). J. Denef, L. Lipshitz, T. Pheidas, A. Shlapentokh, P. Koymans and C. Pagano (definitions of ℤ in rings of integers). J.-L. Lagrange (four squares).
