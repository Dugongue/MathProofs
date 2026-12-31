# An almost full orbit or almost all vertices fixed

For a simple graph $Z$ let $o(Z)$ be the number of vertex orbits, $a(Z)$ the largest orbit size, $f(Z)$ the number of vertices individually fixed by the entire automorphism group, and $m(Z)$ the maximum number moved by **one** automorphism. Write $N=|V(Z)|$. A graph is modular-prime if its only nonempty modules are singletons and the whole graph. A module is a set on which each outside vertex has constant adjacency.

**Theorem 1.** Fix any $0<\eta<1$ and integer $k\ge3$. There is a polynomial-time many-one construction on a pair of graphs $X,Y$. It produces a $k$-connected modular-prime bipartite graph $Z$ of diameter three, with $O_{\eta,k}(N)$ edges, bounded degeneracy and a vertex cover of size at most $N^\eta$. It has the following alternatives.

* If $X\cong Y$, there is a single orbit of size at least $N-N^\eta$. Moreover one involution moves at least $N-N^\eta$ vertices.
* If $X\not\cong Y$, at least $N-N^\eta$ vertices are individually fixed by the full group.

Both bounds can be made strict. The same graph works for all four statistics. In particular a single promise instance separates $o(Z)\le N^\eta$ from $o(Z)\ge N-N^\eta$. No approximation guarantee on the intervening interval is required.

## Construction

Assume the inputs have the same order $n$, replacing a trivial unequal-size instance by a fixed negative pair if necessary. Pad both by equally many isolated vertices so $n$ exceeds any required constant. Equality after padding is equivalent to the original comparison by cancellation of isolated vertices. Put
$$
t=\lceil\log_2(n+2)\rceil,\quad B=2^t,
\qquad b>\max(4,3/\eta),\quad r=bt
$$
with $b$ a fixed integer. Partition the $r$ positions into $b$ successive blocks of size $t$. Write $X_0=X$ and $X_1=Y$.

First construct the following bipartite graph with no colors.

* The left side contains markers $s_{i,e}$ for each position $1\le i\le r$ and $e\in\{0,1\}$. For each marker, add to the left a private set of $n+i$ vertices carrying a copy of $X_e$ enlarged by $i$ isolated vertices. Encode the copy by the following right vertices, each with precisely the indicated neighborhood. Include one singleton for each private vertex, a pair consisting of that vertex and its marker, and one pair for each edge of the enlarged graph with its two endpoints. Thus no edges are drawn inside the left side.
* On the right put an address $(j,u)$ for each block $j$ and word $u\in\{0,1\}^t$. For each of the $t$ markers selected by that word at the positions of block $j$, join the marker to the address by a fresh path of length three. Its internal vertices in that order are a right connector and a left port.
* Finally put all $B^b$ binary strings of length $r$ on the left. Each is adjacent to exactly its $b$ block addresses.

Add $c=k+1$ anchors on each side. Join each anchor to every old vertex on the opposite side. Between the two anchor sets include all edges except a perfect matching. This finishes $Z$.

## Structural checks

The old left side has $B^b+O(r(n+r)+btB)$ vertices. The old right side has
$$
R=O\big(btB+r(n+r)^2\big)
$$
vertices. In particular $N=B^b+O_{\eta,k}(n^2\log(n+2))$, and the number of vertices other than strings is $o(N^\eta)$. The right side is a vertex cover. There are $bB^b$ string edges before anchors, $3btB$ edges on the marker-address paths and at most twice as many incidence edges as there are right vertices encoding copies. Adding anchors costs $O_k(N)$ edges. Delete the strings, then the ports, the old right side, the old left side and finally the anchors. Each vertex has at most $b+c$ remaining neighbors when deleted.

After deleting fewer than $k$ vertices, at least two anchors remain on each side and at least one old vertex remains on each side. All remaining old vertices on either side share an opposite anchor. The two sides are linked by a surviving anchor edge, and every anchor has an old neighbor. This proves connectivity after the deletions. Before deletions, any two vertices on the same side have a common anchor neighbor. For a nonadjacent opposite-side pair, use a path through two anchors joined by an edge, avoiding the at most one excluded partner at each end. Nonedges between opposite sides exist, so diameter is exactly three.

The old neighborhoods on each side are distinct. On the right this follows from the singletons, distinct pairs (the connector pairs use distinct ports) and the disjoint nonempty port lists at addresses. On the left a private vertex has its own singleton, a port sees one address, and a string sees its specified $b$ addresses. Markers see neither an address nor a singleton and have disjoint nonempty connector lists. Ports are distinguished by their connectors. Adding the anchors preserves these distinctions. Anchors are pairwise distinguished by their missing partners and have degree the opposite side size minus one. Every old vertex misses at least two old vertices opposite it. A proper module in a connected bipartite graph lies in a single side, since otherwise no outside vertex could be adjacent to all its members and it would have no outside neighbor. In one side all members of a module must have identical neighborhoods. This proves modular primality.

## Orbits

The two sides have different sizes, so all automorphisms preserve them. The degree test above distinguishes the anchor sets. In the old graph, right vertices of degree $t+B^{b-1}$ are exactly the addresses. The preceding distinctions by address and singleton counts recover the four left types, and the paths through connectors and ports recover the marker list at each address. The pairs incident with a marker and a private vertex recover its private set, whose size determines $i$. The pairs within the set recover the graph. Hence a marker can only be interchanged with its mate at the same position. Such an interchange requires $X\cong Y$ since the same number of isolated vertices was added.

