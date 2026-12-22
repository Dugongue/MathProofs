# Finding an induced copy of a fixed infinite graph is closed choice on Baire space

This note answers Question 5.3 in [Cipriani and Pauly, *Embeddability of graphs and Weihrauch degrees*, pp. 38–39](https://arxiv.org/pdf/2305.00935) ([journal article](https://doi.org/10.1142/S0219061325500114)). We use the four input and output conventions of their Definition 4.1.

**Theorem.** For every fixed infinite computably enumerable graph $G$ and every $a,b\in\{\chi,e\}$,
$$
 \mathrm{IS\text{-}Copy}^{ab}_G
 \equiv_{\mathrm{sW}} \mathrm C_{\mathbb N^{\mathbb N}}.
$$
In fact this holds whenever there is a nonempty lightface analytic family of adjacency diagrams on $\mathbb N$ all presenting copies of $G$.

The graphs are simple and undirected. The input is a graph $H$ on a subset of the naturals containing an induced copy of $G$. A solution is such an induced subgraph retaining its original vertex names. No embedding map is supplied. A $\chi$ name gives vertex and edge characteristic functions, and an $e$ name enumerates vertices and edges. Strong Weihrauch reduction requires the final decoder to work from the returned solution alone. We use the equivalent form of closed choice that returns a branch through a given ill-founded tree on the naturals. With negative information on a closed set, keep a string of length $n$ when none of the first $n$ excluded basic cylinders contains its cylinder by the prefix test. This gives a decidable tree relative to the input with exactly the required paths.

## Presentations and the upper bound

Use the tree normal form for lightface analytic sets. Fix a computable tree whose branches present copies of $G$ together with auxiliary data. At length $n$ the node explicitly gives the adjacency diagram on $0,\ldots,n-1$. This convention follows by coding the successive finite rows of the diagram and the witness sequence in parallel, checking compatibility and all available tests. For a c.e. graph simply enumerate distinct vertices in order of appearance. Guess adjacency for each pair, requiring a finite witnessing enumeration stage for each positive edge and ruling out each negative guess if that edge ever appears. These conditions have the stated form. In particular every fixed hyperarithmetic diagram also suffices, since its singleton is lightface analytic.

For the upper reduction use closed choice to obtain simultaneously a branch giving a source diagram, an injection from its vertices into $H$, and the complete characteristic diagram of its image as a named subgraph. The conditions on these data are arithmetical relative to the input. In detail, every proposed image vertex must be in the host, every pair must reflect and preserve adjacency, and the output vertices must be exactly the range of the injection, with edges inherited on that range. In the enumeration representation, positive facts about the host are witnessed by stages, and absence is checked against all stages. These arithmetical tests can be converted uniformly to closed conditions with extra witnesses by putting the number quantifiers in prenex form, supplying functions for the existential moves depending on preceding universal choices, and checking each resulting computable test by dovetailing. A failed test excludes a finite prefix. This gives a nonempty closed set since an induced copy exists. The returned characteristic diagram alone supplies either output name.

## A tree carrying its own bounds

We prove the lower reduction from a branch problem on an ill-founded tree $T$. It suffices to produce a characteristic host and decode from any enumeration of the vertices of a solution. We modify the tree construction of Cipriani and Pauly, Lemmas 4.7–4.9. Their mixed-degree argument uses an external sequence of degree bounds. Here the tree itself carries the next bound one level ahead of the step requiring it.

First suppose $G$ has infinitely many vertices of finite degree. For $k\ge1$ call $B$ a bound at level $k$ if at least $k$ distinct vertices of $G$ have degree at most $B$. Fix just one natural number $B_1$ bounding the degree of one such vertex. This is a constant for the fixed problem $G$. Uniformity in an index for $G$ is not claimed.

Take the synchronized product of $T$ and the presentation tree, adding a further track. At position $k$ (positions start at one), this track gives a number $B_{k+1}$ and a list of $k+1$ distinct vertex indices in the presentation, claimed to have degrees at most $B_{k+1}$. Indices may be larger than the current length. At every finite stage check distinctness and reject a claim as soon as more than the indicated number of neighbors of one of its vertices are visible. This defines a tree $U$ computable from $T$. It has a branch since all the required lists exist in any full presentation, and every branch gives correct bounds by finite detection of violations. No effective selection of those lists is required.

Take all **nonempty** nodes of $U$ as vertices of $H$. Join every incomparable pair. For comparable nodes of lengths $i<j$, join them exactly when the diagram at the longer node contains the edge between $i-1$ and $j-1$. This is computable from the input tree. Every branch supplies an induced copy of $G$ on its positive-length prefixes.

Let $W$ be the vertex set of any returned induced copy. Every finite-degree vertex in this copy has only finitely many incomparable members of $W$, since all such pairs are edges. It has only finitely many predecessors as well. Hence all but finitely many members of $W$ strictly extend it. In particular any two finite-degree members are comparable, by taking a common extension. These infinitely many distinct nodes therefore have unbounded lengths and their union is a branch $f$ of $U$.

**Decoding lemma.** Given any correct bound $B_k$, the first $k$ symbols of $f$ are computable from the enumeration of $W$ and $B_k$ alone.

Wait for a member $\sigma$ of length at least $k$ with at least $B_k+1$ distinct proper extensions in $W$. Such a member exists by the preceding cofinite-extension property. Among the $k$ vertices of degree at most $B_k$ there is one, say $\tau$, of length at least $k$, since these vertices lie on a single chain with positive distinct lengths. If $\tau$ were incomparable with $\sigma$, it would be adjacent to all the displayed extensions, impossible. Thus $\sigma$ and $\tau$ agree through length $k$. Return that prefix. This search needs neither a degree test nor knowledge of which node is $\tau$.

Starting with $B_1$, read the bound $B_{k+1}$ from position $k$ of the prefix just recovered. Induction computes $f$ and hence its projection to $T$. An incorrect bound on a dead branch cannot affect the recursion, because a new bound is read only after the corresponding prefix has been certified.

## The other case

If $G$ has only finitely many finite-degree vertices, fix $D$ bounding all their degrees, taking zero if there are none. Use the product of $T$ with the presentation tree, omitting the extra track. Use the same comparable edges but leave incomparable vertices nonadjacent. In a returned copy, having more than $D$ neighbors is equivalent to infinite degree. This property can be witnessed from the vertex enumeration alone, since adjacency between named nodes is read from the longer node's diagram for comparable pairs and is false otherwise. There are infinitely many such vertices. Every one has another of infinite degree strictly above it, since only finitely many vertices have finite degree and only finitely many are predecessors. Find an initial vertex and then successive proper extensions by waiting for these finite witnesses. Their union again gives a branch and the projection solves the input.

The constructions in both cases use no input in the decoder. The mixed-degree case is where the successive certificates matter. In particular the theorem does not require that a computable bound on the growth of the finite degrees exist.

## Converse and an exact criterion for arbitrary infinite graphs

For **any** fixed countably infinite graph $G$ the following conditions are equivalent.

1. For at least one choice of $a,b$ we have $\mathrm{IS\text{-}Copy}^{ab}_G\le_{\mathrm W}\mathrm C_{\mathbb N^{\mathbb N}}$.
2. There is a nonempty lightface analytic family of adjacency diagrams on $\mathbb N$ all presenting copies of $G$.
3. For every choice of $a,b$ we have the strong equivalence of the theorem.

Only the first implication remains. Use a computable name for the graph on the naturals joining $i<j$ when bit $i$ of $j$ is one. This graph contains every countable graph as an induced subgraph, by picking successive larger numbers prescribing finitely many bits and setting an additional high bit. In particular it lies in the promised domain independently of the presentation of $G$.

The preprocessor of the assumed reduction on this fixed name produces a computable closed-choice instance. Let the answer vary over **all** points of its nonempty closed set. For each such point the reduction produces a name of a copy of $G$, and one can enumerate its vertices without repetitions in order of discovery and read adjacency from the computable host. This normalizes the output to a diagram on $\mathbb N$ even for mere enumeration names. The set of resulting diagrams is lightface analytic: existentially quantify the choice point and require arithmetically its membership in the closed set and the agreement of the successive computations with every bit of the proposed diagram. This uses the fixed computable host name even if the reduction is only ordinary Weihrauch. All these diagrams are copies, proving the criterion.

In particular there is no strictly smaller Weihrauch degree than closed choice among these induced-copy tasks lying below it, even when the fixed graph has no assumed effective presentation.

## A decision problem at the first limit level

For the reading of Question 5.1 allowing transfinite Borel classes, the following gives an example. No new finite-level classification is asserted. This does not supply an intermediate degree between two consecutive *finite* jumps as asked in Question 5.2.

**Theorem.** There is a computable forest $F$ for which containing $F$ as an ordinary, not necessarily induced, subgraph is $\boldsymbol\Pi^0_\omega$-complete under continuous reductions from Baire space, for either of the two input representations. The proof also gives the effective version for uniformly presented finite-level tests. Here the limit class consists of countable intersections of sets of finite additive Borel ranks. On a represented space take the class on names.

Let $F$ be the disjoint union, for $h=1,2,\ldots$, of one full countably branching tree of height $h$, using the strings of length at most $h$ with immediate-extension edges. Put $R_0(v)$ for vertexhood in an input graph, and let $R_{j+1}(v)$ mean that infinitely many distinct neighbors $w$ satisfy $R_j(w)$. These tests have finite Borel rank for each $j$, uniformly in $j$. They decrease with $j$.

The graph contains $F$ precisely when there are vertices of arbitrarily high finite rank. Necessity follows by induction within copies. For the converse, embed the forest one vertex at a time, parents first, keeping the images distinct. For the next root of desired height $h$ there are infinitely many candidates of rank at least $h$, by the test at $h+1$. For a child with $j$ levels remaining there are infinitely many candidates of rank at least $j$ adjacent to its parent. Only finitely many vertices have been used at any step. This gives the limit upper bound.

For hardness let $P_j(x)$, $j\ge1$, be arbitrary $\boldsymbol\Pi^0_j$ tests on a Baire input $x$. Their conjunction can represent any set at the stated limit level by placing each finite-rank condition in a sufficiently high slot and filling unused slots with truth. We construct a disjoint union of trees of heights at most $h$, one for each $h\ge1$. We need failure of $P_j$ to bound ranks **even in trees of much larger height**.

First recall a coding fact. For any test $B_j$ of class $\boldsymbol\Pi^0_j$ there is a list $D_{j,t}$ of tests at class $\boldsymbol\Pi^0_{j-1}$, with level zero meaning clopen, such that infinitely many pass exactly when $B_j$ holds. For $j=1$ check the first $t$ clopen requirements of the closed test. For $j\ge2$ write $B_j$ as a conjunction of $\boldsymbol\Sigma^0_{j-1}$ requirements. For each $m$ write the conjunction of the first $m$ as a union of $\boldsymbol\Pi^0_{j-2}$ pieces (clopen for $j=2$). Use indices $(m,v)$ requiring that piece $v$ holds and no earlier piece does. The tests have the claimed complexity by finite Boolean combinations, and exactly one index passes per successful $m$.

A node with $h$ levels remaining has incoming tests $A_j$ of class $\boldsymbol\Pi^0_j$ for $1\le j\le h$, initially all true at a root. At this node form the lists above for $B_j=P_j\land A_j$. For every candidate child $i\ge0$ define successively
$$
 C_1(i)=D_{1,i},\qquad
 C_j(i)=D_{j,t_j(i)},\quad
 t_j(i)=\#\{a<i:C_1(a)\land\cdots\land C_{j-1}(a)\}
 \quad(2\le j\le h).
$$
Each $C_j(i)$ has class $\boldsymbol\Pi^0_{j-1}$, since choosing among finitely many indices uses finite Boolean combinations of tests through level $j-2$, hence predicates in $\boldsymbol\Delta^0_{j-1}$ (clopen when $j=2$). Create child $i$ exactly when $C_1(i)$ holds, giving it the incoming tests $A'_l=C_{l+1}(i)$ for $1\le l<h$. Stop at height zero. Only clopen tests decide actual vertices, and a vertex requires all its ancestors. Therefore the graph and its immediate-extension edges are continuously given, even with characteristic input names. All steps also work effectively from uniform effective test codes using basic-cylinder tests for clopen requirements.

We claim that at every created node, for $1\le j\le h$,
$$
 R_j\quad\Longleftrightarrow\quad B_1\land\cdots\land B_j.
$$
Indeed, among the indices passing all tests below $j$, the counter $t_j$ visits $0,1,\ldots$ in order once each if that set is infinite. Hence infinitely many candidates pass $C_1,\ldots,C_j$ exactly when all $B_1,\ldots,B_j$ hold, by induction on $j$. Now induct on remaining height. For $R_1$ only child existence matters. For $R_j$ with $j>1$, the child induction requires the common tests $P_1,\ldots,P_{j-1}$ and the child-specific tests $C_2(i),\ldots,C_j(i)$. Creation already requires $C_1(i)$. The common tests follow from the $B$ conjunction whenever infinitely many candidates pass, proving the claim. A single parent never affects infinitude. The same induction shows that no node has rank above its remaining height.

If every $P_j$ holds, the roots have unbounded rank. If one $P_j$ fails, **no** node has rank at least $j$. This proves the reduction and hence completeness. The strict Borel hierarchy separates this degree from all finite levels, and Borelness excludes analytic completeness.
