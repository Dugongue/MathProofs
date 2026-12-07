# Three products never compute an irreducible cubic

**Status: written proof, not independently audited.** Elementary.

Context: H_n asks for integer solutions of a linear system plus n product constraints l·l' = l'' with affine l's.
Sums of three cubes x³ + y³ + z³ = k lie in H_4 through the identity
x³ + y³ + z³ = w³ − 3(x + y)(y + z)(z + x), w = x + y + z. Whether they lie in H_3 is open. This package shows that
no encoding of the straight-line kind (each product defines a fresh unknown used linearly elsewhere) can do it.

## Results

| statement | status |
|---|---|
| Thm 1: a degree-3 polynomial computed with ≤ 3 products has a cubic part with a rational linear factor | PROVED (written) |
| Lemma 4: with ≤ 2 products the cubic part is divisible by a linear factor of the first product | PROVED (written) |
| Cor 2: x³ + y³ + z³ (+ lower terms, any rational linear change of variables) needs 4 products; the H_4 encoding of three cubes is optimal among straight-line encodings | PROVED (written) |
| Cor 3: the cubic parts reachable with 3 products are exactly L·(aℓ₁ℓ₂ + bℓ₃ℓ₄) | PROVED (written) |
| Defining N with two products: impossible when the two product values are free (exact rank 0) or both pinned (exact rank 2); only exact rank 1 (a quadratic polynomial on one quadric) is left | PROVED (written), building on earlier packages |
| Sums of three cubes in H_3 with genuine (non-definitional) product equations | OPEN |
| Congruent numbers in H_3 (the open point is the nonvanishing condition) | OPEN, untouched |

## Open questions

1. Can an H_3 instance with genuine product equations, e.g. through a variety birational to the cubic surface
   x³ + y³ + z³ = k, encode sums of three cubes uniformly in k?
2. The exact-rank-1 case of defining N with two products: can a quadratic polynomial from the pencil of two products
   take exactly the values N on the integer points of a quadric α a₁b₁ + β a₂b₂ = ψ?

## Credits

Substitution method for multiplicative complexity: V. Ya. Pan, V. Strassen (classical). Earlier repository
packages: MultiplicativeComplexityThresholds, ThreeProductSystemsStrata, ProductThresholdSignSavings,
BilinearUsesAndIsotopes. No novelty is claimed for the method; the specific statements were not found in light
searches.

Full proofs: [Proof.md](Proof.md).
