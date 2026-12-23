# Repairing undominated sets in tournaments

Let $f(k)$ be the minimum order, at least $k$, of a tournament in which every $k$-set has a common dominator, a vertex sending an arc to each member. This is [Erdős problem 902](https://www.erdosproblems.com/902). Write $a=\log 2$ and use natural logarithms.

**Theorem.** As $k\to\infty$,
$$
f(k)\le 2^k\left(ak^2+k\log k+(1+\log a-2a)k+O(\log k)\right).
$$

The direct random tournament bound uses $\binom Nk(1-2^{-k})^{N-k}<1$, giving coefficient $1+\log a$ at the linear term in parentheses. We allow many failures and assign them to extra vertices. The main issue is to protect sets that include those vertices. The order-of-magnitude question remains open.

## The construction

Set $p=2^{-k}$ and take
$$
N=\left\lceil p^{-1}\big(ak^2+k\log k+(1+\log a-2a)k+500\log k\big)\right\rceil,
\qquad \lambda=Np,\qquad m=2^k .
$$
Stirling's formula gives
$$
\log\binom Nk=ak^2+k\log k+(1+\log a)k+O(\log k),
\qquad
\binom Nk e^{-\lambda}\le 2^{2k}k^{-400}. \tag{1}
$$
Indeed $\log N=ak+2\log k+\log a+(\log k+1+\log a-2a)/(ak)+O((\log k)^2/k^2)$, giving the slack in (1).

Take a uniformly random tournament on $N$ old vertices. Call an old $k$-set bad if it has no old common dominator. Independently assign every old $k$-set a uniform label from $[m]$, independently across sets. Add one new vertex per label. It sends arcs to the union of the bad sets with its label and receives arcs from all other old vertices. Orient arcs among new vertices arbitrarily.

Every all-old $k$-set is now covered. For a set $T$ of old vertices write $R(T)$ for its old common dominators. For labels $I$ write $U(I)$ for the union of bad sets with labels in $I$. It suffices to have $R(T)\not\subseteq U(I)$ for the two test sizes
$$
(|T|,|I|)=(k-1,1),\qquad(k-2,k).
$$
Indeed for a set involving at least two new vertices, enlarge both its old part and its label set to the second test sizes. Any surviving old dominator beats all the selected new vertices.

## Separation and conditional probabilities

Put $h=\lceil12\log_2 k\rceil$. With probability tending to one, distinct bad sets $B,C$ satisfy $|B\setminus C|>3h$. For any fixed distinct pair, an outside vertex beats all of at least one with probability at least $3p/2$. Thus the expected number of violating pairs is at most
$$
\binom Nk(3h+1)(kN)^{3h}\exp(-3p(N-2k)/2)=o(1).
$$
Write $E$ for this separation event.

Fix a test $T,I$ and condition on the exact set $R=R(T)$. A bad set $B$ with $|T\setminus B|<h$ contributes at most $h+2$ elements to $R$, since $T$ is disjoint from $R$. On $E$ at most one such set exists, as two would share all but at most $2h+2$ of their vertices.

For any fixed collection of $l\le k^3$ pairwise separated $k$-sets $B_i$ with $|T\setminus B_i|\ge h$, the conditional probability that all are bad is at most
$$
\exp(-l\lambda+o(1)), \tag{2}
$$
uniformly in $R$. For each vertex $v$ outside $T\cup\bigcup B_i$, only the bits from $v$ to $T$ are conditioned, either to be all wins or to exclude all wins. In the latter case the probability of beating $B_i$ is
$$
p(1-2^{-|T\setminus B_i|})/(1-2^{-|T|}).
$$
Each pair intersection has probability at most $2p\,2^{-3h}$ by separation. In the all-wins case the **union** probability is at least its unconditioned value by monotonicity. Thus in either case the probability of beating at least one set is at least
$$
lp(1-2^{-h})-l^2p\,2^{-3h}.
$$
These tests at distinct outside vertices are conditionally independent since all the tested arcs run from outside to inside the fixed union with $T$. There are at least $N-k-k^4$ outside vertices. The errors in the exponent are $o(1)$ since $l\le k^3$, $\lambda=O(k^2)$ and $2^{-h}\le k^{-12}$. This proves (2) without conditioning on $E$.

## Counting covers

Take $r=\min(|R|,k^3)$ and fix $r$ elements of $R$ by a deterministic rule. Put $s=\max(0,r-h-2)$. On $E$, failure of the test requires some $s$ of these elements to be covered by separated bad sets satisfying the gap condition in (2), with labels in $I$. There are at most $(k^3+1)^{h+2}$ choices of the $s$ elements, by listing omissions.

For $s>0$ assign each of those elements to one covering set and discard unused sets. If $l$ sets remain, then $s/k\le l\le s$. There are at most $l^s$ assignments to ordered sets. For each assignment the number of possible lists of sets is at most
$$
\binom Nk^l (k/N)^s,
$$
where the binomial coefficient is raised to power $l$. Indeed the fraction of $k$-sets containing $j$ prescribed elements is at most $(k/N)^j$. Count only separated lists satisfying the gap condition when applying (2). The label probability is at most $(k/m)^l$. By (1) and (2) the resulting bound per $l$, before the choice of omissions, is at most
$$
2(lk/N)^s(2^k k^{-399})^l.
$$
Here one must retain the saving from prescribing **each** element. Since $2^k k^{-399}$ grows, this bound is largest when $l=s$.

Using $lk\le k^4$ and $N\ge 2^k$, summing over $l$ and absorbing the omissions gives
$$
\Pr(E\ \text{and test fails}\mid R)
\le \exp(O((\log k)^2)) k^{-390r}.
$$
This also holds for $s=0$ by increasing the absolute constant. Now $|R|$ is binomial with parameters $N-|T|$ and $2^{-|T|}$. Averaging, with the truncation accounted for, gives at most
$$
\exp(O((\log k)^2))
\left[\exp(-(1-k^{-390})(N-|T|)2^{-|T|})+k^{-390k^3}\right].
$$
For the first test size this is $\exp(-2\lambda+O((\log k)^2))$ and there are at most $N^{k-1}m$ tests. For the second it is $\exp(-4\lambda+O((\log k)^2))$ and there are at most $N^{k-2}m^k$ tests. Both sums tend to zero since $\log N=ak+O(\log k)$ and $\lambda\sim ak^2$. As $\Pr(E)\to1$, a successful tournament on $N+m$ vertices exists. This proves the theorem.
