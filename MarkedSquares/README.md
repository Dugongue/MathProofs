# Recovering the pointed Albanese from a Hilbert square

**Theorem.** In the complex [monoid ring of maximal rationally connected bases](../MRCOperations/README.md), any input whose highest dimensional part is a nonzero signed sum of bielliptic surfaces freely generates a normalized pre-lambda subring. This passes to lifts through any homomorphism respecting the operations.

The only remaining case of [the canonical character argument](../SignedTorsionOperations/BiellipticSums.md) has canonical order two throughout. We show that the weight-two letters in the reduced forest comparison of [Order two](../SignedTorsionOperations/OrderTwo.md) recover the **entire surface**. This removes the restrictions on the character support in [the marked product test](../SignedTorsionOperations/LastCM.md).

## 1. Translation invariants

Select one occurring type, either one or two, as in [Order two, §2](../SignedTorsionOperations/OrderTwo.md). Use the presentation
$$
 S=(A\times F)/D,\qquad \pi:A\longrightarrow E=A/D
$$
with elliptic curves $A,F$. The subgroup $D\subset A[2]$ acts by translations on $A$ and by $\rho_d$ on $F$. Write $\chi(d)\in\{\pm1\}$ for the linear part of $\rho_d$. In type one $D=\langle a\rangle$ acts on $F$ by inversion. In type two $D=A[2]$ and $\ker\chi=\langle b\rangle$ acts on $F$ by a nontrivial translation. Let $K$ be the zero fibre of the Albanese sum on $\operatorname{Hilb}^2 S$. Put
$$
 \Gamma=\{t\in A:2t\in D\}.
$$

By [Four squares, §1](Fibre.md) and [Type two, §1](Translation.md), matched square letters in birational ordered presentations give a birational identification of their threefolds $K$ intertwining the images of $\Gamma$. These actions are faithful. The action on a pair with general distinct bases forces any element in the kernel to lie in $D$, and its action there on both fibre points forces it to be zero. In particular there is an isomorphism of the finite groups $\Gamma$ in such a comparison. Moreover $D=2\Gamma$ and $\ker\chi$ is precisely the subgroup of $D$ acting trivially on $H^3(K,\mathbb Q)$, by the exceptional curve descriptions in those proofs. In $E[2]$ consider the line
$$
 \mathcal L=\{\pi(t):t\in\Gamma,\ 2t\in\ker\chi\}.
 \tag{1}
$$
It determines the canonical mark $L\in\operatorname{Pic}^0(E)[2]$. In fact the double cover defining this mark is $A/\ker\chi\to E$. For a lift $t$ of a two-torsion point, going twice along the lifted half-period gives the character value $\chi(2t)$. Equivalently, if $E=\mathbb C/\Lambda_E$, the map $\Lambda_E/2\Lambda_E\to E[2]$ sends $\lambda$ to $\lambda/2$. The kernel of the character of $\Lambda_E$ on this quotient corresponds precisely to (1). A nontrivial sign character is determined by its kernel.

We first recover the unmarked $E$ using the integral invariant lattice. Let $Z\subset K\times S$ be the universal family restricted to $K$, regarded as a correspondence from $K$ to $S$. We use the Albanese map $p:S\to E$ to identify
$$
 p_*: H^3(S,\mathbb Z)/\mathrm{tors}\longrightarrow H^1(E,\mathbb Z)
$$
up to the Tate shift. This is an isomorphism by Poincaré duality since $p^*$ is an isomorphism on integral first cohomology. The latter follows also from connected fibres, smoothness and irregularity one. The correspondence gives
$$
 \iota=Z^*(p_*)^{-1}:H^1(E,\mathbb Z)(-1)
             \longrightarrow H^3(K,\mathbb Z)/\mathrm{tors}.
 \tag{2}
$$
We claim that this identifies the source with the full $\Gamma$-invariant lattice, with pairing the negative of the usual cup pairing on the elliptic curve.

