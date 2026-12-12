# Quadratic factors of slice determinants and simultaneous tensor determinants

Fix a finite field $k=\mathbb F_q$. Write $A:X\to\operatorname{Hom}_k(Y,Z)$ and compare two tensors by
$$
 h A(x) g^{-1}=A'(fx).
$$
We seek the entire set of $(\det f,\det g,\det h)$, with the usual inversions when dualizing modes. TI denotes ordinary three-tensor isomorphism decision over $k$. This is a written sufficient result for [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5). It uses the earlier [split transport theorem, Section 1](../TensorDeterminantsBeyondTriangularLabels/Torus.md) and [basic label algebra theorem](../TensorDeterminantsBeyondTriangularLabels/Basic.md). The unrestricted problem remains open.

## 1. Results

Suppose $\dim Y=\dim Z=d$ and the **formal polynomial** $F(x)=\det A(x)$ is nonzero. Call a factor absolute if irreducible over the algebraic closure. We allow arbitrary multiplicities.

**Division tensor theorem.** Suppose $q$ is odd, $\dim X=d$ and $A(x)y\ne0$ for all nonzero rational $x,y$. If $F$ has an absolute factor of degree at most two, simultaneous determinants have a deterministic polynomial-time Turing reduction to TI. This is a source promise. Any one mode can serve as $X$.

Here is a more general result. There is no bound on the numbers of essential variables of the quadratics. For each selected absolute factor $Q$ of degree one or two take a symmetric bilinear form
$$
 B_Q(x,y)=
 \begin{cases}
 Q(x)Q(y)&\deg Q=1,\\
 Q(x+y)-Q(x)-Q(y)&\deg Q=2 .
 \end{cases}
$$
Normalize $Q$ by any nonzero coefficient and take its coefficient field $E_Q$ over $k$. Use all $k$-components of each $E_Q$-valued form. Require joint radical zero. Let $R$ consist of the $a\in\operatorname{End}_k X$ admitting a common adjoint $a^*$ for these forms. Call an algebra basic here if its quotient by the Jacobson radical is commutative. Require one of the following two conditions.

* $R$ is basic.
* $C=Z(R)+\{a\in R:a^*=-a\}$ is a commutative semisimple subalgebra and its centralizer in $R$ is basic.

**Factor theorem.** Fix a constant $b$. Suppose that some tuple of at most $b$ absolute factors of degrees one or two satisfies these requirements. Then simultaneous determinants have a randomized polynomial-time Turing reduction to TI. Its output is always contained in the true set, with equality with probability at least $1-\epsilon$ in time polynomial in the input size and $\log(1/\epsilon)$. If all absolute factors of $F$ have bounded degree, the reduction is deterministic polynomial time.

The deterministic version also applies if we are given polynomial-size lists containing suitable factors and their possible images on the target, in explicit extensions of polynomial degree. The lists may contain unrelated forms. In this variant the lists need only cover one qualifying source tuple and, for each genuine comparison, its transported tuple up to individual scalings. In particular the algorithm never needs to certify that a proposed factor divides the full multivariate determinant.

## 2. Finding short lists

First compare the original tensors by TI. A negative answer is final. Otherwise the target determinant transforms into a nonzero constant times the source determinant. Write $n=\dim X$. We construct lists independently on the two sides.

Use lines $a+zb$ over an auxiliary extension $L/k$ of polynomial cardinality, using $b$ locally for a direction. A good line has $F(b)\ne0$, separates distinct absolute factors, and cuts each linear or quadratic absolute factor in distinct roots of its full degree. To see the probability bound, take one homogeneous representative $P$ of each distinct absolute factor. The nonvanishing tests are $P(b)$, the pairwise resultants in $z$ of $P(a+zb)$, and discriminants for quadratics. The resultants are nonzero polynomials by the invertible substitution $a\mapsto a+zb$ over the polynomial ring with variables $b,z$, followed by passage to the fraction field in $a,b$ and Gauss's lemma. The same argument applies to a quadratic and its directional derivative. At least one partial derivative is nonzero, since a polynomial with all derivatives zero over the algebraic closure is a characteristic-power polynomial. The directional derivative has smaller degree in the original variables. Thus the tests are nonzero even in characteristic two. Their product has degree $O(d^2)$ by the resultant degrees and $\sum_P\deg P\le d$. A uniform line over a sufficiently large polynomial-size $L$ passes with probability at least $3/4$, by the polynomial zero bound over the algebraic closure. Repeating and taking unions on both sides gives the claimed error.

