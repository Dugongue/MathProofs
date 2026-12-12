# Non-big Galois algebraic fields realise the first-order top in every Turing degree

**Status:** written proof, not independently audited.

## Summary

For every algebraic field L, the full first-order theory satisfies Th(L) ≤_T Root(L)^(ω). We show that this bound is attained in every Turing degree by multiquadratic fields. The engine is the uniform definition of ℤ by Mazur–Rubin–Shlapentokh in non-big fields. The new ingredients are:
- parameter removal for Galois fields;
- a Root(L)-computable presentation of L;
- Kummer coding of S, as in AlgebraicFieldsHilbertTenthSpectrum.

## Main results

**Lemma.** In an algebraic field that is Galois over ℚ, every Aut-invariant set that is definable with parameters is definable without them. So ℤ is ∅-definable in every non-big Galois algebraic field. Examples:
- every multiquadratic field;
- ℚ(ζ_{ℓ^∞});
- every Galois field all of whose finite Galois subextensions have degree prime to a fixed prime p.

**Proposition.** Every algebraic L has a presentation computable from Root(L). Hence Th(L) ≤_T Root(L)^(ω).

**Theorem.** For every S ⊆ ℕ, the multiquadratic field K_S satisfies

  Th(K_S) ≡_m Th(ℕ, +, ·, S) ≡_T S^(ω) ≡_T Root(K_S)^(ω).

**Corollary (first-order top in every degree).** For every Turing degree 𝐝 there is an algebraic field with deg Root = 𝐝 and deg Th = 𝐝^(ω), the maximum possible. For 𝐝 = 𝟎, the field ℚ(√p : p prime) has theory of the degree of true arithmetic.

**Fragments.** For each n, the Σ_n fragment of Th(K_S) is Σ⁰_n(S). Every Σ⁰_n(S) set is defined by a Σ_{n+c+1} formula, where c is a fixed shift. For number fields the shift is 0, because ℤ is Diophantine there.

## What changed

- Settles the first-order version of open question 2 ("top in every degree") of AlgebraicFieldsHilbertTenthSpectrum.
- The existential version, H10(K_S) ≡ Root(K_S)′, is still open. By NumberFieldCoresCharacteriseDiophantineIntegersInCharacteristicZeroFields (Corollary 4.5), it is equivalent to a dense Diophantine core in K_S.
- Unconditionally, Root(K_S) ≤_m H10(K_S) ≤_T Root(K_S)′.

## Open questions

- The existential top: is ℤ Diophantine in any K_S, or in ℚ^(d)?
- Is the shift c equal to 0, 1 or 2? This needs the exact quantifier shape of Shlapentokh's definition of O_M in M.
- For big Galois fields such as ℚ^ab, does Th(L) ≡_T Root(L)^(ω) hold?

## Credits

- B. Mazur, K. Rubin, A. Shlapentokh (2303.02521); A. Shlapentokh (Israel J. Math. 2018): definability of ℤ and of rings of integers.
- C. Springer; C. Martínez-Ranero, J. Utreras, C. Videla: earlier undecidability of ℚ^(d)_ab and ℚ^(2).
- Alpöge et al. (Dec 2026, confirmed); Bhargava–Burungale (2612.08971), for the comparison with number fields.
