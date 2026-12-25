# Frankl's conjecture: the coupling entropy method is lossless

**Status:** written proof, not independently audited; novelty not checked against the full literature. **Frankl's union-closed sets conjecture remains open.**

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | A probability measure μ on 2^[n] admits **no** self-coupling (A,B) with H(A∪B) > H(μ) **iff** supp μ is union-closed and μ is increasing on it ("monotone"). Near-diagonal symmetric couplings already detect every non-monotone μ. | proved |
| Thm 2 | inf { max marginal of μ : μ monotone, μ ≠ δ_∅ } = c_UC, the Frankl constant. The proof uses tensor powers, level sets of μ^k (union-closed by the geometric-mean inequality) and the method of types. | proved |
| Cor 3 | The best constant obtainable by Gilmer's entropy method with **unrestricted** couplings equals c_UC exactly. So Frankl's conjecture ⇔ "every μ ≠ δ_∅ with all marginals < 1/2 has a self-coupling raising the entropy of the union". | proved |
| Cor 4 | Frankl's conjecture ⇔ its weighted form with positive increasing weights on union-closed families, with exact constant transfer. | proved |

**Takeaway.** The known ceilings of entropy proofs, around 0.3829 (Cambie; Costa–Sadhu 2026), come only from restricted coupling classes and the coordinate-wise chain-rule relaxation. They are not limits of the coupling entropy method itself. The method's only obstruction is monotone measures, which are exactly its stationary points.

See [Proof.md](Proof.md).

## Open questions
- Find a lower bound on sup over couplings of H(A∪B) − H(μ) for non-monotone μ that beats the single-letter chain rule.
- Iterating μ ↦ (union law of an entropy-maximising coupling) has only monotone limit points. Can one show directly that the limiting largest marginal is at least 1/2? This is a reformulation of Frankl's conjecture, not a reduction.

## Credits
The entropy method is Gilmer's. Sharpenings by Sawin, Alweiss–Huang–Sellke, Chase–Lovett, Yu, Cambie, Liu, Jiang and Costa–Sadhu; the tilted variant is Jahangiri's. Type bounds from Cover–Thomas.
