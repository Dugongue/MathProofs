# Which integer sets have one equation in every subring?

Let $A$ be a commutative finitely generated algebra over the integers of characteristic zero. Decompose it into connected factors. Let $h$ count the characteristic-zero factors and $m$ be the least common multiple of the other characteristics, taking $m=1$ if there are none.

The following table classifies subsets $S$ of the ordinary integers definable by a single integer polynomial with existential witnesses simultaneously in every unital subring of $A$.

| Set | Necessary and sufficient conditions |
|---|---|
| Empty or singleton | Always |
| Finite with at least two members | $h=1$ and all members agree modulo $m$ |
| Infinite | Computably enumerable, all members agree modulo $m$, and the rationalization is connected and reduced |

The proof combines a finite system into one equation using a high-genus curve with a prescribed set of points over the finite constant fields. It distinguishes a rational disconnection, which obstructs infinite sets, from a positive-characteristic factor, which imposes one congruence.

[Full proof](Proof.md) · Written argument pending independent review. Infinite-set sufficiency uses [Jaswal and Ryan, Lemma 2.10(b) and Theorem A](https://hexagonmath.org/pdf/2612.01489v1), including the stated preprint inputs for the general number-field case. All obstructions and the finite case are independent of these inputs.
