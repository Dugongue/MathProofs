# All block lengths for exact cellular coarse-graining

## 1. Result

Fix a permutation $\pi$ of a finite alphabet $T$ with at least two elements and at least one fixed point. The target cellular rule sends $(a,b,c)$ to $\pi(b)$. For a supplied one-dimensional nearest-neighbour cellular automaton $F$ on a finite alphabet $S$, a block map of length $N$ to this target is a function $P:S^N\to T$ satisfying
$$
 P\bigl((F^N x)_{[0,N-1]}\bigr)=\pi\bigl(P(x_{[0,N-1]})\bigr)
 \qquad (x\in S^{\mathbb Z}).
$$
Translation gives the rule at every block.

**Theorem.** It is computably enumerable complete to decide whether there exists any length with a nonconstant block map. The same is true with an onto map required. This holds for each fixed target as above, in particular the binary identity. We may require $N\ge2$. For the same targets, prescribing the length in unary gives PSPACE-completeness, proved in Section 6.

In the binary identity case our reduction gives an exact threshold. From a machine first reaching a designated accepting configuration at time $t$ one obtains an automaton with the following successful lengths:
$$
N\ \ge\ 2+\left\lceil\frac{t+1}{2}\right\rceil .
$$
Here accepting means a designated persistent head state at the left end, with the rest of the tape arbitrary. A machine never accepting gives the empty set of lengths. We also describe all block maps, including constants, in the constructed family.

