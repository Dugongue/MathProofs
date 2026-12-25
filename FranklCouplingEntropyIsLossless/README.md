# Frankl's conjecture: the coupling entropy method is lossless

**Status:** written proof, not independently audited. **Corollary 3 is already known:** it is Theorem 9.1 of X. Peng (Hexagon 2612.00255v1, 3 December 2026), whose proof also contains the main content of Theorems 1 and 2 and Corollary 4. This package is an independent write-up with a different construction for Theorem 2. **Frankl's union-closed sets conjecture remains open.**

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | A probability measure μ on 2^[n] admits **no** self-coupling (A,B) with H(A∪B) > H(μ) **iff** supp μ is union-closed and μ is increasing on it ("monotone"). Near-diagonal symmetric couplings already detect every non-monotone μ. | proved |
| Thm 2 | inf { max marginal of μ : μ monotone, μ ≠ δ_∅ } = c_UC, the Frankl constant. The proof uses tensor powers, level sets of μ^k (union-closed by the geometric-mean inequality) and the method of types. | proved |
| Cor 3 | The best constant obtainable by Gilmer's entropy method with **unrestricted** couplings equals c_UC exactly. So Frankl's conjecture ⇔ "every μ ≠ δ_∅ with all marginals < 1/2 has a self-coupling raising the entropy of the union". | proved |
| Cor 4 | Frankl's conjecture ⇔ its weighted form with positive increasing weights on union-closed families, with exact constant transfer. | proved |

**Takeaway.** The ceilings near 0.3829 (Cambie; Costa–Sadhu 2026) come from restricted coupling classes and the coordinate-wise chain-rule relaxation. They are not limits of the coupling entropy method itself. Later preprints claim constants beyond them: above 2/5 (Hexagon 2612.01413v1, 2612.02008v1, 2612.01607v1) and above 0.4043 (Dumitru, 2612.04815v2, the largest claim we found). We have not checked those proofs. The method's only obstruction is monotone measures, which are exactly its stationary points.

See [Proof.md](Proof.md).

## Open questions
- Find a lower bound on sup over couplings of H(A∪B) − H(μ) for non-monotone μ that beats the single-letter chain rule.
- Iterating μ ↦ (union law of an entropy-maximising coupling) has only monotone limit points. Can one show directly that the limiting largest marginal is at least 1/2? This is a reformulation of Frankl's conjecture, not a reduction.

## Comparison with Peng (Hexagon 2612.00255v1)

| Here | Status against Peng, Section 9 |
|---|---|
| Thm 1 | (1) ⇔ (3) is contained in the proof of Theorem 9.1. The near-diagonal form is not stated there but follows from the same argument. |
| Thm 2, Cor 4 | Follow from the same proof, which uses upward closures of type classes. Here the construction uses level sets of μ^k. |
| Cor 3 | Already known: Theorem 9.1, stated at every threshold up to 1/2. |

## Credits
Peng has priority for the equivalence with Sawin's question. The entropy method is Gilmer's. Sharpenings by Sawin, Alweiss–Huang–Sellke, Chase–Lovett, Yu, Cambie, Liu, Jiang and Costa–Sadhu; the tilted variant is Jahangiri's. Type bounds from Cover–Thomas.
