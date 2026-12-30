# Freeness for effective sums of surfaces

Let $R=\mathbb Z[\mathcal B]$ be the monoid ring of birational classes of smooth connected projective non-uniruled complex varieties with the [symmetric operations on maximal rationally connected bases](../MRCOperations/README.md). Denote the basis by $e_B$.

**Theorem.** A nonzero effective sum $a=\sum c_B e_B$, with all $c_B\ge0$, freely generates a normalized pre-lambda subring if and only if some $B$ with $c_B>0$ has dimension at least two.

By [the result on sums](../MRCSums/README.md) this is known when the greatest dimension is at least three. In dimensions at most one the symmetric series of an effective sum has a polynomial numerator and denominator a power of $1-t$, ruling out even algebraic independence of its positive coefficients. We prove freeness when the greatest dimension is two. The same conclusion holds for the negative of a free generator, since replacing the abstract free generator by its negative defines an involutive pre-lambda automorphism of the free ring.

## 1. Expanding the expressions

Use the [forest basis of the free normalized pre-lambda ring](../FreeSymmetricOperations/README.md). A tree is a leaf or a symmetric operation $\sigma^m$, $m\ge2$, on a nonempty forest. A forest represents a product of trees. Its expanded size $N$ counts the letters obtained by making $m$ copies at every symmetric node. We must prove linear independence of the evaluated forests, including the empty one. In a proposed finite relation take the greatest size $N$. By [the dimension filtration for sums, §1](../MRCSums/README.md), only the surface part of the input contributes to degree $2N$ and only expressions of that greatest size contribute. Thus we can assume the input consists of surfaces alone. The empty forest by itself is immediate.

Every term is a basis element with positive multiplicity. Indeed at each stage retain all copies of each term as separate entries of the sum, even when some represent equal birational classes. At a product node choose one term of each factor. At a symmetric node of order $m$ allocate the $m$ copies among the entries of the child sum. If the positive allocations are $n_1,\ldots,n_k$, take the product of the corresponding symmetric powers on those entries. This is precisely the series product rule for addition. Call an allocation **split** if $k>1$. Using separate entries is legitimate by that rule and avoids choosing a preferred presentation when different terms coincide.

All these terms are represented by quotients of products of the original smooth surface labels by permutation groups preserving those labels. Products use disjoint independent actions. An allocation of $n_j$ to an entry with action $H_j$ uses $H_j^{n_j}\rtimes\mathfrak S_{n_j}$ on the corresponding copies, independently for different entries. These actions are faithful. Permutations of surface factors have age at least one at nontrivial fixed points with no pseudoreflections. Consequently the quotients have canonical singularities, and even pluricanonical sections on smooth models are the invariant sections upstairs. In particular the models are non-uniruled since the surfaces have nonnegative Kodaira dimension. Thus taking the maximal rationally connected base does not change their birational classes.

If no node splits, the unlabelled permutation action is exactly the usual action of the original forest. Labelling may still differ across independent branches. A uniform assignment of any one input label to all leaves, with no split at any stage, always occurs. In general the group order of an expanded term is at most the order for the original unlabelled forest, strictly smaller if any node splits. This follows inductively from
$$
 \prod_{j=1}^k |H_j|^{n_j}n_j!\ \le\ |H|^m m!,
$$
where $H$ is the full child action and a split gives $\prod n_j!<m!$. The same reasoning applies after a fixed collection of bottom nodes has been contracted identically in all terms under consideration.

We will compare the terms within each forest by a finite lexicographic list of birational invariants. We show that any two extremal terms of different forests of size $N$ are different basis elements. This suffices even if one forest has several extremal terms. Among the forests of a proposed relation take the best attained invariant list. A basis element attaining it in one such forest cannot occur in another, since that would also be extremal there. Positivity prevents cancellation within its own forest.

## 2. Positive Kodaira dimension forces unsplit repetitions

First maximize the Kodaira dimension of the model. For a product it adds and for a symmetric power of order $m$ it multiplies by $m$ on the non-uniruled terms here. Indeed at even order $r$ the plurigenus of the symmetric power of a smooth model $D$ of dimension at least two is
$$
 P_r(\operatorname{Sym}^m D)=\binom{P_r(D)+m-1}{m},
$$
where the left side is taken on a smooth projective model. This follows by even pluricanonical descent as in [the plurigenus calculation](../IndependentSymmetricPowers/README.md). Taking growth at common sufficiently divisible multiples gives the assertion. Hence all remaining leaves have the same maximal Kodaira dimension $\kappa\in\{0,1,2\}$.

