# Hilbert's tenth problem for curves over ℂ(t) and Picard numbers

Over K = ℂ(t), in the language {+, ·, 0, 1, t}, consider the systems whose solution scheme has dimension at most 1 (the curve layer). We show that this layer is truth-table equivalent to computing geometric Picard numbers of Weierstrass elliptic surfaces y² = x³ + a(t)x + b(t) over ℚ̄. Both reductions are uniform and graded by χ: a genus-one curve only ever queries the surface of its Jacobian. Everything else is decided unconditionally. This covers genus 0 (Tsen), genus ≥ 2 (an effective Manin–Grauert theorem from Tan's explicit height inequality), the isotrivial and constant cases, singular and affine curves, and non-geometrically-integral or zero-dimensional parts. The forward reduction runs through Néron–Severi groups. A ℂ(t)-point exists iff the gcd of D·F over NS of a model is 1, and NS is computable from ρ (Poonen–Testa–van Luijk). Affine opens use the Mordell–Weil rank through a generalised Shioda–Tate formula, plus an explicit torsion bound (exponent divides 2520). The converse runs through 2-descent. Over ℂ(t) the Selmer group only sees a topological number, so the oracle is needed exactly to separate E(F)/2 from Ш[2]. It is used only on quartic double covers y² = g(x). As a consequence, the curve layer is unconditionally decidable when every Jacobian surface involved is constant, rational or K3 (χ ≤ 2). For example, y² = g(x) with g of degree 3 or 4 in x and coefficients of t-degree ≤ 4 is decided.

## Results

| Statement | Status |
|---|---|
| A. Curve layer ≤_tt RHO (ρ of Kodaira–Néron models of Weierstrass elliptic surfaces over ℚ̄), at most one query per genus-one component, χ-graded | PROVED |
| B. RHO ≤_tt existence of ℂ(t)-points on quartic double covers y² = g(x) (2-coverings, same Jacobian) | PROVED |
| C. Curve layer ≡_tt genus-one layer ≡_tt quartic layer ≡_tt RHO, for each χ-bound k ≤ ∞ | PROVED |
| D. Curve layer with all genus-one Jacobians of χ ≤ 2 (constant / rational / K3) decidable; y² = g(x) with coefficient degrees ≤ 4 decidable | PROVED (unconditional) |
| E. Whole curve layer decidable | CONDITIONAL on the Tate conjecture for divisors on elliptic surfaces over number fields |
| F. Genus 0, genus ≥ 2 (incl. isotrivial, constant), singular, affine, reducible, non-reduced, non-geometrically-integral parts decided without oracle | PROVED |
| Index criterion C(K) ≠ ∅ ⟺ gcd{D·F : D ∈ NS} = 1 | PROVED |
| Generalised Shioda–Tate ρ(X') = 2 + Σ(r_v − 1) + rank J(F) on any smooth model, non-constant J | PROVED |
| Torsion of non-constant E/ℚ̄(t) has exponent dividing 2520 | PROVED |
| Unconditional computability of ρ for elliptic surfaces with χ ≥ 3 | OPEN |

Corrections to common shortcuts: (1) the K3 Picard-number algorithm of Charles terminates assuming a Hodge conjecture in a residual case; the unconditional K3 statement is that of Poonen–Testa–van Luijk. (2) Constant curves of genus ≥ 2 have infinitely many points. (3) In Shioda–Tate the correction terms count fibre components, not multiplicities. (4) At good places H¹(F_v, E)[n] ≠ 0, but E(F_v)/n = 0.

Status: written proof, not independently audited.

## Open questions

1. Is ρ computable for Weierstrass elliptic surfaces with χ ≥ 3 (equivalently, is the curve layer decidable)? Which χ ≥ 3 families have the Tate conjecture for divisors unconditionally?
2. Is the curve layer many-one (rather than tt-) equivalent to RHO?
3. Does the higher-dimensional layer reduce to the curve layer plus further cycle-class oracles?

## Credits

S.-L. Tan (arXiv alg-geom/9502011); H. Esnault and E. Viehweg (Compositio 1990); L. Szpiro (Astérisque 86); Yu. Manin, H. Grauert; B. Poonen, D. Testa, R. van Luijk (arXiv 1210.3720); F. Charles (arXiv 1111.4117); K. Madapusi Pera; S. Lang and A. Néron; T. Shioda; J. Tate; A. Grothendieck; J. Cremona, T. Fisher, C. O'Neil, D. Simon, M. Stoll; M. Fried and M. Jarden; J. Madore and F. Orgogozo; C. Tsen.
