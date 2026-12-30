# A genus-independent bound for cubic parametrizations on arbitrary smooth curves

Let $C$ be any smooth projective connected curve over an algebraically closed field $k$ of characteristic zero, of genus $g\ge1$. Let $L$ be any line bundle of degree $e\ge3g$ and $Y=V(f)\subset\mathbb P^{n-1}$ any smooth cubic hypersurface. We study
$$
 Z(C,L)=\{x\in H^0(C,L)^n\mid f(x)=0\text{ in }H^0(C,L^3)\}.
$$

**Theorem.** For $n\ge5256$ this full coefficient scheme is an integral complete intersection with rational singularities of dimension
$$
 D=n(e+1-g)-(3e+1-g).
$$
All its ordinary jet schemes are integral of the expected dimensions. Its singularities are terminal and all its ordinary jet schemes are normal.

The relative consequences of [Arbitrary domains, §6](../HigherGenusMaps/ArbitraryDomain.md) hold in these same ranges. In particular this gives the corresponding singularity assertions for the projective coefficient scheme, the morphism scheme with fixed pullback bundle, $\operatorname{Hom}_e(C,Y)$, and the stack of maps with smooth variable domain in smooth charts. The bounds are sufficient and independent of $g$ and $e$. The cited result gives smaller bounds in small genus and allows $e\ge2g+1$.

The main step controls the dimensions of the rank strata of a multiplication pairing and the critical loci of scalar cubics obtained from the same functional. All vector-space dimensions and ranks below are over $k$ unless otherwise specified.

## 1. Products of subspaces on the curve

Put $V=H^0(L)$, $W=H^0(L^2)$ and $U=H^0(L^3)$. Write products of subspaces for the spans of their products of sections. Their ambient dimensions are
$$
 v=e+1-g,\qquad w=2e+1-g,\qquad u=3e+1-g.
$$

**First estimate.** For nonzero $P,Q\subseteq V$ of codimensions $a,b$,
$$
 \operatorname{codim}_W(PQ)\le2(a+b).
 \tag{1}
$$
If $a+b\ge g$, products span at least $\dim P+\dim Q-1$ dimensions. Indeed at a smooth point take bases with distinct orders of vanishing. The sumset of the two lists of orders has size at least the sum of their sizes minus one. Thus the loss is at most $g+a+b$, sufficient here.

Suppose $a+b<g$. Choose $g$ general distinct points with sum $D_0$. They impose independent conditions on each of $P,Q$, since the successive nonzero systems have only finitely many common zeros on the curve. Also $H^1(\mathcal O_C(D_0))=0$, by the same argument applied to the canonical series. The bundle $B=L(-D_0)$ has degree $e-g\ge2g$. The subspace $P'$ of sections of $P$ vanishing on $D_0$, viewed inside $H^0(B)$, has codimension $a$ and dimension at least two.

Its base divisor $E$ has degree at most $2a$. Indeed $h^0(B(-E))\ge h^0(B)-a$. If $B(-E)$ is nonspecial this gives $\deg E\le a$. Otherwise Clifford's inequality gives
$$
 \deg B+1-g-a\le(\deg B-\deg E)/2+1 ,
$$
and $\deg B\ge2g$ gives the claimed bound. Removing $E$, take a basepoint-free pencil in $P'$. Its products with $V$ span $H^0(L^2(-D_0-E))$ by the pencil trick, since $H^1(\mathcal O_C(D_0+E))=0$. Using $Q$ instead loses at most $2b$ dimensions. Meanwhile $PQ$ surjects onto the values on $D_0$, since both systems evaluate onto all $g$ coordinates. Accounting for $E$ gives loss at most $\deg E+2b$ and proves (1).

**Second estimate.** For $0\ne P\subseteq V$ and $Q\subseteq W$ of codimensions $a,b$,
$$
 \operatorname{codim}_U(PQ)\le2(a+b).
 \tag{2}
