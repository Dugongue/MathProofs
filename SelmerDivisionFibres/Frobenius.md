# Frobenius distributions recover the invariant factors of Selmer and Tate–Shafarevich groups

Fix an elliptic curve $E/\mathbb Q$, an odd prime $p$, and $n\ge1$. Put $R=\mathbb Z/p^n$, $V=E[p^n](\overline{\mathbb Q})$, $F=\mathbb Q(V)$ and $G=\operatorname{Gal}(F/\mathbb Q)\subseteq\mathrm{GL}_R(V)$. Assume that $G$ contains a scalar $\lambda I$ with $\lambda-1$ a unit and that its $R$-linear span in $\operatorname{End}_R(V)$ is all of $M_2(R)$. In particular, these hypotheses hold for the full linear group or the normalizer of a split Cartan at odd $p$.

Let $S$ be any finite $R$-submodule of $H^1(\mathbb Q,V)$. Write
$$S\simeq\bigoplus_{i=1}^h R/(p^{a_i}),\qquad 1\le a_i\le n.$$
For each $s\in S$ there is a finite étale $E[p^n]$-torsor $T_s$ representing $s$. These are ordinary division fibres when $s$ comes from a rational point. Let $L$ be the compositum of $F$ and the splitting fields of all these torsors.

## Complete affine Galois group

There is a simultaneous choice of origins of the torsors for which
$$
\operatorname{Gal}(L/\mathbb Q)=
\operatorname{Hom}_R(S,V)\rtimes G.
$$
Here the action of $G$ on the Hom group is by postcomposition, and the action on $T_s(\overline{\mathbb Q})=V$ sends $x$ to $Ax+u(s)$ for $(u,A)$ in this product. In particular $[L:F]=|S|^2$ even when $S$ is nonfree over $R$.

To prove this, choose $\gamma\in G_{\mathbb Q}$ above $\lambda I$. Every class $s$ has a unique cocycle representative $c_s$ vanishing at $\gamma$. Indeed a coboundary changes $c_s(\gamma)$ by $(\lambda-1)v$, with $v\in V$. Uniqueness makes $s\mapsto c_s$ $R$-linear, so the joint cocycle and the torsion representation give a homomorphism into the stated semidirect product.

Inflation–restriction makes restriction to $G_F$ injective on classes. The required $H^1(G,V)=0$ follows directly from the central scalar: a cocycle $c$ satisfies
$$(\lambda-1)c(A)=(A-I)c(\lambda I)$$
by expanding $c(A\lambda I)=c(\lambda I A)$. On $G_F$, restriction is a homomorphism for each class. Let $H$ be the joint image and write $\operatorname{Hom}_R(S,V)=M\oplus M$ with $M=\operatorname{Hom}_R(S,R)$. The subgroup $H$ is an $R$-submodule because its additive group is killed by $p^n$. It is stable under $G$ by conjugation and hence all matrix units act on it. The two coordinate projections and the two off-diagonal units then give $H=U\oplus U$ for some $U\subseteq M$. If $U$ were proper, it would annihilate some nonzero element of $S$. The evaluation pairing $S\times M\to R$ is perfect as an additive duality after composing with the faithful character $x\mapsto\exp(2\pi ix/p^n)$. This nonzero element would restrict to zero, a contradiction. Thus $H$ is all of the Hom group. Since the joint image projects onto $G$, it is the entire semidirect product. Its kernel fixes $F$ and every torsor point by construction.

## An explicit local-solubility law

