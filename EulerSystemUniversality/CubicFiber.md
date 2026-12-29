# The cubic algebra at the singular point

We continue [the center calculation](CubicCenter.md) for cubic additive and multiplicative triples. We prove a freeness statement over a polynomial subring, compute the full central fibre at the singular point, and show that the two explicit matrix charts on the smooth locus admit no common global system of matrix units. There is a change of fibre length in characteristic three.

The algebraic setting comes from [Three unipotent monodromies](UnipotentTriples.md). The original differential motivation is the anonymous project *gln* [local fundamental matrix](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/PCurvature/TameSystems/LocalFundamentalMatrix.lean). Everything below is about the associative algebra itself.

## 1. Eighteen free generators

Over any commutative base $R$ use the algebra $\mathcal A$ and central coordinates $z,X,Y$ of [the center calculation](CubicCenter.md), including the interpolation parameter $t\in R$. Thus $A^3=B^3=0$,
$$
 A^2B+ABA+BA^2=z(1+tA),\qquad
 B^2 A+BAB+AB^2=-z(1-tB),
$$
and $X=B^2 A^2-(AB)^2+tzAB$. At $t=0$ the pair gives a cubic nilpotent additive triple and at $t=1$ a cubic unipotent product-one triple.

**Proposition.** The algebra is free over $R[z,X]$ with basis
$$
 B^i (AB)^j A^l,\qquad 0\le i,l\le2,\quad 0\le j\le1 .
 \tag{1}
$$

Indeed the same list with $j$ unrestricted from above is a basis over $R[z]$. Write $m_{ijl}$ for its elements. Multiplying by $X$ gives
$$
 X m_{ijl}=-m_{i,j+2,l}+tz\, m_{i,j+1,l}
       +\mathbf 1_{i=j=l=0}\,m_{202}.
 \tag{2}
$$
Use centrality to insert $X$ just after $B^i$ and observe that the $B^2A^2$ term survives only for the empty word. This proves generation by (1). In $X^a m_{ijl}$ the largest middle exponent is $j+2a$, with coefficient $(-1)^a$ and unchanged outer exponents. For $j=0,1$ the resulting largest terms are distinct over all indices, proving independence.

## 2. The two successive fibres

Let $Q=\mathcal A/(z,X)$. The relations are homogeneous in word length and independent of $t$. By (1) the degree counts over $R$ have generating polynomial
$$
 (1+s+s^2)^2(1+s^2).
$$
In particular all words of length greater than six vanish, and the degree-six part has basis $u=B^2 A B A^2$.

The full central fibre over $z=X=Y=0$ is
$$
 Q/(3u).
 \tag{3}
$$
To see this, in $Q$ put $M=BAB^2=-B^2AB$. The central element $Y$ specializes to $A^2M+AMA+MA^2$. Its last term is $-u$. Its middle term is $(AB)^2 BA=B^2A^2BA=-u$, using $A^2B=-ABA-BA^2$ and $(AB)^2=B^2A^2$. For the first term use
$$
 A^2M=-A^2 B^2 A B,\qquad
 A^2 B^2=-ABAB+BABA+B^2 A^2.
$$
On multiplying the second equality by $AB$ the first and third terms die since $(AB)^3=A^3=0$. The middle term is $BABA^2 B=-BABABA-BAB^2 A^2=u$, using $B(AB)^2 A=0$. This gives $Y=-3u$ as claimed. The ideal of $u$ is simply $Ru$ by the degree bound.

Over a field, both $Q$ and (3) are local algebras. Their positive-degree ideals are nilpotent and have quotient the ground field. Thus the singular central fibre has the following sizes and radical nilpotence indices:
$$
 \begin{array}{c|cc}
 &\text{dimension}&\min\{j : \operatorname{rad}^j=0\}\\ \hline
 \operatorname{char}=3&18&7\\
 \operatorname{char}\ne3&17&6 .
 \end{array}
$$
The indices follow from the highest surviving degree since the algebras are generated in degree one.

## 3. No global matrix units on the smooth locus

Let the ground ring now be a field $k$. Write $\mathcal Z$ for the center and $U$ for the punctured surface $\operatorname{Spec}\mathcal Z\setminus\{0\}$. From [the two chart formulas](CubicCenter.md) this is the smooth locus, covered by the principal opens of $z$ and $X$. The sheaf of algebras induced by $\mathcal A$ is the endomorphism algebra of a rank-three vector bundle on $U$. Indeed the matrix formulas agree by change of basis on the overlap. In the notation of that note the matrix whose columns are $v,Av,A^2v$ is an invertible transition, so one can glue the two free modules by this matrix.

**Claim.** This endomorphism algebra on $U$ has no idempotent global sections except $0,1$. In particular there is no isomorphism with the matrix algebra over the structure sheaf on all of $U$, and the displayed vector bundle is indecomposable.

First the sections over $U$ are exactly $\mathcal A$. They form the intersection
$$
 \mathcal A[z^{-1}]\cap\mathcal A[X^{-1}]
 \quad\text{in }\mathcal A[(zX)^{-1}].
$$
In basis (1) this is the corresponding intersection of localizations of $k[z,X]$ in each coordinate, giving $k[z,X]$ itself by coprimality.

If an idempotent belongs to $(z,X)\mathcal A$, it belongs to every power of that ideal by taking powers of the idempotent. The intersection of all these powers is zero by (1). Since the quotient $Q$ is local, every idempotent of $\mathcal A$ or its complement lies in $(z,X)\mathcal A$. This proves the claim.

The same gluing computation identifies the global endomorphism algebra even after restricting the construction to the inverse image of the local scheme at $(z,X)$ in the polynomial base. The idempotent argument still works by the intersection of powers in that local polynomial ring. These are informal proofs.
