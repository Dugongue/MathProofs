# Substitution at the minimal graph spectrum

We give a direct proof of the complete-join identity at every pointwise minimal spectral point. More generally, arbitrary graph substitutions at such a point are exactly weighted evaluations of the outer graph. We also prove a comparison for overlapping families of subgraphs. The proof uses only code expansion, compactness, and the usual spectral formula for Shannon capacity.

## Why a separate proof is useful

The right-hand comparison in [Vrana, *Probabilistic refinement of the asymptotic spectrum of graphs*, arXiv version 1, Lemma 3.9, equation (48)](https://arxiv.org/pdf/1903.01857v1#page=10) fails for a finite type class. Take outer graph $K_2$, inner graphs $E_2$ and $E_1$ where $E_j$ is the edgeless graph of order $j$, and length three with one occurrence of each letter $0,1,*$. The letters $0,1$ come from $E_2$. In the middle graph the three words

$$
01*,\qquad *01,\qquad 1*0
$$

are pairwise distinguished, each pair having a coordinate with opposite binary letters. The proposed upper graph is $K_3\boxtimes E_2$ with the further singleton factor suppressed. The outer type gives the three positions of the star, and the binary inner type gives two orders. The upper graph has independence number two. Thus no map preserving distinct nonadjacent pairs can give that comparison. This observation concerns the displayed finite inequality. It does not refute the asymptotic join identity in Proposition 4.3.

For related prior work on independent blow-ups and minimal spectral points see [Okechukwu, *Independent blow-ups and the asymptotic spectrum of graphs*](https://hexagonmath.org/2612.03806v1). We give the proof here without assuming any join or blow-up identity.

## Notation and isolation

Graphs are finite and nonempty unless specified. Juxtaposition is strong product, $+$ is disjoint union, and a positive integer coefficient denotes disjoint copies. A spectral point $\phi$ is nonnegative, normalized to one at the singleton, additive on disjoint unions, multiplicative on strong products and monotone for maps preserving distinct nonadjacent pairs. Write $\Delta$ for their compact space with pointwise convergence. Indeed the defining conditions are closed and $1\le\phi(G)\le |V(G)|$. A point is minimal if no different point is coordinatewise below it.

By [Zuiddam's graph spectrum duality](https://arxiv.org/abs/1807.00169),

$$
\Theta(G)=\lim_{j\to\infty}\alpha(G^j)^{1/j}=\min_{\phi\in\Delta}\phi(G),
$$

where $\alpha$ is independence number. The minimum can be attained at a minimal point. Over the compact minimizer set minimize a uniformly convergent positive weighted sum of all graph evaluations divided by their orders, one term per isomorphism class, with weights $2^{-i}$ for $i\ge1$. A strictly smaller point would still be a minimizer of $G$ and would decrease this sum.

**Isolation lemma.** For a minimal $\psi$,

$$
\psi(A)=\sup_X\frac{\Theta(AX)}{\psi(X)}.
\tag{1}
$$

Indeed the right side is at most $\psi(A)$. Fix $0<\varepsilon<1$. In a neighborhood $U$ of $\psi$, $\phi(A)>(1-\varepsilon)\psi(A)$. Every point outside $U$ exceeds $\psi$ on some graph, so by compactness there are $F_1,\ldots,F_l$ and $\gamma>1$ such that each point outside has $\phi(F_i)>\gamma\psi(F_i)$ for some $i$. Choose an integer $c$ with $c/(c+l)>1-\varepsilon$, then $q$ with $\gamma^q>2(c+l)\psi(A)$. For sufficiently large integer $M$ set

$$
X=E_{cM}+\sum_i\left\lfloor M/\psi(F_i)^q\right\rfloor F_i^q .
$$

Then $\psi(X)\le(c+l)M$ and $\phi(X)\ge cM$ everywhere. Outside $U$ the floor is at least half its argument for the selected term, so $\phi(X)>(c+l)M\psi(A)$. Inside $U$, $\phi(AX)>(1-\varepsilon)^2\psi(A)\psi(X)$. Taking the minimum and letting $\varepsilon$ decrease proves (1).

## Weighted graphs and a general packing inequality

Write $F[d]$ for the substitution of an independent set of $d_v\ge1$ twins at each vertex $v$ of $F$. Across different classes put all edges exactly when the base vertices are adjacent. For any $X$ and $j\ge1$,

$$
\alpha(F[d]^jX)=
\max_{C\text{ independent in }F^j X}
\sum_{(v_1,\ldots,v_j,x)\in C}\prod_i d_{v_i}.
\tag{2}
$$

Expand every selected word in all twin choices for one direction. Conversely choose one uniform twin for each vertex in each coordinate independently. A code restricted to these choices projects injectively to a code in $F^jX$. Its expected weight is the size of the original code by cancellation of the selection probabilities.

Suppose a graph $Z$ contains an induced subgraph $H_v$ for each $v$ of $F$, with $H_v,H_w$ disjoint and anticomplete whenever $v,w$ are distinct nonneighbors. The other subgraphs may overlap.

**Packing inequality.** For any minimal $\psi$ and any positive integer vector $d$,

$$
\psi(Z)\ \ge\ \psi(F[d])\min_v\frac{\psi(H_v)}{d_v}.
\tag{3}
$$

In fact take a code attaining (2). In $Z^j X$ replace each codeword by the entire induced product $\prod_i H_{v_i}$ at its $X$ coordinate. These copies are disjoint and anticomplete because the original codewords are distinguished in some coordinate. Hence for every spectral point $\phi$,

$$
\phi(Z)^j\phi(X)\ \ge\
\sum_{(v_1,\ldots,v_j,x)\in C}\prod_i\phi(H_{v_i})
\ \ge\ \alpha(F[d]^jX)\left(\min_v\frac{\phi(H_v)}{d_v}\right)^j.
$$

Take $\phi=\psi$, replace $X$ by $X^j$ and take root limits, then apply (1) to $F[d]$. This proves (3).

## Exact substitution

Let $Y=F(H_v)$ denote the ordinary substitution with separate copies of $H_v$ and all edges between classes adjacent in $F$. For every minimal $\psi$,

$$
\min_v \frac{\psi(H_v)}{d_v}
\ \le\ \frac{\psi(Y)}{\psi(F[d])}
\ \le\ \max_v \frac{\psi(H_v)}{d_v}.
\tag{4}
$$

The first inequality is (3). For the second, put $P=\prod_v H_v$ and take $Z=F[d]P$. For each vertex $(v,h)$ of $Y$, use the subgraph of $Z$ in which the first coordinate is any of the $d_v$ twins at $v$, the $H_v$ coordinate is $h$, and all other factors of $P$ are free. Its value is

$$
d_v\psi(P)/\psi(H_v).
$$

If two vertices of $Y$ are distinguished in their outer letters, so are the entire corresponding subgraphs by their first coordinates. If distinguished within a single inner graph, they are distinguished in the corresponding fixed coordinate of $P$. Thus (3) with outer graph $Y$ and all multiplicities one gives

$$
\psi(F[d])\psi(P)\ge\psi(Y)\min_v d_v\psi(P)/\psi(H_v).
$$

Canceling gives the upper bound. The construction uses the distinguishing coordinate of a given pair directly, without reordering the letters in two different words.

Taking $d_v=\lceil L\psi(H_v)\rceil$ gives

$$
\psi(Y)=\lim_{L\to\infty}\frac{\psi(F[d])}{L},
$$

since the right-hand approximant lies between $\psi(Y)$ and $(1+1/L)\psi(Y)$ for positive integers $L$. In particular the value depends only on the inner values and the outer graph.

For a constant inner graph $H$ put all $d_v=1$ in (4). This proves $\psi(F(H))=\psi(F)\psi(H)$ for the lexicographic product, including independent blow-ups. For $F$ complete, $F[d]$ has value $\max_v d_v$ at every spectral point. Indeed a largest independent class gives the lower bound and mapping each class injectively into that same set gives the upper bound. Hence

$$
\psi\left(\bigvee_v H_v\right)=\max_v\psi(H_v)
$$

for every minimal point, where $\bigvee$ denotes complete join.

## Which comparisons follow

Capacity comparisons can use minimal points throughout, including the minimization for an entire sum or product with an auxiliary graph. For example, for positive integer $r$ and nonempty graphs $G,H,X$,

$$
\Theta((G\vee H)^r X)
=\min_{\psi\text{ minimal}}\max(\psi(G),\psi(H))^r\psi(X).
$$

This formula does not exchange minimum and maximum. It does not require that the minimal points form a closed set. For comparison, (3) with $F[d]$ replaced by the operational quantity $\sup_X\Theta(F[d]X)/\phi(X)$ holds at every point by the same expansion. The step identifying this operational quantity with $\phi(F[d])$ used minimality. No full-spectrum join identity is assumed or claimed here.
