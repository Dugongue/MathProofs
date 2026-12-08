# Naming a Witt class cannot replace the Frobenius: complexity is carried by the index shift, not by any element

**Status: written proof, not independently audited.** Informal mathematics only; nothing here is formalised. The use of one external result (the Fermat big-Witt class of a recent, unaudited preprint) is isolated and flagged CONDITIONAL; it is used only for motivation and is not needed for the theorems.

## Setting

Over the big Witt vectors `W(Z)` of the integers, Hilbert's tenth problem is `Σ⁰₁`-complete in the ring language, but becomes `Σ¹₁`-complete once a single Frobenius `F_p` or Verschiebung `V_p` operator is added (companion work on Diophantine problems over Witt vectors). One naturally asks whether a distinguished *element* — rather than an operator — can carry the same complexity. The obvious candidate is the total Fermat class

`K = [1+x] − [x] − [1] ∈ W(Z[x])`,   ghost components `B_n(x) = (1+x)ⁿ − xⁿ − 1`,

whose nonvanishing and "non-decomposability" across primes were recently studied (its coordinate defect `Δ_{q,l}` is nonzero for all distinct primes and admits no additive splitting `u(q)+v(l)`; and a canonical class `Θ_p(K) ≠ 0` in `H²_et(F, Z_p(2))` for every `p`). The brief: can naming `K` strengthen the Witt Diophantine problem to `Σ¹₁`, or does naming only `K` keep it low?

## Answer

Naming `K` (or any fixed element) **cannot** reach `Σ¹₁` by the index-shift mechanism that the operator uses. Complexity over `W(Z)` is carried by *index interaction*, which only an operator supplies.

## Results

| # | Statement | Status |
|---|-----------|--------|
| Thm A | In the ghost model `W(Z) ≅ {Dwork-admissible sequences} ⊂ Zᴺ` with coordinatewise `+,·`, every ring term in variables and named constants is **coordinate-local**: its value at index `n` depends only on the index-`n` coordinates of the variables and constants. | PROVED (elementary) |
| Thm B | The operators `F_m, V_m` are, in ghost coordinates, index reindexings `(F_m x)_n = x_{mn}`, `(V_m x)_n = m·x_{n/m}` (or 0). They are the **only** symbols that induce a non-identity index map; no element, constant, or ring term does. | PROVED |
| Cor C1 | For every fixed element `a ∈ W(Z)`, `H10(W(Z), a)` is a **Dwork-coherent product of integer fibres** `(Z, a_n)` with no index interaction. In particular naming `a` cannot instantiate the `1,2,4,8,…` shift that drives the `Σ¹₁` construction. | PROVED |
| Cor C2 | `H10(W(Z), a)` is `Σ⁰₁`-hard for every `a` (diagonal `Z`); and for **coordinate-finite** systems (each fibre system `0`-dimensional) it is arithmetical — within `Π⁰₂` by finitely-branching König — hence **not `Σ¹₁`**. | PROVED |
| Thm D | The Fermat class specialised at any integer `x = m` is `K(m) = [1+m] − [m] − [1]`, a fixed element of the 3-generator Teichmüller subring, with computable ghost sequence `B_n(m)`. So Cor C1–C2 apply verbatim: naming `K(m)` keeps `H10(W(Z), K(m))` coordinate-local and (for coordinate-finite systems) arithmetical. | PROVED |
| Obs E | `Θ_p(K) ≠ 0` and the non-decomposability of `Δ_{q,l}` are invariants of the single element `K`; by Thm A they are orthogonal to the complexity of `H10`, which is governed by index interaction. The Fibonacci coefficients of the E-realisation `E(K)(x) = 1 + Σ F_{m−2} xᵐ` come from the rational function `1 + x³/(1−x−x²)`, an automatic/`2`-regular sequence, so they cannot encode an ill-founded tree either. | PROVED / observed |
| — | Exact upper bound for `H10(W(Z), a)` on **unrestricted** systems (possibly infinite fibres) | OPEN |

## Reading

The companion packages make `W(Z)` with an operator `Σ¹₁`-complete by using the Frobenius to turn the coordinate index `n` into a movable pointer: along `1,2,4,8,…`, `F_2` realises `k ↦ k+1`, and a DPRM polynomial in the shifted variables forces a path through a Kleene tree. The present note isolates *why that needs an operator*: ring operations and constants act within a single index (Thm A), so they produce only a Dwork-coherent product of integer fibres (Cor C1). The only way to read coordinate `mn` from coordinate `n` is to apply `F_m` or `V_m` (Thm B). A named element — however arithmetically rich, be it the Fermat class with its nonzero `Θ_p(K)` and non-splitting defect `Δ_{q,l}` — is static index-local data and supplies no pointer. For nondegenerate (coordinate-finite) systems the resulting problem is finitely branching and arithmetical, far below `Σ¹₁`. So: **naming `K` keeps the Witt Diophantine problem `Σ⁰₁`-complete, and cannot reach `Σ¹₁`; the jump is a property of the operator, not of any class it distinguishes.**

## Known versus new

- KNOWN: the ghost model and Dwork's congruences; `gh_n([a]) = aⁿ` for Teichmüller elements; `F_m/V_m` ghost actions (Witt-vector theory). The `Σ⁰₁`/`Σ¹₁` facts for `W(Z)` with/without operators (companion packages). Kleene on ill-founded trees; König's lemma; DPRM. The Fermat class `K`, `Δ_{q,l}`, and `Θ_p(K) ≠ 0` are CONDITIONAL inputs from a recent unaudited preprint; only the elementary identity `K(m) = [1+m]−[m]−[1]` (Thm D) and the rationality of `1+x³/(1−x−x²)` are used in a proof, and both are checked here directly.
- NEW: the coordinate-locality dichotomy (Thm A/B) as the exact locus of complexity; the consequence that no named element reaches `Σ¹₁` by the shift mechanism (Cor C1); the arithmeticity of coordinate-finite systems (Cor C2); and the resolution of the "name the class instead of the operator" question for the Fermat class (Thm D, Obs E).

## Open questions

1. Exact complexity of `H10(W(Z), a)` for a computable `a` on unrestricted systems (infinite fibres allowed): is it always arithmetical, or can some computable constant push it above `Π⁰₂`? (We conjecture arithmetical and bounded in the arithmetic hierarchy, by absence of any index shift.)
2. The same questions over `p`-typical `W_{p^∞}(Z)` with `K` named.
3. Does any **finite family** of named elements change the answer? (No, by the same proof; a definitive write-up of the closure under finitely many constants.)

## Credits

B. Dwork; M. Hazewinkel, L. Hesselholt, J. Borger (Witt vectors and Λ-rings); S. C. Kleene; D. König; M. Davis, H. Putnam, J. Robinson, Y. Matiyasevich; G. Pogudin, T. Scanlon, M. Wibmer. The Fermat big-Witt class `K`, the defect `Δ_{q,l}`, and `Θ_p(K)` are from a recent unaudited preprint and are credited there; used here only conditionally and for motivation.

See [Proof.md](Proof.md).
