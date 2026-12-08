# Shape of the announced Shafarevich bounds for hypersurfaces

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.** (This package uses no announced statement as a hypothesis. It tests the shape of one.)

L. Alpöge and a coauthor announced, December 2026 (alpo.ge/statements_only.tar.gz; full proof not yet public), the Lean statement `ShafarevichVarieties.lean`. Its part `Hypersurfaces = Count ∧ Szpiro` concerns smooth forms of degree d ≥ 3 in n variables over a number field K with good reduction outside S, up to K-linear change of variables and scaling:
- `Szpiro`: some equivalent form has coefficients of log-height ≤ (2[K:Q])^{G(n+d)}·cond S;
- `Count`: there are at most exp((2[K:Q])^{G(n+d)}·cond S) classes, where cond S = 1 + Σ_S log Nv + log|D_K|.

We check whether these shapes are optimal and consistent with what is known.

## Results

| # | Statement | Status |
|---|---|---|
| Prop 1 | The linear dependence on log N_S in `Szpiro` is optimal. The binary quartics xy(x − y)(x − 3^{2^k}y) have good reduction outside S_k = {p : p ∣ 3(3^{2^k} − 1)}, and every equivalent form has a coefficient of height ≥ log N_{S_k} − O(1), detected by the invariant j | PROVED (unconditional) |
| Prop 2 | `Count` is consistent with the Erdős–Stewart–Tijdeman lower bound for S-unit equations, which supplies ≥ exp((4 − o(1))(s/log s)^{1/2}) classes of quartics; for d = 3 there is no modulus | PROVED (consistency) |
| Prop 3 | S = ∅ over Q in dimension ≤ 3: exactly one class (xy(x + y), binary cubics), none otherwise. Ingredients: Minkowski + P^1(F_2); Fontaine–Abrashkin; 27 lines + point count over F_2; Fontaine's Hodge vanishing. Dimension ≥ 4 is open | KNOWN (assembled; cubic surfaces also in Bernasconi–Martin–Patakfalvi) |

## Known versus new

Known:
- Shafarevich-type finiteness for hypersurfaces (Javanpeykar–Loughran, under Lang–Vojta; André for quartic surfaces; Scholl for del Pezzo surfaces).
- Effective binary forms (Evertse–Győry).
- Erdős–Stewart–Tijdeman.
- Fontaine, Abrashkin.
- Smooth models of surfaces over Z (Schröer; Bernasconi–Martin–Patakfalvi).

New here:
- the optimality of the announced linear shape in log N_S (Prop 1);
- the consistency check of the announced count (Prop 2).

Both are small.

## Weakest step

The normalisation of the quartic j-invariant, i.e. invariance under K^× × GL_2(K), which is all that is used. In Prop 3, Fontaine's argument applied with only local smooth models.

## Open questions

1. Smooth hypersurfaces of dimension ≥ 4 over Z: does any exist with d ≥ 3 (cubic fourfolds first)?
2. Is exp(κ·cond S) of the right order for the count? The lower bounds found are exp(O(√(log N_S))) only.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. A. Javanpeykar, D. Loughran; Y. André; A. Scholl; J.-H. Evertse, K. Győry; P. Erdős, C. Stewart, R. Tijdeman; J.-M. Fontaine; V. Abrashkin; S. Schröer; F. Bernasconi, G. Martin, Z. Patakfalvi; H. Minkowski; J. Cremona.

Proofs: [Proof.md](Proof.md).
