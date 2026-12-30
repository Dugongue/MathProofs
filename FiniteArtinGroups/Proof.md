# Finite abelian groups of locally isomorphic number fields and rational varieties

Let $R=K_0(\mathrm{Var}_{\mathbb Q})$, let $L$ be the class of the affine line, let $S$ be the localization inverting $L$ and all $L^j-1$ for $j>0$, and let $C$ be the dimension completion of $R[L^{-1}]$. By [Ekedahl, Theorem 1.2](https://arxiv.org/abs/0903.3143), $S$ is the Grothendieck ring of stacks with affine stabilizers. There is a natural map $S\to C$.

**Theorem.** For every finite abelian group $D$ there are three families indexed by $a\in D$.

1. There are number fields $K_a$ of one degree with one common solvable Galois closure. They are isomorphic after tensoring with every completion of $\mathbb Q$. Their class groups are isomorphic and their regulators agree.
2. There are smooth projective rational Fano varieties $Y_a$ of Picard number one, mutually isomorphic over every completion.
3. There are smooth projective rational varieties $X_a$, mutually isomorphic over every completion.

For either $Z_a=\operatorname{Spec}K_a$ or $Z_a=Y_a$, the map
$$
a\longmapsto [Z_a]-[Z_0]
$$
is an injective homomorphism into the additive group of $S$ and remains so in $C$. For $Z_a=X_a$ this holds already in **the ordinary ring $R$**, and remains true in both other rings. In each assertion all products of two differences vanish. Thus the classes satisfy all the addition laws of the specified group in a single family. For instance $[X_a]+[X_b]=[X_{a+b}]+[X_0]$ in $R$.

We use [Prescribed motivic orders](../PrescribedArtinTorsion/Proof.md) for the cyclic construction and [Finite étale classes](../EtaleNilradical/Proof.md), abbreviated EN, for the finite étale ideal, the numerical-cycle invariant and coefficient extraction. We will use these results also over finite extensions of $\mathbb Q$. A subgroup is called hypoelementary here if it has a normal $p$-subgroup with cyclic quotient of order prime to $p$ for some $p$. A mark is the number of fixed points of a subgroup, extended additively to virtual sets. Write $J$ for the kernel of all hypoelementary marks of a finite group. EN proves that the image of $J$ in $S$ has square zero.

## 1. Simultaneous twists

It suffices to realize $(\mathbb Z/m)^d$, with $m\ge2$ and $d\ge1$, and then restrict the index set to a subgroup. A trivial group requires only one member. Put $n=2m$ and choose distinct primes $q,r\equiv1\bmod n$ by Dirichlet's theorem. Let $A,B$ be cyclic groups of orders $q,r$ respectively. Let $H=\langle s\rangle$ be cyclic of order $n$, acting on $A,B$ by scalars of exact order $n$ on each. Set
$$
G_0=(A\times B)\rtimes H,\qquad Z=(C_n)^d,\qquad G=Z\times G_0.
$$
Use $z^a$ for the element of $Z$ with exponent vector $a\in(\mathbb Z/n)^d$. Write $\delta:G_0\to\mathbb Z/n$ for the exponent of $s$. On the regular $Z$-set $W_a$, let $g\in G_0$ act by translation by $z^{\delta(g)a}$. Let $U,V$ be the affine sets of sizes $q,r$ with their respective translations and scalar actions, all unused factors acting trivially. In the Burnside ring put
$$
D_a=(U-1)(V-1)(W_a-W_0).
$$

A subgroup with a nonzero mark of $D_a$ must project nontrivially to $H$. If it misses $A$, its order is prime to $q$ since $A$ is the unique Sylow $q$-subgroup. Averaging an orbit in $U$ gives a fixed point, unique since a nonidentity scalar occurs. The same holds for $B,V$. Thus a nonzero mark requires both $A$ and $B$. Each is then contained in the commutator subgroup, by the nontrivial scalar action. This proves $D_a\in J$.

## 2. The group law over a splitting extension

In this section realize $G$ as the Galois group of a finite extension of a characteristic-zero field and use $S,C$ for the corresponding targets over that base. Such a realization will occur by restriction in Section 4.

Put $O=\mathbb Z[\zeta_{qr}]$, with $H$ acting on the two prime-order roots by the chosen scalars. Let $R_0=O^H$ and $\Lambda=R_0[Z]$. Then $O/R_0$ is finite étale Galois. At each of $q,r$ the inertia in the full cyclotomic group acts trivially on the other root and meets $H$ trivially. There is no other finite ramification.

Define $B_a$ as the module of invariants of $O[Z]$ for the semilinear action of $s$ given by its coefficient action followed by multiplication by $z^a$. Descent makes it an invertible $\Lambda$-module. Multiplication gives
$$
B_a\otimes_\Lambda B_b\simeq B_{a+b},
$$
as can be checked after the faithfully flat extension to $O[Z]$.

For two invertible modules $I,I'$ over $\Lambda$ one has
$$
I\oplus I'\simeq\Lambda\oplus(I\otimes_\Lambda I').
$$
Indeed the rational algebra is a product of number fields. A section of $I$ generating on all generic components can be chosen by clearing denominators. Its cokernel is finite. Choose a section of $I'$ generating at all the finitely many remaining maximal ideals by the Chinese remainder theorem. Together the sections generate a free summand locally everywhere, and the projective quotient is their determinant line. In particular
$$
B_a\oplus B_b\simeq B_{a+b}\oplus B_0.
$$

