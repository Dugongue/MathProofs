# Reading a determinant from a flag on the endomorphism space

Let $k$ be an explicitly presented finite field of arbitrary characteristic. Given two based $n$-spaces $X,X'$ over $k$, suppose a comparison acts by an unknown $g:X\to X'$ and conjugation by $g$ carries a given complete flag on $\operatorname{End}(X)$ to a given complete flag on $\operatorname{End}(X')$.

**Theorem 1.** There is a deterministic polynomial-size system of named vector spaces, linear and bilinear maps and marked vectors over $k$ that retains exactly these comparisons and forces the multiplier $\det g$ on a based line. It is constructible in deterministic time polynomial in $n$ and the field description length. In particular there is no factorization assumption. It does not require a flag on $X$.

The system uses $g$ itself. Conjugation alone loses scalar multiples of $g$. The flags are on the **whole** endomorphism spaces and are part of the hypothesis. For transporters already respecting them, the scalar can be used inside an ordinary tensor comparison, with no search for any transporter. In particular one can prescribe the three determinants for tensors having intrinsic endomorphism flags on all three modes by a single ordinary three-tensor decision over the same field.

**Theorem 2.** Suppose an ordinary tensor comparison is written
$$
 hA(v)=B(fv)g,\qquad A:V\longrightarrow\operatorname{Hom}_k(X,Y),\quad
 \dim X=\dim Y=n.
$$
Suppose $f$ must preserve a given complete flag between the label spaces. For adapted bases let $A_i,B_i$ be the slices. If $A_1$ is invertible and the matrices $A_1^{-1}A_i$ generate $\operatorname{End}(X)$ as a unital algebra, arbitrary prescriptions on the three determinants reduce deterministically to **one ordinary three-tensor decision over $k$**. The hypothesis on the source is testable by linear algebra. The same conclusion holds without markings if an intrinsic flag can be recovered in deterministic polynomial time.

The common ordered automorphism group in Theorem 2 is just simultaneous scalars on $X,Y$. Thus when $\gcd(n,|k|-1)>1$ this family systematically misses the correction hypothesis of the earlier [one-flag reduction](../DeterminantsAndTensorCancellation/OneFlag.md). Here the determinant of $g$ is read directly. This addresses a restriction of [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/pdf/2306.03135#page=10). It leaves the unrestricted reverse reduction open.

## 1. Arithmetic with families of spaces

Throughout, left and right data stand for the source and target of a comparison. Use a finite étale $k$-algebra $K$ presented by a multiplication table. It is a product of finite separable extensions. Its geometric points are the embeddings of its factors into an algebraic closure. We work over $K$ with finite free modules, with a matching algebra $K'$ on the right and an unknown algebra isomorphism $\theta:K\to K'$. All arguments on geometric points serve to prove identities. They require no enumeration of these points.

**Arithmetic.** A zero test for an element of $K$ splits it into the two factors on which the element is zero and invertible. Indeed take the kernel and image of multiplication, complementary ideals, and project the unit to them. Thus Gaussian elimination works by splitting at troublesome pivots. Each splitting refinement has at most $\dim_k K$ nonzero parts. Where a rank is constant, bases calculated on the parts glue by taking their componentwise union in the same positions. These auxiliary pivot partitions need never be respected by the comparison. In contrast, intrinsic ranks, and choices such as the first index exhibiting a nonzero restriction, can be used to partition both sides and match the resulting idempotents. Mismatched dimensions in such corresponding parts imply infeasibility. One can refine over the two sides independently because the intrinsic tests are invariant at corresponding geometric points.

We will also use a free étale extension $L/K$ of rank $t$, still finite étale over $k$. For $u\in L$ its norm to $K$ is the determinant of its known multiplication matrix over $K$. The norm will only be applied algorithmically to **known** elements. For an idempotent in $L$ one can find the number of points it selects over each base point by computing the rank over $K$ of its multiplication matrix. This uses integer ranks, even in small characteristic.

**Named spaces.** A $\theta$-semilinear comparison of modules in chosen bases has the form $g(x)=G\theta(x)$, with $\theta$ acting on the coordinates. The relative determinant means $\det_{K'} G$. A line over $K$ has a comparison $x\mapsto u\theta(x)$ for $u\in K'^\times$. We call $u$ the multiplier. These are ordinary $k$-linear comparisons of the underlying spaces. Mark the algebra product for $\theta$ and mark module actions for semilinearity. Products of line multipliers are forced by a bilinear multiplication into a new line. Use product equal to the unit line for inversion. The unit line can be $K$ itself with its map $\theta$. A prescribed map between lines, sending $1$ to a specified unit on either side, inserts the ratio $c'/\theta(c)$ of two specified units. A line can be extended to $L$ by tensor product, and a line over $L$ can be required to have multiplier equal to one pulled up from $K$ by the inclusion of the two based lines. This last step is used only when the equality is required or when descent has already been proved.

All required tensor products are obtained by marking their universal bilinear maps. Inclusions and quotient arrows give the induced maps on invariant subspaces and quotients. For example, the conjugation action on $\operatorname{End}_K(X)$ is imposed by the evaluation map to $X$. On a full flag the induced maps of consecutive quotients supply the diagonal line multipliers. On an intrinsic partition by idempotents, mark those idempotents and use the projection arrows to split and recombine lines and modules. The universal properties show both that all prescribed induced maps are forced and that every original comparison respecting the data extends to those maps.

## 2. A determinant ratio for a spanning list

Consider two $m$-spaces $U,Z$ over $K$ and a list $C_i:U\to Z$ spanning the entire module of such maps. Let $u,z$ be comparison maps on $U,Z$, with target data denoted by primes. Assume
$$
 z C_i u^{-1}=\sum_{j\le i} a_{ji} C'_j,\qquad
 a_{ii}=\alpha_i\in K'^\times .
$$
The lists may be redundant. We claim that from each list separately we can compute a unit $\gamma$ and intrinsic nonnegative integer ranks $r_i$ on its geometric points with
$$
 \frac{\det z}{\det u}
 =\frac{\gamma'}{\theta(\gamma)}\prod_i\alpha_i^{r_i},
 \qquad \sum_i r_i=m. \tag{1}
$$
Here and below exponents that vary over the base are read pointwise, and determinants of semilinear maps are relative.

Take the first nonzero arrow, say $C_i$, on each part. Put $r_i=\operatorname{rank} C_i$. The two comparisons carry kernel to kernel and image to image. Choose domain bases with a complement first and kernel last. Use the images of the complement basis followed by lifts of a cokernel basis on the output. In these adapted bases, the determinant on the image divided by the determinant on the complement quotient is $\alpha_i^{r_i}$. To return to the original bases multiply $\gamma$ on each side by the determinant of the output frame divided by that of the domain frame, starting with $\gamma=1$.

Pass to the kernel as new domain and cokernel as new output. Every map between them is a restriction followed by projection of some old map. Thus the new list still spans, all arrows through index $i$ have become zero, and the triangular relations still hold with the same diagonal. Continue to dimension zero, putting zero at all skipped indices. Block triangular determinants give (1) with the stated frame correction. This proof uses only linear algebra and also applies over any of the finite étale algebras in Section 1.

## 3. A recursion on the rank over the current algebra

We prove Theorem 1 over $K$ in the relative sense of Section 1, allowing the comparison $\theta$ on $K$ to be unknown. At the root $K=k$ and $\theta$ is the identity. Let $X$ be free of rank $n$. The given full flag has an adapted basis $T_1,\ldots,T_{n^2}$ of $\operatorname{End}_K(X)$. Thus
$$
 gT_i g^{-1}=\sum_{j\le i}a_{ji}T'_j,\qquad a_{ii}=\alpha_i\in K'^\times .
$$
The case $n=1$ is the given map of a line itself.

If a proper nonzero submodule $U$ of constant rank is intrinsically available and is carried to $U'$, recurse on $U$ and $X/U$. For this purpose intersect the original flag with the subalgebra preserving $U$ and project to the endomorphisms of $U$ or $X/U$. Both projections are onto and each jump has size at most one. Delete repetitions, partitioning by jump indices as needed. Products of the returned determinants, multiplied by the target-to-source ratio of frame determinants for adapted bases, give the required line. Partition first when different ranks occur on different base points.

For $n>1$ choose the first nonscalar $T_i=M$, partitioning if necessary. Since earlier matrices are scalar, for some $b\in K'$ we have
$$
 gM g^{-1}=\alpha_i M'+bI . \tag{2}
$$
We use the following alternatives to get a submodule or an étale extension.

* If $M$ is nonsemisimple, use the kernel of $P(M)$ for the squarefree part $P$ of its minimal polynomial, meaning the product of the distinct irreducible factors. On geometric points this kernel is the sum of the eigenspaces, hence nonzero and proper. Equation (2) respects it. Minimal polynomials are found by linear dependence. For the squarefree part of a degree-$d$ polynomial $f$, take $f/\gcd(f,f')$ and recursively include the distinct factors of $\gcd(f,f')$, taking a least common multiple. When the derivative is zero use a characteristic-root first. In that case the characteristic is at most $d$, and Frobenius inversion on the coefficients is linear algebra over the prime field. All tests here and below use the arithmetic in Section 1.
* If $M$ is semisimple, set $L=K[M]$ with its power basis, separating by degree $t$ of the minimal polynomial. It is finite étale with $t\ge2$. Compute the ranks of $X$ as an $L$-module on its different components. For example take the coordinate vectors of $X$ as $L$-generators, find the kernel of this presentation over $k$, and use its $k$-basis as a generating list of relations over $L$. Elimination over $L$ gives the ranks and bases on each part. Equation (2) preserves these ranks under the induced isomorphism of algebras. If the eigenspace multiplicities at a base point differ, take the sum of all eigenspaces of smallest multiplicity there, using the corresponding idempotent in $L$. This gives the required proper nonzero submodule over $K$.
* Otherwise $X$ is free of rank $m=n/t$ over $L$. The comparison on $L$ is the isomorphism $\sigma:L\to L'$ induced by conjugation, which extends $\theta$. Its relative determinant in the power bases is $\alpha_i^{t(t-1)/2}$ by (2). We may mark the action of $L$ on $X$, forcing this very comparison by faithfulness. No value of $b$ needs to be extracted.

The last case requires a way to descend a determinant, which we now give.

## 4. Descent through all eigenspaces at once

Choose an $L$-basis of $X$ and one on the target side. On geometric points over a fixed base point let $X_a$ be the eigenspace indexed by $a$, of dimension $m$, with the basis induced by this choice. Index corresponding target points by the same letters, using the unknown matching for the proof only. Write $d_a$ for the determinant of the induced map at $a$. We seek the multiplier
$$
 D=\prod_a d_a
$$
on a line over the base. The $d_a$ are multipliers of a single line over $L$ that we can obtain by recursion. Indeed project the full flag onto each diagonal block $\operatorname{End}(X_a)$, dropping repetitions. The projected flag is complete since the projection is onto. The construction is intrinsic under the matching. Over $L$ itself one implements this by extending $X$ from $K$ to $L$ and taking the eigenspace for the universal eigenvalue $M\in L$. Projection along the other eigenspaces is given by the polynomial idempotent for the corresponding linear factor of the separable minimal polynomial. The chosen $L$-basis projects to the requisite basis there. Recurse with rank $m$ over $L$.

For each ordered pair $(a,c)$ the list obtained by restricting $T_j$ to $X_a$ and projecting to $X_c$ spans $\operatorname{Hom}(X_a,X_c)$. It transforms by the original triangular relations. Work over $L\otimes_K L$ with the two universal eigenvalues and the indicated projections. Section 2 supplies a known unit $\gamma$ on the pair algebra and intrinsic integers $r_j(a,c)$ such that
$$
 \frac{d_c}{d_a}=
 \frac{\gamma'_{ac}}{\gamma_{ac}}\prod_j \alpha_j^{r_j(a,c)} .
$$
The sources on the right are read at the corresponding geometric points, so this notation includes transport of their coefficients. This holds also on the diagonal. For each $a$ multiply the equalities over all $c$. We get
$$
 D=d_a^t\,\frac{\Gamma'_a}{\Gamma_a}
       \prod_j \alpha_j^{R_j(a)},\qquad
 \Gamma_a=\prod_c\gamma_{ac},\qquad R_j(a)=\sum_c r_j(a,c). \tag{3}
$$
The units $\Gamma,\Gamma'$ are norms of explicit coefficients from the pair algebra to its first factor. For each $j$, obtain $R_j$ by grouping the values of $r_j$ with idempotents and counting their fiber ranks. These integers agree under every feasible matching. Compute the right side of (3) as a line over $L$, using the recursively returned line, the two known units, and the original diagonal lines extended from $K$ and powered on the corresponding parts. It is constant on every geometric fiber over $K'$. Hence it descends to a unique multiplier on a line over $K$, forced by the inclusion of based lines. Formula (3) avoids having to apply a norm operation directly to an unknown line multiplier.

Let $H$ be the frame from the chosen $L$-basis expanded in the power basis of $L$ to the original $K$-basis, with the same ordering convention on the target. The answer over $K$ is
$$
 \det g=\frac{\det H'}{\theta(\det H)}
          \,\alpha_i^{m t(t-1)/2}\,D .
$$
Indeed in these frames the map first applies $\sigma$ to $m$ coordinates, then applies an $L'$-linear map. The latter has relative determinant $D$ over $K'$ by the geometric direct sum decomposition. The former gives precisely the indicated power by (2), including the possible sign from a permutation of eigenspaces.

## 5. Size, construction and the tensor application

Measure a call by $n\dim_k K$. Splitting an intrinsic partition preserves the sum of the measures, as does passing to a subspace and quotient. Passing to $L$ leaves the measure unchanged, since its rank over $K$ is $t$ and the new module rank is $n/t$. Every substantive recursion step strictly drops the module rank along each branch. One can perform the preliminary partitions of each step in a single refinement, with at most $\dim_k K$ nonzero parts. Thus the total number of calls is polynomial in the original rank. The pair algebra in Section 4 has dimension $t^2\dim_k K$ and is used locally, with no recursive call on that algebra.

All arithmetic consists of finite-field operations, Gaussian elimination and univariate polynomial arithmetic of polynomial degree. All family dimensions stay polynomial. Every computed line uses the same base comparison on its algebra, or its forced extension or restriction. The system introduces only polynomially many spaces and maps of polynomial dimensions. If an intrinsic test disagrees, use an impossible system. Otherwise the identities show inductively that every original comparison respecting the flag admits all the auxiliary maps and forces the asserted determinant. This proves Theorem 1.

For Theorem 2 reject if $B_1$ is singular. Write $f$ in the adapted bases as an upper triangular matrix $(u_{ji})$ with diagonal $u_i$. Set $M_i=A_1^{-1}A_i$ and $M'_i=B_1^{-1}B_i$. Then
$$
 gM_i g^{-1}=u_1^{-1}\sum_{j\le i}u_{ji}M'_j,\qquad
 \det h=u_1^n\,\frac{\det B_1}{\det A_1}\det g .
$$
Order words in the indices by length and then lexicographically, starting with the empty word. Each word in the $M_i$ is conjugated to a nonzero scalar times the same word in the $M'_i$ plus earlier words. Hence the spans of prefixes are corresponding flags after deleting repetitions. They are complete in the full endomorphism space by the generation hypothesis. Reject if the ranks or jump indices disagree.

This flag can be constructed without listing all words. Retain a word when it increases the span, and append each possible letter only to retained words, processing candidates in the stated order. A discarded word is a combination of earlier words, so appending a letter gives a combination of words earlier than that extension. Induction by the word order permits every such extension to be skipped. At most $1+n^2\dim V$ words need testing.

Include the original tensor and flag conditions in the named system. The diagonal multipliers give $\det f$ after multiplying by the fixed ratio of the two adapted frame determinants. Theorem 1 reads $\det g$, and the formula above reads $\det h$. Prescribe the three outputs by vectors on the final lines. More generally products of powers with signed binary exponents can be imposed by successive squaring and multiplication. Pack the resulting bounded-order named system by [the balanced construction, Theorem 1(2)](../DeterminantCharacterReductions/Markers-v2.md) with all weights zero. This gives one ordinary three-tensor comparison and proves Theorem 2.

The same proof works with an intrinsic complete flag on the **matrix span** if the list of slices has dependencies. Apply it to the quotient of $V$ by the kernel of $A$, rejecting mismatched kernel dimensions. In the presence of a nonzero kernel any prescribed full label determinant can be achieved by modifying the map on the kernel alone.

## 6. An intrinsic example

For $n\ge 4$ and characteristic $p>3n$, let $J$ be the lower shift of size $n$. Consider, in arbitrary bases,
$$
 A(u,v,w)=uI+vE_{1n}+wJ .
$$
One can compare such a source to any target in the same format. We show how to recover three ordered coordinate axes intrinsically, including the invertible one first. This simple example illustrates the flag condition. Its small label dimension is not needed by Theorem 2.

The determinant polynomial is
$$
 P=u^n+(-1)^{n-1}v w^{n-1}.
$$
Its Hessian determinant is a nonzero constant times $u^{n-2}w^{2n-4}$ by expansion in the row indexed by $v$. Both polynomials are intrinsic up to nonzero scalars and linear changes of the three coordinates. The distinct multiplicities identify the forms $u,w$ up to independent scaling.

For explicit recovery compute the formal polynomials by interpolation over a grid of polynomial size and choose a point $x$ where the Hessian determinant is nonzero. Its degree is $3n-6<p$. Normalize its values along each line $x+t e_i$ by the value at $x$. The result is
$$
 (1+s_i t)^{n-2}(1+r_i t)^{2n-4},
 \qquad s_i=u(e_i)/u(x),\qquad r_i=w(e_i)/w(x).
$$
Separate the multiplicities by repeated gcds with the derivative. Since the degree is below $p$, each differentiation and gcd reduces every positive multiplicity by exactly one in the gcd. A missing factor means the corresponding coefficient is zero, and multiplicity $3n-6$ for one linear factor means the two coefficients coincide. This recovers both normalized forms. Subtract the unique multiple of the recovered $u^n$ making $P$ divisible by the recovered $w^{n-1}$, and divide to recover $v$ up to scaling. The ordered forms give the three dual coordinate axes in the label space, hence a complete flag starting at the $u$-axis. One may reject a target on which this construction fails.

The normalized matrices generate the full matrix algebra since $J^a E_{1n} J^b$ for $0\le a,b<n$ give all matrix units. Suppose now $4\mid n$. The intrinsic axes force $f$ to be diagonal for every ordinary automorphism. Write the scalings of $u,w$ as $c,d$. Then $gJg^{-1}=(d/c)J$, so $g$ is a diagonal progression times a unit commuting with $J$. Such a unit is a polynomial in $J$, by acting on its cyclic vector. Its determinant is an $n$-th power and the progression contributes $(d/c)^{n(n-1)/2}$. Therefore $\det g$ is always square.

Change bases simultaneously on $X$ and $Y$ by matrices of the same nonsquare determinant, keeping the label coordinates fixed. This gives ordinary equivalence with label determinant one and determinant ratio $\det h/\det g=1$. Every comparison still has nonsquare determinant on $X$, by the automorphism calculation. Thus even with both of those scalar tests satisfied there is no special-linear comparison.
