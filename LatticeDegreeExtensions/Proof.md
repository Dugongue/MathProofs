# Prescribing exactly which finite meets of joins exist

Can every pair of degrees have a meet while every triple lacks one? Can the reverse happen on the same interval? We allow arbitrary prescriptions, even when the arguments of the meet are themselves finite joins. We also preserve the order between all the common-lower-bound sets, including those which have no greatest element.

## 1. Statements

Use degrees of binary languages under nonuniform oracle circuits. At input length $m$ count gates, inputs and wires toward size $(m+2)^k$ with fixed integer $k\ge1$. A gate queries its oracle on a word given by its ordered wires. Allow constants, negation and binary AND and OR. Use unrestricted polynomial size, bounded-round NC¹ with depth at most $k\lceil\log_2(m+2)\rceil$ and at most $k$ oracle gates per path, or TC⁰ with unbounded AND, OR and majority and depth at most $k$. Gates cost one in depth. Each model is closed under substitution after increasing the budget. Mutual reduction defines degrees. Finite nonempty joins are tagged unions. Languages need not be decidable.

Fix any language $B$ and choose $R$ by independent fair bits. Write $R_S$ for restriction to lengths in $S$, using zero otherwise. Consider the interval
$$
[B\oplus R_S,\ B\oplus R_T],\qquad S\subseteq T,\quad T\setminus S\text{ infinite}.
$$

Let $\mathcal A$ be a finite nonempty antichain of finite nonempty subsets of an index set. It describes the expression
$$
\bigwedge_{A\in\mathcal A}\ \bigvee_{i\in A} X_i.
$$
Repeated terms and supersets of existing join terms are redundant, so we remove them. Write $I(\mathcal A)$ for the set of degrees below every displayed join in the **whole** degree order. It is closed downwards and under finite joins. The expression exists precisely when this ideal has a greatest element.

**Theorem 1.** For almost every $R$, for every interval just specified and every finite or countable index set, one can prescribe independently for each $\mathcal A$ with at least two terms whether the expression exists. One assignment of languages $X_i$ strictly inside the interval realizes the prescription in all three models at once. A failed meet always has **no countable cofinal family** in its ideal. A successful meet can be represented by the same language in all three models. For all antichains, including singletons,
$$
I(\mathcal A)\subseteq I(\mathcal B)
\quad\Longleftrightarrow\quad
\forall C\in\mathcal B\ \exists A\in\mathcal A,\ A\subseteq C .
\tag{1}
$$
The same assertions hold with lower bounds restricted to the interval.

**Theorem 2.** The index set may instead be Cantor space, with $i\mapsto X_i$ continuous in the product topology on languages. For each abstract antichain on $k$ indices using all $k$ and having at least two terms, prescribe a $G_\delta$ set of ordered distinct $k$-tuples on which the meet is to fail. The only consistency requirement is invariance under simultaneous renaming of the antichain and tuple. All conclusions of Theorem 1 hold. The same random $R$ works for every such prescription. Here $G_\delta$ means a countable intersection of relatively open sets.

Theorem 1 follows by taking a countable discrete subspace of Cantor space such as the points with exactly one bit equal to one. For each arity the requested failure tuples on that subspace can be extended to an open set by taking a union of isolating cylinders and symmetrizing under the finite renaming group.

