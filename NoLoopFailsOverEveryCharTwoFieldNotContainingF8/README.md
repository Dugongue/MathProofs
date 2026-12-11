# No loop fails over every field of characteristic two not containing F_8

**Summary.** Tang (Hexagon 2612.01270) disproved the no loop and strong no loop conjectures with one finite-dimensional algebra over F_2, whose bad simple module has endomorphism field F_8. Extension of scalars spreads this to a whole class of fields. For every field K of characteristic 2 in which x³ + x + 1 has no root, A ⊗ K has finite global dimension and a simple module with a nonzero self-extension. This covers F_{2^m} for every m with 3 ∤ m, F_2(t), F_2((t)), and imperfect fields. When F_8 ⊆ K, the loop splits into a 3-cycle between distinct simples, so the case of fields containing F_8 (e.g. F_64) is left open.

## Main theorem

For every field K ⊇ F_2 with F_8 ⊄ K, the pair (A ⊗ K, L ⊗ K) is a counterexample to the no loop and strong no loop conjectures, with End(L ⊗ K) = F_8 ⊗ K a cubic field over K.

## Relation to the literature

- Hexagon 2612.01270 (Q. Tang), Theorem 1.1, is the named input. We use only its statement.
- K. Igusa, S. Liu, C. Paquette, Adv. Math. 228 (2011): strong no loop over algebraically closed fields. This explains why F̄_2 must be excluded.
- The repository package NoLoopsOnlyInGaloisTwistedComponents proves that every counterexample is Galois-twisted. The present note is the complementary existence statement across fields.

## Results

| Statement | Status |
|---|---|
| Counterexample over every char-2 field K with F_8 ⊄ K | PROVED, using Hexagon 2612.01270 Thm 1.1 as a named input |
| Counterexamples over F_{2^m}, 3 ∤ m; F_2(t); F_2((t)) | PROVED, using the same input |
| Base change of A to K ⊇ F_8 yields only a 3-cycle | PROVED |
| No loop over F_{2^{3j}}, or over any char-2 field containing F_8 | OPEN |
| Characteristic 0 (e.g. over Q, R) | OPEN |

Status: written proof, not independently audited.

**Score: 3.5/10.** This is a routine transfer that fixes the exact field range reached by base change from the known example. It is not a Top-40 candidate.

## Open questions

1. Does strong no loop fail over F_64?
2. Does it fail in characteristic 0?
3. What is the minimal F_2-dimension of a counterexample algebra?

## Credits

Q. Tang (Hexagon 2612.01270); K. Igusa, S. Liu, C. Paquette.
