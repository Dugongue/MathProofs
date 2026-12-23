# Ladders across partitions on both sides

**Theorem 3.** Let a nonuniversal host supply a matrix $M$ with row parts $\mathcal P$ and column parts $\mathcal Q$, in the conventions of [Theorem 1](Transversals.md). Suppose there is a fixed $h$ such that no ladder of length $h$ uses rows in pairwise distinct row parts and columns in pairwise distinct column parts. Then $M$ has bounded width if and only if both kinds of strips
$$
 M[P,C],\qquad M[B,Q]\qquad(P\in\mathcal P,\ Q\in\mathcal Q)
$$
have uniformly bounded width. Here $B,C$ are the full shores.

In particular we may have arbitrarily long ladders on row transversals and also arbitrarily long ladders on column transversals. The exclusion is only on simultaneous transversals.

## Projection preserves the exclusion

In this proof a relation on the two shores is called stable on transversals if it satisfies the displayed ladder exclusion in the theorem for some uniform bound. A relation involving a part name in place of a point is viewed as constant throughout that part. Equivalently one can use singleton parts on the sort of names.

The condition is closed under fixed Boolean combinations. Indeed on a large forbidden ladder of the combination, use pair Ramsey on the indices to fix the two off-diagonal vectors of component bits. The vectors differ, so some component has opposite off-diagonal bits. Interleaving two disjoint sublists to avoid the diagonal gives a long ladder of that component, reversing both orders when necessary.

For a supplied relation $R(x,y)$ stable on transversals the following projected relation is also stable on transversals.
$$
 E(x,Q)=[\exists y\in Q\ R(x,y)].
$$
Otherwise take arbitrarily long ladders with rows $x_i$ from different parts and distinct names $Q_j$. For $i<j$ choose $y_{ij}\in Q_j$ with $R(x_i,y_{ij})$. By triple Ramsey thin to a list on which $R(x_k,y_{ij})$ is constant for $k<i<j$ and separately constant for $i<k<j$. For $k>j$ it is zero by the projected ladder. If the first constant is one, use successive pairs with $i$ just before $j$ and columns $y_{ij}$ against rows $x_i$ of those pairs. This lifts a ladder. If the second is one, fix the first $i$ and use interleaved rows $x_k$ and columns $y_{ij}$ after it to lift a ladder. Both cases contradict the original exclusion.

If both constants vanish, each of many last parts $Q_j$ has singleton detectors $y_{ij}$ on the same many first points $x_i$. Marking just the detectors for desired pairs realizes every bipartite graph between points and part names, contradicting nonuniversality. This proves the claim. Row projection is symmetric. The proof also works with arbitrary unary restrictions before projection, since such restrictions preserve the exclusion.

## Two facts about supplied data

Say a binary relation is available with bounded width if its tagged bipartite encoding on copies is supplied and has bounded width. Any fixed number of these relations can be used together with unary colors, part incidence and copy links by [joint interpretation](../SeeseOneSided/Covers.md). In particular arbitrary MSO formulas on that joint encoding have bounded-width graph outputs. Original point and part sorts are retained with tags.

First, if $R$ is stable on transversals and has bounded width on each individual strip of both kinds, $E(x,Q)$ above is available with bounded width. Indeed each strip on $P$ of $E$ is interpreted from $R[P,C]$ with the supplied column partition by joint interpretation. Marking the individual $P$ is allowed in this uniform bound. All columns of $E$ are part names, so its exclusion is exactly the row-transversal hypothesis of Theorem 1. Apply that theorem. The symmetric statement holds for projecting rows.

Second, suppose $A(x,Q)$ is available with bounded width and stable on transversals. We can choose, simultaneously in each nonempty cell $(P,Q)$, the first eligible $x\in P$ with $A(x,Q)$ in a fixed external order of the rows. The resulting selector $S(x,Q)$ is available with bounded width and stable on transversals.

For availability use [one-point optimization](../SeeseSelection/Selection.md) on the joint background consisting of $A$ and the partition data. For query point $Q$ require one set of rows selecting exactly one eligible row in every part with an eligible row and nothing else. Minimize the sum of the external positions of selected rows. The unique answer chooses the first eligible row in each part simultaneously. This uses only one query point. Bounded width follows by interpretation on the background.

For stability take any one row per part on a partial transversal. A unary mark can include in each of those parts exactly the rows earlier than its chosen point. On the transversal the selector is the conjunction of eligibility with absence of a marked eligible competitor in the same part. The latter test is the complement of a row projection between part names, applied to $A$ with the unary restriction. It has the uniform exclusion just proved. Boolean closure gives stability, uniformly over the transversals. This argument only uses the external order to choose the unary mark in the proof of stability.

## Learning the row types of all blocks

Assume the strip bounds. Use [Theorem 2](Blocks.md) and replace exceptional blocks by zero, calling the result $N$. The removed relation has bounded width by the restoration claim there. The block mask is the lift of a graph excluding a fixed biclique. It is therefore stable on transversals, since long ladders contain large bicliques. Hence $N$ is stable on transversals by Boolean closure. Its strips have bounded width by joint interpretation with the block mask and part maps. Every block now has at most a fixed number $r\ge 1$ of distinct rows.

We give a fixed number of rounds recovering all blocks. Every relation computed for storage below will be available with bounded width and stable on transversals. During construction we may temporarily consult $N$ for tests whose individual strips have bounded width. No global width bound on $N$ is presumed.

Start with $A_1(x,Q)$ identically true. Given $A_i$, let $S_i(x,Q)$ select the first eligible row in each nonempty cell, by the second fact. With $P(x)$ and $Q(y)$ denoting the parts of the two points, store
$$
 T_i(P,y)=[\exists x\in P\ ( S_i(x,Q(y))\land N(x,y))].
$$
This is the selected row word on that block, or zero if there is no choice. The relation inside the projection is stable on transversals by Boolean closure, and has bounded width on each strip by joint interpretation of the strip of $N$ with $S_i$ and the part maps. The first fact, applied with rows projected, therefore justifies storage of $T_i$.

Next store the distinction test
$$
 D_i(x,Q)=[\exists y\in Q\ (N(x,y)\ne T_i(P(x),y))].
$$
The first fact applies in the opposite direction with exactly the same strip reasoning. Put $A_{i+1}(x,Q)=A_i(x,Q)\land D_i(x,Q)$. This has both required properties. The construction takes a fixed number of transductions, so the parameters are simultaneous.

In each block that still has an eligible row, precisely the eligible rows with the selected word become ineligible. A block with no eligible rows stays empty. Thus after $r$ rounds each row in each block has a unique first round at which it becomes ineligible. At that round its entry at $y$ is $T_i(P(x),y)$. This decodes $N$ by a fixed interpretation of the stored data. Joint interpretation gives bounded width and restores the exceptional blocks. Conversely bounded width of $M$ bounds all strips by restriction. This proves Theorem 3.