Song and Grochow [Sections II and V](https://arxiv.org/abs/2012.12153) discuss the all-size coarse-graining question for elementary rules. Our result concerns its generalization to supplied finite source alphabets. Even for a fixed binary identity target in this generalization there can be no computable bound on the first successful length as a function of input size, and no complete computably checkable certificate system for negative instances. Indeed the positive instances can be enumerated by testing all lengths and tables on the three-block light cone.

## 2. Intervals protected from outside signals

Take a deterministic one-tape machine on the half-line, started at cell $1$ on a blank tape. It reaches a persistent accepting head at cell $1$ exactly on the desired halting event, by explicitly returning home before accepting. This version of acceptance is computably enumerable complete.

Use a permanent blank background $q$, two oriented delimiters $L,R$, and work cells with clock and tape tracks. Delimiters are stationary and never created. An $L$ survives exactly when its right neighbour is a work cell, ignoring its left neighbour. An $R$ does the reverse. Every failure sends the failing cell to $q$. A work cell remains a work cell only if its left neighbour is work or $L$ and its right neighbour is work or $R$. Thus $q$ erases adjacent work. No work cell can turn into a delimiter.

Consider $L$ followed by $m\ge1$ work cells and then $R$. Until a failure this interval evolves independently of the exterior. If any work cell fails, all its work cells and both delimiters are eventually erased.

The clock word required between the delimiters is
$$
 l^* H^\pm r^*,
$$
where there is exactly one head, carrying either sign. Each work cell checks both incident pairs in the clock word with delimiters. The allowed pairs are precisely those appearing in this language between $L$ and $R$. This forces the stated form, since $l$ cannot be followed by $r$ or $R$, and a head can be followed only by $r$ or $R$. In particular every incorrect clock causes a failure. A $+$ head moves one site right making the old site $l$, except at $m$ where it stays and turns to $-$. A $-$ head moves left leaving $r$, except at $1$ where it stays and turns to $+$. Each head move can be read by the receiving neighbour. This is a radius-one clock of exact period $2m$, including $m=1$.

The tape track uses a symbol per tape cell, optionally with a machine head and state. The ordinary update is the standard radius-one simulation of one machine step. The head writes at its site and the receiving neighbour reads the transition from the old head and symbol. A persistent accepting head stays in place. Use a permanent left-end tape mark at cell $1$ in the clean simulation, and supply an ordinary blank outside the right end. In particular the last cell has no special right-boundary transition. The blank here is a work-tape symbol, distinct from $q$. Malformed tape neighbourhoods can be given total default updates. A triple of ordinary headless blanks always stays blank.

The following tape instructions override the ordinary update, subject to the preceding structural checks.

* At $H^-$ in cell $1$, check for the accepting head. If absent, send this work cell to $q$. If present, replace its tape entry by the clean starting entry with the machine head and left mark.
* At any other $H^-$ write an ordinary blank.
* At a work cell with $H^-$ immediately to its left, write an ordinary blank as well.

All instructions are nearest-neighbour tests. They determine a finite table effectively, with arbitrary choices between otherwise conflicting tape defaults on invalid clock words. The structural checks always take precedence.

## 3. Exact time seen by the acceptance check

Start the clock at $H^+$ in cell $1$ with the clean starting tape. At time $m-1$ the clock has $H^+$ at $m$, and at time $m$ it has $H^-$ there. At time $2m-1$ it first has $H^-$ at $1$.

At that instant cell $1$ has the tape entry of the unrestricted half-line computation at time $2m-1$. First, the earliest time at which the half-line computation can change the blank at $m+1$ is $m$. Consequently the earliest possible influence of substituting a blank boundary on cell $1$ is time $2m$. Second, the returning clock visits site $j$ at time $2m-j$. The erasure is written at time $2m-j+1$, and therefore cannot affect cell $1$ before time $2m$. Its additional erasure at $j+1$ can affect it only later. These light-cone bounds prove the assertion.

Irrespective of the initial tape, an entire return sweep ending in a successful check leaves the clean starting tape at the next step. In fact after the step with the returning head at $j>1$, every site from $j$ to $m$ is blank. This follows by downward induction. Sites $j,j+1$ when present are explicitly cleared and the rest have blank neighbourhoods. At the final turn the extra clearing of site $2$ if present prevents any spurious write from site $1$. For $m=1$ there is just the check and restart.

Call an interval **persistent** if its two delimiters and all its work cells survive forever. Even from an arbitrary word such an interval must have a valid clock and eventually finish a whole return sweep, so it enters the clean cycle. Conversely, starting clean produces such a cycle precisely when the machine accepts by time $2m-1$. In that case every persistent interval of this length eventually follows the same cycle of exact period $2m$. Its phase even before it joins that cycle is given by its clock, numbered from zero at $H^+$ in cell $1$.

## 4. All possible observations

For an $N$-letter word record the positions of all wholly contained persistent intervals, endpoints included, and their phases. These intervals are disjoint and are recognized from the word alone, for example by finite iteration of the isolated interval until failure or repetition. Conversely any disjoint placement of eligible intervals with arbitrary phases is realized by taking their clean cycles and filling all remaining sites with $q$.

In any exterior, after one step the same intervals occur with phases advanced by one. Persistence implies the forward assertion. Conversely an interval persistent from the next step must already have had the same two delimiters and work sites, since none can be created and $q$ is permanent. It was therefore already persistent. This rules out new intervals formed by erasing some of the old delimiters.

We claim every block map depends only on this record. Put $q$ everywhere outside the word. Only finitely many nonbackground sites remain, and the set of work and delimiter sites decreases until it stabilizes. In the stabilized pattern, starting at any work cell, the whole consecutive work run has $L,R$ at its ends, by the neighbour checks and finiteness. Every remaining delimiter borders such a run on its inward side. Thus the word eventually consists of exactly the indicated clean cycles and $q$ elsewhere. Two words with the same record have identical evolutions from some time onward in this exterior. Use a sufficiently large time $jN$ and cancel $\pi^j$ in the block identity to see that their labels are the same.

On the finite set of records let $U$ advance every phase by $N$ modulo its own period. All maps are now given by one independent choice on each orbit of $U$. On an orbit of length $d$ choose any value fixed by $\pi^d$ at one point and propagate by $\pi$. The preceding arguments prove necessity and also sufficiency in arbitrary exteriors. In particular the number of maps is
$$
\prod_{\mathcal O}|\operatorname{Fix}(\pi^{|\mathcal O|})|.
$$

## 5. Consequences

If the machine never accepts, only the empty record is available at any length. If it accepts at time $t$, the first eligible interior size is $\lceil (t+1)/2\rceil$. For the binary identity, assigning one to nonempty records and zero to the empty record gives the stated threshold, with necessity by the classification.

For the general permutation choose an eligible $m$ divisible by its order. Take arbitrarily large $N$ coprime to $2m$. For each placement of just one such interval inside the word there is an orbit of records of length $2m$. Use distinct placements for the different target cycles, possible for sufficiently large $N$. Each target cycle length divides $2m$, so propagate around the corresponding orbit to cover it. Use one fixed point on all remaining records. This yields an onto map. The effective reduction, together with enumeration, proves both completeness claims.

## 6. A prescribed length

**Theorem.** For each fixed permutation target from Section 1, given the explicit nearest-neighbour source table and unary $N$, the nonconstant and onto problems are both PSPACE-complete.

For the upper bound put a directed edge from $u$ to $v$ between length-$N$ words whenever $v$ can result in the middle block from $u$ and some two neighbouring blocks. Test this by enumeration in polynomial space. Each edge prescribes $P(v)=\pi(P(u))$. In each weak component try each possible label at its lexicographically first vertex. To propagate a choice, use the lifted undirected graph joining $(u,a)$ to $(v,\pi(a))$ for each directed edge and label $a$. A choice works if and only if for every vertex of its component exactly one label is reachable from the starting pair. Indeed every path forces the resulting label and traversing one more edge checks its equation.

Both reachability tests use deterministic polynomial space. The logarithm of the number of vertices is polynomial, so recursively testing paths of length at most a power of two by enumerating midpoints has polynomial depth and polynomial space per level. Enumerate component representatives by testing for earlier connected words. Record the subsets of $T$ obtainable as images so far, starting with the empty subset, updating by unions with each feasible image of the next component. All enumerations can reuse space, and the subset table has constant size. Test for size at least two or for the entire target at the end.

For hardness fix a deterministic polynomial-space decider for any language in PSPACE. Compile an input into a one-tape machine on blank input, by using a polynomial chain of states to write it and returning home before simulating the decider. Acceptance returns home and persists as above. Rejection never accepts. This yields polynomially many tape symbols and states and a polynomial bound on the cells used. The time to acceptance on positive instances is at most $2^{p(n)}$ for some polynomial $p$ of the input length $n$, by counting configurations of the decider and allowing for initialization and return.

Keep the background, delimiters and structural checks of Section 2. Modify the clock with a one-bit flag carried by the head. At each work site store one counter bit and two tape entries, current and scratch. For an interval of interior length $j$ use the following rules.

* In a rightward sweep the current tape stays unchanged. At the head site write to scratch the next tape entry given by the ordinary local machine step on the three current entries. For this construction, attempting to leave the tape on the right loses the head permanently, for example by writing the updated symbol and having no site to receive the head. A headless tape remains headless under ordinary simulation.
* During that sweep increment the $j$-bit binary counter, least significant bit on the left. The outgoing carry is the conjunction of the incoming carry with the old bit, and the new bit is their exclusive or. Start each sweep with carry one. The receiving site reads the outgoing carry from the old head and its bit in the same step. At the right turn this outgoing carry becomes the overflow flag.
* In the return sweep pass the overflow flag unchanged. At the head site, without overflow copy scratch to current. With overflow write the clean starting tape entry there, meaning a blank except at site $1$. At that first site on overflow also check that the **old current** entry has the accepting head, failing to $q$ otherwise. Clear scratch at each visited site. At the left turn set the head flag to one for the next increment.

Only the head site performs the tape and counter writes on a given step, including at a turn. Unmentioned data persist. Both ends are recognized by the neighbouring delimiters. The rules work also for $j=1$, and the number of symbols and size of the explicit radius-one table are polynomial in the compiled machine size.

From any persistent interval a full increment is eventually performed with the proper initial carry, regardless of earlier flags or tape. Increments then give an overflow within $2^j$ complete sweeps to the right. A completed successful overflow return produces counter zero, clean current tape, empty scratch and the initial clock and carry. From this state each nonoverflow round advances the machine one step. The tape agrees with the true computation until a possible first attempted exit to the right, since the outside entry is read as blank and the end is otherwise ignored by the machine. The next overflow checks the configuration after exactly $2^j-1$ simulated steps. A persistent interval therefore requires actual acceptance, since right overflow of the simulated tape cannot create an accepting computation. Conversely if the real machine accepts within that time and space the clean state cycles. Its least period is $2j\cdot 2^j$ by the clock and the counter at successive left turns.

Choose an even $m$ divisible by the order of $\pi$, larger than the space bound, $p(n)+1$ and $|T|$, and polynomial in $n$. Supply $N=3m+1$ in unary. On rejection there are no persistent intervals of any size. The finite-background argument of Section 4 leaves only constant maps. On acceptance the length-$m$ interior gives a clean cycle with period $2m\cdot 2^m$, coprime to $N$. To be explicit about phases for this modified clock, assign each persistent interval of this size the phase of its eventual clean cycle, extrapolated backwards modulo the period. It is well-defined since all such intervals enter that cycle. It advances by one per step and is independent of the exterior.

Observe only the placements and phases of persistent intervals with this interior size wholly contained in a word. As before, placements persist and no new such interval can appear. For each placement alone there is a record orbit of length $2m\cdot2^m$ under advance by $N$, realized by a single clean interval in background $q$. There are $N-m-1$ such placements, enough for the cycles of $\pi$. The assignment from Section 5 gives an onto map, proving both hardness claims.
