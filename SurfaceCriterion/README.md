# An exact symmetric-power criterion for virtual surfaces

Write $K=K_0(\operatorname{Var}_{\mathbb C})$, $\mathbb L=[\mathbb A^1]$ and $R=\mathbb Z[\mathcal B]$ for the [monoid ring of maximal rationally connected bases](../MRCOperations/README.md). Use the normalized symmetric operations on
$$
 K\longrightarrow K/(\mathbb L)\longrightarrow R .
$$
Write $\mu$ for their composite. For any element $a$ put
$$
 Z_a(t)=\sigma_t(a)=1+\sum_{m\ge1} A_m t^m .
$$

**Theorem.** Suppose $a\in K$ is an integral linear combination of classes of complex varieties of dimension at most two. One may also add any finite sum of terms $\mathbb L^j[C]$ with arbitrary integer coefficients, $j\ge0$ and $\dim C\le1$. Then the following are equivalent.

1. In the specified combination, the total coefficient of the two-dimensional components in some fixed non-uniruled birational class is nonzero.
2. The element $a$ freely generates a normalized pre-lambda subring.
3. The classes $A_m$ for $m\ge1$ are algebraically independent over $\mathbb Z$.
4. The series $Z_a$ is differentially transcendental over $\mathbb Q(t)$.
5. The series $Z_a$ is irrational over $K$.

Conditions 2–5 are unchanged if all expressions are taken in $K/(\mathbb L)$ or in $R$, using the corresponding image and coefficient ring. Rationality means a quotient of polynomials with denominator having invertible constant coefficient. Differential relations are tested in formal Laurent series after tensoring the coefficient ring with $\mathbb Q$. In condition 1 the added affine twists of points and curves do not contribute. In particular the criterion depends only on the class in $K$.

In the free case the terms $A_2,A_3,\ldots$ **jointly** generate a free normalized pre-lambda subring on countably many generators. More generally any algebraically independent family of integral polynomials in those terms generates freely. The proof in §4 explains the exclusion of the first coefficient in this assertion.

## 1. Detecting the surface part

For an integral variety of dimension at most two replace it by a smooth projective model up to a difference supported in smaller dimension, by subtracting common dense opens. For reducible varieties first stratify by their irreducible components, allowing lower-dimensional corrections. The dimension-two component of $\mu(a)$ is precisely the sum in condition 1 in the free abelian basis of non-uniruled surface classes. Indeed a non-uniruled surface is its own base up to birational equivalence, while a uniruled surface has base of dimension at most one. Positive powers of $\mathbb L$ map to zero. This proves independence of the chosen presentation.

In fact **every** element of $R$ of greatest occurring dimension two freely generates. Collect distinct terms and take the largest Kodaira dimension among the remaining surfaces.

* If it is two, apply the [signed general-type surface theorem](../SignedSurfaceOperations/README.md).
* If it is one, apply the [signed properly elliptic theorem](../SignedEllipticOperations/README.md).
* Otherwise the minimal surfaces have torsion canonical class by the classification of smooth complex projective surfaces. The [signed torsion theorem](../SignedTorsionOperations/README.md) covers a K3, Enriques or abelian term, even with other types present. For the remaining purely bielliptic sum apply [recovery of the pointed Albanese from a Hilbert square](../MarkedSquares/README.md).

These results allow lower-dimensional terms and arbitrary signs. Thus they cover mixtures of Kodaira dimensions and cancellation in any proper selection of summands. Any relation in the free normalized pre-lambda operations would persist under passage to $R$, proving freeness for both lifts. In particular this implication holds for any lift whose image has greatest occurring dimension two, without an upper bound on the dimensions in a presentation of the lift.

## 2. The converse in the full Grothendieck ring

