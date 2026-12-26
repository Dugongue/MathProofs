# Exact thresholds for colored disjoint blocks

Let $r_1,\ldots,r_j$ be positive integers, $R=\sum_i r_i$, and $U$ a set of $N$ letters. A vertex of $K(U)$ is a color $i$ together with an $r_i$-subset of $U$. A face uses distinct colors and pairwise disjoint subsets. Orient all faces in increasing color order and use reduced simplicial homology. Write $f^\lambda$ for the number of standard Young tableaux of shape $\lambda$, filled increasingly along each row and column.

**Theorem A.** Suppose $N\ge R$. Vertex decomposability, shellability and Cohen–Macaulayness over any given field are equivalent for $K(U)$. Each holds exactly when

$$
N\ge R+j-1.
$$

For $j\ge2$ and $N=R+j-2$, the connectivity is exactly $j-3$. More generally, for $j\ge2$ throughout the following range, even when $N<R$,

$$
R-\max_i r_i+j-1\ \le\ N\ \le\ R+j-2,
$$

the group $\widetilde H_{j-2}(K(U);\mathbb Z)$ contains a free direct summand of rank

$$
f^{(N-j+1,j-1)}=\binom N{j-1}-\binom N{j-2}.
$$

The summand is represented by embedded spheres. For $j\ge4$ a wedge of that many $(j-2)$-spheres is a homotopy retract of the complex.

**Theorem B.** Let $A$ be any nonzero commutative ring with identity and put $Z(U)=\widetilde H_{j-1}(K(U);A)$. For every $p\ge0$, the FI-homology $H_p^{\mathrm{FI}}(Z)$ vanishes in sizes greater than $R+j+p$. In size **exactly** $R+j+p$ it contains a free direct summand of rank

$$
f^{(R,j,1^p)}.
$$

Thus every order of the bound is attained for every demand vector over every such ring. Splittings here are as modules, without an equivariance assertion.

