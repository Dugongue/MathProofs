# Polynomial-space tensor search from very small marked subspaces

**Research draft.** Let $k=\mathbb F_q$ be fixed, $q=p^e$. Consider ordinary tensors on three distinguished $n$-spaces. A transporter is an invertible triple giving equality. All expectations and probabilities below concern a uniform source, with the target and presentations allowed to be adversarial.

**Theorem.** Fix $r\ge2$. Put $w=p-1$, and put $b=1$ if $p=2$ or $p\nmid n$, $b=2$ otherwise. Define
$$
 a=\max(4,r),\qquad l=(r-1)^2+1,\qquad
 d=\begin{cases}
 13wb & r=2,\ p=2,\\
 9wb & r=2,\ p>2,\\
 wb r(2l+1)(18a+4)& r\ge3 .
 \end{cases}
$$
For $d<q$, a deterministic polynomial-workspace algorithm accepts or declines a source. On acceptance it lists every transporter to any target, exactly and without repetition, with streamed output. Including the test, the time bound is
$$
 p^n\operatorname{poly}_{q,r}(n)+q^{n/r+O_{q,r}(\sqrt n)} .
$$
The probability of acceptance simultaneously in every presentation is at least
$$
 \prod_{j=1}^n\big(1-(d/q)^j\big)
 - \frac{1}{q(1-1/q)^3}
 - (b-1)\frac{q}{(q-1)^2}
 - q^{-n+O_q(\sqrt n)}.
 \tag{1}
$$
For example over the field of order $32$ and $r=2$, this is greater than one quarter for all sufficiently large $n$, by bounding the product below by $1-d/(q-d)$. The time then has the square-root leading exponent. Over sufficiently large fixed extension fields one can take $r=e$ to get $p^{n+O_q(\sqrt n)}$ time on the accepted class. The positive-density examples still allow declines. There is no total mean-time improvement claimed here for arbitrary targets at fixed field size.

The same source analysis permits a faster comparison using exponential space. Its time is
$$
 p^n\operatorname{poly}_{q,r}(n)+q^{n/(2r)+O_{q,r}(\sqrt n)} .
$$
The new ingredient is a statement about **all marked points at once**. It removes the large constant on the required subspace dimension in [Short subspaces](../TensorIntrinsicSubspaces/ShortSubspaces.md). We use several projections in each invertible marked slice. If a path of singular slices closes up, we restart at a linear combination of two earlier labels.

## 1. Pointed comparison

Write the tensor as a trilinear form on $X,Y,Z$, with slices $M(x):Y\to Z^*$ at $x\in X$. The points of $X$ are its one-dimensional subspaces. We construct a family of records at each point. Any transporter to another tensor carries occurrences to corresponding occurrences. Matching records yield all maps realizing the given match, up to at most two scalar parameters, as in [invertible recovery, §§1,6](../TensorSearchAndDeterminants/AverageRecovery.md) and [singular recovery, §3](../TensorSearchAndDeterminants/SingularSlices.md). We retain the original marked line in the key, even when recovery uses another point. This is done by recording its coordinates in the recovered label basis or, in a normalized matrix space, the line of its normalized matrix expressed in the word basis. A match therefore sends the original marked point to its counterpart. A noninjective slice pencil has empty lists. Its probability is at most $q^{n-n^2}$.

Each list can be streamed with polynomial working space in $q^{O_q(\sqrt n)}$ time including all unsuccessful branches. Write $t=\lceil 2\sqrt n\rceil$.

## 2. Invertible points

Fix the root $[x]$ and condition on a specified invertible slice. Normalize to the matrix space $S$ spanned by $I$ and $n-1$ independent uniform draws in $V=M_n(k)$, of dimension $N=n^2$ as an ambient space. Let $H=S\cap S^\perp$ in the trace pairing and $h=\dim H$. Decline if $h>t$. This costs $q^{-2n+O_q(\sqrt n)}$ in probability. Indeed a hull of dimension greater than $t$ contains a $t$-space disjoint from $kI$, and the disjoint-space estimate in [invertible recovery, §5](../TensorSearchAndDeterminants/AverageRecovery.md) applies.

Choose a starting matrix $C$ according to the following cases.

* When $H=0$, take the inverse-Gram contraction $\sum (G^{-1})_{ij}A_iA_j$ in any basis of $S$.
* When $H=kI$ in characteristic two, take the same contraction in a lifted basis of $S/H$ using its nondegenerate Gram matrix. This matrix and its inverse are alternating since $S$ is traceless and $\operatorname{tr}(A^2)=\operatorname{tr}(A)^2$. The contraction is independent of lifts. Adding scalar matrices contributes zero in the cross terms by symmetry and characteristic two, and zero in the scalar-square terms by alternation. In odd characteristic decline $H=kI$.
* In all remaining cases try every $C\in H$ independent of $I$.

