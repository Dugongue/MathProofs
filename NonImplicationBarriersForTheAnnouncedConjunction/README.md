# Non-implication barriers for the announced conjunction

**Status: informal, not independently audited.**

**Label.** Unconditional (statements about the announced Alpöge statements, Dec 2026; proofs not public). Theorems N3 and N4 concern the conjunction of all 41 statements, used jointly through their logical form as computed in LogicalComplexityOfTheAnnouncedDiophantineStatements and BrodyHyperbolicityIsSigmaTwoAndTheRemainingAnnouncedClauses.

## Question

Can one prove that the full conjunction Φ of the announced statements implies **neither** rank computability for elliptic curves over ℚ, **nor** any instance of Schanuel's conjecture, **nor** Manin's conjecture for any explicit log-Fano family? The natural method is a model of Φ in which the target fails. We determine exactly which such proofs are possible.

## Results

**Theorem N1 (Gödel barrier).** For every sentence X and every true or false Φ: if ZFC proves "ZFC + Φ ⊬ X", then ZFC is inconsistent. So no non-implication from the conjunction, for any target, is a theorem of ZFC. Every honest non-implication is either
- relative (of the form Con(ZFC + Φ) → Con(ZFC + Φ + ¬X)),
- over a weaker base theory, or
- about a reinterpretation of symbols that Φ does not mention.

**Theorem N2 (forcing no-go).** The following targets are arithmetical:
- "the Mordell–Weil rank over ℚ is computable" is Σ⁰₃, because rank is limit-computable from below;
- "Manin's asymptotic N(B) ~ cB(log B)^{ρ−1} holds for an explicit family with computable c" is Π⁰₃;
- every Schanuel instance at computable points, e.g. "e + π is transcendental" or "e and π are algebraically independent", is Π⁰₂.

The conjunction Φ minus statements 29 and 30 (Zilber–Pink) is absolute (Corollary E of the companion package). Hence, for each target X:
- X has the same truth value in V, in L and in every forcing extension;
- if X is true, every model of ZFC + Φ + ¬X has non-standard integers;
- forcing, inner models and symmetric models cannot separate X from Φ.

The non-implications asked for are therefore Gödel-type phenomena, if they hold at all.

**Theorem N3 (the Π⁰₁ core cannot buy growth).** Let Φ₁ be the conjunction of all clauses classified Π⁰₁ in the two tables. Examples: ERH, Dedekind, Artin, abc over ℚ and over fields, Szpiro, effective Roth/Ridout/Subspace, effective Mordell, uniform Mordell counts, uniform torsion, Serre uniformity, Lang–Silverman, and the explicit Skolem bounds. Assume Φ₁ is true, as it is under the announcement. If PA + Φ₁ proves a Π⁰₂ sentence ∀x∃y θ(x, y), with θ bounded, then x ↦ min{y : θ(x, y)} is bounded by a PA-provably total function, hence by some F_α with α < ε₀. In particular:
- PA + Φ₁ does not prove the Paris–Harrington principle, Goodstein's theorem, or the totality of F_{ε₀};
- any proof from PA + Φ₁ of a Π⁰₂ certificate form of rank computability, "every E has a descent certificate of size ≤ y matching r independent points", yields an ε₀-recursive bound on certificate sizes.

The Ackermann constants in the statements (Ack(32, g) and so on) do not raise this ceiling: as parts of Π⁰₁ sentences they assert no totality.

**Theorem N4 (exponential reducts).** Work in the standard universe with one new function symbol E and the algebraic exponential axioms T_E: E is a group homomorphism (ℂ, +) → (ℂ*, ·), surjective, with cyclic kernel. For every n ≥ 1 and every ℚ-linearly independent z₁, …, z_n ∈ ℚ̄, there is an interpretation of E satisfying T_E in which the Schanuel instance tr.deg ℚ(z, E(z)) ≥ n fails. Φ does not mention E, so it holds there unchanged. With "E holomorphic" added, the models are exactly E(z) = exp(az) with a ≠ 0. For n = 1 they still break instances. For n ≥ 2 they cannot do so by making E(z_i) algebraic (Gelfond–Schneider). Any other failure would be a failure of Schanuel for exp itself. So for one-variable instances the normalisation E′(0) = 1 is the input that a derivation from Φ would have to use.

## What this means for the three targets

| Target | Logical form | Strongest non-implication available |
|---|---|---|
| Rank computable | Σ⁰₃ | None over ZFC (N1); no forcing model (N2); growth ceiling on Π⁰₂ certificate forms from the Π⁰₁ core (N3) |
| Manin for an explicit log-Fano family | Π⁰₃ | None over ZFC (N1), no forcing model (N2). Several log-Fano cases (toric, flag varieties) are ZFC theorems, so "Φ does not imply Manin for any family" is false as stated |
| Schanuel instances | Π⁰₂ at computable points | None over ZFC (N1); in the algebraic exponential reduct every algebraic instance fails in some model (N4) |

## Why "jointly"

N1 and N2 need the logical form of the **whole** conjunction: its absoluteness (minus Zilber–Pink) comes from classifying every clause, and one Σ¹₂ or Π¹₃ clause could break N2. N3 needs every Π⁰₁ clause collected into one Π⁰₁ sentence. N4 needs that no clause mentions the exponential except through the standard analytic definitions, which the reduct leaves untouched.

## Prior art

Gödel's second incompleteness theorem; Shoenfield and Mostowski absoluteness; Kreisel and Wainer on provably recursive functions of PA (F_α, α < ε₀); Paris–Harrington; Kirby–Paris (Goodstein); Gelfond–Schneider; Zilber's pseudo-exponentiation (for the general theme of exponential reducts). All cited by name. Our earlier package ZilberPinkCannotReachSchanuelExactGap gave a twist barrier for statement 29 alone.

## Open questions

1. Is Con(ZFC + Φ) → Con(ZFC + Φ + "rank is not computable") provable? By N1–N2 any proof must build ω-non-standard models.
2. Do the Σ⁰₃–Σ⁰₅ clauses (19, 41, Vojta 24) raise the provably recursive functions of PA + Φ above ε₀? N3 covers only the Π⁰₁ core.
3. Is there a natural first-order theory T of exponentiation, weaker than "holomorphic with E′(0) = 1", in which Φ ∧ T proves some Schanuel instance with n ≥ 2?

## Credits

K. Gödel; J. Shoenfield; A. Mostowski; G. Kreisel; S. Wainer; J. Paris; L. Harrington; L. Kirby; A. Gelfond; T. Schneider; B. Zilber. L. Alpöge and coauthor, announced statements, December 2026 (Lean statements only).

Proofs: [Proof.md](Proof.md).
