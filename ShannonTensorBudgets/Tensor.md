# An effective obstruction to short codes and small tensor budgets

[ProofAtlas 275](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json) asks about approximating the Shannon capacity of a finite graph. A natural strategy is to prove a sufficient uniform budget for codes, measured by block length or tensor cut costs. We give an explicit lower bound on both budgets. This concerns the **size of near-optimal codes**. An algorithm approximating capacity need not exhibit such a code.

Throughout, $\log$ is binary. For a graph on $q$ vertices put $a_j=\alpha(G^{\boxtimes j})$ and $c=\sup_j(\log a_j)/j$. A code is an independent set in such a power. Each pair of different words must have distinct nonadjacent symbols somewhere.

**Theorem.** For every sufficiently large integer $q$ one can construct a graph of order $q$ and integers $k,m$ with

$$
 k=(\log\log q)^{2/3-o(1)},\qquad m=O(k\log k)
$$

such that

$$
 \max_{1\le j\le k}\frac{\log a_j}{j}=o(\log q),\qquad
 \frac{\log a_m}{m}\ge (1/2-o(1))\log q .
$$

For every code of any length $n$ achieving reward at least $n(c-1)$ in either model of Section 4, the total charge $D_{\rm tree}$ on **each** rooted binary tree satisfies

$$
 \frac{D_{\rm tree}}n\ge (1/3-o(1))(\log q)(\log\log\log q).
$$

