# Two disjoint square tilings among the first 38 oblongs

For $1\leq k\leq38$, let $R_k$ be the rectangle with side lengths $k$ and $k+1$. Seventeen of these rectangles tile disjoint $28\times28$ and $60\times60$ squares. The other 21 have total area $124^2$. The full partition conjecture remains open in this investigation. The following finite constructions have an informal proof and an independent Python unit-cell check.

## The 28 by 28 square

Coordinates specify the lower-left corner relative to the square's origin, followed by the width and height.

| Index | x | y | Width | Height |
| ---: | ---: | ---: | ---: | ---: |
| 1 | 18 | 20 | 1 | 2 |
| 5 | 12 | 17 | 6 | 5 |
| 6 | 12 | 22 | 7 | 6 |
| 8 | 19 | 20 | 9 | 8 |
| 9 | 18 | 11 | 10 | 9 |
| 10 | 18 | 0 | 10 | 11 |
| 11 | 0 | 17 | 12 | 11 |
| 17 | 0 | 0 | 18 | 17 |

## The 60 by 60 square

| Index | x | y | Width | Height |
| ---: | ---: | ---: | ---: | ---: |
| 2 | 41 | 43 | 3 | 2 |
| 7 | 34 | 25 | 7 | 8 |
| 12 | 28 | 33 | 13 | 12 |
| 15 | 28 | 45 | 16 | 15 |
| 16 | 44 | 43 | 16 | 17 |
| 18 | 41 | 25 | 19 | 18 |
| 25 | 34 | 0 | 26 | 25 |
| 27 | 0 | 33 | 28 | 27 |
| 33 | 0 | 0 | 34 | 33 |

## Verification

In each table, the width and height are $k$ and $k+1$ in some order. Adding the width and height to the corresponding coordinates puts the entire rectangle in its square. For every pair of rows in a table, the two half-open coordinate intervals are disjoint on at least one axis. Finally, the areas sum to $784=28^2$ and $3600=60^2$. Thus every unit cell in each square is covered exactly once. The index columns have no common entry.

The unused indices are (3,4,13,14,19,20,21,22,23,24,26,28,29,30,31,32,34,35,36,37,38). Their areas sum to

$$
\frac{38\cdot39\cdot40}{3}-28^2-60^2=15{,}376=124^2.
$$

These certified placements use 17 of the 38 oblongs. The unit-cell checker verifies the two square tilings and the unused area.

Run the independent checker with `python verify.py` in this directory.

## A scalable single-square construction

For every integer $d\geq2$, the 20 distinct oblongs with indices $dk-1$ and $dk$, for $k\in\{1,2,3,5,6,7,8,10,11,13\}$, tile a square of side $34d$.

The table tiles a square of side 34 with ten rectangles of size $k\times 2k$. Each row is within the square, the rectangles are pairwise disjoint on their interiors, and their areas sum to $34^2$.

| k | x | y | Width | Height |
| ---: | ---: | ---: | ---: | ---: |
| 13 | 0 | 0 | 26 | 13 |
| 8 | 26 | 0 | 8 | 16 |
| 10 | 0 | 13 | 20 | 10 |
| 3 | 20 | 13 | 6 | 3 |
| 7 | 20 | 16 | 14 | 7 |
| 11 | 0 | 23 | 22 | 11 |
| 6 | 22 | 23 | 12 | 6 |
| 5 | 22 | 29 | 10 | 5 |
| 2 | 32 | 29 | 2 | 4 |
| 1 | 32 | 33 | 2 | 1 |

Multiply all coordinates and dimensions by $d$. In the resulting $dk\times 2dk$ rectangle, cut the long side into lengths $dk-1$ and $dk+1$. The resulting pieces are exactly $R_{dk-1}$ and $R_{dk}$. For different $k$, their indices are distinct because consecutive values of $dk$ differ by at least 2. The checker verifies the seed, so this construction works for every $d\geq2$. Choosing successive scales with $d_{\mathrm{next}}>13d+1$ gives as many disjoint single-square tilings as desired on separated sets of indices.

For background on square dissections into rectangles of ratio 1 to 2, see [Charles H. Jepsen, *Dissections into 1:2 rectangles*](https://www.sciencedirect.com/science/article/pii/0012365X9400267M).

Problem posed by Bernardo Recamán Santos. [MathOverflow](https://mathoverflow.net/questions/314229/tiling-squares-with-oblongs) · [Left to Solve](https://lefttosolve.com/p/mo-314229)
