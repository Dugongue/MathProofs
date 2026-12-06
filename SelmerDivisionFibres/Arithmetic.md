# Signed cyclotomic certificates for rank and the full primary Tate–Shafarevich groups

Let $E/\mathbb Q$ have good supersingular reduction at an odd prime $p$, with $a_p=0$. Write $K_n$ for the degree $p^n$ layer of the cyclotomic $\mathbb Z_p$-extension, $\Gamma=\langle\gamma\rangle$ for its Galois group, and $\Lambda=\mathbb Z_p[[T]]$ with $T=\gamma-1$. Use the trivial tame component of the integral Pollack signed functions, denoted $L_p^\pm$ after matching them with the Kobayashi signed Selmer groups $S^\pm$ over $K_\infty$. Some references interchange the two analytic signs. The hypothesis on both coefficients is invariant under this relabeling. Let $X^\pm=(S^\pm)^\vee$, where the superscript $\vee$ denotes Pontryagin duality. Assume the integral signed Euler-system divisibilities
$$
 (L_p^\pm)\subseteq\operatorname{char}_\Lambda X^\pm .
$$
In particular one may take a non-CM curve with full image on $T_pE$, using one-sided divisibility, or a CM curve in the scope of Pollack–Rubin, using their signed main theorem. These are separate sufficient inputs. [Sprung, Theorem 1.4 and Remark 6.16, trivial tame component](https://arxiv.org/abs/0903.3419), [Pollack–Rubin, Theorems 7.1–7.3 and interpolation (10)–(12)](https://annals.math.princeton.edu/wp-content/uploads/annals-v159-n1-p11.pdf).

**Theorem.** Suppose there are $r$ independent rational marked points and that the coefficient of $T^r$ in each signed series is a $p$-adic unit. Then
$$
 (L_p^\pm)=\operatorname{char}_\Lambda X^\pm=(T^r),\qquad
 \operatorname{rank} E(K_n)=r\quad(n\ge0).
$$
The full $\Sha(E/K_n)[p^\infty]$ is finite for every $n$. Its dual is a quotient of $\Lambda/(\omega_n^+,\omega_n^-)$ whose kernel has order bounded independently of $n$, with the polynomials defined below. All nontrivial finite characters $\chi$ of $\Gamma$ satisfy $L(E,\chi,1)\ne0$, so Artin factorization preserves the complex order at $1$ in every finite layer. In particular, this gives the same base complex order at all layers whatever its value. If, moreover, all Tamagawa numbers of $E/\mathbb Q$ are prime to $p$, there is a $\Lambda$-module isomorphism at every layer
$$
 \Sha(E/K_n)[p^\infty]^\vee \simeq
 \Lambda/(\omega_n^+,\omega_n^-),\qquad
 \omega_n^+(T)=\prod_{\substack{1\le j\le n\\ j\ {\rm even}}}\Phi_{p^j}(1+T),\qquad
 \omega_n^-(T)=\prod_{\substack{1\le j\le n\\ j\ {\rm odd}}}\Phi_{p^j}(1+T).
$$
Empty products are $1$, so the full primary group vanishes at $n=0,1$. The action on the right factors through $\operatorname{Gal}(K_n/\mathbb Q)$. If $p^{e_n}=\#\Sha(E/K_n)[p^\infty]$, its exact increments under this prime-to-$p$ Tamagawa hypothesis are
$$
 e_n-e_{n-1}=\sum_{\substack{1\le j<n\\ j\not\equiv n\bmod 2}} \varphi(p^j)
 \qquad(n\ge1).
$$
Without the Tamagawa hypothesis, Kobayashi's growth theorem after the proved finiteness at every layer gives the same increments for sufficiently large $n$, since $\lambda^\pm=r$, $\mu^\pm=0$, and the stable Mordell–Weil rank is $r$. [Kobayashi, supersingular cyclotomic theory](https://doi.org/10.1007/s00222-002-0265-4), [Sprung, RIMS survey, Theorem 2.7](https://www.kurims.kyoto-u.ac.jp/~kenkyubu/bessatsu/open/B32/pdf/B32_005.pdf#page=8).

The coefficient witnesses are finite data in the quotient for any layer $m$ with $p^m>r$. Indeed
$$
 \mathbb F_p[\operatorname{Gal}(K_m/\mathbb Q)]\simeq \mathbb F_p[T]/(T^{p^m}).
$$
All degrees up to $r$ in an integral series are unchanged by this projection modulo $p$. No bound on $r$ relative to $p$ is required. In the exact marked translation graph, the $r$ independent moves have a radius-$B$ ball of size $\sum_{j=0}^r2^j\binom rj\binom Bj$. The orbit identifies their independence, while its rational Kummer classes provide the global Selmer input. This use of the chain does not require that these points generate all rational points in advance.

## The marked subgroup and the signed invariants

Put $A=E[p^\infty]$, $k_n=K_{n,p}$, and $D$ equal to the image of the span of the marked points after Kummer tensoring with $\mathbb Q_p/\mathbb Z_p$. This image is divisible of corank $r$ even if the lattice of marks has a finite index in its saturation. Indeed tensoring the finite-index inclusion of the marked lattice into its saturation produces only a finite kernel and a surjection onto the divisible group of that saturation. The injection of the latter into the full Mordell–Weil Kummer subgroup follows because the saturation in the free quotient is primitive.

There is no $p$-torsion over $k_\infty$, and hence none over $K_\infty$. At $k_0=\mathbb Q_p$ the reduction group has order $p+1$, and the formal logarithm is injective on the formal group over $\mathbb Q_p$ for odd $p$. If $E(k_n)[p]\ne0$, this nonzero $\mathbb F_p$-space is acted on by the finite $p$-group $\operatorname{Gal}(k_n/k_0)$ and has a nonzero invariant, contradicting $E(k_0)[p]=0$. This also proves injectivity of restriction on global cohomology at each level by inflation–restriction. Each rational Kummer class satisfies both signed trace conditions, so $D\subset S^+\cap S^-$ as subgroups of global cohomology over $K_\infty$, with $T D=0$.

For each sign, duality gives a surjection $X^\pm\to\mathbb Z_p^r$ with trivial action on the target. Length at the prime $(T)$ shows $T^r\mid\operatorname{char}_\Lambda X^\pm$, since the target has length $r$ there. Signed divisibility gives $T^r\mid L_p^\pm$, and the unit coefficient turns $L_p^\pm/T^r$ into a unit. This proves the asserted ideals. In particular $\mu^\pm=0$, $\lambda^\pm=r$. Kim's Theorem 3.14 excludes finite submodules in each $X^\pm$ by duality. Its base-field and ramification conditions hold for $F=\mathbb Q$, $F_\infty=K_\infty$. The structure theorem now gives $X^\pm$ free over $\mathbb Z_p$ of rank $r$. The surjection to $D^\vee\simeq\mathbb Z_p^r$ is between free modules of the same finite rank, hence is an isomorphism. In particular $S^+=S^-=D$ as actual subgroups. [Kim, Theorem 1.1 and Theorem 3.14](https://doi.org/10.1017/S1446788713000165), [full author text](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/7AD9B7AB53A73F23F8E78F78488FA75C/S1446788713000165a.pdf/div-class-title-the-plus-minus-selmer-groups-for-supersingular-primes-div.pdf#page=5).

## The local sum and the global graph

Use $C=H^1(k_\infty,A)$. Let $L_n^\pm\subset C$ be the images by Kummer and restriction of the signed local points over $k_n$ tensored with $\mathbb Q_p/\mathbb Z_p$. Let $L_n$ denote the corresponding full Kummer image, $L_0=L_0^+=L_0^-$, and $L_\infty^\pm=\bigcup_n L_n^\pm$. The local signed groups satisfy
$$
 L_n=L_n^++L_n^-,\qquad L_n^+\cap L_n^-=L_0,\qquad
 C=L_\infty^++L_\infty^-,\qquad L_\infty^+\cap L_\infty^-=L_0.
$$
Here the integral sum and intersection for local points are Kobayashi's Proposition 8.12 (ii), as stated in Pollack–Rubin Theorem 3.2 (i)–(ii). To pass to Kummer images, use the formal $p$-part of local points, a free $\mathbb Z_p$-module because of the absence of $p$-torsion. The signed trace conditions define saturated submodules. In fact, if $p x$ satisfies a trace descent condition from $k_j$ to $k_{j-1}$, the conjugate differences of the trace of $x$ are killed by $p$, so the trace of $x$ already descends. The same argument makes the formal points over $k_n$ saturated in the formal points over any finite $k_m/k_n$. The split additive sequence for sum and intersection is exact after tensoring because the full formal module is $\mathbb Z_p$-free. Thus the finite images inject and the two identities persist on taking unions. The identification $\bigcup_n L_n=C$ is the local cohomological vanishing $H^1(k_\infty,E)[p^\infty]=0$ for supersingular reduction. [Pollack–Rubin, Theorem 3.2](https://annals.math.princeton.edu/wp-content/uploads/annals-v159-n1-p11.pdf), [Pollack, Proposition 2.2](https://arxiv.org/pdf/math/0407393).

Write $A_\pm=L_\infty^\pm/L_0$ and $B_{\pm,n}=L_n^\pm/L_0$. The preceding identities give $C/L_0=A_+\oplus A_-$, with $L_n/L_0=B_{+,n}\oplus B_{-,n}$. With the displayed parity convention,
$$
 A_\pm^\vee \simeq \Lambda,\qquad
 B_{\pm,n}=A_\pm[\omega_n^\pm].
$$
For the first assertion, the signed local dual is free of rank one and restricts onto $L_0^\vee=\Lambda/(T)$. The kernel is therefore isomorphic to $T\Lambda\simeq\Lambda$. For the finite assertion, the proof of Pollack–Rubin Theorem 7.1, using Kobayashi's Proposition 8.18 and Theorem 6.2, identifies $(L_n^\pm)^\vee$ with $\omega_n^{\mp}\Lambda/(T\omega_n^+\omega_n^-)\simeq\Lambda/(T\omega_n^\pm)$. Its restriction onto $L_0^\vee$ has kernel isomorphic to $\Lambda/(\omega_n^\pm)$, so $B_{\pm,n}^\vee\simeq \Lambda/(\omega_n^\pm)$. The dual of the actual inclusion $B_{\pm,n}\hookrightarrow A_\pm$ is a surjection from $\Lambda$ onto that cyclic module. Its kernel is exactly the annihilator ideal $(\omega_n^\pm)$. This proves the statement about the actual subgroups, including the trivial cases when the product is $1$. [Pollack–Rubin, Theorem 7.1 and its proof](https://annals.math.princeton.edu/wp-content/uploads/annals-v159-n1-p11.pdf).

Let $S=\operatorname{Sel}'_{p^\infty}(E/K_\infty)$ be the group with the usual local conditions away from $p$, and with the condition at $p$ dropped. The inverse image of $L_\infty^\pm$ under its localization $\operatorname{loc}:S\to C$ is $S^\pm=D$. By Kim's Proposition 3.10 the global map to the product of the away-$p$ local cohomology and the quotient $C/L_\infty^\pm$ is surjective when $S^\pm$ is cotorsion. Taking zero in the away-$p$ components proves that $\operatorname{loc}$ induces a surjection $S\to C/L_\infty^\pm$ for each sign. At these primes the local Kummer subgroups in $S$ vanish because they are formed by direct limits of the finite-level Kummer subgroups $E(K_{n,v})\otimes\mathbb Q_p/\mathbb Z_p=0$ for places away from $p$. Thus the surjectivity statement applies to this relaxed group with the usual away-$p$ conditions. [Kim, Proposition 3.10](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/7AD9B7AB53A73F23F8E78F78488FA75C/S1446788713000165a.pdf/div-class-title-the-plus-minus-selmer-groups-for-supersingular-primes-div.pdf#page=9).

Since $\operatorname{loc}(D)\subset L_\infty^+\cap L_\infty^-=L_0$, localization embeds $S/D$ into $A_+\oplus A_-$. Its projection onto either summand is an isomorphism, by the kernel and surjectivity just proved. It is consequently the graph $G$ of a $\Lambda$-linear isomorphism $A_+\to A_-$. This isomorphism preserves annihilation by all elements of $\Lambda$. Accordingly, the finite local intersection has dual
$$
 (G\cap (L_n/L_0))^\vee
 \simeq \bigl(A_+[\omega_n^+]\cap A_+[\omega_n^-]\bigr)^\vee
 \simeq \Lambda/(\omega_n^+,\omega_n^-).
$$
The last module is finite. For $n\ge2$ the two monic products have disjoint roots over $\overline{\mathbb Q}_p$ and positive degree, giving finite index through their nonzero resultant. For $n=0,1$ one product is $1$.

## Finite-layer descent and exact growth

Restriction embeds the full finite-layer Selmer group into $S^{\Gamma_n}$, and its localization is in $L_n$. Here $\Gamma_n=\operatorname{Gal}(K_\infty/K_n)$. The image contains $D$, since the points were rational over $\mathbb Q$. Thus the quotient by $D$ embeds into the finite graph intersection. The exact Kummer sequence now gives rank $r$ and finite full $\Sha(E/K_n)[p^\infty]$, with no Tamagawa restriction for this conclusion. Indeed the rank is at least $r$ from the marks and at most $r$ by the corank of the ambient Selmer group. The Mordell–Weil Kummer subgroup equals $D$ in the finite-layer Selmer group: it contains $D$, is divisible, and the quotient by $D$ is finite.

Pollack's relaxed control theorem gives a cokernel bounded independently of $n$, and identifies $\operatorname{Sel}'_{p^\infty}(E/K_n)$ with $S^{\Gamma_n}$ when $p$ divides no Tamagawa number. Its isomorphism hypotheses are satisfied in this case because $E(\mathbb Q)[p]=0$ and $a_p=0\not\equiv1\bmod p$. [Pollack, Theorem 2.1 and exact sequence (2)](https://arxiv.org/pdf/math/0407393).

To lift an arbitrary point of $G\cap (L_n/L_0)$, choose a lift $s\in S$. Its localization is in $L_n$, since $L_0\subseteq L_n$. Its class in $S/D$ is killed by $\omega_n^+\omega_n^-$, hence $\omega_n^+\omega_n^-s\in D$. Applying $T$ kills this element. Since
$$
 T\omega_n^+\omega_n^-=(1+T)^{p^n}-1,
$$
the lift $s$ is already $\Gamma_n$-invariant. This conclusion needs no Tamagawa condition. Write $W_n=\{s\in S^{\Gamma_n}: \operatorname{loc}(s)\in L_n\}$. The lift proves $W_n/D\simeq G\cap(L_n/L_0)$. For every $n$, local inflation–restriction gives $H^1(k_n,A)\simeq C^{\Gamma_n}$, so a relaxed finite-level class maps into $W_n$ exactly when it satisfies the full Kummer condition at $p$. It follows that the quotient of $W_n/D$ by the image of the full primary $\Sha$ injects into the cokernel of relaxed control. Pollack's bounded-cokernel assertion gives the uniform bound, and its isomorphism assertion when $p$ divides no Tamagawa number gives the exact formula. The lifting uses the whole product, including $T$, without presuming that invariants commute with quotienting by $D$.

These every-layer identifications can be chosen compatibly. Use the same projection from the global graph to $A_+$ for every layer. Restriction on the primary groups then corresponds to inclusion of the local intersections, and its dual is the natural quotient projection at the displayed ideals. The length of the exact module is the valuation of the resultant of the two signed products. To see this, quotient first by one monic distinguished polynomial and take the determinant of multiplication by the other on the resulting free $\mathbb Z_p$-module. For $a<b$, evaluating $\Phi_{p^b}(1+T)$ at $T=\zeta_{p^a}-1$ gives $p$. Therefore the valuation of the pairwise resultant for levels $a,b$ is $\varphi(p^a)$. Adding the contributions of the opposite-parity pairs gives the displayed increments.

Separately, at a nontrivial character value $T_\chi=\chi(\gamma)-1$, either signed series $T^r U_\pm(T)$ is nonzero because $T_\chi\ne0$ and an integral power-series unit evaluates to a unit in the open disc. The relevant parity formula in Pollack's interpolation then gives a nonzero $L(E,\chi,1)$. The Gauss sum, periods, and the product of cyclotomic factors of the opposite conductor parity are all nonzero. Artin factorization supplies the order assertion.

## Scope relative to known results

Kurihara and Pollack give the exact module and growth in rank-zero settings. Pollack's algebraic version assumes finite $E(\mathbb Q)$, no $p$-part of the base $\Sha$, and Tamagawa numbers prime to $p$. The theorem here instead uses rational marked generators and two signed degree-$r$ residues. The equal signed groups are the marked divisible subgroup rather than zero, and the invariant lift above is what passes from the infinite graph to exact full finite-layer groups. The rank-zero formula is recovered in the common scope. Kobayashi's higher-rank asymptotic formulas already describe growth in terms of the signed invariants given finiteness. The exact module under this witness gives the size at **every** layer, and establishes the finiteness required by the asymptotic formula in the first place. I found no earlier statement of the arbitrary-rank module assertion under this two-residue hypothesis. No existence claim for pairs of unit residues in every rank is needed for sufficiency. [Kurihara, Theorem 0.1](https://kurihara.math.keio.ac.jp/supersingular.pdf), [Pollack, Theorem 1.1](https://arxiv.org/abs/math/0407393), [Kobayashi](https://doi.org/10.1007/s00222-002-0265-4).

Compare the [ordinary rank-four tower](../RankFourCyclotomicTowers/Tower.md), where the corresponding ordinary unit witness forces **trivial** full primary groups throughout the tower. In the signed setting the two finite trace subgroups and their integral overlap produce a nontrivial full primary group from the second layer onward, even though the signed infinite Selmer groups contain only the marked Kummer subgroup. The theorem is symbolic, with no computational or formal verification of individual instances. It does not decide the complex order of the untwisted base $L$-function.
