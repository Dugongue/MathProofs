# Counter closure with independent one-sided estimates

The records for a register need not encode its precise value. We give a test using upper estimates on forward and reverse changes, with different records, witnesses and errors in the two directions. No common choice across prefixes, registers or directions is needed.

Use the [counter program and ordinary MSO conventions](Counters.md). Guess named states with control labels and chosen branches. At a name $x$ write $\delta_r(x)$ for the prescribed change of register $r$. Require zeros at the start and at every guessed zero branch of the tested register. A potential edge $x\to y$ must respect the labeled control transition. We specify further tests on such edges.

## Data and test

Fix one register. Supply a nonempty unit set $U$ of size $B$, and disjoint error sets $E_x\subseteq U$ leaving at least one element of $U$ unused. Disjointness and the unused point are ordinary MSO conditions. Sizes are only used in the proof.

Supply at each name a nonempty list of nonempty blocks of candidate sets. Lists may be different in forward and reverse tests. A block is specified by a bounded tuple of individuals or sets with a supplied validity predicate and a membership test for a candidate set. Quantifying such a tuple suffices. No quantification over a set of sets is used. At a required zero use just the empty candidate in every block.

For a forward edge $x\to y$, require that for every target block $D$ at $y$ some source block $A$ at $x$ satisfies
$$
 \forall C\in A\quad \exists C'\in D\quad
 |C'|\le |C|+B\delta_r(x)+|E_x|.
$$
For the reverse test exchange $x,y$ as source and target and negate the change, keeping the error of the original tail $x$. In each test use a **sound ordinary formula** in place of the numerical inequality. One explicit test guesses local parameters in a fixed formula for a function and checks that it is an injection
$$
 C'\sqcup U_- \longrightarrow C\sqcup U_+\sqcup E_x.
$$
Here $U_-$ is $U$ just for a negative change and otherwise empty, and $U_+$ is defined similarly for a positive change. Use tagged copies and verify totality, functionality and injectivity. No claim is made that every true inequality admits such a description. Another concrete test appears below.

Accept if a halt name is reachable from the start by edges passing all tests. This is ordinary MSO reachability since names are individual points on boundedly many copies. The same construction allows independent scales and error sets for each register and direction.

## Soundness

Choose a simple path $x_0,\ldots,x_t$ from start to halt. For a register let $s_j=\sum_{i<j}\delta_r(x_i)$. Along any prefix, forward-reachable candidate sets meet every block of its last name. At the start all blocks contain the empty set. Given any target block use the promised source block, a reachable candidate in it and its permitted continuation. In particular for some candidate at position $j$,
$$
 0\le |C_j|\le B s_j+\sum_{i<j}|E_{x_i}|.
$$
The total error is strictly less than $B$ by disjointness and simplicity. Integrality gives $s_j\ge0$.

If a zero is required at position $j$, run the same argument backwards from its empty candidates to the start, using the reverse blocks. It gives $0\le -B s_j+\sum_{i<j}|E_{x_i}|$, so $s_j\le0$. Consequently the claimed zero branches are correct, and the decrement branches are legal by nonnegativity after decrement. The path is a genuine computation. The number of names bounds its length. This proves soundness including when the graph or auxiliary data differ entirely from the intended examples.

For fixed formula menus the quantifiers for all these tests add constant depth beyond the control labels. As in [the counter theorem](Counters.md), realization of the tests for every halting program forces undecidability. Noncomputably bounded realized lengths as a function of total description budget likewise preclude a computable bound on minimum representative sizes by [reflection](../SeeseGrowth/Escape.md).

## Many unreliable channels

At each name supply a set of channels and a nonempty family of nonempty channel subsets, called quorums, any two intersecting. Each channel has a nonempty family of candidates. For each quorum take the union of its channels' candidates as one block. Suppose that on an intended step in a given direction there are a source quorum and target quorum such that every candidate on the former passes comparison to every candidate on the latter. Then each target block contains a candidate on the good target quorum by intersection. The good source quorum supplies the required source block. Good quorums need never be marked, and can change with the step.

For a concrete family, use the leaves of a supplied full ternary tree of height $h$ as channels. At each visited internal node retain any two children and continue to the leaves. Such a subtree is named by a set and checked by the local rules. Two choices retain a common leaf by induction. A hidden fraction $(2/3)^h$ of channels can therefore suffice even as it tends to zero.

## Tolerating large changes in the representatives

One comparison test guesses corrected sets $P,P'$ with a locally supplied bijection between $P'\sqcup U_-$ and $P\sqcup U_+$. It also verifies injections of $C\triangle P$ and $C'\triangle P'$ into disjoint subsets of $E_x$. This implies the inequality by the triangle bound. Every formula for a map can use fresh unary advice. In particular the corrections can be entirely different on the two edge incidences of a name.

As a geometric application take [two chains of nested chords](../SeeseGrowth/Prefixes.md), one for keys and one for register values. Take one clock marker per time as a name, control labels on those names and candidate markers per role. Give distinct time keys prefix lengths more than $4k$ apart for a fixed $k$. Suppose each marker has a nonempty supplied list of trial outputs whose key sets all differ from its intended key by at most $k$ points. Testing whether some key outputs differ by at most $2k$ groups markers exactly by time. This uses bounded point quantifiers. Suppose the value outputs on a good quorum for each required incidence are within $k$ points of a prefix of length $B$ times the true register value. A zero can be replaced by the empty candidate by definition. Choose $B>2k(t+1)$ for $t$ steps, with disjoint supplied error sets of size $2k$ per name. Each half of an error set takes a boundedly described injection from the discrepancy. If the strips of $B$ new positions admit local bijections to $U$, the corrected prefix comparison works, reversing the roles for a decrement. This supplies the test even with arbitrary outputs outside the good quorums. For $k=0$ one can use $B=1$.

The application requires ordinary lists, the specified error sets and the local bijections. The existence of an underlying vertex-minor by itself gives none of these ordinary descriptions.
