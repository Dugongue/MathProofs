# A decidable expansion of (ℕ, +) that is not finitely axiomatizable over induction

## 1. Definitions

- For `A ⊆ ℕⁿ`, let `𝔑_A = (ℕ; +, A)` in the language `L_n = {+, R}`, where `R` is `n`-ary.
- The constants `0` and `1` are not in the language. They are defined in `(ℕ, +)` by:
  - `Zero(z)`: `∀y (z + y = y)`;
  - `One(o)`: `¬Zero(o) ∧ ∀x∀y (x + y = o → Zero(x) ∨ Zero(y))`.
- `Ind_n` is the induction scheme for all `L_n`-formulas with parameters:
  `∀p̄ ∀z∀o [Zero(z) ∧ One(o) → (φ(p̄, z) ∧ ∀x (φ(p̄, x) → φ(p̄, x + o)) → ∀x φ(p̄, x))]`.
  This is exactly the scheme of the Lean statement for MathOverflow 452326.
- `Th(𝔑_A)` is the complete theory.
- A finite theory `T` *axiomatizes `Th(𝔑_A)` over induction* if `T ∪ Ind_n ⊨ φ ⇔ φ ∈ Th(𝔑_A)` for every sentence `φ`.

**Question 1 (MathOverflow 452326).** If `Th(𝔑_A)` is decidable, must some finite `T` axiomatize it over induction?

## 2. The standard-model lemma

**Lemma 1.** Every structure `𝔑_B = (ℕ; +, B)` satisfies `Ind_n`.

*Proof.* In `(ℕ, +)`, the only element satisfying `Zero` is `0` and the only one satisfying `One` is `1`. An instance of the scheme is therefore ordinary induction on ℕ for the set defined by `φ(p̄, ·)` in `𝔑_B`, and that holds. ∎

**Lemma 2.** Suppose a finite `T` axiomatizes `Th(𝔑_A)` over induction. Then for every `B ⊆ ℕⁿ` with `𝔑_B ⊨ T`, we have `Th(𝔑_B) = Th(𝔑_A)`.

*Proof.* By Lemma 1, `𝔑_B ⊨ T ∪ Ind_n`, so `𝔑_B ⊨ Th(𝔑_A)`. Since `Th(𝔑_A)` is complete, `Th(𝔑_B) = Th(𝔑_A)`. ∎

So a negative answer to Question 1 follows from a decidable `𝔑_A` with the following property: for every sentence `τ` true in `𝔑_A` there is a `B` with `𝔑_B ⊨ τ` and `Th(𝔑_B) ≠ Th(𝔑_A)`.

## 3. The example

Let `S = { (k+1)! : k ≥ 0 } = {1, 2, 6, 24, …}`, with `s_k = (k+1)!`. Let `A = { 2^s : s ∈ S } ⊆ ℕ` (so `n = 1`). Write

  `D_k = s_{k+1} − s_k = (k+1)!·(k+1)`.

This sequence is strictly increasing, and `D_{k+1} − D_k → ∞`.

**Theorem 3.** `Th(𝔑_A)` is decidable, and no finite `T` axiomatizes it over induction. Hence Question 1 has a negative answer, already for `n = 1`.

### 3.1 Interpretation in monadic second-order logic

Identify `x ∈ ℕ` with the finite set `bin(x) ⊆ ℕ` of positions of its binary 1-digits. Work in the monadic second-order structure `𝔚_P = (ℕ; <, P)` for `P ⊆ ℕ`. Its MSO language has first-order variables for positions and set variables.

- `Fin(X)`: `∃m ∀i (X(i) → i < m)`.
- `Add(X, Y, Z)`: there is a finite set `C` (the carries) with `¬C(0)` and, for every `i`,
  - `Z(i) ↔ X(i) ⊕ Y(i) ⊕ C(i)`;
  - `C(i+1) ↔ maj(X(i), Y(i), C(i))`.

  Here `i+1` is the `<`-successor and `⊕`, `maj` are Boolean combinations. For finite `X, Y`, a set `Z` satisfying `Add(X, Y, Z)` exists, is unique and finite, and equals `bin(x + y)`.
- `R*(X)`: `∃s (P(s) ∧ ∀i (X(i) ↔ i = s))`.

Translate an `L_1`-formula `φ` into an MSO formula `φ*`:

- number variables become set variables relativised to `Fin`;
- `t₁ + t₂ = t₃` is unnested and becomes `Add`;
- `R(x)` becomes `R*(X)`.

Then, for every `P` and every sentence `φ`,

  (★) `(ℕ; +, {2^p : p ∈ P}) ⊨ φ  ⇔  𝔚_P ⊨ φ*`.

The translation is computable, and the quantifier depth `q(φ)` of `φ*` depends only on `φ`.

**Decidability.** By Elgot–Rabin (1966), the MSO theory of `(ℕ; <, {k! : k ∈ ℕ})` is decidable. The set `S` is that set (with the repetition `0! = 1!` removed), so `Th(𝔚_S)` is decidable. By (★), `Th(𝔑_A)` is decidable.

### 3.2 Pumping

