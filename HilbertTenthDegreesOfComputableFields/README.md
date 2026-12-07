# HilbertTenthDegreesOfComputableFields

**Status: written proof; internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed (see the Audit section of README.md).**

Post's problem for Hilbert's tenth problem. Over computable fields, H10 takes every computably enumerable Turing degree, not only 0 and 0'. The degrees are realised by algebraic extensions of F_p, and also by PAC algebraic fields of characteristic 0. The many-one (= one-one) degrees of H10 over computable fields are classified exactly: they correspond to the c.e. positive-truth-table degrees.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | For a computable integral domain R, H10(R) is a cylinder and closed under positive Boolean combinations; so ≤_1, ≤_m and ≤_ptt coincide between such problems | PROVED (elementary) |
| 2.1 | For every infinite Steinitz number N, H10(F_p^(N)) ≤_d Div(N) by one reduction independent of N (Lang–Weil); hence H10 ≡_ptt Div(N) and ≡_1 PB(Div(N)) | PROVED |
| 2.2 | For every c.e. A there is a computable algebraic extension K_A of F_p with H10(K_A) ≡_ptt A and ≡_1 PB(A), uniformly | PROVED |
| 3.1 | Degrees of H10 over computable fields: Turing (and tt) degrees = exactly the c.e. degrees; 1-degrees = {PB(A) : A c.e.}, order-isomorphic to the c.e. ptt-degrees | PROVED |
| 3.2 | Post's problem for H10: computable fields with H10 undecidable and incomplete, incomparable pairs, minimal pairs, low H10, ... | PROVED (corollary) |
| 3.3 | A computable field with H10 of intermediate degree has no parameter-free Diophantine model of Z (with parameters too if the field is algebraic over its prime field; not in general: Q^rc(t) with the parameter t) | PROVED (immediate) |
| 4.1 | Characteristic 0: a computable PAC algebraic field T with decidable root set and coding fields Q_e of distinct prime degrees; K_A = T·Q_A has H10 ≡_ptt A, is PAC and computably presentable for c.e. A | PROVED (reuses Theorems 3, 4 of AlgebraicFieldsHilbertTenthSpectrum) |
| 5.1 | Assuming Bhargava–Burungale (arXiv 2611.16130): Z is Diophantine in every subring of Q, so every computably presentable subring of Q has 1-complete H10. Subrings of Q cannot solve Post's problem | PROVED (assuming BB) |
| 6 | No intermediate degrees for finitely generated rings and fields | CONJECTURE |

Single strongest statement: the map deg_ptt(A) ↦ deg_1 H10 is a bijection from the c.e. ptt-degrees onto the 1-degrees of H10 over computable fields, and every value is attained in every characteristic.

## Known vs new

* KNOWN: Myhill's isomorphism theorem, the cylinder criterion, Friedberg–Muchnik, the decidability of the existential theory of PAC fields relative to their algebraic part (Fried–Jarden), Lang–Weil, and EMPS's subrings of Q of every c.e. degree ≥ HTP(Q) (arXiv 1601.07158, Thm 4.1).
* NOT FOUND in the literature (searches for computable fields with H10 of intermediate c.e. degree, and for the existential theory of algebraic extensions of finite fields relative to the Steinitz number): Theorems 2.1–4.1 in the stated reducibilities, and the exact 1-degree classification 3.1(b). The ingredients are classical, so parts may be folklore.
* The natural first guess "take Q(√p : p ∈ S)" does not work as stated: no upper bound for its H10 in terms of S is known. Section 5 explains why, and why a PAC base fixes it.

## Weakest step

Theorem 4.1 reuses the construction of AlgebraicFieldsHilbertTenthSpectrum Theorem 4, which cites Fried–Jarden Cor. 12.2.3 (Hilbert sets in finite extensions) and Thm 11.2.3 (plane-curve criterion for PAC) without re-proof. Theorem 2.1 needs Lang–Weil with a computable constant and the computability of the component-intersection family 𝒞 over finite fields. Both are standard, but neither is written out here.

## Open questions

1. Conjecture: H10 of every infinite finitely generated ring or field is decidable or 1-complete.
2. A natural computable field with H10 of intermediate degree.
3. Rings of integers of infinite algebraic extensions of Q: which degrees occur?

## Credits

Myhill, Post, Friedberg, Muchnik, Rogers, Soare (degree theory); Fried–Jarden (PAC fields); Lang–Weil, Cafure–Matera; Eisenträger–Miller–Park–Shlapentokh, Kramer–Miller, Miller (H10 over subrings of Q); Koymans–Pagano and Alpöge–Bhargava–Ho–Shnidman (rings of integers); Bhargava–Burungale (Z Diophantine in Q, used where stated). The PAC construction extends the package AlgebraicFieldsHilbertTenthSpectrum.

## Audit (2026-12-07)

Internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed. Each statement was first tested against Ax (theory of pseudo-finite fields), Fried–Jarden (PAC elementary equivalence), Chatzidakis–van den Dries–Macintyre and Chatzidakis (simplicity iff boundedness for PAC fields) and Jarden–Shlapentokh, "On decidable algebraic fields" (arXiv 1502.03885, read), then re-derived.

| # | Verdict | Literature |
|---|---|---|
| 1.1 | VERIFIED | CLASSICAL ingredients (Rogers, Myhill) |
| 2.1 | VERIFIED-MODULO [Lang–Weil with explicit constant, Cafure–Matera 2006; source not read] | FOLKLORE-LIKELY |
| 2.2 | VERIFIED | FOLKLORE-LIKELY |
| 3.1, 3.2 | VERIFIED | NOT-FOUND-IN-LITERATURE in this form |
| 3.3 | VERIFIED; strengthened (parameters allowed for algebraic fields; first-order interpretations excluded for the characteristic-p fields) | immediate |
| 4.1 | VERIFIED-MODULO [Fried–Jarden Cor. 12.2.3, Thm. 11.2.3, Cor. 11.2.5; book not re-read] | NOT-FOUND-IN-LITERATURE |
| 5.1 | CONDITIONAL on Bhargava–Burungale; the EMPS comparison is quoted second-hand | — |

Findings.
- The fields K_A = F_p^(N_A) of Theorem 2.2 are **pseudo-finite** (N_A squarefree, so the absolute Galois group is the product of the Z_ℓ, i.e. Ẑ). The set A is carried by the Steinitz number; by Ax the whole first-order theory, not only H10, has the degree of A. No conflict with Ax, whose decidability statement concerns the common theory of all pseudo-finite fields.
- With A the halting set this is a **computable pseudo-finite field whose H10 is 1-complete, with all bounded-shape fragments decidable and no first-order interpretation of Z even with parameters**. This answers question Q1 of GaloisSourcesOfUndecidability in positive characteristic; characteristic 0 is still open.
- The characteristic-0 fields T, K_A of Theorem 4.1 are PAC but **not bounded**, so their theories are not simple (Chatzidakis 1999); interpretability of Z in them with parameters is excluded only when H10 is incomplete (Cor. 3.3).
- Corollary 3.3 must stay parameter-free for non-algebraic fields: Q^rc(t) has decidable parameter-free H10 but Z is Diophantine in it with the parameter t.
- No statement was found false.

Files: Proof.md.
