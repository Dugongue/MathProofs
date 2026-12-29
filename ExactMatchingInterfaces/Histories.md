# Replacing conditioned lists by polynomial support

This note treats additive quota tests and random lists used in [Yu Cong, *A deterministic quasipolynomial algorithm for bipartite Exact Matching*, Sections 3, 6, 10 and 13](https://hexagonmath.org/pdf/2612.10078v1). The statements below are deterministic. Probability distributions are finite rational weights. The point is to construct a short list of actual outcomes, including their correlations on small sets of positions, without first enumerating the original outcomes. A further compression of the entire adaptive search would require a different argument.

## 1. A constructive lemma

Consider a layered directed acyclic multigraph with nonnegative rational arc weights, one source, designated terminal vertices and at most $k$ nonempty steps on any path. The weight of a path is the product of its arc weights. Each arc at layer $i$ writes a symbol from an alphabet of size at most $a$. Termination can be padded by a dummy letter. Fix an integer $h\ge1$ and let
$$
                    D=\sum_{j=0}^h\binom{k}{j} a^j .
$$

**Theorem.** At every node one can construct at most $D$ actual positive-weight source paths with nonnegative rational replacement weights preserving the following sums from the full incoming path law.

* Its total mass.
* Its mass for each assignment of letters on each set of at most $h$ positions.

For fixed $h$ the bit complexity is polynomial in the explicit graph, the alphabet, the path length and the input bit length. The replacement paths are a subset of the original support. After normalization at a positive-mass terminal, all marginal laws of order at most $h$ there are exact.

**Proof.** For each partial path use the vector of the indicated zero-one tests, with constant entry one and not-yet-defined coordinates zero. Appending a fixed letter acts linearly on these vectors. Each new test either copies an old test, is zero, or strips its last requirement after checking that letter. Thus one can extend the already shortened lists over each incoming edge with the appropriate weight multiplier and add at the node.

At the node replace the resulting nonnegative combination by a basic feasible one with the same vector sum. The constant entry bounds the feasible region. Equivalently, while the current columns are dependent take a nonzero dependence and move in one direction until a coefficient reaches zero. There is no projection to unattainable paths. At most $D$ independent columns remain.

For the bit bound, the product $B$ of all input denominators clears every path weight because no arc repeats. Each true test sum has denominator dividing $B$, and its absolute size is bounded by the number of paths times the largest product of $k$ factors chosen from the maximum input weight and one. The logarithm of this bound is polynomial. Cramer's rule on an independent minor bounds output bit sizes by the true sum sizes plus $O(D\log(D+1))$ since all columns are binary. One may use polynomial-time rational linear programming and select a basic solution, for example by successive coordinate minimizations on its optimal faces. This resets the bit bound at every node. Back pointers recover all representative paths. Zero mass is represented by the empty list. This proves the theorem.

## 2. Applications to quota histories

Let $G$ be an explicitly enumerable finite abelian group of order $q$. For $k$ independent draws from rational lists of size at most $a$, each outcome carrying a gain in $G$, take states $(i,g)$ after $i$ draws and add the gain on each transition. There are $O(kq)$ states and $O(kqa)$ edges. Conditional on **each** total of positive mass the theorem supplies at most $D$ realizations with exact small marginals. Use distinct symbols for distinct objects even when their gains agree.

In particular:

* The test of whether any $j\le5$ conditioned positions exceed a specified pointwise multiple of their unconditioned product is polynomial in $q,k,a$ and the probability encodings. One may use the list directly or ordinary convolution with the specified positions fixed.
* For Lemma 7 of the cited preprint, take $h=5$. After a good total has been fixed, the shortened list satisfies the same domination hypotheses on the input to Lemma 19. Use a product of the short laws for a constant number of independently conditioned lists. Preserving the current total and these hypotheses suffices for a fresh invocation of that lemma. This does not assert that the original law on tuples of arbitrary length was preserved.
* For the permanent choices of Section 10.4, suppose each draw designates a region or is empty, and the conditional expectation of the number of repeated nonempty region pairs is less than one. Taking $h=2$ preserves this expectation exactly. Scanning the shortened list must find a realization with no collision and the prescribed total. This holds for example if every two-position law is bounded by $C$ times the product of two copies of a reference law with each nonempty region of mass at most $1/K$ and $C\binom{k}{2}<K$. Independent treatment of several bands is valid when their regions are disjoint.
* More generally, take any fixed-arity family of local failure tests, or a sum of nonnegative penalties of fixed arity. A conditional expectation of the number of violations below one yields a deterministic satisfying path. There is no independence requirement between violations.

For sums of tests, if $\Omega$ is an explicitly listed subset of the dual group and $[L]\Omega$ denotes sums of at most $L$ signed terms with repetitions, start at zero and repeatedly add $\Omega\cup(-\Omega)\cup\{0\}$, merging equal elements. This costs $O(Lq(1+|\Omega|))$ group operations and stores a derivation for each new element. It suffices for enumerating **values** as in the test sets in Sections 10–13. If a later calculation depended on all ordered decompositions of a value it would require more states. Neither a power $q^{O(L)}$ nor the support size of an uncompressed product law is necessary for these particular tasks.


## 3. Pricing a delayed failure

Here is a different way of compressing the information about a record that must survive many later changes. We give the exact interface needed from the angular argument. This distinguishes the unconditional combinatorial assertion from its application to a preprint.

Let positions form a set of size $n$, with allowed directed arcs and nonnegative rational arc lengths $z$. A linkage consists of disjoint simple directed paths and cycles. A segment follows one component in its directed order, possibly wrapping on a cycle. One may take a simple segment between specified sets by truncating repetitions. Count both extremities as used. Let $\mu_C$ be rational nonnegative weights on an explicit list of position sets $C$, with $\sum_C\mu_C\le t$. Use positive rational parameters $D,\beta,\delta,R,F$. Assume $2\beta D<\delta$.

Suppose a class of bad linkages satisfies these two implications. For each bad linkage $O$ there are ordered pairs called separated for that linkage.

1. The sum of $\mu_C\mu_E$ over separated ordered pairs for which $O$ has a segment from $C$ to $E$ of length at most $D$ is at least $F$.
2. For each such pair there is a function $f$ with $f|_C=0$, $f|_E\ge\delta$ and nonnegative prices $b_v$ of sum at most $R$ such that every **simple** allowed path from $C$ to $E$ has
$$
          f(\mathrm{end})-f(\mathrm{start})
              \le \beta z(\mathrm{path})+\sum_{v\in\mathrm{path}} b_v.
$$
The prices may depend on the bad linkage and the pair.

**Theorem.** Fix $\tau>0$ with $2\beta D+\tau R<\delta$. One can compute a single vector $p\ge0$ before seeing any linkage, such that
$$
       \sum_v p_v\le t^2/(F\tau),\qquad
       \sum_{v\in O} p_v\ge1\quad\text{on every bad linkage}.
$$
The computation is polynomial in the explicit input and bit lengths. It requires no oracle for the separated pairs or the bad linkages.

**Proof.** For every ordered pair take the family of walks on at most $n$ vertices counting occurrences, from $C$ to $E$, with integer length at most $n$ for arc lengths $\lfloor n z_e/D\rfloor$. It contains every simple path of length at most $D$ and all its walks have actual length at most $2D$. Solve the fractional packing problem on this family with unit capacity per vertex counting multiplicity. It is a polynomial linear program. Use a unit of flow for a unit of walk weight in the acyclic expansion by step and accumulated integer length. Sum all copies of a vertex in its load, including starting and terminal occurrences. Zero-step walks are allowed. Integral length above the budget simply excludes an arc.

If the optimum is at least $1/\tau$, normalize the packing to mass one. Removing cycles gives simple paths, still of length at most $2D$, with usage probability at most $\tau$ at any position. Taking expectations in condition 2 would give $\delta\le2\beta D+\tau R$. Thus this case cannot occur for any contributing pair. In every other case take nonnegative dual prices $p^{CE}$ of sum at most $1/\tau$ hitting every walk with total price at least one. The dual has a polynomial description as well, by shortest path potential inequalities on the same acyclic expansion, charging each vertex arrival including the initial vertex. Take zero prices for an empty family. Set
$$
                   p= F^{-1}\sum_{\text{second case}}\mu_C\mu_E p^{CE}.
$$
Every contributing pair is hit on a segment of $O$, so condition 1 proves the assertion. Polynomial bit size follows from rational linear programming and summing a polynomial number of rational numbers. No discretization error in the price of a hit is allowed or needed.

**Application conditional on the angular estimates.** Use the setup and notation of Cong, Lemma 21, with an explicit fractional packing. The two inputs needed from its proof are the following.

* For a failed linkage with the length and open-path caps, the ordered-mark argument before averaging over linkages bounds $\alpha t/(2h)$ by $2Ht/H^{18}$ plus twice the mass of separated pairs with a short segment. Indeed, the cross terms of marks at distinct nodes at the same depth require the separated intervals and a segment in the fixed linkage. For a fixed ordered pair of original circuits the total expected product is bounded by $\mu_C\mu_E$ there, using the two independent mark counts on disjoint intervals. With the cited parameter sizes it suffices to use $F=\alpha t/(8h)$. Use the vertex sets of the original circuits and keep their indices, even when sets repeat.
* For such a pair the truncated directed distance used in the rare-connections argument is zero at the initial set and at least $\delta=H^{-40}$ on the final set. Conditions at omitted endpoints can be paid for by marking the endpoints. In detail, the increase along an ordinary arc $u\to v$ is bounded by $\beta z_{uv}+b_v+(f(v)-f(j(v)))_+$ in that proof. The sums of the last two vertex charges are at most $2(1+M)t/H^{150}+2k(O)$. Charging two more per open endpoint covers both incident arcs on a simple path. Thus take $R=2(1+M)t/H^{150}+6t/H^{90}$, $D=H^{20}$ and $\beta=H^{-150}$.

Consequently, **assuming those two estimates**, take $\tau=(Ht)^{-930}$. The price bound is $8ht(Ht)^{930}/\alpha$. One can construct the weights $\mu$ from the greedy dissociated list in that proof in polynomial time in the order of the test group, by maintaining its set of signed sums. This particular bound uses the packing at creation, independently of the number of future choices. This argument does not constitute an independent proof of the ordered-partition or angular lemmas.

For a matching record as in Section 10.3, let $O$ consist of the changed rows relative to the record matching, with forced stubs at crossings. Add to the position price the normalized length and open-path charges
$$
                   z(O)/(Mt) + H^{90} k(O)/t .
$$
These pay one on each respective cap violation. If the original conditional row change bound is $(Ht)^{-1000}$, the expected position price alone is at most $8ht(Ht)^{-70}/\alpha$. The other two terms require the corresponding movement and boundary estimates. These are separate conditions. If a record is stopped and restored, take all three charges zero.

Thus for this recovery test it suffices to bound a scalar expectation under the final law. In particular, each final changed-row indicator can be overestimated by the sum of its changes since creation. For successive matchings $Q$ on a row set $L$, changes to the column set are bounded by the sum of successive symmetric differences of $Q(L)$. The final weighted difference of row assignments is bounded by the sum of successive weighted differences by the triangle inequality. These give nonnegative incremental charges. Their coefficients, including $p$, are determined at creation. If for each still active history the next transition pays at most a specified budget in expectation, these bounds sum by linearity. A bound only for an average over many histories needs to be re-established if those histories are reweighted.

## 4. How much history needs to survive?

Here is a precise bounded-depth compression principle. At a particular time suppose there is an explicit finite weighted list of complete histories, with a nested partition into groups including the root, of depth at most $b$ counting the root. A group represents conditioning on a specified earlier prefix. Each group has at most $m$ real observables with rational values given on its descendant histories.

**Lemma.** One can reweight a sublist of at most $(1+bm)^b$ histories so that each retained group of positive mass has exactly its old conditional means. Root mass is preserved. Whole nonroot groups may disappear.

At the root consider the child groups as points carrying the conditional averages of the root observables. By the basic-solution argument of Section 1 at most $1+m$ suffice. Redistribute the root mass accordingly, keeping the conditional law inside each retained child. Within each retained child repeat with both its own and all inherited observables. At the last partition level the children are individual histories. A missing level may be filled by a trivial partition. Each retained group keeps its conditional means because all further operations in its retained children preserve those means there. The product bound follows. For a single compression the bit bound is polynomial in the explicit initial list and labels. The conditional vectors at each node can be taken from the original law, and final probabilities are products of at most $b$ rational basic weights.

For many consecutive compressions one should bound precision anew. For example, when only conditional upper bounds on nonnegative successful statistics are required, after each compression round the mass of each retained success down to a dyadic mesh of width $\xi$. Assign the removed mass to a stopped copy with the same prefix and zero successful statistics. To avoid carrying a separate denominator on every copy in the next step, one can instead round **conditional child probabilities** down at every retained node and put the remaining probability at a stopped child of that node. All choices remain dyadic with path exponent at most $b\log_2(1/\xi)$ for inverse-power-of-two mesh. Inside each still retained group, probability of any successful original descendant only decreases conditionally. Total lost success at the root is at most $b(1+bm)\xi$ per application by summing the conditional errors at each level. For earlier charges that must remain payable after stopping, keep the charge already paid on the shared prefix and an upper bound for any discarded past amounts, or separately budget the rounding error using a uniform absolute bound on the observables. This last error at a retained group is at most twice that bound times $b(1+bm)\xi$. Thus polynomial bit bounds persist for polynomially many stages with polynomial-bit observable bounds, adequate additive slack and transition probabilities of controlled bit size.

For a fixed number of active conditioning levels and polynomially many tests this is polynomial support. In the schedule of Section 11 of the cited preprint the direct and local list references are at most a constant number of stages old at use. Other requirements, including previously created records, need their own accounting. The scalar price lemma can replace one delayed event by a charge, but evaluating a future conditional exposure bound after each compression is a distinct requirement. We have not proved that the whole schedule satisfies the bounded-depth hypothesis. In general retaining all histories can be necessary. If after every still surviving prefix of a binary process each next bit is required to be exactly fair conditional on that prefix, induction forces all $2^b$ length-$b$ strings to survive.
