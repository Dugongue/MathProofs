# Optimal defining degree in every characteristic

Let $K$ be algebraically closed, with arbitrary characteristic. For the reduced border rank at most $r$ locus of three-factor tensors of side $r$, the least degree bound for a set-theoretic definition is
$$
                           2^{\Theta(r^2)}.
$$
The same estimate holds in format $m\times r\times r$ for every fixed $m$ sufficiently large. The lower bound holds on a single pencil and also for border cactus rank. The constants in the degree estimates do not depend on the characteristic.

For both ideals and every sufficiently large $r$, at a point of either format at least $\exp(\Omega(r^4))$ independent polynomial generators are required locally, each of degree $\exp(\Omega(r^2))$ or more. Using OpenAI, *Circuit lower bounds for Hamiltonian cycle and the permanent*, Theorem 1.1, each of these generators also requires border arithmetic circuit size at least
$$
                 \exp\left(\Omega((\log r)^2/(\log\log r)^2)\right),
$$
where the threshold may depend on the characteristic. The estimates concern a linearly independent subfamily of every generating family.

We give the modifications to [the prescribed dimension construction](../SharpSegreDefiningDegree/SecQuadratic.md) and [the generator proof](../SharpSegreDefiningDegree/SecQuiverGenerators.md). They avoid two characteristic issues. Osculating flags are replaced by a direct transversality argument. A sum over a large finite fiber is weighted to avoid multiplication by zero in the field.

## 1. A transverse intersection in any characteristic

Take $k$ divisible by 32, set $h=k/2$, $w=k/32$, and take $U$ of dimension $2k$. Choose 64 general subspaces $F_i$ of dimension $k+h-w$ in $U$. Consider
$$
 P\in\operatorname{Gr}(k,U),\qquad \dim(P\cap F_i)\ge h.
$$
The incidence with auxiliary $h$-planes $A_i\subset P\cap F_i$ is projective, smooth and irreducible, by choosing $P$, then the $A_i$ in $P$, then the $F_i$ containing them in Grassmann bundles. The dimension equals that of the product of the 64 Grassmannians for $F_i$. Indeed imposing $A_i\subset F_i$ costs $h(k-h+w)$ parameters for $F_i$, while $A_i$ contributes $h(k-h)$, and $64hw=k^2$.

The differential to this product is invertible at one point. Take $U=P\oplus Q$. Split $P$ into two summands of dimension $h$ and $Q$ into 32 of dimension $w$. For each pair of summands take
$$
                F_i=P_{\rm chosen}\oplus
                   \bigoplus_{\text{other }Q\text{ summands}} Q_j ,
                   \qquad A_i=P_{\rm chosen}.
$$
A tangent vector over fixed $F_i$ is a map $\phi:P\to Q$ such that $\phi(A_i)$ projects to zero on the chosen $Q$ summand, with the motions of the $A_i$ uniquely determined. This follows immediately by writing each infinitesimal subspace as a graph. These independent rectangular blocks exhaust $\phi$, giving zero kernel.

Thus the projection is dominant by étaleness at this point. The non-étale locus and the locus of larger intersections are proper closed subsets of the source. Their images have smaller dimension. Consequently the general fiber is finite, nonempty and reduced, with exact intersections. Its length is the top Schubert product $\int\sigma_{(w^h)}^{64}$, by the Grassmannian Chow ring and proper transverse intersection. Equivalently, in the rank-exact charts each $A_i$ is uniquely determined as the kernel and the incidence imposes the ordinary Schubert minors. The Chow ring Schubert rule over any field gives the same integer as in characteristic zero, independent of its residue in $K$. See Fulton, *Intersection Theory*, Grassmannian Schubert calculus. The [dimension count by Schur polynomials](../OrbitAndSecantEquations/SchubertLines.md) is a calculation of this integer and gives $B=\exp(\Omega(k^2))$ points.

Choose a general subspace $F$ of dimension $k+1$. The lines $P\cap F$ are distinct for the finitely many solutions. Indeed each intersection has dimension one, and $F$ misses every $P\cap P'$ for distinct solutions since those intersections have dimension at most $k-1$. Write $p_P$ for a nonzero representative of each line. For general forms $H,L$ the ratios
$$
                         \beta_P=H(p_P)/L(p_P)
