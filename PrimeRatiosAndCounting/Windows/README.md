# Sparse arrays with nine equal window sums

For $h,w\ge4$, let $B(h,w)$ count rectangular arrays of integer squares in which every contiguous $(h-2)\times(w-2)$ window has sum five and each cell agrees with at least one horizontally or vertically adjacent cell. Rows and columns are ordered. Rotations and reflections are counted separately when they produce different arrays.

**Theorem.** For all $h,w\ge8$ the answer is a symmetric polynomial of total degree four,

$$
B(h,w)=\sum_{i+j\le4}D_{ij}\binom{h-8}{i}\binom{w-8}{j},
\qquad
D=\begin{pmatrix}
125064&73198&36952&13200&2496\\
73198&18967&3972&300&0\\
36952&3972&432&0&0\\
13200&300&0&0&0\\
2496&0&0&0&0
\end{pmatrix}.
$$

The indices start at zero. In particular, for $n\ge8$,

$$
a(n)=B(n,n)=416n^4-6704n^3+42495n^2-127724n+155688.
$$

With initial values $a(4),\ldots,a(7)=0,235,9716,43201$, this gives

$$
\sum_{n\ge4}a(n)x^n=
\frac{x^5(235+8541x-3029x^2+3869x^3+1132x^4-1212x^5+430x^6+18x^7)}{(1-x)^5}.
$$

Consequently $a(n)=5a(n-1)-10a(n-2)+10a(n-3)-5a(n-4)+a(n-5)$ for $n>12$. At $n=3$ a one-cell window would have to contain five, so the count there is also zero.

The square case settles the empirical formula of Vaclav Kotesovec and the generating function and recurrence conjectures of Colin Barker in R. H. Hardin's [OEIS A146126](https://oeis.org/A146126). The [Left to Solve problem](https://lefttosolve.com/p/oeis-a146126) specifies orthogonal adjacency. Its reductions by Mapika and ordinarybob address the square case through finite counts and eventual differences. The [credits list](https://lefttosolve.com/api/solved) includes work by ordinarybob, treybeathard-jpg, JoakimMunkhammar and circular-reference-101. The argument below independently derives the full rectangular count. No priority claim is made.

## Proof by compression

Each entry is zero, one or four since it lies in a window. Two equal adjacent fours would occur together in some window, since both window dimensions are at least two. This is impossible, so every array is binary.

In each dimension call the first two and last two lines the *border*, indexed by $0,1,2,3$ in that order. Call all other lines inner. Write $K_{ij}$ for the sixteen intersections of border rows and columns. Let $R_i$ count ones on border row $i$ at inner columns and let $C_j$ count ones on border column $j$ at inner rows. Let $k$ count ones where both coordinates are inner.

### The nine equations

Every window includes all inner rows and columns and two consecutive border lines in each direction. The upper left sum must be

$$
k+R_0+R_1+C_0+C_1+\sum_{i,j<2} K_{ij}=5.
$$

At the leftmost horizontal position, shifting a window down one row gives the first differences below. Shifting across at the top gives the second set. The mixed differences give the final four equalities. For $i,j\in\{0,1\}$ these are

$$
\begin{aligned}
R_{i+2}&=R_i+\sum_{b<2}(K_{ib}-K_{i+2,b}),\\
C_{j+2}&=C_j+\sum_{a<2}(K_{aj}-K_{a,j+2}),\\
K_{ij}+K_{i+2,j+2}&=K_{i+2,j}+K_{i,j+2}.
\end{aligned}
$$

Together these equations suffice, because the mixed differences propagate the first differences from the top and left edges of the three-by-three grid of sums. Enumerate the $2^{16}$ corner masks, then the four nonnegative totals $R_0,R_1,C_0,C_1$ with sum at most the budget remaining in the first equation. These determine all other totals. Discard any negative value.

### The bounded part of the calculation

Sum just the four windows at the extreme positions. They count each central one four times, each border strip one twice and each corner one once. Thus

$$
4k+2\sum_i(R_i+C_i)+\sum_{i,j}K_{ij}=20.
$$

Delete every entirely zero inner row and every entirely zero inner column. If $r,c$ inner rows and columns remain, then

$$
r+c\le 2k+\sum_i(R_i+C_i)\le10.
$$

The compressed arrays are therefore bounded independently of both original dimensions. For each possible $r,c$, place the strip ones by choosing subsets of the $c$ inner columns for each border row and of the $r$ inner rows for each border column. Choose the $k$ central cells in strictly increasing row order, using column order within a row. Keep only arrays with no blank inner line. The implementation prunes a partial choice if more lines still require a one than there are central ones left. These choices enumerate each compressed array exactly once.

### Recording the gaps

There are $r+1$ possible gaps between the second and penultimate rows of the compressed array, and $c+1$ analogous column gaps. Specify which gaps contain at least one deleted line. Every cell on a deleted line has an equal neighbor along that line. At a retained cell, a neighbor across an occupied gap has value zero, irrespective of the gap length. A direction leaving the rectangle supplies no neighbor. Hence the adjacency test needs only these gap indicators. If a one has no adjacent one even before inserting gaps, discard the compressed array immediately.

Let $T_{rcuv}$ count passing compressed arrays with specified gap patterns, grouped by their dimensions and the numbers $u,v$ of occupied row and column gaps. For $m$ inner lines in the original dimension, define

$$
G(m,r,u)=
\begin{cases}
[m=r],&u=0,\\
\binom{m-r-1}{u-1},&u>0,\ m\ge r+u,\\
0,&\text{otherwise}.
\end{cases}
$$

This counts the positive compositions of the omitted length into the chosen gaps, including the empty choice. Deletion and reinsertion are inverse operations, so for all $h,w\ge4$,

$$
B(h,w)=\sum T_{rcuv}\,G(h-4,r,u)G(w-4,c,v).
$$

### Finite verification and extension to all sizes

The exact enumeration in [count.cpp](count.cpp) gives the following intermediate counts.

| Object | Count |
|---|---:|
| Corner and strip totals satisfying the equations | 21,361 |
| Compressed arrays before adjacency tests | 35,964,968 |
| Compressed arrays with every one next to another one | 151,682 |
| Passing combinations of compressed array and gap pattern | 2,619,669 |
| Nonzero entries of $T$ | 816 |

For reproducibility, run `python verify.py` from this directory with Python 3.9 or later, assertions enabled and a C++17 compiler named `g++`. The [verification script](verify.py) builds the enumerator in a temporary directory. For each column gap mask the enumerator precomputes the four possible pairs of row gap bits at each row, recording which pairs let every cell in that row pass. It then checks consecutive pairs of bits from each row gap mask. Counts use signed 64-bit integers. Each compressed array has at most $2^{12}$ masks, and each row fits in 14 bits.

The script verifies $u+v\le6$ whenever $uv>0$ and $T_{rcuv}>0$. In particular, for either dimension at least 15 the respective factor is a polynomial in that dimension, because $m>10\ge r$ for its retained count. A zero-gap term vanishes and the binomial polynomial for a positive gap count automatically vanishes when $0\le m-r-1<u-1$. If the other dimension is fixed below 15 it may have no gaps, so we must also check the degree on these strips. The finite table bounds the degree there by five since $u,v\le6$.

The rectangular identity is checked directly for $8\le h,w\le20$. For each fixed $w$ in this range the six values $h=15,\ldots,20$ determine the polynomial for all $h\ge15$. The same argument in $w$ then proves the formula everywhere claimed. Five diagonal evaluations identify the quartic. Multiplication by $(1-x)^5$ gives the displayed numerator through degree 12 and annihilates the quartic for all later coefficients. $\square$
