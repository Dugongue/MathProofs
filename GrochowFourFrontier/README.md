# Four Grochow research targets

The positive normal-rank-drop problem for real matrix pencils and the stabilized distinctness ranks at order \(p+3\) have complete written proofs. The quartic and sparse arithmetic-pencil results give sufficient conditions within their respective targets.

| Target | Result |
| --- | --- |
| Four-block strength and partition rank | A bound on the codimension of the factor-Jacobian rank-drop locus gives exact equality for every number of quadratic products. A separate designated-block theorem and its low partial-Jacobian rank corollary give at most three partition products. The general strength-three case remains open. [Quartics](Quartics.md) |
| Real pencil degeneration with nonsplit spectra | For every positive normal-rank drop, the complex Kronecker inequalities characterize real Euclidean strict degeneration. The construction also characterizes formal strict degeneration over infinite perfect fields. The shared fixed-dimensional real slice algorithm permits arbitrary spectra and rank changes. [Matrix pencils](RealPencils.md) |
| Sparse arithmetic pencil refutations | Two noncoordinate harmonic eigenline pairs in the original slice coordinates admit polynomial-size expanded PC+INV refutations, uniformly in the logarithm of the odd field order. Only the four original forward slice field equations are used, and inversion annotations count toward size. The arbitrary-coordinate case remains open. [Sparse proofs](SparsePencils.md) |
| Distinctness tensors at order \(p+3\) | For every odd prime \(p\), partition, geometric border partition, and geometric ranks all stabilize at \(\sum_{i=0}^{p-1}\binom{p+2}{i}-1\). The hafnian argument also gives a codimension bound for all principal subhafnians away from characteristic two. In characteristic three the three ranks equal 15 for side at least 39, with an exact limiting bias. [Distinctness ranks](Distinctness.md) |

The four papers contain written proofs. Exact finite controls cover the [pencil construction](check_real_pencils.py), the [sparse harmonic branches](check_sparse_harmonic.js), and the [hafnian coefficients, pivot identities, and small-field counts](check_distinctness.py). The full theorems use the written arguments.
