# A real parameter in Hilbert's tenth problem costs exactly one jump; a complex one costs nothing

**Status: written proof, not independently audited.** Full proofs are in [Proof.md](Proof.md). No Lean, no computation.

## Summary

Add to a field M ∈ {ℂ, ℝ, ℚ_p} a predicate 𝐙 for the integers and a constant for a parameter α ∈ M, and let D_M(α) be the positive-existential theory of (M; +, ·, 𝐙, α). This is Hilbert's tenth problem with one named field element. Over ℝ and over ℚ_p, D_M(α) is Turing equivalent to the jump α′ for every α. For transcendental α the reductions are uniform 1-reductions, and a single field unknown already suffices for completeness: one real square root over ℝ, one p-adic square root (cube root for p = 2) over ℚ_p. With zero field unknowns, or over ℂ with any number of unknowns, the parameter is invisible: the problem is the same 1-complete c.e. set for every transcendental α. So natural Diophantine invariants of a parameter realise exactly the two branches that Martin's conjecture allows, constant on a cone and the jump. The switch is sharp: it happens between zero and one field unknowns, and only in the rigid fields ℝ and ℚ_p. We place this against the theorem of B. Kjos-Hanssen (Palomar entry PALOMAR-2026-12-11-000059), Part I of Martin's conjecture for Borel countable-to-one maps. It implies that no Borel, Turing-invariant post-processing of these problems with countable fibres can fall below or sideways of the parameter on a cone. What remains open is an intermediate Diophantine invariant strictly between α and α′, a Diophantine form of Sacks's question.

## Main theorems

**Theorem A (ℂ: invisible).** For transcendental α, β ∈ ℂ, Th(ℂ, 𝐙, α) = Th(ℂ, 𝐙, β). The common positive-existential part is a 1-complete c.e. set, and the same holds for algebraic α. The same conclusion holds for (α, f₁(α), …, f_r(α)) off a countable set, when z, f₁, …, f_r are algebraically independent entire functions (for example f₁ = exp).

**Theorem B (ℝ: one jump).** D_ℝ(α) ≡_T α′ for every real α. For transcendental α, α′ ≤₁ D_ℝ^{(1)}(α) ⊆ D_ℝ(α) ≤₁ α′ by α-independent computable maps. The lower bound uses a single equation (wα − b)(b + 1 − wα)z² = 1 in one real unknown z, beside integer conditions. With zero real unknowns, D_ℝ^{(0)}(α) is one fixed 1-complete c.e. set for all transcendental α.

**Theorem C (ℚ_p: one jump).** The same as Theorem B over ℚ_p. The one-unknown witness is W²y² = W² + p(wα − a)² for p odd and W³y³ = W³ + 2(wα − a)³ for p = 2, using ℤ_p = {x : ∃y y² = 1 + px²} (respectively y³ = 1 + 2x³).

**Theorem D (bilinear value systems over ℤ[α]).** For transcendental real α and nonzero B over ℤ[α], the bilinear value problem MAN_B(ℤ[α]) does not depend on α, and it is c.e.-complete by Manin 7.2 (D. Ganz, Hexagon 2612.00484) over ℤ[t] ≅ ℤ[α]. Allowing one real unknown and one equation Pz² = 1 makes it α′-complete. This second clause assumes Manin 7.2 holds in Diophantine-definability form; see the caveat in Proof.md §4.

**Corollary E (Martin placement).** D_ℂ, D_ℝ^{(0)}, D_{ℚ_p}^{(0)} are constant on a cone. D_ℝ, D_{ℚ_p}, D_ℝ^{(1)}, D_{ℚ_p}^{(1)} are uniformly Turing invariant and equal to the jump on a cone. No fragment D_M^{(k)} is intermediate.

**Corollary F (Kjos-Hanssen envelope).** Let M be ℝ or ℚ_p, and let Ψ be a Borel map from M into Cantor space that preserves Turing equivalence and has countable fibres (for example any such post-processing of D_M). Then α ≤_T Ψ(α) on a cone.

## Relation to the Palomar entry

