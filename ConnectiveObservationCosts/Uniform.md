# Every uniform Turán density as an observation cost

The extremal cost of a shared table can encode an arbitrary finite family of forbidden uniform hypergraphs. Here the table has one coordinate for each task. All tasks use the same questions and must be handled by one strategy, with a possibly different answer in each table cell.

## 1. Model and result

Fix $s\ge1$ and a nonempty finite family $\mathcal J$ of finite $s$-uniform hypergraphs, each with at least one edge. Write $\pi_m(\mathcal J)$ for the largest edge density of an $s$-uniform hypergraph on $m\ge s$ vertices containing no member of $\mathcal J$ as a subhypergraph. Copies need not be induced. The maximum is nonincreasing in $m$ by random restriction, so let $\pi(\mathcal J)$ denote its limit.

There is one finite question set $Q$ of binary coordinates. A coordinate can be requested at most once on any branch. A possible world consists of a task and a row within that task. The task list is part of the problem description. The world is hidden. An output specifies one row index per task. It is valid at a world exactly when its entry at the true task differs from the true row index. Thus an answer table is possible at a transcript exactly when **every** task has at least one incompatible row. One can choose any such row independently in each cell.

Each task chooses $H\in\mathcal J$ on vertex set $[k]$, $k$ distinct distinguished coordinates $q_1,\ldots,q_k$, and a set $D$ of further coordinates disjoint from those $k$. Its support is $U=\{q_1,\ldots,q_k\}\cup D$. Different tasks may overlap arbitrarily. Each task chooses a baseline vector $z\in\{0,1\}^Q$. Define its rows and their error allowances as follows.

* The baseline row is $z$ with no flips allowed.
* The opposite row complements $z$ on $U$ and permits $k-s$ flips.
* For each $s$-set $E\subseteq[k]$ include a further row. If $E$ is an edge of $H$, use $z$. Otherwise complement $z$ on precisely the coordinates $q_i$ with $i\notin E$. Each such row permits $\max(0,k-s-1)$ flips.

Every row additionally permits up to $s$ visible erasures. All sets and allowances are public. Each task only has $2+\binom ks$ rows, regardless of the number of questions. The number of tasks and the size of the whole answer table are unrestricted.

**Theorem.** A fixed set $R$ suffices exactly when
$$
 |R\cap U|\ge k+1
$$
for each task, using the respective $U,k$. In particular, for fixed supports and orders this law does not depend on which sets are edges.

In contrast, let $P_{\mathcal J}(d)$ be the largest minimum fixed price over finite task lists admitting an adaptive strategy of depth at most $d$. Then
$$
 \lim_{d\to\infty}\frac{P_{\mathcal J}(d)}{2^{d-s}\binom ds}
 =1-\pi(\mathcal J).
$$
Here price counts only distinct requested coordinates. The number of possible outputs and the cost of finding a strategy are outside the charge.

## 2. Which transcripts rule out a task?

Here and below, ruling out a task as an obstruction means excluding at least one of its rows.

If $R$ meets $U$ at least $k+1$ times, then the baseline and opposite rows cannot have a common transcript. At least $k+1-s$ disagreements survive, and the opposite row permits only $k-s$ flips.

If $|R\cap U|\le k$, inject the selected support coordinates into $[k]$, sending each selected distinguished $q_i$ to $i$ and assigning extras to unused vertices. Take any edge $A$ of $H$. Erase all selected support coordinates mapped into $A$ and reply according to $z$ everywhere else. This works for every row. The opposite row has at most $k-s$ surviving disagreements. For a nonedge $E$ its row has at most
$$
 |[k]\setminus(A\cup E)|\le k-s-1
$$
surviving disagreements because $E\ne A$. If $k=s$ there are no nonedges. This proves the fixed criterion.

On all $k$ distinguished coordinates, with no extras, the common transcripts are precisely baseline replies outside an erased edge. Indeed the opposite row needs at least $s$ erasures among these coordinates. If the erased set were a nonedge $E$, its row would still disagree on $k-s$ bits. This observation explains how the adaptive price can see edge structure.

## 3. From an adaptive strategy to a fixed set

Define
$$
 W_j(d)=\sum_{i=0}^{d-1}\binom ij2^{i-j},
$$
with zero terms for $j>i$. It bounds the number of internal nodes with precisely $j$ erased replies on their incoming path.

Take an adaptive strategy of depth at most $d$. On the question labels, padded by as many unused labels as the largest order in $\mathcal J$, choose a maximum-density hypergraph avoiding $\mathcal J$ and permute its labels uniformly. Retain every internal node except those reached with $s$ erasures whose erased labels form an edge of this hypergraph. Let $R$ be the union of all questions at retained nodes.

