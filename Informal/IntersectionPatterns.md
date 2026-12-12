# Deterministic communication from the number of distinct intersections

## Abstract

Let Alice and Bob choose sets from two public finite families. If their intersection can have only $N$ distinct values, they can determine it publicly with at most
$$
\tfrac12(\log_2 N)^2+O(\log_2(N+1))
$$
bits. The proof counts whole intersections, even when many individual elements can occur together. It keeps a public set of coordinates known to belong to Bob and postpones their decoding until the end. We apply the result to Boolean matrices factored over the reals. If each cell has at most $k$ active terms in a width-$m$ factorization, the communication cost is $O(k^2\log^2(1+m/k))$ for $1\le k\le m$. In particular, for fixed positive $k$ and polynomial width in the real rank $r$, this gives $O(\log^2(2r))$ bits. The exponent two is optimal even for $k=1$ and $m=r$.

## 1. What is being counted?

Let $X,Y$ be finite nonempty input sets. Both parties know the entire problem instance, including maps $x\mapsto A_x$ and $y\mapsto B_y$ to the subsets of a common finite ground set $I$. Alice knows $x$, Bob knows $y$, and local computation is free. All protocols are deterministic and use binary communication in the worst case. Public output means that the transcript determines the answer.

Write
$$
F(x,y)=A_x\cap B_y,\quad
\mathcal F_0=\{F(x,y):x\in X,\ y\in Y\},\quad N=|\mathcal F_0|.
$$
All logarithms are to base two. Set
$$
L=\lceil\log(N+1)\rceil,\qquad H(N)=L(L+3)/2.
$$

**Theorem 1.** After at most $H(N)$ bits Alice knows $F(x,y)$. At most $\lceil\log N\rceil$ additional bits make the full intersection public. If the desired output is any public Boolean function of the intersection, one additional bit suffices.

