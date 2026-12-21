# Comparing finite optimization problems on sparse instances

We give a criterion for transferring the value of every feasible solution between two finite templates. It also applies when all tests have bounded degree and arbitrarily large incidence girth. The criterion allows repeated symbols in the template even though a test can use each site only once in a constraint.

## Objects and comparison

Fix an integer $r\ge1$ and finite partially ordered sets $L_1,\ldots,L_r$. A template consists of a finite nonempty alphabet $D$, positive profits $p(a)$ and maps

$$
\sigma_k:D^k\longrightarrow L_k\qquad (1\le k\le r).
$$

An instance has finitely many sites and constraints. Each constraint lists an ordered tuple of $k$ distinct sites and a bound $M\in L_k$. A solution labels a subset of the sites. A constraint on fully labeled sites requires $\sigma_k(a_1,\ldots,a_k)\le M$ on their labels. A constraint meeting any unlabeled site is satisfied. The objective is total profit over labeled sites. Write $V_D(I)$ for the optimum. Site degrees count incident constraints. The incidence graph has a vertex for each site and each constraint, with an edge for membership. Forests have infinite girth.

Consider a second template $E$ with the same ordered sets, profits $q$ and maps $\tau_k$. A partial map $f:D\rightharpoonup E$ is admissible if for every tuple in its domain, including all repetitions,

$$
\tau_k(f(a_1),\ldots,f(a_k))\le\sigma_k(a_1,\ldots,a_k).
$$

Use $q_f(a)=q(f(a))$ where defined and zero elsewhere.

**Theorem.** For $c>0$, the following are equivalent.

1. Every instance satisfies $V_E(I)\ge cV_D(I)$.
2. There is a distribution on admissible partial maps with $\mathbb E q_f(a)\ge c p(a)$ for every $a$.
3. For each degree bound $d$ there exists a girth threshold $g_d$ such that the inequality holds on every instance of maximum site degree at most $d$ with incidence girth greater than $g_d$.

Moreover, when the distribution exists, a solution of value $w$ yields a target solution of value at least $cw$ by choosing one map from a fixed finite list. One may take the list to have at most $|D|+1$ entries by Carathéodory's theorem. Distributions compose with multiplication of guarantees by sampling the maps independently and leaving a composite undefined whenever either step fails.

**Proof.** Under condition 2 apply one common map to every label of the solution, dropping labels at undefined values. Every surviving constraint is satisfied by transitivity of the order. The expected score is at least $cw$, so some map does as well. This proves condition 1 and the transfer statement. Condition 1 implies condition 3.

Suppose condition 2 fails. Separate $cp$ from the downward closure of the convex hull of the vectors $q_f$. The closure here is the sum of a compact polytope and the negative orthant, hence closed. A strictly separating linear functional bounded above on this set has nonnegative coordinates. By approximating its coefficients and clearing denominators we obtain integers $m_a\ge0$ with

$$
\delta=c\sum_a m_a p(a)-\max_f\sum_a m_a q_f(a)>0.
$$

Put $s=\sum_a m_a$, $P=\max p$, $Q=\max q$. Choose $0<\epsilon<1$ with $|D||E|Q\epsilon<\delta/3$.

Take $Nm_a$ sites of each type $a$. Place one unary bound $\sigma_1(a)$ on each site. For each ordered tuple of distinct sites of length $2\le k\le r$ independently place a constraint of bound $\sigma_k$ of the type tuple with probability $C/N^{k-1}$, for $N$ sufficiently large. Labeling by type satisfies everything.

For fixed $k$, any $k$ subsets each having at least $\epsilon N$ sites admit at least $(\epsilon N/2)^k$ ordered tuples with distinct sites, by choosing the sites successively. They may be overlapping or identical subsets. The probability that none of the tuples gets a constraint is at most $\exp(-C(\epsilon/2)^kN)$. Choose $C$ large enough that $C(\epsilon/2)^k>ks\log 2$ for each such $k$. The union bound over at most $2^{ksN}$ choices shows that with probability tending to one all these products contain a constraint.

