# Automatic cycle constraints and the exact solution spaces of two hereditary families

Consider finite simple graphs up to isomorphism, ordered by induced subgraph. Write $C_j$ for a cycle on $j\ge 3$ vertices and $P_n$ for a path on $n$ vertices. A family is hereditary if it is closed downwards. Families have the topology of pointwise convergence of their membership bits.

We ask for two hereditary families. For every $j\ge 3$ and $n\ge 1$ at least one must contain

$$
D(j,n)=n C_j\ \sqcup\ P_n,
$$

where the first term denotes $n$ disjoint copies. The families are confined to disjoint unions of paths and cycles with at most one distinct cycle length per graph. For a list of sets $B$ of two or three distinct lengths impose the same upper bound in each family. It may contain at most $|B|-1$ of the cycles with lengths in $B$. Require each length to lie in at least one two-element constraint. Normalize the order of the two families by putting $C_4$ in family zero.

A relation on lengths is **automatic** if a finite automaton reads their binary representations in parallel, least significant digits first with zero padding. Use separate relations for the two arities. Permutations of the same set count as just one constraint. Incidence counts sets containing a length.

## 1. Exact realization under automatic constraints

**Theorem 1.** Every effectively closed subset $P$ of binary sequence space is computably homeomorphic to the normalized space of solutions for automatic constraints of incidence at most three. Both maps are uniform in a description of $P$ by an enumeration of forbidden prefixes. In this realization the even cycles can be prescribed as follows. Family zero contains $C_{4i+4}$ for every $i\ge0$, and on a fixed infinite computable increasing subsequence of the other even lengths family one records the input bits. Every remaining even cycle belongs to family zero.

With only two-element constraints every nonempty normalized solution space is finite of cardinality a power of two or homeomorphic to Cantor space. Thus allowing triples changes even the possible finite counts.

**Proof.** Each cycle belongs to at least one family. If it belongs to both, its neighbor in a two-element constraint cannot occur. Consequently each cycle belongs to exactly one family, and its entire chain must occur there. Every permitted graph containing this cycle is an induced subgraph of a sufficiently large member of the chain. Both families have some cycle by a two-element constraint and so both contain every linear forest. Thus solutions are precisely proper two-colorings of the constraint hypergraph, meaning that no constraint is monochromatic. The inverse map is computable by finite graph inspection. For binary constraints each connected component admits two complementary orientations whenever a coloring exists. The component of 4 is pinned. Choosing one representative in every other component gives the claimed topological classification, without asserting effectiveness of that choice.

We construct the hypergraph in two steps. First produce a countable Boolean circuit with automatic wiring, consisting of input bits, a false signal $F$, OR gates, complemented wires and assertions that designated signals are false. For given input, all wire values are unique before enforcing assertions.

Indeed a deterministic machine scans the enumeration of forbidden prefixes and checks each against the given input. It signals rejection just upon finding a match. Use a one-sided tape with one read-only input bit per cell and finitely many work tracks. Such a machine can return to the beginning to check each prefix, preserving the simulation on a work track. Encode head state at the head cell. At time zero all mutable bits are prescribed by the initial configuration. At time $t+1$ each mutable cell bit is a fixed Boolean function of the three neighboring cell records at time $t$ (the center included), with a special rule at the left boundary. Use any total completion on malformed neighborhoods. This follows directly because the head moves at most one cell. Compute a rejection indicator at every space-time site and assert that each is false. The finite truth tables can be written as OR gates with complemented inputs by De Morgan's laws. Hardwired bits use $F$ or its complement. A prescribed output that is just a wire can instead be written as the OR of two copies. Thus the signals and gates are indexed by a finite tag and at most two nonnegative coordinates. Their relations use only coordinate copying, zero tests and successor. Unrolling the finite past of any signal computes its value with finitely many input reads.

Second, use colors relative to $F$. For each gate $z=x\lor y$, where literals may be complemented, use the nonmonochromatic triples

$$
(x,y,\neg z),\qquad(\neg x,z,F),\qquad(\neg y,z,F).
$$

The first forces $z=x$ when $x=y$. The last two force $z=1$ when either input is one. The correct value satisfies all three. An assertion $x=0$ uses the disequality pair $(x,\neg F)$. All occurrences below use distinct ports, even when representing the same literal.

Here are details ensuring both incidence and binary automaticity. For each signal $w$ take a ray $(w,j)$ for $j\ge0$ with disequality edges between consecutive positions. Position zero carries the value of $w$ and the parity of the position implements complementation. Assign each literal occurrence a separate positive position on its ray, with parity as required. The occurrence is indexed by gate or assertion site, constraint number and place within the constraint. Each position has at most one additional constraint.

Use two ray coordinates $(j_1,j_2)$ for every ray, indexed by a fixed automatic path visiting all pairs once. Such a path starts at $(0,0)$ and traverses successive diagonals $j_1+j_2=m$ from $(0,m)$ to $(m,0)$, then steps to $(0,m+1)$. Its successor is automatic, including the wrap step. Vertex parity along the path is