We also have $B_{ma}\simeq B_0$. For $\zeta=\zeta_{qr}$ the alternating product
$$
h=\prod_{0\le i<j<n}(s^i\zeta-s^j\zeta)
$$
is a unit because every ratio of two of these roots has order $qr$ and $\Phi_{qr}(1)=1$. We have $s(h)=-h$. Raise $h$ to an odd power making it congruent to one modulo two, possible since $O/2O$ is a product of finite fields. With this choice the unit
$$
(1+h)/2+z^{ma}(1-h)/2
$$
is fixed for the twisted action with index $ma$, since $(z^{ma})^2=1$. Its inverse is the same expression with $h^{-1}$. This proves the assertion.

Here is the passage from these module identities to finite étale classes. Let $M$ be the tensor product of the two augmentation kernels of $\mathbb Z[U],\mathbb Z[V]$. Evaluation at the primitive roots identifies $M$ with the ideal $(1-\zeta_q)(1-\zeta_r)O$. Indeed for a cyclic group of prime order the kernel of evaluation is spanned by the orbit sum, which meets the augmentation kernel trivially, and the augmentation ideal maps onto the principal ideal of the root minus one. The two cyclotomic integer rings tensor to $O$. Translations multiply by the roots, and $H$ acts semilinearly. Extending the identities for $B_a$ back to $O$, then tensoring over $O$ with $M$, proves for $M_a=M\otimes_{\mathbb Z}\mathbb Z[W_a]$ that
$$
M_a\oplus M_b\simeq M_{a+b}\oplus M_0,\qquad M_{ma}\simeq M_0
$$
as integral $G$-lattices.

Write $P_a=(U\times V\sqcup *)\times W_a$ and $Q_a=(U\sqcup V)\times W_a$. The marginal maps on $U\times V$ have kernel $M$ and image all pairs of equal total. An invariant pair with totals differing by one exists by coprimality. Sending the extra point to it and tensoring with $\mathbb Z[W_a]$ gives
$$
0\to M_a\to\mathbb Z[P_a]\to\mathbb Z[Q_a]\to0.
$$
For a lattice $T$ let $\mathcal T(T)$ denote the torus with that character lattice. Dualizing gives a torsor over $\mathcal T(M_a)$ with quasi-trivial kernel $\mathcal T(\mathbb Z[Q_a])$. It is piecewise trivial by Hilbert 90 over the generic point and noetherian induction. Hence a direct-sum relation among the $M_a$ gives an equality between products of quasi-trivial torus classes by cross multiplication. The coefficient one degree below the top in the torus polynomial for a finite set is minus its class. Applying EN, Section 2, to the cross products gives the same additive relation on $P_a-Q_a$. Since $D_a=(P_a-Q_a)-(P_0-Q_0)$ we get
$$
D_a+D_b=D_{a+b},\qquad D_{ma}=0\quad\text{in }S.
$$

