# Constant periodic data and undecidable integral sections

A single smooth family has the same closed-point counts, the same arithmetic zeta function and even naturally isomorphic point functors on finite rings throughout. Yet the set of parameters admitting an integral point can be any computably enumerable set. The construction separates periodic data from integral descent without invoking a Riemann hypothesis or any new analytic estimate.

## 1. A smooth arithmetic family

Take any polynomial $F(t,z)$ over $\mathbb Z$ in one parameter and an $m$-tuple $z$. Use

$$
c=6F(t,z),\qquad d=2y+c .
$$

Over the base with coordinates $(t,z)$ define $X$ by the four coordinates $x,y,A,B$ with

$$
 x,\ y,\ x+d\ \text{invertible},\qquad
 A(x-c)+Bd=1. \tag{1}
$$

Invertibility is an affine condition, equivalently specified by adjoining a unique inverse. Denote the scheme at a fixed integer $t$ by $X_t$, retaining $z$ among its variables. Write $X^\circ$ for the model obtained by replacing $c$ identically by zero.

**Integral points.** For every integer $t$, the image of $X_t(\mathbb Z)$ on the $z$-coordinates is exactly the set of integral zeros of $F(t,z)$. Indeed $x,y,x+2y+c$ are signs, so $|c|\le 4$. The factor 6 forces $c=0$. Conversely take $x=1$, $y=-1$, $A=1$ and $B=0$. Every such zero therefore has a specified lift.

