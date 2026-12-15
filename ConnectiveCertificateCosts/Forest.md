# The exact number of plays needed to refute a strategy on a forest

A participant chooses one action at each possible view. Repeated occurrences of a view must receive the same action. When each participant has finitely many views and finitely many actions, the hidden plays themselves can still form an infinite set. How many actual plays are needed to prove that no response tables work?

Let $V$ be a finite set of table variables and let variable $v$ have a nonempty finite action set $D_v$ of size $d_v$. A **scope** $e$ is a subset of variables checked together. Take a finite set $\mathcal E$ of distinct nonempty scopes. A play may forbid any number of tuples on any of these scopes. A table in $\prod_{v\in V}D_v$ must avoid every forbidden tuple. Conditions on an empty scope can be handled first, since one play forbidding the empty tuple already refutes every table.

Write $H(\mathcal E,d)$ for the largest possible size of a smallest collection of refuting plays, over all losing games with these scopes and domains. Set $H=0$ for the empty family. This is a worst-case statement for arbitrary rules. Restrictions on legal plays or payoffs can lower the bound.

## 1. Classification by partitions of the action sets

Assume the incidence graph on variables and scopes, with edges for membership, is a forest. Choose a nonempty subfamily $T\subseteq\mathcal E$ whose incidence graph on the used variables $V(T)=\bigcup_{e\in T}e$ and the scopes of $T$ is connected. At every $v\in V(T)$ partition the actions into nonempty parts indexed by its incident scopes in $T$,
$$
 D_v=\bigsqcup_{e\in T: \ v\in e} D_{v,e}.
$$
For every $e\in T$ forbid precisely the tuples in $\prod_{v\in e}D_{v,e}$. No other tuples are forbidden.

**Theorem 1.** These constructions give exactly the inclusion-minimal families of forbidden scope-tuples that prevent a table. Consequently
$$
 H(\mathcal E,d)=\max_{T,n}\sum_{e\in T}\prod_{v\in e}n_{v,e},
 \qquad n_{v,e}\ge1,\qquad\sum_{e\in T: \ v\in e}n_{v,e}=d_v,
$$
where the parts have integer sizes and the maximum uses the connected subfamilies above.

**From tables to partitions.** Take a minimal family of forbidden tuples. Its active scopes $T$ have connected incidence graph, since otherwise one independent component already prevents a table. Write $B_e$ for the nonempty set of forbidden tuples at $e$.

Remove one scope vertex $e$ from the active tree. For each $v\in e$ let $D_{v,e}$ be the actions at $v$ extendible to a valid table on its resulting component. Every part is nonempty, since removing all the prohibitions at $e$ restores a table. These components are independent. Thus every tuple in the product of their parts must be forbidden at $e$. Conversely, deleting any one forbidden tuple at $e$ admits a table using that very tuple, by minimality. Its entries must be in the indicated parts. Hence
$$
 B_e=\prod_{v\in e}D_{v,e}.
$$

Fix $v$. If an action at $v$ belongs to none of its parts, it avoids all prohibitions at all incident scopes. For every other variable in each incident scope choose an extendible action on the branch away from $v$. Those branches are disjoint and exhaust the remaining variables of the tree. Combining their tables gives a contradiction. The parts therefore cover $D_v$.

If an action lies in $D_{v,e}$, it extends on the component remaining at $v$ after removal of $e$. For any other incident scope $f$, the other entries of $f$ in that extension must lie in $D_{u,f}$ for $u\in f\setminus\{v\}$. Avoiding $B_f$ forces the action at $v$ outside $D_{v,f}$. Thus the parts are disjoint.

**From partitions to tables.** In any proposed table, each variable points to the unique incident scope whose part contains its action. There must be a scope to which all incident variables point. Otherwise every scope could point back to a variable that did not choose it. The resulting directed graph would have one outgoing edge everywhere and no directed two-cycle, impossible on a finite tree. The selected scope detects a forbidden tuple.

Now delete one forbidden tuple on scope $e$. Root the tree at $e$. Give its adjacent variables the entries of the deleted tuple. Every other variable chooses any action from its part pointing toward the root. Each scope other than $e$ has a parent variable pointing elsewhere, so its prohibition is avoided. This proves minimality.

