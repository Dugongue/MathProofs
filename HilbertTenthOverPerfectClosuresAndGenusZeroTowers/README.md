# Hilbert's tenth problem over perfect closures and genus-zero towers

**Status: informal, not independently audited.** Proved modulo A. Fehm, *Existential definability in 𝔽_p(t)*, arXiv 2612.11560, Theorem 1.1. Fehm proves that theorem assuming the pole predicate constructed in his companion repository "Fpt-B" (which he describes as AI-generated, and Lean-verified for p = 3). Everything added here is elementary given that theorem.

## New input and what it is combined with

- **New (arXiv 2612.11560, Fehm, Theorem 1.1).** For each prime p there is one existential ring formula φ_p(x, u) such that for every q = p^ν and all x, u ∈ 𝔽_q(t): 𝔽_q(t) ⊨ φ_p(x, u) iff x ∈ 𝔽_q[u]. The definition is uniform in the constant field *and in the parameter u*.
- **Ours.** Three earlier packages left the field case open: PointlessCurvesAndPerfectClosuresInHilbertTenth (Open question 1: "Is H10 with parameters undecidable over the perfect closure of 𝔽_p(t)?"), UndecidableHilbertTenthOverPerfectCurveRings (Result 6 and Open question 1: the field 𝔽_q(t)^perf, and characteristic 2), and PerfectFunctionFieldsInterpretPheidasArithmeticWithPDenominators (Result 8, and §4 route (b): a Diophantine D ⊂ K^perf with t^ℕ ⊆ D and v(D) ⊆ ℤ). In the perfect closure every element is a p-th power, so the p-th-power predicates used by Pheidas, Videla and Shlapentokh carry no information there, and Eisenträger's integrality at a prime (arXiv math/0310224) supplied only one of the two classical ingredients.

The point of the combination: Fehm does not treat perfect closures, and his Corollary 1.6 (all fields F(t) of characteristic p) does not cover them, because his proof passes through the fact that 𝔽̄_p(t) is existentially closed in F̄(t), which fails for 𝔽̄_p(t) ⊂ 𝔽̄_p(t)^perf (the sentence ∃x xᵖ = t separates them). The uniformity of Theorem 1.1 in the parameter u is exactly what passes to direct limits of rational function fields whose generators change along the limit.

## Results

Call a field E of characteristic p and transcendence degree 1 over 𝔽_p a **genus-zero field** if every finitely generated subfield of transcendence degree 1 has genus 0. Write L for the relative algebraic closure of 𝔽_p in E (the constant field).

| # | Statement | Status |
|---|---|---|
| Lemma 1 | E is a genus-zero field iff E is a directed union of subfields isomorphic to rational function fields 𝔽_{q_i}(T_i). Unions of chains of genus-zero fields are genus-zero. | proved |
| Theorem 2 | For every genus-zero field E and all x, u ∈ E: E ⊨ φ_p(x, u) iff x ∈ L[u]. The same formula works for all such E. | proved modulo Fehm Thm 1.1 |
| Theorem 3 | For every genus-zero field E and every t ∈ E ∖ L: L[t] is Diophantine in E with parameter t, and there is one computable map φ ↦ φ^E from positive-existential arithmetic sentences to existential ring sentences with a constant for t such that ℕ ⊨ φ iff E ⊨ φ^E, simultaneously for all such E and t. So the existential theory of (E; +, ·, 0, 1, t) is undecidable (Σ⁰₁-complete when E is computable). | proved modulo Fehm Thm 1.1 |
| Theorem 4 | If moreover L is finite: the existential theory of E in the pure ring language is undecidable, and no algorithm decides, for f ∈ 𝔽_p[X₁, …, X_n], whether f has a zero in Eⁿ. | proved modulo Fehm Thm 1.1 |
| Corollary 5 | All of this holds for: the perfect closure 𝔽_q(t)^perf (with and without the parameter t); L(t)^perf for every algebraic L/𝔽_p, in particular 𝔽̄_p(t)^perf (with t); the radical tower L(t^{1/n} : n ≥ 1); the iterated-preimage tower t = f(T₁), T₁ = f(T₂), … of any nonconstant f ∈ 𝔽_q(X); every maximal genus-zero algebraic extension of 𝔽_q(t). Every characteristic, including 2. | proved modulo Fehm Thm 1.1 |
| Corollary 6 | For every algebraic L/𝔽_p and every p (including 2), the existential theory with inequations of the ring L[t]^perf with parameter t is undecidable. | proved modulo Fehm Thm 1.1 |
| Proposition 7 | Contrast: no genus-zero field is algebraically closed, while (𝔽_q(t)^alg, t) has decidable theory. Along 𝔽_q(t) ⊂ 𝔽_q(t)^perf ⊂ 𝔽_q(t)^alg the existential theory with t goes undecidable, undecidable, decidable. | proved (decidability by quantifier elimination for ACF) |

