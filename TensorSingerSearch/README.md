# Tensor comparison with a prescribed action or a preprocessed orbit

These research drafts give two ways of reducing the cost of exact search over a fixed finite field. The source tensor is uniform. The target and source presentation can be chosen adversarially.

* [One field multiplier](Singer.md) reduces a prescribed Singer coset in one mode to a power equation. Its coefficient extraction works with polynomial space even if all the individual eigen-slices are singular.
* [A two-copy construction](Blowup.md) obtains a low-degree determinant witness by rank increases. This removes the $2^n$ coefficient cost over every fixed field.
* [Independent diagonal parameters](Torus.md) gives deterministic exact listing with polynomial workspace and total mean time $q^{O_q(\sqrt n)}$ when the bases for a diagonal action in one mode are supplied. The other two modes are free. The proof includes the exceptional inputs.
* [One preprocessed orbit](OrbitIndex.md) covers every presentation and every target in the unrestricted search problem. A deterministic polynomial-bit index, built in $q^{O_q(n^2)}$ time and polynomial workspace from a source, gives square-root mean query time in polynomial space. It also applies to several form and matrix-space problems.

The first three papers require structural information on allowed transporters. The last one charges preprocessing separately. The uniform classical square-root bound for unrestricted search including all preparation remains open.
