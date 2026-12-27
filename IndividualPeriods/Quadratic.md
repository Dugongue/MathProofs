# Separating the two primitive values over any imaginary quadratic field

Let $A/k$ be a principally polarized abelian variety of dimension $g$ over a number field, $T/k$ a finite abelian extension, and $E$ **any imaginary quadratic field**. Suppose $A$ is semistable at the finite primes ramifying in $T$. For a representation $V$ over $E$ of $G=\operatorname{Gal}(T/k)$ put
$$
M(V)=\operatorname{Res}_{k/\mathbb Q}(H^1(A)\otimes V^\vee).
$$
The dual is in arithmetic Galois convention. Thus for a linear character the finite function uses its value on arithmetic Frobenius as the twist. All finite factors are included.

**Theorem.** Under the inputs below, the leading coefficient at one, divided by the critical determinant $c^+(M(V)(1))$ and by the projected regulator, belongs to diagonal $E^\times$ in the two embeddings. Consequently the critical value divided by the critical determinant belongs to diagonal $E$, allowing simultaneous zero. The determinant is $(2\pi i)^{d_-}c^-(M(V))$ in [Deligne's conventions](https://publications.ias.edu/node/379).

For instance in degree seven the two products indexed by $\{1,2,4\}$ and $\{3,5,6\}$ descend individually over $\mathbb Q(\sqrt{-7})$. In degree fifteen the corresponding sets over $\mathbb Q(\sqrt{-15})$ are $\{1,2,4,8\}$ and their negatives. These are individual coordinates of an $E$-motive. Splitting a coordinate further into the values of its complex characters is a separate question.

## Inputs and conventions

Use the ordinary BSD formula and finiteness as in OpenAI, [BSD over number fields](https://github.com/openai/math/tree/main/preprints/The-Birch-and-Swinnerton-Dyer-conjecture-for-abelian-varieties-over-number-fields-December-25-2026), Theorem 1.1, and the continuation and order theorem in [Artin twists](https://github.com/openai/math/tree/main/preprints/Artin-twists-and-the-equivariant-Birch-and-Swinnerton-Dyer-conjecture-December-25-2026), Theorem 1.1, including over the intermediate fields used. Assume the standard functional equations with local epsilon factors for the untwisted and linear twists used over those fields. The synthetic cohomology argument of §§8–9 of *Artin twists* supplies the projected orders under these inputs. The functional equations supply an extra comparison of conjugate leading terms. We use no equivariant leading-term formula as an input.

Write $C(V)$ for the pair of first nonzero Taylor coefficients and $P(V)$ for the critical determinant. With $U=A(T)\otimes_{\mathbb Z} E$ use the field-summed Poincaré height $h_T$ via the polarization. Write $R(V)$ for the determinant of the pairing
$$
\operatorname{Hom}_G(V,U)\times\operatorname{Hom}_G(V^\vee,U)
\longrightarrow E\otimes\mathbb R,\qquad
(f,f')\longmapsto \sum_j h_T(f(v_j),f'(v_j^*))
$$
on dual bases of $V,V^\vee$, with empty determinant one. This pairing is perfect after scalar extension by averaging the perfect pairing on the full map spaces. The two Hom dimensions agree by rational self-duality of the point representation and give the order at both embeddings. Work with the class $Z=C/(PR)$ modulo diagonal units. It is multiplicative on direct sums, including when central values vanish. Induction preserves it by Artin formalism, transitivity on realizations and Frobenius reciprocity. For the last assertion a coset basis repeats the same contraction once per coset, a rational factor. Inflation preserves it by trace on invariant points and rational scaling of heights by the field degree.

## Reduction to a fundamental discriminant

An irreducible representation of a finite abelian group over $E$ factors through a cyclic quotient. It corresponds there to an orbit of faithful characters by the decomposition of the group algebra into cyclotomic fields over $E$. If the order $N$ is not divisible by $n=|\operatorname{disc}E|$, the orbit is the full primitive set by the conductor theorem for quadratic fields. Its class is trivial. Indeed its character is an integral sum of inflated regular characters by Möbius inversion. For a regular character the class equals that of a trivial character over an intermediate field. Ordinary BSD gives that class because the ordinary regulator is the indicated pairing determinant, and the ordinary volume agrees with the plus comparison up to rational factors, as detailed below.

If $n\mid N$, induce the desired primitive orbit on the subgroup of order $n$. On a cyclic group the resulting characters are precisely all extensions, once each. Among the faithful extensions these are exactly the desired orbit by the reduction of units modulo $n$. All remaining terms have smaller order and form complete $E$-orbits. Induction on $N$ reduces to the case $N=n$ over arbitrary intermediate fields. Semistability persists under extension.

Henceforth $G$ is cyclic of order $n$, $K=\mathbb Q(\zeta_n)$, $H\subset(\mathbb Z/n)^\times$ is either coset of $\operatorname{Gal}(K/E)$ and $l=|H|=\varphi(n)/2$. Fix a faithful character $\chi$ and take the characters $\chi^j$ for $j\in H$. Their common order of vanishing is $d$ by rationality of the point representation. Write $T_b$ for the degree-$b$ subfield over $k$ and use the primitive product
$$
[X]=\prod_{b\mid n}X(T_b)^{\mu(n/b)}.
$$
For the leading terms this is $C_H\overline{C_H}$ with $C_H=\prod_{j\in H}C(\chi^j)$ since $-H$ is the complementary coset. This identity follows by multiplying the first nonzero terms of the factorizations over $T_b$.

## The projected regulator and the rational discriminant

Write $r_b=\operatorname{rank}A(T_b)$. In the rational point space over $T$ separate the pairwise orthogonal exact-order components by the rational idempotents. The component of order $b$ is a vector space over $\mathbb Q(\zeta_b)$. Pick rational bases on each component and concatenate them in the subspaces over each $T_b$. Integral indices affect determinants by rational squares. Restricting the top height to $T_b$ multiplies the field-summed height there by $n/b$. Möbius cancellation thus gives, modulo rational squares,
$$
[\operatorname{Reg}]\sim
B\,|\operatorname{disc} K|^d D_H^2,\qquad
B=\prod_{b\mid n}(b/n)^{\mu(n/b)r_b}.
$$
Here $D_H$ is a real representative of the projected regulator. To verify this, choose a $K$-basis of the order-$n$ component. Its invariant symmetric height is the trace of a Hermitian form over $K\otimes\mathbb R$ by the perfect trace pairing and adjointness of a generator to its inverse. Let $D_H$ be the product of the determinants of its matrices at the embeddings in $H$. The rational Gram determinant in an expanded basis is the absolute discriminant to power $d$ times the product over all embeddings, since the trace pairing with conjugation on $K$ has positive determinant $|\operatorname{disc}K|$ in an integral basis. Opposite embeddings have equal determinants. The projected pairing above has determinant $D_H$ up to $E^\times$ at the chosen embedding, with the same simultaneous convention at the other. Indeed take $V=K$ with the appropriate $E$-structure and generator acting by $\zeta_n$. Identify its dual using the trace to $E$ and inverse generator. On splitting, dual primitive idempotents pair to one, and the contraction pairs each height block with its opposite. Expanding the $K$-bases of the two map spaces over $E$ contributes only the two embedding determinants of $K/E$ in product, a relative discriminant in $E^\times$ (one may use the same basis via conjugation on the opposite blocks). This also shows why the absolute discriminant in the rational formula cannot simply be omitted.

## Periods and phases

Write $a$ for the absolute norm of the common conductor $\mathfrak f$ of the faithful characters, $\mathfrak N'$ for the conductor of $A$ away from $\mathfrak f$, and $s$ for the sum of the split toric ranks at the primes dividing $\mathfrak f$. For $\psi=\chi^j$ let $\tau_\psi$ be $\sqrt a$ times the product of the finite local character root numbers, with the standard global additive character. For a normal basis generator $y$ of $T/k$ put
$$
R_\psi=\prod_{\sigma:k\hookrightarrow\mathbb C}
\sum_{\eta\in G}\psi(\eta)^{-1}\tilde\sigma(\eta y)
$$
with fixed extensions, conjugate at paired complex embeddings. Then
$$
Q_H=\prod_{j\in H}\tau_{\chi^j}R_{\chi^j}\in E^\times.
$$
Indeed each product $\tau_\psi R_\psi$ belongs to $K$ and transforms by replacing $\psi$ with its coefficient conjugate. In a finite Galois field containing all entries realize any automorphism as Frobenius at a sufficiently good rational prime $p$ by Chebotarev. Over the cycles of embeddings of $k$ the resolvent acquires the factor $\psi'(p\mathcal O_k)$ for the transformed character $\psi'$, by iterating Frobenius once around each cycle. In the finite Gauss sums the additive roots of unity are raised to $p$, so changing the unit variable gives the factor $\prod_{v\mid\mathfrak f}\psi'_v(p)$. These cancel by the global character evaluated on positive $p$. Here the finite Gauss terms use the inverse local multiplicative character and include the conductor and different scalar, as in Deligne, *Les constantes des équations fonctionnelles des fonctions L*, §§3.4, 5.5, 8.12. Nonvanishing of the resolvents follows from normal basis.

Take a $k$-basis of invariant differentials. Let $P_0$ multiply the following local determinants. At a real place use rational homology cycles of sign $\chi(c_v)$ for local conjugation $c_v$, the same for all faithful characters. At a complex pair stack a full period matrix and its conjugate on transported cycles. Let $\delta$ be the embedding determinant of a rational basis of $k$. The period representative is
$$
P_H=(\delta^{-g}P_0)^l\prod_{j\in H}R_{\chi^j}^{-g}.
$$
Indeed via polarization the twisted comparison is integration from plus homology to the Lie space. In a character line the de Rham resolvent generator evaluates on $\tilde\sigma h$ as the local resolvent times $\psi(h)$, the latter function being the Betti generator. Thus comparison contributes the inverse resolvent per Lie coordinate. Expanding over the rational basis contributes $\delta^{-g}$. The chosen character bases on both sides are permuted compatibly by $\operatorname{Gal}(K/E)$ on coefficients, using the same normal basis generator and the same cycles. Equivalently descend by expanding in the same $E$-basis of $K$ on each side. The embedding determinants cancel because dimensions agree.

For the ordinary BSD volumes,
$$
[\Omega]\sim a^{-gl}(\delta^{-g}P_0)^{2l}\cdot \xi
$$
where $\xi=1$ unless $n=4$, in which case it is a sign. Indeed the primitive discriminant quotient is $|\Delta_k|^{2l}a^{2l}$ by conductor-discriminant. Differential ideals base change by semistability at ramification and étale base change elsewhere, so their factors enter to power $2l$. Each complex pair contributes its volume to power $2l$, agreeing with the absolute stacked determinant to that power modulo rational squares. At a split real place the same holds for the plus determinant. At a real place becoming complex, $4\mid n$ and the nonreal layers in the primitive product have full 2-part. Pair $b$ of full 2-part with $b/2$ of opposite Möbius sign. There are $b/2$ complex places above the real place in the former and $b/2$ real places in the latter. Summing gives exponent $2l$ on the complex-to-real volume ratio. This is the absolute minus determinant to that power modulo squares, by stacking plus and minus cycles. All volume comparisons here use only lattice indices, component counts and the measure $2\,dx\,dy$ per complex coordinate. Complex stacks and $\delta^g$ have cancelling conjugation signs from block swaps. Minus cycles give purely imaginary entries, leaving at most a sign after squaring, which disappears for even $l$. When $n$ is odd all real places split. This reasoning for the trivial character also identifies the ordinary volume with the plus period up to rational multiples, with no minus cycles.

The functional equation gives
$$
C_H/\overline{C_H}=(-1)^{l(d+r_1+s)}
\chi^{\sum_{j\in H}j}(\mathfrak N')
\prod_{j\in H}(\tau_{\chi^j}/\sqrt a)^{2g}.
$$
The untwisted sign is $(-1)^{r_1}$. At ramification the unitary Weil part is unramified with determinant one and twisting removes inertia invariants. The original local sign is $(-1)^{s_v}$ from minus Frobenius on the toric space, with $s_v$ the split toric rank. Elsewhere the unramified twist rule contributes the character on the conductor and the character root numbers to power $2g$. At infinity sign twisting preserves the weight-one parameter. The derivative contributes $(-1)^d$ at each character. These arguments apply with wild character ramification as well.

Write $S$ for the BSD factor consisting of the order of Sha times the finite Tamagawa product divided by the two torsion orders. Combining the phase and primitive product formulas gives
$$
\left(\frac{C_H}{P_HD_H}\right)^2
\in (-1)^{l(d+r_1+s)}
\chi^{\sum_{j\in H}j}(\mathfrak N')\,
B\,|\operatorname{disc}K|^d [S]\ E^{\times 2}.
\tag{1}
$$
Indeed the omitted Gauss expression is $(Q_H/a^l)^{2g}$, and the possible sign for $n=4$ is a Gaussian square.

## Finite square classes

Torsion denominators are squares. Under a principal polarization the square class of the finite Sha order is determined by the self-pairing of the characteristic class, which scales by the field degree under restriction. See [Poonen and Stoll, Theorem 8](https://arxiv.org/abs/math/9911267) and [Česnavičius, Lemma 3.4](https://arxiv.org/pdf/1402.2939). For odd $n$ the class therefore cancels in the Möbius product, and for even $n$ all contributing degrees are even.

We use two elementary local rules. At unramified odd degree $m$, the component count changes by a square class of one. This is *Artin twists*, Lemma 10.5. At a totally ramified extension of odd prime degree $p$ with semistable reduction, the ratio is $p^{s_v}$ modulo squares by [Betts and Dokchitser, Theorem 3.2.3(c) and Corollary 3.2.4](https://arxiv.org/abs/1405.3151). Their extra factor is the size of the $p$-torsion of a perfectly antisymmetrically paired group, a square by §2.4.

Suppose $n$ has an odd prime divisor $p$. It occurs just once by fundamentality. Pair $T_{pb}$ with $T_b$ for $b\mid n/p$ in the primitive product. At primes unramified in the degree-$p$ step only squares occur, also in the split case by repetition. Whether the step ramifies is independent of $b$, since this is exactly nontrivial $p$-inertia in the top cyclic field. Where it ramifies the exponent of $p$ modulo two is the sum of split toric ranks over the places in $T_b$.

For odd $b$ this is the original split rank modulo two. The number of places is odd and raising finite-order Frobenius on the toric space to an odd power adds only conjugate pairs to the fixed space. More generally the parity depends only on the 2-part of $b$. It is zero for an even number of places. For an odd number it is the split rank when the residue degree is odd and the entire toric rank modulo two when even, by counting the eigenvalues $1,-1$ and nonreal pairs. Consequently another odd prime in $n/p$ gives cancellation. If $n/p=2^a$ for $a=2,3$, the two contributing layers have 2-parts $2^a,2^{a-1}$. A proper decomposition subgroup in the cyclic 2-part has proper image in both layers, so both counts of places are even. For full decomposition the inertia image is full in both layers or proper in both, giving identical residue parity. Again the contributions cancel. We obtain $[S]\sim p^s$ for $n=p$ and $[S]\sim1$ for all mixed conductors.

For $n=4,8$ the quotient is between the top field and its index-two subfield. At a finite prime write $e,f$ for inertia order and residue degree in the top layer. Put
$$
u=\sum_{e=n}s_v+\sum_{ef=n,\ 1<e<n}t_v
$$
where $t_v$ is the toric dimension. Then $[S]\sim 2^u$. Indeed for proper decomposition of order greater than one the same local ratio is repeated an even number of times. For trivial decomposition the net exponent is $n/2$, even. For full decomposition and $e=1$ both residue degrees are even. On a finite symmetric perfectly paired component group with isometry $F$, the order of $\ker(F^{2j}-1)$ has the square class of the whole group, by composing the pairing with $F^j-F^{-j}$ to get an alternating pairing with that radical. For full inertia use Betts and Dokchitser's totally ramified formula above at $n,n/2$. The two extra torsion factors have the same square class because multiplying the antisymmetric pairing by either even integer gives a perfect alternating pairing modulo the corresponding torsion. Finally for full decomposition with $1<e<n$, residue degree stays even and equal at both levels. By the semistable lattice description in their §3.1 the geometric component orders change by $2^{t_v}$ as the monodromy map doubles. On both lattice quotients the original Frobenius remains an isometry for the respective scaled discriminant pairings. The even residue degree argument thus gives exactly the claimed contribution.

## Extracting the root

The discriminant formula $|\operatorname{disc}K|=n^{\varphi(n)}/\prod_{p\mid n}p^{\varphi(n)/(p-1)}$ gives square class $p$ for $n=p$ odd prime and one in all other cases here. Also $r_b$ modulo two is $r_1$ for odd $b$ and $r_2$ for even $b$, since rational cyclotomic blocks of orders above two have even dimension.

* For $n=p$ odd prime we have $p\equiv3\bmod4$, $l$ odd and $B\sim p^{r_1}$. The character product on the conductor is a root of odd order in $E$ and hence a square there. Formula (1) leaves $(-p)^{d+r_1+s}$, a square in $E$.
* For mixed $n$, $l$ is even and $B\sim1$. Indeed for each odd $p\mid n$ the contributing degrees without $p$ have constant rank parity and occur an even number of times. For $2\mid n$ the lower 2-layer has even degrees and the odd divisors give an even number of terms. The product character is trivial. Its values are roots of unity in $E$, hence signs for these conductors. For odd $n$ this suffices. For $n=4m$ or $8m$ with odd $m>1$, projection of $H$ to the units of the 2-part is uniform, since the primitive quadratic character has a nontrivial odd component. The sum of all units modulo four or eight vanishes modulo that modulus. Thus the product also has odd order and (1) is a square.
* For $n=4,8$ one has $B\sim2^{r_2}$. The quadratic character $\eta=\chi^{n/2}$ is even at all real places. Comparing the untwisted and quadratic functional equations gives
$$
(-1)^{r_2}=(-1)^u\eta(\mathfrak N').
$$
Indeed $\eta$ ramifies at full inertia. Where inertia is proper but nontrivial its unramified Frobenius value is negative exactly at full decomposition and the conductor exponent is $t_v$. The finite quadratic root numbers multiply to one by the zeta quotient and even infinity type. For $n=4$ all signs in (1) are Gaussian squares and $2^{r_2+u}\chi^{\pm1}(\mathfrak N')$ is a square by $(1+i)^2=2i$. For $n=8$ the field is $\mathbb Q(\sqrt{-2})$, the two exponent sets are $\{1,3\}$ and $\{5,7\}$, and the product character is $\eta$. Since $l=2$ the remaining class is $(-2)^{r_2+u}$, again a square.

Thus the actual complex number $C_H/(P_HD_H)$ is in $E^\times$, since both square roots of an $E$-square lie there. The opposite coordinate is its conjugate by continuation, conjugation on the plus comparison and the real height. This proves the theorem. A rational product without the functional equation and the local square-class computation would leave this last step undetermined.
