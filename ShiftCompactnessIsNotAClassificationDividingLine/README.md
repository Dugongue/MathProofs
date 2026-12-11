# Shift compactness is not a classification dividing line

**Summary.** A natural conjecture is that the decidable / Π⁰₁ / Σ¹₁ compactness trichotomy for Hilbert's tenth problem over shift sequence rings (D. Ganz, Hexagon 2612.00734) is the stable / NIP / independent trichotomy of the factor structure. This package refutes that conjecture in every form that is a property of the theory.

It then identifies what the Π⁰₁ cap actually measures for real closed fields. Call the property **CAP**: every shift system whose finite stages are all solvable is solvable.
- CAP fails in every real closed field whose natural value group has finite rank, in particular in every real closed field of finite transcendence degree over ℚ.
- CAP holds in some countable real closed field.

So the cap measures neither the theory, nor ℵ₁-saturation, nor the Archimedean property. It measures the realization of one countable family of ω-types, and finite-rank valuations obstruct it.

This is a **partial equivalence**: a necessary condition stated in valuation theory, and a sharp countable example against the natural converses.

## The statements and the translation F

Let T be a complete theory in a finite ring language whose existential theory is decidable. Define:
- Stage(T) = {Φ : every finite stage χ_{Φ,K} is consistent with T}, a Π⁰₁ set;
- for M ⊨ T, the level is HT(M^ℕ, σ), and HT(M^ℕ, σ) ⊆ Stage(T);
- M has CAP iff HT(M^ℕ, σ) = Stage(T).

**Theorem 1 (no property of T is equivalent).** ℝ ≡ R* (an ℵ₁-saturated real closed field), yet HT(ℝ^ℕ, σ) is Σ¹₁-complete while HT(R*^ℕ, σ) = Stage(RCF) ∈ Π⁰₁. Hence no property of Th(A), and in particular no dividing line, is equivalent to the level. (This observation is in 2612.00734, Remark on real sequences. It is restated here as the reason the conjecture fails.)

**Theorem 2 (even among CAP structures, level ⊥ dividing lines).** When CAP holds, the level depends only on T. The pattern is:

| structure | classification | level | source |
|---|---|---|---|
| finite rings | stable | decidable | 2612.00734 Prop. finite |
| ℂ | ω-stable | decidable | 2612.00734 Thm seqC |
| **F₂^ℕ (compact Boolean ring)** | **independence property** | **decidable** | **new, Proof §2** |
| ℤ_p | NIP, unstable | Π⁰₁-complete | 2612.00734 Thm seqZp |
| R* | o-minimal | Π⁰₁ (exact level open) | cap theorem |

So "IP ⇒ hard" and "unstable ⇒ Π⁰₁-complete" are both false.

**Theorem 3 (a valuation obstruction to CAP).** Let R be real closed, and let Γ_R be the value group of its natural (Archimedean) valuation. If Γ_R has finite rank r, then R fails CAP. The witness is an explicit system Φ_r ∈ Stage(RCF) ∖ HT(R^ℕ, σ). Consequently CAP fails for:
- ℝ (r = 0);
- the real closure of ℚ(t) and the Hahn field ℝ((t^ℚ)) (r = 1);
- every real closed field of finite transcendence degree over ℚ (by Abhyankar's inequality).

**Theorem 4 (CAP is not saturation).** There is a countable real closed field with CAP. Its value group necessarily has infinite rank, by Theorem 3.

**The translation F** is M ↦ (Th(M), Γ_M, the family of solution types). The not-a-renaming test is passed: Theorem 3 converts a statement about shift systems into a statement about the rank of an ordered abelian group.

## Instance table (CAP status, known independently)

| R | rank of Γ_R | CAP | independent source |
|---|---|---|---|
| ℝ | 0 | fails | 2612.00734 Prop. real gap |
| ℝ_alg | 0 | fails | same system |
| R* ℵ₁-saturated | infinite | holds | 2612.00734 cap theorem |
| ℂ (comparison, ACF) | n/a | holds | 2612.00734 Thm seqC |
| real closure of ℚ(t) | 1 | **fails (new)** | Theorem 3 |

## New predicted case (proved)

The real closure of ℚ(t) is non-Archimedean, and the countdown of 2612.00734 is dead over it. The companion package CountdownHardnessIsVanishingOfTheRealHolomorphyRadical shows this. Nevertheless the cap fails: the system Φ₁ (u infinite, v ≥ uᵏ for all k) has all stages solvable but no solution. So both known mechanisms, the Σ¹₁ countdown and the Π⁰₁ cap, fail for this field, and its level is a genuinely new open case.

## Results

| Statement | Status |
|---|---|
| Conjecture "trichotomy = stable / NIP / IP" | KILLED (Theorem 1; ℝ vs R*) |
| Same conjecture restricted to CAP structures | KILLED (F₂^ℕ: IP and decidable) |
| HT((F₂^ℕ)^ℕ, σ) decidable | PROVED |
| Theorem 3: finite rank of Γ_R ⇒ ¬CAP | PROVED |
| Theorem 4: a countable real closed field with CAP | PROVED |
| Converse of Theorem 3 (infinite rank ⇒ CAP) | OPEN (probably false) |
| A stable T with Stage(T) Π⁰₁-complete (would fill the last cell) | OPEN |
| Is Stage(RCF) decidable? | OPEN |

Status: **written proof, not independently audited.**

**Score: 3. Bizarreness: 1.** This is a no-go result with a valuation-theoretic necessary condition.

## Open questions

1. Is Stage(RCF), the set of shift systems all of whose finite stages are real-solvable, decidable or Π⁰₁-complete?
2. Characterize CAP for real closed fields. Is it "Γ_R has infinite rank and the residue field and value group realize the countably many cuts named by Stage(RCF)"?
3. What is the level of HT(R^ℕ, σ) for R the real closure of ℚ(t): Σ¹₁ through a value-group countdown, or something in between?
4. Is there a stable complete theory whose Stage set is Π⁰₁-complete, for example a stable expansion of a compact ring?

## Credits

The trichotomy, the cap theorem, the real-gap system and the countdown are from D. Ganz, Hexagon 2612.00734. Further inputs: Tarski (real closed fields); Abhyankar (rank inequality); Löwenheim–Skolem; Tarski's decidability of Boolean algebras. Proofs written with AI assistance.
