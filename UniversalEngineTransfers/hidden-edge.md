# A single edge invisible to bounded auxiliaries at every block length

We exhibit an edge that leaves every optimal short-auxiliary code unchanged, even when the number of uses of the edited channel is unbounded. The same edge preserves both additive and multiplicative capacity comparisons against every auxiliary up to a polynomial size threshold. A single larger auxiliary detects the edge in three ways at once.

All graphs are finite, simple and nonempty. Write $+$ for disjoint union, juxtaposition for strong product, $\vee$ for complete join and $E_m$ for an edgeless graph of order $m$. Use $\alpha$ for independence number and $\Theta$ for Shannon capacity. Thus $\Theta(X)=\sup_j\alpha(X^j)^{1/j}$. Define $s_n=\lfloor(33/32)^n\rfloor$.

**Theorem.** For all sufficiently large integers $n$ there are graphs $Y^-,Y^+$ on the same $60^n+216^n+729^n$ vertices, with $Y^+$ obtained from $Y^-$ by adding one edge. Both contain the same induced $E_{60^n}$. For every graph $A$ on at most $s_n$ vertices and every $j\ge1$,

1. The maximum independent sets of $A(Y^-)^j$ and $A(Y^+)^j$ are precisely the maximum independent sets of $A(E_{60^n})^j$.
2. $\Theta(A(Y^-)^j)=\Theta(A(Y^+)^j)$.
3. $\Theta(A+(Y^-)^j)=\Theta(A+(Y^+)^j)$.

There is a single graph $W$ for which

$$
\alpha(WY^-)>\alpha(WY^+),\qquad
\Theta(WY^-)>\Theta(WY^+),\qquad
\Theta(W+Y^-)>\Theta(W+Y^+).
$$

The threshold $s_n$ grows as a positive power of the order. The first assertion allows one copy of the bounded auxiliary alongside any number of uses of the other channel. It does not assert equality of the optimal codes in arbitrarily high powers of the entire product $AY^\pm$.

## An explicit complementary pair

