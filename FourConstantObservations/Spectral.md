# Two inverse problems for the cubic and square connective constants

For each of the two lattices there is an explicit element of the rational group ring of **one finitely presented group** whose reduced spectrum is a closed disk. Its area divided by $\pi$ is the connective constant. The disk of failure of square-summable inversion has one eighth of that area. Every finite-dimensional unitary representation sends the element to zero. Thus the class of observations matters even when the underlying group and group-ring element stay fixed.

A variation on the matching lattice recovers the square-lattice site threshold from supports of conditional moments. These are spectral characterizations. The disk areas and the support threshold have no independent scalar evaluation here.

## The operator

Let $D$ be the order-eight dihedral group with $r^4=s^2=1$ and $srs=r^{-1}$. Take the lamp group $L=D\times\langle h\rangle$, where $h$ has order two. In its group algebra put
$$
 p=\frac{(1-r^2)(1+s)(1+h)}{8},\qquad e=rp.
$$
The commuting factors divided by two are projections. With the canonical trace (coefficient at the identity), $\tau(p)=1/8$. We have $e^*e=p$, and $ee^*=rpr^{-1}$ is orthogonal to $p$ since $rsr^{-1}=r^2s$. In particular $e^2=0$.

Write $G_0=L^{(\mathbb Z^3)}\rtimes\mathbb Z^3$ for finitely supported lamps with translations, $U_v$ for translation by $v$ and $e_x$ for the lamp at $x$. Use the convention $U_v e_x U_v^{-1}=e_{x+v}$. Let $F$ be free on eight letters $g_1,\ldots,g_8$. For $d=2,3$ choose the list $v_1,\ldots,v_b$ of the positive and negative unit vectors in the first $d$ coordinates, where $b=2d$. Define
$$
 T_d=\sum_{j=1}^b e_0 U_{v_j}\otimes g_j\quad\text{in }\mathbb Q[G_0\times F].
$$
Thus $8T_d$ has integral coefficients. The larger finitely presented ambient group is specified below. Convolution here uses the left regular representation.

Let $c_k$ count $k$-step simple walks from zero, including $c_0=1$. Write $\mu=\mu_d=\lim c_k^{1/k}$. Submultiplicativity gives $c_k\ge\mu^k$.

**Theorem.** Write $T=T_d$. For complex $z$,

* $z-T$ has a bounded operator inverse exactly when $|z|^2>\mu$.
* There exists a square-summable coefficient vector $B$ with $B(z-T)=1$ exactly when $|z|^2>\mu/8$. Here multiplication on the right is convolution by a finite sum and $1$ denotes the unit mass.
* The increasing union of the kernels of $T^n$ is dense. All finite-dimensional unitary images of $T$ vanish.

### Products and traces

For a word of $n$ positive free letters let $x_0=0,x_1,\ldots,x_n$ be the partial sums of its steps. Its coefficient in $T^n$ is
$$
 A_w=e_{x_0}\cdots e_{x_{n-1}}U_{x_n}.
$$
Lamps at distinct sites commute, so this vanishes on every repeated departure site. Otherwise it is a partial isometry with
$$
 A_w^* A_w=\prod_{i=0}^{n-1}p_{x_i-x_n}.
$$
There are $N_n=b c_{n-1}$ surviving words for $n\ge1$, since the final step is unrestricted. Distinct positive words are distinct free group elements, and the trace on distinct lamps factors. Hence
$$
 \|T^n\|_2^2=N_n8^{-n},\qquad \langle T^j,T^k\rangle_2=0\quad(j\ne k).
$$

Let $E_n$ be the join of the surviving initial projections $A_w^* A_w$. They commute. Reading a word from the end in reversed, negated steps identifies the marked sites with the first $n$ arrivals. They must be distinct but may include zero. Taking a prefix in this reversed order shows $E_{n+1}\le E_n$. Also $\tau(E_n)\le N_n8^{-n}\to0$ since $b\le6$. Thus $R_n=1-E_n$ increases strongly to one and $T^nR_n=0$. Indeed convergence follows on each group basis vector from the trace bound and hence on their dense span. This proves the dense-kernel assertion.

### Bounded inversion

For each $n$,
$$
 \|T^n\|\le(n+1)\sqrt{N_n}.
