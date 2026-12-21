# An infinite tree of compatible observations with conditional cancellation

Let $A$ be a bounded infinite real pattern with $0\in\overline A$. Fix a countable dense subset $B\subset\overline A$ containing zero. Consider the rooted tree of finite words in $B$, with children $wa$ of vertex $w$ indexed by $a\in B$. Assign an arbitrary sign and positive upper bound to the scale at each vertex. Write $e(z)=\exp(2\pi i z)$.

**Compatibility theorem.** If $A$ is measure universal, for every compact $K$ of positive length there is a random realization of this whole tree with the following simultaneous properties.

* The root $X_\varnothing$ is uniform in $K$. Every $X_w$ has absolutely continuous law. The scale $T_w$ has the prescribed sign and $0<|T_w|$ below its prescribed bound. Almost surely
$$
 X_w+T_w\overline A\subset K,\qquad X_{wa}=X_w+aT_w .
$$
The scale is sampled from a kernel depending only on $X_w$ and the prescribed data at that vertex. Different vertices use fresh independent randomness.
* Write $L_w=\log|T_w|$. On any finite nonempty vertex list $V$ of distinct vertices, allow real polynomials $P_w(y,l)$ of bounded degrees containing only terms with positive $l$-degree. Then
$$
 \sup_{|F|\le1}
 \left|\mathbb E\left[F\,
 e\left(\sum_{w\in V}P_w(X_w,L_w)\right)\right]\right|
 \longrightarrow0
 \tag{1}
$$
as the largest absolute coefficient tends to infinity. Here $F$ can inspect the root and **all** random seeds except those in the union of the descendant subtrees rooted at $V$, including the listed vertices in the exclusions. The observer can change with the coefficients.
* For a single vertex the conditional law of $T_w$ given its location is atomless almost surely. For every finite list the joint distribution of the log scales is Rajchman.

Conversely even existence of a root and its first generation with the displayed inclusion for every positive compact $K$ implies universality, by inner regularity. In particular finding one host where this infinite compatibility fails suffices to disprove universality. The equivalence does not by itself produce such a host. Scales at different vertices need not coincide. The zero child repeats the parent's location, and different branches are not asserted to be disjoint.

## A kernel for every absolutely continuous input law

Fix the sign and cap at one vertex. Every positive compact subset $D$ of $K$ has a compact band of the chosen sign strictly inside the cap on which its copies have positive cost in the sense of [Polynomial cancellation](PolynomialCancellation.md). Otherwise a summable open deletion of arbitrarily small total length hits all copies of the desired sign below the cap, by countably many compact bands. Take a positive compact piece of the remainder with diameter below the cap times $\operatorname{diam}A$. Intersect it with a reflected translate of itself preserving positive length, possible by integration over the reflection center. Universality supplies a copy there, necessarily below the cap. Reflection allows either sign, a contradiction.

Apply the polynomial cancellation theorem to this positive-cost band with a slightly enlarged band still satisfying the sign and cap. It gives a probability on $(x,t)$ with absolutely continuous projections $x+at$ for every $a\in B$, supported on copies in $D$. Use anchor zero to disintegrate over $x$. Write $\nu_x$ for the conditional distribution of $\log|t|$ and $m$ for the base marginal. For each fixed degree bound the theorem gives
$$
 \int\left|\int e(P(x,l))\,d\nu_x(l)\right|dm(x)\longrightarrow0
 \tag{2}
$$
for polynomials of the indicated kind with unbounded coefficient norm tending to infinity, by taking the complex phase as the bounded base test. The same limit holds with any finite measure absolutely continuous with respect to $m$ by truncating the density. The conditional law is atomless almost surely by the two-independent-samples argument in [Conditional cancellation](ConditionalCancellation.md).

Take a countable family of these laws for which the union of the sets where their base densities are positive has maximal length. Such a family exists by taking a sequence of countable families approaching the supremum and uniting them. The union covers almost all of $K$, since otherwise a compact positive piece of its complement would give another law. At each point use the first applicable kernel, ignoring null exceptions. This gives a measurable kernel on $K$ up to an arbitrary definition on the exceptional set.

For every absolutely continuous input probability on $K$, the restricted input on the part assigned to law $j$ is absolutely continuous relative to its base marginal. Hence after adjoining the conditional sample this part is absolutely continuous relative to the original joint law. The output at each child is therefore absolutely continuous. Summing (2) over the partition, with a uniform tail bound by the omitted input mass, gives (2) for the entire input. This conclusion concerns the kernel fixed before choosing that input law.

## Constructing the tree and proving (1)

Use independent uniform seeds, one per vertex, to sample the kernels by conditional quantiles. Each vertex has only finitely many ancestors, so the construction defines every variable. Induction gives absolute continuity at every vertex and countability makes the simultaneous inclusion almost sure.

To prove (1), take any sequence on which the maximum coefficient norm tends to infinity. After passing to a subsequence each vertex's coefficient vector converges to a finite vector or has norm tending to infinity, with at least one of the latter. Pick $w$ of greatest depth among the diverging vertices. The phases at strict descendants of $w$ on the list converge almost surely to fixed random phases. Replacing them by the limits costs $o(1)$ in expectation, uniformly over $F$, by bounded convergence.

Now condition on the root and all seeds outside the subtree at $w$. All other phases off that subtree and the input $X_w$ are known. Given $X_w=x$ and $L_w=l$, the expected product of the fixed descendant phases is a bounded measurable function $G(x,l)$ independent of the sequence index because fresh seeds generate that subtree. It remains to bound
$$
 \int\left|\int G(x,l)e(P_w(x,l))\,d\nu_x(l)\right|dm_w(x),
$$
where $m_w$ is the law of $X_w$. Approximate $G$ in the joint $L^1$ law by finite sums $f(x)e(\lambda l)$ with bounded measurable $f$ and fixed real $\lambda$. This follows by rectangular simple functions and density of characters in $L^1$ of a finite Borel measure on the line, the latter by Fourier uniqueness and duality. Each term tends to zero by (2), since adding $\lambda l$ preserves divergence of the coefficient norm. Approximation costs at most the joint $L^1$ error. This proves (1) on the subsequence, and the same extraction from any putative sequence of violations proves the full limit.

Taking only linear phases in the log scales gives the joint Rajchman conclusion. In particular, conditional on the allowed side information in (1), the joint distributions modulo one of the log scales multiplied by $n$ converge to Haar probability in the sense of mean absolute error for each continuous test, by trigonometric approximation.