## 3. Independent lower bounds

For each coordinate $j$ put $L_0=\mathbb Q(\zeta_{qrn})$, extend $s$ by fixing $\zeta_n$, and set $F=L_0^H$. This extension $L_0/F$ is again unramified at finite primes by the inertia test. Use the numerical-cycle invariant of EN, Section 4, with lattice $\mathcal O_{L_0}$ over $\mathcal O_F$. Let the rotations act by multiplication by their corresponding roots, $s$ by its field automorphism, and $z^a$ by $\zeta_n^{a_j}$. On a finite set the invariant is the direct sum of the stabilizer invariants on its orbits. Only the terms $U\times V\times W_a$ and $U\times V\times W_0$ contribute, because the other terms have a nontrivial rotation fixing each orbit representative. Each contributing term is transitive with stabilizer at its origin generated by $sz^{-a}$ or $s$. Consequently the invariant of $D_a$ is the difference of the two lines $E_{a_j}$ and $E_0$, where
$$
E_b=\{x\in\mathcal O_{L_0}:s(x)=\zeta_n^b x\}.
$$

These are invertible modules by étale descent. If $E_b$ is free, a generator $c$ is a unit by pulling back to $\mathcal O_{L_0}$. The unit $c/\bar c$ has modulus one in every embedding, so is a root of unity by Kronecker's theorem. Its ratio under $s$ is $\zeta_n^{2b}$. But all roots of unity of $L_0$ have order dividing $qrn$ since $qrn$ is even, and $s$ fixes the $n$-part. Hence $n\mid2b$. Taking determinants, a zero difference of projective classes forces $m\mid a_j$. This test works in $C$ by continuity of the numerical invariant. Using all $j$ proves that the kernel is exactly $m(\mathbb Z/n)^d$.

## 4. Number fields in one Galois extension

Let
$$
N=(A\rtimes\langle u\rangle)\times(B\rtimes\langle v\rangle)\times C_n
$$
with $u,v$ of order $n$ acting by the chosen scalars. Let $G_0$ act on $N$ by inner rotations for $A,B$, and let $s$ act by the scalars on rotations, fixing the central generator $z$ and sending $u,v$ to $uz,vz$. These rules preserve the defining relations and intertwine the inner actions. Use the diagonal action on $N^d$ and write
$$
\Gamma=N^d\rtimes G_0,\qquad G=Z\times G_0\le\Gamma
$$
using the central factors for $Z$. The transitive $\Gamma$-set $\Omega_a=\operatorname{Ind}_G^\Gamma W_a$ is $N^d$ with action
$$
(x,g)y=x\,g(y)\,z^{\delta(g)a}.
$$
Its fibre over the identity coset of $G$ is $W_a$. This action is faithful. An element fixing every $y$ has $x=z^{-\delta(g)a}$ by setting $y=1$, so $g$ acts trivially on $N^d$. Its scalar on $A$ then forces $\delta(g)=0$, and a rotation centralizing both complements is trivial.

Put $\Delta_a=\Omega_a-\Omega_0$. We claim
$$
\Delta_a=\operatorname{Ind}_G^\Gamma D_a,\qquad
\operatorname{Res}^\Gamma_G\Delta_a=D_a .
$$
For induction, the stabilizer at the origin of $U\times W_a$ is generated by $B$ and $sz^{-a}$. It is conjugate to the stabilizer for index zero by the product of the $u^{a_j}$ in the respective coordinates, since $usu^{-1}=sz^{-1}$ in one coordinate and $u$ commutes with $B$. For $V\times W_a$ use the copies of $v$, and for $U\times V\times W_a$ use either family. This cancels all extra induced terms.

For restriction compare marks at $J'\le G$. With trivial scalar projection the twists agree. If $J'$ misses $A$, conjugate away its $A$ coordinate using the affine fixed point from Section 1. Right translation by the tuple of $u^{-a_j}$ intertwines the two actions because $g(u)=uz^{\delta(g)}$ for the resulting projections $g$. Use $v$ if $B$ is missing. Otherwise $J'$ contains both rotations, so a fixed point in $N^d$ centralizes their diagonal copies. It lies in $(A\times B)^d\times Z$. A nontrivial scalar forces all rotation coordinates to be trivial. The remaining fixed points are exactly those of $W_a$ or $W_0$. This proves the mark identity.