$$
If $\dim P\ge2$, its base divisor has degree at most $2a$ by the same Clifford argument for $L$. The pencil trick after removing this divisor gives the estimate as before, this time using $H^1(L(E))=0$. If $\dim P=1$ the loss is $e+b\le2a+b$ since $a=e-g$. The exception $P=0$ will be handled explicitly below.

## 2. Products on truncated series

Fix $N\ge1$ and put $R_N=k[t]/(t^N)$. Subscripts $N$ on vector spaces mean tensoring with $R_N$. For any $k$-linear subspace $P\subseteq V_N$, let $P_i\subseteq V$ be the possible coefficients at $t^i$ of vectors of $P$ vanishing modulo $t^i$, for $0\le i<N$. If $a_i$ is its codimension in $V$, then $\sum_i a_i=\operatorname{codim}_{V_N}P$. This works without closure under multiplication by $t$.

We have
$$
 \operatorname{codim}_{W_N}(P^2)\le8\operatorname{codim}_{V_N}P .
 \tag{3}
$$
The layer of $P^2$ at $2i<N$ contains $P_i^2$ and at $2i+1<N$ contains $P_iP_{i+1}$. For nonzero factors (1) bounds the respective losses by $4a_i$ and $2(a_i+a_{i+1})$. Summing these budgets costs at most $8\sum a_i$.

If $P_i=0$, the loss at the even layer is $w$ at most, leaving slack
$$
 4v-w=2e+3-3g\ge2(g-1).
$$
An odd layer involving this zero factor exceeds its indicated budget by at most $w-2v=g-1$. Assign such an odd layer to either incident zero factor. Its even layer always exists for the lower index. For an upper index $i$ with $2i=N$ the corresponding even layer is absent, and the unused budget $4a_i$ in the overall sum suffices instead. At most two odd layers are assigned to any one index. This proves (3) also in the zero cases.

For $\lambda\in U_N^*$ define
$$
 M_\lambda: V_N\longrightarrow W_N^*,\qquad
 M_\lambda(x)(z)=\lambda(xz).
$$
Let $P\subset V_N$ and $Q\subset W_N$ be its left and right kernels, and let $r$ be its rank. Both kernels have codimension $r$. Their layer codimensions agree **at every index**. Indeed the perfect pairing on $R_N$ taking the coefficient of $t^{N-1}$ in a product identifies the displayed pairing with an $R_N$-valued matrix followed by this coefficient functional. The $k$-kernels are exactly the corresponding module kernels, since all multiples by powers of $t$ are available in the opposite argument. In Smith form each nonzero diagonal entry $t^h$ contributes the same condition of divisibility by $t^{N-h}$ to both kernels, and unused coordinates contribute nothing. Invertible module changes preserve the layer dimensions. Write $a_i$ for the common layer codimensions. They are nonincreasing since these are submodules.

It follows that
$$
 \operatorname{codim}_{U_N}(PQ)\le8r-2a_0 .
 \tag{4}
$$
Use $P_iQ_i$ at even layers and $P_{i+1}Q_i$ at odd layers. Estimate (2) again gives budgets $4a_i$ and $2(a_i+a_{i+1})$. If the left space is zero, at an even layer $a_i=v$, and at an odd layer both codimensions equal $v$ by monotonicity. Then $u\le4v$ by $e\ge3g$, so both budgets still suffice. The index zero occurs in just one even budget and at most one odd budget, with total coefficient at most six. Every other index has coefficient at most eight. This saves $2a_0$ in the sum.

## 3. A rank stratum and a scalar critical locus

Let $\Lambda_r\subset U_N^*$ consist of the functionals of rank $r$. We claim
$$
 \dim\Lambda_r\le8r-2\qquad(r>0).
 \tag{5}
$$
The derivative of a matrix varying in a constant-rank stratum vanishes on pairs from the left and right kernels, as follows in bases adapted to an invertible rank-$r$ minor. Since the matrix depends linearly on $\lambda$, every tangent variation of $\lambda$ annihilates $PQ$. Now use (4) on the tangent space. For positive rank, $a_0\ge1$ since the nonincreasing layer codimensions sum to $r$. In particular rank zero forces $\lambda=0$, also clear from (4) with the full spaces.

