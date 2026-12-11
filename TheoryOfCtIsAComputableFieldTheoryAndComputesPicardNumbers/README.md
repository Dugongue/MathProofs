# The theory of ℂ(t) is the theory of a computable field, and it computes Picard numbers

**Status: PARTIAL. Written proof, not independently audited.** The decidability of the first-order theory of ℂ(t), an entry in the list of unsolved problems in model theory, remains **open**. This package proves an unconditional upper bound for it. It also locates exactly the quantifier level at which the parameter-free theory stops being trivially decidable, and gives a concrete geometric consequence that decidability would have.

## Main results

1. **Computable model.** In the language of rings with a constant t, ℂ(t) ≡ K_ω(t), where K_ω is the countable algebraically closed field of characteristic 0 and transcendence degree ℵ₀. K_ω(t) has a computable presentation. More generally, all K(t) with K algebraically closed of characteristic 0 and of infinite transcendence degree are elementarily equivalent. *Corollary:* truth of prenex Σ_n sentences is Σ⁰_n, and Th(ℂ(t)) ≤_T 0^(ω).
2. **One half of ℚ̄(t) ≡ ℂ(t).** ℚ̄(t) ≼_{Σ₁} ℂ(t). Hence every Π₂ sentence true in ℂ(t) is true in ℚ̄(t). Full equivalence is not known.
3. **Quantifier boundary.** Without constants, the ∃ and ∀ parts of Th(ℂ(t)) are decidable (they are those of ACF₀). At level two: H10(ℂ(t)) with t many-one reduces to the parameter-free ∀∃ part, and its complement reduces to the ∃∀ part. The reduction is the substitution t ↦ x, guarded by the existential definition of constants x ∈ ℂ ⟺ ∃y (y² = x³ − x).
4. **Picard numbers.** Combining 3 with our curve-layer theorem (4f70b1b) gives RHO ≤_m Th(ℂ(t)) (Boolean combinations of ∀∃ sentences), where RHO is computing geometric Picard numbers of Weierstrass elliptic surfaces over ℚ̄. So decidability of the field ℂ(t) would make ρ computable for every Jacobian elliptic surface over P¹_ℚ̄, a statement currently out of reach without the Tate conjecture.

## Comparison with the literature

| Case | Known | Ours | Status |
|---|---|---|---|
| Ring ℂ[t] (literal "polynomials over ℂ") | undecidable (R. Robinson 1951); ∃ with t undecidable (Denef 1978) | — | classical |
| ℂ(t₁, t₂), transcendence degree ≥ 2 | H10 undecidable (Kim–Roush 1992; Eisenträger 2004) | — | classical |
| Th(ℂ(t)), Th(ℂ(t), t) | open (Koenigsmann, arXiv 1309.0441) | ≡ Th(K_ω(t)), ≤_T 0^(ω); Σ_n-level is Σ⁰_n | PROVED (upper bound only) |
| ℚ̄(t) ≡ ℂ(t)? | stated as unknown | Π₂-inclusion; reduced to finite transcendence degree | PARTIAL |
| Parameter-free ∃ / ∀ part | folklore (ℂ existentially closed) | stated | PROVED |
| Parameter-free ∀∃ / ∃∀ part | — | ≥_m H10(ℂ(t)) / co-H10(ℂ(t)) | PROVED |
| H10(ℂ(t)) curve layer | — | ≡_tt RHO (4f70b1b); genus one ≡_T A_ρ (19d8f53) | earlier packages |
| RHO vs the full theory | — | RHO ≤_m Th(ℂ(t)) | PROVED |

Theorem 1 may be folklore. We found no statement of it, and the proof is a short Löwenheim–Skolem argument using the definability of coefficients.

## Open questions

- Is Th(ℂ(t)) decidable? Is H10(ℂ(t)) decidable? Both remain open.
- Is ℚ̄(t) ≡ ℂ(t)? Equivalently, by Theorem 1, is ℚ̄(t) ≡ K_ω(t)? Does the Π₂ inclusion reverse?
- Is the parameter-free ∀∃ part many-one equivalent to H10(ℂ(t)), or strictly harder?
- Is "x generates ℂ(t) over ℂ" definable without parameters? A positive answer would make Th(ℂ(t), t) ≤_m Th(ℂ(t)).

## Credits

R. M. Robinson (Undecidable rings, 1951); J. Denef (1978); K. H. Kim and F. W. Roush (1992); K. Eisenträger (2004); J. Koenigsmann (arXiv 1309.0441); M. Rabin (computable algebraic closures); B. Poonen, D. Testa, R. van Luijk (arXiv 1210.3720), used through the earlier packages. Earlier packages in this repository: HilbertTenthForCurvesOverCtAndPicardNumbers (4f70b1b) and UnconditionalGenusOneDecidabilityOverCt (19d8f53).

See Proof.md for all statements and proofs.
