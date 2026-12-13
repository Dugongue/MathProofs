# Every countably infinite ordinal as a geodesic rank on one smooth quartic

Consider the tree of all finite geodesic segments of lines on a projective variety starting from a point $a$. Its root is the length-zero segment $(a)$. An extension appends one vertex, and a segment $(v_0,\ldots,v_n)$ is geodesic if the distance in lines between $v_i,v_j$ is $j-i$ whenever $i<j$. If there is no infinite ray, give each terminal segment rank zero and any other segment the supremum of the successor ordinals of the ranks of its immediate extensions. The **geodesic rank** at $a$ is the rank of the root.

**Theorem.** There is one smooth Fano quartic $X/\mathbb Q$ containing a plane conic $B$ with the following properties.

1. Every countable nonzero limit ordinal is the real geodesic rank at some point of $B(\mathbb R)$.
2. Every countably infinite ordinal is the real geodesic rank at some point of $X(\mathbb R)$.
3. For computable ordinals in these statements the points may be taken rational, with the specified rank simultaneously over $\mathbb Q$ and $\mathbb R$.

Although real geodesic segments of each fixed length are a semialgebraic family, their extension ranks on a single conic are unbounded below the first uncountable ordinal.

## The modification

Use the construction of *One smooth quartic with analytically complete geodesic rays over both the reals and the rationals*. We specify the changes to its finite control. We recall the relevant properties of that construction.

* A bounded register machine with closed piecewise polynomial transitions, including stacks encoded by base expansions, is made into an undirected graph. Every state has at most one incoming edge after self-loops are ignored. Ordinary steps record a symbol in a history stack and are injective for each symbol, even for extraneous register values.
* An initial state varies in one coordinate $u$ on the interval $[0,1]$. Its stereographic images lie on the marked conic. An input in a Cantor subset of $[1/2,1]$ can specify an arbitrary tree on the naturals via membership bits. An input $2^{-e-2}$ specifies a primitive recursive tree by index. Membership of a finite string is decided by a terminating computation on each such input.
* At a choice state choose $r\in[0,1]$. Starting with $t=r$, double $t$ while $t\le1/2$, retaining $r$ and enforcing $r\le t$. Only $t=1$ allows the next phase, in which doubling from $r$ is repeated and counted. The value $r=0$ only gives a stationary loop in validation. Other unsuccessful choices halt after finitely many steps. The successful choices are exactly $r=2^{-j}$ for $j\in\mathbb N$, and counting returns $j$. Validation records no history, so the stationary loop cannot create a ray. The inequality $r\le t$ excludes spurious predecessors of entry states.
* The quartic replaces each transition by private four-edge paths, one per witness, and allows extra leaf edges at state vertices. Distinct lines meet only at their endpoints. A self-loop becomes a four-edge circuit. Rational transitions have rational paths by the four-square encoding. These properties hold over both fields, with states and witnesses of the respective field.

Make the initial state a choice state immediately. Decode the first choice before input initialization. Once its count $j$ is available, initialize the tree evaluator if this is the first visit, and interpret $j$ via a computable bijection $\mathbb N\to\mathbb N^2$ as $(n,l)$. Use $n$ as the proposed next digit and ignore $l$, discarding scratch symbols by recorded pops. Check membership of the extended node, halting on failure. On success go to a fresh choice state carrying the longer node, with a different control tag from the initial one. Repeat with the same decoding of the choice. Use separate validation tags for the two choice instructions.

Every actual child now occurs by paths of unbounded finite lengths, as $l$ varies. For fixed $r$ the path until the next choice or termination has fixed finite length after omission of the stationary loop. There are also unsuccessful choices with unbounded finite lengths, for example $r=3/2^{j+2}$ for $j\ge0$. These facts hold over either field for the dyadic inputs.

## Exact rank at each choice

Assume that the input tree $T$ is well-founded. Denote the ordinary rank of a node $\sigma$ in $T$ by $\alpha(\sigma)$. Consider a geodesic segment that has followed the computation from the initial state to a choice representing $\sigma$. Its extension rank is
$$
 R(\sigma)=\omega\cdot(1+\alpha(\sigma)).
$$
Here sums and products are ordinal, with the indicated order of factors. The value is independent of the witnesses along the segment and of the earlier ignored integers.

