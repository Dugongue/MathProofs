# Finite 3-SAT tests for a computable size schedule

Write $G\equiv_q H$ for agreement on all ordinary vertex-set MSO sentences of quantifier rank at most $q$. Graphs are finite, simple and nonempty. Use $q_i=5i+4$ and terminal tests $H_i$ from [the cut lemma](Cuts.md). For a nondecreasing positive integer sequence $b$ put
$$
 \mathcal E_b=\{G \mid \forall i\ge1\ \exists F,\quad |F|\le b_i,\quad F\equiv_{q_i}G\}.
$$
Representatives need not be induced subgraphs.

**Reflection.** If $G\in\mathcal E_b$, $|F|\le b_n$ and $F\equiv_{q_n}G$, then $F\in\mathcal E_b$. Up to $n$ it inherits the required representatives by transitivity. At later indices it represents itself. Similarly a graph of size at most $b_n$ meeting the earlier tests automatically belongs to $\mathcal E_b$.

Consequently every computable $b$ gives a class with decidable common MSO theory. Given a sentence of rank $r$, choose $q_n\ge r$ and inspect all graphs of size at most $b_n$ meeting the earlier tests. A counterexample anywhere reflects into this finite list.

Conversely any class with decidable common theory is contained in some $\mathcal E_b$ with computable $b$. At a fixed rank there is an effective finite list of candidate types, each specified by one sentence. Ask the decider for the negation of each specifying sentence to identify realized types. For each realized type search finite graphs until finding any representative. Take running maxima of their sizes and one. No presentation besides the decider is needed.

For the type assertions work with assignments to listed point and set variables. At depth zero use the finite atomic truth table. At each further depth record that table and the sets of previous-depth types realized by extensions with one more point or one more set. Finite candidate lists and defining formulas follow recursively by specifying exactly which extensions occur by existential formulas and their negations. Unattainable candidates need never be recognized. Structural induction gives agreement on all formulas of that depth, and the defining formulas give the converse.

## Finite instances

For a finite prefix $b_1,\ldots,b_n$ require the following data.

1. A graph $G$ of size at most $b_n$ satisfying $H_1,\ldots,H_n$.
2. For each $i<n$ a graph $F_i$ of size at most $b_i$ agreeing with $G$ to depth $q_i$.

Write $\Phi(b_1,\ldots,b_n)$ for the 3-CNF below encoding these constraints.

**Equivalence theorem.** The following assertions are equivalent.

* Every graph class with decidable common ordinary MSO theory has bounded clique-width.
* For every total computable nondecreasing positive integer sequence $b$, some finite $\Phi(b_1,\ldots,b_n)$ is unsatisfiable.
* For every such $b$, some constant bond bound and positive squared overlap threshold suffice for tree tensor approximation of all $\psi_G$ with $G\in\mathcal E_b$. The tree may depend on the graph.

If all stages are satisfiable on a computable schedule, their witnesses belong to $\mathcal E_b$ by reflection. Their rank-widths exceed $n$, yielding a decidable counterexample. Conversely, let a decidable counterexample be contained in $\mathcal E_b$ by the construction above. For any $n$ take a graph in the class of rank-width greater than $3n$. It passes all $H_i$ through $n$. Reflect it at rank $q_n$. The small representative still passes those sentences, and the earlier representatives work for it. Thus the finite constraints hold. The tensor equivalence follows by the flat-spectrum estimate and exact construction in [the cut lemma](Cuts.md).

A satisfying last stage automatically gives satisfying witnesses at every shorter prefix. Reflect to the desired stage and keep the earlier representatives. No consistency of graphs across stages is required. Increasing the individual bounds while preserving monotonicity preserves satisfiability.

## Compiling the clauses

Take a disjunction over all size choices, using ordinary adjacency bits for unordered vertex pairs in each graph. For each terminal condition disjoin over lists of distinct terminals. For each list conjoin over vertex subsets giving a balanced cut. At each such cut disjoin over choices of the two lists of minor indices. Test the binary determinant by XOR of permutation products. Empty conjunctions are true and empty disjunctions false.

For equivalence of two graphs use a depth-$q$ game circuit. At corresponding assignments compare the atomic tables. At positive depth also require, for each extension in either graph by one point or one subset, the disjunction over matching extensions in the other graph of the next circuit at depth one less. This is precisely equality of the recursive types.

Use binary conjunction and negation gates with a designated positive output. For $z=x\land y$ use
$$
 (\neg z\lor x),\qquad(\neg z\lor y),\qquad(z\lor\neg x\lor\neg y).
$$
For $z=\neg x$ use $(z\lor x)$ and $(\neg z\lor\neg x)$. Constants and the root are fixed by units. Clauses have size at most three. Gates enforce the truth tables in both directions. To bound occurrences replace each variable by one copy per occurrence and place implications around a cycle of its copies. All copies must agree. Each occurs once in the original clauses and twice on the cycle. This uses clauses of size **at most** three, including binary implications.

For $N=b_n$ the direct construction has size $2^{O(nN+n\log(n+1))}$ up to polynomial factors. There are at most $N^n$ size choices. The game branches over at most a constant times $(N+2^N)^2$ pairs of moves at each of $O(n)$ levels. List and determinant enumeration costs at most $2^N N^{O(n)}(n+1)!$ times polynomial factors. This theoretical reduction makes no polynomial bound in the bit lengths of the budgets.

## Why recursion matters

Every finite stage can be satisfied with suitably large bounds, even on a single unrestricted infinite schedule. Take at each rank the largest minimum representative size among all types realized in finite graphs and use running maxima. Its envelope contains every graph. To see unbounded width directly, for $3k+1$ original vertices add one vertex for each subset, adjacent exactly to that subset of originals. If the two terminal shores have sizes at least $k+1$ and cross rank at most $k$, at most $2^k$ traces on the first shore can occur among subset vertices on the second, and conversely. Choose a missing trace on each shore. The vertex for their union cannot be placed on either side. Thus $H_k$ holds. This supplies all finite stages by reflection using arbitrarily large rank-width.

The open assertion is that **no computable schedule can keep all finite instances satisfiable**. Enlarging the budget of a single stage cannot decide that assertion. Ordinary compactness without the effectiveness condition would lose precisely the condition needed for decidability.
