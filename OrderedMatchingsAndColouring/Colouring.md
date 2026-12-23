# A counterexample to Rosenfeld’s hypergraph generalization of Vizing’s theorem

A coloring of the edges of a simple $d$-uniform hypergraph is required to distinguish any two edges sharing $d-1$ vertices. A *face* here means a set of $d-1$ vertices, and its codegree is the number of edges containing it. [Rosenfeld’s conjecture, as recorded by DeVos](https://www.openproblemgarden.org/op/a_generalization_of_vizings_theorem), asks whether maximum face codegree at most $r$ guarantees a coloring with $r+d-1$ colors.

**Theorem.** For every sufficiently large $n$ there is a simple $12$-uniform hypergraph on $n$ vertices with maximum face codegree at most $1345$ for which every such coloring uses at least $1357$ colors. The proposed bound is $1356$.

Moreover, for $r=d^2$ as $d\to\infty$, there are examples requiring at least $(3/2-o(1))r$ colors.

A color class is a packing in which no face occurs twice. We choose edges independently and use an entropy bound to rule out large packings. The sampling rate leaves enough room to delete edges at overfull faces without losing the gap between the total edge count and the capacity of the proposed colors.

## Counting perfect matchings

A hypergraph is *linear* if two distinct edges meet in at most one vertex. The following bound adapts the random exposure argument of [Zur Luria, Theorem 3.1](https://arxiv.org/abs/1705.05225). We give the proof because the hypergraphs induced by a prescribed set of covered faces need only have bounded maximum degree, whereas Luria’s theorem is stated for regular hypergraphs. Logarithms are natural.

**Lemma.** A linear $d$-uniform hypergraph on $dt$ vertices with maximum degree at most $D$ has at most
$$
\exp\left(t\int_0^1\log(1+D y^{d-1})\,dy\right)
=\exp\big(t(\log D-(d-1)+o(1))\big)
$$
perfect matchings. The error tends to zero as $D\to\infty$ for fixed $d$, uniformly in $t$.

**Proof.** If there is a perfect matching, choose one uniformly and write $X_v$ for its edge through $v$. The vector of all $X_v$ determines the matching, so its entropy is the logarithm of the number of perfect matchings.

Independently assign the vertices uniform random priorities in $[0,1]$, and expose $X_v$ in decreasing order of priority. For each fixed order, the entropy chain rule sums the conditional entropies of these exposures. If a previously exposed edge contains $v$, the contribution is zero. Otherwise there are at most $N_v$ choices, where $N_v$ counts incident edges disjoint from the union of all previously exposed matching edges. The conditional entropy is at most $\log N_v$ on this event. Both the event and the available edges are determined by the previous exposures and the order.

Fix the matching for the purpose of averaging this bound over priorities, and condition on the priority $x$ of $v$. The probability that $v$ is first in $X_v$ is $x^{d-1}$. Conditional on this event, $X_v$ itself is available. For any other edge through $v$, its other $d-1$ vertices lie in $d-1$ distinct matching edges, all different from $X_v$, by linearity. This alternative is available exactly when every vertex of those matching edges has priority below $x$. Its conditional probability of availability is $x^{d(d-1)}$, since those edges are disjoint from $X_v$ and from one another.

By concavity of the logarithm, the expected entropy contribution at $v$ is bounded above by
$$
\int_0^1 x^{d-1}\log(1+D x^{d(d-1)})\,dx
=\frac1d\int_0^1\log(1+D y^{d-1})\,dy .
$$
Summing gives the first assertion. Subtract $\log D$ from the integrand on the right. For $D\ge1$ the result lies between $(d-1)\log y$ and $\log 2$, and converges for $y>0$ to $(d-1)\log y$. Integration proves the asymptotic. $\square$

## A criterion for counterexamples

Put $h(q)=-q\log q-(1-q)\log(1-q)$ for $0<q<1$. Fix integers $d\ge 2$, $r\ge 1$, and parameters $0<\lambda<r$ and $0<q<1$. Suppose
$$
\frac{h(q)}q<\frac{d-1-\log\lambda}{d}. \tag{1}
$$
Define
$$
B=\lambda-\frac{d\lambda}{r-\lambda}
\exp\left(-\frac{(r-\lambda)^2}{2r}\right).
$$

**Proposition.** For any positive integer $k$ with $kq<B$, and all sufficiently large $n$, there is a simple $d$-uniform hypergraph on $n$ vertices of maximum face codegree at most $r$ requiring more than $k$ colors.

**Proof.** Write
$$
M=\binom{n}{d-1},\qquad D=n-d+1.
$$
Form an auxiliary hypergraph on the $M$ faces of $[n]$. Each $d$-set gives a single auxiliary edge consisting of its $d$ faces. This is a linear $d$-uniform hypergraph of degree $D$, because two different $d$-sets share at most one face. A matching in it is precisely an allowed color class.

Retain each $d$-set independently with probability $\lambda/D$, taking $n$ sufficiently large. Set $t=\lceil qM/d\rceil$. A matching of size $t$ covers a set of $dt$ faces and is a perfect matching on those faces. By the lemma, the expected number of retained matchings of size $t$ is at most
$$
\binom{M}{dt}
\exp\big(t(\log D-(d-1)+o(1))\big)
\left(\frac{\lambda}{D}\right)^t .
$$
Using $\binom{M}{j}\le \exp(Mh(j/M))$ from the binomial theorem and $dt/M\to q$, its logarithm is at most
$$
M\left(h(q)+\frac qd(\log\lambda-(d-1))+o(1)\right).
$$
By (1), the probability of any matching of size $t$ is at most $\exp(-cM)$ for some fixed $c>0$ and all large $n$.

Now enforce the codegree bound. If a face has initial retained codegree $Y>r$, mark any $Y-r$ of its incident retained edges for deletion. Delete the union of the marked sets. Each face has retained codegree distributed as $\operatorname{Bin}(D,\lambda/D)$ before deletion, and the expected number of deleted edges is at most $M\mathbb E(Y-r)_+$.

For $\theta=\log(r/\lambda)>0$, the moment bound $\mathbb E e^{\theta Y}\le\exp(\lambda(e^\theta-1))$ gives
$$
\begin{aligned}
\mathbb E(Y-r)_+
&=\sum_{j\ge1}\Pr(Y\ge r+j)\\
&\le\frac{\exp(-r\log(r/\lambda)+r-\lambda)}{e^\theta-1}\\
&\le\frac{\lambda}{r-\lambda}
\exp\left(-\frac{(r-\lambda)^2}{2r}\right).
\end{aligned}
$$
The last inequality follows from $-\log(1-u)\ge u+u^2/2$ with $u=(r-\lambda)/r$.

The original expected edge count is $\lambda M/d$, since $\binom nd=MD/d$. Therefore the edge count $Z$ after deletion satisfies $\mathbb E Z\ge BM/d$. On the exceptional event of a retained matching of size $t$ before deletion, the contribution to $\mathbb E Z$ is at most
$$
\binom nd \exp(-cM)=o(M).
$$
Since $B>kq$, some outcome outside this event has $Z>kqM/d$. Deletion cannot create a matching. Every color class has size at most $t-1<qM/d$, so $k$ classes cannot cover the edges. $\square$

## Parameters

Take
$$
d=12,\qquad r=1345,\qquad
\lambda=1250,\qquad q=\frac{11}{12},\qquad k=1356.
$$
We check the strict inequalities with rational bounds. The exponential series gives $e>19/7$, so
$$
e^{5/2}>12,\qquad
e^{43/6}>(19/7)^7(7/6)>1250 .
$$
Consequently
$$
\frac{h(q)}q
=\log(12/11)+\frac{\log 12}{11}
<\frac7{22}<\frac{23}{72}
<\frac{11-\log 1250}{12}.
$$
Also
$$
\frac{95^2}{2\cdot1345}>\frac{10}{3},
\qquad e^{10/3}>(19/7)^3(4/3)>24.
$$
Thus
$$
B>1250-\frac{15000}{95\cdot24}>1243
=1356\cdot\frac{11}{12}.
$$
The proposition proves the stated counterexample.

For the asymptotic assertion take $r=d^2$, $\lambda=r(1-d^{-1/4})$ and $q=2/3$. The left side of (1) is $\log(3\sqrt3/2)<1$, while the right side tends to one. Also $B/r\to1$ since the exponential factor is $\exp(-d^{3/2}/2)$. Applying the proposition with $k=\lceil B/q\rceil-1$ gives the claimed lower bound, taking $n$ sufficiently large for each fixed $d$.
