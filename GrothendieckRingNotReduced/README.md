# The Grothendieck ring of varieties is not reduced

**Status: informal written proofs, for review. Not independently audited. Prior art was searched for (several
searches) and not found; the search was not exhaustive.**

## Statements

0. **K₀(Var_k) is not reduced for every field k of characteristic 0** (fourth pass,
   [AllFieldsCharZero.md](AllFieldsCharZero.md) §3). PROVED on cited classical inputs: those of (3) below, André's
   normality theorem, Goursat's lemma and finiteness of Hecke correspondences of bounded degree. That last step is
   new and is the step to check first. For ℝ the proof is self-contained apart from the inputs of the C case: a Weil
   restriction Res_{C/ℝ}(B) of a type III abelian 4-fold B ≁ B̄, an 8-fold with End_ℝ = maximal order of
   (−1, −11) (§1). Every real closed field: §2.

1. **K₀(Var_Q) is not reduced.** PROVED. An explicit abelian 4-fold over Q gives a nonzero x with x² = 0.
2. **K₀(Var_k) is not reduced for every field k of characteristic 0 with √−q ∉ k(i) for some q ∈ {11, 19, 43, 67,
   163}.** PROVED. Over Q(i) an abelian surface suffices.
3. **K₀(Var_C) and K₀(Var_Q̄) are not reduced.** PROVED for C with a self-contained argument (no appeal to Shimura's
   classification); PROVED for Q̄ on cited classical inputs (Serre's ℓ-adic Hilbert irreducibility, Borel density,
   comparison theorem, representability of PEL moduli).
4. **Nilpotents of every order.** For C, Q̄ and Q, K₀(Var_k) contains elements of nilpotency order exactly n + 1 for
   every n, so its nilradical is not nilpotent. PROVED.
5. **Minimal dimensions.** The abelian varieties used must have dimension ≥ 4 over Q, C or Q̄, and ≥ 2 over any
   field; these bounds are attained (4 over Q, C, Q̄; 2 over Q(i)). PROVED.
6. **Poonen's monoid ring.** The nilradical of Z[AV_k] is spanned by the differences [A] − [B] with A² ≅ AB ≅ B², and
   the monoid of abelian varieties over k is separative iff every End_k(A) is a Hermite ring. PROVED, given
   Jacobinski's cancellation theorem and Hewitt–Zuckerman.

These would answer the question of Bot–Cangini–van Santen (arXiv 2509.10464) whether the Grothendieck ring of
varieties contains nilpotent elements, for every field of characteristic 0 covered by (2) or (3).

## The example over Q

Let K′ = Q(√−11), E₀/Q an elliptic curve with CM by O_{K′} (j = −2¹⁵), L₁ = Q(i, √−11), δ = 1 + i, and E_δ the
quadratic twist of E₀ over L₁ by δ√−11. Let R = Res_{L₁/Q}(E_δ), an abelian 4-fold over Q.

- The isomorphism μ: E_δ^τ → E_δ, (x, y) ↦ (x, iy), where τ negates √−11, satisfies μ∘μ^τ = −1. Twisting kills the
  other Galois summands. So End_Q(R) = O_{K′} ⊕ O_{K′}u with u² = −1 and uα = ᾱu.
- This is a maximal order O of the definite quaternion algebra (−1, −11)_Q, ramified at {11, ∞}; a reduced-trace
  Gram determinant of 11² confirms maximality. Its class number is 2.
- Let I be a non-principal right ideal of O and X = I ⊗_O R (Serre's tensor construction). By strong approximation
  every rank-2 locally free O-module is free, so X × R ≅ R × R ≅ X × X. Put x = [X] − [R]. Then x² = 0.
- x ≠ 0: Larsen–Lunts' map K₀(Var_Q) → Z[SB_Q] exists over every field of characteristic 0. Stable birationality of
  X and R would give an isomorphism of their Albanese varieties over Q, but X ≇ R because the tensor construction
  is fully faithful and I ≇ O.

This x maps to 0 in K₀(Var_Q̄), where R becomes E₀⁴ and cancellation holds. The examples over C and Q̄ use instead a
very general abelian 4-fold or 6-fold with quaternionic multiplication by a maximal order of class number ≥ 2.

## Files

- [Proof.md](Proof.md): the general mechanism (Theorem 1), the strong-approximation lemma (Lemma 2), and the
  original argument over C.
- [Extensions.md](Extensions.md): the proof over C without Shimura's classification, the case Q̄, the fields Q and
  Q(i), minimal dimensions, the nilradical, and the characteristic-p question.
- [AllFieldsCharZero.md](AllFieldsCharZero.md): ℝ, every real closed field, every field of characteristic 0; also
  the scheme of lines of hypersurfaces in characteristic p (non-reduced F₁ on smooth X for all d ≥ N ≥ 4 in every
  characteristic by a new construction x₀H + g(x′); the char-0 bound dim F₁ ≤ N − 3 for d ≥ N fails in
  characteristic p on q-bic hypersurfaces, after Cheng arXiv:2307.06160; Fermat-type constructions fail when p | d).
  The characteristic-p non-reducedness question (unconditional ν ≠ 0) stays open.
- [SecondProofAndLines.md](SecondProofAndLines.md) (fifth pass): an independent second proof for every field of
  characteristic 0 (universal linear section over a Grassmannian, Deligne's fixed-part theorem, Hilbert
  irreducibility; no Hecke-finiteness step), nilpotents of every order over every char-0 field, the minimal witness
  dimension over ℝ is exactly 8; a further kill for ν (split Grothendieck groups of additive motive categories); and
  smooth hypersurfaces of degree q+1 in P^N, N ≥ 4, with nowhere generically reduced F₁ in characteristic p, so d < N
  happens there.

## Characteristic p

Nilpotents exist in K₀(Var_k) for every k ⊇ F̄_p and every prime p, with x² = 0 unconditional; x ≠ 0 is proved only
modulo resolution of singularities and weak factorization in characteristic p (see
[ResolutionFallout/GrothendieckRingNilpotents.md](../ResolutionFallout/GrothendieckRingNilpotents.md)).
Unconditionally, x ≠ 0 in the Grothendieck group of varieties of dimension ≤ 2 (Extensions.md, Prop. 5.2). No
realization, additive or not, detects these classes in characteristic p (Extensions.md, Lemma 5.1).

## What to check

- The cited inputs of the Q̄ case and of the nilradical results (Serre, PEL moduli, Jacobinski, Hewitt–Zuckerman).
- Prior art.

## Credits

Poonen (the tensor construction and the zero-divisor argument for K₀(Var)), Larsen–Lunts, Bittner,
Abramovich–Karu–Matsuki–Włodarczyk, Eichler and Kneser–Platonov (strong approximation), Vignéras and
Smertnig–Voight (cancellation for quaternion orders), Shimura, Bot–Cangini–van Santen (the question).
