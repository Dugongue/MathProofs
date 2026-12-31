# Few witnesses for tensor comparison modulo connected and scalar symmetries

## 1. Result and scope

Work over an explicitly presented finite field $k=\mathbb F_q$ of characteristic $p$, with algebraic closure $\Omega$, Frobenius $F$, and $k_i=\mathbb F_{q^i}$. Compare two systems $X,Y$ of dense tensors on named spaces, with shared basis changes, repeated slots and dual slots allowed. Require any specified list $\theta(g)=\delta$ of products of signed binary powers of the determinants, with nonzero ground-field targets. This includes unrestricted changes of basis and changes of determinant one on every space. Charge all dimensions, slots and entries to the input length $N$. Put $n=\sum_i \dim V_i$. Empty spaces have determinant one and zero-dimensional arrays impose no condition. Check scalar arrays directly. If all spaces are zero, check the targets against the identity and finish directly.

Use the following groups for $X$, over $\Omega$, with reduction understood throughout except in the local hypothesis below.

* $G$ is the ordinary stabilizer, $C=G^\circ$, $H=(G\cap\ker\theta)_{\rm red}$ and $D=H^\circ$.
* Choose a rational maximal torus $T$ of $C$. Let $S$ be the group of ordinary automorphisms acting by scalars on **each** geometric $T$-weight space of **each** named space. The scalars are allowed to differ between blocks.
* Define
$$
  r_\theta(X)=[H(k):H(k)\cap C(k)S(k)].
$$

Here $C S$ is a subgroup since $C$ is normal. We have $C\cap S=T$ on geometric points. Indeed $Z_C(T)$ is the product of $T$ and a commuting unipotent group, and a block scalar in this product is semisimple. Thus $(C S)(k)=C(k)S(k)$ by Lang's theorem on $T$. Replacing $T$ by any other maximal torus conjugates $S$ by an element of $C$ and leaves $C S$ unchanged. The subgroup is intrinsic and the index satisfies
$$
 r_\theta(X)\ \le\
 \min\big\{|(G/C)^F|,\ |(H/D)^F|\big\}.
$$
This follows from $D\subseteq C$ and Lang's theorem. We need no normality of $C S$ in $G$ for the index argument.

**Theorem.** Fix polynomial bounds $L,B\ge 1$ in the input length. Assume on positive instances that

1. every nilpotent $f$ in the geometric local ring at the identity of the **ordinary stabilizer scheme** satisfies $f^{L(N)}=0$,
2. $r_\theta(X)\le B(N)$.

There is a uniform polynomial-time verifier with between one and $r_\theta(X)$ accepting words on such positives and zero on every negative. This gives promise FewP, and promise UP when $r_\theta=1$. Both hypotheses transport to the target by a rational comparison. One can take $L=1$ for smooth ordinary stabilizers. No smoothness assumption concerns the determinant kernel.

The result permits unbounded weight multiplicities, arbitrary Frobenius orders, and arbitrary Weyl groups. In particular it removes the selected-chamber condition in the [earlier chamber theorem](../IsomorphismWithFewWitnesses/Chambers.md). The proof also replaces its constrained component bound by the index above. For example, over odd fields use $a$ named two-dimensional spaces. In each mark all matrix units as endomorphism tensors and one nonzero tensor of the space with itself. The ordinary stabilizer is the smooth group $\mu_2^a$ acting by scalars. All its matrices have determinant one. Both fixed-component counts are $2^a$, whereas $r_\theta=1$.

This theorem is independent of any unique-maximum certificate hypothesis. It gives no bound on $r_\theta$ for general tensors.

### Dependencies and arithmetic conventions

We use the following previous arguments.

* [Maximal tori, Theorem 1](../UnambiguousTensorIsomorphismAndStabilizerCertificates/Tori.md) supplies $\operatorname{Lie}C$ and a rational maximal torus, under the local exponent hypothesis.
* [Finite arithmetic and graded sections, Sections 1–3](../FiniteFieldTensorEPAudit/circuits.md) supplies compatible extension fields and the section test used in Section 7 below.
* [Contractions, Sections 2–5](../TensorComparisonBeyondBoundedIncidence/Contractions.md) treats weight lines. Sections 2 and 3 below give the block version. We also use the [group and centralizer arguments, Sections 3–4](../TensorStabilizersByFlagsAndWeights/Components.md).
* [Solvable comparison, Sections 2–6](../IsomorphismWithFewWitnesses/Tensors.md) supplies a linear rank test and extension bounds. Section 7 below adapts them to the smaller index.

