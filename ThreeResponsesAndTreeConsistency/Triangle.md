# Three existential variables suffice for CNF dependency quantification

**Theorem.** Satisfiability of CNF dependency quantified Boolean formulas with exactly three existential variables is NEXPTIME-complete. Counting tuples of Skolem functions is #EXP-complete under parsimonious polynomial-time reductions. Both assertions continue to hold for every fixed number of existential variables at least three. Here the bound concerns the number of existential variables, not the total length of a clause.

This answers the three cases $k=3,4,5$ posed in [Cheng, Fung, Jiang, Slivovsky and Tan, SAT 2025, Section 6](https://doi.org/10.4230/LIPIcs.SAT.2025.10). Their Theorem 23 reaches NEXP-completeness at six by adding three gate responders. We instead encode the gates and their address tests inside the same three tables. For related counting results and reduction conventions see [Fung et al., Model Counting for Dependency Quantified Boolean Formulas](https://arxiv.org/abs/2511.07337).

## The representation

A source instance has a universally assigned bit string $u$ of length $n$. Each response is a Boolean function of a prescribed subset of its coordinates. A Boolean circuit must accept for every $u$. We preserve exactly the number of winning tuples of functions, counting functions extensionally.

Introduce a register per input bit, response and gate, using fan-in at most two and a single designated output. Regard each register $j$ as an unknown function $f_j(u)$ on the full string. Input registers must return their bit, and a response with view $S$ must have the same value at any two strings agreeing on $S$. Impose the circuit by clauses of at most three register literals per clause, including a unit output clause. For example, forbid each inconsistent local gate tuple by a clause. A solution of this description determines exactly one source solution and vice versa.

Use independent universal $n$-bit addresses $X,Y,Z$. The only three existential bits have views
$$
 (X,Y,I),\qquad (Y,Z,J),\qquad (Z,X,K)
$$
where $I,J,K$ are disjoint private universal indices of logarithmic length in the source size. Each side of the triangle holds a polynomial list of Boolean tables on its two endpoints, selected by its own index. Give each side enough codes for all its tables and pin unused codes to zero.

A clause mentioning at most one table per side is literally a CNF clause in the new formula. Guard it by the required private index values, adding the disjunction of the index mismatches. For each fixed triple of addresses the indices can simultaneously select the prescribed entries. Conversely such a guarded clause tests only these entries. We may also guard by a conjunction of universal literals. In particular a guard asking that two particular address bits be equal is implemented by two cases, both zero and both one. No guard will demand equality of whole strings directly.

## Exact comparison in three tables

For each needed coordinate set $S$ (the full set and the source views), order its coordinates. On every side $UV$ store flags $E^{UV}_t$ meaning that the addresses agree on the first $t$ listed coordinates, for $0\le t\le |S|$. Pin $E_0$ to true. Write $W$ for the remaining endpoint. At step $t>0$ let $i$ be the new coordinate. Impose
$$
 E^{UW}_{t-1}\land E^{WV}_{t-1}\land[U_i=V_i]
 \ \Longrightarrow\ E^{UV}_t .
$$
Also forbid $E^{UV}_t$ whenever any of the first $t$ coordinates differs, one coordinate at a time. Superscript order here just denotes the side. Every implication uses at most one table per side.

These clauses force the exact comparison. Induct on $t$. If the desired prefix matches, choose $W$ agreeing with it on the first $t-1$ coordinates. Both antecedent flags are then true. The conclusion is independent of $W$, so it must be true on this pair. Mismatch is excluded directly. The intended values obey every implication by transitivity. Denote the final flag by $E^{UV}(S)$.

## Register functions

For each register $j$ and endpoint $U$, store copies of $f_j(U)$ on both incident sides. Equate them unconditionally. For fixed $U$ the two other addresses vary independently, so both copies are functions of $U$ alone. On each side $UV$ impose
$$
 E^{UV}(S)\Longrightarrow f_j(U)=f_j(V),
$$
reading the endpoint registers on the other two sides. Use the full set for all registers and additionally the designated view for each response. The first condition makes the three endpoint functions identical on identical addresses. The second makes each response factor through its view. Pin each input register to the corresponding address bit by ordinary implications.

## Testing three literals at once

We still need a clause involving three register values at a common address. A naive comparison guard would consume a fourth table. Instead for each needed register literal let $F(U)$ denote its failure bit, available as a signed endpoint register. On all six oriented sides $UV$ store the masked values
$$
 M^{UV}_t=F(U)\land E^{UV}_t
$$
for the full ordered coordinate set. At $t=0$ equate this table to $F(U)$ read from $UW$. At positive $t$ impose
$$
 M^{UW}_{t-1}\land E^{WV}_{t-1}\land[U_i=V_i]
 \ \Longrightarrow\ M^{UV}_t .
$$
Require that a true mask implies $F(U)$ on the other incident side and forbid it at each individual mismatch of the first $t$ coordinates. This uses no two entries from one side in any clause. The same third-address induction forces exactly the stated masks, with no unspecified values.

Repeat literals to give every source clause length three. For its three failure bits use the single guarded clause
$$
 \neg M^{XY}_{n,1}\ \vee\ \neg M^{YZ}_{n,2}\ \vee\ \neg M^{ZX}_{n,3}.
$$
Away from the diagonal a comparison fails. On $X=Y=Z$ the clause is exactly the desired test. This completes the construction. All lists and all guard expansions have polynomial size, and every entry in every table is forced once the source solution is chosen. Conversely each source solution gives these entries and satisfies every clause. The transformation is parsimonious.

## Complexity and counting

For membership, guess each table once in a fixed order by binary choices, then deterministically check all universal assignments. This takes nondeterministic exponential time with one accepting path per solution. For any larger fixed existential count add responses pinned identically to zero.

For completeness we recall the source reduction preserving every accepting path. Take any fixed nondeterministic exponential-time machine on a binary input, using the one-tape model with a fixed finite list of distinct transition options at a head. Option indices distinguish branches even when the transitions have the same effect. Deterministic simulation between nondeterministic choices allows the one-tape convention without changing the count. On acceptance return deterministically to the left end and idle there uniquely. Rejecting paths cannot reach this terminal state. Choose polynomially many address bits so the time and space bounds, including cleanup, fit strictly inside the corresponding powers of two.

Use four independent universal cell addresses, each with time and position fields. For each address provide response bits depending only on that address to encode a label. Legal labels encode a tape symbol and optionally a head state and its legal outgoing choice, with just one encoding per label and no spare choice bits away from the head or during deterministic padding. Require the four label vectors to agree at equal addresses. They then describe one table on all cells.

A polynomial-size circuit checks legal labels, initial tape and head, boundary conditions, and the accepting head on the final row at the left end. The initial head may freely choose its legal transition. Whenever three addresses are consecutive cells in one row and the fourth is the next row's center, require that the center is the local update of those three labels, allowing a fresh legal choice at the new head. At the two ends use only the in-bounds addresses and a fixed exterior marker. Forbid outward moves. These tests use binary comparisons, successor, the fixed transition table and comparison to the input positions. Induction from the unique initial head gives a single legal computation. The outgoing choice stored at that head governs all affected cells. Conversely every accepting path uniquely fills every cell including padding. Thus the source represents the path count exactly, giving simultaneous NEXPTIME and parsimonious #EXP hardness after the three-table construction.
