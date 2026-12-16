# Unequal truncation lengths in independent bases

Let $k=\mathbb F_q$ be fixed, with characteristic $p$. For any list $2\le s_1\le\cdots\le s_e$ put
$$
 R=k[x_1,\dots,x_e]/(x_1^{s_1},\dots,x_e^{s_e}),\qquad d=\prod_i s_i.
$$
**Theorem.** In deterministic polynomial time one can recognize the bilinear multiplication tensor of any such $R$ in independent bases, recover the list, and compute the numbers of comparisons at all simultaneous determinant triples between two such tensors. This uses no TI oracle.

For example this includes $k[x,y]/(x^\ell,y^{\ell+1})$ for every $\ell\ge2$. A direct search beginning with the image of the identity can encounter $(q-1)q^{d-1}$ genuine choices already at the first step. Every unit is such an image by multiplication on the first and output spaces.

## 1. Reading the algebra

Use three argument spaces for the trilinear form obtained by pairing the output against its dual. Require equal dimension $d\ge2$ and injectivity of all contraction maps. Compute the centroid by solving for triples of endomorphisms whose application in any one argument gives the same form. Check it is a commutative unital algebra of dimension $d$ acting faithfully on each space.

On the model let $\lambda$ extract the coefficient of $\prod_i x_i^{s_i-1}$. The pairing $\lambda(xy)$ is nonsingular by complementary monomials. The trilinear form becomes $\lambda(xyz)$. Moving a centroid operator from one slot to another gives $(ax)y=x(by)$ by nonsingularity. Putting $x$ or $y$ equal to one identifies the operators with multiplication by a common element. Thus the centroid is exactly $R$.

In the candidate algebra find the kernel $J$ of the $q^a$-power map for $q^a\ge d$, requiring codimension one. In the model it is the ideal of zero constant term. Compute its powers down to zero by taking spans of products. Find a basis of $J/J^2$ with lifts in $J$, and call its dimension $e$. Require $2^e\le d$. We can enumerate all projective directions in this space in polynomial time since $k$ is fixed.

## 2. Recovering generators

For $s=2,\ldots,d$ in order, try every direction independent of those already accepted. Seek a lift $y$ with $y^s=0$ by the procedure below. Accept each success immediately, with length $s$. Stop at $e$ independent directions. One can skip a length if the product of the lengths already accepted times this length does not divide $d$. Check that the final product is $d$ and that the corresponding monomials of exponents below the lengths form a basis. These last checks together with the power relations certify the algebra.

For completeness work in the unknown model coordinates. Its associated graded for $J$ is the same truncated ring with ordinary total degree. A possible linear part $l$ has $l^s=0$, so its support uses only variables of length at most $s$ by testing pure powers. Write $s=tu$ with $t$ the full $p$-part and $p\nmid u$. Suppose the coefficient at a variable $x_i$ of length exactly $s$ is nonzero. If $s>t$, a second variable $x_j$ of length greater than $t$ is impossible. Indeed $(l^t)^u$ has nonzero coefficient at $x_i^{s-t}x_j^t$ in that case. When $s=t$ any combination of variables of lengths at most $s$ works. Thus each eligible direction involving a length-$s$ variable can replace such a variable by an invertible linear substitution preserving the relations. It suffices that the corresponding coefficient is nonzero, since an invertible linear change with the power relations gives a surjective endomorphism of a finite-dimensional algebra.

In particular if the lifting procedure always succeeds on these directions, the accepted directions after stage $s$ span exactly the classes of all variables of lengths at most $s$. Inductively all shorter classes were already spanned. Each new accepted class must involve a variable of length $s$, and each such coordinate direction outside the span succeeds when tested. This also proves correctness of the divisibility shortcut and uniqueness of the sorted lengths.

## 3. Lifting a direction in small characteristic

Assume the direction above has been made $x_i$ by this linear change, with the chosen residue vector taken as the new variable. For any lift $y=x_i+\text{higher terms}$ write
$$
 y=x_i a+b,
$$
where $a$ is a unit with constant one and $b$ has degree at least two and omits $x_i$. Then
$$
 y^s=0\quad\Longleftrightarrow\quad b^t=0 .
$$
In fact if the first nonzero homogeneous part of $b^t$ is in degree $tr$, the lowest part of $y^s$ is in degree $s+t(r-1)$ and equals $u x_i^{s-t}$ times that part. This is nonzero because there is no $x_i$ in $b$. The other terms in the binomial expansion either vanish or start later. This includes $s=t$.