The ordinary chessboard case of Theorem A has substantial precedents. See [Athanasiadis](https://doi.org/10.1007/s00454-003-2869-x) for vertex decompositions and [Shareshian and Wachs, Theorem 7.2](https://arxiv.org/abs/math/0409054) for the full Catalan-rank calculation at $N=2j-2$. The equal-demand filling problem occurs in [Kintali, Lemma 4.3](https://shivakintali.github.io/papers/NEXP.pdf). See [Raicu](https://ems.press/journals/jems/articles/13840) for packing complexes and rational representation stability. Our proofs use one polynomial identity for the complement of a packing.

## 1. The upper range

We give the skeleton argument to make both thresholds self-contained. For $1\le k\le j$ and $N\ge R+k-1$ the $(k-1)$-skeleton is pure of dimension $k-1$ and vertex decomposable. Indeed any face extends to all colors. We use the pure recursive definition of vertex decomposability, allowing simplices as terminal cases and otherwise requiring the vertex deletion and link to be vertex decomposable of the same dimension and one less, respectively.

Induct on $R$, with $k=1$ immediate. Take a letter $x$ and distinguish color $j$. For each other color in turn, remove all vertices containing $x$. Then in color $j$ remove all vertices missing $x$. In the first stage a face in the current link of a removed vertex can use a replacement obtained by exchanging $x$ for an unused letter, since $N>R$ and vertices of this color missing $x$ are still present. In the second stage replace any element of the removed vertex by $x$. These replacements ensure that deletion preserves purity and dimension.

For a removed vertex of color $a$, its link is the $(k-2)$-skeleton on the other colors, deleting its $r_a$ letters and possibly also $x$. In the first stage $x$ is already among its letters, and in the second stage all other colors have lost $x$. The remaining ground size is at least $(R-r_a)+(k-1)-1$, as needed for induction.

At the end remove $x$ from the board and reduce $r_j$ by one, stripping $x$ from the surviving vertices of that color. If $r_j>1$ induction applies directly. For $r_j=1$ we have the $(k-1)$-skeleton of a cone on the board of the other colors. When $k<j$ its apex deletion and link follow by induction with $k$ and $k-1$. When $k=j$ this is the full cone over a vertex decomposable base by induction, hence itself vertex decomposable by coning the recursion. This proves the claim.

The standard implications from pure vertex decomposability to shellability and then Cohen–Macaulayness apply. A pure shellable complex is homotopy equivalent to a wedge of top-dimensional spheres, allowing a point. In particular at $N=R+j-2$ the $(j-2)$-skeleton is $(j-3)$-connected and adding higher simplices preserves this lower bound.

## 2. A cocycle from the unused letters

Put $m=j-1\ge1$ and suppose $N\le R+m-1$. Introduce commuting indeterminates $X_u$ and a formal variable $t$. Define

$$
P(t)=\prod_{u\in U}(1+tX_u),\qquad
Q_B(t)=\prod_{u\in B}(1+tX_u)^{-1}-1.
$$

For a full face $(B_1,\ldots,B_j)$ we have

$$
P(t)\prod_i(1+Q_{B_i}(t))=\prod_{u\notin\bigcup_i B_i}(1+tX_u).
$$

The coefficient of $t^m$ vanishes since fewer than $m$ letters remain. Moreover every $Q_B$ has order at least one. In the expansion on the left, every term contributing to this coefficient uses a proper subset $I$ of the colors.

Define a polynomial-valued cochain $c$ on faces of size $m$. On the face missing color $a$ take

$$
c=(-1)^{a-1}[t^m]P(t)
\sum_{\substack{I\subsetneq [j]\\ \min([j]\setminus I)=a}}
\prod_{i\in I}Q_{B_i}(t),
$$

where coefficient extraction applies to the entire product. Its coboundary is zero. In fact on every full face the boundary signs cancel the displayed signs and each term of the expansion occurs exactly once. If there are no full faces the assertion is automatic.

Assume $N\ge R-\max_i r_i+m$ and relabel so $r_j=\max_i r_i$. Choose $m$ disjoint ordered pairs $(u_i,v_i)$ and disjoint filler sets $F_i$ of sizes $r_i-1$ for $1\le i\le m$ outside the pairs. The size hypothesis permits this. Write $[i,B]$ for the vertex of color $i$ on $B$. The oriented join

$$
z=\mathop{*}_{i=1}^{m}\bigl([i,F_i\cup\{v_i\}]-[i,F_i\cup\{u_i\}]\bigr)
$$

is the cycle of an embedded $(m-1)$-sphere. Only $I=[m]$ survives in the evaluation of $c$ on $z$, since missing any one of these colors gives cancellation across its pair. This term uses only the linear coefficients of the $Q$ factors. The two signs $(-1)^m$ cancel, giving

$$
c(z)=\prod_{i=1}^{m}(X_{v_i}-X_{u_i}).
$$

Order $U$ and take one such sphere for every standard tableau of shape $(N-m,m)$, using its two-entry columns from top to bottom as the pairs. Choose fillers separately for each tableau. Among the squarefree monomials of the displayed product the lexicographically largest sorted support is the second row, with coefficient one. Distinct tableaux have distinct second rows. Reading these monomial coefficients in order therefore gives a unitriangular pairing. The resulting homology classes span a free direct summand over the integers, and the same calculation works after reduction over any field. The count of tableaux follows by the ballot reflection principle, as the second-row positions form an $m$-subset with no initial segment containing more second-row than first-row entries.

When $m-1\ge2$, compose the coordinate cocycles with the inverse pairing matrix to obtain integral cocycles dual to the selected spheres. They give a map to a wedge of $(m-1)$-spheres. Collapse the $(m-2)$-skeleton, realize the specified degrees on the $(m-1)$-cells, and extend over each $m$-cell. The obstruction on its boundary vanishes by the cocycle equations and the Hurewicz isomorphism for the wedge. There are no higher cells. All the selected spheres lie in the same component, since the subcomplex on colors $1,\ldots,m$ is connected by Section 1 with $k=2$ and $N\ge R-r_j+m$. Joining basepoints to a common point by paths now gives a map back from the wedge using the selected spheres. The composite on the wedge induces the identity on homology and is a homotopy equivalence by the simply connected Whitehead theorem. This proves the retraction assertion.

At $N=R+j-2$ the nonzero pairing proves the exact connectivity stated in Theorem A. Finally if $N=R+q$ with $0\le q\le j-2$, fix a face using any $j-q-2$ colors. Its link is the board on the other $q+2$ colors with slack exactly $q$. This is the boundary case just proved. The link has nonzero reduced homology one degree below its dimension over every field, violating the Cohen–Macaulay link criterion. This proves Theorem A.

## 3. Deletion homology

Use the FI-homology complex of [Gan and Li](https://arxiv.org/abs/1505.01777)

$$
B_p(U)=\bigoplus_{|S|=p} Z(U\setminus S)\otimes_A \det_A(S).
$$

Here $S$ ranges over subsets of $U$, and an ordering of $S$ generates the indicated line up to permutation sign. The differential deletes one letter of that ordering with alternating signs, including the corresponding cycle on the larger board.

For completeness, replace $Z$ by the augmented simplicial chains in vertical degrees $-1\le b\le j-1$. Taking the usual total sign gives a double complex. For $N>R$ its rows are exact, since the copies of each face give the shifted augmented simplex on its nonempty set of unused letters. The total homology vanishes. Taking vertical homology first gives $H_p(B_\bullet)$ in position $(p,j-1)$ on page two. No later differential leaves this position, and an incoming differential on page $a\ge2$ must start at $(p+a,j-a)$. For $N>R+j+p$ the remaining board there has size at least $R+j-a+1$. If $j-a\ge-1$, Section 1 with $k=j-a+2$ kills homology in degree $j-a$. Otherwise the source is outside the complex. This proves vanishing.

## 4. Integral witnesses at every order

For a top cycle $w$ on a board $V$ define

$$
L(w)=\sum_{(B_1,\ldots,B_j)} w_{B_1,\ldots,B_j}
\prod_{i=1}^j\left(\sum_{u\in B_i}X_u\right).
$$

If $|V|<R+j$ then $L(w)=0$. Indeed use the product identity in Section 2 on $V$, extract degree $j$ in $t$, and sum with coefficients of $w$. The right side vanishes, and every term on the left missing a color sums to zero by the top cycle equations holding the other colors fixed. The surviving term is $(-1)^j L(w)$.

Now let $N=R+j+p$. Apply $L$ separately in each summand of $B_p(U)$, orienting the omitted sets increasingly. This kills the incoming boundaries since each comes from a board with $R+j-1$ letters. We construct cycles detected by these polynomial coordinates.

Choose a standard tableau of shape $(R,j,1^p)$. Its first column is $W=(w_1,\ldots,w_{p+2})$ in increasing order. Columns $2,\ldots,j$ give pairs $(u_i,v_i)$, also increasing. The $R-j$ other entries serve as disjoint fillers $F_i$ of sizes $r_i-1$ for all $j$ colors. Fix

$$
g=\mathop{*}_{i=2}^j\bigl([i,F_i\cup\{v_i\}]-[i,F_i\cup\{u_i\}]\bigr),
$$

using the empty join for $j=1$. For $a<b$ put $S_{ab}=W\setminus\{w_a,w_b\}$, regarded as an increasingly ordered set, and in its summand take

$$
(-1)^{a+b-3}\bigl([1,F_1\cup\{w_b\}]-[1,F_1\cup\{w_a\}]\bigr)*g.
$$

Sum over all $a<b$. Each component is a top cycle. The deletion differential vanishes, since at a target retaining three entries of $W$ the three differences telescope. Explicitly for $a<b<c$ the omitted sets $S_{ab},S_{ac},S_{bc}$ delete $w_c,w_b,w_a$ in positions $c-2,b-1,a$. Their combined signs are equal for the first and last and opposite for the middle. For $p=0$ there is no outgoing differential.

Order polynomial coordinates first by the lexicographic order of the omitted set and then by the lexicographic order of the sorted monomial support. The largest omitted set of this cycle is $S_{12}$, the first-column entries below the second row. In that summand the polynomial is

$$
(X_{w_2}-X_{w_1})\prod_{i=2}^j(X_{v_i}-X_{u_i}).
$$

Its leading support is the second row with coefficient one. These two pieces of data determine the tableau, since the remaining entries fill the first row increasingly. Thus the coordinate matrix has a unitriangular minor of order $f^{(R,j,1^p)}$. The coordinates vanish on incoming boundaries, so that minor gives a splitting over $A$. This proves Theorem B. $\square$
