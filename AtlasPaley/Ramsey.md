# Uniform local growth of Ramsey numbers and large diagonal increments

## Results

Write $R(s,t)$ for the least order forcing a red $K_s$ or a blue $K_t$. All logarithms are natural. Put $x=t/s$ and $L=\log x$. There is an absolute constant $C$ such that uniformly in all integers $3\le s\le t$ with $x$ sufficiently large,

$$
0\le \frac{R(s,t+1)}{R(s,t)}-1
\le x^{-1}\exp\big(C\sqrt{L\log L}\big).
\tag{1}
$$

In particular for each fixed $\epsilon>0$ the ratio $R(s,t+h)/R(s,t)$ tends to one uniformly for $0\le h\le x^{1-\epsilon}$ as $x\to\infty$. The exponent one is sharp even if one insists that $s$ grow. For every sufficiently large $X$ and **every** integer $s\ge3$ some integer $u$ with $X\le u/s\le X^2$ satisfies

$$
\frac{u}{s}\log\frac{R(s,u+1)}{R(s,u)}
\ \ge\ 1-\frac1s-O\left(\frac{\log\log X}{\log X}\right).
\tag{2}
$$

The structural estimate behind (1) bounds the average red degree of **every** colouring of order $R(s,t+1)-1$ avoiding the two forced cliques by $x^{-1+o(1)}$ times its order.

For the diagonal write $D_k=R(k,k)$. We also prove

$$
\limsup_{k\to\infty}\frac{D_{k+1}}{D_k}
\le \frac{250000}{10059}<24.854 .
\tag{3}
$$

Consequently the indices for which $D_{k+1}\ge1.02 D_k$ have lower natural density greater than $10\%$.