$$
are defined, distinct, nonzero and have **nonzero sum**. The last assertion follows by varying $L$ for fixed general $H$. Each denominator defines its own hyperplane, and only its summand has a pole along that hyperplane.

## 2. Transport through the alternating array

Use these subspaces for the 64 sources and the line source of the Schubert pencil, replacing the last scalar equation by $H(p)-tL(p)=0$. Choose graph complements simultaneously for the finite set of solutions.

[Commutator compression](../OrbitAndSecantEquations/SecLinear.md) already works in every characteristic. In the [dimension recovery argument](../SharpSegreDefiningDegree/SecQuadratic.md) the commutator of the two new units is diagonal with entries $1,-1$ and remains invertible in characteristic two. The only label divisions are by nonzero differences. The square identity for monic characteristic polynomials implies equality over the field also in characteristic two, by injectivity of Frobenius. On schemes the argument of [Section 2 of the generator proof](../SharpSegreDefiningDegree/SecQuiverGenerators.md) splits the summands first. Characteristic polynomials there have constant coefficients on each rank stratum, and their integer root multiplicities recover the ranks by unique factorization, without taking a square root in a nonreduced ring. The cactus argument uses only multiplication operators and works unchanged.

The resulting pencil meets both loci exactly at the $B$ scalars. Taking $k=\Theta(r)$ as there proves the degree lower bounds. The parametrization and projection proof of the upper bound for border rank works in every characteristic. In the source Bézout argument each point of a general section in the image need only have one preimage after the extra cuts, so inseparability does not affect the estimate. A fixed larger number of slices is accommodated by zero padding and projection.

## 3. Weighting the Hamiltonian cycle extraction

Use $n=\lfloor k^{1/6}\rfloor$ and the complete directed Hamiltonian cycle branching program of [Sections 5 and 6](../OrbitAndSecantEquations/SecProduct.md). Let $b$ range over its bit assignments, including all verifier wires. A valid tour has one accepting assignment. Denote the resulting degree-$n$ polynomial for an assignment by $g_b(Z)$, where it is zero for a rejected assignment. For fresh variables $z_j$ put
$$
                  f_b=g_b(Z)+\sum_j z_j b_j.
$$

This has weight $n$ with weight $n$ on tags and one on $Z$. Use the same line replication as in [the quiver proof](../SharpSegreDefiningDegree/SecQuiverGenerators.md). In characteristic two use the swap-fixed subspace of $V\otimes V$ in place of the symmetric power inclusion. In a frame starting with $\ell$ its intersection with $\ell\otimes V$ is exactly $\ell\otimes\ell$, and the individual coordinate functions there give every quadratic monomial. No division by two occurs. The cost remains $O(n^4\log^2 n)=O(k)$.

Combine the lines $(1,\beta)$ and $(1,f_b)$ by projecting a line in three coordinates to pairs $(1,2)$ and $(2,3)$ respectively. As $\beta\ne0$, the first coordinate cannot vanish and the line is forced to be $(1,\beta,\beta f_b)$. The final replicated tests now give
$$
                        T=\beta X+\beta f_bY.
$$
As in the quiver proof all branches map into the border rank locus, and the product of their entry ideals is in the pulled-back ideal locally at zero for both varieties. On $T=tv,X=xv,Y=yv$ their scalar factors are distinct, by the tags and $\beta\ne0$. This gives the same quotient of dimension $\binom{D+k^2-1}{k^2-1}$ with $D=B$ times the number of bit assignments, by setting $X,Y,Z,z$ to zero.

For any polynomial generator with nonzero image in this quotient choose $v$ where its initial form is nonzero. Scaling with weights $n+1$ on $t,x$, one on $y$, and the preceding weights on the program parameters recovers
$$
                          \prod_{\beta,b}(t-\beta x-\beta f_b y)
$$
up to a nonzero scalar, as in [the extraction argument](../OrbitAndSecantEquations/HardGenerators.md). Set $t=1,x=0,y=1,z=0$, replace $Z$ by $\rho Z$, subtract the result from one and divide by $\rho^n$. The limit is
$$
                           \left(\sum_\beta\beta\right)\mathrm{HC}_n(Z).
$$
The scalar is nonzero by construction. Both limits are algebraic specializations with polynomial overhead in $r$, so the degree-component circuit lower bound applies. This proves the assertions in all characteristics.
