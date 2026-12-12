# Polynomial mean time for tensor search with one supplied field action

For ordinary three-tensors over a fixed finite field, the following research drafts give deterministic exact algorithms with polynomial workspace. They stream all solutions. The source is uniform, and the maximum over presentations, targets and admissible supplied constraints is inside the mean bound.

* [Repeated irreducible factors](Repeated.md) gives a polynomial-time test and search when one label space is a vector space of any fixed dimension $m\ge2$ over a field of degree $n/m$. The proof uses the vanishing derivative of the Frobenius map to isolate the candidates.
* [One field multiplier](SingerFast.md) handles $m=1$ using the geometry of three consecutive conjugate subspaces. Its last section proves polynomial mean time, including the cost of exceptional cases, for every fixed $m\ge1$.
* [A partial constraint](Factor.md) only asks that one extension-field label have its image in a supplied affine space of bounded dimension over that extension. The coordinates of the label must span the extension over the ground field. The extension degree must exceed a fixed threshold. This also yields polynomial mean time for certain nonsemisimple operator constraints.

The operators or field structures are supplied. These results do not show that arbitrary unmarked tensors yield such constraints.
