# An exact degree criterion for hits on computable selections

Let $U$ be a computable subset of the naturals. Let $(T_i)$ be a uniformly decidable collection of subsets of $U$ with computable Boolean operations on codes, relative to $U$, and effective singleton codes. Require an algorithm that decides whether a trace is finite and returns its complete list if finite. Codes can repeat. Write $\mathcal A$ for the Boolean algebra modulo finite symmetric difference. Equality in this quotient is decidable.

For computable $S\subseteq U$ put $H_S=\{i:T_i\cap S\ne\varnothing\}$. Let $\mathcal D(\mathcal A)$ consist of sequences of codes representing pairwise disjoint nonzero elements in the quotient. Equivalently the traces are infinite and pairwise intersections are finite. Subtracting earlier traces makes them literally disjoint.

**Theorem 2.** The degrees of $H_S$ are exactly
$$
\{\mathbf 0\}\ \cup\
\{\mathbf d \mid \mathbf d\text{ is c.e. and computes a member of }\mathcal D(\mathcal A)\}.
$$

## Necessity

The empty selection gives degree zero. Each $H_S$ is c.e. Suppose it is noncomputable. With this oracle build disjoint infinite traces missed by $S$. Given their finite union $F$, search for a trace missed by $S$ whose difference from $F$ is infinite. Output that difference and continue.

If a search failed, hardcode the current $F$. For any input trace $Q$, an infinite difference $Q\setminus F$ would guarantee a hit by failure of the search. For a finite difference test the returned list against $S$. Subtraction preserves hits since $F$ misses $S$. This would compute $H_S$, a contradiction.

## Sufficiency

Fix a c.e. set $D$ and an oracle program which with $D$ outputs the required sequence, one trace code on each input. Think of its $i$th output as an infinite region reserved to record the bit $i\in D$. Approximations to that region may change. Every discarded version will be given a positive answer so that an oracle can distinguish a permanent negative answer from a temporary guess.

At stage $s$ use the finite enumeration $D_s$ and $s$-step simulations on inputs below $s$. Keep the longest initial segment on which all computations have halted with codes for infinite traces with pairwise finite intersections. This is an effective test. Each fixed initial segment eventually stabilizes. **With $D$ one can compute a stage of permanent agreement** by running the true computations, recording all queried bits and waiting until their positive answers have appeared and the step and input bounds suffice.

Keep installed rows for the current prefix. Store both the original output code and the actual reserved trace $R_i$ of each row. Every request to place a point is on a known infinite trace. Choose a point strictly greater than the stage and all previously chosen points. The set $S$ of placed points is computable by running through the stage equal to the proposed point.

Perform the following finite actions at each stage.

1. Keep the common initial segment of old and new original codes. Before releasing the remaining old rows, place a point in each of their reserved traces. Cancel the suffix together.
2. Install missing rows in increasing order. Just before installing row $i$, if $T_i$ outside the union of earlier reserved traces is infinite, place a point in that difference. Now set $R_i$ equal to the new original trace minus all earlier reserved traces and all points so far placed. It remains infinite since each earlier reserved trace lies inside an earlier original trace. Its code is computable by finite Boolean operations.
3. For every installed row $i$ with $i\in D_s$, place a point in $R_i$ and also one in each infinite $R_i\cap T_j$ for $j\leq s$.

At all times the installed regions are pairwise disjoint. A newly installed region contains no previously placed point. Until it is canceled or activated, every later placement avoids it. In particular the witness in step 2 avoids all earlier regions, and cancellation of a suffix leaves the retained regions untouched.

**Decoding $D$ from hits.** For input $i$ follow the installations of row $i$. Ask whether each new $R_i$ hits $S$. A negative answer settles $i\notin D$, since every canceled version and every permanent activated version gets a point. On a positive answer wait for either entry of $i$ into $D$ or cancellation, then answer yes or try the next version respectively. Only finitely many versions occur and a final one exists. Thus the procedure terminates.

