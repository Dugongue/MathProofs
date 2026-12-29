# Unbounded Chabauty–Kim discrepancies on discriminant-minimal symmetric boundaries

Fix a finite set $S$ of odd primes and an integer $m\ge1$. For every prime degree $d\ge5$ with $d\notin S$ there exist monic $f\in\mathbf Z[t]$ of degree $d$ with the following simultaneous properties. Put $F(T,Z)=Z^d f(T/Z)$ and
$$
 \mathcal X=\mathbf P^1_{\mathbf Z}\setminus V(F),\qquad
 X=\mathcal X_{\mathbf Q},\qquad b=\infty .
$$

1. The punctures are totally real and form one orbit with full Galois group $S_d$. The divisor is reduced, with good reduction at every prime in $S$. Every rational projective change outside $\operatorname{PGL}_2(\mathbf Z)$ strictly increases the absolute discriminant of the primitive defining binary form.
2. There are $d$ distinct finite rational points $x_0,\ldots,x_{d-1}$ outside $\mathcal X(\mathbf Z)$ whose **own** global path classes satisfy the integral Selmer conditions in every positive depth at **every** odd prime $p$ of good reduction. Their localizations at $p$ are pairwise distinct and distinct from every global integral class already at depth one. No rational coordinate makes $b$ and even one $x_i$ simultaneously integral on the complement of the transformed horizontal boundary.
3. At each $p\in S$ all $d$ points lie in the single disc $p^m\mathbf Z_p$. The $d-1$ differences of their depth-one local classes from that of $x_0$ are linearly independent over $\mathbf Q_p$. In fact the first Chabauty–Kim locus is the whole of $\mathcal X(\mathbf Z_p)$.

Here and below good reduction means that the reduced horizontal divisor is étale at the prime. The discriminant minimality is for the primitive integral form after substitution. The boundary is regular at every prime at which all punctures coincide, but no regularity assertion at every other prime is needed. In particular the examples do allow nonreduced special fibres of the boundary. The number of punctures grows in the unboundedness statement.

