# Conditioning on CM coordinates by descending the Hecke tree

For [ProofAtlas v36, rank 160](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json) consider products of compact Shimura curves attached to indefinite quaternion division algebras over $\mathbb Q$, at maximal order level. We give an unconditional criterion for joint equidistribution that allows the CM field to be the **same in every coordinate**. We also give a version with arbitrary extra fields, including ramification at the same primes. This treats part of the question.

## One field

Let $x$ on a fixed such curve $Y$ have CM by $\mathcal O_f=\mathbb Z+f\mathcal O_K$ in an imaginary quadratic field $K$. Let $y$ be any finite list of other such CM points, all with field $K$, on possibly different curves. Let $(X,Z)$ be a uniform random point in the Galois orbit of $(x,y)$ over $\mathbb Q$. Put
$$
g=\gcd(f,\operatorname{lcm}_{z\in y} f_z),\qquad T=f/g,
$$
where $f_z$ is the conductor of the order of $z$ and the empty lcm is one.

**Theorem 1.** Write $m$ for probability area on $Y$. For every smooth function $\phi$ on $Y$ and every $\varepsilon>0$,
$$
\max_{z\ {\rm attained}}\big|\mathbb E[\phi(X)\mid Z=z]-m(\phi)\big|
 \ll_{Y,\phi,\varepsilon} T^{-1/2+\theta+\varepsilon}.
\tag{1}
$$
One may take $\theta=7/64$ unconditionally. Under temperedness of the unramified finite components on $\mathrm{GL}_2/\mathbb Q$ one can take $\theta=0$. The constant is independent of the field, the total conductor and the number and sizes of the observed orbits. For continuous functions the difference tends to zero uniformly as $T\to\infty$.

Consequently on a fixed product of $s$ curves, let the common field vary or stay fixed. Suppose the coordinates can be ordered so that, for every $i<s$,
$$
\frac{f_i}{\gcd(f_i,\operatorname{lcm}_{j>i}f_j)}\longrightarrow\infty.
\tag{2}
$$
If the last coordinate equidistributes, then the joint orbits equidistribute. In particular this holds if $f_s\to\infty$. This includes nested chains $f_s\mid f_{s-1}\mid\cdots\mid f_1$ with all successive ratios and $f_s$ tending to infinity. Even without large ratios between conductors, pairwise coprime conductors tending to infinity suffice. The implication follows by conditioning successively on the remaining tuple in a product test. Projection takes uniform orbit measure to uniform orbit measure by transitivity. Finite sums of products approximate every continuous test.

## 1. The independent action