For $A\in G$, let $b_1,b_2\in[0,n]$ be the exponents of the two Smith factors of $A-I$ over $R$. This means the diagonal entries after invertible row and column operations are $p^{b_1},p^{b_2}$ up to units, with $b_j=n$ denoting zero. Conditional on the prime's Frobenius in $G$ belonging to the conjugacy class of $A$, the density of primes $\ell$ for which **all** $T_s$ have a point over $\mathbb Q_\ell$ is
$$
\delta_S(A)=p^{-\sum_{i=1}^h\sum_{j=1}^2\max(a_i+b_j-n,0)}.
$$
It suffices to ask for points on the torsors of any set of $R$-generators of $S$. Exclude primes where the joint extension ramifies and where the torsors lack finite étale models. For a proof, over each fixed linear part $A$ the translation part is uniform in $\operatorname{Hom}_R(S,V)$ by Chebotarev. A point exists exactly when its affine Frobenius has a fixed point, or $u(s)\in(A-I)V$. This condition is invariant under affine conjugation, so the density is the indicated relative proportion over one linear conjugacy class. In cyclic coordinates of $S$, a uniformly chosen $u$ has independent uniform values in $V[p^{a_i}]$. Modulo $(A-I)V$, the image size of $p^{n-a_i}R$ in $R/(p^{b_j})$ is $p^{\max(a_i+b_j-n,0)}$. Multiplying the reciprocal image sizes proves the formula. Equivalently the entire localized kernel in $S$ has the law of the kernel of the projection of this uniform map to $V/(A-I)V$. This also covers mixed cyclic orders, for which a uniform map to the quotient alone would give the wrong law in general.

If $G$ contains the split diagonal torus, choose $A_t=\operatorname{diag}(1+p^t,2)$ for $1\le t\le n$. Put $e_0=0$ and $e_t=-\log_p\delta_S(A_t)$. Then
$$e_t-e_{t-1}=\#\{i:a_i\ge n-t+1\}.$$
Thus these finitely many conditional densities recover every elementary divisor of $S$. The notation $\ell$ always refers to the primes being counted, while $p$ is the fixed torsion prime. At $A=I$ the formula reduces to the simultaneous splitting density $|S|^{-2}$ relative to primes splitting in $F$.

## Selmer and Tate–Shafarevich comparison

Take $S=\operatorname{Sel}_{p^n}(E/\mathbb Q)$ and let $M_n$ denote the Kummer image of $E(\mathbb Q)/p^nE(\mathbb Q)$. Assuming also the split diagonal torus, the scalar hypothesis excludes rational $p$-torsion, so $M_n\simeq R^r$, where $r$ is the Mordell–Weil rank. There is a noncanonical $R$-module decomposition
$$S\simeq M_n\oplus \Sha(E/\mathbb Q)[p^n].$$
For one proof, any $R$-linear map from a submodule of a finite $R$-module to $R$ extends to the whole module. Compose it with the faithful character to $\mathbb Q/\mathbb Z$, extend there by divisibility, and observe that the extension takes values in the $p^n$-torsion. Applying this to all coordinate maps of the embedded $R^r$ gives a retraction. The quotient is exactly the finite-level Selmer quotient by the Kummer exact sequence. No finiteness of the full $\Sha$ is used.

For every $t$ the ratio $\delta_S(A_t)/\delta_{M_n}(A_t)$ is the conditional density of local witnesses for the full Selmer set **given** that all Mordell–Weil division witnesses in $M_n$ exist locally. If the cyclic exponents of $\Sha[p^n]$ are $a_i$, that ratio is
$$
p^{-\sum_i\max(a_i+t-n,0)}.
$$
In particular at $t=n$ the ratio is exactly $1/|\Sha[p^n]|$. The ratios for all $t$ recover its entire finite-group structure. Independently, $\delta_{M_n}(A_t)=p^{-rt}$ measures the global rank. This separates the Selmer contribution to the local witness distribution from the rational-point contribution. A class in the Selmer group means that its genus-one covering is everywhere locally soluble. Its finite fibre above the origin need not be soluble at every place. The densities concern those finite fibres and precisely measure that distinction.

For completeness, conjugacy in the normalizer of the split torus may exchange the two eigenlines. The formula uses only the Smith factors, so this does not change the result.

## Scope across rational elliptic curves