$$
\binom{m+1}{2}+j_1\pmod 2,
$$

computed from $m$ modulo four and $j_1$ modulo two. Give an occurrence with coordinates $t,i$ and finite tag $b<B$ the port
$(4(Bt+b+1),4i+\delta)$, with $\delta=0$ for positive and $\delta=1$ for negative polarity. The first coordinate is even and the diagonal sum is 0 or 1 modulo four respectively. Use one common $B$ for all occurrence types.

Write $j\ge0$ as a fixed number of low tag bits followed by four interleaved binary streams for $t,i,j_1,j_2$. Take unused coordinates zero. This is a bijection onto all tags and four-tuples if the tag alphabet is padded to a power of two. Unused tags or malformed coordinates are called invalid. Use length $8j+3$ for valid ray positions except that input origins use $8j+6$ instead. The unused names are filled deterministically as follows. Within each block of lengths $8j+3$ through $8j+10$ refer to a length by its offset. Impose disequalities

* between 4 and 5 and between 5 and the next block's 4,
* between 4 and 7, between 7 and 8, and between 8 and 9,
* between 9 and 10,
* between 7 and 6 when 6 is unused, and between 8 and 3 when 3 is unused.

Finally join the $F$ origin by disequality to offset 9 of block zero. The $F$ origin has only one ray edge and no occurrence. Every vertex now has incidence at most three. Normalizing cycle 4 puts every block's offsets 4,8,10 in color zero, and 5,7,9 in color one. Thus $F$ is zero. Only the indicated input origins among even lengths can have color one. Their indices are increasing with the input coordinate since interleaving zeros preserves numerical order.

All tracks use the same interleaving rate, including for reserved input positions. Extraction of offsets and block indices uses finite carry. The tests on decoded streams use equality, addition, successor, fixed multipliers and congruences, all recognized with finite carries and residues. Existentially guessed auxiliary tracks can be projected out by nondeterminism with extra trailing zero padding. This proves automaticity. Every input avoiding all forbidden prefixes gives exactly one normalized coloring and all colors can be computed from that input. Conversely the reserved even positions decode the path. This proves the theorem.

## 2. Three decision levels on the same automatic format

**Theorem 2.** Ordinary feasibility is $\Pi^0_1$-complete. Existence of a computable solution is $\Sigma^0_3$-complete even on feasible instances. Requiring both families to contain cycles of unbounded even lengths makes feasibility $\Sigma^1_1$-complete even on instances with a computable ordinary solution.

**Proof.** Ordinary infeasibility has a finite coloring obstruction by binary compactness. A forbidden empty prefix conditional on halting gives the lower bound. For a computable coloring the assertion that some program is total, binary and satisfies all tests has form $\exists e\,\forall n\,\exists s$ by checking the first $n$ tests and bits within $s$ steps.

For hardness take any predicate $\exists n\,\forall y\,\exists z\,R(n,y,z)$ with decidable matrix and suppressed instance parameter. Let $D$ be the nonempty effectively closed set of binary sequences disagreeing at position $i$ with each convergent binary diagonal program value $\varphi_i(i)$. It has no computable member. Write $D_s$ for the clopen approximation checking indices below $s$ for $s$ steps.

Use one binary track for a first-one marker selecting $n$, one auxiliary sequence and countably many binary columns interleaved computably. If the first $s$ marker bits are zero require the auxiliary sequence in $D_s$. Once $n$ is marked require column $y$ in $D_s$ whenever no $z<s$ witnesses $R(n,y,z)$. These are effectively closed constraints. Without a marker they are feasible but admit no computable tuple. With a marker any failed $y$ forces a noncomputable column. If all witnesses exist, find the first for each $y$ and choose a computable extension satisfying the finitely many nested requirements on that column. The auxiliary requirements are also finite. Apply Theorem 1.

The recurrence condition is arithmetic in a coloring, giving analytic membership. For hardness start with a recursive tree on finite sequences of natural numbers containing the empty word. Require the completed blocks of a binary sequence parsed as $0^{a_0}1\,0^{a_1}1\cdots$ to describe nodes of the tree at every finite stage. Failure is enumerable and all zeros always works. Both families see unbounded even lengths exactly when the path has infinitely many ones. Such paths correspond homeomorphically and degree-preservingly to infinite branches of the original tree. Ill-foundedness of recursive trees is analytic-complete by the standard tree normal form (equivalently use existence of a branch through a uniformly recursive tree as the definition of a lightface analytic predicate). This proves the last assertion.


## 3. Removing the budgets by passage to finite hosts

Allow instead two pointwise subsequential limits of induced-subgraph families of a given sequence of finite graphs of maximum degree two. Take the two subsequences independently. Require the same chains $D(j,n)$ to be covered. No budgets or restrictions on mixtures of cycle types are imposed.

