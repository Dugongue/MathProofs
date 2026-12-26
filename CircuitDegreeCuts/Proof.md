# A compact universal lattice for countable unions of closed comparisons

One compact space of binary languages in a random interval carries continuous lattice operations which compute actual joins and greatest lower bounds in three nonuniform degree orders. Its order on representatives is universal for quasi-orders with $F_\sigma$ graphs in the following stronger sense. All inequalities between finite meets and finite joins can be prescribed together, subject exactly to a topological condition and two elementary rules of inference. The closed pieces of a comparison relation need not themselves be transitive.

## 1. The result

Use degrees of arbitrary languages under nonuniform oracle circuits. On inputs of length $m$, count gates, inputs and wires against $(m+2)^k$ for a fixed positive integer $k$. Use constants, negation, binary AND and OR, and oracle gates querying the word on their ordered wires. Take unrestricted depth, or impose depth $k\lceil\log_2(m+2)\rceil$ and at most $k$ oracle gates per path. The third model allows unbounded AND, OR and majority with depth at most $k$. Each gate costs one in depth. These give polynomial size, bounded-round NC¹ and TC⁰. Degrees use mutual reduction. Joins are tagged unions.

Fix an arbitrary language $B$, draw $R$ by independent fair bits and let $R_S$ keep just the lengths in $S$, zero elsewhere. Consider the intervals
$$
[B\oplus R_S,B\oplus R_T],\qquad S\subseteq T,\qquad T\setminus S\text{ infinite}.
$$

Let $X$ be a nonempty compact zero-dimensional metrizable space. For each pair of finite nonempty subsets of $X$ prescribe a truth value $A\Rightarrow D$. Require the following.

* Intersecting sets give true assertions. Enlarging either side preserves truth.
* If $A\Rightarrow\{x\}$ and $C\cup\{x\}\Rightarrow D$, then $A\cup C\Rightarrow D$. If $A\Rightarrow C\cup\{x\}$ and $\{x\}\Rightarrow D$, then $A\Rightarrow C\cup D$. Here $C$ may be empty.
* On tuples of each fixed pair of positive arities, allowing repetitions and taking the underlying sets, truth is $F_\sigma$, a countable union of closed sets.

**Theorem 1.** Almost surely, in every indicated interval, there is a single compact family $\mathcal U$ of languages with continuous binary lattice operations. Its degree comparisons coincide in all three orders, and its operations realize the ambient binary joins and meets in each. For every $X$ and prescription above there is a continuous map $x\mapsto L_x\in\mathcal U$ such that
$$
A\Rightarrow D
\quad\Longleftrightarrow\quad
\bigwedge_{a\in A}[L_a]\ \le\ \bigvee_{d\in D}[L_d].
$$
Conversely all three requirements hold for every continuous map into this family. Finite operations here and below exclude the empty operation.

**Theorem 2.** Consequently every $F_\sigma$ quasi-order on a compact zero-dimensional metrizable space reduces continuously to this one family. If the space modulo mutual comparison is a lattice, assume that all its finite meet versus join comparisons pulled back to tuples are $F_\sigma$. Then the reduction can preserve all lattice operations in degree. In particular this applies when continuous operations on the given space realize the quotient operations and its order is $F_\sigma$. With Borel reductions the quasi-order assertion extends to every $K_\sigma$ quasi-order on a Polish space.

