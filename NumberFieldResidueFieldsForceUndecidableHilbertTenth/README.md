# Number-field residue fields force undecidable Hilbert's tenth problem

**Status: written proof, not independently audited.**

## Summary

ℤ is Diophantine in every number field. This follows from abc over every number field (Alpöge et al., Dec 2026, confirmed) together with Bhargava–Burungale (arXiv 2612.08971, Corollary 1.4). Call this (★). This package carries (★) from number fields to every field of characteristic 0 that has a valuation whose residue field is a number field. That class contains every finitely generated field of characteristic 0, all Laurent, Hahn and Puiseux series fields over number fields, and every subfield of these.

The new tool is a many-one form of the projective-route transfer. Poonen's Theorem 1.3 (JEMS 2009) gives, effectively, a projective variety Y with π(Y(k)) = U(k). With this, the valuative criterion of properness reduces H10 of the residue number field to H10 of the valued field. The reduction does not use the Anscombe–Fehm "no embedded residue" property, so totally imaginary residue fields are covered unconditionally.

H10(L) denotes the set of integer polynomial systems solvable in L.

## Main theorems

1. **(Theorem 2.1)** Let F be a number field and L ⊇ F a field with a valuation whose residue map is an isomorphism F → Lv. Then H10(F) ≤_m H10(L). With constants from F allowed, one computable reduction serves all such L.
2. **(Theorem 3.1)** If a field L has a valuation whose residue field is a number field E, then H10(E) ≤_m H10(L). So H10(L) is Σ⁰₁-hard, and it is Σ⁰₁-complete when L is computably presented.
3. **(Corollary 3.3)** **Every finitely generated field of characteristic 0 has Σ⁰₁-complete H10.** For K = F(V), H10(κ(P)) ≤_m H10(K) for every closed point P of the smooth locus. So residue-core going-down holds from every number field over which V has a point.
4. **(Proposition 3.2)** The class 𝒩 of fields with a number-field residue place is closed under subfields, finitely generated extensions, adjoining any set of transcendentals, and composition of places. It contains F((t)), F(t)^h, iterated Laurent, Hahn and Puiseux series over any number field F, and every intermediate field.
5. **(Corollary 3.5)** For a henselian field of equal characteristic 0 with number-field residue field E: H10(K) ≡_T H10(E) ≡_T ∅′.
6. **(Proposition 4.1)** Where 𝒩 stops. Fields in 𝒩 have a number field as algebraic part. Having a number field as algebraic part is not enough: a regular PAC extension of any number field has decidable H10. Membership in 𝒩 is sufficient but not necessary for Σ⁰₁-completeness, as ℚ(√p : p ∈ S) shows for a suitable c.e. set S.

## What changed versus earlier packages

- **HilbertTenthResidueCores.** Open question 1 (every number field) is closed by (★). Open question 2 (the conic x² + y² + 1 = 0) is closed: its function field has Σ⁰₁-complete H10. Theorem 9 loses its conditional clause for totally imaginary F′, with no appeal to the unpublished Anscombe–Fehm manuscript. Proposition 8.2 is upgraded from ≤_T to ≤_m. Open question 5 (H10(F) ≤ H10(F((t)))) is answered for every number field F.
- **HilbertTenthOverFieldsLaws.** Open question 1 ("number fields other than ℚ; by Law 3 this is the whole finitely generated characteristic-0 problem") is closed. Law 3 now holds unconditionally, in many-one form, for every number-field residue core.
- **HilbertTenthFieldInvariantsMap**, Proposition G: the field ℚ((t)) example now has the same form over every number field F.

## Open questions

1. Positive characteristic: plain H10 of 𝔽_p(t) is untouched.
2. Is ℤ Diophantine in F(t) or F(V) for a number field F? It is not in F((t)) (Fehm). Corollary 3.3 does not need it.
3. A single parameter-free reduction formula independent of L for totally imaginary residue fields, as Anscombe–Fehm give for fields without embedded residue.
4. Fields outside 𝒩 with infinite algebraic constant field, such as ℚ^ab(t) and ℚ^sol(t): here H10 equals that of the constant field, which is open.

## Credits

L. Alpöge et al. (abc over number fields, Dec 2026, confirmed); M. Bhargava and A. Burungale (arXiv 2611.16130, 2612.08971); B. Poonen (Châtelet surface bundles, effective projective models: JEMS 11 (2009), Theorem 1.3); S. Anscombe and A. Fehm (existential AKE); A. Fehm (subfields of ample fields); M. Fried and M. Jarden (PAC fields); J. Ax, S. Kochen, Yu. Ershov; P. Koymans and C. Pagano; L. Alpöge, M. Bhargava, W. Ho and A. Shnidman.

Full statements and proofs: [Proof.md](Proof.md).
