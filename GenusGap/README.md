# A genus gap in the locus of tangent rank at most one

Let $Y$ be a smooth cubic in $\mathbf P(V)$ in characteristic zero over an algebraically closed field, with $n=\dim V\ge4$. Write $T$ for the polarization and $H_x=T(x,-,-)$ for the full contraction. Let $C\subset Y$ be an integral curve on which the second fundamental form has rank at most one.

**Theorem.** Either $C$ is the smooth plane cubic of a direct ternary summand or the genus of its normalization is at least seven.

Use [the low tangent rank lemma](../GeneralTrees/LowTangents.md). At the generic point $p$ of $C$, $H_p$ has rank three. Its kernel $K$ defines a map from the normalization to the Grassmannian of $(n-3)$-spaces. The degree $k$ of the pulled-back Plücker bundle is at most $g-1$ for normalization genus $g$. If $K$ is constant the plane summand conclusion holds. Assume $K$ varies, so $g\ge2$. Let $U$ be the vector span of $C$.

In fact $\dim U\ge4$. A plane curve with genus at least two has degree at least four. A plane containing it would thus lie in $Y$. At all points of $C$ the differential of the gradient map restricted to this plane has rank at most one. Three general combinations of the gradient quadrics define a finite morphism from the plane to a plane by base-point-freeness and ampleness. Its ramification divisor is a cubic by separability and the canonical class formula, and contains $C$, impossible.

## 1. The short list of Plücker images

Assume $g\le6$. Then $k\le5$. Write $Z$ for the Plücker image. If the map is birational, the plane genus bound by generic projection gives $g\le(k-1)(k-2)/2$, forcing $g=6,k=5$. Clifford's theorem gives at most three independent sections of the pulled-back line bundle, special by Riemann–Roch. Hence $Z$ is a plane quintic. If the map has degree at least two, the image has degree at most two, hence is a line or a plane conic. For a conic the map must have degree two.

Let $K_0$ be the common subspace of all the kernels. We have $T(U,K_0,V)=0$ and hence $U\cap K_0=0$ by smoothness. In particular if $\dim K_0=n-4$ then $V=U\oplus K_0$, and the cubic splits as the sum of smooth forms in these two blocks. We can then work in dimension four with kernel lines $K/K_0$.

We first exclude the plane quintic. Its entire plane lies in the Grassmannian by the quadratic Plücker equations. Such a plane parametrizes either spaces containing a fixed $(n-4)$-space or spaces inside a fixed $(n-2)$-space $D$ containing a fixed $(n-5)$-space. Indeed any two members of a Grassmannian line intersect in codimension one, as follows by putting their intersection first in a basis and using decomposability of the sum of two Plücker vectors. A third member either contains that intersection or lies in their sum. These alternatives are closed, so one holds throughout the plane. In the latter case the family of hyperplanes in the sum is a projective plane in its dual and the common intersection has the indicated dimension.

In the first case work in dimension four as above. Write $v$ for the kernel direction. Since $H_v p=0$, the quartic determinant of $H_v$ vanishes on the plane quintic, hence on its plane. Along that plane the rank is generically three by separability of the finite gradient restricted to the plane. In fact wherever the rank is three on the plane, with kernel direction $x$, differentiation of the determinant along the plane shows that $T(x,x,-)$ annihilates its vector span, since the adjugate is a nonzero multiple of $xx^{\mathsf T}$. Thus the kernel direction is constant on this open by finiteness of the gradient. The open meets the quintic, since otherwise all cubic minors would vanish on the plane. This would make $[p]$ constant, a contradiction.

In the second case $H_p|_D$ vanishes on $K$ in either slot. It cannot vanish identically for general $p$, since then the gradients of vectors of $D$ would all annihilate $U$, impossible by finiteness and $\dim U\ge4$. It is therefore a nonzero multiple of the square of the hyperplane equation of $K$ in $D$. These squares span a space of dimension six, because the plane quintic lies on no conic. Yet $p\mapsto H_p|_D$ is linear on $U$, of dimension at most five, again impossible.

## 2. Repeated kernels

Suppose $Z$ is a line or conic. Over its function field put
$$
 A=\{a\in V:T(a,K,V)=0\}.
$$
This space contains the distinct generic points above the same kernel after scalar extension. Thus $\dim A\ge2$. Also $A\cap K=0$ by smoothness.

