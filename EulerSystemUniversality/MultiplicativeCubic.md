# Unipotent product-one triples of block length at most three

Let $g_1g_2g_3=I$ with $(g_i-I)^3=0$ on a finite-dimensional vector space over an algebraically closed field of any characteristic. We prove that every simple such triple is either trivial on a line or has dimension three. In dimension three all three matrices then have a single unipotent block. This holds without initial rank assumptions, including in characteristics two and three.

Together with [the construction in block length four](FourChains.md) this proves the sharp length threshold for product-one triples encoding arbitrary matrix tuples while preserving simplicity. The same threshold holds on the additive side by [Cubic additive triples](CubicTriples.md). We give an interpolation between the two problems, including a matrix algebra description over arbitrary commutative rings after inverting one central element.

For context see [Kostov's survey on the Deligne–Simpson problem](https://arxiv.org/abs/math/0206298) and the three-puncture problem in [Three unipotent monodromies](UnipotentTriples.md), related to the anonymous project *gln* [local fundamental matrix](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/PCurvature/TameSystems/LocalFundamentalMatrix.lean). The classification here is algebraic.

## 1. One mixed relation

Use a commutative base ring $R$ and $t\in R$. For two generators $A,B$ put
$$
 C=A^2B+ABA+BA^2,\qquad D=B^2A+BAB+AB^2.
$$
Consider the unital associative algebra with relations
$$
 A^3=B^3=0,\qquad C(I-tB)+(I+tA)D=0.
 \tag{1}
$$
At $t=0$ the last relation says $(A+B)^3=0$.

At $t=1$ use the triple
$$
 g_1=I+A,\qquad g_2=(I-B)^{-1},\qquad g_3=(g_1g_2)^{-1}.
$$
Both directions of this change of variables are polynomial on the cubic loci by geometric series. Set $W=g_1g_2$. Then
$$
 \begin{aligned}
 W+W^{-1}-2I&=(A+B)^2+AB^2-BA^2,\\
 (W-I)(I-B)&=A+B,\\
 W^{-1}(W-I)^3(I-B)
 &=C+D+AB^2 A-BA^2 B\\
 &=C(I-B)+(I+A)D.
 \end{aligned}
$$
For the last equality the two mixed words $ABAB,A^2 B^2$ cancel in $AD-CB$. Hence (1) is precisely the product-one problem with three cubic unipotence conditions. Submodules and intertwiners are unchanged by this correspondence.

Crucially
$$
 z=(I+tA)^{-1}C=-D(I-tB)^{-1}
 \tag{2}
$$
is central. The first expression commutes with $A$ by $A^3=0$, and the second commutes with $B$ by $B^3=0$.

## 2. The algebra where the central element is invertible

Denote the algebra (1) by $\mathcal A_t$. There is an isomorphism of $R$-algebras
$$
 \mathcal A_t[z^{-1}]\simeq \operatorname{Mat}_3(S_t),\qquad
 S_t=R[\lambda,\lambda^{-1},d,e]/\big(d^3+\lambda e(e+1+td)\big),
 \tag{3}
$$
where $z$ maps to $\lambda I$. The formulas for $A,B$ are
$$
 A=\begin{pmatrix}0&0&0\\1&0&0\\0&1&0\end{pmatrix},\qquad
 B=\begin{pmatrix}
 d&t\lambda&\lambda\\
 e&-d&0\\
 -te-d^2/\lambda&-1-e&0
 \end{pmatrix}.
 \tag{4}
$$

To prove this, work on any module where $z$ is invertible, writing $\lambda$ for its action. Treat the module as one over $R[\lambda,\lambda^{-1}]$. The identity $C=\lambda(I+tA)$ gives $A^2Bu=\lambda u$ for $u\in\ker A$. Let $L=B\ker A$. The map $A^2:L\to\ker A$ has inverse $\lambda^{-1}B$. The whole module is a direct sum
$$
 L\oplus AL\oplus A^2L.
$$
Indeed first subtract a vector of $L$ with the same image under $A^2$, then one of $AL$ with the same image under $A$, leaving a vector in $A^2L$. The same argument gives uniqueness. This needs no freeness.

Use these identifications, so $A$ acts as in (4). The last column of $B$ is forced by $BA^2|_L=\lambda I$. The remaining entries of $C=\lambda(I+tA)$ give
$$
 B=\begin{pmatrix}
 d&t\lambda&\lambda\\
 e&-d&0\\
 g&h&0
 \end{pmatrix}
$$
for endomorphisms $d,e,g,h$ of $L$. To check the other relation, block multiplication gives
$$
 D+\lambda(I-tB)=
 \begin{pmatrix}
 \lambda(h+e+I)&0&0\\
 d^2+t\lambda e+\lambda g &\lambda(h+e+I)&0\\
 ed-de & d^2+t\lambda e+\lambda g &\lambda(h+e+I)
 \end{pmatrix}.
$$
Thus $g=-te-d^2/\lambda,\ h=-I-e,\ ed=de$. The entries now commute, and the characteristic polynomial of this three-by-three matrix has trace coefficient and quadratic-minor coefficient zero. Its determinant is
$$
 \lambda(eh+dg)=-d^3-\lambda e(e+I+td).
$$
By Cayley–Hamilton its cube is that scalar on the three copies of $L$. Hence $B^3=0$ is exactly the relation of $S_t$ acting on $L$.

Conversely the same identities verify (1) for (4) over $S_t$. The resulting algebra homomorphism is onto. In fact the matrix units in the image include
$$
 e_{11}=\lambda^{-1}BA^2,\qquad
 e_{12}=\lambda^{-1}e_{11} B A-t e_{11},\qquad
 e_{13}=\lambda^{-1}e_{11}B(I-e_{11})-t e_{12}.
$$
Multiplying by powers of $A$ gives all units. The entries $d,e$ of $B$ can now be isolated in any corner, proving surjectivity. Every module for the localized algebra factors through this map by the preceding decomposition, applied in particular to the left regular module. This proves injectivity and (3).

## 3. Simple triples and the sharp threshold

Let the ground field be algebraically closed. On any nonzero finite-dimensional simple module the central element $z$ is scalar, since any eigenspace is invariant.

If this scalar is nonzero, (3) applies. The commuting endomorphisms $d,e$ on $L$ have a common eigenline. Its three copies are invariant, so simplicity forces dimension three. Conversely each point of (3) gives a simple module by the matrix units, and different points are distinguished by the scalar central coordinates of the localized algebra.

If the scalar is zero, $C=D=0$. This is exactly Section 2 of [Cubic additive triples](CubicTriples.md). A simple module is either trivial on a line or three-dimensional with a single nonzero scalar parameter $s$, namely the eigenvalue of $AB$ on $\ker A$.

In both cases of dimension three, $A$ has a full block. At $t=1$, cyclically permuting $g_1,g_2,g_3$ preserves simplicity and places any of them first. Therefore every one of the three unipotents has a full block. In particular even allowing arbitrary mixtures of blocks of sizes one through three cannot produce irreducible triples of unbounded dimension.

The opposite shifts in any dimension give simple input pairs. Thus three cannot suffice for a universal encoding by unipotent product-one triples preserving simplicity. Four suffices over every commutative ring with the stronger invariant-submodule and intertwiner properties of [Four chains](FourChains.md). In that construction all three unipotents have only blocks of size four.

The argument is informal. Formula (3) describes the entire algebra on the indicated central open subset. The simple-module statement at $z=0$ does not classify its extensions there.
