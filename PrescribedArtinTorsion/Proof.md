# Prescribed motivic orders for everywhere locally isomorphic number fields

**Theorem.** For every integer $m\ge2$ there are number fields $K_0,K_1$ such that

* $K_0\otimes\mathbb Q_v\simeq K_1\otimes\mathbb Q_v$ at every place, including the real place,
* $[\operatorname{Spec}K_1]-[\operatorname{Spec}K_0]$ has exact additive order $m$ and square zero in the Grothendieck ring of stacks with affine stabilizers and in the dimension completion of the Lefschetz localization over $\mathbb Q$.

One may take degree $qr(2m)^3$ for any distinct primes $q,r$ congruent to one modulo $2m$. There also exist two smooth projective rational varieties over $\mathbb Q$ isomorphic over every completion whose difference has exact order $m$ and square zero in the **ordinary** Grothendieck ring of varieties, surviving with that order in the completion.

We use the [finite étale nilradical and coefficient extraction theorem](../EtaleNilradical/Proof.md), abbreviated EN. The [degree-280 construction](../LocalFieldsMotivicTorsion/Proof.md) gives a smaller example at order two. For general additive torsion using abelian varieties see [Becerra and Lupercio](https://arxiv.org/abs/2612.41640). Here the classes in the first assertion are differences of connected zero-dimensional schemes.

## 1. The virtual set

Put $n=2m$, $A=C_q$, $B=C_r$, $H=\langle s\rangle=C_n$, $Z=\langle z\rangle=C_n$. Choose scalars of exact order $n$ modulo each prime and let $s$ act by them on $A,B$. Write
$$
G_0=(A\times B)\rtimes H,\qquad G=G_0\times Z.
$$
Let $U,V$ be the natural affine sets of sizes $q,r$, with the other translations and $Z$ acting trivially. Let $W_i$ be the regular $Z$-set on which $s$ acts by $z^i$ and $A,B$ act trivially. Consider
$$
D=(U-1)(V-1)(W_1-W_0)\in B(G).
$$

For a nonzero mark at a subgroup $J$ the projection to $H$ must be nontrivial. Also $J$ must contain $A$ and $B$. Indeed if it misses $A$, its image on the $q$-point affine line has order prime to $q$ since $A$ is the unique Sylow $q$-subgroup. Averaging an orbit gives a fixed point, unique by nontrivial scalar action. The argument for $B$ is identical. Thus for any such $J$ the commutator subgroup contains $A\times B$ since a nonidentity scalar acts without nonzero fixed vectors on each factor. This rules out a normal prime-power subgroup with cyclic quotient. Consequently $D$ lies in the hypoelementary mark kernel of EN, so its image squares to zero.

## 2. An integral upper bound by descent

Let $O=\mathbb Z[\zeta_{qr}]$, $R=O^H$, where $s$ acts on the two prime-order roots by the chosen scalars. The extension $O/R$ is finite étale Galois. The inertia groups at $q,r$ in the full cyclotomic extension each intersect the diagonal $H$ trivially, and no other finite prime ramifies. Put $\Lambda=R[Z]$. On $O[Z]$ let $s$ act semilinearly by its field action followed by multiplication by $z^i$. The invariant submodule $B_i$ is an invertible $\Lambda$-module by faithfully flat descent. Multiplication identifies $B_i\otimes_\Lambda B_j$ with $B_{i+j}$ since it does so after the splitting base change.

We claim $B_m$ is free. For $\zeta=\zeta_{qr}$ let
$$
\delta=\prod_{0\le a<b<n}(s^a\zeta-s^b\zeta).
$$
Every ratio of the roots in such a difference has order $qr$ by faithfulness on both factors. Thus every difference is a unit by $\Phi_{qr}(1)=1$. The cyclic permutation has sign minus one, so $s\delta=-\delta$. Replace $\delta$ by an odd power congruent to one modulo two, possible because $O/2O$ is a product of finite fields of characteristic two. Then
$$
u=(1+\delta)/2+z^m(1-\delta)/2
$$
is an integral unit with inverse obtained by replacing $\delta$ by $\delta^{-1}$, and $s(u)=z^m u$ under the coefficient action. Hence $u$ is an invariant basis for the twisted action at $m$.

For invertible modules $I,J$ over $\Lambda$ one has $I\oplus J\simeq\Lambda\oplus(I\otimes J)$. Indeed the order $\Lambda$ is finite free over $\mathbb Z$ with generic fibre a product of number fields. Choose a section of $I$ generating on each generic component by clearing denominators. It generates except at finitely many maximal ideals. Choose a section of $J$ generating there by the Chinese remainder theorem. The resulting pair is unimodular and splits off a free summand, with complement given by the determinant. Iterating yields $B_1^{\oplus m}\simeq\Lambda^m$. Extending to $O$ gives an isomorphism of $m$ copies of the two semilinear modules $O[W_1]$ and $O[W_0]$ compatible with $Z$.

Let $M$ be the tensor product over $\mathbb Z$ of the augmentation kernels for $U,V$. Evaluation at the primitive roots identifies it with $(1-\zeta_q)(1-\zeta_r)O$. Here translations act by multiplication by the corresponding roots and $H$ acts on coefficients. Tensor the preceding isomorphism over $O$ with this ideal, using its diagonal semilinear action. We obtain an integral $G$-lattice isomorphism
$$
(M\otimes_{\mathbb Z}\mathbb Z[W_1])^{\oplus m}
\simeq (M\otimes_{\mathbb Z}\mathbb Z[W_0])^{\oplus m}.
$$

There is an exact sequence
$$
0\to M\to\mathbb Z[U\times V]\oplus\mathbb Z
\longrightarrow\mathbb Z[U]\oplus\mathbb Z[V]\to0 .
$$
Use the two marginals on the first summand, whose image has equal totals and whose kernel is $M$. Map the extra generator to invariant vectors with totals differing by one, possible since $q,r$ are coprime. Tensor this sequence with $\mathbb Z[W_i]$, take $m$ copies and dualize to tori for any Galois realization of $G$ in characteristic zero. The resulting map from the middle torus onto the torus of the left lattice has quasi-trivial kernel, so its class is the product of the two classes. Indeed a torsor under a product of restrictions of scalars of the multiplicative group is trivial over the generic point by Hilbert 90 and then piecewise trivial by noetherian induction.

Write $P_i=(U\times V\sqcup *)\times W_i$ and $Q_i=(U\sqcup V)\times W_i$. The two quotient tori are isomorphic by the lattice isomorphism. Cross multiplication gives equality of the quasi-trivial torus classes for the sets $m(P_1\sqcup Q_0)$ and $m(P_0\sqcup Q_1)$. By the torus coefficient of degree one below the top and coefficient extraction in EN, $mD=0$ in the stack ring.

## 3. The lower bound

Let $L_0=\mathbb Q(\zeta_{qrn})$ and $F=L_0^H$, extending $s$ by fixing $\zeta_n$. Again $\mathcal O_{L_0}/\mathcal O_F$ is finite étale by the inertia test. In the numerical-cycle detector of EN use the $\mathcal O_F$-lattice $\mathcal O_{L_0}$ with $A,B$ acting by multiplication by the prime-order roots, $z$ acting by $\zeta_n$, and $s$ by field automorphism. For finite sets the detector sums the classes of stabilizer invariants. In $D$ only $U\times V\times W_i$ contribute, as every other orbit has a nontrivial translation in its stabilizer. The contributing sets are transitive, with stabilizer $\langle sz^{-i}\rangle$ at their origins. Thus we detect the difference of lines
$$
E_1-E_0,\qquad E_j=\{x\in\mathcal O_{L_0}:s(x)=\zeta_n^j x\}.
$$
Here differences mean differences of projective module classes. By étale descent these lines satisfy $E_a\otimes E_b\simeq E_{a+b}$ and $E_0=\mathcal O_F$.

If $E_j$ is free a generator $\alpha$ is a unit in $\mathcal O_{L_0}$ since multiplication identifies its scalar extension with that ring. The unit $\alpha/\bar\alpha$ has modulus one in all embeddings by commutativity of the cyclotomic Galois group, hence is a root of unity by Kronecker. The quotient of its $s$-translate by itself is $\zeta_n^{2j}$. But all roots of unity of $L_0$ have order dividing $qrn$ since this conductor parameter is even. The quotient has order dividing $qr$ since $s$ fixes the $n$-part. Coprimality forces $n\mid 2j$. Thus no positive power below $m$ of $E_1$ is free. Taking determinants in the split group proves the lower bound $m$ for the additive order of $D$ even in the completion.

## 4. Passing to transitive sets

Let
$$
N=(A\rtimes\langle u\rangle)\times(B\rtimes\langle v\rangle)\times Z
$$
where $u,v$ have order $n$ and act on their respective factors by the chosen scalars. Let $G_0$ act on $N$ by inner rotations for $A,B$ and by $s$ acting as the given scalars on rotations, fixing $z$ and sending $u,v$ to $uz,vz$. These rules preserve the relations and give the required conjugations of inner actions. Set $\Gamma=N\rtimes G_0$ and embed $G=Z\times G_0$ naturally.

Let $\Omega_i=\operatorname{Ind}_G^\Gamma W_i$. This transitive set has size $qrn^3$ and is modeled on $N$ by
$$
(a,g)x=a\,g(x) z^{i\delta(g)}
$$
where $\delta$ is the exponent of $s$ modulo $n$. Indeed the fibre over the identity coset is $Z$ with the required $G$-action. Put $\Delta=\Omega_1-\Omega_0$.

First, $\Delta=\operatorname{Ind}_G^\Gamma D$. The extra induced terms cancel. For $U\times W_i$ the stabilizer at the origin is generated by $B$ and $sz^{-i}$. These two stabilizers for $i=0,1$ are conjugate in $\Gamma$ by $u$ or its inverse, since $u$ commutes with $B$ and $usu^{-1}=sz^{-1}$. For $V\times W_i$ use $v$, and for $U\times V\times W_i$ either works.

Second, $\operatorname{Res}^\Gamma_G\Delta=D$. To check marks, take $J\le G$. If the projection to $H$ is trivial, the twists agree. If $J$ misses $A$, its affine action on $U$ has a fixed point and we can conjugate it to have no $A$ coordinate. For its $G_0$-projections $g$ one then has $g(u)=uz^{\delta(g)}$. Right translation by $u^{-1}$ intertwines the two actions on $N$. The case of missing $B$ uses $v^{-1}$. Otherwise $J$ contains both rotations and has nontrivial projection to $H$. A fixed point in $N$ must centralize both rotations, so lies in $A\times B\times Z$. A nontrivial scalar then forces the two rotation coordinates to be trivial. The remaining fixed points are exactly those of $W_i$, as required by the formula for $D$.

Realize the solvable group $\Gamma$ over $\mathbb Q$ with cyclic decomposition groups by the [proof of Sonn's Theorem 2.2](https://arxiv.org/pdf/math/0612528#page=4). Over the fixed field of $G$ the preceding order calculation applies. Induction preserves the upper bound since composing with this finite structure map is additive and commutes with multiplication by polynomials in the affine line, hence preserves relations after localization by the indicated denominators. Restriction is base extension and is continuous for dimension completion, so it preserves the lower-bound test. Thus $\Delta$ has exact order $m$ in both targets. Every hypoelementary mark of $\Delta$ vanishes by the fixed-coset formula for induction, as intersections with conjugates of hypoelementary subgroups are hypoelementary. EN gives square zero. All cyclic restrictions are isomorphic by marks on their subgroups, giving local isomorphisms at every place of the two fields of point stabilizers.

Finally use [the symmetric denominator and blowup construction, Section 4](../LocalFieldsMotivicTorsion/Proof.md) with a common denominator killing $m\Delta$ and $\Delta^2$ in the ordinary ring. The resulting smooth projective rational blowups have locally isomorphic polarized centers, and their difference is a polynomial multiple of $\Delta$ killed by $m$ with square zero. That multiplier is a unit in the completion, so the exact order there and already in the ordinary ring is $m$.
