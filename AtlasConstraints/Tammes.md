# An algebraic selection formula for spherical packings

For $N\ge2$ write $T_N$ for the largest minimum angular distance on the unit two-sphere, as in [Musin's survey](https://arxiv.org/abs/1604.02776). Put $m=3N-3$ and $D=3^{m-1}$.

**Result.** The formula below returns $\cos T_N$ and one maximizing configuration, using univariate real roots, rational operations and signs. Its stationary algebras have dimension $D$, indexed by planar graphs of maximum degree five with two distinguished ordered vertices, up to isomorphism. The coordinates and cosine of the selected configuration together generate a number field of degree at most $D$. The test uses at most $2^{O(N)}$ rational function matrices of order $D$ for signatures, with polynomially many tests in $D$ per graph per cut.

This is a finite algebraic determination for each input size. General computability already follows from quantifier elimination over real closed fields. The purpose here is to give explicit matrix sizes, use only exponentially many graph types and keep an actual joint witness through degeneration. The formula does not classify the optimal shapes or give practical evaluations for the outstanding sizes. For comparison see the [2026 branch-and-bound approach](https://doi.org/10.1016/j.dam.2026.05.015) and the [table of spherical codes](https://spherical-codes.org/).

## Formula

Fix $x_1=(0,0,1)$ and $x_2=(a,0,b)$, leaving the other points free in $\mathbb R^3$. This gauge is available by rotation, including for collinear first and second points. Write $y$ for the vector starting with a scalar $c$ and followed by all the free point coordinates, in that order. Put
$$
 h_{ij}=x_i\cdot x_j-c,\qquad
 B=\sum_{i=2}^N(\|x_i\|^2-1)^2,\qquad
 R=c^2+\sum_{j=2}^m(y_j^2-1)^2 .
$$
For each graph $G$ above, label its marked vertices 1 and 2 and label the rest arbitrarily. Form
$$
 F_G=B+\sum_{ij\in G}h_{ij}^2+t c+t^2 R,
 \qquad A_G=\mathbb Q(t)[y]/(\partial_1F_G,\ldots,\partial_m F_G).
$$
Write $M_g$ for multiplication by $g$ in this algebra. For each coordinate $j$, let
$$
 P_{Gj}(Z)=\operatorname{in}_0\det(ZI-M_{y_j}),
$$
where $\operatorname{in}_0$ takes the coefficient of the lowest occurring power of $t$ in the Laurent expansion of the whole polynomial. Equivalently clear denominators, remove the greatest common power of $t$ and set $t=0$, up to a nonzero scalar.

For coordinate $j$ list in increasing order the distinct real roots of all $P_{Gj}$ together. Insert a rational cut strictly between each successive pair. The resulting open intervals, extending to infinity at the ends, each carry one root. A single root gets the whole line.

Starting with the first coordinate, retain the **first interval** for which the joint test below succeeds for the prefix of intervals selected so far, including the proposed interval. If the corresponding roots are $\rho_1,\ldots,\rho_m$, the answer is
$$
 \boxed{T_N=\arccos\rho_1}.
$$
The remaining roots fill the free point coordinates. Importantly, a prefix always keeps *all* its preceding interval tests.

The joint test takes the disjunction over graphs. For one graph, on the real stationary points of $F_G$, test the simultaneous signs
$$
 h_{ij}>0 \ (ij\in G),\quad h_{ij}\le0 \ (ij\notin G),\quad
 F_G<2t,\quad y_j\text{ in its chosen interval for each prefix index }j .
 \tag{1}
$$
Pairs always have $i<j$. Evaluate for sufficiently small positive $t$ using the signature rule below. In particular there is no input precision parameter and no multivariate feasibility oracle.

## Why the stationary algebras are small

Eliminate $c$ by its gradient equation, giving
$$
 c=\frac{\sum_{ij\in G}x_i\cdot x_j-t/2}{|E(G)|+t^2}.
$$
Substitute in the remaining gradients, divide them by $4t^2$ and set $s=1/t$. The resulting polynomials in the $m-1$ free point coordinates have degree at most three with coefficients regular at $s=0$. There they become $y_j^3-y_j$ for $j\ge2$.

Call a monomial in these $m-1$ coordinates standard if every exponent is at most two. In each degree $d\le 2(m-1)+1$ choose for each nonstandard monomial $y^\alpha$ an index $i$ of exponent at least three. Multiply the corresponding divided gradient by $y^\alpha/y_i^3$. The matrix of degree-$d$ nonstandard coefficients of these rows is the identity at $s=0$, hence invertible over $\mathbb Q(s)$. Reduce in descending degree. At degree $2(m-1)+1$ every monomial is nonstandard, so all higher degrees reduce as well by taking multiples. The $D$ standard monomials span, and degrees through $2(m-1)+1$ suffice for point coordinate multiplication. Recover $M_c$ by the displayed substitution.

For independence, the grid $\{-1,0,1\}^{m-1}$ at $s=0$ consists of simple real zeros. The implicit function theorem continues them for all sufficiently small real $s$. The standard evaluation matrix at zero is a tensor product of invertible Vandermonde matrices, so remains invertible nearby. A rational function dependence in the gradient ideal would specialize to a dependence at these zeros away from finitely many exceptional parameters, impossible. The same basis works for every sufficiently small positive $t$. Indeed the reductions still span away from finitely many poles and determinant zeros. The multiplication matrices commute, satisfy the gradient equations and send the unit by standard monomials to the corresponding basis vectors. These rational identities specialize, giving independence by applying any putative relation to the unit.

## Computing the joint test

For any polynomial $g$ take the signature of the real symmetric trace form
$$
 H_g=\big(\operatorname{Tr} M_{g u v}\big)_{u,v\ {\rm standard}} .
$$
Compute by symmetric elimination over $\mathbb Q(t)$, signing each nonzero diagonal entry by its first Laurent coefficient. If only off-diagonal entries remain, a sum of two basis vectors supplies a nonzero pivot. The sign is thus the ordinary signature for all sufficiently small positive $t$.

At a fixed such $t$ the signature equals the sum of $\operatorname{sign}g$ over distinct real zeros. Indeed in each local factor the trace descends to the residue field multiplied by its positive local length, by filtering by powers of the maximal ideal. Real residues give the indicated sign and complex residues give zero signature since a nonzero complex trace pairing has opposite signs in its two real directions.

Here is the sign-determination step in detail. Start with the empty sign vector of count $\operatorname{sig}H_1$. Discard zero counts. Keep a square nonsingular evaluation matrix on the surviving sign vectors whose rows are monomials in signs, initially just 1. When a polynomial is appended, tentatively extend each column by each of $-1,0,1$ and multiply each row by the new sign to powers $0,1,2$, using zeroth power 1. The resulting matrix is a tensor product with a Vandermonde matrix. Its product with the unknown count vector is given by signatures for the corresponding products of polynomials. Solve, discard zero columns by count and select independent rows again. There are at most $D$ surviving columns at any stage. This gives (1) using at most $3D$ further signatures per sign condition per graph. This argument is a specialization of standard real algebraic sign determination.

For the graph count one can connect components by extra edges in a planar drawing and mark the extra edges for deletion. Cut a plane spanning tree open to a disk. A rooted ordered tree has at most $4^{N-1}$ possibilities. Distribute $O(N)$ remaining half-edges among its $2N-2$ corners in boundary order, then use a noncrossing matching in the disk. Each step has exponentially many possibilities at most by the binomial and Catalan bounds, including deletion marks and the two vertex marks. The edge count used here is the planar bound, with $N=2$ immediate. Thus one may even generate a list with repetitions. There are at most $D$ roots per graph per coordinate, proving the stated signature count. This counts matrices, without asserting the same bound for a particular implementation's bit costs.

## Why the selection is exact

Write $c_*=\cos T_N$, the minimum of the maximum pairwise inner product, attained by compactness. Consider on all of $\mathbb R^m$ the coercive continuously differentiable function
$$
 F=B+\sum_{i<j}\max(h_{ij},0)^2+t c+t^2R .
$$
At a minimizer its value is at most $tc_*+mt^2$ by substitution of an optimal packing. Hence $F<2t$ for small $t$. Throughout this sublevel set $c<2$, and for $c=-u<0$ one has
$$
 B+\sum_{i<j}\max(h_{ij},0)^2<t(2+u).
$$
For $u\ge4$, either $\|x_2\|\ge u/2$ and $B\ge(u^2/4-1)^2$, or $h_{12}\ge u/2$. Both contradict the bound for small $t$, uniformly in $u$. Consequently all coordinates are bounded there, and every accumulation point as $t$ decreases to zero has unit points satisfying $x_i\cdot x_j\le c$. At global minimizers $c\le c_*+mt$, so their limits are optimal.

For all sufficiently small $t$ the graph of strictly positive $h_{ij}$ at every global minimizer is planar of maximum degree at most five. Otherwise pass to a convergent subsequence with constant offending graph. Its edges become contacts of a limiting optimum. For $N\ge3$ the optimal distance $d$ is in $(0,\pi)$, and each contact edge is an exposed polytope edge since $x_i+x_j$ as a linear functional takes value $1+\cos d$ at its endpoints and at most $2\cos d$ elsewhere. This proves planarity also for a polygonal hull. Distinct contacting neighbors make an angle $\phi$ at the common center with
$$
 \cos\phi\le \frac{\cos d}{1+\cos d}<1/2
$$
by the spherical cosine rule, allowing at most five around the tangent circle. For $N=2$ the graph assertion is automatic. Relabeling unmarked vertices preserves $F$, and its gradient agrees with that of the corresponding $F_G$, even at ties.

Thus some graph supplies stationary points satisfying the first three constraints of (1) for arbitrarily small positive $t$, converging along a subsequence to an optimum. Conversely all points counted by those constraints have $F=F_G$, so all their limits are feasible. For a fixed graph each coordinate of any limit must be a root of $P_{Gj}$ by the characteristic polynomial identity after clearing denominators and passing to the limit. This proves in particular that the lists are nonempty. No limit lies on a cut.

The signature calculations stabilize near zero, so success for arbitrarily small $t$ is equivalent to eventual success. A successful prefix therefore has a limit witness by compactness, which lies strictly in its chosen intervals and supplies a successful next interval along the same sequence. The first interval chosen for $c$ must contain $c_*$ because global minimizers supply it and every smaller root is infeasible as a limit. After the last choice a single limit witness realizes all the selected roots. This also explains why choosing coordinates from independent projections could fail.

Finally fix the graph of a subsequence witnessing the final tuple. For **every** rational linear form $\ell$ the same initial characteristic polynomial argument applied to $M_\ell$ bounds the degree of its limiting value by $D$. Choose a rational linear combination generating the joint number field by the primitive element theorem. This proves the joint degree bound. $\square$

## Smaller cosine matrices

For $N\ge4$ one can use only the subspace odd under each of the two separate reflections of the first and second Cartesian axes for the cosine characteristic polynomial. In particular
$$
 [\mathbb Q(\cos T_N):\mathbb Q]\le
 3^{N-1}\frac{3^{N-1}-1}{2}\frac{3^{N-2}-1}{2}.
$$
Here is why this cannot lose the optimum. Its points span three dimensions. Otherwise the distance is at most $2\pi/N$ by circular order. Start instead with the regular $N$-gon on the equator and give vertex $i$ height $\epsilon z_i$, scaling the horizontal part to keep unit norm. Put $z_i=(-1)^i$ for even $N$, and for odd $N$ use alternating signs on the first $N-1$ vertices and zero on the last. For consecutive vertices the change in inner product to second order is
$$
 \epsilon^2\left(z_i z_{i+1}-\tfrac12\cos(2\pi/N)(z_i^2+z_{i+1}^2)\right).
$$
This is strictly negative on every edge, and all other pairs have slack. Thus a planar great-circle packing is suboptimal.

The two reflections preserve $F_G$ and $c$, so multiplication by $c$ preserves the odd-odd subspace. For a sequence tending to an optimum there is eventually some nonzero entry in each horizontal coordinate column. Their product gives an odd-odd monomial with nonzero evaluation, making that evaluation a nonzero left eigenvector on the subspace. Hence the restricted initial characteristic polynomial still contains the optimal cosine as a root. Counting standard monomials gives the displayed dimension since there are $N-1,N-2,N-1$ free point coordinates in the three columns, and among exponent strings in $\{0,1,2\}^k$ exactly $(3^k-1)/2$ have odd sum. If using this smaller list for the first coordinate, impose the additional tests that both horizontal columns have strictly positive squared norm and that $c$ lies in a bounded neighborhood of the proposed root separated from the other roots. In fact these column tests alone ensure every limit of a tested sequence satisfies the restricted initial polynomial by the same eigenvector argument.

## A check at two points

For $N=2$ use the single edge, $a=0$, and
$$
 c=(b-t/2)/(1+t^2),\qquad 4(1+t^2)b(b^2-1)+2(b-c)=0 .
$$
These are the stationary conditions with the $a$ derivative already zero. The second equation after substitution has derivative eight in $b$ at $(-1,0)$ in $(b,t)$, giving a branch
$$
 b=-1-t/8+O(t^2),\qquad c=-1-5t/8+O(t^2).
$$
Thus $h_{12}>0$ and $F_G=-t+O(t^2)<2t$. The root $-1$ passes the first interval test and no smaller limit is feasible because the points have unit norm. The remaining limiting coordinates must give the antipode. This illustrates why imposing $c\ge-1$ on the perturbed stationary points could remove a correct branch.
