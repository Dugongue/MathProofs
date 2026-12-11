# Point-counting measures on the hyperbolic part of the Grothendieck ring

**Status: informal, not independently audited.**

**Label.** Given the announced Alpöge statements (Dec 2026; proofs not public), used jointly: 25 (BombieriLangConjecture: clauses `HyperbolicFinite` and `BombieriLang`), 28 (UniformBombieriLang, clause `Count`) and 32 (TorsionConjecture, clause `Torsion`). The derivations are proved. Theorem A and the structural parts of Theorem D are unconditional.

## Question

The Grothendieck ring K₀(Var_F) of a number field F has nonzero nilpotents built from abelian varieties (our K₀ paper: x = [A′] − [A] with A′ × A ≅ A × A), and a nonzero local–global kernel Ш_K₀(F) built from genus-one torsors (package GenusOneTorsorsGiveSquareZeroClassesInTheGrothendieckRing). Both constructions live on varieties without rational curves. Rational points are additive under cut-and-paste but not cancellative, so #X(F) is *not* a priori a function of [X]. On which part of K₀ do the announced finiteness statements turn F-point counts into a genuine ring homomorphism, and what does that homomorphism see?

## Classes used

F is a number field with a fixed embedding ι: F → ℂ. All varieties are over F.

- **H^B**: smooth projective X with X_ι(ℂ) Brody hyperbolic (every holomorphic ℂ → X_ι(ℂ) is constant).
- **H^G**: smooth projective X such that every closed integral subvariety of X_{F̄} is of general type (points included). "Hereditarily of general type".
- **H**: smooth projective X each of whose connected components is isomorphic to Y × Z with Y ∈ H^B, Z ∈ H^G (Y or Z may be Spec F). Closed under products and contains every 0-dimensional variety.
- **H⁺**: smooth projective X each of whose connected components is isomorphic to Y × Z × T with Y × Z as above and T a torsor (possibly trivial) under an abelian variety A over F.

R_F ⊂ R⁺_F ⊂ K₀(Var_F) are the subgroups spanned by the classes of members of H, resp. H⁺.

## Results

| # | Statement | Status |
|---|---|---|
| A | R_F and R⁺_F are subrings. Their underlying groups are free abelian, with basis the isomorphism classes of *connected* members of H, resp. H⁺. In particular [X] = [X′] with X, X′ ∈ H⁺ connected implies X ≅ X′ | PROVED, unconditional (Larsen–Lunts, cited by name) |
| B | There is a unique ring homomorphism N_F: R_F → ℤ with N_F([X]) = #X(F) for every X ∈ H. Same for every finite extension F′/F (base change preserves H) | PROVED from 25 (two clauses) |
| C | For Z ∈ H^G cut out in ℙ^M by forms of degree ≤ δ, and [F:ℚ] ≤ σ, σ ≥ max(M, δ): #Z(F) ≤ (M+1)·ack(23, σ+1). Hence N_F([Y × Z]) ≤ #Y(F)·(M+1)·ack(23, σ+1) | PROVED from 28 |
| D | There is a unique ring homomorphism μ_F: R⁺_F → ℤ[FGAb] (monoid ring of isomorphism classes of finitely generated abelian groups under ⊕) with μ_F([Y×Z×T]) = #Y(F)·#Z(F)·[T(F) ≠ ∅]·⟨A(F)⟩. It kills every nilpotent of R⁺_F, in particular the abelian-variety nilpotents of the K₀ paper; it does not kill Ш_K₀: μ_F([C_ξ] − [E]) = −⟨E(F)⟩ ≠ 0 for ξ ∈ Ш(E/F) ∖ 0 | PROVED from 25; structure unconditional |
| D′ | Composing with ⟨G⟩ ↦ #G_tors·t^{rk G} gives a ring homomorphism τ_F: R⁺_F → ℤ[t]. **Jointly**, for a connected Z × T (Z ∈ H^G as in C, A of dimension g): the coefficient of τ_F([Z × T]) is at most (M+1)·ack(23, σ+1)·(ack(6, g+9)·[F:ℚ])^{ack(6, g+9)}, while its t-degree (the Mordell–Weil rank) is bounded by none of the 41 statements | PROVED from 28 and 32 jointly |

**Why jointly.** Theorem B uses the Brody clause of 25 for the H^B factor and its Bombieri–Lang clause (or 28) for the H^G factor. Neither factor class is known to lie in the other: "hereditarily of general type ⇒ Brody hyperbolic" and its converse are Lang's conjectures, open. So the finiteness of N_F on mixed products Y × Z needs both clauses. In D′ the bound on #Z(F) comes only from 28 and the bound on #A(F)_tors only from 32. Neither statement bounds the other factor: 28 is about varieties all of whose subvarieties are of general type, which abelian varieties are not, and 32 says nothing about non-group varieties. Theorem C is the only place where an explicit size enters.

## Corollaries

1. **Point counts are motivic on H.** If Σ nᵢ[Xᵢ] = Σ mⱼ[Yⱼ] in K₀(Var_F) with all Xᵢ, Yⱼ ∈ H, then Σ nᵢ#Xᵢ(F) = Σ mⱼ#Yⱼ(F), even though K₀ equalities may involve auxiliary varieties with infinitely many points.
2. **Consistency with the K₀ paper.** μ_F(x) = 0 for the nilpotents x = [A′] − [A] (cancellation in finitely generated abelian groups gives A′(F) ≅ A(F)). Since ℤ[FGAb] is reduced, this is forced. So the announced statements create no tension with the non-reducedness of K₀.
3. **Global points detect the local–global kernel.** Ш_K₀(F) ∩ R⁺_F ≠ 0 whenever some Ш(E/F) ≠ 0, and μ_F is nonzero on it although every local realization K₀(Var_F) → K₀(Var_{F_v}) kills it. The companion package LocalGlobalKernelOfTheGrothendieckRingFromHyperbolicTwists gives Ш_K₀-classes inside R_F itself (genus-3 curves).

## Prior art

Larsen–Lunts (stable birational quotient of K₀, Moscow Math. J. 2003; its validity over any field of characteristic 0 as stated by Lin–Shinder, arXiv 2207.07389, §2: cited by name, not opened). Kollár (rational maps to varieties without rational curves extend; Rational Curves on Algebraic Varieties: cited by name). Kobayashi–Ochiai (finiteness of dominant maps to varieties of general type: cited by name). Viehweg, Kollár (subadditivity with base of general type: cited by name). Point-counting measures over finite fields and Euler-characteristic measures are classical; a measure counting *global* rational points, defined on the hyperbolic and abelian part of K₀, we did not find.

## Open questions

1. Is R_F reduced? It is if the multiplicative monoid of connected members of H has unique factorization up to the Galois-twisting described in the companion package.
2. Is there an explicit bound for #Y(F), Y ∈ H^B, from the announced statements? The Brody clause is qualitative.
3. Does μ_F separate R⁺_F ∩ Ш_K₀(F)?

## Credits

L. Alpöge and coauthor, announced statements, December 2026 (Lean statements only). M. Larsen, V. Lunts; H.-Y. Lin, E. Shinder; J. Kollár; S. Kobayashi, T. Ochiai; E. Viehweg; R. Brody; S. Lang. Our packages GenusOneTorsorsGiveSquareZeroClassesInTheGrothendieckRing and the K₀ non-reducedness paper (abstract only used).

Proofs: [Proof.md](Proof.md).