The expected sum of site degrees is at most $KN$, where $K=s+C\sum_{k=2}^r k s^k$. Fix any desired girth $g$. The expected number of incidence cycles of length at most $g$ is bounded independently of $N$. Indeed a simple cycle using $j$ distinct constraints of lengths $k_i\ge2$ uses $j$ successive linking sites. After these are chosen, at most $\sum_i(k_i-2)$ further site slots remain. Including the bounded choices of positions, there are $O(N^{\sum_i(k_i-1)})$ possibilities and each has probability $C^j N^{-\sum_i(k_i-1)}$. This counts even cycles of length four. Unary constraints cannot belong to a cycle.

By Markov's inequality we can have the product property, total degree at most $4KN$ and at most $\sqrt N$ short cycles simultaneously for large $N$. Delete one site per short cycle and every site of degree greater than $d$, dropping the constraints incident with any deleted site. At most $\sqrt N+4KN/d$ sites are removed. Choose $d$ independently of $g$ so that $4cPK/d<\delta/3$. The product property still holds for subsets of surviving sites of size at least $\epsilon N$, because any tuple entirely within them survives. The remaining instance $I$ satisfies

$$
cV_D(I)\ge cN\sum_a m_a p(a)-cP(\sqrt N+4KN/d).
$$

Take any target solution. For each type choose a highest-profit target label used at least $\epsilon N$ times on that type, leaving the map undefined if no such label exists. The product property and the unary constraints show this map is admissible, including when a tuple uses the same type repeatedly. At most $|D||E|\epsilon N$ labeled sites use infrequent labels. Therefore

$$
V_E(I)\le N\max_f\sum_a m_a q_f(a)+|D||E|Q\epsilon N.
$$

The strict gap implies $V_E(I)<cV_D(I)$ for large $N$. We have the same degree bound for every prescribed girth, contradicting condition 3. This completes the proof.

## Conversions

**From zero-error coding.** Given a graph $G$, use its nonempty independent sets as letters, scored by size. For the binary signature take value zero when the two sets are disjoint with no edges between them, and one otherwise. The order is $0<1$. Use a trivial unary signature. A graph $X$ gives one bound zero per edge in either orientation. Solutions correspond exactly to independent sets in $G\boxtimes X$ by taking their fibers over sites, with an empty fiber for an unlabeled site. Conversely every instance reduces to such a graph by ignoring vacuous constraints and merging duplicate edges. Thus the same comparison applies to arbitrary auxiliary graphs.

**With interfaces.** Each vertex $v$ may carry a set $S_v$ of resources from a common finite set. Use the unary signature $\bigcup_{v\in A} S_v$ for an independent set $A$, with inclusion order. Unary masks now restrict available resources at individual sites. The binary signature can likewise record all jointly consumed resources or forbidden ordered pairs of ports as a subset of a finite set. An admissible map automatically respects every future restriction stated using these masks. Positive profits can be summed over each fiber.

**To weighted set packing.** Make one vertex for each site-label pair, of weight the letter profit. Forbid pairs of distinct labels at the same site, and forbid every tuple of vertices violating an instance constraint. The solutions are precisely the independent sets of this hypergraph. When the arity is at most two, discard unary-forbidden vertices and introduce one resource per remaining conflict edge. Give each vertex the set of its incident resources and one private resource. Two items intersect precisely when they conflict. This gives an exact bijection preserving all feasible profits in ordinary weighted set packing. Conversely the intersection graph of any weighted set family is encoded using one letter per item, a unary singleton mask enforcing the designated letter at each site, and a constant binary signature one with bound zero on intersecting pairs.

**Scope.** The criterion compares optimal values and transfers feasible solutions. It need not preserve counts or recover a preimage of a given target solution. The high-girth conclusion concerns existence of tests. The argument gives no efficient construction of small separating instances.

Related methods include [Kun's sparse incomparability construction](https://arxiv.org/abs/0706.1701), [Mezei, Wrochna and Živný on partial homomorphisms and strong overcasts](https://www.cs.ox.ac.uk/standa.zivny/publications/mwz23talg-preprint.pdf), and the [relative fractional independence number of Alipour, Gohari and Taziki](https://arxiv.org/abs/2307.06155).
