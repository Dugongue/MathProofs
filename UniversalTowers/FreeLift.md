# Independent congruence choices on a fixed free group

Fix a prime $p$. There is a finitely generated free group $F$, an injective endomorphism $\theta:F\to F$, a single finite matrix $M$ over $\mathbb F_p[F]$ and an infinite compact alphabet $C\subset[0,\infty)$ containing zero and positive values tending to zero, with the following property.

For **every** sequence $(x_k)_{k\ge0}$ in $C$, one residual normal chain $R_j$ in $F$ realizes
$$
\lim_j \nu_{R_j}(\theta^k M)=x_k\qquad(k\ge0).
$$
Here $\nu$ divides nullity on the regular module by the quotient order, the endomorphism acts entrywise, and the indices can be taken to be $p^j$ for all $j\ge0$. Thus the attainable observation sequences contain a full one-sided shift on an infinite alphabet. The matrices are a single endomorphism orbit. This does not give a real interval for one fixed matrix on a free group.

The essential step is to separate all mixed words in a free product while inducing the same prescribed congruence kernel on every pair. Retaining only the projections onto pairs would lose this separation.

## Pair data

Use [Claude, note 195, proof](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000195-lueck-approximation-fails/tex/proof.tex). Write $h=p^3$, $q=h^2$, $U=V=(\mathbb F_q,+)$ as two distinct factors, $L=U*V$, and $H=\ker(L\to U\times V)$. The congruence kernels $N_m$, $m\ge2$, are given by reducing
$$
u(a)\mapsto I+a^h z E_{12},\qquad v(b)\mapsto I+bz E_{21}
$$
modulo $z^m$. Write $K_i$ for the source's trace kernels for $i\ge2$ and set $K_0=L$. These are descending normal subgroups of $p$-power index in $L$. Indeed the trace kernels are inverse images of the corresponding congruence kernels under the endomorphism applying trace to both additive parameters. We use $N_2=H$.

By the cited theorem and its proof, the prime-field matrix $B$ over $H$ obtained by restriction of scalars has limits
$$
a_i=\lim_{m\to\infty}\nu^H_{N_m\cap K_i}(B)>0\qquad (i=0,2,3,\ldots),
\qquad a_i\longrightarrow0\quad(i\to\infty).
$$
Here normalization uses the order of the quotient of $H$. For $i=0$ the limit is at least one. For fixed $i\ge2$ the lower and upper bounds before restriction of scalars are $1/[L:K_i]$ and $q^2/[L:K_i]$, and restriction multiplies both by the extension degree. Along $N_m\cap K_m$ the limit is zero. Set $a_\infty=0$ and $C=\{a_0,a_2,a_3,\ldots,0\}$.

## Simultaneous separation

Let $S$ be any finitely generated residually $p$ group and $D=U*V*S$. For $s\in S$ identify a copy $L_s$ of $L$ via $u\mapsto u$, $v\mapsto svs^{-1}$. Write $H_s,B_s$ for its subgroup and matrix. We claim that for any function
$$
f:S\longrightarrow\{0,2,3,\ldots,\infty\}
$$
whose sets $\{f\ge i\}$ for finite $i\ge2$ are open in the pro-$p$ topology there is a residual normal $p$-chain in $D$ realizing limit $a_{f(s)}$ for every $B_s$.

Take nested finite $p$-quotients $P_j$ of $S$, $j\ge2$, cofinal among such quotients by enumerating their kernels and taking finite intersections. On $P_j$ put
$$
d_j(y)=\max\bigl(\{0\}\cup\{2\le i\le j:f(s)\ge i\text{ for every }s\mapsto y\}\bigr).
$$
At the image of each fixed $s$ these depths increase to $f(s)$ by openness and cofinality.

At stage $j$ map $D$ onto
$$
W_j=\Bigl(*_{x\in P_j}(U_x*V_x)\Bigr)\rtimes P_j,
$$
where $P_j$ acts by left translation and the original factors are placed at the identity. Denote the free product in parentheses by $A_j$. There is a restriction to each pair $U_x*V_y$ of the following finite $p$-quotient of $A_j$.

Choose a finite field extension of $\mathbb F_q$ with at least $2|P_j|$ projective lines in dimension two. Assign distinct lines to the factors. For each line take a rank-one matrix with image and kernel equal to that line. Use the displayed congruence formula with $E_{12},E_{21}$ replaced by the assigned matrices, keeping the exponent $h$ precisely on the $U$ factors. These are homomorphisms since the matrices square to zero. Modulo $z^j$ the image lies in the principal congruence group, a finite $p$-group by the filtration by powers of $z$.

On **every** pair $U_x*V_y$ the kernel is exactly $N_j$. Indeed in a basis of the two lines the matrices are $cE_{12},dE_{21}$ with both coefficients nonzero. Over a further extension choose $\lambda^2=cd$. By diagonal conjugation the two coefficients become $\lambda,\lambda$. The substitution $z\mapsto\lambda z$ preserves the congruence kernel, as does field extension. In addition, any reduced nonempty word in the full free product of length less than $j$ survives. Its highest degree coefficient is a nonzero scalar times the product of the rank-one matrices in order. Consecutive lines are distinct, so each factor is nonzero on the preceding image when acting from right to left.

Intersect this kernel with all its translates under $P_j$. The restriction to every cross pair is still $N_j$. Now for each ordered pair $x,y$ intersect also with the kernel of the homomorphism killing all other factors and mapping $U_x*V_y$ to $L/K_{d_j(x^{-1}y)}$. Their intersection is invariant under translation. On any given pair, all extra maps apart from its own either kill both factors or keep only one. These latter maps kill $H$, hence kill $N_j$. The resulting invariant subgroup $J_j$ therefore cuts out on that pair exactly
$$
N_j\cap K_{d_j(x^{-1}y)}.
$$
The quotient $(A_j/J_j)\rtimes P_j$ is a finite $p$-group.

