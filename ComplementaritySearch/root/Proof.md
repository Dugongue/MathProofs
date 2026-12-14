# Scalar elimination with a certificate when the matrix promise fails

## 1. What the algorithms solve

For rational $M,q$, find $z,w$ with $z\ge0$, $w=Mz+q\ge0$, $z_iw_i=0$ for each $i$. The P-matrix promise is positivity of all principal minors. [ProofAtlas 309](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json) asks for polynomial bit complexity on the entire promised class. We also consider **total search**, allowing as an alternative answer any nonpositive principal minor. A solution is acceptable even for a matrix outside the promise.

Here is a decomposition of the matrix. Use an arc $j\to i$ for each nonzero off-diagonal $M_{ij}$. Split into strongly connected components, processing them in topological order. Within a nonsingleton component choose one coordinate to remove and decompose the remainder recursively. Count removals along a longest branch as $h$, with height zero for an acyclic graph. Minimizing gives the directed cycle rank. For the results below any supplied decomposition suffices.

**Theorem 1.**

* Total search has a strongly polynomial algorithm at every fixed $h$. For fixed $h$ a suitable decomposition, if one exists, can itself be found by trying the choices recursively.
* At arbitrary height the total problem has a bit algorithm taking $\operatorname{poly}(N)(C N^c)^h$ time for absolute constants $C,c$ and input bit length $N$. In particular bounded undirected treewidth gives deterministic quasipolynomial time. If after deletion of a fixed number of vertices each strongly connected component is a singleton or a directed cycle, the first conclusion applies.
* For integer matrices with polynomially bounded entries, right-hand sides and **all square subdeterminants** bounded by a polynomial in the dimension $n$, the bit algorithm runs in polynomial time even for supplied decompositions of height $O(\log n/\log\log n)$. Here polynomial bounds are supplied or fixed in advance. We give a more precise dependence below.

