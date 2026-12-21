# Distance intervals, simplex volumes and polynomial images of random configuration spaces

In the model of [Different observation depths](../ErdosRankCompatibility/MixedDepths.md), a polynomial of $m$ points with a transversality property has an interval of values as soon as the reference dimension exceeds $1/m$. This gives distance intervals above $1/2$, pinned distance intervals above one and simplex volume intervals above $1/(d+1)$. For regular graphs of degree $\Delta\le d$, Section 7 gives the threshold $\Delta/2$ for the entire vector of edge lengths in the coordinate examples. Section 8 exhibits both interior and nullity at the critical dimension. The thresholds apply to this random construction with the hypotheses below. A set of a given dimension alone need not have these properties.

The proof replaces a linear slice by a regular polynomial level surface. For transverse slices, the rank of an observation list drops by one precisely when it previously spanned the entire ambient space. This determines the loss of information even when different observations are tested through different depths. For related methods and thresholds in fractal percolation see P. Shmerkin and V. Suomala, [Patterns in random fractals](https://arxiv.org/abs/1703.09553).

## 1. Statement

Let independent uniform starts $Z_j$ in $[0,1]$ and deterministic positive lengths $\ell_j$ with $\sum_j\ell_j<1$ define
$$
 E=[0,1]\setminus\bigcup_j(Z_j,Z_j+\ell_j).
$$
In a closed bounded cube $Q\subset\mathbb R^d$ use forms $z_i(y)=b_i+v_i\cdot y$ with $v_i\ne0$, $1\le i\le k$. Assume the initial incidence
$$
                \{y\in Q:z_i(y)\in E\text{ for all }i\}
                \tag{1}
$$
has positive volume. Let $A_i\subset[-1,1]$ be nonempty compact sets of upper box dimension zero. At contractions $t_i$ put $K_i=t_i A_i$ and
$$
 Y(K)=\{y\in Q:z_i(y)\in[0,1],\ z_i(y)+K_i\subset E
                              \text{ for all }i\}.
$$
Use the reference tuple $K^*=(u_i A_i)_i$, $0<u_i\le1$. We recall the terms of [Different observation depths](../ErdosRankCompatibility/MixedDepths.md). Write $S_l=\{i:n_i\ge l\}$ for nonnegative integer cutoffs $\mathbf n=(n_i)_i$, and let $V_J$ be the span of the $v_i$ with $i\in J$, $r(J)=\dim V_J$.

Define
$$
 \begin{aligned}
 L_{K_i}(n)&=(\log 2)^{-1}\sum_{\ell_j\ge 2^{-n}} |K_i+[0,\ell_j]|,\\
 H_K(\mathbf n)&=\sum_{l\ge1} r(S_l)-\sum_i L_{K_i}(n_i),\\
 h_K(D)&=(d-r([k]))D+\inf_{n_i\ge D\ \forall i}H_K(\mathbf n),\\
 f(\mathbf n)&=\#\{l\ge1:r(S_l)=d\}.
 \end{aligned} \tag{2}
$$
Use $L_{K_i}(0)=0$ and let $M^*(n)=\max_i N(u_iA_i,2^{-n})$, where $N$ counts covering intervals of the given length. The number $f$ is the last depth of full rank, or zero if there is none.

**Theorem.** Almost surely the following holds simultaneously for all such data and all positive integers $m$. Let $F:(\mathbb R^d)^m\to\mathbb R$ be a polynomial such that for each input block $a$ and each proper subspace $V_J$ in the list, the partial gradient $\nabla_a F$ is **not identically valued in** $V_J$. Include $V_\varnothing=\{0\}$. Suppose
$$
 \min_{\max_i n_i=n}
 \frac{H_{K^*}(\mathbf n)-f(\mathbf n)/m}
      {\log n+\log M^*(n)}\longrightarrow+\infty .
 \tag{3}
$$
Then $F(Y(K)^m)$ contains an open interval for all sufficiently small $|t_i|$. The same interval and smallness threshold hold for all sufficiently close coefficients of $F$ of bounded degree. The patterns, forms, polynomial and all contractions can be chosen after observing the host. The lengths are fixed in advance.

A sufficient pair of conditions for (3) is the original margin hypothesis
$$
 \min_{\max_i n_i=n}
 \frac{H_{K^*}(\mathbf n)}{\log n+\log M^*(n)}
             \longrightarrow+\infty
 \tag{4}
$$
and the dimension inequality
$$
                   \liminf_D h_{K^*}(D)/D>1/m .
                   \tag{5}
$$
Indeed, if $f=q>0$ the list has full rank and raising all cutoffs below $q$ to $q$ adds no rank. Thus $H_{K^*}(\mathbf n)\ge h_{K^*}(q)$. For all large $q$, (5) therefore leaves a fixed positive fraction of $H_{K^*}$ after subtracting $q/m$. Bounded $q$ cost only a constant, so (4) proves (3).


## 2. Surface patches and their slices

We give the estimates on general regular polynomial level surfaces in $\mathbb R^b$, $b\ge2$. In this section and the next, $v_i$ and $z_i$ refer to the observation list in this ambient space, which later will be the list repeated in $m$ separate blocks. We allow arbitrary coefficients and any finite number of nonzero observation vectors. Consider a compact patch of $P(y)=0$ where $\nabla P$ stays outside every proper span of the observation vectors, including zero. On its tangent spaces the ranks are
$$
               r^\circ(J)=\min\{r(J),b-1\}.
               \tag{6}
$$
Indeed restriction to the tangent space quotients out the normal line, which meets no proper span nontrivially. Each individual observation has nonzero tangential gradient.

Here are precise uniformity conventions. Use graphs over fixed rational rectangular boxes in $b-1$ coordinates, in bounded rectangular cylinders. Allow coordinate permutations. Require the derivative of $P$ in the last coordinate to have a fixed sign and absolute value bounded below in the cylinder, with opposite strict signs on the two end faces so that the graph exists over the whole box. Require a positive lower bound for the distances of $\nabla P$ to all proper spans on the patch. Use bounded coefficients and degrees, bounded geometry, and a positive lower bound on every nonzero exterior product of observation vectors in the list. Use rational boxes for both base and cylinder height and exhaust the bounds by integers and their reciprocals. Thus there are countably many classes, and each contains a bounded finite-dimensional parameter set. Each regular transverse point admits such a patch around it by the implicit function theorem.

On a fixed class, graph positions and first derivatives are uniformly Lipschitz in the polynomial coefficients, by the derivative bound, the mean value theorem and implicit differentiation. Surface area on the graph has a uniformly bounded density over the base box, namely $\sqrt{1+|\nabla g|^2}$ for graph function $g$, also Lipschitz in the coefficients. The area for which one observation lies in a real interval of length $\eta$ is $O(\eta)$. Indeed in graph coordinates some partial derivative of that observation is bounded away from zero at each point by (6) and the uniform bounds. All second derivatives are bounded. A subdivision into boundedly many sufficiently small boxes gives one such partial derivative with constant sign and uniform lower bound on each box. Integrate in that coordinate first.

When slicing the patch at $z_i=s$, use orthonormal coordinates on $v_i^\perp$ and origin $(s-b_i)v_i/\|v_i\|^2$ on the slicing hyperplane. The restricted polynomial has bounded coefficients for slices meeting the patch. Its gradient is the projection of $\nabla P$ to $v_i^\perp$. The distance of this gradient to the span of any sublist of projected observations equals the old distance to the span of that sublist together with $v_i$. Thus for every proper new span the lower bound persists. Nonzero exterior products of the projected vectors remain bounded below by adjoining $v_i$ to the old wedge and dividing by $\|v_i\|$. In particular the restricted polynomial has gradient uniformly bounded away from zero. Its zero set is a regular surface near all the relevant points.

Each such slice is covered by boundedly many patches from **finitely many** classes in ambient dimension $b-1$, uniformly over $s$ and the original class. To see this, the ambient slice coordinates lie in a fixed ball. At each relevant point one coordinate derivative of the restricted polynomial exceeds a fixed positive threshold in magnitude. On a uniformly small surrounding box that derivative keeps its sign and at least half this size. The gradient distances to every proper span also stay above half the prescribed bound, by the bounded Hessian. Take a box of sufficiently small fixed height along the chosen coordinate and sufficiently smaller base width so that the two face signs hold, by the bound on the other first derivatives. Centers can be moved a small fixed amount and widths chosen rationally, retaining the signs and a neighborhood of the point on the graph. A fixed sufficiently fine rational grid now provides the finite collection of domains. These larger patches need not be contained in the original slice since we only use them for upper bounds. For $b=2$ the slice consists of at most the degree many points because the restricted univariate polynomial has nonzero derivative at every point counted.

Integration in $s$ uses surface measure on these slices with factor $1/|\nabla_{\mathrm{tan}}z_i|$, uniformly bounded. This is the coarea formula on a regular graph. Equivalently, on the small boxes above, replace one base coordinate by $s$ by the one-variable change of variables. The ratio between the surface area element and the sliced area element times $ds$ is the reciprocal length of the projection of $v_i$ onto the tangent space. Endpoints can be assigned to one piece of a finite subdivision.


## 3. Uniform normalized mass on the surfaces

Use the lower tests of [Linear configurations, Section 2](../ErdosRankCompatibility/RankConfigurations.md) and the mixed cutoffs of [Different observation depths, Section 2](../ErdosRankCompatibility/MixedDepths.md). At a starting level $N$ restrict every scalar observation to $[0,1]$ with margins $2^{-3N}$ from the endpoints and all preceding holes. At level $l$ with $2^{-l}\le\ell_j<2^{1-l}$ test each observation plus its rounded pattern on the grid of mesh $\delta_l=2^{-l}/l^2$ against the hole enlarged by $\delta_l$ at both ends. Multiply by the passing indicator divided by the probability that **all** observations pass at that point. Integrate now against the patch area measure. With fixed grids and geometry this integral is a martingale for the subsequent independent starts.

Recall that $m_n$ is the largest recorded grid size through $n$, with each size at its own level $l$ at most $2^{l/4}$. Let $C_i(a)$ be the sum through level $a$, from level $N$, of the real lengths of the sets of failing starts per observation $i$, divided by $\log 2$. These lengths are computed without clipping at the unit interval. Require $C_i(l)\le l$ for all labels and all levels $N\le l\le n$. Put $P_i(a)=C_i(a)+24\log_2(a m_a)$ at positive cutoffs and $P_i(0)=0$. Define
$$
 U(n)=2^{\displaystyle\max_{\mathbf a}\left\{
       \sum_i P_i(a_i)-\sum_{l=1}^n r^\circ(\{i:a_i\ge l\})\right\}},
 \qquad a_i\in\{0,N,\ldots,n\}.                     \tag{7}
$$
Here $P_i$ are numerical costs, unrelated to the defining polynomial.

Almost surely, uniformly in each fixed class and for sufficiently large starting levels, the change of the mass from the beginning of level $n$ to any partial step in that level is at most $n^{-2}U(n)$. In particular each partial mass is at most $C U(n)$ by monotonicity and the initial area bound. We verify the changes to the cited proof.

First the stopped concentration estimate (6)–(7) of Section 3 of [Linear configurations](../ErdosRankCompatibility/RankConfigurations.md) applies to these integrals, allowing dyadic thresholds through $2^{12kn+1}$ for a list of length $k$. Indeed the expectation of absolute change is at most twice the present mass times the sum of the individual failure lengths. The same stopped variance bound and tail $2\exp(-c n^8 m_n^5)$ follow. On a fixed class changing any parameters by at most $\eta$ changes the observations on the same base box by $O(\eta)$, and the area density by $O(\eta)$. There are $O_k(2^n m_n)$ endpoints of the tests, each giving a change of indicator on area at most $C\eta$ by Section 2. Each passing probability changes by $O_k(m_n\eta)$ and the inverse product is bounded by $C_k2^{kn}$ by the square sum of failure lengths, as in the cited proof. Thus each partial integral is Lipschitz with constant at most $2^{O(n)}$ in the parameters, for every history and proposed start. The same reasoning gives continuity in the proposed start. Exponential meshes with representatives inside each class suffice, with only $\exp(O(n))$ points. The union bound including the $\exp(O_k(n^2m_n))$ strings for a given maximal size is summable. Intersect the events over the countably many classes.

Next use induction on the number of labels for (7), starting with constant area for the empty list. Upon slicing at $z_i=s$ the restricted ranks for all remaining labels are
$$
              r^\circ_i(J)=r^\circ(J\cup\{i\})-1.
$$
This follows either by (6) in the new ambient space or by restricting the tangent covectors to the kernel of the nonzero $i$th tangent covector. Discard any constant labels, using the pointwise bound (4) of [Linear configurations](../ErdosRankCompatibility/RankConfigurations.md) at cost $C 2^{C_j(n)}$ per discarded label. In dimension zero all labels are treated this way. Apply induction to the remaining list on the finitely many types of enlarged patches in Section 2. A discarded label of zero rank contributes a factor $2^{P_j(n)}$ in (7) for the projected list, covering its cost. Using the original grid count in place of a sublist's smaller one only increases the bound.


Thus, with $U_i(n)$ defined using $r^\circ_i$ on the residual labels, the integral on each slice omitting $i$ is at most $C U_i(n)$, and
$$
                U(n)\ge 2^{P_i(n)-n}U_i(n)
$$
by setting $a_i=n$. For any next start the values of $s$ failing probe $i$ have total length at most $3m_n2^{-n}$. By the coarea bound of Section 2 and restoring that probe by the pointwise comparison, the present mass on that failure is at most
$$
        C m_n 2^{-n+C_i(n)}U_i(n)
                \le C m_n(nm_n)^{-24}U(n).
$$
Allowing a factor two for the new normalizer, summing over labels and centering gives the requisite jump bound. Take the smallest power of two at least $U(n)$ as threshold scale in the concentration estimate. It lies in the prescribed range by the grid and cost bounds. Starting with the bounded area and using monotonicity of $U$ and summability of $n^{-2}$, the same first-crossing argument as in Section 2 of [Different observation depths](../ErdosRankCompatibility/MixedDepths.md) proves the asserted level change. This completes the induction.

For actual patterns, if the mixed margin (4) holds with ranks $r^\circ$ in place of $r$, then $U(n)=1$ for every $n\ge N$ once $N$ is sufficiently large, uniformly over $|t_i|\le u_i$. Indeed $C_i(a)\le L_{K_i^*}(a)+O(1)$ by the grid comparison in Section 3 of that note, and $m_a\le C a^2 M^*(a)$. Singleton cutoffs give the individual cost bounds, and the margin absorbs all logarithmic overheads at any tuple of cutoffs, as the largest positive cutoff is at least $N$.

## 4. Producing an interval

In the product space $\mathbb R^{md}$ use the observation list on $m$ separate copies of $\mathbb R^d$. We have $md\ge2$, since for $m=d=1$ a singleton cutoff precludes (3). For cutoff vectors $\mathbf n^{(a)}$ on the copies, the rank sum with the surface ranks (6), less the total reference cost, is exactly
$$
 \sum_{a=1}^m H_{K^*}(\mathbf n^{(a)})
                -\min_a f(\mathbf n^{(a)}).
$$
Indeed the full product rank is attained just at levels through which every block still has full rank. The expression is bounded below by
$$
 \sum_{a=1}^m
       \left(H_{K^*}(\mathbf n^{(a)})-f(\mathbf n^{(a)})/m\right).
$$
One block reaches the largest cutoff and all other terms are bounded below by a fixed constant by (3). Thus the surface margin required at the end of Section 3 holds. Conversely using equal cutoffs in all copies shows the two margin tests are equivalent.

The product of the initial incidence (1) has positive volume in the interior of $Q^m$. The gradient of $F$ avoids every proper span of the product list except on a null set. Indeed at least one block of such a span is proper, and its membership test forces a nonzero polynomial to vanish, by the hypothesis on that partial gradient. A nonzero real polynomial has null zero set by induction and Fubini. This also excludes vanishing of the full gradient.

Choose a level $c$ and a transverse patch of $F=c$ in the interior of $Q^m$ on which the initial incidence has positive surface area. To justify the choice, cover the regular part of the interior under consideration by countably many neighborhoods in which one coordinate is replaced by $F$ with nonzero Jacobian. Some neighborhood contains positive incidence volume. Change variables and use Fubini to obtain a level with positive incidence area there. Cover the relevant part of that level by countably many smaller graph patches of Section 2 and take one of positive incidence area.


Call this area $a>0$. For all sufficiently large $N$ the initial margin tests retain area at least $3a/4$, by the slab estimate of Section 2 since the total extra width is $O(2^N 2^{-3N})$. Choose $N$ large enough also for Section 3 on the fixed bounded class with room to perturb the level and coefficients, and for $\sum_{n\ge N}n^{-2}<a/4$. For this fixed $N$ the initial mass varies continuously under perturbation, by the same slab estimate for finitely many endpoints. Thus the chosen graph for $F'=c'$ stays inside the product cube and retains initial mass at least $a/2$ for all sufficiently nearby levels and coefficients. The required graph and gradient inequalities persist by compactness and strict margins.

For $|t_i|\le\min_i(u_i,2^{-3N})$ the mass stays positive through every finite level on each of those graphs. The closed sets of passing points on a given compact graph are nested, hence have nonempty intersection. Rounding and margins ensure that every such point belongs to $Y(K)^m$. This proves the theorem, including stability. The same argument applies to a compact family of allowed polynomials by taking a finite subcover for the contraction thresholds, with the intervals permitted to depend on the polynomial. $\square$

## 5. Geometric consequences and sharpness

Suppose (4) holds and write $s^*=\liminf_D h_{K^*}(D)/D$. Almost surely the following conclusions hold for all sufficiently small contractions.

* If $s^*>1/2$, the distance set of $Y(K)$ contains a nontrivial interval. Use $F(y,y')=|y-y'|^2$. Its two partial gradients each range over $\mathbb R^d$, and one can restrict the interval to positive squared distances before taking square roots.
* If $s^*>1$, the distances from each prescribed pin $x\in\mathbb R^d$ to $Y(K)$ contain an interval. Use $F(y)=|y-x|^2$. The contraction threshold is uniform over any fixed compact set of pins, for example all pins in $Q$.
* If $s^*>1/(d+1)$, the volumes of $d$-simplices with vertices in $Y(K)$ contain a nontrivial interval. Use the determinant of the $d$ difference vectors based at the first point. The derivative in any vertex is a normal to the opposite facet, with magnitude equal to its parallelepiped volume. This follows by expanding the alternating determinant after exchanging the given vertex with a nonbase vertex if necessary. For $d\ge2$ choosing the ordered facet freely gives every unit normal. For $d=1$ the derivatives are $1$ and $-1$, each outside the sole proper subspace $\{0\}$. Take a subinterval away from zero, absolute values and the factor $1/d!$.

The dimension thresholds are sharp away from equality when the actual dimension agrees with the reference one and disjointness holds. More precisely, if the translated compact sets are pairwise disjoint at each $y\in Y(K)$ and $\liminf_D h_K(D)/D<1/m$, then **every** polynomial image of $Y(K)^m$ in the line has length zero. Indeed (4) here also holds at the actual contractions by monotonicity. The covering formula in Section 1 of [Different observation depths](../ErdosRankCompatibility/MixedDepths.md) gives covers of $Y(K)$ by at most $2^{(1/m-\epsilon)D}$ balls of radius $2^{-D}$ along a subsequence for some $\epsilon>0$. Take the product covers and use Lipschitz continuity on the compact product cube. The same argument applies to distances, pinned distances and unsigned volumes directly.

For a concrete family realizing arbitrary $0<s<d$, take the coordinate forms $z_i(y)=y_i$, $k=d$, $Q=[0,1]^d$, with the stretched exponential pattern $A$ of Section 5 of [Exact dimensions](../ErdosConditionalObservations/TranslationDimensions.md) in every coordinate. Use that section's schedule with the factor $1-n_j^{-1/2}$ replaced by $1-s/d$ and take all $u_i=1$. At every fixed nonzero contraction the cost has upper rate $1-s/d$, attained along the common depths $n_j$, as shown by the same neighborhood estimate. Thus (4) holds with a linear margin and the reference dimension is $s$, since the rank is additive over coordinates. The translation set in each coordinate has lower box dimension $s/d$ and the same covering subsequence by that note. Even without disjointness, product covers now give the length-zero conclusion below each threshold for these examples. The initial incidence has positive volume since it is $E^d$.


## 6. Joint polynomial observations

There is a version for several polynomial outputs at once. In the setting of (1)–(2) let $F: \mathbb R^d\to\mathbb R^p$ be polynomial, $1\le p<d$, with Jacobian of generic rank $p$. Write
$$
 r_F(J)=\operatorname{rank}_{\rm gen}
          \begin{pmatrix}DF(y)\\ (v_i^\top)_{i\in J}\end{pmatrix}-p .
 \tag{8}
$$
Here generic rank means maximum over $y$, attained off the common zeros of the corresponding maximal minors. All finitely many maxima therefore hold simultaneously almost everywhere.

**Joint image theorem.** If (4) holds after replacing $r$ by $r_F$ in the rank sum defining $H_{K^*}$, then $F(Y(K))$ contains an open ball for every sufficiently small choice of contractions. The probability-one assertion is again simultaneous over all data. One can apply this to product systems, repeating the same patterns and observations in separate blocks.

**Proof.** We verify the extensions of Sections 2–4. Take a regular patch of $F=c$ where all ranks in (8) attain their generic values. On this patch restriction to the tangent space quotients out the row space of $DF$, giving exactly (8). Every individual observation has positive tangential rank by the singleton test. Work on subpatches where all the needed nonzero minors are bounded away from zero. There are two extra issues, choosing the local graph uniformly and preserving these bounds on slicing.

For graphs write the polynomial equations as $P(u,w)=0$, with $w$ a list of $p$ coordinates. Choose a fixed invertible rational $p$-by-$p$ matrix $B$ and rational boxes centered near the desired point so that
$$
                 w\longmapsto w-BP(u,w)
$$
maps the closed $w$-box into itself with positive margin and has derivative norm at most $1/2$ there, for every $u$ in the base box. Use the maximum norm. These conditions are obtained by taking $B$ close to the inverse of the invertible partial Jacobian, using a sufficiently small cube in $w$, then a sufficiently smaller base box. Require bounds on $B$ and its inverse, degree, coefficients, domains, rank minors and reciprocal margins by fixed integers.

The fixed point defining the graph $w=g(u)$ is unique and Lipschitz in the polynomial coefficients, by the contraction inequality. Implicit differentiation gives the same conclusion for first derivatives and uniform bounds for the second derivatives. Thus surface density $\sqrt{\det(I+(Dg)^\top Dg)}$ and the slab and net estimates of Sections 2–3 apply unchanged. The parameter sets can be restricted to prescribed generic ranks, taking nets with representatives in those sets. This requires no openness of the rank conditions in the coefficients.

For slicing at a positive tangential rank observation $i$, restrict the polynomial system to the affine plane $z_i=s$ just as in Section 2. The new Jacobian still has rank $p$. Indeed $v_i$ is independent of the old Jacobian rows, and projection along $v_i$ leaves their rank unchanged. For every remaining sublist the new tangential rank is exactly
$$
                   r_F(J\cup\{i\})-1 .
$$
The generic ranks for the restricted equations cannot exceed these ranks after subtraction of $p$, since adjoining the constant row $v_i$ before restricting bounds them everywhere. Equality holds on the patch being sliced. The positive lower bounds for the combined ranks persist quantitatively. To see this, choose independent rows from the old Jacobian and observation rows including $v_i$, extending first the Jacobian rows and $v_i$ to a basis. Their wedge, divided by $\|v_i\|$, gives the volume of the corresponding projected rows. One can impose lower bounds on the largest maximal minor for **each** sublist, including the sublist consisting only of $i$. Equivalently, by compactness of bounded matrices with the specified ranks and maximal minors bounded below, the projected maximal minors have uniform positive lower bounds whenever their ranks are positive. The same reasoning gives a lower bound on the tangential gradient norm needed in coarea.

Thus at each point of the slice there are $p$ normal coordinates with uniformly invertible partial Jacobian. Bounded polynomial derivatives on bounded domains allow fixed radii in the contraction argument, uniformly over the slices. More explicitly, take the inverse partial Jacobian at the point, approximate it by a rational matrix so the derivative of the fixed-point map there has norm below $1/4$, and choose a small fixed radius keeping the derivative below $1/2$. Move the box center and vary the base coordinates so little that the displacement of the center is below a quarter of that radius.


Finite rational nets of matrices and centers suffice, and the boxes can be taken small enough for the minor bounds, giving finitely many chart classes. This argument also covers dimension-zero slices by a bounded number of one-point graphs. Any new label of tangential rank zero is removed at its full cost as in Section 3, even if its ambient projected vector is nonzero. Such a label adds no rank to any sublist on the patch. With these provisions the same induction, coarea estimate and comparison (7) prove the level bound.

Finally use local coordinates consisting of the $p$ outputs together with complementary base coordinates near the full-rank points, and Fubini as in Section 4. One level has positive initial surface incidence. Moving the level slightly preserves all required rank conditions on a sufficiently small graph since the matrices in (8) depend on position but not on the level value. The margin and nested compactness argument supplies a ball of levels. This proves the joint assertion. $\square$

## 7. Whole lists of edge lengths

Let $\mathcal G$ be any finite simple graph with at least one edge, maximum degree $\Delta\le d$, and vertex set $\{1,\ldots,m\}$. Form the edge-length map
$$
 (y_1,\ldots,y_m)\longmapsto
         (|y_a-y_b|)_{\{a,b\}\in\mathcal G}.
$$
Write $\lambda_i=\limsup_n L_{K_i^*}(n)/n$. Suppose that for every nonempty sublist $J$
$$
              r(J)-\sum_{i\in J}\lambda_i
                 > \tfrac12\max(0,r(J)+\Delta-d).
                 \tag{9}
$$
Then almost surely for all sufficiently small contractions the edge-length vectors from $Y(K)^m$ contain a nonempty open set in the **full space of edge coordinates**. In particular, for a complete graph on $m\le d+1$ vertices this concerns all the mutual lengths of a simplex simultaneously.

**Proof.** Apply Section 6 in dimension $md$ to the squared edge lengths. At a generic tuple all incident edge vectors at each vertex $a$ are independent since the degree $d_a$ is at most $d$. Their span intersects any prescribed $V_J$ in dimension $\max(0,d_a+r(J)-d)$. Indeed at one vertex the incident vectors can be prescribed freely by fixing that point and its neighbors. The ranks expressing these conditions are then maximal for some tuple, so generic tuples satisfy all the conditions simultaneously by the nonzero minor argument. In particular the Jacobian rows of the squared lengths are independent. In a vanishing combination their restrictions to the block at $a$ force all coefficients of incident edges to vanish.

Fix a sublist $J_a$ of observations in each block, possibly empty. Let $T$ be the space of coefficients on edges whose combined Jacobian row lies in $\bigoplus_a V_{J_a}$. At vertex $a$ the projection of $T$ to the incident edge coordinates has dimension at most $\max(0,d_a+r(J_a)-d)$, since the linear map from the incident coefficients to the resulting vector at that vertex is injective. Moreover
$$
             2\dim T\le \sum_{a=1}^m
                             \max(0,d_a+r(J_a)-d).
$$
Indeed choose $\dim T$ coordinate functionals on edges forming a basis of the dual of $T$. Each is counted at both endpoints, and those counted at each vertex are independent there.

The rank in (8) for this list equals $\sum_a r(J_a)-\dim T$. By (9) it strictly exceeds $\sum_a\sum_{i\in J_a}\lambda_i$ whenever at least one sublist is nonempty. These finitely many strict inequalities imply the required margin. Increase the rates slightly while preserving all strict inequalities, use them as linear upper bounds on the costs up to additive constants, then sum over all active levels in the cutoff vector. The resulting surplus is at least a positive multiple of the largest cutoff minus a constant, whereas the logarithmic denominator in (4) is sublinear. The initial incidence is the product of $m$ copies of (1). Hence Section 6 gives an open set of squared length vectors. Passing to square roots on positive coordinates proves the result. $\square$


**Sharpness for regular graphs in the product examples.** In the coordinate examples of Section 5, for nonzero contractions both the reference and actual upper rates in each coordinate are $1-s/d$. Condition (9) holds precisely when $s>\Delta/2$, since for $1\le r\le d$,
$$
                 \max(0,r+\Delta-d)\le r\Delta/d,
$$
with equality at $r=d$. If the graph is $\Delta$-regular the output space has dimension $m\Delta/2$. For $s<\Delta/2$ the product covers at the common sequence of depths from Section 5 have cardinality at most $2^{(ms+o(1))n_j}$ at scale $2^{-n_j}$. The edge-length map is Lipschitz, so the image has zero $m\Delta/2$-dimensional volume. This gives both sides of the threshold away from equality, within these examples. For all mutual lengths on $m$ points the threshold here is $(m-1)/2$.


## 8. Two outcomes at the critical dimension

Use the coordinate construction of Section 5. Let $s_0=1/m$ for the scalar theorem with $md>1$, or $s_0=\Delta/2$ for the full list of edge lengths of a $\Delta$-regular graph as in Section 7. Put $\rho=1-s_0/d$, which lies strictly between zero and one, and use
$$
      \left\lfloor(\log 2)(\rho\pm n_j^{-1/2})
                   2^{n_j}n_j^{1-p}\right\rfloor
$$
holes at each indicated depth $n_j$ and no others. Here $p>1$ is the stretched exponential parameter, $n_{j+1}=n_j^4$, and the initial depth is sufficiently large. For both signs $Y(K)$ has Hausdorff dimension $s_0$ for all sufficiently small nonzero contractions. Indeed the common one-coordinate costs obey
$$
      L_{t_i A_i}(n_j)=\rho n_j\pm\sqrt{n_j}
                       +O_{p,t_i}(n_j^{1/4}+\log n_j)
$$
and are constant between these levels, exactly as in [Linear configurations, Section 7](../ErdosRankCompatibility/RankConfigurations.md). Each coordinate set has dimension $1-\rho$ and the matching upper covering estimate at these common levels by [Exact dimensions](../ErdosConditionalObservations/TranslationDimensions.md). Taking products of the one-coordinate mass bounds and covers gives dimension $d(1-\rho)$.

For the minus sign every proposed scalar output under the hypotheses of Section 1, or the given graph output, contains an open set for sufficiently small contractions. Indeed in dimension $md$ with coordinate observations the generic tangential rank of any selection of $r$ coordinates is at least $\rho r$. In the scalar case it is $\min(r,md-1)$ by (6). For the graph use the estimate on $\dim T$ in Section 7 and $\max(0,r_a+\Delta-d)\le r_a\Delta/d$ in each block of rank $r_a$. Hence the surplus for arbitrary cutoff vectors is at least the sum of the one-coordinate margins $\rho n_i-L_{K_i^*}(n_i)$ over all $md$ coordinates. Each is bounded below and is at least $c\sqrt{n_i}$ for large $n_i$. The maximum depth therefore supplies the required margin because the logarithm of the covering count grows only logarithmically. Apply Section 6, taking square roots as before for the graph.

With the plus sign all these images have zero volume at sufficiently small fixed nonzero contractions. Indeed the upper covering bound from [Linear configurations, Section 7](../ErdosRankCompatibility/RankConfigurations.md) now gives, for each of the $md$ factors of $Y(K)^m$, a cover at depth $n_j$ by at most
$$
             2^{(1-\rho)n_j-\sqrt{n_j}+o(\sqrt{n_j})}
$$
intervals. The product image lies in dimension $md(1-\rho)$ in both cases. Covering by the Lipschitz images of the product boxes gives volume at most $C2^{-md\sqrt{n_j}+o(\sqrt{n_j})}$ in the limit, proving the assertion. Thus the lower-order change in costs distinguishes positive interior from nullity while the dimension stays fixed.
