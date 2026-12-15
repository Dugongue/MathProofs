# Polynomial answers and simultaneous observations

In one observation class of a decision problem, a shared answer must work for every world in that class. Subtract the required response tables from candidate tables depending on parameters $x$. Flatten each difference at one input to obtain residual matrices $R_i(x):V_i\to W_i$ for $1\le i\le s$. The remaining inputs and the outputs index the codomain coordinates. A global answer makes every residual zero.

A probe chooses $v\in V_i$ and asks for $R_i(x)v=0$. A basis vector asks for one slice of the table. We allow arbitrary linear combinations of slices. A test with profile $k$ takes $k_i$ probes in each block and demands a single $x$ meeting all of them. The answer may depend on the test. We measure the size of an obstruction inside a class, separately from the cost of obtaining the bits that identify the class.

Work over an algebraically closed field $F$ of any characteristic. Parameter sets are constructible in finite-dimensional affine spaces, residual entries polynomial, vector spaces finite-dimensional. Generic means on a nonempty Zariski open subset of the affine space of tests. We use the standard facts that images of constructible sets under morphisms are constructible, projection with a projective factor is closed, and image dimension is the transcendence degree of the coordinate functions on an irreducible source.

## 1. The cost of a rank stratum

Let $X_r$ denote the parameters giving rank $r_i$ in each block. If there is no global solution, all nonempty strata have at least one positive rank.

**Theorem 1.** A generic test of profile $k$ fails whenever each nonempty $X_r$ has some subset $J$ of blocks for which
$$
\sum_{i\in J} k_i r_i > \dim \overline{\{(\ker R_i(x))_{i\in J}:x\in X_r\}} .
$$
The closure is taken in the product of the corresponding Grassmannians. In particular it suffices that $\sum_i k_i r_i>\dim X_r$ on each nonempty stratum.

**Proof.** On the indicated kernel closure of dimension $d$, form the incidence of kernels and tests lying in those kernels at indices in $J$. If $N=\sum_i k_i\dim V_i$, the test fiber has dimension $N-\sum_{i\in J} k_i r_i$. In Grassmannian charts a kernel is a graph of a linear map, so the incidence is locally a product with this affine fiber. Its dimension is strictly below $N$, hence so is its image closure in test space. A finite union of these proper closed sets misses a nonempty open set. The kernel maps on the rank stratum are regular by the same charts, giving the final dimension bound. $\square$

**Exact criterion for general ranks.** Decompose each stratum into finitely many irreducible locally closed pieces $Y$ lying in kernel charts. For each piece choose basis matrices $B_i(x)$ for the kernels on it. With independent indeterminate vectors $c_{ij}$ of length $\dim V_i-r_i$, form
$$
B_i(x)c_{ij},\qquad 1\le j\le k_i .
$$
A generic test passes if and only if on some piece the full list of $N$ scalar coordinates is algebraically independent over $F$ in $F(Y)(c)$. Indeed these vectors parametrize the projection from the incidence on that piece. Its image is dense precisely under the stated independence condition, and a dense constructible subset contains a nonempty open set. If no piece has dense image, the finite union of the image closures is proper.

**Why dimension alone can miss a failure.** In $V=F^4$ let the kernels range over all planes inside a fixed hyperplane. This is a two-dimensional family of codimension-two kernels. A single generic probe misses every kernel. One can realize the family by residuals with rows the fixed hyperplane equation and any independent second equation. Restricting the second equation to the last three coordinates in a basis adapted to the hyperplane gives a constructible parameter space.

## 2. A Hall criterion for repeated rows

Suppose every block has positive rank $r_i$ and takes the form
$$
R_i(x)=[y_{i0}(x)I_{r_i}\ \cdots\ y_{in_i}(x)I_{r_i}],
\qquad y_i(x)\ne0 .
$$
Write $Y$ for the closure of the tuples $([y_i(x)])_i$ in $\prod_i \mathbb P^{n_i}$. Assume $Y$ irreducible, and put $d(J)=\dim\pi_JY$ for coordinate projections, with $d(\varnothing)=0$.

**Theorem 2.** A generic test passes if and only if
$$
 \sum_{i\in J} k_i r_i \le d(J) \qquad\text{for every subset }J .
