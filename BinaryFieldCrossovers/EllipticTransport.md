# Coupled monomial transport for elliptic evaluation codes

## Statement

Let $k=\mathbb F_{2^m}$ be given in a power basis. On each of two smooth projective elliptic curves over $k$, choose an ordered list of $n$ distinct rational points and a line bundle of degree $r$. Take a basis of all global sections and evaluate in arbitrary nonzero fiber coordinates. The resulting generator matrices are $A=(a_i)$ and $B=(b_i)$ with columns indexed by their respective points $P_i,Q_i$. The input supplies the two Weierstrass equations with their origins, the point lists and the matrices. Membership in this class is promised. The bases, fiber coordinates and bundles need not be recovered.

Assume $r\ge5$ and $n-r\ge5$. We count and construct solutions

$$
 T a_i=m_i b_{\pi(i)},\qquad
 T\in\mathrm{GL}_r(k),\quad m_i\in k^\times,\quad \pi\in S_n.
$$

One may impose a list of allowed destinations for each position. The determinant and multipliers may be coupled in either of two ways.

1. They belong to a specified coset $\delta K$ in $(k^\times)^{n+1}$, with $K$ given by arbitrary generators.
2. They satisfy a list of monomial equations, with signed binary integer exponents and nonzero right sides.

**Theorem.** Every feasible permutation is induced on the marked points by an isomorphism of the curves over $k$. For each such permutation the unconstrained solutions, when present, form one common scalar family. This holds also at $n=2r$, including when the sum of the evaluation points as a divisor is linearly equivalent to twice the bundle divisor.

In model 1, counting distinct triples and returning one when possible take deterministic polynomial bit time relative to binary-field order and discrete-logarithm queries. No permutation invariance of $K$ is needed. In model 2, counting and decision take deterministic polynomial bit time unconditionally. A witness also takes polynomial time if any nonzero scalar exponent after substitution has polynomially bounded absolute value, or if all scalar exponents vanish. This includes prescribed determinants and individual multiplier targets. Both dimension and codimension may grow.

