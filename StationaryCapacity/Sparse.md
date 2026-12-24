# Ordinary Shannon capacity with independent readings on sparse sets

Let $`G`$ be any nonempty finite simple graph, with alphabet $`V`$. Words are confusable if in every position their letters agree or are adjacent. A code has no distinct confusable words. Its maximum size at length $`n`$ is the independence number of the strong power $`G^n`$. Use logarithms to base two.

Fix a family $`\mathcal S`$ of subsets of $`\mathbb Z`$ with

```math
s(n)=\sup_{S\in\mathcal S,\ b\in\mathbb Z}|S\cap[b,b+n)|=o(n).
```

We may include all singletons. This permits infinite observation sets and also arbitrarily large families. Fix a rational law $`p`$ on $`V`$. Write $`c(G,p)`$ for the supremum of $`n^{-1}\log|C|`$ over codes all of whose words have type $`p`$, meaning the same empirical law $`p`$.

A subshift is a closed shift-invariant set of bi-infinite words. Call it separated if every two distinct elements are distinguished in some coordinate. In particular there is no confusable pair in it except identical sequences.

**Theorem 1.** If the support of $`p`$ contains a distinguished pair, then

```math
c(G,p)=\sup_\mu h(\mu)
```

where the supremum is over stationary processes with all the following properties simultaneously.

* The process is a symbol-by-symbol observation of a finite irreducible aperiodic stationary Markov chain. The chain can have rational transitions.
* Its support is a separated subshift.
* On every $`S\in\mathcal S`$ its letters have exactly the independent product law of marginal $`p`$.

Here $`h(\mu)=\lim_n H_\mu(X_1,\ldots,X_n)/n`$ is the entropy rate. In particular, maximizing also over the marginal gives exactly $`\log\Theta(G)`$ for every noncomplete graph. This identity concerns ordinary unrestricted capacity. No precision-dependent replacement of $`G`$ is needed. If $`G`$ is vertex-transitive and noncomplete, the uniform marginal suffices.

For a complete graph the ordinary rate is zero, attained by a constant process. For a law supported on a clique the constant-composition rate is zero, and no separated process with that marginal exists unless it is a point mass.

## The upper bound

For a separated subshift there is a finite radius $`r`$ such that any two sequences confusable on $`[-r,r]`$ agree at zero. Otherwise a convergent subsequence of counterexample pairs gives different symbols at zero and confusability everywhere. Hence words in the language of length $`n`$ differing in their middle $`n-2r`$ symbols are distinguished. Selecting one extension per middle word gives a code with loss at most $`|V|^{2r}`$ in size.

We need to retain a prescribed rational type. Choose an integer $`d`$ with $`dp`$ integral. Any word of length $`n`$ with a common type $`p'`$ supported on $`\operatorname{supp}p`$ can be extended by the same suffix to length

```math
N=d\left\lceil \max_{v:p_v>0}\frac{np'_v}{dp_v}\right\rceil
```

of type $`p`$. Thus if $`p'\to p`$, $`N/n\to1`$. For the ergodic processes in the theorem the empirical law tends to $`p`$ in probability. For some $`\epsilon_n\to0`$ the words of type within $`\epsilon_n`$ of $`p`$ have probability tending to one. Their number is at least $`2^{nh(\mu)-o(n)}`$ by splitting block entropy according to this event and bounding the entropy outside by $`n\log|V|`$. Take a most numerous type at polynomial cost, apply the middle-word selection and extend to exact type $`p`$. This proves $`h(\mu)\le c(G,p)`$.

In an arbitrary maximum code one type accounts for a fraction at least $`(n+1)^{-|V|}`$. Thus $`\sup_p c(G,p)=\log\Theta(G)`$ over rational laws. For vertex-transitive $`G`$, concatenate independent choices from one translated copy of the retained code for each automorphism of $`G`$. All resulting words have uniform type with no further rate loss.

## Constructing the process

Restrict to the support of $`p`$. Fix a constant-composition code of type $`p`$, length $`l`$ and bit rate $`r_0`$. Fix $`0<\eta<1/4`$. We will build blocks of lengths $`n`$ and $`n+1`$ for large $`n`$. Some positions are reserved to synchronize these blocks and to distinguish the different ways the remaining positions are filled. Every label used in the construction will be finite.

### Distributions on the data positions

Suppose a block has $`m\ge(1-2\eta)n`$ data positions and put $`s=s(n+1)`$. First choose counts $`b=(b_v)`$ according to the multinomial law of $`m`$ independent samples with law $`p`$. For each possible count vector take a code formed by concatenating

```math
j=\left\lfloor\min_v\frac{b_v}{lp_v}\right\rfloor
```

copies of the original code and appending a fixed suffix with the remaining counts. Use a uniform word in this code. The mean conditional entropy given the counts is $`mr_0-o(n)`$, since $`jl/m`$ tends in probability to one and is bounded by one.

We may also permute the $`m`$ positions. With a uniform permutation the conditional distribution given $`b`$ is uniform on that type. We only need this equality of distributions on sets of at most $`s`$ positions. Collect all the corresponding pattern probabilities into a vector of dimension at most