Suppose condition 1 fails. Group all non-uniruled surface components by birational class, taking the same smooth projective representative throughout each class. They cancel completely up to classes in dimension at most one. By the [classification of complex surfaces](https://assets.cambridge.org/97805214/95103/frontmatter/9780521495103_frontmatter.pdf#page=6), in particular Beauville, *Complex Algebraic Surfaces*, Chapter VI, a smooth uniruled projective surface is birational to $\mathbb P^1\times C$ for a smooth projective curve $C$, allowing $C=\mathbb P^1$. Subtracting dense opens again, its class differs from $(1+\mathbb L)[C]$ by classes of dimension at most one. In that dimension the same procedure reduces all terms to smooth projective curves and points.

Thus $a$ is a finite integral combination of affine twists of smooth projective curves and points. Conversely all such combinations fail condition 1 by the base measure. We now show that their series are rational in $K$ itself.

For a smooth connected projective curve $C$ of genus $g$ and $n\ge\max(0,2g-1)$ the Abel map to $\operatorname{Pic}^n C$ is a projective bundle of relative dimension $n-g$. Indeed a complex point normalizes a Poincaré bundle, and Riemann–Roch and vanishing of the first cohomology give a vector bundle of sections by base change. Hence
$$
 [\operatorname{Sym}^n C]=[\operatorname{Jac}(C)](1+\mathbb L+\cdots+\mathbb L^{n-g}).
$$
Multiplication of the series by $(1-t)(1-\mathbb L t)$ leaves a polynomial, without any division by $\mathbb L-1$. The point has series $(1-t)^{-1}$. Moreover
$$
 \sigma_t(\mathbb L^j u)=\sigma_{\mathbb L^j t}(u)
$$
by [the affine-line identity](../FreeSymmetricOperations/README.md). In particular all the factors have rational presentations with numerator and denominator both having constant term one. Products and inverses give rationality for the original signed sum, which also persists in both quotients.

## 3. Rational and differential consequences

The [forest description](../FreeSymmetricOperations/README.md) gives algebraic independence of all positive coefficients for a free generator. For algebraically independent coefficients, differential transcendence follows over the fraction field of their polynomial ring with $t$ adjoined. In fact suppose there is a polynomial relation of minimal total degree among the series and finitely many derivatives, and denote the polynomial by $P$. For every sufficiently large $m$ the derivation in the coefficient variable $A_m$ kills the finitely many coefficients of $P$. Applying this derivation coefficientwise to the relation and dividing by $t^m$ gives
$$
 \sum_{j=0}^h m(m-1)\cdots(m-j+1)t^{-j}
       \,P_j(Z_a,Z_a',\ldots,Z_a^{(h)})=0 ,
$$
with $P_j$ the partial derivative in jet variable $j$ and with empty product one. This holds for all sufficiently large integers $m$. Independence of the falling factorial polynomials forces every evaluated partial derivative to vanish, contradicting minimality in characteristic zero. The calculation takes place in the fraction field of the polynomial subring, so in particular no relation over $\mathbb Q(t)$ can hold after including its coefficients into the ambient rationalized ring.

Conversely, over any commutative ring a rational series with denominator of invertible constant term obeys a nonzero differential polynomial over $\mathbb Q(t)$ after rationalization. Normalize the denominator to have constant term one and let the numerator and denominator degrees be at most $p,q$. Replace the $p+1+q$ remaining coefficients by independent indeterminates over $\mathbb Q$. The universal rational function and its derivatives through order $p+q+1$ are algebraically dependent over $\mathbb Q(t)$ by transcendence degree. Clear denominators in $t$ and then multiply the evaluated identity by a sufficiently high power of the universal denominator. This gives a polynomial identity in the coefficient parameters, valid on specialization because the specialized denominator remains a unit in formal series. This argument does not require an ambient domain or any uniform recurrence common to all signed sums.

Thus conditions 2 through 5 follow in succession whenever condition 1 holds, and §2 excludes all four whenever it fails. The same proof gives an exact criterion inside $R$ for **all signed inputs supported in dimensions at most two**, using the presence of a nonzero surface coefficient as condition 1. Indeed every such input lifts to a finite sum of smooth projective representatives of dimension at most two.

## 4. Independent polynomials as simultaneous free generators

Here are two purely algebraic strengthenings that apply inside any free normalized pre-lambda ring on one generator $x$. Use the symmetric convention and the [polynomial model on trees](../FreeSymmetricOperations/README.md). Its additive basis is given by forests, the empty one denoting one. For a nonempty forest $F$ and $m\ge2$, $\sigma^m(F)$ is by definition the tree variable $(m,F)$. Give the leaf weight one and add weights on products, multiplying by $m$ at each symmetric node.

**Every nonconstant element of this ring is itself a free generator.** First let $P$ be homogeneous of positive weight $d$. Its powers are independent as additive elements since they are nonzero of distinct weights. Substitute $P$ for the leaf of a second free ring. We prove algebraic independence of the substituted tree variables by induction on their source weight $N$. The case $N=1$ follows from the assertion on powers. A tree $(m,F)$ of weight $N>1$ has substituted image
$$
 \sum_R [R]F(P)\,(m,R)+\text{a polynomial in variables of weight less than }dN ,
$$
where the sum ranges over forests $R$ of weight $dN/m$ and brackets extract coefficients. Indeed the expansion of the symmetric series of a sum or difference has a linear contribution of order $m$ from each forest with its coefficient, and all other contributions use parts of smaller order. Each new variable $(m,R)$ has weight $dN$. For fixed $m$ the integer matrix of displayed coefficients has full row rank, since the smaller forest evaluations are independent by induction. Different $m$ use disjoint variables. The rank persists over the field of all lower-weight variables, so these affine linear expressions are independent over that field. This proves the induction. For an arbitrary nonconstant element take its leading homogeneous part $P$. Each source forest of weight $N$ has at weight $dN$ exactly its evaluation on $P$, by the same expansion rule. Taking highest weight in a relation proves the assertion.

**Let $P_i$ be any family of integral polynomials in the variables $x_m=\sigma^m(x)$ with $m\ge2$. They freely generate jointly if and only if they are algebraically independent.** We prove sufficiency, the other direction following from the polynomial model. Work with finite lists throughout since all relations have finite support. Subtract the constant terms of the $P_i$. This preserves algebraic independence and amounts to a translation automorphism on the source free normalized pre-lambda ring, with inverse given by adding back the integers.

Substitute the $P_i$ for the source leaves and write $\Psi$ for the resulting homomorphism. All images of nonempty forests have zero constant term and involve no bare variable $x$ as a polynomial variable. This follows by induction from expansion of the series. In particular any nonempty monomial $R$ occurring in those images differs from the single leaf $x$. Thus $(m,R)$ is always a variable outside the initial set $\{x_j:j\ge2\}$.

Induct on the maximum source weight $N$ to prove algebraic independence of all tree images of weights at most $N$. Weight one is the hypothesis. In the next step take **all** non-leaf trees $(m,F)$ of weights at most $N$. The linear part at the zero point of the ambient polynomial ring is
$$
 \sum_R [R]\Psi(F)\,(m,R).
$$
Indeed every split into multiple positive parts has degree at least two in the ambient polynomial variables, including for negative multiplicities. For fixed $m$ the rows are independent by the induction hypothesis since all children have weight less than $N$. Different $m$ again use disjoint variables. Some Jacobian minor in variables outside the initial set therefore has nonzero value at the zero point. It is a nonzero polynomial, so the given non-leaf images are algebraically independent over $\mathbb Q(x_2,x_3,\ldots)$ by the characteristic-zero Jacobian criterion. Combining with independence of the $P_i$ proves the induction.

This gives the asserted countably generated free subring and applies equally before and after the two quotient maps of the theorem. Allowing the bare variable in the second strengthening would fail already for the pair $x,\sigma^2(x)$, which is algebraically independent but satisfies the defining operation relation. The first strengthening has no such restriction.
