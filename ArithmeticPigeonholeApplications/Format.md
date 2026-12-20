# Format comparison

The [twisted cubic](Cubic.md) has dimensions $2\times3$ and four slices. It proves the minimum slice count, minimum sum and minimum maximum of the two deficits for the local failure question. In each failing connected component both deficits are positive: if one side had full component rank, the connected span inequality would force the other side to have dimension one. Thus the smaller deficit of one is minimal too.

For completely explicit numbers in the two-entry pencil one may take $b=-9,c=52,P=51,d=-1767,a=9$. Then $-50c-289b=1$ and the two reduced row entries in the proof are $-9$ and $182053$, which are coprime.

The [six-star example](Stars.md) instead has dimensions $3\times3$ and five slices. Its two deficits are equal to two. It minimizes the equal-deficit case by the same sum bound, and its finite simple directions give a separate counting argument under powers. The four-slice example has infinitely many rational simple directions.

The four-slice example can also replace the six-star example for the square counterexample. Pad by one scalar diagonal unit. This gives a $3\times4$ matrix space with five slices. Its grouped square has two failing sectors isomorphic to the original, so the [one-direction argument](Powers.md) proves rank at least 27 compared with the split lower bound 25. The proof allows external terms. We do not claim minimality for the square counterexample itself.