Use fixed orders, pivot rules, echelon bases and canonical padding, with a polynomial clock. All arithmetic with auxiliary certificates uses the unique transcripts of the cited field construction, including complete sorted factorizations verified by multiplication and irreducibility or primality. Every invalid transcript rejects the entire word, even for an attempted step that would fail. In particular finding a first successful choice introduces no extra witnesses. The extension models have compatible inclusions for divisibility of degrees. Integer kernels, saturations and solutions of systems of linear congruences use polynomial bit complexity, with fixed normal-form conventions as in [Kannan and Bachem](https://doi.org/10.1137/0208040).

For the algebraic group facts we use [Milne, *Algebraic Groups*, Chapters 13–17 and 21 and Appendix C](https://www.jmilne.org/math/Books/iAG2017.pdf) and [Lang's theorem](https://wstein.org/papers/bib/Lang-Algebraic_Groups_Over_Finite_Fields.pdf). All structural statements about smooth groups below apply to geometric reductions over perfect fields.

## 2. Recognizing the root directions with repeated weights

The torus procedure supplies geometric block projectors, their Frobenius permutation, and weights in the free integral character lattice of $T$. The weights span rationally by faithfulness. Explicitly check the projectors, their descent, and the torus equations. In block coordinates take the signed weight-count rows for every nonzero tensor block, counting dual slots negatively, and saturate their integral span. This gives precisely the connected reduced torus of block scalars preserving the system. Require the proposed data to describe that torus and to separate distinct blocks of each space. These checks ensure an actual stabilizing torus even off the local promise. Each projected tensor calculation needs a field of degree at most the product of the numbers of blocks in its slots, bounded by the length of the dense array.

Write $\sigma$ for the finite Galois action on the character lattice, so that $F$ sends a block of weight $\chi$ to the block of weight $\sigma\chi$. Write $U=R_u(C)$. Identify $T$ with its image in $C/U$. Every root of $C/U$ occurs among differences of weights on one named space. Indeed the differential to the smooth reductive quotient is onto, taking torus weight spaces is exact, and $\operatorname{Lie}C$ embeds in the product of the endomorphism spaces.

For a nonzero difference take the oriented primitive vector $\beta$ on its ray. Its orbit length $f$ under $\sigma$ is at most $n^2$. Use $K=k_f$ or any $k_m$ with $f\mid m$ and polynomial $m$. In each named space form the affine lists of weights parallel to $\beta$, ordered along the direction. Frobenius over $K$ permutes these lists preserving order. A list orbit of length $j$ has all its blocks defined over $k_{mj}$ when $K=k_m$, since an order-preserving permutation of a finite list is the identity. Here $j\le n$.

Let $\mathcal N_\pm$ act by upper or lower **block** unitriangular matrices on these lists, with identity on each diagonal block and arbitrary rectangular entries within each list on the indicated side. Set $P_\pm=G\cap\mathcal N_\pm$ on geometric points. Put $L_\beta=Z_C(\ker\beta)$. The kernel is a torus since $\beta$ is primitive. Each $P_\pm$ lies in $L_\beta$ and is its contraction subgroup for a suitable choice of sign of a cocharacter of $T$ pairing nontrivially with $\beta$. Indeed conjugation contracts the prescribed matrices to the identity, hence connects them to the identity in $G$. Conversely the kernel centralizer preserves the lists and contraction imposes exactly the stated block conditions.

The quotient morphism sends $L_\beta$ onto the centralizer of $\ker\beta$ in $C/U$, with kernel $V=Z_U(\ker\beta)$. This follows from the tangent surjection on invariant weights and connectedness of the target. The target has semisimple rank zero or one. The same argument on strictly contracting tangent weights gives surjections of $P_\pm$ onto the two quotient contractions, with kernels $V_\pm=V\cap P_\pm$. These kernels are smooth connected unipotent groups, so the surjections hold on $K$-points by Lang's theorem. Here we use smoothness and connectedness of torus centralizers and of cocharacter contractions in smooth connected groups, as in the cited centralizer argument.

Consequently $\beta$ is a root direction exactly when the two rational groups generate a group that is not a $p$-group. In rank zero they lie in $V(K)$. In rank one the opposite root groups are individually defined over $K$ and both have nonidentity rational points. Their adjoint images in $\mathrm{PGL}_2(\Omega)$ have different unique fixed points. Any nontrivial finite $p$-subgroup there has a common fixed point, by taking the unique eigenline of a central element of order $p$.

This is an effective test. Generate $\mathcal N_\pm(K)$ by elementary shears over each list field on a representative list and extend equivariantly over its orbit. Use coefficients in a prime-field basis and echelon bases of the blocks. The factors on distinct lists commute, and summing the conjugate off-diagonal entries gives the matrices over $K$. Find the tensor stabilizer inside each such group by the unitriangular procedure of [Contractions, Section 3](../TensorComparisonBeyondBoundedIncidence/Contractions.md). In detail, a finite $p$-group has an invariant full flag by taking successive fixed vectors, also in the tensor representation. On the stabilizer of the earlier coordinates in triangular order the next displacement is additive. Its kernel is the normal closure of generator commutators, $p$-th powers and the products supplied by a prime-field basis of relations among the displacements. Compression by successive superdiagonal coordinates over the prime field gives polynomial cost in the dimensions and $\log |K|$, without listing field elements. Finally a common unitriangular basis for the two generator sets exists exactly in the $p$-group case.


## 3. Connected reflection lifts

Let $E=(C\cap\bigcap_i\ker\det_i)_{\rm red}^{\circ}$. The contractions $P_\pm$ lie in $E$ by connectedness and their individual determinants. We will lift every reflection to $E(K)$.

For a detected direction a geometric representative $n_*\in N_{L_\beta}(T)$ exists. Lift a quotient representative, then conjugate the resulting torus back to $T$ in the connected solvable preimage of the quotient torus. The reflection preserves every affine list and has slope $-1$ there, hence reverses its order, matching blocks of equal dimensions. This determines the linear reflection since the weights span. Build a fixed $K$-rational block reversal $R$ by matching echelon bases equivariantly over the list orbits.

For each generator $a$ of $P_-(K)$ try
$$
 aR^{-1}=U_+ B U_-,
$$
where $U_\pm\in\mathcal N_\pm$ and $B$ is invertible block diagonal. Eliminate by successive last block pivots without swaps. Require $U_+$ and $R^{-1}U_-R$ to preserve the tensor system. On the first success use
$$
 n_\beta=BR=U_+^{-1}a(R^{-1}U_-^{-1}R).
$$
The last expression certifies membership in $E$ by contraction even if the torus was not maximal. Compute in the individual list fields and descend to $K$ by summing the maps over list orbits.

Some generator has nonidentity image in the negative quotient root group. For any such $a$, rank-one Bruhat decomposition puts the image of $a n_*^{-1}$ in the product of the positive root group, the torus and the negative root group. Geometrically
$$
 V=V_+ Z_V(T) V_- .
$$
Indeed multiplication is injective by block triangular uniqueness. The three dimensions sum to $\dim V$ by the cocharacter decomposition of its tangent space. All four groups are smooth connected unipotent and hence have the corresponding powers of the field size as point counts on every common finite extension. This proves surjectivity on geometric points. Lift the three Bruhat factors and insert the residual $V$ in the middle by normality. Its three factors can be absorbed, moving the torus past the contractions as necessary. Thus
$$
 a n_*^{-1}\in P_+ Z_C(T) P_- .
$$
Since $n_*R^{-1}$ is block diagonal, elimination succeeds and $BR\in Z_C(T)n_*$. The extra stabilizer tests pass. Indeed the lower factor for $aR^{-1}$ is conjugated by $(n_*R^{-1})^{-1}$ from the original lower factor, so conjugating it by $R^{-1}$ gives conjugation of that original factor by $n_*^{-1}$.

If $a$ projects trivially then $a\in V$ and elimination cannot succeed. Otherwise $a n_*^{-1}$ would also have such a factorization. On each named space take an $L_\beta$-composition series. Every term decomposes across the weights, although it can meet a block in a proper subspace. Each block entry carries these subspaces into the corresponding subspaces. An invertible diagonal pivot preserves the subspaces in its block in both directions by dimension, and every Schur complement again respects them. Thus elimination descends to the successive quotients with zero-sized blocks omitted. On each quotient $V$ acts trivially by unipotence and normality. The induced map is the block permutation of $n_*^{-1}$ with invertible maps on matched blocks. Some quotient sees a moved block since the reflection is nonidentity. Such a permutation cannot admit the factorization, by the last pivot and induction. Thus every success is a genuine reflection lift.

## 4. Short twists increasing the fixed space

Use the rational character space and its dual with their finite Galois actions. Normalize each root ray by its primitive lattice vector. This rescales roots equivariantly under the Weyl group, preserving the hyperplanes, reflections and chambers.

A stable chamber exists precisely when some fixed functional is nonzero on every root. Average an interior point of a stable chamber for one implication. For the other use the signs of the fixed functional. On a basis $v_1,\ldots,v_d$ of the fixed dual space test $\sum_i t^{i-1}v_i$ at integers $0\le t\le s(d-1)$ for $s$ root lines when $d>0$. Each nonvanishing condition excludes at most $d-1$ choices unless it is identically zero. The empty root system needs no test.

If there is no stable chamber choose a primitive root vector $\alpha$ annihilating the fixed dual space. Let $m$ be its orbit length and $W$ the span of its orbit. Then $m$ is at most the number of oriented roots and $W^\sigma=0$. Indeed the orbit average of $\alpha$ is zero by the perfect pairing of the invariant spaces, and the same holds for every translate.

Form the root subsystem generated by the orbit by closing under its reflections in the finite root list. Its reflection group $W_0$ acts trivially on the orthogonal complement of $W$ for an inner product invariant under the Weyl group and $\sigma$. Such a form exists by finiteness and need not be computed. Frobenius preserves this subsystem and $\sigma^m$ fixes it pointwise. Choose a chamber in the subsystem and let $w\in W_0$ carry its $\sigma$-image back to it. This takes at most the number of positive roots in the subsystem in simple reflections. Choose signs by a regular functional, identify simple reflections by the property of changing the sign of just their own positive ray, and successively reflect across a simple wall separating the current chamber from the chosen one. Each step removes one separating hyperplane.

Now $w\sigma$ retains all old fixed vectors and gains a nonzero fixed vector on $W$ by averaging inside the preserved subsystem chamber. Here the invariant inner product identifies the chamber in the dual with one in $W$. Also
$$
 (w\sigma)^m\sigma^{-m}=1 .
$$
The left side belongs to $W_0$ and preserves the chosen subsystem chamber, whose stabilizer in $W_0$ is trivial. Every reflection in the word is fixed individually on its oriented ray by $\sigma^m$, so Section 3 gives a product lift $n_w\in E(k_m)$.

The next two sections implement the change $\sigma\mapsto w\sigma$. Repetition takes at most $\dim T$ steps. The original weights can be retained, using their permutations to recover the current transformations on a fixed independent sublist. This bounds bit lengths even when the full Galois order is large.

## 5. Correcting the semilinear lift without changing determinants

Let $A=n_w F$ act semilinearly on the named spaces and by conjugation on linear maps. Write
$$
 B=A^m F^{-m}=n_w F(n_w)\cdots F^{m-1}(n_w).
$$
This product belongs to $E(k_m)\cap Z_C(T)$ by Section 4. On $T$ the weight permutation in the product cancels and the weights distinguish points. Also $A$ commutes with $B$ since $F^m$ commutes with $A$.

The Jordan decomposition $B=B_s B_u$ lies in the cyclic group of $B$, by separating the prime-to-$p$ and $p$ parts of its order. Use a multiple of that order from the ambient general linear groups over $k_m$ and split it by the Chinese remainder theorem. Both factors commute with $A$. Since $Z_C(T)=T\times Z_U(T)$, we have $B_s\in T$ and $B_u\in Z_U(T)$. In fact
$$
 B_s\in T_0(k_m),\qquad
 T_0=\left(T\cap\bigcap_i\ker\det_i\right)_{\rm red}^{\circ}.
$$
To see this, $T$ normalizes $E$ and $Z_E(T)$ is connected by the torus fixed-subgroup theorem applied in $E\rtimes T$. Its projection to $T$ in the displayed direct product is connected and has all determinants one, since the unipotent factor does. The torus $T_0$ is given by saturating the scalar equations after adjoining the determinant rows with their block multiplicities.

We need $t\in T_0(k_m)$ satisfying
$$
 \prod_{i=0}^{m-1} A^i(t)=B_s^{-1},
$$
where $A^i(t)$ denotes conjugation. By Lang over $k_m$ choose $z\in T_0(\Omega)$ with $z^{-1}A^m(z)=B_s^{-1}$, using $A^m=F^m$ on $T_0$. Then $t=z^{-1}A(z)$ telescopes to the required norm and is $A^m$-fixed since $A(B_s)=B_s$.

Here is a polynomial calculation of a single such $t$.

* Block coordinates for $T_0(k_m)$ belong to $k_{mj}$ for orbits of length $j$ under $\sigma^m$. Take the product of the corresponding $q^{mj}-1$ as an exponent bound. Split it into a factor coprime to $m$ and its primary parts at primes $\ell\mid m$, by trial division of $m$. Split $B_s^{-1}$ by the same Chinese remainder projections. On the coprime part take the power inverse to $m$ modulo that exponent, since the target is $A$-fixed.
* For $\ell\mid m$ with nontrivial primary part we have $\ell\ne p$ and $\ell\le m$. In a coordinate field with largest $a=v_\ell(q^{mj}-1)$ obtain a primitive $\ell^a$-th root by a first nontrivial $\ell$-th root of unity and successive first $\ell$-th roots using sorted factorizations. These roots exist since the unit group is cyclic. Its powers generate all smaller coordinate primary groups. Express primary target coordinates in this common generator by successive base-$\ell$ digits. After removing known low digits, raise to the power exposing the next order-$\ell$ digit and try the $\ell$ possibilities. These comparisons use at most the compositum of the chosen field with one other coordinate field at a time.
* Write all primary coordinates as powers of that generator, imposing the divisibility for each coordinate field. The saturated equations for $T_0$, $F^m$-descent and the norm are linear congruences modulo $\ell^a$. Conjugation by $A$ permutes scalar blocks by $w\sigma$ and raises coefficients to the $q$-th power. Thus even a relation involving many fields can be imposed on the exponents. Choose a fixed solution by integer normal form and descend each power to its individual field. Existence follows from the norm argument and primary projection. Reconstruct the matrix over $k_m$ by summing the scalar-projector contributions over each orbit separately.

Membership in $T_0$ follows for the coprime part by powering $B_s^{-1}$, using its membership, and for each primary part by the congruences. To handle off-promise inputs, for the coprime part also use the following observation. Once $B$ centralizes the checked torus, its unipotent part is a power of $B$ and its semisimple part is in $E$. Require $B_s$ to act by block scalars. The coprime correction is a power of $B_s$ and so belongs to $E$ even if the torus was not maximal. The norm equation itself is checked by matrix products.

Put $A'=tA$. Then $(A')^m=B_u F^m$ and $B_u$ commutes with $A'$ since it centralizes $T$. Choose the least $p^e\ge\max(1,n)$, so $B_u^{p^e}=1$. If $p\nmid m$, choose $c$ with $1+cm\equiv0\bmod p^e$ and put $A''=B_u^c A'$, $M=m$. If $p\mid m$, take $A''=A'$, $M=mp^e$. In this latter case $p\le m$, so the extension degree is still polynomial. In the former case only the bit length of $c$ matters.

In both cases
$$
 A''=n'F,\qquad n'\in E(k_m),\qquad (A'')^M=F^M,
$$
and the permutation of weights is unchanged from $A$. Check this product identity and the claimed actions on projectors explicitly. The connectedness guarantee for $n'$ needs no recognition algorithm for $E$. The reflection factors were products of actual contractions, the small-prime corrections belong to the saturated determinant torus, and the remaining factors are powers of products of Frobenius conjugates of the reflection lift. These facts still hold on any passing branch outside the promises.


## 6. Descent to the original field and alignment

Solve $n'F(P)=P$ over $k_M$ by taking a fixed basis of the fixed vectors on each space. Semilinear Galois descent gives an invertible matrix on each space, since the $M$-th power is the identity there over $k_M$. As every $\det_i(n')=1$, the determinants of $P$ are rational. Right multiplication by rational diagonal matrices normalizes them to one. Replace $X$ by $P^{-1}X$ and $T$ by $P^{-1}TP$.

