# A Poisson law for robust neighborhood patterns

In the undirected Erdős–Rényi graph $G(n,p)$, call a pair $(S,A)$ with $|S|=k$ and $A\subseteq S$ a pattern. Its witnesses are vertices **outside** $S$ whose neighbors in $S$ are exactly $A$. We ask for *every* pattern on *every* such set to survive adversarial edge changes.

**Theorem.** Fix $0<p<1$ and a positive integer $t$. Put $q=\min(p,1-p)$ and

$$
M=\begin{cases}
2^k\binom nk & p=1/2,\\
\binom nk & p\ne1/2.
\end{cases}
$$

Take any sequence $k\to\infty$, $n/k\to\infty$ satisfying, with natural logarithms and fixed real $x$,

$$
\mu=nq^k=\log M+(t-1)\log\log M+x+o(1).
$$

The number of patterns with fewer than $t$ witnesses converges in law to a Poisson variable of mean $\lambda=e^{-x}/(t-1)!$. Consequently the probability that all patterns remain witnessed after **any** set of at most $t-1$ edge flips tends to $\exp(-\lambda)$.

Indeed, for a fixed pattern each flip can destroy at most one witness. Conversely one can destroy all its witnesses with one flip per witness across the cut of $S$, creating none. This proves the deterministic equivalence behind the consequence.

## Reduction to the rarest patterns

Write $a=q^k$. We have $\log n=k\log(1/q)+O(\log k)$ and $\mu=\Theta(k^2)$. To see this, $\mu\to\infty$ and $\mu=O(k\log n)$ by bounding $M$ above by $(2n)^k$. Taking logs in $n=q^{-k}\mu$ first gives $\log n=O(k)$ and then the claimed estimate. The lower bound $M\ge(n/k)^k$ gives the order of $\mu$.

Exactly $M$ patterns have witness probability $a$ per outside vertex. For $p\ne1/2$ each other pattern has probability at least $ha$, where $h=(1-q)/q>1$. By binomial monotonicity its deficiency probability is at most

$$
O_t((1+\mu)^{t-1}\exp(-h\mu+o(1))),
$$

by summing the first $t$ binomial masses with parameters $n-k,ha$. Multiplication by $2^k M$ still gives $o(1)$ since $\mu\sim\log M=\Theta(k^2)$. It suffices to count deficient rarest patterns, say $Z$.

## Separated tuples

Fix a factorial moment order $r\ge1$. In an ordered tuple of $r$ distinct rarest patterns let $U$ be the union of their supports. Outside $U$, vertices give independent trials because only edges into $U$ are inspected. In one trial two patterns on supports $S,T$ are either incompatible or occur together with probability $a q^{|S\setminus T|}$. This holds because all prescribed bits are equally likely in the fair case, and all prescribed bits are the rare bit otherwise.

Join two tuple positions when $|S\setminus T|<L$, where $L=\lceil C\log k\rceil$ and $C>2/\log(1/q)$. If there are no joins, the probability of a multiple hit in one trial is $O_r(aq^L)=o(1/n)$. Let $b_i$ be the probability of hitting only position $i$ and $u$ the probability of any hit. Uniformly,

$$
b_i=a+o(1/n),\qquad u=ra+o(1/n).
$$

For $s=n-|U|$, a lower bound on joint external deficiency is obtained by requiring exactly $t-1$ exclusive hits for each position and no multiple hits. Its probability is

$$
\frac{(s)_{r(t-1)}}{((t-1)!)^r}
\left(\prod_i b_i^{t-1}\right)(1-u)^{s-r(t-1)}
\sim e^{-r\mu}\frac{\mu^{r(t-1)}}{((t-1)!)^r},
$$

where $(s)_j$ denotes a falling factorial. Here $ka=o(1)$ and $na^2=o(1)$. For an upper bound ignore multiple hits and require at most $t-1$ exclusive hits in each position. The same multinomial expression summed over counts $0\le j_i<t$, with remaining probability $1-\sum_i b_i$, has the same asymptotic. The maximal counts dominate since $s b_i\sim\mu\to\infty$.

Possible witnesses inside $U$ for a pattern whose support excludes them involve only edges internal to $U$. These are independent of the outside trials and the probability of even one such witness is $O_r(ka)=o(1)$. Thus the displayed asymptotic holds for full joint deficiency.

## Tuples with close supports

For a given pattern the number of possible neighbors in the join relation is at most

$$
2^k\sum_{j<L}\binom kj\binom{n-k}j=\exp(O(k\log k)).
$$

Hence tuples with $c$ connected components number at most $M^c\exp(O_r(k\log k))$ by choosing roots and following a spanning forest. In particular the separated tuples number $(1+o(1))M^r$.

Suppose $c<r$. Select two distinct joined positions in one component and one position in each other component. The joined pair has intersection probability at most $aq\le a/2$, since distinct patterns on identical supports are incompatible. Cross-component intersections cost $o(1/n)$ each. The union probability $u$ of all hits therefore satisfies

$$
s u\ge(c+1/2)\mu-o(1)
$$

by the first two inclusion-exclusion terms on the selected positions. Joint deficiency forces at most $r(t-1)$ outside trials to hit the union. Since $u\le ra$, the binomial lower tail is at most

$$
O_{r,t}((1+\mu)^{r(t-1)}e^{-(c+1/2)\mu}).
$$

Even after multiplication by the tuple count this tends to zero, because $\mu/2$ dominates $O_r(k\log k)$ and $\log M\le\mu+O(1)$.

## Limit

Only separated tuples contribute in the limit. Thus

$$
\mathbb E (Z)_r\sim
\left(M e^{-\mu}\frac{\mu^{t-1}}{(t-1)!}\right)^r
\longrightarrow\lambda^r.
$$

For completeness, the first moment gives tightness and the next factorial moment gives uniform integrability at each order, since $(Z)_{r+1}=(Z-r)(Z)_r$. Every subsequential limit $Y$ therefore has these factorial moments. For $z\ge0$ the binomial expansion and monotone convergence give $\mathbb E(1+z)^Y=\exp(\lambda z)$, which identifies the Poisson law. The omitted patterns have vanishing probability of any deficiency, completing the proof.