Write $A_a=K^\times\backslash\mathbb A_{K,\mathrm{fin}}^\times/\widehat{\mathcal O}_a^\times$. Finite rational ideles already act trivially, since they are products of a rational number and integral units. The reciprocity law for CM points over $K$ acts through this ring class group for points of conductor $a$, via translation on the finite torus coordinate. See [Blomer, Brumley and Khayutin, §3 and §7](https://arxiv.org/abs/2212.06280) for the adelic description, and [Saia](https://arxiv.org/abs/2212.12635) for the isogeny description.

For $F=\operatorname{lcm}_{z\in y} f_z$, the image of $\widehat{\mathcal O}_F^\times$ in $A_f$ equals the image of $\widehat{\mathcal O}_g^\times$. Indeed
$$
\widehat{\mathcal O}_F^\times\widehat{\mathcal O}_f^\times=\widehat{\mathcal O}_g^\times
$$
by nesting at each prime. Reciprocity for conductor $\operatorname{lcm}(f,F)$ therefore realizes the full latter image acting on $x$ while fixing every observation. This applies at every conjugate since the orders are preserved. The uniform law on any attained fiber is invariant under this subgroup. It suffices to bound the average over its translates starting at any point in that fiber.

## 2. Local paths

For $p\mid T$ write $a=v_p(g)$ and $b=v_p(f)>a$. The quaternion algebra splits at $p$ since at a division prime the maximal order cuts out the maximal quadratic order. After a choice of coordinates the finite local point is a lattice in $K_p=K\otimes\mathbb Q_p$ up to rational homothety, with $K_p^\times$ acting by multiplication. The vertices form the $(p+1)$-regular tree with edges given by sublattices of index $p$. Its adjacency is the unnormalized Hecke correspondence. One may work before mapping vertices to $Y$ so all multiplicities in the quotient are retained.

Put $R_j=\mathbb Z_p+p^j\mathcal O_{K,p}$. Any such lattice equals $uR_j$ for some $u\in K_p^\times$, and then its multiplier order is $R_j$. To see this, scale so its saturation under $\mathcal O_{K,p}$ is $\mathcal O_{K,p}$. It then contains a unit, also in the split case since a module cannot be the union of two proper submodules. Dividing by this unit puts $1$ in it. Use that $\mathcal O_{K,p}/\mathbb Z_p$ is free of rank one. We call $j$ the depth.

Choose an integral basis $1,\tau$. At depth $j\ge1$, sublattices are specified by lines in $R_j/pR_j$. The line of $p^j\tau$ gives $pR_{j-1}$. Each of the other $p$ lines contains the reduction of a unit $1+c p^j\tau$. The corresponding lattice is that unit times $R_{j+1}$, as is seen by containment and index. At depth zero the unit lines similarly lead to depth one. The other lines are ideals modulo $p$, with lifts invertible as fractional ideals in the maximal local order, so give depth zero. Their number is $1+\chi_K(p)$, where $\chi_K$ is the quadratic character of $K$.

Start at $uR_a$ above the given vertex $uR_b$. There are
$$
B p^{b-a-1},\qquad B=\begin{cases}p & a>0,\\p-\chi_K(p)&a=0\end{cases}
$$
paths to depth $b$ increasing depth at every step. These are all paths without immediate reversal whose first edge increases depth. The group $R_a^\times$ acts transitively on their endpoints. Indeed after the initial scaling $u$, each step multiplies the standard next lattice by a unit of the current order, and all these units belong to $R_a^\times$. Conversely that group fixes the starting vertex and preserves depth. Thus the local unit average is precisely uniform on these paths. The argument needs no freeness on the projected CM points, including for fields with extra roots of unity.

## 3. A uniform bound on the angularly restricted average

First take a nonconstant joint Laplace and Hecke eigenfunction $\phi$. By Jacquet–Langlands and the [Kim–Sarnak bound, also Blomer and Brumley](https://arxiv.org/abs/1003.0559), its adjacency eigenvalue has the form
$$
\lambda_p=\sqrt p(\alpha+\alpha^{-1}),\qquad
\max(|\alpha|,|\alpha^{-1}|)\le p^\theta.
$$
The same statement with $\theta=0$ is the unramified tempered bound. At maximal level over $\mathbb Q$ the curve is connected and the one-dimensional spectrum consists of constants. Indeed a norm character trivial on all finite unit groups has no finite ramification, and no nontrivial such quadratic idele class character exists over $\mathbb Q$.

On this tree let $\Phi$ denote the pullback of $\phi$, and $S_n$ its sum at the ends of the admissible paths of length $n$ from the indicated starting vertex $o$. The first sum omits at most two of the neighbors. Therefore
$$
|S_1|\le (|\lambda_p|+2)\|\Phi\|_\infty,\qquad
S_2=\lambda_p S_1-B\Phi(o),\qquad
S_n=\lambda_p S_{n-1}-p S_{n-2}\quad(n\ge3).
$$
The subtractions count reversals, with $B$ choices at the start and $p$ thereafter. Put $P_{-1}=0$ and
$$
P_j=p^{j/2}\sum_{i=0}^j\alpha^{2i-j}\qquad (j\ge0).
$$
Direct cancellation gives $P_0=1$, $P_{j+1}=\lambda_p P_j-pP_{j-1}$. This is the rescaled identity in [ChebyshevPolynomial, step and pair](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AutomorphicForms/GeneralLinear/NumberFields/AutomorphicForms/ClassicalNewformParameters/ChebyshevPolynomial.lean). Thus
$$
S_n=P_{n-1}S_1-B P_{n-2}\Phi(o),\qquad
\frac{|S_n|}{B p^{n-1}}\le C(n+1)p^{-n(1/2-\theta)}\|\Phi\|_\infty.
$$
Here $B\ge p/2$ and $|P_j|\le(j+1)p^{j(1/2+\theta)}$. The formula also treats coincident roots.

Pull $\phi$ back to the product of the finitely many trees by varying just these lattice coordinates. After one coordinate has been averaged, the function of the remaining coordinates is still an adjacency eigenfunction in each of them, since the allowed list of paths is independent of the other vertices. Apply the bound to the successive supremum norms. This gives the right side of (1) for a single eigenfunction, with $\|\phi\|_\infty$ in place of dependence on $\phi$, using
$$
\prod_{p^n\parallel T}C(n+1)\ll_\varepsilon T^\varepsilon.
$$
This elementary bound follows by absorbing each factor into $p^{\varepsilon n}$ at large primes and adjusting the constant for each of finitely many small primes. For smooth tests the spectral expansion in an orthonormal joint eigenbasis is absolutely summable in supremum norm, by elliptic Sobolev embedding, repeated application of the Laplacian and polynomial eigenvalue counting on the compact curve. One may pass to a fixed torsion-free finite cover for the Sobolev and counting bounds. This proves (1), and uniform approximation yields the continuous version.

## 4. Observations with arbitrary fields

Allow $y$ to include any other imaginary quadratic fields. Define $g$ using only its entries of field $K$. Let $r$ count all distinct fields including $K$, and put $\ell=1+\lfloor\log_2 r\rfloor$. At each prime $p\mid T$ use $a,b$ as before. Define $a'$ by the following rules in order.

1. If no observation of a different field has order discriminant divisible by $p$, take $a'=a$.
2. Otherwise, for $p$ odd take $a'=\max(a,1)$, except that $a'=0$ is allowed when $a=0$ and $p$ ramifies in $K$.
3. In the remaining case $p=2$ take $a'=\min(b,\max(a,2)+\ell)$.

**Theorem 2.** Estimate (1) holds with
$$
T_*=\prod_{p\mid T}p^{b-a'}
$$
in place of $T$. In particular extra observations in arbitrary fields cost at most one depth at each odd prime, even if their number is unbounded. For fixed $r$ the loss at $2$ is bounded independently of conductors.

For the first rule, work in the compositum of the ring class fields of all the orders, or use for each field the lcm conductor of its entries including $x$. All ring class extensions for the other fields are unramified over $\mathbb Q$ at $p$ in this case. For the $K$-extension the image of units at a place above $p$ under reciprocity is the inertia subgroup there. Inertia over $K$ in the compositum surjects onto this subgroup by the tower law for ramification indices, and acts trivially on the other fields' ring class extensions. Taking products over the places above $p$ realizes the desired $R_a^\times$ action. Indeed its image already fixes the observations of field $K$ by the definition of $a$.

For the remaining rules recall the elementary isolation argument. Write $L_i$ for the lcm-conductor extensions of the distinct $K_i$ with $K_1=K$. Over the compositum of the fields $K_i$ the Galois group of $\prod_i L_i$ (compositum) embeds additively in the product of the ring class groups. Its image $W$ is stable under the action of $U=\operatorname{Gal}(K_1\cdots K_r/\mathbb Q)$ through the $r$ distinct quadratic signs $\kappa_i$, since conjugation inverts ideal classes. Its first projection contains all doubles, by lifting over $K$ and squaring. Choose successively $h\in\ker\kappa_1$ and apply $1+h$ to $W$. This doubles the first coordinate and kills all coordinates with $\kappa_i(h)=-1$. With $s>0$ other signs left, their expected surviving count for uniform $h$ is $s/2$, since each other sign restricts nontrivially. The identity leaves all $s$, so one choice leaves strictly fewer than $s/2$. Thus the count including the first sign is at least halved at each step in the sense that the new count is at most the floor of half the old count. At most $\ell-1$ steps suffice. It follows that any $2^\ell$-th power in the first ring class group can act while fixing every $L_i$ for $i>1$.

For odd $p$, $R_{a'}^\times/R_b^\times$ is a finite $p$-group by the path count, since the stabilizer of $R_b$ up to homothety in $R_{a'}^\times$ is $R_b^\times$. This includes $a'=0$ for ramified $p$. Raising to $2^\ell$ is an automorphism, so the indicated local action on $x$ can be realized using powers of elements already fixing the same-field observations. For $p=2$, write $d=\max(a,2)$. On $1+2^d\mathcal O_{K,2}$ the logarithm and exponential give inverse isomorphisms with $2^d\mathcal O_{K,2}$ by the convergent power series. Thus $2^\ell$-th powers contain $1+2^{d+\ell}\mathcal O_{K,2}$. Rational units are immaterial, and $R_{d+\ell}^\times=\mathbb Z_2^\times(1+2^{d+\ell}\mathcal O_{K,2})$. If $a'=b$ no action is required. Multiplying the independent actions and applying Sections 2 and 3 proves the result.

For instance, let each of finitely many fields be repeated along its own chain of powers of the **same** odd prime $p$. If the smallest exponent in each chain and every successive gap within a chain tend to infinity, the joint orbits equidistribute. Remove the deepest remaining point of any chain successively and apply Theorem 2. No separation of exponents across distinct fields is required. The argument leaves open configurations where large parts of the same conductor are shared by several entries from the same field and none can be removed.