This replacement is rational and preserves the rational orbit even under the product of special linear groups. Indeed $n'\in E$ and by Lang there exists $z\in E(\Omega)$ with $zF(z)^{-1}=n'$. Thus $P^{-1}z$ is rational, has individual determinants one and carries $X$ to $P^{-1}X$. The verifier needs no guess of $z$. It checks the semilinear equation, invertibility and the rationality of the transformed system. This argument also gives soundness of the replacement on any passing branch.

The transported projectors have permutation $w\sigma$. Compute each by conjugation in the compositum of its old field and $k_M$, then descend to its new orbit field of degree at most $n$. Transport the Lie algebra by the same basis change and descend its invariant span by echelon coordinates. Keep the selected torus through all iterations, verifying its projectors and equations after each change. The extension degrees therefore do not multiply across iterations. All corrections can be performed independently on the two inputs. At the end each torus has a stable chamber, and the original index is unchanged by rational comparison.

We recall the alignment step of the [chamber theorem, Sections 2–4](../IsomorphismWithFewWitnesses/Chambers.md). Guess a bijection of the two lists of blocks, preserving names, dimensions and Frobenius, and inducing an invertible rational map on characters taking the chosen positive root rays to the chosen positive rays. Solve for this map on spanning weights and check it on all weights and rays. To impose the bijection add matched endomorphism tensors. For a projector $P_0$ of orbit length $j$, take
$$
 \sum_{i=0}^{j-1} F^i(a P_0)
