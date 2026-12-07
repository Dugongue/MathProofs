# Split group actions and rigid entire witnesses

Status: **written proof, not independently audited.**

Context. For the ring O of entire functions of one complex variable, Hilbert's tenth problem (coefficients in Z[z]) would be undecidable if the set E = { (c, e^{cz}) : c constant } were Diophantine (exponential criterion, package ExponentialsAndTorusFibresOverEntireFunctions). A Diophantine definition of E needs *rigid* witnesses: auxiliary entire solutions whose E-coordinate cannot be deformed while fixing finitely many jets. Earlier packages excluded torus, line and hyperbolic-curve witnesses. This package excludes every witness variety that carries enough algebraic G_a- and G_m-actions over C(z), including the A^1-ruled non-product fibres (Danielewski and Koras–Russell types), and constant semi-abelian fibres.

## Results

| # | Statement | Status |
|---|---|---|
| Thm A | If a coordinate of a witness is moved (as a regular function on the witness's Zariski closure V over C(z)) by some C(z)-action of G_a or G_m, the witness can be deformed with prescribed jets on any finite set while changing that coordinate. Rigid coordinates lie in the split-group invariant ring Rig(V) ⊆ ML(V). | PROVED |
| Cor A1 | If locally nilpotent and Euler derivations span Der_K K(V) generically, Rig(V) = C(z): no witness with closure V is rigid in a transcendental coordinate. | PROVED |
| Prop B1 | Danielewski-type surfaces x^n y = p(z, w), deg_w p ≥ 1, any n ≥ 1 (flexible for n = 1, non-trivial ML for n ≥ 2), are generically split-flexible. | PROVED |
| Prop B2 | Koras–Russell threefolds x + x^2 y + a s^2 + b t^3 = 0 (ML non-trivial) are generically split-flexible; also affine spaces, split toric varieties, x y = p(z, w_1, …, w_r). | PROVED |
| Thm C | Witnesses in an affine open X = G \ D of a constant semi-abelian variety are of monomial type, hence not rigid. | PROVED (cites log Bloch–Ochiai, Noguchi–Winkelmann–Yamanoi) |
| Cor D | Any Diophantine definition of E needs, over each c ≠ 0, a witness variety V of dimension ≥ 2 with e^{cz} ∈ Rig(V); none of the above varieties qualify. | PROVED (given the cited companion results) |
| — | Non-isotrivial semi-abelian fibres (moving log Bloch–Ochiai) | OPEN |
| — | Whether E is Diophantine in O | OPEN |

## Main idea

The flow of a locally nilpotent derivation is polynomial in the time parameter, and a G_m-action is polynomial in λ^{±1}. Feeding time s = ε·ℓ(z), or λ = e^{ε ℓ(z)}, with ℓ a polynomial vanishing to high order at the finitely many bad points gives new entire witnesses with the same jets there. The new value of a coordinate f at a generic point is a non-constant polynomial (or exponential polynomial) in ε as soon as the derivation does not kill f. No Nevanlinna theory is needed for this part.

## Open questions

1. Is E (or any finitely determined Diophantine set with a transcendental member) Diophantine in O? By Cor D a witness variety must have a transcendental element in Rig(V): candidates are non-split forms of flexible varieties, A^1-fibrations over complete bases, varieties of non-negative log Kodaira dimension that are not hyperbolic, and non-isotrivial semi-abelian fibres.
2. A moving-target log Bloch–Ochiai theorem for semi-abelian schemes over a punctured line, which would extend Theorem C to non-isotrivial families.
3. Do non-split (twisted) K-forms of Danielewski surfaces or of affine quadrics without K-split group actions admit rigid entire points?

## Credits

Borel's theorem and Green's theorem on entire curves in tori; Noguchi's logarithmic Bloch–Ochiai theorem; Noguchi, Winkelmann and Yamanoi's second main theorem for semi-abelian varieties; Makar-Limanov, Danielewski, Koras and Russell for the surfaces and threefolds used as test cases; Pheidas and Vidaux, and Pasten, for the problem setting of Hilbert's tenth problem over entire functions; Garcia-Fritz and Pasten for related results on entire functions of finite order.

See [Proof.md](Proof.md).
