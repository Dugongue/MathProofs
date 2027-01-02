# Every affine scheme as the maximum Fermat sections of a smooth hypersurface

Fix $d\ge3$ and an infinite field $K$ of characteristic zero or of characteristic prime to $d(d-1)$. Put $D_m(x)=\sum_{i=1}^m x_i^d$. For a form $F$ on $V$ let $\mathcal R_m(F)$ be the affine scheme of linear maps $L:K^m\to V$ cut out by the coefficient identities
$$
 F(Lx)=D_m(x).
$$
Its points over a field are automatically injective since $D_m$ has independent first derivatives. The **symmetric subrank** over that field is the largest $m$ admitting such a map.

**Theorem.** For every affine $K$-scheme $S$ of finite type there is a constant $c$ such that for every sufficiently large $m$ there is a degree-$d$ form $F$ in $m+c$ variables defining a smooth projective hypersurface with
$$
 \mathcal R_m(F)\simeq S\times(\mu_d^m\rtimes\mathfrak S_m),
 \qquad \mathcal R_{m+1}(F)=\varnothing.
$$
The second factor acts by change of source coordinates. The map to the Grassmannian of image subspaces is projection onto $S$ followed by a locally closed immersion. Thus the whole scheme of Fermat sections of this size, with the parametrization forgotten, is exactly $S$. If $S$ is geometrically nonempty, these are maximum sections over the algebraic closure.

Simultaneously for **every** field extension $J/K$ one has
$$
 Q_{\rm sym,J}(F)=
 \begin{cases}
 m & S(J)\ne\varnothing,\\
 m-1 & S(J)=\varnothing.
 \end{cases}
$$
One diagonal restriction of size $m-1$ is supplied over $K$. In particular over $\mathbb Q$ one may take $d=3$ and $S=\operatorname{Spec}\mathbb Q[t]/(t^e)$ for any $e\ge1$, obtaining just one geometric maximum subspace, with local ring of length $e$. One can instead prescribe exactly the extensions attaining $m$ by any finite polynomial system over $\mathbb Q$.

