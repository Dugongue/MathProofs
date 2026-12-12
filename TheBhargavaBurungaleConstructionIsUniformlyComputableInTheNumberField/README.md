# The Bhargava–Burungale construction is uniformly computable in the number field

**Status: written proof, not independently audited.** One cited step, the Pheidas predicate of Bhargava–Burungale's manuscript [BB26-Th, Thm. A], is not public. Theorem 2 isolates it as the only obstruction to full computability.

## Summary

ℤ is Diophantine in every number field K. This is Alpöge et al. (Dec 2026, confirmed) together with Bhargava–Burungale (2612.08971). The question left open in round 1 was whether a definition can be *computed* from K. This package audits the construction of 2612.08971 (§3–§5, Appendix A), in the abc case, step by step:

- **The height hypothesis is effective.** The abc constant of Alpöge statement 5 is explicit, so Lemma 5.1 gives h(T) ≤ A(K)(1 + log D_Θ(T)) with A(K) computable from K.
- **The elliptic data are effective.** The auxiliary field M, the curve E_a with free 𝒪-rank one (certified by a λ-Selmer computation and a found point), the generator P₀ (canonical-height minimisation), and the multiplier k and threshold m₀ of §4 are all computable from K.
- **The predicate step is the only one not checked.** One step remains: the Pheidas predicate over M (a Diophantine set containing ℤ with no negative odd valuations), cited from an unpublished manuscript.

## Main theorems

1. **(Theorem 1, effective Theorem B)** A partial computable 𝒟(K, ψ, V) outputs a parameter-free integer-coefficient definition of ℤ in K whenever ψ is a Pheidas predicate over M_K = K(ζ₃, √ℓ_K) with exceptional set V.
2. **(Theorem 2)** A computable choice K ↦ φ_K of definitions of ℤ exists **iff** a computable choice of Pheidas predicates F ↦ ψ_F exists. It suffices that one integer formula satisfy (Ph1) over ℚ and (Ph2) over every number field. Lemma 2.1: the published Pheidas equation (1 − c)(s⁴ − c²)(t⁴ − c²) = z² satisfies (Ph2) over every field with V = ∅. Its published converse does not reach all of ℤ.
3. **(Corollaries 3.1–3.5, under Theorem 2(2))**
   - A computable reduction (K, P) ↦ Q_{K,P} from H10(ℤ) to H10(K).
   - A definition of ℤ in K is computable, while recognising one stays Π⁰₂-complete. This improves the round-1 choice bound ∅″ to computable.
   - The subring-uniform polynomial F_K is computable from K.
   - The Manin field-form and rational-target compilers become uniform in the target.
   - The size of φ_K is bounded by a computable function of ([K:ℚ], |D_K|).

## What changed versus earlier packages

- **UniformDiophantineIntegersAcrossNumberFields** (open question 3: a computable choice K ↦ φ_K): reduced to the uniformity of one predicate. Open question 2 (effective dependence on disc K): the height constant and all auxiliary data are now effective.
- **ManinConjectureHoldsOverEveryNumberField** (open question 1, uniformity in the target): settled under Theorem 2(2).
- **NoUniformDiophantineDefinitionOfIntegersAcrossCMOrTotallyRealFields**: no fixed reduction works across a cofinal family. Theorem 1 shows a computable family is what remains possible.

## Open questions

1. Is the predicate of [BB26-Th, Thm. A] one integer formula valid over every number field? Equivalently: does some integer formula with field-general (Ph2), such as the published one, contain ℤ over ℚ?
2. A ∅′-computable choice K ↦ φ_K without that hypothesis.
3. One formula for all K of fixed degree d. This construction is not of bounded shape: deg [k] and the number of exceptional places grow with K.

## Credits

L. Alpöge et al. (Dec 2026, confirmed). M. Bhargava and A. Burungale (arXiv 2611.16130, 2612.08971, and the manuscript cited there). J. Denef; R. Rumely; J. H. Silverman (explicit height differences); E. F. Schaefer and M. Stoll (Selmer computations); N. Elkies and G. V. Belyi (abc on ℙ¹); H. Cohen (computational class field theory); M. Davis, H. Putnam, J. Robinson and Y. Matiyasevich.

Full statements and proofs: [Proof.md](Proof.md).