Use the genus-zero model and actual integral Kummer image conventions of [Balakrishnan, Dan-Cohen, Kim and Wewers, §§2.1–2.7 and 3.1–3.3](https://arxiv.org/pdf/1209.0640v4#page=8). Thus $U_n$ is the geometric $\mathbf Q_p$-unipotent fundamental group modulo term $n+1$ of its lower central series. Global classes are crystalline at $p$ and locally in the integral image at the other finite primes. The locus is the inverse image under the local path map $j_{n,p}$ of their localizations. Property 2 gives arbitrarily large failures both of eventual equality and of global Kummer surjectivity in this convention. It also supplies compatible witnesses for the refined problem with no primes inverted in [Betts, Kumpitsch and Lüdtke, Definition 1.5, Conjecture 1.7 and Definition 2.16](https://arxiv.org/pdf/2305.09462v2). Property 3 is a first-level assertion only.

The construction combines equal contacts with a minimality test at residual double roots. It uses a prime of simple discriminant to force a transposition, then a local interpolation argument to obtain independent classes at the designated primes. The underlying contact mechanism in the single cubic example is recalled in [MinimalCubicBoundary](../MinimalCubicBoundary/Cubic.md).

## 1. The polynomial and its reductions

Increase $S$ by an auxiliary odd prime different from $d$ if necessary to make it nonempty. Take
$$
 H(u)=\prod_{i=0}^{d-1}(u-i),\qquad
 L=\prod_{p\in S}p^e,\qquad
 f(t)=Q+(LQ)^d H(t/(LQ)),\qquad x_i=LQi ,
$$
where $e\ge m$ will be chosen first, and $Q>1$ is arbitrarily large and squarefree, prime to $L$. Require $Q$ to be divisible by all primes outside $S$ dividing
$$
 2d\,\operatorname{disc}(H').
$$
The derivative has exactly one real simple zero between each consecutive pair of roots, so this is a finite condition. We impose one more congruence in Section 2.

At every $\ell\mid Q$, the polynomial is Eisenstein with constant coefficient $Q$. In particular it is irreducible and defines a regular divisor at that prime. All its roots have valuation $1/d$ for $v_\ell(\ell)=1$. At $p\in S$ the reduction is $t^d+Q$, separable by the choice of $d$. At any other prime away from $Q$, the derivative has only simple roots, by the unit change $u=t/(LQ)$. Thus there every root of the reduction of $f$ has multiplicity at most two, even over the algebraic closure. The polynomial in $u$ defining the punctures is
$$
 H(u)+1/(L^d Q^{d-1}) .
$$
For large $Q$ the roots are all real, by taking a small interval about each integer root of $H$ on whose ends $H$ has opposite signs.

For the minimality test fix a prime $\ell$. Represent the rational substitution locally by a primitive matrix of determinant valuation $r\ge0$. Smith decomposition reduces it to $(T,Z)\mapsto (T,\ell^rZ)$ between two integral unimodular substitutions. Write $h$ for the valuation of the content removed. When $r=0$ it is zero. For $r>0$ away from $Q$, the first three coefficients of the form after the preliminary unimodular substitution cannot all vanish modulo $\ell$, by the multiplicity bound at $[1:0]$. Hence $h\le2r$. At $\ell\mid Q$, if the first coefficient vanishes modulo $\ell$, the first column $(a,b')$ of the preliminary matrix reduces to the unique root. Thus $a\equiv0$ and $b'$ is a unit. The valuation of
$$
 F(a,b')=Q(b')^d+\prod_i(a-x_i b')
$$
is exactly one, so $h\le1$. In all cases the discriminant valuation increases by
$$
 d(d-1)r-2(d-1)h\ \ge\ (d-1)(d-4)r ,
$$
using the product of squared pairwise determinants of the linear factors. A globally primitive integral matrix representing the change has $r>0$ somewhere unless the change is integral unimodular. This proves strict minimality for $d\ge5$.

## 2. Enforcing the full symmetric group

The $d-1$ critical values $H(c)$ for $H'(c)=0$ are distinct and nonzero. Indeed $H(d-1-u)=-H(u)$. On the consecutive unit intervals to the right of $(d-1)/2$ the maximum of $|H|$ strictly increases, by comparing at translated interior points using
$$
 \left|\frac{H(u+1)}{H(u)}\right|=\frac{u+1}{d-1-u}>1
$$
when both intervals occur. Reflection gives opposite signs for equal absolute extrema on opposite sides.

Consider the integer polynomial
$$
 D(z)=\operatorname{Res}_u\big(H'(u),1+L^d z^{d-1}H(u)\big).
$$
Up to the nonzero constant $d^d$ it is the product of $1+L^d z^{d-1}H(c)$ over the critical points. Therefore it is squarefree and has nonzero constant coefficient. Choose a prime $r$ away from all the imposed primes and from $L$, $d(d-1)$, the leading and constant coefficients and discriminant of $D$, for which $D$ has a root modulo $r$. Infinitely many primes divide some value of a nonconstant integer polynomial with constant coefficient $a\ne0$: if the list were finite with product $B$, then $D(aBn)/a$ would be integral, congruent to $1$ modulo $B$, and unbounded in absolute value. The root is simple and nonzero. Choose a lift of it modulo $r^2$ for which $v_r(D(Q))=1$, excluding just the unique Hensel lift.

These conditions allow arbitrarily large squarefree $Q$. At each forced divisor $\ell$ impose $Q\equiv\ell\bmod\ell^2$, at each $p\in S$ impose $Q\equiv1\bmod p^2$, and impose the chosen residue modulo $r^2$. Combine by the Chinese remainder theorem. In the resulting progression, excluding squares of finitely many further primes up to $B_0$ leaves relative density at least $\prod_\ell(1-\ell^{-2})>0$. Among positive integers up to $X$, square divisors $\ell^2$ with $\ell>B_0$ discard at most $X\sum_{n>B_0} n^{-2}$. Taking $B_0$ sufficiently large relative to the fixed modulus proves the assertion.

At $r$ all changes of scale are units. The discriminant of $H+1/(L^dQ^{d-1})$ has valuation one by the resultant formula. Modulo $r$ exactly one critical point is also a root of this polynomial, since $H'$ stays separable and the product defining $D$ has a simple zero there as a polynomial in $z$. The multiplicity is two. The remaining simple roots lift over a finite unramified extension. The remaining quadratic has discriminant of valuation one because all cross differences are units. Inertia therefore transposes precisely its two roots. The global Galois group is transitive by Eisenstein. The graph of the conjugates of this transposition has equal-sized connected components by transitivity, hence is connected by primality of $d$. Its edge transpositions generate the full symmetric group.

## 3. All depths and all odd good primes

Write $\alpha_1,\ldots,\alpha_d$ for the punctures. After a splitting extension the functions
$$
 r_{ij}(t)=\frac{t-\alpha_i}{t-\alpha_j},\qquad r_{ij}(\infty)=1,
$$
with one fixed $j$ and $i\ne j$, identify $U_1$ with $d-1$ copies of $\mathbf Q_p(1)$. Their divisors give a basis of the degree-zero divisors supported on the punctures and the punctured geometric line is a localization of an affine line, with trivial Picard group. Thus the Kummer sequence gives the dual coordinates. The path classes are the Kummer classes of these ratios, by transport of roots in the covers $w^{p^a}=r_{ij}(t)$.

At $\ell\ne p$, over a finite Galois splitting extension the rationalized Kummer map is given by valuation. On units it vanishes because the principal units are pro-$\ell$ and the residue units finite. Restriction is injective on degree-one cohomology with vector-space coefficients by corestriction. Thus a common valuation of all the $x-\alpha_i$ gives the neutral abelian class.

This forces neutrality at every depth. The kernel $W_j$ of $U_j\to U_{j-1}$ for $j\ge2$ is central and over the splitting extension a sum of $\mathbf Q_p(j)$, since the iterated bracket presents it as a quotient of $U_1^{\otimes j}$. The local $H^1$ of each such summand vanishes. Indeed inertia acts trivially. A cocycle restricted to inertia kills wild inertia, and arithmetic Frobenius for residue cardinality $q$ acts by $q$ on the $p$-part of tame inertia and by $q^j$ on the target. Thus this restriction vanishes. On the unramified quotient $q^j-1$ is invertible, proving the claim. For ramification theory see [Serre, *Local Fields*, Chapter IV](https://link.springer.com/book/10.1007/978-1-4757-5673-9). Corestriction yields $H^1(G_{\mathbf Q_\ell},W_j)=0$. To ascend one level lift a trivialization of the lower cocycle through the surjection on unipotent groups, possible in exponential coordinates. The remaining cocycle lies in $W_j$ and is a coboundary.

For $x_i$ the product of the $x_i-\alpha_h$ is $Q$. Away from $Q$ all these factors are units. Above $\ell\mid Q$ they all have valuation $1/d$ by Eisenstein and $\ell\mid x_i$. Thus at every $\ell\ne p$ the path class equals that of the integral section $b$. At $p$ the point $x_i$ is integral and its class crystalline by good reduction. The generic rational path torsor descends to Galois cohomology unramified outside $p$ and the bad primes. Indeed the fundamental group is unramified outside those primes by good reduction, and a cocycle in the neutral local class restricts trivially to inertia when inertia acts trivially on the group. It then kills the closed normal subgroup generated by those inertias by the cocycle identity.

The global paths are compatible in depth. For the refined conditions one can also see the full local comparison directly. At each $\ell\ne p$ the spaces of invariant paths from $b$ to $x_i$ are nonempty at every finite depth. The invariants of $U_j$ over the splitting field are trivial, by the successive Tate layers with twists at least one and unramified Frobenius. Hence each invariant path is unique, so the paths are compatible. At $p$ use the same rational point $x_i$. This proves membership for the full paths as well.

We verify separation over $\mathbf Q_p$. For two distinct rational points $x,y$ off the boundary choose rational homogeneous coordinates $[A:B],[C:E]$. Equality of the local classes in depth one would make all the ratios
$$
 \frac{(A-B\alpha_i)/(C-E\alpha_i)}{(A-B\alpha_j)/(C-E\alpha_j)}
$$
roots of unity, by local Kummer theory over a splitting field at $p$. Here the kernel on multiplicative elements is torsion, by valuation and the logarithm on a finite-index subgroup of the units. In a real embedding the quotients must therefore be $\pm1$. This would give at most two distinct values of the injective fractional linear map $(A-Bu)/(C-Eu)$ on $d$ distinct punctures. Thus depth one separates **all rational points**, proving the claimed separation since $F(x_i,1)=Q>1$.

Finally, suppose a rational coordinate makes both $b$ and $x_i$ integral. An integral projective transformation returns the image of $b$ to infinity. The resulting change is affine $t\mapsto at+c$, with transformed punctures $\beta_j=a\alpha_j+c$ integral since infinity avoids the horizontal divisor. At $\ell\mid Q$ put $y=ax_i+c$. The differences $y-\beta_j$ have valuation zero if $y\in\mathbf Z_\ell$ by avoidance and otherwise have valuation $v_\ell(y)$. Both options are integral, contradicting $v_\ell(a)+1/d$.

## 4. All first-level local classes from one residue disc

Fix $p\in S$. Work in
$$
 R=\mathbf Z_p[u]/(f(u)),\qquad A=R[1/p],\qquad \alpha=u\bmod f .
$$
This is an étale algebra with $\alpha$ a unit. For $z\in\mathcal X(\mathbf Z_p)$ take primitive $\mathbf Z_p$-coordinates $[a:b']$ and put
$$
 \lambda(z)=\log(a-b'\alpha)\pmod{\mathbf Q_p\cdot1}
       \ \in A/(\mathbf Q_p\cdot1).
$$
The logarithm on units is defined by taking a power in the principal units and dividing by the exponent. A change of primitive representative adds just a scalar. In a splitting field the differences of the components are the logarithmic coordinates of the Kummer classes of the ratios. In particular a linear relation among such $\lambda$ vectors is equivalent to the same relation among the local depth-one classes. To pass from vectors to classes use the injectivity of the logarithmic identification on the rationalized unit group, then restriction and corestriction as above. In the other direction equality of all components after subtracting a linear combination means the resulting vector is scalar by scalar extension of $A/\mathbf Q_p$.

Let $h=d-1$, $T=LQ$. The images of $\alpha^{-1},\ldots,\alpha^{-h}$ form a $\mathbf Z_p$-basis of $R/\mathbf Z_p$, by multiplying the ordinary power basis by $\alpha^{-h}$. For $1\le i\le h$ the differences are
$$
 \lambda(x_i)-\lambda(0)=\log(1-Ti/\alpha)
       =-\sum_{k\ge1}\frac{(Ti)^k}{k}\alpha^{-k}\pmod{\mathbf Q_p}.
$$

We show that the first $h$ terms give the leading determinant, uniformly as $Q$ varies through the allowed choices. In the displayed basis denote the row vector of $\alpha^{-k}$ by $w_k$, integral for all $k$. For $1\le k\le h$ it is the $k$-th standard row. By determinant multilinearity only sets of $h$ distinct exponents contribute. Grouping them in increasing order $k_1<\cdots<k_h$ gives terms
$$
 (-1)^h \det(i^{k_j})_{i,j=1}^h
 \det(w_{k_j})_{j=1}^h
 \frac{T^{\sum_j k_j}}{\prod_j k_j}.
$$
This follows first for truncations and then by convergence. For $k_j=j$ the determinant of $i^j$ is
$\big(\prod_{i=1}^h i\big)\prod_{1\le i<j\le h}(j-i)$, so after dividing by $h!$ the coefficient of $T^{h(h+1)/2}$ is $\pm\prod_{1\le i<j\le h}(j-i)$.

Write $s=h(h+1)/2$ and $c_p=v_p(\prod_{i<j}(j-i))$. Any other term has $K=\sum_j k_j\ge s+1$ and valuation at least $(e-1)K$, by integrality and $v_p(k)\le k$. Choose $e\ge m$ so large that $e>s+1+c_p$ simultaneously for all $p\in S$. Then $(e-1)(s+1)>es+c_p$, precluding cancellation of the displayed leading term. This also justifies passage to the convergent determinant sum. The differences are consequently a basis modulo scalars.

At depth one the global unramified and crystalline conditions are linear. At every $\ell\ne p$ the integral local image is the singleton zero: for a primitive integral point the product of the integral linear factors is a unit. Thus the Selmer conditions there are linear as well. Every local class of an integral $p$-adic point is a linear combination of the $h$ local differences just proved independent. The same combination of the global differences of path classes from Section 3 is a Selmer witness. This proves
$$
 L_{1,p}(\mathcal X)=\mathcal X(\mathbf Z_p).
$$

The persistent surplus classes in Section 3 come from actual rational paths. The last linear combination argument is specific to depth one and supplies no assertion of such a linear extension at depth two.