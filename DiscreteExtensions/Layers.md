# Counting narrow separators in connected layer families

Let $L_1,\dots,L_s$ be disjoint nonempty families of $d$-subsets of an $n$-element set, $d\ge1$. For each subset the layers containing some extension of it must form an interval, possibly empty. This is the connected layer family model discussed by [Santos](https://www.mat.univie.ac.at/~slc/wpapers/s70vortrag/santos3.pdf) and Claude's [note 219](https://github.com/anthropics/crypto-notes/tree/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000219-polyhedron-diameter-bound).

Let $B_i$ be the symbols occurring on both sides of cut $i$ after layer $i$, $P_i$ those seen through layer $i$, and $a_i=|P_{i+1}\setminus P_i|$. Put $N=n-d$.

**Theorem.** At most $N$ cuts have $|B_i|\le d$, and at most $2N$ have $|B_i|\le d+1$. No restriction is placed on the other cuts. Thus length $s-1>N$ forces at least $s-1-N$ cuts with at least $d+1$ persistent symbols.

## A one-bit potential

Call a prefix ready if for every later member $F$, the set $F\cap P_i$ lies in some member of the prefix. Put $D_i=0$ for ready prefixes and one otherwise. Then $D_s=0$ and $D_1\le|P_1|-d$ since an initial layer using just $d$ symbols is a singleton.

After a ready prefix every member of the next layer requires a new symbol by disjointness. With just one new symbol readiness persists. Indeed for $F$ beyond that layer the old part $F\cap P_i$ has an earlier extension, so by connectivity it has an extension in the next layer. Every member there contains the unique new symbol.

If $a_i=0$ and $|B_i|\le d$, the next layer consists of the single set $B_i$. All previously seen symbols used later belong to it, restoring readiness. Hence

```math
\mathbf1_{\{|B_i|\le d\}}\le a_i+D_i-D_{i+1}.
```

For zero starts the prefix must have been unready. For one start use persistence, and for more the inequality is automatic. Summation proves the first bound. Consecutive singleton windows of length $d$ on $1,\ldots,n$ attain it.

## Two consecutive transitions without starts

Consider a maximal run of cuts with $a_i=0$. After its first cut with $|B_i|\le d+1$, all subsequent layers through the end of the run use only these $d+1$ or fewer symbols. There are at most two such transitions. Two distinct endpoint sets on at most $d+1$ symbols share $d-1$, and only those two sets can contain the intersection. Thus no layer can intervene between two of these layers.

If two such transitions occur from cut $i$, readiness holds after them. Write $U=B_i$, necessarily of size $d+1$. Choose a member $A$ of layer $i+1$. For any $F$ beyond layer $i+2$, $W=F\cap P_i$ lies in $U$. If $W\subseteq A$ we are done. Otherwise it contains the unique symbol missing from $A$. Connectivity extends $W\cap A$ to a member $C$ of layer $i+2$. Since $C$ differs from $A$ it contains the missing symbol too, hence contains $W$.

Each nonempty run starts unready, so its qualifying cuts number at most one plus the drop in $D$. Let $p$ count positive transitions. There are at most $p+D_1$ runs. The total drop over runs is at most $D_1+\sum_{a_i>0}(a_i-1)$ by persistence. Adding the $p$ positive transitions thus gives at most $p+\sum_i a_i+2D_1\le2N$ qualifying cuts.

## Larger thresholds

Let $H(b)$ denote the maximum layer count at rank at most $b$ on at most $2b$ symbols. For integers $b\ge k\ge1$ the number of cuts with $|B_i|\le d+k$ is at most

```math
(H(b)+1)\left(1+\left\lfloor\frac{N}{b-k+1}\right\rfloor\right).
```

Start a group at the first such cut $i$ and include subsequent qualifying cuts $j$ until $|P_j|-|P_i|>b-k$, then start afresh. Each new group consumes at least $b-k+1$ starts. Through the last cut $j>i$ in a group the layers from $i+1$ to $j$ use at most $d+b$ symbols. Choose one member at each endpoint. They share at least $d-b$ symbols. Restrict to extensions of the intersection and remove it, preserving all these layers and connectivity. The resulting rank is at most $b$ on at most $2b$ symbols. Hence $j-i\le H(b)$. With $b=2k$ the count is linear in $N$ for fixed $k$.
