# Simultaneous simulation by finite tensor networks with shared variables

A single diagram must work in every one of finitely many domains. We give a finite test returning all minimal resource vectors even when arbitrary topology and arbitrarily many hidden variables are allowed. The comparison retains multiplicities up to any chosen threshold.

## 1. Finite representation

Fix finitely many environments $i$ and sorts $s$. Sort $s$ has a nonempty finite domain $D_{is}$ in environment $i$. Each symbol $R$ of a finite library has ordered input sorts and a nonnegative integer table $R_i$ in every environment.

A diagram $Q$ has an ordered list of distinct boundary variables, finitely many private variables, and a finite multiset of atoms on variables of matching sorts. A variable may occur arbitrarily often, even twice in one atom. Unused variables are permitted. Empty products are one. Pins and equality predicates must be supplied explicitly.

For an integer $K\ge1$ use the semiring $S_K=\{0,1,\ldots,K\}$ with addition and multiplication truncated at $K$. The map $n\mapsto\min(K,n)$ respects both operations, including multiplication by zero. Thus for boundary assignment $a$ and private assignments $b$ the table

$$
Q_i(a)=\min\left(K,\sum_b\prod_{A\in Q} A_i(a,b)\right)
$$

can be evaluated by truncating at every step or only at the end. With Boolean primitives, $K=1$ gives existential conjunctions and $K=2$ distinguishes zero, one and multiple witnesses. A cap above all desired counts tests exact multiplicity.

Give each atom symbol and each private variable sort a finite menu of costs in $\mathbb N^d$. Combine costs by addition on consumable coordinates and maximum on reusable ones. Write $\star$ for this operation. Each occurrence selects one entry for all environments. Empty menus forbid use. A reusable unit coordinate per symbol records its presence. Consumable unit coordinates record multiplicities.

Given desired tables $T_i$ over $S_K$ on one boundary, write $C(T)$ for the upward set of budgets sufficient for a single diagram realizing them simultaneously. Put

$$
m_i=\sum_a T_i(a),\qquad P_s=\prod_i |D_{is}|^{m_i},\qquad L=\max(1,\lceil\log_2 K\rceil).
$$

Let $c_s$ count distinct columns of boundary variables of sort $s$ evaluated on all pairs $(i,a)$ with $T_i(a)>0$. This counts one empty column when the list is empty and that sort has a boundary variable. Without such a variable put $c_s=0$.

**Theorem 1.** Every realization admits a replacement at no greater cost with at most $P_s-c_s$ private variables of each sort and at most $L$ occurrences of each identical atom, including its ordered argument list. The entire Pareto frontier of $C(T)$ is effectively obtainable with realizing diagrams.

**Proof.** At each pair $(i,a)$ retain distinct positive-weight private assignments until their integer weights first sum to at least $T_i(a)$. Take none at zero. At an unsaturated entry this keeps every contributing assignment. At saturation it retains enough to preserve saturation. At most $T_i(a)$ assignments are needed because each positive summand is at least one.

Concatenate these full assignments over all environments and boundaries. Each variable of sort $s$ gives a column with at most $P_s$ possibilities. Boundary columns coincide precisely when they agree on every positive pair, since each such pair occurs at least once.

Replace each private variable matching a boundary column by one such boundary variable of its sort. For every other private column keep just one representative. Never identify distinct boundary variables, even if their columns agree. This substitution of arguments uses no equality predicate. Remove the substituted private binders.

At any boundary, private assignments in the smaller diagram inject into the originals by copying representatives. Weights are unchanged. Thus each new integer sum is at most the old one. All retained assignments are in the image and stay distinct. Their weight already forces the required clipped entry. This proves the first bound.

After substitution reduce more than $L$ identical atoms to $L$. Values zero and one are unchanged under positive powers, and every value at least two already saturates at exponent $L$. The semiring homomorphism gives equality through all products and sums. Each surviving item can keep its old price.

Use canonical names for each permitted number of variables. Enumerate atom multiplicities through $L$ and finite price menus, test the tables and keep the minimal costs of successful diagrams. The reductions prove completeness even with zero prices. $\square$

A list of permitted clipped counts per entry can be handled by taking a finite union over allowed tables. The proof assumes unrestricted sharing. It need not preserve tree shape, bounded variable degree or a requirement that each index occur exactly twice. With signed factors the injection could remove cancellations.

## 2. A transversal formula for Boolean primitives

Fix canonical variables within Theorem 1's bounds. For each $(i,a)$ choose a set $W_{ia}$ of exactly $T_i(a)$ distinct private assignments. Discard a choice if such a set does not exist. An atom is admissible if it is true on every marked assignment across all environments.

For every unmarked $b$ at a boundary with $T_i(a)<K$, form an edge consisting of all admissible atoms false on $(i,a,b)$. At saturated boundaries form no edges. The vertices of this hypergraph are the admissible atoms.

**Theorem 2.** Take each inclusion-minimal transversal, charge its atoms and all declared private variables using the menus, and take upward closure. The union over the finite choices of variables and rows is exactly $C(T)$.

**Proof.** A transversal retains every marked assignment and kills every unmarked one where an exact count is needed. At saturated entries marked assignments already suffice. Conversely compress a successful diagram and mark the requisite number of successes per entry. Its atoms are admissible and hit every edge. Deleting to a minimal transversal cannot increase cost. The empty edge family has the empty transversal and an empty edge has none. $\square$

