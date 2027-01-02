# Projective and affine comparison of rational simplex sections

**Theorem.** Projective equivalence of nonempty bounded rational polytopes given by facet inequalities is GI-complete under deterministic polynomial-time many-one reductions. The same holds for vertex descriptions, and for affine equivalence in either presentation. In particular this applies to the rational admissible sets at strict Penrose equality in [Comparing weighted scalar curvature](Sections.md), now **forgetting the surrounding simplex**. A projective equivalence is a projectivity between the projective spans that maps one polytope onto the other in their given affine charts.

For lower bounds see [Kaibel and Schwartz](https://arxiv.org/abs/math/0106093). For the upper bounds we prove the following more general comparison result. Given two full row rank rational $r\times m$ matrices with nonzero columns, optionally colored, decide whether an invertible real linear transformation sends the column rays of the first onto those of the second by a color-respecting permutation. Rays use **positive** multiples. A polynomial reduction to GI recovers exactly the possible permutations, even with repeated rays, and from such a permutation one can recover a rational transformation of polynomial bit length. There may be continuous families of transformations inducing the same permutation.

The argument uses the basis polytope and Barthe's log determinant objective as in [*On Radial Isotropic Position: Theory and Algorithms*](https://arxiv.org/abs/2005.04918). The key requirements for unmarked comparison are an equivariant target deep inside the **relative** basis polytope, polynomial bit bounds for a projector approximating that target, and a rational gap for ruling out false permutations. We give the details because an approximate normal form alone would not imply an exact reduction.

## 1. An invariant interior target

Write $A$ for the first matrix. For each column basis $I$ let $v_I$ be its incidence vector and put $P=\operatorname{conv}\{v_I\}$. This is a theoretical description, without a requirement to list the bases. The translation space $L$ of its affine hull can be found as follows.

Fix one basis $I_0$. Join $i\in I_0$ and $j\notin I_0$ when the exchange of $i$ for $j$ gives another basis. In basis coordinates this exactly detects nonzero entries of column $j$. Hence the spans of the connected components form a direct sum and every basis uses a fixed number of columns from each component. Conversely the exchange differences along the edges span all vectors summing to zero on each component, by a spanning forest. Thus this space is $L$. In particular the components are intrinsic, with $i,j$ in the same component exactly when $e_i-e_j\in L$. Singletons cause no problem.

Let $\delta=1/(2m^2)$. Impose on $c$ the constraints

$$
c\in P,\qquad c+\delta(e_i-e_j)\in P\quad
\text{for each ordered pair in a common component}. \tag{1}
$$

This set is nonempty. Average $v_{I_0}$ and the exchanged basis vectors for the edges of a spanning forest. Each coefficient is at least $1/m$. A path representing $e_i-e_j$ uses at most $m-1$ signed exchange differences relative to $v_{I_0}$. Consequently changing this average by $\delta(e_i-e_j)$ changes no coefficient by more than $(m-1)\delta$ and leaves their sum one.


Among feasible points choose the one lexicographically maximizing the successive sums of the $k$ smallest entries, $k=1,\ldots,m$. Lift with variables $0\le z_k\le m$ satisfying $z_k\le\sum_{i\in S} c_i$ for every $k$-set $S$. Lexicographically maximize the $z_k$ by successive linear optimizations on faces. Each $z_k$ is tight at a minimizing subset at the end, so all remaining vectors $c$ have the same sorted entries. They form a convex set, hence a singleton by strict convexity of squared norm. This choice commutes with every relabeling and depends only on which sets are bases.

We specify the bit model for this step. We use the optimization and separation equivalence for well-described rational polyhedra of Grötschel, Lovász and Schrijver, *Geometric Algorithms and Combinatorial Optimization*, Chapter 6. Maximizing a linear functional on $P$ uses greedy basis selection in decreasing order of weights. This attains maximum possible cardinality in every initial segment, which proves optimality by summation of successive weight differences at fixed total cardinality. Rational independence tests have polynomial bit cost. The zero-one vertices give polynomial facet complexity, by determinant bounds on bases of the affine hull and supporting hyperplanes within it. Hence strong separation on $P$ is available in polynomial time, also for lower-dimensional $P$. Apply it to each translate in (1). Separation for the $z$ constraints uses sorting. The whole lifted polytope has polynomial facet complexity and each optimization restricts to a face of this single polytope. The optimum coordinates have polynomial bit length since they occur at original vertices. This yields $c$ exactly in polynomial time.

## 2. Balancing the row space

Clear denominators so that $A$ has integer entries with absolute value at most $2^h$ for some polynomially bounded $h\ge1$. Put $w_I=\det(A_I)^2$, where $A_I$ takes the columns of the basis in index order. Thus
$1\le w_I\le W=(r!\,2^{rh})^2$.
For $t\in\mathbb R^m$ set

$$
f_A(t)=\log\det(A\operatorname{diag}(e^{t_i})A^{\mathsf T})-c\cdot t
=\log\sum_I w_I\exp((v_I-c)\cdot t). \tag{2}
$$

The equality is Cauchy–Binet. This function is constant along $L^\perp$, which consists of constants on each component. Its Hessian is the covariance of $v_I$ under the strictly positive probabilities proportional to the summands, hence positive definite on $L$.

For $t\in L$, (1) gives

$$
f_A(t)\ge\max_I(v_I-c)\cdot t
\ge\delta\|t\|_\infty ,
$$

because the maximum componentwise range dominates the largest absolute entry when each component sum is zero. Since $f_A(0)\le\log(2^mW)$, there is a unique minimum $t_*$ on $L$ and it lies inside a box of polynomial radius. Concretely use the common integer bound
$R=2+\lceil(m+2r(h+r)+1)/\delta\rceil$
for both inputs, taking the larger $h$. Minimizing over $[-R,R]^m$ gives the same minimum value.


Let $P_A(t)$ be the orthogonal projector onto the row space of $A D_t$ with $D_t=\operatorname{diag}(e^{t_i/2})$. Define $P_A^*=P_A(t_*)$. This is independent of the choice of minimizer on the whole space. Indeed adding any vector in $L^\perp$ scales the columns by componentwise constants, an invertible linear operation on the direct sum of their spans. Invertible row operations change (2) only by an additive constant. Multiplication of columns by positive numbers $d_i$ translates the argument of (2) by $(2\log d_i)_i$ up to a constant, translating the projector argument in the same way. Thus the balanced projector is invariant under those operations, and equivariant under permutation since $c$ is equivariant. Conversely equality of balanced projectors after alignment gives positive diagonal equivalence of the original row spaces, hence the specified ray equivalence by full row rank.

## 3. Computing enough precision

We first show that an additive objective error $\eta$ suffices for projector error at most $\sqrt{2r\eta}$ in Frobenius norm. For each $t$ normalize the rows of $A D_t$ by left multiplication by the inverse positive square root of their Gram matrix and call the resulting orthonormal frame $U_t$. Put

$$
p_I(t)=\frac{w_I e^{v_I\cdot t}}{\sum_J w_J e^{v_J\cdot t}}.
$$

The minors of $U_t$ have absolute values $\sqrt{p_I(t)}$ and signs independent of $t$. Cauchy–Binet now gives

$$
\begin{aligned}
\det(U_t U_{t_*}^{\mathsf T})
&=\sum_I\sqrt{p_I(t)p_I(t_*)}\\
&=\exp\left(f_A((t+t_*)/2)-(f_A(t)+f_A(t_*))/2\right)
\ge e^{-\eta/2}.
\end{aligned}
$$

Since all singular values of this cross matrix are at most one, each is at least $e^{-\eta/2}$. Thus
$\|P_A(t)-P_A^*\|_F^2=2r-2\|U_t U_{t_*}^{\mathsf T}\|_F^2\le 2r\eta$.
No bound on the least nonzero Hessian eigenvalue is needed.

Here are bit details for obtaining such a $t$. We use weak linear optimization from weak separation on a full-dimensional well-bounded convex body, the ellipsoid theorem of [Grötschel, Lovász and Schrijver](https://ir.cwi.nl/pub/10046/10046D.pdf) and their book, Chapters 3–4. On the entire box the gradient has Euclidean norm at most $m$, since it is the difference between a mean of incidence vectors and $c$. Also $|f_A(t)|\le m+2r(h+r)+m^2 R=:J$. Take the truncated epigraph

$$
t\in[-R,R]^m,\qquad f_A(t)\le z\le J+4.
$$


It contains the unit ball centered at $(0,J+2)$ and has polynomial outer radius. Check box and upper bound violations directly. For a weak separation tolerance $0<\tau<1$, approximate $f_A(t)$ to error $\tau/8$. If the estimated violation is at most $\tau/2$, raising $z$ if needed puts the query within $\tau$ of the body. Otherwise use the supporting normal $(\nabla f_A(t),-1)$ with each gradient entry approximated within $\tau/(16mR)$. The true violation exceeds $3\tau/8$, and the normal error on every difference of two points of the box costs at most $\tau/8$. This separates, with rational scaling to unit infinity norm. Weak minimization of $z$ to tolerance $\tau$ gives a point within $\tau$ of the body with objective at most the minimum plus $\tau$. Clipping its $t$ into the box leaves it within $\tau$ of the $t$ of such a nearby feasible point. The gradient bound gives objective error at most $(m+2)\tau$. Thus polynomial bit cost in the input and $\log(1/\eta)$ suffices for $0<\eta<1$.

For completeness the value, gradient and projector oracles have the required bit cost. The gradient equals the diagonal of $P_A(t)$ minus $c$ by differentiating the determinant. Write $B=A D_t$. Then $P_A(t)=B^{\mathsf T}(BB^{\mathsf T})^{-1}B$. On the box the entries of $B$ are bounded by $2^h e^R$ and $\det(BB^{\mathsf T})\ge e^{-rR}$ by one nonzero minor. All determinant and adjugate expressions and their first derivatives on a unit neighborhood of the entry box are bounded by $2^{\operatorname{poly}(m,h,R)}$ by expanding determinants. These bounds and the denominator lower bound show that polynomially many extra binary places suffice for any desired absolute precision in the projector and log determinant. Entry approximations to exponentials on this box follow from Taylor's formula with polynomially many terms in $R$ and the number of places. For positive rational determinants reduce by powers of two to $[1,2]$ and expand the logarithm in the variable $(x-1)/(x+1)$ of magnitude at most $1/3$, using the same expansion for $\log 2$. Rational linear algebra on these approximations has polynomial bit cost. These arguments give polynomial bounds without expanding all the basis terms in (2).


## 4. From approximation to an exact GI instance

Let $A'$ denote the second matrix after any trial alignment of columns. Write $P=P_A(0)$ and $P'=P_{A'}(0)$. Feasibility of

$$
(I-P')\operatorname{diag}(d_i)P=0,\qquad d_i\ge1 \tag{3}
$$

is exactly positive diagonal equivalence of the two row spaces, viewed as subspaces of $\mathbb R^m$. Indeed positive solutions can be rescaled to have minimum at least one, and inclusion then implies equality by dimension.

If infeasible, the minimum $z$ such that the maximum absolute entry of the left side is at most $z$ with $d_i\ge1$, $z\ge0$, is at least a common $\gamma=2^{-\operatorname{poly}(m,h)}$ uniformly in the alignment. Explicitly take an integer $B_0\ge1$ bounding the absolute values of the integer coefficients and right sides after clearing denominators in this linear program. It can be chosen independently of alignment by using the product of the two integer Gram determinants as common denominator and bounding products of projector entries by one. The feasible polyhedron is nonempty and pointed, so this bounded-below linear objective attains its minimum at a vertex. By Cramer's rule one can use

$$
\gamma=((m+1)!\,B_0^{m+1})^{-1}.
$$

Let $D=D_{t_*}$ and let $D'$ be its analogue for $A'$, using the minimizing points in the box. For $u$ in the first unscaled row space, $Du$ is in the first balanced space, and $D'^{-1}P_{A'}^*Du$ is in the second unscaled space. Therefore

$$
\|(I-P')D'^{-1}DP\|_{\rm op}
\le e^R\|P_A^*-P_{A'}^*\|_{\rm op}.
$$

The diagonal entries of $D'^{-1}D$ are at least $e^{-R}$. Multiplying by $e^R$ gives eligible $d_i$ in the residual minimization. For any false alignment it follows that

$$
\max_{ij}|(P_A^*-P_{A'}^*)_{ij}|
\ \ge\ \gamma e^{-2R}/m\ \ge\ g:=\gamma 2^{-4R}/m.
$$

Here a false alignment means one failing (3), with prescribed colors handled separately. The rational gap $g$ has polynomial bit length.

Approximate every balanced projector entry to absolute error $\xi=g/(100m^2)$ by §3, for example with objective error at most $\xi^2/(8r)$ and remaining entry error at most $\xi/2$. Take symmetric approximations. Pool all entries from both matrices, joining two numbers at distance at most $2\xi$ and using the connected components as colors. Equal true entries have equal colors. Within a color true differences are bounded by $2\xi(2m^2+1)<g$ by the chain length bound. Hence a simultaneous row and column permutation matches all the colors exactly when it is a valid ray permutation. This avoids arbitrary rounding ties. Encode diagonal entries and original colors on vertices, off-diagonals on edges, then use the ordinary graph encoding of [§2](Sections.md). The two graphs form **one** GI instance. This is a pair reduction, with no requirement that the color names for one input be computed independently of its partner.


Given a surviving permutation, solve (3) by rational linear programming and recover the invertible row operation by matching full rank bases. All data then have polynomial bit length. Unoriented projective points can also be handled by including the two opposite rays for each point and marking the pairing by an edge color. A point permutation is accepted exactly when it has a lift to these paired rays.

## 5. Application to mixtures and arbitrary polytopes

First allow a relabeling of the density slots followed by arbitrary positive reweighting and normalization on the simplex. On a nonempty section $C_M$, the positive cone it spans is
$U_M\cap\mathbb R_{\ge0}^K$, with $U_M$ as in [Sections, §2](Sections.md). The action identifies two sections if and only if the corresponding positive monomial transformation identifies their spans. Necessity follows by spanning, and sufficiency by preservation of the orthant and normalization. Apply the ray comparison to basis matrices whose **rows** span $U_M$. Zero columns are exactly the inactive slots and can be matched freely among themselves. Empty sections and unequal dimensions are handled separately. This gives the exact permutation projection of all such comparisons.

Now forget the ambient simplex and work in the affine hull. Every rational section is a bounded polytope with a rational inequality presentation. Conversely every nonempty bounded rational polytope has such a section model up to affine isomorphism in polynomial size. Indeed in full dimension with inequalities $b_i-a_i\cdot x\ge0$, send $x$ to its slacks $s_i=b_i-a_i\cdot x$. The $a_i$ span by boundedness, so this map is injective with affine image before imposing nonnegativity. Choose a rational $L$ larger than the maximum sum of slacks on the polytope by linear programming. Use coordinates $s_i/L$ and the additional coordinate $1-\sum_i s_i/L$, imposing the affine image equations. The last coordinate is redundant for feasibility and this gives the desired simplex section. An arbitrary presentation can first be reduced to full dimension inside its rational affine hull. For inequalities, detect always-tight ones by maximizing each slack. Averaging strict witnesses for the others shows these equalities cut out the hull. Remove redundant inequalities one at a time by linear programming. For vertex lists find the hull by elimination and remove duplicates and nonextreme points by convex combination tests. All these steps have polynomial bit cost.


For dimension $d>0$ homogenize to the pointed full-dimensional cone over the polytope at height one in dimension $d+1$. Projective equivalence in the stated sense is equivalent to a linear isomorphism of these cones. Indeed the height of homogeneous images is nonzero on the polytope and of one sign by connectedness, so an overall sign gives a cone isomorphism. Conversely an isomorphism of cones induces a projectivity on the sections by positive normalization.

* With vertices given, take as columns the extreme rays $(x,1)$ of the cone.
* With facets given, take as columns the extreme rays $(-a_i,b_i)$ of its dual cone. Boundedness implies that the homogenized inequalities alone cut out the primal cone. At height zero their only solution is the origin by absence of a recession direction. A point at negative height would give a nonzero point at height zero by taking a combination with a suitably chosen point at height one. The dual statement follows from polyhedral duality and irredundancy.

Thus projective equivalence in either presentation reduces to ray comparison, using the inverse transpose for dual rays. For affine equivalence with facets given, append the height covector as a uniquely colored dual ray. Its preservation up to positive scale gives exactly preservation of the height-one chart by an affine map after overall rescaling. With vertices given, affine equivalence is just row-space equivalence of the homogenized vertex matrices up to column permutation, now without reweighting. The last row is all ones, so the invertible row operation preserves height since the columns span. Use rational orthogonal projectors as in [Sections, §2](Sections.md). Dimension zero is immediate.

Finally, for the lower bounds the scaled slacks in [the graph construction, §§2–4](../GeometricIsomorphism/Mixtures.md) give polynomial-size rational sections whose projective and affine equivalences correspond exactly to graph isomorphisms. They also prove hardness for the ambient reweighting question since each such relabeling and reweighting acts projectively and every graph witness already acts by relabeling. For vertex descriptions one can use the dual cone of the slack construction, taking a bounded section to get a polynomial vertex list for projective comparison. For affine comparison of vertex descriptions, use the construction as follows. In the cube coordinates of that proof translate the constant point $x_i=1/4$ to zero and take the polar. This is bounded with one rational vertex per original facet. Every graph isomorphism still acts linearly since it preserves the chosen center and acts by a coordinate permutation. Conversely any affine equivalence induces a face lattice isomorphism of the polars and hence of the original polytopes by order reversal. The earlier graph recovery applies. This proves the asserted completeness for each input convention separately.

All upper bounds concern numerical rational descriptions. A face lattice in isolation and an arbitrary smooth density supplied via queries are different representations. No conversion of such data to polynomial-size rational descriptions is assumed.

