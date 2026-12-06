# Complex $L$-functions of punctured Selmer covers

For every elliptic curve over $\mathbb Q$, Mordell–Weil rank is recoverable from the orders at $1$ of three or four complex $L$-functions of finite disjoint unions of punctured genus-one covers. Neither the primitive analytic rank nor a finiteness assumption on the Tate–Shafarevich group is needed for that recovery. A parallel formula recovers the full $p^\infty$-Selmer corank from a stabilized ratio. The individual covers also give exact complex $L$-function comparisons along higher Selmer lifts.

## Setup and rank formula

Fix $E/\mathbb Q$. Choose an odd good prime $p$ such that the image on $T_pE$ is either $\mathrm{GL}_2(\mathbb Z_p)$ or the full normalizer of a split Cartan, up to change of basis. Put $e=1$ in the first case and $e=2$ in the second. Every rational elliptic curve has infinitely many admissible primes. For non-CM curves use Serre's open-image theorem. For CM curves choose good split primes outside the conductor and discriminant of the CM order, using Lozano–Robledo's Theorem 1.2(4). When $j(E)=0$, take $p\equiv1\pmod9$ and apply Theorem 1.4 and its proof. [Serre](https://wstein.org/sage_summer/bsd_comp/Serre-properties_galoisiennes_des_points_dordre_fini_des_courbes_elliptiques.pdf), [Lozano–Robledo](https://arxiv.org/abs/1809.02584).

Let $S_n=\operatorname{Sel}_{p^n}(E/\mathbb Q)$ and $M_n\subset S_n$ the Mordell–Weil Kummer image. For $s\in S_n$, use the $E[p^n]$-torsor $T_s$ of the class, its corresponding genus-one cover $\pi_s:C_s\to E$, and the punctured curve $U_s=C_s\setminus T_s$. Here $T_s=\pi_s^{-1}(0)$. Use a labelled disjoint union, so distinct cohomology classes contribute separately even if their underlying curves are isomorphic. For $X_n=M_n$ or $S_n$, put
$$
U(X_n)=\coprod_{s\in X_n}U_s,\qquad
D_n(X)=\operatorname{ord}_{w=1}L\bigl(H_c^1(U(X_n)),w\bigr).
$$
Orders at poles are negative. The $L$-function is the finite cohomological $L$-function for $H_c^1$, with all finite Euler factors. Its continuation near $1$ follows from the factorization below. Write $\nabla D_n=D_n-D_{n-1}$.

**Mordell–Weil rank theorem.** For every $n\ge e+1$, the denominator below is nonzero and
$$
p^{\operatorname{rank}E(\mathbb Q)}
=\frac{\nabla^e D_{n+1}(M)}{\nabla^e D_n(M)} .
\tag{1}
$$
Thus levels $1,2,3$ in the full linear case or $1,2,3,4$ in the split normalizer case suffice. The same formula with $S$ in place of $M$ gives $p^{\operatorname{corank}_{\mathbb Z_p}\operatorname{Sel}_{p^\infty}(E/\mathbb Q)}$ for every sufficiently large $n$. The proof gives the exact threshold for stabilization in terms of the exponent of the finite reduced Selmer group.

One explicit model for the cover is $C_s=T_s\times^{E[p^n]}E$. Take the diagonal action $(t,z)\mapsto(t+v,z-v)$ for $v\in E[p^n]$. Then $[(t,z)]\mapsto[p^n]z$ defines $\pi_s$, and $t\mapsto[(t,0)]$ identifies the marked finite fibre with $T_s$. Over $\overline{\mathbb Q}$ the cover is $[p^n]:E\to E$. These are exactly the covers and finite fibres used in the stable-map realization. [Geometry.md](../SelmerDivisionFibres/Geometry.md), [Frobenius.md](../SelmerDivisionFibres/Frobenius.md).


## The complex $L$-function and its Euler factors

Write $\zeta_{T_s}(w)=\prod_i\zeta_{K_i}(w)$ when $T_s=\coprod_i\operatorname{Spec}K_i$. For a coefficient prime $\lambda$, the localization sequence of the open curve gives a short exact sequence of $\mathbb Q_\lambda$-representations
$$
0\longrightarrow W_s\longrightarrow H_c^1(U_{s,\overline{\mathbb Q}},\mathbb Q_\lambda)
 \longrightarrow H^1(E_{\overline{\mathbb Q}},\mathbb Q_\lambda)\longrightarrow0,
\qquad W_s=H^0(T_{s,\overline{\mathbb Q}},\mathbb Q_\lambda)/\mathbb Q_\lambda .
\tag{2}
$$
Indeed $C_s$ is geometrically connected, $T_s$ is nonempty and finite étale, and $\pi_s^*:H^1(E)\to H^1(C_s)$ is an isomorphism. Over an algebraic closure the last map is pullback by multiplication by $p^n$, with translations acting trivially. The quotient $W_s$ is a finite-image Artin representation. Equation (2) at unramified primes immediately gives the imprimitive Euler-product factorization. [Deligne, compact support on curves](https://www.jmilne.org/math/Documents/DeligneArcata.pdf).

The factorization holds at bad primes as well. At a prime $\ell$, choose $\lambda\ne\ell$, let $I_\ell$ be inertia, and use geometric Frobenius for the determinant defining the local factor. For any finite-image $\mathbb Q_\lambda$-representation $W$ of the decomposition group,
$$
H^1(I_\ell,W)\simeq W^{I_\ell}\otimes\mathbb Q_\lambda(-1)
$$
as Frobenius modules. To see this, first restrict to the finite-index normal subgroup $I_0$ acting trivially on $W$. Inflation–restriction identifies $H^1(I_\ell,W)$ with $H^1(I_0,W)^{I_\ell/I_0}$, because finite-group cohomology in positive degree vanishes over $\mathbb Q_\lambda$. Continuous homomorphisms $I_0\to W$ vanish on wild inertia and factor through the pro-$\lambda$ tame quotient, a finite-index subgroup of $\mathbb Z_\lambda(1)$. Dualizing over $\mathbb Q_\lambda$ gives the indicated twist. Geometric Frobenius therefore has eigenvalues on $H^1(I_\ell,W_s)$ of complex absolute value $\ell$. The Frobenius eigenvalues of $H^1(E)^{I_\ell}$ have absolute values $\sqrt\ell$ at good reduction or $1$ at multiplicative reduction, and there are no invariants at additive reduction. The connecting map from $H^1(E)^{I_\ell}$ to $H^1(I_\ell,W_s)$ in (2) is Frobenius-equivariant and must be zero by the disjoint eigenvalue sets. Inertia invariants are thus exact for this sequence even when its middle representation has infinite inertia. [Tame inertia and Frobenius](https://pure.mpg.de/rest/items/item_3507248_4/component/file_3507266/content#page=20), [standard elliptic local factors](https://www.jmilne.org/math/Books/ectext6.pdf).

Taking local determinants in (2) now gives, with all finite factors,
$$
L\bigl(H_c^1(U_s),w\bigr)=L(E,w)\frac{\zeta_{T_s}(w)}{\zeta_{\mathbb Q}(w)}.
\tag{3}
$$
For the Artin part the local permutation determinant of $H^0(T_s)$ is precisely the local Dedekind factor. Quotienting by the constant representation divides it by the factor of $\zeta_{\mathbb Q}$. This needs no analytic continuation conjecture for general Artin representations. All factors on the right have the required continuation by modularity and the Dedekind zeta theorem.

## Connected components and the exact order of one cover

Take $R=\mathbb Z/p^n$, $V=E[p^n](\overline{\mathbb Q})\simeq R^2$, and $G$ the image on $V$. Write $p^a$ for the order of $s$ in $H^1(\mathbb Q,E[p^n])$, with $a=0$ for the zero class, and put $d=n-a$. The affine Galois action on $T_s$ has translation group $p^dV$. On the quotient by this translation group the action is the ordinary action of $G$ on $(\mathbb Z/p^d)^2$.

Here is a direct proof. Choose a lift of $-I$ in the absolute Galois group and move the origin of $T_s$ to its unique fixed point, using that $2$ is invertible in $R$. The cocycle $c_s$ is now zero on that lift. The class $p^a s$ vanishes, so $p^ac_s$ is a coboundary. Its value at the chosen lift is zero, which forces its coboundary vector to vanish. Thus all translations of $c_s$ belong to $V[p^a]=p^dV$.

Restriction of $s$ to the division field $\mathbb Q(V)$ retains order $p^a$ by inflation–restriction. Indeed $H^1(G,V)=0$, since the central scalar $-I$ has $-I-I$ invertible and comparison of cocycle values at $A(-I)=(-I)A$ makes every cocycle a coboundary. The restricted cocycle is a homomorphism with image an $R$-submodule invariant under $G$. In both allowed groups, the $R$-span of $G$ contains all matrix units. For the split normalizer, differences of diagonal unit matrices give the diagonal projections and multiplication by the swap gives both off-diagonal units. Hence the image is $J\oplus J$ in a chosen basis for some ideal $J\subset R$. Its exponent is $p^a$, so $J=p^dR$. The full affine image therefore has all translations in $p^dV$ and projects onto $G$. All its quotient actions are linear. [Joint affine image in Frobenius.md](../SelmerDivisionFibres/Frobenius.md).

The linear orbits for $\mathrm{GL}_2(\mathbb Z/p^d)$ are the possible common valuations of a vector, from $0$ to $d$, with $d$ indicating zero. The group is transitive on primitive vectors by completion of a unimodular vector to a basis. The split normalizer instead distinguishes exactly the unordered pair of its two coordinate valuations in $\{0,\ldots,d\}$. Independent diagonal units give transitivity at fixed ordered valuations, and the swap exchanges them. Thus in both cases
$$
c_e(d):=\#\pi_0(T_s)=\binom{d+e}{e}.
\tag{4}
$$
The components are over $\mathbb Q$. Each number field contributes a simple pole of positive residue at $1$. Consequently, with $m=\operatorname{ord}_{w=1}L(E,w)$, equation (3) gives
$$
\operatorname{ord}_{w=1}L(H_c^1(U_s),w)=m+1-c_e(n-a).
\tag{5}
$$
In addition, $(w-1)^{c_e(n-a)-1}L(H_c^1(U_s),w)$ is $L(E,w)$ times a holomorphic unit at $1$, whose value is the product of the Dedekind residues for the components of $T_s$. This is an identity of germs and controls every jet by ordinary multiplication.


## Aggregate orders and exact arithmetic rank

Put $S_\infty=\operatorname{Sel}_{p^\infty}(E/\mathbb Q)$ and $M_\infty=E(\mathbb Q)\otimes\mathbb Q_p/\mathbb Z_p$. In these images there is no rational $p$-power torsion, since the image contains $-I$. The coefficient sequence for multiplication by $p^n$ on $E[p^\infty]$ therefore identifies $H^1(\mathbb Q,E[p^n])$ with the $p^n$-torsion in $H^1(\mathbb Q,E[p^\infty])$. The Selmer restrictions are compatible, since at each place the Kummer condition is vanishing in $H^1(\mathbb Q_v,E)$ and the inclusions of coefficient modules commute with the map to that group. In particular $S_n=S_\infty[p^n]$ and $M_n=M_\infty[p^n]$.

More generally, let $X_\infty\subset S_\infty$ be a subgroup, $X_n=X_\infty[p^n]$, and $x_n=|X_n|$, with $x_0=1$. Use $x_j=0$ for $j<0$. Define $B_n(X)=-\operatorname{ord}_{w=1}\zeta_{\coprod_{s\in X_n}T_s}(w)$, putting $T_0=\operatorname{Spec}\mathbb Q$ and $U_0=E\setminus\{0\}$ at level zero. Equations (3)–(5) give
$$
B_n(X)=\sum_{j=0}^n\binom{n-j+e-1}{e-1}x_j,\qquad
D_n(X)=(m+1)x_n-B_n(X).
\tag{6}
$$
For the first identity, the number of classes of order dividing $p^j$ in $X_n$, for $j\le n$, is $x_j$. Thus the number of exact exponent $a$ is $x_a-x_{a-1}$. Multiply that difference by $\binom{n-a+e}{e}$ and sum. The binomial difference identity gives the stated cumulative sums. In particular $\nabla^e B_n(X)=x_n$.

The discrete $p$-primary group $X_\infty$ has finite $p$-torsion as a subgroup of $S_\infty$. Its compact Pontryagin dual is a finitely generated $\mathbb Z_p$-module by compact Nakayama. The structure theorem gives $X_\infty\simeq(\mathbb Q_p/\mathbb Z_p)^t\oplus F$ for a finite $p$-group $F$. If $p^b$ kills $F$, then $x_n=|F|P^n$ for all $n\ge b$, with $P=p^t$. Hence for $n\ge b+e$,
$$
\nabla^eD_n(X)
=x_n\bigl((m+1)(1-P^{-1})^e-1\bigr).
\tag{7}
$$
The bracket is $-1$ if $t=0$. If $t>0$, it cannot vanish, because $P\ge3$ and $(P/(P-1))^e$ is a noninteger rational number: $P$ and $P-1$ are coprime and $P-1\ge2$. Vanishing would identify it with the integer $m+1$. Taking consecutive ratios in (7) proves the stabilized formula for $S$ with this threshold. For $X_\infty=M_\infty$, $F=0$ and $t=\operatorname{rank}E(\mathbb Q)$, so all the positive levels specified in (1) already work. No value or sign of $m$ is required. The stabilization statement is an identity after the threshold and does not certify that threshold from an arbitrary finite prefix of the Selmer sequence.


## Higher lifts and the Brauer filtration

The natural map $S_{n+k}\to S_n$ induced by $[p^k]:E[p^{n+k}]\to E[p^n]$ becomes multiplication by $p^k$ inside $S_\infty$. Its image is
$$
F_{n,k}=(p^kS_\infty)[p^n].
\tag{8}
$$
Any preimage in $S_\infty$ of a class in the right side is killed by $p^{n+k}$. In the geometric lift test, this image consists exactly of the classes whose reduced genus-one evaluation fibres are orthogonal to the stated locally constant Brauer classes from $\Sha(E)[p^k]$. The arithmetic assertion is the natural Kummer diagram and the Cassels–Tate annihilator theorem for finite torsion. [Geometry.md, §3](../SelmerDivisionFibres/Geometry.md), [Fisher–Schaefer–Stoll](https://arxiv.org/abs/0710.2079).

Equation (6) applies to each fixed $k$ with $X_\infty=p^kS_\infty$. In particular the $e$-th backward difference of the pole orders of the labelled disjoint fibre zeta functions at that fixed $k$ recovers $|F_{n,k}|$ exactly. The Kummer sequence identifies $S_\infty/M_\infty$ with $\Sha(E)[p^\infty]$. The divisible subgroup $M_\infty$ splits off as an abelian $p$-primary group, by injectivity of divisible abelian groups. Thus, with $r=\operatorname{rank} E(\mathbb Q)$,
$$
|F_{n,k}|=p^{rn}\bigl|(p^k\Sha(E)[p^\infty])[p^n]\bigr|.
\tag{9}
$$
The pole orders therefore give all filtration sizes, including the sizes in the primary Tate–Shafarevich quotient once $r$ is obtained by (1). For example, at $n=1$, the base-$p$ logarithm of the factor on the right is the divisible corank plus the number of finite cyclic summands of exponent at least $k+1$. The successive differences in $k$ recover the multiplicities in the finite reduced group.

There is an individual comparison along any nonzero lift. If $s'\in S_{n+k}$ has image $s\in S_n$ and $s\ne0$ has order $p^a$, then $s'$ has order $p^{a+k}$. Thus the value $d=n-a$ in (4) is unchanged. In fact the induced morphism $T_{s'}\to T_s$ is a bijection on connected components. Choose a common absolute Galois lift acting as $-I$ on the entire Tate module. The chosen fixed origins are compatible, since the equivariant morphism sends the unique fixed origin to the unique fixed origin. In compatible bases the morphism is reduction modulo $p^n$. After quotienting by translations, both affine sets give the same linear $G$-set on $(\mathbb Z/p^d)^2$ and the induced map is the identity. The associated component fields occur in pairs $K_i\subset K_i'$, with $[K_i':K_i]=p^{2k}$, since each geometric fibre of the torsor map has that size.

Consequently the nonzero lift preserves the order in (5), and
$$
\frac{L(H_c^1(U_{s'}),w)}{L(H_c^1(U_s),w)}
=\frac{\zeta_{T_{s'}}(w)}{\zeta_{T_s}(w)}
$$
is holomorphic and nonvanishing at $1$. Its value there is the product of the Dedekind residues of the $K_i'$ divided by the product for the $K_i$. The bijection of components is the reason the pole powers cancel. This assertion starts with a given lift of a nonzero class. The counting construction (8)–(9) records which classes pass the higher lifts through the labelled varieties.

## Scope of the comparison

The primitive complex order $m$ appears as a common summand in (5) and as the coefficient of $x_n$ in (6). Formula (1) eliminates its value and recovers rank using the changing Artin boundary of actual punctured covers. The equivalence between geometric Brauer tests and arithmetic lifts is already supplied by the earlier geometric construction. The present comparison attaches genuine complex $L$-function orders to those classes and filtrations. Forming the Mordell–Weil-labelled unions takes the finite Kummer images as input. Finite Selmer-labelled unions use the full outputs of descent, and their corank ratio is a stabilized identity. A proof of primitive BSD would still require an independent assertion relating the common primitive factor in (3) to the recovered rank. [Kezuka–Zagier](https://people.mpim-bonn.mpg.de/zagier/files/preprints/BSD_Dichotomy.pdf).
