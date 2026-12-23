# Well-quasi-ordering and the degrees of satisfiability on subclasses

For a class $C$ of finite simple undirected graphs closed under deleting vertices and edges, consider the set

$$
S_L(C)=\{\deg_T(\mathrm{SAT}_L(K)): K\subseteq C,\ K\text{ subgraph-closed and recognizable in polynomial time}\}.
$$

Here $\mathrm{SAT}_L(K)$ asks whether a sentence has a model in the fixed class $K$. Use explicit graph inputs and classes invariant under isomorphism. Every degree in this spectrum is computably enumerable (c.e.) by enumerating finite models. MSO₁ permits sets of vertices and MSO₂ also permits sets of edges. A well-quasi-order (wqo) has an increasing pair in every infinite sequence. On finite graphs under subgraph containment this amounts to excluding infinite antichains.

## Classification

Write $C_n$ for a cycle of length $n$ and $F_n$ for a path of $n$ edges with two extra leaves at each endpoint, $n\geq1$. Consider just two sets of integers, the lengths for which $C_n$ belongs to $C$ and those for which $F_n$ belongs to $C$.

**Theorem 1.**

1. If both sets are finite, every subgraph-closed subclass, even without a membership assumption, has decidable MSO₂ satisfiability.
2. If either set contains an infinite arithmetic progression, every c.e. degree occurs simultaneously for MSO₁ and MSO₂ on a single polynomial-time recognizable subgraph-closed subclass with decidable first-order satisfiability. The witnesses have maximum degree at most 3 and pathwidth at most 2.
3. If $C$ is MSO₂-definable, the two cases are exhaustive and the correct one can be computed from its defining sentence, under the promise of subgraph closure. The first case holds exactly when $C$ is wqo. No width bound on $C$ is assumed.

Thus under the promise in part 3, both monadic spectra are either $\{\mathbf 0\}$ or the entire c.e. degree spectrum. The large spectrum is already attained among classes on which first-order satisfiability is decidable. For example, the fork case gives the entire spectrum inside forests. For the class consisting of linear forests and individual cycles, the first-order spectrum is trivial while both monadic spectra are full.

The hypotheses matter. [Sparse lengths](Sparse.md) give polynomial-time recognizable non-wqo ambient classes with any prescribed c.e. maximum, even when all first-order problems are decidable. [Contiguous factors of words](Words.md) give a second classification using the same arithmetic construction. [Computable coordinates](Coordinates.md) treats an independent question about locating product factors in one fixed structure.

## Proof of the small case