**Decoding hits from $D$.** On input $j$, compute a stabilization stage through row $j$, and replay the construction through that stage. At the last installation of row $j$ all earlier installed regions already had their final values. Remove from $T_j$ the earlier final regions $R_i$ with $i\notin D$. They are forever empty of selected points. If the remainder is finite, test its list against the computable $S$. Otherwise either the part outside all earlier regions is infinite, hit by step 2, or an earlier activated region has infinite intersection with $T_j$, hit by step 3. This proves $H_S\equiv_T D$. ∎

## Three consequences

* The nonzero part of the spectrum is upward closed among c.e. degrees. A finite quotient gives exactly the trivial spectrum. An infinite quotient always gives the halting degree. Indeed the halting oracle recognizes atoms, since a proper nonzero subelement can be searched for. Infinitely many atoms give the sequence directly. With finitely many atoms, fix their join as a constant. Its complement is nonzero and atomless in an infinite algebra, and can be split repeatedly.
* **Full spectrum is equivalent to existence of a computable sequence.** One direction follows from the theorem. For the other, the finite-injury argument below produces a noncomputable c.e. degree missing from the spectrum whenever there is no computable sequence.
* Finite extraction matters. Take the Boolean algebra of predicates generated by singleton tests and the tests “program $e$ halts for the first time exactly at step $s$” on input $s$. Every generator is finite, so infinitude is decided by evaluating the Boolean expression with all generators false. The quotient has two elements, yet hits on the whole domain compute halting. One cannot uniformly extract the finite lists.

### Avoiding a noncomputable choice problem

Suppose there is no computable sequence. Construct a simple c.e. set $D$ with requirements in order $R_0,P_0,R_1,P_1,\ldots$. Requirement $R_e$ prevents the $e$th oracle program on $D$ from producing a sequence in $\mathcal D(\mathcal A)$. Requirement $P_e$ makes $D$ meet the $e$th c.e. set if infinite.

At each stage visit the first finitely many requirements in priority order, with the number visited tending to infinity. For $R_e$ compute the verified prefix by the same stage-bounded method as above. Whenever a new record length occurs, protect all oracle bits used in this prefix by a restraint above their indices, retaining any larger previous restraint. A still unsatisfied $P_e$ acts once when possible by putting an enumerated member greater than $2e$ and all higher restraints into $D$. If already met, it needs no action. An enumeration resets lower priority records and restraints.

Each $R_e$ suffers only finitely many resets because each higher positive requirement acts at most once. After the last reset, unbounded record lengths would give a computable sequence by hardcoding that stage and waiting for each desired protected prefix. The protected computations persist. This contradicts the hypothesis, so every restraint stabilizes and no oracle program succeeds. Each infinite c.e. set therefore meets $D$. The bounds $2e$ ensure an infinite complement, which cannot be c.e. Thus $D$ is noncomputable and its degree is omitted. ∎

## A logarithmic-space implementation for unary tests

For the application to [sparse cycles](Cycles.md), let $U$ have logarithmic-space membership on unary inputs. Assume every trace can be compiled effectively to an ultimately periodic test restricted to $U$. There is no bound required on compilation time. The selections in the sufficiency proof may then be taken logspace on unary inputs.

Run the construction as a single deterministic machine with external ticks $t=1,2,\ldots$. An ordinary tick performs one machine transition, idling if necessary until the work tape cap $\lceil\log_2(t+2)\rceil$ permits that transition. Use a fixed finite tape alphabet and a sequential work tape. Compile each request for a point into a threshold and an explicit period table before entering a waiting state. In this state, at each tick test the current number $t$ for membership in $U$ and the compiled predicate. On the first match output $t$, record it in a separate binary register and leave the waiting state. Copy the register into ordinary storage before the next request, idling under the same cap as needed. Require the tick to exceed the logical stage as well, by spending at least one ordinary transition on each stage.

Every finite computation eventually fits and every infinite trace has a later match. Waiting uses a separate reusable logarithmic workspace for the unary tests. A unary input of length $t$ can be decided by replaying these ticks up to $t$ and checking whether that tick emits. The tape, register and counters together use $O(\log(t+2))$ space. The proof above works unchanged because only freshness and eventual service of the requests were used. The oracle can replay through any specified completed logical stage without a time bound.