Put $B_0=kI$ in the first two cases and $B_0=\langle I,C\rangle$ in the last. Try triples $D_1,D_2,D_3$ of polynomials in $C$ of degrees at most $t+4$, orthogonal to $H$ and independent modulo $B_0$. Such a triple exists if the minimal polynomial degree exceeds $t+4$, since orthogonality costs at most $h$ dimensions. For each $D_i$ take every projection $X_i\in S$ with $X_i-D_i\in S^\perp$. These exist by the condition on $H$ and each solution set has size $q^h$. Try each pair of the $X_i$ independent modulo $B_0$, requiring that this pair together with $C$ generate the full unital matrix algebra. Use the ordered words and normalized space to form a record as in the cited invertible construction, recording right multiplication by all three generators. The proof using the word basis applies unchanged, since all generator multiplications are retained.

**Claim.** The probability at the fixed invertible label of having no record, apart from the odd-characteristic $H=kI$ exception, is at most $q^{-2n+O_q(\sqrt n)}$.

We include the required joint estimates. For a uniform matrix the probability of minimal polynomial degree at most $t+4$ is $q^{-3n+O_q(\sqrt n)}$. Follow a nonzero vector under repeated application until the first dependence or $t+4$ applications. In the first case the exposed span is invariant. Repeat from a vector outside this span, and again outside the resulting enlarged span, stopping each time at dependence modulo what was previously exposed. At each fresh application the image is conditionally uniform. If the minimal polynomial is small, all three trials have dependence by the cutoff. A union bound at each trial costs at most $(t+4)q^{3(t+4)-n}$ conditionally. For three independent uniform matrices, failure to generate has probability $q^{-2n+O_q(1)}$. Indeed the common-subspace sum is at most $4\sum_{j=1}^{n-1}q^{-2j(n-j)}$ and the irreducible proper case costs at most $4\sum_{j\mid n,\ j\ge2}q^{-2(N-N/j)}$ by the finite-extension count of the cited §3.

For the two contraction cases use the joint Gram and contraction estimate of [§2](../TensorSearchAndDeterminants/AverageRecovery.md). With $s=n-O(1)$ remaining uniform matrices, $u=O(n)$ independent linear tests per entire list, and $g(s)=\binom{s}{2}+\epsilon s$ Gram entries where $\epsilon=1$ for odd characteristic and zero otherwise, the joint point bound with one prescribed contraction is
$$
                 2q^{-u-g(s)-N+1}.
$$
This remains valid with contraction coefficient rank at least $s-O(1)$. In the Fourier proof the minor of size $s-2$ is simply replaced by one of size $s-O(1)$, so the nonexceptional quadratic phases still have sum $q^{-\Omega(n^2)}$ even after the $q^{O(n)}$ linear frequency loss. In the quotient case the contraction uses all basis draws other than $I$, with trace zero imposed as linear data. In both cases we may sum over at most $q^{m_0}$ Gram specifications with $m_0=n-1+g(n-1)$. Exposing at most two of the draws in advance deletes at most a constant number of rows and columns in the coefficient matrix, and other terms become affine linear in the remaining draws.

The marginal weight for any fixed $C$ is thus bounded by $2q^{-N+1}$ after taking $s=n-1$, $u=s$ from the traces. Hence the small minimal-polynomial event above is negligible. Fix polynomial choices after fixing $C$, with a union factor $q^{O_q(\sqrt n)}$. If the projected triple has rank less than two modulo $B_0$, two independent combinations of the $D_i$ have projections in $B_0$. Guess the two combinations and projected values at constant cost. Their pairing equations on every remaining draw are two extra independent linear tests modulo the identity, by independence of the $D_i$ modulo $B_0$. With $u=3s$ this gives the required bound after summing over $C$ and the Gram data.

Otherwise choose two independent projections $X_1,X_2$ modulo $B_0$, relabeling if needed. Sum over their two coefficient vectors, at most $q^{2n}$ choices. In each choice change the basis of the original independent draws, keeping $I$ first and making these two projections the next two draws. Before imposing constraints they are independent uniform. With $s=n-3$ remaining, the Gram entries give the linear functionals from $I,X_1,X_2$. The two projection equations give the additional functionals from $D_1,D_2$. If these five matrices are independent, take $u=5s$. As
$$
              5s+g(s)=m_0+2n-O(1),
$$
the coefficient-vector cost cancels. Summing the joint bound over $C,X_1,X_2$ in the nongenerating event now costs only a constant times the uniform triple estimate. If independence fails, for fixed $C$ the two unrestricted uniform draws have a dependence modulo $\langle I,D_1,D_2\rangle$ with probability $q^{-N+O(1)}$. Use $u=3s$ from $I,X_1,X_2$ alone. The possible $q^{O(n)}$ loss is negligible.

