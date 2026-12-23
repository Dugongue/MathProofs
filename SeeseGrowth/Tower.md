# Sharp Busy Beaver growth from finite interpretations

Use ordinary MSO on finite simple nonempty graphs, with vertex and vertex-set variables. Expand set equality extensionally. Let $\mu_q(G)$ be the least order of **any** finite graph agreeing with $G$ to quantifier rank $q$. For a nonempty class $\mathcal C$ put $R_{\mathcal C}(q)=\max_{G\in\mathcal C}\mu_q(G)$. Write $W_{\mathcal C}(q)$ for the analogous maximum of minimum clique-width. These minima may be attained on different graphs.

Fix a universal machine on finite binary programs with a one-way infinite tape, a left boundary, an end marker for the input and an initial nonhalting state. Let $B(n)$ be the maximum running time of halting programs of length at most $n$, zero for the empty maximum. Use ordinary simulation with a self-delimiting compiler for fixed routines and their data, so a routine on a word of length $l$ and an integer $k$ takes $O(l+k+1)$ program bits. Write
$$
 T_0(x)=x,\qquad T_{i+1}(x)=2^{T_i(x)},\qquad L(k)=T_{k+1}(k).
$$

**Theorem.** For every class and all sufficiently large $k$,
$$
 W_{\mathcal C}(k)\le R_{\mathcal C}(k)\le B(L(k)).
$$
If a fixed ordinary MSO transduction of $\mathcal C$ gives every finite graph, then for some constant $c$ and all sufficiently large $k$,
$$
 B(L(k)) < W_{\mathcal C}(k+c)\le R_{\mathcal C}(k+c).
$$
Thus even minimum width has the full growth rate up to an additive shift of logical rank. Transductions allow fixed finite copying and finitely many unary parameters. Formula length is unrestricted.

## Counting types and replacing width by size

With at most $k$ variables in total, a quantifier-free type costs at most $a=C(k+1)^2$ bits for the atomic diagram. To encode one more level store that diagram and the two bitmaps of attainable previous types for extension by a point or a set. The variables in scope are fixed by the recursion. This gives the [finite type test](../SeeseTensors/Envelopes.md) and characteristic sentences of the indicated rank without deciding finite realizability.

Put $s_0=a$, $s_{i+1}=a+2\cdot 2^{s_i}$. These bound the description lengths, padding as needed. For $a\ge 4$ we have $s_i+2\le T_i(2a)$ by induction. A program with $k$ and a description searches finite graphs in increasing order of size for a match, then takes at least that size in further steps. For a realized type it halts. Its length is at most $O(s_k+k+1)$, less than $T_k(2^k)=L(k)$ for sufficiently large $k$. This proves the upper estimate. Each graph on $m$ vertices has clique-width at most $m$ by separate labels.

There is a computable function $P(q,w)$ bounding the size of some rank-$q$ representative whenever one with clique-width at most $w$ exists. Work on the signature with $w$ labels. Relabeling and complete joins of distinct labels preserve rank-$q$ equivalence by quantifier-free substitution. Disjoint union preserves it by playing the point and set game separately in each summand, splitting every set move into its two restrictions. Let $N(q,w)$ bound the number of labeled types by the same finite recursion. In an expression with a minimum number of nodes realizing the required uncolored type, no root-to-leaf path has two equal labeled types. Replacing the upper subtree by the lower one would preserve the root type. Arity is at most two, so $P(q,w)=2^{N(q,w)+1}$ suffices. Take running maxima so that $P$ is nondecreasing. In particular
$$
 R_{\mathcal C}(q)\le P(q,W_{\mathcal C}(q)).
$$

## Encoding many bits in very little depth

For every binary program $p$ of length at most $L(k)$ there is a sentence of rank at most $k+c_0$ on graphs. If $p$ halts after $t$ steps there is a finite model. Every finite model certifies a halting run of $p$ and has at least $t+1$ vertices. The construction uses a constant number of initial set quantifiers followed by a first-order formula. The constant $c_0$ is independent of $p,k$.

First use a fixed finite relational signature. Give finite linear orders of times and tape positions. Binary predicates on time and position encode the symbol, with one optional machine state at the head. Require one symbol per cell, one head per time, the initial configuration, and a halting final configuration with no earlier halt. For each adjacent pair of times require the transition table. Specifically for each state and scanned symbol require the written symbol at the old head, the new head and state at the indicated same or consecutive position, and unchanged symbols at all other positions. Prohibit a missing required successor, and implement the machine's left boundary rule. First, last and consecutive are first-order tests in the two orders. These fixed conditions have constant rank. They force the displayed run by induction over the time order. A halting run can be displayed by using sufficiently many positions.