The starting point is the bottleneck criterion in the companion manuscript *When do noisy observations have a greatest common circuit degree?* We state what we use in Section 3. The problem differs from [lattice embeddings in polynomial-time degrees](https://www.sciencedirect.com/science/article/pii/030439759290078T), since an order embedding alone cannot exclude an unintended greatest lower bound in the ambient structure.

## 2. Isolating one expression by partitions

Let $V$ be a finite set of players. For each player $i$ give a partition $P_i$ of a finite set of letters. A team $C$ sees the joint labels of all its players. For an antichain $\mathcal B$ on $V$ draw an edge between different letters if some team in $\mathcal B$ sees the same joint label on them. Call this graph $G_{\mathcal B}$. Some letters are designated heavy. Say that $\mathcal B$ separates the two connectivity tests if some heavy vertices are connected in $G_{\mathcal B}$ but disconnected in the subgraph induced by the heavy vertices.

**Lemma.** For any prescribed antichain $\mathcal A=\{A_1,\ldots,A_r\}$ with $r\ge2$ there are partitions and heavy letters for which the tests differ exactly for $\mathcal B=\mathcal A$. Players unused by $\mathcal A$ are allowed.

**Proof.** Call an edge label $J\subseteq V$ enabled by $\mathcal B$ if some $C\in\mathcal B$ is contained in $J$. Build a graph of internally disjoint paths between terminals $s,t$, with edge labels as follows.

* One path carries the list $A_1,\ldots,A_r$ repeated four times. Its internal vertices are the only light letters.
* For every inclusion-maximal subset $J$ not enabled by $\mathcal A$, add a path carrying $A_1,\ldots,A_r,J$ repeated four times.

All vertices, including the terminals, are letters. Player $i$ sees the component formed by the edges whose labels contain $i$. Thus every enabled edge of the path graph is an edge of $G_{\mathcal B}$. We need to control the extra edges introduced by taking components before joint labels.

Put $C_0=\bigcap_i A_i$. A player outside $C_0$ misses an edge in every repetition on every path. Its components therefore connect vertices by routes of length at most $2r$, including routes through a terminal. Indeed a run within a path has length at most $r$, and at most two such runs are needed. Two routes of length at most $2r$ between the same vertices must agree when simple, since every cycle has length at least $8r$.

If a team containing such a player identifies two letters, its short route works for every player on that team. For another noncore player this follows from uniqueness. For a player in $C_0$, the only missing edges can be the four occurrences of $J$ on some heavy paths. A short route cannot use a missing edge and still have an alternative route avoiding all missing edges for that player. The symmetric difference of the routes is an even edge set and must contain the entire path carrying that missing edge, by degree two of the internal vertices. Thus all four occurrences would have to lie in the short route. Their span exceeds $2r$. This proves the assertion.

If some team is contained in $C_0$, it identifies all vertices of the light path. Any heavy letter identified with a light one by a team contained in $C_0$ is also identified with $s$. For other teams the short route from heavy to light meets a terminal along enabled edges. Hence no heavy components can merge by using light letters in this case.

Otherwise, connectivity on all letters is precisely connectivity by enabled path edges, by the short route assertion. The same holds on heavy letters alone, since a short route between them cannot traverse the whole light path. Adding the light letters can then merge heavy components exactly when all $A_i$ are enabled but no maximal $J$ in the second list is enabled. Indeed these are exactly the conditions that the first path connects the terminals and none of the others does. By upward closure this says the enabled sets are precisely those enabled by $\mathcal A$, or $\mathcal B=\mathcal A$. Conversely $\mathcal A$ has no team contained in $C_0$ by incomparability. This proves the lemma. $\square$

## 3. A supply of tests in every random interval

We recall the result on independent observations. At level $n$ take $2^n$ independent letters with common law on a polynomial-size alphabet, independently across levels. Each observer chooses a partition at every level. A language reports its label by testing the proposed $n$-bit name at an $n$-bit address, ignoring finitely many initial levels where names do not fit. All observers have a common base oracle. Form the graph of equality for at least one observer. Write $p_u$ for a letter mass and $w(u,v)$ for the largest minimum vertex mass on a path between two distinct connected vertices, endpoints included. The bottleneck theorem states that almost surely a meet exists precisely when
$$
D_n=\max_{u,v}\min\{2^n w(u,v),\ \min(p_u,p_v)/w(u,v)\}
\tag{2}
$$
is polynomially bounded, taking zero on an empty maximum. A meet is given by the common base and the component labels after deleting letters of mass at most $P(n)/2^n$ for an eventual polynomial bound $P$ on (2), using a default label on deletions. Otherwise no countable family is cofinal. This holds simultaneously for all finite lists of partition sequences. A joint label is the same degree as a finite join. One reads the finitely many individual labels in parallel and combines them by a polynomial lookup table. Conversely the joint label supplies each individual one. Thus our graph for a meet of joins is precisely $G_{\mathcal B}$.

Choose a parity $e\in\{0,1\}$ with infinitely many $2n+e\in T\setminus S$. Use the first $n2^n$ bits in lexicographic order at length $2n+e$ of $R$, grouped into $2^n$ words of length $n$. Each word supplies a letter. Use $\lfloor\log_2 n\rfloor$ bits for a uniform index among $h_n=2^{\lfloor\log_2 n\rfloor}$ possibilities, and a separate $\lfloor n/2\rfloor$ bits to declare the letter light precisely if all those bits are zero. Ignore small lengths. We have $h_n$ letters of each kind, with respective masses
$$
p_H=(1-2^{-\lfloor n/2\rfloor})/h_n,\qquad
p_L=2^{-\lfloor n/2\rfloor}/h_n.
$$
The observation languages use only levels with $2n+e\in T\setminus S$ and include the common base $B\oplus R_S$. They reduce to $B\oplus R_T$ by parallel queries, since word positions use just multiplication by $n$ and addition and the partitions are polynomial tables. These operations are available even in [TC⁰](https://doi.org/10.1016/S0022-0000(02)00025-9). Use constant partitions at inactive levels.

We detail why the simultaneous assertion is valid for all masks here. One must not invoke independence after a mask is chosen from the sample. In each finite probability estimate in the bottleneck proof, fix the relevant mask prefixes first. At active levels the letters are then independent of the common base data. For the meet estimate, condition also on all accessible base data. Inactive levels have constant observation and can be omitted. For the failure estimate, condition on all bits at other lengths, leaving the active level under test independent. Within its raw length no query to the base can see any of these bits. The block exception estimate uses only the active table. In the two circuit estimates at a fixed budget all accessible length prefixes have polynomial size in the tested input length, including the prefix of circuits for the proposed common language in the failure estimate. Add the two mask prefixes to the finite descriptions counted in those estimates. This increases the polynomial description bound $q$ there by a polynomial and the proof uses the enlarged $q$ in the probability threshold. The summable bounds after the union remain unchanged. The meet compilation simply forwards the base queries. The countable intersection over integer bounds and the two parities now works for all masks, including later choices depending on $R$.

For these masses a pair involving a light letter contributes at most one to (2). The same holds for two heavy letters joined within the heavy subgraph. If a heavy pair is connected only through light letters, the contribution is
$$
\min\{2^n p_L,p_H/p_L\},
$$
which grows faster than every polynomial. Thus failure is exactly separation of the connectivity tests at infinitely many levels. We can insert any one finite test of Section 2 at any sufficiently late active level. Use the designated letters of the two kinds and let every player see each unused letter as a separate singleton. Both kinds have more than enough letters eventually.

## 4. Scheduling the connectivity tests

Work on Cantor space. For each labelled pattern with $k$ variables write its failure set as the intersection of decreasing open sets $U_j$ in the space of ordered distinct tuples, $j\ge1$. Take one pattern per permutation orbit. For each $j$ partition $U_j$ into rectangles using the first common prefix depth at least $k+j$ for which the coordinate cylinders of a tuple are disjoint and their product lies in $U_j$. Every qualifying tuple has such a depth by openness, and its rectangle is identical for every point of the rectangle. At each bounded depth only finitely many of these tests occur across all arities, patterns and $j$.

For each rectangle take **all** cylinders at that depth as players, assigning every index the partition of its cylinder. Target the antichain on the $k$ specified cylinders in order. All other players remain present in the lemma. Give each rectangle its own sufficiently large active level, leaving infinitely many active levels for Section 5. Split the infinite set in two and process the countable requests successively. Unused levels receive constant observations.

For any fixed tuple of distinct indices, all but finitely many rectangle tests distinguish them as separate players. At each such test the lemma triggers exactly if the pattern agrees with the target, including all variables used, and the tuple lies in the rectangle up to a compatible permutation. The unused players prevent a larger pattern from triggering by dropping its extra variables. A tuple in its prescribed failure set triggers infinitely often, once for every $j$ in a matching order. A tuple outside it triggers finitely often since for each of the finitely many matching orders it eventually lies outside $U_j$, and for each $j$ the rectangles are disjoint. At each input length membership depends locally constantly on the index, giving continuity.

Conversely, whenever partition choices at each level depend continuously on the index into a finite set, separation at that level is clopen on each tuple space. Occurrence infinitely often is $G_\delta$. This proves exactness within this presentation, without claiming an upper bound for arbitrary continuous families of languages.

## 5. Avoiding unintended comparisons

Assign infinitely many reserved levels to each clopen subset $U$ of the index space, including the empty and full sets. There are only countably many. At those levels all indices in $U$ read the first bit of the uniform letter index. All others see a constant. No list of teams separates the two connectivity tests there. Every joint observation either reads that bit or is constant.

We use the following simultaneous independence fact. Almost surely at all sufficiently large active levels the whole first-bit table cannot be computed at a fixed polynomial budget by a circuit seeing the common base and any fixed finite tuple of observers constant there, even given their tables at other levels. Here the other levels may be queried through those oracles. Indeed condition on the other raw lengths and fix the mask prefixes, circuits and accessible partitions. The target consists of $2^n$ independent fair bits, so success on all addresses has probability $2^{-2^n}$. There are only $2^{\mathrm{poly}(n)}$ relevant descriptions at fixed budget and tuple size. Take a union bound and intersect the resulting probability-one events over all budgets and sizes.

The right side of (1) implies the left by transitivity. If it fails, take $C\in\mathcal B$ containing no member of $\mathcal A$. Choose a clopen $U$ avoiding $C$ and meeting every member of $\mathcal A$ by separating two finite sets of indices. The bit language on levels reserved for this $U$, zero elsewhere, joined with the base, lies below every join for $\mathcal A$. Each join has at least one observer seeing the bit there. It is not below the join for $C$ by the independence fact. This proves (1). The full and empty clopens similarly put each $X_i$ strictly between the endpoints. In particular the bit language on the empty clopen's levels is computed from the upper endpoint but from no one $X_i$.

Finally the meet when present is above the lower endpoint because that endpoint is a lower bound. In the failure case adjoining that endpoint to an escaping common language keeps it common and preserves each nonreduction. This also proves the assertions inside the interval. $\square$
