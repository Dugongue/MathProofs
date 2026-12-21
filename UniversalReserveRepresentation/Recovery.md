# How many distinct implementations does an observable operation need?

Allow an inventory to enable both construction rules and tests of the result. More inventory can expose a previously invisible error. The minimum work required to realize a target can therefore rise even though no construction rule was removed.

We prove a representation theorem with a sharp size invariant. Given the entire success diagram of one target, count the longest chain along which an affordable solution fails a later test before the next chosen success. The work budget may change between successes. This length is exactly the least number of distinct implementing behaviours in a finite presentation of the diagram. For independently budgeted conjunctions the lengths add with one unit of overlap. Even inspecting every fixed-work slice separately can miss an arbitrarily large length.

These are mathematical statements about finite presentations. A change in the set of available tests changes the specification of correctness. The results concern substitution under those tests and give no automatic classification of time complexity for arbitrary programs.

## 1. Programs, tests and observability

Let inventory $x\in\mathbb N^p$ and work allowance $c\in\mathbb N^q$ be ordered coordinatewise, with zero allowed. Inventory is reusable. Work is consumed. Fix finitely many finite nonempty sorts and a finite signature of total operations between them. Programs have a common finite input tuple of variables, may duplicate or ignore variables, and are finite trees. Constants are nullary operations. Use freely available input projections. Each production has an inventory threshold and a work vector. Combine thresholds by coordinatewise maximum and work by addition over occurrences. Several productions may have the same table.

A test is a typed term with a single occurrence of the output hole, additional ordinary variables, and a visible readout of its root. The available test operations and readouts have inventory thresholds and may be distinct from the program operations. All assignments of the free variables are allowed. Tests are uncharged against the program work allowance. A test may be arbitrarily long. All finite test terms satisfying the inventory constraint are allowed. Require program operations to be available as context operations when invoking congruence under program composition below.

Fix a target table $g$ with the chosen inputs and one output sort. At $(x,c)$ a successful program must be available within these bounds and agree with $g$ on every input under every test enabled at $x$. The choice of program can depend on $(x,c)$, but has to precede the choice of test and input. Write $S$ for the set of successful points.

**Observation lemma.** At each stock, equality under all tests is the largest family of equivalences on the sorts respected by the enabled test operations and refining the kernels of all enabled readouts. It is effectively recoverable. At fixed input type any replacement by a pointwise equivalent table is sound in all enabled enclosing terms, including terms with repeated uses, provided the enclosing operations are among the test operations.

**Proof.** If two values agree under every test, plug them into one slot of an enabled operation with arbitrary other arguments supplied by fresh variables. Any distinguishing outer test would now distinguish the original pair. Change one argument at a time to obtain compatibility. Every compatible family refining the readout kernels gives agreement by term induction. Starting with the readout partitions, split pairs separated by an elementary one-slot translation followed by a previously known distinction. Each split is witnessed by a test. Finiteness gives termination and stability gives compatibility. Replacing repeated uses one at a time gives the final assertion. This is semantic substitution. Accounting for the number of copies remains necessary for work bounds. $\square$

Call two program tables the same behaviour if they are pointwise equivalent with all tests enabled. This is a global identification. In particular distinguishable tables cannot be identified merely because they agree on a small inventory. Count only behaviours successful somewhere. The minimum below ranges over all presentations of the same success diagram, with the same inventory and work coordinates. The target and the hidden sorts may vary. This is a representation size, not the size of a generating signature.

## 2. Recovering all recipes and all removals

For a set $A$ write $\uparrow A$ for its upward closure. Use $\downarrow A$ dually. Indicate the ambient coordinates by the arguments of the sets. For each behaviour $f$ let $P_f$ be the minimal pairs of inventory and work realizing it, and $D_f$ the minimal inventories enabling a test and an input that distinguish it from $g$.

**Theorem 1.** These antichains are effectively obtainable with witnesses. They give the exact equality

$$
 S=\bigcup_f \left(\uparrow P_f\ \setminus
       ((\uparrow D_f)\times\mathbb N^q)\right).
$$

Conversely every finite union of this form occurs, even with only nullary programs and unary readouts, with at most one implementing behaviour per summand.

**Proof.** For each sort, the tables on the fixed input tuple form a finite set. Keep, for each table, a list of undominated cost pairs. Initialize with projections and constants. Close under operations evaluated pointwise, maximizing all required inventories and adding the work vectors including the root work. Discard dominated pairs for the same table. Every stored pair has a derivation. Monotonicity of the two cost laws shows that for every derivation, some retained pair eventually lies below its cost. For an explicit finiteness argument, in any derivation with the same typed table twice on one branch, replace the upper subtree by the lower one. Inventory and work cannot increase. Thus every minimal pair has a representative with branch length at most the total number of typed tables, counting nodes. Equality of tables here is literal, so this argument works even without congruence of program operations.

