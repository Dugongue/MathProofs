# Evasiveness of vertex connectivity, uniformly in the connectivity threshold

**Theorem.** For every $n\ge2$ and every $1\le k<n$, deciding $k$-vertex-connectivity of a simple labelled graph requires all $\binom n2$ adjacency queries in the worst case. More generally, for $k\ge 2$ this holds for any monotone increasing graph property $\mathcal P$ such that

$$
 \text{$k$-vertex-connected}\quad\Longrightarrow\quad
 \mathcal P\quad\Longrightarrow\quad
 \text{2-vertex-connected and minimum degree at least $k$}.
$$

The only requirement on the family is the displayed implication at the given $n,k$. Also for **every** $n$ and $1\le k<n$, both $k$-edge-connectivity and minimum degree at least $k$ are evasive. For $k\ge2$ this holds also for any monotone increasing property between them.

Use the [fixed-point test](CombHamilton.md) with no query prefix. For each group we use, a normal prime-power subgroup has cyclic quotient. A nonzero sum of $(-1)^{\#\text{ edge orbits selected}}$ over invariant graphs having the property suffices. For $k=1$ connectivity itself has nonzero alternating sum even with the trivial group. Indeed the exponential generating function of the signed count of all graphs, using edge weight $-1$, is $1+x$. Taking the logarithm gives the connected signed counts $(-1)^{n-1}(n-1)!$. For the vertex assertion at $k=2$ we use the nonzero reduced Euler characteristic of the complex of graphs which are not 2-connected, by [Babson, Björner, Linusson, Shareshian and Welker](https://arxiv.org/abs/math/9705219).

## Edge connectivity and minimum degree

Take $n\ge2$. For minimum degree at least one the signed count is $(-1)^n(1-n)$ by inclusion-exclusion on isolated vertices. Now take $k\ge2$.

If $n$ is even or $k$ is even, fix one vertex and let cyclic translations act on the other $n-1$. The cross orbit must be present. This produces a cone over a regular graph of degree $d$. Such a cone has edge connectivity $d+1$. Indeed a cut separating $x\ge1$ base vertices from the apex has size at least $x$ and at least $x(d+2-x)$, giving the bound for $x\ge d+1$ and $x\le d+1$ respectively. Hence any intermediate property is equivalent to $d\ge k-1$. For odd base order, $d=2j$ for $j$ selected orbits among $(n-2)/2$, so the signed sum is nonzero by the alternating partial binomial identity. For even base order $d=2j+\epsilon$, where the additional orbit is the antipodal matching. Since $k$ is then even, the two choices of $\epsilon$ cancel except for $2j=k-2$, again giving nonzero sum.

For odd $n,k$ with $k\ge3$, take the first queried edge present and rotate the other $n-2$ vertices cyclically, also swapping the two endpoints independently. This is a cyclic action. Both the complete graph and a graph with an isolated vertex are possible on this branch. All cross edges must be present. The graph consists of two universal vertices and a regular base of degree $d$. Its edge connectivity is $d+2$. For cuts with the universal vertices on the same side use the preceding bound with $2x$ and $x(d+3-x)$ in place of $x$ and $x(d+2-x)$. For opposite sides at least $n-1$ edges cross. Thus the criterion is $2j=d\ge k-2$ on a base of odd order. Again the partial binomial sum does not vanish.


## Small cuts in connected circulants

In any connected circulant let $S$ consist of zero and its selected nonzero differences. If removing fewer than $r$ vertices disconnects it, let $A$ be one remaining component. Then $A+S$ misses another component and $|A+S|-|A|<r$. By [Kneser's theorem](https://arxiv.org/abs/1303.3539), for the stabilizer $H$ of $A+S$,
$$
                 |S+H|-|H|\le |A+S|-|A|<r .
$$
Thus if degree is at least $r$, the order $h$ of $H$ exceeds one. The set $S$ meets a nontrivial coset since it generates, and omits at least one coset since $S+H$ cannot be the whole group.

For $k=3$ act cyclically on all $n$ vertices. A connected circulant of degree at least three is 3-connected for $n>4$. Otherwise the displayed inequality forces $h=2$ with only one nonzero coset, which must generate the quotient and equal its negative. This would give quotient order two. The signed sum over connected circulants is $\mu(n)$, the ordinary arithmetic Möbius function, by the subgroup calculation in [the Hamiltonian proof](CombHamilton.md). Those of degree below three are precisely cycles specified by a single generating pair. The desired sum is therefore $\mu(n)+\varphi(n)/2$, nonzero for $n\ge5$ (at $n=6$ the sum is two and otherwise $\varphi(n)\ge4$). The $n=4$ case of 3-connectivity is simply completeness.

## Vertex connectivity on an odd cyclic base

For $k\ge4$ put $N$ equal to the largest odd integer at most $n$ and $k'=k-(n-N)$. Use cyclic translations on $N$ vertices with a fixed apex if $n>N$. In that case the apex must be joined to all vertices. The base graph must be connected since the graph with apex is 2-connected. In both cases the test on the base is sandwiched between $k'$-vertex-connectivity as a sufficient condition and connectedness with minimum degree at least $k'$ as necessary conditions.

Write $M=(N-1)/2$ and $l=\lfloor(k'-1)/2\rfloor$. Of the $M$ possible difference pairs, at most $l$ may be selected for the degree condition to fail. We claim the signed sum over **connected** choices satisfying that degree condition has magnitude at least
$$
                 0.76 \binom{M-1}l
$$
when $l\ge2$. Indeed the full connected sum is $\mu(N)$. To count connected choices of at most $l$ pairs use subgroup inversion as before. For each subgroup of index $d$ with $M_d=(N/d-1)/2>0$, the signed sum of all choices inside the subgroup having at most $l$ pairs is $(-1)^l\binom{M_d-1}l$. For the trivial subgroup the sum is one and cancels the full connected term after inversion. The index-one contribution dominates since the relative sum of the absolute contributions of the other nontrivial subgroups is at most
$$
        \sum_{d\ge3,\ d\text{ odd}} d^{-l}\le\pi^2/8-1<0.24.
$$
Here $(M_d-1)/(M-1)\le1/d$. If $l=1$ the sum is $\mu(N)+\varphi(N)/2$ directly, and no exceptional cuts are possible by the bound below.

## An absolute exception bound by coset counting

Consider a connected choice meeting the degree condition but failing $k'$-connectivity. Use the subgroup $H$ from the small-cut argument. Write its order as $h=2u+1\ge3$ and its index as $2Q+1$, so $M=hQ+u$. The nonzero cosets met by $S$ occur in opposite pairs. At least one pair is met and at least one pair is missed. By the cut bound the number met is at most $y=\lfloor l/h\rfloor$ since twice that number times $h$ is less than $k'$. Here $1\le y<Q$. Indeed if $y\ge Q$ then the missed coset pair leaves at most $h(Q-1)+u<hQ\le l$ selectable pairs, contradicting the degree bound.

In particular no exceptions can occur for $l=1$. For a fixed possible $h$, choose $t=Q-y$ pairs of missed cosets. The remaining support consists of $hy+u$ possible difference pairs. The degree condition requires at least $l+1$ of these. Put $i=hy+u-l-1$, so that $i\le u-1$. If negative there is no exception. Otherwise the number of exceptions charged to this subgroup is at most
$$
             \binom{t+y}t\sum_{j=0}^i\binom{hy+u}j
             \le2 \binom{t+y}t\binom{hy+u}i,
$$
since successive ratios going down are at most $(u-1)/(h+2)<1/2$.

Normalize by $\binom{M-1}l=\binom{h(t+y)+u-1}{ht+i}$. For clarity consider the ratio
$$
        R(t,y,i)=
        \frac{\binom{t+y}t\binom{hy+u}i}
             {\binom{h(t+y)+u-1}{ht+i}}.
$$
It increases with $i$, since increasing $i$ by one multiplies it by
$$
       \frac{hy+u-i}{i+1}\frac{ht+i+1}{hy+u-1-i}>1.
$$
It decreases with both positive integers $t,y$. Indeed the factorial ratios give
$$
\begin{aligned}
 \frac{R(t+1,y,i)}{R(t,y,i)}
 &=\left(1+\frac y{t+1}\right)
   \prod_{j=1}^h\frac{ht+i+j}{h(t+y)+u-1+j}
 \le\frac{1+y/(t+1)}{(1+y/(t+1+(u-1)/h))^h}\le1,\\
 \frac{R(t,y+1,i)}{R(t,y,i)}
 &=\left(1+\frac t{y+1}\right)
 \frac{hy+u-i}{hy+u-i+h}
 \prod_{j=1}^h\frac{hy+u+j}{h(t+y)+u-1+j}
 \le\frac{1+t/(y+1)}{(1+(t-1/h)/(y+1+u/h))^h}\le1 .
\end{aligned}
$$
For the last inequalities use Bernoulli's inequality, $u/h<1/2$ and $ht-1\ge2t$.

There is at most one subgroup for each possible order in a cyclic group. Summing the normalized estimates even over all $u\ge1$ therefore gives at most
$$
       \sum_{u\ge1} 2R(1,1,u-1)
       =\sum_{u\ge1}4\frac{\binom{3u+1}{u-1}}{\binom{5u+1}{3u}}
       \le \frac{1/5}{1-7/10}=\frac23 .
$$
The denominator grows by a factor of at least $\binom53=10$ by adjoining three of five new elements. The numerator grows by at most seven since
$$
        (3u+2)(3u+3)(3u+4)\le 7u(2u+3)(2u+4)
                 \qquad (u\ge1).
$$
This is strictly less than the normalized main term of $0.76$. Hence even arbitrary choices on all exceptions cannot cancel the signed sum. The possible fixed sign from the apex does not affect nonvanishing. This proves the theorem.