By the [Davis–Putnam–Robinson–Matiyasevich theorem and universal equations](https://www.cambridge.org/core/journals/journal-of-symbolic-logic/article/abs/universal-diophantine-equation/113EBF3D928DFC6011C52BECAE81A087), using four squares to replace nonnegative variables, one may prescribe any computably enumerable subset of $\mathbb N$ as the solvable parameters $t\in\mathbb N$. In particular one polynomial gives a complete set under computable many-one reductions. Starting instead with an integral bilinear system, take $F$ to be the sum of squares of its scalar equation errors. This uses the same integral test and can be applied directly to the one-parameter systems in [the bilinear extension paper, Theorem 3.14](https://hexagonmath.org/pdf/2612.00484v2).

**Geometry.** Forgetting $A,B$ gives an affine-line bundle over the open set in $(x,y)$ where the three units in (1) exist and $x-c,d$ generate the unit ideal. On the two principal opens solve for one of $A,B$. This open set has dense nonempty fibres over every geometric base point, since the three factors and $x-c$ are nonzero polynomials over every residue field. Thus each $X_t$ is affine, smooth of relative dimension $m+3$ over $\mathbb Z$, with geometrically integral rational fibres. Its total space is integral, regular and normal, by the same bundle description over an open of affine space over $\mathbb Z$.

## 2. The local point functors

**Theorem.** Over $(t,z)$ the point functors of $X$ and $X^\circ$ are naturally isomorphic on each of the following categories.

* Nonzero commutative local rings and local homomorphisms.
* Finite commutative rings and all unital homomorphisms.

Over the base scheme they are also piecewise isomorphic, meaning there are finite partitions into locally closed subschemes with corresponding pieces isomorphic over the base.

**Proof.** For a local ring $R$ first choose $y\in R^\times$. In each case use one free coordinate $h\in R$. The following charts are exhaustive.

| Condition | Choice of $r$ | Coordinates | Last step |
|---|---|---|---|
| $2$ a nonunit | $r$ a unit | $x=r,\ B=h$ | $A=(1-hd)/(x-c)$ |
| $2,d$ units | $r,1-r$ units | $x=-dr,\ A=h$ | $B=(1-h(x-c))/d$ |
| $2$ a unit, $d$ a nonunit | $r,1-r$ units | $x=cr,\ B=h$ | $A=(1-hd)/(x-c)$ |

In the first row $c,d$ belong to the maximal ideal. In the second row $x+d=d(1-r)$. In the third row $c=d-2y$ is a unit, $x+d$ is a unit whenever $x$ is, and (1) forces $x-c$ to be a unit. These observations also prove the inverse formulas by recovering $r$ from $x$ and reading off $h$. For fixed $y$ the allowable pairs $(r,h)$ depend only on whether 2 is a unit. Keeping $(y,r,h)$ gives the isomorphism to the zero model, even when the two models use different rows.

Local homomorphisms preserve the cases and the formulas. On finite rings use the canonical product of local factors. A map to a nonzero local factor of the target factors through a unique local factor of the source by the idempotents. The induced map is local since nonunits in finite local rings are nilpotent. This proves naturality for all finite-ring maps. The zero ring, if included, gives a singleton.

For the scheme statement partition the base enlarged by $y\in\mathbb G_m$ into $V(2)$, $D(2)\cap D(d)$ and $D(2)\cap V(d)$, with $V$ denoting vanishing and $D$ invertibility. On each locally closed part the corresponding row and its inverse are regular. In the vanishing cases the relevant nonunit actually vanishes. Use the same partition on the zero model, testing $d$ from the original base and $y$, and employing the zero model's own chart. This proves the piecewise claim. As usual, a partition refers to underlying points with their indicated locally closed structures. The local-ring formulas above additionally handle nonzero nilpotents.

The naturality restriction matters. A nonunit can become invertible under a nonlocal map such as $\mathbb Z_p\to\mathbb Q_p$. The charts need not agree across that map. Nor can they give an isomorphism of schemes over $\mathbb Z$ whenever integral solubility differs.


## 3. All finite counts and the periodic packets

Put $\epsilon_p=1$ for $p=2$ and $\epsilon_p=2$ for odd $p$. A finite local ring $R$ with residue field of size $q=p^f$ and maximal ideal of size $a$ gives, by the charts,

$$
 |X_t(R)|=a^{m+3}P_p(q),\qquad
 P_p(Q)=Q^{m+1}(Q-1)(Q-\epsilon_p).
$$

Indeed $z,h$ are free, $y$ has $a(q-1)$ choices and $r$ has $a(q-\epsilon_p)$ choices. Multiply over the factors for an arbitrary finite ring. Every count is positive. The same charts give points over every field and every $\mathbb Z_p$.

The natural bijection over finite fields respects Frobenius and all field extensions. In particular the exact number of primitive Frobenius orbits of size $n$ at $p$ is

$$
 b_{p,n}=\frac1n\sum_{e\mid n}\mu(n/e)P_p(p^e).
$$

This follows by Möbius inversion since $P_p(p^e)=\sum_{n\mid e} n b_{p,n}$. Closed points over $p$ of residue degree $n$ correspond to these orbits. By [Deninger, Theorem 4.2](https://arxiv.org/pdf/2301.11643#page=11), with the [original construction](https://arxiv.org/abs/1807.06400), this is the number of compact **packets** of length $n\log p$ in his dynamical system. His hypotheses of normality and finite type hold here. The count treats each packet as one object. It does not count individual flow orbits or assert equivalence of the flows.

For $P_p(Q)=\sum_j c_{p,j}Q^j$ the local factor is

$$
 Z_{p,t}(u)=\prod_{n\ge1}(1-u^n)^{-b_{p,n}}
 =\exp\left(\sum_{e\ge1}P_p(p^e)\frac{u^e}{e}\right)
 =\prod_j(1-p^j u)^{-c_{p,j}} .
$$

All identities hold formally. Substituting $u=p^{-s}$ and multiplying over primes gives

$$
 \zeta_{X_t}(s)=
 \frac{\zeta(s-m-3)\zeta(s-m-1)^2}
      {\zeta(s-m-2)^3}
 \frac{1-2^{m+1-s}}{1-2^{m+2-s}} .
$$

This holds first in $\Re s>m+4$, then by meromorphic continuation. The correction at 2 comes from $P_2(Q)-P_3(Q)=Q^{m+2}-Q^{m+1}$. Consequently the full meromorphic zeta function, including every zero and pole with its order, is constant across the family. No conclusion about the location of Riemann zeros is used.

## 4. A tensor pencil with the same obstruction

This consequence uses the earlier tensor-restriction product theorem. We specify its required input so that the arithmetic result above stands independently. For a finitely presented affine solution scheme $Y$ given by equations, that construction produces lists of matrices $S_i,T_j$ with the witness scheme

$$
 \{(L,R,C)\mid T_j=\sum_i C_{ij} L S_i R^{\mathsf t},\
 C\in\mathrm{GL}_r\}
 \simeq Y\times H,\qquad
 H=\mathbb A^b\times\mathbb G_m^a\times\prod_\nu\mathrm{GL}_{n_\nu}.
$$

Here $L,R$ are arbitrary compatible matrices. We use its uniform assertion that the sizes, the zero-one source and $H$ depend only on the shape of the quadratic presentation, with target entries affine linear in its coefficients. The input appears in the product theorem of GeometricConstraintSolvers/Arithmetic.md, Sections 1–4.

Apply that assertion to (1), adjoining inverse variables and unique circuit values and using a separate equation to set an input variable equal to $t$. Thus one source $S$ and one pencil $T_0+tT_1$ suffice. The extra factor $H$ has a specified integral point obtained by taking zeros in affine coordinates, ones in unit coordinates and identity matrices elsewhere. Hence the integral solvability set is unchanged. The local bijections extend by the identity on $H$. The witness schemes remain smooth and normal, with geometrically integral fibres.

For these schemes substitute $P_p(Q)D(Q)$ for $P_p(Q)$ throughout the orbit and local zeta formulas, where
$$
 D(Q)=Q^b(Q-1)^a\prod_\nu\prod_{i=0}^{n_\nu-1}(Q^{n_\nu}-Q^i)
$$
counts the extra factors by successive basis choices. For finite local rings include the additional factor $|\mathfrak m_R|^{\dim H}D(q)$ in the original point count, by lifting entries from the residue field. Equivalently, writing $D(Q)=\sum_j d_j Q^j$, the global zeta function of the witness scheme is $\prod_j\zeta_{X_t}(s-j)^{d_j}$, by the local exponential identity. Ordinary multiplication of two zeta functions would give the wrong orbit counts.

For the complete choice of $F$, all these data are compatible with both yes and no instances. The undecidable problem concerns integral tensor transformations with the specified shared factors and one invertible mode. It gives no undecidability statement for complex border rank.

## Checks and scope

The accompanying check exhausts small prime-power residue rings for each possible $c$ in the ideal generated by 6 and compares the charts with the equations. It also compares orbit inversion and the two expressions for the local zeta factor to finite order. These are consistency tests. The arguments for all rings and degrees are mathematical. No claim of priority is made.