The fixed-$s$ convergence in (1) was proved in [OpenAI, *On the ratio of R(k, ℓ) and R(k, ℓ+1)*](https://cdn.openai.com/pdf/6dc7175d-d9e7-4b8d-96b8-48fe5798cd5b/Ramsey.pdf) by dependent random choice. Our argument uses that method with a growing target clique and the constructions of [Bradač, *Off-diagonal Ramsey numbers*, version 3](https://arxiv.org/pdf/2605.28793v3). The diagonal estimate uses a randomized variant of the largest-clique argument in [Liu, *Remarks on a theorem of Erdős and Szemerédi*](https://arxiv.org/pdf/2602.03865), together with an off-diagonal estimate of [Campos, Griffiths, Morris and Sahasrabudhe](https://arxiv.org/pdf/2303.09521).

Neither (1) nor (3) proves convergence of $D_k^{1/k}$, the question in [Erdős problem 77](https://www.erdosproblems.com/77). The density conclusion concerns a positive fraction of indices in [Erdős problem 812](https://www.erdosproblems.com/812). It leaves the pointwise lower bound open.

## A uniform estimate for the order

We first record a quantitative consequence of Bradač's constructions. Uniformly for $s\ge3$ and $x=t/s$ sufficiently large,

$$
(s-1)L-O(s\log L)\le\log R(s,t)\le(s-1)L+O(s).
\tag{4}
$$

The upper bound follows from Erdős and Szekeres. The leading term for fixed $s$ follows from Bradač's Theorem 1.1 and the growing-$s$ leading term from his Theorem 1.3. We track the constants because those two statements alone do not give the uniform error in (4).

For $s\ge L$ choose a power of two $q$ between $x/(2L^2)$ and $x/L^2$. In Bradač's Lemmas 2.8 and 2.9 use dimension parameter $m=s-2$, tuple length $t$, and $w=32m q\log q$ in the logarithm convention of that lemma. Then $w/t=O(1/L)$. Write $n,d,\lambda$ for the parameters in his Lemma 2.1, so $d\ge q^{m-1}/2$ and $\lambda\le2\sqrt d$ uniformly. The directed graph there avoids a transitive tournament of order $s$, has at least $n^2/2$ vertices and has at most

$$
\big(32 n^2 d^{-(1-w/t)}\big)^t
$$

forward independent ordered $t$-tuples. The random ordering in Lemma 2.3 gives a $K_s$-free graph with at most $(e/t)^t$ times this many independent $t$-sets. Retain vertices independently with probability $d^{1-w/t}/n^2$ and delete one vertex per remaining independent $t$-set. The expected deletions are at most one for $t\ge32e$. Thus $\log R(s,t)\ge(1-w/t)\log d-O(1)$. Since $s\ge L$, replacing $s-3$ by $s-1$ in the coefficient of $L$ costs at most $2s$. This proves the desired lower bound in this range.

For $3\le s<L$ use the second construction, Bradač's Lemmas 2.11 and 2.12, with $m=s-1$. The following bookkeeping gives an absolute $C_0$ such that one may take $C_m=C_0(m+1)^4$ in Lemma 2.12, increasing $C_0$ if needed. Here are details to make uniformity explicit.

In the tree of forward independent sequences in Claim 2.13 of that paper, the two marking rules together mark at most $(128+10^4)m q^m$ children per node. These are the counts after equations (7) and (9), using only the uniform bounds $q^m/2\le n\le2q^m$, $q^{m-1}/2\le d\le2q^{m-1}$ and $\lambda\le2\sqrt d$. On every unmarked step one of $m+1$ nonincreasing integer counts, the sizes of the sets $U_j$ there, decreases from a positive value by a factor at most $1-1/(32m q)$. Each begins at most $2q^m$. Thus at most

$$
w_*=(m+1)\big(1+32m q\log(2q^m)\big)
$$

steps on a branch are unmarked. At each such step there are at most $4q^{2m-1}$ choices. Summing over the possible sets of steps gives at most

$$
2^t(4q^{2m-1})^{w_*}(11000m q^m)^t
\le (C_m q^m)^t
$$

forward independent tuples when $t\ge C_m q(\log q)^2$, since $w_*\log(4q^{2m-1})=O((m+1)^4q(\log q)^2)$. The geometric parameters used above hold for all sufficiently large $q$ independently of $m$ by the projective incidence calculation in Lemma 2.1.

Choose $x/(2L^8)\le q\le x/L^8$ a power of two. Then $q\ge C_m$ and $t\ge C_m q(\log q)^2$ uniformly for large $x$. The graph of Lemma 2.11 has at least $q^{2m-1}/4$ vertices. Apply the same random ordering and deletion, now with retention probability $t/(e C_m q^m)$, which is at most one for large $x$ since $m\ge2$ and $s<L$. The resulting lower bound is $R(s,t)\ge t q^{m-1}/(4e C_m)-1$. Taking logarithms proves (4).

## An estimate from common neighbourhoods

Let $G$ be a red graph of order $N$ containing neither a clique of size $s$ nor an independent set of size $t+1$. Write $p=2e(G)/N^2$. For integers $2\le a<s$ and $r\ge1$, put

$$
B=R(s-a,t+1),\qquad H=R(a,t+1).
$$

Then

$$
N p^r\le H-1+\binom Na (B/N)^r.
\tag{5}
$$

Choose $r$ vertices independently and uniformly with replacement and let $U$ be their common red neighbourhood. Jensen's inequality gives $\mathbb E|U|\ge Np^r$. Call an $a$-set bad if its common red neighbourhood in $G$ has order less than $B$. Each such set lies in $U$ with probability at most $(B/N)^r$. Deleting one vertex from each surviving bad set leaves a set of size at most $H-1$. Otherwise it would contain a red $K_a$ with at least $B$ common red neighbours, which in turn contain a red $K_{s-a}$, a contradiction. Taking expectations proves (5).

Now let $N=R(s,t+1)-1$. By (4) and the binomial upper bound there is an absolute $A\ge1$ so that, with $E=A\log L$,

$$
(s-1)L-sE\le\log N\le(s-1)L+sE,\qquad
\log R(j,t+1)\le(j-1)L+sE\quad(1\le j\le s).
\tag{6}
$$

Indeed for $j>1$ the extra term in the binomial estimate is at most $(j-1)\log(3es/(j-1))=O(s)$. Write $\eta=\sqrt{E/L}$.

If $s\eta<2$, the red neighbourhood of each vertex has order below $R(s-1,t+1)$. By (6),

$$
\log p\le-L+2sE\le-L+4\eta L ,
$$

where zero density needs no estimate. Otherwise take $a=\lceil s\eta\rceil$ and

$$
r=\left\lceil\frac{a(s-1)L+asE}{aL-2sE}\right\rceil .
$$

For large $x$, $2\le a<s$, $aL-2sE\ge aL(1-2\eta)>0$, and $r\le s(1+O(\eta))$ since $1/s\le\eta/2$. The last term of (5) is at most one by (6). Hence

$$
r\log p\le\log H-\log N\le-(s-a)L+2sE .
$$

As $a/s\le 3\eta/2$, this gives $\log p\le-L+O(\sqrt{L\log L})$ in both ranges. A vertex of red degree at most $Np$ has at least $N-1-Np$ blue neighbours. These contain neither a red $K_s$ nor a blue $K_t$, so $N(1-p)\le R(s,t)$. Therefore

$$
\frac{R(s,t+1)}{R(s,t)}\le\frac1{1-p}+\frac1{R(s,t)}.
$$

Since $R(s,t)\ge t$, this proves (1). Summing logarithms of the consecutive ratios proves the window statement.

For (2), put $t_0=\lceil sX\rceil$ and $t_1=\lfloor sX^2\rfloor$. By (4) the sum of log ratios from $t_0$ through $t_1-1$ is at least $(s-1)\log X-O(s\log\log X)$. Divide by $\sum_{u=t_0}^{t_1-1}s/u=s\log X+O(1/X)$ and take the maximum. This proves (2).

## The diagonal estimate

Set $p_0=21/500$ and $c_0=p_0(1-p_0)=10059/250000$. Suppose that along an infinite sequence $N=D_{k+1}-1$ satisfies $(D_k-1)/N\le c_0-\epsilon$ for some $\epsilon>0$. Colour $K_N$ with no monochromatic $K_{k+1}$. Write $R(v)$ and $B(v)$ for its red and blue neighbourhoods.

Every $R(v)\cap B(w)$ has size at most $D_k-1$, since a monochromatic $K_k$ inside it extends using $v$ or $w$. Let $m$ be the maximum degree in one prescribed colour divided by $N$. Choose $v$ attaining it and average over $w$ in the opposite colour. Each neighbour of $v$ contributes at least $1-1/N-m$ to the expected intersection size. Thus in either colour

$$
m(1-1/N-m)\le c_0-\epsilon .
$$

It follows that each maximum is either below $p_0-\delta$ or above $1-p_0+\delta$ for some fixed $\delta>0$ and all large $k$. At least one is large. Take this colour to be red. For the corresponding vertex $v$, every $B(w)$ has size at most $N-|R(v)|+D_k-1$, so the maximum blue fraction is less than $p_0+c_0<1/2$. It must therefore be below $p_0-\delta$.

There is a red $K_k$ with vertex set $A$. Indeed $D_{k+1}>R(k,k+1)$ by adding one vertex with all incident edges red to a colouring avoiding red $K_k$ and blue $K_{k+1}$. Also $N\ge\exp((\log 2)k/2-O(1))$ by a random colouring on $\lfloor2^{(k-1)/2}\rfloor$ vertices and the union bound.

For $z\notin A$ write $F_z=B(z)\cap A$. Since the sum of $|F_z|$ is at most $k(p_0-\delta)N$, a fixed positive fraction of all vertices lie outside $A$ with $|F_z|\le p_0 k$. Set $u=p_0/(1-p_0)$, $m_0=\lfloor uk\rfloor$, and choose a uniform $m_0$-subset $T$ of $A$. Each such $F_z$ is contained in $T$ with probability at least

$$
\frac{\binom{m_0}{\lfloor p_0 k\rfloor}}{\binom{k}{\lfloor p_0 k\rfloor}}
=\exp\big(k[uH(p_0/u)-H(p_0)]+o(k)\big),
$$

where $H(v)=-v\log v-(1-v)\log(1-v)$. For each $T$ all outside vertices with $F_z\subseteq T$ have red edges to $A\setminus T$. Their number is below $R(m_0+1,k+1)$. Averaging gives

$$
\frac{\log N}{k}\le H(p_0)-uH(p_0/u)+\frac{\log R(m_0+1,k+1)}{k}+o(1).
$$

Theorem 9.1 of Campos, Griffiths, Morris and Sahasrabudhe applies since $(m_0+1)/(k+m_0+2)\to p_0\in(0,1/10)$. It bounds the last Ramsey term by $(1+u)H(p_0)-p_0/20+o(1)$. As $p_0/u=1-p_0$, we obtain

$$
\limsup\frac{\log N}{k}\le 2H(p_0)-p_0/20<(\log 2)/2.
$$

The strict numerical inequality can be checked using integers alone. It suffices that

$$
500^{1000}\cdot10000
<21^{42}479^{958}2^{250}\cdot28576,
$$

since $28576/10000<\exp(21/20)$ by the first ten terms of its series. This contradicts the random lower bound and proves (3).

Finally, for any $1<b<\sqrt 2$, telescoping $\log D_k$ and bounding increments below the threshold by $\log b$ and the other increments by $\log(1/c_0)+o(1)$ gives

$$
\liminf_{n\to\infty}
\frac{|\{k\le n:D_{k+1}\ge b D_k\}|}{n}
\ge\frac{(\log 2)/2-\log b}{\log(1/c_0)-\log b}.
$$

At $b=51/50$ the right side exceeds $1/10$ because $32c_0>(51/50)^9$. The remaining issue for the diagonal limit is control of the long-run average of the logarithmic increments. Bounded increments and a positive frequency of large increments alone do not determine that average.

[Back to overview](README.md)