If all absolute degrees are at most a fixed $D$, each individual test has degree bounded by a constant $c$, for example $4D^2+2D$. Use the following deterministic substitution for the $2n$ coordinates of $a,b$.
$$
 w_j=\sum_{r=0}^c j^r M^r,\qquad M>c(2n)^c,\qquad x_j=u^{w_j}\quad(1\le j\le 2n).
$$
Take $M=c(2n)^c+1$. Monomials of degree at most $c$ have distinct exponents after substitution. The base-$M$ digits record the number of factors and the sums of their index powers, which determine the multiset by Newton identities **over the rationals**. Each test stays nonzero and the product has degree at most its original degree times $\max w_j$. Choose $L$ larger than this polynomial bound and use all $u\in L$. No test polynomial needs to be constructed.

For every trial line with $F(b)\ne0$, factor $F(a+zb)/F(b)$ over $L$. Try one distinct root or a pair of distinct roots of equal multiplicity $r$, including all conjugates. Each trial lives in an extension of $L$ of degree at most $d^2$, since a pair requires only the least common multiple of the two degrees. For a trial with $e=1$ or $2$ roots select the **entire** multiplicities of these roots. This monic divisor of degree $er$ is coprime to its complementary divisor.

For $v$ ranging over basis vectors of $X$ and sums of two different basis vectors, compute the monic lift of this divisor in
$$
 F(a+zb+t v)/F(b)\pmod{t^3}.
$$
The bivariate polynomial can be computed by interpolation over an extension with more than $d$ elements. If $U,V$ are the two monic factors at $t=0$, at each new order the correction equation $V\Delta U+U\Delta V=W$ has a unique solution with each correction of degree less than the corresponding factor. This follows by coprimality and dimensions. In fact for multiplicities divisible by the characteristic use precision $t^{2s+1}$ throughout, where $s$ is the largest power of the characteristic dividing $r$. Thus the precision is always polynomial.

For a genuine trial on a good line the lifted factor equals
$$
 \left(Q(a+zb+tv)/Q(b)\right)^r
$$
to the chosen precision. Write $r=s r_0$. The monic polynomial inside parentheses is $z+A(t)$ or $z^2+A(t)z+B(t)$. The coefficient $s$ places below the leading term is $r_0 A(t)^s$. In degree two the coefficient $2s$ places below is
$$
 r_0 B(t)^s+\binom{r_0}2 A(t)^{2s}.
$$
These expressions recover $Q(v)/Q(b)$ by inverse Frobenius on the coefficient at $t^s$ in $A^s$ or at $t^{2s}$ in $B^s$. The evaluations recover all homogeneous coefficients of $Q/Q(b)$, in every characteristic. Normalize by the first nonzero coefficient, discarding zero candidates. Spurious trials are harmless. In particular the precision handles arbitrarily high powers without taking any large-order multiplicative roots.

All representations here have polynomial degree over $k$. Use deterministic finite-field construction and factoring in fixed characteristic, as in the [split transport arithmetic](../TensorDeterminantsBeyondTriangularLabels/Torus.md). For instance the auxiliary field can have power-of-two extension degree with cardinality still polynomial, and be built by successive quadratic extensions. Take the Frobenius orbit length of a normalized coefficient tuple to find its field degree. Embed the fields of a bounded number of candidates into one field of degree their least common multiple by factoring defining polynomials. One can build the compositum incrementally, adjoining a root of each defining polynomial. The degree remains polynomial. Use the same embedding at both ends for a given field, trying relative Frobenius shifts when necessary.

## 3. Marking forms and reducing the scalar parameters