For the calculation use the model $T=A\times F\times F$ with the lifted diagonal deck actions and swap
$$
 (x,u,v)\mapsto (x+d,\rho_d u,\rho_d v),\qquad
 (x,u,v)\mapsto(-x,v,u).
$$
Blowing up the fixed curves and dividing gives $K$, as above. On $T$ the translations by $t\in\Gamma$ lift as
$$
 (x,u,v)\mapsto(x+t,u,\rho_{2t}v)
$$
by returning the second base to $-x-t$. The exceptional contributions to $H^3(K,\mathbb Q)$ are negated by any $d\in D$ of negative sign. In the ambient cohomology invariance under the diagonal deck group forces an even number of degree-one fibre factors. A translation with $\chi(2t)=-1$ then eliminates the summand with one degree-one factor on each fibre. The swap negates $H^1(A)$ and exchanges the two degree-two fibre generators $\omega_1,\omega_2$, normalized by integral one on the fibre. The entire invariant space is therefore the two-dimensional space
$$
 H^1(A,\mathbb Q)(\omega_1-\omega_2).
$$

For $\alpha\in H^1(E)$ the class in (2) pulls back to $\pi^*\alpha(\omega_1-\omega_2)$. Indeed on $A\times F$ the pullback of $(p_*)^{-1}\alpha$ is $\pi^*\alpha$ times the fibre generator, by base change and the sign action. On the distinct-points open the universal family sums the two evaluations at base coordinates $x,-x$. This computes the ambient component since removal of the fixed curves from $T$ is injective on third cohomology. The whole class is translation invariant by equivariance of the family and triviality of the connected translation action on the cohomology of $S$, so it has no exceptional component. Integrating the cup product on the blown-up model and dividing by its degree $2|D|$ gives
$$
 \frac{-2}{2|D|}\int_A\pi^*\alpha\smile\pi^*\beta
 =-\int_E\alpha\smile\beta .
$$
This is unimodular, hence there is no proper integral enlargement in the same rational space. This proves the claim.

## 2. Recovering the line of half-periods

Use primes for the second presentation and let $\delta: \Gamma\to\Gamma'$ be the intertwining isomorphism. The graph of the birational comparison $\varphi:K\dashrightarrow K'$ induces an integral Hodge isometry on third cohomology modulo torsion by [Four squares, §2](Fibre.md). In particular
$$
 \iota^{-1}\varphi^*\iota':H^1(E',\mathbb Z)\longrightarrow H^1(E,\mathbb Z)
$$
is induced by an elliptic isomorphism $\lambda:E\to E'$ by the complex lattice description. We need compatibility of this particular isomorphism with (1). We prove it by a family of curves and its incidence divisors.

For $x\in A$ with $\pi(x)\notin E[2]$ and $v\in F$ consider the curve in $K$ given by
$$
 C_{x,v}=\{\{[x,u],[-x,v]\}: u\in F\},
$$
where brackets denote points of $S$. Let $\mathcal C$ be the closure of this family in $(A\times F)\times K$. Translations satisfy
$$
 t C_{x,v}=C_{x+t,\rho_{2t}v}.
 \tag{3}
