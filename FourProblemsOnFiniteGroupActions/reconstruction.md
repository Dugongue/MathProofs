# Vertex reconstruction from equitable degree classes and runs of consecutive degrees

## Abstract

A finite simple undirected graph on at least three vertices is reconstructible if vertices of equal degree have equal numbers of neighbors in every degree class and the average length of a maximal run of consecutive degrees is at most two. In particular two equitable degree classes suffice, with no bound on the number of card types. A second criterion allows non-equitable degree partitions by controlling the number of neighbors in a union of degree classes. We use a directed graph of changes between candidate reconstructions. Its terminal components are modules by a rank argument. Strong connectivity then forces uniformity of switch sizes on the two sides of a degree coloring. For a single long run we also obtain a spectral obstruction under explicit conditions on the quotient matrix. Independently of the degrees, a cyclotomic norm argument proves reconstruction when the rank of a scalar shift of the adjacency matrix is sufficiently small.

## 1. Statements and context

Write $D_G$ for the set of degrees in $G$. A card is $G-v$ and the deck is the multiset of isomorphism types of all cards. Reconstructibility means uniqueness up to isomorphism among **all** graphs with the same deck. The degree partition is equitable if for every $d,e\in D_G$ the number $q_{de}$ of neighbors of degree $e$ of a vertex of degree $d$ is independent of the vertex.

**Theorem 1.** If the degree partition is equitable and $D_G$ has $m$ elements in $r$ maximal runs of consecutive integers with $m\le2r$, then $G$ is reconstructible. In particular this holds if no three consecutive degrees occur.

Color each degree by a value $h(d)\in\{0,1\}$, called low and high, respectively. Require $h(d)=0$ and $h(d+1)=1$ whenever both degrees occur. Such a coloring exists exactly when there are no three consecutive degrees. An isolated degree may receive either color.

**Theorem 2.** Suppose that for such a coloring the number of high neighbors of a vertex depends only on its degree, with value $b_d$. If for a single integer $\theta$ one has
$$
b_{d+1}-b_d=\theta\qquad(d,d+1\in D_G),
$$
then $G$ is reconstructible.

For two consecutive degrees the extra hypothesis is simply constancy of the high-neighbor count within each degree class. For two nonconsecutive degrees, each surviving vertex's adjacency to the deleted vertex can already be read from its card degree.

