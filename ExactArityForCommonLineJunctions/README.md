# An exact threshold for common line junctions on smooth rational intersections of quadrics

A junction of a finite list of points on $X$ is a point different from every listed point and joined to each by a line on $X$. Points, lines and junctions are taken over the indicated field.

**Theorem.** Fix $m\ge2$. Assume [the Diophantine definition of the integers by Bhargava and Burungale](https://arxiv.org/abs/2611.16130). There is a smooth rational Fano complete intersection $X/\mathbb Q$ of quadrics, with $m-1$ fixed rational marks and a disjoint line of variable marks $p(t)$, such that

1. Every list of at most $m-1$ points anywhere on $X$ has a junction, over every extension of $\mathbb Q$.
2. For the fixed marks together with $p(t)$, existence of a junction is computably enumerable complete on $t\in\mathbb N$ over $\mathbb Q$, and always true over every completion.

In particular for $m=3$ the entire rational line graph has diameter two and the existence of a common neighbour of three points is undecidable, even with two fixed points and the third on a fixed line. For $m=2$ the entire rational line graph has diameter three and the distances from a fixed point to the specified marks are exactly two or three. Distinguishing the two values is undecidable even with an explicit three-line chain.

The geometric assertion is independent of the Diophantine input. For any projective family $W\to\mathbb P^1$ over $\mathbb Q$ the construction realizes its rational fibres as the junctions at all finite parameters. The forward map from witnesses also works over arbitrary extensions. The ambient dimension can be increased arbitrarily.

## 1. Witness variables and the large linear space

Use a Segre and sufficiently high Veronese embedding of $W\subset\mathbb P^1\times\mathbb P^h$. With ordered tensor coordinates $z_{iI}$, $i=0,1$, points over $[A:B]$ have coordinates $A d_I,B d_I$ with some $d_I\ne0$. The image is cut out set-theoretically by quadrics $Q_j(z)$. Indeed the Veronese equations are quadratic and each earlier equation can be multiplied by all complementary monomials to twice the Veronese degree, then written as quadrics. Linear identifications of tensor coordinates can be multiplied by every coordinate. Write $n_z$ for the number of $z$ variables.

Take $s$ equations, indexed from $0$ to $s-1$, with $s$ sufficiently large as specified below. There are four coordinate blocks.

* The mark coordinates are $a_1,\ldots,a_{m-1},A,B$.
* The block $L$ has $l_{j,i}$ for $1\le j<m$, $0\le i<s$, omitting $(1,4),(1,5)$, and four more coordinates $l_{*,i}$ for $i\in P=\{0,1,2,3\}$.
* The witness block is $z$.
* The auxiliary block is $w$ of arbitrarily large size $N$.

Thus $\dim L=(m-1)s+2$ as a vector space. The linear space with only $L$ nonzero will lie on $X$. For any list of $r\le m-1$ points, the simultaneous polar equations on $L$ are at most $rs$ linear equations. Their kernel has dimension at least two. Over an infinite field one can choose a projective point there avoiding the finite list. Both endpoints lie on every quadric and the mixed coefficient vanishes, giving the required lines.

## 2. The equations

The fixed marks are the coordinate points $e_{a_j}$, and $p(t)$ has only $(A,B)=(1,t)$ nonzero. Include the whole projective line of such marks. For each index $i$ put

$$
 T_i=\sum_{j:(j,i)\ {\rm present}} a_j l_{j,i}
       +\begin{cases} A l_{*,i}+B l_{1,6+i},&i\in P,\\0,&i\notin P.\end{cases}
$$

Take $s\ge10$ and $\dim L>m+1+n_z$. There are $m+1$ different $L$ coordinates occurring in $T_0$. Pair the remaining $L$ coordinates individually with all $z$ coordinates and then with distinct $w$ coordinates, using each remaining $L$ coordinate once. Call the sum of these products $D$. The first equation is

$$
 F_0=T_0+D+\sum_k w_k^2 .
$$

It is nonsingular, by the disjoint two-coordinate blocks and remaining single squares.

For the other indices define additional terms $E_i$ by the following rules, taking all named auxiliary coordinates distinct.

* Set $E_i=0$ for $i=1,2,3$.
* Set $E_4=A a_1+B w_1$ and $E_5=B a_1+A w_2$.
* For each $2\le j<m$ allocate one further index to $A a_j+B w^{(j)}$.
* For each $I$ allocate one further index to $A z_{1I}-B z_{0I}$.
* At every still unused index take $E_i=A w^{(i,0)}+B w^{(i,1)}$.

Choose $s$ large enough for these allocations and for the $Q_j$ to be listed in $s-1$ slots independently. Pad that list by zero forms. The remaining equations are

$$
 F_i=T_i+E_i+Q_i(z)+P_i(w,L,z),\qquad 1\le i<s,
$$

where the $P_i$ are general quadratic forms every monomial of which contains a $w$ variable. They contain no mark coordinates. The stated marks, their variable line and $\mathbb P(L)$ lie on all equations. Reusing a $w$ coordinate of $D$ among the $E_i$ is harmless.

## 3. The exact junctions

Let $R$ be a possible junction at a finite parameter $t$, denoting its coordinates by the same letters as the variables. The polar conditions from $e_{a_1}$ in rows 4 and 5 first force $A=B=0$. From the fixed marks all the present coordinates $l_{j,i}$ are now zero, since any extra derivatives in $a_j$ are multiples of $A$ or $B$. The polar equations from $p(t)$ in the four rows of $P$ next give $l_{*,i}=0$. Thus the entire $L$ block vanishes.

The equation $F_0=0$ is now $\sum w_k^2=0$. Over $\mathbb Q$ this kills the entire auxiliary block. The polar equations from $p(t)$ in row 4 and the rows for $j\ge2$ then give all $a_j=0$. The remaining polar tests are exactly $z_{1I}=t z_{0I}$, and the equations at $R$ reduce to $Q_i(z)=0$. The projective point $[z]$ is therefore a point of $W_{[1:t]}$. Conversely every such witness gives a junction with only $z$ nonzero, by substitution. This latter statement holds over every extension, regardless of whether the sum of squares is anisotropic there.

## 4. Geometric smoothness

We work over an algebraic closure. On $w\ne0$ the available perturbations include all quadrics in $w$, hence have no base points. Starting with the smooth $F_0=0$, successive Bertini applications give smoothness of the expected codimension there for general perturbations. One may at each step take the linear system generated by the fixed part and the perturbations and then use its open chart where the fixed part has coefficient one.

On $w=0$ but $(L,z)\ne0$ the $w$ derivatives of the $P_i$ are independently arbitrary at each fixed point, by the mixed monomials. If the gradients are dependent, some coefficient of a row $i\ge1$ in a nontrivial dependence is nonzero since $F_0$ is nonsingular. For fixed projective coefficients of that dependence the vanishing of its $w$-derivative vector imposes $N$ independent conditions on the perturbations. The point space on $w=0$ has dimension $m+\dim L+n_z$ and the dependence coefficients have dimension $s-1$. Take $N$ larger than the sum. The bad incidence then cannot dominate the parameter space.

It remains to check points with only mark coordinates nonzero. Suppose $\sum_i \lambda_i\,dF_i=0$ there.

* If some $a_j\ne0$ for $j\ge2$, the $l_{j,i}$ derivatives give all $\lambda_i=0$.
* If $a_1\ne0$, the $l_{1,i}$ derivatives for $i\in P$ give $\lambda_i=0$ on $P$. Since the $B$ terms of the $T_i$ occur only in these four rows, the other present $l_{1,i}$ derivatives now kill all coefficients except $\lambda_4,\lambda_5$. The $A,B$ derivatives kill these two by $a_1\ne0$.
* Otherwise $(A,B)\ne(0,0)$. The $l_{*,i}$ or $l_{1,6+i}$ derivatives kill all coefficients on $P$. The remaining $E_i$ gradients are independent. For rows 4 and 5 these are $A\,da_1+B\,dw_1$ and $B\,da_1+A\,dw_2$, independent also at either coordinate point. Each other row uses a separate pair of coordinates with nonzero coefficient vector $(A,B)$ or $(-B,A)$.

Thus every point has the required gradient rank. The general choices can be made effectively over $\mathbb Q$ by enumeration and projective Jacobian tests.

## 5. Rationality and the application

The dimension gives the Fano property by adjunction, and smooth projective complete intersections of this positive dimension are geometrically connected and hence integral. For rationality, all equations are linear in $L$ once the other coordinates are fixed. Their $s$ coefficient rows have rank $s$ at a general choice of the other coordinates. Indeed choose a $w$ coordinate paired with an $L$ coordinate in $D$, put it equal to one and all other non-$L$ coordinates zero. The first row is nonzero and the remaining rows can be made arbitrary by the free $wL$ terms. This is another nonempty open requirement on the perturbations and can be checked together with smoothness. On the open chart of a nonzero minor one solves for $s$ coordinates of $L$, leaving an affine rational parametrization after projective normalization.

Take a computably enumerable complete subset of $\mathbb N$. By Davis–Putnam–Robinson–Matiyasevich and the cited Diophantine definition it is the rational image of an affine variety under projection. Take a projective closure over the parameter line and apply [Poonen's Theorem 1.3](https://arxiv.org/pdf/0712.1782) to the original affine open. The resulting projective family has precisely the prescribed rational image. Adjoin the disjoint product of the line with the root scheme of $(T^2-13)(T^2-17)(T^2-221)$. This supplies witnesses at every completion and no new rational ones. Use $17$ at two and thirteen, $13$ at seventeen and the real place, and the quadratic character elsewhere. The equivalence of Section 3 gives the lower bound and enumeration of rational points gives the upper bound.

For $m=3$ the diameter is exactly two since there exist nonadjacent marks, for example $e_{a_1}$ and $p(0)$ by row 4. For $m=2$ every point joins a point of $\mathbb P(L)$ by Section 1. Thus any two points can be connected in at most three steps by joining their respective neighbours inside this linear space. These neighbours can be chosen distinct by linear algebra, giving explicit chains. Row 4 excludes direct adjacency of $e_{a_1}$ and $p(t)$ at every finite parameter. They have distance two precisely in the positive instances and distance three otherwise. Negative instances exist, so the diameter is three. This completes the proof.