For a fixed $\lambda\in\Lambda_r$ define
$$
 S_\lambda=\{x\in V_N\mid\lambda(x^2 z)=0\ \text{for all }z\in V_N\}.
$$
We claim
$$
 \operatorname{codim}_{V_N} S_\lambda\ge r/9 .
 \tag{6}
$$
Take a smooth point $x$ of the reduction of a maximal-dimensional component away from the others. Let $H$ be its tangent space in $V_N$, of codimension $a$. Differentiation gives $\lambda(xhz)=0$ for all $h\in H,z\in V_N$. In fact $\lambda(H^3)=0$. For each $h\in H$ take a formal arc $x+\tau h+\tau^2 y+\cdots$ on the smooth component. Its quadratic term gives
$$
 \lambda(h^2 z)+2\lambda(xyz)=0 .
$$
For $z\in H$ the second term vanishes by the first derivative condition. Polarizing in $h$ proves the assertion. The arc parameter $\tau$ is independent of the truncated coefficient variable $t$.

Thus $M_\lambda(H)$ annihilates $H^2$, so its dimension is at most $8a$ by (3). The quotient by $H$ adds at most $a$ to the rank. This proves $r\le9a$.

## 4. A cubic linear in half its variables

Consider the coefficient equations for the cubic
$$
 f_0=\sum_{i=1}^m y_i x_i^2 .
$$
At length $N$ the vectors $x_i,y_i$ are sections in $V_N$. For fixed $x=(x_i)$ the equations on $y$ are the kernel condition for the linear map
$$
 A_x: V_N^m\to U_N,\qquad y\longmapsto\sum_i y_i x_i^2 .
$$
Consider pairs $(x,\lambda)$ with $0\ne\lambda\in U_N^*$ annihilating its image. For any fixed rank $r\ge1$ of $M_\lambda$, the dimension of these pairs is at most
$$
 mvN+8r-2-m\lceil r/9\rceil
$$
by (5) and (6). Take $m=72$. Since $r\le9\lceil r/9\rceil$, this upper bound is at most $mvN-2$.

On the stratum where $A_x$ has cokernel dimension $h>0$, the nonzero annihilators have dimension $h$, and the solution space of $y$ has dimension $mvN-uN+h$. Therefore the jets with $h>0$ have dimension at most
$$
 (2mv-u)N-2 .
$$
On the surjective stratum the dimension is at most $(2mv-u)N$ by the same linear count. A centre with deficient full Jacobian necessarily has $h>0$, since surjectivity of $A_x$ implies surjectivity of the derivative in the $y$ variables alone modulo $t$. This proves both the full and the singular-centre bounds. The dimension of the annihilator compensates exactly for the excess in the kernel dimension.

## 5. Restriction of an arbitrary smooth cubic

Let $T$ be the symmetric trilinear form defining $f$ on $k^n$. We show that if
$$
 n\ge m^2+m
 \tag{7}
$$
one can restrict $f$ to a $2m$-dimensional subspace and take a weighted initial form equal to $f_0$ after rescaling. Its gradient map $z\mapsto T(z,z,-)$ is finite, since the projective gradient is basepoint-free by smoothness and pulls back the hyperplane bundle to an ample bundle. Equivalently the homogeneous affine coordinate quadrics have only the origin as their common zero and form a homogeneous system of parameters.

Inductively choose independent $v_1,\ldots,v_m$ on whose span $f$ vanishes identically. In addition require
$$
 T(v_i,v_i,-)\notin
 \left\langle T(v_j,v_l,-)\mid j,l\le i,\ (j,l)\ne(i,i)\right\rangle .
 \tag{8}
$$
The condition at index $i$ concerns only the vectors up through $i$. Suppose $k_0$ vectors have been chosen, spanning $P$. Put
$$
 D_0=\left\langle T(v_j,v_l,-)\mid j,l\le k_0\right\rangle,
 \qquad h_0=k_0(k_0+1)/2 .
