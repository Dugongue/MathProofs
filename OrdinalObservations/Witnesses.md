# When bounding witness ranks preserves the probability

Use the atomless compact tape space of [Basis](Basis.md), with probability $\mu$. Consider a lightface $\Sigma^1_2$ event given in the form

$$
A=\{x\mid \exists w\ T(x,w)\text{ is well founded}\}.
$$

Write $R$ for the relation inside this projection. Tree membership is clopen in $x,w$ for each node, by the bounded-prefix representation. Use Baire space for witnesses. For a countable ordinal $\alpha$ let $A_\alpha$ require also a labeling of the tree by elements of a well-order of length $\alpha$ decreasing along edges. For fixed presentation this is analytic relative to the order. The sets increase and exhaust $A$.

**Theorem.** The following are equivalent for this particular presentation of the event.

1. Projections of compact subsets of $R$ have measures arbitrarily near the outer measure of $A$.
2. For some countable $\alpha$, the outer measure of $A\setminus A_\alpha$ is zero.
3. There is a measurable subset of $A$ of measure equal to its outer measure on which a witness $w$ can be chosen measurably.

In these cases $A$ is measurable in the completion and its strict lower probability cut is $\Sigma^1_2$. Conversely every number in the unit interval with such a lower cut occurs with these properties, even as a relatively open cut of the power. For $\Delta^1_2$ events satisfying the conditions on both sides, the precise spectrum is the numbers with $\Delta^1_2$ rational cuts.

## Compact approximation

First consider any analytic projection of a closed relation with an auxiliary real parameter allowed. Its outer measure can be approached by projections of compact pieces of that relation. Fix a smaller rational $r$. Successively impose a finite upper bound on each witness digit while keeping outer projection measure greater than $r$. At each step the possible bounds exhaust the previous projection increasingly. For increasing sets $E_i$, outer measure is continuous from below here. Take Borel supersets of exact outer measure and replace the $i$th by the intersection of all supersets from $i$ onward. They now increase, contain the corresponding sets and retain their masses.

For precision, taking the infinite bounds requires closedness. Project the finite tree constraints at depth $n$ with the first $n$ bounds. The resulting compact sets are decreasing, each of mass at least $r$. A point in their intersection has a full witness by finite branching. The witnesses satisfying all bounds form, together with their inputs, a closed subset of a compact product. This proves the claim and completed measurability. The same proof shows that strict excess of an analytic projection's mass over a rational is analytic relative to the parameters. Guess the bounds and a strictly larger rational lower bound for every finite depth. Finite cylinder masses are arithmetic.

## Equivalence

On a compact subset of $R$, the union of the associated trees is well founded. Otherwise the successive prefixes of a branch would define nested nonempty closed subsets of that compact set, giving one member with the whole branch. The union tree is countable, hence a single countable order labels it, by the node-order construction of [Ordinals](Ordinals.md). Under condition 1 take a sequence approaching the outer mass and a common countable bound for the resulting orders. Their projected union is measurable and has full outer mass, so the remainder is outer null. This gives condition 2.

Under condition 2 apply compact approximation to the analytic projection with the decreasing labels included as additional witnesses. Forgetting the labels preserves compactness and gives condition 1. For condition 3, use a sequence of compact pieces approaching the outer mass. On each projection choose the lexicographically least witness in the compact section. Feasibility of each finite prefix is closed on the projection by compactness, so this choice is measurable. Use the first piece covering each point.

Conversely suppose condition 3 holds. Restrict the domain to a compact subset with arbitrarily small loss. For each coordinate $j$ of the selected witness, retain finitely many of its possible values and inside their disjoint measurable preimages take compact subsets, with total loss at most $\epsilon 2^{-j-1}$ for this coordinate. Intersect the retained finite unions over $j$. On this compact set every coordinate is continuous because its finitely many pieces are relatively clopen. The selected graph is compact, proving condition 1.

## Exact cuts

Under these conditions $\mu(A)>q$ holds exactly when some code for a well-order $L$ gives $\mu(A_{|L|})>q$. Well-order validity is coanalytic. The second test is analytic relative to $L$ by compact approximation. Together with the existential order this is $\Sigma^1_2$.

Conversely let the strict lower cut of $p$ be $\Sigma^1_2$. Use the event $F(u)<p$, witnessed by a rational $q$ with $F(u)<q<p$ and a witness for $q<p$. Choose one such witness for each true rational comparison. The open regions $F(u)<q$ are exhausted by compact pieces and a constant witness works throughout each one. Use the presentation with rational tag, the strict inequality certified at finite precision, and the tree checking the remaining coanalytic condition. Refining the pieces by the finite certificate if necessary gives condition 1. For two-sided cuts one can use the strict tests $F(u)<p$ and $F(u)>p$ on opposite sides. To include the equality points in the complement use

$$
F(u)\ge p\iff\forall q\in\mathbb Q\quad q>F(u)\ \Longrightarrow\ q>p .
$$

Supply certificates for the true rational comparisons together, with the arithmetic comparisons in the input checked directly. Equivalently supply the complete two-sided rational table of $p$ with witnesses for every answer, as in [Ordinals](Ordinals.md). A fixed correct table works on the closed complement, giving compact approximation there.

## Exact pointwise tests versus almost-everywhere descriptions

Without any selection hypothesis, if the predicate agrees **at every point** with $F(u)<p$, the lower cut already has its complexity. For $0\le q<1$ one has $q<p$ exactly when a member of the fixed finite-jump dense sequence of $K$ satisfies both the predicate and $F(u)>q$. Use continuity and $F(K)=[0,1]$. Similarly $p<q$ is witnessed by a member outside the predicate with $F(u)<q$. Handle bounds outside the unit interval separately. This proof need not survive even countably many exceptional points.

For a merely measurable $\Sigma^1_2$ event the strict lower cut is always $\Pi^1_3$. Indeed $\mu(A)<q$ is equivalent to the existence of a compact subset of the complement of mass greater than $1-q$. Disjointness from $A$ is $\Pi^1_2$, giving a $\Sigma^1_3$ test. Take the union over rationals $r>q$ of the negations of $\mu(A)<r$ for strict lower comparisons. Countable number quantification stays in the indicated projective class by collecting countably many real witnesses. Both cuts are $\Delta^1_3$ for measurable $\Delta^1_2$ events.

One sufficient hypothesis for the sharper bounds on **all** measurable presentations is that no positive measurable subset of this space is covered by $\omega_1$ null sets. Indeed the increasing masses of $A_\alpha$ reach their supremum by a countable stage, by taking countably many stages approaching it. The remaining part of $A$ is covered by $\omega_1$ null differences. Under the hypothesis this gives condition 2. The [opposite conditional result](Countable.md) explains why the distinction matters.
