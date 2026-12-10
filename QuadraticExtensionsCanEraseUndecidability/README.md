# Quadratic extensions can erase undecidability of Hilbert's tenth problem

**Status: informal, not independently audited.** Theorem 1 is proved. It uses two standard facts from field arithmetic: existence of regular PAC extensions (Fried–Jarden, 1st ed., Prop. 12.11) and PAC-ness of algebraic extensions of PAC fields (Fried–Jarden, 3rd ed., Cor. 11.2.5). Both theorem numbers are taken from opened papers that quote them (Geyer–Jarden; arXiv 1602.07462; arXiv 1801.00226), and the second also gets a direct Weil-restriction proof in the quadratic case. It also uses Theorem 2 of LargeFieldsAndTheSecondKey (`36ace44`), which has a self-contained proof there. *Revision (12-10): the former [recalled] labels are replaced by these citations.*

## Question

Weil restriction gives H10(L) ≤_m H10(K) for every finite extension L/K (CompletionCollapseAndWeilRestriction `e2c1ce7`, Theorem B), and equality when K is positive-existentially definable in L. For rings of integers the two always agree (Koymans–Pagano 2412.01768 define ℤ in every O_K). Can a finite extension strictly lower the degree? The best-known instance of the question is ℂ(t)/ℝ(t): H10(ℝ(t)) is undecidable (Denef) and H10(ℂ(t)) is open.

## Main result

**Theorem 1.** For every set X of primes p ≡ 3 (mod 4) there is a field K of characteristic 0, with i ∉ K, such that

- H10(K) ≡_T X (in particular H10(K) can have any Turing degree, e.g. that of the halting problem or higher), while
- H10(K(i)) is decidable.

K can be taken PAC and regular over its algebraic part A_X = K ∩ ℚ̄, which is the fixed field in ℚ^{ab} of an involution σ_X of Gal(ℚ^{ab}/ℚ) ≅ Ẑ^×; and K(i) ∩ ℚ̄ = ℚ^{ab}.

**Corollary 2.** The converse of the Weil restriction law fails as badly as possible: a quadratic extension can lower H10 from an arbitrary degree to 0. For such K with X non-computable, K is not positive-existentially definable without parameters in K(i).

**Corollary 3 (ℂ(t)/ℝ(t)).** No general principle "H10 is invariant under finite extensions" can settle H10(ℂ(t)): the drop from undecidable to decidable under adjoining i genuinely occurs for some fields. What would settle it is a positive-existential definition of ℝ(t) in ℂ(t).

**Corollary 4 (contrast with rings).** For finitely generated rings, finite extensions never change the degree (Koymans–Pagano with Weil restriction: H10(O_L) ≡_m H10(ℤ)). For fields they can, because there is no Diophantine definition of the smaller field to pull back.

## Corollary table

| Prior result | Relation |
|---|---|
| Weil restriction H10(L) ≤_m H10(K) (CompletionCollapseAndWeilRestriction `e2c1ce7`, Theorem B) | Theorem 1 shows strictness, from any degree to 0 |
| PAC fields: existential theory ≡_T root data (LargeFieldsAndTheSecondKey `36ace44`, Theorem 2; Fried–Jarden) | Used for K(i); for K only the trivial lower bound root data ≤ H10 is needed |
| Artin–Schreier: [ℚ̄ : A] finite > 1 forces A real closed | Explains why the algebraic part must be infinite-index: ℚ^{ab} replaces ℚ̄ |
| Koymans–Pagano: ℤ Diophantine in O_K | Corollary 4: no drop for rings of integers |
| **New.** Explicit fields with H10(K) ≡_T X arbitrary and H10(K(i)) decidable | Theorem 1 |

## Open questions

1. Can the drop happen for a finitely generated field? A finitely generated K with H10(K) undecidable and H10(K(i)) decidable would answer ℂ(t)-type questions; ℝ(t) is not finitely generated, but ℚ(t) and its quadratic extension ℚ(i)(t) are, and both are undecidable (ℚ(t): Denef; ℚ(i)(t): Kim–Roush, since ℚ(i) embeds in ℚ_5 and Kim–Roush treat rational function fields over subfields of p-adic fields with p odd, as stated in Degroote–Demeyer arXiv 1106.4912), so a candidate must be different.
2. Can the drop happen with K henselian, or with K large and not PAC (for instance PRC fields, where orderings add information)?

## Credits

Fried–Jarden (field arithmetic, PAC fields); Kronecker–Weber; Artin–Schreier; Koymans–Pagano; Denef; Weil.
