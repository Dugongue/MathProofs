# When does local solvability give one finite strategy?

On a set $X$ of admissible worlds each question $q\in Q$ returns a bit $b_q(x)$. Answer $a\in A$ is valid on $G_a\subseteq X$. Assume $A$ nonempty. A solution is a finite binary decision tree with a valid answer at each leaf for all worlds reaching that leaf.

## Infinite observations

Put $b=(b_q)_{q\in Q}$, $K=\overline{b(X)}$ and $B_a=\overline{b(X\setminus G_a)}$ in the product topology of the binary cube.

**Theorem 1.** A finite solution exists exactly when $\bigcap_{a\in A} B_a=\varnothing$.

*Proof.* Collect the finitely many questions occurring anywhere in a solution. Matching a point of the cube on those coordinates forces the same leaf, so that cylinder misses the bad image for its answer. Conversely, at every point of $K$ some answer has a bad image whose closure misses the point. A basic cylinder around the point avoids this bad image. By compactness finitely many such cylinders cover $K$. Ask all the coordinates defining them. Each realized cell lies in one of these cylinders and inherits its answer. Fill empty cells arbitrarily. $\square$

With finitely many questions this recovers common answers on exact observation fibers. For arbitrary $Q$ the same reduction works when $X$ is compact, bits continuous and $G_a$ open, because all bad images are compact and closed. Without regularity even injective observations fail. On the natural numbers ask all singleton questions and require parity. Every neighborhood of the all-zero point contains observations of both parities, though that point is unrealized.

## Which observation systems preserve a budget?

Fix a budget and a family of permitted question trees without answers. Assume the one-leaf tree is permitted and all trees have at most $L$ reachable leaves. Positive integral prices and budget $B$ give $L=2^B$. On a subset of worlds we test restrictions of this same family.

Let $\mathcal P$ be the equivalence relations on $X$ given by reaching the same leaf. Take the closure in $\{0,1\}^{X\times X}$. Each member agrees on every finite square with some allowed relation, possibly different for different squares. It is an equivalence relation with at most $L$ classes since a violation has a finite witness.

**Theorem 2.** The following are equivalent.

1. For every compact Hausdorff answer space with closed acceptable sets at each world, solvability on each finite subset implies solvability on all worlds within the budget.
2. This holds for single-valued tasks with at most $L$ possible outputs.
3. Every relation in $\overline{\mathcal P}$ has a refinement in $\mathcal P$.

*Proof.* The first condition includes the second. For a limit relation ask for the class of the world. On any finite set a matching partition suffices, so the second condition yields a tree refining the relation.

Assume the third condition. Call a finite set bad if its worlds have no common acceptable answer. For each bad set impose on $\overline{\mathcal P}$ the closed condition that the set is split. Any finite list of conditions can be met by a tree solving the union. Compactness gives a limit relation splitting every bad set. So does its permitted refinement. Within each leaf the closed acceptable sets have the finite intersection property, hence a common answer. $\square$

More precisely, allow a second budget in the global conclusion. The identical argument gives the sharp comparison rule that every limit partition at the first budget must be refined by a realizable partition at the second. No leaf bound at the second budget is needed. For comparing global solvability of two systems without finite restrictions one simply drops the closure. Necessity again tests the class labels, and sufficiency passes the labels to finer leaves.

## A one-question test for all positive integer budgets

For $j\ge1$ take the bit functions of questions costing at most $j$, their complements and both constants. Call this family $H_j$. For unrestricted adaptive trees with positive integral costs, the finite-to-global implication of Theorem 2 holds **simultaneously at every budget** exactly when each function in $\overline{H_j}$ is itself decidable by an adaptive tree of budget $j$.

*Proof.* Such a function agrees on each finite set with a permitted bit, which gives necessity. For sufficiency fix budget $B$. There are only finitely many binary tree shapes of depth at most $B$ with positive integer prices on internal nodes and every path sum bounded by $B$. Unreachable branches can be pruned. For each such shape, assign functions from $\overline{H_j}$ to the nodes priced $j$. This product is compact and the induced leaf relation depends continuously on these functions, since deciding co-membership for a pair evaluates only finitely many bits. The union of the images is compact and contains every permitted leaf relation, hence also its closure. Replace each node function of a limiting tree by its affordable decision tree, attaching the appropriate child at each answer. The price bound survives, and the resulting partition refines the limiting one. Apply Theorem 2. $\square$

For example, on the natural numbers allow every finite-set membership bit at price one. Every finite restriction of parity costs at most one. Yet on the common negative branch of any finite tree both parities survive, so no finite budget works globally. Conversely, pointwise closedness of each $H_j$ suffices but is unnecessary. In a separate system take all initial-segment truncations of parity (zero outside the segment) at price two and two price-one bits whose exclusive disjunction is parity. Explicitly they are $b_1(n)$ and $b_0(n)\mathbin{\mathrm{xor}} b_1(n)$ for the original digits numbered from zero. Use only these two bits and the truncations. The only missing limit functions are parity and its complement at prices at least two. Both are affordable by asking the two digits in their given encoding.

The closure in Theorem 1 varies the world. The closure in Theorem 2 varies the observation strategy. The first controls finite solvability of one contract, and the second controls passage from finite restrictions to a global strategy at a prescribed price.