Try all ordered tuple pairs of the prescribed bounded length with matching degrees and coefficient fields. Compute $R$ and $*$ by linear equations. Uniqueness of adjoints follows from joint radical zero, and symmetry gives an anti-involution. Verify the algebra conditions by finite algebra computations, for example [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18). In the first case take $C=k1$, so in either case $R_0=C_R(C)$ is basic. A genuine match of forms up to scaling and field automorphisms conjugates both $R$ and $C$ and preserves the adjoint. Indeed these objects use only the $k$-span of the component forms.

For a fixed pair and chosen Frobenius shifts, absorb the shifts into the source forms. Impose
$$
 B'_j(fx,fy)=t_j B_j(x,y),\qquad t_j\in E_j^\times. \tag{1}
$$
Here $E_j$ is the matched coefficient field for tuple position $j$. For linear factors we allow all multipliers of the bilinear form. Every comparison carrying the selected factors to the indicated factors satisfies (1) for the appropriate shifts and multipliers. The comparison of the original tensors is always required in the TI tests.

Pin the induced isomorphism of $C$ progressively by matching its primitive idempotents and a field generator on each matched factor. There are polynomially many possibilities at each step, since roots of a given minimal polynomial in a field give all the choices. Conjugation on endomorphisms is expressed by the evaluation map. For (1) pin the algebra $E_j$ by multiplication and a field generator, but let a copy of its regular module move by an unknown unit $t_j$. Use the two forms as bilinear maps into these copies.

Let $E$ be the common extension just constructed and work over $E$ for the following dimension bound. Put
$$
 D=\operatorname{End}(X_E)\times\operatorname{End}(X_E^*).
$$
Take the bimodule $M$ of arrows $X_E\to X_E^*$, one for each field conjugate of each form, together with one loop on $X_E$ for every vector of a $k$-basis of $C$. The bimodule actions use the endomorphisms of the head and tail. Choose $B_0>2+\dim_E D+\dim_E M$. Use trial division to write $|E_j^\times|=S_j L_j$, where $S_j$ contains exactly the prime powers supported on primes at most $B_0$ and $L_j$ is coprime to $S_j$. Take $B_0$ polynomial. Descend through subgroups of successive prime indices to prescribe $t_j\bmod\mu_{L_j}$, where $\mu_m$ is the order-$m$ subgroup of $E_j^\times$.

These cosets are imposed by TI. For a coset $a\mu_m$ require $t_j=a s^{|E_j^\times|/m}$ for a free unit $s$, using multiplication between moving regular modules along an addition chain. To list the children at an index-$\ell$ step from $\mu_m$, obtain an element of order $\ell^{v_\ell(m)}$ by factoring $z^\ell-1$ and repeatedly factoring degree-$\ell$ equations for $\ell$-th roots. Its first $\ell$ powers give all children. The bundling of these maps, including polynomially many marked coordinates, is given in [Section 4.2 of the split transport calculation](../TensorDeterminantsBeyondTriangularLabels/Torus.md). It uses pinned coordinate slots on direct sums and [Chen et al., Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4). All oracle calls are over $k$.

## 4. A basic algebra containing the possible label changes

Fix a terminal choice passing the TI test. Write $t_j=a_j z_j$ for the resulting cosets with $z_j\in\mu_{L_j}$. Relax (1) by using independent variables $f,u$ on $X_E,X_E^*$. With $B_{ji}$ the matrix of the $q^i$-th conjugate form, impose
$$
 u B_{ji} f^{-1}=z_j^{-q^i} a_j^{-q^i} B'_{ji},
 \qquad f c f^{-1}=c'
 \tag{2}
$$
for the matched basis elements of $C$. True comparisons give solutions with $u=f^{-t}$. No tensor condition is needed in (2).

The centralizer algebra of the source arrows in $D$ identifies with $(R_0)_E$. Indeed before the loops, a pair $(a,b)$ satisfies $bB_{ji}=B_{ji}a$ exactly when $a$ admits the common adjoint and $b=(a^*)^t$. The conjugate equations are equivalent to the scalar extensions of the component equations by separability. The loops cut out $R_0$. Write $\mathcal R$ for this embedded algebra. It is basic, since the extended radical is nilpotent and the quotient is a product of finite fields.