Finally take $C$ from the hull independent of $I$. Sum over its at most $q^n$ coefficient vectors. The specified $C$ is now a uniform draw before the conditions, and membership in the hull requires orthogonality of every remaining draw to $C$. These $n-2$ tests cancel the coefficient-vector cost up to $q^2$. Discard the small minimal-polynomial event as before. For rank less than two, in each of two independent combinations the difference between the proposed projection in $B_0$ and the polynomial contributes a further independent functional modulo $C$. Thus the $n-2$ remaining draws each pay for three tests. For rank at least two, sum over coefficient choices for $C,X_1,X_2$, at most $q^{3n}$. They are three independent uniform draws before constraints, by independence modulo $I$. On each of the final $n-4$ draws the three tests now have normals $C,D_1-X_1,D_2-X_2$. Dependence costs $q^{-N+O(1)}$ on unrestricted draws at fixed nonzero $C$, so even dropping all remaining tests in that event suffices. In the independent case the cost $q^{-3(n-4)}$ cancels the coefficient choices up to a constant, leaving the uniform triple estimate. All polynomial and projection choices fit the claimed loss. This proves the claim.

## 3. Restarting singular paths

Use the [cyclic path construction](../TensorSearchAndDeterminants/SingularSlices.md) through twelve first-mode vertices, starting at the specified singular root. A directed edge goes from $X$ to $Y$, $Y$ to $Z$, or $Z$ to $X$, and means vanishing of the contraction in the remaining mode. Enumerate every choice including nonzero scalings, capping all outgoing kernels at dimension $t$. If a path reaches 33 edges with independent vertices in each mode, try the two disjoint pencils and basis queue of [Short subspaces, §4](../TensorIntrinsicSubspaces/ShortSubspaces.md). If it first reaches dependence, keep the last edge and stop the path.

A triangle consists of projective points $x,y,z$ having all three vanishing pair contractions. Such a specified triple costs $3n-2$ independent equations in adapted bases. Its global existence probability is at most
$$
             \left((q^n-1)/(q-1)\right)^3 q^{-3n+2}
                       \le \frac{1}{q(1-1/q)^3}.
$$
Assume for the moment there is no triangle. A first dependence at $x_2$ implies the triangle $x_1,y_1,z_1$. At $y_2$ it gives $x_2,y_1,z_1$ and at $z_2$ it gives $x_2,y_2,z_1$. Thus at a first dependence we already have independent $x_1,x_2$ and independent $y_1,y_2$, with edges $x_1y_1,x_2y_2$.

Restart at every projective point $[v]$ with $v=x_1+\alpha x_2$, $\alpha\in k^\times$. If it is invertible, use §2 at $v$. If singular, take its next three edges to reach another $X$ vertex and then 33 additional edges. At each step require that the new endpoint be independent of all preceding vertices of its mode, including those on the entire original path. At the first new dependence stop and keep this closing edge for counting. For a completed restart use the same two pencils and basis queue on the 33-edge suffix starting at the fresh $X$ vertex. On success we obtain bases for the original tensor, so the original marked point can always be included in the key. The enumerations use only fixed lengths and the same kernel cap. Empty paths due to excessive kernel dimension anywhere have global probability at most $12q^{n-t^2}$ by the Gaussian kernel tail. Otherwise every singular step admits at least one outgoing edge, by squareness and the incoming zero contraction.

We bound two possible failures, for a fixed starting point. All counting uses specified configurations without conditioning on how they were reached.

**Two dependences.** Count configurations comprising the first path through its first dependence and a restart through its first new dependence. For $j$ total edges there are at most $q^{(j-2)n+O_q(1)}$ choices. The root is fixed, the restart label has a bounded number of choices, and each dependent endpoint lies in a span of bounded dimension.

We claim the equations have rank at least $nj-O(1)$. Within each orientation the tensors of the two endpoints of the edges are independent. Indeed, all departing vertices except $v$ are independent in each mode. No original dependent endpoint is used as a departure. The only possible new relation involves the outgoing edge from $v$. Write this edge as $v\otimes y$. Comparing coefficients at $x_1$ and $x_2$ in the list of independent departures would force $y$ proportional to both $y_1$ and $y_2$, impossible. This also covers the case of immediate dependence on the first step of the restart. For each orientation test only on a complement of all marked vertices of the remaining mode. The three sets of equations then occupy disjoint blocks of entries in adapted bases, distinguished by which mode is in its complement. This proves the claim. Summing over configurations bounds the event by $q^{-2n+O_q(1)}$.

