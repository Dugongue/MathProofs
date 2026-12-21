# A bounded collision estimate across every scale depth of the doubly exponential pattern

Consider the shifts $a_i=2^{-2^i}$, $i\ge0$. A spatial dyadic mark at depth $d$ enters the scale tree at depth $d-2^i$ on row $i$. Although individual marks may recur on arbitrarily many rows, the **collision terms across distinct rows at equal scale depth** obey a bound independent of the number of rows, even under nested conditional averaging. This is a quadratic estimate, not a solution of the covering problem. The motivation is the cyclic model and the use of common spatial marks in the [Left to Solve discussion of Problem 120](https://lefttosolve.com/api/desk/board?problem=Erdos120.erdos_120&since=0).

## A general conditional estimate

Let $D$ be a finite set of nonnegative integer labels. On a probability space let $W_d\ge0$ for $d\in D$ with $W=\sum_d W_d\in L^2$. Given an increasing sequence of sigma algebras $\mathcal F_i$, put $w_i(d)=\mathbb E(W_d\mid\mathcal F_i)$ and extend by zero outside $D$. Then
$$
 \sum_{i<h}\sum_{j\in\mathbb Z}
 \mathbb E\big[w_i(j+2^i) w_h(j+2^h)\big]
 \ \le\ 8\,\mathbb E W^2 .
 \tag{1}
$$
The estimate extends by monotone convergence to countably many labels with square-integrable sum.

**Proof.** By the tower property replace the second factor by $w_i(j+2^h)$ inside the expectation. Use the following binary coding of a nonnegative integer $d$ with digits $d_l$ from least significant upwards. Use coordinates
$$
 G_0(d)=d_0,\qquad G_l(d)= d_{l-1}\mathbin{\mathrm{xor}}d_l\quad (l\ge1).
$$
Select sufficiently many coordinates for all numbers through $\max D$, padded by zeros. This is the reflected binary Gray code augmented by the first binary digit. Adding $2^k$ changes at most two code coordinates, the first being exactly $k$. Indeed the changed ordinary bits are one consecutive run beginning at $k$, so only its two boundaries contribute. The same holds for subtraction when the result is nonnegative.

For a pair $d=j+2^i,\ e=j+2^h$ in $D$ with $i<h$, perform the change from $d$ by first adding $2^h$ and then subtracting $2^i$. Pad the code also for these intermediate values, at most $3\max D+2$. The difference of the two codes has at most four coordinates and its first is $i$.

Choose a random subset of code coordinates by independent fair coins, independently of the original probability space. For fixed choices let $\mathcal P_i$ be the partition of $D$ recording just the chosen coordinates numbered at least $i$. For any partition $\mathcal P$ define the energy
$$
 B_i(\mathcal P)=\mathbb E\sum_{C\in\mathcal P}
 \left(\sum_{d\in C} w_i(d)\right)^2.
$$
This increases under coarsening of the partition by positivity and under increasing $i$ with the partition fixed by conditional Jensen. Consequently
$$
 \sum_i\big[B_i(\mathcal P_{i+1})-B_i(\mathcal P_i)\big]\le\mathbb E W^2.
$$
The increment counts ordered pairs that first enter the same cell upon dropping coordinate $i$, with weights $\mathbb E[w_i(d)w_i(e)]$.

Each pair above contributes both orders to this increment whenever coordinate $i$ is chosen and the other differing coordinates are not. This event has probability at least $1/16$. For fixed $i$, the pairs indexed by $(h,j)$ are distinct, since $d$ determines $j$ and the difference then determines $h$. Averaging over the coordinate choices gives (1). $\square$

## Small local density

On the unit circle with normalized measure, suppose the $W_d$ are indicators of disjoint measurable sets, of total length $p$. Write $k_i=2^i$, and let $w_i(d)$ now be the averages in the dyadic intervals of spatial depth $k_i$ containing the observation point. Given $p\le\delta\le1$, there exists a set $X$ of measure at least $1-p/\delta$ such that
$$
 \sum_{i<h}\sum_j \int_X w_i(j+k_i) w_h(j+k_h)
 \le 16\delta p .
 \tag{2}
$$
Indeed stop the full dyadic martingale of the vector of averages at the first depth where its sum exceeds $\delta$. By the two-child property the stopped total is at most $2\delta$. The probability of stopping is at most $p/\delta$ by the disjoint stopping intervals. The stopped martingale has nonnegative terminal entries with total of mean $p$, and on the complement $X$ of stopping all of its finite-depth coordinates agree with the original ones. Apply (1) to the stopped terminal entries, bounding their squared total by $2\delta$ times the total. This proves (2).

## Actual intersections along the affine rows

Write $B_d$ for the disjoint sets, $y_i=x+2^{-k_i}t\bmod1$, and use ordinary area in $x\in[0,1)$, $t\in[1,2]$. There exists a **single** set $X$ of length at least $1-3p/\delta$ such that for every integer lag $l$,
$$
 \sum_{i<h}\sum_{j\in\mathbb Z}
 |\{(x,t):x\in X,\ y_i\in B_{j+k_i},\
                   y_h\in B_{j+k_h+l}\}|
 \le 3072\delta p .
 \tag{3}
$$
Sets with labels outside the given list are empty. Thus any nonnegative summable weighting of the lags costs only the right side times its sum.

Use the three nested dyadic grids translated by $0,1/3,2/3$ on the circle, with depth zero the entire circle. Keep the common nonstopping set at threshold $\delta$ for the total indicator on all three grids. For each grid let $v_i(d)$ be the conditional averages of the stopped terminal entries at depth $s_i=\max(0,k_i-3)$. For lag $l$ apply (1) to the stopped terminal entries with labels $d$ and $d+l$ added together at label $d$, for $d\ge0$. Their total is bounded by twice the original stopped total. Hence on each grid
$$
 \sum_{i<h}\sum_j\int v_i(j+k_i)v_i(j+k_h+l)\le 64\delta p .
$$
Here the equal-conditioning version of (1) follows by the tower property. This use of nonnegative labels is valid because $j+k_i\ge0$ whenever the first term contributes, whence $j+k_h>0$.

For each $x$ and $i$ one grid has a cell $I$ at depth $s_i$ containing the whole arc from $x$ to $x+2a_i$. At positive depth this follows from spacing of the three boundary sets by $|I|/3>2a_i$. At zero depth take the whole circle. On every such cell meeting $X$ the stopped averages at depth $s_i$ are exactly the ordinary averages. For fixed $i<h$, the change of variables $(x,t)\mapsto(y_i,y_h)$ has Jacobian $a_i-a_h\ge a_i/2$ and is injective apart from endpoints, since the difference determines $t$ modulo a period greater than one and then $x$ is known. Consequently for $d=j+k_i$, $e=j+k_h+l$, the contribution from this cell is bounded by
$$
 \frac{2}{a_i}|B_d\cap I|\,|B_e\cap I|
 \le 16 \int_I v_i(d)v_i(e),
$$
using $|I|\le 8a_i$. Summing over cells, the three grids and pairs proves (3).


## Two extensions of the labels

The conditional bound (1) needs no exact powers of two. Here are two classes of increasing positive integer sequences $k_i$ replacing $2^i$ throughout.

**Even mixed radices.** Suppose $k_{i+1}/k_i$ is an even integer for each $i$. Use the mixed-radix digits of $\lfloor d/k_0\rfloor$ and take their parities in place of $d_i$ in the code. Adding $k_i$ toggles the parities in a consecutive run starting at $i$, since the largest allowed digit of every radix is odd and changes to zero on carrying. Subtraction has the same property in reverse. All estimates hold unchanged.

**Gaps without divisibility.** Suppose $k_{i+1}\ge1000(i+2)^2 k_i$. There are real frequencies $\xi_j$ satisfying
$$
 0.45\le k_j\xi_j\le0.55,\qquad
 \|k_h\xi_j\|\le 1/(100(h+1)^2)\quad(h>j).
$$
Indeed start with the displayed interval for $\xi_j$, then at step $h$ take a subinterval of radius $1/(100(h+1)^2 k_h)$ centred at a multiple of $1/k_h$. The preceding interval has length at least $2/k_h$ by the growth bound, so the choice is possible. Use nested compactness.

Take independent uniform phases $\theta_j$ on the circle and a random bit at coordinate $j$ of label $d$ given by
$$
 {\bf 1}_{[0,1/2)}(\xi_j d+\theta_j\bmod 1).
$$
Independently retain each coordinate with probability $1/2$ as before. For a pair $e-d=k_h-k_i$, the bit at $i$ separates the pair with probability at least $0.8$. For $j>i$ other than $h$, the sum of the separation probabilities is at most
$$
 2\sum_{i<j<h}\left(\frac{1}{100(h+1)^2}+\frac{k_i}{k_j}\right)
 +2\sum_{j>h}\frac{k_h}{k_j}<0.1 .
$$
This uses the fact that the mismatch probability at a coordinate is twice the distance of the phase difference to an integer. Require that $i$ separate and be retained, that $h$ be omitted, and that none of the other later coordinates separate. By independence between coordinates this has probability exceeding $1/16$. Hence the same energy argument proves (1). For finite label sets it suffices to use finitely many coordinates including every possible $h$.

In both extensions one can apply (2) and (3) with $a_i=2^{-k_i}$. In particular the bound allows arbitrarily rapid growth of the spatial depths. The actual-intersection estimate controls Lebesgue area. It does not give the same bound after conditioning on having avoided all earlier marks.