For context see [Louveau and Rosendal on complete quasi-orders](https://homepages.math.uic.edu/~rosendal/PapersWebsite/CompleteAnalytic.pdf) and [Rosendal on cofinal families](https://doi.org/10.2178/jsl/1129642127). The joint assertion about lattice inequalities is important. Encoding only the binary order would give no control on common lower bounds outside the image.

For Theorem 2 use the rule that some member of the left set precedes some member of the right set. Transitivity gives both inference rules. In the lattice case use instead all actual lattice inequalities. They force preservation of every operation by comparing its value in both directions with the input terms.

For the Polish assertion use the compact pieces covering the relation. Their projections cover the space by reflexivity. Take a disjoint union of countably many Cantor spaces mapping continuously onto the nonempty compact pieces of this cover of the space. The pullback relation is a countable union of compact sets by considering each pair of summands separately. Compactify the sum by one point, comparable only with itself. This gives a compact zero-dimensional metrizable presentation. For a Borel section use the first possible summand and within it the lexicographically least preimage, choosing each bit by membership in the compact image of a cylinder. The empty space is trivial.

## 2. A lattice of streams

Choose once and for all finite lattices $U_i$, $i\ge1$, containing every lattice of size at most $i$ as a sublattice. For instance use a product of representatives and put arbitrary constants in the other coordinates of an embedding. Include a two-element factor. A stream assigns to each $i$ an increasing (nonstrict) list
$$
u(i,0)\le\cdots\le u(i,i)\le u(i,i+1)=1_{U_i}.
$$
Extend the list constantly at top. Streams form a compact metrizable lattice under coordinatewise operations with the product topology of finite discrete factors. Use the preorder
$$
u\preceq v \quad\Longleftrightarrow\quad
\exists c\in\mathbb N\quad\forall i,t\quad u(i,t)\le v(i,t+c).
\tag{1}
$$
It is $F_\sigma$, and increasing the shift handles finitely many exceptional lists. Monotonicity shows that coordinatewise joins and meets descend to joins and meets modulo mutual comparison.

We first represent all prescriptions in this one lattice, then realize the entire lattice in each random interval.

### Finite comparisons

On a finite set of symbols $V$ a prescription satisfying the first two requirements always has a finite lattice realization. Use a relation between two copies of the nonempty subsets, rows on the left and columns on the right, with entries the given assertions. Order intersections of column extents by inclusion, allowing the whole row set. Here the extent of a column is its set of true rows. This lattice uses intersection for meet and closure of union for join.

Represent each symbol by the extent of its singleton column. The join for $D$ is the extent of column $D$. Indeed that extent contains the union. Any column $J$ containing the union has $\{d\}\Rightarrow J$ for every $d\in D$. Successively replacing the members of $D$ on the right by $J$ using the second inference rule gives the desired inclusion of extents. In such substitutions one may keep an already occurring symbol by enlargement. The meet for $A$ lies in this extent exactly when $A\Rightarrow D$. For necessity use row $A$ itself. For sufficiency any row implying each singleton in $A$ implies $D$ by the first inference rule. This proves the realization, with at most $2^{2^{|V|}}$ elements.

### Paying for inferences by a shift

Choose refining finite clopen partitions $\mathcal P_n$ of $X$ with mesh tending to zero. For each arity pair choose increasing closed sets $K_c$ exhausting the true tuples, indexed by positive integers $c$. Take $K_c$ empty if either arity exceeds $c$.

At stage $n$ use symbols $(P,t)$ for $P\in\mathcal P_n$, $0\le t\le n$. Supply the following starting assertions.

* Each symbol at time $t$ implies the same cell at $t+1$ if available.
* For each tuple in $K_c$, and $0\le t\le n-c$, its left cells at time $t$ imply its right cells at time $t+c$.

Close under the first two requirements of Section 1. There are finitely many distinct assertions. Each initial assertion goes strictly forward, with all inputs at one time and all outputs at another. The key issue is to show that closing under inference does not introduce an unbounded computation within a bounded time interval.

**Bounded proof lemma.** Call a derivation tight if it starts from the supplied assertions and uses just the two substitutions in Section 1, removing the substituted symbol entirely on the side where it is replaced. Every true assertion in the closure contains a tight conclusion on subsets of its two sides, or has a common symbol. Every tight proof whose final inputs and outputs lie in a time interval of length $k$ has a number of starting occurrences bounded in terms of $k$ alone.

To see the first claim, close the tight conclusions and identities under enlargement. In an input substitution, if the retained part of the main assertion omits the symbol being replaced, keep it. If the auxiliary assertion ending in that singleton is an identity enlarged, the main assertion already suffices. If the main assertion retained just the identity at that symbol, the auxiliary one suffices. Otherwise perform the tight substitution and enlarge as needed. Output substitution is dual.

Every input in a tight conclusion is strictly earlier than every output, by induction. All times in its proof lie between the earliest input and latest output. For instance, replacing one input by earlier inputs pushes the left boundary weakly earlier and leaves the outputs unchanged.

Start the size induction at $k=1$, where no substitution is possible. In a proof within $[l,l+k]$ follow the main premise backwards to a starting assertion. Read this sequence forwards. Each step replaces one input by inputs of an auxiliary proof ending at that input, or dually for an output. The auxiliary proof has span at most $k-1$, because a replaced input strictly precedes the final time bound, and a replaced output strictly follows the initial bound. By induction its number of leaves and the sizes of both sides are bounded in terms of $k$ alone. Indeed each leaf has at most $k$ symbols per side and no new symbols are introduced.

Let $M$ bound those side sizes and put $b=M+1$. Give each input at time $t$ weight $b^{t-l}$ and each output weight $b^{l+k-t}$. Along the sequence of main assertions each substitution decreases total weight by at least one, even when some symbols coalesce. The initial weight is at most $2k b^k$. This bounds the number of steps, and with the bound on all auxiliary proofs proves the lemma.

### Passage to the compact space

Realize each finite stage in a finite lattice by the preceding construction. We may place it inside $U_i$ for all sufficiently large $i$. Choose stage $n=n(i)$ tending to infinity sufficiently slowly, with $n(i)\le i$. Fill any initial unused lists constantly at top. Map $x\in X$ to the stream using its cell at times $0,\ldots,n(i)$, and top thereafter. The map is continuous and the lists are increasing.

Each true assertion holds with some fixed shift $c$ by the starting rules and the top tail. Conversely suppose a tuple comparison holds in (1) with shift $k$, which we may take positive. At arbitrarily large stages it holds with inputs at zero and outputs at $k$. There is no common symbol across these times. By the lemma there is a tight proof inside these bounds using just subsets of the two sides.

Pass to a subsequence with the same finite proof shape, time indices, identifications of cells among its finitely many occurrences, and choices of endpoint indices. For every leaf from some $K_c$, retain the original tuple positions including repetitions. There are only finitely many choices of the arities since $c\le k$. Choose a witnessing tuple at each such leaf. Choose a point in the cell for every other cell occurrence. By compactness pass to simultaneous limits. Identified cells give equal limiting points because mesh tends to zero. The leaves from $K_c$ are true in the limit by closedness, and a time-increase leaf becomes an identity. All substitutions are valid on the limit points, even if more points coincide, by enlargement and the two inference rules. This proves the requested assertion in $X$.

## 3. Putting the streams inside one interval

Represent $U_i$ faithfully on a finite alphabet of size $m_i$ a power of two by partitions ordered finer higher, with constant bottom and discrete top. We use [Pudlák and Tůma](https://dml.cz/handle/10338.dmlcz/105785) and the power-of-two refinement in Section 1 of *One random language and all its intervals of length restrictions*. To recall the refinement, restrict to each bottom class, collapse top classes and take the product. This gives a faithful endpoint representation. Take a large power and remove one word containing each symbol at least three times. Connectivity for two nondiscrete relations survives deletion by changing distinct coordinates at that word, one for each relation, and using the simultaneous change as a detour. Equality needs no detour. Intersections and comparison witnesses away from the deletion persist. Gluing copies of these two consecutive sizes at a common point preserves the operations and gives all sufficiently large sizes since the increments are consecutive.

Choose strictly increasing raw lengths $n_i\in T\setminus S$ with
$$
n_i\ge\max(16,|U_i|,m_i,2^{4(i+1)}).
$$
At raw length $n_i$ use the first $2^{\lfloor n_i/2\rfloor}$ consecutive words of $\log_2 m_i$ bits from $R$ in lexicographic order, one word per address. They are independent uniform letters. Fix class labels by least elements.

Include $B\oplus R_S$ in every representative by a separate tag. In its other branch a stream at list $i$, time $0\le t\le i+1$, reports the label of each addressed letter for the partition $u(i,t)$. Use distinct payload lengths
$$
M(i,t)=2n_i^{\,2^t}+1
$$
where, if necessary, choose the next $n_i$ beyond all earlier payload lengths. At this length use one flag bit, an address of $\lfloor n_i/2\rfloor$ bits, a field of $n_i$ bits, and zero padding. One flag asks if the field encodes the correct label, the other if it encodes the current lattice element, using fixed injective codes. Reject invalid formats. This extra flag records the stream injectively and costs only nonuniform advice. Code bits vary continuously in the stream. Compactness gives a homeomorphism onto the image. Every language reduces to $B\oplus R_T$ by parallel word extraction and finite lookup, including the base. Address arithmetic uses ordinary [TC⁰](https://doi.org/10.1016/S0022-0000(02)00025-9) and thus NC¹ as well.

A comparison with shift $c$ gives a reduction using the label at time $\min(t+c,i+1)$, available at length polynomial in $M(i,t)$ with exponent depending only on $c$. The recoding table has polynomial size. Coordinatewise joins represent actual joins since the join partition is the intersection of equivalences. All these reductions have bounded query rounds.

### Reflection of order

Fix a circuit budget $k$ and choose a constant $c$ so large that at length $M(i,t)+1$ a circuit cannot query time $t+c+1$ in that list whenever it exists, for all sufficiently large $i$. If (1) fails, there are infinitely many lists with some $t$ for which
$$
u(i,t)\not\le v(i,t+c).
$$
In particular $t+c<i+1$. Two letters with the same latter label have different former labels. Fix the masks and accessible observations, condition on all other raw lengths and hide the distinction between those two letters at every address in this list. All accessible oracle answers are unchanged, including earlier times by monotonicity. Thus the chance of computing the whole required table is at most
$$
(1-1/m_i)^{2^{\lfloor n_i/2\rfloor}}.
$$
This follows by averaging the cost of guessing a fair bit at each occurrence of the pair.

The union bound is uniform. For $n=n_i$ the logarithm of every tested input length is $O(n^{1/4}\log n)$, and polynomial powers of such lengths are $2^{o(n)}$. At any fixed budget all circuit descriptions, mask prefixes, lists of visible lengths and accessible partition tables together have at most $2^{o(n)}$ bits. For example for each accessible payload length one can store the raw length, number of letters, its partition table and current element code. Their sizes are polynomial in the accessible length bound. All mask bits are fixed before conditioning. The union over descriptions is therefore summable in $n$, giving simultaneous reflection almost surely. This is why we delay the first use of a long list.

## 4. The ambient meet

Consider two streams and their coordinatewise meet. We must deal with a common language computed separately from each stream, possibly making adaptive queries at many times. We detail the agreement argument since sparse padding gives a different information budget at every length.

At input length $l$ fix both circuits with size bound $s=(l+2)^k$, all accessible descriptions, and the masks through the accessible lengths. In each accessible list keep the latest time with tagged length at most $s$. Its labels determine all accessible labels in that list on the same side. Condition on the common base data and all coordinatewise meet labels at these latest times. The remaining letters are independent, each uniform on a connected component of the graph joining two letters for equality of at least one of the two latest labels.

We recall a special case of the entropy argument of *When do noisy observations have a greatest common circuit degree?* For uniform probability $\mu$ on such a component of size $m\le s$, a law $\nu$ there, and $g=\sqrt{\nu/\mu}$, let $D$ denote relative entropy to $\mu$ and $D_j$ the corresponding quantities on the two projected sides. Then
$$
D-D_j\ge\mathbb E_\mu\operatorname{Var}(g\mid\text{side }j),\qquad
D\le 2(2+\log m)\operatorname{Var}_\mu g.
$$
For the first apply $z\log(z/a)-z+a\ge(\sqrt z-\sqrt a)^2$ to $z=g^2$ with fibre mean $a$, ignoring zero fibres. For the second expand $x^2\log x^2-x^2+1$ at one with $0\le x\le\sqrt m$ and use $\mathbb E_\mu g^2=1$. On each edge the squared difference is at most $2m$ times the sum of the two expected conditional variances by comparing with a common fibre mean. Use paths of length at most $m$ and Cauchy–Schwarz to bound the variance by $2m^3$ times this sum. Thus
$$
D_1+D_2\le (2-\delta)D,\qquad \delta^{-1}=8s^3(2+s).
$$
This holds on the product by the chain rule conditioning on full past and convexity on forgetting all but each side's past.

For a prescribed output table common to both sides, let $a,b$ be the conditional marginal probabilities of that table. Its joint probability is at most $(ab)^{1/(2-\delta)}$, by applying the product inequality to the reference law conditioned on that event. The entropy of conditioning on an event of probability $p$ is $\log(1/p)$ relative to the reference law, and each marginal entropy is at least the corresponding log reciprocal marginal probability. Summing over tables with $a<2^{-T}$ gives at most $2^{-T\delta/4}$ by factoring out the excess exponent on $a$ and applying Cauchy–Schwarz.

The descriptions through $s$ have length bounded by a polynomial $q(l)$ as in Section 3. Take $T=4(q(l)+2l+4)/\delta$. A union bound and summability show that almost surely all sufficiently late actual agreements have first-side conditional mass at least $2^{-T}$. Intersect over budgets. The estimates applied to fixed mask prefixes before the union, so the conclusion permits arbitrary later choices of masks and streams.

Suppose the first circuit outputs the desired table with at least that mass. If some input has success below $2/3$, reveal actual letters on every fresh list-address query made on that input in evaluation order. The transcript determines its answer since base replies are fixed. Some successful transcript increases the conditional probability of the whole table by a factor at least $3/2$, by averaging. Pin those at most $s$ letters. Remaining letters retain their conditional product law. Repeat at most $T/\log_2(3/2)$ times. Now every input succeeds with probability at least $2/3$.

To simulate the pinned circuit through the meet oracle, read the corresponding latest meet label for each fresh address. Sample uniformly in its class, consistently across times and repeated queries, using the advice on pinned addresses. More precisely take a prime between $2^{10s}$ and $2^{10s+1}$ and evaluate a uniform polynomial of degree below $s$ modulo it at distinct codes below $2^{3s}$ for list-address pairs. By interpolation residues at up to $s$ adaptively exposed distinct addresses are fresh uniform residues at first exposure. Scale to a class rank by multiplication and division with rounding down. The total error per input is at most $s^2/2^{10s}$. For large $l$ success exceeds $3/5$, so exponential tails and a union bound over inputs allow $O(l+1)$ fixed trials with exact majority.

The arithmetic, including parallel powers and sums modulo the prime, uses polynomial-size TC⁰ and thus NC¹. Per oracle substitution lookup and recoding take one layer of parallel queries, or forward a base query. Boundedly many such substitutions occur on each path in the depth-restricted models. The fixed trials and pins are polynomial advice. Hardwire finitely many exceptions. This reduces every common language to the coordinatewise meet. The reverse comparisons follow from (1).

This realizes the entire lattice of streams. The converse requirements in Theorem 1 follow from lattice order and the $F_\sigma$ description (1) pulled back through continuous operations. Equivalently, for any fixed budget, reduction of languages is closed since at each length only finitely many circuits and finitely many oracle bits occur. This completes the proof. $\square$
