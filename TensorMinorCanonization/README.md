# Canonizing noisy tensors by pair predictions

**Theorem.** Let $A$ be a dense ordered $k$-tensor on a finite site set $I$, with entries in $\mathbb Q^m$, $k\ge2$. Repetitions of sites are allowed. Suppose there is an ideal $L$ whose flattening in **each single site slot** against all other slots and the channel has rank at most $r$. Join distinct sites whenever they occur together in some tuple where $A$ and $L$ differ. Assume this graph excludes $K_h$ as a minor.

Under simultaneous permutation of sites, with optional site colors, canonization, isomorphism witnesses and automorphism generators take deterministic bit time
$$
 f(k,r,h) N^{O(1)}
$$
for explicit input length $N$. The bounds are supplied in common. There is no parameter for the number of channels, the number of values, or the number of erroneous tuples. The same conclusion holds over an explicitly represented finite field with field size as an additional parameter.

The ideal and error graph are both hidden. The result includes independent permutations on separate slot sets by taking a colored disjoint union and extending by zero. For this variant use the direct rectangular implementation in Section 4.

Unlike canonization of a [repaired tensor](../RobustTensorWidth/README.md), the output retains **every observed entry**. The critical step is to correct a pair prediction by enforcing ranks in all its other slots while permitting deletions only in the two predicting positions.

## 1. One prediction for every pair of positions

Write $n=|I|$ and assume $h\ge2$, $r\ge1$ by increasing bounds if necessary. Use the degeneracy bound $d=2^h$ and the bit implementation from [rational array canonization](../RationalSparseCanonization/README.md). For each $a<b$, read $A$ as a matrix with row index $i_a$ and column index consisting of $i_b$ followed by all remaining indices and the channel, in fixed order. As in that argument form the symmetric dilation on sites carrying one row coordinate and one coordinate for every tail index. The hidden symmetric rank is at most $2r$. Each off-diagonal erroneous block is an edge of the **same** promised graph.

Apply [intrinsic block recovery](../IntrinsicBlockRecovery/README.md) with $p=0$, and retain the predicting rectangle of the output. Call the resulting tensor $M^{ab}$. For each pair there is a set $X_{ab}$ of at most $B=B(2r,0,d)$ sites such that
$$
 M^{ab}(i_1,\ldots,i_k)=L(i_1,\ldots,i_k)
 \quad\text{whenever } i_a,i_b\notin X_{ab}.
$$
Here $B$ can be taken as seven times the last scale in that proof. There is **no restriction on the tail**, even if a site of $X_{ab}$ appears in it. The predictions commute with site permutations because the induced tail permutations are allowed changes of internal coordinates. A finite field uses the same argument in field operations.

## 2. Making the entire prediction low rank

Fix a pair. For $Y\subseteq I$ let $D_Y$ zero the entries where $i_a$ or $i_b$ belongs to $Y$. Seek deletions $Y$ of size at most $B$ for which $D_Y M^{ab}$ has every single-slot rank at most $r$. There is a solution, since $D_{X_{ab}}M^{ab}=D_{X_{ab}}L$. Further deletions apply coordinate projections in two modes, so preserve feasibility.

Enumerate all minimal solutions within this budget. At an offending flattening take a nonsingular minor of size $r+1$. Across its rows and columns there are at most $2(r+1)$ distinct labels in positions $a,b$ together, regardless of which flattening was used. Deleting outside them leaves the minor unchanged. Branch on each possible such label, stop at feasibility or budget exhaustion, test successful leaves for minimality and discard duplicates. Following a given minimal solution always reaches it. Thus the union $Y_{ab}$ of the resulting solutions is intrinsic and has size at most $B(2r+2)^B$. Define
$$Q^{ab}=D_{Y_{ab}} M^{ab}.$$
It has the required ranks. Outside $Z_{ab}=X_{ab}\cup Y_{ab}$ in the two positions it still predicts the entire ideal slice. In particular deleting a label in position $a$ or $b$ never removes that label from a tail position. Deleting it everywhere would lose the assertion needed below.

