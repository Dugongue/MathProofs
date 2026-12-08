# Arakelov slopes of the announced height conjecture and Parshin's inequalities

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

L. Alpöge and a coauthor announced, December 2026 (alpo.ge/statements_only.tar.gz; full proofs not yet public), two Lean statements.
- `HeightConjecture.lean`: a sharp form of Frey's height conjecture. The stable Faltings height of a g-dimensional abelian variety is at most (g/2 + ε) times the normalised log-radical of the conductor plus log-discriminant, plus a constant. A clause `SlopeSharp` asserts that g/2 cannot be lowered.
- `BogomolovMiyaokaYau.lean`: Parshin's arithmetic Bogomolov–Miyaoka–Yau inequalities for stable curves. The slope is 2g − 2 for ω² and 4g + 2 for the discriminant δ.

We compare the slopes with each other, with known theorems, and with their function-field models.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | `SlopeSharp` is **a theorem, unconditionally**: powers of Frey curves from the abc triples 1 + (3^{2^k} − 1) = 3^{2^k}, base-changed to any K, have stable height ≥ (g/2)·log N_S − O(log log N_S). So the announced slope g/2 is exactly the threshold | PROVED (unconditional; Silverman's height comparison) |
| Prop 2 | The three announced slopes satisfy 12·(g/2) = (2g − 2) + (4g + 2), the slope form of Noether's formula. Each is the number-field transcription of a function-field theorem: Arakelov/Viehweg–Zuo g/2; canonical-class inequality 2g − 2; δ ≤ (4g + 2)L, derived from Arakelov + Noether + the Xiao–Cornalba–Harris slope inequality. BMY implies HeightConjecture's slope for Jacobians **up to the archimedean Faltings delta term**, which is the exact gap | PROVED (function-field derivation; arithmetic comparison) |
| Prop 3 | Under StableHeightWith: isogenous g-dimensional A, A' over K are linked by an isogeny of degree polylogarithmic in N_S·D_K, explicitly via Gaudron–Rémond, and isogeny classes have polylogarithmically many members | PROVED from the announced statement (KNOWN-IMPLICATION in shape) |
| Rem 4 | HeightConjecture(g = 1) ⇒ abc_K (Frey), consistent with Masser's discriminant counterexamples because the exponent is 1 + 2/(n+1) > 1; ⇒ effective Mordell and effective Shafarevich for abelian varieties by classical routes | KNOWN-IMPLICATION |

## Known versus new

Known:
- Frey's height conjecture and its link to abc.
- Silverman's comparison of h_F with h(j).
- Arakelov inequality (Faltings), equality case (Viehweg–Zuo, Möller).
- Noether formula (Faltings, Moret-Bailly).
- Slope inequality (Xiao, Cornalba–Harris); canonical-class inequality (Tan, Liu); Parshin's arithmetic BMY programme.
- Gaudron–Rémond isogeny bounds; Wilms' lower bound on δ_Fal; Masser's sharpness of Szpiro's exponent and of exponent-1 discriminant bounds.

New here:
- the unconditional proof of the announced SlopeSharp clause;
- the identification of the exact gap between the announced BMY and height statements (the archimedean delta term);
- the explicit polylogarithmic isogeny bound from the announced height statement.

## Weakest step

Identifying the Lean `stableHeight` with the stable Faltings height up to an additive constant depending only on g, and its additivity on products.

## Open questions

1. Arithmetic sharpness of the BMY slopes 2g − 2 and 4g + 2 for g ≥ 2.
2. An upper bound for the archimedean delta invariant in terms of the conductor, which would derive HeightConjecture for Jacobians from BMY.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. G. Frey; A. N. Parshin; J. Silverman; G. Faltings; L. Moret-Bailly; E. Viehweg, K. Zuo; M. Möller; G. Xiao; M. Cornalba, J. Harris; S.-L. Tan; K. Liu; É. Gaudron, G. Rémond; R. Wilms; D. Masser; F. Pazuki; L. Szpiro.

Proofs: [Proof.md](Proof.md).
