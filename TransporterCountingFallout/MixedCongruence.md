# Mixed-characteristic simultaneous congruence in odd residue characteristic

**Theorem.** For an explicit finite commutative local ring $R$ of odd residue characteristic, simultaneous congruence of arbitrary square matrix tuples, with specified determinant unit of the congruence matrix, has a deterministic polynomial-bit exact counting algorithm. The ring may be mixed characteristic with variable nilpotence length. No coefficient field, splitting of a matrix algebra, or discrete logarithm is required.

Use the doubled strict diagram and its transpose-and-exchange involution from the [local congruence baseline](../PortfolioCrossoverTheoremsIII/LocalRingCounting.md). The linking-algebra algorithm over the residue action finds a reference doubled isomorphism $g_0=(P_0,Q_0)$, or certifies that none exists. On its source endomorphism algebra $E$ the comparison problem is
$$
 u^* h u=1,\qquad h=g_0^*g_0.
$$
The $*$-stable radical is $J$. Its semisimple quotient is an algebra over the residue field. The usual semisimple isometry count and residue determinant test from the baseline apply there via the residue action multiplicities. The proof below gives exact principal determinants without a $*$-stable coefficient or semisimple complement.

Separate $h$ into its commuting prime-to-$p$ and $p$ parts by powering. A bound on the prime-to-$p$ part is the prime-to-$p$ part of the ambient residue general linear order, and the $p$-part divides $|E|$ since its order is a $p$-power at most the cardinality of $E$. Thus the necessary CRT and powers use polynomial-bit exponents. Write $h=h_0h_p$ and let $c=h_p^{-1/2}$, meaning the inverse square root by a power in its cyclic $p$-group. Then $c^*hc=h_0$. To lift any residue solution of $y^*h_0y=1$, lift it arbitrarily to an invertible $y'$. The element $y'^*h_0y'$ is self-adjoint in $1+J$ and its inverse square root by powering corrects $y'$ on the right. Thus residue solvability suffices.

Use both doubled-vertex principal determinants $\chi(u)=(\chi_P(u),\chi_Q(u))$. By the [principal image theorem](PrimaryRings.md), $\chi(E^\times)=\chi(1+J)$. If $y^*h_0y=1$, the two principal determinants of $y$ are mutually inverse because $*$ exchanges them and the prime-to-$p$ element $h_0$ has trivial principal determinants. Choose $t\in1+J$ with $\chi(t)=\chi(y)$. Then
$$
 s=t(t^*t)^{-1/2}
$$
is unitary in $1+J$, and has the same principal det vector as $t$, since $\chi(t^*t)=1$. The solution $ys^{-1}$ has both principal determinants trivial. This is an existence argument and does not require finding $t$ or a semisimple solution. Applying the same argument with $h_0=1$ proves $\chi(U(E,*))=\chi(U_J)$.

Consequently the principal coset of congruence determinants is the explicitly computed offset from $g_0c$ multiplied by the principal determinant image of $U_J$. The latter is found by the Cayley bijection with the additive skew submodule of $J$ and its filtered versions. Choose bases in prime-field quotients, compute the Cayley generators and their determinants, and use principal-unit subgroup elimination as in the [finite-ring proof](PrimaryRings.md). Cayley also gives $|U_J|$. Together with the ordinary residue count and residue determinant coset, this determines the full count: the residue and principal images have coprime orders, and a feasible fibre of the determinant character has cardinality the unitary stabilizer order divided by the image order. All equation solving and powers are polynomial-bit. The polar correction applies also in equal characteristic.
