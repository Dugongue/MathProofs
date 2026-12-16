# Diameter bounds for regular simplex cells and Borsuk partitions at equality

## A four-dimensional consequence

Let $K\subset\mathbb R^4$ have diameter one. Suppose its closed convex hull contains the vertices of a regular four-simplex of squared circumradius at least

$$
r_*=\frac{37-\sqrt{585}}{40}=0.3203306688\ldots .
$$

Then $K$ admits a partition into five sets of strictly smaller diameter. Equivalently the sufficient lower bound on the edge length of the contained simplex is $\sqrt{5r_*/2}=0.8948891954\ldots$. The simplex need not support a smallest enclosing ball.

We prove an exact formula in even dimensions for the diameters of the nearest-vertex cells in an intersection of equal balls. At the threshold the closed cells admit diametral pairs. We remove them by changing the labels near a finite configuration indexed by subsets. In particular every diameter-one set in dimension $n=4,5,6,7,8$ whose closed convex hull contains a unit regular $n$-simplex has a partition into $n+1$ sets of strictly smaller diameter.

The four-dimensional conclusion is conditional. [Chalmers](https://arxiv.org/abs/2611.17375) and [Tolmachev](https://arxiv.org/abs/2611.16775) give six-part bounds without the hypothesis on the simplex. [Xiang, Theorems 1.1 and 1.2](https://hexagonmath.org/pdf/2612.02070v1) gives five parts for squared enclosing radius at most $0.30922$ or at least $0.36635$, and under a separate four-point condition. The present hypothesis applies within the intervening range. For instance, take four-space and the five regular vertices of squared radius $1/3$, and adjoin the point on the ray opposite the first vertex at distance $1-1/\sqrt3$ from the origin. The diameter is one, the enclosing radius stays $1/\sqrt3$, and every quadruple has enclosing radius at most $1/\sqrt3$. We do not settle the unrestricted four-dimensional problem.

## The lens and its cells

Fix $n\ge4$, put $N=n+1$, and use the Euclidean model

$$
V=\{x\in\mathbb R^N\mid \textstyle\sum_i x_i=0\}.
$$

For $0<c\le\sqrt2$ let $p_i=(c/2)(e_i-\mathbf1/N)$, a regular simplex with side $c/\sqrt2$ and squared radius $r=nc^2/(4N)$. Put

$$
\mathcal L=\bigcap_{j=1}^N \overline B(p_j,1),
\qquad C_h=\{x\in V:x_h=\max_j x_j\}.
$$

The cone $C_h$ selects $p_h$ as a nearest vertex, allowing ties. Membership in $\mathcal L$ is equivalent to $\|x\|^2-cx_j\le1-r$ for all $j$.

**Theorem.** Set

$$
a=\frac{n+2}{4N},\qquad b=\frac{n+2}{2N\sqrt n},
\qquad aL^2+bcL=1-r,\quad L>0.
$$

Each $\mathcal L\cap C_h$ has diameter at most $L$. Equality holds in even dimension and the inequality is strict in odd dimension. For every compact $K\subset\mathcal L$ with $\operatorname{diam} K\le L$, a cover of $K$ by $N$ compact sets of diameters strictly less than $L$ exists, including in even dimension.

The last statement uses the diameter hypothesis on $K$. The first statement applies to the whole lens.

### Normalization and a lower bound on the squared norms

Divide coordinates by $L$ and put $s=c/L$, $A=a+bs$. The normalized lens satisfies

$$
\|x\|^2-sx_j\le A\qquad(1\le j\le N). \tag{1}
$$

Here $0<s\le2$. Indeed $L\ge c/2$ follows on substituting $c/2$ in the defining quadratic, since

$$
c^2\left(\frac n{4N}+\frac a4+\frac b2\right)
\le\frac n{2N}+\frac a2+b<1.
$$

For the last inequality use $a,b\le3/10$.

Suppose $x,y\in C_h$ satisfy (1) and $\|x-y\|\ge1$. Write $X=\|x\|^2$, $Y=\|y\|^2$, $Q=X+Y$. For $j\ne h$ put $u_j=x_h-x_j$, $v_j=y_h-y_j$. These are nonnegative. Subtracting the mean from the $N$ coordinates obtained by adjoining zero gives the norm identities behind

$$
\|x+y\|^2
=\sum_{j\ne h}(u_j+v_j)^2-
\frac1N\left(\sum_{j\ne h}(u_j+v_j)\right)^2
\ge \frac1N\sum_{j\ne h}(u_j+v_j)^2
\ge \frac1N\sum_{j\ne h}(u_j-v_j)^2
\ge \frac1N\|x-y\|^2.
$$

Consequently $Q\ge (1+1/N)/2=2a$. Equality requires distance one, $u_j+v_j$ constant, $u_jv_j=0$ at every index and $\sum u_j=\sum v_j$. In particular $n$ must be even.

### A matching upper bound

Let $T=(A-X)/s$ and $S=(A-Y)/s$. Both are positive. For instance $T\le0$ forces all $x_j\ge0$ by (1), hence $x=0$ and $T=A/s>0$, a contradiction.

All $x_j+T$ are nonnegative, sum to $NT$ and have maximum $x_h+T$. Comparing the sum of their squares with the maximum times the sum gives

$$
x_h+T\ge T+\frac X{NT}.
$$

The corresponding bound holds for $y$. In the inner product of the two shifted vectors, retaining only the term at $h$ now gives

$$
\|x-y\|^2\le G=
Q+2nTS-\frac2N\left(\frac{XS}{T}+\frac{YT}{S}\right)
-\frac{2XY}{N^2TS}. \tag{2}
$$

For fixed $Q$, the right side is largest at equal squared norms. To see this write $q=Q/2$, $e=(X-Y)/2$, $t=(A-q)/s$ and $P=TS=t^2-e^2/s^2$. Put

$$
H(Q)=(1-2/N)Q+2nt^2-\frac{Q^2}{2N^2t^2}.
$$

Expanding (2) gives

$$
G-H(Q)=-\frac{2ne^2}{s^2}
-\frac{2e^2}{N^2P}
\left(\frac{4NA}{s^2}+\frac{q^2}{s^2t^2}-1\right)\le0,
$$

since $4NA\ge4Na=n+2>s^2$. For $Q\ge2a$ and $t>0$,

$$
H'(Q)=1-\frac2N-\frac{2nt}{s}
-\frac Q{N^2t^2}-\frac{Q^2}{2N^2st^3}<0.
$$

Indeed the sum $2nt/s+Q/(N^2t^2)$ is at least $nt+1/(2N^2t^2)$, whose minimum is $\frac32(n/N)^{2/3}>1$. At $Q=2a$ we have $t=b$ and $H(2a)=1$. Thus all inequalities must be equalities and in particular $Q=2a$.

### All extremal pairs

Let $n=2k$. For each $k$-subset $I$ of $[N]$ put

$$
w_I=\frac1{\sqrt n}\left(\frac kN\mathbf1-\mathbf1_I\right).
$$

The equality conditions above give exactly the pairs $w_I,w_J$ with $I,J$ disjoint and $h$ the unique index outside $I\cup J$. Indeed the common nonzero gap is $1/\sqrt n$ and each point uses $k$ such gaps. Conversely $\|w_I\|^2=a$, $\min_j (w_I)_j=-b$, and the claimed pairs have distance one. This proves the cell assertions by compactness. It also exhibits the obstruction to using the unchanged closed cells at equality.

## Removing the extremal pairs

Work in the normalized coordinates with compact $K$ of diameter at most one. Only even $n$ needs treatment. Use the graph on all $k$-subsets of $[2k+1]$ in which disjoint subsets are adjacent. At $I$, the edges are indexed by $h\notin I$, the edge leading to $J=[N]\setminus(I\cup\{h\})$. This graph is connected, since two sets differing by one exchange have a common neighbor and exchanges connect all the sets.

Call $I$ present if $w_I\in K$. We choose real numbers $\alpha_{Ih}$ at the present vertices, indexed by $h\notin I$, with

$$
\sum_{h\notin I}\alpha_{Ih}=0,\qquad
\alpha_{Ih}+\alpha_{Jh}\ge0
\quad\text{on each edge with both ends present}. \tag{3}
$$

If some vertex is absent, make the edge inequalities strict. Let $d_I$ be the graph distance to the absent vertices and $t_I=(k+1)^{-d_I}$. At a present vertex give one edge going toward a nearest absent vertex the value $-kt_I$ and all other edges the value $t_I$. If one endpoint gives a negative value, the other, when present, gives $(k+1)t_I$. Thus (3) holds strictly on the indicated edges.

If every vertex is present use a circulation with no zero edge. Every edge belongs to a cycle, since the graph has degree $k+1$, contains a cycle and is edge transitive by coordinate permutations. Choose one oriented cycle through each edge, enumerate these cycles starting at zero and add their signed flows with coefficients $2^j$. On each edge the largest participating coefficient exceeds the sum of all smaller ones. At a vertex use the outgoing signed values as $\alpha_{Ih}$. The two ends of an edge have opposite values and the sum at each vertex vanishes.

Choose continuous functions $f_h$ on $V$ equal to $\alpha_{Ih}$ in a neighborhood of each present $w_I$ with $h\notin I$, and equal to zero near $w_I$ when $h\in I$. Disjoint small balls and linear cutoffs in their radii suffice. For $\varepsilon>0$ cover $K$ by the closed regions on which

$$
x_h-\varepsilon f_h(x)
$$

is maximal among the $N$ scores. Suppose arbitrarily small $\varepsilon$ admit a same-region pair at distance one. By a subsequence, compactness and the preceding equality characterization, the label is fixed at $h$ and the pairs converge to $w_I,w_J$ for an edge with both endpoints present. Write the approaching points as $w_I+u,w_J+v$ and put

$$
U=\sum_{j\in I}u_j,\qquad W=\sum_{j\in J}v_j.
$$

For $j\in I$ apply (1) at $w_I+u$, using equality at $w_I$. We get

$$
s u_j\ge\|u\|^2-2U/\sqrt n,\qquad
U\ge\frac{k\|u\|^2}{s+2k/\sqrt n}.
\tag{4}
$$

The same bounds hold at $J$. The winning score is at least the average score outside $I$, where the coordinates of $w_I$ coincide. Using (3) gives

$$
u_h\ge-\frac U{k+1}+\varepsilon\alpha_{Ih},
\qquad
v_h\ge-\frac W{k+1}+\varepsilon\alpha_{Jh}. \tag{5}
$$

Expanding the distance, using $w_I-w_J=(\mathbf1_J-\mathbf1_I)/\sqrt n$, yields

$$
\|u-v\|^2=\frac2{\sqrt n}(2U+2W+u_h+v_h)
\ge \frac2{\sqrt n}\left[\left(2-\frac1{k+1}\right)(U+W)
+\varepsilon(\alpha_{Ih}+\alpha_{Jh})\right]. \tag{6}
$$

We give the remaining estimates for both cases.

**Some vertex absent.** By (4), each $u_j$ inside $I$ is bounded below by $-2U/(s\sqrt n)$ and hence is $O(U)$ in absolute value by summing the other coordinates in $I$. Outside $I$, maximality of the $h$ score gives $u_j\le u_h+O(\varepsilon)$. Equation (6) and the lower bound on $v_h$ in (5) give $u_h\le O(\|u-v\|^2+\varepsilon)$. The coordinates outside $I$ sum to $-U$, so these upper bounds also give lower bounds. Since $U+W=O(\|u-v\|^2)$ by (6), we conclude

$$
\|u\|+\|v\|=O(\|u-v\|^2+\varepsilon).
$$

As $u,v\to0$ this implies $\|u\|+\|v\|=O(\varepsilon)$. The strict edge inequality in (3) now contradicts (6).

**Every vertex present.** At $w_I+u$ compare with the fixed point $w_{[N]\setminus(I\cup\{j\})}$ in $K$ for every $j\notin I$. Distance at most one gives

$$
u_j\ge -2U+\frac{\sqrt n}2\|u\|^2.
$$

Since these coordinates sum to $-U$, they are $O(U)$ in absolute value. Inside $I$ use (4) as before. Thus $\|u\|+\|v\|=O(U+W)=O(\|u-v\|^2)$, forcing $u=v=0$ eventually. But at both exact points a common winner would require $\alpha_{Ih}\le0$ and $\alpha_{Jh}\le0$ by (5), impossible for opposite nonzero edge values.

For some sufficiently small positive $\varepsilon$ no closed region contains a diametral pair. Each region is compact, so every nonempty region has diameter strictly less than one. Restoring the scale proves the theorem.

## Consequences and scope

If the closed convex hull of a diameter-one set contains $p_1,\ldots,p_N$, then the closure of the set lies in $\mathcal L$, since taking closed convex hulls preserves diameter. It suffices that

$$
1-r\le a+bc. \tag{7}
$$

For strict inequality $L<1$, so use the original cells. For equality use the perturbed cover. Assigning overlaps to the first available label gives a partition. For $n=4$ the condition becomes $1-r\le 3/10+(3/10)\sqrt{5r}$, giving the threshold in the opening statement. For a unit regular simplex $c=\sqrt2$ and $1-r=2a$, so (7) is equivalent to $n\le8$.

The threshold (7) is sharp for using the **unchanged closed cells on the whole lens** in even dimension. At equality every cell has a diametral pair. For $n=4$ the extremal configuration is already compatible with a diameter-one set. Take the five anchors and all ten $w_I$. The anchor distances are at most one, all $w_I$ lie in the lens and $\|w_I-w_J\|^2=|I\mathbin{\triangle}J|/4\le1$. Thus the finite configuration genuinely tests the change of labels. Sharpness for the cells does not establish an optimal simplex-size hypothesis for arbitrary partitions.

An equivalent sufficient condition in four dimensions uses five possible centers with no requirement that they belong to the convex hull. If $0<c\le\sqrt2$ and a regular simplex of edge $c/\sqrt2$ has all its vertices at distance at most

$$
\sqrt{\frac{c^2}{5}+\frac3{10}+\frac{3c}{10}}
$$

from every point of the diameter-one set, then five parts suffice. Indeed this gives exactly (1) with $s=c$ and the target diameter normalized to one. No assertion is made that all diameter-one sets admit such centers.

[Back to overview](README.md)
