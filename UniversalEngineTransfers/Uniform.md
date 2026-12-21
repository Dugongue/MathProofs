# Bounded integer sequences and uniformly continuous witnesses

Let $(F_e)_{e\ge0}$ be a countable family of closed subsets of the product of discrete integer lines $\mathbb Z^{\mathbb N}$. There is one countable zero-one matrix, with disjoint marked identity blocks of size four, having the following properties simultaneously for $0\le t<1/4$. The domain $Y_t$ consists of all pairs of probability laws with expected cost at most $t$. Give it the sum of the two $\ell^1$ distances. For each $e$ there is a target block sphere $D_e$ and a sequence of observation block spheres.

* Degrees on the observations identify the quotient by path components of the space of continuous retractions onto $D_e$ homeomorphically with $F_e$.
* For a class indexed by $x\in F_e$, the following conditions are equivalent. The sequence $x$ is bounded. The class contains a uniformly continuous retraction. The class contains a Lipschitz retraction.
* For bounded $x$ the Lipschitz constant can be taken at most $B(\|x\|_\infty)/\sqrt{1/4-t}$, where the function $B$ is finite and independent of $e,t$.

The construction uses separate degree selectors for the targets. Imposing the affine mark of [Affine.md](Affine.md) would have an additional effect here. A nonzero degree on its slope sphere forces unbounded degrees across the isometric target blocks and so precludes uniform continuity.

## A bounded encoding of closed sets

We need polynomial equations with unique auxiliary coordinates, using only finitely many local equation types. They must have bounded witnesses on every bounded input, uniformly in the lengths and values appearing in the forbidden cylinders.

Represent each integer $x_i=u-v$ with $uv=0$ and $u,v$ nonnegative. For either nonnegative integer $a$ use $a_0=a$ and the equations

$$
b_j^2=b_j,\quad a_j=b_j+a_{j+1},\quad (1-b_j)a_j=0,
\quad (1-b_j)b_{j+1}=0,\quad y_j=b_j(1+4y_{j+1}).
$$

The bits are nonincreasing. They cannot all be one, since then $3y_0+1$ would be divisible by every power of four. Once a bit is zero, the corresponding $a_j,y_j$ and all subsequent values vanish. Consequently there are exactly $a$ initial ones and the representation exists uniquely precisely for nonnegative $a$. The decomposition $u,v$ is unique too. When $|x_i|\le M$, all these coordinates are bounded by $1+M+4^M$.

A positive value $x_i=s$ is recognized by the two bits $b_{s-1}=1,b_s=0$ of its positive part. Use the negative part for a negative value and the two initial zero bits for zero. Thus a forbidden finite tuple can be excluded by forming the product of its matching bits or their complements with binary multiplication gates and requiring the output to vanish. The empty forbidden tuple means that the constant one must vanish. All intermediate gate values are bits. In particular large constants in cylinder descriptions select coordinate indices and do not force large auxiliary values. Each auxiliary coordinate depends continuously on the original sequence in the product topology.

## Selecting the target

Use one scale variable $h$ and one selector $s_e$ per closed set. Impose

$$
s_e^2=h s_e,\qquad s_e s_f=0\quad(e\ne f).
$$

For each $e$ give its equation system private variables. Homogenize the equations using $s_e$ in place of the unit and bringing every term to degree two. For every private variable $a$ require $(h-s_e)a=0$. If the sphere representing $s_e$ is the target, then $s_e=1$ forces $h=1$ and all other selectors zero. The other private systems vanish identically and the selected system is the one just constructed. Thus its full coordinates are uniquely determined by $x\in F_e$ and are uniformly bounded in terms of $\|x\|_\infty$ when finite.

Apply [Diagrams.md](Diagrams.md), [Towers.md](Towers.md) and [Completion.md](Completion.md). Realize all arithmetic summands as disjoint tetrahedral boundaries joined to a common central vertex by separate edges. Each equation uses two private auxiliary spheres and two four-cells. For each target take a cofinal tower containing its sphere throughout. Tree collapse identifies that sphere with a fixed wedge summand, so the relative class and loop arguments apply without a change of basis. These give the asserted classification of continuous retractions. The matrix is the nonincidence matrix with all nonempty faces of the resulting complex as columns.

There are only finitely many local equation types up to relabeling. The simplicial models of the joins, cones and relative subdivisions may therefore be chosen from a fixed finite list. In particular the complex $K$ in this construction has a uniform bound $s$ on the number of vertices of any face. Every nonface contains a nonface pair or all four vertices of one retained tetrahedral boundary. The retained boundaries are vertex-disjoint.

## A uniform comparison on infinitely many letters

Here is a dimension-controlled version of [Recovery.md](Recovery.md) that avoids any dependence on the number of rows. Put $c=1/4$, $\alpha=1/8$, $d=Cq$. For each retained four-vertex set $A$ write $\bar p_A=\sum_{i\in A}p_i/4$ and set

$$
u_i=c+\alpha(p_i-\bar p_A)\quad(i\in A),\qquad
u_i=1/2\quad\text{otherwise}.
$$