This builds on [Alon and Lubetzky](https://arxiv.org/abs/cs/0608021), the polynomial evaluation construction in *A square-root gap after any fixed prefix of the independence series*, and the two tree models of *Shannon capacity with an average budget on tensor cuts*. The earlier fixed-prefix argument used a finite-place Subspace Theorem with no explicit onset. Our change is to choose primes afresh, encode possible failures as systems of linear equations, and count low-rank systems by their row spaces. Counting only the original coefficient vectors would give a smaller prefix exponent.

## 1. Parameters and primes

Take an integer $h\ge 5$. Write

$$
 k=2^h,\quad m=hk+1,\quad d=(m-k+1)/2,\quad D=2d-1=m-k,\quad
 Q=2^{hm},\quad b=2^{(h+1)m}.
$$

Let $E=\lceil 32hm^2/\sqrt{k}\rceil$. Use any even integer $L$ satisfying

$$
 E\le\log L\le64E,\qquad 256E\le 2^{hm}.
$$

The last inequality is automatic for large $h$. Our primes are in $[L/(4\log L),L]$. Their number $N$ is at least $L/(4\log L)\ge\sqrt L$. Indeed the central binomial coefficient is at least $2^L/(L+1)$ and each prime contributes at most $L$ by the factorial valuation formula, in which each power of that prime contributes at most one to the exponent. Thus at least $L/(2\log L)$ primes are at most $L$ before dropping the small ones.

Number the positions from $0$ to $m-1$. We claim there is one prime $p_S$ in this range for each $k$-subset $S$ of the positions such that the following pattern is impossible. Repetition of primes is allowed.

* A nonzero polynomial $f$ over the rationals of degree below $D$ takes integer values in $[0,Lb^2]$ on the positions.
* At every position $i$, some $S(i)$ containing $i$ has $p_{S(i)}\mid f(i)$.

Choose the primes independently and uniformly. Let $H$ be the $k\times m$ matrix of consecutive differences of order $D$. Row $u$ has entries $(-1)^{D-j}\binom Dj$ at $u+j$ for $0\le j\le D$, zero elsewhere. Its kernel consists exactly of evaluation vectors of polynomials of degree below $D$, by finite differences and the $k$ distinct pivots. Any $k$ columns are independent, since a kernel vector supported on $k$ positions would vanish at $D$ others.

## 2. Two counts of the same failure event

For a forbidden pattern set $z_i=f(i)/p_{S(i)}$. These are integers with

$$
 0\le z_i\le4(\log L)b^2\le2^{4hm}.
$$

Form the $m$-row matrix $Z$ whose row $i$ places $z_i$ in column $S(i)$, all other entries zero. Discard zero columns. If $g$ columns remain, with corresponding prime vector $p$, we require

$$
 HZp=0.
$$

The columns of $Z$ have disjoint nonempty supports of size at most $k$. Put $\rho=\operatorname{rank}_{\mathbb Q}(HZ)$. It is positive since any collection of columns supported jointly on at most $k$ positions remains independent under $H$. If $\rho<g$, the $\rho+1$ smallest supports therefore have total size greater than $k$, giving $g<(\rho+1)m/k$ by averaging. In all cases this implies

$$
 g\le 2(m/k)\rho. \tag{1}
$$

For a fixed matrix of rank $\rho$ on named columns the probability of the required equations is at most $N^{-\rho}\le2^{-E\rho/2}$ by solving for pivot variables given all other variables.

**High rank.** For $\rho>\sqrt{k}$ count all assignments and all quotient vectors. At most $2^{m^2+5hm^2}$ choices exist, since each position chooses among at most $2^m$ names. Their total probability is at most $2^{m^2+5hm^2-E\sqrt{k}/2}$.

**Low rank.** For $1\le\rho\le\sqrt{k}$ encode an event by the $g$ ordered column names and any $\rho$ independent rows of $HZ$. As the other rows are linear combinations this loses no equations. Every entry has absolute value at most $2^{D+4hm}$ by the row norm of $H$, so $6hm$ bits suffice even with signs. For fixed $g,\rho$ the number of descriptions is at most

$$
 2^{mg+6hmg\rho}\le
 2^{14hm^2\rho/\sqrt{k}}
$$

by (1). Multiplying by the probability and summing gives at most $m^2 2^{-2hm^2/\sqrt{k}}$.

The sum of the two bounds is below one. This proves existence by an effective argument. For construction one may enumerate prime lists and test all assignments and quotient vectors by integer arithmetic, imposing $HZp\ne0$ whenever $z\ne0$. The probability proof excludes all failures in this enlarged test.

## 3. The graph

Take a disjoint union of $m$ components indexed by positions, each on the strings $\{0,\ldots,b-1\}^L$. In component $i$ join different $x,y$ if some $S\ni i$ has $p_S$ dividing $\sum_\ell(x_\ell-y_\ell)^2$.

For any $j\le k$ fix a component sequence of length $j$. Some $S$ covers all those positions. In the common prime field of order $p_S$ each component has a fitting matrix

$$
 F(x,y)=1-\left(\sum_\ell(x_\ell-y_\ell)^2\right)^{p_S-1}.
$$

It equals one on the diagonal and vanishes on distinct nonadjacent pairs. Its rank is at most $\binom{L+2p_S-2}{L}\le 2^{3L}$ by counting monomials in $x$. The tensor product restricted to the code in this component sequence is an identity matrix. Summing over sequences gives

$$
 (\log a_j)/j\le\log m+3L .
$$

Send $L$ polynomials $P_\ell(X)=\sum_{u=0}^{d-1}a_{\ell u}\binom{X}{u}$ with independently chosen coefficients in $\{0,\ldots,Q-1\}$. At position $i$ send their evaluations in component $i$. They are nonnegative integers below $b$ since $\sum_u\binom iu\le2^m$. For two different messages the polynomial

$$
 f=\sum_{\ell=1}^L(P_\ell-P'_\ell)^2
$$

is nonzero by positivity over the reals, has degree below $D$, and obeys the value bound. Failure to distinguish the messages would give the forbidden pattern. This yields $(\log a_m)/m\ge Ld(\log Q)/m$.

For each sufficiently large target order $q$ choose the largest $h$ for which $m b^{2^E}\le q$. Take the largest even $L$ with $m b^L\le q$. Then $E\le\log L\le64E$ eventually, since the next value of $E$ divided by the current one tends to $2^{3/2}$, and the ratio of successive values of $\log b$ is bounded. Add universal vertices to reach order $q$. This preserves all independence numbers of strong powers, since replacing the added symbols by one old letter retains every distinguishing coordinate.

Now $\log q\sim L(h+1)m$, $\log\log q=\Theta(h^3 2^{3h/2})$, and $d/m\to1/2$. These prove the prefix and witness bounds, including $\log\log\log q=(3/2+o(1))h$.

The adjacency matrix can even be output deterministically in $q^{2+o(1)}$ bit operations. For the search, take a rational lower prime cutoff $L/(4\lceil\log L\rceil)$. The prime count and the bound on $z_i$ above remain valid with $\lceil\log L\rceil$ in place of $\log L$. There are at most $L^{2^m}$ prime lists and $2^{(1+5h)m^2}$ enlarged assignments per list. Each test and each individual adjacency decision takes polynomial time in $L,2^m$ by elementary integer operations. Trial division also suffices. Since $\log L\ge E$ and $E/m\to\infty$, the binary logarithm of the whole search time is $o(\log q)$. The parameter search can cap all growing integers at $q+1$ when checking the order threshold, and $E$ itself is determined by squaring integers.

## 4. Consequences for the tensor budgets

In the rank model place arbitrary nonzero weights on a code over a field and zero elsewhere. The reward is the log of the support size. Each edge of a rooted full binary tree on the coordinates costs the log of the flattening rank across its cut. In the entropy model take a complex unit vector on the code. The reward is the Shannon entropy of the squared amplitudes, and each edge costs the entropy of the squared singular values across its cut.

For completeness, deleting one edge allows two codes with combined reward at least the original reward minus that edge charge, in expectation in the entropy model. In the rank model fix a maximum-support column and a maximum-support row as the two slices. If those support sizes are $u,v$ and the flattening rank is $r$, the entire support has size at most $ruv$ since $r$ columns cover all occupied rows. Restriction does not increase retained ranks.

For entropy, measure the opposite side of each cut to get a conditional vector on the retained side. With $X,Y$ the two measured strings, expected reward loss is $I(X;Y)$, bounded above by the cut entropy by the [Holevo bound](https://cs.uwaterloo.ca/~watrous/TQI/TQI.double.5.pdf) applied to the pure conditional states. For each retained edge, the measurement is on one side. On the other side the reduced density matrices average to the old one, so concavity gives no increase of expected edge cost. This argument iterates by conditional expectation, keeping empty cuts at zero.

Classify the edges by the depth of their child modulo $h$. Deleting a cheapest class costs at most $D_{\rm tree}/h$ and leaves pieces containing at most $2^h=k$ original leaves each. Thus

$$
 R/n\le \log m+3L + D_{\rm tree}/(nh).
$$

The witness in Section 3 and $R/n\ge c-1$ give the claimed lower bound. Conversely the displayed long code on a balanced tree incurs at most $\lceil\log m\rceil\log q$ per letter by summing subtree sizes level by level. This last estimate concerns the exhibited rate, with no claim that this code lies within one bit of capacity.

## 5. What the checks test

The [finite checks](Checks.md) use small instances of the difference matrix and enumerate the exceptional quotient patterns directly. They compare rational ranks with the arithmetic tensor module's exact elimination and test the independent code condition on small polynomial messages. They neither instantiate the very large asymptotic threshold nor establish computability of unrestricted capacity.
