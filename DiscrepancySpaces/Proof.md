# Every free involution at row width two

For unit vectors $u_j\in S^{r-1}$ on the columns of a matrix put
$$
D_M(u)=\sup_i\left\|\sum_j M_{ij}u_j\right\|_2 .
$$
Let $X_r(M)$ be the space of global minimizers modulo simultaneous rotations $SO(r)$, with the quotient of the product topology. The remaining orthogonal action is an involution induced by any orientation-reversing isometry. A class is fixed exactly when the vectors do not span $\mathbb R^r$. Indeed reflection across a hyperplane containing the vectors then fixes each of them. Conversely an orthogonal map fixing a spanning list pointwise is the identity.

**Theorem.** Let $r\ge6$. Every nonempty compact metrizable space with a continuous free involution occurs, up to equivariant homeomorphism, as $X_r(M)$ for a finite or countable matrix with the following properties.

* Each row has at most two nonzeros. Each column has Euclidean norm one and bounded support.
* All entries belong to a single finite set of nonnegative rational numbers. The support bound and the positive rational minimum are also absolute, independently of $r$ and the space.
* For a finite simplicial complex with a free simplicial involution the matrix can be finite.

Consequently every double cover of a nonempty compact metrizable space occurs as the map from the rotation quotient of the minimum space to its orthogonal quotient. Indeed the total space is compact metrizable by finite local triviality over a compact metrizable base, with its free sheet exchange. Width one is impossible for free involutions, since costs would be independent of the units. The converse topological restrictions of compactness and metrizability follow from the compact product and quotient by a compact group.

The difficulty is to realize an arbitrarily complicated double cover without choosing a continuous orientation. A fixed spanning frame would already trivialize the cover. We use a frame of codimension one and arithmetic that enforces a full span without using it as a premise.

