# Exact finite encoding of extremal hypergraph numbers

The shared tables from *Every uniform Turán density as an observation cost* also give an exact finite formula with a short query list. Let $\mathcal J$ be any nonempty finite family of $s$-uniform hypergraphs with $s\ge1$, each having at least one edge. Denote by $\mathrm{ex}(m,\mathcal J)$ the largest number of edges of an $s$-uniform hypergraph on $[m]$ containing no member of $\mathcal J$ as a subhypergraph. Take $m$ greater than the largest vertex count in the family.

**Theorem.** There is a shared table with $m+\binom ms$ available binary questions, a number of tasks polynomial in $m$ for fixed $\mathcal J$, and exact optimal prices
$$
 D=m+1,\qquad P=m+\binom ms-\mathrm{ex}(m,\mathcal J),
$$
where $D$ is the adaptive depth and $P$ the number of fixed questions. All baseline vectors are zero. Furthermore the inclusion-minimal sufficient fixed sets correspond bijectively to inclusion-maximal $\mathcal J$-free hypergraphs, and the minimum-size sets correspond to extremal hypergraphs.

## Construction

Use $m$ address questions $x_i$ and one question $y_A$ for each $s$-subset $A$ of $[m]$. Recall the row model. A task of type $H\in\mathcal J$ on $k$ vertices has $k$ distinguished questions indexed by those vertices and a disjoint set of extra questions. Its support is their union. A baseline row is identically zero and admits no flips. The opposite row is one on the support and zero elsewhere and admits $k-s$ flips. Each $s$-set $E$ of vertices indexes one more row, zero if $E$ is an edge and otherwise one precisely on distinguished positions outside $E$. Such a row admits $\max(0,k-s-1)$ flips. All rows allow $s$ visible erasures.

The hidden world consists of one task and one of its rows. Output one index per task, required only to differ from the true row index at the true task. A transcript permits a correct output exactly when for each task at least one row is incompatible with it.

* For each $H\in\mathcal J$ and each injection $\phi:V(H)\to[m]$ include a task with distinguished questions $x_{\phi(i)}$ and extras $y_{\phi(E)}$ for all edges $E$ of $H$.
* Fix one type $H_0\in\mathcal J$ of order $k_0$. Include all tasks of this type with any $k_0$ distinct address questions in any order as distinguished questions and any one remaining address question as the sole extra.

There are at most $\sum_{H\in\mathcal J}m^{|V(H)|}+m^{k_0+1}$ tasks.

## Fixed price

Use the fixed criterion in Section 2 of the companion proof. At least $k+1$ questions of every support of type $H$ must be selected and this suffices. The second class of tasks therefore requires all address questions. The first requires at least one selected $y_{\phi(E)}$ in each copy of each $H$. Consequently the hypergraph whose edges are precisely the omitted $y_A$ labels must avoid $\mathcal J$ and this is sufficient. This proves the fixed formula and both correspondences.

## Adaptive price

Ask all address questions. Every task of the second class already has two rows with no common transcript. For a task of the first class, a transcript common to all rows has only zeros and exactly $s$ erasures, forming the image $A$ of an edge. Indeed the opposite row requires all $s$ erasures on distinguished questions and uses all its flips on the rest. A nonedge row rules out an erased nonedge. Therefore if any task remains unresolved, ask $y_A$. The baseline and opposite rows of every unresolved task reply differently and both have exhausted all errors. This proves $D\le m+1$.

For the reverse bound erase the first $s$ address questions requested and reply zero to everything else, including all extra questions. This is a possible traversal under a baseline row. Suppose a leaf omits some address question $x_j$. Extend the set of erased address positions to an $s$-set $A$ avoiding $j$ using unasked positions. Such an extension is possible since if fewer than $s$ erasures have occurred then every requested address question has been erased. Take a task of the second class with sole extra $x_j$ and with an edge of $H_0$ placed on $A$. The actual transcript is compatible with every row. Its observed distinguished coordinates outside $A$ are at most $k_0-s$ in number, and any nonedge row differs on at most $k_0-s-1$ such coordinates because its indexing set differs from the erased edge. This contradicts a correct leaf.

Thus every address question must be requested on this traversal. If the depth were at most $m$, there would be no extra question $y_A$ requested. Now place an edge of a first-class task on the $s$ erased positions. Once again every row is compatible. This excludes depth $m$ and proves the theorem. $\square$

## Arithmetic form

The multiple-coverage formula from *How many simultaneous probes force a common strategy?* applies with one hypergraph vertex per question. Use as edges the supports $U$ of the tasks, with individual requirements $d_U=k+1$. If supports repeat, keep the largest requirement. Each $d_U\le |U|$ since every task has an extra question. Give the question labels distinct prime square roots, take the product of the multiquadratic fields belonging to these supports, and let each act on its regular representation with multiplicity $2^{N+d_U-|U|}$, where $N=\max_U|U|$.

Let $\Delta$ be the least degree of a number field over which the uniform probe threshold for the annihilator of this represented algebra is at most $2^N$. The formula gives $\Delta=2^P$. Hence in the same construction,
$$
 \mathrm{ex}(m,\mathcal J)=m+\binom ms-\log_2\Delta .
$$
Thus the extremal number can be read equally from a minimum fixed observation set or from the exact least degree needed to reduce a linear obstruction threshold. The polynomial bound above is for the table description. The dimensions of the associated representations are a separate resource.