The group $\prod_j\mu_{L_j}$ with the displayed weights satisfies the prime bound of the [split transport theorem](../TensorDeterminantsBeyondTriangularLabels/Torus.md). We obtain a nonempty coset $\tau H$ given by monomial equations, a known $P_0\in D^\times$ and a homomorphism $\rho(z)=\sum_\chi\chi(z)e_\chi$ given by characters and orthogonal idempotents. The relaxed transporters at $z\in\tau H$ are exactly $P_0\rho(z)\mathcal R^\times$, and $\rho(H)$ normalizes $\mathcal R$. No point $\tau$ need be computed.

Consider the algebra
$$
 \mathcal A=\sum_{v\in H}\rho(v)\mathcal R .
$$
It is basic. Indeed if $J=\operatorname{rad}\mathcal R$, the sum with $J$ in place of $\mathcal R$ is a nilpotent ideal by normalization. The action of $H$ on $\mathcal R/J$ is trivial, since after extension to the algebraic closure it permutes at most $\dim_E D$ primitive idempotents and every prime dividing $|H|$ exceeds that bound. Modulo the nilpotent ideal the algebra is therefore commutative, as $H$ is abelian.

Compute $\mathcal A$ and the linear space
$$
 \mathcal U=P_0\rho(\tau)\mathcal A
$$
without choosing $\tau$. For $\mathcal A$, group the $e_\chi$ by equality of characters on $H$ and multiply each group sum on the right by a basis of $\mathcal R$. These vectors span by character independence, or by averaging with inverse characters. For $\mathcal U$, in each group fix $\chi_0$ and replace the sum by
$$
 P_0\sum_{\chi\ {\rm in\ group}} (\chi/\chi_0)(\tau)e_\chi .
$$
The omitted common scalar does not affect a span. Each ratio is forced on the coset and computable by Smith form on monomial equations, as in [Section 2](../TensorDeterminantsBeyondTriangularLabels/Torus.md).

Project both spaces onto the first endomorphism factor and intersect with rational matrices to obtain $\Lambda,U\subseteq\operatorname{End}_k X$. The algebra $\Lambda$ is basic. Indeed commutators in the projected algebra lie in the projected nilpotent ideal, and intersection with rational matrices preserves this property. Moreover $U=f_*\Lambda$ for some invertible rational $f_*$. To see this, take a true solution from the feasibility of the terminal TI test. Its label map $f_*$ belongs to the projected translate. An element of a unital matrix algebra invertible in the ambient algebra has its inverse in the algebra by Cayley–Hamilton. Thus the projected translate equals $f_*$ times the projected algebra, and taking rational points proves the claim.

We can find an invertible rational $P$ with $U=P\Lambda$ by identifying $U$ with the regular right module. For example decompose $\Lambda/\operatorname{rad}\Lambda$ as a product of fields, and in $U/U\operatorname{rad}\Lambda$ take one nonzero vector on every field component and sum them. Any lift generates by nilpotence, hence equals $f_*$ times a unit. In particular **all** true label maps of this terminal choice lie in $P\Lambda^\times$.

Apply the [basic label algebra theorem](../TensorDeterminantsBeyondTriangularLabels/Basic.md) to the original comparison with this sole restriction on $f$. We can discard every auxiliary condition. The answer contains all determinant triples in the terminal choice and only genuine triples of the original comparison.

## 5. Keeping polynomially many choices

There are polynomially many tuple pairs and shifts. For each feasible initial match (1), the comparisons, including the original tensor, form a torsor under the source automorphisms preserving the ordered forms up to their independent field multipliers. One may keep the multipliers as part of the group elements. On this torsor complete one feasible choice of the field maps of $C$ and the small-prime projections by successive TI calls.

For the corresponding source automorphisms use the chain fixing each successive image to the identity choice. At each level, inside the current subgroup, try every possible image of the next datum and complete **one** feasible path in each nonempty child. Include the final identity branch itself. This requires polynomially many calls, since the number of levels and the number of children at each level are polynomial. Every element differs from a selected lift of its next image by an element in the next subgroup. This is the orbit-stabilizer argument for the marked idempotents and field generators, followed by the homomorphisms recording the scalar cosets.

