# Diophantine integers can cross a disconnected generic fiber

Let $B=\mathbb Z[t,t^{-1},(1-t)^{-1}]$ and let $A$ consist of pairs in $B^2$ agreeing modulo a prime $p$. **One equation with integer coefficients defines the diagonal integers in $A$, yet no equation does so simultaneously in every unital subring of $A$.** The ring is connected, reduced and torsion-free, but its generic fiber has two components that are both open and closed.

The [proof](Proof.md) establishes an exact criterion for any finite graph of copies of $B$ glued by congruences along its edges.

| Desired definition | Necessary and sufficient condition |
|---|---|
| Witnesses in the ambient ring | The edges with infinite quotient rings connect the graph |
| One equation valid in every unital subring | The edges with characteristic-zero quotient rings connect the graph |

The key is to record each integer as an exponent of a unit whose reduction remains transcendental. Congruence then forces equal exponents even in positive characteristic. No variable of $B$ is named in the defining equation.

A separate obstruction holds for **all Noetherian rings of characteristic zero**. If the generic fiber is nonreduced, even a finite system of equations with parameters and ambient witnesses cannot define the ordinary integers.

**Status.** Written proof, without formal verification or independent audit. The positive results use the rational case of [Jaswal and Ryan, Theorem C](https://hexagonmath.org/pdf/2612.01489v1) and the Davis–Putnam–Robinson–Matiyasevich theorem. The obstructions are independent of the number-field input.
