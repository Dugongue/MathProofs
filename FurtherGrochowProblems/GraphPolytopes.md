# Precision bounds for full path extensions of the directed tour polytope

[Jukna's question in Grochow, Open Question 5.3](https://arxiv.org/pdf/1510.08417#page=10) asks whether polynomially many source vertices suffice for an affine projection of the entire simple path polytope onto the traveling salesman polytope or the cycle cover polytope. We treat the directed version, with the tour polytope interpreted as in [the proof of Theorem 4.2](https://arxiv.org/pdf/1510.08417#page=8).

Write $P_m$ for the source on **$m$ internal vertices** and two further vertices $s,t$. It is the convex hull of arc incidence vectors of all simple directed $s$–$t$ paths in the complete digraph. A word of distinct internal symbols denotes the path with those internal vertices in order. The empty word denotes $st$. Write $T_n$ for the convex hull of permutation matrices of $n$-cycles and $C_n$ for the convex hull of all $n\times n$ permutation matrices, including those with fixed points.

**Theorem 1.** Suppose $n\ge 10$ and an affine map $F$ satisfies $F(P_m)=T_n$. Suppose further that $F$ has values in $R^{-1}\mathbb Z^{n\times n}$ on paths with one or two internal vertices, for an integer $R\ge 1$. Then, with an absolute implied constant,

$$
\log(m+1)=\Omega\!\left(\frac{n^{1/4}\log n}{R^{3/2}}\right).
$$

In particular, fixed denominator requires superpolynomial size. Polynomial size requires $R=\Omega(n^{1/6})$, where the constant can depend on the polynomial bound. The argument also applies to real maps subject to a separation condition on local changes specified below.

**Theorem 2.** For $n\ge 10$, among affine surjections with integral values on paths with one or two internal vertices, the exact minimum **total** number $m+2$ of source vertices is $(n-1)!$ for $T_n$ and $n!$ for $C_n$.

Neither theorem requires a sign condition on the affine coefficients. Both concern the entire path polytope. The unrestricted affine question for $T_n$ remains open here.

## Short paths and vertex lifts

Write $F(w)$ for evaluation on the incidence vector of a word $w$. For $k\ge 2$,

$$
F(v_1\cdots v_k)=
\sum_{a=1}^{k-1} F(v_av_{a+1})
-\sum_{a=2}^{k-1} F(v_a).
\tag{1}
$$

Indeed the same identity holds for the incidence vectors by cancellation of the artificial arcs to and from the terminals. The sum of coefficients is one. In particular a common denominator on singletons and pairs extends to every nonempty word.

Every target permutation matrix has a word mapping to it, since it is extreme in the convex hull of the word images. There are fewer than $3m!$ words, by summing $m!/(m-k)!$ over lengths $k$. Thus $m\ge n-1$ for $T_n$ and $m\ge n$ for $C_n$ in our range.

## Proof of Theorem 1

For distinct internal symbols $u,v,w$ put

$$
D(u,v,w)=F(uvw)-F(uw).
$$

This is the change, with sign taken as old minus new, on deleting $v$ anywhere in a word with consecutive symbols $u,v,w$. We use just the following separation condition. In every such $D$, each nonzero row and each nonzero column has half its $\ell_1$ norm at least $1/R$. This holds under the denominator assumption by (1), because all row sums and column sums of $D$ vanish. Under the separation condition $R\ge1$ may be real.

### Covering the changes in each row and column

Fix a row $i$. Any family of pairwise symbol-disjoint triples with nonzero row $i$ in $D$ has at most $R$ members. Indeed, concatenate the triples and independently retain or drop each middle symbol. The possible values of row $i$ include all vectors

$$
b+\sum_{\alpha\in A}d_\alpha,
$$

where $b$ is the row with every middle symbol dropped, $d_\alpha$ is row $i$ of the corresponding change, and $A$ ranges over all subsets. Each vector belongs to the probability simplex. For each coordinate $j$ take the subset of all changes negative in that coordinate. Nonnegativity yields

$$
\sum_\alpha \max(0,-d_{\alpha j})\le b_j.
$$

Summing over $j$ gives $\sum_\alpha \|d_\alpha\|_1/2\le 1$, proving the assertion.

Take a maximal such disjoint family. Its at most $3R$ symbols meet every triple changing row $i$. Do this separately for every row and every column. Let $I(u)\subseteq [n]$ contain a label $i$ if $u$ was selected for row $i$ or column $i$. Then

$$
\sum_u |I(u)|\le 6Rn.
\tag{2}
$$

All nonzero entries of $D(u,v,w)$ lie in $S\times S$ with $S=I(u)\cup I(v)\cup I(w)$.

### Shortest lifts of a random tour

Let $\pi$ be an $n$-cycle, and take a shortest word mapping to its permutation matrix. For each consecutive triple of this word the change $D$ is nonzero. After the deletion the image is a convex combination of tours including a tour different from $\pi$. That tour differs in at least three rows. Two permutations cannot differ in one row, and interchanging the successors of two distinct vertices of a single cycle splits it into two cycles. In every differing row $i$ the entry at $(i,\pi(i))$ strictly decreases in the convex combination. Consequently $S$ for this triple contains both endpoints of at least three distinct arcs of $\pi$.

Call a symbol active if $I(u)$ is nonempty. Every triple in a shortest lift contains an active symbol.

Suppose $1\le R\le\sqrt n$. Fix a threshold $L\ge 1$. There are at most $6Rn/L$ symbols of weight $|I(u)|>L$. In a shortest lift at most $18Rn/L$ triple positions contain any such symbol.

For the other positions, assign the two endpoints of each of three distinct arcs of $\pi$ in $S\times S$ to symbols in the triple containing their labels. This produces an undirected multigraph with three edges on at most three active symbols. Loops and parallel edges are allowed, and inactive symbols receive no endpoints. The multigraph has a cycle. Thus for some $r\in\{1,2,3\}$ there are $r$ distinct active symbols in these positions and $r$ distinct tour arcs witnessing an undirected cycle on these symbols. Here a loop counts as a cycle of length one and two parallel edges count as a cycle of length two. Each symbol accounts for precisely two endpoint labels of the chosen arcs, possibly equal.

For a uniform $n$-cycle $\pi$, let $Z_r$ count ordered lists of $r$ distinct active symbols of weight at most $L$ admitting such a witness in cyclic order. A fixed list $u_1,\ldots,u_r$ has probability at most

$$
\frac{2^r\prod_{a=1}^r |I(u_a)|^2}
{(n-1)(n-2)\cdots(n-r)}
$$

of admitting a witness. Indeed there are at most the numerator many assignments of labels and orientations. Any $r$ distinct prescribed arcs can occur only if they form disjoint directed paths, in which case contraction gives $(n-r-1)!$ tours. A union bound and (2) now give

$$
\mathbb E Z_r
\le O\!\left(n^{-r}\left(\sum_{u\,\mid\,|I(u)|\le L}|I(u)|^2\right)^r\right)
= O((RL)^r).
$$

Every witness list can account for at most three consecutive triple positions in a simple word, since its first symbol must be present. Thus at most $3Z$ positions consist entirely of symbols of weight at most $L$, where $Z=Z_1+Z_2+Z_3$. At least half of all tours have $Z\le 2\mathbb E Z$. For each of these tours the number of symbols in a shortest lift is at most $2+18Rn/L+6\mathbb E Z$, by counting all consecutive triple positions. With $L=(n/R^2)^{1/4}$ this is $O(R^{3/2}n^{3/4})$.

Words of length at most $K$ are encoded by $K$ letters from $m+1$ options using an extra padding letter. Taking $K$ to be the ceiling of the preceding length bound gives

$$
(m+1)^K\ge (n-1)!/2.
$$

Taking logarithms proves Theorem 1 in this range. For $R>\sqrt n$ the claim follows directly from $m\ge n-1$.

## Proof of Theorem 2

By (1), every nonempty word maps to a permutation matrix. We first classify individual rows and columns.

### A simplex lemma

Let $f$ be an affine function of path incidence vectors whose values on nonempty words are unit coordinate vectors, called colors. Suppose at least six colors occur. Then $f$ on nonempty words depends only on one of the following data.

- The first or the last symbol.
- The successor of a fixed symbol $u$, with separate options when $u$ is last or absent.
- The predecessor of a fixed symbol $u$, with separate options when $u$ is first or absent.

Write $A_i=f(i)$ and $B_{ij}=f(ij)$. By (1) applied to triples,

$$
B_{ij}=A_j\quad\text{or}\quad B_{jk}=A_j
\qquad(i,j,k\ \text{distinct}).
\tag{3}
$$

Indeed otherwise $B_{ij}+B_{jk}-A_j$ has a negative coordinate.

First suppose at least four singleton colors occur. Call $j$ incoming if all $B_{ij}=A_j$ and outgoing if all $B_{jk}=A_j$. If $j$ is neither, (3) implies that there is one partner $k$ with both $B_{kj}$ and $B_{jk}$ different from $A_j$, and all other incident pairs have color $A_j$. Every $i$ outside $\{j,k\}$ with $A_i\ne A_j$ is then neither incoming nor outgoing, with partner $j$. Any two such $i,h$ have $A_i=B_{ih}=A_h$. This leaves at most three singleton colors, a contradiction. Hence every symbol is incoming or outgoing. If both classes are nonempty, an outgoing $i$ and an incoming $j$ have $A_i=A_j$ by considering $B_{ij}$ when distinct. This forces all singletons to agree. Thus all are incoming or all are outgoing, and (1) gives the last or first symbol rule.

Now suppose at most three singleton colors occur. Call the other colors rare. Each of at least three rare colors occurs on some pair by (1). In any nonempty word, the coordinate for each rare color counts the consecutive pairs of that color. Thus no two distinct rare pairs can occur together. Two distinct ordered pairs of distinct symbols are incompatible exactly when they have the same tail, the same head or are reversals of one another. Indeed in all other cases they form disjoint arcs or a directed path and can be included in a single word. A reversed pair has no third arc incompatible with both members. It follows that all rare pairs have a common tail or all have a common head, since two having a common tail and different heads force a third to share their tail, and dually for heads.

Reverse words if necessary to take a common tail $u$. Any word containing a rare pair $uk$ has color $B_{uk}$. For $i\ne u$ use $iuk$ with rare $uk$ and $k\ne i$ to obtain $B_{iu}=A_u$. For distinct $i,h$ outside $u$, use $ihuk$ with rare $uk$ and $k\notin\{i,h\}$ to obtain $B_{ih}=A_h$. Finally for fixed rare $uk$, words $ukh$ give $B_{kh}=A_k$ for $h\notin\{u,k\}$. Hence all $A_h$ off $u$ are the same color. Formula (1) gives this color when $u$ is absent, $A_u$ when $u$ is last, and $B_{uk}$ when $k$ follows $u$, whether or not $uk$ is rare. This proves the lemma.

### Simultaneous dependence on two stars

For a nonempty word identify $s,t$ with a symbol $0$, closing the word to a directed cycle through $0$. Add loops at unused symbols. Denote the resulting permutation matrix by $Y$. Its board consists of all pairs on $\{0,1,\ldots,m\}$ except $(0,0)$. Every allowed pair occurs. A star is a row or column of this board, and its option is the unique occupied position in that star. The simplex lemma says that each such $f$ is determined by a single star, allowing stars at $0$ for the first and last symbol.

Every weight matrix $w$ on this board whose sum against $Y$ is constant on nonempty words has the form $w_{ab}=p_a+q_b$. To see this, subtract column constants to arrange $w_{ii}=0$ for internal $i$. Calling the new constant $c$, singleton and pair words give

$$
w_{0i}+w_{i0}=c,\qquad
w_{ij}=w_{i0}+w_{0j}-c\quad(i\ne j,\ i,j\ne0).
$$

These formulas give the asserted decomposition, including the diagonal, by taking $p_0=0$, $q_0=c$, $p_i=w_{i0}-c$, $q_i=w_{0i}$.

Suppose a nonconstant Boolean event on nonempty words is determined by each of two distinct stars. Represent it in each star by the indicator of its favorable options. The difference of these two weight matrices is of the above form and vanishes outside the two stars. Deleting those two stars as vertices of the bipartite board leaves a connected graph, since it is complete bipartite with at most one missing edge and at least two vertices per side. After a common shift of the row potentials and the opposite shift of the column potentials, all remaining potentials therefore vanish. It follows that in each star the event is constant off its intersection with the other star. Nonconstancy forces an intersection, and the event is its single occupied-coordinate test or the complement of that test.

### All target entries use one source star

For $T_n$, every allowed entry $(i,j)$ with $i\ne j$ belongs to $(n-2)!$ tours. For $C_n$ every entry belongs to $(n-1)!$ permutations. The empty word accounts for at most one of these. Thus on nonempty words every target row and column attains all its allowed colors. Choose one determining source star for each target row and column by the simplex lemma. For any allowed entry $F_{ij}$ whose row and column use distinct stars, the event $F_{ij}=1$ must be the test for occupancy of their unique intersection. Its complement is impossible as a description of the event, since all other colors of the target row would then have to occur on just one option.

If two target rows use the same star, each column allowed in both rows must use that same star. Otherwise the two entry events would equal the same nonempty intersection test, contradicting the column sum. There are at least $n-2$ such columns. Every row is allowed in at least two of those columns, so the transposed argument forces every row, and then every column, to use that star. The same conclusion follows if any two columns share a star.

Suppose instead that the chosen row stars are all distinct and the chosen column stars are all distinct. All row stars must have the same type, meaning all are source rows or all are source columns. Indeed, if two had opposite types, one could choose a target column allowed in both whose star was distinct from both, since at most four column indices are excluded. Its star would have to meet both, which is impossible. Every column star must then be of opposite type to the row stars, since it must meet an incident distinct row star. Hence in each target row every allowed color occurs on exactly one option of its star. The number of options must equal the number of allowed colors, since every option occurs. At least one row star is internal, with $m+1$ options. This would give $m+1=n-1$ for $T_n$ or $m+1=n$ for $C_n$, contradicting the initial counting bounds.

Thus a single source star determines the entire image on nonempty words. It has at most $m+1$ options, and the empty word adds at most one image. This proves the lower bounds.

### Attainment

Let $N$ be the number of target vertices and take $m=N-2$. Fix an internal symbol $u$. Use its $m$ possible outgoing arcs, the event that $u$ is absent on a nonempty word, and the empty word as $N$ options. For a path vector $x$ the corresponding indicators are

$$
x_{uv}\quad(v\ne u,s),\qquad
1-\sum_{v\ne u,s}x_{uv}-x_{st},\qquad x_{st}.
$$

All options occur, and on each word exactly one indicator is one. Assign the target vertices bijectively to the options and form the corresponding affine combination. This maps the whole path polytope onto the target and is integral on every word.