Apply Section 4 on all these paths. The group generated by the resulting source determinant sets contains the required stabilizer image, and is contained in the full determinant image of the original source automorphisms. Translate the cross-comparison determinant set by this group. The result still consists only of true triples and includes all triples for this match. Take the union over initial matches. This proves the list version and, by Section 2, the factor theorem. The determinant group has bounded size for fixed $k$.

## 6. Why a division tensor suffices

Under the division hypothesis the degree-$d$ polynomial $F$ in $d$ variables has no nonzero rational zero. Every homogeneous polynomial of positive degree less than $d$ has a nonzero rational zero. Indeed the sum of $1-P^{q-1}$ over all rational points vanishes in $k$ by the degree bound and the power sums of the field, whereas a single zero would contribute one. Thus $F$ is irreducible over $k$. Normalize absolute factors by evaluation at a fixed nonzero rational point. Each Frobenius orbit product is rational, so there is one orbit and multiplicity one. If one degree is at most two, all degrees are at most two.

Take a single factor $Q$. Then $B_Q(x,x)\ne0$ for all nonzero rational $x$, since $q$ is odd. In particular the joint radical vanishes and $a^*a=0$ implies $a=0$ by evaluating $B_Q(ax,ax)$. This forces $R$ semisimple, as the highest nonzero power of a nonzero radical would be $*$-stable with square zero. No two simple factors are exchanged, by applying the same test to central idempotents.

On each matrix factor $M_t(K)$ the involution is adjunction for a nondegenerate symmetric, alternating or Hermitian form. For detail, its action on the center is an automorphism $\theta$ of order dividing two. Composing with $\theta$-transpose gives an inner automorphism by transport of matrix units. The resulting adjunction matrix satisfies $P^{\theta t}=\lambda P$ with $\lambda^\theta\lambda=1$. For nontrivial $\theta$ rescale to $\lambda=1$ by cyclicity of $K^\times$, and otherwise $\lambda=\pm1$. An isotropic line would give a nonzero matrix with image in that line and $a^*a=0$. Thus there is no alternating case, the Hermitian case has dimension one by surjectivity of the field norm, and the symmetric case has dimension at most two by the same polynomial zero argument.

In a two-dimensional symmetric factor diagonalize and scale the form to $\operatorname{diag}(1,-c)$ with $c$ nonsquare. The skew-adjoint line is generated over $K$ by
$$
 \begin{pmatrix}0&c\\1&0\end{pmatrix}.
$$
Together with the center it gives a quadratic field equal to its own centralizer. In every one-dimensional factor the center already suffices. Consequently the second algebra condition holds, proving the division tensor theorem.

For an example take $E=\mathbb F_{q^m}$ with $m\ge2$, $\sigma(x)=x^q$ and $\alpha\in E^\times$ nonsquare. On $E^2$ use the product
$$
 ((a,b),(c,d))\longmapsto(ac+\alpha b^\sigma d^\sigma,ad+bc).
$$
If a product of two nonzero vectors were zero, all four entries would be nonzero and substitution would give $a^{q+1}=\alpha b^{2q}c^{q-1}$, impossible by square classes. Use the trace pairing on the output, with label $(u,v)$. The resulting matrix over $E$ between the two inputs has entries $u,v,v,(\alpha u)^{\sigma^{-1}}$. Its rational determinant is a fixed nonzero constant times
$$
 N_{E/k}\big(u(\alpha u)^{\sigma^{-1}}-v^2\big).
$$
Here Frobenius is a $k$-linear map on coordinates and norm means the polynomial norm. After splitting, the factors are $\alpha_{i-1}u_i u_{i-1}-v_i^2$ with cyclic indices, distinct irreducible quadratics of rank three. The normalized additive-character bias of the trilinear form is $2q^{-2m}-q^{-4m}$ by averaging over the output label. Hence its analytic rank grows linearly with the mode dimension.