We use the classical Schläfli example of [Haemers, discussed by Sason](https://www.mdpi.com/1099-4300/25/1/104). Here are the needed details. Let $H$ have 27 vertices $a_i,b_i$ for $1\le i\le6$ and $c_{ij}$ for unordered pairs of indices. The edges are

* $a_i b_j$ with $i\ne j$,
* $a_i c_{jk}$ and $b_i c_{jk}$ with $i\in\{j,k\}$,
* $c_{ij}c_{kl}$ with disjoint index pairs.

Write $K=\overline H$. In a real space with orthogonal basis $l,e_1,\ldots,e_6$ and symmetric bilinear form with diagonal $1,-1,\ldots,-1$, assign vectors

$$
a_i\mapsto e_i,\qquad
b_i\mapsto 2l-\sum_{j\ne i}e_j,\qquad
c_{ij}\mapsto l-e_i-e_j.
$$

Their Gram matrix is $D-I$ where $D$ is the adjacency matrix of $H$. In particular $I-D$ has rank at most seven, with ones on the diagonal and zeros on distinct nonadjacent pairs. Tensor powers show $\Theta(H)\le7$, since a code selects an identity submatrix.

We also need the Lovász bounds $\vartheta(H)\le9$ and $\vartheta(K)\le3$. Indeed $H$ is 10-regular. Writing $J$ for the all-ones matrix, one has $D^2=5I-4D+5J$. To see this without enumerating common neighbors, the rank bound gives eigenvalue one of multiplicity at least 20. Remove the all-ones eigenvector of eigenvalue ten and twenty orthonormal eigenvectors at one. The six remaining eigenvalues have sum $-30$ and sum of squares $150$ by $\operatorname{tr}(D)=0$ and $\operatorname{tr}(D^2)=270$. They all equal $-5$ by equality in Cauchy–Schwarz. Thus $I+D/5$ and $I+(J-I-D)/2$ are positive semidefinite with row sums three and nine, respectively. They are unit-vector Gram matrices orthogonal on nonedges of $H$ and $K$, respectively. In each case the normalized sum of the vectors gives a handle with squared overlap equal to the row sum divided by 27, proving the two bounds by the orthonormal-representation formula. Finally $HK$ has a diagonal code of size 27.

## Two extra parts of different sizes

Set $N=60^n$, and let

$$
P=8^n H^n,\qquad Q=H^{2n},\qquad
Y_0=E_N\vee P\vee K_{729^n},\qquad
Y_1=E_N\vee P\vee Q.
$$

Here an integer coefficient means disjoint copies, and $K_m$ denotes a complete graph of order $m$. Fix the same vertices for the last part in both graphs. Interpolate from $Y_1$ to $Y_0$ by inserting all missing edges of $Q$, one at a time. Write $Y$ for any intermediate graph, including either endpoint.

The part outside $E_N$ has a real fitting matrix of rank at most $r=56^n$, meaning diagonal ones and zeros on distinct nonadjacent pairs. Indeed $P$ uses a direct sum of tensor powers of the order-27 fitting matrix, and $Q$ has fitting rank at most $49^n$. A complete join of the two admits the larger dimension by padding the row and column factors with zeros and using the same ambient space. Adding edges preserves feasibility.

## Why every optimal bounded-auxiliary code stays in the first part

Fix a maximum code in $AY^j$. Choose independently a uniform letter of $E_N$ for each coordinate. Retain words whose $E_N$ positions agree with these choices and erase those positions to blanks. A retained word with $b$ nonblank positions receives weight $N^{-b}$. Its expected contribution is $N^{-j}$.

At a fixed outcome let $I$ be the set of $A$ symbols on surviving all-blank words. It is independent. If a surviving word has a nonblank letter, its $A$ symbol is distinct and nonadjacent to every member of $I$, since no coordinate can distinguish it from the all-blank part. Hence $|I|\le\alpha(A)-1$ in this case.

For a fixed $A$ symbol, the other surviving words are distinguished by at least one pair of nonblank letters in the same position. Factor the fitting matrix of the outside part as entries $f_x(u_y)$ with $u_y\in\mathbb R^r$ and $f_x$ linear functionals. Assign a nonblank letter $x$ the rank-one idempotent $u_x f_x$ and a blank the identity. Tensor these operators along each word. Products for distinct words in this class vanish in both orders because one position distinguishes them. Their images are in direct sum, so the sum of $r^{-b}$ over the class is at most one, by dividing the rank sum by $r^j$.

For $b\ge1$, $N^{-b}\le(r/N)r^{-b}$. Thus the entire weight of nonblank words is at most $s_n r/N<1$, using $(33/32)(56/60)<1$. Total weight is always at most $\alpha(A)$ and strictly smaller whenever a nonblank word survives. All words have positive survival probability. Since $A(E_N)^j$ already has a code of size $N^j\alpha(A)$, taking expectations shows that every maximum code is entirely in that subgraph. This argument is uniform in $j$.

## Why bounded capacity tests agree

Use [Zuiddam's graph spectrum duality](https://arxiv.org/abs/1807.00169). Spectral points $\phi$ are normalized nonnegative graph invariants additive on disjoint unions, multiplicative on strong products and monotone under maps preserving distinct nonadjacent pairs. Their compact space has pointwise minimum $\Theta$. They evaluate complete joins by taking maxima by [Vrana, Proposition 4.3](https://arxiv.org/abs/1903.01857). In particular for $x=\phi(H)$,

$$
\max(60^n,(8x)^n)\le\phi(Y)\le\max(60^n,(8x)^n,x^{2n}).
$$

There is a point with $x\le7$ by the fitting matrix bound and duality. There $\phi(Y)=N$. If $x\le\sqrt{60}$ the lower and upper expressions coincide. If $x>\sqrt{60}$, then

$$
\phi(Y)>N(8/\sqrt{60})^n>s_n N.
$$

Since $1\le\phi(A)\le s_n$, no such point can minimize $\phi(A)\phi(Y)^j$ for a bounded auxiliary. Nor can it minimize $\phi(A)+\phi(Y)^j$ for all sufficiently large $n$, since $(8/\sqrt{60})^n> (33/32)^n$ and the gap multiplied by $N$ tends to infinity. In both cases a point with $x\le7$ gives the cheaper value. Thus the minimizations take place entirely where the two displayed bounds coincide, independently of the inserted edges. This proves assertions 2 and 3.

## Detecting one edge

For $B=K^{2n}$ we have

$$
\Theta(BY_1)\ge\alpha(BQ)\ge729^n,\qquad
\Theta(BY_0)\le\vartheta(B)\vartheta(Y_0)\le 9^n72^n=648^n.
$$

The second inequality uses that the Lovász number is a spectral point. Some single insertion in the interpolation therefore strictly decreases $\Theta(BY)$. Call its endpoints $Y^-,Y^+$ in that order. They already satisfy the three bounded-test assertions.

First obtain an auxiliary $D$ with $\alpha(DY^-)>\alpha(DY^+)$. Some power of $BY^-$ has strictly larger independence number than the same power of $BY^+$, by the strict capacity gap. Replace the copies of $Y^-$ by $Y^+$ successively in that power. At a strict step the product of all other factors is $D$.

Choose a point $\psi$ minimizing $\phi(BY^+)$ and pointwise minimal in the spectrum. Such a point exists by minimizing a summable positive weighted combination of the graph evaluations divided by their orders on the compact set of minimizers. A point below it would still minimize $\phi(BY^+)$. We have $\psi(Y^-)>\psi(Y^+)$ by the strict capacity gap.

Here are details to make the same auxiliary work for both capacities and the one-use code test. Take a neighborhood $U$ of $\psi$ on which $\phi(Y^-)>\phi(Y^+)$, shrinking it so the difference is bounded below by a positive constant. Every point outside $U$ exceeds $\psi$ at some graph by minimality. Compactness yields finitely many graphs $F_i$ and $\gamma>1$ such that for each point outside $U$ some $i$ satisfies $\phi(F_i)>\gamma\psi(F_i)$. For any desired $L>1$, choose $q$ with $\gamma^q>2L$ and choose an integer $M$ so large that $a_i=\lfloor M/\psi(F_i)^q\rfloor\ge M/(2\psi(F_i)^q)$ for every $i$. Put

$$
T=E_M\vee\bigvee_i a_i F_i^q,\qquad W=T+D.
$$

If the complement of $U$ is empty we may use just $T=E_M$. We have $\psi(T)=M$, all points evaluate $T$ at least $M$, and all outside $U$ evaluate it above $LM$. Take $L$ larger than $2(1+|V(Y^-)|)$ and $M$ larger than $|V(D)|+|V(Y^-)|$. Comparing with $\psi$ forces all minimizing points for $\Theta(WY^-)$ and $\Theta(W+Y^-)$ into $U$. At each such point replacing $Y^-$ by $Y^+$ strictly lowers the value, proving both strict capacity inequalities. The strict one-use inequality holds by additivity over $T+D$ and the choice of $D$, since inserting an edge cannot increase any independence number. This completes the proof.
