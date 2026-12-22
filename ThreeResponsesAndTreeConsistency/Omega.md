# One computable graph whose ordinary copy problem computes all finite jumps

We answer Question 5.7 of [Cipriani and Pauly, Embeddability of graphs and Weihrauch degrees](https://arxiv.org/pdf/2305.00935#page=39). For a fixed graph $G$, the problem $\mathrm{S\text{-}Copy}_G$ takes a host containing an ordinary copy of $G$ and returns such a subgraph on the host vertex names. Edges can be omitted. No isomorphism is returned.

**Theorem.** There is a computable graph $G$ of which each component has exactly one cycle, such that under all four characteristic and enumeration input and output conventions,
$$
 \mathrm{S\text{-}Copy}_G\equiv_{\mathrm{sW}} J^\omega,
 \qquad J^\omega(p)=\bigoplus_{n\ge0}p^{(n)}.
$$
Here $p$ is a Baire name, jump zero includes $p$ itself, and higher jumps use the ordinary Turing jump. Equivalently use the list of truth values of all arithmetic sentences relative to $p$. The translations are uniform by the arithmetic hierarchy theorem, or by iterating the translation of an existential search to a halting query and of a halting computation to a finite trace. Strong reductions use only the returned name in the final decoding.

## A family of markers

Index the relative arithmetic tests by $i\ge0$, with a computable positive bound $h_i$ such that either truth value can be stated as a $\Pi^0_{h_i}$ condition on $p$. Use formulas with clopen computable atomic tests, for example arithmetic in a language with the graph of $p$. Define $G$ to have infinitely many disjoint copies for each $i$ of a cycle of length $i+3$ with a full countably branching rooted tree of height $h_i$ attached at one cycle vertex by identifying the root with it. This is a computable graph by finite tuples of indices and strings.

For a host vertex $v$ put $R_0(v)$ equal to vertexhood and let $R_{j+1}(v)$ mean there are infinitely many distinct neighbors satisfying $R_j$. This property is unchanged at surviving vertices under removal of finitely many vertices, by induction. At finite depth all these tests are arithmetical in either kind of host name, uniformly from the depth.

## Upper reduction

Use $J^\omega$ on the host name. Schedule the individual component roots and the remaining vertices of their trees in an effective order with parents first and only finitely many earlier tasks at any stage. On a root task choose a fresh cycle of the indicated length with one vertex satisfying $R_{h_i}$. Such cycles exist even outside any finite set by the promise of infinitely many disjoint copies. The cycle choice, including the designated vertex, can be made entirely above the largest name used so far. On a child task with $j$ levels remaining take a fresh neighbor of the assigned parent satisfying $R_j$, again above the largest used name. This is possible by the parent invariant.

Output only the cycle and tree edges prescribed by the construction. The increasing lower bounds on new finite batches ensure the vertex and edge characteristic functions are computable from the jump sequence: once the running maximum exceeds a queried name, that name cannot be introduced later. All edges on already assigned vertices are fixed when the later vertex is introduced. The characteristic output also supplies an enumeration.

## Lower reduction

Uniformly turn each $\Pi^0_h$ test on $p$ into a rooted tree of height at most $h$ with a characteristic name computable from $p$, whose root satisfies $R_h$ exactly when the test holds. Here a rooted tree uses only immediate-extension edges.

For $h=1$ include child $t$ if the first $t$ clopen conditions of a closed test hold. At $h\ge2$ express the test as a conjunction of $\Sigma^0_{h-1}$ requirements. Express each finite initial conjunction of length $m$ as a union of $\Pi^0_{h-2}$ pieces (clopen at level zero). For each pair $(m,v)$ take the test saying that piece $v$ holds and no earlier one does. These are uniformly $\Pi^0_{h-1}$ by finite Boolean combination at the lower level. Exactly one $v$ passes for each successful $m$. Attach one child tree by recursion per pair. Infinitely many children pass the required test exactly when the original condition holds. The one extra parent edge cannot affect any rank since the criterion is infinitude. This proves the coding by induction, with all actual membership tests for finite vertices decided at finite stages from $p$.

Build a host with infinitely many components for each $(i,b)$, $b=0,1$. Each has the cycle of length $i+3$ and the attached tree just constructed for the test that arithmetic sentence $i$ has value $b$. Include the indices $i,b$ in every vertex name. The correct components support the required copies by the same greedy argument, so the host satisfies the promise. Wrong components cannot supply even one entire marked copy. The cycle must be the unique cycle of its host component and the attachment vertex must have infinite degree, so it must be the designated root. Embedding the attached tree would imply $R_{h_i}$ there by induction. Even all cycle edges together add only finitely many neighbors at each vertex.

Given any returned copy, wait for the edges of a simple cycle of length $i+3$. This is a finite positive witness even for the enumeration convention. The copy must supply such a cycle, and **every** such cycle in the copy carries the correct bit: each belongs to a component of the copy isomorphic to the corresponding full marked graph. Read $b$ from its names. This recovers the arithmetic truth sequence independently of the original input.

## Distinction from the listed degrees

On a computable input the omega jump can have no arithmetical answer. Each fixed finite jump of parallel omniscience has an arithmetical answer on every computable instance, and so does its product with choice from a nonempty arithmetically presented subset of the naturals (a choice is a single number). Thus no such degree suffices. Conversely closed choice on Baire space is not reducible to the omega jump: a computable ill-founded tree with no hyperarithmetical path exists by Kleene's tree theorem, whereas the omega jump of a computable name is hyperarithmetical. In fact the omega jump reduces to closed choice by guessing the entire successive computation history of the jumps, including finite halting witnesses for positives and forbidding a witnessed halt for negatives. The resulting closed conditions have solutions and force the designated columns. This places the example strictly below closed choice and outside the finite list of degree forms in Question 5.7.
