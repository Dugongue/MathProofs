# Recovering balance without a determinant test

A supplied matrix is a bipartite graph on two named sorts with an ordinary vertex-set MSO entry test, fixed finite copying and unary parameters. All chosen parameters may be specified externally. A bijection between the shores need not follow edges.

## Balancing a square matrix of bounded width

**Lemma.** For every width bound there is an ordinary MSO formula with unary advice supplying a bijection of the two shores of every square nonsingular binary matrix of that clique-width bound.

Use the ordinary MSO expression decomposer with leaf origins of [Siebertz, Theorem 2.2](https://arxiv.org/pdf/2611.36387). In the resulting bounded-label tree, each subtree and each union of children of any node has uniformly bounded cut-rank $b$ in the bipartite graph. Indeed the exterior of the parent distinguishes only boundedly many labels, and the edges between different children are determined by the cross-label table. One may increase $b$ to account for both contributions.

In a set of leaves with $p$ rows and $q$ columns, the $p$ rows are independent. They have rank at most $q$ on internal columns, so their rank towards exterior columns is at least $p-q$. Interchanging shores proves that the absolute imbalance is at most the cut-rank. Thus at a join the total of the positive child imbalances is at most $b$ by taking the union of the positive children. The absolute total of negative imbalances is at most $b$ as well.

Match opposite unmatched leaves at each join until only the surplus remains. At most $2b$ unmatched leaves arrive at any join, even of unbounded arity. This operation has a bounded unary encoding. Place at most $b$ outgoing slots on each node, each named by its node and slot number. Assign arriving slots distinct numbers in $1,\ldots,2b$ at the parent, recorded on the child. The parent table pairs incoming numbers or forwards them into numbered outgoing slots. Leaves supply a single slot, and at the root none remains. All these finite tables use unary marks, pulled back along the bounded copies of the tree. Connectivity through the links of the slots gives the matched pairs by MSO. The empty matrix needs no slots. $\square$

For the resulting formula define $\operatorname{Bal}(U,V)$ by existentially guessing advice on the indicated submatrix and checking that the formula gives a bijection. It is sound for equality of sizes on **all** matrices and complete on the bounded-width nonsingular ones. No procedure to recognize nonsingularity is used.

## A block test

Let $M$ be a supplied square matrix admitting a perfect matching $f$ from rows to columns. Temporarily identify each column $f(u)$ with its row $u$ and draw the arc $u\to v$ when $M[u,f(v)]=1$. Its strongly connected components, together with their matched columns, give the balanced Dulmage–Mendelsohn blocks. This is the perfect matching case of the [classical decomposition reviewed by Bérczi, Iwata, Kato and Yamaguchi, page 7](https://arxiv.org/pdf/1612.08828). For completeness, an edge from row $u$ to $f(v)$ belongs to some perfect matching exactly when $u,v$ are in the same component. An alternating cycle gives the change of matching, and conversely two perfect matchings differ by alternating cycles. The connected components of the allowed edges are thus the same blocks independently of $f$.

**Theorem.** If $M$ is nonsingular and its individual diagonal blocks have uniformly bounded clique-width, their partition and a bijection of the shores can be supplied by ordinary MSO. Neither a matching nor a block order has to be supplied. Off-diagonal blocks are unrestricted.

In fact it suffices that a perfect matching exists and there is a single local bijection formula giving the following certificates. For every diagonal block $B$ and nonempty subset $V$ of its columns there are rows $U$ in $B$, each seeing $V$, with a certified bijection from $U$ to $V$ on the restricted matrix. Certificates need only exist separately and use parameters local to that submatrix.

In the nonsingular case, triangular block order gives nonsingularity of every diagonal block. The columns $V$ in that block are independent there. Select a row basis on $V$ and apply the lemma to the resulting square submatrix. Width is inherited under restriction, so these certificates exist with a single formula.

**Proof of recovery.** For a forbidden column $c$, call a column set $D$ closed if $c\notin D$ and there are no row and column sets $U,V$ with all the following properties.

* $V$ is nonempty and disjoint from $D\cup\{c\}$.
* Every row in $U$ sees $V$ and all its neighbors lie in $D\cup V$.
* $\operatorname{Bal}(U,V)$ holds.

Everything here is an ordinary MSO test. Take the intersection of all such closed sets by a universal set quantifier. We claim it is exactly the union $D_0$ of column blocks **not** reaching the block of $c$ in the component digraph, with length-zero reachability allowed.

First $D_0$ is closed. Its blocks are successor closed. Any row with mate in $D_0$ has all its neighbors there, so no such row can occur in a proposed $U$. The mates of $U$ therefore lie in $V$ and exhaust it by certified equality. The vertices corresponding to $V$ have all successors in $D_0\cup V$. They cannot reach the forbidden column, contradicting disjointness from $D_0$.

Conversely take any closed $D$. Process blocks of $D_0$ in reverse topological order. When all strict successor blocks are included, let $V$ be the columns still missing from the current block. If nonempty, the local certificate gives appropriate rows $U$ there. All neighbors outside $V$ are in $D$, contradicting closure. This proves the claim without presuming that an arbitrary closed set respects the blocks.

The complement of this intersection, with $c$ varying, defines reachability on column blocks. Mutual reachability gives equality of blocks. Each row sees its matched column and all other columns it sees lie in reachable blocks. Hence its own block is the unique one among its neighbor blocks reaching all the others. This recovers both shores of each block.

Finally apply the local certificate to the whole column side of each block. Equal sizes force the entire row side. The parameters can be pooled on disjoint blocks and the formula relativized to the queried block. The union is the required bijection. $\square$

## From blocks to terminals

Take a supplied matrix with rows $X\cup I$ and columns $Y\cup I$ for disjoint sorts $X,Y,I$. One may mark a square restriction on possibly different internal row and column subsets. If its size is $|I|+s$ and it satisfies the block test, the supplied bijection gives a matching of size at least $s$ between restrictions of $X,Y$.

Follow the bijection from each retained input through the internal copy links while possible. A path from an input cannot enter a cycle by injectivity. Paths cannot merge. If $i$ internal rows are missing then at most $i$ paths stop at missing rows, while the number of retained inputs is $s+i$. Thus at least $s$ reach outputs. Directed reachability is MSO by quantifying closed sets.

Consequently if arbitrarily large terminal sets have the property that every sufficiently large disjoint pair of subsets admits such a marked restriction with surplus exceeding any prescribed bound, using fixed entry and certificate formulas, the host is universal by [terminal synchronization](../SeeseTransfer/Terminals.md). Thresholds may depend on the desired surplus. This includes the balanced minimal linkages of [the flow proposition](Flow.md) when their mixed diagonal blocks have a common width bound. The argument only needs the matching matrix, so bounded changes of vocabulary by fixed transductions are allowed.
