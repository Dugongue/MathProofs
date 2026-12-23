# The cost of a symmetry after independent edge perturbations

How many edge changes does it take to give a graph a nonidentity automorphism? Near the connectivity threshold, independent perturbations of an arbitrary graph have a simple effect on this cost. For each permutation that is inexpensive to realize, **the cost in the original graph and the noise degrees of all moved vertices add exactly**. This holds simultaneously over permutations. It gives a sharp worst-case law over all independent edge probabilities in a prescribed interval and identifies the extremal templates.

## Setting and background

All graphs are simple on $[n]$, and all logarithms are natural. Write $G\sim G(n,p)$ for the graph of perturbations, $F$ for an arbitrary deterministic graph, and $H=F\triangle G$ for their edgewise symmetric difference. Thus an edge of $F$ is deleted with probability $p$ and a missing edge is added with the same probability, independently.

This is the perturbation model of Anastos, Kwan and Moore, whose [Theorem 1.2](https://arxiv.org/pdf/2410.06095#page=3) gives complete vertex separation by colour refinement with high probability for $1/2\ge p\ge(1+\varepsilon)\log n/n$ and fixed $\varepsilon>0$. Xuda Ye's [*Linear Expected Time for Graph Isomorphism under Independent Edge Sampling*](https://xuda-ye-math.github.io/Graph-Linear/) also treats arbitrary independent probabilities in $[p,1-p]$. We take this larger family as the domain of an extremal problem. We study actual automorphisms and adversarial edge changes, including inside the critical window. The proof below is independent of the results on graph isomorphism.

For a permutation $\pi$, let $S$ be its support and define

$$
d_X(\pi)=\min_{Y\,\mid\,\pi\in\operatorname{Aut}(Y)} |E(X)\triangle E(Y)|,
\qquad
a(X)=\min_{\pi\ne 1}d_X(\pi).
$$

The quantity $a(X)$ is the degree of asymmetry introduced by Erdős and Rényi in [*Asymmetric graphs*](https://users.renyi.hu/~p_erdos/1963-04.pdf). The inequality $a(X)>r$ means every graph obtainable from $X$ by at most $r$ edge additions or deletions is asymmetric. Put $D(v)=\deg_G(v)$ and $[b]_r=\min(b,r+1)$.

## Theorem 1. Simultaneous additivity

Suppose $C$ is fixed, $\log n-C\le np\le 2\log n$, and $r\ge 0$ is an integer with $r=o(\log n/\log\log n)$. With probability $1-o(1)$,

$$
[d_H(\pi)]_r=\left[d_F(\pi)+\sum_{v\in S}D(v)\right]_r
\qquad\text{for every }\pi.
$$

On the same event, writing $\Delta_F(u,v)$ for the number of vertices outside $\{u,v\}$ adjacent in $F$ to exactly one of $u,v$, we have

$$
[a(H)]_r=\left[\min_{u\ne v}\big(\Delta_F(u,v)+D(u)+D(v)\big)\right]_r.
$$

In particular, whenever $a(H)\le r$, a transposition attains it. At cost zero we obtain a group identity. Partition the vertices into twin classes of $F$, where distinct vertices are twins when $\Delta_F(u,v)=0$. If $I$ is the set of isolates of $G$, then

$$
\operatorname{Aut}(H)=\prod_{B\text{ a twin class of }F}\operatorname{Sym}(B\cap I)
$$

with all other vertices fixed. The probability bounds are uniform in the choice of $F$ before sampling $G$.

### Proof. An estimate on pair orbits

For a fixed $\pi$ put $m=|S|$. Let $M$ be the number of unordered vertex pairs moved under $\pi$, and let $W$ count edges of $G$ among these pairs. The only pairs meeting $S$ that stay fixed are the two-element cycles themselves. Hence

$$
M=m\left(n-\frac{m+1}{2}\right)-\#\{\text{two-element cycles of }\pi\}.
$$

A graph is invariant precisely when its edge indicators are constant on each pair orbit. Its distance to invariance is therefore the sum of the minority counts on the orbits.

Set $y=n^{-1/2}$, $z=\sqrt n/\log n$ and $d=d_H(\pi)$. We claim

$$
\mathbb E[z^W y^d]\le \exp(-pM+O(m)). \tag{1}
$$

On an orbit of length $\ell\ge 2$ containing $b$ edges of $F$, sum the weights for the two possible constant targets instead of taking their maximum. With $A=1-p+pzy$ and $B=(1-p)y+pz$, independence bounds the orbit factor by

$$
A^b B^{\ell-b}+B^b A^{\ell-b}\le A^\ell+B^\ell.
$$

The difference factors as $(A^b-B^b)(A^{\ell-b}-B^{\ell-b})$. Since $A=1-p+O(1/n)$ and $B=O(n^{-1/2})$, the log of the last bound is at most $-p\ell+O(\ell/n)$. Multiplication gives (1).

### Small edit cost forces small noise support

Write $h=\lceil\log\log n\rceil$ and $L=10(r+h)$. We show that with high probability, simultaneously,

$$
d\le r\quad\Longrightarrow\quad m\le L\text{ and }W\le d. \tag{2}
$$

For $m\le n/\log n$ there are at most $n^m$ permutations of support size $m$, and $n^m\exp(-pM+O(m))\le\exp(O(m))$. If $m\le L$, $d\le r$ and $W>d$, then $z^Wy^d\ge z(\log n)^{-r}$. Markov's inequality and (1) give total probability at most

$$
(L+1)\exp(O(L))(\log n)^r/z=o(1).
$$

With high probability at most $h$ vertices are isolated in $G$, since their expected number is bounded. Also no two degree-one vertices are adjacent, since the expected number of such edges is $\binom n2 p(1-p)^{2(n-2)}=o(1)$. On this event, for any permutation, at least half its moved nonisolated vertices meet a moved noise edge. Indeed, a nonisolated exception must have degree one and be transposed with its unique neighbor, which has degree at least two and meets a moved noise edge. Consequently $W\ge(m-h)/4$. For $L<m\le n/\log n$ the sum over permutations at each $m$ of the probabilities of $d\le r$ and this lower bound on $W$ is at most

$$
\exp(O(m))n^{r/2}z^{-(m-h)/4}.
$$

This is at most $n^{-m/25}$ for large $n$ by $r+h<m/10$.

Finally the expected number of vertices of noise degree below $20$ is $O((\log n)^{19})$. With high probability there are fewer than $n/(2\log n)$ such vertices. For $m>n/\log n$, at least half the support then has degree at least $20$, with at most one incident fixed pair per vertex, so $W\ge 19m/4$. By (1) the probability bound at each such $m$ is at most

$$
n^m\exp(O(m))n^{r/2}z^{-19m/4}\le n^{-m}
$$

for large $n$. Summing both ranges proves (2).

### The remaining noise edges contribute separately

Call a vertex low if $D(v)\le r+1$. Let $T(u,v)$ denote the set counted by $\Delta_F(u,v)$. With high probability the following properties hold.

1. Low vertices are pairwise nonadjacent in $G$ and have no common neighbor in $G$.
2. For low $u,v$ with $|T(u,v)|\le 4r+L$, no noise edge joins $u$ or $v$ to $T(u,v)$, and $T(u,v)$ contains no low vertex.

Indeed, for any fixed two or three vertices, even after prescribing at most two incident edges, the probability they are all low is at most $n^{-s+o(1)}$ for $s$ specified vertices. Retain only edges from each to the outside of the specified vertices and discard the prescribed edges. The remaining counts are independent and each has lower tail bounded by

$$
\Pr(\operatorname{Bin}(n-5,p)\le r+1)\le n^{-1+o(1)}
$$

by summing the first $r+2$ masses. Thus the union bound for the first property and the edge assertion of the second is at most

$$
n^2\big(p+np^2+2(4r+L)p\big)n^{-2+o(1)}=o(1).
$$

The remaining assertion costs at most $n^2(4r+L)n^{-3+o(1)}=o(1)$, since $T(u,v)$ is deterministic.

Work on these high probability events. If $d\le r$, (2) gives $m\le L$ and $W\le r$. Then $d_F(\pi)\le d+W\le 2r$ by comparison on moved pairs, and each moved vertex is low since at most one incident pair is fixed. If instead $d_F(\pi)+\sum_{v\in S} D(v)\le r$, all these conclusions still hold, using $m\le r+h$.

For any two distinct vertices $u,v$ in the same cycle of $\pi$, a closest invariant graph to $F$ has identical adjacencies from them to vertices outside $S$. Thus $|T(u,v)|\le 2d_F(\pi)+m\le 4r+L$. The second property gives $T(u,v)\cap S=\varnothing$. Every noise edge meeting $S$ runs to an outside vertex, and is the only noise edge in its pair orbit by the first property. The orbit was constant in $F$ by the second property applied to its moved endpoints in the cycle. Its minority count increases by exactly one. This proves additivity in both cases and hence the truncated identity.

If $\pi\ne 1$ and $d\le r$, choose $u,v$ in a common nontrivial cycle. Every member of $T(u,v)$ lies outside $S$ and forces a distinct edit to make $F$ invariant. Hence $\Delta_F(u,v)\le d_F(\pi)$. Since $d_F((u\ v))=\Delta_F(u,v)$, additivity proves the minimum formula. At cost zero every cycle acts inside a twin class and moves only isolates. Conversely every transposition of two such isolates in a common class preserves both graphs. The twin relation with equality included is transitive since two transpositions sharing a vertex generate all permutations of their three vertices. This proves the group identity. $\square$

## Theorem 2. A sharp worst-case law and its extremizers

For independent edges with probabilities $q_e\in[p,1-p]$, let $X_{\mathbf q}$ denote the resulting graph. Fix an integer $k\ge 0$ and $c\in\mathbb R$, and put

$$
np=\log n+k\log\log n+c+o(1),\qquad \lambda=e^{-c}/k!.
$$

Then

$$
\inf_{\mathbf q}\Pr(a(X_{\mathbf q})>r)
\longrightarrow
\begin{cases}
e^{-\lambda}(1+\lambda), & r=2k,\\
e^{-\lambda}, & r=2k+1.
\end{cases}
$$

The homogeneous model $q_e=p$ attains both limits. For $r=2k$, a sequence of deterministic templates $F$ has survival probability tending to this minimum **if and only if** its largest twin class has size $n-o(n)$.

For $r=2k+1$, let $b(v)$ be the size of the twin class of $v$ in $F$, let $V$ be a uniform vertex and let $M$ be the expected number of vertices of degree $k+1$ in $G$. Then the corresponding necessary and sufficient condition is

$$
M b(V)/n\ \longrightarrow\ \infty\qquad\text{in probability}.
$$

In particular, a fixed number of twin classes of positive limiting proportions covering $n-o(n)$ vertices suffices in the odd case.

The same statements hold for varying $k=o(\log n/\log\log n)$ provided $np\sim\log n$ and $ne^{-np}(np)^k/k!\to\lambda\in(0,\infty)$, with the latter condition replacing the displayed formula for $np$.

### Proof

For any fixed template, apply Theorem 1 both to $F$ and to the empty template with the same noise. Up to truncation, $a(H)$ is at least $a(G)$, which equals the sum of the two smallest degrees of $G$. The exceptional probability is uniform. Each independent-edge model in the theorem is obtained by taking a random template independent of $G$ with independent edge probabilities $(q_e-p)/(1-2p)$, then forming $F\triangle G$. Conditioning on the template gives the same lower bound. The empty template realizes equality.

Put $\mu=np$ and let $N_j$ count vertices of noise degree $j$. We give the degree estimates for both versions at once. The hypotheses imply $\mu\ge\log n-O(1)$, since $\mu^k/k!\ge1$ eventually. For fixed $s\ge1$ and $0\le j\le k+1$,

$$
\Pr(\operatorname{Bin}(n-s,p)=j)=(1+o(1))e^{-\mu}\mu^j/j!
$$

uniformly, by expanding the binomial mass, with logarithmic error $O_s((j+1)^2/n+(j+1)p+np^2)$. Thus $\mathbb E N_k\to\lambda$, $\mathbb E N_{k+1}\to\infty$, and $\sum_{j<k}\mathbb E N_j=o(1)$ by the successive downward ratio $O((k+1)/\mu)=o(1)$.

For $s$ specified vertices, condition on their internal edges. The outside degrees are independent with the displayed binomial law. The empty internal graph has probability $1-o(1)$ and gives the largest conditional probability that all full degrees equal $j$, as the outside masses increase up through $k+1$. The joint probability is therefore asymptotic to the $s$th power of the single-vertex probability. It follows by factorial moments that $N_k$ converges to a Poisson variable of mean $\lambda$, and by the second moment that $N_{k+1}\ge2$ with high probability.

The two smallest degrees have sum exceeding $2k$ exactly when $N_k\le1$ on the high probability event just described. Their sum exceeds $2k+1$ exactly when $N_k=0$. This proves both limits.

For the even budget, Theorem 1 shows that failure is equivalent, up to probability $o(1)$, to two degree-$k$ vertices belonging to a common twin class. If a class has size $n-o(n)$, the expected number of degree-$k$ vertices outside it is $o(1)$. In the other direction, conditional on $N_k=2$, the pair is uniform by exchangeability. If the largest class has size $b$, the probability that both lie in a common class is at most $(b-1)/(n-1)$. The event $N_k=2$ has limiting probability $e^{-\lambda}\lambda^2/2>0$. Thus for a sequence approaching the minimum we must have $b/n\to 1$. $\square$

For the odd budget, $M\sim\lambda\mu/(k+1)\to\infty$, $M=o(n)$ and $N_{k+1}/M\to1$ in probability by the same second moment argument. Given the two counts with $N_k\ge1$, choose a uniform degree-$k$ vertex $V$. By exchangeability $V$ is uniform and given $V$ the degree-$(k+1)$ vertices form a uniform subset of the other $n-1$ vertices. The conditional probability of missing all its other twins is at most

$$
\exp\left(-N_{k+1}\frac{b(V)-1}{n-1}\right).
$$

Under the stated divergence condition this tends to zero in expectation on $N_k\ge1$. A twin of degree $k+1$ then witnesses failure by Theorem 1. Conversely if the condition fails, along a subsequence $b(V)\le A n/M$ has probability bounded below for some fixed $A>0$. With probability bounded below we have $N_k=1$, $N_{k+1}\le2M$ and this small class. Conditional on those counts and $V$, the chance of avoiding its other twins is at least $(1-2A/M)^{2M}$ for large $n$, by exposing the subset without replacement. This tends to $e^{-4A}>0$. Outside an event of probability $o(1)$ there are no lower degrees and Theorem 1 applies. With just one degree-$k$ vertex the only possible failure at budget $2k+1$ requires a degree-$(k+1)$ twin of that vertex. Avoidance thus adds a positive survival probability beyond the event $N_k=0$, proving necessity. $\square$

### Example. Several large twin classes

In the even window suppose there are a fixed number $s$ of twin classes with proportions tending to $\alpha_1,\ldots,\alpha_s>0$, and the remaining classes have maximum size $o(n)$. Then

$$
\Pr(a(F\triangle G)>2k)\longrightarrow
\prod_{i=1}^s e^{-\lambda\alpha_i}(1+\lambda\alpha_i).
$$

Indeed, conditional on $N_k=t$ the vertices form a uniform $t$-subset. For each fixed $t$ the class counts converge to multinomial counts with the indicated proportions and a residual category. The probability of a pair in any one of the remaining classes is $o(1)$ by a union bound over the $\binom t2$ pairs. Mixing over the Poisson limit gives independent Poisson counts of means $\lambda\alpha_i$ in the large classes, by expanding the multinomial generating function. Each must be at most one. In particular, if every class is $o(n)$, the survival probability tends to one, even at the critical density for the worst template.
