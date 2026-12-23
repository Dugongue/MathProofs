# Rational observation rates and an undecidable threshold for three moves

**Inspiration — deckard**

Consider a walk on $\mathbb N^2$ with three available moves
$$
A=(a,a),\qquad X=(-2,0),\qquad Y=(0,-2).
$$
The walk has no auxiliary state. A table at the current point chooses a legal move. For a fixed threshold $B$ and modulus $m$, it reads each coordinate exactly below $B$ and otherwise reads just its residue modulo $m$, distinguishing the two cases. All observations below are taken before moving.

**Main theorem.** One fixed table of this kind, with odd $a$, has the following properties.

* Reaching one specified point and having finite orbit are both computably enumerable complete as predicates of the launch.
* Mark exactly the times the move is $X$. The least entropy rate of a stationary binary process giving independent fair bits at those times is rational and attained. This remains true for **every nonempty family** of launches, requiring one law to work separately on each schedule.
* On individual launches, deciding whether this minimum is at least $2/3$ is $\Pi^0_2$-complete. The hardness already holds on a computable sequence of escaping launches with a fixed positive gap on either side of the threshold. All escaping launches together have only finitely many possible individual rates.
* Across **all** launches, at most $O(n^2)$ binary words of length $n$ occur in the action indicator.

The [rate proof](Rates.md) works in arbitrary finite dimension. The construction below proves the computational statements. All completeness assertions use computable many-one reductions.

## A compiler with two phases

Take a deterministic finite program with two nonnegative counters. An instruction selects one of at most two edges, using a zero test if necessary. Each edge changes the counters by a vector $(d,e)\in\{-1,0,1\}^2$ and names a destination. Only valid transitions are taken. A stationary edge is allowed, including a self-loop at a terminal state.

Replace each edge by four rounds, with three fresh internal states specific to the edge. At ordinary states store virtual counters $(Z,W)=(4u,4v)$ for machine counters $(u,v)$. After $i$ rounds of this edge the virtual counters are
$$
(4u+id,\ 4v+ie),\qquad 0\le i\le4.
$$
Every round thus changes them by $(d,e)$. They stay nonnegative. Crucially, the state determines **both virtual residues modulo four**, including at a merge. Assign branch numbers $\delta=0,1$ at splits and number a single exit zero.

For each state $s$ give its incoming round edges distinct slots $j=1,\ldots,h_s$. Choose positive integer tags $r_s$ so the intervals $[r_s-1,r_s+h_s]$ are disjoint and lie in $[1,L-2]$ for one integer $L\ge6$. This uses only linear space in the number of states and edges by packing the intervals consecutively. Set
$$
a=2L+1,\qquad K=4L,\qquad m=8L,\qquad B=10L.
$$
Encode a state with tag $r$ by the physical point
$$
\big(2(K+LZ+r),\ 2(K+LW+r)\big).
$$
At such an entry a zero virtual coordinate is recognized by the corresponding physical coordinate being below $B$. Indeed a zero gives $8L+2r<10L$, and a positive value gives at least $10L$.

Equal parities define the two phases. Write a physical point in phase $p=0,1$ as $(2z+pa,2w+pa)$. Thus the table knows $(z,w)$ modulo $4L$ in that phase. An $X$ or $Y$ decreases the corresponding small coordinate by one. An $A$ in phase zero leaves the small coordinates unchanged and switches phase. In phase one it adds $a$ to both small coordinates and restores phase zero.

### The routing word

For a round from tag $r$ to tag $s$ with slot $j$, branch $\delta$ and virtual increment $(d,e)$, prescribe
$$
X^\delta\,Y^{a-Le+r-s-j}\, A\,
X^{a-Ld+r-\delta-s}\, Y^j\, A .
$$
Each of the two long drops is strictly between zero and $4L$. This follows from $a=2L+1$ and the bounds on $r,r-\delta,s,s+j$. The initial offset $K$ keeps both coordinates nonnegative even before the restoring addition. Direct summation gives the exact next encoding. The word is a description of the intended path. We must still prove a single table can follow it without storing a word position.

### Why the table is single valued

In phase zero the column residues modulo $L$ used for vertical motion are $r-\delta$, private to outgoing edges. At the entry the zero test chooses whether to take one horizontal step. The vertical run along the chosen column ends at small row $K+L(W+e)+s+j-a$. Its start and end residues modulo $4L$ are determined by the edge. Its length is less than $4L$, so there is no second visit to its starting residue. In particular the branch-zero run never meets a fresh test for the same state in its interior. The branch-one run is in a separate column. Endpoints take $A$.

In phase one the horizontal runs have private row residues $K+s+j-a$ modulo $L$. They end in column $K+L(Z+d)+s-a$. Their starts and ends modulo $4L$ are again fixed by the edge. A final vertical merge for tag $s$ occupies this column and the rows for slots $j,j-1,\ldots,0$. In a common target all arrivals have the very same target virtual residues modulo four. A crossing with a horizontal run can therefore occur only on a row for this target and in its precise endpoint column modulo $4L$. That column occurs only at the endpoint, where both prescriptions require $Y$. Vertical merges for this target agree, taking $Y$ above slot zero and $A$ there. Different targets have disjoint slot intervals.

The entry of an ordinary state with its prescribed residues cannot occur midway through any round. In phase zero this follows from the private columns and the no-revisit property, and phase one has odd coordinates. These arguments concern every translated copy of a path, including small counter values. At any unassigned point, mixed parity, or proposed illegal drop, set the action to $A$. This defines a total finite table using exactly the allowed information. One can enumerate it by writing the listed residue paths with the entry guards.