A second transversal gives removal. At fixed budget record the optional permissions used by each successful choice and discard supersets. A deletion disables simulation exactly when it hits every remaining support. An empty successful support makes removal impossible. If the desired table itself changes across finitely many observation regimes, intersect each region with the corresponding upward set before taking the union. That union need not be upward closed.

For example on bits let unary predicates $P,Q$ be the zero test and the constantly true test respectively in the first environment, with roles reversed in the second. The desired output is the unary zero test in both. Each environment alone needs one occurrence. The common diagram needs both predicates because losing either makes all predicates constantly true somewhere. Their conjunction succeeds.

## 3. Cross-domain replacement

Consider signatures $A,B$ with common exposed sorts in each environment. Restrict to legal symbols and require each exposed sort allowed for private binding in the source to allow private binding in the target. The target may have extra hidden sorts. A local translator supplies one fixed $B$-diagram for each $A$ symbol. Plug the argument variables into its distinct boundary ports and allocate fresh private variables on every use. Old variables retain their identities. Fixed bijections between differently named exposed domains are allowed by pulling tables back along them.

**Theorem 3.** A local translator preserving the clipped boundary tables of every finite source diagram in every environment exists exactly when every source symbol's table family is attainable in the target. Local translations compose. Mutual translation gives identical attainable boundary tables on common sorts when both translations cover all symbols and can transport all internal sorts.

**Proof.** For necessity test one atom on distinct free ports. For sufficiency fix all old variables. Summing over new private variables factors by occurrences because their binders are disjoint. The result is the old product in $S_K$, even where old variables are repeated. Sum over old private variables. For composition apply the second substitution to each diagram of the first. $\square$

Suppose one implementation per symbol must serve a finite workload indexed by $j$, with $n_{jR}$ occurrences of symbol $R$ and fixed overhead $h_j$ for old variables. Let $F_R$ be the minimal prices of Theorem 1. Correct local translation within per-diagram budgets $b_j$ is possible exactly when a single choice $f_R\in F_R$ per required symbol satisfies

$$
h_j\star\mathop{\star}_{R} f_R^{\star n_{jR}}\le b_j
\qquad\text{for every }j.
$$

The zeroth power is zero. Necessity follows by lowering each price to a minimum. Sufficiency uses the recorded implementations. The comparison requires local correctness on every atom, even if the workload alone tests fewer outcomes. With fixed libraries the expansion has linear structural size.

At $K=2$ with Boolean source and target primitives, a satisfying source assignment has exactly one extension through the fresh variables, while an unsatisfying assignment has none. Thus ordinary integer solution counts are preserved even above two. This stronger conclusion uses the symbol tests. Equality of saturated global counts alone cannot imply it.

## 4. Sharpness and the cost of uniformity

Take one sort and pairwise coprime integers $p_1,\ldots,p_t\ge2$. Environment $i$ has domain $\mathbb Z/p_i$, a unary pin at zero and the directed edge relation $v=u+1$. Write $M=\prod_i p_i$ and $r=\lfloor M/2\rfloor$. The unary target is the indicator of $r$ modulo $p_i$ in each environment.

**Theorem 4.** Exactly $r$ private variables and $r$ binary atoms are necessary and sufficient, attained together with one pin and unique lifts for every cap. In particular the variable bound $M-1$ is tight within a factor of two even for a library of two symbols.

**Proof.** In the undirected graph on variables connected by successor atoms, the component containing the free variable must have a pin. Otherwise translating the component by one gives a second accepted value. Choose a simple path from a pin to the free variable. Its signed displacement $d$ counts forward steps minus backward steps. Every environment has a satisfying assignment at the required boundary, so $d\equiv r$ modulo all $p_i$, hence modulo $M$. Thus $|d|\ge r$. The path needs at least $r$ edges and as many private vertices. A directed path of that length from a pinned zero attains both bounds with unique values at all internal vertices. $\square$

Each environment separately needs at most $\lfloor p_i/2\rfloor$ steps by choosing the shorter orientation. Taking many primes exhibits a multiplicative size cost for one uniform implementation. The product bound is attained exactly for one environment on $N$ elements with a pin at the start of a directed path and the target at its last vertex. Indeed take a satisfying assignment at the last vertex. If no variable of its component takes the value zero, the component has no pin and can be shifted down by one, violating the specification. Otherwise a simple path from a variable taking value zero to the free variable has signed displacement $N-1$ without wraparound. The pinned forward path realizes the bound with unique lifts. The repetition bound is also sharp at caps greater than one for a singleton domain with one unary primitive of weight two and target $K$, since $m$ occurrences give weight $2^m$ before clipping.

## Relation to earlier methods

The column argument is related to the canonical witness matrix of [Trevisan, Sorkin, Sudan and Williamson](https://people.csail.mit.edu/madhu/papers/1996/gadgets-journ.pdf) for approximation gadgets. Unique primitive positive definability is studied by [Lagerkvist and Nordh](https://arxiv.org/abs/1906.07031). The specific combination treated here uses one syntax across different finite domains, clipped nonnegative tensor weights, exact count requirements below saturation, and mixed consumable and reusable prices. The proofs assume no general equivalence between local substitutions and unrestricted polynomial-time reductions.