On negative inputs all markers are therefore fixed. The recovered marker lists fix every address and then every string. On positive inputs every subset of positions can be flipped. Swap the selected pairs of markers and their private structures using a fixed isomorphism in one direction and its inverse in the other. Permute addresses and strings by flipping exactly the selected bits and carry the corresponding paths along. Fix the anchors. These are automorphisms and give all translations on the strings. Each nonidentity translation is realized by an involution. This proves Theorem 1. $\square$

## Complexity consequences

**Theorem 2.** For fixed rational $0<\eta<1/2$, the following promise comparisons are polynomial-time many-one equivalent to GI, with the first regime interpreted as yes.

| Statistic | Yes | No |
|---|---|---|
| Number of orbits $o$ | $\le N^\eta$ | $\ge N-N^\eta$ |
| Number of fixed vertices $f$ | $\le N^\eta$ | $\ge N-N^\eta$ |
| Largest orbit $a$ | $\ge N-N^\eta$ | $\le N^\eta$ |
| Maximum moved by one automorphism $m$ | $\ge N-N^\eta$ | $\le N^\eta$ |

Use sufficiently large orders to keep the regimes disjoint. The forward reductions satisfy all the restrictions of Theorem 1. The reverse reductions apply to arbitrary graphs on the given promises.

**Proof.** The forward assertions follow immediately, since the complement of the string set has size $o(N^\eta)$. For the reverse direction use the following tests on individual vertices.

* For $o$, test whether the vertex has an earlier vertex in its orbit, in the input order. Exactly $N-o$ tests succeed.
* For $f$, test whether the vertex can be moved, giving $N-f$ successes.
* For $m$, the same tests suffice. If $u$ vertices can be moved, a uniform automorphism moves at least $u/2$ in expectation since each nonsingleton orbit has size at least two. Thus $m\le u\le2m$.
* For $a$, for each vertex $v$ use a separate list of $N$ tests for membership in the orbit of $v$. Take the disjunction of the resulting large-list decisions.

Each single membership test is a colored GI instance with one vertex marked on either side. Both existential variants are disjunctions of these tests. It remains to distinguish a list with at least $N-N^\eta$ successes from one with at most $2N^\eta$ successes. Split the first $\lfloor\sqrt N\rfloor^2$ entries into $\lfloor\sqrt N\rfloor$ equal blocks. Ask whether some block consists entirely of successes. In the first case there are too few failures to spoil all blocks. In the second there are too few successes to fill a block. Bounded lengths can be decided directly.

All these tests use polynomial-size logarithmic-depth monotone formulas. To see the reduction to one GI instance, let $P(A,C)$ encode an ordered pair by two side colors and a fresh uniquely colored apex adjacent to all vertices. Then $P(A,C)\cong P(B,D)$ expresses conjunction. Disjunction of $A\cong B$ and $C\cong D$ is equivalent to
$$
P(A,C)\sqcup P(B,D)\cong P(A,D)\sqcup P(B,C),
$$
since connected components must match in one of two ways. Balance the formulas so the constant duplication per level has only polynomial cost. Remove colors at the end, for example by attaching to each original vertex at least two leaves with the number depending injectively on the color. This proves Theorem 2. $\square$

Consequently **pure promise** membership for either orientation in $\mathsf{UP}$ is equivalent to membership of GI in the corresponding orientation. The same holds for $\mathsf{FewP}$ and for two-sided unambiguity. More explicitly, a yes-side unambiguous verifier for any displayed comparison gives GI in $\mathsf{UP}$, and a no-side verifier gives nonisomorphism in $\mathsf{UP}$. The reduction queries only promised instances. Conversely, total GI verifiers apply to the single output of each reverse reduction.

**Corollary 3.** Fix $0<\epsilon<1/2$. Even on the graphs of Theorem 1, one of the following unambiguous approximation procedures for the number of vertex orbits would suffice for $\mathrm{GI}\in\mathsf{UP}\cap\mathsf{coUP}$.

1. A two-sided factor $N^{1/2-\epsilon}$.
2. A one-sided factor $N^{1-\epsilon}$, in either specified direction.
3. Additive error $N/2-N^\epsilon$.

It suffices that the procedure have exactly one accepting computation with the stated accuracy on each of the two regimes. Choose a rational $\eta<\epsilon$. The ratio $(N-N^\eta)/N^\eta$ eventually exceeds the square of the first factor and the second factor itself. The additive intervals are disjoint across $N/2$. Fixed rational exponents with a little slack suffice for all comparisons. Threshold the answer on that unique computation. The same proof applies to the other statistics, using the corresponding direction. With a polynomial number of successful paths, all accurate, the same construction yields $\mathsf{FewP}\cap\mathsf{coFewP}$.

There is also a converse for exact computation. If both GI answers are unambiguous, certify every pairwise orbit test by guessing its answer and using the corresponding unambiguous computation. This recovers the full orbit partition in total unambiguous polynomial time, so in particular all three approximation hypotheses for $o$ are equivalent to two-sided unambiguity of GI. This converse concerns the orbit partition and its statistics, without inferring maximum support from the partition.
