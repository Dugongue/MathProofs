# A divisibility obstruction when the cross span has dimension two

Consider two blocks of integral excess two. As in [the pair proof](TwoGaps.md), assume a saving. By [small total excess](SmallExcess.md) the saving is exactly one and $h=3$. The only unresolved $k=2$ case has one double and both cross projections one-dimensional. Write $p_A,p_B$ for the pure counts and $n_A,n_B$ for the numbers of singles assigned to the two diagonals. Tightness gives
$$
p_A+n_A+1=r(A)+2,\qquad p_B+n_B+1=r(B)+2.
$$
Each single makes a nonzero contribution to its diagonal. Its cross type is $\alpha$ or $\beta$. Each group on one side shares one factor direction with that side's double contribution.

**Claim.** A saving in this case requires both rational ranks to equal the corresponding flattening ranks. It also requires both integral slice lattices to have nontrivial index in their saturations.

First, both single types occur on each side. For example, if no $\alpha$ single is assigned to $B$, all $\alpha$ singles and the double satisfy a nontrivial scalar cancellation on every slice. Their contributions to $A$ have a common factor. By the common-factor lattice bound their integral cost on $A$ is at most the number of these singles, even if there are none. This contradicts tightness. Swap sides or transpose for the other cases.

Let $E$ be the rational space of coefficients cancelling the cross blocks. It has dimension $r(A)+r(B)+1$. Its map $f$ to the two diagonal blocks has image containing $W_A\oplus W_B$, the direct sum of the rational slice spaces. Take $L_A\subset E$ consisting of the pure coordinates at $A$ and the two groups of its singles cancelling separately, with all other coefficients zero. Then $\dim L_A=p_A+n_A-2=r(A)-1$. Define $L_B$ similarly.

If $f(E)$ is larger than $W_A\oplus W_B$, then $f$ is injective and the excess dimension is one. Hence at least one of $f(L_A)\subseteq W_A$ and $f(L_B)\subseteq W_B$ holds. Otherwise the two additional directions are independent modulo $W_A\oplus W_B$ by disjoint support. Suppose it is $A$. In the preimage of $W_A$ the integer points of $L_A$ are saturated and already account for all but one basis vector. Use the pure coordinates and bases of the two cancellation lattices. Each gives a matrix of rank at most one. For the last vector subtract all pure $A$ coordinates. Its contribution on $A$ now lies in a common row plus a common column and has matrix rank at most two. Smith normal form gives two integral products. Since the actual slice coefficients are integral points of this preimage, $R(A)\le r(A)+1$, impossible.

Consequently $f(E)=W_A\oplus W_B$. Every pure and mixed diagonal product belongs to the corresponding slice space. Indeed one can prescribe all $A$ pure and single coefficients and the double coefficient freely over $\mathbb Q$, then cancel using one $B$ single of each type. The resulting first diagonal is in $W_A$. Thus rational rank on each side equals flattening rank by choosing a basis among the products.

## The integral argument

On each side use the free abelian group $M_i$ on its pure terms, singles and a local copy of the double. Map it by $g_i$ to the integer matrices using the original diagonal products without rescaling. Put $K_i=\ker g_i$, a rank-two lattice by the dimension just proved.

Use maps $\psi_A,\psi_B$ from these groups to $\mathbb Z^3$. For $A$ take the two scalar cross contributions in primitive coordinates from its singles and the double, followed by its double coefficient. For $B$ take only its singles' cross contributions followed by the negative of its double coefficient. Pure terms map to zero. Then
$$
\psi_A(u)+\psi_B(v)=0
$$
means precisely that the copies agree and both cross blocks cancel. In particular $\Lambda_A=\psi_A(M_A)$ has rank three since both single types occur.

Suppose the integral slices of $A$ generate every integer matrix in $W_A$. Given $u\in M_A$, express $g_A(u)$ by those slices and lift the combination using the original decomposition. This gives $u',v'$ with $g_A(u')=g_A(u)$, $g_B(v')=0$ and $\psi_A(u')+\psi_B(v')=0$. Hence
$$
\Lambda_A=\psi_A(K_A)+\big(\psi_B(K_B)\cap\Lambda_A\big).
$$
The second summand has rank at most two. It follows that no prime divides **all mixed coordinates of all vectors of $K_A$**. Such a prime would put the first summand in $p\Lambda_A$, whereas the second could not span the three-dimensional quotient modulo $p$.

By Smith normal form the projection of $K_A$ onto mixed coordinates therefore contains a primitive vector. In the corresponding relation write $x,y,t$ for the coefficients on the two single groups and the center. If $x=0$, the second group together with the center has primitive coefficients. Otherwise add integer multiples of the center to members of the second group to make the new center coefficient relatively prime to the content of $x$. At each prime dividing that content some entry of $y$ or $t$ is nonzero modulo the prime. Choose the multiples simultaneously by the Chinese remainder theorem. Now the first group together with the center has primitive coefficients. In either case a unimodular basis change in the common-factor group puts the relation on a unit coordinate. The changed integer matrices still have rank at most one. Eliminate that coordinate without denominators, contradicting tightness.

The argument is symmetric by placing the double cross contributions on the chosen side. More precisely, on each side a saving requires a prime dividing the mixed projection of the whole local relation lattice. Any such prime must divide the saturation index of the actual slice lattice. Indeed the right side of the displayed lattice identity still contains the index times $\Lambda_A$ by lifting that multiple of each matrix, and the same reduction applies at primes not dividing the index. The two obstructing primes need not be assumed equal.