$$
for a fixed $k$-basis of $a\in k_j$, pairing with the same sums on the corresponding target orbit. These tensors span the descended block scalar algebra. Thus matching them is equivalent to matching the individual blocks. An actual comparison matching the projectors conjugates the two maximal tori, since they are exactly the connected reduced stabilizers in the block scalar groups. It therefore carries the actual root systems as prescribed.

Every nonempty rational constrained comparison set contains an aligned rational comparison. Over $\Omega$ each component is a left coset of $D_Y$ and a right coset of $D_X$. We have $C=DT$ since all characters kill the connected derived group and the unipotent radical, and the torus maps onto the remaining quotient. Thus conjugacy of maximal tori can be achieved by $D_Y$, and $N_{D_Y}(T_Y)$ realizes the full Weyl group. For the latter, lift quotient normalizers as in Section 3, then remove the torus factor. Simple transitivity of the Weyl group on chambers makes the aligned maps in each component a single coset of $Z_{D_Y}(T_Y)$. The latter is connected by torus centralization in $D_Y\rtimes T_Y$. Since both chambers and tori are stable, a rational comparison component gives a stable coset and hence a rational aligned map by Lang's theorem.

## 7. Certifying the flags with the smaller index

Use the ordinary marked stabilizer $Z_G(T)$ on each side. Its connected group is
$$
 J=Z_C(T)=T\times U_0,\qquad U_0=Z_U(T).
