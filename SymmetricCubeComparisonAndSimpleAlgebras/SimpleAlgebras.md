# Unrestricted tensor comparison inside absolutely simple commutative algebras

**Theorem.** Over every field, ordinary ordered three-tensor equivalence reduces in linear side length to isomorphism of absolutely simple, commutative, unital nonassociative algebras with a unique invariant symmetric bilinear form up to scale. The associated symmetric trilinear forms have scalar pair adjoints, an intrinsically distinguished projective unit and an invertible contraction there. Every algebra isomorphism preserves the specified form and has determinant one. The comparison equivalences hold over every extension.

The rank-locus characterization of the unit is intrinsic and supplies no polynomial-time extraction claim from arbitrary trilinear coordinates. This strengthens *Unrestricted comparison inside symmetric cubes with scalar pair adjoints*. Even an intrinsically distinguished invertible slice and simplicity of its induced algebra leave the full ordinary comparison problem.

## Construction

As in that reduction, check dimensions and compress supports, handling zero and mismatches directly. Let $T$ be a concise trilinear form on $A_1,A_2,A_3$ of positive dimensions $a_i$ with sum $d$. Set $s=d+10$, $M_i=2(4+i)s$. Take two copies $H_{i0},H_{i1}$ of
$$
H_i=A_i\oplus A_i^*\oplus W_i,\qquad \dim H_i=M_i,
$$
with perfect symmetric hyperbolic pairing between $A_i,A_i^*$ and a split hyperbolic pairing on the even-dimensional padding $W_i$. Order the six slots by $(i,0),(i,1)$ with $i$ increasing and call the first of each pair active. Let $H$ be their sum and $E=\langle e_1,\ldots,e_7\rangle$. Let $B_j$ for $j\le6$ be the slot pairing extended by zero. Let $B_7$ pair each slot with its copy by the same pairing, zero otherwise.

On $E\oplus H$ define a symmetric trilinear array $C$ by all six placements of $T$ on the active $A_i$ projections, $C(e_j,h,h')=B_j(h,h')$ and $C(E,E,H)=0$. On $E$ use
$$
C_{ii,i+1}=1,\quad C_{i,i+1,i+1}=-1\quad(1\le i<6),\qquad C_{177}=C_{777}=1 .
$$
Choose the first six diagonal entries so $\sum_{j=1}^6 C_{iij}=1$ for $i\le6$, and set all remaining unspecified entries to zero. With $e=\sum_{j=1}^6 e_j$, the pairing $B=C(e,-,-)$ is identity on $E$ and the direct sum of the six slot pairings. Define
$$
B(xy,z)=C(x,y,z).
$$
Perfectness gives a commutative algebra with unit $e$ and invariant form $B$.

## Absolute simplicity

Let a nonzero ideal contain a vector with nonzero $E$ component. Multiply by a nonzero padding vector $w$ in a suitable slot $j$. Choose it orthogonal to the original vector's padding components in that slot and its copy to kill both possible $E$ outputs. The remaining product is a combination of $w$ and its copy with coefficients the $j$th and seventh coordinates of the original vector. Choose $j$ so these are not both zero. Multiplying by the corresponding slot basis direction projects out a nonzero padding vector. Pairing it with a suitable vector in the same padding gives the associated $e_j$. If the initial vector is entirely in $H$, first multiply by a same-slot vector giving a nonzero $E$ component by perfectness. Since $e_i e_{i+1}=e_i-e_{i+1}$ along the first six directions, the ideal contains them all and hence the unit. This argument works over every extension.

Over the closure any operator commuting with all multiplications is scalar since a nonzero eigenspace is an ideal. An invariant symmetric bilinear form is $B(P-,-)$ with $P$ commuting with all multiplications by invariance, so is a scalar multiple. A centroid endomorphism of $C$ is self-adjoint for $B$ by testing at $e$, and sliding it in $C$ gives $P(xy)=xP(y)$. It is therefore scalar. Any pair adjoint is a common centroid endomorphism by symmetry and conciseness. Comparing swaps of two slots now makes any independent equivalence a proportional congruence.

