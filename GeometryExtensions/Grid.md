# Few edge lengths on the integer grid

Suppose the vertices of a finite simple graph are partitioned into bags of size at most $w\ge1$ indexed by a rooted forest with at most $D\ge1$ children per node. Each edge stays within one bag or joins a parent bag to a child bag.

**Theorem.** There is an injective drawing in $\mathbb Z^2$ with no third vertex on any edge's supporting line and at most

$$
w^2-w+(2w-1)D
$$

distinct edge lengths. Crossings are allowed. No bound on the grid size is asserted.

Consequently graphs of treewidth at most $k$ and maximum degree $\Delta\ge1$ admit such drawings with $O((k+1)^2\Delta^2)$ lengths. Indeed [Distel, Kaul, Kaul and Wood, Theorem 2](https://arxiv.org/abs/2604.05690) give $w=(k+1)(8\Delta-3)$ and $D=4\Delta-1$. For distance-number background see [Carmi et al.](https://www.combinatorics.org/v15i1r107).

## Proof

Identify the plane with $\mathbb C$. Put $z=(3+4i)/5$, a unit of infinite multiplicative order since $z+z^{-1}=6/5$ is not an algebraic integer. Choose a transcendental unit complex number $a$. Give siblings distinct labels in $\{0,\ldots,D-1\}$ and give the vertices of each bag distinct slots in $\{0,\ldots,w-1\}$. Work within one tree. The bag at depth $m$ has a word of labels $\ell_1,\ldots,\ell_m$ along its root path. Place slot $j$ at

$$
X=b\sum_{h=1}^m a^{h-1}z^{\ell_h}+ca^m z^j
$$

for complex parameters $b,c$.

These linear forms are distinct. The coefficient of $c$ determines depth and slot by transcendence, and the coefficient of $b$ then determines the whole word. For an edge with forms $X,Y$ the coefficients of $c$ differ. If a third vertex $W$ were identically collinear with the endpoints, the two complex forms $Y-X,W-X$ would have to be dependent, since independent forms can take values $1,i$ simultaneously. The proportionality factor would be real. But the three coefficients of $c$ lie on the unit circle, whose intersection with the real line through the first two consists only of those two points. The factor would be zero or one, contradicting distinctness of the forms.

Hence finitely many nonzero real polynomial inequalities in the coordinates of $b,c$ suffice for injectivity and edge-line avoidance. Their simultaneous nonvanishing holds on a dense open set. The conditions remain true under small perturbations of all parameters. Rational points are dense on the unit circle by the parametrization $(1+iu)/(1-iu)$ for rational $u$, so choose $a$ there and $b,c$ Gaussian rational. Use the same parameters for all trees, imposing all their finitely many conditions at once. Translate trees successively by integer vectors avoiding the finitely many forbidden lines and points from edges and vertices of different trees. Clear denominators with one dilation.

Within bags the lengths before dilation have the form $|c|\cdot|1-z^h|$ for $1\le h<w$. For a child of label $\ell$ and parent and child slots $j,k$, divide the edge vector by the unit $a^m z^\ell$ with $m$ the parent depth. Its length becomes

$$
|b+ca z^{k-\ell}-c z^{j-\ell}|.
$$

The exponent pairs lie in $D$ diagonal translates of a $w$ by $w$ lattice square. The first contributes $w^2$ pairs and each further square adds at most $w^2-(w-1)^2=2w-1$. Adding the within-bag lengths gives the claimed bound.
