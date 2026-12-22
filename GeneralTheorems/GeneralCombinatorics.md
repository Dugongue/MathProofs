# Two composition theorems in extremal combinatorics

## 1. Plane drawings of products with sparse fibers

A drawing is injective and no open edge segment contains a vertex. Crossings are allowed. The distance-number is the minimum number of distinct edge lengths of a drawing.

Let $H$ be any finite graph with a drawing $c$ in the complex plane using $M$ edge lengths. Choose $P\subseteq V(H)$ of size $s$. Take a rooted forest $T$ with at most $D$ children per node and an integer $r\ge1$. Use vertices $(x,j)$ with $x\in T$ and $j\in V(H)$. Within each node allow the edges of $H$. Between distinct nodes allow **every** pair of slots in $P$, including equal slots, provided the tree distance is at most $r$. Distances between components are infinite.

**Theorem.** Every finite subgraph admits a drawing with at most

$$
M+\frac{s^2r}{2}\sum_{1\le u+v\le r,\ u,v\ge0}D^{u+v}
$$

lengths, where the sum is over integer pairs. The bound is independent of the depth and size of the forest. For $r=1$ it gives $M+Ds^2$. Taking $P=V(H)$ allows the strong product of a tree power with any finite graph.
**Proof.** First construct a drawing for one rooted tree, writing $D,r$ for its parameters. Label the children of each node injectively by $1,\ldots,D$. A node is a word $x$ in the labels, of length $m$. Fix a transcendental number $a$ of modulus one. Use complex parameters $b_{k,i}$ for residues $k$ modulo $r$ and labels $i$, and a further parameter $z$. Put

$$
F(x)=a^m z+\sum_{l=0}^{m-1}a^l b_{l\bmod r,x_{l+1}}.
$$

Distinct nodes yield different linear forms, by the coefficient of $z$ at unequal depths and transcendence at equal depths. For any two nodes at distance at most $r$, subtract their common prefix. The difference is a power of $a$ times a form specified by the prefix length modulo $r$ and the two suffixes. This gives at most $r\sum_{1\le u+v\le r}D^{u+v}$ oriented types up to rotation.

We claim that for any such distinct nodes $x,y$ and any third node $q$, collinearity is avoidable. If the forms $F(q)-F(x)$ and $F(y)-F(x)$ were collinear for all parameters, the former would be a real scalar $t$ times the latter. Indeed complex-linearly independent forms can take the values $1,i$ simultaneously, and a dependent pair has a constant ratio. At unequal endpoint depths the $z$ coefficients lie on the unit circle, so the corresponding third coefficient must be an endpoint. This forces $t=0$ or $1$, impossible by distinctness.

At equal endpoint depths $m$ the third depth must also be $m$. Choose a position $l+1$ where the two words differ. The differing positions are confined to the final $r$ letters. Thus the coefficient of $b_{l\bmod r,x_{l+1}}$ in $F(y)-F(x)$ is exactly $-a^l$. For the third word, the same coefficient in $F(q)-F(x)$ divided by $-a^l$ is an integer polynomial in $a^{-r}$ with constant term zero or one, since $l+r\ge m$. A real value of this polynomial equals its complex conjugate, hence equals the same polynomial in $a^r$. Transcendence forces it to be constant. Again $t$ is zero or one. This proves the claim.

Place slot $j$ at node $x$ at

$$
F(x)+a^{|x|} c(j).
$$

Distinct nodes have distinct forms, so a generic choice avoids collisions. Within one node the drawing is a rigid motion of $c$. For a triple at three distinct nodes with two nodes joined in the tree power, the degree-two homogeneous part of the collinearity determinant is the nonzero polynomial proved above. For two slots at one node and a point at another, the slot difference is fixed and nonzero, and the other difference ranges over the plane. Thus collinearity is again avoidable. A finite union of proper real polynomial zero sets cannot fill the parameter space, as the product of their defining nonzero polynomials is nonzero.

For a cross edge the suffix description still applies, since the slot offsets acquire the same common prefix rotation. Each oriented type has at most $s^2$ slot choices, and reversing the ordered suffixes and slots gives equal length. This reversal has no fixed point on realized types because the two suffixes differ. Distinct components can reuse the same parameters and be translated into disjoint disks. This proves the bound.

