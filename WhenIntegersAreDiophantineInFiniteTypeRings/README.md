# When are the ordinary integers Diophantine in a finitely generated ring?

Let $A$ be a commutative finitely generated $\mathbb Z$-algebra of characteristic zero. Join two minimal primes $P,Q$ when **$A/(P+Q)$ is infinite**. Call a vertex horizontal when $A/P$ has characteristic zero.

**One equation with coefficients in $A$ defines the ordinary integers in $A$ if and only if**

1. $\operatorname{Spec} A$ is connected,
2. $A\otimes\mathbb Q$ is reduced, and
3. all horizontal vertices are connected in the graph above, allowing paths through positive-characteristic vertices.

The [proof](Proof.md) includes a separate exact test for one integer polynomial working in every unital subring at once. In that case condition 3 becomes connectedness of $\operatorname{Spec}(A\otimes\mathbb Q)$.

| Example | Definition with parameters | One definition in all subrings |
|---|---|---|
| Any finite type domain of characteristic zero | Yes | Yes |
| Two copies of $\mathbb Z[t]$ glued modulo $p$ | Yes | No |
| Two copies of $\mathbb Z[t]$ glued modulo $(p,t)$ | No | No |
| Two disjoint horizontal components joined through two different lines in an affine plane over $\mathbb F_p$ | Yes | No |

A unit in a quadratic algebra records an integer as its exponent. Its power can be identified by finitely many number-field specializations and transported across positive-dimensional intersections in positive characteristic. A separate argument with a Pell equation forces auxiliary elements into the field of constants.

**Status.** Written proof pending independent audit. The arithmetic input is [Koymans–Pagano, Theorem 1.2](https://arxiv.org/abs/2412.01768) for rings of integers. The proof removes the need for abc and for any new result on Hilbert's tenth problem over number fields. The method is motivated by the auxiliary-variable strategy of [Jaswal and Ryan, §2.4](https://hexagonmath.org/pdf/2612.01489v1).

Definability using only integer coefficients but allowing witnesses in the ambient ring is a separate question. In the second example parameters are essential even for that ambient definition.