- Entry PALOMAR-2026-12-11-000059, author B. Kjos-Hanssen, theorem `PalomarMartin.countableToOne_partOne`, source repository github.com/bjoernkjoshanssen/martin at commit 7f9c7073a8714f08bd471a219c4964ada9349beb (archived fork under PalomarArchive), Lean 4.36.0 with Mathlib; permitted axioms propext, Quot.sound, Classical.choice.
- Definition fidelity, checked against `Challenge.lean`. Reducibility is Mathlib's `TuringReducible` on Boolean oracles. `TuringInvariant f` means x ≡_T y ⇒ f x ≡_T f y, with no uniformity assumption. `CountableToOne f` means every literal fibre {x | f x = y} is countable. The hypothesis `Measurable f` is for the Borel σ-algebra on ℕ → Bool. The conclusion is ∃b, {x | b ≤_T x} ⊆ {x | x ≤_T f x}. There are no extra hypotheses: Borel determinacy and Lusin–Novikov are proved inside the development, not assumed. The statement matches the advertised theorem; it is unconditional.
- Mathematical sources named in the entry: T. Steifer, "On the nonuniversality of Turing equivalence" (arXiv 2612.13960, Lemma 3.1); S. Manthe's Lean formalisation of Borel determinacy (arXiv 2502.03432).
- Role here: Corollary F uses the entry as a named input. Theorems A–D do not depend on it. They supply the concrete arithmetic side, explicit maps that land in each branch the theorem leaves possible.

## Results

| # | Statement | Status |
|---|---|---|
| A | Th(ℂ, 𝐙, α) is independent of transcendental α; D_ℂ(α) is 1-complete c.e. for all α; analytic-function variant off a countable set | PROVED |
| B | D_ℝ(α) ≡_T α′ for all α; uniform ≡₁ on transcendentals; one real unknown suffices; zero real unknowns gives a constant set | PROVED |
| C | Same over ℚ_p with one p-adic unknown | PROVED |
| D1 | MAN_B(ℤ[α]) is independent of transcendental α and c.e.-complete | PROVED (from Manin 7.2) |
| D2 | MAN_B(ℤ[α]) plus one real unknown is α′-complete | CONDITIONAL on Manin 7.2 holding in Diophantine-definability form (not re-checked) |
| E | Constant/jump placement; switch exactly between 0 and 1 field unknowns, only for rigid fields | PROVED |
| F | Borel, Turing-invariant, countable-fibre post-processing of D_ℝ or D_{ℚ_p} is above the identity on a cone | PROVED from Palomar entry 000059 (Kjos-Hanssen) |
| Q | Is there a Borel invariant Ψ with α <_T Ψ(α) <_T α′ on a cone built from these problems? | OPEN (Diophantine form of Sacks's question; would contradict Steel's theorem if uniformly invariant) |

## Open questions

1. (Diophantine Sacks question.) Is there a decidable set S of sentences such that α ↦ D_ℝ(α) ∩ S is Turing invariant and strictly between α and α′ on a cone? By Steel's theorem it cannot be uniformly invariant.
2. Integer-unknown counts with a parameter: what is the least n such that α′ ≤_T D_ℝ^{(1)}(α) restricted to n integer unknowns? Is it the same n for every transcendental α?
3. Other expansions. Does (ℂ, 𝐙, α, |·|) (complex absolute value, which recovers order on ℝ) behave like ℝ? Which o-minimal or analytic expansions of ℝ keep the cost at exactly one jump? Schanuel-type expansions (ℝ, exp) with a parameter are a natural test.
4. Second clause of Theorem D: verify that Manin 7.2's reduction is a positive-existential definition, so that the parameters can be shared with the real witness.

## Credits

B. Kjos-Hanssen (Palomar entry PALOMAR-2026-12-11-000059, Lean formalisation); T. Steifer (arXiv 2612.13960, also Hexagon 2612.00938); Slaman–Steel and Steel (Martin's conjecture for uniformly invariant maps); Davis–Putnam–Robinson–Matiyasevich; Tarski; Macintyre; Denef (ℤ Diophantine in ℤ[t]); D. Ganz (Manin 7.2, Hexagon 2612.00484). Theorems A–F and the threshold formulation are written here. The ingredients are classical, so parts may be folklore. Written proof, not independently audited.
