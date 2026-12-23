# Simultaneous optimal choices with one distinguished vertex

**Theorem.** Fix a class of finite graphs of bounded clique-width, possibly with finitely many unary colors. Fix an ordinary vertex-set MSO formula $\varphi(x,Y_1,\ldots,Y_m)$ with one individual query variable and a tuple of set variables. For each graph give every vertex $v$ an arbitrary cost $c_v(\sigma)$ for each possible local membership vector $\sigma\in\{0,1\}^m$. Costs can be in any totally ordered abelian group. They need not be given in the vocabulary. Minimize
$$
 \sum_v c_v\big([v\in Y_1],\ldots,[v\in Y_m]\big)
$$
subject to the formula, separately for every $x$, with the same cost tables for all queries.

There are fixed MSO formulas with finitely many unary parameters giving **simultaneously** an optimal tuple for each feasible $x$. That is, for some common assignment of the parameters the binary predicate $P_j(x,v)$ reports membership in the chosen $Y_j$ for the query $x$. Infeasible queries may return empty tuples. The formulas need neither numerical comparisons nor counting predicates. The theorem guarantees existence of the advice, without a test that advice respects the external costs.

For example an external priority order can specify a lexicographic minimum over choices of sets by taking a lexicographically ordered product of integer groups. A choice of individual points can be required by singleton constraints. Compare [Gima, Extending Courcelle's Theorem with Optimality Predicates](https://arxiv.org/abs/2608.20175) on logical predicates for optimal cardinality and algorithmic model checking. Here the conclusion concerns the uniform description of a family of externally optimized answers by ordinary MSO.

## Tree presentation

Use the origin-preserving decomposer of [Siebertz, Theorem 2.2](https://arxiv.org/abs/2611.36387). It supplies a rooted expression tree of fixed alphabet with unordered joins of possibly unbounded arity. Its leaves correspond to the graph vertices. Pull the formula back to this tree, marking the query leaf and writing an unknown membership vector at every leaf. The grammar of the expression is fixed, and adjacency can be read by tracking labels up to the least common ancestor. Unary parameters on any extra copies translate back to finitely many unary parameters on the input. The empty graph is immediate.

We use a finite deterministic bottom-up tree automaton for the pulled-back condition whose transition at a node depends only on its letter and the counts of child states truncated at a fixed $t\ge 1$. For completeness, one can use the MSO types of rooted trees at the quantifier rank of the sentence with all free labels made part of the alphabet. There are finitely many by induction on rank. Equivalent rooted subtrees can be substituted by the MSO game, answering set moves separately in each subtree. For the truncation assertion, for $r$ rounds keep counts of child types at rank $r$ equal up to a threshold. A point move in a fresh component singles out a matching component, leaving the other counts truncated at the next lower threshold. Keep each such paired component separately thereafter with its local game, remembering the child root. A set move splits each still unpaired type into finitely many expanded types at rank $r-1$. Every expanded type realized on one side is attainable in any component of that original type on the other side by the local game. Match small counts exactly and large counts to at least the lower threshold, distributing any excess to one large type. Thus at each stage a threshold larger than the maximum number of possible expanded types times the next threshold plus one suffices. Take the maximum also over all possible added labels up to the original rank, starting with threshold one at rank zero. The node itself is matched identically. This proves the transition assertion.

## A bounded table for omitting one child

Write $Q$ for the state set and $k=t|Q|$. At an internal node let $w_i(s)$ be the minimum cost for child $i$ to yield state $s$ with no query in its subtree. Unattainable pairs are forbidden. For any prescribed truncated count vector consider the task of minimizing the total child cost with that vector. Also allow one child to have been omitted and its state supplied externally, counted toward the same target but with its cost excluded.

Each unsaturated state must receive exactly its prescribed count, and each saturated state must receive at least $t$. Subtract the supplied occurrence if there is one, rejecting an excess on an exact count and flooring a lower bound at zero. Regard these requirements as at most $k$ mandatory slots. Other assignments can use only saturated states.

Store at each child its cheapest attainable saturated state as a default, if one exists. Children without a default must take slots. If there are more than $k+1$ such children then no omission can help. Otherwise mark them individually with bounded tags. For each slot state $s$ mark at most the first $k+1$ children having a default and an attainable $s$, in increasing order of
$$
 w_i(s)-w_i(\text{default at }i).
$$
Ties are resolved arbitrarily. These marks can be stored for every truncated vector with a fixed palette. No child has two parents.

An optimum, when feasible, can fill all slots using just the marked children. Indeed after designating the mandatory occurrences all others can revert to their defaults. If an unmarked child occupies a slot, at most $k-1$ better or equally good marked candidates can occupy other slots, and at most one is omitted. A free marked candidate can therefore replace it without a cost increase. Iteration proves the assertion. Consequently a plan assigning the other children is described by a finite tag specifying the count vector and the marked exceptions to the default rule. This conclusion is uniform even when the omitted child varies arbitrarily.

## Storing answers for all query leaves

For each node and attainable state without a query below it store a minimum-cost subtree assignment by local choices. At a leaf this is just its membership vector. At an internal node use the plan above without omission, choosing an optimal truncated count vector producing the state. Store only the tag, with the child marks as above.

For each nonroot node $u$ and state $s$, consider the exterior problem of filling everything outside its subtree so that placing state $s$ at $u$ leads to acceptance. The exterior has no query mark, as the query will be inside $u$. No realization of $s$ inside is needed to pose this problem. At the root the exterior costs are zero for accepting states and undefined otherwise. At the parent of $u$, minimize over the other children and the resulting parent state, adding the minimum exterior cost of that parent state. The omitted-child table applies with $u$ omitted and $s$ supplied. Thus for every $u,s$ it suffices to store on $u$ the resulting parent state and one finite plan tag or an infeasibility flag. The actual costs are never stored.

At each possible query leaf choose its local vector by minimizing the sum of its own cost with the exterior cost at its resulting state when marked. Store that choice or infeasibility on this leaf. All tags in this construction are simultaneous. By substitution of optimal subtree and exterior solutions they yield optimal answers.

To read the answer for a particular $x$, use unary sets to mark the finite states on the path to the root starting at the stored query choice. The exterior tags determine the parent states and direct all off-path children to the prescribed states. Within those subtrees use the ordinary no-query tags recursively. Every instruction is a local MSO test since a plan uses only child marks, defaults and the supplied state. The instructions uniquely determine the leaf vectors for correct advice. Quantifying such a run and testing the desired leaf bit gives the predicates $P_j$.

## Elimination consequence

Suppose a host transduces graphs of unbounded clique-width with adjacency $A$, together with a fixed finite list of background graphs of bounded clique-width on the same vertex domain, all with fixed formulas and bounded copying. The background graphs may be different from the graph being eliminated.

Assume on each instance some external linear order and matrices $U,W$ satisfy the following.

* $U$ is unit upper triangular in that order, and every row support is of bounded size or individually MSO-orderable on the host with local unary parameters.
* $(UA)_{ij}=W_{ij}$ whenever $i$ is earlier than $j$.
* The supports of the two rows indexed by $i$ are outputs of optimization queries as in the theorem with query point $i$ on the background graphs. Use one fixed formula for each of a fixed number of optimizations, each on one background graph. For this assertion require uniqueness of the optimized outputs, or require the two preceding conditions to hold for every combination of optima. Other quantified witness sets need not be unique.

Then the host MSO-transduces all finite graphs. Indeed the theorem supplies simultaneous MSO descriptions of the two matrices. Their bipartite encodings with named sides have bounded clique-width by preservation under MSO transductions, since each output comes from a bounded-width background. If the two outputs are obtained by the same optimization they can be read together with the same advice. The [linear description theorem](../SeeseOrders/Equivalence.md) applied to these bipartite encodings gives the needed graphs of the linear maps by restricting inputs to one shore and outputs to the other. The copy correspondences are available. For the cross-child join convention, the contribution table at a least common ancestor includes the join performed there. For $i$ earlier than $j$, the support of row $j$ of $U$ is entirely later than $i$, so
$$
 (UAU^\top)_{ij}=(WU^\top)_{ij}.
$$
Apply the [simultaneous elimination theorem](../SeeseElimination/Lift.md). This permits arbitrarily large menus and unbounded deletion lengths. The order is used only in the mathematical identity. No assumption is made that every successful elimination can be implemented by such optima.

## Limits of external choice

The theorem fails for two distinguished query points even on pure finite sets. Require a singleton subset of the two points and give distinct costs to singleton choices by vertex. The unique minimizing answer defines a strict total order on distinct pairs. No fixed finite unary advice can do so on arbitrarily large sets, since two points sharing all unary labels can be exchanged by an automorphism. The pure sets are nonuniversal by bounded clique-width. Likewise an arbitrary prescription of one target per single query can fail to be representable even when every target is allowed. Prescribing a single directed cycle of length equal to the domain size would exclude all transpositions for sizes greater than two. Hence the existence of independent external choices alone does not imply universality. The common objective in the theorem is a substantive restriction.