## Recovering the six slots

The locus of contractions of rank at most $d+14$ is exactly $H$. For a vector there the restricted contraction on $H$ factors through dimension $d$ and bordering adds at most fourteen. A nonzero coefficient in the first six slots gives a nondegenerate padding restriction of dimension $M_i-2a_i>d+14$. If only the seventh coefficient is nonzero in the quotient, use the cross-pairing on a padding pair.

The radical $R$ of $C|_{H^3}$ is the sum of $A_i^*\oplus W_i$ on active slots and the entire inactive slots. The pairing on $R\times H$ induced by a quotient vector modulo $H$ is well defined. The six individual ranks are $M_i-a_i,M_i$, all distinct. Any two sum to more than the maximum and their contributions add for combinations of the first six lines. A nonzero seventh coefficient gives rank at least $\sum_i M_i$ by restricting to inactive against active slots. Thus the six quotient lines are individually distinguished.

Let $C'(Fx,Fy,Fz)=\mu C(x,y,z)$ and write $G=F|_H$ and $Fe_j=\lambda_j e'_j+u_j$ for $j\le6$. In the following argument identify corresponding slot labels, using primes for target data when needed. For distinct $j,k\le6$ evaluate $C'(Fe_j,Fe_k,Gr)=0$ for all $r\in R$. The term with two $u$'s vanishes. Varying the component of $Gr$ in the $k$th radical slot shows that $u_j$ there belongs to its orthogonal complement, the active dual or zero. Thus $u_j$ is in its own slot plus active duals elsewhere.

On $H$ the form $\lambda_j B'_j+C'|_{H^3}(u_j,-,-)$ has rank exactly the size of slot $j$. The second summand is supported entirely on other slots, by the three distinct active placements. Ranks add so this summand vanishes and $u_j\in R'$. Consequently $G$ carries the six slot spaces to their counterparts by intersecting kernels. Repeating the distinct-index equalities with all $h\in H$ instead of $r\in R$ now places each $u_j$ entirely in its own slot.

Write $Fe_7=\nu e'_7+\sum_{j=1}^6 c_j e'_j+u_7$. Restricting the pairing to each radical slot against its own slot forces $c_j=0$. The equality on $(e_j,e_7,h)$ becomes
$$
\lambda_j B'_j(u_7,Gh)+\nu B'_7(u_j,Gh)=0.
$$
The two summands are supported on distinct paired slots and $\nu\ne0$, forcing all $u_j$ and $u_7$ to vanish. The chain coefficients give $\lambda_j=\lambda$ and $\mu=\lambda^3$. The coefficients $177,777$ give $\nu^2=\lambda^2,\nu^3=\lambda^3$, hence $\nu=\lambda$ even in characteristics two and three.

## Exact comparisons

Dividing $F$ by $\lambda$ fixes the seven labeled directions pointwise, preserves each slot pairing and gives identical maps on paired copies by the seventh pairing. In particular the unit is preserved, and the normalized map is an algebra isomorphism by the definition of multiplication. Conversely an algebra isomorphism preserves the unit and pulls the invariant pairing back to a scalar multiple, giving a proportional congruence. Unit preservation forces $\lambda=1$, so the multiplier is one. Its determinant is one since each slot isometry determinant occurs twice and has square one.

The active isometries preserve the distinguished duals $A_i^*=R_{i0}^\perp$ inside each slot and induce the original comparison on the quotients by $R_{i0}$. Conversely every input comparison lifts by the prescribed changes and their inverse duals, identity on padding, repeated on both copies. More precisely the normalized comparisons are exactly triples of slot isometries preserving those dual spaces whose induced maps on the three quotients compare $T,T'$, extended on the copies and on $E$ as above. This describes field-valued comparisons over arbitrary extensions without assuming smoothness of any isometry scheme.