$$
If every point of $Y$ is realized, the same inequalities characterize passage of **every** test.

**Proof.** Each probe in block $i$ gives $r_i$ arbitrary independent slots for homogeneous linear equations in the coordinates $y_i$. Thus we are intersecting $Y$ with $l_i=k_i r_i$ hyperplanes from factor $i$. Necessity follows from Theorem 1, since the kernels are determined by the projective directions.

For sufficiency take an affine chart meeting $Y$ and normalize the first nonzero chosen coordinate of each row to one, relabeling it as coordinate zero. Denote the other coordinates by $z_{ih}$ in $F(Y)$. We first select $l_i$ of these coordinates from each factor so that all the selected functions together are algebraically independent. Indeed the rank, meaning transcendence degree, of the coordinates from any set $J$ equals $d(J)$.

Here are details of the selection argument. Make $l_i$ copies of the set of coordinates in block $i$. The union of any $p$ copies has rank at least $p$ by the inequalities. Induct on the number of copies. If a proper nonempty subcollection is tight, select independent representatives in it by induction. All coordinates in this subcollection are algebraic over the field generated by its representatives. Over that field the remaining copies still satisfy the rank condition, by applying the original bound to their subcollections together with the tight one. Apply induction again. With no proper nonempty tight subcollection, take any transcendental representative of the first copy. Adjoining it reduces the rank of every remaining union by at most one and the strict inequalities pay for this reduction. This also handles a single copy, with the empty case immediate.

Now write the equations as
$$
 a_{ij}+\sum_h b_{ijh}z_{ih}=0,\qquad j=1,\ldots,l_i.
$$
The sums are algebraically independent over $F(b)$ when the $b$ are independent indeterminates. For any fixed degree bound, their monomials up to that degree become linearly independent over $F$ upon specializing the sums to the independent representatives just chosen. Express the monomials in an $F$-basis of the finite-dimensional span of their coefficients in $F(Y)$ as polynomials in $b$. The specialized full-rank minor remains nonzero as a polynomial, proving independence over $F(b)$. This holds for every degree bound.

Consequently the map taking $(z,b)$ to $(a,b)$ by these equations has dense image. The realized directions contain a dense open set in the chart by constructibility, so restricting to those directions preserves dominance. The image contains an open set, as required. Finally, if every direction tuple of $Y$ is realized, the full incidence is closed in the product of $Y$ with the affine test space by homogeneity. Its projection is closed by projectivity. A dense closed projection is the whole test space. $\square$

The qualification about realization matters. With one block $y=(1,x)$, $r=1$ and one probe, a generic equation has a solution, whereas the equation $1=0$ does not.

**Sharpness for arbitrary weights.** For any $m\ge0$ take the hypersurface
$$
 x_1+x_2^2+\cdots+x_{m+1}^{m+1}=1 .
$$
It is a polynomial graph over $m$ free parameters, misses the origin, and meets every line through the origin. Indeed substituting $x=tu$ with $u\ne0$ gives a nonconstant polynomial equation in $t$ with nonzero constant term, since the powers are distinct. Take $y_i=x$ for all blocks. Now there is no global answer, yet every test with $\sum_i k_i r_i\le m$ passes. This follows either by taking a line in the common kernel of the scalar equations or by Theorem 2 on the diagonal projective space. Once $\sum_i k_i r_i\ge m+1$, a generic test forces $x=0$ and fails. Thus even a single polynomial graph realizes the sharp threshold in Theorem 1 for every prescribed positive rank profile. Over nonclosed fields the line argument need not hold.

## 3. Edge differences give two distinct graph laws

Let $G=(V,E)$ be a finite loopless undirected graph and $d\ge1$. Assign $x_v\in F^d$ with $x_u\ne x_v$ for every edge $e=uv$. A test on $e$ asks $l_e$ linear forms to vanish on $x_u-x_v$. These are the repeated rows above with $y_e=x_u-x_v$ and $r_e=1$. The next proof works over every infinite field. Give each edge capacity $l_e\in\mathbb N_0$. For an edge set $J$ put $\rho(J)=|V|-c(V,J)$ where $c$ counts components including isolated vertices.

**Theorem 3.**

