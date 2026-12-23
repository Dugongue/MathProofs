# Satisfiability on thin graph classes

All graphs are finite, simple and undirected. Subgraph closure allows deletion of edges and vertices. For a class $K$ and a logic $L$, let $\mathrm{SAT}_L(K)$ consist of sentences having some model in $K$. The class is fixed when measuring this language. The outer index problem asks whether this language is decidable as the class varies. MSO₂ permits quantification over sets of edges and sets of vertices.

## A degree threshold

**Theorem.** Every subgraph-closed class of maximum degree at most 1 has decidable MSO₂ satisfiability. There is a uniform sequence of polynomial-time recognizable subgraph-closed classes $K_e$ of maximum degree at most 2 such that for every c.e. set $W_e$,
$$W_e\ \leq_m\ \mathrm{SAT}_{\mathrm{FO}}(K_e)
\ \leq_m\ \mathrm{SAT}_{\mathrm{MSO}_2}(K_e)
\ \leq_{tt}\ W_e.$$
The last reduction needs only a finite disjunction of nonadaptive queries and computable constants. All graphs used have pathwidth at most 2.

**Automata fact.** A regular language of finite words can describe disjoint paths and cycles. Use a nonempty block of identical letters for the vertices of a path, a different letter for a cycle of length at least 3 and separators between blocks. Use consecutive positions within blocks for adjacency and join the ends of a cycle. In each block let a position also name its outgoing edge in this orientation when one exists. Thus vertex and edge variables can be translated to positions with separate sort guards, and incident endpoints are definable in the order of positions. Set variables use the same guards. Translation commutes with Boolean operations and guarded quantification. By the [finite-word MSO theorem](https://www.cmi.ac.in/~madhavan/courses/logic2008/thomas-mso-finite-words.pdf), a sentence gives an effective finite automaton on the codes. Intersect with the code language and test emptiness.

**Degree 1.** Graphs are specified by numbers of edges and isolated vertices. The allowed pairs are downward closed in coordinatewise order. By Dickson's lemma their complement has a finite basis. With edges first and isolates second the corresponding codes are regular, since each forbidden pair requires only two fixed counting thresholds. This proves existence of a decider for each class. An arbitrary enumeration need not supply the basis effectively.

**Degree 2.** Use as baseline every union of paths and at most one cycle, including the empty graph. This has regular codes. Set $f(k)=(k+3)!$ for $k\geq0$. Write $C_a$ for a cycle of length $a$. For each $n<s$, add
$$ C_{f(n)}\ \sqcup\ C_{f(s)} $$
if $n$ is even, or if $n=2x+1$ and $x$ has appeared in $W_e$ by stage $s$. Use a standard bounded-step enumeration. Include every qualifying stage, allowing unboundedly many second lengths per active row.

Every proper subgraph of an added graph belongs to the baseline. A cycle has a path decomposition keeping one vertex throughout and sweeping consecutive pairs of the remaining path. Concatenate decompositions for disjoint components. Membership requires finding components, recovering factorial indices by multiplication capped at the input size plus one, then simulating at most the number of vertices in steps. This is polynomial time in an ordinary explicit graph encoding for each fixed index.

**Lower reduction.** Given $x$, set $a=f(2x+1)$. Ask in first-order logic for a graph with every vertex of degree 2, more than $a$ vertices, and a cycle of length exactly $a$ as a component. All these tests have finite formulas by naming vertices and checking adjacency. No baseline graph qualifies. In an added graph the named cycle could be the longer one, so impose **at least $a+1$ vertices outside the named cycle** as well. Now it must be the shorter one. Such a model exists exactly for $x\in W_e$. Formula size is immaterial for computable reductions.

**Upper reduction.** First test the baseline. For the other graphs use codes $0^{f(n)}1^{f(s)}$ with both blocks interpreted as cycles. Let a deterministic complete automaton for the translated sentence on two blocks have $m$ states. For each letter, its transition raised to $f(k)$ is constant as a function of $k$ for $k\geq m$. Indeed every orbit has tail shorter than $m$ and period at most $m$, and the factorial is then divisible by every possible period.

1. For $s<m$ test all pairs directly by bounded simulation.
2. For $n<m$ and $s\geq m$ test the automaton once per row with $s=m$. An accepted row contributes true for even $n$ and the query $x\in W_e$ for odd $n=2x+1$, since the second index can grow arbitrarily.
3. For $m\leq n<s$ all pairs give the same answer. An even first index always realizes this region.

Taking the disjunction finishes the proof. ∎

**Consequences.** The decidability index set in this single sequence is exactly REC for either logic, hence $\Sigma^0_3$-complete. Even a fixed maximum degree, bounded pathwidth, subgraph closure and efficient recognition together leave room for the entire c.e. degree spectrum. There is no conflict with bounded-width algorithms for checking a formula on one supplied graph. Here one must decide whether any permitted graph satisfies it.

## How a change in presentation changes the outer rank

For minor-closed classes, MSO₂ satisfiability is decidable exactly at bounded treewidth. The ingredients are Seese's necessity theorem, the excluded-grid theorem, the finite forbidden-minor basis theorem and bounded-treewidth MSO₂ satisfiability. For sufficiency, conjoin the finite forbidden-minor tests with the input sentence and impose a fixed width bound. Minor tests use disjoint connected branch sets. The basis and bound may be hardcoded for a fixed class. See [Courcelle and Oum](https://mathsci.kaist.ac.kr/~sangil/pdf/courcelleoum2004.pdf) and [Kreutzer, Theorem 6.1 and surrounding discussion](https://www.cs.ox.ac.uk/stephan.kreutzer/Publications/amt-survey.pdf).

| Input specifying a class | Criterion for decidable MSO₂ satisfiability | Index complexity |
|---|---|---|
| Finite positive list, closed downward under minors | Always, by finiteness up to isomorphism | Constant yes |
| Finite forbidden-minor list | Contains a planar graph | Decidable |
| Enumerated forbidden minors | Some output is planar | $\Sigma^0_1$-complete |
| Enumerated positive generators, closed downward under minors | Output treewidths are bounded | $\Sigma^0_2$-complete |
| Two-cycle construction above | $W_e$ is decidable | $\Sigma^0_3$-complete |

For negative presentations, a planar exclusion bounds width. Without one all planar grids remain. Output a triangle only upon halting for hardness. For positive presentations, treewidth is minor-monotone and computable on finite graphs, so boundedness has an existential bound followed by a universal stage test. Output a clique of order $k$ upon the $k$th distinct enumerated integer. Its width is $k-1$, giving hardness from FIN. For the last line use the theorem and [the classical index-set hierarchy](https://hep.tsinghua.edu.cn/~liwj/lecture_06_04.pdf). For arbitrary c.e. graph classes the same upper bound follows by uniformly enumerating satisfied sentences. The table describes different inputs, not a chain of nested promise classes. The last construction allows subgraphs but does not require minor closure.

**Earlier work and scope.** [Bachtler and Heinrich, Lemma 3.5](https://doi.org/10.1002/jgt.22964) study undecidable unavoidability at small pathwidth. [Regular realizability](https://arxiv.org/abs/2311.15381) studies how testing intersection with a fixed language encodes other problems. The automaton proof uses this general idea. The specific claim here combines closure under all subgraphs, degree 2, efficient membership and the two uniform reductions. No claim of first use of graph or automata encodings is intended.
