# When constant-stress arrays have a common recurrence

For integers $z,D\ge0$ count rectangular arrays with entries in $\{0,\ldots,z\}$, rows $0,\ldots,n$ and columns $0,\ldots,k$, where $n,k\ge1$. Each consecutive square must have absolute mixed difference $D$, the absolute difference of its two diagonal sums. In the tilted version also require different entries across horizontal and vertical edges. Write $T(n,k)$ for either count, fixing the version and parameters.

A common recurrence means a single nonzero polynomial in the forward shift annihilating every column from index one. By transposition it works for every row too. We use characteristic zero. The order is the degree of the monic minimal polynomial, with order zero for the zero sequence.

## Classification theorem

The following are equivalent.

1. A common constant-coefficient recurrence exists.
2. The square counts $T(n,n)$ satisfy a constant-coefficient recurrence.
3. The square counts satisfy a nontrivial polynomial-coefficient linear recurrence, even allowing a finite initial exception.
4. One of the following conditions holds.

| Version | Parameters giving recurrences |
|---|---|
| Ordinary | $D=0$ or $z<2D$ |
| Tilted | $D=0$ or $z<2D$ or $(D,z)=(1,2),(1,3)$ |

In the positive cases every affine ray $T(a+pn,b+qn)$ with positive starting indices and nonnegative integer steps has a constant-coefficient recurrence. Outside these cases the same obstruction as on the diagonal applies whenever both steps are positive.

## Finite row compatibility

First assume $0<D$ and $z<2D$. Work modulo $m=2D$. Both possible mixed differences reduce to $D$, so subtracting $Dij$ and telescoping gives the unique description

$$
x_{ij}=[u_i+v_j+Dij]_m,\qquad v_0=0,
$$

where brackets select the least nonnegative representative. Indeed $u_i=x_{i0}$ and $v_j=[x_{0j}-x_{00}]_m$. Uniqueness as actual entries uses $z<m$.

A congruence alone may admit a mixed difference of magnitude $3D$. The crucial extra information is which pairs of successive row letters remain compatible after each column transition.

For a word $v$ over the residues starting at zero, take two copies of $0,\ldots,z$ for even and odd rows. Join $a$ on the even side to $b$ on the odd side precisely when for every $j<k$ the block

$$
\begin{pmatrix}
[a+v_j]_m &[a+v_{j+1}]_m\\
[b+v_j+Dj]_m &[b+v_{j+1}+D(j+1)]_m
\end{pmatrix}
$$

passes **all** tests, including membership in the alphabet, exact absolute mixed difference and any edge restrictions. Reversing the rows preserves the tests. Therefore the possible row words are exactly the walks of length $n$ starting on the even side. Every cell and edge belongs to a tested square.

Only finitely many graphs occur. To enumerate them start at parity zero, last residue zero, with every edge present. Append any residue, intersect the edge set with the tests for that transition, toggle parity and update the last residue. Explore reachable states until no new state occurs. Retain graphs reached after at least one step. Empty graphs contribute nothing.

Replacing $v_j$ by $[v_j+Dj]_m$ exchanges the sides bijectively. With symmetric adjacency matrices $M_v$ we obtain

$$
T(n,k)=\tfrac12\sum_{v_0=0,\ |v|=k+1}\mathbf1^\top M_v^n\mathbf1.
$$

Thus a common recurrence exists. More precisely take the union of nonzero eigenvalues visible from the ones vector, meaning its projection onto the eigenspace is nonzero. The minimal common polynomial is the product of $X-\lambda$ over this union without repetitions. Indeed every weight is a squared norm with a positive multiplier, and distinct nonzero exponentials are independent by Vandermonde inversion. Appending the penultimate letter repeats the last test in reverse, so every graph persists at every larger width. Consequently the common order is attained at every sufficiently large fixed width. The polynomial has integer coefficients by Galois invariance of the visible spectrum (equivalently use the rational cyclic span of $M_v\mathbf1$) and integrality of the eigenvalues as algebraic integers.

For $D=0$ use $x_{ij}=u_i+v_j$ over the integers, with $v_0=0$ and $-z\le v_j\le z$. The same finite graph construction works without modular reduction or the parity term. The two sides are already interchangeable.

## Two tilted exceptions

When $D=1,z=3$, the multisets on opposite diagonals must have disjoint supports by the edge rule. Among pairs from $0,1,2,3$ with disjoint supports and sums one apart the only possibilities are $\{0,3\}$ opposite $\{1,1\}$ or $\{2,2\}$. In particular $z=2$ gives no tilted square. For $z=3$ an oriented edge determines its square uniquely. Every first square extends by alternating reflections in horizontal and vertical grid lines, equivalently repeating the two rows and columns periodically. The count is eight at every size.

## Independent choices on a quarter of the sites

In each display repeat the parity pattern over the rectangle and make a fresh independent choice at every occurrence of the upper left position.

$$
\begin{array}{c|c}
\text{ordinary},\ D>0,\ z\ge2D &
\begin{pmatrix}0\text{ or }2D&D\\D&D\end{pmatrix}\\[6pt]
\text{tilted},\ D\ge2,\ z\ge2D &
\begin{pmatrix}0\text{ or }2D&D-1\\D+1&D\end{pmatrix}\\[6pt]
\text{tilted},\ D=1,\ z\ge4 &
\begin{pmatrix}1\text{ or }3&0\\4&2\end{pmatrix}
\end{array}
$$

Every consecutive square is a reflection of one of the displayed choices, so all constraints hold. Hence

$$
T(n,k)\ge 2^{\lceil(n+1)/2\rceil\lceil(k+1)/2\rceil}.
$$

This excludes polynomial-coefficient recurrences on the diagonal or any ray growing in both directions. Indeed beyond the last zero of the leading coefficient, solving for the last term bounds the running absolute maximum at step $j$ by its preceding value times $Cj^b$ for fixed $C,b$. Iteration yields at most $\exp(O(j\log j))$, contradicting quadratic exponential growth.

## Why the diagonal follows and how to compute its minimal polynomial

For a common monic polynomial of degree $R>0$ let $C$ advance the column vector of $R$ consecutive terms by one step. Put $B=(T(i,j))_{1\le i,j\le R}$. Advancing in both directions gives

$$
T(n,k)=e_1^\top C^{n-1} B (C^{k-1})^\top e_1 .
$$

Thus every ray is generated by a linear map on matrices, $Y\mapsto C^pY(C^q)^\top$, of dimension at most $R^2$. The zero case is immediate. This proves all implications of the classification.

For the diagonal, trial monic polynomials of degrees $0,\ldots,R^2$ can be tested by solving linear equations on the first $R^2$ residuals. If those residuals vanish then all vanish by Cayley–Hamilton on the same map. The first consistent degree gives the exact minimal recurrence. This also computes the rational generating function. Replacing the two step sizes gives the identical algorithm on any ray.

In particular this gives an explicit rational expression for every positive-case square series. On the space of $R$ by $R$ matrices let $\mathcal L(Y)=CYC^\top$. Then, as a formal power series,

$$
\sum_{n\ge1}T(n,n)x^n=x\,e_1^\top\big((I-x\mathcal L)^{-1} B\big)e_1.
$$

All inputs are finite functions of the alphabet and stress. One may take a product of the characteristic polynomials of the distinct reachable graphs in place of the minimal common polynomial when building $C$. For the exceptional constant sequences take $R=1$ and $C=(1)$.

For every fixed width, even in the negative cases, there is a separate finite recurrence. The [evaluations and certificates](Certificates.md) give the fixed-width calculation, diagonal examples, and the scope of the OEIS comparison.