To specify the initial symbols give the positions individually testable addresses. Use a child relation and a binary relation $D$ from descendants to ancestors. At depth $k$ with a path $x_0,\ldots,x_k$ in scope the $k$ bits $D(x_k,x_j)$ for $0\le j<k$ give $2^k$ mutually exclusive quantifier-free descriptions. At depth $j<k$ a description specifies **a subset** of all next descriptions. For each next description include the positive or negative test
$$
 \exists y\ (\mathrm{Child}(x_j,y)\land
      \mathrm{Description}(x_0,\ldots,x_j,y)).
$$
Take their conjunction. Distinct subsets give mutually exclusive descriptions even on malformed structures. Every description is realizable with the given distinct ancestors by a fresh tree with one child for each included description and the prescribed leaf bits. Thus the root has $L(k)$ possible tags of rank $k$. There is no need to enforce that every model uses genuine trees.

Use distinct root tags for the letters of $p$. Require the first position to have the first tag, each used tag to occur exactly once among the positions, and each next tag to be on the immediate successor. Require the indicated bits there at time zero, the end marker immediately after the last used tag, and blanks beyond it. For an empty input start with the end marker. This takes a conjunction of assertions each having only constantly many nested quantifiers beyond the tag. Arbitrarily long conjunctions do not add quantifier rank.

To use simple graphs, color disjoint sorts for individuals, relation tuples and their ordered ports. The relation on a pair of individuals is witnessed by a tuple vertex connected to them via its two differently colored port neighbors. Use distinct tuple colors for the finitely many binary relations. Unary relations are extra marks. Every finite structure has such an encoding, and even a malformed encoding defines definite relations. Quantify the colors once. This adds only a constant depth to the formulas. Time elements remain distinct individual vertices.

## From programs to minimum width

Fix a transduction with $a$ copies producing all graphs. Pulling back these sentences adds a constant $c_1$ to their rank. Each first-order quantifier expands into a finite Boolean combination over copy choices with one point quantifier. Atomic tests use the fixed interpretation formulas. The constant number of outer set variables each use at most $a$ set variables. Quantify advice and enforce any domain conditions. One may always symmetrize and remove loops. A satisfying input of order $m$ therefore certifies a run of length at most $am$. If a run halts, some input satisfies its pullback.

Take a longest halting program of length at most $L(k)$. Build a program containing it and $k$ as data. Simulate it, count its time $t=B(L(k))$, then run for more than
$$
 a P(2k,t)
$$
steps and halt. This routine has length $O(L(k)+k+1)$, at most $L(k+1)$ for large $k$. Use tags at depth $k+1$. The resulting pulled back sentence has rank at most $q=k+1+c_0+c_1\le 2k$ eventually. It has a model in the class. If that model had a rank-$q$ equivalent graph of width at most $t$, pumping would give a model of order at most $P(2k,t)$, contradicting the run length. This proves the claimed minimum-width bound.

## Consequence for parity logic

For the logic allowing parity tests on vertex sets, **every** class of unbounded clique-width satisfies the same lower bound for the corresponding least representatives.

Unbounded clique-width gives unbounded rank-width by [the rank tree argument](../SeeseTensors/Cuts.md). By [Geelen, Kwon, McCarty and Wollan, Theorem 1.1](https://arxiv.org/abs/1909.08113), every fixed circle graph occurs as a vertex-minor. Take the circle graph with disjoint terminal chords and one chord between their small arcs per pair from [the pair construction](../SeeseBoundaries/Logic.md). Its induced incidence with the terminals permits any graph by selecting a subset of the pair chords. The final adjacency after local complementations is readable using fixed unary marks for coordinate changes and parity tests for the original adjacency map, as proved in [the pivot calculation](Pivots.md). Deletions can be postponed. This supplies a fixed transduction in parity logic with arbitrary finite outputs.

The counting and pumping arguments still apply. Include parity bits of set variables in the atomic diagrams and add them modulo two in disjoint unions. The computation sentences themselves use no parity. Only their pullback uses it. Removing this last use on general high-width hosts remains open here. The qualitative parity case is classical, see [Courcelle and Oum](https://doi.org/10.1016/j.jctb.2006.04.003).
