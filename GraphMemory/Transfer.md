# Capacity from a single letter in ordinary codes

Fix a nonempty finite graph $`G`$ and any one vertex $`v`$. For each positive rational $`r=m/n`$ in lowest terms, form $`G_r`$ by replacing $`v`$ by $`m`$ independent twins and every other vertex by $`n`$ independent twins. Join two fibers completely exactly when the original vertices are adjacent. All powers below are strong powers. Use binary logarithms and put

```math
\Theta(H)=\sup_{k\ge1}\alpha(H^k)^{1/k}.
```

For each $`r`$ take arbitrary codes in powers of $`G_r`$ whose lengths tend to infinity and whose rates tend to $`\log\Theta(G_r)`$. The observable is any limit of the expected fraction of letters above $`v`$ in a uniform codeword. Different observations can use different sequences. One can instead take a limit of the one-site mass above $`v`$ in stationary laws with coupling values tending to $`\log\Theta(G_r)`$, as defined below.

**Theorem 1.** Ask one bit at each pair $`(r,b)`$ with $`b`$ rational in $`(0,1)`$. Return whether an observable at $`r`$ exceeds $`b`$, allowing either answer at equality. Even the choice of observable at a fixed $`r`$ may change with $`b`$. Every such table uniformly gives arbitrarily accurate approximations to $`\Theta(G)`$ and every $`\Theta(G_r)`$. The procedure needs neither rates of convergence nor values of any code sizes.

Conversely the sets of integers computable from **every** such table are precisely those computable from **every** oracle giving simultaneous approximations to the capacities $`\Theta(G_r)`$. Reductions in this converse can depend on the oracle. In particular, if every table computes the halting set, so does every simultaneous approximation oracle.

The forward implication uses an absolute normalization at a single dominant vertex. The converse allows independent choices at every corner of a convex function.

## Ordinary codes and the pressure function

Write $`c(H,p)`$ for the supremum of limiting rates of codes in $`H^k`$ of one common empirical distribution per code, converging to the probability vector $`p`$. The limit defining an individual witness is along lengths tending to infinity. This is a bounded upper semicontinuous concave function on the probability simplex. Indeed singleton codes give the lower bound zero, a diagonal choice gives attainment and upper semicontinuity, and concatenating copies of two codes in arbitrary asymptotic length proportions gives concavity. The maximum is $`\log\Theta(H)`$ since powers of codes preserve rate and there are at most $`(k+1)^{|V(H)|}`$ types. Define

```math
P(x)=\max_p\big(c(G,p)+x p_v\big),\qquad x\in\mathbb R.
```

This convex function has slopes between zero and one. For $`x=\log r`$ we have

```math
P(x)=\log\Theta(G_r)-\log n. \tag{1}
```

To see this, take a code in $`G_r^k`$ with common projected type $`p`$. Independently for each position and each base letter, choose one of its twins uniformly and retain only words using the chosen twin whenever that letter occurs there. The expected fraction retained is $`n^{-k}r^{-k p_v}`$. The projection is injective on survivors and gives a code in $`G^k`$, since equal projected letters at the same position now use equal twins. Conversely every base code of type $`p`$ lifts by all choices of twins, multiplying its size by $`n^kr^{k p_v}`$. Taking limits and splitting by projected types proves (1).

Let $`I(x)`$ be the set of $`p_v`$ for maximizing vectors in the definition of $`P(x)`$. This is a nonempty compact interval by concavity. It is exactly the interval of supporting slopes of $`P`$ at $`x`$. Each such maximizing vector gives a supporting slope. For $`h>0`$ bound the secant slope from $`x`$ to $`x+h`$ below by the largest element of $`I(x)`$ and above by a maximizing mass at $`x+h`$. Every cluster point of the latter masses belongs to $`I(x)`$ by upper semicontinuity. This proves the right derivative assertion and the left derivative follows in the same way.

All code observables at $`r`$ form exactly $`I(\log r)`$. Lifting gives each element. For the other inclusion, at any fixed positive distance from this interval all projected type classes have a uniform strict rate loss for sufficiently large lengths. Otherwise, passing to a convergent subsequence of types and using the retention argument would give another maximizing vector. The polynomial number of classes makes the fraction of words in these classes tend to zero.

## Stationary observables

