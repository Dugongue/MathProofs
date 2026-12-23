# A forward cut test using only adjacency

Consider externally arranged disjoint supplied blocks $V_0,\ldots,V_m$ with individual names. For each consecutive pair take a binary matrix $A_i$ with rows in $V_{i+1}$ and columns in $V_i$. The single-entry predicate is supplied from a fixed finite menu of ordinary MSO formulas. Parameters may be chosen separately on every pair. Define
$$
 k=\min_{S_0=V_0,\ S_m=\varnothing,\ S_i\subseteq V_i}
 \sum_{i=0}^{m-1}\operatorname{rank}_{\mathbb F_2}
             A_i[V_{i+1}\setminus S_{i+1},S_i].
$$

**Theorem.** If $\min(k,m)$ is unbounded, the common ordinary MSO theory of the host is undecidable. The quantitative size conclusion of [the counter theorem](Counters.md) holds. This uses neither bounded clique-width of the individual interfaces nor tests for the linear actions of the matrices.

The forward cut differs from the [undirected cut](Linking.md). It counts only crossings from the chosen side to the opposite side in the direction of increasing layer number. Using just the rank of each entire matrix would be insufficient. For example, one map can carry the first half of its input onto the first half of the middle block, and the next can read only the second half. Choosing the first half in the middle makes both crossing ranks zero.

## Compatible coordinate sets

There are sets $U_i\subseteq V_i$ of size $k$ such that every $A_i[U_{i+1},U_i]$ is nonsingular. We include the argument for this linear information flow fact.

Work over the rational function field over $\mathbb F_2$ with independent indeterminates for every diagonal entry of matrices $D_i$ on $V_i$. Define $P_0$ to be the identity on $V_0$, $P_{i+1}=A_i D_i P_i$ and $f_i(X)=\operatorname{rank}P_i[X,V_0]$. Thus $f_0(X)=|X|$. We claim
$$
 f_{i+1}(X)=\min_{Y\subseteq V_i}
 \left(\operatorname{rank} A_i[X,Y]+f_i(V_i\setminus Y)\right).
$$
By the minor expansion for a product, the left side is the largest size of a set simultaneously independent in the columns of $A_i[X,V_i]$ and the rows of $P_i$. Indeed the intermediate index sets give different monomials in the fresh diagonal variables. The two minors on a common independent set can be made nonzero by choosing suitable outer indices. The right side is the two-matroid intersection formula of Edmonds.

Here is the needed linear proof of the formula. Call the two vector systems 1 and 2 on a common ground set $E$. Let $I$ be a maximum common independent set. Outside $I$, call elements addable in system 1 sources and those addable in system 2 sinks. Draw an arc from $x\in I$ to $y\notin I$ if swapping $x$ for $y$ preserves independence in system 1, and in the reverse direction for system 2. A shortest source-to-sink path would have form
$$
 y_0,x_1,y_1,\ldots,x_l,y_l .
$$
In system 1 only $y_0$ on the path can be a source. For $j\ge1$ the expansion of $y_j$ in $I$ has nonzero coefficient on $x_j$ and zero coefficients on $x_i$ for $i<j$, since otherwise an arc shortens the path. Thus replacing all the $x$ by $y_1,\ldots,y_l$ preserves independence by triangularity, and $y_0$ adds one more dimension. The reverse path gives the same conclusion in system 2 with $y_l$ adding the extra dimension. This contradicts maximality, including when $l=0$.

Let $R$ be the reachable set from the sources. Every outside element of $E\setminus R$ not in $I$ is spanned in system 1 by $I\setminus R$, since a nonzero coefficient on a reachable member would give an arc. Every element of $R$ not in $I$ is spanned in system 2 by $I\cap R$, since it is no sink and all its exchange arcs stay reachable. Hence the sum of the system 1 rank on $E\setminus R$ and the system 2 rank on $R$ equals $|I|$. Every such sum bounds common independence from above by partitioning a common independent set. This proves the formula.

Unfolding the recurrence from $f_m(V_m)$ gives the stated minimum, initially with an extra term $|V_0\setminus S_0|$ allowing arbitrary $S_0$. Enlarging $S_0$ to $V_0$ raises the first matrix rank by at most that extra term. Thus $f_m(V_m)=k$. Expand a nonzero minor of order $k$ through the whole product. At least one sequence of index sets gives a nonzero product, proving the compatible coordinate assertion. The indeterminates are used only to establish existence.

## Thinning without parity

Fix a desired length $t\ge1$. The [matrix matching argument](Terminals.md) gives a finite threshold $g(s)\ge s$ such that any $g(s)$ distinct columns on a common row set yield a matching of size $s$ on restrictions, by fixed formulas and unary marks. Indeed the argument for distinct rows applies to the transpose.

Choose $m\ge t$ with $k$ at least the $t$-fold iterate of $g$ at $t$. Start with $U_0$. At the first interface extract a matching of size at least the $(t-1)$-fold iterate, into $U_1$. The points reached there still give distinct columns toward $U_2$ by nonsingularity. Continue through $t$ steps. Each thinning keeps only the corresponding matched predecessors at earlier steps. Previously constructed matchings can always be restricted after interpretation, retaining their original advice. At the end there are $t$ points on each layer and locally supplied bijections between successive selected sets.

Mark the selected points simultaneously by their union, possible by disjointness. For each step the advice defining a bijection may use the whole ambient graph and need only be chosen locally at that step. The [direct example in counter verification](Counters.md) now gives an adequate sequence for every $t$. This proves the theorem.

## Variable descriptions

For a description budget $d$, allow all block and entry predicates of rank at most $d$ with at most $d$ unary parameters and at most $d$ tagged copies in the displayed representation. Take names and sites on copies of individual input vertices. Let $F(d)$ be the supremum of $\min(k,m)$ on the host with these budgets, allowing a fresh entry predicate on each pair. If $F$ has no computable upper bound then the host has no computable upper bound on minimum representative sizes.

To prove this, a putative size bound gives a decidable envelope containing the host by [finite reflection](../SeeseGrowth/Escape.md). At fixed $d$ there are effectively finitely many candidate tests up to equivalence by the finite type recursion. If the envelope had unbounded values at this $d$, one block description would work with the finite menu of entry predicates, contradicting the theorem. For a requested $l$ one can test whether $l$ steps with $k\ge l$ exist by existentially choosing the names and all advice separately and testing universal cuts. A sum of ranks at least $l$ is a finite disjunction over allocations of $l$ among the steps, using nonsingular minors for the required lower bounds. Longer sequences with the same lower bound can be truncated to $l$ steps since extending a prefix cut by empty sets adds no cost. Thus a search for the first failed $l$ terminates on the envelope and supplies a computable bound. This proves the assertion.