The method never lists all pieces of an intermediate response function. It uses the idea of [parametric search](https://www.math.tau.ac.il/~stoledo/Pubs/soda92.pdf) in the strongly polynomial version. The bit algorithm uses a different two-endpoint argument. In particular neither requires the selected solutions of non-P subproblems to be continuous or monotone.

We use the usual equivalence between positivity of principal minors and unique solvability for every right-hand side. See [Coxson](https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Morris/Morris1.pdf) for background and the distinction from recognition. For total search and related reductions see [Two Choices Are Enough](https://arxiv.org/abs/2402.07683). Section 6 gives a second reduction that works directly with dense rank-one changes.

## 2. Certificates and scalar sections

A nonzero $y$ with $y_i(My)_i\le0$ for every $i$ suffices. Indeed restrict to its support $J$ and take $D_{ii}=-(My)_i/y_i\ge0$. Then $\det(M_{JJ}+D)=0$. For a diagonal entry $d$ expand the current determinant as the determinant with that entry's increment set to zero plus $d$ times the determinant with its index removed. If the first determinant is nonpositive keep it. Otherwise the second is negative, so remove the index. Repeat. This gives a nonpositive principal minor in strongly polynomial time by determinant evaluation. A certificate from a principal subproblem always lifts directly. Only convert a sign witness into a minor at the end.

For a selected coordinate put it first, write its value as $t\ge0$, and use
$$
 M=\begin{pmatrix}a&b^T\\c&D\end{pmatrix},\qquad q=(p,r).
$$
Solve the smaller problem with $D,r+ct$, calling its solution $u$. Write $f(t,u)=p+at+b^T u$. A solution with $t=0$ and $f\ge0$ works, as does a solution with $f=0$ anywhere. Two distinct solutions of the smaller problem at the same $t$ give a sign witness by subtraction, with first coordinate zero. More generally, for $t_2>t_1$ and $f(t_2,u_2)\le f(t_1,u_1)$ take $y=(t_2-t_1,u_2-u_1)$. The first coordinate has the required sign. On other coordinates use
$$
 (u_{2i}-u_{1i})(w_{2i}-w_{1i})=-u_{2i}w_{1i}-u_{1i}w_{2i}\le0
$$
where $w_\ell$ denotes the corresponding residual on the smaller problem. This proves strict increase on the promise, and gives certificates when such a comparison fails.

## 3. Strongly polynomial operations for fixed height

Inductively build a comparison algorithm in which, once the matrix and the path of previous comparisons are fixed, registers depending on the right-hand side are affine in it. Tests are signs of affine forms. Multiplication by and division by nonzero data depending only on the matrix and the path are allowed. A failure can return the index set of a bad minor or the affine sign witness of §2. The conversion to a minor is deferred so that it never changes the comparison model.

For a singleton return that index if its diagonal is nonpositive. For a positive diagonal take the positive part of minus the right-hand side divided by that diagonal. For components in topological order, the previous answers only translate the next right-hand side. Failure in any component suffices. These operations preserve the comparison model.

For a removal, first run the smaller algorithm at zero. Abort on a certificate. Return the solution if the first residual is nonnegative. Otherwise save that solution as a left endpoint with negative residual. Maintain an open interval with this left endpoint and a right endpoint at infinity or a saved solution of positive residual there.

Simulate the smaller comparison algorithm at an unspecified $t$ in this interval. The expressions on a fixed path are affine in $t$ and the outer right-hand side, with the coefficient of $t$ independent of that right-hand side. A test constant in $t$ can be performed directly. For a nonconstant test, its zero is affine in the outer right-hand side. If outside the open interval, use the sign in the interior. If inside, run the actual smaller algorithm at this zero. A certificate ends the computation. A vanishing first residual solves the problem. Otherwise replace the endpoint of the same sign by this point, save its solution, and continue on the remaining open interval. All tests already made retain their signs there. **No argument that a previously selected root survives is required.**

At termination of the simulation a certificate on the open interval is usable at any interior point, for example the midpoint or the left endpoint plus one on an unbounded interval. Otherwise there is an affine formula $u(t)$ solving the smaller problem on the open interval. By closedness its extensions solve that problem at all finite endpoints. Compare with the stored answers there. Any discrepancy gives the two-solution certificate of §2.

If the right endpoint is finite, the affine residual now has opposite signs at the endpoints, so its zero gives an answer. For an infinite endpoint, a positive slope again gives a zero, and a nonpositive slope gives a sign witness by comparing the left endpoint with the point one unit later. All root divisions are by coefficients independent of the outer right-hand side on the chosen path. Endpoint discrepancies require only affine equality comparisons. This proves the induction including failure branches.

If the smaller algorithm costs $T$ arithmetic operations and comparisons, the simulation plus all probes costs $O((T+1)^2)$ such operations, allowing the linear cost of assembling vectors by including their size in $T$. At a component split sum costs plus polynomial overhead. This gives $n^{O(2^h)}$ with a harmless replacement of $n$ by $n+2$ for small sizes. For fixed height there is also polynomial bit growth. More explicitly, for a fixed matrix of input length at most $N$, one can store coefficients of each affine register on a path with polynomial bit length at each fixed height. At a removal a threshold is obtained by substituting $r+ct$ in a lower-level affine form and dividing by its $t$ coefficient. Probing substitutes **one** such threshold back into lower-level forms. The open simulation keeps $t$ symbolic and never chains substitutions of successive thresholds. Endpoint arithmetic and the final affine root use constantly many further such operations. At a component split store each component's affine map from its local right-hand side, then compose forward. Denominators can be cleared once per component map, and expansion over paths uses each component at most once per product, with at most exponentially many summands of polynomial bit length. This bounds the reduced intermediate sizes as well. Rational determinant computations at final certificate conversion have polynomial bit complexity.

## 4. Exact bisection without a continuity promise

Clear rational denominators by common positive scaling. Fix $\Delta\ge2$ bounding all absolute square subdeterminants of $M$, including its entries. The elementary bound $n!\max(2,\max |M_{ij}|)^n$ suffices. At a call the local right-hand side has magnitude at most $R\ge1$ and a common denominator dividing the integer $G\ge1$.

Require each returned solution to have positive determinant on its strictly positive support (empty determinant one). Check this before returning, outputting a bad minor otherwise. At any queried point such a support $J$ gives an affine formula for the smaller solution, by setting all other coordinates to zero and computing
$$
 u_J(t)=-D_{JJ}^{-1}(r_J+c_Jt).
$$
The set of valid $t$ for this formula is a closed interval, possibly a point, specified by the nonnegativity of the basic coordinates and all remaining residuals. We allow coordinates in $J$ to become zero. Include the first residual when making estimates, though not when forming this interval.

Multiplying these affine expressions by $\det D_{JJ}$ gives intercepts of magnitude at most $(n+1)\Delta R$ in $G^{-1}\mathbb Z$ and integer slopes of magnitude at most $\Delta$. Indeed Cramer's rule gives replaced columns, and for a remaining row the bordered determinant appends that row and the column of translated right-hand sides. The slope uses a column of $M$ and the intercept expands along the right-hand side column. Thus all isolated zeros are in $[-(n+1)\Delta R,(n+1)\Delta R]$, and distinct zeros across **all** supports differ by at least $1/(G\Delta^2)$ by cross multiplication. Only one factor of $G$ occurs since every denominator has the common factor representation $G$ times a slope.

Start at zero as before. Take $T$ the least power of two strictly above $(n+1)\Delta R$, and query there. If the residual is negative, the affine formula at $T$ stays valid to infinity and cannot have positive residual slope. Two points as in §3 give a certificate. Otherwise return on zero or obtain a bracket. Bisect with actual smaller calls, maintaining opposite signs, until width is below $1/(G\Delta^2)$. Abort on any recursive certificate or exact zero.

The two formulas at the final endpoints have validity intervals meeting inside the closed bracket. Otherwise their two inner boundaries would be distinct isolated zeros of basic expressions closer than allowed. This remains true for a singleton validity interval, since constant inequalities cannot create an isolated boundary. Compute an intersection point by the linear inequalities. If the two answers there differ, output the certificate from §2. If they agree, the two affine pieces join and at least one piece has a zero of the first residual in its portion of the bracket. Use that zero. This does not assume a consistent solution selection across recursive calls.

**Precision convention.** To avoid multiplying large unrelated denominators, perform that bisection on integer grid indices with mesh $1/(G\,2^\ell)$ where $2^\ell$ is the first power of two above $\Delta^2$. Start at indices zero and $TG2^\ell$, round the midpoint index down, and stop at adjacent indices. There are $O(\log(2n\Delta RG))$ probes. All calls inside the bisection have common denominator bound $G2^\ell$ in the divisibility sense, and magnitude bound $R+\Delta T$. Intersection and root calculations after bisection incur no further recursive calls.

## 5. The bit bound

Across one removal, both $R$ and $G$ grow by at most a factor $O((n+1)^2\Delta^3)$ using the preceding convention. A component split has a comparable bound **once for the entire split**. Indeed on the already solved prefix, the union of the positive supports gives a block triangular principal matrix of nonzero determinant of magnitude at most $\Delta$. Cramer's rule bounds the prefix answers by $n\Delta R$ and gives common denominator dividing $G$ times that determinant. Translating the next component therefore costs at most $R+n^2\Delta^2 R$ in magnitude and $G\Delta$ in denominator size. One can recompute the bounds from the union at each step. No product over guessed denominator bounds for individual components is needed.

Start with $R_0=\max(1,\max_i|q_i|)$ after clearing denominators, $G=1$. Since consecutive component splits can be collapsed, the number of probes at each removal is bounded by
$$
 P=C(\log(2R_0)+(h+1)\log(2n\Delta))
$$
for a universal constant $C$. There are at most $O(n)$ positions in the decomposition tree. Each is visited at most $P^h$ times, counting repeated visits under different probes. Polynomial overhead per visit suffices by the bit estimates and exact rational linear algebra. This proves the stated bounds, including the growing height claim since then $\log P=O(\log\log n)$.

For treewidth at most fixed $k$, an undirected separator of at most $k+1$ vertices leaves components of at most half the previous order. To see this, assign each vertex to one bag containing it in a width-$k$ tree decomposition. A weighted centroid bag has the property by connectedness of vertex bags and coverage of edges. Such a separator can be found directly by enumerating sets. Remove its vertices successively where needed in each remaining strongly connected component, then recurse on the smaller components. Thus $h=O((k+1)\log(n+1))$. This proves the quasipolynomial conclusion. Directed cycles have height one because deleting any vertex leaves an acyclic graph.

## 6. Rank-one changes of a dense matrix

**Theorem 2.** Let $A$ and $M=A+uv^T$ both be rational P-matrices. With an exact oracle for the LCP with matrix $A$ and arbitrary rational right-hand side, the problem for $M$ takes polynomial bit time and polynomially many oracle calls. If the oracle is implemented by a strongly polynomial algorithm of the affine comparison form in §3, the transformation preserves that property. Both conclusions iterate through any **fixed** number of such changes provided every intermediate matrix is P.

Write $x(t)$ for the solution with matrix $A$ and right-hand side $q+ut$. We need the zero of $f(t)=t-v^Tx(t)$ on the real line. The function $x$ is continuous piecewise affine since each complementary basis is valid on a closed interval, finitely many intervals cover the line, and uniqueness forces agreement on overlaps. On each piece of positive length supported on $J$ the slope of $f$ is
$$
 1+v_J^T A_{JJ}^{-1}u_J
 =\frac{\det M_{JJ}}{\det A_{JJ}}>0 .
$$
Thus $f$ is strictly increasing and has a unique zero. The corresponding $x$ solves the desired problem. Cramer's rule on $M$ bounds the zero $v^Tx$ in magnitude and denominator by $2^{\operatorname{poly}(N)}$, with explicit bounds obtained by clearing denominators. Bisection and rational reconstruction therefore suffice. To spell out a bound, scale $M,q$ together to integers of maximum magnitude $H\ge1$ and write $v=b/s$ with integer $b$ and positive integer $s$. Use $D=n!H^n$, radius $1+nD\max_i |b_i|$ and denominator bound $sD$. Bisect to width below $1/(4s^2D^2)$ and take the unique rational of that denominator bound in the interval by continued fractions. One last call gives the solution.

For the affine algorithm, simulate on the entire real line as in §3, resolving each nonconstant test at its single zero by one actual call. The increasing sign determines the remaining interval unless the desired solution has already been found. On the final interval solve the affine scalar equation. One may use the basis on that interval to compute its positive slope. The same arithmetic bound and fixed-depth bit argument apply.

This conclusion permits an arbitrary base algorithm in the bit version and does not restrict the symmetric inertia of the base. The intermediate promise is significant. For example start with $I_2$, add $-2e_1 e_1^T$ and then $2e_1 e_1^T$. Both endpoints are P while the prescribed intermediate step fails. More generally every P-matrix can be reached by successively replacing rows of the identity with the corresponding target rows. Each principal minor along this chain is a target principal minor by expansion along untouched rows. This gives a chain of length $n$, for which repeated oracle simulation has no polynomial bound here. Likewise $h$ can be $n-1$ for dense inputs. These two accumulated costs prevent the arguments from settling the full problem.

The [finite checks](Check.py) exercise the bracketing algorithm on both promised and unpromised examples and compare exact rank-one solutions with enumeration.