Let $g_i=u_i-d_i$ and $w_i=\max(g_i,0)$. The support of $w$ contains no nonface pair since $u_i\le1/2$ and each such pair has $d_i+d_j\ge1$. On each retained set $\sum_{i\in A}u_i=1\le\sum_{i\in A}d_i$, excluding full support there. Hence every finite subset of its support is a face of $K$. The support itself therefore has at most $s$ vertices and is a face when nonempty.

To bound its mass, first suppose some unmarked row, meaning a row outside all retained sets, has $d_i<c$. Then $\|w\|_1\ge1/4$. Otherwise the unmarked rows contribute nonpositively to $c-p^\top Cq$. On a retained set put $V_A=\sum_{i\in A}(p_i-\bar p_A)^2$. Since $\sum_{i\in A}g_i\le0$, subtracting the minimum row mass in that set gives

$$
\begin{aligned}
\sum_{i\in A}p_i(c-d_i)
&=\sum_{i\in A}p_i g_i-\alpha V_A\\
&\le 2\sqrt{V_A}\sum_{i\in A}w_i-\alpha V_A\\
&\le \alpha^{-1}\left(\sum_{i\in A}w_i\right)^2 .
\end{aligned}
$$

Summing over the disjoint sets shows that $\|w\|_1\ge\sqrt{\alpha(c-t)}$ on $Y_t$ in both cases. All entries of $w$ are uniformly Lipschitz as functions of the two laws in $\ell^1$. The difference of two such vectors has at most $2s$ nonzero entries. Normalization therefore gives

$$
H(p,q)=w/\|w\|_1\in |K|,\qquad
\operatorname{Lip}(H|_{Y_t})\le C_s/\sqrt{c-t}.
$$

Use the probability-coordinate $\ell^1$ metric on $|K|$. On any marked sphere all outside rows have conditional cost one, and rows of positive mass have conditional cost zero. The support of $H$ there is contained in the marked vertices and contains the support of $p$. Thus $H$ is homotopic on that sphere to the usual row projection by straight interpolation in a proper face.

## Constructing a Lipschitz representative

For a bounded tuple use the bounded full solution above. Map each tetrahedral sphere with its specified degree to the target, sending the tree to the basepoint. Choose the maps once for each occurring degree and use the same parametrizations on relabeled copies. For each attachment the obstruction vanishes. Since there are finitely many templates and only finitely many bounded integer degree choices, there are only finitely many types of extension to choose. They can all be chosen Lipschitz, by simplicial approximation relative to a fixed piecewise linear boundary map after subdivision. Equivalently, approximate continuous fillings into a round sphere on each finite piece, normalize and correct the prescribed boundary on a collar. All choices give one common Lipschitz bound on individual simplices depending only on the bound of the tuple.

The resulting map $f:|K|\to D_e$ is globally Lipschitz. For two points $p,p'$ with overlapping support use the normalized coordinatewise minimum as an intermediate point belonging to both faces. The sum of the two distances to it is at most $2\|p-p'\|_1$. For disjoint supports the initial distance is two and the target has bounded diameter.

Now $fH$ has the correct degrees. Make it the identity on $D_e$ by the correction in [Cost.md](Cost.md). The correction is uniform here. The retraction from a small neighborhood to $D_e$ uses only the four target coordinates on each side. Cost is uniformly Lipschitz in the laws, so one fixed neighborhood size suffices for the comparison bound there. On $D_e$ the formula for $H$ uses only the identity block, and the chosen degree-one map on the target tetrahedron is fixed. Thus the homotopy to the identity can be fixed once. Distinct marked block spheres are separated by the same positive distance. These facts give the asserted bound with a constant depending only on the tuple bound.

## Necessity of boundedness

All input marked spheres are isometric. Restricting any uniformly continuous retraction to them, via the same parametrizations, gives a family of maps between fixed compact spheres with a common modulus of continuity. This family is totally bounded for the uniform distance by the Arzelà–Ascoli theorem. Sufficiently close sphere maps are homotopic by normalized straight interpolation. Hence only finitely many degrees occur. The observations must therefore be bounded.

## The effective distinction

For uniformly enumerable forbidden cylinders, one matrix can again use the list of all enumerators as in [Affine.md](Affine.md). Existence of a uniformly continuous retraction is then exactly the predicate that some integer $M$ bounds an infinite branch. For fixed $M$, compactness of $[-M,M]^{\mathbb N}$ with integer coordinates makes this equivalent to avoiding every finite initial list of forbidden cylinders within that bound. Feasibility of each finite list uses only finitely many finite coordinates. Thus the predicate has the form $\exists M\,\forall j\,R(e,M,j)$ with decidable $R$.

Conversely any predicate $\exists M\,\forall j\,R(e,M,j)$ with decidable $R$ occurs by allowing only constant nonnegative sequences of value $M$, excluding the constant value once a counterexample appears. Unequal coordinates and negative values are excluded by enumerable cylinders. This proves completeness for that quantifier form. For unrestricted continuous retractions the condition is nonemptiness of the arbitrary effectively closed set, as in the affine construction. For example the singleton sequence $x_i=i$ gives a continuous retraction class without any uniformly continuous representative.
