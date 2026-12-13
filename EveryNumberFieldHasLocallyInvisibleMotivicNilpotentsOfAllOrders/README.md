# Locally isomorphic surfaces give motivic nilpotents of every order

Over **every number field**, pairs of surfaces isomorphic at every completion generate an explicit family of nilpotents in the Grothendieck ring of varieties. All the surfaces can be taken to be products of genus-one curves with one fixed Jacobian. The proof uses no assumption on Tate–Shafarevich groups.

Let $x_i$ be the differences of the paired classes. They generate a copy, with unit, of
$$
\mathbb Z[z_1,z_2,\ldots]/(z_i^2:i\ge1)
$$
even after passage modulo the affine line. Its augmentation ideal vanishes over every completion and the algebraic closure, and multiplication by the affine line kills it. The sum of the first $r$ generators has nilpotence index $r+1$. Allowing the Jacobian to vary makes the embedding split additively.

[Full written proof](Proof.md) · Informal, without independent audit.

## Relation to earlier results

[D. Ganz, *The Grothendieck ring of varieties is not reduced in characteristic zero*](https://hexagonmath.org/2612.01162v1) constructs nilpotents of unbounded order and studies base change. The square-zero identity for one genus-one torsor difference follows already from the elementary matrix argument in Section 2. The new ingredient here is to pair independent global classes whose local supports are disjoint. This forces a local isomorphism at each place while preserving a global determinant obstruction through arbitrarily long products.

The proof uses the stable birational theorem of Larsen–Lunts as extended by [Nicaise–Shinder](https://arxiv.org/abs/1708.02790) and the degree-five link of [Lin–Shinder](https://arxiv.org/abs/2207.07389). Reducedness after inverting the affine line and the curve subring question over algebraically closed fields remain open in this argument.
