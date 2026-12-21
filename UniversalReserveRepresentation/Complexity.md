# The complexity of reusable linear observations

The existence of a reserve is already coNP-complete for one repeatedly requested difference of two variables. The target tests can all be differences on disjoint paths of length at most three meeting only at their terminals. Every cost can have the same total mass as the request. A fixed number of resource coordinates gives a polynomial algorithm even with binary prices and budgets. We give a dimension-sensitive converse and a hierarchy of installation games.

## 1. A single linear demand

Work over the polynomial ring $\mathbb Q[X_w:w\in W]$ of a finite undirected graph with distinct terminals $s,t$. Give each edge $e=ij$ a nonnegative integer vector $v_e$. An edge licenses the observation $X_i-X_j$. The only demand, at budget $u$, is $X_s-X_t$. A reserve must ensure that at every state the edge observations affordable with return generate the demanded polynomial as an ideal. Equivalently, the responder announces a path and the challenger selects one of its edges to charge. This is **individual** affordability with the ability to respond to every choice. The sum of the costs of a path is not charged.

Indeed a path gives a telescoping linear combination, while a disconnection allows a zero-one assignment constant on components and different at the terminals. By [the representation theorem](Representation.md), a reserve exists if and only if

$$
 \text{for every }p\ge0,\quad s,t\text{ are connected by edges with }p\cdot(v_e-u)\le0. \tag{1}
$$

Equivalently every terminal cut has $u$ in the upper convex hull of its edge costs. This is because a graph is connected between the terminals exactly when every such cut has an affordable edge. The price quantifier and cut quantifier are both universal.

## 2. The complexity transition

**Theorem 1.** With variable dimension the problem is coNP-complete, even with one demand, $u=\mathbf 1$, costs in $\{0,1,2\}^d$ of total mass $d$, and internally disjoint parallel paths of length at most three. With fixed dimension it is in P for arbitrary binary costs. Parallel edges are permitted.

**Proof.** A bad cut and a nonnegative vector $p$ with $p\cdot(v_e-u)\ge1$ on the cut certify failure. All strict violations on a finite cut can be scaled to this form. Feasibility is rational linear programming with polynomial bit bounds.

Reduce tautology of a disjunction of conjunctions of at most three literals. This is coNP-complete by negating 3-CNF satisfiability. Give each Boolean variable its own price coordinate and add a reference coordinate zero. For variable $i$ use costs

$$
 v_i^+=u+e_i-e_0,\qquad v_i^-=u+e_0-e_i.
$$

A positive literal is affordable exactly when $p_i\le p_0$, a negative one exactly when $p_i\ge p_0$. For each conjunction put a private chain of its literal edges between the terminals. An empty conjunction has one always affordable edge of cost $u$. An empty disjunction has no chains.

Every truth assignment occurs with strict comparisons by taking $p_0=1$ and $p_i=0$ or $2$. At a tie both signs are affordable. Resolving ties arbitrarily leaves a subset of the available edges. Thus (1) holds precisely for tautologies. No bypass between chains is possible, since a simple terminal path cannot change chains. This proves hardness even though only one reference coordinate trades one unit with a variable coordinate.

For fixed $d$, price zero checks the full graph. Normalize other prices to the simplex $\sum p_i=1$. The hyperplanes $p\cdot(v_e-u)=0$ and the simplex faces cut it into polynomially many cells at fixed dimension. Here is a direct enumeration argument needing no general-position assumption. Start with all feasible relative sign patterns of the coordinates on the simplex. Insert hyperplanes one at a time, retaining the feasible extensions by each of three signs, using linear programming with one common positive slack for strict inequalities. For a dimension-$j$ cell choose at most $d-1-j$ independent defining hyperplanes in the simplex to specify its affine hull. On that hull the remaining proper hyperplanes make at most $\sum_{r=0}^j {N\choose r}$ open regions for $N$ hyperplanes. This last bound follows by induction since a new hyperplane splits at most the number of regions induced on it. The total at each stage is $N^{O(d)}$ with $N$ counting coordinate faces as well. Test connectivity once per sign pattern. $\square$

The same fixed-dimensional algorithm works for **any** polynomial-time upward test on the cheap set, by running it in place of connectivity. This bound is polynomial in bit length, without enumerating the integer reserve states.

## 3. A dimension-sensitive reduction

