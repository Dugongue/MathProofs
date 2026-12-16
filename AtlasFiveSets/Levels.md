# Four possible determinant levels near the Hadamard bound

**Research proof for independent review.** Let $A$ be a sign matrix of order $n$, where $4\mid n$ and $n\ge65536$. Write $d(A)=|\det A|/n^{n/2}$. The following classification concerns the upper end of the spectrum in the [Hadamard maximal determinant problem](https://arxiv.org/abs/2104.06756).

**Theorem.** Every matrix with

$$
d(A)\ge \exp(-4/n-2/n^2)
$$

has exactly one of the following forms. The levels are in decreasing order.

| Form | Normalized absolute determinant |
|---|---|
| A Hadamard matrix | $1$ |
| One entry reversed in a Hadamard matrix | $1-2/n$ |
| Two entries reversed at opposite corners of a nonsingular two-by-two minor of a Hadamard matrix | $1-4/n+8/n^2$ |
| A matrix with row Gram matrix equivalent by signed permutations to $nI+4P$, where $P$ is the permutation matrix of a perfect matching | $(1-16/n^2)^{n/4}$ |

The fourth level occurs exactly when there are two weighing matrices of order $n/2$ with disjoint supports and weights $n/4+1$ and $n/4-1$. A weighing matrix of weight $w$ has entries $0,\pm1$ and row Gram matrix $wI$.

Consequently at every Hadamard order in this range the three largest distinct determinants are determined, including the exact equality cases. If there are $H$ labelled Hadamard matrices, the first three multiplicities are

$$
H,\qquad n^2 H,\qquad \binom n2\frac{n^2}{2}H.
$$

If a Hadamard matrix fails to exist, the fourth level is an upper bound for the maximum and the weighing condition is the exact criterion for equality. If both constructions fail, the theorem gives a strict upper bound. It does not settle existence at every multiple of four or determine the maximum for all orders.

## 1. Defect matrices and their supports

Put

$$
B=AA^\top-nI,\qquad C=A^\top A-nI,\qquad
E=\|B\|_F^2=\|C\|_F^2.
$$

We have $BA=AC$. For the theorem's determinant range,

$$
E<16.3 n. \qquad(1)
$$

Indeed the eigenvalues $1+u_i$ of $AA^\top/n$ are positive, $\sum_i u_i=0$ and $\sum_i(u_i-\log(1+u_i))\le8/n+4/n^2$. By integration each summand is at least $u_i^2/(2\max(1,1+u_i))$. Thus for $y=\max |u_i|$,

$$
y^2\le E/n^2\le(16/n+8/n^2)(1+y).
$$

At $n\ge65536$ this gives $y<0.017$, proving (1).

First suppose both defects have all entries divisible by four. We establish a support inequality also applicable to other invertible sign matrices satisfying this divisibility. Suppose $E>0$, write $K,L$ for the sets of nonzero rows of $B,C$, and put $k=|K|$, $l=|L|$. Let $Q_B,Q_C$ be the orthogonal projections onto the respective images. Intertwining and invertibility give $AQ_C=Q_B A$, since $A$ maps the image and kernel of $C$ onto those of $B$. Hence

$$
AQ_C A^\top=nQ_B+B,\qquad n(Q_B)_{ii}\le l.
$$

The inequality follows because $Q_C$ is supported on $L$ and the diagonal of $B$ vanishes. Transposing gives $n(Q_C)_{jj}\le k$. In particular $kl\ge n$ by summing the first bound over $K$. For each $j\in K$ choose a nonzero $B_{ij}$. Cauchy–Schwarz gives

$$
16\le B_{ij}^2=\langle Q_B e_i,B e_j\rangle^2
\le (l/n)\|B e_j\|^2.
$$

Summing and using the transpose yields

$$
E\ge16n\max(k/l,l/k). \qquad(2)
$$

## 2. The arithmetic gap and equality

The matrix $BA=AC$ has entries bounded in absolute value by both the corresponding absolute row sum of $B$ and the absolute column sum of $C$. Each absolute sum over the whole matrix is at most $E/4$ by divisibility. Consequently

$$
nE+\operatorname{tr} B^3=\|BA\|_F^2\le E^2/16.
$$

Using $\log(1+u)\le u-u^2/2+u^3/3$ for $u>-1$ gives

$$
-\log d(A)\ \ge\ \frac{E}{4n^2}-\frac{\operatorname{tr}B^3}{6n^3}
\ \ge\ \frac4n+\frac{E-16n}{n^2}\left(\frac1{12}-\frac{E-16n}{96n}\right).
$$

Since $E$ is a multiple of 32, (1) and (2) force $E=16n$ whenever $E>0$ in this case. Indeed the next possible value adds more than $2/n^2$ to the last expression.

Equality in (2) gives $k=l$. Put $s=n/k$. Every active defect column has squared norm $16s$ and every nonzero entry has magnitude four by the equality conditions above. Thus $s$ is its number of neighbors in the graph of nonzero entries. Two columns with a common neighbor agree up to sign, since both are proportional to the projection of the corresponding coordinate vector. In particular any two vertices at distance two have identical neighborhoods. Each component is a complete bipartite graph with sides of size $s$. Indeed the neighbors of a fixed vertex all have the same neighborhood containing that vertex, disjoint from the original neighbors by absence of loops. These two sets exhaust the component by regularity. The signs on the cross block factor since its columns agree up to sign.

Switching and ordering rows and columns independently, the active blocks of both defects are therefore $4P_0\otimes J_s$ with $P_0$ a matching on $2m=k/s$ vertices and $J_s$ the all-ones matrix. Both active projections have form $I_{2m}\otimes J_s/s$. Equality $n(Q_B)_{ii}=k$ on $K$ forces the restriction of every such row of $A$ to $L$ to lie in the active image of $C$. The transposed assertion holds too. Hence $A_{K,L}=S\otimes J_s$ with $S$ a sign matrix of order $2m$. Restricting $AQ_C A^\top=nQ_B+B$ to $K$ gives

$$
SS^\top=2m I+(4/s)P_0 .
$$

The off-diagonal nonzero entries are even integers, so $s=1$ or 2. For $s=2$ the pairs of rows with inner product two form a matching. In a sign matrix of even order, the pairs whose inner product is two modulo four form either a complete bipartite graph or a union of two cliques, by partitioning rows according to the parity of the number of minus signs. A perfect matching of either type has at most four vertices. This would imply $n=2ms^2\le16$. Therefore $s=1$ and both defects are four times a matching.

After ordering the pairs identically, $BA=AC$ makes every two-by-two block of $A$ of the form

$$
\begin{pmatrix}u&v\\v&u\end{pmatrix}.
$$

Changing to the symmetric and antisymmetric unit vectors of each pair yields the two matrices with entries $u+v$ and $u-v$. On dividing them by two we obtain disjoint weighing matrices with the stated weights. Conversely the weights sum to the order, so disjointness makes the supports complementary. Reversing the construction gives a sign matrix with the required Gram. The matching has equally many eigenvalues $1,-1$, yielding the fourth determinant level.

## 3. The parity split

The parity classes of the rows have sizes $p,n-p$ with $p\le n/2$. Exactly the cross pairs have inner products two modulo four. Thus $E\ge8p(n-p)$ and (1) gives $p\le2$. The analogous minority size $q$ for the columns has the same parity as $p$, by counting all minus signs modulo two. The case $p=q=0$ is finished.

### One exceptional row and column

If $p=q=1$, let $r,c$ be the exceptional indices. Write $a=A_{rc}$, $v_i=A_{ic}$,

$$
u=\sum_{i\ne r} B_{ri}v_i,\qquad e_r=\sum_i B_{ri}^2 .
$$

From $A^\top B A=nC+C^2$ we obtain

$$
2au\ge4(n-1)-(E-2e_r)/4\ge6(n-1)-E/4 .
$$

Indeed the column defect at $c$ has squared norm at least $4(n-1)$, the terms avoiding $r$ in the quadratic form are multiples of four before multiplication by signs, and $e_r\ge4(n-1)$.

Reverse the entry at $(r,c)$ and denote the resulting quantities by primes. Now both defects are divisible by four and

$$
E'=E+8(n-1)-8au\le 2E-16(n-1)<16.7n .
$$

The new matrix is invertible since $\sqrt{E'}<n$. Suppose $E'>0$. Applying (2) to the primed matrix gives $l'\ge\sqrt{16n/16.7}$ by $k'l'\ge n$. All active rows other than $r$ together contribute at least $16n(k'-1)/l'$ to $E'$. Therefore

$$
e'_r\le (16.7-256/16.7)n+16n/l'<1.5n .
$$

Reversing the same entry again gives $E\ge E'+8(n-1)-2e'_r$ because the primed absolute row sum is at most $e'_r/4$. This contradicts (1). Hence $E'=0$, proving the single reversal assertion.

### Two exceptional rows

If either minority has size two, transpose if necessary to put it in the rows. Remove those two rows, leaving $X$ of size $(n-2)\times n$. For $F=XX^\top-nI$ we have

$$
\|F\|_F^2\le E-16(n-2)<0.31n.
$$

The entries of $F$ are multiples of four. Let $P$ project onto the kernel of $X$. The even integer matrix $H=nI-X^\top X$ has diagonal two. It is entrywise within $0.085$ of $nP$. Indeed $X$ has full row rank since $\|F\|_F<n$. Expanding the inverse in the projection formula gives

$$
nP-H=X^\top\big(I-(I+F/n)^{-1}\big)X.
$$

Each entry of the right side is bounded in magnitude by

$$
\sum_{j\ge1}\frac{\sum_{i,k}|(F^j)_{ik}|}{n^j}
\le\sum_{j\ge1}\left(\frac{\|F\|_F^2}{4n}\right)^j
<\frac{0.0775}{1-0.0775}<0.085.
$$

Here the sum of absolute entries is submultiplicative and for $F$ it is at most $\|F\|_F^2/4$. The diagonal of $nP$ is thus at most $2.085$, so by positivity all its entries have magnitude at most $2.085$. The entries of $H$ have magnitude at most two by evenness. Every three-by-three minor of $H$ differs from the corresponding zero minor of $nP$ by at most $18(2.085)^2(0.085)<8$, by expanding products. Divisibility by eight forces all these minors to vanish. As $H$ is already $nI$ on the two-dimensional kernel, $H=nP$ and $F=0$.

The rows of $X$ extend to a Hadamard matrix. Indeed $H$ is the Gram matrix of planar vectors of squared norm two whose inner products belong to $\{0,\pm2\}$. They lie on two orthogonal lines. Rotate the lines to the diagonals of a square, obtaining two sign rows $x,y$ whose addition to $X$ gives orthogonal columns.

Each deleted row $z$ has squared inner products with the rows of $X$ summing to at least $4(n-2)$ and at most $4(n-2)+0.31n/2$. Thus

$$
(z\cdot x)^2+(z\cdot y)^2\ge n^2-4.16n,\qquad
|z\cdot x|+|z\cdot y|\le n.
$$

The latter follows from the equal numbers of agreements and disagreements between $x,y$. Neither absolute value equals $n$, and if both were at most $n-4$ the square sum would be at most $(n-4)^2+16$. Hence one equals $n-2$. The two rows must use different lines, since otherwise their absolute inner product would be at least $n-4$, contradicting (1). Up to signs and order this gives two entry reversals in distinct rows.

## 4. Determinants and counting

The matrix determinant lemma and $H_0^{-1}=H_0^\top/n$ for a Hadamard matrix $H_0$ give the single reversal value $1-2/n$. For reversals at $(i,j),(k,l)$ with $i\ne k$, putting $h_{uv}=(H_0)_{uv}$ gives the ratio

$$
(1-2/n)^2-4h_{ij}h_{il}h_{kj}h_{kl}/n^2 .
$$

The smaller value $1-4/n$ falls below the threshold by $\log(1-z)\le-z-z^2/2$. The larger exceeds $\exp(-4/n)$ by Taylor's formula and requires exactly a nonsingular two-by-two minor. The matching value is below $\exp(-4/n)$ and above the theorem's threshold by $-\log(1-z)\le z+z^2/(2(1-z))$.

Each Hadamard matrix has $n^2$ single reversals. Every pair of rows has $n/2$ agreeing and $n/2$ disagreeing columns, giving $(n/2)^2$ nonsingular minors and two opposite-corner choices per minor. Distinct Hadamard matrices cannot differ in at most four entries here. A changed row difference belongs to the span of at most four original rows, by orthogonality to all unchanged rows. A unit vector in that span has every squared coordinate at most $4/n$ by projection onto normalized rows. It cannot have support at most four. This proves uniqueness of the underlying matrix throughout the first three levels and gives the stated counts.

[Overview and companion proofs](README.md)