Starting with any lift, for $r=2,3,\ldots$ until $J^r=0$ solve for $z\in J^r$ such that
$$
 y^s+u y^{s-t}z^t=0\pmod {J^{s+t(r-1)+1}} .
$$
Replace $y$ by $y+z$. This is linear in the $t$-powers of the unknown coefficients, a bijective field change. Terms with two or more factors of $z^t$ lie in the discarded power. If necessary reject an inconsistent step. Always check the final equality $y^s=0$.

In the model the first possible obstruction initially has $r\ge2$. At step $r$ it can be removed by subtracting the degree-$r$ part of $b$. Every solution removes it by the lowest-term calculation, so no earlier choice blocks a later correction. Once $J^r=0$ no obstruction remains. The algorithm only needs the ideal powers and multiplication, while the argument establishing success used hidden coordinates.

## 4. Determinant distribution

For each length $s$ of multiplicity $m$, fix one index $i$ of this length. With $t$ as above put
$$
 a_s=\#\{j:s_j<s,\ s_j\le t\},\qquad
 b_s=\prod_{j\ne i}(1+\lfloor(s_j-1)/t\rfloor)-1-\#\{j\ne i:s_j>t\}.
$$
For each variable of this length there are $q^{a_s}$ choices of additional shorter linear terms and $q^{d-1-e-b_s}$ choices of higher terms. Indeed after making its linear part a variable as above, exactly $b_s$ higher monomials omit that variable and survive the $t$-power map. Their coefficients must vanish independently. Substitutions are independent across generators once the linear part is invertible. Invertibility on $J/J^2$ implies generation by multiplying in successive quotients, hence an automorphism.

The equal-length diagonal block is any member of $\mathrm{GL}_m(k)$ when $s=t$, and a monomial matrix otherwise, by Section 2. Determinants on the whole algebra can be computed on the associated graded, so higher terms disappear. The shorter additions are triangular with ones on the diagonal on monomials ordered by the exponents of the longer variables first. The exponent of any single diagonal scalar in the determinant is $D_s=d(s-1)/2$, the sum of its variable's exponents.

* For $s=t$, each $v\in k^\times$ gives determinant $v^{D_s}$ with weight $|\mathrm{GL}_m(k)|/(q-1)$. Elementary additions have determinant one by their $p$-power order.
* Otherwise take each product $v$ of diagonal scalars with weight $(q-1)^{m-1}$. For $m=1$ use $v^{D_s}$. For $m\ge2$ include both $v^{D_s}$ and $v^{D_s}(-1)^{(d/s^2)\binom{s}{2}}$, each with the further weight $m!/2$. The sign counts the swapped pairs of monomials in a variable transposition.

Multiply the weights at each length by $q^{m(a_s+d-1-e-b_s)}$. Convolve across lengths by multiplying determinant values and adding weights for coincidences. The result $H(c)$ counts automorphisms with determinant $c$.

A self-comparison of multiplication has the unique form $(a\sigma,b\sigma,ab\sigma)$ for units $a,b$ and an algebra automorphism $\sigma$, by putting one argument at a time equal to one. Multiplication by a unit with constant $u$ has determinant $u^d$ by the radical filtration. For each $u,v\in k^\times$ and each $c$ add $q^{2(d-1)}H(c)$ to
$$
 (u^d c,\ v^d c,\ (uv)^d c).
$$

## 5. Changing frames

In each argument choose a coordinate vector on which the top monomial acts nontrivially. Its monomial images are a basis, since any nonzero ideal contains the top monomial. To see this multiply by the complement of a term of least total degree. The resulting form in these three bases is $\ell(xyz)$ by moving centroid operators. Solve $\ell(ux)=\lambda(x)$ for $u$, uniquely possible by conciseness. Multiplication by $u$ is invertible by nonsingularity of $\lambda(xy)$. Adjust the first basis by it and check the resulting form. This recovers the same standard form for both tensors when their lists agree.

For argument basis matrices $P_i$ with columns in original coordinates, the bilinear frames from the common form have matrices $P_1,P_2,P_3^{-\mathsf T}$. Identifying the output of multiplication with its dual via $\lambda$ uses a fixed additional matrix cancelling between the two frames. Multiply the three entries in the table by the respective target frame determinants divided by the source frame determinants. Different lists cannot compare by the centroid calculation. All dimensions, arithmetic costs and bit lengths are polynomial for fixed $q$.
