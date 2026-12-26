# The complexity of dividing a finite multiple

Fix $d\ge 2$. Write $dX$ for $d$ tagged copies. A solution for $X,Y$ consists of total string functions restricting to reciprocal bijections between the two languages. Elsewhere their values are arbitrary. Resource bounds apply on all inputs, with a read-only input and append-only output for space-bounded routines. Polynomial-time witnesses with on-domain bounds can be clocked. For smaller resources we specify the total-map model.

We study changes of resources in [Grochow's Question 4.38](https://arxiv.org/pdf/2301.07123#page=21).

1. One recursive pair has a logspace-uniform constant-depth solution for its multiples. Solutions for the pair detect polynomial-space simulation with and without advice. There is an unconditional workspace gap.
2. Another pair, computably enumerable, detects deterministic and bounded-error simulation for all recursive auxiliary oracles. Measure and category can disagree in a relativized example.
3. One monoid presentation can pass through three exact quotients as the time scale grows. Separately, sparse unary P languages support prescribed infinite chains of identifications unconditionally.

These are informal proofs. A test for a collapse does not decide whether it holds.

## 1. Local test

We use [the finite-factor construction](../FiniteFactorArithmetic/Proof.md), Sections 2–4. Put $n=1+|z|$. In one mode use its ternary function $h(z)$. Given a start configuration of a fixed polynomial-space decider for quantified Boolean truth, binary time and three distinct equal-length proposed prefixes of the midpoint/endpoint pair, return the correct index if present and zero otherwise. Use stationary halts, floor midpoint and total defaults. An eventual avoiding function computes polynomial-space truth by polynomial-time Turing reduction. Hardwire finite exceptions. Extend possible prefixes bit by bit, pruning any triple by deleting the named index until at most two remain. With two different midpoints recurse once for the midpoint to pick the endpoint. With identical midpoints recurse once from there to the endpoint. Times zero and one are direct. Polynomial-bit time gives polynomial depth and work. Relative to a base oracle use a complete bounded-space simulation problem with query tape charged to space.

In a second mode use $h_0$. On padded descriptions of deterministic machines run the named machine on the very input describing it with an $n$-cell limit and $2^{n^2}$ steps, using its ternary result or zero by default. Fix a tape alphabet and read-only input. This polynomial-space function cannot be eventually avoided by any deterministic $o(n)$-space algorithm. On infinitely many padded descriptions of itself such a machine fits both limits by the configuration bound.

For either mode and each extra label $q$, make $d$ components. Each has a left centre with $d$ arms, each containing $H(n)\ge 2^n$ finite right-left pairs then an infinite unary-indexed tail of pairs. Within a pair put $d-1$ parallel edges. Single edges join the centre to each first right vertex and each paired left vertex to the next right vertex. The $d^2$ tails have public names $(i,j)$ modulo $d$. According to the ternary answer they belong to centres numbered by

$$
 i,\qquad j,\qquad i+\mathbf1_{j=0}\pmod d.
$$

Use the reversible program of [Section 3](../FiniteFactorArithmetic/Proof.md), based on [Bennett's simulation](https://doi.org/10.1137/0218053). Compute the stationary output, permute arm registers $(r,j)$ to $(r,j)$, $(j,r)$ or $(r-\mathbf1_{j=0},j)$, then uncompute. Use one finite pair per program prefix, named by current registers and index, with no separate starting arm label. Pad the simulation depth to at least $n$. Only actual runs belong. Interior names have polynomial length. Input, mode and extra label occur throughout. Tail names reveal no computed output. Select whole components and put their left sides in $X$ and right sides in $Y$. Traversing a port edge solves the multiplied problem independently of selection.

**Test.** For proposed routines and a given component test all interior inputs both ways and all tails in it through an upper bound $b$ on reply lengths on interior inputs. Require replies in the same component on the correct side with correct reciprocal.

If all components pass, count for each tail the tested right vertices sent to the interior minus the tested left vertices sent there. Use syntax alone to recognize interior replies. Sums on classes of the true partition are one, because every match touching an interior endpoint is reciprocally checked and each centre contributes one extra left vertex. Comparing rows with shifted rows would make column zero constant, contradicting its sum if all three partitions worked. Output a failing partition, with a fixed default if none fails. This vote avoids the answer whenever all components pass. Only tail queries and the specified bound are needed for extraction.

### Small circuits

For fixed $d$ the unrelativized port maps can be logspace-uniform $\mathsf{AC}^0$ with an output length mask. Use a unary header for $n$, fixed-width fields depending polynomially on $n$ (including $n$ bits for $q$ in Section 2), dummy fields at centres and tails, and a unary suffix for position. Include fixed padding $n^L$. A port step changes length by at most one. Use parallel branches for possible headers. Invalid runs need no validation.

The depth-zero instruction adds a one-step successor by bitwise exclusive-or into a destination. A fixed multitape machine step uses constant-depth local gates with one-hot heads and parallel symbol selection. The powering sequence at a higher level is the lower sequence from start to fresh midpoint, the lower sequence from midpoint to destination, then the inverse of the first. Inductively each sequence is palindromic with involutory leaves. Encode leaf numbers by ternary digits with separate phase and boundary flags. At a leaf the start register is determined by the last digit 1 on descent, the destination by the last digit 0 or 2, using the corresponding depth's midpoint or the root default. Last occurrences, ternary increment and decrement, and the fixed permutation use parallel AND/OR and negation. At phase changes use endpoint indices. Initial and restored registers have fixed layouts with input bits copied in designated cells. Logarithmic-space index loops wire these gates.


## 2. One recursive pair for circuits, advice and uniform algorithms

**Theorem A.** The selection can be recursive and have all the following properties at once.

* For every primitive recursive solution with polynomial output length, the bit and length graphs of its two routines together compute every PSPACE language under polynomial-time Turing reductions.
* For every $B\in\mathsf{PSPACE}$, a solution in polynomial time with oracle $B$ exists exactly when $\mathsf{PSPACE}\subseteq\mathsf P^B$. With polynomial advice the exact condition is $\mathsf{PSPACE}\subseteq\mathsf P^B/\mathrm{poly}$.
* For each prescribed $\epsilon>0$ the pair can have a solution using $O(N^\epsilon)$ workspace on length $N$, changing length by at most one, while having no solution by deterministic polynomial-output transducers each using $N^{o(1)}$ workspace. Even unrestricted append-only output does not suffice in deterministic polylogarithmic space.

### Selection by simultaneous constraints

Take an independent fair retention bit for every component. At layer $n$ consider every binary description of length $\ell\le n^{\lceil\log_2(n+2)\rceil}$ of two primitive recursive string functions and a primitive recursive cutoff $b(n)$. Use a fixed syntax with numerical constants encoded literally. All such descriptions can be evaluated effectively, with no complexity claim on that evaluation. For each $z$, mode and description set

$$
 t=8(n+\ell+2),\qquad Q=4t+1.
$$

Skip if $Q>2^n$. Use $0\le q<Q$. Skip if the cutoff fails to bound interior replies on these copies. If at least $t$ labels have some failed component, choose one failed input per such label for the first $t$ of them.

Each chosen failure imposes a necessary constraint for global success. If malformed, outside the entire possible opposite side, or nonreciprocal, the source component must be absent. Otherwise its retention bit must equal the bit of the different component receiving its reply. Indeed either endpoint present forces the other by reciprocity. The $t$ source bits are distinct. The probability of satisfying all constraints is at most $2^{-t/2}$. Direct each equality away from its source, allowing the constant zero as a sink. In a weak component with a sink all source bits are determined by that sink. In a cyclic component only one free bit remains and the cycle has length at least two. This also bounds the conditional probability if any bits **outside this layer** are fixed, by treating them as sinks.

Call simultaneous satisfaction a bad event. We can avoid them all recursively. Assign layers in order. Before assigning layer $n$ add its events to a running list. Their total conditional probability is at most

$$
 \sum_{\ell\ge0}2^{n+\ell}2^{-4(n+\ell+2)}.
$$

The sum of these bounds over $n\ge1$ is less than one. Assign the layer's bits successively, each time choosing a value that does not increase the sum of conditional probabilities for the entire list so far. All calculations concern finite Boolean constraints and are effective. The sum stays below one, and any realized event would eventually have conditional probability one since it mentions only finitely many bits. Membership is now recursive by replay and the finite graph algorithm. This avoids any assumption of independence between different failed tests.

### Extraction

For fixed primitive recursive routines with polynomial outputs choose a fixed polynomial cutoff from the interior length bound. On all sufficiently large layers a genuine solution must have fewer than $t$ bad labels for each input. A most frequent vote among the $Q$ avoids the answer since fewer than $t$ votes can name it. In the first mode this proves the asserted Turing reduction. Queries giving bits and lengths of outputs suffice.

For $B$ in PSPACE, polynomial-time oracle routines have primitive recursive simulations. For advice routines, at each $n$ include as literal data all advice strings up to the polynomial length covering tests **and reciprocal calls**, defaulting elsewhere. Use a fixed primitive recursive lookup template. The label width is always $n$, so the length bound is independent of $Q$. A fixed polynomial cutoff works for these simulations with clock and advice lengths bounded everywhere. The resulting description length is polynomial in $n$, hence admitted eventually. Its length and advice can be supplied to the vote algorithm. That algorithm runs in polynomial time with $B$ and polynomial advice, simulating the original oracle programs directly. Pool advice for all polynomially many possible query lengths in the prefix reduction. This proves necessity even with advice. In the reverse direction pair each finite pair internally. For each centre send it to the first right tail vertex of its arm initially numbered zero, shift left vertices of that tail forward one position and match other tails internally. The answer determines the chosen tails. This solution and its inverse use just polynomial space, polynomial output and length change at most one. Simulate the length and bit predicates by the asserted inclusion, pooling advice again.

For the workspace claims, pad with $L$ large enough that the space to compute either answer fits $O(N^\epsilon)$. Parsing and copying need only logarithmic extra space. Conversely a total subpower-space transducer with append-only output has a primitive recursive time bound by counting configurations without the unreadable output. With polynomial outputs use the second mode and the polynomial cutoff. Run the vote computation by streaming replies, generating each tail input on demand. Syntax and vote counts use logarithmic space and the simulated programs use $n^{o(1)}$ space. This contradicts the diagonal property of $h_0$. For polylogarithmic space a configuration bound gives output at most $2^{O(\log^k(N+2))}$ for some fixed $k$. Use such a primitive recursive cutoff on interior inputs. Counters and syntax tests still use polylogarithmic space in $n$, and so do the routines on these longer virtual inputs. This gives the same contradiction.

### Reading the thresholds

In particular the circuit criterion with empty oracle is exactly $\mathsf{PSPACE}\subseteq\mathsf P/\mathrm{poly}$. It implies $\mathsf{PSPACE}=\mathsf{MA}$ by the classical [Babai–Fortnow–Lund collapse result, Corollary 6.10](https://cse.ucdenver.edu/~cscialtman/complexity/Non-deterministic%20Exponential%20Time.pdf). We make no reverse implication from MA equality alone.

For any collection of PSPACE oracles one may allow a finite join of members. A solution exists exactly when its polynomial-time Turing closure contains PSPACE, provided a complete PSPACE problem is used to pick one finite join. This applies to L, NL, P, NP, coNP, UP, FewP, the levels of PH, parity and modular counting, PP, the counting hierarchy, BPP, MA, AM, BQP and QMA (decision languages). For example the entire PH gives precisely the test $\mathsf{PH}=\mathsf{PSPACE}$, a SAT oracle gives $\mathsf P^{\mathsf{NP}}=\mathsf{PSPACE}$, and a PP oracle can perform exact #P counting by threshold queries and binary search. For PP use the full Turing closure, with no assumption that PP equals that closure. Polynomial space suffices by depth-first enumeration for classical counting and fixed oracle levels, and by [QIP = PSPACE](https://arxiv.org/abs/0907.4737) for the interactive quantum upper bound. These tests concern deterministic access to decision oracles. The workspace lower bound instead concerns the routines themselves, including logspace-uniform NC via depth-first evaluation.


## 3. One enumerable pair for recursive oracles and randomness

**Theorem B.** Fix a base oracle $A$. There exist $A$-computably enumerable languages $X,Y$ with a polynomial-time multiplied solution relative to $A$. For every $B\le_T A$ put $C=A\oplus B$ and let $S_B$ consist of the extra oracles $R$ giving a polynomial-time solution relative to $C\oplus R$. With fair product measure and the usual Cantor topology,

* $S_B$ is the whole space if $\mathsf{PSPACE}^A\subseteq\mathsf P^C$, and meagre otherwise.
* $S_B$ has measure one if $\mathsf{PSPACE}^A\subseteq\mathsf{BPP}^C$, and zero otherwise.

A solution relative to $C$ alone exists exactly in the first inclusion case. With empty base this covers every recursive $B$, even those outside PSPACE. All the almost sure equivalences hold simultaneously since there are countably many such oracles.

### Finite injury construction

Use only the first mode relative to $A$. Give each activation of a task its own fresh label in place of $q$, of fixed length for that activation. It ranges over all $z$. A task specifies a candidate oracle program computing $B$ from $A$, a pair of polynomially clocked oracle routines and a finite cylinder of $R$ (a fixed finite set of prescribed answers). Include all such tasks in a priority list indexed by natural numbers.

On its active label dovetail over $z$ the exact conditional probabilities that some component fails the local test. The cutoff is a polynomial from the clocks and interior size. For fixed $z$ this requires only finitely many branches on $R$ bits, preserving repeated answers, and finite graph tests relative to $A$. A partial candidate for $B$ may stall a computation, which does not block others. Act upon finding a completed probability greater than $1/8$.

Some component then fails with conditional probability greater than $1/(8d)$. For each failing assignment choose a first bad input there. If its reply is already present on the required opposite side and reciprocal, leaving this activation empty defeats the routines on that assignment. Otherwise retaining just this component defeats them provided any presently absent outside reply stays absent. A reply in the same component on the correct side could only fail reciprocity and is harmless to this reasoning. Choose the better of the two decisions by conditional mass, thus targeting more than $1/(16d)$.

On retention enumerate the whole component by a continuing enumeration. On either decision finish the task and reset every previously activated lower priority task, including finished ones, to start again with fresh labels. Never withdraw an enumeration. Never reuse any retired label or allocate a fresh label mentioned in a possible reply of a completed action. There are only finitely many such exclusions at each finite stage. Use fair scheduling with only finitely many tasks activated by each stage. Membership in a previously committed component is determined from its finite record and $A$, independently of enumeration speed.

Each task is reset finitely often by induction on priority. After the final reset any action it takes is permanent in the required sense. No higher priority task acts subsequently, pending lower labels are abandoned, and fresh labels avoid its finite reply list. Its own label can never acquire another component. Thus the promised mass of failure is valid for this last action. Earlier actions need not keep their promises.

### From measure to algorithms

Fix an actual $B$ and pair of routines. Their success set is closed since a violation has a finite witness using finitely many oracle bits. If success has positive measure there is a cylinder with conditional success greater than $1-1/(16d)$ by density. On its final activation the corresponding task cannot act. Thus at every $z$ local failure has probability at most $1/8$. With the label and cylinder hardwired, sample a consistent random oracle lazily for the polynomial tail computation. The vote avoids the answer with probability at least $7/8$. In independent repetitions a most frequent vote avoids it except with exponentially small probability in the repetition count, since fewer than a third erroneous votes suffice. Amplify for the polynomially many adaptive prefix calls using fresh randomness. This yields $\mathsf{PSPACE}^A\subseteq\mathsf{BPP}^C$. If the routines ignore $R$, every test must pass and the reduction is deterministic.

Conversely the explicit tail shift in Section 2 works relative to the base. Under the bounded-error inclusion amplify a complete problem algorithm to error at most $2^{-3m-3}$ per input of length $m$. Use separate polynomially addressable oracle bits indexed by input and coin position. The sum of errors over all inputs is finite, so almost surely only finitely many inputs require hardwired corrections. This gives the claimed solution. The deterministic inclusion needs no random bits. Finally any fixed pair succeeding on a cylinder can use a polynomial-time completion of that cylinder, so without the deterministic inclusion every closed success set is nowhere dense. Take the countable union. For background on random oracles see [Bennett and Gill](https://doi.org/10.1137/0210008).

### A recursive base with conull but meagre success

Here is a direct oracle construction. Use a complete bounded-space problem $U^A(s)$ for $\mathsf{PSPACE}^A$ with a unary space bound, query lengths at most $m=|s|$ and a configuration timeout. Reserve words $1sy$ with $|y|=m$ as a block whose fraction agreeing with $U^A(s)$ is at least $3/4$. This is well founded by increasing word length. Words beginning with zero are free.

Diagonalize against polynomially clocked deterministic oracle machines. Choose a fresh large length $n$ beyond frozen lengths with clock $p(n)\ge n$ less than $2^{\lfloor(n-1)/2\rfloor}/4$. Fill gaps below $n$ first by the block rule with free bits zero. Run the machine on $0^n$ answering all new queries by zero. Keep those answers. Complete lengths $n$ through $p(n)$ in order, filling remaining coded bits by truth, unused formats by zero, and remaining free bits by zero except at length $n$ where they oppose the decision. Fewer than a quarter of any affected block are exceptions, including the free block at $n$. The resulting oracle is recursive. The unary language asking for a majority of ones among free bits at the input length (reject nonunary inputs and length zero) defeats every machine but is decided by bounded-error sampling. Sampling coded blocks solves the complete problem. Hence

$$
 \mathsf P^A\ne\mathsf{BPP}^A=\mathsf{PSPACE}^A.
$$

The upper containment follows by enumerating coins. Apply Theorem B with empty $B$. This is a relativized example only.


## 4. Three exact additive regimes

A time scale here has nondecreasing integer bounds at least linear, closed up to domination under composition and polynomial overhead, including polynomial bounds. Require cofinal clocks $f$ whose unary values on unary inputs can be produced in time polynomial in the value. Write $D$ for its deterministic time class and $S(D)$ for space with the same bounds. Use total transducers with time in the scale. Examples are P, quasipolynomial time QP and elementary time. See [Schmitz](https://arxiv.org/abs/1312.5686) for broader hierarchy context.

**Theorem C.** Let $M$ be a nontrivial countable conical cancellative commutative monoid on a list of nonzero generators, with equality of sums given by $\exists w\,\forall t\,R(u,v,w,t)$ for recursive $R$. For each $\epsilon>0$ one uniform family of languages decidable in time $2^{O(N^\epsilon)}$ on combined input realizes the following equality laws on tagged finite sums, simultaneously for every such scale.

| Condition | Monoid of represented sums under solutions in the scale |
| --- | --- |
| $\mathsf{PSPACE}\not\subseteq D$ | $M$ |
| $\mathsf{PSPACE}\subseteq D$, scale is not fast | $M$ modulo $x\sim y$ iff $mx=my$ for some integer $m>0$ |
| scale is fast | zero and one idempotent nonzero element |

Here fast means that some bound of the scale eventually dominates $2^n$. This implies the scale contains EXP by polynomial padding. Conical means no nonzero summands of zero. The relation in the middle row is a congruence by taking common multiples.

**Upper bounds.** We use polynomial-time finite division in polynomial space, proved in [Section 6 of the finite-factor note](../FiniteFactorArithmetic/Proof.md). In particular if a polynomial-time solution exists on multiples, the original pair has polynomially bounded output and bit and length predicates in PSPACE. Thus if the original equations hold by polynomial-time maps, the middle identifications follow under the stated inclusion.

In the fast case every nonempty sum in our construction has a fixed unary ray, hence can enumerate at least $2^m$ elements through length $O(2^m)$ with a constant depending on the sum. Match to all words by length-lexicographic rank. Ranking and unranking by exhaustive search with the stated membership bound use at most a fixed tower of exponentials, hence lie in the scale by composition.

### Construction and lower bounds

We give the changes to [the additive universality proof](../PolynomialCardinalUniversality/README.md). In each retained component generator $i$ has $a_i$ left copies and $T_i-a_i$ right copies, with positive integral $T_i$ and $0\le a_i\le T_i$. The degree $d\ge2$ is now part of the table. The table accepts an equation of sums with difference vector $v$ when

$$
 T\cdot v=0,\qquad a\cdot v=0\bmod d.
$$

Any finite list of true equations can be respected while rejecting a specified false one. If the difference has infinite order in the difference group we may require $T\cdot v\ne0$. Indeed restrict to the finite generators involved and project their difference group onto its free part. Their projected convex hull excludes zero, since rational feasibility and clearing denominators and torsion would contradict conicality. A strictly positive integral functional exists and can be perturbed after scaling to detect a nonzero free projection. Otherwise take residues on a detecting finite cyclic factor and scale the positive functional to dominate them. Write the finite table into all names with default $(T_i,a_i)=(1,0)$. For accepted equations match equal sides then cross edges in blocks of $d$. Finitely many exceptional components with different positive copy counts allow rank matching by hardwiring interiors and interleaving unary rays. These are polynomial-time maps.

Enumerate tasks $k\ge1$ consisting of an equation, two programs, a candidate common unary clock routine and either rejection requirement (ordinary or unequal totals). At layer $n$ consider unfinished tasks $k\le n$ in order. Impose the first $k$ equation-witness pairs in a fixed enumeration except those refuted in $n$ steps of counterexample search. Seek the first suitable table in $n$ search steps, skipping if none found or if encoding length, degree or entries exceed $n$. For each fixed task with possible rejection against the true equations the table eventually stabilizes. Every true equation is required of all tasks past a fixed index by its true witness.

Use the local tests in the first mode with all copy tags. Try all $|z|=n-1$ and $4n+1$ labels except at most $n$ reserved ones. On the first completed failure retain that component and forbid the reply label if it belongs to a later layer. If the reply is already present in an earlier layer and reciprocal, instead leave the current layer empty. Either way finish the task and stop the layer. Only one component can be retained there. Earlier replies can be checked by the stored records. Other components of this layer stay absent. Thus a failure defeats the tested programs whenever the clock simulations are faithful. Earlier tasks act only finitely often before any fixed task's eventual opportunities.



**Budgets.** For a genuine solution choose a monotone cofinal clock $f$ bounding both programs on all inputs. Use a common polynomial upper bound $I(n)$ for interior lengths with admitted tables and padding $n^L$. Compute $b=f(I(n))$, then $r=f(U)$ for a polynomial upper bound $U\ge I(n)$ on lengths through tail position $b$, then $f(\max(r,U))$ for reciprocals. Use these bounds to time the corresponding calls, abandoning a tentative test on overrun. Let $W(n)$ include the sum of these unary values, their computation times and $U+n$. For a genuine clock this is bounded by a scale function, and its computation is in the scale.

Choose a fixed integer $a$ large enough for direct computation of $h$ and interior generation in $2^{n^a}$ steps for large $n$, including regeneration of a recorded earlier component. Polynomial padding only adds polynomial overhead and $a$ can be chosen with slack independently of $L$. Give **each** task at this layer its own $2^{n^c}$ tentative budget, for a sufficiently large fixed $c>a$, skipping it on timeout without changes. For a fixed genuine task with $W(n)\le 2^{n^a}$ all tests fit eventually. Indeed there are $2^{n-1}$ strings and polynomially many labels and components, each needing at most polynomial overhead on the interior listing, the tail lists, clocked calls and earlier membership checks. Use fixed polynomial overhead for universal simulation. Earlier records need only polynomial storage for identifying fields, tables, reservations and centre numbers. Invalid programs need no running-time guarantee. Replay through $n$ costs $2^{O(n^c)}$ up to polynomial overhead. Choose $L\epsilon>c$ to get the claimed membership bound, checking input padding before replay.

Suppose a genuine solution for a false equation survives. For ordinary rejection, on all sufficiently large layers with $W(n)\le 2^{n^a}$ all allowed tests must pass. The interior excess in each component is

$$
 dH(n)T\cdot v+a\cdot v.
$$

If totals agree this gives the earlier impossible simultaneous sums, now with common sum $a\cdot v$ indivisible by $d$. If totals differ, use the same observation when the excess is indivisible. For the remaining case the large cutoff could accommodate the excess. We handle unequal totals separately below.

For a torsion difference we must force the table to respect a vanishing multiple. Choose the task index sufficiently large to include a true witness for that multiple, repeating every task infinitely often in the enumeration. Then $T\cdot v=0$ necessarily. On small-clock layers take a most frequent vote over all labels without learning the reservations. On layers with $W(n)>2^{n^a}$ compute $h$ directly and avoid it. Comparing the bound uses binary counters. Both branches lie in the scale. The prefix argument gives $\mathsf{PSPACE}\subseteq D$ since its queries have polynomial length and number. Thus no nonzero torsion difference disappears in the first row.

For an infinite-order difference use unequal-total rejection. Unless the scale is fast, infinitely many lengths have $W(n)\le 2^{\lfloor n/2\rfloor}$, since otherwise a dominating scale bound composed with linear padding would witness fast growth. At these lengths the absolute excess grows at least as $d2^n-|a\cdot v|$ while only $O(2^{n/2})$ tail copies are tested for the fixed table. All interior replies to tails are covered, so this is impossible by injection and reciprocity. This excludes such identifications in both slow rows. In particular every generator is nonempty by comparison with zero at the polynomial scale, since conicality excludes finite order for a nonzero element. The upper bounds now complete the proof.

### Mixed division

For any such scale the following are equivalent.

1. Every polynomial-time multiplied solution admits a solution in the scale.
2. Every multiplied solution in the scale admits a solution in the scale.
3. $\mathsf{PSPACE}\subseteq D$.
4. $S(D)=D$.

For 1 implying 3 take in Theorem C the monoid consisting of zero and $(m,g)$ with $m>0$ and $g$ modulo $d$, with coordinate addition. The two first-degree generators agree after multiplication by $d$ via the polynomial maps. For 3 implying 4 pad a computation using space $f(n)$ to length at least $f(n)$ with a self-delimited input and unary padding. On arbitrary padded inputs simulate with the padding length as a space cap and stop at the configuration bound. This is a PSPACE language, and composing its time algorithm with padding stays within the scale. The reverse space inclusion is immediate.

For 4 implying 2 use the band proof in [Section 6](../FiniteFactorArithmetic/Proof.md) with cutoffs starting at two and iterating a strictly increasing effective scale bound $f$ dominating neighbour sizes in both directions (use size $2+|x|$). Keep only reciprocal ports. At each cutoff each finite connected component leaves its side excess unmatched as a final segment of the newly added majority side. Indeed old left excess $e>0$ forces at least $de$ edges to new right vertices, and each receives at most $d$. Sum over old components and argue symmetrically. Pair old excesses first to initial opposite new segments, then the remaining new vertices by rank. Designated components are isolated from outsiders. Every vertex is handled by the next band. Only previous suffix counts are needed, never previous matchings. Up to two applications of $f$ above input size suffice. Connectivity by recursive path halving on exponentially many bounded names, enumeration, port computations and rank selection use scale space. Defaults suffice on inconsistent components. Compute length and bits via 4 and assemble within scale time by composition. Finally 2 implies 1.

Thus even polynomial witnesses test QP versus quasipolynomial space. Elementary time admits division unconditionally since deterministic space can be simulated with one extra exponential by configuration counting.


## 5. Prescribed infinite chains on unary P languages

**Theorem D.** Let $E_0\subseteq E_1\subseteq\cdots$ be equivalence relations on natural numbers, uniformly polynomial-time decidable on unary indices and binary arguments. A single uniformly polynomial-time decidable family of unary languages realizes at each of the following scales the free commutative monoid on the $E_j$-classes. In other words, finite sums agree precisely when their multiplicities agree in every class at that level.

For $x\ge 4$ put

$$
 f_0(x)=x^2,\quad f_1(x)=2^{\lceil\log_2 x\rceil^2},
 \quad f_2(x)=2^x,\quad f_{i+1}(x)=f_i^{\circ x}(x)\quad(i\ge2).
$$

Scale $j$ allows time bounded by some fixed iterate of $f_j$, ignoring finitely many small arguments. The first three are P, QP and elementary time. Each next function eventually dominates every fixed iterate of its predecessor. For the step from $f_1$ to $f_2$, a fixed number of squarings of a logarithm still gives a fixed power of the logarithm in the exponent. For large arguments, say $x\ge 64$, the functions increase with the index.

Cycle through pairs $(i,a)$ with $i,a\le n$ at block $n\ge1$, each pair infinitely often, for example by concatenating the finite squares of increasing side. Start with $u_1=64$. In block $n$ of type $(i,a)$ put

$$
 v_n=f_{i+1}(u_n),\qquad u_{n+1}=f_n^{\circ(n+1)}(v_n).
$$

Generator $g$ receives just one word in this block, of length $u_n$ if $g E_i a$, otherwise length $v_n$. To parse a word of length $N$, generate endpoints saturated at $N+1$. The number of blocks is at most $N$ and indices have size at most $N+1$. In a nested evaluation stop immediately upon saturation. Each completed unsaturated base evaluation strictly increases the running argument, so there are at most $N+1$ leaf evaluations per call, each with at most linear recursion depth. Truncated powers and logarithms require only polynomial time in the cap. This proves uniform P membership without constructing a large endpoint beyond the input.

At scale $j$, a fixed solution cannot cross any sufficiently late gap between consecutive blocks, in either direction, by the length bound on both maps. Within blocks of type $(j,a)$ sufficiently late the same holds between the two lengths. Comparing counts at the first length forces equality of the total multiplicities in the class of $a$. Conversely, match summand tags by a fixed pairing within $E_j$-classes. If $i\ge j$ the paired lengths agree. If $i<j$ one can switch endpoints in the allowed time since $f_{i+1}\le f_j$ there. Decode the input block by truncated generation, evaluate the two membership predicates and write the required length. The inverse uses the reverse pairing. This proves the claim.

For example let $E_j$ identify just the initial segment $0,\dots,j$ into one class, leaving all other points singleton. The same family undergoes a strict coarsening at every step. Over the union of the scales the answer is the union equivalence relation, since only finitely many tags are paired in any one comparison. These changes use output growth. They make no inference about whether polynomial-time computation simulates polynomial space.