Every non-CM curve admits all sufficiently large primes as torsion primes with full $p$-adic image by Serre's open-image theorem. For rational CM curves choose sufficiently large good primes split in the CM field. Lozano–Robledo's Theorem 1.2(4) gives the split Cartan normalizer in the good, unramified case with $j\ne0$. For $j=0$, restrict to primes $p\equiv1\bmod9$ where the full split image follows from Theorem 1.4 and its proof, excluding bad primes. These choices give infinitely many torsion primes for every rational elliptic curve. In particular the theorem is all-rank and applies to every curve with a choice of torsion prime. No assertion for every $p$ is required. The linear span of a split Cartan normalizer is all matrices at odd $p$: differences of diagonal unit matrices give the projections, and multiplying the projections by a swapping element gives the off-diagonal units. [Serre](https://wstein.org/sage_summer/bsd_comp/Serre-properties_galoisiennes_des_points_dordre_fini_des_courbes_elliptiques.pdf), [Lozano–Robledo, Theorems 1.2 and 1.4](https://arxiv.org/abs/1809.02584).

## Link to stable maps and the literature

A stable-map realization of the shortest witnesses for finite division torsors turns the formula into a local incidence law. At a good unramified prime the least-degree stable-map evaluation fibre has a rational point exactly when the corresponding torsor has a Frobenius fixed point. The proof then extracts the full structure of the finite Selmer quotient from those tests with specified torsion Frobenius. The class-by-class geometric realization is developed in the companion note. No claim is made that primes themselves provide an effective terminating algorithm to certify infinitude or determine the order of the full Tate–Shafarevich group.

The method uses the classical restriction argument from Kummer and Kolyvagin-system theory. The exact output here is the joint affine image for a finite, possibly nonfree cohomology module and the resulting Smith-factor distribution, including the ratio isolating $\Sha[p^n]$ through shortest division witnesses. Standard auxiliary-prime constructions use related Chebotarev control. Priority for the explicit formula has not been established. The complex analytic rank and its Mellin moments do not enter this formula. [Mazur–Rubin, *Kolyvagin Systems*](https://doi.org/10.1090/memo/0799), [Büyükkoduk, controlling Selmer groups](https://www.numdam.org/articles/10.5802/jtnb.933/), [Corvaja et al., Kummer bounded-index result](https://arxiv.org/abs/2011.12840).

## One Galois extension for the whole primary group

There is an infinite-level form of the result. Choose one of the primes in the preceding section with the stated image at every level. Put $V_\infty=E[p^\infty]$, $S_\infty=\operatorname{Sel}_{p^\infty}(E/\mathbb Q)$ and $F_\infty=\mathbb Q(V_\infty)$. The module $S_\infty$ is discrete. Let $L_{\mathrm{Sel}}$ be the compositum over $F_\infty$ of the splitting fields of the torsors attached to all finite-level Selmer classes. Let $L_{\mathrm{MW}}$ use only Mordell–Weil division torsors. There are natural isomorphisms of compact groups
$$
\begin{aligned}
\operatorname{Gal}(L_{\mathrm{Sel}}/F_\infty)&\simeq \operatorname{Hom}_{\mathbb Z_p}(S_\infty,V_\infty),\\
\operatorname{Gal}(L_{\mathrm{Sel}}/L_{\mathrm{MW}})&\simeq \operatorname{Hom}_{\mathbb Z_p}(\Sha(E/\mathbb Q)[p^\infty],V_\infty).
\end{aligned}
$$
The Hom groups have the topology of pointwise convergence into the discrete torsion module. In particular **the relative extension $L_{\mathrm{Sel}}/L_{\mathrm{MW}}$ is finite exactly when $\Sha(E/\mathbb Q)[p^\infty]$ is finite**, and in that case its degree is the square of the order of that primary group. Already at finite level the relative degree of the joint splitting fields, both containing $F$, is $|\Sha[p^n]|^2$.

Here are the compatibility details. Because $E(\mathbb Q)[p^\infty]=0$, the map $H^1(\mathbb Q,E[p^n])\to H^1(\mathbb Q,V_\infty)$ is an isomorphism onto the $p^n$-torsion. Its Selmer restriction identifies $S_n$ with $S_\infty[p^n]$. Indeed for each place the Kummer condition is exactly that the image in $H^1(\mathbb Q_v,E)$ be zero. Both local Kummer maps to this same group are compatible with inclusion of coefficient modules, so the claim holds even when local $p$-torsion is present.

The central-scalar calculation works for continuous cocycles on the full $p$-adic image with values in $E[p^n]$. Over $G_{F_\infty}$, restriction at level $n$ is therefore still injective, and the same matrix-unit argument gives its full $\operatorname{Hom}(S_n,E[p^n])$ translation image. Restriction to $G_{F_\infty}$ is independent of cocycle representatives, and its maps at different levels agree by the coefficient inclusions. The compact image in the inverse limit is closed and surjects to each finite level, so it is the full inverse limit. This is exactly $\operatorname{Hom}(S_\infty,V_\infty)$, since a homomorphism sends elements killed by $p^n$ into $E[p^n]$. Restriction to the Mordell–Weil Kummer subgroup $E(\mathbb Q)\otimes(\mathbb Q_p/\mathbb Z_p)$ gives the map to the Galois group of its division extension. Its kernel consists of the maps from the Selmer quotient, which is the primary Tate–Shafarevich group by Kummer. The target module $E[p^\infty]$ is isomorphic to two copies of $\mathbb Q_p/\mathbb Z_p$. Pontryagin duality now gives the asserted finiteness equivalence and degree.

In particular the full Selmer corank is one half the $\mathbb Z_p$-rank of the abelian Galois group over $F_\infty$, while the rank of its subextension $L_{\mathrm{MW}}$ is twice the Mordell–Weil rank. In ranges where an independent converse theorem takes Selmer corank zero or one as input, this gives an equivalent geometric condition on the joint division fields. Under the usual good ordinary hypotheses where Kato's divisibility and control give the Selmer-corank bound, it also gives a purely Galois measurement of a lower bound for the **cyclotomic** analytic order. Neither assertion assigns an order to the primitive complex $L$-function in arbitrary rank. [Kato](https://www.numdam.org/item/AST_2004__295__117_0/), [Stein–Wuthrich, Theorems 6.1 and 7.3](https://wstein.org/papers/mcom2649-iwasawa-alg.pdf).

## Sharp number of local tests

There is a finite witness consequence that avoids estimating densities. Let $d(S)=\dim_{\mathbb F_p}S[p]$, the least number of generators of $S$. The minimum number of good unramified primes splitting completely in $F$ whose local tests jointly distinguish **all** elements of $S$ is exactly $\lceil d(S)/2\rceil$. The tests here are the local cohomology classes, or equivalently the kernels of the local maps when one asks about pairwise differences of torsors. At a splitting prime the local unramified target is $V$, with $p$-torsion of dimension two. Thus injection of $S[p]$ requires at least that many primes. Conversely split the cyclic factors into blocks of at most two. For each block choose a homomorphism $S\to V$ that embeds those factors as the subgroups of the two coordinates of the given orders and kills the other factors. The joint affine image contains every one of these homomorphisms with linear part $I$. Chebotarev supplies a distinct prime for each block, avoiding any prescribed finite set. Conjugation at such a prime only postcomposes the map by an invertible linear map, which preserves its kernel. The combined map is injective. In particular no nonzero class of $H^1(\mathbb Q,E[p^n])$ can vanish at all good primes under the stated image hypotheses. This last statement follows by applying the theorem to its cyclic span.

For an arbitrary subgroup $B\subset S$, one can instead require *every* selected prime to make the classes of $B$ locally trivial and arrange that the simultaneous kernel is exactly $B$. Apply the same proof to maps factoring through $S/B$. The minimum number of such primes is $\lceil d(S/B)/2\rceil$. For $B=M_n$ this is a sharp finite separation of the entire level-$p^n$ Tate–Shafarevich quotient by joint local division tests that already vanish on Mordell–Weil. It does not say that the genus-one covering fails a local test: the test is on the finite fibre above the origin.