For `q ∈ ℕ`, write `u ≡_q u'` for (finite or ω-) words over `{0,1}` that satisfy the same MSO sentences of quantifier depth `≤ q`. We use two standard facts (Büchi; Shelah's composition method; see W. Thomas, "Ehrenfeucht games, the composition method, and the monadic theory of ordinal words", 1997):

- **(F1)** `≡_q` has finitely many classes, and it is a congruence for concatenation. If `u ≡_q u'` for finite words, then `x u w ≡_q x u' w` for every finite `x` and every finite or ω-word `w`.
- **(F2)** Consequently the classes of `0^a` (`a = 0, 1, 2, …`) are ultimately periodic: there are `N_q` and `p_q ≥ 1` with `0^a ≡_q 0^{a+p_q}` for all `a ≥ N_q`.

Indeed, the class of `0^{a+1}` is determined by the class of `0^a` by (F1), and there are finitely many classes.

### 3.3 Non-finite-axiomatizability

Suppose a finite `T` axiomatizes `Th(𝔑_A)` over induction. Let `τ = ⋀T` and `q = q(τ)`.

**Step 1: change one gap.** Choose `K` so large that:

- `D_K − 1 ≥ N_q`;
- `D_K + p_q < D_{K+1}`, which holds for all large `K`.

Let `S'` agree with `S` up to `s_K` and be shifted by `p_q` afterwards:

  `S' = { s_k : k ≤ K } ∪ { s_k + p_q : k > K }`.

The characteristic words factor as `χ_S = x · 1 0^{D_K − 1} · w` and `χ_{S'} = x · 1 0^{D_K − 1 + p_q} · w`, with the same finite prefix `x` (ending just before position `s_K`) and the same ω-word `w`, which starts with the 1 at `s_{K+1}` or `s_{K+1} + p_q` respectively. By (F2), `0^{D_K−1} ≡_q 0^{D_K−1+p_q}`. By (F1), `χ_S ≡_q χ_{S'}`.

**Step 2: it is still a model of T.** Since `𝔚_S ⊨ τ*` and `τ*` has depth `q`, also `𝔚_{S'} ⊨ τ*`. By (★), `𝔑_{A'} ⊨ T`, where `A' = {2^s : s ∈ S'}`. By Lemma 2, `Th(𝔑_{A'}) = Th(𝔑_A)`.

**Step 3: the theories differ.** Let `h = D_K + p_q`. Let `σ_h` be the sentence

  `∃x∃y [R(x) ∧ R(y) ∧ y = x + x + ⋯ + x (2^h summands) ∧ ¬∃z (R(z) ∧ x < z ∧ z < y)]`,

where `u < v` abbreviates `∃w (¬Zero(w) ∧ u + w = v)`.

- In `𝔑_{A'}`, `x = 2^{s_K}` and `y = 2^{s_{K+1}+p_q}` witness `σ_h`.
- In `𝔑_A`, consecutive elements of `A` have ratio `2^{D_k}` for some `k`. Since `D_K < h < D_{K+1}` and `(D_k)` is increasing, `h ≠ D_k` for all `k`. So `𝔑_A ⊭ σ_h`.

This contradicts Step 2. ∎

## 4. Question 2 cannot be reached by standard models

**Question 2 (MathOverflow 452326).** Assume in addition that, for some finite `S₀` true in `𝔑_A` and some formula `ψ(x̄)`, `χ_A` is strongly representable in `S₀ + Ind_n`. That is, `S₀ + Ind_n ⊢ ψ(ā)` for `ā ∈ A` and `S₀ + Ind_n ⊢ ¬ψ(ā)` for `ā ∉ A`, where `ā` are numerals built from the defined `0` and `1`. Must `Th(𝔑_A)` then be finitely axiomatizable over induction?

**Proposition 4.** Under the hypothesis of Question 2, the sentence `ρ = ⋀S₀ ∧ ∀x̄ (ψ(x̄) ↔ R(x̄))` is true in `𝔑_A`, and `𝔑_B ⊨ ρ` implies `B = A`. Consequently, for every finite `T` true in `𝔑_A`, the only standard model of `T ∪ {ρ}` is `𝔑_A` itself. The method of §2–§3 therefore cannot produce a counterexample to Question 2.

*Proof.* `𝔑_A ⊨ S₀ + Ind_n` by Lemma 1, so `ψ` defines `A` in `𝔑_A`, and `𝔑_A ⊨ ρ`. If `𝔑_B ⊨ ρ`, then `𝔑_B ⊨ S₀ + Ind_n` by Lemma 1. So `𝔑_B ⊨ ψ(ā)` exactly for `ā ∈ A`, and in `𝔑_B` numerals denote their standard values. Hence `B = ψ^{𝔑_B} = A`. ∎

Any counterexample to Question 2 must therefore exhibit a *nonstandard* model of `T ∪ Ind_n` for each candidate `T`. Fedor Pakhomov made the same observation in a MathOverflow comment.

**Corollary 5.** In the example of §3, `χ_A` is not strongly representable in any `S₀ + Ind_1` with `S₀` finite and true.

*Proof.* Apply Steps 1–2 of §3.3 to `τ = ρ`. This gives `A' ≠ A` with `𝔑_{A'} ⊨ ρ`, contradicting Proposition 4. ∎
