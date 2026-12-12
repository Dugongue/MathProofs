# Fixed-field form search, arbitrary tensor widths and quantum measurements

These four research drafts study independent questions about tensor comparison, information in quantum samples and detection of a hidden low-rank direction. The positive results use uniform sources. Their targets can be arbitrary. None of the bounds establishes a concrete security estimate.

## Deterministic square-root exponent for forms

[Fixed-field form comparison](FixedForms.md) treats homogeneous cubics and symmetric or alternating trilinear forms under a single change of variables. For each fixed finite field, including the binary field, it gives the following bounds for listing all equivalences on an invariant class of source probability at least $1-q^{-\Omega(n)}$.

| Algorithm | Time | Error on that class |
| --- | --- | --- |
| Deterministic | $q^{n/2+O_q(n^{2/3})}$ | None |
| Randomized | $\sqrt{(q^n-1)/(q-1)}\operatorname{poly}_q(n)$ | At most $q^{-n}$ |

The construction uses kernels of bounded dimension to choose auxiliary bilinear forms. Two filtrations and linear elimination recover a basis. For the deterministic algorithm, small restrictions of the input supply the samples. A simultaneous probability bound handles all pairs of presentations. This is a guarantee on typical sources. The algorithm need not recognize the exceptional set.

Together with [earlier exact comparison for ordinary tensors](../ExactAverageTensorSearch/ExactAverage.md) this gives deterministic square-root exponents on typical inputs across the three problems of [Li et al., Problem 1.5](https://arxiv.org/pdf/2604.00591#page=14). The requested subexponential bound at fixed field size remains open.

## No restriction on the third dimension

[Every tensor width](AllWidths.md) gives a deterministic test for $n$ by $n$ by $c$ tensors, for **every positive integer $c$**. On acceptance it decides equivalence and finds a witness against any target in $2^{O(n+c)}q^{O(1)}$ bit operations. Acceptance tends to one uniformly over widths as $n,q\to\infty$. This is $q^{o(\max(n,c))}$ for growing fields.

For a uniform $c$-dimensional matrix space the exponent of two improves to $O(n+\min(c,n^2-c))$. Full listing is included when $\min(c,n^2-c)\to\infty$. The distinction matters at the end widths, where the set of equivalences can itself be too large to print.

## Two information bounds

* [Joint quantum measurements](JointMeasurements.md) gives a family of order-two hidden subgroups of $\mathrm{GL}_N(q)$ requiring joint processing of $\Omega(N^2\log q)$ coset states per batch for constant advantage with polynomially many copies and $o(N^2\log q)$ carried qubits. The order of the bound is sufficient with unrestricted joint measurements on this family. For projective comparison states there is also a sharp copy threshold at $\log_2|\mathrm{PGL}_n(q)|$. Section 7 specifies how tensor records produce that encoding and which input access is excluded from the lower bound.
* [Adaptive linear queries](HiddenDirection.md) treats a uniform pencil of $m$ square matrices with a hidden direction of nullity at least $d$, and two related planting laws. For $d\sim\sqrt n$ and $m=d^2+1$, advantage $q^{-o(n)}$ requires at least $(1/2-o(1))mn^2$ adaptively chosen scalar linear measurements. The proof also gives a sharp one-matrix estimate at triangular query budgets.

These statements bound the resources needed in the specified observation models. Reading the full tensor is possible in polynomial time. The fixed-field challenge of extracting a useful direction efficiently from all the entries remains unresolved.