For the viewpoint on symmetric subrank via Fermat sections see [Biaggi, Draisma, de Nooij and van Santen](https://arxiv.org/abs/2604.12801). The proof combines the matrix equations for [planes on smooth cubics](../UnexpectedRealizations/CubicPlanes.md), the one-unit gap for [polynomial feasibility at a rank threshold](../TensorRankMonotoneProjectionsAndGroupActions/Rank.md) and the incidence approach to [generic symmetric subrank](../TensorSubrankAndGraphSymmetry/GenericSymmetric.md). Compare also [whole schemes of Waring decompositions](../WholeDecompositionSpaces/Powers44.md). Here the prescribed form is on the receiving end of the restriction, and the only factor removed is its finite group of coordinate changes. The main issue is to rule out singular changes of the first $m$ coordinates, including changes affecting just a few summands.

## 1. The equations on a fixed subspace

Choose a closed presentation $S\subset\mathbb A^n$ by equations of degree at most two, with $n\ge1$. Introducing a variable for each successive product and its defining equation gives such a presentation by an isomorphism of schemes. Use bilinear forms $q_j$ in two lists of length $n+1$ such that $q_j((1,\lambda),(1,\lambda))$ are the chosen equations. This is possible term by term. Set $r=5$.

Let $A$ have dimension $m$ with coordinate functions $w_i$, let $B$ be the space of $r$ by $n$ matrices, of dimension $b=rn$, and set $E=A\oplus B$. Use the matrix
$$
 Z=[u\mid B],\qquad u=(u_1,\ldots,u_r)^{\mathsf T},
$$
where $B$ also denotes the variable matrix and the $u_i$ will be linear forms on $A$. Our list $Q_1,\ldots,Q_a$ consists of
* all $u_i B_{vj}-u_v B_{ij}$ with $i<v$ and $1\le j\le n$,
* the forms $q_j(Z_{1*},Z_{2*})$ on the first two rows.

Take $u_1=w_1$. Take each of the linear forms $u_2,\ldots,u_r,t_1,\ldots,t_a$ to be a sum of coordinates from its own disjoint block among $w_2,\ldots,w_m$. Choose the block sizes tending to infinity with $m$. Put
$$
 G(w,B)=D_m(w)+\sum_{\alpha=1}^a t_\alpha(w)^{d-2} Q_\alpha(Z).
 \tag{1}
$$
Every $\lambda\in S$ gives the section $w=x$, $B=u(x)\lambda^{\mathsf T}$. Also $w_1=0$, $B=0$ gives the promised restriction of size $m-1$. We will retain (1) on $E$ inside the final hypersurface.

## 2. A bounded number of exceptional summands

We work over an algebraic closure. All bounds denoted by $O(1)$ are uniform in $m$. Here is a sparsity observation. Suppose on a space with $l=m-O(1)$ independent coordinates $x_i$ there is an identity
$$
 \sum_{i=1}^l x_i^d-\sum_{j=1}^m L_j^d=P
 \tag{2}
$$
where $P$ depends on at most a bounded number of linear forms. Then all but $O(1)$ of the $L_j$ match distinct $x_i$ up to $d$-th roots of unity.

Indeed, differentiate (2). The $l$ coordinate powers $x_i^{d-1}$ lie in the span of the $L_j^{d-1}$ and a space of bounded dimension. Thus modulo the coordinate powers the $L_j^{d-1}$ span a space of bounded dimension. Also $\operatorname{rank}(L_j)\ge l-O(1)$, since the differential of $P$ is contained in a fixed-dimensional span of linear differentials and the first derivatives of the leftmost diagonal form are independent.

Keep a linearly independent set of $s=l-O(1)$ rows $L_j$. For a partition of the coordinates into $I,J$, look at the rows touching $J$. The restrictions of these rows to $I$ have rank $O(1)$. In fact the coefficients of bidegree $(1,d-2)$ in the powers $L_j^{d-1}$ are unaffected by quotienting by coordinate powers. Evaluating the $J$ variables at a common general vector gives precisely the indicated restrictions up to nonzero factors, since $d-1$ is invertible. Hence at most $|J|+O(1)$ independent rows touch $J$. Give each coordinate either color independently with probability one half. A row involving just one coordinate touches $J$ with probability one half and any other row with probability at least three quarters. Taking expectations shows that only $O(1)$ of the $s$ rows can involve several coordinates. The remaining rows use distinct coordinates. After transferring the bounded number of discarded powers to the right in (2), the remaining diagonal difference depends on only a bounded number of linear forms. Its derivative rank is exactly the number of nonzero coefficients. This proves the observation.

We also record a fact about
$$
 D_e(z)-D_e(y).
$$
A linear subspace on which this vanishes has dimension at most $e$. Indeed on a subspace of dimension $h$ the $2e-h$ normal partial derivatives have no common projective zero by smoothness, so $2e-h\ge h$ by the dimension theorem. At equality choose $e$ independent coordinates on the subspace. The other $e$ forms represent a nonsingular diagonal form in those coordinates with nonzero coefficients, so are independent by differentiation. Their $(d-1)$-st powers must span the coordinate powers, again by differentiation. The mixed coefficients of type $(d-2,1)$ force each form to involve only one coordinate. Thus the $2e$ entries are paired by proportionality, with coefficients making each pair cancel. The same argument shows that the linear automorphisms of $D_m$ on geometric points are monomial with $d$-th roots of unity.

## 3. Rigidity inside $E$

Suppose $G(w(x),B(x))=D_m(x)$ by a linear substitution. Applying (2), cancel matched powers. The remaining $e=O(1)$ source coordinates are denoted by $z$ and the remaining $e$ rows of $w$ by $y$. We have
$$
 D_e(z)-D_e(y)=\sum_\alpha t_\alpha^{d-2} Q_\alpha(Z).
 \tag{3}
$$
Here $t,u$ are evaluated on $w(x)$. We prove that the left side must vanish identically, without assuming $w$ invertible.

Removing the $y$ contributions from $t,u_2,\ldots,u_r$ gives lists $t^0,u^0_2,\ldots,u^0_r$. Together with $z$ they are independent linear forms, since each large block has matched rows remaining, with disjoint supports on matched coordinates. On $\ker t$ the image under $(z,y)$ is a subspace on which the split diagonal in (3) vanishes. Thus it has dimension at most $e$. It follows that
$$
 \operatorname{rank}(z,y,t)\le e+a.
$$
But $z,t^0$ already give $e+a$ independent forms in this span. Consequently $t$ has full rank $a$, the image of $\ker t$ under $(z,y)$ has dimension exactly $e$, and on the common kernel $N=\ker(z,y,t)$ the functions $u_2,\ldots,u_r$ are independent.

If $d>3$, the right side of (3) belongs to the square of the ideal generated by $t$. We prove the same for $d=3$. Use $t$ as part of a coordinate system and take the coefficients linear in $t$, with the other variables on $\ker t$. Each $Q_\alpha(Z)|_{\ker t}$ then depends only on the image of $(z,y)$ there, by the left side of (3). In particular all these quadrics vanish on $N$ and their polar pairings between $N$ and $\ker t$ vanish.

On $N$ the first-column minors force $B=u\lambda^{\mathsf T}$ for a fixed list $\lambda$. Indeed two independent coordinates of $u$ suffice by coprimality of independent linear forms, and the other minors propagate the result. For a vector in $\ker t$, subtract $\lambda_j u$ from column $j$ of $B$. Its wedge with every $u(N)$ is zero by the polar equations, so the difference is zero. Now the remaining quadrics on $\ker t$ are $u_1u_2\,q_j((1,\lambda),(1,\lambda))$. If $u_1$ is nonzero on $N$, their vanishing on $N$ suffices. Otherwise the polar equation against a vector of $N$ with $u_2\ne0$ forces these same quadrics to vanish on $\ker t$. This proves the square-ideal assertion also for cubics.

By Section 2 the image of $\ker t$ in $(z,y)$ is a maximal paired subspace. The only directions in the ambient $2e$-space along which the derivative of $D_e(z)-D_e(y)$ vanishes identically on this subspace are the directions belonging to it. Indeed each independent paired coordinate contributes its $(d-1)$-st power times a nonzero multiple of the corresponding linear pairing equation on the direction. This assertion is vacuous for $e=0$. By (3) and the square-ideal assertion, the whole image of $(z,y)$ lies in the paired subspace. This proves that $D_m(w)=D_m(x)$. The map $w$ is therefore a monomial automorphism as above.

After a change of source coordinates take $w=x$. The forms $t,u$ are now independent. The restriction identity reduces to
$$
 \sum_\alpha t_\alpha^{d-2} Q_\alpha(Z)=0.
 \tag{4}
$$
Reducing to terms of degree $d-2$ in $t$ gives all $Q_\alpha=0$ on $\ker t$. Therefore on that kernel $B=u\lambda^{\mathsf T}$ with $\lambda\in S$. Write the full matrix as $u\lambda^{\mathsf T}+\sum_\beta t_\beta C_\beta$. Look at terms of degree $d-1$ in $t$ in (4), with $u$ among the complementary coordinates. They give
$$
 \sum_{\alpha,\beta} t_\alpha^{d-2} t_\beta
 \,d_B Q_\alpha(u,u\lambda^{\mathsf T})[C_\beta]=0 .
 \tag{5}
$$
For any entry $(C_\beta)_{vj}$ choose $i$ different from $v$ and outside the two rows used by $Q_\beta$. Let $\alpha$ index the minor in rows $i,v$ and column $j$ against the first column. Its contribution to $t_\alpha^{d-2} t_\beta u_i$ is the indicated entry up to sign. Even when $d=3$ the reversed indices do not contribute because $Q_\beta$ uses neither row $i$ nor its coordinates. This proves $C_\beta=0$ for every $\beta$.

## 4. A smooth extension with no extra sections

Put $p=a+r+b$ and let $P$ have dimension $p$ with coordinates $s_1,\ldots,s_p$. On $V=E\oplus P$ take
$$
 F=G+H,\qquad H\in(s_1,\ldots,s_p)_d ,
$$
allowing the full degree-$d$ part of this ideal. Here $c=b+p$ is constant.

A general such extension is smooth. Off $\mathbb P(E)$ one can prescribe all first jets at a point by varying $H$, by taking a nonvanishing $s_i$ times arbitrary forms of degree $d-1$. The singularity conditions thus outnumber the point dimensions. On $\mathbb P(E)$ one need consider only singular points of $G$. At such points the vector of $w_i^{d-1}$ belongs to the span of the coefficient vectors of $t,u$ by (1). The coordinate power map is finite, so this locus in $\mathbb P(E)$ has dimension at most $a+r+b-1$. At each such point the $p$ normal derivatives vary independently. Both bad incidences have projections with proper closure in the affine parameter space.

We claim also that a general extension admits no solution with $s(x)$ of rank $h>0$. Here $h\le p$ is bounded. The choices of $s(x),B(x)$ have dimension $O(m)$. On $\ker s(x)$ choose $m-h$ independent coordinates from the source coordinates. The omitted $h$ powers can be absorbed into the bounded-variable error in (2). By Section 2 all but $O(1)$ rows of $w$ match distinct chosen coordinates up to roots of unity on $\ker s(x)$. Thus the possible $w$ have dimension $O(m)$ for fixed $s(x)$, since only a bounded number of rows are unrestricted, and each matched row has just $h$ parameters to lift. The discrete choices are finite at each $m$.

On any such injective map into $V$, varying $H$ supplies every degree-$d$ polynomial in the ideal generated by the $h$ independent linear forms of $s(x)$, since arbitrary linear forms extend. Even using one such generator gives $\binom{m+d-2}{d-1}$ independent conditions on $H$. This exceeds the linear dimension bound for large $m$. Hence the bad incidence again has projection with proper closure. These counts use only geometric points and make no assumption of generic reducedness.

## 5. The full scheme

We prove equality of ideals along every desired section. Normalize its monomial map to $w=x$ by precomposition. In the space of all substitutions write
$$
 w=x+W(x),\qquad s=C(x),\qquad B=u(x)\lambda^{\mathsf T}+M(x),
$$
where the coefficient of $u_1$ in row one of each column of $M$ is set to zero, in a basis of linear forms extending $u,t$. This defines $\lambda$ as coordinates and is an invertible linear reparametrization up to translation. The intended ideal is generated by all entries of $W,C,M$ and $q_j((1,\lambda),(1,\lambda))$.

The coefficient equations belong to this ideal. Write them as a matrix times these generators, by first setting $W,C,M$ to zero and then expanding the difference. At a desired point the matrix applied to formal scalars is the polynomial
$$
 dG_{(x,u\lambda^{\mathsf T})}[W,M]
 +\sum_i C_i(x) R_i(x)
 +\sum_j \eta_j\, t_{\alpha(j)}^{d-2}u_1u_2,
 \tag{6}
$$
where $R_i=(\partial H/\partial s_i)(x,u\lambda^{\mathsf T},0)$, and $\alpha(j)$ is the index assigned to $q_j$. Crucially $\eta_j$ are independent placeholders for equation values. We prove injectivity even allowing these placeholders, so that a unit minor recovers every generator in the local ring.

First we record two elementary independence properties.

* On $\ker t$, the products of the $m$ restricted $x_i^{d-1}$ with a basis of linear forms on $\ker t$ are linearly independent. Eliminate the last variable of each $t$ block. For the remaining coordinate powers all products are distinct monomials. The extra powers are, up to signs, $L^{d-1}$ with $L$ the sum of the remaining variables in a block. Suppose their coefficients are linear forms. Testing monomials $x_i^{d-2}x_j x_k$ with $i,j$ distinct in the block and $k$ outside it forces the outside coefficients to vanish, since $d-1$ is invertible and no other block contributes. For distinct $i,j,k$ inside, the same monomial gives $(d-2)a_i+a_j+a_k=0$ for the inside coefficients after division by $d-1$. Varying $k$ forces all these coefficients equal, then zero since $d$ is invertible. Each block has at least four remaining variables.
* On $\ker t$ with any subset of $u_i$ also set to zero, the restricted coordinate squares are independent except for $x_1^2$ when $u_1$ is set to zero. Eliminate the last variable of each affected block. The extra squares are recognized by a mixed monomial in their own blocks, using invertibility of two.

For a general $H$ a zero of (6) must have $C=0$, uniformly for all $\lambda\in S$. To see this, quotient the target space of degree-$d$ forms by the span of the $x_i^{d-1}$ times all linear forms. The contributions of $W,M,\eta$ remaining in this quotient lie in a space of dimension $O(m)$ even though $W$ has $m^2$ entries. Indeed only the variations of $t,u,B$ in the bounded list of correction terms matter. Fix $\lambda$ and nonzero $C$ of rank $h\le p$. Variation of $H$ permits arbitrary $R_i$ by using $s_i$ times forms in $w$. The span of the resulting sums has dimension at least $\binom{m+d-2}{d-1}$ before taking the quotient. It loses at most $m^2-(m-h)^2$ dimensions in the quotient, because restriction to $\ker C$ kills these sums while the space being divided out restricts to dimension at least $(m-h)^2$, using $m-h$ independent coordinates there. Thus membership in the indicated $O(m)$-dimensional space costs at least a quadratic number of independent conditions. The choices of $\lambda,C$ have dimension only $O(m)$, so the bad incidence has projection with proper closure. This argument applies after normalization for all monomial maps.

Now put $C=0$ in a zero of (6). Evaluate on $\ker t$. The derivatives of the correction terms vanish there because $Q_\alpha(u,u\lambda^{\mathsf T})=0$ and $d\ge3$. By the first independence property each component of $W$ is a linear combination of the $t_\alpha$. For $d>3$ comparison in degree one in $t$ gives $W=0$ by independence of the restricted coordinate powers, which follows from the same property.

For $d=3$ compare the coefficients linear in $t$, working in complementary coordinates including $u$. Each such comparison places a combination of restricted coordinate squares equal, up to sign, to
$$
 d_B Q_\alpha(u,u\lambda^{\mathsf T})[M_0]
 + \eta_j u_1u_2
 \tag{7}
$$
on $\ker t$, omitting the last term for minors, with $M_0=M|_{\ker t}$. Indeed variations of $t$ multiply vanishing quadrics, and variations of $u$ already contain a $t$. For a minor in rows $i,v$ the right side vanishes on setting $u_i=u_v=0$. Thus for $i,v>1$ it is zero by the second independence property. These minors imply $(M_0)_{ij}=\delta_j u_i$ for $i>1$, with constants $\delta_j$. For a minor in rows $1,v$ the only possible square left is $u_1^2$. But the minor variation is now divisible by $u_v$, forcing it to vanish too. Thus $M_0=u\delta^{\mathsf T}$, so $\delta=0$ by our choice of coordinates. For a $q_j$ equation only $\eta_j u_1u_2$ remains. Again setting $u_1=u_2=0$ leaves only $u_1^2$ as a possible square, and divisibility by $u_2$ forces zero. Hence all combinations of squares vanish and $W=0$.

With $W=C=0$, for any $d$ the degree $d-2$ terms in $t$ of (6) immediately give $M_0=0$ by the first-column minors and the coordinate normalization, and then $\eta=0$. Finally the degree $d-1$ terms kill the remaining coefficients of $M$ exactly as in (5). This proves the required injectivity and local ideal equality. In particular no reduction of $S$ was made.

## 6. Assembly

The finitely many nonempty open requirements on $H$ intersect over $K$ since the parameter space is affine and $K$ infinite. The geometric points of $\mathcal R_m(F)$ have all been classified, and the local ideal equality gives exactly the disjoint copies of $S$ indexed by monomial maps over an algebraic closure. The geometric automorphisms of $D_m$ have zero infinitesimal stabilizer by independence of $x_i^{d-1}x_j$. Thus the indicated monomial group gives the full stabilizer scheme as well. The morphism from $S$ times this group, obtained by (1) and precomposition, is defined over $K$ and is an isomorphism after extension to an algebraic closure, hence over $K$. In the Grassmannian chart projecting isomorphically onto $A$ the image consists of the graphs $B=u\lambda^{\mathsf T},s=0$. These identify $S$ by a closed immersion into that chart. This proves the stated description after forgetting the parametrization, also for the sheaf quotient by the group.

A substitution giving $D_{m+1}$ would give the classified maps on each coordinate $m$-space. Its first $m$ output coordinates would therefore send any $m$ out of the $m+1$ source basis vectors to multiples of distinct coordinate vectors. This is impossible. The supplied restriction in Section 1 and the scheme isomorphism now give both values of the symmetric subrank over every extension.