Differentiate along a separating parameter on the kernel curve. For local sections $a\in A$ and $v\in K$,
$$
 T(a,v',-)=-T(a',v,-)\in(A+K)^\perp.
 \tag{1}
$$
Indeed the left side annihilates $K$ and the right side annihilates $A$. For a general point $p$ above this kernel, $H_p$ has kernel exactly $K$. Consequently (1) embeds the image of the derivative of $K$ in $(A+K)^\perp$ by $H_p$. The derivative is nonzero by separability. Thus $\dim A=2$ and the derivative has rank one.

Write $K^+$ for the span of $K$ and its derivatives, of dimension $n-2$. The linear map
$$
 A\longrightarrow\operatorname{Hom}(K^+/K,(A+K)^\perp),\qquad
 a\longmapsto (v'\mapsto T(a,v',-))
$$
is nonzero, with target of dimension one. Its kernel is a line generated by $w$. Thus $H_w$ kills $K^+$ and has rank at most two. Also $w'\in A$ by (1).

For a line $K^+$ is fixed. For a conic, since the derivative has rank one, each general tangent line to the conic lies in the Grassmannian. Indeed a tangent direction of rank one varies a single basis vector modulo the subspace, which gives a projective line in Plücker coordinates. The tangent lines fill the plane, so the same two alternatives for Grassmannian planes apply. In the second alternative $K^+=D$ is fixed.

When $K^+$ is fixed, $[w]$ must be constant, for otherwise $w,w'$ span $A$ and both their contractions kill $K^+$, contrary to the rank of $H_p$. In the remaining conic case work in dimension four as in §1. Now $K$ is the varying line of vectors on a plane conic and $K^+$ its tangent span. On the three-dimensional space of that plane $H_w$ must restrict to zero. Otherwise it restricts to a multiple of the square of the tangent equation, and these squares span a space of dimension five by the quadratic parametrization of the dual conic. This exceeds the dimension of the space of $w$'s. The gradients of the plane span at least three dimensions by finiteness, so their annihilator containing $w$ has dimension at most one. Thus $[w]$ is constant in all cases.

## 3. Excluding the constant direction

Take a constant representative $w$. Its rank is one or two.

If $H_w$ has rank two then $B=\ker H_w=K^+$ is fixed. Equation (1) implies
$$
 T(A,A,B)=0 .
$$
We claim $A\cap B=0$. Otherwise $f|_A$ is zero or a scalar times a cube of a linear form. The latter cannot contain two distinct projective zeros if the scalar is nonzero. If the restriction vanishes identically, the image $H_p(A)$ lies in $(A+K)^\perp$ of dimension one, impossible since $H_p$ is injective on $A$.

Thus $A$ is a complement to the fixed $B$. For each fixed vector in $V/B$ take its lift $a$ in $A$, so $a'\in B$. Then $T(a,a,-)$ lies in the fixed $B^\perp$ and its derivative $2T(a,a',-)$ also annihilates $A$ by the displayed equation. The derivative is therefore zero.

The projective gradient is finite, so every such nonzero lift has constant projective class. Taking a basis of the quotient makes $A$ constant, a contradiction.

It remains to treat rank one. Since $H_w w\ne0$, the cubic splits as a pure cube on $\langle w\rangle$ and a complementary cubic on $\ker H_w$. Take a rational generator $a$ of $A\cap\ker H_w$ over the function field of $Z$. Then $p$ can be represented as $a+t w$, with $t^3=-f(a)/f(w)$. The residue field of the generic point of $C$ over $Z$ is generated by $t$. Since the ground field contains the cube roots of unity, this degree is one or three. This excludes the conic case.

For the line case work in dimension four. Here $w$ lies in the four-space after splitting off $K_0$, since $A$ contains the two distinct generic points and is their span. The complementary cubic is a smooth ternary cubic. Within its three-space the kernel direction $v$ ranges over a projective line because $K/K_0$ is killed by $H_w$. The ternary contraction at $v$ kills $a$ by symmetry, hence is singular throughout this line. Its generic rank on the line is two by separability of the finite ternary gradient. As in the adjugate argument of §1, the ternary gradient at its kernel $[a]$ annihilates the fixed vector plane of the line. Therefore $[a]$ is constant. Once again $A$ would be fixed, impossible. This proves the theorem.
