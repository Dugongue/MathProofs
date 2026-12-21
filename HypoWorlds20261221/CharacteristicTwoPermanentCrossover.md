# A characteristic-two crossover for permanent completeness

Fix a field F of characteristic two. Let A mean that the permanent family is VNP-complete over F under polynomial projections. Let B mean VP(F) = VNP(F).

**Theorem.** A implies B. More generally, if a family W has a polynomial projection from the permanent and W belongs to VP(F), then the permanent belongs to VP(F). Under A, this also implies B.

**Proof.** In characteristic two, every permutation sign equals one, so the permanent polynomial equals the determinant polynomial coefficient by coefficient. Determinants have polynomial-size division-free arithmetic circuits over any field; hence the permanent belongs to VP(F). If A holds, every VNP(F) family projects to the permanent and therefore belongs to VP(F). The reverse inclusion is standard. For the more general statement, substitute the projection into a VP circuit for W.

Thus a permanent-completeness premise over characteristic two already entails the full VP = VNP collapse. The November 2026 all-fields separation preprint reports `VP(F) ≠ VNP(F)`; **assuming that reported theorem in its stated circuit model**, the permanent cannot be VNP-complete under polynomial projections in characteristic two. This run did not independently audit that preprint. The elementary implication above does not depend on it. [OpenAI, November 24, 2026](https://github.com/openai/math/tree/main/preprints/Paths-trees-and-grids-separate-Valiants-hierarchy-November-24-2026).

The second statement applies to the weighted transporter branch only when its polynomial projection is valid over F. It distinguishes the algebraic field axis from the Boolean P = PP axis in the companion uniformity note.

## Attribution

The determinant circuit upper bound and the identity between determinant and permanent in characteristic two are classical. The proof above uses no claim of permanent completeness in characteristic two.

Reference: S. J. Berkowitz, [On computing the determinant in small parallel time using a small number of processors](https://www.sciencedirect.com/science/article/pii/0020019084900188), Information Processing Letters 18 (1984), 147–150.

## Parity reduction guard

Let ⊕SAT ask whether a Boolean formula has an odd number of satisfying assignments. If a polynomial-time mapping from formulas to 0–1 matrices preserved this parity, then ⊕SAT would be in P: compute the resulting determinant over F₂ by Gaussian elimination. Thus such a mapping would imply P = ⊕P, using the standard ⊕P completeness of ⊕SAT. This conditional statement explains why the integer counting reduction for the permanent cannot simply be reduced modulo two and treated as a parity-preserving hardness proof.
