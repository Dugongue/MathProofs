# A tensor whose slice rank measures the Witt index

Let $K$ have characteristic different from two. Fix a nondegenerate symmetric bilinear form $B$ on $H$ of dimension $2s$, $s\ge1$. Let $w$ be its Witt index, the largest dimension of a totally isotropic subspace. Make the following commutative algebra of dimension $n=2s+2$:

$$
A=K1\oplus H\oplus Kz,\qquad
uv=B(u,v)z\quad(u,v\in H),\qquad zH=z^2=0 .
$$

Let $\lambda$ extract the $z$ coefficient. The pairing $\lambda(ab)$ is perfect. After diagonalizing and rescaling over an algebraic closure, this is precisely the algebra with $2s$ branches of height two in [the rank theorem for branched algebras](Sparse.md).

On the complete tripartite graph with $l\ge1$ vertices in each part, put a variable $x_v\in A$ at each vertex in its own slot and $y_{uv}\in A$ on each edge in the missing slot. Define

$$
T=\sum_{uv}\lambda(x_u x_v y_{uv}).
$$

Equivalently this is the tensor product of the ordinary private-coordinate graph tensor with the trilinear multiplication form of $A$. It uses the construction of [the jet rank theorem](Jets.md) with a different coefficient algebra.

## Exact ranks

Over the given ground field the slice rank is

$$
\boxed{\operatorname{SR}_K(T)=l\left(3+\min\{3l,\ 2s+l,\ 4s-w\}\right).}
\tag{1}
$$

For $l\ge s$ the geometric rank is

$$
\boxed{\operatorname{GR}(T)=3(s+1)l-\binom{s}{2}.}
\tag{2}
$$

In particular for $l\ge 2s$ the slice rank determines $w$ exactly. For positive definite $B$ over the reals and $l\ge 2s$ the drop on passing to the complex numbers is $sl$. For a finite field of odd order and a nonsplit form the drop on passing to the quadratic extension is $l$ already for $l\ge s+1$. Even over an algebraically closed field the gap between slice and geometric ranks for $l\ge s$ is $\binom{s}{2}$.

## Reduction of slice rank to three subspaces

Slice rank equals the minimum sum of codimensions of three subspaces on whose product the form vanishes. In one direction kill the linear factors of the slices. In the other choose adapted bases and group monomials by a coordinate outside the three subspaces.

One can take the subspaces to split across the individual vertex and edge variables over $K$ itself. Assign distinct positive powers of two as integer weights to vertices and the negative sum of the two endpoint weights to each edge. These weights are all distinct and each term has weight zero. Scale every variable by the corresponding power of an indeterminate $t$. In each of the three subspaces choose a row echelon basis in order of increasing weight, with a fixed basis inside each block. Divide each scaled basis vector by the power at its first nonzero block. The resulting vectors have polynomial entries and remain independent at zero by the pivots. Their trilinear evaluations vanish identically over $K(t)$ by invariance and multilinearity. Specializing at zero proves the assertion even for finite $K$.

For given vertex subspaces $U_v\subset A$ the best edge subspace is the annihilator of the span $U_u U_v$ under the perfect pairing. Thus the cost is

$$
\sum_v(n-\dim U_v)+\sum_{uv}\dim(U_u U_v).
$$

Choose one vertex independently and uniformly from each part. The expected value of the following expression on their subspaces is the cost divided by $l$:

$$
\sum_{i=1}^3(n-\dim U_i)+l\sum_{i<j}\dim(U_i U_j).
\tag{3}
$$

Repeating a minimizing triple throughout the parts realizes that expectation. Hence it suffices to minimize (3).

If a subspace contains a unit, its product with any other subspace has dimension at least that of the other. Setting both other subspaces to zero never increases cost. The optimum in this case is $2n$. Otherwise all three lie in $J=H\oplus Kz$ and we may adjoin $Kz$ to each for free. Write them as $L_i\oplus Kz$ and put $d_i=\dim L_i$. Each pair contributes one precisely when the two $L_i$ are not orthogonal. If there are $r$ such pairs, (3) is

$$
3+6s-\sum_i d_i+lr .
$$

For $r=3$ the maximum dimension sum is $6s$. For $r=1,2$ it is at most $4s$ since there is an orthogonal pair, and $H,H,0$ attains $4s$ with $r=1$. For $r=0$,

$$
\sum_i d_i\le 2s+\dim(L_1\cap L_2)\le 2s+w
$$

since $L_3\subset(L_1+L_2)^\perp$ and the intersection is totally isotropic. Equality is attained by $I,I,I^\perp$ with $I$ maximal totally isotropic of dimension $w$. Comparing the costs gives (1), since $2n>3+4s-w$.

## Geometric rank as an incidence dimension

Work over the algebraic closure. The geometric rank equals the codimension in $A^{3l}$ of

$$
X=\{(x_v):x_ux_v=0\text{ for every edge}\}.
$$

