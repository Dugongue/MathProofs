# The same six-variable inequality at every finite alternation

Fix the function $P$ from [One smooth test of a function at two points](Replies.md). For a list of $k$ unrestricted functions $s_j:C\to C$, let $s(x)$ be the tape obtained by interleaving their replies at $x$. Write $B(z;s_1,\ldots,s_k)$ for

$$
\forall x,y\in C\ \forall n\ge0\quad
P(z,x,s(x),y,s(y),1/(n+1))>0.
$$

**Theorem.** Use $k\ge1$ alternating quantifiers over the functions, starting existentially. End with $B$ if $k$ is odd and its negation if $k$ is even. The resulting predicates, with finite program prefixes on the input, give exactly $\Sigma^2_k$. This denotes $k$ alternating blocks of quantifiers over sets of reals before a second-order matrix. No change to the smooth function is required.

At each fixed $k$ the exact inner probability spectrum on the calibrated space is the numbers with $\Sigma^2_k$ strict lower rational cuts. Each such number occurs for a Borel event. The greatest Turing degree at step $k$ exists and increases strictly at the next step. A single variable-length use of the rule realizes full third-order arithmetic truth, strictly above all the fixed steps, even as a raw probability.

## Earlier replies act as predicates

The upper bound writes each function as a graph, guarding a universal quantifier by validity of the graph and imposing validity at an existential quantifier. These validity conditions are second order in the graph and can be moved into the matrix using nonempty quantifier domains.

For the converse pack each block of predicate variables by tags. For every $j<k$, read the first bit of $s_j(t)$ as membership of tape $t$ in the corresponding set of reals. Every subset occurs and unused bits are ignored. Suppose first that the last block is existential. With the earlier functions fixed, apply the finite-history construction of [Replies](Replies.md) to the last predicate and the second-order matrix. Include in the last reply proposed answers also for queries to earlier predicates.

There is one extra pairwise consistency rule. Whenever the argument of such a query arising on challenge $x$ equals $y$, its proposed answer must agree with the first bit of $s_j(y)$. This is an implication from a closed condition to a clopen condition, hence fits the very same effective countable intersection of open requirements. Every possible argument is checked because $y$ is unrestricted. This works even when the query argument was chosen using the last function. All readings use the interleaved replies. Their decoding depends only on $k$, included in the program prefix.

Thus the last existential quantifier and positive test realize the required assertion for every fixed choice of earlier replies. For a final universal block apply the existential construction to its negation and negate the resulting test. Since every earlier predicate has representatives and unused bits make no difference, moving back through the prefix proves the equivalence. This is where the second evaluation point of the smooth function is essential to this proof.

## Exact probabilities

A $\Sigma^2_k$ assertion is closed under added number and real quantifiers. Here is the relevant quantifier bookkeeping. A universal real before an existential collection can be moved past it by choosing a collection of sections indexed by that real, as in [ThirdOrder](ThirdOrder.md). Pairing reals keeps the collection at the same type. The dual interchange follows by negation. To move an existential real past a block of existential collections, store the real as a designated component of the collection, with arithmetic decoding by membership queries at a fixed countable family of tapes. The dual handles universal blocks. Iterating these operations, or first combining an outer existential real with the leading existential block, gives closure. Number variables can be treated as coded reals. Finite conjunctions and disjunctions at the same prefix are obtained by pairing witnesses and challenges. All these operations are effective on finite syntax.

Consequently compact containment and the inner mass inequality from [Capacity](Capacity.md) preserve the class. Conversely take the comparison $F(u)<p$ with a lower cut at that level. This predicate is in the same class. The reduction just proved gives the required function formula. The cut event is relatively open on $K$. No measurability assertion for general quantified predicates is needed.

Let $E_k$ index true sentences of this prenex class. It belongs to the class by using the satisfaction table for the variable second-order matrix described in [ThirdOrder](ThirdOrder.md). Put that table in the last block, guessing the correct table if existential or requiring the implication from correctness if universal. The universal diagonal shows $E_k$ does not belong to the dual class. The lower cut of its separated digit series is $\Sigma^2_k$ by finite positive witnesses. Conversely $E_k$ decides all the corresponding lower cuts uniformly. Thus its degree is greatest. The next class contains both polarities of the preceding one, and their arithmetic consequences. In particular the ordinary jump of $E_k$ reduces to $E_{k+1}$, proving strict increase.

## A single variable-length rule

Let $T_3$ be truth in the full language of numbers, sets of numbers and sets of sets of numbers. There is an effective translation of each sentence to a finite collection-quantifier prefix and a second-order matrix. For example replace a quantified real by a collection whose membership on the canonical singleton tapes records its bits. Every real occurs. Replace an occurrence of such a real as argument of a collection predicate by a second-order formula binding its decoded tape. In prenex syntax the original number and real moves can all be encoded by collection moves before decoding in the final matrix. Use a validity guard for number codes. Negations and empty initial blocks are handled by dualizing or adding dummy quantifiers. Thus $T_3$ is equivalent to the uniform join of the $E_k$.

Use disjoint consecutive open intervals of lengths $2\,4^{-e-1}$ in the coordinate $F(u)$. On interval $e$ use the translated finite rule for sentence $e$, with malformed codes rejected. This is a single specified countable disjunction. The number of function quantifiers is finite on each selected interval and unbounded overall. Its probability has degree exactly $T_3$ by the digit gaps. Using lengths scaled by $d/m$ as in [Basis](Basis.md) gives the identical degree without conditioning. No fixed finite number of these alternations realizes this degree, by strictness above.

The input to $P$ in the last construction can be a constant program tape for each sentence. For arbitrary predicates of the power, the map from $g(y)$ to the ordinary middle-thirds tape encoding of a prefixed $y$ is continuous on the Cantor image. We make no differentiability claim for that decoding. Smoothness concerns the one fixed function testing the replies.