By the [proof of Sonn's Theorem 2.2](https://arxiv.org/pdf/math/0612528#page=4) realize the solvable group $\Gamma$ over $\mathbb Q$ with all decomposition groups cyclic. Choose one lift to $(\mathbb Z/n)^d$ for each index in $(\mathbb Z/m)^d$, using zero at the origin. Let $K_a$ be the field of a point stabilizer. Its degree is $(qrn^3)^d$ and faithfulness gives the full extension as its Galois closure.

Over the fixed field of $G$, Sections 2 and 3 apply. Induction preserves the additive relations in $S$ by composition with the finite base map, which commutes with multiplication by polynomials in $L$. Base change is continuous for dimension completion, so restriction preserves the lower bound. The induced differences belong to $J$ for $\Gamma$ by the fixed-coset formula, since intersections with conjugates of hypoelementary groups are again hypoelementary. Thus all products vanish by EN. Cyclic restrictions agree on every mark, giving the local isomorphisms. The modular permutation modules are isomorphic by Conlon's theorem as used in EN. The isomorphisms lift over each $\mathbb Z_p$ by lifting the matrix coefficients constant on orbits of pairs, since invertibility modulo $p$ suffices. [Sutherland, Proposition 3.4](https://arxiv.org/pdf/2104.01956#page=11) now gives the class group and regulator comparisons.

## 5. Rational Fano varieties of Picard number one

Take $Y_a=\operatorname{Res}_{K_a/\mathbb Q}\mathbb P^1$. Its open restriction of the affine line is an affine space. Over a splitting field it is a product of projective lines, so it is smooth, geometrically integral and projective with ample anticanonical bundle. Its geometric Picard lattice and its geometric numerical divisor lattice both equal $\mathbb Z[\Omega_a]$, with basis the pullbacks of the classes of points on the factors. Transitivity and the anticanonical class give Picard number one over $\mathbb Q$. Local isomorphism follows by base change.

For a finite Galois set $T$ put
$$
B_T(t)=\sum_j\left[\binom{T}{j}\right]t^j,
$$
where the brackets denote finite étale classes and the sets are the $j$-element subsets. Stratifying by the coordinates that lie in the affine chart gives $[Y_a]=B_{\Omega_a}(L)$. Indeed for each orbit of subsets the affine coordinates descend to a vector space over the stabilizer field.

We check that the finite étale addition law passes to these polynomials. Let $\sigma_t$ denote the Kapranov symmetric power series on $R$, additive to multiplicative, as in EN, Section 2. It satisfies $\sigma_t(L^j x)=\sigma_{L^j t}(x)$ for $j\ge0$. Suppose $x\in R$ maps to zero in $S$. Write $P(L)x=0$ with $P$ a product of the inverted factors and $P(T)=\sum_j p_j T^j$. Then
$$
\prod_j\sigma_{L^jt}(x)^{p_j}=1 .
$$
In $S$, induction on $b\ge1$ gives $[t^b]\sigma_t(x)=0$. Once the smaller positive coefficients vanish the displayed identity gives $P(L^b)[t^b]\sigma_t(x)=0$, and $P(L^b)$ is a unit. Thus the symmetric power series respects equalities of classes from $R$ after localization.

Every multiset is uniquely a subset plus twice a multiset, equivariantly. Hence
$$
B_T(t)=\sigma_t([T])/\sigma_{t^2}([T]).
$$
It follows that $a\mapsto B_{\Omega_a}(t)/B_{\Omega_0}(t)$ is a homomorphism to the multiplicative group of series of constant term one over $S$. Its positive coefficients lie in the image of $J$. In fact on every hypoelementary subgroup the two sets are isomorphic by equality of all subgroup marks, so the subset coefficients agree on those restrictions. Products of the positive coefficients therefore vanish by EN. Subtracting one gives an additive homomorphism. Multiplying back by $B_{\Omega_0}$ gives additivity of $B_{\Omega_a}-B_{\Omega_0}$ as polynomials, hence also after evaluating at $L$. Their products vanish as well.

The degree-one numerical coefficient of $Y_a$ after base change to the fixed field of $G$ uses precisely the restricted lattice $\mathbb Z[\Omega_a]$. The independent tests of Section 3 consequently detect the same coordinates in $C$. This proves the second assertion.

## 6. One family in the ordinary Grothendieck ring

Work now with the specified subgroup $D\le(\mathbb Z/m)^d$. Write $T_a=\operatorname{Spec}K_a$ and $x_a=[T_a]-[T_0]\in R$. All the finitely many expressions
$$
x_a+x_b-x_{a+b},\qquad x_ax_b\quad (a,b\in D)
$$
vanish in $S$. A common product of denominators kills all of them in $R$. Squaring the factors other than powers of $L$ if necessary, choose such a product
$$
P(t)=t^e\prod_{j\ge1}(t^j-1)^{2b_j}
$$
with finitely many nonzero exponents. It satisfies $t^hP(1/t)=P(t)$ for $h=2e+\sum_j2jb_j$. With $p_i=1+t+\cdots+t^i$ we may therefore write
$$
P(t)=\sum_{i=0}^{h/2} c_i p_i p_{h-i},\qquad c_i\in\mathbb Z .
$$
Indeed consecutive products differ by $t^i p_{h-2i}$ for $i\ge1$. These polynomials together with $p_h$ form an integral triangular basis of the polynomials symmetric about degree $h/2$.

Construct a smooth projective center $Z_a$ of pure dimension $h$. For each positive $c_i$ take $c_i$ copies of $T_a\times\mathbb P^i\times\mathbb P^{h-i}$. For negative $c_i$ take $-c_i$ copies of
$$
\left(\coprod_{b\in D,\ b\ne a}T_b\right)\times\mathbb P^i\times\mathbb P^{h-i}.
$$
The centers are disjoint unions of these pieces. The complement of the chosen index in the second rule guarantees
$$
[Z_a]-[Z_0]=P(L)x_a .
$$
Take the product polarization $\mathcal O(1,1)$ on each piece. The complete linear system of the resulting line bundle embeds the disjoint pieces in disjoint coordinate blocks, as can also be checked after splitting the finite étale factors. All centers have the same dimension of global sections. At each completion they are isomorphic as polarized schemes by the field comparisons, so their embeddings are carried to one another by projective linear maps. Place the common ambient projective space linearly in $\mathbb P^M$ with $M\ge h+2$, extending the local linear maps on a complementary subspace.

Let $X_a$ be the blowup of $\mathbb P^M$ along $Z_a$. These smooth projective geometrically integral rational varieties are locally isomorphic. The blowup formula gives
$$
[X_a]-[X_0]=(L+\cdots+L^{M-h-1})P(L)x_a.
$$
The chosen common denominator makes these differences additive in $a$ and kills all their pairwise products in $R$. Their common multiplier is a unit in $S$ and $C$, since the first factor is $L(L^{M-h-1}-1)/(L-1)$. Thus the map remains injective in both rings and is injective already in $R$.

## 7. A lattice consequence

For the same fields, the classes of $\mathbb Z[\Omega_a]$ minus the class at zero realize $D$ in the split Grothendieck group of all integral $\Gamma$-lattices. Here only direct-sum relations are imposed. To see the upper bound, let $\Pi$ be the kernel of the absolute Galois group mapping onto $\Gamma$. On smooth projective varieties take the polynomial with coefficient at $t^i$ equal to the split class of the $\Pi$-invariants of geometric integral numerical cycles of codimension $i$, retaining their $\Gamma$-action. The numerical-cycle decompositions in EN, Section 4, are equivariant direct sums, so taking invariants preserves them. Thus Bittner's relation holds and multiplication by $L$ shifts by $t$. The invariant respects relations in $S$ between classes from $R$, because multiplication by a monic polynomial is injective on polynomials with coefficients in any abelian group. Its constant coefficient on $T_a$ is exactly the asserted permutation lattice. For injectivity restrict to $G$ and apply the additive functors taking homomorphisms into the coordinate lattices of Section 3. Their determinant tests are unchanged.

In particular distinct members remain distinct even upon adding a common integral $\Gamma$-lattice, although they become isomorphic over every $\mathbb Z_p$.