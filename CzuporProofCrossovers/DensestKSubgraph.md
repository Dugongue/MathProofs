# Permutation overlap and capped quartics from Densest k-Subgraph

Ábel Czupor proves that for some fixed rational $\varepsilon>0$, it is NP-hard to distinguish $\operatorname{OPT}(G,k)\ge t$ from $\operatorname{OPT}(G,k)<t/(1+\varepsilon)$ on simple unweighted graphs, where $\operatorname{OPT}$ counts edges induced by the best set of exactly $k$ vertices and $t\ge 1$ is integral. Czupor’s release includes a Lean proof of this gap theorem. The consequences below are proved in prose. [Czupor, Constant-factor NP-hardness for Densest k-Subgraph](https://czupor.me/research/densest-k-subgraph/)

## Permutation overlap

Let $A_G$ be the adjacency matrix of an $n$-vertex graph $G$, and let $A_H$ be that of a $k$-clique padded by $n-k$ isolated vertices. For permutation matrices $P$,

$$
\begin{aligned}
\max_P\langle A_G, P A_H P^{\mathsf T}\rangle_F &=2\operatorname{OPT}(G,k),\\
\min_P\|A_G-P A_H P^{\mathsf T}\|_F^2 &=2\bigl(|E(G)|+\tbinom{k}{2}-2\operatorname{OPT}(G,k)\bigr).
\end{aligned}
$$

Indeed, $P$ maps the padded clique onto a clique on some $k$-set, every such set occurs, and each induced edge counts twice in the inner product. The distance identity follows by expanding the square. The first equation carries Czupor’s promise to the overlap problem with threshold $2t$ and the same factor $1+\varepsilon$. The second gives an additive squared-distance transformation under simultaneous row and column permutation. This clique-template representation is the usual Densest k-Subgraph specialization of MaxQAP. [MaxQAP specialization](https://www.csc.kth.se/~rajsekar/papers/maxqap.pdf#page=2)

## A fixed sign margin on a quadratic cone

**Theorem.** There is a fixed rational $\eta>0$ for which the following promise problem is NP-hard. Given a rational quartic $P$ in $(a,b)\in\mathbb R^n\times\mathbb R^n$ and $1\le k\le n$, put $R=\sum_i(a_i^2+b_i^2)$ and restrict to the cone $k(a_i^2+b_i^2)\le R$ for every $i$. Distinguish existence of a nonzero point with $P\le-\eta R^2$ from $P\ge\eta R^2$ throughout the cone. The problem is NP-hard even when each entry of the fully symmetric tensor with all index multiplicities even equals $1$.

**Proof.** Define
$$
B=3R^2-2\sum_i(a_i^4+b_i^4),
\qquad h_G=\sum_{\{i,j\}\in E(G)}a_i b_i a_j b_j.
$$
The coefficient of each fourth power in $B$ is $1$, and the coefficient of every monomial $u^2v^2$ for distinct variables is $6$. These are exactly the prescribed tensor entries. Every summand of $h_G$ involves four distinct variables.

For $R>0$ on the cone let $x_i=k(a_i^2+b_i^2)/R$. Then $0\le x_i\le1$, $\sum_i x_i=k$, and $2|a_i b_i|\le a_i^2+b_i^2$ yields
$$
h_G/R^2\le \frac{1}{4k^2}\sum_{\{i,j\}\in E(G)}x_ix_j.
$$
Czupor’s fractional rounding bound gives $\operatorname{OPT}(G,k)\ge(1-3\delta)\sum_{\{i,j\}\in E(G)}x_i x_j$ for $0<\delta<1/3$ and $k\ge 4/\delta^3$. The bound follows by independent sampling with probabilities $(1-\delta)x_i$, discarding oversized samples and padding the rest. Conditioned on both endpoints of an edge being sampled, Chebyshev’s inequality bounds the discard probability by $4/(\delta^2k)\le\delta$, so its expected contribution is at least $(1-\delta)^3x_i x_j$. The argument works for real fractions. [Czupor, §4](https://czupor.me/research/problem-389/problem-389-proof.pdf?rev=20261128#page=5)

Choose a fixed rational $0<\delta<\varepsilon/[3(1+\varepsilon)]$ and put
$$
c=\frac{1}{(1+\varepsilon)(1-3\delta)},\quad
H=\frac{t}{4k^2},\quad \gamma=\frac{3(1-c)}{1+c},\quad
\lambda=\frac{6}{(1+c)H}.
$$
In particular $c<1$ and $\gamma>0$. Set $P=B-\lambda h_G$. In the graph's NO case $h_G/R^2\le cH$. Each coordinate square on the cone is at most $R/k$, so $\sum_i(a_i^4+b_i^4)\le R^2/k$. This gives $P/R^2\ge 3-2/k-\lambda cH=\gamma-2/k\ge\gamma/2$ for $k\ge 4/\gamma$. In the YES case setting $a_i=b_i=1$ on a witness set and $0$ elsewhere gives $R=2k$ and $h_G/R^2\ge H$, so $P/R^2\le 3-\lambda H=-\gamma$.

For budgets below $\max(4/\delta^3,4/\gamma)$, enumerate all $k$-sets and test $\operatorname{OPT}(G,k)\ge t$. On that branch use $n=k=2$, returning $B-100a_1b_1a_2b_2$ for YES and $B$ for NO. The first has normalized value $-15/4$ at the all-ones point, and $B\ge R^2$ everywhere. Thus $\eta=\min(1,\gamma/2)$ works for the entire reduction. The enumeration bound is polynomial because the cutoff is constant. All output coefficients have polynomial bit length.

## Exact nonnegative weighted objectives

For $m\ge2$, let $P_m=\operatorname{conv}\{(x_ix_j)_{i<j}:x\in\{0,1\}^{2m},\ \sum_i x_i=m\}$. The support function $h_{P_m}$ on the nonnegative orthant is the optimum of weighted Densest k-Subgraph at $k=m$. Pair the $2m$ vertices and expose the face where the sum of the partner-pair coordinates vanishes. Each generating point on the face picks one member of every pair. Map the first representatives' pair products to the off-diagonal entries of a correlation matrix and use $\sum_{j\ne i}x_ix_j/(m-1)=x_i$ for its $i$-th diagonal entry, where the sum ranges over all original vertices except $i$. This linear map projects the face onto $\operatorname{COR}(m)$. Consequently $\operatorname{xc}(P_m)\ge(3/2)^m$, counting inequalities with equalities free. [Kaibel–Weltge](https://arxiv.org/abs/1307.3543)

This lower bound also applies to the sum of leaf formulation sizes plus guard-row counts for an exact finite affine-comparison tree for $h_{P_m}$ on $D=\mathbb R_+^{\binom{2m}{2}}$, when each leaf is the maximum of affine functions indexed by a compact set of slopes and offsets and the convex hull $Q_\ell$ of its slopes is a polytope. To see this, write the region of each reachable leaf using oriented rows $B_\ell w\le b_\ell$, including the rows of $D$ and interpreting the requisite rows strictly. The cones $K_\ell=\{v:B_\ell v\le0\}$ cover $D$ because every ray $tv$ follows an eventually constant path. Starting from a point $u$ in a leaf, let $t\to\infty$ along $u+tv$ and divide the objective by $t$. Compactness gives $h_{Q_\ell}=h_{P_m}$ on $K_\ell$.

The polyhedron $\bigcap_\ell (Q_\ell+K_\ell^\circ)$, with $K^\circ=\{y\mid \langle v,y\rangle\le0\ \forall v\in K\}$, therefore equals $P_m+D^\circ$ by separation and coverage of $D$. A formulation uses a copy of the formulation of each $Q_\ell$ and the equations $x=q_\ell+B_\ell^{\mathsf T}\lambda_\ell$ with $\lambda_\ell\ge0$, by Farkas’ lemma. Intersect the projection with $\sum_{i<j}x_{ij}=\binom m2$. Every point of $P_m$ already has this sum, and a nonpositive vector has sum zero only when it is zero. The intersection is exactly $P_m$, which gives the claimed cost bound in this model.
