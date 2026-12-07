# ProductPellReciprocityObstruction

**Status: written proof, not independently audited.** Informal proofs, self-checked, no computation. Outside inputs:
the supplements to quadratic reciprocity (QUOTED, standard) and the setting of folders ThreeProductSystemsStrata and
ThreeProductGenusOneCurves.

## Question

H_3 asks whether a linear system over Z plus three product constraints l·l' = l'' has an integer solution. All
possible hardness of H_3 sits in a few exact-rank-2 strata; the simplest is **product × Pell**,
pq = L(r, t) + c, r² − dt² = up + vq + w. Size arguments were already known to fail there. Do congruences decide it?

## Results

| # | statement | status |
|---|---|---|
| Lemma 1 | If r² − 2t² = 1 and 4 \| t then \|r\| = 4a² + 1 = 2b² − 1 for integers a, b (descent on the Pell conic) | PROVED-informal |
| Lemma 2 | Under the same hypotheses every prime divisor of r is ≡ 1 (mod 8), every divisor ≡ ±1 (mod 8) | PROVED-informal |
| Thm 3 | For 8 \| m, gcd(a, m) = 1, a ≡ ±3 (mod 8), the H_3 instance pq = r, r² − 2t² = 1, 4 \| t, p ≡ a (mod m) has no integer solution, is solvable modulo every n and over R, and has infinitely many integer solutions once p ≡ a is dropped | PROVED-informal |
| Cor 4 | Local solvability does not decide the product × Pell stratum; a decision procedure must handle reciprocity obstructions on prime divisors of Pell-type sequences | PROVED-informal (KILLS "size + congruences decide this stratum") |
| Prop 5 | With t ≡ 2 (mod 4) instead of 4 \| t the same system is solvable for every odd class a (mod 8); the 2-adic parity of the Pell exponent decides | PROVED-informal |

Smallest example: **pq = r, r² − 2t² = 1, t ≡ 0 (mod 4), p ≡ 3 (mod 8)** — no integer solution, no congruence
obstruction.

## Open questions

- Are descent/reciprocity obstructions of this kind the only obstructions in the product × Pell stratum? Is the
  obstruction of Theorem 3 a Brauer–Manin obstruction on an integral model (not checked)?
- Decidability of H_3; the other residual strata (quadratic part of rank 3 or 4, e.g. pq = ψ_1, rt − uv = ψ_2;
  pencils with no definite member); congruent numbers and sums of three cubes in H_3.
- Thresholds m*(H) ∈ [3, 107], m*(Q) ∈ [2, 54] unchanged (upper bounds conditional, as in
  MultiplicativeComplexityThresholds).

## Credits

Builds on folders ThreeProductSystemsStrata, ThreeProductGenusOneCurves, TwoProductSystemsDecidable and
MultiplicativeComplexityThresholds of this repository. Background on integral Hasse principle failures:
J.-L. Colliot-Thélène and F. Xu (arXiv:0712.1957), A. Kresch and Yu. Tschinkel (arXiv:0709.1154). The argument is
classical in spirit and may be folklore; no priority is claimed beyond its use for three-product systems.

See Proof.md.
