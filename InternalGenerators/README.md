# Minimal internal computational generators and removal

What happens when an operation disappears but its effect can still be synthesized another way? In a finite model of typed Boolean programs there are two separate tests. One checks what relations the terminal operations can express under composition. The other checks which results can return to the same program type for further evaluation. Together they classify every sublibrary.

| Surviving internal structure | Classification |
|---|---|
| A common preserving operation on all terminal tables | P, even with unrestricted alternation |
| Complete table basis but no repeatable existential evaluation on an accepted route | P |
| Maximum productive alternating depth d ending existentially | Odd d gives existential-first completeness, even d universal-first completeness, at level d of the polynomial hierarchy |
| Complete table basis and a repeatable mixed component | PSPACE-complete |

The smallest complete terminal basis needs at most two tables. In contrast, arbitrarily many routing edges can all be essential to a single unrestricted compiler. Deleting a return edge may leave an entire two-block problem intact. Removing a terminal table can put all remaining depths in P.

1. [Terminal tensor generators](Tables.md) proves the one- or two-table bound and gives explicit Boolean compilers and upper bounds.
2. [Routing and alternation](Graph.md) gives the classification algorithm, including the two individual instructions A and B.
3. [Removal calculus](Removal.md) computes minimal supports, costs, substitutions and arbitrary nested resource diagrams.
4. [Three-body test](Launch.md) translates the classification to one fixed launch per input using the reduction of [Ilan Doron-Arad and Elchanan Mossel](https://arxiv.org/abs/2612.22767v1) and a separate relative-state inverse argument. No outside controller chooses a bit during flight.
5. [Long-range order](Order.md) constructs hard launch families with the same local instruction counts through windows whose logarithmic length approaches that of the full word.
6. [Typed arithmetic observations](Arithmetic.md) gives a separate Presburger versus universal arithmetic criterion for finite sets transported by Boolean matrices.
7. [Checks and reference algorithms](Checks.md) supplies executable examples and the Lean intersection lemma.

The physical classification applies to designed launch families closed under common frame changes. It does not assign these instructions to arbitrary gravitational orbits. The structural grades describe proven algorithms and reductions without assuming complexity-class separations. The mathematical arguments are informal except for the stated lemma. No priority claim is made.
