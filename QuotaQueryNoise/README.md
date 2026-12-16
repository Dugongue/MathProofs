# Exact recovery of fixed-size subsets with a shared lie allowance

An unknown subset of $n$ elements has known size $a$, with $0<a<n$. Each query asks membership of a single element, possibly one queried before. Across the entire transcript at most $k$ replies may be false and $e$ more may be flagged erasures. With unit prices the minimum worst-case number of adaptive queries is

$$
n-1+(\max(a,n-a)+1)k+e.
$$

For a fixed list it is

$$
(n-1)\lceil D/2\rceil+\lfloor D/2\rfloor,\qquad D=2k+e+1.
$$

For example, with $n=100$, $a=50$, ten lies and no erasures, adaptation reduces the optimum from 1,099 to 609.

For a product of such groups, prices may differ between groups and the error allowances are shared. The [solver](Source.md) computes the exact adaptive optimum by a finite recursion on sorted scores, without listing products of subsets. For one group it uses the displayed formula directly. The arguments here are written proofs with executable checks.

## Lower bound for one group

Complement if necessary so $a\le n-a=M$. First erase $e$ questions. Declare the first $a-1$ distinct indices queried after the erasures to be members and answer their repeats truthfully. Until these distinct indices have occurred, several completions remain. There are now $M+1$ untouched candidates for the final member. The remaining problem is exactly the [singleton game](../WeightedSingletonNoise/README.md) with unit prices. Repeating a query about a declared member cannot help because the adversary may always give the known reply. Thus the total price is at least $e+a-1+M+(M+1)k$.

## An optimal online rule

Discard erasures and let $d_i$ be the number of yes replies minus the number of no replies for item $i$. Order the scores so $d_1\ge\cdots\ge d_n$, retaining the original indices. Write $Y$ for total yes replies. A candidate subset incurs exactly $Y$ minus the sum of its scores in discrepancies. Consequently the least discrepancy and the second least among distinct subsets are

$$
L=Y-\sum_{i=1}^a d_i,\qquad L+G,\quad G=d_a-d_{a+1}.
$$

The second value is attained by exchanging the two boundary items. A tie permits two distinct minimizers. Stop when $L+G>k$ and output the first $a$ items. Otherwise query the item at rank $a$.

Here is a bound valid at **every** prefix before stopping. Put $u=d_a,v=d_{a+1}$. Let $U$ be the number of increases of $u$ and $V$ the number of decreases of $v$ since the start. One answer changes just one sorted score by one. A narrowing of the gap increases $L$ by one. Indeed a no at a strict gap decreases the sum of the top scores, while at a tie another equal item replaces the queried one. A yes increases both $Y$ and the top sum. Hence $U+V\le G+L$ because the gap started at zero.

No score ever exceeds $U+1$, since we only increment an item at score $u$. Likewise no score falls below $-V-1$ since we decrement an item at score $u\ge v$. With $M=\max(a,n-a)$, the total number $T$ of replies other than erasures satisfies

$$
\begin{aligned}
T&=2L+\sum_{i\le a}d_i-\sum_{i>a}d_i\\
 &\le 2L+(a-1)(U+1)+(n-a-1)(V+1)+G\\
 &\le n-2+(M+1)(L+G).
\end{aligned}
$$

The first equality follows by counting yes and no replies. While the algorithm continues, $L+G\le k$, so at most one further query beyond $n-2+(M+1)k$ nonerased replies is possible. This proves the bound including termination.

## Products of groups

For group $j$ let $n_j,a_j,c_j$ be its size, required count and uniform query price. The hidden tuple is unrestricted apart from these counts. The least discrepancy is the sum of the separate minima $L_j$. Keep the remaining slack $l=k-\sum_j L_j$. A group with gap greater than $l$ is resolved. Its answer cannot change along any legal continuation, since any hypothesis ruled out by a prefix stays ruled out.

Inside a group with boundary scores $u,v$, a top item of score $s$ can be excluded at minimum extra discrepancy $s-v$. A bottom item of score $s$ can be included at minimum extra discrepancy $u-s$. Pin any item exceeding the slack in this test. Decrease the required count by the number pinned inside the subset and remove all pinned items. This preserves precisely the family of possible tuples and all their discrepancies above the minimum. Subtract the smallest remaining score from all remaining scores of each group. A common shift cancels because the subset size is fixed. Scores now lie between zero and $2l$ since remaining top scores are at most $v+l$ and bottom scores at least $u-l$.

An action selects a surviving score in a group. Equal scores are interchangeable, as are equal normalized groups with equal prices. On a reply $b$ in $\{0,1\}$ add $2b-1$ to this item's score and sort again. Before any further normalization, update the slack to

$$
l-b+\text{new top sum}-\text{old top sum}.
$$

This follows from the discrepancy formula. Each surviving item has feasible tuples giving both possible truthful answers, so both children exist. Querying a pinned item cannot improve the price because the adversary can give its forced answer, leaving all possibilities and slack unchanged.

Minimize the query price plus the larger of the child values, using zero at the empty collection of unresolved groups. The recursion is well founded. Before quotienting, sum $1+k$ minus the actual discrepancy over all still feasible tuples, with each summand interpreted as $1+k-\text{discrepancy}$. Either answer reduces this positive integer since at least one tuple disagrees. The normalized state determines the same integer by counting excess discrepancies relative to the minimum. The minimum recursion is therefore exact even with zero prices. It may visit many states.

Erasures add precisely $e\max_j c_j$. Repeating erased questions suffices. Conversely erase the first $e$ purchases from a most expensive group. Every successful path must obtain a nonerased reply from that group because its hidden choice is independent and nontrivial. Removing those predictable erasures gives a valid strategy in the game with no erasures and saves this cost on every path.

For a fixed list the separate formulas add after multiplying by the group prices, using the full $k,e$ in each. Within each group every pair of coordinates occurs as the symmetric difference of two valid subsets. Thus every pair of multiplicities must sum to at least $D$, and this suffices by the distance argument for singleton questions. Minimize by giving one coordinate $\lfloor D/2\rfloor$ repetitions and all others $\lceil D/2\rceil$.

For two unit-price groups of sizes three and two, each with one member, one shared lie and no erasures, the recursion gives six. Adding the individual adaptive worst-case prices gives seven. A fixed list requires eight.