$$
The next vector $z$ must satisfy $T(P,P,z)=0$, $T(P,z,z)=0$ and $f(z)=0$. These are at most $h_0+k_0+1$ equations, leaving dimension at least $n-h_0-k_0-1$. If (8) fails then $T(z,z,-)\in D_0+T(P,z,-)$. Completing the square shows $T(z+w,z+w,-)\in D_0$ for some $w\in P$. The union of such vectors has dimension at most $h_0+k_0$ by finiteness of the gradient and translation by $P$. It includes $P$ itself.

For the required strict comparison we need $n>2h_0+2k_0+1$. At $k_0=m-1$ the right side is $m^2+m-1$. Thus (7) gives the strict comparison at every step, proving (8).

By (8) choose $w_i\in k^n$ annihilated by all the functionals in the span on the right of (8), with $T(v_i,v_i,w_i)=1$. These vectors are independent modulo the span of the $v_i$. Indeed the matrix of the functionals $T(v_j,v_j,-)$ on them is triangular with diagonal entries one, and these functionals vanish on every $v_l$. Restrict the cubic to
$$
 \sum_i(x_i v_i+y_i w_i).
$$
Give $x_i$ weight $\alpha_i=3^i$ and $y_i$ weight $A-2\alpha_i$ for an integer $A>4\alpha_m$. There are no pure $x$ terms. For a term $y_i x_jx_l$ with $j,l\le i$, (8) and the choice of $w_i$ leave only $j=l=i$. A term with either index larger than $i$ has weight strictly greater than $A$ since $\alpha_{i+1}>2\alpha_i$. Terms with at least two $y$ factors also have weight greater than $A$. The part of weight $A$ is therefore $3\sum_i y_i x_i^2$. This proves the restriction and degeneration assertion.

## 6. Transferring the estimates

For each jet length consider both the equations for $Z(C,L)$ and the same equations with the maximal minors of the centre Jacobian adjoined. Both are homogeneous in the scalar tuple coefficients. Restriction of the vectors to a linear subspace can only decrease cost. In the second system deficiency of the original Jacobian rank implies deficiency on the restricted inputs, so using the restricted Jacobian gives a valid lower bound too.

In the restricted equations scale the variables by powers of a parameter according to §5 and divide the cubic rows by its $A$-th power. The nonzero fibres are isomorphic by coordinate scaling. Take the minors of the resulting family of Jacobians, so that the centre rank condition specializes to that of the limiting cubic. Homogeneous projectivization and upper semicontinuity transfer the lower bounds on cost from the special fibre. Thus by §4 the full jet cost is at least $uN$ and the cost over deficient centres is at least $uN+2$. The integer bound in (7) is $72^2+72=5256$.

The standard conclusion from these two bounds is recalled in [Arbitrary domains, §6](../HigherGenusMaps/ArbitraryDomain.md). At length one the row count gives a complete intersection. At length two a singular centre has tangent fibre dimension at least $D+1$, forcing singular codimension at least two. Hence the cone is normal and connected, so integral. At every length the strict gain excludes any component outside the closure of the smooth-centre locus, and the generically smooth complete intersection is reduced. With gain two the jets themselves are normal by Serre's criterion. The [rational singularity criterion](https://arxiv.org/abs/math/0008002) and the [terminal criterion, Theorem 1.3](https://arxiv.org/pdf/math/0301164#page=2) give the assertions.

For moving pairs, trivialize the bundles of sections along a fixed base jet. Replacing $t$ by $\lambda t$ in the coefficients of the equations gives for $\lambda\ne0$ isomorphic jet conditions by the corresponding reparametrization, and at zero gives the jet conditions on the constant fibre. The vertical Jacobian at the centre is unchanged. The same homogeneous comparison applies. A singular centre of the total scheme has deficient vertical rank, so the entire gain persists after allowing the base jet to vary over a smooth chart. The projective, morphism and stack conclusions now follow exactly as in the cited relative argument.
