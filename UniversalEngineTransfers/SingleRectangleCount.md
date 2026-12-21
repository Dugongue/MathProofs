# One unmarked rectangle count suffices

Over every finite field, the number of solutions of an affine polynomial system can be recovered from **one** count of all zero rectangles of specified dimensions in a symmetric trilinear form. The two dimensions sum to the ambient dimension, some contraction is perfect, and both ordinary and symmetric geometric border ranks equal the ambient dimension. The construction and recovery have polynomial size. It uses products of smoothable local Gorenstein algebras. If the ambient algebra must itself be local, the same argument gives **two** counts, still with eighth power of the radical zero.

This sharpens the number of count evaluations in [the odd characteristic construction](CountingOptimalPlanes.md) and [its characteristic two counterpart](CountingPlanesCharacteristicTwo.md). We give the full compression argument. The passage from ideals to zero rectangles at the end leaves every ideal of the requested dimension in the count.

## 1. One homogeneous system and one nilpotence count

Write $q$ for the field size. Replace intermediate products by new variables and defining equations. Let $m$ be the number of variables of the resulting quadratic affine system. Perform the homogeneous conversion in the applicable preceding note with scale $Z$. In odd characteristic it uses quadrics, in characteristic two the cubics $\sum a_{ij}x_i^2x_j$. In both cases the count with $Z\ne0$ is $q-1$ times the original count and hence less than $q^{m+2}$.

Add $m+2$ variables $w_i$ and equations $Zw_i=0$ in the quadratic case, or $Z^2w_i=0$ in the cubic case. The total homogeneous count modulo $q^{m+2}$ now gives the count with $Z\ne0$, since at scale zero the extra variables are free. No second homogeneous count is needed.

In characteristic two the cube-zero construction already uses one count. In odd characteristic use the smoothable algebra of the quadratic construction with $j$ hyperbolic pairs. Write $L$ for the number of zeros of the homogeneous system on $v$ variables, and $D_j$ for the square-zero count divided by $q^{\dim I_j-v}$ as in Section 2 of [the quadratic construction](CountingOptimalPlanes.md). The recurrence there gives
$$
       D_j-L/q=q^{-j}(D_0-L/q),\qquad 0\le D_0\le L\le q^v .
$$
Taking $j=v+3$ yields $|qD_j-L|\le q^{-2}$, so rounding recovers $L$ from just one square-zero count.

## 2. Two ideal counts with local ambient algebras

In either case write $F$ for the original tensor product with the truncated polynomial algebra, $N=\dim F$, $d$ for the ideal dimension of interest, and $F_t$ for the algebra with the $t$ paired module copies, as in the preceding notes. The required nilpotence count is $C_0-P(1)$ where $C_t$ is the total number of dimension $d$ ideals in $F_t$, and $C_t=P(q^t)$ for $t>d$.

There is a simple common denominator. In the proof of the polynomial lemma the only divisions are by orders of automorphism groups of modules of dimension $\delta\le d$. Each embeds in $\operatorname{GL}_d(k)$ by acting identically on a complement. Thus
$$
                 D=|\operatorname{GL}_d(k)|=\prod_{i=0}^{d-1}(q^d-q^i)
$$
makes $DP$ an integer polynomial. We need no coefficient bound for $P$. Its value at one counts a subset of the ideals in $F$, so $0\le DP(1)\le q^{d^2+N^2}$ by counting spanning matrices for subspaces. Take $t=d^2+N^2+2$. Then the least nonnegative residue of $DC_t$ modulo $q^t-1$ equals $DP(1)$, by integer polynomial evaluation and the bound. This gives the required two counts on local algebras, in dimensions polynomial in the original input.

## 3. Recording a whole ideal polynomial in one coefficient

For a finite-dimensional $k$-algebra $A$ set
$$
 Z_A(x)=\sum_{I\triangleleft A}x^{\dim I}.
$$
Direct products multiply these polynomials by the decomposition of ideals using the central idempotents. Put $h=\dim A$. Every coefficient is at most $q^{h^2}$.

Consider the local algebra $H_M$ with basis $1,s,u_1,\ldots,u_M$ whose only nonzero radical products are $u_i^2=s$. It is Gorenstein by the perfect multiplication pairing into $ks$, and smoothable by changing each square to $s+\tau u_i$ and splitting off the idempotents $u_i/\tau+s/\tau^2$, leaving the dual numbers. Every nonzero proper ideal lies in the radical and contains $s$, by nondegeneracy on the span of the $u_i$. Thus for $1\le j\le M+1$ its ideal count in dimension $j$ is the Gaussian binomial coefficient
$$
 \begin{bmatrix}M\\j-1\end{bmatrix}_q,
$$
which counts subspaces of dimension $j-1$ in $k^M$ by counting ordered bases.

Take $M=h^2+2h+2$. The dimension $h+1$ ideal count in $A\times H_M$ is exactly
$$
      \sum_{i=0}^h [x^i]Z_A(x)\begin{bmatrix}M\\h-i\end{bmatrix}_q.
$$
The weights in this order decrease, with consecutive ratio for $1\le j\le h$ given by
$$
 \frac{q^{M-j+1}-1}{q^j-1}>q^{M-2j+1}\ge q^{h^2+3}.
$$
After dividing by any current weight, the total contribution of all later terms is bounded by $q^{h^2}/(q^{h^2+3}-1)<1$. Successive integer division and subtraction therefore recover every coefficient of $Z_A$.

## 4. Separating two ideal polynomials

Choose $r=1+\dim F_t$ and take $A=F^r\times F_t$, with the power denoting a direct product. Then
$$
                     Z_A=Z_F^r\,Z_{F_t},\qquad \deg Z_{F_t}<r .
$$
From the single count of Section 3 recover $Z_A$. Over the rationals every monic irreducible factor has multiplicity $m$ in $Z_A$ and multiplicity $\lfloor m/r\rfloor$ in $Z_F$. Thus $Z_F$ and then $Z_{F_t}$ are uniquely recovered, with leading coefficients one. No irreducible factorization is needed. For a monic polynomial $P=Z_A$, let $G_j$ be the monic gcd of $P,P',\ldots,P^{(j)}$ with $G_0=P$. In characteristic zero the multiplicity in $G_j$ is $\max(m-j,0)$ for each factor. Accordingly
$$
                   Z_F=\prod_{j\ge1,\ jr\le\deg P} G_{jr-1}/G_{jr}.
$$
This uses ordinary rational polynomial operations. The integer coefficient sizes are polynomially bounded. For instance monic factors of a monic integer polynomial have integer coefficients bounded via the elementary root bound $1+\max_i|[x^i]P|$ and the binomial expansion. Gcd operations can be obtained by rational linear systems for common multiples or Bézout relations with the usual degree bounds, whose determinant bit lengths are polynomial in the input bit lengths. The recovered coefficients of degree $d$ supply both counts in Section 2.

## 5. The final tensor

Use the algebra $A\times H_M$ from Sections 3–4. It is a product of smoothable local Gorenstein algebras, hence smoothable, and a sum of perfect multiplication functionals on the factors is perfect on the product. For such a functional $\theta$ take $T(a,b,c)=\theta(abc)$. The unit contraction is perfect. With $N'$ the final dimension, the zero rectangles of dimensions $(h+1,N'-h-1)$ are exactly the dimension $h+1$ ideals paired with their orthogonal complements. No rectangle has a greater dimension sum by the perfect contraction. As in the preceding notes, the flattening lower bound is $N'$ and the limit of split tables yields a sum of $N'$ symmetric cubes in the limit over an algebraic closure. The single requested count thus has all the stated properties. $\square$
