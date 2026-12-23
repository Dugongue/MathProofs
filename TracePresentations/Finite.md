# Two sources of hit degrees

Let $T_i$ be uniformly computable subsets of a computable domain of natural numbers, with effective Boolean operations, singleton codes and a decision procedure for finiteness. The procedure need not list finite traces. Write $A$ for the computable Boolean algebra of traces modulo finite differences. For a computable selection $S$ put

$$H_S=\{i:T_i\cap S\ne\varnothing\},\qquad F_S=\{i\in H_S:T_i\text{ finite}\}.$$

**Theorem B.** The set of degrees of $H_S$ over computable selections is the union of

1. the degrees of $F_S$ over computable selections,
2. the c.e. degrees computing a sequence of pairwise disjoint nonzero elements of $A$.

If finite traces can be effectively listed the first part is just zero. The second part is upward closed among c.e. degrees.

## Necessity

With $H_S$ as oracle seek missed infinite traces, each time subtracting the union of earlier choices and testing whether the difference is infinite. Success forever gives the sequence. If the search stops, hardcode the finite union of missed traces obtained so far. For any test subtract this union. An infinite difference guarantees a hit and a finite one is resolved by $F_S$. Conversely $F_S$ reduces to $H_S$ by the finiteness test. Thus in this case their degrees coincide.

## Realizing the first part

Construct a computable set $B$ by stages. At stage $i$ permanently forbid $T_i$ if finite. Otherwise add a fresh point of $T_i$ above the stage number and outside all forbidden traces. Only a finite union of finite sets is forbidden at any stage. Test membership in $B$ by replay up through the proposed number.

Every infinite trace hits $S\cup B$. For finite $T_i$ we know the list $L=T_i\cap B$ by replaying placements before stage $i$, and can use $F_S$ for the rest. Conversely, to decide $F_S$ reject infinite traces, check $S$ on $L$, and ask $H_{S\cup B}$ on $T_i\setminus L$. This gives exact equality of degrees.

## Realizing the second part

Let $D$ be c.e. and suppose an oracle program with $D$ computes a sequence of codes for infinite traces with pairwise finite intersections. At stage $s$ simulate it on inputs below $s$ through $s$ steps with $D_s$. Use the longest initial segment verified to be convergent with the required infinitude and intersection conditions. Each fixed prefix eventually stabilizes. A $D$ oracle computes a stabilization bound by running the actual computations and waiting for all positive answers used to be enumerated, allowing also for input and time bounds.

Build $S$ by placing points. Every placement on an infinite trace chooses a number above the stage and all earlier placements, outside the current finite union of permanently forbidden finite traces. This always succeeds and makes $S$ computable. Being forbidden affects future placements only.

Maintain installed rows for the verified prefix. A row has an original code and a reserved trace $R_i$.

1. Retain the longest common prefix of old and new original codes. Place a point in each discarded row's reserved trace before releasing the suffix.
2. Install missing rows in order. Before installing row $i$, consider $T_i$ outside the union of earlier reserved regions. If infinite, place a point there. If finite, permanently forbid this difference. Also permanently forbid each finite intersection of $T_i$ with an earlier reserved region. For $R_i$ take the new original trace minus earlier reserved regions and all previously placed points. This is infinite by the finite-intersection test on the original prefix.
3. For each installed $i\in D_s$, place a point in $R_i$ and one in every infinite $R_i\cap T_j$ for $j\leq s$.

All operations are effective. Finite forbidden pieces are held as trace codes. Installed regions are pairwise disjoint, and no placement can enter a region before activation or cancellation. A new region excludes all past placements.

To decide $D(i)$ using hits, follow installations of row $i$. A negative answer on the region implies no cancellation and no entry of $i$. On a positive answer wait for entry or cancellation. If canceled try the next installation. The final version exists and the process terminates.

To decide $H_S(j)$ using $D$, replay through a stabilization bound for the prefix through $j$. At the last installation of row $j$, earlier rows already had their final regions. If $T_j$ outside them was infinite, it received a point. If its intersection with an earlier region whose index belongs to $D$ is infinite, it eventually receives a point. Otherwise every piece outside permanently inactive earlier regions was forbidden at this installation. The inactive regions stay empty. Checking the finite history through this installation decides the answer. This proves both reductions. ∎

## What fails without listing finite sets

Take an incomplete noncomputable c.e. set $D$. Besides singleton tests allow the test on $s$ saying that $x$ first entered $D$ at stage $s$, for every $x$, and close under finite Boolean formulas. Each generator is finite. Evaluating the formula with all generators false decides whether the result is cofinite. The quotient has two elements. The full-domain hits compute $D$ and conversely $D$ lets one list each finite generator. Every computable selection therefore gives a degree at most that of $D$, since for a fixed selection one can hardcode a finite list or use infinitude for cofinite tests. Thus upward closure can fail. Incomplete noncomputable c.e. degrees exist by the low simple set argument in [the tree proof](Trees.md).

## Unary resource bound

When the domain has logspace membership in unary and each trace can be compiled to a periodic tail and explicit initial segment relative to the domain, the second construction gives a unary logspace selection. Run the construction with ticks $t=1,2,\ldots$. An ordinary tick performs one machine step, idling if more than $\lceil\log_2(t+2)\rceil$ work cells would be required. Compile each placement request, including its finite exclusions, before waiting. At a waiting tick test the current $t$ for the domain and the compiled predicate. Emit the first matching $t$ greater than the logical stage. Record it in a separate logarithmic register and copy it to work storage before the next request. Each finite computation eventually fits, and every infinite request eventually succeeds. On input of unary length $t$, replay through tick $t$ using the bounded tape, register, counters and reusable logarithmic testing space. The output at that tick is the membership bit. The proof only used freshness, progress and effective replay of each finite logical stage.
