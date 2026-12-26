# Colored packings of matroid bases

Take positive demands $r_1,\ldots,r_j$ and set $R=\sum_i r_i$. On an $N$-element set a vertex of color $i$ is an $r_i$-subset. A face uses distinct colors and pairwise disjoint subsets. Denote this complex by $K_N$, retaining the colors even when the demands agree.

We prove three results.

1. The $(k-1)$-skeleton is vertex decomposable for $1\le k\le j$ and $N\ge R+k-1$. This extends to separate matroids for the colors with pairwise incompatibilities between their elements.
2. For $N\ge R+j$ the top integral homology has a basis of oriented boundaries of cross-polytopes. Every pair of opposite vertices exchanges just one element. The basis result also extends to matroids.
3. For every $p\ge0$, the $p$th FI-homology of the top reduced homology vanishes for $N>R+j+p$, over arbitrary commutative coefficient rings. The bound is attained at every order $p$ for ordinary chessboards over the rationals.

For context, the equal-demand case is the colored complex in [Shiva Kintali, Lemma 4.3](https://shivakintali.github.io/papers/NEXP.pdf), which gives a mod-two filling statement. When all demands are one, the classical vertex decomposition theorem of [Christos Athanasiadis](https://doi.org/10.1007/s00454-003-2869-x) treats chessboards, including sharper skeleton bounds in some aspect ratios. [John Shareshian and Michelle Wachs, Section 6](https://arxiv.org/abs/math/0409054) give an integral top homology basis for general chessboards. For packing complexes and rational representation stability see [Claudiu Raicu](https://ems.press/journals/jems/articles/13840). We give the arguments below independently of the filling and stability results.

## 1. A vertex decomposition with conflicts

Let $M_i$ be a finite matroid of positive rank $r_i$ on $E_i$, using separate copies of the ground sets. Fix an undirected conflict graph between elements of different colors. A vertex of color $i$ is a **basis** of $M_i$. A face of $K$ consists of at most one vertex per color, with no conflicts between the chosen bases.

Let $b_{ih}$ be an upper bound on how many elements of $E_i$ a single element of $E_h$ conflicts with. Put

$$
D_i=\sum_{h\ne i} r_h b_{ih},\qquad
t_i=\max_{h\ne i} b_{ih},
$$

with empty maximum zero. Let $c_i$ be the minimum cardinality of a set meeting all bases of $M_i$, also called the cogirth. Deleting fewer than $c_i$ elements preserves rank and decreases cogirth by at most the number deleted. Contracting a nonloop preserves or increases cogirth if the resulting rank is positive. Indeed, after deleting any set of fewer than $c_i$ other elements, the nonloop still extends to a basis of the original rank.

**Theorem 1.** For $1\le k\le j$, if

$$
c_i>D_i+(k-1)t_i \qquad\text{for every }i,
$$

then the $(k-1)$-skeleton of $K$ is pure of dimension $k-1$ and vertex decomposable. In particular it is shellable and homotopy equivalent to a wedge of $(k-1)$-spheres, allowing a point.

**Proof.** We use the pure recursive definition. A simplex qualifies. Otherwise a vertex may be removed if its deletion and link are vertex decomposable of the original dimension and one less, respectively. Equivalently for the dimension check, every face in the link must be extendible in the deletion if it would otherwise become a smaller facet. The usual shelling follows by listing deletion facets first and then the cones on link facets. Each new simplex in a pure shelling after the first attaches along a union of facets of its boundary, giving the stated homotopy type.

Any partial choice can be completed, since it blocks at most $D_i$ elements in an unused color. For $k=1$ the assertion is immediate. Induct on total rank for $k\ge2$. Fix a color $h$ and a nonloop $x\in E_h$. For $i\ne h$ let $F_i$ be the elements in $E_i$ conflicting with $x$, so $|F_i|\le b_{ih}$.

**First deletions.** Process the colors $i\ne h$ one at a time. In each remove all vertices $A$ with $A\cap F_i\ne\varnothing$, in decreasing order of $|A\cap F_i|$, breaking ties arbitrarily.

For a face in the current link of $A$, its chosen bases block a set $B\subset E_i$ of size at most $D_i$. A basis avoiding $B\cup F_i$ exists since $k\ge2$. Exchange one element of $A\cap F_i$ toward that basis by the matroid exchange axiom. The replacement basis is compatible with the face and has fewer elements in $F_i$, so is still available. Thus removal preserves purity and dimension.

**Second deletions.** In color $h$ remove all bases not containing $x$. For each such basis, insert $x$ by a single basis exchange, possible by the fundamental circuit of $x$. This replacement is compatible with every face in the link since all other colors now avoid conflicts with $x$.

**Links.** At either stage the link of a removed vertex of color $a$ is the $(k-2)$-skeleton on the other colors. In color $i\ne a$ delete the elements conflicting with the removed basis, and also $F_i$ if that color has already completed the first stage. There are no other restrictions, since any partially processed color is the very color omitted from the link. This deletes at most

$$
r_a b_{ia}+t_i
$$

elements. Rank is preserved, and the new cogirth is strictly greater than

$$
D_i-r_a b_{ia}+(k-2)t_i.
$$

The conflict bounds on surviving pairs remain valid. Induction with $k-1$ gives the required vertex decomposition of each link.

**Remainder.** All remaining bases in color $h$ contain $x$. Contract $x$ there and delete $F_i$ elsewhere. If $r_h>1$, this realizes the remaining complex using smaller total rank, because the fixed element $x$ no longer conflicts with any surviving element. For $i\ne h$ the decrease in $D_i$ is $b_{ih}$, covering the loss in cogirth. In color $h$ the cogirth does not decrease. Apply induction.

If $r_h=1$, the remainder is the $(k-1)$-skeleton of a cone over the complex on the other colors. Their bounds still hold by the same estimate. If $k=j$, the entire cone is taken, and its base is vertex decomposable by induction with $k-1$. Coning preserves vertex decomposability by coning each deletion and link in the recursion. If $k<j$, use the apex as the next vertex, with deletion and link given by induction on the other colors with parameters $k$ and $k-1$. This completes the recursion. $\square$

For $K_N$ take $M_i$ uniform of rank $r_i$ on a copy of the ground set, with equal elements in different copies conflicting. For $j\ge2$ take $b_{ih}=1$, so $c_i=N-r_i+1$ and $D_i=R-r_i$. The hypothesis becomes $N\ge R+k-1$. The one-color case is immediate. More generally the same conclusion holds for arbitrary lists of at least $R+k-1$ elements per color with uniform matroids and arbitrary partial matchings of conflicts between each pair of lists.

## 2. A basis of small embedded spheres

Call two bases of the same matroid adjacent if each differs from the other by one element. For each color choose two adjacent bases $A_i,A'_i$ such that every choice of one from each pair is a face. The resulting subcomplex is the join of $j$ pairs of points, the boundary of a $j$-dimensional cross-polytope. Its fundamental cycle is the oriented join

$$
([A_1]-[A'_1])*\cdots*([A_j]-[A'_j]).
$$

**Theorem 2.** If $c_i>D_i+j t_i$ for every color, then $\widetilde H_{j-1}(K;\mathbb Z)$ has a basis consisting of such cycles. The same cycles are a basis over any commutative coefficient ring.

**Proof.** For one color the graph of bases joined by exchanges is connected by the basis exchange axiom. The differences along any spanning tree form the required reduced degree-zero basis. For more colors repeat the recursion of Theorem 1 with $k=j$. The extra margin persists in each link and in each contraction by exactly the estimates above. Induct on total rank. The final remainder is a cone or comes by contraction, in which case reinstating $x$ preserves adjacency and compatibility.

Restore removed vertices in reverse order. For a vertex $A$ of color $i$, the map taking a top cycle to its terms containing $A$ and stripping off $A$ gives a top cycle in its link, orienting $A$ first. This follows by reading the boundary terms still containing $A$. The kernel consists of the top cycles in the deletion. There are no boundaries from higher dimension. We lift every basis cycle $z$ in the link as

$$
([A]-[A'])*z
$$

for a suitable still available adjacent basis $A'$.

In the second deletion stage use the replacement containing $x$ as before. In the first stage, every color $a\ne i$ in $z$ uses two adjacent bases whose union has $r_a+1$ elements. Together their conflicts and $F_i$ exclude at most

$$
\sum_{a\ne i}(r_a+1)b_{ia}+b_{ih}\le D_i+j t_i
$$

elements of color $i$. A basis avoiding all of these exists. Exchange an element of $A\cap F_i$ toward that basis. This gives $A'$ with fewer contacts, compatible with the entire cycle. Thus the map splits on the chosen basis. Adjoining these lifts to a basis for the deletion proves the claim, with the same splitting valid over any coefficients. $\square$

For $K_N$ the condition $N\ge R+j$ is exact for even a single such sphere to fit. The two choices per color require $r_i+1$ elements, and their unions must be disjoint across colors. Conversely one can choose the pairs on disjoint sets of those sizes.

## 3. All orders of relations under ground-set deletion

For a finite set $U$, let $K(U)$ denote the disjoint-subset complex with fixed demands $r_i$ on $U$. For a commutative ring $A$ let

$$
Z(U)=\widetilde H_{j-1}(K(U);A).
$$

This is the module of top cycles in the augmented simplicial chain complex, possibly zero. Order a ground set $U$ of size $N$ and define

$$
B_p(U)=\bigoplus_{\substack{S\subseteq U\\ |S|=p}} Z(U\setminus S)\otimes_A \det_A(S),
$$

where the determinant line is generated by an ordering of $S$ up to the sign of permutation. The differential removes one element at a time from that ordering, with alternating signs, using the inclusions of the corresponding ground sets. In particular $B_0(U)=Z(U)$. This is the usual complex computing FI-homology, as in [Wee Liang Gan and Liping Li](https://arxiv.org/abs/1505.01777). Only the explicit complex is needed here.

**Theorem 3.** For every $p\ge0$,

$$
H_p(B_\bullet(U))=0\qquad\text{if }N>R+j+p.
$$

For $r_1=\cdots=r_j=1$ and $A=\mathbb Q$ this homology is nonzero at $N=2j+p$ for every $j\ge1$ and $p\ge0$.

In degree zero, cycles above the bound are sums of cycles omitting a ground element. In degree one, relations among such summands come from opposite copies of cycles on pairwise intersections. The theorem controls the higher compatibility relations in the same complex.

**Proof of vanishing.** Replace $Z$ in the display by the augmented simplicial chains $\widetilde C_q$ for $-1\le q\le j-1$. The two differentials commute, so inserting the usual total sign gives a bounded double complex. For $N>R$ every horizontal row is exact. Indeed, for each oriented face its copies are indexed by all subsets of the unused ground elements, which form a nonempty set. Their complex is the augmented simplex chain complex shifted by one. This includes the empty face. Hence the total homology vanishes.

Taking vertical homology first yields the spectral sequence

$$
E^1_{a,b}=\bigoplus_{|S|=a}\widetilde H_b(K(U\setminus S);A)\otimes_A \det_A(S).
$$

Then $E^2_{p,j-1}$ is the group in question. There are no outgoing differentials from this position from page two on. A possible incoming differential on page $m\ge2$ starts at $(p+m,j-m)$. If $-1\le j-m\le j-2$, the size of its remaining ground set satisfies

$$
N-p-m\ge R+(j-m)+1.
$$

Theorem 1 with $k=j-m+2$ gives vanishing in degree $j-m$, since the skeleton through degree $j-m+1$ already suffices to compute that homology. For degree $-1$ this just says the complex has a vertex. All other possible sources are outside the rows. Thus $E^2_{p,j-1}$ survives to the zero limit, proving the bound.

**Proof of sharpness.** In the ordinary chessboard case work over $\mathbb Q$ and take the subspace transforming by the sign of permutations of the $j$ colors. This projection commutes with deletion, by averaging with sign. Orient top simplices in color order. The sign subspace of top chains has coefficients constant on assignments with the same $j$-element image set, since the orientation already contributes the sign. Write these coefficients as a squarefree homogeneous polynomial $f$ of degree $j$ in variables $X_u$ indexed by the available ground elements. The cycle condition says exactly

$$
\partial f=0,\qquad \partial=\sum_u\frac{\partial}{\partial X_u}.
$$

Indeed a codimension-one face lacks one color and its possible extensions range once over the unused elements, with the same boundary sign.

On a board of $2j-1$ available elements this kernel is zero. For the orthonormal monomial basis let $T$ add an unused variable in all possible ways, the adjoint of $\partial$. On degree $j$ in $n$ variables we have $\partial T-T\partial=(n-2j)I$, since the terms exchanging two different variables cancel. Thus for $n=2j-1$ the squared norm of $\partial f$ is the squared norm of $Tf$ plus that of $f$.

Now let $|U|=2j+p$. Choose $W\subset U$ of size $p+2$ and pair the other $2j-2$ elements arbitrarily, writing

$$
g=\prod_{(a,b)}(X_a-X_b).
$$

Choose distinct $u,v\in W$. In the summand omitting $S=W\setminus\{u,v\}$ take the cycle $(X_u-X_v)g$ with any orientation of $S$. Alternate this vector over all permutations of $W$, acting also on the determinant lines. The result is nonzero, since the stabilizer of $S$ in this group acts on the chosen vector by its sign. Its differential vanishes. For $p>0$, each summand in the image omits $p-1$ elements of $W$, leaving three. A squarefree polynomial alternating in three variables must vanish, since in every monomial at least two of the three exponents agree. For $p=0$ there is no outgoing map.

There is no incoming boundary in the color-sign subspace, since the preceding calculation gives zero top cycles in that subspace on $2j-1$ available elements. A boundary in the full complex would project to one in the sign subspace. This proves sharpness. $\square$