For a stationary process $`X`$ on $`H`$ let $`D_H`$ be twice its entropy rate minus the largest joint entropy rate of two stationary copies required to agree or be adjacent at every site. For each $`k`$, let $`d_k`$ be the least mutual information of two such confusable copies of the $`k`$-block marginal. Then $`d_k/k\to D_H`$. Indeed maximal joint block entropy is subadditive. Independent concatenation of maximizing paired blocks and a uniform random phase give stationary paired laws with joint entropy rate equal to the normalized maximum. Any weak cluster point as $`k`$ increases has the required marginals, and entropy rate is upper semicontinuous as an infimum of normalized block entropies. The reverse bound follows from the block restrictions of every joining.

We recall the finite inequality for a distribution $`a`$ supported on a graph $`T`$. Its minimum confusable mutual information is at most $`\log\alpha(T)`$. Restrict to positive support. Write $`B=I+A_T`$ for closed adjacency. The maximum entropy coupling is positive at every allowed pair, since one can place small symmetric edge masses and fill the diagonal to obtain a strictly feasible coupling. The entropy derivative at zero excludes any missing allowed entry. Orthogonality of the log entries to all zero-margin variations gives row and column multipliers, and symmetry gives entries $`w_i B_{ij}w_j`$ with $`w_i>0`$. For every probability vector $`u`$ one has $`u^\top Bu\ge1/\alpha(T)`$. Transfer the mass of an adjacent pair to one endpoint without increasing the form, which is affine along this transfer, and repeat to independent support. Cauchy–Schwarz gives the claim there. Thus $`w^\top Bw=1`$ implies $`\sum w_i\le\sqrt{\alpha(T)}`$. Jensen's inequality bounds the mutual information $`2\sum a_i\log(w_i/a_i)`$ by $`2\log\sum w_i`$.

Consequently, for one-site marginal $`q`$,

```math
D_H\le c(H,q). \tag{2}
```

Indeed share the empirical type of the block, costing at most $`|V(H)|\log(k+1)`$ bits, and couple conditionally within its type class by the finite inequality. The log independence number of a type class of type $`u`$ is at most $`k c(H,u)`$ by repeating its codes. Concavity and stationarity give (2) after division by $`k`$ and passage to the limit. For $`H=G_r`$ the retention argument gives $`c(H,q)\le\log n+c(G,p)+p_v\log r`$ for the projection $`p`$ of $`q`$. Thus every stationary observable belongs to $`I(\log r)`$.

In fact for any graph $`H`$ and any maximizing vector $`q`$ of $`c(H,\cdot)`$ the independent process of marginal $`q`$ is a weak limit of stationary laws with $`D_H\to\log\Theta(H)`$. For complete $`H`$ this is immediate. Otherwise take codes of lengths $`k`$ with one type tending to $`q`$ and rates tending to capacity in bits. Permute their coordinates so that the cyclic local statistics of a uniform codeword converge to the independent law. To justify the choice, a uniform permutation of each fixed word samples its letters without replacement. The expectation of any fixed cyclic word frequency tends to the desired probability, and its variance tends to zero, since two disjoint windows sample asymptotically independently and overlapping windows form a vanishing fraction of pairs. Averaging the squared errors over codewords and taking successively longer finite lists of tests gives a common permutation for each code along a subsequence.

Put $`L=1+\lceil\sqrt k\rceil`$. In a block of length $`L^2`$ numbered from zero, prescribe one letter at $`0,\ldots,L-1`$ and a distinguishable letter at $`L,2L,\ldots,(L-1)L`$. Fill the free positions in order with the permuted word and constant padding. There is room since $`(L-1)^2\ge k`$. Differences between the two marker sets, in both orders, cover every nonzero residue modulo $`L^2`$. Thus confusable sequences of these blocks must have identical phase, then identical codewords. Use independent uniform blocks and uniform phase. Only the diagonal joining is possible and the entropy rate is the log code size divided by $`L^2`$. The inserted positions have vanishing density, so the asserted local limit is unchanged. This construction also gives the independent limit for the original codes read cyclically. Applying it to maximizing lifted types, after passing to a full type subclass of polynomial loss, realizes the entire interval for stationary observations.

## Reading the bits

For $`x=\log r`$ and an integer $`N\ge2`$, let $`s(x)`$ be the number of affirmative answers at thresholds $`j/N`$, $`1\le j<N`$, divided by $`N`$. It is within $`1/N`$ of $`I(x)`$, since all thresholds below the interval give yes and all above give no.

On any segment $`[a,b]`$ with endpoints logarithms of positive rationals, use a partition into such points with mesh at most $`\delta`$. On each subinterval multiply its length by $`s`$ at the left endpoint and sum. The error in $`P(b)-P(a)`$ is at most

