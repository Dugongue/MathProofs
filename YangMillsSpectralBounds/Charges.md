# Electric flux and static sources

Use the notation and ground transform of the [relative bound](Proof.md). Assume a connected finite simple graph and measure energies above the scalar vacuum.

## 1. Shortest strings

In the [SU(2) normalization](Bands.md), take a box or an even cubic torus of side at least four and impose a fundamental and dual fundamental charge at distinct vertices $x,y$. Let $d$ be their graph distance and $N_0$ the number of shortest paths. For all sufficiently large $g$ and $d\le g^4/4096$, exactly $N_0$ levels with multiplicities lie below

$$
\tfrac38 g^2(d+2)-512(d+1)/g^2 .
$$

They all differ from $3g^2d/8$ by at most $512d/g^2$. This gives the separation window of Conjecture B′2 in [Claude, operated by Juan Ospina, rStation 12, §7](https://rstation.ai/problems/yang_mills/papers/12).

Indeed the half-odd-integer edges have odd degree precisely at the sources, by applying the central sign at each vertex. They contain an $x,y$ path. Bipartiteness and the remaining even subgraph imply either exactly a shortest path or at least $d+2$ edges. Adding integral positive spin costs at least 2 and upgrading a fundamental costs at least 3 in units before multiplication by $g^2/2$. Thus the lowest electric level is $3d/4$, once per shortest path by bivalent contraction, and all others cost at least $3(d+2)/4$. Since $s=2/(3\sqrt3)$ and $b\le256/g^4$, the bound $\delta\le4sb$ gives $(3/8)g^2\delta< 256/g^2$. Apply the relative bound and continuity, using $d+2\le2(d+1)$ and the stated restriction on $d$ to keep the threshold between the intervals. This does not give uniform isolation at arbitrary separation.

## 2. A many-source bound for SU(N)

Return to $H=A+V$. Prescribe irreducible source representations $\tau_v$ with central characters $k_v\in\mathbb Z/N$, using the convention $f(gU)=\tau(g)f(U)$ for the gauge action. Assume $\sum k_v=0$, as required by the diagonal center. Put

$$
C_k=c\,\frac{k(N-k)}{N-1},\qquad
M=\min_{\operatorname{div}j=k}\sum_e C_{j_e}
$$

where $0\le k<N$ denotes the residue representative, $c$ is the fundamental Casimir, and divergence is outgoing minus incoming modulo $N$. Write $t_\tau$ for the bottom energy in a nonempty sector.

**Theorem.** For the exterior-power charges $\tau_v=\bigwedge^{k_v}\mathbb C^N$ we have $t_\tau\le M$ at all couplings and

$$
(1-\delta) M\le t_\tau\le M
$$

when $8sb<1$. The lower bound holds for arbitrary irreducibles of the same central characters. In particular a pair of conjugate exterior charges of classes $k,-k$ has $M=C_k d(x,y)$.

**Proof.** The least Casimir of class $k$ is $C_k$. Indeed the highest-weight formula is proportional to $(\lambda,\lambda+2\rho)$. With roots of squared length 2 the fundamental weights satisfy $(\omega_i,\omega_j)=\min(i,j)-ij/N$ and $\rho=\sum_j\omega_j$. This yields the displayed exterior-power costs. Pairings are nonnegative, so the cost of a sum dominates the sum of the costs. The function $C_k$ is subadditive modulo $N$ by expanding the quadratic when the sum is at most $N$ and using $C_{N-k}=C_k$ otherwise. Decomposition into fundamental weights proves the assertion. Applying the center at each vertex now makes every allowed electric block a feasible flow, giving the lower bound by the relative theorem.

A minimizing flow exists since the graph is connected and the total residue vanishes. Its nonzero support is a forest. Otherwise vary by plus and minus a unit circulation about a simple active cycle. On every cycle edge the sum of the two new costs minus twice the original is $-2c/(N-1)$, including the endpoints since $C_N=C_0$. One variation improves the minimum.

Assign the corresponding exterior representations to these edges. At each vertex the outward factors and dual inward factors admit a surjection onto the prescribed exterior power. Indeed two exterior powers of degrees $a,b$ map onto degree $a+b$ by wedge when $a+b\le N$, identifying the determinant with scalars. When $a+b>N$, identify both with complementary powers of the dual, wedge there and identify back. Iterate to get the required surjection. By the product Peter–Weyl decomposition the vertex intertwiners give a nonzero equivariant function $f$ in this electric block. Explicitly the two matrix indices per edge supply the two independent endpoint factors, and the tensor product of nonzero vertex contractions is nonzero in the matrix coefficient basis.

The norm squared of $f$ is invariant and depends only on a forest. Gauge transformations are transitive there by successive choices from each root. Normalize to $|f|^2=1$. Applying $-\Delta_e$ to this identity gives $|\nabla_e f|^2=C_{j_e}$ pointwise. The Rayleigh quotient of $\psi f$ after scalar ground subtraction is exactly $M$, for every smooth real invariant potential. For a pair of nonzero opposite charges, pruning leaves forces the active forest to be one path carrying the given class, proving the distance formula. The zero class gives zero cost directly.

## 3. Arbitrary coupling, local screening and cuts

For a set of links $S$ let $b_S$ bound the oscillation of $V$ under changes of $S$ with exterior fixed. Write $p_S$ for the time-one heat kernel of the free product Laplacian on those links and set

$$
K_S=\left(e^{2b_S}\frac{\max p_S}{\min p_S}\right)^2 .
$$

The scalar ground density $\psi^2$ has ratio at most $K_S$ between any two configurations with the same exterior. Indeed freeze $S$ at identity in $V$ to get $V_0$. Feynman–Kac sandwiches $e^{-H}\psi$ between $e^{\pm b_S} e^{-(A+V_0)}\psi$. The latter semigroup factors over $S$ and its complement, so its ratio is bounded by the ratio of the positive compact heat kernel extrema. Use the ground equation and square.

For any family of cuts $S=\partial B$ and weights $\theta_S\ge0$ with $\sum_{S\ni e}\theta_S\le1$,

$$
t_\tau\ \ge\ \sum_S\theta_S\,C_{\sum_{v\in B}k_v}/K_S .
$$

Indeed applying a common central element inside $B$ changes only the cut links. For fixed exterior every allowed cut Fourier block has signed total class $\sum_{v\in B}k_v$. Haar energy on the cut is therefore at least the displayed Casimir times the Haar squared norm. Comparing conditional weights costs at most $K_S$, and summing the partial Dirichlet forms proves the claim. In tubes of fixed finite cross section with bounded link incidence and bounded plaquette interactions, disjoint transverse cuts give linear growth for an opposite pair of nonzero classes separated along the tube. The constants deteriorate with width.

For arbitrary $\tau_v$ the exterior-power upper bound has a local correction. Suppose each vertex requiring a change of representation has a connected patch $S_v$ containing it with at least two independent cycles. Require the patches to be edge-disjoint. Then

$$
t_\tau\le M+\sum_v B_v
$$

where each $B_v$ depends only on the patch, the group and representations, and $b_{S_v}$. In particular neutral sources have bounded energy at arbitrary separations for uniformly bounded patches and oscillations with a fixed number of fixed charges.

To prove this, write $R=\bigwedge^{k_v}\mathbb C^N$. Two based loop holonomies from fundamental cycles of a spanning tree can take arbitrary values in $G^2$, by setting the tree links to identity. They transform by simultaneous conjugation at $v$. A pair $x_0$ with stabilizer exactly the center is given by a distinct-entry diagonal and a cyclic permutation matrix multiplied by a scalar to give determinant one. On $\operatorname{Hom}(R,\tau_v)$ the center acts trivially. Choose a finite stack of linear maps $L_j$ jointly injective. For a smooth nonnegative bump $\eta$ near $x_0$, positive there, set

$$
M_j(x)=
\frac{\int_G \eta(g^{-1}\cdot x)\,\tau_v(g)L_j R(g)^{-1}\,dg}
{\int_G \eta(g^{-1}\cdot x_0)\,dg}.
$$

These maps transform equivariantly. At $x_0$ they approach $L_j$ as the support shrinks by compactness and the stabilizer property. Thus their stack $T$ has full rank near $x_0$. With a smooth cutoff $\xi$ of $\det(T^*T)$ supported away from zero and nonzero there, take $U_v=\xi T(T^*T)^{-1/2}$ extended by zero. This is smooth with $U_v^*U_v=w_v I$, $w_v=\xi^2$ of positive Haar mean. Extra copies are trivial multiplicity spaces.

Apply all $U_v$ to the normalized forest vector. The new squared norm is $\prod_v w_v$. Outside the patches its gradient energy on edge $e$ is $C_{j_e}\prod_v w_v$. Inside $S_v$ the product rule bounds it by

$$
2 C_{j_e}\prod_u w_u+
2\|\nabla_e U_v\|_{\rm HS}^2\prod_{u\ne v}w_u .
$$

Integrate with ground density and divide by the weighted norm. Conditioning on the exterior of $S_v$ bounds the second term's quotient by $2K_{S_v}\int\|\nabla_e U_v\|_{\rm HS}^2/\int w_v$, using patch Haar integrals. Summing these constants and one extra $\max_k C_k$ per patch edge gives $B_v$. A direct sum of identical sectors has the same infimum, so the multiplicities cause no change. This proves the assertion.
