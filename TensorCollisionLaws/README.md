# Exact dimension of adaptive collision tests

A decision tree can be used to test whether several worlds reach the same leaf. How much freedom does adaptivity give that test? For a fixed menu and a fixed family of affordable question sets, the maximum dimension is **independent of the tuple length** once that length is at least two.

Let $Q$ be a finite set of binary observations on a nonempty world set. Let $\mathcal A$ be a nonempty downward closed family of subsets of $Q$. A tree can stop anywhere and may use only a set from $\mathcal A$ on each path. Repeated questions are redundant and can be removed. This covers arbitrary positive costs and multiple simultaneous budget constraints.

For $h\ge2$, let $K_T$ on ordered $h$-tuples indicate that all entries reach one leaf of $T$. Then over the rationals

$$
\dim\operatorname{span}\{K_T\}
\ \le\ R(\mathcal A)
=1+\sum_{S\in\mathcal A}(2^{|S|}-1).
$$

Equality holds whenever every bit pattern on $Q$ occurs. Even for the full cube, no independence between entries of a random tuple is assumed. This is a function space on all tuples.

## A basis indexed by splits

For each question $q$ write $u_q$ for the indicator that all replies are one, $v_q$ for all zero and $s_q=1-u_q-v_q$ for a split. The span is exactly the span of the constant one and

$$
\prod_{q\in J}s_q\prod_{q\in S-J}u_q,
\qquad S\in\mathcal A,\quad\varnothing\ne J\subseteq S.
$$

Here $S-J$ denotes set difference. To prove containment, grow the tree from a single leaf. Splitting a leaf at question $q$ subtracts from its collision indicator the product of $s_q$ with the factors $u_p$ or $v_p$ specifying the path to that leaf. Substitute $v_p=1-u_p-s_p$ and use downward closure.

Conversely choose $q\in J$. Expand the other split factors as $1-u_p-v_p$. Each term up to sign is $s_q$ times prescribed unanimous replies on a subset of the remaining questions. Ask those questions along a single path, stopping at every deviation. Subtract the collision indicator after adding the final query $q$ there from the indicator before adding it. This realizes that term. The empty tree supplies one.

On a full cube the three states per question, all zero, all one and split, can be assigned independently. For example use two patterns disagreeing precisely at the split questions and repeat the first pattern to fill the tuple. The three local functions $1,u_q,s_q$ are independent by evaluation on the three states. Products of these local basis functions are independent by fixing the states one at a time. Counting the displayed subset proves equality.

## Simultaneous witnesses

A terminal group of worlds is admissible if it contains no member of a specified family of nonempty forbidden sets of size at most $h$. If every affordable tree has an inadmissible leaf then at most $hR(\mathcal A)$ worlds suffice to witness this simultaneously.

Indeed choose one failed set per tree and reduce the finite union to a minimal infeasible set $I$. There are only finitely many trees after repetitions are removed. For each $x\in I$ choose a tree working after deleting $x$, extending any missing branch by a leaf. Form a matrix of their collision indicators on tuples in $I$ whose underlying sets are forbidden. Every row is nonzero by padding a failed set with repetitions. Each nonzero entry in row $x$ requires the tuple to contain $x$. Thus a basis of columns covers all rows with at most $h$ rows per column. The rank bound gives the claim.

For $m$ unit queries and depth $d$ this gives

$$
R=1+\sum_{j=1}^{\min(d,m)}\binom mj(2^j-1).
$$

For example at depth two with ten queries, the dimension on a full cube is $146$ for every $h\ge2$. The single-world Boolean output span has dimension $56$ by expanding paths into square-free monomials of degree at most two and using AND scans for the converse. At $h=4$ the generic symmetric power estimate would use $\binom{59}{4}=455126$ dimensions. The split basis reduces the witness guarantee to $584$ worlds.

## Sharp one-question price in worlds

When every singleton is affordable and no pair is, with $m\ge1$, the optimal universal witness bound is exactly $hm$. For each of the $m$ one-query trees choose one failed set. Their union defeats even the tree making no query. Conversely take $m$ disjoint groups of $h$ worlds and forbid exactly these groups. Query $i$ is constant on group $i$ and splits every other group. All queries fail, but deleting any world in group $i$ makes query $i$ successful. Worlds may share a reply pattern. This sharpness statement concerns arbitrary forbidden families.

## Application to tensors

On a tree of tensor factors with positive bond budgets at most $b$, a terminal group must admit common cores with one programmable site for the span of its nonzero output tensors. The argument in [Programming a tree from one site](../TensorCompositionLaws/Trees.md) gives $h=2b$. Here is the reduction in brief.

On each side of an edge span the contractions of the outputs against all complementary covectors. If its dimension exceeds the bond budget the input site must lie there, since the other choice would force the contractions through that bond. Conversely a site satisfying all such constraints works. Expand each outward support in its vertex space times its child supports, using bases extended from the child supports. Coefficients outside any child support vanish by contraction. These expansions give the cores.

A failed group thus forces two disjoint sides, since pairwise intersecting subtrees share the deepest of their nearest vertices to an arbitrary base. Each forced side is witnessed by at most $b+1$ independent contractions from individual worlds. Pass to a finite minimal failed group and choose two disjoint forced sides there. For each side the worlds whose deletion unforces it lie in every such witnessing selection. One can start the selection at any world using a nonzero contraction, extending to one more than the edge budget. If the group is larger than $b+1$, start outside the critical worlds for that side, so at most $b$ are critical. The two critical sets cover the group, giving $2b$ in total. Smaller groups already meet the bound.

Thus $2bR(\mathcal A)$ worlds suffice even when the observation bits are correlated. One may take the smaller of this and the [symmetric power bound](../TensorCompositionLaws/Observations.md). These are written proofs.