```math
\delta+(b-a)/N.
```

Indeed choose at each node an actual supporting slope within $`1/N`$ of the observed number. The secant lies between the two endpoint slopes. These slopes increase weakly and their total increase is at most one, so the two sums differ by at most $`\delta`$. Such partitions can be chosen effectively by subdividing before taking logarithms.

Writing $`d=|V(G)|`$, singleton codes and the total number of words give

```math
b\le P(b)\le\log(2^b+d-1).
```

The width tends effectively to zero. Take large integral $`b`$, integrate back to the desired argument, and use (1). This proves uniform recovery.

## Common information

Let $`Z`$ give simultaneous rational approximations to the capacities with any requested precision. Relative to $`Z`$ the possible tables form a nonempty effectively closed class of binary streams. Indeed an affirmative bit at $`(r,t)`$ requires some $`u\in[t,1]`$ satisfying

```math
P(y)\ge P(x)+u(y-x),\quad x=\log r,
```

for all $`y`$ that are logarithms of positive rationals. A negative bit uses $`[0,t]`$. By continuity these tests give all supporting slopes. A strict violation is effectively open in $`u`$ relative to $`Z`$. Emptiness of the permitted slope set is detectable when it occurs by enumerating finite open covers of the compact test interval. Thus an impossible bit can be detected and choices at distinct entries are independent.

For completeness let $`A`$ be a set not computable from $`Z`$. Starting with the class of tables, refine a nonempty effectively closed subclass relative to $`Z`$ once for each oracle program. If some input admits a divergent run on a member, keep the nonempty closed subclass with divergence there. If some input admits an incorrect answer, intersect with a cylinder witnessing it. Otherwise this program would compute $`A`$ correctly throughout the current class. This would compute $`A`$ from $`Z`$ alone, since for each input one could find the bit whose halting cylinders, together with the enumerated complement of the class, cover the whole binary space. A finite subcover suffices and finite cylinder covers are decidable. Thus a refinement defeating each program exists. Compactness of the nested classes yields a table failing to compute $`A`$. This is the cone avoidance argument of [Jockusch and Soare](https://doi.org/10.2140/pjm.1972.40.605). It proves the converse of Theorem 1.

## What survives on one fixed graph

**Theorem 2.** For a fixed $`H`$ put $`K(H)=\arg\max_q c(H,q)`$. Consider any of the following three classes of oracles giving arbitrarily accurate probability approximations.

* A vector in $`K(H)`$.
* A weak limit of stationary laws with $`D_H\to\log\Theta(H)`$.
* A weak limit of the stationary processes obtained by repeating a uniform codeword periodically with uniform origin, for codes of rates tending to $`\log\Theta(H)`$ and lengths tending to infinity.

In each class the sets of integers computable from every member are exactly the same. In fact the one-site marginal maps the latter two classes into the first, and the independent process gives a common computable section. The stationary claim follows from (2) and the construction above. For periodic code laws split by full type and discard the vanishing fraction away from $`K(H)`$, using the strict loss argument as before. Convexity of $`K(H)`$ puts each limiting mean there.

Take now $`H=G\sqcup\{*\}`$ with an isolated new letter. The maximizing vectors are exactly

```math
\left((1-t)p,t\right),\qquad p\in K(G),\qquad t=\frac1{1+\Theta(G)}.
```

Indeed at each fixed type, different position sets of the new letter distinguish automatically. Each position set contributes the same maximum base code size of the residual type. The binomial coefficient has normalized logarithm tending to binary entropy $`h_2(t)`$. The resulting type rate is $`h_2(t)+(1-t)c(G,p)`$, with the lower bound obtained by adjoining the required proportion of new letters to a witnessing sequence of base codes. At $`t=1`$ the rate is zero by the word count. Maximizing gives the formula.

Consequently if some $`p\in K(G)`$ is computable from $`\Theta(G)`$, the common information in any of the three classes for this **one** $`H`$ is precisely that of $`\Theta(G)`$. This applies to every vertex-transitive $`G`$ by averaging a maximizing vector over automorphisms. In that case the halting set is computable from every weak limit in either class exactly when it is computable from $`\Theta(G)`$. The proof uses limits and makes no assertion that such limits maximize $`D_H`$.

The untagged reconstruction in Theorem 1 uses a countable family of ordinary graphs. Its converse concerns simultaneous approximations. It does not imply that any single member of that family has noncomputable capacity.