**Theorem 3.** For computable sequences of finite hosts the normalized solution spaces are exactly, up to computable homeomorphism, the effectively closed binary classes relative to the halting set. Every such class has a presentation in which each covering pair separates all the cycle types between its slots. Ordinary existence for uniformly computable host sequences is $\Pi^0_2$-complete.

**Proof.** A candidate limit must match each finite prefix of its membership bits at arbitrarily late indices. Failure for a specified prefix is enumerable relative to the halting set. Chain coverage is closed effectively. Normalize by requiring cycle 4 in slot zero. Thus the assertion follows in one direction. Emptiness is enumerable in the halting set by finite subcover, giving the stated upper bound.

For the converse use forbidden-prefix bits computable in the halting set. Indeed, for an enumeration relative to that oracle, forbid a word if a prefix of it was listed within as many steps as the length of the word. Approximate each such bit computably with eventual stabilization by finite-stage halting answers. Use a fixed circuit with one OR calculation per nonempty word testing that some bit differs from the word, asserting that output true precisely for the forbidden words and leaving it unconstrained otherwise. The empty word uses a false constant output. Convert to rays and constraints as before. Here automaticity is unnecessary. Assign distinct ports computably by occurrence indices, reserving even and odd positions as needed. Use a fixed computable enumeration of all ray positions by cycle lengths starting with $F$ at 4. The only variable constraints are the assertions. Thus there is a computable sequence of finite hypergraph approximations stabilizing on each finite vertex set, using fixed addresses for all potential edges. For example encode each occurrence at a ray position larger than its gate index, so only finitely many tests need be simulated on a finite vertex set. Importantly, the coloring from a valid path is computable without the halting set since all gate values are determined before checking assertions.

At stage $s$ for every $1\le d\le s$ issue a host for each independent subset of the first $d$ vertices in that stage's approximation, meaning a subset containing no edge. The host is a path on $s$ vertices plus $d$ copies of each selected cycle. Each stage is finite and nonempty.

In each limit the cycle types present form an independent set by stabilization. A covering pair must partition all types because each has a disequality neighbor. Thus each slot covers a whole chain, forcing the depth $d$ along its subsequence to tend to infinity. For any fixed graph of maximum degree two, membership in this limit now means exactly that all its cycle lengths belong to the selected class. Indeed the copies suffice eventually and the long path accommodates any linear forest. This determines all bits computably from the coloring. Conversely any legal color class occurs by taking its restriction to the first $d$ indices at successively later stages when these finite constraints have stabilized. This constructs the desired limits. The maps on solutions are computable even though finding the subsequences is not required. Finally a $\Pi^0_2$ condition can be coded as an oracle-closed class consisting of all sequences if true and none otherwise, proving hardness.

## Context

The constructions refine the distinction between arbitrary and effective coloring. See J. B. Remmel, *Graph colorings and recursively bounded Π⁰₁ classes*, Annals of Pure and Applied Logic 32 (1986), 185–194, and [Davis, Hirst, Pardo and Ransom](https://arxiv.org/abs/1804.09638) on reverse mathematics of hypergraph coloring. [Cha Zhengxuan](https://hexagonmath.org/pdf/2612.03970v1) studies chromatic profiles of automatic graphs. Our incidence relations are hypergraph relations and are not required to preserve word lengths. The cluster-point jump is classical in general spaces, see [Brattka, Gherardi and Marcone](https://arxiv.org/abs/1101.0792). The extra realization here uses two covering limits of finite degree-two hosts with the entire solution space preserved.

## 4. One fixed automatic relation suffices

**Theorem 4.** There is a single automatic system satisfying the incidence-three bound above for which the following three problems on a finite list of prescribed cycle colors are respectively $\Pi^0_1$-complete, $\Sigma^0_3$-complete and $\Sigma^1_1$-complete.

1. Does the list extend to a normalized solution?
2. Does it extend to a computable normalized solution?
3. Does it extend to a normalized solution in which each family sees arbitrarily large even cycles?

The second hardness holds on extendible lists and the third even on lists with computable extensions. All hard instances can be taken to be initial segments on the distinguished input subsequence alone.

**Proof.** Enumerate all enumerators of forbidden binary prefixes, with path classes $P_e$. Form the effectively closed class

$$
 Q=\{0^\infty\}\ \cup\ \bigcup_{e\ge0}0^e1P_e .
$$

To enumerate its forbidden prefixes, dovetail the enumerators and prefix each violation at index $e$ by $0^e1$. Apply Theorem 1 once to $Q$. In the fixed system impose the bits $0^e1$ on the first $e+1$ distinguished even positions. The remaining input sequence can now be exactly any element of $P_e$. Both conversion maps are computable and adding the prefix changes neither computability nor recurrence of ones. Family zero always has arbitrarily large even cycles. Thus the three lower bounds, including their promises, follow from the uniform constructions of Theorem 2. The upper bounds there are unchanged by finite pinning. This fixes even the wiring of the verifier across all input instances.
