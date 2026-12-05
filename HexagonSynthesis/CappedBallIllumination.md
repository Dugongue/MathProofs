# Fractional and ordinary illumination of capped products of balls

Fix integers \(n,d\ge1\) and a real \(0<t\le n\). In \((\mathbb R^d)^n\) let
\[
K_{n,d,t}=\{(x_1,\ldots,x_n): |x_i|\le1,\ \sum_{i=1}^n |x_i|\le t\}.
\]
A direction \(v\) illuminates a boundary point \(x\) if \(x+\varepsilon v\) is interior for some \(\varepsilon>0\). Write \(I\) for the least size of an illuminating family and \(I^*\) for the infimum of the mass of a finite nonnegative directional measure that gives mass at least one to the directions illuminating each boundary point. The case \(d=1\) gives the real capped cube. The case \(d=2\) gives the complex capped polydisc.

**Theorems.** For every \(d\ge1\) the following exact fractional values hold.
\[
\begin{array}{c|c}
\text{cap} & I^*(K_{n,d,t})\\ \hline
0<t\le1 & 2n\\
t=k,\quad 1\le k\le n/2 & n2^k/k\\
k<t<k+1,\quad 0\le k,\quad 2k+1\le n
 & n2^{k+1}/(2k+1)\\
t=n & 2^n
\end{array}
\]
The infimum is attained for \(0<t\le1\) and \(t=n\). For \(d\ge2\) it is unattained for every displayed integer cap with \(k\ge2\), and every displayed noninteger cap with \(k\ge1\). If \(n=2\) and \(1<t<2\), then \(I^*=8/3\) for all \(d\), and it is attained.

For fixed \(n,t\) and increasing block dimension the limiting values include every integer cap and every noninteger cap with at least one zero block at an extreme point.
\[
\lim_{d\to\infty}I^*(K_{n,d,k})=\frac{n2^k}{k}\quad (1\le k\le n),\qquad
\lim_{d\to\infty}I^*(K_{n,d,t})=\frac{n2^{k+1}}{2k+1}
\quad(0\le k<t<k+1<n).
\]
For fixed positive integers \(d,k\), uniformly over \(k\le t<k+1\) as \(n\to\infty\), ordinary illumination is \(\Theta_{d,k}(n)\) for \(k\le3\). It lies between \(\Omega_k(n\log\log n)\) and \(O_{d,k}(n\log n)\) for \(k\ge4\). For \(0<t\le1\), its exact value is \((d+1)n\).

## Extreme points and the probability of illumination

If the vector of block norms of \(x\) is not a vertex of \([0,1]^n\cap\{\sum_i r_i\le t\}\), decompose that vector nontrivially and use fixed unit vectors in each block to lift the decomposition. A vertex of the norm polytope at a tight cap has \(k\) entries equal to one and, when \(k<t<k+1\), one entry equal to \(t-k\), with all others zero. Indeed two entries in \((0,1)\) allow opposite perturbations, and a single entry in \((0,1)\) forces a tight cap. A vertex with slack cap has only ones and zeros. Any zero block can be perturbed in both directions when the cap is slack. Conversely, in a decomposition of a point of the displayed types, strict convexity of the ball fixes the saturated blocks of both summands. The remaining budget, when present, forces the partial block to be fixed by the same argument at its smaller radius, and all other blocks to vanish. These are exactly the extreme points.

Let \(S\) be the saturated set, and let \(J=S\) for an integer cap or \(J=S\cup\{j\}\) for partial block \(j\). Let \(u_i\) be the unit vector of the \(i\)-th nonzero block. For direction \(v\), put \(w_i=|v_i|\) and \(c_i=-u_i\cdot v_i/w_i\) when \(w_i>0\). When \(w_i=0\) let \(c_i\) be the negative inner product with an arbitrary fixed unit vector. The necessary and sufficient conditions are
\[
w_i c_i>0\quad(i\in S),\qquad
\sum_{i\in J}w_i c_i>\sum_{i\notin J}w_i.
\tag{1}
\]
The conditions are the strict negative directional derivatives for the active block norm constraints and the sum constraint. They imply illumination by a small step. They are necessary because for a convex function active at \(x\), the directional derivative at zero is bounded above by the strictly negative secant slope to an interior point on the ray. At \(t=n\) the sum constraint follows from the individual ones, so the saturated inequalities suffice.