To see this, first observe that there is no ray. A geodesic can only pass from state to state along a simple path in the rooted computation tree. A step ending at an interior point of a line cannot continue, since the only available line would give a shortcut. The same obstruction bounds the effects of leaves, parallel copies of an edge and the circuits of stationary loops. In particular, an infinite geodesic would reach infinitely many successive choices and yield a branch of $T$.

Now fix a reached choice. For a given actual next child $\tau$ every traversal to it gives a geodesic extension. Its length in lines is four times the number of machine transitions, and these lengths are unbounded for each $\tau$. For each particular first line toward validation, however, the witness fixes $r$. Until the next choice there is only a bounded number of steps, since the computation at this value is deterministic. The possible endpoints on the first line other than its opposite vertex cannot continue. From any intermediate state, traversing a parallel copy backwards cannot lead to a new state along a geodesic, and leaving for a leaf or a stationary circuit contributes at most a bounded terminal detour. Thus for a fixed first line, either all continuations have bounded finite length, or the rank after one step is bounded by the rank at the corresponding child plus a finite number. This last assertion follows by backwards induction along the finite deterministic computation, with the same finite bound for all copies of each transition.

Unbounded unsuccessful validations contribute supremum $\omega$. Induction on the tree, using both bounds, gives
$$
 R(\sigma)=\sup\left(\{\omega\}\cup
 \{R(\tau)+\omega:\tau\text{ an immediate child of }\sigma\}\right).
$$
This yields the formula by continuity in the right argument of ordinal addition and multiplication. A leaf gives $\omega$, rank one gives $\omega\cdot2$, and rank $\omega$ gives $\omega^2$.

Every countable ordinal $\alpha$ occurs at the root of the tree of finite strictly descending strings in a well-order of type $\alpha$, including the empty root. Every countable nonzero limit ordinal is $\omega\cdot\beta$ for some nonzero countable $\beta$. Write $\beta=1+\alpha$, using $\alpha=\beta$ when $\beta$ is infinite. Coding the descending tree by Cantor bits proves the first assertion.

For computable ordinals use computable well-orders. The smaller ordinals needed above are computable as initial segments, or are the given ordinal itself. Replace the computable descending-string tree by a primitive recursive tree of identical rank. With each digit include the exact halting time of the decider accepting the underlying prefix. Bounded simulation checks the time and its minimality primitively recursively. Each successful extension has exactly one valid time, so forgetting times gives a tree isomorphism. The resulting index gives a dyadic mark. Over both fields the recursion is identical, since all choices reaching another choice state are rational and the arbitrarily long unsuccessful choices can also be rational.

## Finite increments

Include a disjoint copy of the finite control from the beginning, with its own nonzero tags. Before its first choice insert a deterministic delay. Start with a register $d=2^{-m}$ and double until one is reached, recording ordinary history at each step. The guards are $0\le d\le1/2$ for doubling and $d=1$ for transfer. At transfer clear the known value and enter the first choice of this copy. There are no edges into the delay initialization tag. Both copies are implemented in the same quartic.

Let $\lambda$ be the desired nonzero limit part and choose the input giving first-choice rank $\lambda$ as above. Let $k\ge0$ be the desired finite increment. Take $m$ large enough that the deterministic prefix contains at least $k$ lines. Choose one path for each prefix transition and start at the vertex exactly $k$ lines before the first choice, allowing any of the three intermediate vertices of a four-edge path. For a computable ordinal all these vertices may be chosen rational.

The distance to that choice vertex is exactly $k$. Indeed the prefix is a string of four-edge bundles in series and any detour from an intermediate vertex back to the earlier endpoint cannot shorten its remaining part. Any geodesic missing the first choice has length bounded in terms of the finite prefix, since leaving the prefix for a leaf or a line interior ends the path. A geodesic reaching the choice does so at exactly depth $k$, and the extension rank there is $\lambda$. The forward possibilities are unchanged and going back into a different copy of a prefix edge adds at most bounded finite detours. Thus the root rank is $\lambda+k$, by taking the successor operation back along the $k$ steps. This realizes every countably infinite ordinal and proves the simultaneous rational statement.

*Status.* Written proof using the stated quartic simulation.