**Actual plays.** Even when there are infinitely many plays, the union of their forbidden scope-tuples is finite. In a losing game choose a minimal losing subfamily of these tuples and retain an actual play witnessing each one. These plays already prevent a table. Conversely, take one play per forbidden tuple of a maximizing construction and impose only that prohibition on the play. Every play is indispensable. This proves the formula for $H$.

This lower bound occurs with one hidden integer and linear integer payoffs. Take one participant per variable, with no observed signals. Index the plays by consecutive legal integers and give each scope one rule. For each local action tuple the rule excludes exactly the integer indexing its prohibition, or excludes nothing if the tuple is allowed. Thus the bound on actual plays remains sharp in that language. For a given game with multiple views per participant the upper bound applies after identifying repeated table entries and combining equal scopes.

## 2. A packing formula and a matching formula

For fixed $T$ let $\deg_T(v)$ count incident active scopes. Ignore subfamilies with $\deg_T(v)>d_v$. Write $s_v=d_v-\deg_T(v)$ for the surplus at $v$. There is a maximizing partition in which each variable assigns all its surplus to one of its incident scopes, with one action in every other part. Indeed when all other parts are fixed the objective is linear in the parts at $v$. Starting at a maximizer, move all surplus to one part with largest coefficient. Doing this once per variable preserves optimality.

For each subset $A$ of size at least two contained in some active scope give it weight
$$
 w(A)=\prod_{v\in A}(1+s_v)-1-\sum_{v\in A}s_v.
$$
The optimum at $T$ is
$$
 |T|+\sum_{v\in V(T)}s_v+
 \max_{\mathcal M}\sum_{A\in\mathcal M} w(A),
$$
where $\mathcal M$ ranges over collections of pairwise disjoint such subsets. In fact group variables by the scope receiving their surplus and expand each product. The nonsingleton groups give a packing with exactly this extra weight. Conversely assign each packed set to a containing scope and direct every remaining surplus arbitrarily. Adding variables or merging disjoint groups cannot decrease total extra weight, since all additional product terms are nonnegative. This proves both inequalities.

For pair scopes the active tree is an ordinary tree on $V(T)$ with edge set $T$. The formula reduces to
$$
 \sum_{v\in V(T)}d_v-|T|+
 \max_{\text{matchings }M\subseteq T}\sum_{uv\in M}
 (d_u-\deg_T(u))(d_v-\deg_T(v)).
$$
Indeed the allowed packed subsets are exactly edges and their weights are the displayed products. For binary variables an active tree has maximum degree two, hence is a path. One active edge requires four prohibitions. A path on $n\ge3$ vertices requires exactly $n+1$, since only its leaves have positive surplus and they are nonadjacent. The exact worst-case play count for a binary pair forest containing an edge is therefore the larger of four and one plus the number of vertices of a longest path. In a star this is always four, regardless of the number of leaves.

## 3. Conditioning and a sharp direct product

For any set $S\subseteq V$, form the residual scopes $e\setminus S$, combining duplicates. Retain the empty scope if it occurs and give a family containing it the maximum of one and the bound for its nonempty scopes. This convention is exact since a minimal losing family using an empty-scope prohibition has only that prohibition. Denote the resulting family by $\mathcal E-S$. Then even without acyclicity,
$$
 H(\mathcal E,d)\le\left(\prod_{v\in S} d_v\right) H(\mathcal E-S,d|_{V\setminus S}).
$$
Fixing the actions on $S$ leaves a losing game for every choice, or else an extension would solve the original game. For each choice retain the witnessing plays of that residual game. Their union refutes every table. Whenever removal of $S$ leaves an incidence forest, the right side is given explicitly by the preceding formulas.

**Equality for shared variables.** If $S$ is contained in every scope then equality holds, for arbitrary residual incidence structure. For each assignment on $S$ take a separate copy of a largest minimal losing family of residual tuples, adjoining this assignment to each forbidden tuple in that copy. Every global table fails in its own copy. Removing one prohibition allows a valid residual table for that copy and the fixed assignment avoids all other copies. This proves sharpness. In particular, if the scopes have a common intersection $S$ and otherwise disjoint nonempty private sets, the count is
$$
 \left(\prod_{v\in S}d_v\right)\max_{e\in\mathcal E}\prod_{v\in e\setminus S}d_v.
$$
The residual scopes are independent, so one of them must fail by itself.

These are obstruction sizes in numbers of legal plays. An observation purchase changes the table variables and scopes. Its cost requires a separate comparison of the resulting games.
