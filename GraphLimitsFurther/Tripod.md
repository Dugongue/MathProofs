# A character proof of the Johnson tripod bound

For $J(n,k)$ the vertices are the $k$-subsets of an $n$-element set, adjacent when they share $k-1$ elements. The tripod constant $L$ maximizes the sum of edge distances over assignments of vertices to three sites with a pseudometric $d$ satisfying

$$
2p^\top d p\le 1
$$

for every probability vector on the three sites. Every three-point pseudometric is realized by a tripod, since the three leg lengths are the half-sums of the two incident distances minus half the opposite distance.

We give a direct proof of the upper bound in [Justin Bronder, Theorem 3.4](https://hexagonmath.org/pdf/2612.12801v1#page=7) and determine the structure forced by equality. The application to eight points concerns [Open Problem 7.2](https://hexagonmath.org/pdf/2612.12801v1#page=14) of the same work.

**Theorem.** The bounds are

$$
L(J(7,3))\le\frac{648}{5},\qquad L(J(8,4))\le\frac{1728}{5}.
$$

At equality on seven points the three cross-edge counts, in descending order, are $(90,36,36)$. The color class opposite the largest count consists of a Fano plane with one line deleted.

## A Fano plane admits no balanced split of its complement

Let $\mathcal F$ be a family of triples on seven points covering every pair once. Suppose each triple outside $\mathcal F$ receives sign $+1$ or $-1$, with the four signed triples containing any given pair summing to zero.

Fix a line $U\in\mathcal F$. The other six lines each meet $U$ once. Indeed each point of $U$ lies on two further lines and none can meet $U$ twice. For each $u\in U$ the other two lines through $u$ induce a perfect matching on the four outside points $V$. The three matchings partition the six pairs of $V$. Identify $V$ with $\mathbb F_2^2$ and label each $u$ by the nonzero direction of its matching, so the pairs in it have the form $\{v,v+u\}$.

For each nonzero direction $h$ let $\chi_h$ be the sign character with kernel $\{0,h\}$. The constant function and these three characters are an orthogonal basis of the real functions on $V$. Any balanced sign function on $V$ is $\pm\chi_h$ for one $h$, since its two positive entries form a pair of some direction. A function constant on all pairs of direction $h$ lies in the span of $1,\chi_h$.

For distinct $u,w\in U$ write $P_{uw}(v)$ for the sign on $\{u,w,v\}$. Each $P_{uw}$ is balanced. Write $R_{u,h}(v)$ for the sign on $\{u,v,v+h\}$ when $h\ne u$. It is constant on pairs of direction $h$. Applying the balance condition to $\{u,v\}$ gives the function identity

$$
\sum_{w\in U\setminus\{u\}}P_{uw}
+\sum_{h\in U\setminus\{u\}}R_{u,h}=0.
$$

The second sum has zero $\chi_u$ coefficient. Thus either both $P$ functions incident to $u$ have direction $u$ with opposite signs, or neither has direction $u$.

In the first case neither of the other two vertices can have an incident function of its own direction. The third edge therefore also has direction $u$. At one of the other two vertices the two incident functions coincide. The two $R$ functions there must both equal their negative pointwise, since they take values in $\{\pm1\}$. This is impossible because one of those $R$ functions has direction different from $u$ and cannot equal $\pm\chi_u$.

In the second case at all three vertices, each $P_{uw}$ has the direction of the remaining vertex. Write its sign multiplier as $\sigma_h$ when this direction is $h$. In the displayed identity the $\chi_h$ coefficient of $R_{u,h}$ must then be $-\sigma_h$ whenever $h\ne u$. A sign function with such a coefficient equals $-\sigma_h\chi_h$.

Now fix a pair $\{v,v+h\}$ in $V$. Its two signed completions in $U$ have the same sign. The two completions in $V$ must therefore have the same opposite sign. Every two triples inside $V$ intersect in a pair, so all four such triples have the same sign. But for the other pair of direction $h$ the value of $\chi_h$ changes sign, forcing the signs of the completions in $V$ to change as well. This contradiction proves the claim.

In particular any two-coloring of the complement cuts at most $81$ edges there. Its $21$ four-vertex pair-cliques contribute at most $4$ each. If a clique is split $1+3$, its pair has odd multiplicity in the first color class. These odd pairs form an even-degree graph, since each triple containing a point contributes two incident pairs. Thus there are at least three such pairs if any occur. A monochromatic clique alone loses four edges, and the all-balanced case was excluded above.

## The weighted deficit on seven points

Color the triples $A,B,C$ and relabel so the edge counts are

$$
x=e(A,B)\ge y=e(A,C)\ge z=e(B,C).
$$

Write $s=x+y$, $t=x+y+z$, and $D=3x+2y+2z=x+2t$. The $21$ pair-cliques are copies of $K_5$ partitioning the edges. A two-color cut in each has size at most six, and a three-color cut at most eight. Thus $s\le126$ and $t\le168$. All vertex degrees are even, so $x,y,z$ have the same parity.

Let $c_e$ count the triples in $C$ containing a given ground-set pair $e$. In its clique the contribution to $D$ is at most

$$
3\left\lfloor\frac{(5-c_e)^2}{4}\right\rfloor+2c_e(5-c_e).
$$

For $c_e=0,1,2,3,4,5$ the shortfall of this bound from $20$ is respectively $2,0,2,5,12,20$. Suppose $D\ge414$, so the total shortfall is at most six. Multiplicities four and five are excluded. A multiplicity three would leave all others equal to one, contradicting $\sum_e c_e=3|C|$.

The pairs with $c_e=0$ or $2$ form an even-degree graph, since at each point the sum of $c_e-1$ over incident pairs is even. There are at most three such pairs. If none occur then $C$ is a Fano plane, and the preceding bound gives $D\le3\cdot81+2\cdot84=411$. Otherwise they form a triangle $U$, all with the same multiplicity by divisibility of $\sum_e c_e$ by three. Now $D=414$ and every clique attains its individual bound.

If the three multiplicities are zero, adding the triple $U$ to $C$ gives a Fano plane. Also $y+z=18\cdot4=72$, so $x=90$ and $y=z=36$ by $s\le126$.

If the three multiplicities are two, then $|C|=8$ and $U$ itself belongs to $C$. Indeed, otherwise six distinct triples of $C$ containing two points of $U$ exhaust the twelve mixed pairs. The remaining two triples must lie in the four outside points, where they would share a pair of multiplicity at least two. This is impossible. In each doubled clique the colors $A,B$ occur with counts one and two in some order. Everywhere else both occur twice. The pairs with $A$-count one form an even-degree subgraph of the triangle, hence are either all three or none. Consequently the same color occurs once in all three doubled cliques. Moving the triple $U$ from $C$ to that color leaves a Fano plane and a balanced split of its complement, a contradiction.

## Bounding the tripod value

Let $\Phi(x,y,z)$ be the largest edge sum for these counts over normalized three-site pseudometrics. It is convex since it is a supremum of linear functions. It is symmetric because every permutation of the three edges comes from relabeling the sites. For decreasingly ordered counts it suffices to use decreasingly ordered distances by rearrangement. Therefore $\Phi$ is nondecreasing in the three partial sums $x,s,t$ jointly, by summation by parts.

Every distance is at most one by the two-site test. For positive counts, using the probability vector proportional to $(xy,xz,yz)$ on $A,B,C$ gives

$$
\Phi(x,y,z)\le\frac{(xy+xz+yz)^2}{4xyz}.
$$

For $(90,36,36)$ this gives $648/5$. It remains to exclude equality when $D<414$.

For even counts take $(d,b)=(412,168)$ and for odd counts take $(d,b)=(413,167)$. In both cases $D\le d$ and $t\le b$ by parity. Since $z\le y$,

$$
t\le\min\{b,(d-x)/2,252-x\}.
$$

The upper envelope allowed by these three inequalities is piecewise linear, with breaks at $x=d-2b$ and $x=504-d$. Holding $s=126$ on this boundary gives the following two polygonal paths of sorted count triples starting at the first break,

$$
\begin{aligned}
(76,50,42)&\longrightarrow(92,34,34)\longrightarrow(126,0,0),\\
(79,47,41)&\longrightarrow(91,35,35)\longrightarrow(126,0,0).
\end{aligned}
$$

For $x$ below the first break the initial triple dominates all three partial sums. For larger $x$ the point on the corresponding path with that same $x$ dominates the partial sums. By convexity it suffices to bound the values at the vertices of the paths. The terminal value is at most $126$. The four positive triples have respective upper bounds

$$
\frac{9092^2}{4\cdot76\cdot50\cdot42},\qquad
126+\frac{34^2}{4\cdot92},\qquad
\frac{8879^2}{4\cdot79\cdot47\cdot41},\qquad
126+\frac{35^2}{4\cdot91},
$$

all strictly below $648/5$ by cross multiplication. This proves the seven-point bound and the asserted equality structure.

Finally, each of the eight families of four-sets containing a specified point induces $J(7,3)$ after deletion of that point. Every edge of $J(8,4)$ lies in three such families. Summing the seven-point inequality for the same tripod on all eight families gives $3L(J(8,4))\le 8\cdot648/5$, as claimed.
