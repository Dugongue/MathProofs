# Prescribed determinants for finite-field diagram isomorphisms

Let $F=\mathbb F_q$, and let $A$ be a representation of a finite quiver over $F$. The result also applies when the arrows satisfy relations. Let $E=\operatorname{End}(A)$, let $J$ be its Jacobson radical, and write

$$
E/J=\prod_{i=1}^s M_{t_i}(F_i),\qquad F_i/F\ \text{finite}.
$$

Each vertex space $V_v$ is a left $E$-module. Let $c_{vi}$ be the multiplicity of the simple module $F_i^{t_i}$ in a composition series of $V_v$, and let $C=(c_{vi})$. Fix a list of $r$ vertices at which determinants are prescribed.

**Theorem.** Over every finite extension $K/F$, the simultaneous determinant image of $\operatorname{Aut}(A_K)$ at the prescribed vertices is exactly the image of the monomial homomorphism

$$
(K^\times)^s\longrightarrow (K^\times)^r,\qquad
(z_i)_i\longmapsto \left(\prod_i z_i^{c_{vi}}\right)_v.
$$

For any two input representations and prescribed determinants in $F^\times$, the extension degrees realizing the determinant constraints are either empty or exactly the positive multiples of one integer. A deterministic polynomial-bit algorithm tests a binary-specified degree without constructing the extension. For fixed $r$ it also computes the least accepting degree, or reports that the set is empty. It uses the input representations directly, with no decomposition into indecomposable representations or factorization of their endomorphism algebras.

