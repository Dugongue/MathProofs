# Shared degenerations of bounded border rank in arbitrary tensor order

## 1. Main result

Let $k$ be algebraically closed of any characteristic. All vector spaces are finite dimensional. Let $d,r\ge1$. The $d$ factors $V_j$ may have different dimensions. For each of $r$ ordered slots prescribe **nonzero** vectors $u_{ji}\in V_j$ for $1\le j\le d$, $1\le i\le r$. The corresponding product points may coincide or be dependent. Fix any finite list of target tensors $Y_h$ in $\bigotimes_j V_j$.

A shared degeneration consists of power series $u_{ji}(t)$ with the prescribed constants and Laurent series $c_{hi}(t)$ such that, simultaneously,
$$
 \sum_{i=1}^r c_{hi}(t)\bigotimes_{j=1}^d u_{ji}(t)=Y_h+O(t).
 \tag{1}
$$
The factors are shared across all targets. The left sides must be regular at zero, including all coordinates initially expected to vanish.

**Theorem.** Put
$$
 D=r^2+1,\qquad N=2r^4+r^2,\qquad B=D^{N+1}.
$$
If a shared degeneration exists, one exists with all factors polynomials of degree at most $B$ and all coefficients supported in exponents $[-B,0]$. This bound is independent of $d$, of every local dimension, of the number of targets and of the characteristic.

**Consequences.**

* For prescribed limits the exact existence problem reduces to a finite system of polynomial equations by matching all coefficients of orders $-B$ through $0$. This covers overlapping cancellations where individually attainable vectors could have required incompatible motions. The order bound is large.
* If $\dim\langle Y_h\rangle=r$, equation (1) says precisely that the target space is a limit of $r$-dimensional spaces spanned by product points with those specializations. Indeed a basis among the regular combinations stays independent over $k((t))$ and gives that Grassmann limit. Conversely a Grassmann chart lifts a basis to regular combinations. For a closure defined via incidence, the arc argument below supplies such a specialization.
* Without prescribed limits, a tensor $T$ of geometric border rank at most $r$ has degeneration order at most $B$, even when $d$ varies. In particular, for ordinary tensor rank and grouped tensor powers,
$$
 R(T)\le r(dB+1),\qquad
 R(T^{\otimes m})\le r^m(mdB+1).
 \tag{2}
$$
The linear dependence on $d$ for fixed $r\ge2$ is sharp in order of growth. We give an example in Section 6.
* Section 8 gives a decision algorithm using $f(r)$ times polynomially many field operations on dense inputs in characteristic zero when deciding full limiting spans, or border rank at threshold $r$ when some bipartition flattening has rank $r$. This last statement includes the compatibility of motions on both sides of the cut.