The orthogonal symmetries in the \(n\) blocks and permutations of blocks act transitively on the extreme points. Equip that orbit with its invariant probability measure, by choosing \(J\), partial block if present, and the \(u_i\)'s uniformly. For a fixed direction \(v\), let \(P(v)\) be the probability that it illuminates a point from the orbit. Then
\[
I^*=(\sup_{v\ne0}P(v))^{-1}.
\tag{2}
\]
Integrating the required unit masses over the extreme-point orbit gives the lower bound. For any \(v\) with \(P(v)>0\), the rotation- and permutation-average of \(v\), with mass \(1/P(v)\), gives exactly one unit of mass at every extreme point. Every boundary point \(x\) is a finite convex combination of extreme points. A direction illuminating one chosen extreme point with positive coefficient illuminates \(x\), by taking the corresponding convex combination after a sufficiently small interior step. The averaged directional measure therefore covers every boundary point. This proves (2) and shows that strict failure of every \(P(v)\) to reach its supremum entails nonattainment in the fractional problem.

## Exact sparse caps

Let \(W=\sum_i w_i>0\) and let \(a_r(w)\) be the fraction of \(r\)-subsets \(T\) with \(w(T)>W/2\). These are intersecting families, so \(a_r\le r/n\) for \(r\le n/2\) by [Erdős–Ko–Rado](https://www.renyi.hu/~p_erdos/1961-07.pdf). At \(n=2k+1\), complementation gives \(a_k+a_{k+1}\le1\). This uses strict inequalities and so is valid through weight ties. Put \(a_0=0\).

For fixed \(J\), each \(c_i\) has symmetric independent sign, and \(|c_i|\le1\). Write \(J_+=\{i\in J:c_i>0\}\). Equation (1) implies \(w(J_+)>W/2\). All signs on \(S\) must be positive. Thus averaging the necessary condition over the signs and the support gives
\[
P(v)\le
\begin{cases}
2^{-k}a_k(w) & t=k,\\
2^{-k-1}(a_k(w)+a_{k+1}(w))&k<t<k+1 .
\end{cases}
\tag{3}
\]
Taking the block magnitudes to be \(1\) in a distinguished block and \(\delta>0\) elsewhere and letting \(\delta\downarrow0\) attains the respective upper bounds in the limit. At an integer cap the distinguished block must be saturated and then (1) holds in the limit for almost every choice of the positive signs on \(S\). At a noninteger cap the distinguished block can be saturated or partial, with probabilities \(k/n\) and \(1/n\). In the second case its sign must be positive as well. If the distinguished block lies outside \(J\), illumination fails for sufficiently small \(\delta\). The limit is \(2^{-k}k/n\) or \(2^{-k}(k+1/2)/n\), respectively. At \(t\le1\), a direction supported in one block attains \(1/(2n)\). At \(t=n\), any direction with all blocks nonzero has probability \(2^{-n}\).

For the displayed nontrivial sparse ranges and \(d\ge2\), suppose some support assignment that contributes positive probability to \(P(v)\) has \(w([n]\setminus J)>0\). On that same assignment there is at least one sign pattern counted in (3). Conditional on that sign pattern, there is positive probability that all \(|c_i|\) are as small as needed, and then (1) fails. Indeed each \(u_i\) is uniform on the sphere and any open band about the equator has positive measure. Thus (3) is strict. If no contributing support has outside weight, every contributing \(J\) contains the support of \(w\) and every saturated block has positive weight. At an integer cap \(k\) this forces \(S=\operatorname{supp}w\), so \(P(v)\le2^{-k}/\binom nk<2^{-k}k/n\) whenever \(2\le k\le n/2\). At a noninteger cap, the support of \(w\) has size \(k\) or \(k+1\), unless \(P(v)=0\). In the first case \(S=\operatorname{supp}w\), giving \(P(v)\le2^{-k}/\binom nk\). In the second, \(J=\operatorname{supp}w\), giving \(P(v)\le2^{-k}/\binom n{k+1}\). Since \(n\ge2k+1\) and \(k\ge1\), both binomial coefficients are at least \(n\), and both bounds are strictly smaller than \(2^{-k}(k+1/2)/n\). This proves nonattainment.

At the special cap \(n=2\) and \(1<t<2\), choose both weights positive. On the sign pattern where both are positive the point is illuminated. In the pattern with only the saturated sign positive, average over the two choices of the partial block. The events that one of the two magnitudes \(w_i|c_i|\) exceeds the other are disjoint, and their probabilities sum to at most one. The second pattern therefore contributes at most \(1/8\), while the first has probability \(1/4\). Choose weights giving no ties almost surely, which is possible also for \(d=1\) by using unequal weights. Then \(P=3/8\). If exactly one weight is zero, \(P\le1/4\) because the saturated block must have nonzero weight. This yields the stated exact value and attainment.

## The limit as the block dimension grows

For each \(d\), choose a direction with \(P(v)\) within \(1/d\) of the supremum, and normalize the weight vector \(w^{(d)}\) to sum to one. Along a subsequence realizing the upper limit, pass to \(w^{(d)}\to w\) and put \(m=|\operatorname{supp}w|\ge1\). The inner products \(c_i\) tend to zero in probability since their second moment is \(1/d\). For any fixed \(J\) missing a positive block of \(w\), the right side of (1) tends to a positive constant and the left side tends to zero in probability. These supports contribute zero in the limit.

At an integer cap, a uniformly drawn \(k\)-set contains the full support with probability at most \(k/n\), and when it does, the saturated signs contribute at most \(2^{-k}\). This bounds the limsup by \(2^{-k}k/n\), which is attained in the limit by the single-heavy-block construction. At \(t=n\) it is also the value already obtained.

At a noninteger cap \(k<t<k+1<n\) with \(m\ge2\), the probability that a uniformly drawn \((k+1)\)-set contains the full support is at most \(k(k+1)/(n(n-1))\). For \(k=0\) this is zero. Because \(k+1\le n-1\), the quantity is strictly below \((k+1/2)/n\). Again conditional probability of illumination is at most \(2^{-k}\).

For \(m=1\), write \(i_0\) for the limiting positive block. If \(i_0\in S\) the conditional contribution is at most \(2^{-k}\). If \(i_0=j\) is partial, the contribution with \(c_{i_0}>0\) is at most \(2^{-k-1}\). The probability of the remaining event in (1), with \(c_{i_0}\le0\), tends to zero. Indeed multiply (1) by \(\sqrt d\) and discard its nonnegative right side. The sum over the other blocks tends to zero in probability by the \(L^2\) bound \(\|\sqrt d\, c_i\|_2=1\) and their vanishing weights. The variable \(\sqrt d\,c_{i_0}\) converges in law to a standard normal, by expressing a uniform sphere point as a Gaussian vector divided by its norm and applying the law of large numbers. Thus the probability that the scaled distinguished contribution is nonpositive and still beaten by the vanishing sum tends to zero, by splitting at any fixed negative threshold and then letting that threshold increase to zero. We obtain the bound \(2^{-k}(k+1/2)/n\). The single-heavy-block construction supplies the reverse bound on the optimal probability in every dimension, proving the limit.

## Ordinary illumination

For \(0<t\le1\), every extreme point has precisely one nonzero block \(i\). A direction able to illuminate any point of that type must have \(w_i>\sum_{\ell\ne i}w_\ell\), so it can serve at most one block index. Its illuminated unit vectors in that block lie in an open hemisphere. No set of \(d\) such hemispheres covers \(S^{d-1}\). If their normals fail to span, a vector orthogonal to all of them is uncovered. If they form a basis, solve the linear system of inner products all equal to one to get a point in the complement after normalization. The \(d+1\) vertex vectors of a centered regular simplex do give a hemispherical cover, as for any unit vector at least one of the \(d+1\) dot products must be negative. Use this many directions supported on each separate block to attain \((d+1)n\).

For larger \(k\), fix the \(d+1\) simplex unit vectors, and let \(\eta>0\) be such that for every unit \(u\) some simplex vector \(v\) has \(-u\cdot v\ge\eta\). Such an \(\eta\) exists by compactness and the strict hemispherical cover. For each center \(i\), take directions of weight \(M>(n-1)/\eta\) at \(i\) and weight one elsewhere, each block direction a simplex vector. At any target extreme point, any direction that chooses the appropriate simplex vector at every saturated block and a center in the saturated set satisfies (1). For \(k\le3\), take the median saturated block as center, leaving at most one saturated block strictly below or above it in the index order. At each center it suffices to vary three simplex vectors independently, one for the center, one for all earlier indices, and one for all later indices. The result is at most \((d+1)^3n\) directions. For each fixed larger \(k\), take \(C_{d,k}\log n\) rows of independent uniform simplex choices per center. For each prescribed assignment of \(k\) simplex choices at \(k\) indices containing that center, the chance of a given row matching it is \((d+1)^{-k}\). The union bound over all centers, \(k\)-sets, and assignments proves existence when \(C_{d,k}\) is large enough. The exact sparse fractional numbers give the linear lower bound for all fixed \(k\).

For the superlinear lower bound take the same unit vector \(e\) in every block, and test extreme points whose nonzero block vectors lie on \(\mathbb R e\). Assign each of the \(L\) directions to its \(k+1\) heaviest block indices, breaking ties arbitrarily. Any set of at most \(k+1\) indices with weight strictly greater than half the total meets these indices. Otherwise the \(k+1\) heaviest blocks have at least as much weight as the set, a contradiction. Equation (1) shows that any direction illuminating a test extreme point is assigned to at least one of its occupied blocks.

At least \(n/2\) indices have lists of at most \(R=\lfloor 2(k+1)L/n\rfloor\) assigned directions. Fix orders and pad the lists. For an edge \(i<j\) on these indices, record the \(R\) signs at block \(j\) of the list assigned to \(i\), followed by the \(R\) signs at block \(i\) of the list assigned to \(j\). These are signs of the inner products with \(e\), with zero used for padding. There are at most \(Q=3^{2R}\) edge colors. A monochromatic clique on \(k+1\) indices gives a test extreme point using alternating signs on its first \(k\) indices, saturated, with the last index partial for a noninteger cap. A direction assigned to any saturated index has a constant sign at all earlier clique indices and another constant sign at all later ones. With \(k\ge4\), one side has at least two consecutive saturated coordinates with opposite signs. Thus no such direction can have the required saturation signs. Directions assigned to the last, partial index also have constant sign on all saturated indices and fail. This contradicts the assignment property.

For \(Q\ge2\), at least \(2Q^{Qk+1}\) vertices guarantee such a clique. Greedily select a vertex, keeping a largest same-color neighbor set at each step. After \(Qk+1\) selections, at least \(k+1\) outgoing colors coincide, giving a monochromatic clique among their vertices. If \(Q=1\) a clique exists once \(k+1\) vertices remain. Consequently \(\log\log n=O_k(R+1)\) and \(L=\Omega_k(n\log\log n)\), as claimed.

## Comparison and verification

The case \(d=2\) lies in the complex unconditional submodular class of [Illumination of several families of complex convex bodies](https://hexagonmath.org/2611.00007v1), by taking the cardinality rank function \(A\mapsto \min(|A|,t)\). That bound gives \(2^n\) in the fractional problem. The cap-dependent formulas are often strictly smaller, and show that a finite positive measure of minimum mass need not exist. The same Hexagon paper already gives the complex formulas at \(t\le1\) by the direct-sum construction. The real capped-cube argument is included in the block proof. For the complex polydisc at \(t=n\), the fractional value agrees with [Rotem, Schejter and Slomka](https://doi.org/10.1007/s00493-025-00195-7). These are written mathematical proofs.