There are only finitely many different inventory thresholds for tests. Clip each coordinate at the maximum appearing in these thresholds, using zero for an empty list. Apply the observation lemma on the resulting box. For each table compare it with $g$ on every input. Failure persists at higher inventories since tests remain available. Grouping tables by all-tests equivalence is safe since any test available at a smaller stock is available at the largest stock. Take the minimal recipe pairs in each group. Its distinguishing inventories are common to the group. The displayed formula now follows.

Conversely, make one hidden value $v_i$ per summand and an additional target value $*$. For each minimal pair of that summand supply a constant program returning $v_i$ at this threshold and cost. For each forbidden threshold supply a Boolean readout enabled there that returns one exactly on $v_i$. Give $*$ no program. Use the empty program input tuple. All other readouts return zero on $v_i$ and on $*$. Readouts are terminal observations. There are no other operations except the constants and no test can compute a new hidden value from the hole. Thus precisely the asserted points succeed. Possible identifications of values with identical behaviour only reduce the count. $\square$

The same argument applies whenever a different construction formalism supplies finite lists of minimal costs per boundary table. For example, finite relations can be the hidden values, each entire relation being one state. The tree pruning bound concerns the stated program model only.

**Exact removals.** For Boolean inventories on a permission set $I$, start from $I$ and delete $K$. At fixed work $c$, success is equivalent to the existence of $f$ and $(A,b)\in P_f$ with

$$
 b\le c,\qquad A\cap K=\varnothing,\qquad
 K\cap B\ne\varnothing\quad\text{for all } B\in D_f.
$$

This is a finite test for all successful and unsuccessful deletions, including their inclusion-minimal members. For a chosen affordable recipe, the least successful deletions are the minimal transversals of $\{B\setminus A:B\in D_f\}$ on $I\setminus A$. An empty edge forbids success. Minimize across recipes. To destroy all solutions one must, for every affordable recipe, either hit its support or leave an entire distinguishing support intact. Equivalently intersect the corresponding finite unions of Boolean intervals and retain the minimal elements. If tests are fixed, discard permanently incorrect tables first. The remaining destruction rule is exactly transversal of the recipe supports. With varying tests, hitting all recipes that were correct *before* deletion is insufficient.

For example let a free program have value $u$, and a program requiring $a$ have value $v$. A test requiring $b$ singles out $u$ against both $v$ and the target. At $\{a,b\}$ only $v$ works. Removing $a$ destroys success. Removing $b$ as well restores it via $u$.

## 3. The sharp number of behaviours

Call a set clipped if membership depends on finitely capped coordinates, that is, on $(\min(x,X),\min(c,C))$ for fixed vectors $X,C$, with componentwise minima. Say that $S$ is upward in work when $(x,c)\in S$ and $c'\ge c$ imply $(x,c')\in S$.

On successful points define the relation

$$
 (x,c)\prec(y,d)
 \quad\Longleftrightarrow\quad
 x\le y\quad\text{and}\quad
 \exists z\in[x,y]\quad (z,c)\notin S.
$$

The second work vector $d$ is unrestricted. Let $h(S)$ be the maximum number of points in a chain, with the empty height zero.

**Theorem 2.** A diagram has a finite presentation as above exactly when it is clipped and upward in work. For every such diagram, the minimum number of successful behaviours is $h(S)$. A longest chain and a presentation attaining its length are simultaneous certificates. For nonempty $S$, the minimum total number of values of the output sort in a nullary-program presentation is $h(S)$ under the persistence criterion below, and at most $h(S)+1$ in general. The exact target-value criterion is given below.

**Proof.** Theorem 1 gives clipping and upward closure in work. The relation is irreflexive. It is transitive because the first failing interval is retained when the endpoint moves upward. Clipping maps any witnessing interval into the corresponding clipped interval, preserving success and failure. Thus a chain remains strict in the finite box. Conversely chains in the box are already chains in the full diagram.

Suppose one behaviour succeeded at both ends of a strict comparison. Its first recipe remains affordable at $(z,c)$. Its success at the second endpoint implies no distinguishing test at $z$, since $z\le y$. This contradicts failure. Each chain therefore forces as many behaviours as it has points.

For the converse work in the clipped box. Partition the successful points by the maximum length of a chain ending there, as in Mirsky's theorem. Each class $A$ is an antichain for $\prec$. Let $\pi A$ denote its inventory projection. Its entire enlargement

$$
 L_A=(\uparrow A)\cap ((\downarrow\pi A)\times\mathbb N^q)
$$

inside the box still lies in $S$. Indeed if $(z,e)$ lies there, some $(x,c)\in A$ has $x\le z,\ c\le e$, and some $(y,d)\in A$ has $y\ge z$. Incomparability for $\prec$ implies $(z,c)\in S$. Increasing work gives $(z,e)\in S$. The complement of the permitted inventory downset in the box is an upset. Use its minimal elements as forbidden thresholds and use the minimal points of $A$ in ordinary product order as recipe thresholds. Lifting these thresholds to the full orthant gives exactly the inverse image of the box layer under clipping. The layers cover $S$, so Theorem 1 gives the matching presentation. $\square$