**Two specializations and a joint consequence.** Taking $H=K_w$ in general position and $r=1$ recovers the tree-partition bound $\binom w2+Dw^2$ for width $w$ and indexing degree at most $D$. A partition simply assigns each bag injectively to slots. In particular the tree-partition theorem of [Distel, Kaul, Kaul and Wood, Theorem 2](https://arxiv.org/abs/2604.05690) gives this bound with $w=(k+1)(8\Delta-3)$ and $D=4\Delta-1$ for treewidth at most $k$ and maximum degree $\Delta\ge1$.

For **any** $h$-degenerate $H$ on $n\ge2$ vertices the bound becomes

$$
O_h(n/\sqrt{\log n})+O_{D,r}(s^2).
$$

A single node recovers the sublinear distance-number bound. For fixed $D,r,h$ the same order holds over arbitrarily many nodes whenever $s\le\sqrt n/(\log n)^{1/4}$. A bag may have $n$ vertices, and all pairs of its designated slots with those of a neighboring bag may be joined. Thus neither a quadratic cost in the full bag size nor a dependence on the number of bags is needed here.

To prove the sparse estimate, assume $h\ge1$ since an edgeless graph costs zero lengths. Take an order with at most $h$ earlier neighbors per vertex and greedily color in that order with colors $0,\ldots,h$. Fix a prime $p>32h+1$ and put $m=\lceil\max(\sqrt{2n},8ph)\rceil$. In the integer square $[0,pm-1]^2$ give color $t$ the $m^2$ positions congruent to $(t,t^2)$ modulo $p$. Place vertices in order at unused positions requiring each earlier neighbor difference to have coordinate gcd below $p$.

Indeed a bad gcd $q$ satisfies $p\le q<pm$ and $p\nmid q$ by distinct colors. For a given neighbor, divisibility by $q$ specifies one residue class of the candidate index in each coordinate as $p$ is invertible modulo $q$. There are at most $(2m/q)^2$ choices for $q\le m$ and at most one for larger $q$. Thus earlier neighbors together exclude at most

$$
h\left(4m^2/(p-1)+pm\right)\le m^2/4
$$

positions, while occupied positions account for less than $m^2/2$. A strictly interior lattice point on an edge of gcd $g$ occurs at fraction $j/g$ for $0<j<g<p$, by primitivity of the divided difference. Modulo $p$ this would give a third distinct point on the chord of the parabola, impossible since a line meets it at most twice. Finally the positive squared lengths are sums of two squares up to $2(pm-1)^2=O_h(n)$. The classical Landau–Ramanujan theorem bounds their number by $O_h(n/\sqrt{\log n})$.

## 2. Exact composition of convex distances on Boolean fibers

For each $i=1,\ldots,m$ let $f_i$ map a disjoint Boolean block onto a finite alphabet $A_i$. Write $f$ for their product. Fix a Boolean point $x$, write $x_i$ for its blocks, and define

$$
d_i(a)=\operatorname{dist}_\infty(x_i,\operatorname{conv}f_i^{-1}(a)).
$$

**Theorem.** If all alphabets are binary, then for any nonempty set $B$ of words,

$$
\operatorname{dist}_\infty(x,\operatorname{conv} f^{-1}(B))
=\min_{\mu\text{ on }B}\max_i d_i(1-f_i(x_i))\Pr_{b\sim\mu}[b_i\ne f_i(x_i)].
$$

For arbitrary alphabets replace the term inside the maximum by the distance from $x_i$ to the Minkowski sum $\sum_a\mu_i(a)\operatorname{conv}f_i^{-1}(a)$, where $\mu_i$ is the marginal law.

**Proof.** A random lift of a word with law $\mu$ has block expectations in exactly these sums. Conversely choose a decomposition of each desired block expectation, sample the word first, then sample blocks independently conditional on their letters from the distributions realizing the decomposition. With binary letters one may use $x_i$ whenever the letter agrees, since deviations from a Boolean point have fixed sign in every coordinate and cannot cancel. The remaining deviation scales exactly by the disagreement probability. All minima exist by finite-dimensional compactness.

**Many separated sets with small exit influences.** Let $w\ge1$, $b=2^w$, and use for every block the classical Tribes function on $b$ disjoint rows of $w$ bits, equal to one if a row is full. Set $p=2^{-w}$ and $a=(1-p)^b$. For each $k$-subset $S$ of $[m]$ let $X_S$ be the fiber of its indicator word. Under uniform bits each has density $(1-a)^k a^{m-k}$, bounded away from zero for fixed $m$ since $e^{-2}\le a\le e^{-1}$ by the logarithm bounds $-p/(1-p)\le\log(1-p)\le-p$.

For any nonempty family $\mathcal B$ of other $k$-subsets and **every** $x\in X_S$ the exact distance to the convex hull of their union is

$$
\min_{\mu\text{ on }\mathcal B}\max\left\{
\frac{\max_{i\in S}\Pr[i\notin B]}{w},
\frac{\max_{j\notin S}\Pr[j\in B]}{b}
\right\},\qquad B\sim\mu.
$$

Indeed from a positive block one must change a bit in each full row. Choosing one uniformly in each gives exact distance $1/w$ by averaging over any full row. From a negative block one must complete some row. Choose one missing coordinate in each row. Their total expected change must be at least one, and filling a uniformly chosen row attains $1/b$. This proves the formula by composition.

Each coordinate exit probability conditional on the starting fiber is at most $4p$. The unconditioned mass changing its block from one to zero is $p(1-p)^{b-1}$ since its row must be the only full one. The reverse event has equal mass by flip symmetry. Divide by $1-a$ or $a$ respectively and use independence across blocks, giving bounds $p/(1-e^{-1})$ and $p/(1-p)$.

For a single other word the distance in either direction is exactly $1/w$, recovering at $m=2,k=1$ the two-sided Tribes counterexample to Lovett and Zhang’s [Conjecture 37](https://drops.dagstuhl.de/storage/00lipics/lipics-vol251-itcs2023/LIPIcs.ITCS.2023.84/LIPIcs.ITCS.2023.84.pdf), since $1/w$ exceeds every fixed positive power of $4p$ times any fixed constant eventually. Even taking **all** other words of weight $k$ together, for $0<k<m$, the distance is exactly

$$
\max\{1/(kw),1/((m-k)b)\}.
$$

Every other word deletes and adds at least one index, giving both lower bounds by averaging. Uniformly deleting one member and adding one nonmember realizes both simultaneously. The same argument multiplies the answer by $t$ for the entire shell of words with exactly $t$ deletions and $t$ additions, for $1\le t\le\min(k,m-k)$.