For context, [Lehmkuhl and Lickteig](https://www.sciencedirect.com/science/article/pii/0304397589901412) study approximation order for triadic decompositions. [Ganesh, Koiran and Oliveira](https://arxiv.org/abs/2608.10179) obtain much smaller bounds for certain three-way tensors. [Bik, Draisma, Eggermont and Snowden](https://arxiv.org/abs/2305.19866) treat uniformity under growth of the vector-space dimension for fixed polynomial constructions. [Draisma and Kuttler](https://arxiv.org/abs/1103.5336) prove bounded-degree defining equations across arbitrary tensor orders. Here the question is how much motion it takes to realize a limit, including its specified specializations. Equation (2) uses the standard interpolation principle, as in [Christandl, Jensen and Zuiddam](https://arxiv.org/abs/1705.09379).

## 2. Small supports in a diagonal algebra

Write $R=k[[t]]$, $K=k((t))$. For each $j$ select a covector nonzero on all $r$ prescribed vectors. This is possible over an infinite field. Choose coordinates with this covector first, numbered zero. Normalize every factor by its zeroth coordinate, a unit of $R$, absorbing the product into each slot coefficient. The zeroth coordinate is now exactly one. At the end multiply back only the original **constant** scalars and divide the coefficients accordingly.

We can also work in dimension at most $2r$ per mode. For each $j$, concatenate the mode-$j$ flattenings of the targets along the column direction, so their columns belong to $V_j$. The concatenation has rank at most $r$ by (1) and specialization of minors. The sum of its column space with the span of the prescribed vectors has dimension at most $2r$. Project onto this space preserving the normalizing covector by choosing the complementary space inside the kernel. All targets and prescribed vectors are preserved. Choose coordinates on this smaller space as above.

Each local coordinate $a$ in mode $j$ gives a vector $x_{ja}\in R^r$ of its values in the $r$ slots, with $x_{j0}={\bf 1}$. Multiplication on $R^r$ is coordinatewise. Let $M\subseteq R^r$ be the $R$-module spanned by all products using at most one vector per mode, including the empty product. The support counts modes with nonzero coordinate index.

**Small-support lemma.** Products of support at most $r-1$ generate $M$ over $R$. Indeed for any $r$ selected factors $z_1,\ldots,z_r$ taken from different modes,
$$
 \prod_{i=1}^r(z_i-z_i[i]{\bf 1})=0,
 \tag{3}
$$
because slot $i$ kills its own factor. Expand to replace the full product by shorter ones, then multiply by the untouched factors. No division is involved.

A first information-preservation consequence is exact recovery. Given the normalized limiting points, each $Y_h$ is determined by its entries of support at most $r-1$. Apply the slot functional $\sum_i c_{hi}(t)(-)[i]$ after the reduction (3). All entries are regular, so the recurrence specializes using only the limiting factors. No higher derivatives are needed for this reconstruction. The small entries still have to arise from compatible motions.

Since $R$ is a discrete valuation ring, $M$ is free of rank $1\le m\le r$. Select a basis $p_1,\ldots,p_m$ among the small products by choosing a basis modulo $tM$ and lifting. Here reduction is **inside $M$**, which may be a nonsaturated lattice in $R^r$. Its basis columns can become dependent after ambient specialization. Let $C$ be the union of their supports. Then
$$
 |C|\le m(r-1)\le r(r-1).
$$
Call these the core modes. Every coordinate vector $x_{ja}$ of a mode outside $C$ acts on $M$ by multiplication. Indeed $x_{ja}p_b$ is an allowed product for every $b$.

Take the $R$-span of all those outside coordinate vectors together with $\mathbf 1$. It is free of rank at most $r$. Select a basis $b_1,\ldots,b_s$ including $b_1={\bf 1}$ by reduction modulo $t$ in this module ($\mathbf 1$ is primitive). All $b_e$ act on $M$. For every outside coordinate retain the constants of the coefficients in
$$
 x_{ja}=\sum_e \beta_{jae}(t)b_e,\qquad \beta_{jae}(t)\in R .
 \tag{4}
$$
For $a=0$ the coefficient vector is exactly the first basis vector. These observations allow an unbounded number of modes to be reconstructed using bounded-dimensional data.


## 3. A graph with a bounded degree

Select $m$ pivot slots on which the $m$ basis columns $p_b$ form an invertible matrix over $K$. This restriction is injective on $M$. Denote restriction by a vertical bar, put $P=(p_1|\ \cdots\ p_m|)$ and $\Delta=\det P$.

Use as affine parameters the $r$ entries of every core coordinate other than coordinate zero, and of the vectors $b_2,\ldots,b_s$. The zeroth coordinates and $b_1$ stay fixed at ones. The number $n$ of parameters satisfies
$$
 n\le 2r^2 |C|+r^2\le N .
$$
The chosen products specify polynomial columns in these variables. On $\Delta\ne0$, form the graph with additional coordinates

1. $P^{-1}(z|)$ for every core product $z$ of support at most $r-1$, including the empty product and using at most one coordinate per core mode,
2. $A_e=P^{-1}\operatorname{diag}(b_e|)P$ for every $e$.

For our original motion **all graph coordinates are integral** over the parameter disc in the sense that they belong to $R$. Indeed the first list expresses members of $M$ in its basis and the second is the matrix of an endomorphism of $M$. Thus the constants of the parameters and graph coordinates specify a point $\xi$ on the affine graph closure $\Gamma$.

All coordinates have common denominator $\Delta$ if the original parameters are written with that denominator too. Its degree is at most $m(r-1)$. Cramer's rule bounds the numerator degrees by $D$. For the first list the bound is $m(r-1)$ since all products used have support at most $r-1$. For the second list the bound is $m(r-1)+1$. The resulting graph closure is irreducible of dimension $n$ and degree at most $D^n$.

Here are the elementary geometric details of the last bound and the arc estimate. Intersect the graph closure with $n$ general affine hyperplanes. The resulting degree-many points lie in the open graph, since the exceptional locus has smaller dimension. They can be counted as distinct points by general linear slicing over an algebraically closed field, or with intersection multiplicities. Clearing denominators on the open graph gives isolated intersections of $n$ equations of degrees at most $D$ in $n$ parameters. The projective Bézout inequality gives the stated bound even with extraneous components on the boundary.

If $\Delta(\xi)\ne0$ use a constant arc. Otherwise take $n-1$ general hyperplanes through $\xi$ to obtain a curve component through $\xi$ on which $\Delta$ is generically nonzero. Indeed at every step avoid containing any positive-dimensional component of the current slice and of its intersection with $\{\Delta=0\}$. Each such component drops dimension, so locally at $\xi$ the latter intersection ends in dimension zero while the graph slice has dimension at least one. The curve's degree is at most $D^n$. On its normalization take any point over $\xi$ and a local parameter, again denoted $t$. The resulting arc in $\Gamma$ has
$$
 \operatorname{ord}_t\Delta\le (\deg\Delta)D^n\le B.
 \tag{5}
$$
In fact on the normalization of the projective closure the homogenized determinant cuts an effective divisor of degree $(\deg\Delta)\deg(\text{curve})$. The order on the chosen affine branch is one nonnegative contribution. These arguments also cover positive characteristic. When $n=0$ the constant case applies.

## 4. Reassembling every mode

Use primes for the new arc's data. For each outside coordinate take
$$
 x'_{ja}(t)=\sum_e \beta_{jae}(0)b'_e(t).
$$
This preserves its original constant in **every** slot and keeps coordinate zero exactly one. On the pivots, multiplication by this coordinate in the $P'$ basis has matrix $\sum_e\beta_{jae}(0)A'_e(t)$, regular with the original constant matrix. Therefore for every product $z'$ of support at most $r-1$ the vector $(P')^{-1}(z'|)$ is regular and has the same constant as $P^{-1}(z|)$ on the original arc. Start with the core part in the graph and apply the outside matrices. For a product with larger support the same conclusion follows by (3) on the primed and original arcs, since the coefficients of that reduction have the same constants. In particular no conditions on nonpivot rows of the new arc are needed beyond the original constants.

For each target let $\alpha_h$ be the row whose $b$-th entry is the constant of the original slot functional on $p_b$. These constants exist by (1). Use coefficients $\alpha_h(P')^{-1}$ on the pivot slots and zero on the others. On any product $z'$ their value equals $\alpha_h(P')^{-1}(z'|)$, regular with exactly the desired constant. By (5) their pole orders are at most $B$. Restore the prescribed constant scalings, truncate the factors after degree $B$ and discard strictly positive powers from the coefficients. All changes to (1) are divisible by $t$. This proves the theorem.

## 5. Passing from geometric closure to an arc

For border rank use the affine polynomial map summing $r$ product tensors. Take its graph closure with source compactified to projective space and target still affine. Properness over the target gives a point above the given border tensor. In an affine neighborhood of this point cut to a curve as in Section 3, avoiding the closed boundary of the graph. A constant map suffices at an interior point. Normalizing and completing at a point over the chosen point gives Laurent series for all affine source coordinates and a regular sum with the required limit. The same argument applies to an incidence closure with prescribed limits by keeping the product points in projective factors and choosing local affine representatives. For spans of dimension $r$ the generic independent points allow all coefficients to be found by linear algebra over $K$.

For the ordinary border-rank application with nonzero factor spaces, divide each nonzero Laurent factor by its lowest power of $t$, absorbing the product of these powers into a slot coefficient. An identically zero term may use arbitrary nonzero stationary factors and zero coefficient. This gives (1) for some nonzero initial factors. A zero factor space forces the target to be zero and requires no argument.

The theorem gives a regular sum polynomial of degree at most $dB$, of rank at most $r$ at every nonzero evaluation. Multiplying by $t^B$ and putting the cleared coefficient on one mode also gives the usual polynomial degeneration with leading coefficient $T$ at degree $B$. Here the degeneration order counts the common pole cleared. The degree of the regular **sum** can grow with $d$. Evaluate its grouped $m$-th tensor power at $mdB+1$ distinct nonzero scalars and interpolate the constant, proving (2).


## 6. Sharp distinctions

**Single versus shared.** In $k^2\otimes k^3$ take three slots all prescribed at $p=e_0\otimes f_0$. Put
$$
 W=\langle p,\ e_1\otimes f_1,\ e_1\otimes f_2\rangle .
$$
Every element of $W$ is attainable individually. Indeed for any $v$ in the span of $f_1,f_2$ take three distinct constants $a_i$ and the products
$$
 (e_0+a_i t e_1)\otimes(f_0+a_i t v).
$$
Interpolation in $a_i$ recovers both $p$ and $t^2 e_1\otimes v$. Yet the three basis elements cannot be attained simultaneously at the prescribed points. Otherwise the moving products are generically independent. Normalize both factors at their first coordinate. Take two products and divide their difference by the lowest power of $t$ in their factor differences. This produces a nonzero limit with zero $(0,0)$ coordinate, supported in row zero and column zero because the other entries are products of two vanishing coordinates. It must lie in $W$, impossible. To justify membership, the three regular combinations tending to the basis of $W$ have an invertible three-row minor over $R$. Every regular vector in the generic span therefore has regular coefficients in this basis. This example concerns fixed specializations. In fact $W$ already has an exact product basis at other points.

**Small support and pole order.** For $d\ge r-1$ and $r\ge2$ take binary factors and prescribe every limit to be $e_0$. Let $T$ have coefficient one on every word of weight $r-1$ and zero elsewhere. In $(e_0+a t e_1)^{\otimes d}$ evaluate $a$ at $r$ distinct constants and use the linear combination extracting the degree $r-1$ coefficient on polynomials of degree at most $r-1$. Divide by $t^{r-1}$. Higher terms vanish at the limit. Any shared degeneration for this single target requires a pole of order at least $r-1$ since each such coordinate product vanishes to at least that order. The entries of support less than $r-1$ alone cannot distinguish $T$ from zero, even with the prescribed limits known.

**Linear growth.** For $r=2$ this is the usual $W_d$ tensor. For $d\ge2$ its border rank is exactly two by a flattening. Its rank is $d$. Indeed its first two slices are $W_{d-1}$ and $e_0^{\otimes(d-1)}$. Eliminating any rank-one summand contributing to the second slice by a linear combination leaves $W_{d-1}+c e_0^{\otimes(d-1)}$ with at most one fewer summand. This tensor is equivalent to $W_{d-1}$ by a shear in one mode. Induction from $W_1=e_1$ gives the lower bound, and the displayed support gives the upper bound.

**Zero factors.** If prescribed zero vectors are permitted in every mode, even $r=1$ requires unbounded pole order as $d$ varies. Each entry vanishes to order at least $d$ before weighting, and moving each factor as $t e_0$ realizes $e_0^{\otimes d}$ with pole $d$.

## 7. Scope for translations

A proposed geometric simplification using a common moving product basis can now request a single bounded jet certificate for all outputs. This includes a prescribed family of limiting points in a linear section, a situation arising in [*Complex Tensor Border Rank Is NP-Hard*](https://hexagonmath.org/2612.02001v1). For a candidate $r$-plane one may additionally impose a collection of admissible specializations by polynomial conditions on the constants. Requiring an equation to hold on the **entire moving arc** is a different condition. Neither truncation nor changing the arc by the graph construction is guaranteed to preserve it. Likewise this argument gives no field-of-definition claim for rational points, no polynomial bound in $r$ and no efficient general algorithm for finding the certificates.

[Check.py](Check.py) exercises the diagonal reduction over finite fields with truncated polynomial entries, checks the sharp-support construction and tests the reconstruction from compressed multiplication matrices on a nonsaturated lattice. The argument over an algebraic closure is independent of these finite checks.


## 8. Deciding a full limiting span by bounded-dimensional geometry

There is a stronger algorithm for the independent case. Assume characteristic zero for deterministic choice of coordinates, and suppose the input consists of $r$ independent dense tensors spanning $W$ of dimension $r$. The existence of a shared degeneration, **either with prescribed nonzero specializations or with all specializations free**, can be decided in
$$
 f(r)\operatorname{poly}(\text{dense input size})
$$
field operations and equality tests, for computable $f$. The polynomial exponent is independent of $r$ and $d$. In particular, if a tensor has a one-mode flattening of rank exactly $r$, its border rank is at most $r$ precisely when its mode slices spanning that $r$-plane pass the free test. In one direction a generic rank-$r$ decomposition gives a shared motion of the slices after absorbing the singled-out mode into the coefficients. Conversely lift the slice basis and take the same constant linear combinations for all slices in (1).

**Preparation.** Check that each concatenated flattening of Section 2 has rank at most $r$. In the free problem restrict each mode to the respective column space. If a projected factor has zero constant after projection, absorb its power of $t$ into the coefficient to restore a nonzero constant. An identically lost slot would leave fewer than $r$ products for $r$ independent targets, impossible. For prescribed constants use the section's larger subspace. Omit one-dimensional modes after recording their nonzero scalars. For each remaining mode of dimension $a$ try the covector $(1,\lambda,\ldots,\lambda^{a-1})$. Use the same $\lambda$ in all modes. At most $dr(2r-1)$ scalars are bad for a particular successful motion. Trying that many plus one distinct integers suffices. Complete each covector to a coordinate system. When initial vectors are prescribed, discard trials where a normalization fails.

Write $y(z)$ for the column of the $r$ target entries indexed by the word $z$ of local coordinates. Products of words below always join disjoint supports. Enumerate $r$ words $p_b$ of support at most $r-1$, requiring $L=[y(p_1),\ldots,y(p_r)]$ invertible. Use their union of supports $C$ as core. For each outside coordinate $x$ (the corresponding one-letter word), compute
$$
 A_x=L^{-1}[y(p_1 x),\ldots,y(p_r x)] .
$$
Include the empty word with matrix $I$. Take signatures consisting of $A_x$ and, in the prescribed case only, the column of normalized prescribed constants in the $r$ slots for that coordinate. Select a basis of signatures among these words beginning with the empty word. Reject the trial if their span has dimension $s>r$. Record the linear expansion of every signature in this basis.

**Bounded test.** Use the graph of Section 3 with $m=r$, all slots pivoting, $s$ outside basis vectors and the chosen words. Here we enlarge the first list to **all core words** so that unknown core constants need only occur in the bounded test. The same degree calculation works with $D$ replaced by $2r^2+1$ and $B$ changed accordingly, since the numerator degrees are at most $(r-1)^2+|C|$. Ask whether its closure contains a point satisfying all of the following.

* In the prescribed case the core and basis-vector constants equal the prescribed normalized columns.
* For each core word $z$ the first-list coordinate is $L^{-1}y(z)$.
* The second-list matrices equal the matrices of the chosen basis signatures.

This is a bounded-dimensional algebraic question since all core dimensions, word counts on the core and graph variables are bounded in terms of $r$. Graph closure can be computed by eliminating a variable inverting $\Delta$ from the graph equations and then applying algebraically closed field quantifier elimination. Equivalently, use the degree bound (5) to ask for truncated parameters with determinant of some order $b\le B$ and each required graph numerator equal to its desired constant times $\Delta$ modulo $t^{b+1}$. This latter test only uses prescribed graph coordinates. All parameters are regular. Satisfiability of such bounded formulas is decidable with a computable field-operation bound depending solely on the format by eliminating variables with coefficients treated as parameters.

**Consistency check.** For every word consisting of core word $z$ and outside letters $x_1,\ldots,x_l$, test directly
$$
 y(z x_1\cdots x_l)=L A_{x_l}\cdots A_{x_1}L^{-1}y(z).
$$
Accept if a trial passes both tests.

**Correctness.** In any successful motion Section 2 gives $m=r$ because the outputs are independent. The specializations of the target functionals on $M/tM$ span its dual, since otherwise some nonzero linear combination would vanish on every word. Thus the basis from Section 2 gives an invertible $L$. The matrices just computed are precisely the specialized multiplication matrices. Signatures are the image of the outside module modulo $t$ under a linear map, so have span dimension at most $r$. The chosen representatives act on $M$ whether or not they generate the entire outside module. The original motion gives the graph point and every consistency equation.

Conversely take an arc to the tested graph point. Reconstruct every outside column by its recorded constant linear combination of the basis columns on that arc. Zeroth coordinates stay ones. These columns have the required specializations when prescribed, and their multiplication matrices are regular with exactly the desired constants. Use rows of $L(P')^{-1}$ as the slot functionals. The enlarged graph and direct checks give all entries of every output with regular sums. This proves sufficiency.

**Cost.** After removing one-dimensional modes write $a_0$ for the remaining mode count. There are at most $f_1(r)(1+a_0)^{r^2}$ word-list trials per coordinate choice. This is at most $f_2(r)2^{a_0}$ since an exponential eventually dominates every fixed polynomial. The dense array has at least $2^{a_0}$ entries. All operations outside the bounded tests are ordinary linear algebra, changes of local coordinates and passes over dense arrays. There are polynomially many coordinate trials up to factors depending on $r$. This proves the bound. No bound on coefficient heights or polynomial dependence on $r$ is asserted.


### One arbitrary flattening of full rank suffices for the algorithm

The algorithm for border rank extends to **any bipartition of the modes with flattening rank $r$**. Being able to test the two spaces separately would leave an issue of pairing the slots and matching their weights. One more bounded graph resolves it.

Write the given tensor as $T=\sum_{a,b} H_{ab}Y_a\otimes Z_b$ using bases of the two flattening spaces. Here $H$ is invertible of size $r$. Run the free trials above on both spaces, allowing all pairs of trials that pass the direct consistency equations. Use $P,Q$ for the generic basis evaluation matrices on the two graphs, with rows indexed by slots and columns by their respective chosen core words. Use $L_Y,L_Z$ for the corresponding numerical matrices of basis entries. Form a **joint** graph on $\det P\det Q\ne0$ with the two sets of graph coordinates above and the extra coordinate matrix
$$
 J=P^t\operatorname{diag}(c_1,\ldots,c_r)Q
$$
where $c_i$ are arbitrary scalar weights. Take the closure after projecting away the weights, so the weights may diverge. More explicitly the map from weights to the vectorized $J$ has rank $r$ because $P,Q$ are invertible. Enumerate sets of $r$ output entries giving an invertible minor on a nonempty open. Use those entries as free affine parameters on that open and recover all other entries by Cramer's rule. Test the graph closure in each such chart, retaining all earlier requirements and requiring $J(0)=L_Y^t H L_Z$. All variable counts and degrees are bounded in terms of $r$. This is another effective algebraic test of the same kind. In particular the chart determinant may vanish at the tested point.

For necessity, a degeneration of $T$ with $r$ slots whose generic flattening has rank $r$ induces simultaneous degenerations of the two bases by fixed contractions. Such contractions exist by ordinary linear algebra on $T$. The generic flattening has rank exactly $r$ since an $r$-minor survives specialization. Use the actual slot order on both sides and select a minor invertible over $K$. All entries of $J$ are regular since they are entries of the approximating tensor, providing the required graph point.

For sufficiency take an arc approaching such a graph point. Reconstruct all factors on both sides as before, and use the generic Cramer weights. For any two words $u,v$ the corresponding entry is
$$
 (P^{-1}x_u)^t J (Q^{-1}x_v),
$$
where $x_u,x_v$ are their slot evaluation columns on the respective sides. Both transformed columns are regular by the separate tests and construction, with constants $L_Y^{-1}y(u)$ and $L_Z^{-1}z(v)$ in the respective notations. Hence the entry is regular with constant $y(u)^t H z(v)$, as required. This proves the extension without assuming that either limiting basis is unique. Searching all cuts costs at most another dense-size factor after removing one-dimensional modes. If every cut has rank strictly below the requested threshold, this particular argument gives no conclusion in general. The [probe construction](Decision.md) handles that case as well.