For $\kappa>0$ choose a common even order $r$ with all the remaining surface plurigenera at least two. Among the retained terms minimize $P_r$. At a product this requires minimizing on each factor. At a node of order $m$ let $u\ge2$ be the minimum for the child forest after the first comparison. The minimum for the node is $\binom{u+m-1}{m}$ and it requires one unsplit allocation to a minimizing entry. Indeed for a split the product $\prod_j\binom{u+n_j-1}{n_j}$ is strictly larger. Multiplying monomials in $u$ variables of the specified degrees surjects onto degree-$m$ monomials and is not injective since a single occurrence of a second variable can be placed in two different positive blocks. The binomial is strictly increasing in $u$. Thus every extremal expansion has no split, and every leaf minimizes $P_r$ among the allowed surface labels. Conversely uniform assignments of any such minimizing label attain the extremum. We next handle ties between these labels.

## 3. Surfaces of general type

Assume $\kappa=2$. For a surviving surface label $B$ let $Y_B$ be its canonical model. Use the invariant from [permutation quotients of canonical models, §§2–5](../GeneralTypeOperations/README.md). On the smooth locus take the direct limit of the algebras of global tangent endomorphisms over connected pointed finite étale covers. The primitive central idempotents form a set of size $r_B=1$ or $2$ with permutation image $H_B$, trivial or of order two.

For clarity, the same construction on a mixed term with expanded labels $B_i$ and action $G$ gives an intrinsic action on $\sum_i r_{B_i}$ letters of order
$$
 |G|\prod_i |H_{B_i}|.
$$
Indeed its canonical model is $(\prod_i Y_{B_i})/G$ by the discrepancy comparison of the cited proof applied separately to each factor. The product of smooth loci with the coincidence loci for equal labels removed maps to a smooth open of this quotient with complement of codimension at least two. Product covers are cofinal over the ordered open by purity and the finite-index subgroup argument. The absence of global vector fields on the covers of each canonical surface makes the limit algebra the product of the individual ones. Choosing a common stabilizing Galois cover for each repeated label gives independent internal actions and the literal block permutations of $G$. A nonidentity block permutation moves an idempotent since each block is nonempty. This proves the order formula and shows the full permutation action is intrinsic to the birational class.

Minimize the number of idempotents. This forces every $r_{B_i}$ to equal the smallest available $r_0$ because a uniform assignment attains $Nr_0$. Next maximize the order of the permutation image. The group $G$ is already the full forest action by §2, so this forces every $|H_{B_i}|$ to equal the largest available order among the labels still allowed. Again one uniform assignment realizes the bound. With $r_0\le2$, the size and order specify a single internal action $H_0$ up to permutation conjugacy.

Thus the cycle index of the intrinsic action is the forest cycle index $C_G$ under the substitution $x_j\mapsto C_{H_0}(x_j,x_{2j},\ldots)$. This is injective since the highest variable in the $j$-th image occurs with positive degree and is absent from earlier images. All extremal terms have the same internal substitution across the different forests. The [forest cycle-index theorem](../CycleIndexForests/README.md) therefore distinguishes them.

## 4. Properly elliptic surfaces

Assume $\kappa=1$. As in [the Iitaka fibration argument, §§1–3](../EllipticSurfaceOperations/README.md), take the smooth minimal surfaces with elliptic fibrations to curves $C_i$. The canonical ring in a common divisible order recovers the quotient of $\prod_i C_i$ by the label-preserving forest action $G$. The argument uses the exterior product of the ample bundles on the different curves and invariants under permutations of equal labels. Over the ordering extension of the function field of this base, the Albanese variety $A$ of the generic fibre becomes the product of the elliptic Jacobians of the individual coordinates. This abelian variety over the base function field $K$ is a birational invariant of the fibration. The extension from $\prod_i C_i$ has group $G$ because the generic stabilizer is trivial.

If all the remaining labels have nonconstant elliptic modulus, these Jacobians are pairwise geometrically nonisogenous by algebraic independence of the individual $j$-invariants on the product of the curves. The Galois action on the primitive central idempotents of $\operatorname{End}^0(A_{\bar K})$ recovers $G$ on the original letters.