**Failure of the two pencils or the basis queue.** For an original completed independent path with no dependence, the sum of edge probabilities at the fixed root is $q^{O_q(1)}$ by the same count, with $j$ free endpoints. For a completed restart it is at most $q^{-n+O_q(1)}$ with $j-1$ free endpoints. For a fixed configuration in either count, condition only on its edge equations. In the chosen 33-edge segment the twelve marked matrices, with independent labels, have the conditional distribution required in [Short subspaces, §4](../TensorIntrinsicSubspaces/ShortSubspaces.md), with the following bounded additional costs for a restart.

Specifically, choose the twelve fresh $X$ vertices as part of a basis complementary to the original $X$ vertices. All earlier equations involving an $X$ vertex use only the complementary coordinates, except the edge arriving at the new first $X$ vertex. This edge prescribes one extra missing row there, at a label independent of the other missing rows. All earlier edges from $Y$ to $Z$ prescribe at most a constant number of further individual linear zeros in each marked matrix. They impose no coupling between different marked matrices, since they are equations along the entire $X$ direction. Thus there is still at most one missing column and one missing row per matrix, distinct across matrices on each side, followed by a bounded number of additional linear conditions. Conditioning on these latter zeros can increase a probability by at most $q^{O_q(1)}$. The disjoint-pair pencil count and the common-subspace estimate of the cited proof allow both a missing row and a missing column in each matrix. They give conditional failure at most $q^{-2n+O_q(\log n)}$. This bound also applies when no restart is used. The sum over configurations therefore costs at most $q^{-2n+O_q(\log n)}$ at the fixed root.

## 4. Global exceptional labels

Summing the preceding fixed-point bounds over the projective space gives an error of at most $q^{-n+O_q(\sqrt n)}$. This sum uses no independence of the point tests. All statements can be taken invariant under changes of basis, since the enumerations use all branches, the matrix tests use intrinsic data and the existence of the configurations being bounded is invariant.

In odd characteristic when $p\mid n$, additionally let $Z_0$ count invertible points with $I\in H$. Conditional on an invertible slice the $n-1$ further normalized draws must all have trace zero, so
$$
                \mathbb E Z_0\le q/(q-1).
$$
Thus $Z_0\ge q-1$ costs at most $q/(q-1)^2$. On its complement the $q-1$ distinct restart labels cannot all be exceptional. When $p\nmid n$ the identity has nonzero self-pairing and this exception cannot occur. In characteristic two the case $H=kI$ is already covered.

Consequently outside the displayed errors and triangles, all singular points have a record. Indeed any path either finishes successfully or allows a restart. Among restarts at least one is invertible with a record or singular, and the latter can have neither a second dependence nor a failed completed suffix. All invertible points also succeed except for fewer than $q-1$ possible exceptions in the case $b=2$. Thus in every subspace of dimension at least $b$ there is a point with a record. In fact when $b=1$ every point succeeds.

## 5. Polynomial workspace

Use the rank test and module procedure of [Short subspaces, §§1–3](../TensorIntrinsicSubspaces/ShortSubspaces.md), replacing its required rank by $b$. Its determinant-weight bound for $r=2$ uses the sharper odd-characteristic weight from [Intrinsic endomorphisms, §6](../TensorIntrinsicSubspaces/Intrinsic.md). The probability of passing the rank test is at least the product in (1). There is no requirement that the rank test be independent of the events of §§2–4.

On success the selected subspace $W$ has dimension $m$ with $b\le m<b+n/r$. For each trial determinant product the target space $W'$ is computed by linear equations and must be precisely the image of $W$ under every corresponding transporter. Scan $W$ for the first point with a record. Decline the source if none exists. Fix one occurrence at that point. For each determinant product, skip mismatched target dimensions and stream the points of $W'$ and their occurrences. At an equal key recover the compatible maps, retaining just those satisfying all original equations and having the tested determinant product. To avoid repeats, rescan earlier occurrences at that target point for the same map with this fixed source occurrence. Each genuine transporter fixes the determinant product and target point uniquely, and carries the selected occurrence to one tried in the search. Thus the output on acceptance is exact on every pair.

The fixed-field computations on the endomorphisms and modules take polynomial space, including streamed extraction of the relative polynomial in $p^n$ times a polynomial. The lists and local rescans need only boundedly many nested enumerations of polynomial-bit data, costing $q^{O_q(\sqrt n)}$ per point. Since both scans have at most $q^m$ points this proves the polynomial-workspace bound and (1).

For the faster version, take arbitrary subspaces of dimension $\min(m,\lceil(m+3)/2\rceil)$ inside each marked space. Their intersection after transport has dimension at least $\min(m,3)$, enough to ensure a successful point on the event of §4. On the source require zero missed points if $b=1$, and fewer than $q-1$ when $b=2$. Impose the multiplicity check and perform the sorted join of [Short subspaces, §5](../TensorIntrinsicSubspaces/ShortSubspaces.md). Its nonscalar-automorphism exception $q^{-\Omega(n^2)}$ fits the error in (1). This proves the second time bound. $\square$