Compare [Kapovich and Millson on configuration spaces of linkages](https://arxiv.org/abs/math/9803150), [King on planar linkages](https://arxiv.org/abs/math/9807023) and [Chewi, Gerber, Rigollet and Turner on vector discrepancy of bounded rank](https://arxiv.org/abs/2109.08280). The earlier papers *Free involutions and the minimum row width of planar vector discrepancy* and *A two-term threshold for vector discrepancy in all dimensions above two* give, respectively, an index-dependent planar realization and large covering height at width two. Here the width is fixed at two and the entire space and involution are prescribed.

## 1. A comparison of two inner products

Work first with constraints prescribing pairwise inner products of units, or lower and upper bounds on them. We use an ordered orthonormal frame of $r-1$ units, five of which are denoted by
$$
e_0,e_1,e_2,P,Q .
$$
All other units will be perpendicular to any further frame units. There is a unique rotation fixing the frame at prescribed coordinates, continuously determined by it, by adjoining the oriented last normal. In these coordinates write $H$ for the remaining axis. The involution negates precisely the $H$ component. We do not prescribe $H$ as a column.

Call units in $\langle e_0,e_1,e_2,H\rangle$ logical. Impose this condition by orthogonality to $P,Q$ and any further frame units. We include $e_0,e_1,e_2$ among the logical units. We will have specified signal units $O_i$ in $\langle e_0,H\rangle$, also logical.

We can impose
$$
u\cdot v=w\cdot z
\tag{1}
$$
for any four logical units, allowing repetitions, by constraints on pairs with fixed rational constants. Every solution satisfies (1), including solutions having no signal component on $H$. Conversely if some signal has nonzero $H$ component and (1) holds, the additional units exist uniquely and continuously.

For each comparison introduce a unit $T$ perpendicular to $e_0,e_1,e_2$, to all signals and to these four inputs. Require $T\cdot Q\ge0$. Write $a=3/5,\ b=4/5$. For $u$ introduce a unit
$$
U=a u+bP
$$
by prescribing just $U\cdot u=a$ and $U\cdot P=b$. This forces the formula by equality in the sum of squares of two orthogonal projections. Likewise introduce $V=a v+bT$, $W=a w+bP$, $Z=a z+bT$. Require $U\perp V$ and $W\perp Z$. These read
$$
a^2(u\cdot v)+b^2(P\cdot T)=0,\qquad
a^2(w\cdot z)+b^2(P\cdot T)=0 .
$$
Thus (1) follows. With a nonzero signal $T$ must lie in the plane of $P,Q$. Its $P$ coordinate is $-(9/16)u\cdot v$ and its $Q$ coordinate is the positive square root completing its norm. This proves the assertion. The list of logical units excludes the four new mixed units.

## 2. Excluding collapse by linear arithmetic alone

Write $O_i=s_i e_0+x_i H$ with $s_i\ge0$ imposed, so $s_i=\sqrt{1-x_i^2}$. The list is finite or countable. We will require, for some positive integers $m,B$,
$$
\sum_{i=1}^m(1-s_i)\ge 1/B .
\tag{2}
$$
Since this condition rules out all signals simultaneously lying on $e_0$, it is essential to implement it by calculations that remain correct even if they do.

Represent real scalars by inner products of logical units. Negation uses a unit forced opposite to one input. Zero and one are available from the frame. All auxiliary scalar calculations below use logical units. To take the average of two scalars $p,q\in[-1,1]$, fix
$$
R_\pm=(3e_1\pm4e_2)/5
$$
by the corresponding projections. Use units $V_p,V_q$ with $e_1$ coordinates $p,q$, zero $e_2$ coordinates and nonnegative $e_0$ coordinates. A prescribed coordinate equal to an input scalar is just (1). Introduce a unit $U$ with nonnegative $e_0$ coordinate and require
$$
U\cdot R_+=V_p\cdot R_+,\qquad U\cdot R_-=V_q\cdot R_+ .
$$
Thus
$$
U_1=(p+q)/2,\qquad U_2=3(p-q)/8.
$$
This is forced regardless of all $H$ components of the new units. Also $U_1^2+U_2^2\le1$ since $9/64\le1/4$ and $(p+q)^2+(p-q)^2\le4$. Consequently all these choices exist and are unique if we take them in the span of the three fixed axes $e_0,e_1,e_2$.

We specify in Section 3 how to enforce zero $H$ component of every such arithmetic unit once some $x_i\ne0$. Meanwhile every computed average is already correct. Signed sums with rational coefficients can therefore be tested for nonnegativity. Clear denominators, repeat terms with multiplicity and pad the list with zeros to a power of two to take a binary average. A final comparison with zero tests its sign. Apply this procedure to (2), using $s_i=O_i\cdot e_0$. No products of scalars are used at this stage.

## 3. Arithmetic in the three fixed axes

Now $x_i\ne0$ for some $i$. For each $i$ introduce a logical unit $C_i$ perpendicular to $e_0$ and every $O_j$, with $(C_i)_1=s_i$ and $(C_i)_2\ge0$. This gives uniquely
$$
C_i=s_i e_1+\sqrt{1-s_i^2}\,e_2 .
$$

Here is a way to force a logical unit $U$ to have zero $H$ component without sacrificing any of its first three coordinates. Introduce logical units $A,B'$ perpendicular to $e_2$ with
$$
A_1=U_0,\qquad A_0\ge0,\qquad B'_1=A_0,\qquad B'_0=A_1 .
$$
Impose for all $i$ the comparisons
$$
U\cdot O_i=A\cdot C_i,\qquad
A\cdot O_i=B'\cdot C_i,\qquad
B'\cdot O_i=A\cdot C_i .
$$
The right sides equal $U_0s_i,A_0s_i,B'_0s_i$, respectively. Thus the three $H$ coordinates vanish, using any index with $x_i\ne0$. Conversely if $U$ has no $H$ component then $A,B'$ are uniquely specified with those coordinates zero and $A_0=\sqrt{1-U_0^2}$. All comparisons are of type (1). This is a finite set of auxiliary units per tested $U$, before imposing the comparisons, and needs no further recursive test on $A,B'$.

Apply this construction to all arithmetic units intended to lie on the first three axes, including those in Section 2. To multiply $p,q$, form
$$
V=p e_1+\sqrt{1-p^2}\,e_2,\qquad
W=q e_1+\sqrt{1-q^2}\,e_0
$$
by their $e_1$ coordinates, zero coordinates and indicated sign choices. Then $V\cdot W=pq$. The extra constraints of this section apply to these units too.

We can therefore test the sign or vanishing of every rational polynomial in scalar inputs. Compute each monomial by products, then take a signed average as before. No intermediate value needs to exceed one in absolute value. In particular
$$
x_i x_j=O_i\cdot O_j-s_i s_j
$$
can be used in any polynomial by symbolic substitution. Every even rational polynomial in the $x_i$, where even means invariant under simultaneous sign reversal, is a polynomial in these pair products. This realizes any finite or countable family of such conditions. For each admissible tuple $(x_i)$ all auxiliary units are unique and continuous in these coordinates. The operations after (2) are used only on tuples satisfying (2), while any solution of the whole system must already satisfy (2).

## 4. Describing the space

Let $X$ be the desired compact metrizable space with free involution $\tau$. Continuous odd functions to $[-1,1]$ separate points. Prescribe compatible values on two finite orbits, extend a continuous function and antisymmetrize. A countable separating family suffices by second countability of the complement of the diagonal in $X\times X$. Its map into the cube is an equivariant embedding by compactness, with simultaneous sign change as the involution.

No point maps to the origin. By compactness some finite initial set of coordinates already has no simultaneous zero. Thus the continuous positive function on the left of (2) for this finite set has a positive minimum and an integer $B$ can be chosen. This explains the choice of (2).

The pair products $x_i x_j$ including squares determine a tuple up to simultaneous sign, by using a nonzero coordinate or checking that all squares vanish. The image of $X$ in these product coordinates is compact. The complement of that image in the product cube is a countable union of rational open balls on finite coordinate sets. Require each of the corresponding squared distances to be at least the squared radius. Pullback gives even polynomial conditions describing exactly the original image since it is invariant under sign change. This proves the needed countable description.

### Finite complexes

Choose one vertex $v_j$ in each orbit and use
$$
x_j=t_{v_j}-t_{\tau v_j}
$$
in barycentric coordinates. No face contains both vertices of a pair, since their edge would have a fixed midpoint. Consequently $\sum_j|x_j|=1$ and the list is an equivariant embedding. The preceding compactness argument gives (2). To test the finite description use additional scalar inputs $a_j\in[0,1]$ given by $e_1$ coordinates of units in the $e_1,e_2$ plane with nonnegative second coordinate, as in Section 3. Require $a_j^2=x_j^2$ and $\sum_j a_j=1$. Thus $a_j=|x_j|$ uniquely.

Substitute $t_{v_j}=(a_j+x_j)/2$ and $t_{\tau v_j}=(a_j-x_j)/2$. For every nonface $F$ impose
$$
\prod_{v\in F} t_v + \prod_{v\in \tau F} t_v =0 .
$$
This polynomial is even in the $x$ variables and the two products are nonnegative. The conditions are precisely that the barycentric support be a face. This finishes the finite case.

## 5. Compiling two-term constraints

Only a fixed finite list of rational constants occurs in the inner product tests. Coefficients of general polynomials and the choice of $B$ in (2) were handled by repeated occurrences. All frame and sign requirements, including those in the higher dimensions, use that same finite list.

To impose $X\cdot Y=c$ with $|c|<1$, for rational $s$ close to $-c$ put
$$
b=-2(s+c)/(1+s^2+2sc),\qquad a=1+sb .
$$
Then $a^2+b^2+2cab=1$. Choose one $s$ on each side of $-c$ so $a>0$, the two signs of $b$ occur, and $|a|,|b|\le2$. The two tests $\|aX+bY\|\le1$ together force equality, and either one gives an inequality. For $c=\pm1$ the exact relation $Y=cX$ is imposed by $\|2X-cY\|\le1$. Constant tests on a repeated unit can be omitted. Include a singleton test of weight one.

Use a positive and a negative physical column for each occurrence of a logical or auxiliary unit in the resulting rows. For every unit list its occurrences in a finite or one-sided infinite sequence, adding a singleton if necessary. Force the two columns at each occurrence to be opposite by $\|2X+Y\|\le1$. Use this row also between the positive column of one occurrence and the negative column at the next. Read each signed term by its absolute coefficient on the appropriate copy. Thus all rows have width at most two, all entries are nonnegative and each column now occurs at most three times. All copies are forced at bound one.

Each column has squared norm below $16$. Express its deficit from $16$ as a sum of four rational squares by clearing denominators and applying the four-square theorem. For each term $h^2$ add sixteen singleton rows of weight $|h|/4$, omitting zeros. These weights are at most one. Only finitely many deficits occur, so fix one choice for each. Divide the entire matrix by four. Columns have norm one, at most $67$ nonzeros each, and the entries are drawn from a fixed finite rational set. The minimum is $1/4$ by the singleton and existence of solutions.

Finally in the fixed frame the solution is a continuous coordinatewise function of the input point, with the input recovered from its signal units. All relations are orthogonally invariant before fixing the frame, and reflection negates exactly the $x_i$ in the input. The resulting continuous bijection onto the rotation quotient is a homeomorphism by compactness and the Hausdorff property. This proves the theorem. $\square$