```math
\sum_{j=0}^{\min(s,m)}\binom mj |V|^j=2^{o(n)}.
```

By the convex hull theorem of Carathéodory, for each $`b`$ a distribution on at most one more than this many permutations gives exactly the same vector as averaging all permutations. The weights may be rational by choosing an affinely independent subcollection and solving its rational linear equations. Use a label consisting of $`b`$ and the selected permutation. There are $`2^{o(n)}`$ labels. Within a label the different data words form a code. Averaging over labels now gives exactly the product law on every set of at most $`s`$ data positions.

### Synchronization with independent samples

In each of the two block templates reserve every position independently with probability $`\eta`$. With positive probability the number reserved in each is between $`\eta n/2`$ and $`2\eta n`$, and the following overlap property holds. For two placements of these templates with overlap at least $`n/3`$, unless the length and starting position agree, there are at least $`c_\eta n`$ pairs of coincident reserved positions using mutually disjoint template variables.

Indeed different templates have disjoint variables. In the same template with a nonzero shift the pairs form edges of maximum degree two, so a greedy matching takes at least a third of them. On that matching the events of double reservation are independent with probability $`\eta^2`$. The elementary exponential binomial tail bound and a union bound over $`O(n)`$ relative placements give the assertion for a positive constant $`c_\eta`$. Fix such templates and use the data construction on their complements.

We next assign to each label a random string on the reserved positions using a small seed. The final assignments must have the following two properties.

1. Within each label, uniform choice of seed gives independent letters of law $`p`$ on every set of at most $`s`$ reserved positions.
2. For every overlap above there is a distinguished coincident pair among the reserved letters for **every** choice of the labels and seeds. For identical placements the same conclusion holds for distinct label-seed pairs.

Here are details. Write the common denominator of $`p`$ as a product of primes $`d_1\cdots d_h`$, with repetitions. Emit a letter by a fixed map on $`\prod_i\mathbb F_{d_i}`$ taking the uniform law to $`p`$. In each label take a seed comprising independent uniform vectors $`z_i\in\mathbb F_{d_i}^D`$. At a reserved site $`a`$ the symbol sent into the map in component $`i`$ is

```math
\langle v_{a,i},z_i\rangle+b_{a,i}.
```

For each template, label, site and component choose the vector and constant independently uniformly. Choose $`D=o(n)`$ sufficiently large that with probability tending to one every subset of at most $`s`$ vectors within a template, label and component is independent. Indeed a particular $`j`$ vectors fail with probability at most $`d_i^{j-D}`$ by a union bound over nonzero relations. The number of subsets and labels is subexponential and $`s=o(n)`$, so such $`D`$ exists. This gives property 1.

Before the final map to letters, at each reserved site of each label additionally apply an independent uniform permutation of the product of the fields. Every fixed choice preserves property 1. For different templates, labels or sites the outputs on fixed seeds have independent laws $`p`$ in the random construction. Thus every disjoint coincident pair of the overlap matching gives a positive probability of distinction, independently over that matching. At identical placements with identical label but two different seeds, at least one component differs in the seed vectors. Before permutation its two values at a site are independent and uniform, by the random affine map. The tuples therefore differ with probability at least $`1/2`$. Conditional on their differing, the random permutation gives a uniform ordered pair of distinct tuples. There is a fixed positive probability of distinction since two letters in the support are distinguished. Different sites again give independent trials.

For each required comparison the failure probability is exponentially small. The number of comparisons is subexponential since $`D=o(n)`$, the label count is subexponential, and there are only linearly many relative placements. Thus properties 1 and 2 hold simultaneously for some assignments. All statements are existence arguments on finite sets.

### Stationarity

For each block length use the data distribution above and, conditional on the label, choose the independent uniform seed for the reserved sites. On every subset of at most $`s`$ positions the joint law is precisely the product of $`p`$. Indeed the reserved coordinates have that conditional law independently of the label and data. The data coordinates have it after averaging. The block entropy is at least $`mr_0-o(n)`$ by conditioning on the label.

Concatenate independent blocks with lengths $`n,n+1`$ of equal probabilities, and take the stationary version. Explicitly the states of a finite Markov chain are a positive-probability block word together with its current position. Advance deterministically within a block, choosing the next block from the given distribution at its end. Each position in a given block has stationary mass the probability of the block divided by mean length. The chain is irreducible and aperiodic since the possible lengths are consecutive. The entropy rate is the block entropy including its length divided by mean length, since only a boundary transition uses randomness.

If two bi-infinite concatenations are confusable, take any block in the first. Some block in the second overlaps it by at least $`n/3`$, since at most three blocks meet it. Property 2 forces equal placements, lengths, labels and seeds. Now the data code forces identical words. Applying this to every block proves separation and uniqueness of the tiling, even for points of probability zero. The finite-state path space is compact, so the continuous one-to-one reading map has a continuous inverse on its image. Thus it loses no entropy. Alternatively a bounded window of the output determines the current state, by compactness and finiteness of the state alphabet.

