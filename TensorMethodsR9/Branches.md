# Universal negative corners with at most two incoming and two outgoing edges

For every computably enumerable set $K$ of positive integers, two fixed upper unitriangular matrices suffice to realize $-K$ as the negative values of the top right entry on products without inverses. They have a single negative entry between them, of value $-1$. All other entries are zero or one. **The union of the strictly upper triangular supports has at most two positions per row and per column.** The two strict supports are disjoint. One generator has strictly upper triangular part of nilpotency index at most six.

The [single negative edge construction](../TensorMethodsR8/Branches.md) used a separate path per coefficient. Here even the first and last vertices have bounded degree.

## Padding the run variables

Take fixed quadratic or lower degree equations $q_j(x)=0$ over the natural numbers such that the positive values of $x_1$ on solutions are exactly $K$. Use [DPRM](https://www.isa-afp.org/browser_info/current/AFP/DPRM_Theorem/outline.pdf) followed by arithmetic gates. Expand

$$F(x)=x_1\left(\sum_j q_j(x)^2-1\right)$$

in the basis $\prod_i\binom{x_i}{a_i}$. Coefficients are integral because $x\binom{x}{a}=a\binom{x}{a}+(a+1)\binom{x}{a+1}$. Every term has total binomial degree at most five. List the terms with sign and multiplicity. Include a canceling pair if necessary to have both signs. Let the list length be $M$.

For $l$ variables choose a large integer $p$. Write the pattern for a term as

$$Y^p X^{a_1}Y X^{a_2}Y\cdots Y X^{a_l}Y^p.$$

There are $r=2p+l-1$ delimiters $Y$. In any binary word with exactly $r$ delimiters a scattered embedding has to use them all. The pattern count is the desired binomial product on the $l$ designated runs. Runs outside these positions are immaterial. Every tuple of run lengths is possible.

## Controlling all other words

For each negative pattern add a positive pattern for each gap, including both ends, by inserting a single extra $Y$ in that gap. Keep repetitions even when the resulting strings coincide. If a word has $h\ge r$ delimiters, the sum of counts of these new patterns equals $h-r$ times the original count. Choose an original embedding and a further unused delimiter. Its place in the embedding gives the marked gap, and deletion in the marked position inverts the choice.

When $h>r$, every negative contribution is canceled or exceeded. When $h<r$, all counts vanish. At equality only the original list contributes, giving precisely $F$. The enlarged list has at most $M(r+7)$ entries. All patterns still start and end with at least $p$ letters $Y$ and contain at most five letters $X$.

## A bounded-degree graph

Take $p$ so large that $M(r+7)\le2^{p-2}$. From the source make a binary tree of depth $p-1$ with all edges labeled $Y$. One first edge has weight $-1$. Assign each pattern a distinct leaf below the edge of its sign. From the sink make a reversed binary tree of the same depth, with a distinct leaf per pattern. All other weights are one. Discard unused branches.

For each pattern strip $p-1$ initial and final letters and use its remainder as a private chain from the assigned source leaf to the assigned sink leaf. At least two letters remain. The resulting acyclic graph has precisely the requested signed paths with both in-degree and out-degree bounded by two. Topologically order it, and add the identity to each of its two letter adjacency matrices. For any product in word order the corner is the signed sum of scattered counts, since identity steps skip letters. There is no strict path containing six $X$ edges, proving the nilpotency assertion.

If instead each vertex has at most one outgoing edge in the **union**, with disjoint strict supports as above, there is at most one source-to-sink path. Its signed count is decidable by direct enumeration up to length $|n|(d-1)$ for nonzero target $n$, keeping the union of positions of all embeddings. Zero is attained by the empty word. The same reasoning works for one incoming edge. Thus the two degree bounds are individually sharp under these conventions.

**Context.** The proof uses [scattered subword counts](https://www.jstage.jst.go.jp/article/isms/70/2/70_239/_pdf/-char/en) and the sign of a Diophantine polynomial. The marked insertion and padding are what allow bounded branching without a restriction on the input words. A targeted search on sparse matrix reachability did not determine priority.