The starting point is [Zinchenko, Theorem 1.1 and Sections 3–9](https://arxiv.org/pdf/2611.13728), which treats two isomorphism types of cards. We use his switch equation, relations between the two sides, propagation and final regular extension. Here there can be many different cards in each degree class. We choose a single comparison independently at every vertex. We use neither uniqueness of alternative extensions nor transitivity on either class. Directed components and monotonicity replace the uniformity supplied by equivalent cards. A reduction by runs of degrees then handles arbitrarily many equitable classes under the degree restriction.

## 2. What the deck fixes

The edge count is the sum of card edge counts divided by $n-2$. Thus the deleted degree is known for each card and the degree multiset is known. In fact the multiset of original degrees of neighbors of each deleted vertex is known. If $n_j$ vertices have degree $j$, the deleted degree is $d$, and $m_j$ of its neighbors had degree $j$, the card has
$$
n_j-[j=d]-m_j+m_{j+1}
$$
vertices of degree $j$. Solve downwards beginning with $m_n=0$. Both hypotheses therefore pass to every graph with the same deck with identical numerical data.

Suppose $G,H$ have equal decks and are nonisomorphic. At each $i\in V(G)$ choose a matching card of $H$ and transport $H$ to $V(G)$ by a card isomorphism, matching also the missing vertices. Denote this graph by $H_i$. Write $A$ for the adjacency matrix of $G$, $a_i=Ae_i$ for column $i$, and $z_i$ for $a_i$ minus the corresponding column in $H_i$. Thus
$$
A(H_i)=A-e_i z_i^t-z_i e_i^t,\qquad z_i(i)=0,\qquad
{\bf1}^t z_i=0,\qquad k_i:=a_i^t z_i=\tfrac12 z_i^t z_i>0.       \tag{1}
$$
The $k_i$ positive entries lose a neighbor and the $k_i$ negative entries gain one. Each nonzero entry is $1$ or $-1$. For each threshold $d$, equally many vertices cross in each direction between $d$ and $d+1$, since the degree multisets agree and no degree changes by more than one.

A module is a set $S$ such that each outside vertex is adjacent to all or none of $S$.

**Lemma 3.** Two graphs with equal decks that agree except inside a common proper module $S$ are isomorphic.

**Proof.** For each $t<n$ and each graph on $t$ vertices, the induced count is known by summing over cards and dividing by $n-t$. We prove equality of the counts inside $S$ by induction on $t\le |S|$. In the total count, terms using fewer than $t$ vertices of $S$ agree. Indeed fix the outside subset. The type of the combined graph depends only on this subset and the induced type inside $S$, by the common module property. Subtraction proves the induction step, starting with the empty subset. At $t=|S|$ the two induced graphs on $S$ are isomorphic. Extend that isomorphism by the identity outside. $\square$

## 3. A closed set of changes

Suppose $S$ is a nonempty set of vertices, each low or high with indicator $h_i$ for high. For $i\in S$ assume $z_i$ is supported on $S$, positive only at high vertices and negative only at low vertices. Suppose for some $\theta$ that
$$
(A-(\theta-h_i)I)z_i=k_i e_i\qquad(i\in S).                 \tag{2}
$$
The equation is on the whole vertex set. Draw an arc $i\to j$ for $z_i(j)\ne0$.

**Lemma 4.** Under these assumptions $S=V(G)$ and the directed graph is strongly connected.

**Proof.** Take a strongly connected component $T$ with no outgoing arc to another component. On $T$ let $W$ have columns $z_i/k_i$ restricted to $T$. Write $P$ for the diagonal projection onto the high vertices of $T$. Each column of $W$ sums to zero and its positive and negative parts have mass one each. Equation (2) gives
$$
(A[T]-\theta I)W=I-WP.
$$
If $Wf=0$, then $WPf=f$ and $W(I-P)f=-f$. Set $J=2P-I$. Since the entrywise absolute value satisfies $|W|=JW$, we obtain $|W|Jf=2Jf$. The matrix $|W|/2$ is irreducible and column stochastic. The fixed space of its transpose consists only of constants by the maximum principle, hence its own fixed space has dimension one as well. Thus $\dim\ker W\le1$. Since the column sums vanish, the left kernel is exactly the span of the all-ones row.

For $x\notin T$, equation (2) gives $A[x,T]W=0$, so $T$ is a module. For any $i\in T$ the graph $H_i$ differs from $G$ only inside $T$. Lemma 3 rules out a proper $T$. Therefore $T=S=V(G)$. $\square$

## 4. Proof of Theorem 2

Let $L,U$ be the low and high sets, and write $h={\bf1}_U$. Every loss changes high to low and every gain changes low to high. The high indicator in $H_i$ is $h-z_i$. At $x\ne i$ its high-neighbor count is $b_{\deg_G x}-\theta z_i(x)$. Expanding $A(H_i)(h-z_i)$ at $x$ gives (2), with the equation at $i$ supplied by (1). This is the switch equation of [Zinchenko, Lemma 3.1](https://arxiv.org/pdf/2611.13728#page=6) in the present coloring. Lemma 4 gives strong connectivity and $\dim\ker W=1$ on the whole graph. No isolated degree can occur since it would have no incoming arc.

Assume $\theta\le0$ by complementing both graphs and interchanging low and high if necessary. The new high-neighbor count at a vertex of old degree $d$ is $|L|-1+h(d)-d+b_d$. Each consecutive pair reverses order, so the new difference is $-\theta$. All preceding conclusions apply in either orientation.

### 4.1. Uniformity without equivalent cards

Symmetry of $A$ in (2) gives
$$
(h_j-h_i)z_i^t z_j=k_j z_i(j)-k_i z_j(i).                    \tag{3}
$$
Within one side every arc is reciprocal and joins vertices with equal $k_i$. Across the sides let $v\in L$ and $w\in U$. At most one of $v\to w$ and $w\to v$ holds, since the first requires an edge of $G$ and the second a nonedge.

If $v\to w$, equation (3) gives $z_v^t z_w=k_w$. The alternate column $a_w-z_w$ is binary, so
$$
-k_v\le (a_w-z_w)^t z_v=\theta-k_w.
$$
If $w\to v$, the dot product is $k_v$, and the alternate column at $v$ vanishes at $v$, one of the negative entries of $z_w$. Hence
$$
1-k_w\le (a_v-z_v)^t z_w=1-\theta-k_v.
$$
It follows that $k_i-\theta h_i$ is nonincreasing along every arc. Strong connectivity makes it constant. Write $k_i=k$ on $L$ and $k_i=l$ on $U$. Then
$$
l-k=\theta,\qquad 1\le l\le k.                              \tag{4}
$$

For $v\in L$ let $B(v)$ be the negative support of $z_v$ and $D(v)$ its positive support. For $w\in U$ let $C(w)$ be the negative support of $z_w$ and $E(w)$ its positive support. The relations $B$ on $L$ and $E$ on $U$ are undirected regular graphs of degrees $k,l$, respectively. For $v\in L,w\in U$ put $d_{vw}=[w\in D(v)]$ and $c_{vw}=[v\in C(w)]$. These indicators are disjoint. Equation (3) becomes
$$
|B(v)\cap C(w)|+|D(v)\cap E(w)|=l d_{vw}+k c_{vw}.            \tag{5}
$$
In matrix notation, with $D=(d_{vw})$ and $C=(c_{vw})$, this is $BC+DE=lD+kC$. In particular $BC{\bf1}=kC{\bf1}$, so the number of $w$ with $v\in C(w)$ is constant on each component of $B$. It is positive there because the component must receive an arc from outside by strong connectivity, and only an arc from a high vertex can enter it.

### 4.2. Connectivity of the high relation

We first show that $\theta$ is not an eigenvalue of $A$. Suppose $Af=\theta f$ for a real vector $f$. Equation (2) forces $f$ to vanish on $L$. For $w\in U$ it yields
$$
l f(w)=\sum_{y\in E(w)}f(y).
$$
Thus $f$ is constant on each component of $E$.

For every $v\in L$, $f$ is constant on $D(v)$. To see this, put $t=z_v^tf$ and $f'=f-(t/k)z_v$. By (1) and (2), $A(H_v)f'=\theta f'$. Every $\theta$-eigenvector of $H_v$ vanishes on its low vertices by applying (2) from $H_v$ back towards $G$ at each of those vertices. The color rule and the numerical data are the same. All vertices of $D(v)$ become low in $H_v$, giving $f(x)=t/k$ on $D(v)$.

Assign to each low $v$ this common value on $D(v)$, and to high vertices their $f$-values. If $v\in C(w)$, the first term of (5) is at most $l-1$, since $v\notin B(v)$. As $k\ge l$, the second term is positive. Thus the assigned values agree along the arc $w\to v$. They already agree along arcs from $D$ and $E$. For $v'\in B(v)$ choose $w$ with $v\in C(w)$, which exists by Section 4.1. Then (5) at $(v',w)$ has positive left side. Hence $v'$ and $w$ are joined by a cross arc and their assigned values agree. This proves agreement along every arc. Strong connectivity gives a single value on $U$, necessarily zero since each low vertex has a high neighbor and $(Af)(v)=0$. Thus $f=0$.

Now extend any function $g$ constant on the components of $E$ by zero on $L$, and put $r=Wg$. On $U$ we have $r=g$ by regularity of $E$. Thus $Pr=g$ and $(A-\theta I)Wr=r-Wg=0$. Hence $Wr=0$. The map $g\mapsto r$ is injective by its high coordinates, and $\dim\ker W=1$. Consequently $E$ is connected.

For every component $X$ of $B$, left multiplication of $BC+DE=lD+kC$ by $\mathbf1_X^t$ gives
$$
\mathbf1_X^t D E=l\mathbf1_X^t D.
$$
By connectivity of $E$ the row $\mathbf1_X^t D$ is constant, and it is positive since its sum is $k|X|$.

### 4.3. Exhausting the cross pairs

We detail the propagation step adapted from [Zinchenko, Section 9](https://arxiv.org/pdf/2611.13728#page=26). Color a cross pair $(v,w)$ by $D$ or $C$ when the corresponding indicator is one. Otherwise color it $P_0$ for an edge and $Q_0$ for a nonedge. Call pairs of color $D,C$ marked. A $B$-step changes the low endpoint along $B$, and an $E$-step changes the high endpoint along $E$.

Equation (5) shows that a $B$-step from $C$ and an $E$-step from $D$ both end at marked pairs. Further, for any marked pair,
$$
(a_w-z_w)^t z_v=\theta d_{vw}-l d_{vw}-k c_{vw}=-k.
$$
Every vertex of $B(v)$ is therefore adjacent to $w$ after its switch, so no $B$-step from a marked pair ends at $Q_0$. Also
$$
(a_v-z_v)^t z_w=(1-\theta)c_{vw}-l d_{vw}-k c_{vw}
=-l+c_{vw}.
$$
This attains the smallest possible value since $v$ is one of the negative entries exactly when $c_{vw}=1$ and the column vanishes at $v$. No vertex of $E(w)$ is adjacent to $v$ after its switch. Thus no $E$-step from a marked pair ends at $P_0$.

If a $B$-step from $D$ could leave the marked set, there would be $v'\in B(v)$ with colors $D,P_0$ at $(v,w),(v',w)$. This pattern persists along any $E$-step. Indeed the first pair stays marked, and the second cannot be marked by reversibility of the $E$-step from $P_0$. The first cannot be $C$ since a $B$-step from $C$ stays marked. The second cannot be $Q_0$ since a $B$-step from a marked pair avoids $Q_0$. Connectivity of $E$ now contradicts $|D(v')|=k>0$. Thus the marked set is closed under $B$-steps. Every component of $B$ has a $D$-pair at every fixed high endpoint by the positivity of $\mathbf1_X^t D$. All cross pairs are marked.

### 4.4. A regular extension

Every low vertex has exactly $k$ high neighbors, and every high vertex has exactly $|L|-l$ low neighbors. Each high degree has a consecutive low partner, so every high vertex has $k+\theta=l$ high neighbors. Hence every high vertex has degree $|L|$. All low vertices have degree $|L|-1$ by the partner property. It follows that $B(v)$ consists of all low nonneighbors other than $v$, and $E(w)$ consists of all high neighbors of $w$.

Add a vertex $r$ joined to exactly $L$ to make a graph $F$ regular of degree $|L|$. For every old vertex $i$, replacing $r$ by $i$ in $F-i$ yields $H_i$. Indeed the alternate neighborhood is $L\setminus\{i\}$ for low $i$ and $L$ for high $i$. Thus all old-vertex deletions give $H$, while $F-r=G$. In a regular graph each card isomorphism extends to an automorphism because the surviving neighbors of the missing vertex are exactly the vertices of decreased degree. Every automorphism of $F$ fixes $r$ since its card is unique, and the other vertices are transitive. This is impossible since $r$ is adjacent to the nonempty set $L$ and misses the nonempty set $U$. This proves Theorem 2. $\square$

## 5. Proof of Theorem 1

Partition $D_G$ into maximal runs of consecutive integers. Denote both a run and its vertex set by $I$ where the meaning is clear. A change of degree by one preserves the run. For $d\in D_G$ let $q_d$ be the vector of neighbor counts in each run obtained by summing the equitable counts over that run.

Suppose deletion at $i\in I$ causes a switch across the pair $d,d+1$ when comparing with $H_i$. A vertex dropping from $d+1$ to $d$ loses precisely the neighbor $i$, and every vertex retains its run. Therefore
$$
q_{d+1}-q_d=e_I.                                          \tag{6}
$$
Every run must be served by at least one pair, by (1), and each pair can serve only one run. There are $m-r\le r$ pairs. Thus $m=2r$ and for each run $I$ there is exactly one pair $J$ serving it. This pair can belong to another run. The run containing $J$ is denoted by $\pi(I)$.

Write $J=\{d,d+1\}$ in degree notation, and let $h$ indicate vertices of degree $d+1$. Its value vector in $H_i$ is $h-z_i$ for $i\in I$. By equitability the high-neighbor count into this particular class is $q_{s,d+1}$ at degree $s$. Its change at any $x\ne i$ is $-\theta_J z_i(x)$ with $\theta_J=q_{d+1,d+1}-q_{d,d+1}$. As before this gives
$$
(A-(\theta_J-h_i)\operatorname{Id})z_i=k_i e_i,\qquad i\in I.       \tag{7}
$$
If $I\ne\pi(I)$, all $h_i=0$ on $I$. The columns $z_i$ for $i\in I$ are linearly independent by (7), yet are supported in $J$ and sum to zero individually. Thus $|I|\le |J|-1<|\pi(I)|$ in vertex counts. In particular a run of largest vertex count must satisfy $I=\pi(I)$.

For such a fixed run, $J\subseteq I$. Apply Lemma 4 just to the vertices $S=J$, using (7) at all of them. Thus the pair $J$ must be the whole graph. Theorem 2 applies, a contradiction. $\square$

**Refinement.** The same proof works if we begin with the maximal runs and iteratively split them. At any stage all switches stay inside the current blocks. Recompute $q_d$ by summing into the current blocks. Split a block between $d$ and $d+1$ whenever $q_{d+1}-q_d$ is not a coordinate unit vector. Equation (6) rules out switches across this cut, preserving the induction. The argument applies as soon as the number of blocks reaches $m/2$. In fact it suffices that one block of largest vertex count has at most one serving pair, since zero such pairs contradict (1) and the argument with (7) needs uniqueness only for this block.

## 6. A spectral obstruction for a single long run

For this section suppose that the degree partition is equitable and that the degrees form a single run of length $m\ge5$. Index the classes in increasing order by $1,\ldots,m$. Let $Q$ be their neighbor-count matrix, $n_j$ the size of class $j$, and $N=\operatorname{diag}(n_j)$. Use row vectors $\delta_s=e_{s+1}^t-e_s^t$ in class coordinates and let $F_{jt}=[j>t]$ for $1\le t<m$. Put
$$
T_{st}=(\delta_s Q F)_t,\qquad
b=\min_{1\le s<m}(n_s+n_{s+1}).
$$

**Theorem 5.** Suppose every off-diagonal entry of $T$ lies outside $\{0,1\}$. If $G$ is not reconstructible, there are integers $C_t$ and $\lambda$ with
$$
T_{st}=C_t+\lambda[s=t],\qquad
\operatorname{rank}(A-\lambda I)\le 2(b-1).
$$
In particular the multiplicity of the integer eigenvalue $\lambda$ is at least
$$
n-2\left\lfloor\frac{n}{\lfloor m/2\rfloor}\right\rfloor+2.
$$

**Proof.** Keep the aligned comparisons (1). For each vertex $i$ let $j(i)$ be its class. Split $z_i$ into columns $z_{it}$ by retaining just vertices crossing between classes $t$ and $t+1$. Write $Z_i$ for this matrix of columns. Their supports are disjoint. Each column has $k_{it}$ positive and $k_{it}$ negative entries, possibly zero of each. Write $k(i)$ for the column of these counts and $K_i$ for the corresponding diagonal matrix. Let $f_i$ be row $j(i)$ of $F$.

The indicator of vertices above threshold $t$ changes by $-z_{it}$. Its neighbor-count vector at vertices other than $i$ changes by $-\sum_s T_{st} z_{is}$, by equitability. Expanding the adjacency action as in (2), and using $a_i^t z_{it}=k_{it}$ at $i$, gives
$$
A Z_i=Z_i M_i+e_i k(i)^t,\qquad
M_i=T-\mathbf1 f_i.                                         \tag{8}
$$
Since $Z_i^t Z_i=2K_i$ and $Z_i^t e_i=0$, the matrix $K_i M_i$ is symmetric. Thus for $s\ne t$,
$$
k_{is}(T_{st}-f_{it})=k_{it}(T_{ts}-f_{is}).                \tag{9}
$$
Some $k_{is}$ is positive by (1), so the hypothesis forces every $k_{it}$ to be positive.

Compare a vertex $i$ in class $t$ with a vertex $j$ in class $t+1$. Only column $t$ changes in $M_i$ on passing to $M_j$. From (9) on indices other than $t$, the ratio $k_{js}/k_{is}$ is the same for every $s\ne t$. Applying (9) to $s,t$ now shows that $(T_{st}-1)/T_{st}$ is independent of $s\ne t$. Hence $T_{st}=C_t$ off the diagonal of column $t$. Set $\lambda_s=T_{ss}-C_s$.

Since $\delta_s F=e_s^t$ and $\delta_s Q\mathbf1=1$ by consecutive degrees, there is one row $v$ with
$$
\delta_s Q=v+\lambda_s\delta_s\qquad(1\le s<m).
$$
Indeed these differences after subtracting $\lambda_s\delta_s$ agree on every column of $F$ and on $\mathbf1$, together a basis. Counting edges between classes makes $Q N^{-1}$ symmetric. Thus
$$
v N^{-1}(\delta_t^t-\delta_s^t)
=(\lambda_t-\lambda_s)\delta_s N^{-1}\delta_t^t.
$$
For $|s-t|>1$ the right side vanishes. The graph on the $m-1\ge4$ indices joining nonconsecutive distinct indices is connected, so $v N^{-1}\delta_t^t$ is constant. For consecutive indices the scalar $\delta_s N^{-1}\delta_t^t$ is nonzero. Therefore all $\lambda_s$ equal a single integer $\lambda$.

By (9) there is a nonzero scalar $c_i$ with $k_{it}=c_i(C_t-f_{it})$ for every $t$. Equation (8) becomes
$$
(A-\lambda I)z_{it}=(C_t-f_{it})(z_i+c_i e_i).
$$
Let $R$ have columns $z_i+c_i e_i$ over all vertices. For each fixed $t$ the columns $z_{it}$ lie in the sum-zero space on classes $t,t+1$. Since $C_t-f_{it}\ne0$, this gives $\operatorname{rank}R\le b-1$. Summing over $t$ shows that $(A-\lambda I)z_i$ lies in the column space of $R$. Consequently every $(A-\lambda I)c_i e_i$ belongs to the sum of the column spaces of $(A-\lambda I)R$ and $R$. This yields the asserted rank bound. Taking disjoint adjacent pairs of classes gives $b\le\lfloor n/\lfloor m/2\rfloor\rfloor$, proving the multiplicity estimate. $\square$

There is a useful alternative to the off-diagonal assumption. For each $1\le j\le m$ draw a directed graph on the thresholds, with $s\to t$ for $s\ne t$ and $T_{st}\ne[j>t]$. By (9) the positive support is closed under its arcs. Strong connectivity for every $j$ forces every threshold active at every deletion. In that case $T_{st}=0$ is impossible off diagonal, since (9) in class $1$ would imply $T_{ts}=0$, and in a class between the two thresholds only one of the two entries would be shifted by one. The same argument starting at class $m$ excludes $T_{st}=1$. Thus Theorem 5 applies whenever all these directed graphs are strongly connected.

## 7. Ordered anchors for low shifted rank

We give a separate criterion that turns the rank obstruction into a positive result. Repeated columns are allowed.

**Theorem 6.** Suppose $A-\lambda I$ has real rank $r\ge1$ and no column occurs more than $M$ times. Put $N=n-r$. If for some prime $p>M$ one has
$$
N\ge3,\qquad M<N,\qquad p^{N/(p-1)}>2n^r,
$$
then $G$ is reconstructible.

**Proof.** Fix an ordered $r$-tuple of distinct vertices on which the shifted principal matrix $B$ is invertible. Such a tuple exists since the sum of principal minors of order $r$ is the product of the nonzero eigenvalues. Call any ordered tuple inducing this same $B$ an anchor. The pattern of an outside vertex is the binary column of its adjacencies to the ordered tuple.

For each anchor in $G$ the shifted matrix on outside vertices is
$$
Y^t B^{-1}Y,
$$
with $Y$ the matrix of patterns, by the zero Schur complement. The formula holds at every corresponding anchor in any graph with the same deck. Indeed any violation involves an anchor and at most two outside vertices, a proper induced subgraph. The induced counts from Lemma 3 detect even a single violation and guarantee at least one anchor in the other graph. Thus rank $r$ itself is forced whenever $r\le n-3$. The same argument for rank zero is immediate from the entries.

Repeated patterns at an anchor give identical shifted columns by the formula. Hence pattern multiplicities are at most $M$. When $M\le N-2$, a violation in another reconstruction would already appear on the anchor and $M+1$ outside vertices. The case $M=N-1$ cannot satisfy the inequality, since $p\ge N$ and $x^{1/(x-1)}$ decreases for $x>1$, giving $p^{N/(p-1)}\le N^{N/(N-1)}\le2N$ for $N\ge3$.

Suppose $H$ has the same deck and is nonisomorphic. For each pattern $a$ introduce a variable $x_a$. Form the homogeneous integer polynomial
$$
F(x)=\sum_{u\text{ anchor in }G}\prod_a x_a^{m_u(a)}
-\sum_{u\text{ anchor in }H}\prod_a x_a^{m_u(a)},
$$
where $m_u(a)$ is the multiplicity at anchor $u$. Its degree is $N$. No monomial can occur on both sides, since the pattern multiset determines every remaining entry by the formula. Thus $F\ne0$ and its coefficient absolute sum is at most $2n^r$.

We have $F(x+\mathbf1)=F(x)$. Indeed for any pattern multiplicities $j_a$ with $\sum_a j_a<N$, the coefficient after translation is the difference between the sums of $\prod_a\binom{m_u(a)}{j_a}$ over anchors. This counts an ordered anchor with a selected outside subset of the prescribed pattern multiplicities. It is determined by induced counts on $r+\sum_a j_a<n$ vertices, by counting the choices within each induced type. All coefficients below degree $N$ therefore vanish. The top degree is unchanged.

Let $\zeta$ be a primitive $p$th root of unity. Since the degree in each variable is at most $M<p$, repeated univariate interpolation gives an assignment $\xi$ of $p$th roots of unity with $F(\xi)\ne0$. Translation invariance gives $F(\xi)=F(\xi-\mathbf1)$. Every coordinate of $\xi-\mathbf1$ is divisible by $\zeta-1$ in $\mathbb Z[\zeta]$, so this value is divisible by $(\zeta-1)^N$. Its nonzero integer norm has absolute value at least $p^N$, since $\prod_{j=1}^{p-1}(1-\zeta^j)=p$. Each of its $p-1$ conjugates has absolute value at most $2n^r$ by the coefficient bound. This contradicts the hypothesis. $\square$

For $\lambda\notin\{0,-1\}$ the columns are distinct by inspecting the two diagonal positions. They are also distinct for all shifts in graphs without twins, where twins are distinct vertices with identical adjacencies to every vertex outside the pair. Thus in Theorem 5, if $R=2(b-1)$ satisfies $n-R\ge3$ and $2^{n-R}>2n^R$, every twin-free graph under its assumptions is reconstructible by taking $p=2$. The same holds without the twin condition when the forced shift is neither $0$ nor $-1$. For bounded twin multiplicities Theorem 6 applies with a fixed larger prime and the corresponding inequality.

## 8. A rank bound without a multiplicity assumption

**Lemma 7.** Suppose $r=\operatorname{rank}(A-\lambda I)\le n-3$ and $G$ is not reconstructible. If the maximum multiplicity of a shifted column is $M$, every multiplicity $1,\ldots,M$ occurs. In particular $M(M+1)/2\le n$.

**Proof.** The case $M=1$ is immediate, and rank zero is reconstructible. Suppose $M\ge2$. The shift must be $0$ or $-1$. Group the vertices into classes of identical columns of $A-\lambda I$. The symmetric matrix is constant on each rectangle of two classes, including a class paired with itself. Compress it to the matrix on one representative of each class, and record the class sizes as weights. The compressed matrix has distinct columns. Together with the weights it determines the graph by expansion.

A second reconstruction $H$ also has a repeated column. Indeed use an anchor from Theorem 6. The equal columns cannot both belong to its nonsingular principal matrix. Their equality on the anchor is witnessed on at most $r+2<n$ vertices, so an induced copy occurs in $H$. Equality on the anchor implies equality everywhere because the anchor rows span, as proved by the Schur complement argument in Theorem 6.

Deleting a vertex in a class of size at least two keeps the same compressed matrix and decreases one weight by one. At least one representative of every class remains, preserving every distinction between columns. Deleting a singleton strictly reduces the number of classes, since previously equal columns stay equal after restriction. Hence the maximum number of classes in a card is the original number for both reconstructions. The subdeck achieving this maximum consists exactly of deletions from nonsingletons.

Let $W$ be its size and $c_j$ the original number of classes of weight $j$. We have $c_1=n-W$. The number of weight-one classes summed over this subdeck is $Wc_1+2c_2$. For $j\ge2$ the corresponding sum for weight $j$ is
$$
(W-j)c_j+(j+1)c_{j+1}.
$$
Thus both graphs have the same multiset of weights.

For any occurring $j\ge2$, choose a card decreasing a weight $j$ in $G$ and identify it with a matching card in $H$. Under the resulting identification of the compressed matrices, both full graphs are obtained by increasing one weight, necessarily a weight $j-1$ in the card since the final weight multisets agree. They must increase different entries or the two full graphs would be isomorphic. The entry increased on the $H$ side therefore already has weight $j-1$ in $G$. This proves the lemma by descent. $\square$

**Theorem 8.** For each $\varepsilon>0$ and all sufficiently large $n$, any graph for which some real $\lambda$ satisfies
$$
\operatorname{rank}(A-\lambda I)\le
\left(\frac{1}{2\sqrt2}-\varepsilon\right)\sqrt n
$$
is reconstructible.

**Proof.** Assume a counterexample. By Lemma 7, $M\le\sqrt{2n}$. By the prime number theorem there is a prime $p>\sqrt{2n}$ with $p=(1+o(1))\sqrt{2n}$. With $r$ the shifted rank,
$$
\log\big(p^{(n-r)/(p-1)}\big)
=\left(\frac{1}{2\sqrt2}+o(1)\right)\sqrt n\log n
>\log(2n^r).
$$
Also $n-r\ge3$ and $M<n-r$. Theorem 6 gives a contradiction. $\square$

For an explicit sufficient condition at finite $n$, one can use Theorem 6 with $M$ replaced by $\lfloor(\sqrt{8n+1}-1)/2\rfloor$, by Lemma 7. In particular no restriction on repeated neighborhoods is needed. The result applies to the ordinary adjacency rank by taking $\lambda=0$.

## 9. Scope

There is no bound on the number of card types in Theorem 1. For instance take disjoint cycles of distinct even lengths at least four. Use one low vertex and one high vertex for each cycle vertex, matched across the two copies. In the low copy put a perfect matching, and in the high copy keep the cycles. Low and high degrees are two and three with equitable counts. After deleting a low vertex, the remaining degree-three vertices induce the other cycles and a path whose order identifies the cycle of its former mate. This yields arbitrarily many distinct cards.

The argument does not cover arbitrary graphs with only degrees $d,d+1$. If the high-neighbor counts vary within a degree class, the change of that count need not be the fixed scalar multiple of $z_i(x)$ needed in (2). With three consecutive degrees a middle vertex can either gain or lose a neighbor and there need not be a common low/high sign assignment for the columns. Equation (6) still holds for equitable partitions, but the number of consecutive pairs may exceed the number of runs, so the unique serving pair argument no longer follows. Theorem 5 gives necessary conditions in one such regime. It leaves open both the case of smaller active threshold sets and the exceptional matrices meeting its spectral conditions. The general reconstruction conjecture remains unresolved by these arguments.