**Theorem 2.** Given an $n$-vertex simple graph and $k\ge1$, one can construct in polynomial time for $k\le n$ a single demand in dimension $k+1$, with paths of length at most four and costs bounded by $2n+2$, for which **nonexistence** of a reserve is equivalent to existence of a $k$-clique. Thus an algorithm of time $f(d)N^{o(d)}$ on input length $N$ would give one of time $g(k)n^{o(k)}$ for clique.

**Proof.** Use $p_0$ and $k$ ratio coordinates. Require $p_0>0$ and, for $1\le i\le k$,

$$
 0<p_i<np_0,\qquad
 (p_i<hp_0)\ \lor\ (p_i>hp_0)\quad(1\le h<n).
$$

Each displayed strict bound outside a disjunction is a unit clause. Then $p_i/p_0$ is strictly inside one of the $n$ intervals $(a-1,a)$, selecting vertex $a$. For each $i<j$ and ordered pair $(a,b)$ of equal or nonadjacent vertices require

$$
 p_i<(a-1)p_0\quad\lor\quad p_i>ap_0\quad\lor\quad
 p_j<(b-1)p_0\quad\lor\quad p_j>bp_0 .
$$

The exclusions of endpoints make this exactly the prohibition of that pair. Midpoints give prices for every clique.

Each clause of strict tests $\ell\cdot p>0$ becomes one terminal chain with edge costs $v=u+\ell$ and $u=(n+1)\mathbf 1$. The chain fails to connect precisely when its clause holds. Disconnection of all chains therefore realizes the conjunction. All coefficients have absolute value at most $n+1$. There are $O(k^2n^2+kn+1)$ chains, so polynomial encoding overhead preserves the asserted implication. $\square$

The reduction is unconditional. For the familiar conditional lower bound for clique under ETH see the discussion and references in [Atserias, Hard Clique Formulas for Resolution](https://arxiv.org/abs/2601.12503). No separation of classical complexity classes is used to prove either theorem.

## 4. Quantified installations

Before the reserve question, let alternating players set disjoint blocks of Boolean switches. A switch selects exactly one of two settings. A guarded edge of cost $u$ is present just when a specified switch has the stated value. All earlier choices are observed. The reserve must work for the final installed graph. The alphabet bound in the representation theorem even permits the same reserve menu for every successful installation, with policies allowed to depend on the public settings.

**Theorem 3.** Count the final universal price as one block. For $j\ge1$ alternating nonempty blocks ending with this price block, the game is complete for $\Pi_j^P$ at odd $j$ and $\Sigma_j^P$ at even $j$. With an unrestricted number it is PSPACE-complete. The same path and cost restrictions as in Theorem 1 suffice. For a fixed installation and fixed dimension the test returns to P.

**Proof.** Complementary certificates for (1) have polynomial size uniformly over every installation. Thus the final test can use a universal polynomial-length string, treating malformed certificates as harmless. The upper bounds follow by prefixing the setting choices, or by depth-first enumeration in polynomial space.

For hardness start from quantified Boolean truth with the indicated prefix ending universally and a disjunction of conjunctions of width at most three. The restriction on the matrix loses no generality. For a polynomial-time predicate on the blocks, use a polynomial-size Boolean circuit and a three-clause-width encoding of its *failure* with existential gate witnesses. Negate this encoding and put the now universal gate witnesses in the last universal block. This preserves truth for every assignment to the original variables. For unrestricted depth start with quantified Boolean formulas and append a dummy final universal block if necessary.

Replace literals of earlier blocks by guarded edges and literals of the last block by the prices of Theorem 1. For every fixed earlier assignment the same tie argument proves equivalence. Backward induction through the prefix completes the reduction. $\square$

These are classifications of existence of a reusable strategy, not of the cost of printing its entire state table. They concern a restricted repeated resource game. General multi-energy games already have a coNP-completeness theorem [Velner et al.](https://arxiv.org/abs/1209.3234). Here the structural restrictions, the ideal interpretation and the dependence on dimension are part of the statements.

**Provenance of the reduction.** In particular [Velner et al., Lemma 5](https://arxiv.org/pdf/1209.3234#page=9) already use the choice of a clause followed by a literal and a unit transfer between complementary literal coordinates. Theorem 1 uses the same logical pattern. Here all pairs of complementary directions share **one** reference coordinate. The graph encoding the linear ideal is an observation graph, not the state graph of that game. See [unit transfers](Transfers.md) for the consequences of this distinction for reserve size.