Otherwise fix one complex elliptic curve $E$ occurring geometrically for a remaining constant-modulus label. Put $D=\operatorname{End}^0(E)$ and fix an embedding of this field into $\mathbb C$. Maximize the dimension of
$$
 W=\operatorname{Hom}(E_{\bar K},A_{\bar K})
       \otimes_{\mathbb Z}\mathbb Q\otimes_D\mathbb C .
$$
Each coordinate contributes one precisely if it is geometrically isogenous to $E$, and zero otherwise. A variable modulus cannot occur in this constant isogeny class since finite subgroups of the constant elliptic curve are defined over the constants. Thus the maximum is $N$, attained by a uniform choice. It forces all coordinates to be constant-modulus Jacobians geometrically isogenous to $E$.

For such a label $B_i$ let $s_i$ be the order of the cyclic image defining its Jacobian twist of a constant elliptic curve $E_i$ over $\mathbb C(C_i)$. The action on the one-dimensional space obtained from $\operatorname{Hom}^0(E,E_i)$ is a faithful scalar character since postcomposition by a nonidentity automorphism cannot fix an isogeny. The image on $W$ has order
$$
 |G|\prod_i s_i .
$$
In fact the product of the individual connected splitting covers of the curves is integral. The independent deck transformations and the permutations of identical factors account for the full degree over $K$. Choose identical splitting maps and isogenies for repeated labels. This gives the asserted monomial representation with independent scalars.

Maximize this finite image order. Since $G$ is fixed within the unsplit forest, the maximum forces all $s_i$ to have the same largest available value $s$. Averaging eigenvalue monomials over the resulting image gives $C_G$ under the substitution
$$
 x_j\longmapsto\frac1s\sum_{\zeta\in\mu_s}
                         \prod_{\lambda^j=\zeta}y_\lambda .
$$
Each image contains a variable indexed by a primitive $(sj)$-th root of unity absent from all earlier images. Thus this common substitution is injective, separating the forests even when the underlying constant elliptic curves are only isogenous.

## 5. Kodaira dimension zero and bottom nodes

Suppose $\kappa=0$. Replace the selected surfaces by their minimal models $S$, of K3, Enriques, abelian or bielliptic type. In the original forest call a symmetric node whose child is exactly a single leaf a bottom node. In an expanded term a bottom allocation of $m$ into parts $n_j$ is replaced by one letter for each part, represented by $H_{n_j}(S_j)=\operatorname{Hilb}^{n_j}(S_j)$ with the selected label, including $H_1(S)=S$. Original leaves outside bottom nodes retain type one. Apply these replacements in every repeated copy. Denote the residual group acting on the resulting letters by $G'$.

Every term now has a model $Z=(\prod_i H_{a_i}(S_i))/G'$ with torsion rational canonical class and terminal singularities. Indeed the Hilbert–Chow maps are crepant. A surviving block permutation cannot move just two type-one letters and fix everything else. To do so it would have to exchange two copies of a child reduced to a single type-one letter. A bottom node of order at least two cannot yield a single type-one letter, even with a split. A surviving child with that property would therefore have been an original single leaf. Its parent would already have been removed. This proves the claim recursively, and the age of a cycle of length $l$ on type $a$ is $a(l-1)$.

Use the finite étale splitting covers from [the torsion surface argument, §§2–4](../TorsionSurfaceOperations/README.md). The relevant data for a letter are
$$
\begin{array}{c|c|c}
\text{label}&\text{torus dimension}&\text{nonflat dimension}\\ \hline
\text{K3 or Enriques}&0&2a\\
\text{abelian},\ a=1&2&-\\
\text{abelian},\ a>1&2&2a-2\\
\text{bielliptic},\ a=1&2&-\\
\text{bielliptic},\ a>1&1&2a-1 .
\end{array}
$$
A dash means no nonflat factor. The total torus dimension, nonflat projectors with their ranks, and simultaneous group image on those projectors and the space $V$ of holomorphic one-forms of the split cover are intrinsic under birationality in this class of presentations. To recall why, a birational identification of terminal models with torsion canonical class is an isomorphism in codimension one by comparing the divisors of a generating pluricanonical section on a common resolution. Choose identical Galois splitting covers for repeated letters. The compositum of the two Galois covering fields gives a common group surjecting onto both deck groups. On each side the normalization in the compositum is finite étale over the smooth product of splitting covers by purity. These two normalizations agree in codimension one. Further connected finite étale covers of a split product change only the torus by isogeny. Consequently the spaces of one-forms, vector fields and tangent endomorphisms are identified equivariantly. The primitive central projectors in the tangent endomorphism algebra acting trivially on global vector fields are exactly the nonflat factors. This reasoning permits different labels on different orbits and identifies the two actions through the same common group.

