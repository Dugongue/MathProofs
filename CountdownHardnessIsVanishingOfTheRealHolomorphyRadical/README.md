# Countdown hardness is the vanishing of the real holomorphy radical

**Summary.** The Σ¹₁ side of the compactness trichotomy (D. Ganz, Hexagon 2612.00734) has two mechanisms. The first is a Diophantine copy of the integers. The second, used for real and rational sequences, is a *countdown*: a fixed computable family of shift systems S_e in which registers that are sums of four squares are decremented. In the paper, this countdown forces integrality through the Archimedean property, so its scope there is the subrings of ℝ. This package determines exactly the fields K over which the countdown is a valid reduction of the Σ¹₁-complete set IF to HT(K^ℕ, σ). The condition comes from real algebra.

**The countdown works over K ⇔ K is formally real and no nonzero element of K is infinitesimal in every ordering of K.** The right-hand side can be restated as: the real holomorphy ring H(K) has zero Jacobson radical. When the condition fails, every S_e is solvable, so the reduction collapses completely. Archimedean-ness is not the dividing line. ℝ(t) has no Archimedean ordering, yet the countdown works over it, so HT(ℝ(t)^ℕ, σ) is Σ¹₁-complete. This field is outside the scope of 2612.00734 and of Pogudin–Scanlon–Wibmer, whose results cover subfields of ℝ.

## The equivalence and the translation F

- **Class.** Fields K of characteristic 0.
- **P(K):** the computable map e ↦ S_e of 2612.00734 (Lemma "countdown") satisfies e ∈ IF ⇔ S_e has a solution in K^ℕ.
- **F(K):** the space of orderings X_K together with the infinitesimal ideals I_P (P ∈ X_K). Equivalently, the real holomorphy ring H(K) = {x : n − x² ∈ ΣK² for some n}.
- **Q(K):** K is formally real and ⋂_{P ∈ X_K} I_P = 0. Equivalently, there is no H ∈ K with H − n ∈ ΣK² for every n ∈ ℕ. Equivalently again, Jac(H(K)) = 0.

**Theorem A.** Let K be a field of characteristic 0.
1. If Q(K) holds, then e ↦ S_e reduces IF to HT(K^ℕ, σ). Hence HT(K^ℕ, σ) is Σ¹₁-hard and not hyperarithmetical, and its complement is Π¹₁-hard.
2. If there is H ∈ K with H − n ∈ Σ₄K² for all n, then S_e is solvable in K^ℕ for every e.
3. Hence P(K) ⇔ Q(K) for every K with Pythagoras number p(K) ≤ 4, and for every K satisfying Q(K). This includes all real closed fields, ℚ, number fields, ℝ(t), ℝ((t)), ℂ and ℚ_p.

**Not a renaming.** P is a statement about infinite sequences and shift systems. Q is a statement about the real spectrum: orderings, real places and the real holomorphy ring. Two features show that the translation does work:
- The obvious guess "K is Archimedean" is wrong in one direction, since ℝ(t) and ℝ(x₁,…,xₙ) satisfy P.
- The guess "K is formally real" is wrong in the other, since ℵ₁-saturated real closed fields and ℝ((t)) fail P.

## Instance table (both sides known independently)

| K | Q(K) (real algebra) | level of HT(K^ℕ,σ), known independently | agree |
|---|---|---|---|
| ℝ | yes (Archimedean, H(ℝ) = ℝ a field) | Σ¹₁-complete (2612.00734 Thm seqR; undecidable by PSW Thm 3.6) | yes |
| ℚ, ℚ(√2), ℝ_alg | yes | Σ¹₁-complete (2612.00734) | yes |
| ℂ | no (not formally real) | decidable (2612.00734 Thm seqC) | yes: countdown dead |
| ℚ̄ | no (not formally real) | decidable (Ovchinnikov–Pogudin–Scanlon difference Nullstellensatz for algebraically closed fields, plus computability of ℚ̄) | yes: countdown dead |
| ℵ₁-saturated real closed R* | no (infinitesimals exist, H(R*) = finite elements) | Π⁰₁ (2612.00734 cap theorem) | yes: countdown dead |

## New predicted case (proved)

**Theorem B.** Let V be an irreducible real algebraic variety with a smooth real point, and K = ℝ(V). In particular this covers K = ℝ(x₁,…,xₙ) and ℝ(t). Then Q(K) holds, so HT(K^ℕ, σ) is Σ¹₁-hard. For K = ℝ(x₁,…,xₙ) it is Σ¹₁-complete, because K has an arithmetical Σ¹₁ presentation.

These fields embed in no Archimedean field, so neither the Archimedean argument of 2612.00734 nor PSW applies.

Predicted dead cases, where Q fails and the level is open: ℝ((t)), the Hahn field ℝ((t^ℚ)), the real closure of ℚ(t), and ℚ_p. The countdown gives nothing for them. For the real closure of ℚ(t), the companion package ShiftCompactnessIsNotAClassificationDividingLine shows that the cap theorem gives nothing either, so its level is genuinely open.

## Results

| Statement | Status |
|---|---|
| Theorem A.1 (soundness of the countdown under Q) | PROVED |
| Theorem A.2 (total collapse when an "everywhere-infinite" Σ₄ element exists) | PROVED |
| Theorem A.3 (exact iff for p(K) ≤ 4 or Q(K)) | PROVED |
| Q(K) ⇔ Jac(H(K)) = 0 | PROVED, citing Becker and Schülting (maximal ideals of H(K) ↔ real places) |
| Theorem B for ℝ(x₁,…,xₙ) | PROVED (explicit orderings through points) |
| Theorem B for general ℝ(V) | PROVED, citing the existence of orderings centred at smooth real points (Bochnak–Coste–Roy) |
| Exact iff for fields with p(K) > 4 and ¬Q(K) | OPEN (a gap between Σ₄ and Σ) |
| Level of HT(K^ℕ,σ) for ℝ((t)), ℚ_p, the real closure of ℚ(t) | OPEN |

Status: **written proof, not independently audited.**

**Score: 4. Bizarreness: 3.** A Σ¹₁ lower-bound mechanism from the analytic hierarchy coincides with the vanishing of the Jacobson radical of the real holomorphy ring, an object from the theory of quadratic forms and real places. The payoff is a new Σ¹₁-complete case, real rational function fields.

## Open questions

1. Is HT(ℝ((t))^ℕ, σ) Σ¹₁-hard by another mechanism, for example a valuation countdown, or is it lower?
2. Close the Σ₄/Σ gap: is there a field of characteristic 0 with an everywhere-infinite element but no H with H − n ∈ Σ₄K² for all n?
3. Rings: for subrings A of formally real fields, is the right condition the vanishing of the Jacobson radical of the real holomorphy ring of A?
4. Does ℝ(t) admit a Diophantine copy of ℤ inside the sequence ring, giving a second proof through the sequence-coding principle?

## Credits

The countdown systems S_e and the Σ¹₁ upper bounds are from D. Ganz, Hexagon 2612.00734. Further inputs:
- G. Pogudin, T. Scanlon, M. Wibmer (undecidability over real sequences);
- A. Ovchinnikov, G. Pogudin, T. Scanlon (difference elimination);
- E. Becker and H.-W. Schülting (real holomorphy rings);
- E. Artin (sums of squares as totally positive elements);
- J. Bochnak, M. Coste, M.-F. Roy (orderings centred at real points);
- Y. Pourchet and T. Y. Lam (Pythagoras numbers).

Proofs written with AI assistance.