$$
Its dimension $d$ is the zero-weight dimension on the supplied $\operatorname{Lie}C$ by smooth torus centralization on the reduction. Compute this dimension by requiring commutation with the descended block scalar algebra. The determinant kernel never enters this tangent calculation.

Guess flags on the individual named spaces with canonical echelon coordinates. Require every flag term to be stable under the block scalar algebra. On all grades together let $\mathcal A$ be the induced image of that algebra, a reduced commutative unital algebra. Thus $\mathcal A$ is forced by the flags. Over an extension $K=\mathbb F_Q$ let $K_1$ consist of ordinary marked automorphisms preserving the flags and acting on the grades in $(\mathcal A\otimes_k K)^\times$. Write $K_0$ for its strict kernel, acting identically on all grades. The [graded section test](../FiniteFieldTensorEPAudit/circuits.md) gives $|K_1|$ and generators of $K_0$ in polynomial time with uniquely checked arithmetic. The test uses the ordinary marked equations. Every member of $K_0$ automatically has individual determinants one.

For clarity we give the size and rank argument. Take a common upper bound $\Delta\ge 2$ of polynomial bit length for the geometric degree sums of the ordinary marked groups and of $H$ on both sides, including matrix inverse variables. One may use $D_*^s$ for at most $s$ defining equations of degrees at most $D_*\ge 2$. The degree bound has polynomial bit length even for binary exponents. Linear cuts do not increase the bound, and a cut of dimension at most $j$ has at most $\Delta Q^j$ points over $\mathbb F_Q$ by [Lachaud and Rolland, Theorems 1.1 and 2.1](https://arxiv.org/abs/1405.3027).

Put $a=n[k : \mathbb F_p]$, $b=B(N)$, $h=ba+1$ and $e=\lceil\log_2(ha+2)\rceil$. Use prime extension degrees $m$ large enough that $Q=q^m$ satisfies
$$
 Q\ge 2n,\qquad Q>2\Delta,\qquad Q/\Delta>p^{eha}.
$$
One can start above $eha+\lceil\log_2(4\Delta(n+1))\rceil$. On each side the component group $H/D$ has size at most $\Delta$, so its automorphism group has size at most $\Delta^{\lceil\log_2\Delta\rceil}$ by counting possible images of generators. At most $l=(1+\lceil\log_2\Delta\rceil)^2$ primes divide the order of Frobenius on it. Take the first $4l+1$ primes above the threshold, of polynomial size by the prime number theorem. A strict majority are good on both sides, meaning that $(H/D)^{F^m}=(H/D)^F$. For these extensions Lang's theorem yields
$$
 H(K)=H(k)D(K),\qquad
 [H(K):H(K)\cap C(K)S(K)]\le r_\theta(X).
$$
Indeed every component with a $K$-point has a $k$-point, and $D(K)\subseteq C(K)$. The bound on the target follows by rational comparison and invariance of $C S$.

Require $|K_1|\ge Q^d/2$. For the intrinsic flags obtained by taking successive $U_0$-fixed spaces on quotients, $J$ preserves the flags and acts on the grades via $T$, so this test passes. In detail $|J(K)|\ge Q^d(1-1/Q)^n\ge Q^d/2$ by the split unipotent count and the torus order formula. Conversely on any passing flags the linear conditions defining $K_1$ inside the marked group must contain all of $J$ geometrically. Otherwise they contain no translate of $J$ and give at most $\Delta Q^{d-1}$ points. Hence $U_0$ acts trivially on the grades because their allowed algebra is reduced commutative. In particular $U_0$ is the reduced strict kernel in $J$ and has degree at most $\Delta$.

On a good extension the crucial estimate is
$$
 U_0(K)\le K_0,\qquad [K_0:U_0(K)]\le r_\theta(X).
$$
Indeed $K_0\le H(K)$, and $K_0\cap C(K)S(K)$ lies in $C(K)$. Every strict element has $p$-power order, whereas $C(K)S(K)/C(K)$ embeds into $S/T$ on geometric points, a finite group of order prime to $p$ since it is a finite group of multiplicative type after reduction. A marked element in $C(K)$ is in $J(K)$, and a unipotent element there is in $U_0(K)$. This proves the estimate by the preceding index bound, even for flags whose intrinsic nature has yet to be tested.

On each nonzero quotient $V$ by a proposed flag step, form the prime-field space $\mathcal R$ spanned by the restrictions of $K_0$ to $V(k)$ with values in $V(K)$. Close the matrix span under the generators before restricting the inputs. For $W=V^{U_0}(k)$ the index bound gives $\dim_{\mathbb F_p}\mathcal R W\le ba$, since each coset acts on $W$ by one map. For $v\in V(k)\setminus W$ the orbit map on $U_0$ is nonconstant. Its fibers are linear cuts of strictly smaller dimension. The split unipotent count and the degree estimate imply
$$
 |\{u v:u\in U_0(K)\}|\ge Q/\Delta,\qquad
 \dim_{\mathbb F_p}\mathcal Rv>eha .
$$
By the [rank lemma in Section 2 of solvable comparison](../IsomorphismWithFewWitnesses/Tensors.md) these two inequalities recover $W$ by polynomially many linear operations. Require the next proposed step modulo the current one to be exactly this space. Geometric fixed spaces descend by Frobenius and are nonzero on every nonzero quotient by unipotence. The true flags pass on every good extension, and any passing flags on a good extension are forced inductively. Require a strict majority of successes, checking the arithmetic on every trial. This gives a single flag record on promised positives for each side, independent of the proposed pairing of blocks.

## 8. Counting words across the alignments

In adapted flag coordinates guess just one echelon subspace of graded maps $M=g\mathcal A$ with $g$ invertible. Recover a representative by projecting the subspace on the right onto each field factor of $\mathcal A$, taking the first nonzero projected basis map for each and summing them. For a valid subspace this sum is invertible because each summand is an invertible field scalar times the corresponding restriction of $g$. Verify the subspace and invertibility. Use the [graded section test, Sections 2–3](../FiniteFieldTensorEPAudit/circuits.md) to require a rational lift in $g\mathcal A^\times$ matching the marked tensors **and** the original determinant targets. In source and target adapted bases with matrices $P_X,P_Y$, the scalar target is divided by $\theta(P_Y g P_X^{-1})$. The strict lift has individual determinants one. This final test counts feasible graded maps without choosing one as an extra witness.

Every rational aligned comparison transports the intrinsic flags, so supplies a valid record. Conversely every accepted record has a rational aligned lift. Two aligned comparisons differing on the right by a member $cs\in H(k)\cap C(k)S(k)$ give the same record. Indeed $s$ centralizes $T$ and fixes its chamber. Hence $c$ normalizes $T$ and fixes the chamber, so belongs to $J(k)$ by simple transitivity of the Weyl action. Both $c$ and $s$ therefore fix each block, preserve the intrinsic flags and act on the grades in $\mathcal A^\times$. The block pairing and the subspace $M$ are unchanged.

All rational constrained comparisons form a single right torsor under $H(k)$ when nonempty. Partition this torsor into the $r_\theta(X)$ cosets of the indicated subgroup. Each coset containing an aligned comparison contributes at most one accepted word, and Section 6 guarantees at least one such coset. All auxiliary transcripts are forced. A negative instance cannot acquire a lift after the changes of basis by Sections 3–6. This proves the theorem.

## 9. The exact multiplicity and a group of labels

There is more information in the accepting words. With the preceding choices on a promised positive, let $K_0$ now denote the strict marked kernel on the true flags over the **ground field**. Write
$$
 R=H(k)\cap C(k)S(k),\qquad
 c=[K_0:U_0(k)]=|K_0|/q^{d-\dim T}.
$$
All group data here refer to the source after alignment of its torus with a stable chamber. The value of $c$ is available from the flag record by the strict calculation of Section 7. It is a power of $p$. We claim the exact number of accepting words is
$$
                         t=r_\theta(X)/c.
$$

Define $A$ to be the subgroup of $H(k)$ carrying the chosen torus and chamber to themselves. Its elements preserve the intrinsic flags since they normalize $Z_U(T)$. Section 6 applied to **each** rational homogeneous comparison gives $H(k)=A D(k)$, as the aligned correction is in the same geometric component and both maps are rational. Thus $[A:A\cap R]=r_\theta(X)$. Also
$$
                   A\cap R=H(k)\cap J(k)S(k).
$$
Indeed the $S$-factor centralizes the torus, so the connected-group factor in an aligned product must act trivially in the Weyl group.

Inside $A$ let $L$ consist of elements fixing the individual weight blocks and acting on the grades through $\mathcal A^\times$. It is normal because aligned maps permute the block projectors and normalize the graded algebra. It contains both $A\cap R$ and $K_0$. Conversely take $l\in L$ and its commuting semisimple and unipotent parts, both powers of $l$. The unipotent part acts trivially on the grades, so belongs to $K_0$. On each individual geometric weight block the semisimple part acts on **all** its subquotients in the induced flag by the same scalar. This follows from using one image of the block scalar algebra on all grades together.
A semisimple operator with one eigenvalue is scalar, so the semisimple part belongs to $S(k)$. Hence $L=(A\cap R)K_0$. Section 7 gives $K_0\cap R=U_0(k)$, and therefore $[A:L]=r_\theta(X)/c$.

The self-comparison labels with homogeneous determinant conditions form exactly the group $A/L$. Indeed two aligned maps have the same block bijection and graded subspace precisely when they differ on the right by $L$. After fixing any aligned comparison to $Y$, the possible labels for that target consequently form a free transitive right set for $A/L$. This proves the exact count, since all auxiliary arithmetic is unique. In particular if $p\nmid r_\theta(X)$ the count equals $r_\theta(X)$.

The action and product require no choice of actual tensor maps. Compose the block bijections and take the linear span of the products of graded basis maps, in the prescribed order. This works since a valid graded map conjugates the source scalar algebra to the target one and that algebra contains the identity. Reduce the result to the prescribed echelon form. Use the same independently fixed source data and flags for the homogeneous tests as for the original pair.

## 10. A logarithmic number of smart queries

On the same promise, both decisions reduce deterministically to at most
$$
                 1+\lfloor\log_2 B(N)\rfloor
$$
smart Unique-SAT decision queries, with at most one positive answer. A smart call is a call on a formula with at most one satisfying assignment along the actual computation. The following group argument also describes a sufficient condition for promise UP with no oracle.

For $j$ descending from $\lfloor\log_2 B(N)\rfloor$ to zero, ask for a nonempty, strictly sorted list of at most $B(N)$ distinct homogeneous labels, certified by the source self-test. Use the original size bounds and extension schedule for these tests. Require the list to be closed under products and its length to have binary logarithm with floor $j$. Require in addition a certified comparison label to $Y$ least among its right translates by this list. Store each auxiliary transcript once per specified test in fixed order with unique padding.

A nonempty finite product-closed subset of a group is a subgroup. Every proper subgroup has at most $t/2$ elements. Therefore all queries above the true top are empty and the query at the top has exactly one solution, the full group list with the least comparison label. Stop there. On negative inputs every query is empty because the required comparison cannot pass. Boolean gate equivalences with a forced output convert each verifier to a formula preserving the number of assignments. Complementing the decision uses the same calls. The maximality test here uses actual group multiplication, a property that an arbitrary list of few witnesses need not have.

In particular if a positive input comes with a guaranteed upper estimate $u$ with
$$
                  r_\theta(X)\le u<2r_\theta(X)
$$
on promised positives, the positive decision is in promise UP. Require the same subgroup list and least comparison label, now with length strictly greater than $u/(2c)$ and at most $u/c$, using $c$ from its source flag record. Only the full subgroup can pass. The bound may instead come from a uniquely verified polynomial-time calculation. This assertion still uses the polynomial promises of Section 1. It does not give negative certificates from an estimate on the source alone.

