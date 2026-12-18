# Which braid monoids contain an unlink closure: decidable for three strands, c.e.-complete from four

## Headline

**Theorem 2.** Fix the trivial link $U_n$ with $n$ components. The problem "given finitely many $n$-strand braids, does some nonempty product of them have closure isotopic to $U_n$?" is decidable for $n\le 3$. For every $n\ge 4$ it is c.e.-complete, and stays so when all the braids are pure. The undecidable direction follows from an elementary rigidity lemma (Theorem 1: an $n$-braid closes to $U_n$ only if it is trivial, proved with the Hopfian property and Artin's faithfulness), combined with the four-strand identity theorem from the repository note IdentityAndGroupProblemsAreUndecidableInFourStrandBraids. On the decidable side, Theorem 3 shows that for 3-braids the problem is decidable for **every** fixed target link $L$, and uniformly so for the unknot.

Honest rank: about 30 to 40, not top 20. The hardness half is the identity problem with a knot-theoretic reading, made possible by a short lemma. The new content is the strand threshold and the decidable 3-strand theory for arbitrary target links. The natural top-20 version is "contains a braid whose closure is the **unknot**" at four strands. It is still OPEN (Question 1), and the exact obstruction is stated there.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | For $\beta\in B_n$: $\widehat\beta$ is the $n$-component unlink $\iff$ $\pi_1(S^3\setminus\widehat\beta)\cong F_n$ $\iff$ $\beta=1$. It follows that "$\widehat\beta$ is totally split" is also equivalent to $\beta=1$ when $\beta$ is pure. | PROVED |
| 2 | Link realisation in braid semigroups, $\mathrm{Real}_n(U_n)$, is decidable for $n\le3$ and c.e.-complete for $n\ge4$, already for pure generators. There is also a fixed-subgroup version: for one fixed 5-generated $H\le PB_4$, deciding whether a coset $\gamma H$ contains a braid closing to $U_4$ is c.e.-complete. | PROVED (given Kazachkov arXiv 2611.37215, as used by the repository notes) |
| 3 | For every link $L$, $\mathrm{Real}_3(L)$ is decidable, even for rational subsets of $B_3$. For $L$ the unknot the algorithm is uniform and explicit: generalized conjugacy in $PSL_2(\mathbb Z)$, plus Parikh's theorem for the exponent sum. | PROVED (the "every $L$" part uses the Birman–Menasco 3-braid classification as stated in 3.1) |
| 4 | Mapping degrees in dimension 3 (baseline for the contrast with OneAsphericalNineManifoldRealizesAllMappingDegreeSets). If $\pi_1N$ is finite, $D(M,N)$ is a union of residue classes mod $\lvert\pi_1N\rvert$ and is computable uniformly. If $\lVert N\rVert>0$, $D(M,N)$ is finite. | PROVED (known; included as baseline only) |
| 5 | $\mathrm{Real}_4(\text{unknot})$, and computability of every 3-dimensional $D(M,N)$. | OPEN |

Notation. $B_n$ is the braid group, $PB_n$ the pure braid group, and $\widehat\beta$ the closure of a braid. For a finite set $\Sigma\subset B_n$, $S^+(\Sigma)$ is the set of **nonempty** products of its elements. For a link $L$:

$$\mathrm{Real}_n(L):\quad \text{given finite }\Sigma\subset B_n,\ \text{is there }\beta\in S^+(\Sigma)\text{ with }\widehat\beta\simeq L?$$

The monoid version, which allows the empty product, is trivially "yes" for $L=U_n$. That is why the semigroup is the right object.

`Real_n(L)` is always c.e.: enumerate products, then enumerate Reidemeister sequences from $\widehat\beta$ to a fixed diagram of $L$.

---

### 1. Rigidity of the trivial closure (PROVED)

**Theorem 1.** For $\beta\in B_n$ the following are equivalent:

- (a) $\widehat\beta$ is the trivial link with $n$ components;
- (b) $\pi_1(S^3\setminus\widehat\beta)$ is free of rank $n$;
- (c) $\beta=1$.

If $\beta$ is pure, they are also equivalent to:

- (d) $\widehat\beta$ is totally split.

*Proof.* Let $\beta$ act on $F_n=\langle x_1,\dots,x_n\rangle$ by the Artin representation. By the standard presentation of a closed-braid complement (Birman, *Braids, Links, and Mapping Class Groups*, Thm. 2.2; Kassel–Turaev, *Braid Groups*, §3.4),

$$G_\beta=\pi_1(S^3\setminus\widehat\beta)\cong\langle x_1,\dots,x_n\mid x_i=\beta(x_i)\ (1\le i\le n)\rangle .$$

(c)⇒(a)⇒(b) is clear. For (b)⇒(c): the quotient map $q:F_n\to G_\beta$ is onto. Compose it with an isomorphism $G_\beta\cong F_n$ to get a surjective endomorphism of $F_n$. Finitely generated free groups are Hopfian, so that endomorphism is injective, and so is $q$. Every relator $x_i^{-1}\beta(x_i)$ is therefore trivial in $F_n$. So $\beta$ acts trivially on $F_n$, and Artin's theorem that the representation $B_n\to\mathrm{Aut}(F_n)$ is faithful gives $\beta=1$.

For (d): if $\beta$ is pure, component $i$ of $\widehat\beta$ is the closure of the 1-strand braid left after deleting the other strands, so it is an unknot. A totally split link with unknotted components is trivial, so (d)⇒(a). The converse is clear. $\square$

*Remark.* The equivalence (a)⇔(c) can also be extracted from Birman–Menasco, *Studying links via closed braids V: the unlink* (Trans. AMS 329, 1992). That paper shows that a closed-braid representative of the unlink simplifies to the trivial one by exchange moves and destabilisations. The proof above is two lines and needs neither. The point needed below is that the set $\{\beta\in B_n:\widehat\beta\simeq U_n\}$ is the single element $1$. It is not a union of infinitely many conjugacy classes, so Markov's theorem creates no ambiguity at fixed braid index.

### 2. The strand threshold for the trivial link (PROVED)

**Theorem 2.**

- (i) For $n\le3$, $\mathrm{Real}_n(U_n)$ is decidable.
- (ii) For every $n\ge4$, $\mathrm{Real}_n(U_n)$ is c.e.-complete under many-one reductions, even when the input consists of pure braids. All braids except one can be fixed, and the remaining one varies through conjugates $b^kx_0b^{-k}$ of a fixed pure braid.
- (iii) There is a fixed subgroup $H=\langle h_1,\dots,h_5\rangle\le PB_4$ such that deciding, for given $\gamma\in B_4$, whether $\gamma H$ contains a braid with closure $U_4$ is c.e.-complete.

*Proof.* By Theorem 1, $\mathrm{Real}_n(U_n)$ for input $\Sigma$ is exactly the identity problem $1\in S^+(\Sigma)$.

(i) $B_1$ is trivial and $B_2\cong\mathbb Z$. For $B_3$, $S^+(\Sigma)$ is a rational subset, and rational subset membership in $B_3$ is decidable (Gray and Nyberg-Brodda, arXiv 2409.11335, §3).

(ii) The repository note IdentityAndGroupProblemsAreUndecidableInFourStrandBraids (§§1–5, statement "Taking $E$ c.e.-complete proves hardness for both the identity and group problems") does the following. For each c.e. set $E$ it constructs a fixed finite set $D\subset PB_4$ and pure braids $x_{n_j}$, computable from $j$, such that $1\in S^+(D\cup\{x_{n_j}\})\iff j\in E$. Its alternatives are stronger still: the semigroup either equals a fixed free group, or excludes $1$ because of a homomorphism to $\mathbb Z$ that sends $x_{n_j}\mapsto1$ and kills $D$. Composing with Theorem 1 gives the reduction from $E$ to $\mathrm{Real}_4(U_4)$. For $n>4$, add trivial strands. The identity problem is unchanged because $PB_4\hookrightarrow PB_n$, and Theorem 1 applies at index $n$. Membership in c.e. was noted above.

(iii) The repository note ArtinSubgroupMembershipIsDecidableExactlyForCoherentGroups (§2, the case $m=5$ with the pentagon embedded in $PB_4$; the note's summary says "five explicit pure braids") supplies such an $H$ with c.e.-complete membership. By Theorem 1, $\gamma H$ contains a braid closing to $U_4$ iff $1\in\gamma H$ iff $\gamma^{-1}\in H$. $\square$

*On the concerns about Markov moves.* Conjugation preserves the target set $\{1\}$. Stabilisation changes the strand number, and $\mathrm{Real}_n$ is posed at fixed $n$. The variant in which $n$-braids may close to $U_r$ with $r<n$ is Question 2.

### 3. Three strands: every target link is decidable (PROVED)

**3.1 Input (Birman–Menasco).** Birman and Menasco, *Studying links via closed braids III: classifying links which are closed 3-braids*, Pacific J. Math. 161 (1993), together with the later erratum, prove the following. The 3-braid representatives of any link fall into finitely many conjugacy classes, at most three. For the unknot there are exactly three: $\sigma_1\sigma_2$, $\sigma_1^{-1}\sigma_2^{-1}$ and $\sigma_1\sigma_2^{-1}$. This finiteness is the only input used for general $L$. The erratum concerns which links admit two classes, not finiteness.

**Theorem 3.** Let $R\subseteq B_3$ be a rational subset given by a finite automaton over a finite set $\Sigma\subset B_3$. For instance, $R=S^+(\Sigma)$. Then for each fixed conjugacy class $[c]$ one can decide whether $R\cap[c]\neq\varnothing$. Consequently:

- for every link $L$, $\mathrm{Real}_3(L)$ is decidable;
- for $L$ the unknot, the procedure is uniform in $\Sigma$ and explicit.

*Proof.* Put $a=\sigma_1\sigma_2\sigma_1$ and $b=\sigma_1\sigma_2$. Then $\sigma_1=b^{-1}a$, $\sigma_2=ab^{-1}$, and $a^2=b^3=\Delta^2$ generates the centre. The quotient is $V=B_3/\langle\Delta^2\rangle\cong\langle x\rangle*\langle y\rangle\cong C_2*C_3$, with $x=\bar a$ and $y=\bar b$. Let $e:B_3\to\mathbb Z$ be the exponent sum, so $e(\Delta^2)=6$.

*Step 1: reduce to $V$ plus a linear constraint.* $\psi=(\bar{\ },e):B_3\to V\times\mathbb Z$ is injective, because its kernel is $\{\Delta^{2k}:6k=0\}$. Moreover $\beta\in[c]$ iff $\bar\beta\in[\bar c]_V$ and $e(\beta)=e(c)$. Indeed, $\bar\beta=\bar g\bar c\bar g^{-1}$ gives $\beta=gcg^{-1}\Delta^{2k}$ with $6k=e(\beta)-e(c)$.

*Step 2: conjugacy languages in $V$ are context-free.* Use the alphabet $X=\{x,y,Y\}$ with $Y=y^{-1}$. The word problem $\mathrm{WP}=\{w:\bar w=1\}$ is context-free: a pushdown automaton keeps the free-product normal form on its stack, with syllables in the finite factors.

Fix $c\ne1$ and let $C^{**}$ be the set of elements $h'\in[c]_V$ whose normal form has length $\le1$, or whose first and last syllables are not mutually inverse. Cyclic reduction shows these lengths are at most the minimal length in the class plus one, so $C^{**}$ is finite and computable. Every $h\in[c]$ has normal form $u\cdot h'\cdot u^{-1}$, a concatenation without cancellation, with $h'\in C^{**}$: peel off mutually inverse outer syllables as long as possible.

The Cayley graph $\Gamma(V,X)$ is a block graph: its blocks are the $x$-edges and the $y$-triangles, and its block–cut tree is a tree. So every syllable-boundary prefix of the normal form of $h$, other than $1$ and $h$, is a cut vertex separating $1$ from $h$. Let $w$ be any word with $\bar w=h$, read as a path from $1$ to $h$. Let $t_2$ be the last visit to $\bar u h'$, and let $t_1$ be the first visit to $\bar u$; then $t_1\le t_2$, because $\bar u$ separates $1$ from $\bar uh'$ (or equals one of them). Cutting $w$ at $t_1$ and $t_2$ gives $w=\alpha\beta\gamma$ with $\bar\alpha=\bar u$, $\bar\beta=h'$ and $\bar\gamma=\bar u^{-1}$. Hence

$$\{w:\bar w\in[c]_V\}=\bigcup_{h'\in C^{**}}\{\alpha\beta\gamma:\ \alpha\gamma\in\mathrm{WP},\ \bar\beta=h'\},$$

and the inclusion "⊇" is clear. Write $M=\{\alpha\#\gamma:\alpha\gamma\in\mathrm{WP}\}$; it is the image of WP under the rational transduction that inserts one $\#$. Substituting the context-free language $\{\beta:\bar\beta=h'\}$ for $\#$ shows the right side is effectively context-free. For $c=1$ the set is WP itself.

*Step 3: Parikh.* Let $\Sigma=\{s_1,\dots,s_m\}$ and let $\eta:\{1,\dots,m\}^*\to X^*$ send $i$ to a fixed word for $\bar s_i$. The language

$$K=\eta^{-1}(\text{conjugacy language of }\bar c)\cap\mathcal L(R)$$

is context-free, because context-free languages are closed under inverse homomorphism and under intersection with regular languages. By Parikh's theorem its Parikh image is an effectively computable semilinear set. $R\cap[c]\ne\varnothing$ iff that set contains a vector $(k_i)$ with $\sum_i k_ie(s_i)=e(c)$, which is a Presburger sentence and hence decidable.

*Consequences.* For the unknot, apply this to the three explicit classes of 3.1. For general $L$, the representatives form a finite union of classes by 3.1. That gives an algorithm for each $L$, though not one uniform in $L$. $\square$

*Remark.* Step 2 can also be cited from Ladra and Silva, *The generalized conjugacy problem for virtually free groups*, Forum Math. 23 (2011). Their theorem alone would not handle the exponent-sum coordinate, because $B_3$ is not virtually free. Step 3 is what handles it.

### 4. Mapping degrees in dimension 3 (baseline; PROVED, known)

- **(a) Finite fundamental group.** Let $N=S^3/G$ be a closed spherical 3-manifold, which is the case $\pi_1N$ finite (by geometrisation). Two maps inducing the same homomorphism $\phi:\pi_1M\to G$ up to conjugacy agree on the 2-skeleton up to homotopy, because $\pi_2N=0$. They then differ on the top cell by an element of $\pi_3N\cong\mathbb Z$, generated by the covering $S^3\to N$ of degree $\lvert G\rvert$. Every $\phi$ is realised, since the obstructions lie in $\pi_2N=0$. Hence $D(M,N)=\bigcup_{\phi}(d_\phi+\lvert G\rvert\mathbb Z)$ over the finite set $\mathrm{Hom}(\pi_1M,G)/G$, which is computable. This is the classical picture of Hayat-Legrand, Wang and Zieschang, and of Duan and Wang (*The degrees of maps between manifolds*, Math. Z. 2004).
- **(b) Positive simplicial volume.** If $\lVert N\rVert>0$ (for example, $N$ hyperbolic), then $\lvert\deg\rvert\le\lVert M\rVert/\lVert N\rVert$ (Gromov), so $D(M,N)$ is finite. Derbez and Wang (AGT 2009) and Derbez–Liu–Sun–Wang extend finiteness to graph manifolds with nontrivial JSJ decomposition, via Seifert volume.

**Contrast with OneAsphericalNineManifoldRealizesAllMappingDegreeSets.** In dimension 9 a single aspherical target realises every c.e. set containing 0. In dimension 3, every target in (a) or (b) gives a computable degree set: in case (a) it is periodic, and in case (b) it is finite. Uniform computability for all 3-manifold pairs is Question 3. It was **not** proved here: the remaining geometries Nil, $\mathbb E^3$, $\mathbb H^2\times\mathbb R$ and $S^2\times\mathbb R$ give infinite, non-periodic sets such as squares (the Nil self-degree sets in Sun–Wang–Wu–Zheng, *Self-mapping degrees of 3-manifolds*, Osaka J. Math. 2012). The hyperbolic case needs an algorithm for the finite set, not only a bound.

## What is new relative to the sources

1. Theorem 1. Closest known result: Birman–Menasco V on unlink representatives. Ours is a self-contained group-theoretic proof of the fixed-index consequence (Hopfian property plus Artin faithfulness). The statement is likely folklore, so no novelty is claimed for it.
2. Theorem 2. Closest known result: the repository note IdentityAndGroupProblemsAreUndecidableInFourStrandBraids, which proves the identity problem at four strands. What is new is the reformulation as a link-realisation problem for braid semigroups, the exact strand threshold 3/4 for it, and the coset version.
3. Theorem 3. Closest known results: Gray–Nyberg-Brodda (rational subset membership in $B_3$) and Ladra–Silva (generalized conjugacy in virtually free groups). New here: deciding whether a rational subset of $B_3$ meets a conjugacy class, by handling the central exponent through Parikh's theorem, and hence decidability of $\mathrm{Real}_3(L)$ for all $L$ via Birman–Menasco III.
4. Section 4. Known (Gromov; Duan–Wang; Hayat-Legrand–Wang–Zieschang; Derbez–Wang). Included only as the contrast baseline.

## Enumeration-only data

None. No computation was used.

## Open questions

1. **$\mathrm{Real}_4(\text{unknot})$.** Is it undecidable to tell whether some nonempty product of given 4-braids closes to the unknot? Rigidity fails here: the set of 4-braids closing to the unknot is infinite and spans infinitely many conjugacy classes (exchange moves). The natural attempt, the products $s\,\sigma_1\sigma_2\sigma_3$ with $s$ in the pure semigroup of Theorem 2, does not work directly. For example, $\sigma_1\sigma_2\sigma_3^{-1}$ closes to the unknot, yet it equals $s\,\sigma_1\sigma_2\sigma_3$ with $s=\sigma_1\sigma_2\sigma_3^{-2}\sigma_2^{-1}\sigma_1^{-1}\ne1$. What is missing is a 4-strand analogue of Theorem 1 for knots: a fixed $\delta$ and a pure subgroup $P$ such that $\widehat{s\delta}$ is the unknot iff $s=1$, for all $s\in P$. A Scharlemann-type band-sum theorem might supply it.
2. **The stabilised variant.** Is $\mathrm{Real}_n(U_r)$ undecidable for $r<n$ (say $n=5$, $r=4$)? Here the target set of braids is infinite.
3. Is $D(M,N)$ computable, uniformly in the pair, for all closed orientable 3-manifolds? This would make the dimension contrast with OneAsphericalNineManifoldRealizesAllMappingDegreeSets sharp. The missing cases are an algorithm for the finite sets when $N$ is hyperbolic, and the Seifert geometries Nil, $\mathbb E^3$ and $\mathbb H^2\times\mathbb R$, where the sets are values of explicit polynomials.
4. **Invariant-based questions.** Is "some element of $S^+(\Sigma)$ has closure with vanishing multivariable Alexander polynomial" undecidable for pure 4-braids? The same question can be asked for closures that are split links. Theorem 2 covers only the totally split case.

## Credits

- E. Artin: faithfulness of the Artin representation.
- J. Birman: closed-braid complement presentation.
- J. Birman and W. Menasco: Studying links via closed braids III, and V.
- R. Gray and C.-F. Nyberg-Brodda: arXiv 2409.11335.
- M. Ladra and P. V. Silva: generalized conjugacy problem in virtually free groups.
- R. Parikh: semilinearity of context-free languages.
- D. Muller and P. Schupp: context-free groups.
- I. Kazachkov: arXiv 2611.37215, via the repository notes IdentityAndGroupProblemsAreUndecidableInFourStrandBraids and ArtinSubgroupMembershipIsDecidableExactlyForCoherentGroups.
- T. Koberda: Dehn twist embedding, used in those notes.
- M. Gromov: simplicial volume.
- H. Duan and S. Wang; C. Hayat-Legrand, S. Wang and H. Zieschang; P. Derbez and S. Wang; H. Sun, S. Wang, J. Wu and H. Zheng: mapping degrees of 3-manifolds.
- C. Kassel and V. Turaev: *Braid Groups*.
