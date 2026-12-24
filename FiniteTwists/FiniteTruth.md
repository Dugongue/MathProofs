# Four versus five names for finite satisfiability

Let $`\mathcal C`$ consist of nonempty finite regular triangle-free graphs of diameter two and chromatic number four realizing every triangle-free extension by one vertex over at most three vertices. We use ordinary first-order logic with equality and reusable variable names.

**Theorem.** Satisfiability on $`\mathcal C`$ is decidable with four names and computably enumerable complete with five. Both statements also hold if the class is restricted to the exact image of the [finite lift](Lift.md). At five names the hardness holds for the promise problem of distinguishing sentences having a model in the image from those having no model anywhere in $`\mathcal C`$.

Four names give the same theory on the whole class by the extension argument. Its pattern elimination gives a decision procedure and the lift supplies a model. Finite satisfiability is computably enumerable in both classes by finite presentations. For the lower bound we give the details of a finite tableau reduction and track the variable budget. The argument concerns existence of finite models, a different problem from evaluating a fixed sentence on one input.

## A finite ordered tableau

Use deterministic machines on a one-sided tape, starting blank at the leftmost cell. A move left from that cell stays there and the halting state is absorbing. Halting in this model is computably enumerable complete by the usual encoding of machine and input into a blank-start machine. The tape convention also permits the two halves of a two-sided tape on separate tracks with a boundary marker.

Use a strict linear order on a finite nonempty domain and one binary predicate for each possible cell label, either a tape symbol or a symbol with a head state. The same order indexes time and tape position. Require exactly one label per pair, and exactly one head in each row. Each of these assertions needs at most three names. The first row is blank with the initial head at the least element. The last row has the halting state. Order, successor, first and last require at most three names.

For each time $`t`$ and position $`x`$, the next label at $`x`$ is determined by the current label there and the labels at its immediate neighbors, using a boundary symbol for a missing neighbor. In a row with one head, the written symbol is determined at its current cell, and an incoming head is determined by the instruction at an adjacent cell or by a stay instruction at the cell itself. These are finitely many implications, one for each possible local triple. Forbid a rightward exit at the last cell in a nonfinal row. Incorporate the left boundary convention in the local rule.

For clarity each test of the left symbol with $`t,x`$ free has the form
```math
\exists y\,(\operatorname{Succ}(y,x)\land P(t,y)).
```
Use a separate conjunct for the right symbol. The next symbol is tested by a successor in the time position with $`x`$ fixed. Within a successor test a name unused there can be rebound. Thus four names suffice for the entire list. Induction on the rows shows that any finite model gives a true halting run. Conversely a halting run fits in a sufficiently long order, padding time in the absorbing state. The sentence has a finite model exactly for halting machines.

## Encoding the binary vocabulary by a simple graph

We detail this step to avoid assuming a bounded-variable encoding theorem. Use one core color for domain points. For every directed predicate, including the order, use two further core colors for the two positions of a path. For each true ordered pair $`(u,v)`$ of predicate $`i`$ add the path
```math
u\;-\;p_i\;-\;q_i\;-\;v
```
with private internal vertices of the corresponding colors. A loop gives a triangle in this intermediate graph. Number all colors by distinct positive integers. At a core vertex of color $`j`$ attach private pendant paths of lengths $`1,2,j+2`$.

The core is recognized by degree at least three with four names. To read a color test the length of a pendant path with degree-two interiors and degree-one tip. A fixed-length walk with no immediate reversal uses predecessor, current and next names, rebinding older ones. The degree tests use four locally. At a core vertex the available lengths are exactly the prescribed three. A predicate is read by existence of the two colored intermediate witnesses between its endpoints, again with four names. Replacing atomic tests by these formulas and restricting quantifiers to the domain color preserves the four-name bound. Require a nonempty domain. Any graph satisfying the translation yields a finite structure by these very tests, regardless of whether it is a graph built by the encoding.

## Entering the restricted graph class

Translate the resulting graph sentence by the five-name interpretation of [the lift](Lift.md). On a correct lift this is exact. For soundness on arbitrary candidates add a guard. Require that the proposed representative domain be nonempty, the proposed equality be an equivalence there, and the proposed adjacency be symmetric, irreflexive and invariant under changing either representative within its class. At most four free positions are needed at once for these tests, whose atomic definitions may rebind unused names. Thus the guarded sentence still uses only five names. Every finite model of it decodes a genuine finite simple graph. Every finite simple graph needed in the forward construction occurs by the lift.

It follows that a halting instance gives a model in the image while a nonhalting instance gives no finite model even of the guarded translation. This proves the theorem. Neither the variable bound nor the existence of the finite lift asserts a bound on the order of a smallest model in terms of the original machine.