Suppose $R$ fails the fixed criterion at a task. Use the injection from Section 2, placing dummy question labels at the unused vertices of $[k]$. The resulting injection of $[k]$ into labels takes some edge $A$ of the task to a nonedge of the avoiding hypergraph. Give the baseline replies with erasures prescribed by $A$ as in Section 2. Along this traversal every encountered node is retained. Before all $s$ erasures this is automatic. If all $s$ occur, their labels are exactly the chosen nonedge. Thus the traversal stays within $R$, where the transcript is possible in every row of the selected task. The output at that leaf cannot be valid. This contradiction shows $R$ suffices.

Each node with exactly $s$ erased labels has distinct such labels, so its probability of retention is at most $1-\pi(\mathcal J)$. Taking the expectation gives the finite bound
$$
 P_{\mathcal J}(d)\le
 \sum_{j<s} W_j(d)+(1-\pi(\mathcal J))W_s(d).
$$
Here $W_s(d)\le2^{d-s}\binom ds$, and the sum over smaller indices is $O_s(2^d d^{s-1})$.

## 4. A matching construction from ordinary addresses

Fix $d=m+h$ with $m\ge s$ at least the largest order in $\mathcal J$ and $h\ge1$. The strategy first requests $m$ binary address bits. After an address with exactly $s$ erasures it follows a complete binary tree of depth $h$, taking the reply bit as the branch. Any other address can terminate immediately. Use distinct question coordinates for all internal nodes of all these trees, separate from the address. There are $2^{m-s}\binom ms$ trees. No further erasures are possible in them.

Include every task obtained by the following finite choices.

1. Choose $H\in\mathcal J$, an injection of its $k$ vertices into the $m$ address positions as the distinguished coordinates, and a baseline binary address $x$.
2. For each edge of $H$, erase the corresponding positions of $x$. In the resulting address's tree select one internal node. These node labels, one in each of distinct trees, form the extra set $D$.
3. Extend $x$ to the task's baseline $z$ by setting the ancestor bits leading to each selected node to follow that path. Take zero on any remaining unspecified coordinates.

To see that the strategy works, fix a task. A first-stage transcript common to all its rows must equal the baseline address erased at some edge, by Section 2. The baseline and opposite rows are now out of errors, and their replies agree up to the chosen node for that edge. At this node they disagree. Thus no leaf is reachable by every row of the task. At every leaf and for every task independently choose any unreachable row as that entry in the output table. This gives a correct strategy of depth at most $d$.

For any sufficient fixed set of questions, call an address with $s$ erasures incomplete if its tree has a missing node label. For each binary $x$ on the $m$ positions, form an $s$-uniform hypergraph on these positions whose edges are the sets of positions that yield incomplete addresses when erased from $x$. It must avoid $\mathcal J$. A copy of $H$ would supply a task by choosing one missing node for each of its edges. The fixed set would then contain at most $k$ questions from that task's support, violating the fixed criterion.

Averaging over all $x$ gives incomplete density at most $\pi_m(\mathcal J)$ because each address has exactly $2^s$ uncorrupted completions. Every other tree costs all $2^h-1$ of its coordinates in the fixed set. Hence
$$
 P_{\mathcal J}(d)\ge
 (1-\pi_m(\mathcal J))\,2^{m-s}\binom ms(2^h-1).
$$
Taking $h\to\infty$ with $h=o(d)$ proves the limit. $\square$

## 5. Identical fixed laws can hide different adaptive prices

Fix $k>s\ge2$. Compare a task with a single edge on $k$ vertices to one with all $s$-edges on the same vertices. They have the same world indices, success rule and row budgets. For the same supports they have identical sufficient fixed sets. Yet the limiting constants for the two families differ. A single-edge pattern with isolated vertices has avoiding density zero. For the complete pattern a balanced complete $(k-1)$-partite host with edges meeting each part at most once gives avoiding density at least
$$
 \frac{(k-1)(k-2)\cdots(k-s)}{(k-1)^s}.
$$

In particular take $s=2$ and any integer $b\ge1$. Choose $k-1>2^b$. Use the depth-$d$ construction for the single-edge pattern, then change every task to the complete pattern, keeping all distinguished slots, extras, baselines and row indices. The complete-pattern version has the same minimum fixed price, at least $(1-o(1))2^{d-2}\binom d2$. But every complete-pattern problem of adaptive depth at most $d+b$ has fixed price at most
$$
 \big(1/(k-1)+o(1)\big)2^{d+b-2}\binom{d+b}{2},
$$
strictly less for large $d$. Thus its new adaptive depth exceeds $d+b$ while the original depth is at most $d$. These problems remain solvable since every support has more than $k$ labels. Even the entire family of sufficient fixed sets, with the same underlying questions, acceptance relation and error allowances, does not determine the adaptive price up to a universal additive constant.