## 3. A sparse exact record

On the original sites construct a graph $G$. For each pair of positions add the edge between distinct labels $i,j$ if the full slice of $A$ with those labels in those positions differs from the predicted slice of $Q^{ab}$. Include both assignments of the labels. Off the union $Z$ of all $Z_{ab}$ the graph is a subgraph of the promised graph. Thus $G$ excludes $K_t$ as a minor, with
$$ t=\max\{4,h+\tbinom{k}{2} B(1+(2r+2)^B)\}.$$
Indeed at most $|Z|$ branch sets can meet $Z$.

If the distinct labels of an ordered tuple fail to form a clique, take the first position pair witnessing a nonedge. Its prediction equals the observation by definition. Store the original channel vector explicitly only on tuples whose labels form a clique, including singleton supports.

To encode this information in a colored graph, retain the edges of $G$. Give each stored tuple a vertex colored by its channel vector and its equality pattern. Join it to each distinct participating site via one private subdivision vertex colored by the set of positions occupied by that site. Use separate vertex types. Before subdivision each new tuple vertex has a clique neighborhood in $G$. This extension excludes $K_{\max(t,k+2)}$ as a minor. In a putative model a branch set made only of new vertices is a singleton of degree at most $k$. Otherwise remove all new vertices from the sets. Paths through them shortcut across cliques, and any inter-set adjacency through one is replaced by an edge from its own set's neighboring old vertex to the other set. This gives a forbidden model in $G$. Subdivision preserves the exclusion as in the rational array argument.

## 4. Coordinates and reconstruction

For each prediction and slot take a column basis $V$ of its singleton flattening, of width $s\le r$. Over the rationals use all row-lattice frames $U$ of Section 1 of the rational array argument and take $VU^{-1}$ as trial column bases. The collection of these matrices transports exactly by site permutations. Over a finite field take all ordered column bases of the support instead. Use the empty choice for zero support.

For each joint trial express every $Q^{ab}$ by its coefficient tensor in these bases, leaving channels alone. This is possible since the tensor belongs to the product of its singleton supports with the channel space, seen by extending each basis separately. Keep the coefficient tensors in the global record. Color each old vertex additionally by its ordered rows in all chosen bases. Canonize the resulting graph by [excluded-minor canonization](https://arxiv.org/abs/2210.14638), retaining the dictionary of exact colors as in the rational array argument. Take the least full record in a fixed encoding. All trial families transport bijectively. Conversely the record reconstructs every prediction from the rows and coefficient tensors and recovers the full input by Section 3. Reading the original sites in canonical order gives the desired representative. Individualizing sites as in the rational array proof supplies witnesses and group generators.

For separate slot sets, use their disjoint union as the graph vertex set and restrict all tuple storage, predictions and flattenings to the original rectangle. In the dilation for $a,b$ use just the union of those two sets. Sites in the first carry one coordinate and those in the second carry all tail coordinates. The two coordinate groups together give precisely the symmetric dilation. The same proof works, with each basis row recorded only on the corresponding slot set. Empty products of index sets giving no entries require only sorting site colors within each part.

There are at most $f(k,r,h)$ trials over the rationals, with the analogous field-size dependence in finite characteristic. Even the symmetric dilations have size polynomial in the original dense length with absolute exponent. Rank tests on masked predictions select subarrays or insert zeros. Basis coordinates and coefficient tensors can be computed using independent minors and tensor products of left inverses. A common denominator for each matrix factor shows that products across $k$ slots and sums over input entries have polynomial bit length up to parameter factors. Thus the bit estimates of the rational array proof apply throughout. $\square$

The graph hypothesis concerns co-occurrence of labels in errors. A bound only on the number of erroneous tuples per induced site set need not give this minor exclusion.