**Target-value criterion.** In the clipped box let $T$ consist of successful points $(x,c)$ such that $(y,c)$ succeeds for every $y\ge x$. These points are maximal for $\prec$, but the converse can fail. If a failure above $x$ occurs without any subsequent success at any work, there may be no strict successor. Accordingly the exact criterion uses the defining upward persistence of $T$, not maximality alone. A presentation with $h(S)$ total output values exists exactly when $h(S\setminus T)$, measured by the **restriction of the original order**, is less than $h(S)$.

To see this, every recipe returning the target value itself is correct at all larger inventories at its original cost. Hence only points of $T$ may use it. The remaining points require distinct other values along any chain. Conversely $T$ is upward in both coordinates and can all be represented by recipes returning the target itself. Partition the remaining points by their restricted ranks and apply the same enlargement argument inside the original $S$. If the criterion fails an extra value is necessary and sufficient. For the empty diagram use a target sort with one value and no programs.

## 4. Independent products

**Theorem 3.** If $S,T$ are nonempty finitely presented diagrams with separate inventory and work coordinates, then

$$
 h(S\times T)=h(S)+h(T)-1.
$$

Here the minimum is over all presentations of the conjunction, allowing a joint choice of implementation. Requiring a Cartesian product of the original algorithms is a different constraint.

**Proof.** Concatenate a longest chain in $S$ with the first point of a longest chain in $T$ held fixed, and the chain in $T$ with the last point in $S$ held fixed. Count the joining point once. For the reverse bound let $r_S,r_T$ be the longest-chain ranks at successful points. In a strict product comparison, inventory increases weakly in both factors and the intermediate failure occurs in at least one factor at its original work. Rank rises strictly in that factor. In the other factor rank cannot decrease, because every strict predecessor remains a strict predecessor when the inventory endpoint is enlarged to another successful point, whatever its new work. Thus $r_S+r_T-1$ increases strictly. Its range proves the bound. $\square$

In particular $n$ independent copies require exactly $1+n(h(S)-1)$ behaviours after redesign. For a single shared inventory parameter the lower-bound chain need not lift. Intersecting $S$ with itself on the same inventory and work coordinates leaves $S$ unchanged.

**Separation of all fixed-work slices from the joint problem.** On one inventory and one work coordinate let $S_m$ require $c\ge 1+\min(x,m-1)$ for $m\ge1$. Every nonempty fixed-work slice is an initial segment or the whole line. Each such slice by itself needs only one successful behaviour. Yet the successful points $(i,i+1)$ for $0\le i<m$ form a chain of length $m$, using the next inventory endpoint as failure at the old work. Clipping inventory at $m-1$ gives the matching upper bound. This also shows why recording only the existence of some solution at each inventory can miss arbitrarily many indispensable changes of implementation.

## 5. Consequences for translation

Suppose two presentations are related on all inventories and work budgets by

$$
 (x,c)\in S\quad\Longleftrightarrow\quad
 (\alpha(x),\beta(c))\in T,
$$

where $\alpha$ is isotone and $\beta$ depends only on work. Every strict comparison maps to a strict comparison using $\alpha(z)$ at the same translated work $\beta(c)$. Thus $h(S)\le h(T)$. The same proof allows $\beta(x,c)$ if it is nondecreasing in inventory for each fixed work and $T$ is upward in work. Indeed failure at a larger translated work implies failure at the old one. Bidirectional translations of this kind preserve height.

There is also a constructive statement. Given a translation as above with computable coordinates and a finite target presentation, pull its recipe and test certificates back along the translation. At a successful source point this supplies a target recipe valid against every enabled target test. If an exact table translation is required, apply Theorem 1 directly to each primitive table at its prescribed input type. When the chosen table is pointwise equivalent under all enabled enclosing operations, replacement at each node preserves the readout by congruence. A tree macro duplicating a child charges its construction again. For a constructor cost $b$, child costs $c_i$ and input occurrence numbers $m_i$, the resulting work is $b+\sum_i m_i c_i$. In particular a linear macro using each input at most once and costing no more than the original constructor gives a work-nonincreasing substitution on trees. Comparisons of success regions alone make no claim about such uniform syntactic replacement or its time complexity.

## Relation to earlier results

The observation quotient uses the classical context congruence for tree automata, as in [Comon and collaborators, *Tree Automata Techniques and Applications*](https://inria.hal.science/hal-03367725). The chain partition is the elementary rank proof of L. Mirsky's *A dual of Dilworth's decomposition theorem*, American Mathematical Monthly 78 (1971), 876–877. At fixed work, separated runs of success on a chain are related to alternation in [Canonne, Grigorescu, Guo, Kumar and Wimmer, *Testing k-Monotonicity*](https://arxiv.org/abs/1609.00265). The comparison used here keeps the old work at an intermediate failure while letting the next successful work change freely. The sharp count and its independent-product law concern this joint order. All the arguments above are included to specify exactly which assumptions are used.