For graph cliques versus independent sets the intersection has size at most one. The classical protocol of Yannakakis uses neighborhood sizes to halve the number of possible common vertices. See [Göös, §3.1](https://ic-people.epfl.ch/~goos/thesis.pdf#page=56) for background. A difficulty with larger intersections is that two labels can occur together. Our proof uses an inclusion-maximal label on Bob's side and retains all its coordinates for later decoding.

## 2. Proof of Theorem 1

Fix public orders on every finite family used to break ties. At each stage the transcript defines a rectangle $U\times V\subseteq X\times Y$ of possible inputs. Indeed, a message by one party restricts only that party's input among those still possible. We consider reachable transcripts, so both sides are nonempty.

Maintain a public $W\subseteq I$, initially empty, such that
$$
W\subseteq B_y\quad\text{for every }y\in V.
$$
All intersections contained in $W$ can be left for the end. The current family of unresolved labels is
$$
\mathcal F=\{F(x,y):x\in U,\ y\in V,\ F(x,y)\nsubseteq W\},\qquad n=|\mathcal F|.
$$
If $n=0$, Alice computes $A_x\cap W$. This is the answer because $A_x\cap B_y\subseteq W\subseteq B_y$. We show that when $n>0$, one round costing at most $1+\lceil\log(n+1)\rceil$ reduces $n$ to at most $\lfloor n/2\rfloor$.

**Public deletion of rows.** For $D\subseteq U$ and $S\in\mathcal F$, put
$$
\Gamma_D(S)=\{T\in\mathcal F \mid \exists z\in D,\ S\cup T\subseteq A_z\}.
$$
Start with $D=U$. If some $S\in\mathcal F$ has
$1\le |\Gamma_D(S)|\le n/2$, choose the first such $S$. Record the pair
$$
(S,D_S),\qquad D_S=\{z\in D:S\subseteq A_z\},
$$
and delete $D_S$ from $D$. Repeat until no such $S$ exists, keeping $\mathcal F$ and $n$ fixed throughout. Each deletion removes a nonempty block, and a chosen label can never be chosen again. The deleted blocks and the final set $D_*$ partition $U$. All of this is computable from the transcript. In particular, Alice can name a deleted block by its single label, irrespective of how many earlier deletions took place.

**If Alice's row was deleted**, she sends a flag and the label $S$ of its block. Restrict $U$ to $D_S$, with no change to $V,W$. Every remaining unresolved label $T$ is realized on some row in $D_S$, so it belongs to $\Gamma_D(S)$ for the set $D$ just before this deletion. There are at most $\lfloor n/2\rfloor$ such labels.

**If Alice's row survived**, she sends the other flag. Set $U=D_*$ for this branch. Bob considers the labels $S\in\mathcal F$ for which $S\subseteq B_y$ and $S\subseteq A_z$ for some $z\in D_*$. If none exists, he sends a special symbol. Every input consistent with that symbol has intersection contained in $W$, since an unresolved intersection would itself be an eligible label. This ends the search.

Otherwise Bob sends an inclusion-maximal eligible $S$. Restrict $V$ to the columns giving this message and enlarge $W$ to $W\cup S$. This preserves the invariant. Also $S\in\Gamma_{D_*}(S)$, so the stopping rule gives
$$
|\Gamma_{D_*}(S)|>n/2.
$$
We claim that every label in this neighborhood is now resolved or impossible. Indeed, let $T\in\Gamma_{D_*}(S)$ occur at a surviving input $(x',y')$. There is a row $z\in D_*$ with $S\cup T\subseteq A_z$. Since $y'$ sent $S$ and realizes $T$, we have $S\cup T\subseteq B_{y'}$. Hence
$$
P=F(z,y')\supseteq S\cup T.
$$
The crossed input $(z,y')$ belonged to the rectangle at the start of the round. Moreover $S$ was unresolved there, so $P$ was unresolved as well. Thus $P\in\mathcal F$ and it was eligible for column $y'$. Maximality of $S$ forces $P=S$. In particular $T\subseteq S$, as claimed. The new unresolved labels therefore lie outside $\Gamma_{D_*}(S)$, leaving fewer than $n/2$.

**Cost.** Each round sends one flag and a name from an alphabet of at most $n+1$ symbols. Enlarging $W$ and restricting the rectangle never creates a new unresolved label. Initially $n\le N<2^L$. After $j$ rounds, $n<2^{L-j}$, so the next name costs at most $L-j$ bits. There are at most $L$ rounds, costing in total
$$
\sum_{i=1}^{L}(1+i)=H(N).
$$
Alice now knows the answer. She can send its index in $\mathcal F_0$ or the requested Boolean value. This proves Theorem 1. $\square$

## 3. Local rank and signed factorizations

For a Boolean matrix $M$ on $X\times Y$, write $D(M)$ for its deterministic communication cost with public output. A rectangle is any product of subsets of the two input sets.

**Theorem 2.** Suppose every nonempty rectangle on which $F$ is constant has real matrix rank at most $q$ when restricted from $M$. Then
$$
D(M)\le H(N)+\lceil\log N\rceil+q+1.
$$

**Proof.** Run Theorem 1 with public output. Each terminal transcript leaves a rectangle of constant intersection. On its submatrix choose a public basis of $d\le q$ columns. Alice sends the $d$ entries of her row on those columns, each a single bit. Bob's column is a publicly specified real linear combination of those basis columns. He evaluates that combination on the bits received and sends the resulting Boolean entry. This also works with an empty basis for the zero matrix. $\square$

Now let $M=AB$, where $A\in\mathbb R^{X\times I}$, $B\in\mathbb R^{I\times Y}$ and $|I|=m$. Define
$$
A_x=\{i:A_{xi}\ne0\},\qquad B_y=\{i:B_{iy}\ne0\}.
$$
Thus the intersection is the exact set of active terms in a matrix entry. On a rectangle with constant intersection $S$, the restricted product can be taken through $S$ alone. Its rank is at most $|S|$, even with negative entries and cancellation.

**Corollary 3.** If $|F(x,y)|\le k$ throughout and $0\le k\le m$, put
$$
P=\sum_{j=0}^{k}\binom mj .
$$
Then
$$
D(M)\le H(N)+\lceil\log N\rceil+k+1
\le H(P)+\lceil\log P\rceil+k+1.
$$
The case $k=0$ is the constant zero matrix. For $k\ge1$, take $t=k/m$. Since $t^k P\le(1+t)^m\le\exp(k)$, we obtain $P\le(\mathrm e m/k)^k$. Consequently
$$
D(M)=O\!\left(k^2\log^2(1+m/k)\right).
$$
This counts the distinct supports jointly and incurs no separate search for every size.

For a rank-$r$ matrix with $r\ge1$, if $m\le(r+1)^a$ for fixed $a$ and $k$ is bounded by a polynomial in $\log(2r)$, the cost is polynomial in $\log(2r)$. A fixed $k$ gives the quadratic logarithmic bound. Theorem 2 also applies with arbitrarily large supports if the number of support patterns and the ranks on constant-pattern rectangles are small enough.

## 4. A reformulation and a sharp example

Given a finite list of rectangles, the pattern of a cell is the set of indices of rectangles containing it. Define $p(M)$ as the least number of distinct realized patterns among lists for which the pattern determines $M$. Such a list always exists, for instance by using single cells.

**Corollary 4.** For every nonempty Boolean matrix of real rank $r$,
$$
r\le p(M)\le 2^{D(M)},\qquad D(M)\le H(p(M))+1.
$$

**Proof.** If rectangle $i$ is $U_i\times V_i$, its membership test is the conjunction of $x\in U_i$ and $y\in V_i$. Patterns are therefore intersections, and the Boolean-output version of Theorem 1 gives the last bound. The leaves of a depth-$D(M)$ protocol form a partition into at most $2^{D(M)}$ monochromatic rectangles, giving the middle bound.

For the rank inequality take a minimizing list and let $g(S)$ be the entry of $M$ on realized pattern $S$. In increasing order of cardinality define
$$
c_S=g(S)-\sum_{T\subsetneq S}c_T,
$$
where the sum ranges only over realized patterns. At each cell of pattern $S$, the sum of $c_T$ over realized $T\subseteq S$ equals $g(S)$. For each $T$ the event $T\subseteq S$ is membership in the intersection of rectangles indexed by $T$, with the empty intersection interpreted as the whole matrix. This event has indicator matrix of rank at most one. Summing the $p(M)$ weighted indicators proves the claim. $\square$

It follows that the general log-rank conjecture is equivalent to the assertion that $p(M)\le 2^{(\log(2r))^{O(1)}}$ uniformly for $r\ge1$. The preceding arguments give no such estimate from real rank alone. For a recent account of bounds in the unrestricted setting see [Song and Zhang, §1](https://hexagonmath.org/pdf/2612.01226v1#page=2).

**Sharpness in the logarithmic exponent.** For a simple graph on $m$ vertices, let $X$ be all cliques and $Y$ all independent sets. The matrix of nonempty intersection is the ordinary product of their vertex incidence matrices, since each intersection has at most one vertex. Both sides contain all singletons, so the matrix contains an $m\times m$ identity submatrix. Thus $r=m$, $k=1$, and at most $m+1$ patterns occur. [Pabbaraju, Corollary 1.1](https://arxiv.org/pdf/2608.02533#page=5) gives a graph family with co-nondeterministic communication complexity $\Omega(\log^2 m)$ for this problem. This also lower-bounds deterministic complexity, since the zero leaves of a deterministic protocol give a zero-rectangle cover. Consequently neither Theorem 1's quadratic dependence on the logarithm of the pattern count nor the fixed-overlap quadratic logarithmic bound can be improved in order in general.
