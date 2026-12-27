# A single variable coefficient suffices for three-row closedness

**Theorem.** Fix the rational closed linear rank cones $R_n$. For some fixed $n$ there is an integer three-row matrix $M$ and a single position in its last row such that adding $e\in\mathbb N$ to that entry gives a matrix $M_e$ for which
$$
 \{e:M_e(R_n)\ \text{is closed}\}
$$
is $\Pi^1_1$-complete under computable many-one reductions.

[Chen, Theorem 6](https://arxiv.org/abs/2612.24922) proves three-row completeness with two fixed rows and a quadratic polynomial row. We use the same well-founded trees and exact conic image theorem. The one-entry restriction uses the linear comparison penalty of [the planar proof, Section 2](Planar.md).

Take a uniformly computable sequence of prefix-closed trees $T_j$ on the natural numbers, including the empty node, for which well-foundedness is $\Pi^1_1$-complete as in Chen's proof. For a node $(a_1,\ldots,a_l)$ use the ternary fraction with digit string $0^{a_1}2\cdots0^{a_l}2$ followed by zeros. Let $A_j$ be the set of these numbers for nodes of $T_j$, rescaled by $1/2$, together with the isolated point $1$. Thus $0,1\in A_j\subset[0,1]$. The set $A_j$ is closed exactly for well-founded trees. Indeed the ternary coding by digits zero and two is a homeomorphism onto its image. A limit with finitely many twos comes from a node by prefix closure, and a limit with infinitely many twos gives an infinite branch. Each branch in turn yields a missing limit.

Use rational tags
$$
 y_j=2-\frac1{j+1},\quad d_j=y_{j+1}-y_j,\quad
 z_j=\sum_{l<j}(l+1/2)d_l,\quad \kappa_j=d_j/8 .
$$
As in the planar argument, $\ell_j(e)=e y_j-z_j$ satisfies $\ell_e(e)\ge e$ and $\ell_e(e)-\ell_j(e)\ge d_j/2$ for $j\ne e$, by taking consecutive differences.

By [Chen, Theorem 4](https://arxiv.org/abs/2612.24922) take fixed integer forms $(s,y,z,v,t)$ with joint image exactly the finite conic hull of
$$
 (1,y_j,z_j,r,\kappa_j(1-r^2))\quad (j\ge0,\ r\in A_j),
 \qquad (0,0,0,0,-1).
$$
Introduce one new label $Y$ and the linear penalty $\Delta\ge |y-H(Y)|$ from the planar proof. Define the rows
$$
 (s+\Delta,\ v,\ t-z+eH(Y)).
$$
Only one integer entry varies. The actual image contains all ideal outputs $(s,v,t-z+ey)$, by extending with a separate label of rank $y$ and choosing the auxiliary labels for equality. Conversely each output differs from its ideal one by $(\Delta,0,e(H(Y)-y))$. At first coordinate zero we have precisely the nonpositive vertical ray, and $0\le v\le s+\Delta$ everywhere.

We claim that the section at first coordinate one, in its last two coordinates, equals
$$
 \operatorname{conv}\{(r,F_e(r)):r\in A_e\}
       +\{(0,-b):b\ge0\},\qquad
 F_e(r)=\ell_e(e)+\kappa_e(1-r^2).
$$
These points are all present by the ideal lifts of the selected generators and the downward ray. All ideal generators with $j\ne e$ have height at most $\ell_j(e)+\kappa_j<\ell_e(e)$, hence lie below the chord joining the selected endpoints $0,1$ at their respective horizontal positions. The error vector at $\Delta>0$ normalizes to horizontal position zero and height at most $e\le F_e(0)$. At $\Delta=0$ the error vanishes. The cone on the claimed section together with the downward ray therefore contains all the outputs. This proves the claim.

When $A_e$ is compact, the section is closed as the sum of a compact set and a closed ray. Its height is bounded above and its horizontal coordinate bounded, so any convergent sequence in the cone whose first coordinate tends to zero limits into the included downward ray. Thus the image is closed. When a limit $r$ is missing from $A_e$, strict concavity prevents the point $(r,F_e(r))$ from being a convex combination of available graph points followed by a downward move. This missing point is a limit, so the image fails to be closed.

The reduction proves hardness. Membership follows either from the same equivalence with well-foundedness or from the general upper bound of Chen.