$$
Compose the family correspondence, the graph of $\varphi$ and the universal family $Z'$ on $K'\times S'$. The result is a divisor class on $(A\times F)\times S'$. We use integral cycle products and proper pushforward on smooth projective varieties, with the usual [composition of correspondences](https://stacks.math.columbia.edu/download/weil.pdf#page=4). Denote its line bundle on $S'$ at $(x,v)$ by $M_{x,v}$. In particular it varies by a morphism into the Picard variety. Equivariance of the three cycles gives, for $t'=\delta(t)$ and translation $T_{t'}$ on $S'$,
$$
 M_{x+t,\rho_{2t}v}=(T_{t'})_*M_{x,v}.
 \tag{4}
$$
This identity holds in the Picard group. It follows directly by acting on the factors of the correspondence product, since (3) preserves the closure and the graph is equivariant. No choice of a proper transform of an individual curve is required.

The variation of this line bundle relative to any base point $(x_0,v_0)$ is
$$
 M_{x,v}M_{x_0,v_0}^{-1}
 = (p')^*\mathcal O_{E'}\big([\lambda\pi(x)]-[\lambda\pi(x_0)]\big).
 \tag{5}
$$
Here brackets inside a divisor denote a point with multiplicity one. We supply details, since the integral normalization is important. In the unprimed family $\mathcal C$ followed by $Z$ the resulting divisor on $S$ at a general parameter is the fibre over $\pi(x)$. Indeed one point runs over that fibre and the other is constant, contributing zero to the pushforward of one-cycles. Thus on cohomology $\mathcal C^*\iota$ is the pullback of first cohomology by the map $(x,v)\mapsto\pi(x)$. One may check this on the open parameter space of distinct bases because first cohomology restricts injectively there. Equivalently the divisor family is pulled back from the diagonal of $E\times E$ on this open.

In the primed composition the induced map from $H^3(S')$ to $H^1(A\times F)$ is
$$
 \mathcal C^*\varphi^*(Z')^*
   =\mathcal C^*\iota\,\lambda^*p'_* .
$$
It is therefore identical to that obtained from the divisor family of fibres over $\lambda\pi(x)$. By Poincaré duality this is equality of the mixed $H^1\otimes H^1$ components of the first Chern classes, with integral coefficients. To see why this suffices, take the quotient line bundle of the two families and divide by pullbacks of its restrictions to a slice of each factor. The pure components now vanish too, so by integral Künneth the bundle has trivial first Chern class. It belongs to the connected Picard group of the product, which is the product of the connected Picard groups of the factors. Its restrictions to the two slices are trivial, so the normalized bundle is trivial. This proves (5).

Identify $E'$ with $\operatorname{Pic}^0(E')$ by $q\mapsto\mathcal O([q]-[0])$. For one fixed $M=M_{x,v}$ consider the homomorphism
$$
 \phi_M:A'\longrightarrow E',\qquad
 (p')^*\phi_M(z)=(T_z)_*M\,M^{-1}.
$$
The ratio is algebraically trivial by connectedness, and translations act trivially on $\operatorname{Pic}^0(S')=(p')^*\operatorname{Pic}^0(E')$, proving additivity. Equations (4) and (5) show
$$
 \lambda\pi(t)=\phi_M(\delta(t))\quad(t\in\Gamma).
 \tag{6}
$$

Pull $M$ back to $A'\times F'$ where here $F'$ denotes the elliptic fibre of the second surface. Let $k$ be its degree on a horizontal slice. Restricting the translation ratio to that slice gives
$$
 \widehat{\pi'}\,\phi_M=[k]_{A'}
$$
by the translation formula for a degree-$k$ divisor on an elliptic curve. In type one choose a fixed point of the inversion on $F'$. The horizontal slice then maps to $S'$ through $\pi'$, so $k$ is even. Since $\widehat{\pi'}\pi'=[2]$, we get $\phi_M=(k/2)\pi'$. The two homomorphisms agree after the dual isogeny and a connected group has no nonconstant map into its finite kernel. By (6) the image on $\Gamma'$ is all of $E'[2]$, so $k/2$ is odd.

In type two identify $E'$ with $A'$ by the unique isomorphism making $\pi'=[2]$. It follows that $2\phi_M=[k]$. Evaluating on $A'[2]$ shows $k$ is even and then $\phi_M=[k/2]$. Now $\Gamma'=A'[4]$ and (6) says its image is all of $E'[2]$. Consequently $k/2$ is two modulo four.

In both cases $\phi_M$ agrees with $\pi'$ on $\Gamma'$. Equation (6) gives
$$
 \lambda\pi(t)=\pi'(\delta(t))\quad(t\in\Gamma).
$$
Since $\delta$ identifies the subgroups $\ker\chi$ and $\ker\chi'$, (1) proves that $\lambda$ carries the marked line to its counterpart. Thus the pointed Albanese dual is recovered. Together with the marked fibre from [Four squares, §3](Fibre.md) or [Type two, §4](Translation.md), this identifies the full surface by [Order two, §1](../SignedTorsionOperations/OrderTwo.md).

## 3. Removing the character restriction

Select a nonempty type and divisor-of-powers list as in [the marked product theorem](../SignedTorsionOperations/LastCM.md) in the remaining complex multiplication case. The case with any non-CM Albanese is already covered by [Order two](../SignedTorsionOperations/OrderTwo.md). Write $y_i$ for the marked fibre, $g_i$ for the pointed class and $c_i$ for the coefficient of each collected surface. Choose a multiplicative character $\theta$ of the group generated by the $g_i$ such that
$$
 A=\sum_i c_i q_i X_{y_i}\ne0,\qquad q_i=\theta(g_i).
$$
This exists since the pairs $(g_i,y_i)$ are distinct, and group characters separate finite sums by interpolation. If $C=\sum_i c_i q_i$ is nonzero, or $D=\sum_i c_i q_i^2X_{y_i}$ is nonzero, the earlier character criterion applies. Assume $C=D=0$.

We now have a separate weight-two variable $Y_i$ for **every individual surface**, while retaining the bare variables $X_y$ and a single variable $Z_j$ for each weight $j\ge3$. As in [Order two, §4](../SignedTorsionOperations/OrderTwo.md) the projected direct symmetric series is
$$
 B(t)=\prod_i\left(1+q_i X_{y_i}t+q_iY_i t^2+
                  q_i\sum_{j\ge3}Z_j t^j\right)^{c_i}.
$$
Its coefficients are algebraically independent if and only if the positive coefficients of its formal logarithm are, by a triangular change. In the first four orders the logarithmic coefficients are
$$
 \begin{aligned}
 & A,\\
 & \sum_i c_iq_iY_i,\\
 &-\sum_i c_i q_i^2 X_{y_i}Y_i+\tfrac13\sum_i c_iq_i^3 X_{y_i}^3,\\
 &-\tfrac12\sum_i c_iq_i^2Y_i^2+\sum_i c_i q_i^3 X_{y_i}^2 Y_i
          -\tfrac14\sum_i c_i q_i^4 X_{y_i}^4 .
 \end{aligned}
$$
At all $X_y=0$ and with just one $Y_i=1$ and the others zero, the first and third differentials are independent in the bare variables. Indeed $A$ has at least two nonzero coefficients since their sum is $C=0$, whereas the third differential is a nonzero multiple of one bare coordinate differential. The second and fourth differentials are independent in the weight-two variables by the same support argument. The Jacobian thus has rank four.

For $n\ge5$, differentiation of $\log B(t)$ in $Z_{n-2}$ kills all coefficients of orders less than $n$ by $C=D=0$, and at order $n$ gives
$$
 -\sum_i c_iq_i^2Y_i+\sum_i c_iq_i^3 X_{y_i}^2\ne0 .
$$
Hence each successive coefficient is transcendental over the field of the earlier ones. No condition on the cubed character remains.

The higher trees now follow by the full row rank induction of [Order two, §4](../SignedTorsionOperations/OrderTwo.md). The reduced forest retains its new colours under the same permutation reconstruction, since the recovery of each surface was intrinsic to its matched weight-two factor. Unsplit higher repetitions retain the coefficient and the character multiplier once, and split terms use smaller tree variables. Thus all forest images are independent. The maximum-weight and dimension selection in that proof gives the assertion for the original input, including lower-dimensional terms. This completes the theorem.