Let $R_j$ be the intersection of the kernels on $D$ through stage $j$. On $L_s$ the displayed restriction persists with $x=1$ and $y$ the image of $s$, by nestedness of both kernel families and monotonicity of depths. The chain is residual. A nonzero shift survives eventually. The kernel of $D\to S$ is the free product of the translated factors indexed by $S$, as follows by writing the mutually inverse maps to and from the corresponding semidirect product. A fixed nontrivial reduced word there still has distinct adjacent factor labels in all sufficiently fine quotients and is detected by the highest degree argument.

Restriction of the regular module to the image of $H_s$ gives a direct sum of regular copies, so normalized nullity is exactly the normalized nullity there. For finite $f(s)$ the depth stabilizes. At infinite depth, for every fixed $i$ the eventual normalized nullity is at most that on $N_j\cap K_i$ by monotonicity under $p$-group covers, hence has limsup at most $a_i$. This proves the claim.

## Free group and endomorphism orbit

Suppose $S$ is free of positive finite rank. Intersect the chain also with
$$
F=\ker(D\to U\times V),
$$
where $S$ maps trivially. This leaves every cross-pair restriction unchanged since $N_j\le H$. The subgroup $F$ is finitely generated by finite index and free by the Kurosh subgroup theorem. It meets every conjugate of either finite factor trivially and the remaining factors in its Kurosh decomposition are free. Each $B_s$ already has coefficients in $F$, so restriction from $D$ to $F$ preserves its normalized nullity.

For the opening theorem take $S=\langle t\rangle$ infinite cyclic. The embedding of $D$ fixing $U,V$ and sending $t$ to $t^p$ is injective by free product normal forms and preserves $F$. Its restriction is $\theta$. Use $M=B_t$. For each $x_k$ choose depth $i_k$ with $a_{i_k}=x_k$. Set $f(t^n)=i_k$ on the clopen shell $v_p(n)=k$ for $n\ne0$ and set $f(1)=0$. All required superlevel sets are unions of shells, and $\theta^k M=B_{t^{p^k}}$. This gives the desired limits. To interpolate all indices, insert normal steps of index $p$ in each finite quotient using central order-$p$ subgroups inside nontrivial normal subgroups. Every normalized nullity is nonincreasing by the fixed-space argument in [the index refinement lemma](../ResidualSpectra/Scalar.md), so all limits persist.

There is a dynamical formulation. On normalized nullity profiles of all finite matrices over $F$ arising from residual normal $p$-chains, precomposition by $\theta$ is a continuous self-map in the product topology. Indeed inverse images give another such chain by injectivity, and regular restriction gives the precomposed profile. All coordinates converge by monotonicity. The invariant subset on which all orbit coordinates lie in $C$ maps continuously onto $C^{\mathbb N_0}$ by reading those coordinates, intertwining the two maps. This uses only a forward invariant domain and makes no assertion of compactness of the profile space.

## Use in the interval constructions

In [the pure tower proof](../ResidualSpectra/Pure.md) take $S$ free on $t_1,t_2$. A signed pair $(a,b)$ is represented by $s=t_1^at_2^b$. For a prescribed assignment of bits on the congruence classes there, give depth $\infty$ to preimages under abelianization of the union of all zero-bit classes and zero elsewhere. These preimages are pro-$p$ open. The resulting matrix on the commutators of $U$ with $sVs^{-1}$ has normalized limit $a_0$ times the prescribed bit.

All other uses of the old group in that proof are valid with $D$ here. The factor $U$ embeds already under the extra quotient to $U\times V$. The two transports in order give $t_2^{-b}t_1^{-a}=s^{-1}$. For repeated marks of type II at distance $d\ne0$, comparing transports now gives invariance under $t_2^d t_1^{-d}$ or its inverse instead of a power of the ratio. This element and the nonzero powers of each shift have infinite order by abelianization, so their orders on the residual finite quotients tend to infinity. The same negligible fixed-space estimate applies. Thus $D$ can be taken finitely presented. To use $F$ itself after the gated equations are assembled over the product of $D$ and the lamp group, replace the matrix by its finite-index restriction to $F$ times the lamp group. Choosing coset representatives gives a fixed block matrix over the subgroup ring by expansion of the regular module into cosets. It acts on the very same finite vector spaces for kernels contained in the subgroup. Normalization then multiplies the limit by $[D:F]$, which should be included when choosing the interval parameters.

For synchronized intersections one may bypass the depth approximation. At stage $j$ test just the first $j$ classes, choosing $P_j$ also to refine their abelianization moduli. In the pair projections above use $K_j$ on tested zero-bit classes and the trivial quotient everywhere else. The slope maps, translation quotients and optional quotient to $U\times V$ are fixed independently of the bits. Intersecting any family of the resulting stage kernels therefore tests the union of the corresponding zero-bit classes, exactly the coordinatewise minimum of bits. The same identity survives intersecting over earlier stages.

For the positive-gap construction of [the original interval theorem](../LimitIntervals/Towers.md) the declared congruence classes need cover only positive pairs. Again take the union of zero-bit classes extended to all integer pairs by their congruences. Distinct such classes remain disjoint since any simultaneous solution can be translated to a positive one by common periods. The identical argument works in any fixed number of gap coordinates by using a free shift group of that rank. None of these last applications removes the separate lamp factor used for selecting gaps.