Conditional on the tiling by lengths, different blocks have independent word choices with their prescribed laws. Any $`S\in\mathcal S`$ meets each block in at most $`s`$ sites. Its finite marginals are products of $`p`$, independent of the tiling, so the same holds unconditionally. The entropy rate is at least $`(1-2\eta)r_0-o(1)`$. Let $`n`$ grow, then let $`\eta`$ decrease to zero and take the supremum over the original codes. This proves Theorem 1.

## A second formula using stationary self-couplings

A stationary self-coupling of $`\mu`$ is a stationary law $`\lambda`$ of a pair $`(X,Y)`$ with both marginal laws equal to $`\mu`$. Let $`\mathcal J_G(\mu)`$ consist of such couplings for which the two letters at each time are confusable almost surely. The diagonal is always allowed. Put

```math
D_G(\mu)=2h(\mu)-\max_{\lambda\in\mathcal J_G(\mu)}h(\lambda).
```

Equivalently this is the least mutual information rate among these couplings.

**Theorem 2.** For every stationary process on $`V`$, let $`d_n`$ be the least mutual information between two copies of its length-$`n`$ law required to be confusable as words, with no stationarity required of this finite coupling. Then

```math
D_G(\mu)=\lim_n d_n/n\le\log\Theta(G).
```

For stationary ergodic processes with rational one-letter law $`p`$, the upper bound improves to $`c(G,p)`$. Equality in the supremum is retained with all the sparse observations of Theorem 1, even restricting the supremum to its finite-state processes when the support contains a distinguished pair. In particular

```math
\log\Theta(G)=\sup_\mu\min_{\lambda\in\mathcal J_G(\mu)}
\bigl(2h(\mu)-h(\lambda)\bigr)
```

over all stationary processes, or over the processes allowed by Theorem 1 with a free rational marginal for a noncomplete graph.

### Finite inequality

For a law $`p`$ on a finite graph $`F`$ we show that the least mutual information of a confusable self-coupling is at most $`\log\alpha(F)`$. Delete letters of zero mass, and write $`B=I+A_F`$ for the closed-neighborhood matrix on the remainder. A maximum-entropy coupling has the form

```math
Q_{ij}=w_i B_{ij}w_j
```

with all $`w_i>0`$. Indeed the feasible set contains a coupling positive on every allowed entry by putting sufficiently small equal masses on the ordered edges and completing the diagonal. An entropy maximizer is positive there by the infinite one-sided derivative at zero. Its log entries are sums of row and column multipliers, by orthogonality to all perturbations of zero row and column sums on the support. Strict concavity gives uniqueness and hence symmetry. Taking geometric means of the two factorizations gives the displayed form.

Let $`Z=\sum_i w_i`$. The minimum of $`x^\top Bx`$ over the probability simplex is $`1/\alpha(F)`$ on the restricted graph. Indeed if the support includes adjacent letters, moving their combined mass to one of them cannot increase the minimum, since the quadratic is affine along the mass transfer. Repeat until the support is independent, then use Cauchy–Schwarz, with equality for the uniform law on a largest independent set. Applying this to $`w/Z`$ gives $`Z^2\le\alpha(F)`$ since $`w^\top Bw=1`$. The mutual information at $`Q`$ is

```math
2\sum_i p_i\log(w_i/p_i)\le2\log Z\le \log\alpha(F).
```

Restoring deleted vertices can only increase the independence number. The uniform law on a maximum code attains the finite upper bound since then the coupling is forced to be diagonal.

### Passing between finite and stationary laws

Let $`a_n`$ be the maximum joint entropy at length $`n`$. It is subadditive by taking two consecutive subblocks. Thus $`a_n/n`$ has a limit and every admissible stationary joining has entropy at most this limit. Conversely concatenate independent copies of an optimal pair of length-$`n`$ blocks and average the origin uniformly over the $`n`$ phases. This gives a stationary law $`\lambda_n`$ with entropy rate $`a_n/n`$, since the finite phase costs no entropy per symbol. Its fixed-length marginals on either track converge to those of $`\mu`$ because the probability of straddling a boundary tends to zero. A subsequential limit is in $`\mathcal J_G(\mu)`$. Stationary entropy on a finite alphabet is upper semicontinuous, being the infimum of the continuous normalized block entropies. Hence the limit law attains the required maximum. Subtract from twice the marginal entropy rate to obtain the formula for $`D_G`$. The finite inequality gives the general upper bound.

For the refined upper bound couple the block types identically and use the finite inequality separately within each type. The mutual information is at most the entropy of the type plus the average log independence number on its type class. The type entropy is $`O(\log(n+1))`$. Under ergodicity the typical types converge to $`p`$. The common suffix argument above bounds their log independence numbers by $`(n+o(n))c(G,p)`$ for types within a shrinking typical neighborhood. Other types contribute $`o(n)`$ by the alphabet bound. This proves the refinement.

Finally on a separated support every admissible self-coupling is diagonal, so $`D_G(\mu)=h(\mu)`$. Theorem 1 supplies the matching lower bounds. The example in [Stationary laws of prescribed degree](Degrees.md) shows why a hard value at one specified process does not on its own give a hard supremum.
