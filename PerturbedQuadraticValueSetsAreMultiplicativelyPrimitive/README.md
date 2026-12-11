# Perturbed quadratic value sets are multiplicatively primitive

**Status: written proof, not independently audited.**

## Summary

Hajdu and Sárközy proved that the value set M_f = f(ℤ) ∩ ℕ of an integer quadratic f is totally multiplicatively primitive unless f = a(bz + c)². Separately, they conjectured that the set of shifted k-th powers remains primitive after o(X^{1/k}) changes. That conjecture is now proved in the solved-conjectures collection. We carry the perturbation version over to **every** integer-valued quadratic and to every shifted scaled power a(bx + c)^k + d. The result is an exact dichotomy: every o(X^{1/2})-perturbation of M_f is totally m-primitive iff the discriminant Δ is nonzero, and the o(X^{1/2}) error scale is sharp up to the constant. Read through the Diophantine-tuple relation "ab + n is a square / a triangular number", this says that no product set A·B can fill, up to o(√X) errors, the set of N with N + n a square (n ≠ 0) or with N + n triangular (every n, including n = 0). The triangular case is the edge relation of the triangular D(n)-tuples of Filipin–Fujita–Jurasić.

## Main theorems

- **Theorem 1.** Let f = αx² + βx + γ be integer-valued with α > 0 and Δ = β² − 4αγ. If Δ ≠ 0, every R ⊆ ℕ with |(R △ M_f) ∩ [1, X]| = o(X^{1/2}) is totally m-primitive. It suffices that |(R ∖ M_f) ∩ [1, X]| = o(X^{1/2}) and that R keeps a positive upper proportion of M_f. If Δ = 0, M_f = {1, m²}·M_f is reducible. Some reducible set (the squares) lies within O(X^{1/2}) of M_f.
- **Theorem 2.** For f = a(bx + c)^k + d with k ≥ 2 and a, b > 0: every o(X^{1/k})-perturbation of M_f is totally m-primitive iff d ≠ 0.
- **Corollary 3.** (i) For n ≠ 0, the D(n)-shift set {N : N + n = □} is perturbation-stably totally m-primitive. (ii) For every integer n, the triangular shift set {N : N + n = r(r+1)/2} is too, since Δ = (8n+1)/4 never vanishes. (iii) For fixed a < a', at most O(log X) integers b ≤ X make both ab + n and a'b + n triangular.

## Relation to the collection

- Input: solved-conjectures, results/hajdu-sarkozy-shifted-power-perturbations, credited to the solved-conjectures project (C. Davis and GPT-6.2 Astra). Statement: for k ≥ 2 and c ≠ 0, every o(X^{1/k})-perturbation of {m^k + c} is totally m-primitive. This proves Hajdu–Sárközy Part III, Conjecture 1.2. Verification label: ✅ Lean (complete for the original conjecture and the nonzero-shift theorem). github.com/1337isnot1337/solved-conjectures/tree/main/results/hajdu-sarkozy-shifted-power-perturbations
- Connection: solved-conjectures, results/filipin-fujita-jurasic-triangular-dn-quadruples, credited to the same project; conjecture by A. Filipin, Y. Fujita and A. Jurasić (arXiv:2611.25270). Its triangular D(n)-pair relation is the edge relation in Corollary 3(ii)–(iii). Verification label: ⬜ written proof with exact numerical verifier, no Lean. github.com/1337isnot1337/solved-conjectures/tree/main/results/filipin-fujita-jurasic-triangular-dn-quadruples
- What we add: the collection proves the case f = x^k + c. We handle integer-valued quadratics with rational coefficients by inserting a denominator constant L into the four-cycle inequality, and shifted scaled powers by an a²-scaled determinant identity. With the Δ = 0 and d = 0 decompositions this gives the exact dichotomy. Every step of the collection's proof that we use was re-derived (Proof.md §§2–4).

## Literature

- L. Hajdu, A. Sárközy, On multiplicative decompositions of polynomial sequences I, Acta Arith. 184 (2018), Theorem 4.1: the unperturbed quadratic classification. Part II, Acta Arith. 186 (2018), Theorem 3.1: degree ≥ 3. Part III, Acta Arith. 193 (2020): shifted powers with error o(X^{1/k} exp(−(log 2 + ε) log X / log log X)).
- C. H. Yip, Combinatorica 46 (2026): shifted k-th powers for k ≥ 3.
- K. Gyarmati, A. Sárközy, C. L. Stewart; Y. Bugeaud, K. Gyarmati: bipartite sets with all ab + 1 perfect powers. Corollary 3(iii) is the triangular analogue of their fixed-pair bound and is close to known Pell-type counting.

## Results

| Statement | Status |
|---|---|
| Thm 1(a): Δ ≠ 0 ⇒ every o(X^{1/2})-perturbation of M_f is totally m-primitive (all integer-valued quadratics) | PROVED |
| Thm 1(b),(c): Δ = 0 ⇒ M_f reducible; the error scale X^{1/2} is sharp up to constants | PROVED (elementary) |
| Thm 2: perturbation dichotomy for a(bx+c)^k + d, d ≠ 0 vs d = 0 | PROVED |
| Cor 3(ii): triangular shift sets T_n, every n ∈ ℤ | PROVED |
| Perturbation version for general f of degree ≥ 3 not of the form a(bx+c)^k + d | OPEN |
| Hajdu–Sárközy Part III, Problem 4: is {x(y²+2)+1} ∩ ℕ totally m-primitive? | OPEN (see below) |

## Open questions

1. **General degree ≥ 3.** Is every o(X^{1/k})-perturbation of M_f totally m-primitive for each f of degree k ≥ 3 not of the form a(bx+c)^k? The fixed-pair bound holds, by Siegel/Bilu–Tichy finiteness on a'f(x) = af(y). The thin-rectangle four-cycle exclusion is the missing step, because f(x)f(y) is not a value of f.
2. **Hajdu–Sárközy Part III, Problem 4.** Is S = {x(y²+2)+1} ∩ ℕ totally m-primitive? Observations: S contains every odd number (y = 0). S contains no number 2w², because 2w² − 1 has only prime factors ≡ ±1 (mod 8) while every y² + 2 with y odd is ≡ 3 (mod 8). We did not close the argument.
3. The constant in Theorem 1(c): what is the largest λ such that every perturbation with error ≤ λX^{1/2} stays primitive?

## Credits

Four-cycle determinant method as in the collection's proof of the Hajdu–Sárközy perturbation conjecture. Classification framework: L. Hajdu and A. Sárközy. Triangular D(n)-tuples: A. Filipin, Y. Fujita, A. Jurasić.

Score: 4/10. A clean, exact dichotomy that sharpens Hajdu–Sárközy Part I Theorem 4.1, but the method is the collection's, transported. It would not enter the Top-40.
