# The local range of stationary coupling values

Let $`G`$ be a finite nonempty simple graph on $`V`$. Equal or adjacent letters are confusable. A code is an independent set of the strong power $`G^n`$. Use binary logarithms. For a stationary law $`\mu`$ on $`V^{\mathbb Z}`$ let $`\mu_k`$ be its $`k`$-block law and let $`h(\mu)`$ be its entropy rate. Put

```math
D_G(\mu)=2h(\mu)-\max_\lambda h(\lambda),
```

where the maximum is over stationary self-couplings supported on coordinatewise confusable pairs. The maximum exists by compactness and upper semicontinuity of entropy rate. The diagonal is allowed.

For a finite graph $`H`$ and a law $`p`$ on its vertices, let $`c(H,p)`$ be the supremum of the limiting bit rates of sequences of codes, one common empirical law per code, for lengths tending to infinity and empirical laws tending to $`p`$.

Write $`F_f(H,p)`$ for the logarithmic probabilistic refinement of a graph spectral point $`f`$. Such points are normalized, additive under disjoint union, multiplicative under strong product, and monotone for maps preserving distinct nonadjacent pairs. We use [Vrana's probabilistic refinement theorem and formula (59)](https://arxiv.org/pdf/1903.01857#page=12) and the stationary refinement bounds of [Tasnádi and Vrana, Proposition 4.5 and equations (31)–(35)](https://arxiv.org/pdf/2207.13789#page=10). Specifically $`c(H,p)=\min_f F_f(H,p)`$. For fixed $`H`$ the refinements are continuous in $`f`$ on the compact spectrum and equicontinuous in $`p`$. On products they lie between the sum of the two marginal refinements and that sum minus the mutual information. In particular they add on independent inputs.

## Theorem 1

Set $`C_G(\mu)=\inf_{k\ge1}c(G^k,\mu_k)/k`$. For every stationary $`\mu`$,

```math
C_G(\mu)=\min_f\lim_{k\to\infty}\frac{F_f(G^k,\mu_k)}k,\qquad
0\le \frac{c(G^k,\mu_k)}k-C_G(\mu)
\le \frac{H(\mu_k)}k-h(\mu).
\tag{1}
```

The set of all limits of $`D_G(\nu_j)`$ along stationary $`\nu_j`$ converging to $`\mu`$ in finite marginals is **exactly**

```math
[0,C_G(\mu)].
\tag{2}
```

For a noncomplete graph the entire interval is obtained even when every $`\nu_j`$ is a letter observation of a stationary irreducible aperiodic finite Markov chain with rational transitions, and every two different sequences in its support are distinguished somewhere.

There is an exact interpolation statement. If $`\mu_l`$ has full support and rational entries, the approximants may all have **exactly** that $`l`$-block law. Thus if this holds at every length, one may require $`(\nu_j)_j=\mu_j`$ with the observed length increasing at every stage, after choosing the accuracy separately at each stage. The separated-support assertion requires $`G`$ noncomplete.

In particular $`C_G`$ is the upper semicontinuous envelope of $`D_G`$ in the weak topology. For the independent source with law $`p`$ it is $`c(G,p)`$. Maximizing over independent sources gives $`\log\Theta(G)`$, with $`\Theta(G)=\sup_n\alpha(G^n)^{1/n}`$. For vertex-transitive $`G`$ the single independent uniform law works. Even exact agreement with every prescribed finite window of that law therefore permits recovery of ordinary capacity by taking the supremum of the separated-source entropies when $`G`$ is noncomplete.

## Spectral and coupling bounds

For each $`f`$ put $`F_k=F_f(G^k,\mu_k)`$, $`H_k=H(\mu_k)`$. The product inequalities give subadditivity of $`F_k`$ and superadditivity of $`F_k-H_k`$. Taking limits yields

```math
0\le F_k/k-\lim_n F_n/n\le H_k/k-h(\mu).
```

This uniform estimate gives continuity of the limit in $`f`$, attainment of its minimum and (1). The infimum formula gives upper semicontinuity in $`\mu`$ by continuity at each fixed $`k`$.

We include the argument comparing $`D_G`$ to this bound. For a law $`p`$ on a finite graph $`H`$ write $`d(H,p)`$ for the least mutual information of a confusable self-coupling. First $`d(H,p)\le\log\alpha(H)`$. Restrict to the support and write $`B=I+A_H`$ there. The maximum-entropy coupling has matrix $`Q_{ij}=w_i B_{ij} w_j`$ with $`w_i>0`$. Indeed small positive symmetric edge masses completed by diagonal masses give a strictly positive feasible point on the allowed entries. The infinite derivative at zero makes an optimum positive there. The log entries are sums of row and column multipliers by orthogonality to zero-margin variations. Uniqueness and symmetry allow taking the geometric mean of the two factors. The minimum of $`x^\top Bx`$ on the probability simplex is at least $`1/\alpha(H)`$. Transfer the combined mass of an adjacent pair to one endpoint without increasing the expression, using affinity along that transfer, and continue to independent support. Now apply Cauchy–Schwarz. Since $`w^\top Bw=1`$, Jensen's inequality gives

```math
d(H,p)=2\sum_i p_i\log(w_i/p_i)
\le 2\log\sum_i w_i\le\log\alpha(H).
```

In fact $`d(H,p)\le c(H,p)`$. Take the uniform law on one type class of length $`m`$ with type $`p_m\to p`$. Every confusable coupling projects to confusable self-couplings at each position. Subadditivity of joint entropy and the type class estimate give mutual information at least $`m d(H,p_m)-O(\log m)`$. Apply the preceding bound on the induced type graph. The maximum coupling entropy is upper semicontinuous in the marginal by compactness, so $`d`$ is lower semicontinuous. This proves the claim.

The maximum joint block entropy $`a_n`$ for marginal $`\mu_n`$ is subadditive. Its normalized limit is the maximum stationary joining entropy. Indeed one inequality follows by taking block marginals. Conversely concatenate independent optimal paired blocks with a uniform random origin. The entropy rate is $`a_n/n`$ and the marginal laws converge to $`\mu`$ since any fixed window rarely crosses a boundary. A subsequential limit and upper semicontinuity give the other inequality. Thus

```math
D_G(\mu)=\lim_n d(G^n,\mu_n)/n\le C_G(\mu).
```

This and upper semicontinuity of $`C_G`$ give the upper inclusion in (2). The lower endpoint bound follows from nonnegativity of mutual information.

## Realization with exact windows

Assume first that $`G`$ has a distinguished pair and $`\mu_l`$ is positive and rational. Fix a desired rate $`r\in[0,C_G(\mu)]`$. We approximate $`r`$ while keeping this window exactly and approximating all marginals through an arbitrary further length $`b\ge l`$. Put $`a=\min_w\mu_l(w)>0`$. Fix a small $`\eta\in(0,1/20)`$ and reserve about $`\eta n`$ final sites for repair in blocks of lengths $`n-1,n+1`$. We use large even $`n`$ with $`n\mu_l`$ integral. Put $`m=\lfloor(1-\eta)n\rfloor`$.

### Data

For every tolerance $`\xi>0`$, all sufficiently large $`m`$ admit a code of length $`m`$ of rate at least $`r-\xi`$ in which every word has its empirical window frequencies through length $`b`$ within $`\xi`$ of the prescribed ones in each entry. Here use the overlapping windows ending at the $`m`$ sites, with any fixed preceding letters. To see this, choose $`k`$ with $`b/k`$ sufficiently small. A code on the alphabet $`V^k`$ of rate at least $`k(r-\xi/2)`$ and a single type arbitrarily close to $`\mu_k`$ exists by $`c(G^k,\mu_k)\ge kr`$. At each internal offset the projection of that type approximates the desired marginal by stationarity. The proportion of boundary windows is at most $`(b-1)/k`$. Concatenate independent choices from this fixed code, padding the final remainder with common letters. The remainder has vanishing relative size. This argument uses only stationarity of the target.

### Synchronization

In the first $`m`$ sites of each of the two block templates reserve at most $`2\rho n`$ sites, where $`\rho>0`$ is arbitrarily small and fixed. On these sites prescribe letters from the distinguished pair so that whenever two templates overlap in at least $`n/3`$ sites, some two prescribed letters distinguish, except for the same length at identical placement.

For existence, reserve independently with probability $`\rho`$ and choose either letter fairly. In any required overlap, after dropping the repair sites of both blocks, at least $`n/6`$ paired sites remain for large $`n`$. Regard the pairs as edges on the template variables. There are no loops and each variable occurs at most twice. A greedy matching has size at least $`n/18`$. The probability no edge of this matching distinguishes is at most $`(1-\rho^2/2)^{n/18}`$. A union bound over the linearly many offsets and both lengths, together with concentration of the number of sites, proves existence.

For each template retain a largest subcode with fixed letters in its reserved sites and overwrite them as prescribed. This loses at most $`2\rho n\log |V|`$ bits and preserves all distinctions. Each changed site changes any given $`l`$-window count by at most $`l`$. Take $`\xi,\rho`$ sufficiently small that $`\xi+2l\rho<\eta a/3`$.

### Repair

Use the directed graph of length-$`l`$ words, going from the prefix of length $`l-1`$ to the suffix of that length. For $`l=1`$ this is a graph with one vertex and labeled loops. Start at the constant vertex $`v_0`$ of one chosen symbol, with loop $`e_0`$. The desired count vector in a block of length $`n\pm1`$ is

```math
n\mu_l\ \pm\ \mathbf 1_{e_0}.
```

It is integral and balanced by stationarity. Read the edited data from $`v_0`$. Its edge counts are at most $`m\mu_l`$ plus $`(\xi+2l\rho)n`$ in each entry. Consequently every residual edge count is positive for large $`n`$. The residual degrees are those of a trail from the present vertex back to $`v_0`$. The directed Euler trail theorem applies by full support. Append its letters, choosing one trail per data word. Every completed word has the required length, retains its distinctions and returns to the common vertex. Across successive blocks the window counts therefore add exactly.

### Stationary law

For each length thin the code to make its log size divided by $`n`$ as close as possible to $`r`$ from below. The attainable error is bounded by $`\eta\log|V|+\xi+2\rho\log|V|+o(1)`$. Choose the length with equal probabilities and then a uniform codeword at that length, independently at each block. The finite chain records the block and the current site. Its invariant mass at each site of a given block is the block probability divided by $`n`$. It is irreducible and aperiodic since $`n-1`$ and $`n+1`$ are coprime. Its letter law has $`l`$-block frequencies exactly $`\mu_l`$ by the average of the two prescribed counts. The other window errors through length $`b`$ are $`O(\xi+b\rho+\eta+b/n)`$ by counting edited sites, repair sites and boundary effects.

Compare any two doubly infinite concatenations. Each block meets a block of the other tiling in at least $`n/3`$ sites for large $`n`$. Indeed at most three can meet it, and if three do then the middle block is fully contained. The synchronization property forces identical placements and lengths for confusable concatenations. The within-template code then forces identical words. This also proves uniqueness of the state path for every output in the support. By compactness the inverse of the reading map is continuous on the image, so the entropy rate equals the entropy of a block choice divided by $`n`$. It tends to $`r`$ as $`\eta,\xi,\rho`$ decrease and $`n`$ increases. Only the diagonal stationary coupling is possible, so $`D_G`$ equals that entropy rate. Increase $`b`$ while decreasing all errors to zero.

## Completing the range and the supremum

For an arbitrary target $`\mu`$ there is a simpler construction without exact window constraints. Use the same data and synchronization steps for each desired $`b`$. Fill the final repair sites with a fixed letter instead, choosing any sufficiently large even $`n`$. The frequency errors through length $`b`$ obey the same bound as before. The same entropy estimate and separation prove (2). For a complete graph all values are zero and stationary laws themselves suffice for the unrestricted assertion.

Finally independent inputs give $`C_G=c(G,p)`$ by additivity of the refinements on independent laws. Every code contains a common type at polynomial loss, so $`\max_p c(G,p)=\log\Theta(G)`$ by compactness and continuity. In the vertex-transitive case the uniform law maximizes by concavity of $`c`$ and averaging over automorphisms. These identities recover the unrestricted supremum. A noncomputable value at a specified source alone does not determine its upper envelope, and no finite graph of halting degree for the ordinary capacity is inferred.