The geometric background includes [Joyner and Ksir on automorphisms of algebraic geometry codes](https://arxiv.org/abs/math/0412459). A useful observation in Kaiyi Zhang, *Elliptic Curve Discrete Logarithms in L[1/2] Time*, version 1, Section 3 is that an evaluation determinant can be read through the full divisor of zeros, with orders of vanishing retained at coincident points. We use this divisor calculation twice, for quadratic evaluations and for the residual systems after imposing one zero. The two residual systems remove the equality case in the degree test. No complexity result for elliptic logarithms is used.

## 1. Divisors and quadrics

Write $L$ for a bundle on a smooth genus-one curve $E$. By Riemann–Roch a bundle of positive degree $d$ has $d$ sections in the sense of vector-space dimension. In degree zero the dimension is one for the trivial bundle and zero otherwise. For an effective divisor $Z$ the kernel of evaluation on $Z$ is $H^0(L(-Z))$. In particular the square evaluation matrix at length $d$ is singular precisely when $\mathcal O(Z)\simeq L$. These assertions include jets, since evaluation of length $h$ in a local parameter uses the coefficients through degree $h-1$. For $d\ge3$, separation of every length-two divisor gives a closed embedding by the complete system.

We prove the precise quadrics fact we need. For $d\ge4$ the image of $E$ under the complete system is the common zero set of the quadrics vanishing on it. Work over an algebraic closure, let $V=H^0(L)$, and take $x\in\mathbb P(V^*)$ outside the image. The hyperplane $W=\ker x$ has no base point, since a base point would represent $x$. Choose $0\ne s\in W$ with zero divisor $Z$, then $t\in W$ nonvanishing on its finite support. We claim that products from $W V$ span $H^0(L^2)$.

In $F=H^0(\mathcal O_Z)$ let $H$ be the image of $V$ after dividing by $t$ along $Z$. This is a hyperplane containing 1 because the kernel is the span of $s$. For a functional $\ell$ with kernel $H$ the form $\ell(ab)$ on $F$ is perfect. Indeed any nonzero ideal in the product of truncated local rings contains a nonzero vector supported at a single point in its highest local degree. Such a vector cannot belong to $H$. A section giving it would vanish along $Z-P$ for that point $P$, yet $H^0(L(-Z+P))$ is one-dimensional and already spanned by $s$. The radical of the pairing is an ideal contained in $H$, proving perfection.

Now $H^\perp$ is the line spanned by 1. The restricted image of $W/t$ has dimension $d-2\ge2$, so some element of it multiplies some element of $H$ outside $H$. Together with $tV$ this fills $F$ on restricting products and dividing by $t^2$. The restriction kernel is $sV$, proving the claim. For $v\in V$ with $x(v)\ne0$, express $v^2$ as a sum of products from $WV$ in $H^0(L^2)$. The formal difference gives a quadric through the curve missing $x$.

Consequently more than $2d$ marked points recover the embedded curve set-theoretically by quadrics. Indeed a quadric restricts to a section of degree $2d$. At exactly $2d$ points this argument can fail by the square evaluation criterion above.

## 2. All rates, including the middle rate

For $n>2r$, a solution gives a projective map on the two embeddings sending the marked points to their matched points. Section 1 shows that it maps the entire curves isomorphically. The restriction is defined over $k$.

For $n<2r$, use the dual codes. On either curve set $D=\sum_i P_i$, using the corresponding target notation on the other side. The evaluation of $H^0(\mathcal O(D))$ in its fibers on $D$ has codimension one. A functional annihilating this image has every coefficient nonzero by the same $D-P$ argument as in Section 1. Pairing evaluations by this functional shows that the code of $L$ is orthogonal to the evaluation code of $\mathcal O(D)\otimes L^{-1}$ after nonzero coordinate scalings. Dimensions sum to $n$, so this describes the dual exactly. The dual monomial equivalence uses the same permutation and reciprocal multipliers, up to these fiber scalings. Its degree $n-r$ satisfies the strict inequality.

For $n=2r$ shorten at a position $i$ by taking words zero there and deleting it. This is evaluation of the complete system $L(-P_i)$ on the remaining points, up to fiber choices. A solution induces the corresponding equivalence shortened at $\pi(i)$ on the target. Since $r-1\ge4$ and $n-1>2(r-1)$, this yields an isomorphism matching every point except possibly $P_i$. Shorten independently at a second position. The two isomorphisms agree on at least $n-2\ge8$ points, so they agree everywhere by the argument below. Together they realize the whole permutation.

**Enumerating the maps.** Five distinct point images determine at most one curve isomorphism. Translate the first chosen point and its proposed image to the origins on the respective curves. An origin-preserving isomorphism pulls back the target Weierstrass coordinates to

$$
 x'=a x+b,\qquad y'=c y+d x+e,\qquad ac\ne0,
$$

by the bases of the spaces of functions with poles bounded by twice and three times the origin. The other four points are affine. Their values determine both expressions uniquely when consistent, since a nonzero function with pole degree at most three cannot vanish at four distinct points. Enumerate the at most $n^5$ ordered image choices, solve the linear equations and check the target equation by substitution modulo the source equation. For $ac\ne0$ the affine transformation is invertible and extends projectively, giving an isomorphism when the equation check succeeds. Undo the translations, read off the permutation and test all destination restrictions. The group law and these bounded-degree checks use polynomially many field operations. The five anchor images prevent duplicate permutations.

## 3. Scalar rigidity and exact arithmetic

For each surviving permutation solve the linear equations $T a_i=m_i b_{\pi(i)}$ allowing arbitrary matrices and scalars initially. When a genuine solution exists, the linear solution space has dimension one. To see this, divide by the genuine solution to get an endomorphism with every source column an eigenvector, possibly of eigenvalue zero. A column basis diagonalizes it. If there are two or more eigenvalues, partition the columns into two nonempty unions of eigenspaces. Their ranks add to $r$. But any $j<r$ columns have rank $j$ by Section 1, any $r$ have rank at least $r-1$, and any $j>r$ have rank $r$. With $n\ge r+5$ both parts cannot have ranks summing to $r$. Thus the endomorphism is scalar. All columns are nonzero.

Discard linear spaces of dimension other than one and test a generator for invertibility and nonzero multipliers. Given a valid generator $(T_0,m^0)$ the full family is $(sT_0,sm^0)$ for $s\in k^\times$. Its determinant scales by $s^r$.

For model 1 use [Shoup's candidate list in small characteristic](https://www.shoup.net/papers/primroots.pdf#page=3) and order queries to find a primitive element, then take logarithms. With $N=|k|-1$, the coset condition is a linear congruence system modulo $N$ in $\log s$ and the generator coefficients of $K$. Use [Smith form with multipliers](https://doi.org/10.1137/0208040) after appending $N$ times the identity. For a consistent system project a particular solution and the homogeneous generators onto the scalar coordinate. If the projected generators are $h_j$, there are $N/\gcd(N,h_1,\ldots)$ distinct scalars. This counts each triple once.

For model 2 substitution gives $s^{u_j}=v_j$. Remove zero exponents after testing their right sides for equality to 1. If none remain all $N$ scalars work. Otherwise put $g=\gcd(N,u_1,\ldots)$ and use Bézout coefficients $g=c_0N+\sum_j c_j u_j$ to form $v=\prod_j v_j^{c_j}$. The tests are

$$
v^{N/g}=1,\qquad v^{u_j/g}=v_j\quad\text{for every }j.
$$

They are necessary since $s^g=v$, and sufficient by cyclicity. Exactly $g$ solutions then exist. For polynomially bounded $g$ find one root of $X^g-v$ by deterministic polynomial factorization in characteristic two, for example by splitting its product of linear factors with binary trace coordinates. Explicitly, the polynomial splits with distinct roots because $g\mid N$ and the tests hold. Taking gcds with $\operatorname{Tr}_{k/\mathbb F_2}(\alpha X)$ modulo the polynomial for a binary basis of $\alpha$ separates its roots by nondegeneracy of trace. A nonzero polynomially bounded $|u_j|$ ensures this bound on $g$.

Sum over the surviving permutations. These counts have polynomial bit length, and any successful scalar choice gives a witness. The algorithm imposes all original constraints on the original matrices, even when duality or shortening was used to obtain the permutation list.

## 4. Recovering the bundle and counting full evaluations

The geometric part holds over any finite field. In fact the permutations admitting an unconstrained solution correspond bijectively to isomorphisms $\phi:E\to E'$ over $k$ carrying the ordered points to their proposed matches and satisfying $\phi^*L'\simeq L$.

For the strict low-rate case pull back the hyperplane bundle of the projective embedding. In the high-rate case this first identifies the two residual bundles $\mathcal O(D)\otimes L^{-1}$ and $\mathcal O(D')\otimes (L')^{-1}$. Cancel the marked divisors, which correspond under $\phi$. At the middle rate identify the bundles after shortening at one point. The second shortening shows that this point also goes to its assigned image, so it can be added back. Conversely a bundle isomorphism gives the required invertible transformation of complete section spaces, with changes of evaluation coordinates absorbed into the multipliers. Uniqueness of $\phi$ follows from the five-point argument. Each such permutation gives precisely $|k|-1$ triples by scalar rigidity.

For an explicit consequence take the same elliptic curve on both sides and mark **all** its rational points. Write $O$ for the origin and compare the two line bundles

$$
L=\mathcal O(r[O]),\qquad L'=\mathcal O((r-1)[O]+[Q]).
$$

Here $[Q]$ in a divisor denotes a point with multiplicity one. Every curve automorphism is translation by its image $P$ of $O$ composed with an origin-preserving automorphism. The bundle condition becomes $[r]P=Q$ by the usual identification $E\simeq\operatorname{Pic}^0(E)$ sending $P$ to $[P]-[O]$. Indeed the image divisor $r[P]$ must be linearly equivalent to $(r-1)[O]+[Q]$. Thus there are exactly

$$
(|k|-1)\,|\operatorname{Aut}_k(E,O)|\cdot
|\{P\in E(k):[r]P=Q\}|
$$

unconstrained triples. This formula assumes the stated dimension and codimension bounds. The [extension example](OrbitCompletion.md) computes every factor for an infinite family.
