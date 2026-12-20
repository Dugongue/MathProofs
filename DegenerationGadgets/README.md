# Degeneration gadgets for smoothings, cubic completions and tensor optima

Informal mathematical proofs for review over the complex numbers. Inputs to the hardness reductions have rational descriptions. No priority claim is intended.

## One graph, four tests

Let $G$ have $m\ge2$ vertices. The same Boolean predicate, proper three-colourability, can be read from the following four outputs. All transformations have polynomial size.

| Output | Test equivalent to three-colourability | How the converse survives |
|---|---|---|
| [Local multiplication table](Half.md) | A smoothing has a half limiting to a square-zero ideal containing the socle with split quotient map | All such ideals are conjugate, so a limiting action recovers the principal-component test |
| [Binary tensor with symmetric slices](Gap.md) | Partially symmetric border rank at most $2p+1$ | A fixed projection recovers the graph tensor |
| [Prescribed mixed coefficients of a cubic](Completion.md) | Some full completion has symmetric border rank at most $4p+3$ | The projection bound applies to every completion |
| [Binary tensor with a shortest decomposition](Alternatives.md) | There is another shortest decomposition | A reduced rank-one section has one extra point per labelled colouring |

For the first row use the three-colouring reduction of [Ganz, Theorem 6.6(2)](https://hexagonmath.org/pdf/2612.04058v1) followed by the half-ideal construction. For the last row use $G$ directly. For the two middle rows form the conflict graph $H$ on $3m$ vertex-colour pairs, with edges between different colours at one vertex and between equal colours at adjacent vertices. Each independent set has size at most $m$, with equality exactly for a colouring. Complements identify independent sets with vertex covers, so $\tau(H)\ge 2m$ with equality exactly in the positive case. Put $p=|E(H)|+2m$. Use two disjoint copies of $H$ in the second row and four in the third, sharing one distinguished coordinate across copies. On negative instances the lower bounds become $2p+2$ and $4p+4$ respectively. Both middle rows also have separate constant-factor hardness results using the robust gap family.

## Composition with a Boolean computation

For a concrete interface to the universal engine, start with a finite Boolean circuit and ask whether some input gives output one. Use a variable for every wire. A NAND gate with inputs $a,b$ and output $c$ imposes the three clauses

$$
(\neg a\lor\neg b\lor\neg c),\qquad (a\lor c),\qquad(b\lor c).
$$

These enforce exactly $c=\neg(a\land b)$. Require the output by a unit clause. Pad short clauses by repetition. Use a palette triangle $T,F,B$ and for each variable connect its two literal vertices to each other and to $B$. For each clause $(a,b,c)$ introduce a fresh variable $s$ and impose

$$
\operatorname{NAE}(a,b,s),\qquad \operatorname{NAE}(\neg s,c,F).
$$

Here NAE requires both truth values. If $a=b$ the first constraint forces $s=\neg a$, giving exactly the clause in the second constraint. If $a\ne b$ one may choose $s$ false. Implement each NAE by a fresh triangle whose three vertices are adjacent respectively to the three indicated literals or palette constants. Equal inputs leave only two colours for the triangle. Mixed inputs permit the two truth colours opposite two different inputs and the base colour on the remaining vertex.

This proves the circuit-to-graph equivalence directly. Feeding that graph into the table transports any polynomial-size circuit verifier, including compositions by conjunction or disjunction with shared witness wires. This step preserves existence. A colouring count can include auxiliary choices, so the exact counting statement in the last row refers to graph colourings.

## Scope

Unrestricted smoothability could use a smoothing without the specified half. A cubic with every coefficient fixed cannot choose the completion used above. [The Frobenius transfer](Frobenius.md) explains a setting where unrestricted smoothability and minimal symmetric border rank do coincide. None of these arguments establishes NP-hardness for those two unrestricted questions.