* A generic test passes exactly when $\sum_{e\in J}l_e<d\rho(J)$ for every nonempty $J\subseteq E$.
* Every test passes exactly when for each adjacent pair some cut separating that pair has capacity less than $d$.

**Proof.** For each edge let $L_e$ be the subspace of linear functionals on all assignments obtained by applying an arbitrary linear form to the edge difference. The dimension of $\sum_{e\in J}L_e$ is $d\rho(J)$, since the common kernel consists of assignments constant on components. A given test passes precisely when its row span fails to contain $L_e$ for every edge. Indeed full containment forces collapse of that edge, and otherwise each coincidence is a proper subspace of the common kernel. A finite union of proper subspaces cannot cover a vector space over an infinite field.

If all the strict inequalities hold, add one extra row request at any fixed edge. For each set of requests the dimension of the sum of the corresponding subspaces is at least their number. The independent representative argument in Theorem 2 applies verbatim with linear rank and quotient by the selected span in place of transcendence degree and field extension. Thus the augmented rows can be independent. Independence is detected by a nonzero minor, so generically the original rows span a space missing some vector of this $L_e$. Intersect the finitely many resulting nonempty open sets.

If an inequality fails, take a minimal nonempty violating $J$ and retain $d\rho(J)$ of the requests there. Every proper subset still satisfies the strict bound, and $J$ itself satisfies the weak bound after trimming. Independent representatives therefore exist and generically span the entire sum of the $L_e$ on $J$. This forces a coincidence.

For the second assertion, suppose a cut of capacity less than $d$ separates the endpoints of one edge. Take a nonzero vector annihilated by all the crossing forms, and give it to every vertex on one side and zero to every vertex on the other. This satisfies the linear equations and separates the chosen pair. Doing this for each edge and using the finite-union argument yields one assignment satisfying all inequalities.

Conversely if every cut separating an adjacent pair has capacity at least $d$, replace each edge by $l_e$ parallel copies. There are $d$ edge-disjoint paths between the pair. To see this, start with no flow and repeatedly augment on a path using unused edges either way or canceling a previously used edge in reverse. If augmentation stops before $d$, the reachable set has all crossing edges used outwards, so its cut has capacity equal to the current flow value, a contradiction. Remove directed cycles and decompose the integral flow into paths. On the $j$th path request equality of the $j$th coordinate along every edge. Fill unused slots with zero forms. The pair must coincide, producing a failing test. $\square$

For a triangle with $d=2$ and one request per edge, generic tests pass since one, two and three edges have respective ranks one, two and two. Each pair has minimum cut two, so a special test fails. One can force equality of the first coordinate on the direct edge and equality of the second via the other two edges.

**Direction dimension.** Over an algebraically closed field, let $Y_J$ be the closure of the tuples of projective directions $[x_u-x_v]$ for $e\in J$ obtained from assignments with no edge coincidence. Then
$$
 \dim Y_J=\min_{\mathcal P}\sum_{B\in\mathcal P}(d\rho(B)-1),
$$
where the minimum is over partitions of $J$ into nonempty blocks and the empty partition costs zero.

Indeed, the direction closure is irreducible as the closure of the image of an open subset of affine space. By Theorem 2 the largest total number of generically feasible requests supported on $J$ is $\dim Y_J$. For the lower bound choose a transcendence basis from its affine chart coordinates and count the chosen coordinates at each edge. Every subset satisfies the required projection bound by independence. The upper bound uses $J$ itself.

By Theorem 3 this maximum is the largest total of nonnegative integers satisfying $l(B)\le d\rho(B)-1$ for nonempty $B\subseteq J$, where $l(B)=\sum_{e\in B}l_e$. The other edges impose no additional constraints since $\rho$ is monotone. Summing over any partition gives an upper bound. In a maximizing vector each edge lies in a tight set, or its entry could be increased. Two intersecting tight sets have tight union and intersection by submodularity of $\rho$ and additivity of the counts under union and intersection. Submodularity follows from the dimension formula for sums of the spaces $L_e$. Consequently maximal tight sets form a partition attaining the bound. $\square$

The dimension formula is the partition formula for generic hyperplane truncation of a linear polymatroid in this graphical case. The test using every possible choice of forms depends instead on edge cuts. These two laws distinguish generic evidence from a worst-case guarantee on the same family of answers.