By [Ding's theorem](https://doi.org/10.1002/jgt.3190160509), as stated in [Theorem 4.3 of this survey](https://research-repository.st-andrews.ac.uk/bitstream/handle/10023/7963/BCCpaperv9.pdf?sequence=1), a subgraph ideal is wqo exactly when both length sets are finite.

Choose $b\geq3$ bounding both. Enlarge $C$ to the class $D_b$ of all graphs containing neither a cycle nor a double-ended fork of parameter greater than $b$ as a subgraph. This class is itself wqo by the same theorem. It is MSO₂-definable. Quantify a subgraph by vertex and edge sets and require a connected 2-regular graph, or a tree having exactly two vertices of degree 3 each adjacent to two leaves, all other vertices of degree 1 or 2. In each test impose the corresponding fixed lower bound on size. The fork has $n+5$ vertices.

For clarity, bounded cycle length bounds treewidth directly. In each depth-first search tree take a bag at $v$ consisting of $v$ and its nearest $b$ ancestors when available. Every non-tree edge joins an ancestor and descendant and closes a fundamental cycle, so both ends occur together in the descendant bag. Bags containing a given vertex form a connected subtree. Join the component decompositions arbitrarily. This gives width at most $b$.

For any subgraph-closed $K\subseteq C$, the upward complement in $D_b$ has a finite basis by wqo. Conjoin the definition of $D_b$ and exclusion of these finitely many fixed subgraphs with the query. Apply [bounded-treewidth MSO₂ satisfiability](https://www.cs.ox.ac.uk/stephan.kreutzer/Publications/amt-survey.pdf) at width $b$. This proves existence of a decider for each $K$. Extracting an unknown basis from an arbitrary enumeration is a separate task.

## A coding lemma for periodic tests

Suppose a sequence of pairwise incomparable objects $A_t$, indexed by $t\geq0$, has a fixed background $B$ containing all proper subobjects and none of the $A_t$. Assume the background is downward closed, has decidable satisfiability and admits polynomial membership. Assume the family can be recognized and its index recovered in polynomial time, with $t$ at most polynomial in input size. Suppose further that

* each sentence gives an effectively ultimately periodic truth sequence on $A_t$,
* for each modulus and residue we can effectively ask for exactly that residue of $t$ among the $A_t$, excluding $B$.

For any c.e. set $W$, take active rows $n\geq2$. Every even row is active from the beginning. An odd row $n=2x+3$ is active at stage $s$ if $x$ has appeared in $W$ by step $s$. Adjoin to $B$ precisely the objects indexed by

$$
t=s!+n!,\qquad 2\leq n<s,\qquad n\text{ active at }s.
$$

The larger factorial is uniquely recovered since $s!<t<(s+1)!$. Recover the smaller one by subtraction. Capped arithmetic and bounded simulation are polynomial in the explicit input size. Closure follows from the background condition.

**Lower reduction.** Row $r\geq2$ is singled out by $t\equiv r!\pmod{(r+1)!}$. If $s\leq r$, the residue is the whole sum, strictly below $r!$ when $s<r$ and strictly above when $s=r$. If $s>r$, the larger factorial vanishes and the smaller contributes exactly the required residue only when $n=r$. Hence $W$ many-one reduces to satisfiability.

**Upper reduction.** Compute a threshold $h$ and period $p\geq1$ of the sentence. First test the background. Set $m=\max(3,h,p)$. Check stages $s<m$ directly. For $s\geq m$ each row $n<m$ has a fixed answer determined by $n!\bmod p$ in the periodic tail. Each accepting row contributes a constant yes or one query to $W$ since an activated row persists. All rows $n\geq m$ give residue zero, realized by an even row. Thus the upper reduction uses only a finite disjunction of nonadaptive queries and computable constants. In particular the degree is exactly that of $W$.

If a weaker logic has effectively eventually constant traces and decidable background satisfiability, its satisfiability is uniformly decidable here. Check the finitely many early indices and use the guaranteed unbounded even rows for the tail. The resulting indexed family for the stronger logic has decidability index set exactly REC, hence [complete at the third existential level of the arithmetic hierarchy](https://hep.tsinghua.edu.cn/~liwj/lecture_06_04.pdf).

## Proof of the large case and the decision procedure

Take $A_t=C_{a+dt}$ or $F_{a+dt}$ along a progression with $d>0$ and valid initial length. No member properly contains another. For forks both branch vertices and their unique joining path are forced. For cycles any proper subgraph is acyclic.

For cycles take all linear forests as background, including the empty graph. For forks take disjoint unions of paths and at most two additional tree components, each with a single degree-3 vertex, at least two leaf neighbors there, and all other degrees at most 2. These are exactly the proper subgraphs of arbitrarily long forks. Indeed a connected subgraph retaining both branch vertices at degree 3 retains the full fork. Conversely place each branching component at a separate end of a sufficiently long spine, placing any path components in the remaining space and deleting intervening edges. Thus both backgrounds lie in $C$. These tests are polynomial, MSO₂-definable and of bounded pathwidth. For forks sweep the spine with consecutive pairs and process leaves at their attachment. For cycles retain one extra vertex throughout a path sweep.

On either sequence the structures have first-order interpretations in finite linear orders of length equal to the parameter plus a fixed constant. Reserve the four end leaves for forks and connect the extreme positions for cycles. For MSO₂ use one outgoing edge per position in the cyclic orientation, or orient the fork from a fixed root so each nonroot position names its incoming edge. Incidence is first-order definable. Thus monadic sentences translate to MSO on unary words, giving effective eventual periodicity by the [finite-word automaton theorem](https://www.cmi.ac.in/~madhavan/courses/logic2008/thomas-mso-finite-words.pdf). For first-order sentences the translated rank $q$ suffices to give constancy from length $2^q$ onward. In the order game maintain each gap either equal or of length at least $2^r-1$ with $r$ rounds left, matching short sides exactly after each move.

MSO₁ can require the exact shape and count the parameter modulo $dp$ to select $t\bmod p$. On a fork, identify the branching vertices, select one as start and use the spine without the four leaves. On a cycle choose a start and delete one incident adjacency in the formula to obtain a path. Along the resulting path the order from the start is definable by separation after deleting a vertex, since connectivity is expressible by quantifying cuts. Color consecutive positions cyclically and test the final color, allowing for the fixed length offset. The shape condition excludes the background. The coding lemma now proves part 2 for both monadic logics and the first-order assertion.

Finally apply the same unary translation to the ambient defining sentence on all cycles and all forks. Test infinitude on the two resulting unary automata and read off a progression from any accepting periodic tail. This proves part 3. For an arbitrary polynomial-time subideal of linear forests plus individual cycles, the forest part is decidable by part 1 and the cycle part is either finite or unbounded with an eventually constant first-order trace. This proves the asserted first-order example. ∎

## Resource and index refinements

The large-case witnesses even have **deterministic logarithmic-space membership**. On an explicit graph with $N$ vertices, degree tests and counting vertices of each degree need logarithmic space. Undirected connectivity is in logarithmic space by [Reingold's theorem](https://doi.org/10.1145/1391289.1391291). Iterate over least representatives of components, recompute membership by connectivity and count vertices and edges to check the tree conditions componentwise. Testing the number and leaf neighbors of branch vertices and recognizing the two special shapes then use only counters and a constant number of vertex names. The progression index is linear in $N$. Factorials capped at the index plus one fit in logarithmic space, and $s!\geq 2^{s-1}$ bounds the number of simulated steps by $O(\log N)$. A fixed multitape enumerator uses at most linear space in those steps. The same bound works for the word construction using a fixed automaton and the input length.

Consequently the dichotomy persists with logspace in place of polynomial time. Under any effective enumeration of clocked logspace membership programs that permits uniform compilation of these tests, determining whether monadic satisfiability is decidable has a $\Sigma^0_3$ upper bound by uniformly enumerating positive sentences and applying REC. In the large case it is $\Sigma^0_3$-hard even under the promise that the program describes a subideal of the given ambient class with decidable first-order satisfiability. In the small case the promised answer is constant. This concerns a promise problem and does not assert that validating the promise is decidable.

## Context and scope

Ding supplies the structural dichotomy. The coding question is also related to [regular realizability](https://arxiv.org/abs/2311.15381), where an automaton tests intersection with a fixed filter. [Bachtler and Heinrich](https://doi.org/10.1002/jgt.22964) give a related undecidability result for unavoidability on classes of small pathwidth. [MSO undecidability for hereditary classes](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.CSL.2022.17) concerns induced-subgraph closure and different structural hypotheses. Here the quantification over polynomial-time subideals, the simultaneous degrees and the logic separation are essential to the statement. These are written proofs. No priority claim or full formal verification is asserted.