Each machine step now takes four rounds and exactly eight diagonal moves. Every round has a uniform finite length bound depending only on the program. A particular machine configuration is reached exactly when its encoding is reached from a valid launch. Finite orbit range is preserved both ways. An infinite set of machine configurations gives an infinite set of distinct encoded points, while finitely many configurations give only finitely many intervening words and points.

## Two modes of one program

Here are implementation details to specify the computational power used in the reduction. A fixed finite-register program with unit increments, guarded decrements and zero tests can simulate a fixed universal tape interpreter. Store the left and right tape stacks as integers with the nearest symbol least significant, giving all symbols nonzero digits below a fixed base. A push multiplies by the base and adds a digit. A pop uses division with remainder, returning blank on an empty stack. Unit loops with a scratch register implement multiplication by repeated transfer and division by counting groups with a finite remainder. Keep the scanned symbol in the finite state. This implements tape moves and supplies the usual input encoding by a computable map.

To use just two counters, store the registers $r_i$ as $P=\prod_i p_i^{r_i}$ with a different fixed prime per register and a zero scratch counter. Multiplication by a fixed prime transfers the first counter to the scratch counter with that many increments per unit, then transfers back. For a guarded decrement, divide into the scratch counter, tracking the remainder in finite control. If exact, transfer the quotient back. Otherwise multiply the quotient back and add the remainder, taking the zero branch. These routines use only one-coordinate unit moves and stationary moves. All finish on finite inputs. No exponent is supplied to the finite control.

Use a separate register as a clock, incremented after each simulated step. Its prime power guarantees that the first counter at checkpoints tends to infinity on any infinite simulation.

1. **Halting mode.** Simulate a given program. On halting clear the two machine counters by unit loops and enter the fixed terminal state with both zero. A nonhalting simulation visits unbounded checkpoints. The compiled terminal launch lies on a finite cycle. Thus both target reachability and finite range encode halting. On every launch these properties are semidecidable, by looking respectively for the target and for a repeated point.
2. **Enumeration mode.** Run forever, simulating a given enumerator and signaling each newly seen distinct item once. A tape list suffices to suppress duplicates. At each signal, from a checkpoint $(P,0)$ insert a special loop transferring the first counter to the second by the simultaneous move $(-1,+1)$ until empty. Restore by ordinary single-coordinate moves, and resume. This is the only use of that simultaneous direction in the entire program. The signal loop has unbounded lengths if there are infinitely many signals. All launches for this mode escape since the clock is unbounded and the dynamics deterministic.

The two entry states belong to the same finite program. The choice of mode and index only changes the launch.

## An action threshold without a separate sensor

For a stretch of $n$ complete rounds let $x,y$ count the two drops, let $p,q$ be the initial and final tags, and let $D,E$ be the sums of the virtual increments. Telescoping the routing words gives
$$
x=an-LD+p-q,\qquad y=an-LE+p-q,\qquad T=2n+x+y.
$$
Consequently
$$
3x-2T=-(a+4)n+L(2E-D)+q-p .
$$
In an ordinary round $2e-d\le2$. In a signal transfer round it is three. If $k$ rounds are transfers then
$$
3x-2T\le -5n+Lk+q-p,
$$
with equality for a stretch consisting solely of transfers. The [arithmetic lemma](../CounterWalkProofs/WindowGap.lean) formalizes this bound for the stated round costs.

After the last signal, every complete stretch therefore has $3x-2T\le-5n+O(1)$. Arbitrary long windows differ from such stretches by at most two partial rounds and a fixed initial prefix. Since $T\le Cn$ on complete stretches for a fixed $C$, the upper window density is at most $2/3-5/(3C)$. With infinitely many signals there are arbitrarily long stretches of complete transfer loops. On those stretches the endpoint tags agree, and the fraction of $X$ moves is exactly
$$
\frac{a+L}{2a+2}=\frac{3L+1}{4L+4}>\frac{2}{3} .
$$
These long windows force the upper window density to be at least that fraction since the maximal window count divided by length has a limit. The rate formula in [Rates](Rates.md) identifies this density with the minimum entropy.

Infinitely many distinct outputs is $\Pi^0_2$-complete. For a predicate $\forall i\ \exists t\ R(e,i,t)$ with computable $R$, enumerate each initial segment length for which witnesses for all earlier indices have been found. Conversely arbitrarily many distinct outputs can be witnessed at finite stages. On every launch the entropy threshold itself has the form “for every positive length there exists a starting time with at least two thirds of the moves equal to $X$”, by subadditivity. This proves both bounds on complexity.

## A queue application

The same compiler works on computable deterministic queue rules over finite alphabets. A tape program keeps the current word, calculates the deletion request and production, and updates it. To preserve finiteness, run a second copy at twice the speed in completed queue updates. Test for equality after every positive number of slow updates. A deterministic orbit repeats exactly when these copies eventually meet, since on a periodic tail one can take the slow index to be a sufficiently large multiple of the period. Stop at the shared terminal configuration on a match. On an infinite orbit the checkpoint clock diverges. This gives a computable reduction for all total queue programs without assuming that a nonterminating queue grows.

A finite certificate for a return is provided by the [queue identities](../CounterWalkProofs/QueueBalance.lean). Starting at a chosen word $w$, concatenate the actually deleted strings to $u$ and the emitted strings to $v$. If $w'$ is the ending queue then $uw'=wv$. A return is equivalent to both transcripts being empty, or to $u=ij$, $v=ji$, $w=u^r i$ for words $i,j$ and $r\ge0$. Equal lengths alone would miss the alignment condition. The [walk identities](../CounterWalkProofs/ThreeMoveBalance.lean) give a second certificate after compilation, in terms of the counts of the three directions.
