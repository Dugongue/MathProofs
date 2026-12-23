# Counter verification by separate prefix tests

Use ordinary monadic second-order logic on finite simple graphs, with vertex and vertex-set variables. A supplied sort or relation is given by fixed formulas with finitely many unary parameters and a bounded number of tagged copies. A set on the copies is a tuple of sets on the original domain. Advice local to a test is quantified **inside** that test. It need not be stored simultaneously over all invocations.

A deterministic counter program starts in a specified state with all registers zero. It can increment a register, test for zero and otherwise decrement, jump, or halt. Three registers suffice for simulation of a tape machine, as in [the counter compilation](../SeeseGrowth/Counters.md). In brief, store the stacks on the two sides of the head as integers using nonzero digits in a fixed base. The current symbol is in finite control. Push and pop use multiplication and division by the fixed base with one temporary register, restored to zero. Empty stacks implement the tape boundary and blanks. Initializing a binary program of length $n$ takes $O(n+1)$ states and each simulated step takes at least one instruction.

## Local transfers

Suppose a host supplies named pairwise disjoint finite blocks $V_i$. The names are individual points on tagged copies. They need not be ordered. At a name a record consists of a bounded tuple of unary sets restricted to its block, with a fixed number of tags and bits if needed. Each record has an external integer value. We require only the following fixed ordinary MSO tests.

* An initial test guarantees value zero.
* A final test guarantees nonnegative value, with a stronger test guaranteeing zero.
* For $\delta\in\{-1,0,1\}$ a step test on two names and records guarantees that the second value is the first plus $\delta$.

The guarantees must hold on every accepted choice of data. A single name may have a zero record as well as other records. No formula comparing two arbitrary integers is required.

Call a sequence of distinct names of length $t+1$ adequate if, for every word of $t$ changes with partial sums in $[0,t]$ starting from zero, there are records satisfying the initial test, all step tests, and the final test, including the stronger test if the total is zero. The same name sequence and global parameters must work. Records and local advice may be chosen anew for every word.

**Transfer theorem.** If for every sufficiently large $t$ there is an adequate sequence somewhere in the host class, its common ordinary MSO theory is undecidable. More precisely a program halting after $t$ steps has a sentence realized in the class for these lengths, whereas every graph satisfying that sentence certifies halting. Small lengths can be accommodated by padding.

**Proof.** Guess a set of names and one record per selected name, stored simultaneously by taking unions over their disjoint blocks. Check disjointness on the selected names. On these names define a directed edge whenever the step test for $+1$ holds on these records. Require this graph to be a single directed path. This is ordinary MSO, using degree tests and reachability from the first name. Reachability is expressed by membership in every successor-closed set containing the start. The intended word of all ones provides such a path. Indeed the stored values at the successive names are exactly $0,\ldots,t$, so no extra edges between the selected names can arise. The only role of these records is to provide the path.

Mark the control state and chosen branch at each name and verify the start, the control transitions and halting just at the last name. This fixes a word of changes for each register. For **each** register and **each** prefix require records giving those changes on the prefix and zero changes on the suffix. Test the initial and final conditions, demanding the stronger final condition if the prefix ends immediately before a claimed zero branch for this register. Use quantifiers over record sets inside the prefix test, then quantify local advice inside the test of each consecutive pair. This order of choices is essential.

The certified final values are the exact prefix sums by telescoping. Nonnegativity rules out a decrement at zero. The stronger test forces every claimed zero branch. Induction now identifies the path with the deterministic computation. Conversely all words used for a genuine computation have partial sums in $[0,t]$, including the words frozen after a prefix. Adequacy supplies each test independently. There is no demand for one representation of all register histories. This proves the theorem.

For an input of length $n$, state labels may be binary, with $O(\log(n+2))$ initial set quantifiers, and instruction checks use long conjunctions of bounded depth. The sentence thus has rank at most $c+\lceil\log_2(n+1)\rceil$ for a fixed $c$ in the three-register simulation. If names use $a$ copies, any model has at least $(t+1)/a$ vertices. Taking a longest halting program gives a lower bound of $B(n)/a$ for minimum representative size at that rank, where $B$ is the time Busy Beaver function of [the growth theorem](../SeeseGrowth/Tower.md). The lower bound is on unrestricted representatives since soundness holds on all finite graphs. Fixed padding ensures the length hypothesis.

## Direct example

If consecutive blocks admit locally supplied bijections on selected equal-size subblocks of size at least $t$, record an arbitrary subset of each selected subblock. Verify a change by transporting a subset under a locally guessed bijection and adding or removing a single point as requested. All individual steps can have completely different descriptions from a fixed menu. The initial and strong final tests ask for the empty set. Its cardinality is the external value. This works even if no simultaneous choice of the bijections is available.

The [linear transfer theorem](Linear.md) supplies the same tests for multivalued relations. The [tree argument](Trees.md) supplies them using only paths that can reverse direction. [One-sided estimates](Estimates.md) give a second verification method with errors.