Minimize total torus dimension. If K3 or Enriques labels are available, the minimum is zero and forces only these labels. Then minimize the total number of nonflat factors. Each bottom occurrence contributes the number of positive parts in its allocation. Each original leaf outside these occurrences contributes one. Hence every bottom allocation must be unsplit. A uniform assignment attains both minima.

If only abelian or bielliptic labels occur, every original leaf outside a bottom occurrence contributes two to the torus dimension. With bielliptic labels available, each bottom occurrence contributes at least one, with equality precisely for an unsplit bielliptic block. Without them the minimum per bottom occurrence is two, again requiring an unsplit block. The sum of these minima is attained simultaneously, including when a higher node repeats an entire child. Thus in every case the collapsed set of letters with their sizes $a_i$ is the one obtained by replacing the original bottom occurrences by single letters of their indicated sizes.

## 6. Ties at the higher nodes in Kodaira dimension zero

Let $G_0$ be the full unlabelled action of that collapsed forest. We have $|G'|\le |G_0|$, strictly if any surviving node splits, by the order argument of §1. Let $\Gamma$ be the simultaneous image on the nonflat projectors and $V$ from §5.

When only K3 and Enriques labels survive, every letter has a nonflat projector, and $V=0$. The image has order $|G'|$ because deck transformations fix the single nonflat projector belonging to their letter. Maximizing this order eliminates all higher splits. Projector ranks $2a_i$ recover the types.

In the remaining cases every letter of type greater than one has a unique nonflat projector, and its deck transformations act trivially on its one-forms by the splitting table and descent in the cited torsion surface argument. A type-one letter has two one-forms. For an abelian letter the deck action is trivial, and for a bielliptic letter use its canonical cover whose cyclic deck group of order $r_i$ acts trivially on one line and faithfully on the other. Set $r_i=1$ for abelian letters of type one. Then
$$
 |\Gamma|=|G'|\prod_{i:a_i=1} r_i.
$$
Indeed all the visible deck scalars occur independently, and a nontrivial permutation of letters cannot act trivially on the combined data. Moving a higher type moves its projector, and moving a type-one letter moves its one-form summand.

Maximize $|\Gamma|$. The upper bound is $|G_0|$ times the largest available type-one order raised to the number of type-one letters. It is attained by leaving all higher allocations unsplit, choosing the same permitted minimizing label at every bottom occurrence, and using a single label of maximal order on type-one letters. These choices are consistent in repeated copies since the distinction between a bottom occurrence and an outside leaf is a property of the original forest position. Thus all higher allocations must be unsplit. If bielliptic labels are available every outside leaf is now bielliptic. Otherwise all letters are abelian.

We recover the joint cycle data as follows. For higher types the ranks of the nonflat projectors determine $a_i$ by the table with the surviving choices. In the all-abelian case $V$ consists of two copies of the permutation representation on all letters. Half its character minus the character on the higher letters gives the type-one permutation character. In the bielliptic case take the common fixed subspace of the elements of $\Gamma$ fixing all nonflat projectors and acting with rank-one difference from the identity on $V$. This subspace is one permutation copy on all letters. Indeed moving type-one letters moves both their invariant lines and their extra lines, hence gives difference of rank at least two. The independent deck scalars on the extra lines have rank-one differences and remove exactly those lines. Subtract the higher-letter character as before. The description also applies when there are no outside leaves.

Fixed counts of all powers of each group element determine cycle counts separately for every type by divisor subtraction. The same group acts on all types, so we can average the joint cycle monomial over the group. This gives the cycle index of $G_0$ retaining each letter type, because the group maps onto the permutation image with equal-sized fibres. Equivalently one may average over the common comparing group of §5. Expanding each type $a$ back to its internal symmetric action substitutes
$$
 x_{a,j}\longmapsto C_{\mathfrak S_a}(x_j,x_{2j},\ldots,x_{aj})
$$
for cycles of length $j$ on that type. This recovers the original unlabelled forest cycle index and hence the forest.

In each Kodaira dimension the extremal terms therefore separate different forests, regardless of ties within the selected labels. The positivity argument of §1 proves the theorem. By [the maximal rationally connected base measure](../MRCOperations/README.md), any lift of such a free generator to the Grothendieck ring, before or after reduction modulo the affine line, is also free.