Indeed fix the vertex entries of the first two parts, subject to their mutual edge equations, and put $M$ equal to the ideal they generate. In $X$ each third-part vertex lies in $\operatorname{Ann} M$, of codimension $\dim M$ by the perfect pairing and the ideal property. In the bilinear zero locus defining geometric rank the edge variables incident to that vertex have to give zero under a linear map with image $M$. This costs the same codimension. Stratifying the base by $\dim M$ makes both statements vector-bundle counts.

If some vertex entry is a unit, both other parts vanish, giving codimension $2nl$. Otherwise all entries lie in $J$. This costs $3l$, the $z$ components are free, and we need the dimension of triples of lists in $H^l$ with pairwise orthogonal spans across lists.

Let the first two spans be $U,V$ of dimensions $a,b$, put $i=\dim(U\cap U^\perp)$ and $j=\dim(U\cap V)$. The first span varies in dimension

$$
a(2s-a)-i(i+1)/2.
$$

Indeed choose its radical $R$ first. Isotropic $i$-planes vary in dimension $i(2s-i)-i(i+1)/2$. In the space of independent ordered frames the symmetric Gram equations have independent differentials, since the pairing with the frame surjects onto $K^i$ and two is invertible. Passing to planes subtracts $i^2$. Now choose a nondegenerate $(a-i)$-plane in $R^\perp/R$, an open Grassmannian condition. Adding the dimensions gives the formula.

For $V\subset U^\perp$, first choose its intersection of dimension $j$ with $R$, then its image in $U^\perp/R$, then the lift modulo that intersection. These choices contribute

$$
j(i-j)+(b-j)(2s-a-i-b+j)+(b-j)(i-j)
=j(i-j)+(b-j)(2s-a-b).
$$

Spanning lists add $l(a+b)$ dimensions. The third list lies freely in $((U+V)^\perp)^l$, giving total list contribution $l(2s+j)$. As $i\ge j$, the expression $-i(i+1)/2+j(i-j)$ is at most $-j(j+1)/2$.

Put $a=j+x$, $b=j+y$, $t=s-j$. The resulting upper bound on the dimension of the three lists is

$$
l(2s+j)+2sj-\tfrac32 j^2-\tfrac12 j
+2t(x+y)-x^2-xy-y^2.
$$

The last four terms involving $x,y$ are at most $4t^2/3$, by completing squares about $x=y=2t/3$. The difference from $3sl+\binom{s}{2}$ is therefore at most

$$
(s+\tfrac12-l)t-t^2/6.
$$

For $l\ge s$ and integer $t\ge0$ this is strictly less than one. Integrality proves the bound. It is attained by taking all lists to span the same maximal isotropic $s$-plane. These planes vary in dimension $\binom{s}{2}$ and the lists recover the plane. Subtracting the dimension from $6sl$ and adding $3l$ proves (2), since the unit stratum has larger codimension.

## Analytic rank over finite fields

Fix $K=\mathbb F_q$ with $q$ odd. Let $M_w$ count the totally isotropic $w$-planes defined over $K$. For fixed $s,q$ as $l\to\infty$ the bias has the asymptotic

$$
q^{-(3+4s-w)l}\big(C+O(q^{-l})\big),\qquad
C=\begin{cases}
M_s & w=s,\\
3(q+2)M_{s-1} & w=s-1.
\end{cases}
$$

In particular the limiting analytic rank divided by $l$ equals the eventual slice rank divided by $l$.

To see the two possibilities for $w$, split off hyperbolic planes successively. An isotropic vector pairs to one with a suitable vector, which can be made isotropic by subtracting half its norm times the first vector. Every nondegenerate ternary diagonal form represents zero nontrivially, since the sets of values of $a x^2$ and $-c-b y^2$ each have $(q+1)/2$ elements and intersect for nonzero $a,b,c$. The remaining anisotropic part thus has dimension zero or two. Every ground-field scalar becomes a square in the quadratic extension, so the binary remainder splits there.

Averaging over edge variables gives the probability of $X$. Unit configurations contribute at most $3q^{-2nl}$. For radical entries, each fixed triple of pairwise orthogonal spans contributes a probability

$$
q^{-(3+6s-\sum d_i)l}(1+O(q^{-l})),
$$

since lists in a fixed space fail to span only if contained in one of finitely many hyperplanes. Only dimension sum $2s+w$ contributes to the leading term. Equality forces each pair intersection to be a maximal isotropic $w$-plane. They coincide, since any two are mutually orthogonal and their sum would otherwise exceed $w$. Denote the common plane by $I$. In $I^\perp/I$ the three images have dimensions summing to $2s-2w$ and are pairwise orthogonal. In the split case they are zero. Otherwise this quotient is an anisotropic plane. The images are the whole plane in one of three positions, or two perpendicular lines and a zero. The latter gives $3(q+1)$ ordered choices, proving the stated constants.