This statement applies directly to strict arrow isomorphisms used in fixed-slice tensor comparisons. It allows coupled determinant constraints on vertex maps with the slice change fixed. Encode quiver maps as simultaneous intertwiners of the vertex projections and the arrow matrices on the direct sum of vertex spaces. The deterministic module isomorphism algorithm either constructs a base isomorphism or decides that there is none. In the latter case the Noether–Deuring descent theorem implies the absence of any accepting extension. [Chistov–Ivanyos–Karpinski](https://theory.cs.uni-bonn.de/marek/publications/85169-cs.pdf) · [Module isomorphism descent](https://arxiv.org/abs/0902.4528)

## The determinant image

An endomorphism of a quiver representation consists of linear maps on its vertex spaces. Those maps are invertible exactly when the endomorphism is a unit of $E$. Units of $E/J$ lift to units of $E$ because $J$ is nilpotent. On a composition series of $V_v$, an element of $1+J$ acts as identity on every factor. Its determinant is therefore one.

A unit $g_i$ on the $i$-th simple factor acts on $F_i^{t_i}$. Its determinant over $F$ is $\mathrm N_{F_i/F}(\det_{F_i} g_i)$, as seen by splitting the extension into embeddings over an algebraic closure. Determinants multiply along a composition series. The norm onto a finite base field is surjective and $\det:\mathrm{GL}_{t_i}(F_i)\to F_i^\times$ is surjective. The coordinates contributed by $g_i$ are thus precisely the simultaneous powers in column $i$ of $C$.

Over $K$, the radical is $J\otimes_F K$. It is nilpotent, and its quotient is semisimple since the finite extensions $F_i/F$ are separable. Each $F_i\otimes_F K$ is a product of finite extension fields of $K$. Tensoring a composition series of $V_v$ shows that each constituent block from $i$ has multiplicity $c_{vi}$. The determinant contribution is the product of the corresponding norms to $K$, again arbitrary in $K^\times$. This gives exactly the same exponent matrix $C$ for every extension.

The columns also have an elementary interpretation in terms of the representation's indecomposable summands over an algebraic closure. For a summand type occurring with multiplicity $b$, its simple endomorphism factor is $M_b(\overline F)$ and its column lists the dimensions of one indecomposable summand at each vertex. Over $F$, Galois-conjugate columns coincide and combine via norms. The formula with composition multiplicities gives the assertion without having to choose a decomposition over an algebraic closure.

## A single divisibility condition on the extension degree

Fix a base isomorphism $h:A\to B$. Divide the prescribed determinant vector by the determinant vector of $h$ to obtain $\eta\in(F^\times)^r$. Every isomorphism over $K$ is $h$ composed with an automorphism of $A_K$. Take a Smith normal form $UCV$ with positive diagonal entries $d_1,\dots,d_j$ and remaining rows zero. Integral unimodular matrices act on tuples in $(K^\times)^r$ by taking monomials with their row exponents. Apply $U$ to $\eta$, obtaining $\xi$. The zero rows require $\xi_i=1$ for $i>j$. For $i\le j$, the remaining condition is that $\xi_i$ be a $d_i$-th power over $K$.

If $K=\mathbb F_{q^e}$, its multiplicative group is cyclic. Thus the test on coordinate $i\le j$ is

$$
\xi_i^{(q^e-1)/\gcd(q^e-1,d_i)}=1 .
$$

The exponent need only be known modulo $q-1$. Compute $q^e-1$ modulo $(q-1)d_i$, take the gcd with $d_i$, and divide by that gcd. The residue of the quotient modulo $q-1$ is unchanged by the reduction. All arithmetic then stays in the original field and in integers of polynomial bit length.

Let $u_i$ be the order of $\xi_i$ in $F^\times$. For each prime $\ell$ dividing both $u_i$ and $d_i$, the test is equivalent to

$$
v_\ell(q^e-1)\ge v_\ell(u_i)+v_\ell(d_i).
$$

For primes dividing $u_i$ but not $d_i$, the test already holds because $q-1\mid q^e-1$. At a common prime the condition is precisely that $e$ be divisible by the order of $q$ modulo $\ell^{v_\ell(u_i)+v_\ell(d_i)}$. Their least common multiple over all coordinates is the least accepting degree, with the empty least common multiple equal to one.

For fixed $r$, each $d_i$ is polynomially bounded in the sum of vertex dimensions. Indeed their product is the gcd of nonzero rank-$j$ minors, and each such minor is at most $j!$ times the entry bound raised to $j$. Thus the relevant $d_i$ can be factored by trial division in polynomial time. For a prime $\ell\mid d_i$, compute $v_\ell(u_i)$ by powering $\xi_i$ by $(q-1)/\ell^k$ for $0\le k\le v_\ell(q-1)$. The first $k$ giving a nonidentity result gives $v_\ell(u_i)=v_\ell(q-1)-k+1$. If there is no such $k$, then $v_\ell(u_i)=0$. When it is positive, $q\equiv1\pmod{\ell}$, so the order of $q$ modulo the indicated prime power is an $\ell$-power. Repeated $\ell$-th powering computes it with polynomially many bit operations.

## Computing the lattice without factoring

Compute $E$ by linear equations and $J$ by the deterministic radical algorithm for algebras of linear transformations over a finite field. This gives multiplication in $R=E/J$ and in its center $Z$ by linear algebra. The center is finite étale. Write $z=\dim_F Z$. If all vertex spaces are zero, their automorphism group is trivial and the determinant image consists of the identity tuple, so assume $z>0$. [Cohen–Ivanyos–Wales](https://doi.org/10.1016/S0022-4049(97)00010-8)

If necessary, use an auxiliary finite field extension $L/F$ with at least $z^2+1$ elements. When such an extension is needed, choose the smallest degree giving that size. Then $|L|<q(z^2+1)$ and $q<z^2+1$. This field can be constructed deterministically by testing monic polynomials of the required degree one by one for irreducibility. The candidate set is polynomially bounded in $z$.

A separating element of $Z_L$ takes distinct values at all of its $z$ geometric points. Construct one by processing a basis of $Z_L$. At a step, replace the current $\theta$ by $\theta+\lambda b$, varying $\lambda$ over $z^2+1$ distinct scalars of $L$ for the next basis element $b$. For any two distinct geometric points distinguishable by the pair $(\theta,b)$, at most one $\lambda$ makes their values equal. Some candidate thus distinguishes every pair that can be distinguished at that step. Choose a candidate of largest minimal-polynomial degree, computed by linear dependence of its powers in $Z_L$. The degree equals the number of distinct roots, since $Z_L$ is étale. Choosing a largest degree therefore realizes the common refinement of the partitions from $\theta$ and $b$. After all basis elements the resulting minimal polynomial $f$ is squarefree of degree $z$.

Compute the characteristic polynomial of multiplication by $\theta$ on $R_L$. Also lift $\theta$ to $E_L$ and compute the characteristic polynomial of the lift on each selected vertex space. Over an algebraic closure, the roots of $f$ index the geometric simple factors. At a root corresponding to a block of size $t$, the first characteristic polynomial records multiplicity $t^2$. The characteristic polynomial on vertex $v$ records multiplicity $t c_{vi}$ there, by the chosen composition series.

To recover the groups of roots with a given multiplicity in a polynomial $g$, repeatedly form $\gcd(f,g)$ and divide $g$ by that gcd. The successive gcds record the roots of multiplicities at least one, at least two, and so on. Quotients of successive gcds record the exact multiplicities. Use gcd intersections to refine the resulting partitions for $R_L$ and the chosen vertex spaces. There are at most $z$ nonempty parts throughout. In each part, take the positive square root of the multiplicity from $R_L$ and divide the vertex multiplicities by it. The resulting list is the list of columns of $C$, up to duplicate columns from geometric splittings or identical multiplicity patterns. Inserting or removing duplicates leaves the monomial image unchanged.

All computations in this construction have polynomial bit cost. The auxiliary field is used to read geometric multiplicities and is independent of the binary-specified extension degree.

## An example with a genuine extension obstruction

Over $\mathbb F_7$, take a representation of the two-arrow quiver as the direct sum of the following two:

- From dimension two to dimension one, the two coordinate row projections.
- From dimension one to dimension two, the two coordinate column inclusions.

Both summands have endomorphism ring $F$ and are nonisomorphic. The multiplicity columns are $(2,1)^{\mathsf T}$ and $(1,2)^{\mathsf T}$. The simultaneous determinant image consists of $(u^2v,uv^2)$, equivalently the pairs $(a,b)$ for which $a^2/b$ is a cube. For the base transporter from this representation to itself, prescribe $(a,b)=(1,2)$. The ratio $4$ has order three in $\mathbb F_7^\times$. It is a cube precisely over extensions with $7^e\equiv1\pmod9$, or equivalently $3\mid e$. Each determinant is individually attainable over $\mathbb F_7$, since both individual coordinate rows of the exponent matrix have greatest common divisor one.