$$
Here is a direct cancellation argument. Split the action on reduced input words by the exact number $k$ of letters canceled on the left. Write the positive word as $uv$ with $|v|=k$. The input is $v^{-1}t$ and the output is $ut$, both reduced at the indicated joins. For fixed $k$, input coordinates can be indexed without duplication by $(v,t)$, and output coordinates by $(u,t)$. At each $t$ the block matrix has at most $N_n$ entries of norm at most one. Its norm is at most $\sqrt{N_n}$ by rowwise Cauchy–Schwarz and summation. Sum over $k$. This is the elementary homogeneous free-group estimate, related to [Haagerup inequalities with operator coefficients](https://arxiv.org/abs/0903.0303).

Consequently the Neumann series converges in operator norm for $|z|>\sqrt\mu$. To prove the converse, choose a unit vector $\xi_M$ in the lamp algebra tensored with the identity free word by normalizing the product of $p_x$ on $\|x\|_\infty\le M$ and $1-p_x$ on the next shell. The product has positive trace. Every surviving word of length at most $M$ acts isometrically on this vector. A longer surviving word cannot mark more distinct arrivals than the volume of the box without hitting the blocked shell. Thus $T^{(2M+1)^3+1}\xi_M=0$. Powers of different lengths on $\xi_M$ are orthogonal by their free words, and $\|T^n\xi_M\|^2=N_n$ for $1\le n\le M$.

If $z\ne0$ and an inverse exists, the terminating geometric expansion on this vector forces
$$
 \|(z-T)^{-1}\|^2\ge\sum_{n=1}^M |z|^{-2n-2}N_n.
$$
For $|z|^2\le\mu$ this diverges with $M$, including at equality. At zero there is a nontrivial kernel by the same construction.

### Square-summable inversion

For $|z|^2>\mu/8$ the same Neumann series converges in the coefficient norm by orthogonality and the trace formula. Conversely, suppose $B(z-T)=1$ and $z\ne0$. On multiplying by the truncated inverse and $R_n$ one obtains
$$
 B R_n=\sum_{k=0}^{n-1} z^{-k-1}T^k R_n.
$$
Right multiplication by a projection contracts the coefficient norm. Distinct summands remain orthogonal since $R_n$ has no free letters. For any fixed cutoff $m<n$ keep the first $m$ terms and let $n\to\infty$, using $\|T^k E_n\|_2\le\|T^k\|\sqrt{\tau(E_n)}$. Hence
$$
 \|B\|_2^2\ge\sum_{k=0}^{m-1}|z|^{-2k-2}\|T^k\|_2^2.
$$
The right side is unbounded with $m$ if $|z|^2\le\mu/8$. At zero multiply by $R_1\ne0$ to get a contradiction.

### What finite representations discard

In a finite-dimensional unitary representation, all $e_x$ have conjugate images. At distinct sites the images commute also with one another's adjoints. A nonzero image is a nonnormal nilpotent. If the common image norm were positive, compactness would give a subsequence at distinct sites converging to a nonzero square-zero operator. Commutation across sites would make that limit normal, a contradiction. Thus all these images vanish.

For the promised ambient group, let $H$ be Houghton's group on three rays $Y=\mathbb N_0\times\{1,2,3\}$, consisting of permutations eventually translating each ray. It is finitely presented, highly transitive, and has finitely generated point stabilizers. By [de Cornulier, Theorem 1.1 and Example 3.6](https://arxiv.org/pdf/math/0509090), the group
$$
 \Gamma=(L^{(Y^3)}\rtimes H^3)\times F
$$
is finitely presented. Indeed the action on triples is transitive with finitely generated stabilizers and only eight orbits on pairs of triples, determined by coordinate equalities. A bilateral shift along the first two rays, fixing the third, in each coordinate gives a free $\mathbb Z^3$ orbit of a triple of first-ray points. Lamps on this orbit and those shifts embed $G_0$. Left convolution by subgroup elements on the ambient group splits over right cosets into copies of subgroup convolution. For the right inverse equation one may project any solution onto the subgroup or extend a subgroup solution by zero. Thus both tests are unchanged.

## A connection to the site threshold

Replace the step list by the eight neighbors of zero in the square matching graph (both diagonals included), and call the resulting element $S$. Extract the coefficient of the identity free word in $(S^n)^*S^n$ and take its support projection. By the product computation this is exactly the join $E_n$ for that graph. It belongs to the commuting algebra of finitely many $p_x$.

For $0\le q\le1/2$ evaluate these finite lamp expressions in the independent product of a local tracial state with value $q$ on $p$. Such a state is the mixture with weight $2q$ on normalized matrix trace in the plane representation ($r$ a quarter turn, $s$ a reflection, $h=1$) and remaining weight on the trivial representation. Thus $E_n$ has probability equal to that of a path from zero with $n$ distinct occupied arrivals. Its initial site is unrestricted. The decreasing limit is the probability that some neighbor lies in an infinite occupied component. Indeed arbitrarily long such paths yield an infinite one by finite branching, and an infinite component from a neighbor supplies the required arrivals. Positivity is equivalent by translation invariance and the finite union bound to positive percolation probability.

Writing $a_n(q)$ for these finite evaluations, the nearest-neighbor square site threshold satisfies
$$
 p_c=1-\sup\{q\in[0,1/2]\colon \inf_{n\ge1}a_n(q)=0\}.
$$
This uses the [matching threshold relation](https://arxiv.org/pdf/1309.2273) and domination of the square graph by its matching graph, so the matching threshold is at most $1/2$. No assumption about percolation at criticality is needed. For earlier relations between lamp operators and percolation see [Lehner, Neuhauser and Woess](https://arxiv.org/abs/0712.3135).

The three observations retain different information. Bounded inversion sees rare fully enabled boxes. Square-summable inversion discounts each enabled lamp by its trace. Taking the support before averaging records existence of a path without multiplicity. None of the three evaluations alone computes the spectral area in familiar constants.
