# Projective slices with arbitrary radical and multiplicities

Let $k=\mathbb F_q$ be explicitly presented, let $K/k$ be an explicit extension of polynomial degree, and put $Q=|K|$. Write an injective dense pencil as $X\colon S\to\operatorname{Hom}_k(U,V)$. Neither squareness nor an invertible slice is required. Consider comparisons

$$
                 P X(s)=Y(Gs)L
$$

by invertible maps with any simultaneous equations on products of powers of $\det P,\det L,\det G$, using signed binary exponents and targets in $k^\times$.

## 1. A test by linear equations

Mark an ordered list of projective directions in $S_K$, closed under Frobenius. Use representatives with first nonzero coordinate one, and write $A_i$ for their slices. Prescribe corresponding lines on the target with the same Frobenius permutation. Require compatibility of repeats, then remove duplicates. In rational coordinates set

$$
\begin{aligned}
 R_X&=\{(l,p)\in\operatorname{End}_k(U)\times\operatorname{End}_k(V)
                  \mid pA_i=A_i l\ \text{for every }i\},\\
 E_X&=\{z\in\operatorname{Hom}_k(U,V)
              \mid pz=zl\ \text{for every }(l,p)\in R_X\}.
\end{aligned}
$$

The test is $X(S)\subseteq E_X$ and likewise on the target. Equivalently, the marked slices and the whole pencil have the **same algebra of intertwiners**. The tests are ordinary linear equations, taking coordinates over $k$ for extension data. Formation commutes with scalar extension by Frobenius stability. For related compression using adjoint algebras see [Brooksbank, Maglione and Wilson](https://arxiv.org/abs/2005.04046).

**Theorem 1.** On passing inputs the exact number of comparisons respecting the marks and all the determinant conditions, including zero, is computable in polynomial time with complete finite-field polynomial factorization. With zero returned on failed format or domain tests the function is in total $\mathsf{FUP}$, and in deterministic polynomial time for polynomially bounded characteristic. There is no restriction on the number of marks, the radical of any algebra involved, its nilpotence length, or the module multiplicities.

**Corollary 2.** The same holds for unmarked pencils admitting an intrinsic nonempty polynomial list of such tuples, computable with the same arithmetic resources. Take one source tuple and sum over the distinct possible target tuples. Each comparison has exactly one image of the source tuple. Lists over different extensions can be compared in a compositum of at most the product degree. With zero off this recognizable domain, ordinary and special-linear comparison both belong to $\mathsf{UP}\cap\mathsf{coUP}$. Section 7 gives an explicit family. Theorem 3 removes the common extension requirement, and Section 9 gives further unmarked domains and a density bound.

In particular this removes semisimplicity from [the projective generator theorem](../UnambiguousTensorComparisonBySliceAlgebras/Slices.md). Indeed if a marked $A_0$ is invertible, then $l=A_0^{-1}pA_0$, and $p$ commutes with each $A_iA_0^{-1}$. It commutes with everything they generate. If this contains every $X(s)A_0^{-1}$ the test passes. In particular, no semisimplicity test is needed in the small slice-space construction of [Finding generators, Section 1](../UnambiguousTensorComparisonBySliceAlgebras/Generators.md). Even a generating assumption is unnecessary for Theorem 1.

## 2. The parameter problem

Identify source and target coordinates, rejecting unequal dimensions. Write $B_i$ for the target slices. First solve just

$$
             P A_i L^{-1}=t_i B_i,\qquad t_i\in K^\times,
                   \qquad t_{\tau i}=t_i^q,                      \tag{1}
$$

where $\tau$ is Frobenius. The parameters are unique given the maps. Initially allow $P,L$ over $K$. We will descend the solution coset once, at the end of the parameter calculation.

We use the residual bimodule method of [the many-field argument](../TensorDeterminantsBeyondTriangularLabels/Arbitrary.md). Two features matter for uniformity in $q$. All split parameters lie in the **same** field $K$, and scalars in a larger field can be handled modulo inner actions at index at most the field degree. This avoids bounds depending on the $2$-part of $Q+1$. Large prime factors of $q-1$ remain in the final determinant equations.

Here are the arithmetic conventions. Use [integer normal forms with multipliers](https://doi.org/10.1137/0208040) for monomial constraints in $(K^\times)^r$. Include each field equation $x^{Q-1}=1$. In diagonal coordinates a nonempty coset has equations $x_i^{a_i}=b_i$ with $a_i\mid Q-1$ and has size $\prod_i a_i$. Consistency is equivalent to constant one on all zero rows, since the diagonal equations are solvable over the algebraic closure and the original field equations hold. A character constant on the coset has exponents divisible by $a_i$ and its value follows from the $b_i$. Every character of the difference subgroup extends to the ambient product by the same coordinates. This permits restriction, comparison and extension of weights without generators. A character sum constant on a coset is evaluated by retaining only terms with trivial restricted character, by orthogonality. Exponents can always be reduced modulo $Q-1$.

Choose a polynomial cutoff exceeding $[K:k]$ and all dimensions of the algebras, modules and simple factors in the following split calculation. For instance one can use $(2+[K:k]+\dim_K D+\dim_K M)^6$ with $D,M$ below. Split each multiplicative parameter group into the part supported on primes at most the cutoff, called smooth here, and the remaining part, called large. Trial division determines the smooth orders. On each smooth prime power, a generator is obtained by factoring the prime cyclotomic polynomial and successively extracting roots of that prime degree until the full order is reached. Exponents are read one digit at a time by testing the prime-order possibilities after powering. Thus smooth cosets have explicit bases and generators in fixed cyclic coordinates. Large cosets stay in monomial form. Coprimality splits every subgroup and every coset. No factorization of the remaining orders is used.

For algebra computations we use [Rónyai's finite algebra methods](https://doi.org/10.1016/S0747-7171%2808%2980017-X) and the explicit construction of matrix units with polynomial factorization in [Projective generators, Section 2](../UnambiguousTensorComparisonBySliceAlgebras/Slices.md). To recall a uniform radical test for a finite algebra $R$ in characteristic $p$, take $p^b\ge\dim R$ and use the map $x\mapsto x^{p^b}$ modulo the commutator **space**. It is additive and Frobenius semilinear by cyclic rotation of words, iterating the $p$-power operation which also kills commutators modulo that space. Its kernel contains the radical. The radical consists exactly of those $x$ for which every $xy$ lies in that kernel. In the semisimple quotient the component matrix traces of $(xy)^{p^b}$ are the $p^b$-powers of traces of $xy$, and the matrix trace pairings are nondegenerate. This proves the test by linear equations. Sections of the semisimple quotient lift successively modulo radical powers by linear multiplicativity equations, soluble by separability. Equivariance under a prime-to-characteristic group can be imposed by averaging each affine solution space, implemented by weight projections for a split group. See [the split calculation, Section 2](../TensorDeterminantsBeyondTriangularLabels/Torus.md) for the lifting equations.

A useful unit test is as follows. In a finite algebra $D$ acting on a bimodule, the linear solution space of $u a=b u$, if it contains a geometric unit, is geometrically that unit times the centralizer algebra of $a$. It has a rational unit, found by taking a generator of this right module. Indeed modulo the radical of the centralizer it is a copy of the regular module, as can be checked after scalar extension by dimensions at central idempotents. Choose such a generator by matrix units and lift it. Nilpotence gives generation, and over the closure every generator is a unit. In a test without prior existence, check these dimensions and the resulting unit, rejecting on failure. This is also the descent argument of [Descent, Section 2.3](../TensorDeterminantsBeyondTriangularLabels/Descent.md).

## 3. Split transport

Use the split algebra and bimodule

$$
 D=\operatorname{End}_K(U_K)\times\operatorname{End}_K(V_K),\qquad
 M=\bigoplus_i\operatorname{Hom}_K(U_K,V_K)
$$

with left action at $V$ and right action at $U$. Write $\theta(t)$ for the diagonal action multiplying slot $i$ by $t_i$. For $u=(L,P)$ the task is $uAu^{-1}=\theta(t)B$.

Maintain a comparison coset of pairs $(t,u)$, containing all actual solutions. Its source group projects to $H_s\times H_\ell$ on the parameters, with kernel $R^\times$ for a unital subalgebra $R\subseteq D$. Record the following.

* The projected comparison coset is $(t_s^0H_s)\times C$, where $C$ is a large coset with difference group $H_\ell$. At parameters $t_s^0 t$, $t\in C$, use representatives $P_0\rho(t)$ in $D^\times$, with $\rho$ a split representation of the full large parameter product by weights, lifting $H_\ell$ on restriction. Store arbitrary lifts of the smooth generators. They need not commute with one another.
* A residual space $N\subseteq M$ is an $R$-bimodule. Each source pair $(h,u)$ normalizes $R$ by $u$ and acts on $M$ by $U_{h,u}=\theta(h)^{-1}\operatorname{Ad}(u)$ preserving $N$ and fixing $A$ modulo $N$. Here $\operatorname{Ad}(u)x=u x u^{-1}$. Every comparison pair has $u^{-1}\theta(t)B u-A\in N$. Also $[R,A]\subseteq N$ and $R$ contains the full centralizer of $A$.

Initially take the parameter conditions of (1), all units, $R=D$, $N=M$, and identity lifts. The rules also permit a prior monomial parameter coset.

Write $J=\operatorname{rad} R$ and choose a section $S$ of $R/J$. The letter $S$ in the transport calculation refers to this section, distinct from the slice domain. We normalize $\rho(H_\ell)$ to centralize this section and have determinant one on every total geometric multiplicity space of $\operatorname{gr}_J(U_K\oplus V_K)$. Here are the details. Use an invariant section as in Section 2. Large primes cannot permute the geometric matrix factors. On a factor of size $a$, the inner implementing matrices have unique lifts of determinant one and exponent dividing the large exponent $m_\ell$. Indeed scale to have $m_\ell$-th power one, then correct the determinant in $\mu_{m_\ell}$ using $\gcd(a,m_\ell)=1$. Scalar commutators have orders dividing both $a$ and $m_\ell$, so the lifts commute and form a representation. They are computed from the relative weights on the corners between primitive central projections of the fixed algebra. These projections are the simultaneous eigenspace projectors, since the fixed algebra is their full block centralizer. If the relative weights are $\chi_i/\chi_j$ and block sizes $a_j$, then $\chi_i^a=\prod_j(\chi_i/\chi_j)^{a_j}$. Invert $a$ modulo $m_\ell$. The construction descends to each factor field by uniqueness.

Divide out the resulting section units. Now the lift acts on each graded isotypic part as identity on the simple module times a map on its total multiplicity space. Correct its determinant by a central character in the section, again using coprimality. These operations multiply the old representation on $H_\ell$ by $s(h)^{-1}$ with $s$ valued in the section and commuting with the old large action. Extend $s$ and the new representation $\rho'$ to the full large product by the same restricted weight projectors. Then $\rho(t)s(t)^{-1}\rho'(t)^{-1}$ is constant on $C$ by substitution of $th$ for $t$. Absorb its forced value in $P_0$. This preserves the comparison coset.

Each smooth lift $w$ may now be made to commute with the entire large representation. On $H_\ell$ the two lifts $w\rho(h)w^{-1}$ and $\rho(h)$ differ by an element of $R^\times$. On the graded module both centralize $R/J$ and have determinant one on the multiplicities, since $w$ transports simple and multiplicity spaces by tensor products. Their quotient is therefore scalar on each isotypic part and its order divides both the multiplicity and $m_\ell$. Thus the quotient is in $1+J$. Average $w\rho(h)w^{-1}\rho(h)^{-1}$ over $H_\ell$. This yields an intertwiner $v\in1+J$ by the change of summation variable, and $v^{-1}w$ commutes with $\rho(H_\ell)$. Extension with the same projectors gives commutation on the entire large product.

If $N\ne0$, choose a simple quotient $Z=N/N'$ for the two $R$ actions and the source actions $U$. First kill $JN+NJ$, which leaves a nonzero quotient by nilpotence. Use the algebra generated by the two section actions, smooth lifts with their parameters, and large weight projectors, taking a simple quotient by radical and matrix units. Thus $J$ kills $Z$ on both sides. On $Z$ the large action commutes with the others and is split, hence is one scalar character $\psi$, extended to the full large product.

Write brackets for quotient projection on $N$, extended linearly to $M$ when expanding sums. The derivation $d(r)=[rA-Ar]$ has $d(J)$ an invariant subbimodule by the derivation rule and $U(A)-A\in N$. In particular $d(J)$ is zero or all of $Z$.

When $d(J)=Z$, any discrepancy can be corrected by $1+j$ with $j\in J$. To record the representatives, take $A_0$ the large-action average of $A$ and $B_t=(P_0\rho(t))^{-1}\theta(t_s^0 t)B P_0\rho(t)$. Then $A-A_0,B_t-A_0\in N$. Choose a large-equivariant linear section $j$ of $d|_J$, possible by weights. Put
$$
 u_A=1-j([A-A_0]),\qquad u_B(t)=1-j([B_t-A_0]).
$$
Conjugation by these units sends the respective vectors to $A_0$ modulo $N'$, since $J$ kills $Z$. Replace the base family by $P_0\rho(t)u_B(t)^{-1}u_A$. This is symbolic in the required form because $\rho(t)u_B(t)\rho(t)^{-1}$ is constant on $C$ by equivariance. Its value is forced before inversion, and the new representation is $u_A^{-1}\rho u_A$. Correct each smooth generator separately by the same linear equation for the source comparison. Parameters are unchanged.

When $d(J)=0$, separability of $S$ gives $a\in Z$ with $d(r)=ra-ar$. Choose it also satisfying
$$
                   U(a)-a=[U(A)-A]                               \tag{2}
$$
for every source action. Indeed the difference is central for the two $S$ actions by the derivation equation. It is a cocycle vanishing on $R^\times$, which acts trivially on the central vectors. It thus factors through the prime-to-characteristic parameter group. Averaging the cocycle makes it a coboundary, so one may adjust $a$ by a central vector. Compute such $a$ by linear equations on smooth generators and coefficients of large characters.

For a candidate $(x,p)$ put $b_p=a+[p^{-1}\theta(x)B p-A]$. Right multiplication by a source pair changes this to $U^{-1}b_p$ by (2). At the base family this gives $b_p=\psi(t)^{-1} b$ with $b$ constant by forced evaluation. For a smooth shift $h$ and lift $w$ the remaining test on $Z$ is
$$
           s a s^{-1}=\psi(t)^{-1} U_{h,w}^{-1} b,\qquad s\in S^\times .
                                                                   \tag{3}
$$

## 4. A scalar test of index bounded by dimension

Use the [vertex lemma](../TensorDeterminantsBeyondTriangularLabels/Vertex.md) on the smooth lifts, with faithful space $U_K\oplus V_K$. Its input conditions follow from the source group and the choice of $Z$. It gives a subgroup of $H_s$ of index at most $(\dim U+\dim V)^6$ whose generators $g_i$ have adjusted actions equal to scalars $\lambda_i$ in the finite field $F$ commuting with all the actions on $Z$. They have smooth order. The lemma works unchanged over varying $K$. Its index proof fixes representatives of at most two joint orbits of incident geometric vertices under Frobenius and the abelian group. On a multiplicity space of dimension $b_v$ the radical of the scalar commutator pairing has index at most $b_v^2$, by linear independence of the distinct commutator eigencharacters in the endomorphism algebra. Adjusting the lifts on this radical uses only matrix units, orbit transport and a semilinear fixed-vector equation on a line, solved by linear equations over $K$. The last order adjustment uses powering by coprime projections. These are precisely the operations of Sections 2–5 of that lemma, independent of the field size.

Take one transversal element $h_0$ and put $b'=U_{h_0,w_0}^{-1} b$. For shifts $h_0\prod_i g_i^{j_i}$ the extra inverse multiplier is $(\prod_i\lambda_i^{j_i})^{-1}$. Allow exponents modulo $\operatorname{lcm}(\operatorname{ord} g_i,\operatorname{ord}\lambda_i)$. Write
$$
       \Lambda=\langle\lambda_i\rangle,\qquad
       B_0=\langle\lambda_i^{\operatorname{ord} g_i}\rangle.
$$
Every member of $B_0$ acts by an inner bimodule map, since its defining words have trivial parameter. Such scalars can be absorbed by $s$. Crucially,
$$
 \left|\Lambda / \big(\Lambda\cap (K^\times B_0)\big)\right|
                       \ \mid\ \gcd(Q-1,[F:K]).                   \tag{4}
$$
Indeed this cyclic quotient has exponent dividing $Q-1$ because each $g_i$ has that exponent bound. Its order also divides $(Q^{[F:K]}-1)/(Q-1)$ by embedding in $F^\times/(K^\times B_0)$. Reducing this geometric sum modulo $Q-1$ proves (4), including at the prime two.

Enumerate these at most $\dim_K Z$ classes by smooth coordinates, with representatives $\lambda_0$. Impose
$$
              \prod_i\lambda_i^{j_i}=\lambda_0 c w,\qquad
          c\in (K^\times)_{\rm smooth},\quad w\in B_0 .
$$
These are linear congruences in smooth coordinates in $F$, using the embedding of the smooth subgroup of $K^\times$. The only remaining test is
$$
                 s a s^{-1}=x b'',\qquad
       b''=\lambda_0^{-1} b',\qquad x=c^{-1}\psi(t)^{-1}\in K^\times .
$$
Here $b''$ is a vector over $K$ because $F$ acts by $K$-linear operators.


For completeness the scalar test returns either all of $K^\times$ or a polynomial list. Take one nonzero minor of generic rank of the polynomial matrix $s\mapsto sa-x b''s$ on $S$, using one at rank zero. Test a nonzero point off its zeros, using an extension large enough, by the unit test of Section 2. If a geometric unit exists at **any** point of generic rank it persists on an open set by solving for pivot coordinates with free coordinates fixed. The geometric scalar set is empty or a multiplicative coset by composition, and a coset containing a nonempty open set is the full multiplicative group since any two translates of that open set meet. Units descend at each rational parameter. Hence success gives every scalar, and on failure we need only factor the minor and test its nonzero $K$-roots. Its degree is at most $\dim S$. This is the pencil argument of [the cyclic calculation, Section 5](../TensorDeterminantsBeyondTriangularLabels/Smooth.md).

A specified scalar separates into a smooth congruence on $c$ and a large monomial equation on $t$. In the all-scalar case there is no extra condition. Project the smooth congruences to the smooth parameter group. There are only polynomially many resulting products of cosets. These are alternatives at one layer only.

Indeed refining a comparison coset to equality modulo $N'$ gives either emptiness or one coset, since $N'$ is invariant under all the old source pairs. Its projected parameter coset is a product across the coprime parts. To merge the smooth alternatives take one base and generate by their subgroups and differences of their representatives. For the large part, fix this feasible smooth base and its old relative lift $w_*$. At this fixed smooth shift use the [split large-prime transport theorem, Sections 1–3](../TensorDeterminantsBeyondTriangularLabels/Torus.md) on (3) with algebra $S$, bimodule $Z$, and the split action by $\psi^{-1}$. It returns the entire feasible large coset $C'$ and a family $s_0\delta(t)$, with $\delta$ a weight representation. This is a separate large-only calculation. It uses only Section 2 arithmetic and algebra, linear equations and the unit test. In particular the exponent inverted in its nonnilpotent semilinear case is a characteristic-polynomial index times a center automorphism order, both bounded by $\dim S$. The cutoff above suffices. This call has no smooth-group recursion.

Lift these section units in $R$. The new base family is $P_0\rho(t)w_*s_0\delta(t)$. On the difference group of $C'$ use the large lift $\rho(h)\delta(h)$, a representation since $\rho(h)$ centralizes the section. Extend it by weights to $\rho'$. The product
$$
                 \rho(t)w_*s_0\delta(t)\rho'(t)^{-1}
$$
is constant on $C'$ by substitution, so again the base has the required form. For each new smooth generator choose an old lift and solve the fixed unit equation (3) for the source at large parameter one, possible by the product description of the subgroup.

In both cases of Section 3 the new algebra is
$$
                  R'=\{r\in R\mid rA-Ar\in N'\}.
$$
It is a subalgebra by the bimodule rule, with units exactly the new kernel. Each surviving source lift normalizes it by the defining commutator equation and invariance of $N'$. The chosen base representatives and lifts thus describe the entire refined coset. Replace $N$ by $N'$ and normalize again. The dimension decreases strictly and all data are kept in the original ambient spaces. At each step representations are compressed by equal characters into orthogonal projectors. Only bounded products of these lists occur before recompression, and any moving inverse above is either a weight representation or taken after evaluation of a constant. Smooth generators are recomputed in fixed cyclic coordinates. Thus the procedure is polynomial.

At termination we have every solution of (1) over $K$ in the two matrix modes, with exactly the claimed projected coset. The kernel algebra is $(R_X)_K$ because equality on all slots means precisely the intertwiner equations.

## 5. Rational maps without choosing a large parameter

For any allowed $t$ in (1) the linear equations for $L,P$ are defined over $k$ as a system, since Frobenius permutes the equations. A unit over $K$ gives one over $k$ by Section 2. In particular compute a rational lift of every final smooth generator using the homogeneous problem. We also require a symbolic rational base on the final large coset $C$.

Write $R=R_X$ over $k$. The full linear solution spaces at $t_s^0 t$, $t\in C$, are
$$
                    \mathcal L_t=P_0\rho(t)R_K .
$$
Each is rational. We give details of the descent, following [Descent, Section 2](../TensorDeterminantsBeyondTriangularLabels/Descent.md). First normalize $\rho$ on $H_\ell$ as in Section 3. For $\sigma$ the $q$-Frobenius on $K$, comparing the unit parts at $t$ and $th$ by inverting the former gives the rational right coset $\rho(h)R_K^\times$. Hence $\sigma(\rho(h))\rho(h)^{-1}$ lies in $R_K^\times$. The graded determinant argument of Section 3 puts it in $1+J_K$, where $J=\operatorname{rad}R$. The radical commutes with this base change by separability.

Suppose the discrepancy is in $1+J_K^i$. Write its additive class as $c_h\in J_K^i/J_K^{i+1}$. For the conjugation action by $\rho(h)$ this gives
$$
        c_{hg}=c_h+h c_g,\qquad c_h=z-hz,\qquad
        z=|H_\ell|^{-1}\sum_g c_g .
$$
Compute the average by weights. The trace to $k$ of each $c_h$ is zero by telescoping the Frobenius discrepancies, so the trace of $z$ is zero. Solve $\sigma(y)-y=-z$ by linear equations, possible by the trace identity over finite fields. Conjugate $\rho$ by $1+y$ using any lift of $y$. On this layer the action commutes with $\sigma$, and the change to $c_h$ is $(1-h)(\sigma(y)-y)$, clearing the discrepancy. This preserves the lift cosets on $H_\ell$. Repetition gives a rational representation on $H_\ell$.

Extend this representation to the full large product rationally. A restricted weight with Frobenius orbit length $d$ has $d\mid [K:k]$. Extend it first as a monomial, then project to the part of the large exponent dividing $q^d-1$. This projection preserves the restricted weight and can use a Chinese remainder exponent, since every prime involved exceeds $[K:k]$ and the quotient $(Q-1)/(q^d-1)$ is coprime to this part. Extend conjugate weights by conjugation, keeping the same projectors. Call the result $\rho_0$.

The subspace $\mathcal L_t\rho_0(t)^{-1}$ is constant on $C$ because the lifts on $H_\ell$ have the original right cosets and normalize $R_K$. It is rational. To find it expand $P_0\rho(t)r\rho_0(t)^{-1}$ using the original family and a basis $r$ of $R_K$, grouping equal restricted characters and dividing each group by one extending character. The resulting forced coefficients span the constant space by orthogonality, since the original vectors at all parameters span it. Take its rational part by linear equations. Geometrically this space is a unit times a conjugate of $R$, so Section 2 applied with its right idealizer gives a rational unit $P_*$. Thus
$$
                    P_*\rho_0(t)\qquad(t\in C)                  \tag{5}
$$
is a rational base family. The construction works in the block algebra $D$ throughout. In particular $\det P$ and $\det L$ of this family are known constants times monomials, by multiplying the weights with their block multiplicities.


## 6. Recovering every other slice and counting

For a pair of maps write $p\cdot z=P z L^{-1}$. A comparison on the marks conjugates $R_X$ onto $R_Y$ and hence sends $E_X$ isomorphically onto $E_Y$. Every unit of $R_X$ fixes $E_X$ pointwise. Consequently the action on this space is **independent of the choice of lift**. In particular the source parameter group $H_s\times H_\ell$ acts linearly on $E_X$. Its exponent divides $Q-1$, so over $K$ it has a simultaneous weight basis $e_j$. Compute it by refining eigenspaces of the explicit smooth generators and restricting the weight projectors of the large action in (5). The smooth generators commute on this space even when their lifts do not commute. Write $\chi_j$ for the smooth characters, and extend the large characters to monomials $\eta_j$ by Section 2.

For each $j$ form the vector
$$
               f_j=\eta_j(t)^{-1}\big(P_*\rho_0(t)\cdot e_j\big).
$$
It is constant on $C$ and available by forced evaluation. The $f_j$ form a basis of $(E_Y)_K$, since at every allowed $t$ they are nonzero scalar multiples of the images of a basis. At parameter $t_s^0 h t$ the induced map in these bases is diagonal with entries
$$
                     z_j=\chi_j(h)\eta_j(t).
$$
Write $M_X,M_Y$ for the matrices of the **whole** pencils in these respective bases. This is where the linear test of Section 1 enters. The first independent rows in fixed order must have the same indices $I$ on both sides. Put $C_X=M_X[I,:]$, $C_Y=M_Y[I,:]$. The precise conditions and determinant are
$$
 \operatorname{diag}(z) M_X C_X^{-1}
                =M_Y C_Y^{-1}\operatorname{diag}(z_I),\qquad
 \det G=\frac{\det C_X}{\det C_Y}\prod_{i\in I}z_i .
$$
Indeed the selected rows solve uniquely for $G$. The resulting $G$ is rational by injectivity and rationality of the pencils and lifts. Check all zero patterns, leaving only monomial equations.

Here are details ensuring that the count includes no redundancy. Take cyclic coordinates for $H_s$ using integer normal forms, with generators $h_j$ of orders $m_j$. Take rational lifts $u_j$. Allow exponents $e_j'$ modulo
$$
                l_j=\operatorname{lcm}(m_j,\operatorname{ord}(\det((u_j)_U)),
                                            \operatorname{ord}(\det((u_j)_V))).
$$
For this formula first project each $u_j$ to the smooth part of its order by powering. Use the order of the product of the two general linear groups as a multiple and a Chinese remainder exponent equal to one on its smooth part and zero on the rest. The projected element still lifts $h_j$, since $m_j$ is smooth. The $l_j$ now divide $Q-1$ and are smooth. Each exponent is encoded by one variable in $\mu_{l_j}$ using a smooth generator. Thus the determinants of the lifted powers and the values of the $\chi_i$ are monomials, by smooth coordinates. One may take the product of the lifts in any one fixed order. In particular one uses only the determinant of each lift, and no common eigenbasis for those lifts is assumed.

Write $R_X/J=\prod_i M_{a_i}(k_i)$. On $\operatorname{gr}_J U$ and $\operatorname{gr}_J V$ let the total multiplicities of factor $i$ be $b_{Ui},b_{Vi}$. Introduce one variable $v_i\in k^\times$ per factor. It is the norm of the determinant of the corresponding quotient unit. The two determinant contributions of the right kernel are
$$
                      \prod_i v_i^{b_{Ui}},\qquad
                      \prod_i v_i^{b_{Vi}} .
$$
This follows on the layers by the matrix model, and $1+J$ is unipotent. Each tuple of norm variables has exactly
$$
             q^{\dim_k J}\prod_i\frac{|\mathrm{GL}_{a_i}(k_i)|}{q-1}
$$
preimages, by norm surjectivity and lifting modulo a nilpotent ideal.

Multiply the kernel contributions by the corresponding determinants of (5) and the smooth lifts. Include the requested equations, the whole-pencil equations, the large coset equations and all variable order equations. Count the solutions by Section 2. Multiply by the kernel preimage count and divide by $\prod_j(l_j/m_j)$. Indeed every parameter has exactly this many smooth descriptions. For each such description any fixed comparison over the parameter determines one and only one right kernel unit. Conversely each counted comparison on the whole pencil determines its parameters by (1), including when the marks are dependent. This proves the exact count.

Complete sorted lists of monic irreducible factors with multiplicities have a unique transcript verified by multiplication and the finite-field irreducibility test. Use deterministic rules for bases, field embeddings, projections and any subsequent choices. Polynomial factoring in polynomially bounded characteristic may use the prime-field fixed-space algorithm, as in [Selection, Section 4](../TensorStabilizersByFlagsAndWeights/Selection.md). Thus every input, including rejected formats and zero counts, has one completed computation. Testing the answer for zero or positivity proves the two decision containments. This concludes Theorem 1.

## 7. Unmarked examples over every finite field

An intrinsic test can leave an arbitrarily large slice subspace without individually recognized lines. Solve the linear equations
$$
              A X(s)-X(s)B=X(Hs).
$$
Require the algebra generated by the $H$ to be commutative and split semisimple, tested by commutation and split squarefree minimal polynomials of a basis. Use the one-dimensional simultaneous eigenspaces, retaining all ordered triples of distinct such lines that pass Section 1. Require a nonempty list. Conjugation transports the equations, so the list is intrinsic. There are polynomially many triples. Larger eigenspaces need no rank analysis.

Here is a family where the larger eigenspace, radical length and multiplicities all grow. In characteristic $p$ choose $a\ge3$ with $p\nmid a(1-2a)$, for instance $3$ except in characteristics $3,5$ where one takes $4$. Choose $r\ge2$, put $D_i=a+ip$ for $0\le i<r$, and take $n>2D_{r-1}$. Use
$$
        C=k[x,y]/(x^n,y^n),\qquad
        W=\langle 1,x,y,\ x^{D_i}y^{D_i}\ (0\le i<r)\rangle_k .
$$
Let the pencil act by multiplication by $W$ on a module consisting of at least one copy of $C$ and any number of copies of any quotients of $C$ by monomial ideals. The regular copy makes the representation faithful. The slice algebra $C$ has radical length $2n-1$. The module can contain arbitrary multiplicities of the regular summand together with nonfree quotients of growing length.

Identify elements of $C$ with their multiplication matrices. Write $w=A-B\in W$, and $z_x=[A,x]+xw,\ z_y=[A,y]+yw$, both in $W$. The equation at $x^a y^a$ gives
$$
        a x^{a-1} y^a z_x+a x^a y^{a-1} z_y+
                     (1-2a)x^a y^a w\in W .
$$
No terms are truncated. The constant terms of $z_x,z_y$ and their cross terms in $y,x$ give four distinct off-diagonal exponents. Their high monomials give pairs $(a+D_i-1,a+D_i)$ and their reversals. The linear terms of $w$ give $(a+1,a)$ and its reversal. All these pairs are distinct and outside the support of $W$. The high terms of $w$ give $(a+D_i,a+D_i)$, outside the support since $a\not\equiv0\bmod p$. Therefore $w$ is scalar, $z_x\in kx$, $z_y\in ky$.

The derivation rule now gives exactly the span of identity and the two degree operators on $W$ as the possible $H$. Both degree operators are realized by commutators using the monomial bases of the summands. Their joint degree labels are $(0,0),(1,0),(0,1),(a,a)$ in $k^2$, pairwise distinct. The first three lines are recognized and the last eigenspace has dimension $r$. The three recognized slices generate the normalized algebra and pass Section 1. This proves the asserted unmarked conclusion on a family with no fixed bound on the dimension left outside the marked span.

The theorem requires enough identifiable directions to control the intertwiners on the entire pencil. It supplies no such list on arbitrary inputs.


## 8. Removing the common splitting-field requirement

**Theorem 3.** Theorem 1 and Corollary 2 still hold when the projective marks are given in separate Frobenius orbits over fields $K_i/k$ of individually polynomial degrees. Their least common extension degree is unrestricted. Give one representative per orbit and a proposed Frobenius-compatible identification with the corresponding target orbit. The marked directions need neither span the slice space nor split in any field of polynomial degree.

The point of a second proof for this version is that a row basis of Section 6 might otherwise have entries from many unrelated fields in the same determinant.

### 8.1. Parameter transport over the ground field

For each orbit use the field of definition of its normalized representative, detected by Frobenius. Its length is $[K_i:k]$. Use the single rational bimodule
$$
 M=\bigoplus_i\big(\operatorname{Hom}_k(U,V)\otimes_k K_i\big)
$$
with $D=\operatorname{End}_k(U)\times\operatorname{End}_k(V)$ and parameter group $\prod_i K_i^\times$ acting by field multiplication in the summands. Thus one equation per representative imposes all its conjugates. The kernel algebra on the source is exactly $R_X$.

We detail how to implement Sections 3–5 rationally, using [the many-field proof, Sections 1–5](../TensorDeterminantsBeyondTriangularLabels/Arbitrary.md) with the following uniform choices. Use a single polynomial cutoff larger than all the dimensions and individual degrees of the main and local split problems. Such a bound can be chosen in advance. The local fields below have degree at most $\dim_k M$, and the local split problems use scalar extensions of subquotients of $D,M$, with regular modules allowed. The split procedure does not call the rational procedure. Raising the sum of the initial dimensions and degrees plus two to power twelve suffices. The cutoff need not exceed $q$.

For clarity we spell out the parameter bookkeeping from [Descent, Section 1](../TensorDeterminantsBeyondTriangularLabels/Descent.md) in this range. Use compatible finite-field models for individual degrees and bounded products thereof. At a large prime $\ell$ dividing $q^d-1$, write $r=\operatorname{ord}_\ell(q)$. Its valuation in $q^d-1$ is already its valuation in $q^r-1$, since the intervening geometric sum is $d/r$ modulo $\ell$ and $\ell>d$. Consequently the large parts $M_r$ of $\Phi_r(q)$, for $r$ dividing one of the field degrees, are pairwise coprime. Here $\Phi_r$ is the cyclotomic polynomial. They include $r=1$. The large parameter group splits into products of powers of $\mu_{M_r}$, by Chinese remainder projections in the individual fields. Each part is handled in degree $r$. A nontrivial character on any subgroup of such a part has Frobenius orbit length exactly $r$. Hence extending characters separately on each part by Section 2, with trivial extension for a trivial restriction, preserves orbit lengths. For a rational representation the nonzero weight projectors come in orbits of length at most the dimension. Grouping equal restricted weights and taking forced coefficients can be done in individual orbit fields. When multiplying boundedly many lists one first sums Frobenius-conjugate contributions fixing a given resulting weight. Each such orbit sum already lies in the resulting weight field, so different tuple fields are never combined all at once.

Smooth groups are kept in abstract cyclic coordinates with explicit field entries for each generator. To evaluate any homomorphism from them to a specified smooth subgroup of a field, compute the images of those generators and their exponents in that field. Thus congruence calculations require no simultaneous primitive root in many fields.

Run Section 3 over $k$ with these rational weight operations. In normalization, geometric matrix factors and one or two projectors at a time suffice for the relative-character calculation, as in [Descent, Section 2.1](../TensorDeterminantsBeyondTriangularLabels/Descent.md). A rational invariant quotient is obtained by the acting algebra using the rational algebra of the large weights in place of the individual geometric projectors. Over the closure that algebra consists of arbitrary scalars on distinct weight spaces by orthogonality. Rationally it is a product of their orbit fields. The calculation with $d(J)$, the smooth corrections and (2) therefore applies verbatim with rational linear maps.

On the simple quotient $Z$ the large action now lies in the commuting field $F$ of Section 4 by Schur's lemma. It gives $\psi\colon H_\ell\to F^\times$, extendible to the full large product with values still in $F^\times$ by the orbit-length rule. The vertex lemma applies to the smooth group, with the commuting large action included. After the polynomial transversal of that lemma, equation (3) is just
$$
                 s a s^{-1}=x b',\qquad
       x=\psi(t)^{-1}\prod_i\lambda_i^{-j_i}\in F^\times .
$$
Here the smooth generator orders may come from different fields. To solve for $x$, first allow **all** of $F^\times$ and extend $S,Z$ from $k$ to $F$. The multiplication action on $Z$ splits into Frobenius powers of $x$. Apply the split algorithm of Sections 3–4, with $F$ playing the role of $K$, to this one variable with these weights. The algorithm there allows any split monomial action commuting with both bimodule actions and a faithful module for its ambient algebra, here the regular module of $S_F$. In particular (4) in that call uses only generator orders dividing $|F|-1$. A unit at fixed $x$ descends by Section 2 because the original scalar multiplication on $Z$ is a rational operator. Pull the returned scalar coset back by the formula for $x$. Use smooth congruences on the $j_i$ and monomial constraints on the large parts. Only parts with $r\mid [F:k]$ can be active in $\psi$.

Merge as in Section 4. At the chosen smooth base the new local family for large parameters is obtained on these active parts by the split large-prime theorem over $F$ and descended by Section 5, in the regular representation of $S$. The active parts are split over $F$, and the family is rational at each parameter by the fixed equation. Extend the resulting characters trivially on unused parts. This is precisely the local splitting step of [Descent, Section 3](../TensorDeterminantsBeyondTriangularLabels/Descent.md). The other updates are the constant products from Sections 3–4. Thus at termination we have a rational family (5) and smooth lifts directly over $k$.

### 8.2. Testing the entire pencil by a commutative algebra

Let $\mathcal A\subseteq\operatorname{End}_k(E_X)$ be the algebra of the source action of $H_s\times H_\ell$ on $E_X$. Compute it from the smooth generator actions and the rational algebra of the large weight projectors. As in Section 6 these actions commute and have prime-to-characteristic orders. Thus $\mathcal A$ is a product of fields, computed by splitting the reduced commutative algebra. Write $\chi(h)\in\mathcal A^\times$ for the smooth action and extend the large action to $\eta(t)\in\mathcal A^\times$ by the orbit-length rule in Section 8.1. The map
$$
      T_0=\big(z\mapsto P_*\rho_0(t)\cdot z\big)\,\eta(t)^{-1}
                      \colon E_X\longrightarrow E_Y
$$
is constant on the feasible large coset by substituting $tu$ with $u\in H_\ell$. Forced coefficients compute it over $k$. It is an isomorphism.

Put $W=X(S)$ and $W'=T_0^{-1}Y(S_Y)$ using the target slice domain $S_Y$. Compute by linear equations
$$
 \mathcal B=\{b\in\mathcal A\mid bW\subseteq W\},\qquad
 \mathcal L=\{a\in\mathcal A\mid aW\subseteq W'\}.
$$
The first is again a product of fields, being a reduced commutative algebra. If $\mathcal L$ contains a unit $a_0$ of $\mathcal A$, then $a_0W=W'$ by dimensions and $\mathcal L=a_0\mathcal B$. Thus to find such a unit or prove absence, require the parts of $\mathcal L$ at the field factors of $\mathcal B$ to be one-dimensional over their fields, take any generator in each part and test their sum for invertibility in $\mathcal A$. When a unit exists every generator passes.

The whole remaining condition on the parameters is exactly
$$
                  \chi(h)\eta(t)=a_0 b,\qquad b\in\mathcal B^\times .
$$
The auxiliary $b$ is unique for each successful parameter. In each factor field of $\mathcal A$ the map from $\mathcal B$ is one field embedding from a single factor. Hence these are smooth congruences and large monomial equations. Let $G_0$ be the known rational map determined by $Y G_0=T_0 a_0 X$. For $\mathcal B=\prod_i B_i$, and $d_i$ the dimension of the corresponding part of $W$ over $B_i$, the missing determinant is
$$
                    \det G=\det G_0\prod_i N_{B_i/k}(b_i)^{d_i}.
$$
Thus no determinant of a matrix with rows from different extension fields is needed.

Finally include the two kernel determinants and count as in Section 6. In this version smooth exponent variables are ordinary cyclic coordinates with congruences, since a common field need not contain all their orders. Large determinant characters of (5) are products of the weights with their block multiplicities. Their values are rational, so only the $r=1$ part survives. Norms are given by known powers. Splitting all variables and constraints across the coprime parts therefore gives the same exact count with the same corrections for redundant smooth descriptions. This proves Theorem 3.


## 9. Two more unmarked domains

### A socle test

One may drop the split semisimplicity test of Section 7 when looking for marks. Compute the algebra $C$ generated by the same projected infinitesimal operators $H$. Use the subspace killed by $\operatorname{rad} C$, a semisimple $C$-module. In its decomposition over $k$, take every field factor of $C/\operatorname{rad} C$ acting with multiplicity one. After extension to the factor field its geometric primitive idempotents give a Frobenius orbit of lines, one per embedding. The lines are intrinsic as a collection because conjugation preserves the radical, the subspace, and the geometric central projections. Their total number is at most $\dim S$.

For a fixed positive integer $b$ try all ordered lists of at most $b$ distinct such orbits and a choice of starting line in each. Expand each in Frobenius order. The number of tuples is polynomial and every comparison transports this family. Keep tuples passing Section 1 and require at least one. Corollary 2 gives the full comparison counts on this domain. No hypotheses on the remaining simple factors or layers of $C$ are used.

### Rectangular pencils with few slices

Fix $c\ge1$ and $d>0$. Take dimensions $a=\dim U$, $b=\dim V$, $m=\dim S$ with $\max(a/b,b/a)\le c$. Put $t=\lceil 4c\rceil+1$. Assume $m\ge t$ and $q^m\le(2+N)^d$ for dense input length $N$. Try all ordered $t$-tuples of distinct rational projective lines and require injectivity and a passing tuple in Section 1. Recognition and both exact counts are deterministic polynomial time since the field size is polynomial.

**Proposition 4.** A uniformly random pencil of this format fails the test with probability at most
$$
       q^{m-ab}+q^{a^2+b^2-tab/2}
                     +(a+1)(b+1)\,q^{1-\min(a,b)} .
$$
In particular the two last terms are exponentially small in $\min(a,b)$ at bounded aspect ratio. This concerns an explicit source test against arbitrary targets.

**Proof.** Noninjectivity costs at most $q^{m-ab}$ by a union bound. Use the first $t$ coordinate lines. It suffices for their common intertwiner algebra to consist of the scalar pairs. For fixed endomorphisms $l,p$ on $U,V$, respectively, let $\delta$ be the codimension of the space of $z$ satisfying $pz=zl$. The probability of all $t$ equations is $q^{-t\delta}$.

Work geometrically to compute this codimension, unchanged by extension. Write $u_{\lambda i},v_{\lambda i}$ for numbers of Jordan blocks of eigenvalue $\lambda$ and size at least $i\ge1$ for $l,p$ respectively. The dimension of the intertwiner space is $\sum_{\lambda,i}u_{\lambda i}v_{\lambda i}$, since a pair of matching Jordan blocks contributes the smaller length and a mismatched pair contributes zero. The lists $u/a,v/b$ are probability vectors. If either has maximum at most $1/2$, their dot product is at most $1/2$. If their maxima $x,y>1/2$ occur at different positions, the dot product is at most $x(1-y)+(1-x)y\le1/2$. Thus all pairs except those with a common majority position cost at most $q^{a^2+b^2-tab/2}$ in total.

A common majority position must have $i=1$ and $\lambda\in k$, by monotonicity and Frobenius. Write $r=\operatorname{rank}(l-\lambda I)$ and $s=\operatorname{rank}(p-\lambda I)$. The dot product is at most either maximum, so $\delta\ge\max(br,as)$. At fixed $\lambda,r,s$ there are at most $q^{2ar+2bs}$ pairs by factoring matrices through their ranks. Since
$$
        2ar+2bs\le4c\max(br,as),
$$
the contribution for $(r,s)\ne(0,0)$ is at most $q^{-\min(a,b)}$ at each such choice. Sum over at most $q(a+1)(b+1)$ choices. The excluded case gives precisely scalar pairs. This proves the bound. $\square$

