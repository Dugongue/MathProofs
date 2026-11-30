# Unanchored equivalence of Walsh mutually unbiased bases

Let $F: \mathbb F_2^N\to\mathbb F_2^m$ be vectorial bent with $1\le m\le N/2$. Its Walsh family consists of the computational basis $\mathcal C$ and $2^m$ phase bases $\mathcal B_a=D_{f_a}\mathcal W$, where $f_a(x)=a\cdot F(x)$, $D_f$ is diagonal with entries $(-1)^{f(x)}$, and $\mathcal W$ is the normalized Walsh basis. Bases are regarded as sets of complex rays, and equivalence may permute all bases and rays.

For a Boolean bent function $f$, let $f^*$ be its Walsh dual, defined by $\widehat{(-1)^f}(u)=2^{N/2}(-1)^{f^*(u)}$ with the unnormalized transform. Let $r(h)$ be the dimension over $\mathbb F_2$ of the span of all derivatives $h(x+t)+h(x)$, taken modulo constants.

## Theorem

If $r(f_a^*)>N$ for every $a\ne0$, then the computational basis is intrinsic to the unlabelled family. For any vectorial bent $G$ with the same source and output dimensions, the unanchored families of $F$ and $G$ are complex unitarily equivalent exactly when $F,G$ are extended-affine equivalent. This is also equivalent to isomorphism of their vanishing-flat designs.

This applies to an infinite family with $2^{N/2}+1$ bases, the maximum size in the vectorial-bent Walsh-phase construction. Take every odd $m\ge3$, put $K=\mathbb F_{2^m}$, set $N=2m$, choose $e$ with $3e\equiv1\pmod{2^m-1}$, and for any function $g:K\to K$ use
$$
 F(x,y)=x y^e+g(y)\qquad(x,y\in K).
$$
Use the trace pairing to identify the dual labels of $K$ with elements of $K$.

## Recovering the computational basis

A cross-Gram matrix of two bases in a Walsh family has entries of common positive magnitude times signs. Take its signs in binary coordinates. The dimension of the span of pairwise row differences modulo constants is invariant under row and column permutations and independently rephasing rays. To see the phase invariance directly, take four-entry cross-ratios against a reference row and column. All row and column phases cancel. The resulting signs are the rows of the binary difference matrix evaluated modulo constants, with the reference column fixed to zero. Changing the reference row preserves the span of pairwise differences, and changing the reference column merely chooses a different representative modulo constants. The dimension is unchanged on swapping the two bases, since the dephased matrix for the reversed pair is the transpose up to the same operations.

A computational-versus-phase cross-Gram has sign exponent $x\cdot u+f_a(x)$. Its row differences modulo constants span the linear forms and have dimension $N$. A phase-versus-phase cross-Gram with labels $a,b$ instead has sign exponent $f_{a+b}^*(u+v)$, by the Walsh transform. Its invariant is exactly $r(f_{a+b}^*)$. Under the rank hypothesis, the graph of pairs with invariant $N$ is a star with computational center. There are $2^m\ge2$ leaves, so the center is unique.

Any unanchored unitary equivalence preserves that graph. Every target computational-versus-phase edge also has invariant $N$, so the target computational basis must be the center. The image of the source Walsh basis is therefore a target phase basis $\mathcal B_b$. Acting on the target by $D_{g_b}$ sends that basis to its Walsh basis and permutes the whole target family by adding $b$ to labels. The resulting equivalence fixes both designated anchors. The anchored Lean theorem now gives extended-affine equivalence and its converse, as well as the design equivalence within its stated scope. [Anchored classification and its definitions](https://github.com/Dugongue/MathProofs/blob/f3a4a45de00d931eaa44dacf868eeb8b39df19af/TwoAnchorWalshMUBClassificationAndExtensions.lean).

## The infinite family

For $a\ne0$, sum the transform of $(-1)^{\operatorname{Tr}(a(x y^e+g(y)))}$ first over $x$. Only the unique solution $y=(u/a)^3$ of $a y^e=u$ survives. The transform has magnitude $|K|$ and dual phase
$$
 \operatorname{Tr}\big(v(u/a)^3+a g((u/a)^3)\big).
$$
Rescale $u$ by $a$, which leaves the derivative rank unchanged, to obtain $h(u,v)=\operatorname{Tr}(v u^3)+q(u)$ for a Boolean function $q$.

For $B(u,w)=u^2w+uw^2$, every nonzero $u$ has a $w$ with $B(u,w)\ne0$. The values of $B$ also span $K$ over $\mathbb F_2$. A trace annihilator $c$ would satisfy $c u^2+(cu)^{2^{m-1}}=0$ for every $u$, by nondegeneracy of the trace pairing in the $w$ coordinate. Squaring gives $c^2u^4+cu=0$ for every $u$. If $c\ne0$ this would be a nonzero polynomial of degree four vanishing on all of $K$, impossible for $m\ge3$.

First derivatives in directions $(0,z)$ give the quadratics $\operatorname{Tr}(z u^3)$. Their span modulo affine functions has dimension $m$ because their polar forms are $\operatorname{Tr}(zB(u,w))$. Second derivatives in directions $(w,0),(0,z)$ give $\operatorname{Tr}(zB(u,w))$ modulo constants. Each second derivative is the sum of the first derivatives in the two directions and in their sum. These linear forms span the entire dual of $K$, since every nonzero $u$ is detected by some $w,z$. Thus the derivative span contains a $2m$-dimensional subspace of functions independent of $v$.

Every derivative is affine as a function of $v$ for fixed $u$. In the derivative in direction $(w,0)$, the coefficient of $v$ under the trace pairing is $B(u,w)+w^3$. Taking coefficients modulo the constant functions of $u$ gives $m$ further independent dimensions, because $w\mapsto B(\,\cdot\,,w)$ is linear and injective. The $v$-independent subspace is in the kernel of this coefficient map. Hence $r(h)\ge 3m>2m=N$ for every $g$, proving the criterion for the displayed family.

The route uses the repository's anchored classification and its use of cubic derivatives to recover structure from bent data. The unanchored extension and the infinite family above have a complete written proof and no new Lean audit. [Homogeneous cubic vectorial bent constructions](https://github.com/Dugongue/MathProofs/blob/f3a4a45de00d931eaa44dacf868eeb8b39df19af/HomogeneousCubicVectorialBent/PROOF.md) · [Cubic bent equivalence through polar forms](https://github.com/Dugongue/MathProofs/blob/f3a4a45de00d931eaa44dacf868eeb8b39df19af/TensorIsomorphismAndAlgebraicCrossovers/BentEquivalence.md).
