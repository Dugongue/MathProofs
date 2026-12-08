# Perfect function fields interpret Pheidas arithmetic with p-power denominators

**Status: written proof, not independently audited.**

Hilbert's tenth problem over a global function field K of odd characteristic is undecidable. The standard proof (Pheidas,
Shlapentokh, Eisenträger) needs a Diophantine p-power graph {(f, h) : f = h^{p^s}, s ∈ N} and Diophantine integrality at
one prime. Over the perfect closure K^perf, Eisenträger proved integrality at a prime. The p-power graph was missing,
because every element is a p-th power. Whether H10 over K^perf is undecidable remained open.

This package supplies the p-power graph over K^perf. It shows that the valuation method then interprets exactly the
structure M = (Z[1/p]_{≥0}; 0, 1, +, |_p) instead of Pheidas' structure on N. The open question becomes a question
about M.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Daans' Frobenius-orbit formula ψ_g transfers to K^perf: it defines the orbit f = h^{p^s}, s ∈ Z, on transcendental elements | Proved |
| 2 | The p-power graph with s ∈ N is Diophantine over K^perf (p odd), using ψ_g and the valuation ring of a prime to fix the sign of s | Proved |
| 3 | Exact interpretation: an effective map φ ↦ φ* with K^perf ⊨ φ* iff M ⊨ φ, for all positive-existential sentences φ of {0, 1, +, \|_p} | Proved |
| 4 | Hence Th_∃⁺(M) ≤_m H10 with parameters over K^perf. If Th_∃⁺(M) is undecidable, H10 over K^perf is undecidable (all K, p odd), and parameter-free H10_Z(F_p(X)) is undecidable for pointless curves X of genus ≥ 2 | Proved (conditional consequence) |
| 5 | Scaling: M ⊨ φ iff φ[1 := p^K] holds in N for some K | Proved |
| 6 | M and N differ: e.g. x \|_p y ∧ (x+1) \|_p (y+1) is the diagonal on N but has the solutions (p^{−r}, p^r) and others on M | Proved |
| 7 | Integrality lemma: x ∈ Z[1/p], (p^m − 1)x ∈ Z ⟹ x ∈ Z; a positive-existential formula defines in M the integers p^f(p^{km} − 1)/(p^m − 1) | Proved |
| 7b | For p ≥ 5, a four-atom positive-existential formula defines exact multiplication by powers of p, {(x, p^b, xp^b)}, in M and in N | Proved |
| 8 | Undecidability of H10 with parameters over K^perf | OPEN |

## Open questions

1. Is the positive-existential theory of (Z[1/p]_{≥0}; 0, 1, +, |_p) undecidable? A positive-existential definition of N
   (or of multiplication) there would settle the main question.
2. Is there a Diophantine D ⊂ K^perf with t^N ⊆ D and v(D) ⊆ Z? Local conditions cannot supply it; a global, ψ_g-type
   condition would be needed.
3. Characteristic 2: integrality at a prime over K^perf is not available as cited.

## Credits

T. Pheidas (undecidability of the positive-existential theory of (N; 0, 1, +, |_p), Proc. AMS 1987; F_q(t)); N. Daans
(arXiv 2509.02290: Lemma 4.2, Theorems 4.3 and 5.1, whose pattern the interpretation follows); H. Pasten (Frobenius-orbit
definability); K. Eisenträger (integrality at a prime over perfect closures, arXiv math/0310224); A. Shlapentokh and
C. Videla (function fields of positive characteristic).