## Why it matters

Hilbert's tenth problem over the perfect closure of a global function field was the natural next case after Pheidas–Videla (𝔽_q(t), 1987–1994) and Shlapentokh–Eisenträger (all global function fields): it is the simplest field in positive characteristic where every element is a p-th power, so the classical method has nothing to work with. This package settles it for 𝔽_q(t)^perf in every characteristic, with or without the parameter t, and shows the answer depends only on a genus condition: every field all of whose finitely generated pieces have genus 0 has undecidable existential theory. That includes fields as large as 𝔽̄_p(t)^perf and the maximal genus-zero extensions of 𝔽_q(t), which sit directly below fields containing elliptic function fields.

## Prior art

- Fehm, arXiv 2612.11560: Theorem 1.1, Corollaries 1.2–1.6 (rational function fields L(t) for algebraic L, and F(t) for all F of characteristic p with t). Perfect closures and other genus-zero towers are not mentioned there; Corollary 1.5's direct-limit remark is over the constant field only, with the generator t fixed.
- Eisenträger, arXiv math/0310224: integrality at a prime is Diophantine over k^perf for global k of characteristic p > 2 (abstract read). H10 over k^perf is not settled there.
- Our UndecidableHilbertTenthOverPerfectCurveRings: the *rings* B^perf (p odd), via Pell equations. The field case and p = 2 were open there.
- Our PerfectFunctionFieldsInterpretPheidasArithmeticWithPDenominators, Lemma 1, already uses the same "witnesses lie in a finite level" argument for Daans' Frobenius formula; we reuse that pattern.
- Our PlainHilbertTenthOverFiniteFieldFunctionFields, Theorem 2.3: plain H10 (integer coefficients) is the same for 𝔽_q(t) and 𝔽_q(t)^perf. Combined with Fehm Cor. 1.2 this already gives the parameter-free half of Theorem 4 for 𝔽_q(t)^perf; the version with the parameter t, the other towers, and 𝔽̄_p(t)^perf need Theorem 2.

## Open questions

1. K^perf for a global function field K of genus ≥ 1. This is the case that matters for pointless curves (PointlessCurvesAndPerfectClosuresInHilbertTenth, Theorem 4). Fehm's method is written for rational function fields only.
2. ~~Parameter-free existential theory when L is infinite: 𝔽̄_p(t) and 𝔽̄_p(t)^perf.~~ **Answered (decidable), correction 2026-12-18.** An algebraically closed field is existentially closed in every extension field (Nullstellensatz), and a parameter-free existential sentence has coefficients in the prime field ⊂ 𝔽̄_p. Hence for every field L with 𝔽̄_p ⊆ L (in particular 𝔽̄_p(t) and 𝔽̄_p(t)^perf), the parameter-free existential theory of L equals that of 𝔽̄_p, which is decidable by quantifier elimination for ACF. Specialising t to all but finitely many c ∈ 𝔽̄_p shows the same phenomenon: nonconstancy is not existentially definable without the parameter t. With the parameter t the theory is undecidable (Fehm Cor. 1.6 for 𝔽̄_p(t); Theorem 2 here for 𝔽̄_p(t)^perf), so the parameter is exactly what carries the hardness. See also PlainHilbertTenthFixedUnknownsBrauerManinTestsAndCubicChains.
3. The DPRM property for 𝔽_q(t)^perf: are the existentially definable sets (with parameters) exactly the c.e. sets? This needs a Diophantine p-power graph with the exponent read out; over odd p our PerfectFunctionFields package provides the graph.
4. Positive-existential (without ≠) undecidability for the ring 𝔽₂[t]^perf.
5. Is there a field E of transcendence degree 1 over 𝔽_p, not genus-zero and not separably closed, with decidable existential theory with a parameter?

## Credits

A. Fehm (arXiv 2612.11560, Theorem 1.1 and the deductions of Corollaries 1.2 and 1.6, which we follow); H. Pasten, T. Pheidas, X. Vidaux (uniform positive-existential interpretation of arithmetic in F[t], as used by Fehm); J. Denef (polynomial rings of positive characteristic); K. Eisenträger (perfect closures); T. Pheidas, C. Videla, A. Shlapentokh (function fields); J. Lüroth.
