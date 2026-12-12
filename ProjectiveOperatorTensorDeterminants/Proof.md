# Special-linear tensor isomorphism from projective endomorphisms

**Scope.** This is a written argument over a fixed finite field $k=\mathbb F_q$. The algorithms are deterministic and polynomial in the explicit input size. There is no assumption that a generator of a finite field's multiplicative group is known. The unrestricted [Chen–Grochow–Qiao–Tang–Zhang question 1.9](https://arxiv.org/abs/2306.03135) remains open.

The strongest application to balanced cubes is **Theorem 4 in Section 7**. For every sufficiently large dimension there are strongly rigid cubes on which every nonzero rational contraction in any mode has rank within a constant of full rank. We give a polynomial-time test accepting these cubes and a constructive prescribed-determinant algorithm on every accepted source. This works even when $q-1$ divides the dimension. Section 7 can be read independently after Section 1.

The other results concern projective matrix lines.

* A matched projective basis of the **matrix algebra** on an $n$-dimensional space admits a cover of its possible conjugators by at most $n^2$ explicitly computable cosets of commutative groups. A basis of lines in the underlying vector space is unnecessary.
* With such data in two tensor modes and polynomially many candidate matchings, prescribed determinants are decidable in polynomial time, with no tensor-isomorphism oracle. All three determinants are imposed on the same transporter. With arbitrary permutations of polynomial-size covariant sets there is a separate polynomial-time Turing reduction.
* A family specified solely by the input entries supplies these data on a quotient from one orbit of slice directions. A separate determinant formula handles arbitrary off-diagonal terms. The other two spaces can contain blocks of unbounded dimension. An explicit infinite example has no nonzero finite spectral point in any two-direction test, even after matrix blow-ups.

The point of the first result is that the scalars attached to images of matrices can be hard to choose individually. We only extract those combinations of scalars that control commutation of the underlying linear maps.

## 1. Arithmetic used below

We work with explicitly presented finite fields. When a list of matrices is given over an extension $E/k$, its degree $d$ is polynomially bounded. A common field for a fixed number of such lists has polynomial degree. We use deterministic polynomial-time finite-field arithmetic, factoring in fixed characteristic and the usual finite-field construction and embedding algorithms. For background see [Lenstra](https://pub.math.leidenuniv.nl/~lenstrahw/PUBLICATIONS/1991b/art.pdf) and [Shoup](https://www.shoup.net/papers/detirred.pdf).

Here is a useful precise version of the multiplicative calculation. For unknowns in $E^\times$ consider equations

$$
 \prod_j z_j^{a_{ij}}=b_i,\qquad b_i\in E^\times .
$$

The exponents are binary integers. Set $Q=|E|-1$. Unimodular row and column operations on the exponent matrix act by products of powers on constants and by invertible monomial substitutions on unknowns. Use polynomial-time [Smith form with multipliers](https://doi.org/10.1137/0208040). A nonzero diagonal entry $a$ gives the test $b^{Q/\gcd(a,Q)}=1$ and a zero row requires $b=1$.

We also need the image of a specified monomial $u$ on a nonempty solution set. In diagonal coordinates write $u=\prod_j y_j^{v_j}$, and take $a_j=0,b_j=1$ for free variables. Let

$$
 h=\mathop{\rm lcm}_j\frac{\gcd(a_j,Q)}{\gcd(a_j,Q,v_j)}.
$$

The image of the homogeneous kernel under $u$ has order $h$ by cyclicity. For each $j$ solve $s_j a_j\equiv h v_j\pmod Q$ by the Euclidean algorithm. The possible values of $u$ are precisely the $E$-roots of

$$
 Z^h=\prod_j b_j^{s_j}.
$$

Indeed one value exists, and multiplying it by the unique subgroup of order $h$ gives every value. We only factor this polynomial when $h$ is polynomially bounded. When $h=1$ the formula evaluates the forced value directly. This avoids extracting arbitrary high-degree roots. No discrete logarithm or integer factorization is used.

## 2. A cover for projective matrix matches

Put $M=\operatorname{End}_k(W)$, with $\dim W=n$. Write $M_E=M\otimes_k E$. An ordered projective matrix basis is a list of $n^2$ lines in $M_E$ whose representatives form an $E$-basis. The lines need not be rational individually. We are given two such bases, represented by $A_i,B_i$, using independent source and target copies of $W$. We want to cover the $k$-linear isomorphisms $P$ satisfying

$$
 P A_i P^{-1}=z_i B_i,\qquad z_i\in E^\times. \tag{1}
$$

One may also require that a fixed set of orthogonal block projections be sent to prescribed block projections. In particular one can work on $W=X\oplus Y$ and force block diagonal maps.

**Theorem 1.** In polynomial time one can construct at most $n^2$ sets $P_0 D^\times$, where $P_0$ is an explicit rational isomorphism and $D\subset M$ is an explicit commutative semisimple $k$-algebra containing the identity. Every solution of (1) lies in the union. With block projections, $P_0$ respects the blocks and $D$ preserves them. Each $D$ splits over $\mathbb F_{q^{d(q-1)}}$. The sets are allowed to be supersets. Exact matching conditions can be imposed again by monomial equations.

### 2.1 Compute the possible conjugation actions

Express multiplication in the two bases. For structure constants $a_{ij}^l,b_{ij}^l$ the equations are

$$
 a_{ij}^l z_l=b_{ij}^l z_i z_j .
$$

Discard double zeros and reject mismatched supports. Also express the $q$-power Frobenius on matrix entries in each basis. If its two coefficient arrays are $u_i^l,v_i^l$, impose

$$
 u_i^l z_l=v_i^l z_i^q .
$$

For prescribed projections, equality of the coordinates of their images gives further monomial equations. These equations are exact. The resulting diagonal-in-the-chosen-bases map is an invertible multiplicative map, hence unital, and it descends to $k$ by Frobenius compatibility. Every $k$-algebra isomorphism of full matrix algebras is conjugation by a $k$-linear map, unique up to scalar. For example, apply the images of the matrix units $E_{i1}$ to a nonzero vector in the range of the transformed idempotent $E_{11}$.

Test consistency as in Section 1. If consistent, the solution set is a coset of an abelian group $H$ of diagonal automorphisms of the source. The group is defined by the homogeneous multiplicative system. It has exponent dividing $Q$ and order prime to the characteristic. There is no need to list its elements or produce even one solution to the inhomogeneous system.

### 2.2 Locate the noncommuting part

Conceptually choose rational lifts $U_a$ of $a\in H$. As $H$ is abelian, their commutators are scalars. Define

$$
 \beta(a,b)I=U_a U_b U_a^{-1}U_b^{-1},
 \qquad R=\{a\in H\mid \beta(a,b)=1\text{ for all }b\in H\}.
$$

Scalar commutators give an alternating bicharacter independent of the choices. The matrices $U_b$ are eigenvectors under conjugation by $H$, with characters $\beta(-,b)$. Different cosets of $R$ yield different characters, so

$$
 [H:R]\le \dim M=n^2. \tag{2}
$$

We must find this quotient's effect *without* the lifts. Compute $C=M^H$ by taking the span over $E$ of the basis vectors for which the homogeneous coordinate character is trivial on $H$, then descending to $k$. Triviality is the image-order-one test in Section 1. Descent here and below is just solving linear equations on matrix entries restricted to $k$. Take the commutant $C'$ by linear algebra.

The key identity is

$$
 C'=\operatorname{span}_k\{U_b:b\in H\}. \tag{3}
$$

In fact the full preimage of $H$ in $\mathrm{GL}(W)$ has order $(q-1)|H|$ prime to the characteristic. Its image algebra is semisimple by Maschke, its commutant is $C$, and the double centralizer theorem gives (3). Equivalently decompose the module into isotypic summands over the simple factors of that image algebra and take the commutant twice.

Let $J$ consist of the basis indices occurring with nonzero coefficient somewhere in $C'_E$. Then $R$ is exactly the subgroup of $H$ fixing all coordinates in $J$. Indeed fixing those coordinates is equivalent to acting trivially on $C'$, which by (3) is equivalent to commuting with every lift. This computation uses the *support* of the commutant, even when several basis vectors afford the same character.

### 2.3 Branch only on the quotient

Process $j\in J$ in order, adjoining a value for $z_j$ at each step. For each surviving partial assignment Section 1 computes the possible next values. The number of distinct viable prefixes at any level is at most $[H:R]$, because the image on all of $J$ is one coset of $H/R$. In particular the root polynomials that are factored have degree at most $n^2$. There are no infeasible prefixes retained. At the end every nonempty branch is a coset of $R$.

For such a branch compute $C_R=M^R$ by the same coordinate test, adding the homogeneous constraints from $J$. On every basis vector in $(C_R)_E$ the inhomogeneous coefficient is now forced, so Section 1 computes the common restriction $\alpha:C_R\to M_{\rm target}$ of the algebra isomorphisms in the branch. It is defined over $k$. The block projections, if imposed, belong to $C_R$.

Solve the linear equations over $k$

$$
 Lc=\alpha(c)L\quad(c\in C_R).
$$

The solution space is $P_*D$ for some invertible solution $P_*$, because the branch is nonempty, where $D=(C_R)'$. Applying (3) to $R$ shows that $D$ is the span of mutually commuting lifts. It is commutative semisimple. Every lift $U$ satisfies $U^Q=cI$ for some $c\in k^\times$, so its eigenvalues $\lambda$ satisfy $\lambda^{q^d}=c\lambda$ and $\lambda^{q^{d(q-1)}}=\lambda$. The polynomial $X^Q-c$ is separable. All the lifts therefore diagonalize simultaneously over the field asserted in the theorem.

For explicit recovery of $P_0$, split $D$ over $k$ as a product of fields. This can be done by finding primitive idempotents using the subalgebra fixed by the $q$-power map, a product of copies of $k$, and separating them by a basis and the $q$ possible eigenvalues. For each primitive idempotent $e$ select a solution $L_e$ with $L_e e\ne0$, by scanning a linear basis. Then $P_0=\sum_e L_e e$ is invertible. In the unknown identification with $P_*D$ this has selected a nonzero element of each field. All original solutions in this branch belong to $P_0D^\times$. This proves Theorem 1.

The distinction between $C$ and $C'$ matters. For example conjugation on two-by-two matrices by the diagonal matrix with entries $1,-1$ and by the swap matrix commutes, whereas the two lifts anticommute in odd characteristic. The four matrices consisting of the identity, the two lifts and their product give a projective basis. The diagonal automorphisms in this basis form exactly the four conjugations since both generators square to one. Here $C=kI$, $C'=M$, and (2) is sharp.

## 3. The reduction for two tensor modes

Use the convention $A:V\to\operatorname{Hom}(X,Y)$ and

$$
 B(fv)=hA(v)g^{-1}. \tag{4}
$$

All three determinants are prescribed in $k^\times$. Passing between a dual mode and a covariant mode inverts the corresponding determinant, leaving the special-linear question unchanged. We allow kernels in the label map.

**Theorem 2.** Suppose a deterministic polynomial-time procedure produces polynomially many candidate matches. A candidate consists of corresponding projective matrix bases on $X$ and on $Y$, or one such correspondence on $X\oplus Y$ with the two projections prescribed. Their entries lie in a common explicitly given extension of polynomial degree. Suppose every transporter respects at least one candidate by conjugation. Then the three prescribed determinants in (4) are decidable in deterministic polynomial time, and the full set of attainable triples is computable. In particular this gives a same-field many-one reduction to ordinary TI on this class.

There is no requirement that a candidate be feasible. The hypothesis must be established from the inputs, and Section 5 does this for an explicit family.

Apply Theorem 1 separately on the two spaces and take products of their lists, or apply it once on their direct sum. In each branch we can use

$$
 g=g_0 c_X,\qquad h=h_0 c_Y
$$

where the corrections are units of commutative semisimple algebras, or restrictions of the same such unit. Work in the splitting field from Theorem 1. A common eigenbasis is found by successively splitting along the eigenspaces of a basis of each commutative algebra. Equal characters of the algebra have a common scalar variable. Over the splitting field every choice of nonzero variables gives a unit, since the split algebra is a product of fields of degree one. For rationality impose $u_{\sigma(i)}=u_i^q$ on the primitive idempotents, where $\sigma$ is their Frobenius permutation. This is sufficient even if the bases of the eigenspaces are not themselves Frobenius permuted. The determinants of the corrections are products of these variables raised to their eigenspace dimensions.

Pull $B$ back by $h_0^{-1}$ on the left and $g_0$ on the right. The remaining matrix-coordinate action is diagonal with entries $s_i$ that are ratios of correction variables. To give the exact test for $f$, choose independent columns in each label space extending its kernel basis to a basis, ordering the complement first. If ranks differ reject this branch. Denote the resulting full-column-rank matrices of images of the complements by $U,U'$ in the common matrix coordinates. For rank $r>0$ pick $r$ rows $I$ making $U_I$ invertible. Require $U'_I$ invertible, as row scaling preserves that minor's nonvanishing. The needed equality is

$$
 \operatorname{diag}(s) U=U' F .
$$

The induced quotient map and the remaining constraints are

$$
 F=(U'_I)^{-1}\operatorname{diag}(s_I)U_I,\qquad
 \operatorname{diag}(s) UU_I^{-1}=U'(U'_I)^{-1}\operatorname{diag}(s_I).
$$

The latter equations are entrywise monomial comparisons with zero checks. Also

$$
 \det F=\frac{\det U_I}{\det U'_I}\prod_{i\in I}s_i.
$$

This quotient map descends to $k$ by uniqueness, since we chose rational label complements and the underlying corrected matrix action is rational. When the label map is injective include the determinant of the target label basis divided by that of the source basis to compare $\det f$ in the original coordinates. Otherwise any determinant can be attained by a choice of invertible map on the kernel. At rank zero the whole label map is free. Section 1 now decides all the constraints at once.

Although the covers may be too large, the test explicitly enforces (4), so they introduce no false positive. For the reverse implication take the candidate respected by the actual transporter and the branches covering it. The finite field is fixed, so we can test all triples. A decision algorithm gives a many-one reduction by outputting a fixed yes pair or a fixed no pair, for example identical zero tensors or zero versus a nonzero tensor.

**Exact matching variant.** If requested, (1) can also be imposed in a branch. After pulling back by $P_0$, conjugating a matrix by the diagonal correction multiplies each coordinate by a ratio of variables. Comparing with a scalar multiple of a given matrix gives monomial equations. This is useful when a matching is part of the problem.

### Unordered configurations

There is a separate Turing reduction if the data on two modes consist of polynomial-size covariant sets of distinct projective matrix lines spanning the respective matrix algebras over a common explicit extension of polynomial degree. The sets and their coordinates must again be obtainable in polynomial time. Here a transporter permutes the sets, but no polynomial bound on the number of permutations is needed.

An ordinary TI query can impose any list of specified line matches. For clarity use one copy of the extension field with multiplication and a marked generator to pin it. For each mode use its endomorphism space with its evaluation on the mode, forcing conjugation. Use scalar extension with the marked field action and the injection of the rational space. To mark ordered lines in the extended endomorphism space, take their **external** direct sum, with the addition map into the extended endomorphism space. Pin the separate summands by the action of a coordinate algebra $k^l$ with multiplication, the first coordinate idempotent and the forward shift. The resulting isomorphisms preserve the ordered summands and implement precisely the requested line matches. The field action on the external sum is included. All maps are linear or bilinear and there are a constant number of spaces and maps per mode. Thus the fixed-system encoding in [Chen et al., Theorem 4.1](https://arxiv.org/pdf/2306.03135) applies over $k$.

Find one feasible permutation on the disjoint union by fixing images successively. On the source automorphism group use the pointwise stabilizer chain, testing each possible image of the next point and completing each feasible choice. Their permutations generate the action image by the orbit-stabilizer recursion. For each resulting full match retain an independent subset of lines per mode and apply Theorem 2 with all line equations included. Matched images of a basis must be independent, since the permutation came from an isomorphism. Do the same for the identity permutation and the base match. The determinant images above the generators together with the image above the identity generate the stabilizer determinant subgroup, since any two lifts of a permutation differ by a kernel element. Translate by one attainable triple for the base match. This step uses polynomially many oracle calls and does not prove a many-one reduction for arbitrary permutations.

## 4. How a single field parameter produces projective matrices

Suppose a label match is known up to multiplication by $t\in E^\times$, with $E=\mathbb F_{q^d}$. In split label coordinates the possible multipliers are $t,t^q,\ldots,t^{q^{d-1}}$. A useful way of generating projective matrix lines is to produce **homogeneous maps**. This means an operator on $W=X\oplus Y$ carried by conjugation with $g\oplus h$ to the corresponding target operator times a known power of $t$. For example the individual slices in the off-diagonal corner are homogeneous by (4). Compositions add exponents. Inverting a nonzero block is permitted when the domain and image subspaces are transported, with the inverse extended by zero on a transported complement. This negates the exponent. Projections onto transported summands along transported complements have exponent zero.

From any ordered list of such operators form a basis by starting at the identity and testing left products by each generator on each newly accepted word, retaining a product only if it increases the linear span. Stop when the queue is empty. The span is then the unital algebra generated by the operators. At most $(\dim W)^2$ words are accepted. If the span is the full matrix algebra, take the same words on the target. Dependence there rules out the match. Otherwise every genuine transporter respects the projective bases. Theorem 1 applies. The construction can also be done separately on the two diagonal corners.

In this setting there is an even shorter version of Section 2. Substitute $z_i=t^{w_i}$ for the accepted words into all the multiplication, projection and Frobenius equations. Optionally include the expansions of the original homogeneous generators as well. The homogeneous group of allowed parameters is cyclic. Its projective image has commuting lifts, since every lift is a scalar times a power of one lift. Thus $R=H$ for the image, so **one** commutative cover suffices per match. In more elementary terms the equations are $t^{a_i}=b_i$. Put $l=\gcd(Q,a_1,\ldots,a_m)$. After testing consistency, Bézout gives the forced value of $t^l$ without finding $t$. Words with weight divisible by $l$ span the fixed algebra. Their images are known, and taking the commutant gives the correction algebra. This is why a large prime divisor of the field's multiplicative order does not force a search for a root here.

## 5. A class recognized from raw tensors

Here is a precise source test, with no marked lines, supplied algebra or supplied matching. The construction uses the large repeated field-multiplication subspace to expose the label axes. The extra condition is a matrix-generation test on the remaining data. We give the details because discarding the subspace without tracking its determinants would change this problem.

Fix $d\ge 19$, $a\ge 1$, set $P=a+1$, $N=dP+a$, and consider a tensor of format $d\times N\times N$. In this format $d$ and $a$ are read from the dimensions. We require the following form up to independent changes of bases.

$$
 A(x)=\begin{pmatrix}D(x)&0\\ C_A(x)&x I_P\end{pmatrix},\qquad x\in E=\mathbb F_{q^d}. \tag{5}
$$

The first block is an arbitrary $k$-linear map to $a$-by-$a$ matrices subject to the tests below. The last block acts on $E^P$ by multiplication. The off-diagonal map $C_A(x):k^a\to E^P$ is arbitrary and $k$-linear in both arguments. We do not require a simultaneous splitting. Over $E$ the labels split into $d$ coordinates permuted cyclically by Frobenius. Write $D_i$ for the data slice on the $i$-th coordinate axis, with indices modulo $d$. Require

$$
 \bigcap_{j\ne i}\ker D_j=0\qquad\text{for every }i. \tag{6}
$$

### 5.1 Recover the unknown coordinates

Write $\phi_i$ for the unknown coordinate forms on the split label space. The projective points at which the rank of the full pencil is at most $P+a$ are exactly the $d$ axes. One nonzero coordinate contributes $P$ to the last block, whereas two contribute at least $2P>P+a$. Thus the axes are intrinsic, and any rational matching commutes with Frobenius, leaving only $d$ cyclic shifts.

For completeness here is a polynomial-time extraction. Work over $E$. Choose $x_0,x_1$ such that all $\phi_i(x_0)$ are nonzero and the ratios $\lambda_i=\phi_i(x_1)/\phi_i(x_0)$ are distinct. Try pairs on the moment curve $(1,s,\ldots,s^{d-1})$ using $d^3+1$ distinct parameters. A first choice avoids at most $d(d-1)$ roots. With it fixed, equality of two ratios is a nonzero polynomial test of degree at most $d-1$ on the second parameter. The union bound gives the claim. There are enough elements of $E$.

For a good pair the rank of $A(x_1)-z A(x_0)$ falls below $dP$ precisely at the $\lambda_i$. Indeed elsewhere the marker is invertible, while at such a root the rank is at most $(d-1)P+a<dP$. Use a nonzero maximal generic minor to list possible roots, and test ranks there. Polynomial matrix elimination, or interpolation of a selected maximal minor after finding the generic rank, takes polynomial time since minors have degree at most $N$. Use polynomial arithmetic for the generic rank so the field need not have more than $N$ elements.

For each such root take the kernel $K_i$ at that root. On $K_i$ the pencil $A(v)-z A(x_0)$ for any raw basis vector $v$ has rank at most $a$ precisely at $\phi_i(v)/\phi_i(x_0)$. Indeed the restricted domain contains one full marker block with codimension at most $a$, and on this block the map is either zero or injective of rank $P$. Thus we recover the normalized forms, hence the axes. We need only try pairs, rejecting malformed candidates and validating the decomposition below.

Check that the axes are independent and form a single Frobenius orbit of length $d$. Choose a nonzero vector on one axis and take its successive Frobenius transforms. In this basis rational vectors have coefficient lists $(x,x^q,\ldots,x^{q^{d-1}})$, giving explicit $k$-coordinates in $E$. Cyclically shift this choice on the target to line up a proposed matching. A rational invertible label map preserving the alignment is now exactly multiplication by some $t\in E^\times$.

### 5.2 Recover the large subspaces and the quotient

For the full split slices $A_i$ take

$$
 X_i^{\rm m}=\bigcap_{j\ne i}\ker A_j,\qquad Y_i^{\rm m}=A_i X_i^{\rm m}.
$$

By (6) these are exactly the respective marker spaces, each of dimension $P$. Check these dimensions and directness of both sums. Choosing a basis on the first domain marker and transporting by Frobenius, and taking its images on the output markers, identifies the rational marker subspaces with $E^P$. The induced maps on quotients define $D$. Check (6). Choose any rational sections of the two quotients. Read off $C_A$ in these bases and verify (5) on a basis of the labels. A true presentation always gives the required form for the recovered axes, allowing renormalization of axis vectors. Any accepted presentation certifies that the axes are the whole stated rank locus. In particular using the first validated presentation loses no matches.

### 5.3 A concrete homogeneous generation test

The following rule suffices. In the data output take all pairwise intersections of $\operatorname{im}D_i$ and $\operatorname{im}D_j$ for $i\ne j$. In the data input dual do the same for $\operatorname{im}D_i^*$ and $\operatorname{im}D_j^*$. In each space discard zero and repeated subspaces and require a direct sum equal to the whole space. Dualizing the latter decomposition gives input blocks. All these decompositions are transported for a fixed axis matching. Use ordered index pairs to match the summands, checking equalities, dimensions and incidence.

Take the block projections and all blocks of the individual $D_i$ between these summands, extended by zero on the other summands. For each block that is an isomorphism between its indicated spaces include its inverse in the reverse corner. Require that these operators generate the full matrix algebra on the direct sum of the data input and data output over $E$, as tested in Section 4. Everything used here is intrinsic up to relabelling the axes, replacing their representatives by nonzero multiples and changing bases. These operations preserve the test.

### 5.4 Simultaneous determinants

**Theorem 3.** For tensors passing the source test (5), (6) and Section 5.3, and arbitrary raw targets, all prescribed determinant triples are decidable deterministically in polynomial time over every fixed finite field. This holds with unbounded extension degree and unbounded block dimensions. Thus special-linear TI reduces by a polynomial-time many-one reduction to ordinary TI over the same field on this class.

Reject targets failing recognition, since the tests are invariant. For each cyclic alignment use the recovered coordinates and adjust each desired determinant by the source basis determinant divided by the target basis determinant. This is because the raw map is the target basis matrix times the coordinate map times the inverse source basis matrix. Write the adjusted triple as $(c_f,c_g,c_h)$.

An actual transporter must preserve the marker sums, by their intersection and image descriptions. Its matrices are block triangular for these sums, and the induced quotient maps $g_D,h_D$ obey (4) on the data. On the marker subspaces (4) forces

$$
 g_{\rm m}=G\in\mathrm{GL}_P(E),\qquad h_{\rm m}=tG .
$$

Indeed, putting $x=1$ gives the second equation, and the remaining identities give $E$-linearity of $G$. The determinants must therefore satisfy

$$
 N_{E/k}(t)=c_f,\qquad
 \frac{\det_k h_D}{\det_k g_D}\, N_{E/k}(t)^P=\frac{c_h}{c_g}. \tag{7}
$$

To finish, we must decide both the off-diagonal equations and the remaining determinant constraint. We first describe the variables available for the quotient maps.

Apply the cyclic calculation of Section 4 on the data sum, including the projections onto its two spaces. The matrix units need not be known in the original input bases. The generated word basis gives one commutative cover. In its splitting coordinates impose (4) on every data slice with the **same** variable $t$ and the two diagonal corrections. Explicitly, after pulling the target slices back by the base maps, the coordinate equations have the form

$$
 u_j(D_i)_{jr}=t^{q^i}(\widetilde D'_i)_{jr}v_r
$$

in output and input eigenbases, with $u_j,v_r$ the correction variables on those eigenvectors. Include their Frobenius equations, $t^{q^d-1}=1$, and (7), using $N_{E/k}(t)=t^{(q^d-1)/(q-1)}$. These are all monomial equations of polynomial bit length over the same field. 

### 5.5 The off-diagonal equations

Write $X_A,Y_A$ for the two data spaces, and similarly for $B$. In the chosen coordinates let

$$
 g=\begin{pmatrix}g_D&0\\ R&G\end{pmatrix},
 \qquad h=\begin{pmatrix}h_D&0\\ L&tG\end{pmatrix}.
$$

The missing equation in $h A(x)=B(tx)g$ is exactly

$$
 L D_A(x)+tG C_A(x)= C_B(tx)g_D+tx R . \tag{8}
$$

Use the $E$-vector space $M_A$ of $k$-bilinear functions on $E\times X_A$ with values in $E$, with scalars acting on the values. Form two subspaces

$$
 S_A=\{(x,w)\mapsto \ell(D_A(x)w)+x r(w)\},
 \qquad T_A=S_A+\operatorname{span}_E\{\text{rows of } C_A\}.
$$

Here $\ell:Y_A\to E$ and $r:X_A\to E$ run over all $k$-linear maps. Define $M_B,S_B,T_B$ likewise. Pullback

$$
 \Lambda:M_B\longrightarrow M_A,\qquad
 (\Lambda J)(x,w)=J(tx,g_D w)
$$

is $E$-linear and sends $S_B$ onto $S_A$ by the data equations and invertibility of $t,g_D,h_D$. Equation (8) is solvable for $L,R$ and some invertible $G$ precisely when $\Lambda T_B=T_A$. Indeed modulo $S_A$ the two ordered row lists must differ by the invertible matrix $tG$. Any two lists of the same length spanning the same space are related in this way, by choosing bases adapted to the kernels of their coefficient maps. The discarded terms lift independently row by row since $t$ is nonzero.

If $\dim_E(T_A/S_A)<P$, the determinant of $tG$ over $E$ can be changed arbitrarily by acting on a redundant coordinate after row reduction. Choose $\det_k G=c_g/\det_k g_D$, possible by surjectivity of the finite-field norm. If $\dim_E(T_A/S_A)=P$, the rows give quotient bases. In these bases the matrix of the induced map on quotients is $(tG)^{\mathsf T}$. Write $\delta$ for its determinant. The additional requirement is exactly

$$
  \det_k g_D\ N_{E/k}(\delta/t^P)=c_g. \tag{9}
$$

In both cases (7) supplies the other two determinants.

Here is why the subspace and determinant tests still use only monomials. First pull back the target spaces by the fixed base map $g_{D,0}$ on the data input. Over the common splitting field $K$ of Section 4 containing $E$, the remaining pullback on $M_A$ is diagonal in tensor coordinates. Indeed $M_A=E\otimes_k(E\otimes_k X_A)^*$ with the dual over $k$. The label and input multipliers contribute $t^{q^i}$ and $v_r$, respectively. Thus we can use the pivot-row equations of Section 3 twice, on $S$ and $T$, reversing the source and target for pullback. Check dimensions first. Use bases for $T$ beginning with the chosen bases for $S$ and, in the independent case, continuing with the given ordered rows. Then $\delta$ is the determinant on $T$ divided by that on $S$, a constant times a monomial. A zero-dimensional determinant is one. The induced maps are defined over $E$ for every feasible rational data map, so the norm in (9) is evaluated by the same power as before, even when diagonal coordinates use $K$.

All equations are now simultaneous monomial conditions of polynomial size. An actual transporter satisfies them in its own alignment. Conversely a solution yields rational data maps, and the row argument constructs a compatible lift with all three required determinants. This proves Theorem 3.

The extension is genuine. The space $M_A$ has dimension $da$ over $E$, whereas $\dim_E S_A\le 2a$. Thus one can even take all $P$ rows independent modulo $S_A$. In particular no choice of sections can then remove $C_A$, since changing sections adds only terms in $S_A$.

## 6. An infinite family without two-direction spectral information

Take arbitrarily large $d\ge19$ prime to $3$, put $b=d$ and $a=db$. Subscripts on blocks and on their basis vectors are modulo $d$. Over $E$ take $d$ blocks $X_j$ and $d$ blocks $Y_j$, each of dimension $b$. Frobenius sends the $r$-th basis vector of block $j$ to the $(r+1)$-st vector of block $j+1$, acting on coefficients by the $q$-power. This defines descended spaces over $k$. Explicitly, basis positions fall into cycles of length $d$, and fixed vectors on each cycle have coefficients given by the successive conjugates of one element of $E$.

The nonzero blocks of $D_i$ are

| From | To | Matrix in the indicated bases |
|---|---|---|
| $X_i$ | $Y_i$ | $I$ |
| $X_{i+1}$ | $Y_{i+4}$ | $I$ |
| $X_{i+3}$ | $Y_{i+9}$ | $I+E_{i,i+1}$ |

These slices are carried to one another by Frobenius, so they define a rational tensor for the split label coordinates. Use (5) with $C_A=0$ for the spectral example. The same data also admit the nonsplit choices in Section 5.5.

Each input block is used in three distinct slices and within a slice the outputs are disjoint, proving (6). The input index sets are translates of $\{0,1,3\}$ and the output index sets are translates of $\{0,4,9\}$. Within either triple all ordered nonzero differences are distinct, and the two difference sets are disjoint modulo $d$. Thus each pair of slices shares at most one input or one output block and cannot share both. The intersections in Section 5.3 recover every individual block.

The identity edges identify the blocks and give paths of step $3$ between input blocks. Since $\gcd(3,d)=1$ these paths connect all blocks with identity matrices in the chosen coordinates. Using inverses and returning to one block therefore gives every $I+E_{i,i+1}$ on it. Subtract the block identity and multiply consecutive matrix units around the cycle to obtain every matrix unit there. Transport by the identity paths gives the full algebra required in Section 5.3.

Finally, any pair $D_i,D_j$ with distinct indices has disjoint input supports or disjoint output supports. On the disjoint side, scaling the support of one slice fixes the other. The two marker directions also have disjoint supports. Consequently for arbitrary coefficient matrices $U,V$ of compatible common size, the rank of

$$
 A_i\otimes U-z A_j\otimes V
$$

is independent of nonzero $z$ even over the algebraic closure. This proves the claimed failure of the two-direction spectral test on the entire family. The recovery instead uses compositions linking different pairs of blocks.

## 7. Balanced cubes with only scalar automorphisms

We now remove the large distinguished subspace entirely. In this section write $n$ for the common dimension. A scalar stabilizer in convention (4) consists of $(sI,uI,suI)$. We call the cube strongly rigid here if this is the entire stabilizer as a group scheme over the algebraic closure.

**Theorem 4.** There are absolute constants $m,C$ and a deterministic polynomial-time test on raw cubes over each fixed finite field with the following properties.

* On every accepted source, against an arbitrary raw target, one can compute the entire set of determinant triples of rational transporters, and produce a transporter for any attainable triple, in deterministic polynomial time.
* For every sufficiently large $n$ the test accepts strongly rigid cubes on which every nonzero rational contraction in **each** mode has rank at least $n-C$. After scalar extension, the first mode has exactly $n$ projective directions of rank at most $m$, in one Frobenius orbit. Any two distinct such directions give constant rank at all nonzero parameters in the two-direction test of Section 6.

In particular we can take arbitrarily large multiples of $q-1$. In that case every scalar stabilizer has determinant one in each mode over $k$. For any prescribed triple take a basis change with those determinants. All rational transporters to the resulting target have exactly that triple. Thus the test can distinguish all $(q-1)^3$ possibilities. Even within the fiber of determinant product one in the all-covariant convention, it distinguishes all $(q-1)^2$ possibilities. Indeed the all-covariant action on $V^*\otimes X^*\otimes Y$ uses $f^{-\mathsf T},g^{-\mathsf T},h$, so its determinant product is $\det h/(\det f\det g)$.

### 7.1 The support

Use a fixed finite list of pairs $(a_s,b_s)$ of nonnegative integers starting with

$$
 (0,0),\ (1,4),\ (3,10).
$$

Write $I,J,H$ for the lists of $a_s,b_s,b_s-a_s$ respectively. In each list all entries are distinct and all ordered differences of distinct entries are distinct. The nonzero differences of $I$ and $J$ are disjoint. Section 7.4 completes the list with an extra property. Its length is $m$. Take $n$ sufficiently large that all these difference conditions persist modulo $n$.

Over $E=\mathbb F_{q^n}$ use bases in the three modes on which Frobenius shifts indices by one, as in Section 6. With indices modulo $n$, define the slice on label $i$ by the edges

$$
  X_{i+a_s}\longrightarrow Y_{i+b_s}
   \quad\text{of coefficient}\quad c_s^{q^i},\qquad c_s\in E^\times. \tag{10}
$$

Here the blocks are one-dimensional. These data descend to $k$. Each matrix position is used at most once, by distinctness in $H$. The input and output supports of distinct slices can intersect on at most one side, and there in at most one position. This proves the two-direction assertion. Every input axis and every output axis can be recovered by pairwise intersections of the row spaces or column spaces of slices as in Section 5.3, once the label axes are known.

A nonzero rational label has all split coordinates nonzero. Its contraction has one nonzero entry in each row on each of the cyclic diagonals of offsets $H$, with distinct offsets. The other two modes have the same description with offsets from $I$ or $J$ up to sign, using the dual bases where appropriate. For any such matrix let $w$ be the largest offset minus the smallest, using the fixed integer representatives. In a kernel vector the first $w$ coordinates determine the rest. Shift the columns to start at offset zero and solve successive row equations for the rightmost term, with no wrap in the first $n-w$ equations. This proves the rank assertion with $C$ the maximum of the three widths.

### 7.2 Recovering the axes from a bounded degree of the minor ideal

Let $x_i$ be the split label coordinates. Consider the ideal generated by the $(m+1)$-minors of the matrix of linear forms $A(x)$. We claim its homogeneous part in some **constant** degree $L$ equals the span of all degree-$L$ monomials involving at least two variables.

First, no element of the ideal contains a pure power term, by evaluation on each axis. Second, the ideal contains $x_i^m x_j$ for every $j\ne i$. Take all the edges of slice $i$ and one edge of $j$ avoiding their endpoints. This is possible by the support conditions. On the endpoints of $i$ alone there are no other edges. Indeed an extra edge would give $b_s-a_t=b_r-a_r$, contradicting the disjoint difference condition unless $s=t=r$. In the bipartite graph of all matrix positions there is no four-cycle, by uniqueness of ordered differences of $H$. Thus the chosen edges form the unique perfect matching on their endpoints. Any alternating cycle would have to involve the new edge and precisely one old edge. The corresponding minor gives the claimed monomial up to a nonzero constant.

Third, put $B=1+\max_s\{a_s,b_s,|b_s-a_s|\}$. For labels at pairwise cyclic distances greater than $4B$, choosing just their edges of type $(0,0)$ gives an induced matching. Hence the product of any $m+1$ such variables is in the ideal. A set of more than $m(8B+1)$ labels contains $m+1$ such separated labels by greedy deletion. We may therefore take

$$
 L=(m-1)m(8B+1)+1 .
$$

Indeed a mixed monomial of that degree either has an exponent at least $m$ or has enough distinct variables. This proves the claim. It also proves scheme-theoretically that the projective rank locus is the reduced union of the axes, by localizing at each $x_i$ and using $x_i^m x_j$.

For an arbitrary input compute this degree piece by multiplying the minors by monomials of the complementary degree. Take the space of quadrics whose products by **all** monomials of degree $L-2$ belong to the piece. In (10) this recovers exactly the span of $x_i x_j$ for $i\ne j$, since multiplying by $x_i^{L-2}$ detects any nonzero $x_i^2$ coefficient. Both operations commute with change of coordinates and field extension.

Recover the diagonal algebra by solving for linear substitutions on the linear forms whose induced **derivations** preserve this quadratic space. The coefficient of $x_j^2$ in the derivative of $x_i x_j$ forces the $j$-coordinate of the image of $x_i$ to vanish for $j\ne i$. Conversely all diagonal substitutions work. This includes characteristic two. Split the resulting commuting algebra over $E$ by ordinary eigenspace refinements and dualize the coordinate decomposition to obtain the label axes.

### 7.3 An explicit raw test and algorithm

Use the preceding minor and derivation construction with the fixed constants. Require a simultaneous eigenline decomposition over $E$ of the linear forms with distinct joint characters and a single Frobenius orbit on the resulting label axes. Require the distinct nonzero pairwise intersections on each data side from Section 7.1 to be lines forming a direct decomposition, each also in a single Frobenius orbit. The conditions are invariant and can be checked by linear algebra and polynomial factorization. In either data mode we take the dual decomposition if the lines were in the dual. Everything in (10) passes. The constants here are for a polynomial-time existence result and can lead to a very high degree bound.

Any rational transporter must match these three cycles by shifts. Try at most $n^3$ combinations. Choose a vector and all its conjugates as basis on each orbit, aligning target bases with the match. The unknown maps are diagonal in these bases with Frobenius-related nonzero entries. Thus (4) is an entrywise monomial system. Include the desired determinants, accounting for the basis changes as in Section 5.4. Section 1 decides it.

For clarity, witness recovery on the entire accepted class can be obtained by adding the following invariant test to the source test. In the three recovered bases require that the homogeneous diagonal stabilizer equations over the algebraic closure, after setting one label and one input multiplier to one, have exponent lattice equal to the entire integer lattice of the remaining variables. This condition is independent of the chosen positions since two scalar multipliers can always be divided out. Check it by Smith form. We show below that (10) satisfies it. Reject any target failing the same tests, and reject alignments with mismatched supports. For each surviving alignment solve the inhomogeneous equations with the same normalization by Smith form. Every remaining variable is forced by products of powers of the constants, since all invariant factors are one. Test all equations. If consistent, each of the first two matrices $F$ so obtained is projectively rational, since Frobenius gives another solution and the only diagonal ambiguity is scalar in each of the two modes. To see this in rational coordinates, divide each matrix by one of its nonzero entries. The resulting matrices are rational, and adjust the output by the product of the two scalings. The output is then fixed by Frobenius by uniqueness. Try all $(q-1)^2$ scalar choices to recover the required triple. This completes the algorithm including witnesses.

### 7.4 Forcing the diagonal stabilizer to be scalar in every characteristic

Let $[r]=1+z+\cdots+z^{r-1}$ for $r>0$, and $[0]=0$. We complete the list so that the rows $([a_s],[b_s])$ generate the free rank-two module over $\mathbb Z[z,z^{-1}]$. It suffices for the two-row determinants to generate the unit ideal, by the adjugate identity.

The determinant of the first two nonzero rows is

$$
 P(z)=[10]-[4][3],\qquad P(1)=-2 .
$$

Add a row $(e,f)$ with $e$ sufficiently large and $f$ much larger than $e$. These choices preserve the difference requirements. Indeed new positive differences in each list exceed all its old differences and are distinct, and the new differences in $J$ exceed the new ones in $I$. Take $e$ divisible by the orders of all nontrivial complex roots of unity that are roots of $P$, and $f$ congruent to one modulo these orders and odd. The new determinant $Q=[f]-[4][e]$ equals one at those roots. At any other nonzero complex root of $P$, after fixing $e$ there is at most one forbidden $f$, since the powers of that root are distinct. Thus $P,Q$ have no common nonzero complex root.

After clearing denominators in a polynomial Bézout identity and inverting $z$, their ideal contains a nonzero integer. For each of the finitely many primes dividing this integer consider the common nonzero roots over the algebraic closure of its prime field. They form a finite set since $P$ has leading coefficient one. The value one is never a common root, by $P(1)=-2$ and the odd choice of $f$. All remaining roots have finite multiplicative orders. Add one more row with first entry sufficiently large and divisible by all those orders and second entry sufficiently larger and congruent to one modulo them all. Its determinant with the first nonzero row equals one at every remaining root. This proves the unit ideal claim. Indeed any maximal ideal containing the determinants would have one of the finitely many residue characteristics and would give a common nonzero root there. This argument fixes a finite list independent of $n$ and $q$.

Write the diagonal multipliers in additive group notation as $F_i,G_i,H_i$ on the three modes, and let $z$ shift the index forward. For an automorphism, (10) gives

$$
 H=F+G,\qquad (z^{b_s}-1)H=(z^{a_s}-1)G .
$$

Thus the rows annihilate the column with entries $(z-1)G,-(z-1)H$. The unit ideal calculation implies both entries vanish identically. All three sequences are constant. This is an identity of integer relations, valid in every abelian group of units. Equivalently one may apply it in the free abelian group on the variables modulo the exponent rows and the two normalizations. It gives exactly the full-lattice test in Section 7.3.

### 7.5 Excluding even geometric permutations

Every geometric automorphism permutes the label axes and induces permutations on the other two decompositions. The graph joining labels that use a common input has connection set $D=(I-I)\setminus\{0\}$ on the cyclic group. We give an elementary reason why for all sufficiently large $n$ every automorphism of this graph is dihedral.

For a fixed large integer $r$, counts of walks of length $r$ from zero to any $j\in D$ agree with those on the integers once $n>(r+1)\max_{u\in D}|u|$. On the integers the count divided by $|D|^r$ is

$$
 \frac1{2\pi}\int_{-\pi}^{\pi} p(\theta)^r\cos(j\theta)\,d\theta,
 \qquad p(\theta)=|D|^{-1}\sum_{u\in D}\cos(u\theta).
$$

This follows by taking Laurent coefficients. Since $1,2\in D$, the absolute value of $p$ is strictly less than one off zero on this interval. For each $|j|>1$ in $D$, the difference $\cos\theta-\cos(j\theta)$ is positive near zero except at zero, bounded below there by a positive constant times $\theta^2$. On $|\theta|\le r^{-1/2}$ we have $p(\theta)^r$ bounded below by a positive constant for large $r$ by Taylor expansion. The contribution near zero to the difference is therefore at least a constant times $r^{-3/2}$, while the contribution outside a fixed small neighborhood is exponentially small. Choose one large even $r$ for all finitely many steps. The edges with maximum walk count between their endpoints are exactly the steps $\pm1$. Consequently graph automorphisms preserve the ordinary cycle.

The input neighborhoods in the label set are translates of $-I$. A reflection would force $I$ to be a translate of $-I$, impossible by distinct ordered differences. Indeed a reflection preserving the set would send each ordered pair, after reversing it, to a pair with the same difference, forcing it to interchange every two distinct elements. Distinct translates also follow from uniqueness of differences. Hence the label permutation is a translation, and the input and output permutations must be the very same translation by their neighborhoods.

Finally take all $c_s=1$ except for the row $(e,f)$ used to define $Q$, where we choose an element $\lambda$ of order $q^n-1$. This is an existence choice only. Suppose there is a translation by $j$. After removing the permutation the diagonal equations have right sides given by ratios of corresponding coefficients. For the three initial types these are one. Thus in additive notation the first two nonzero rows still kill the column of first differences in Section 7.4. Their adjugate shows that $P(z)$ annihilates **each** of these two differences. For the exceptional row their linear combination is the sequence of ratios $\lambda^{\pm q^i(q^j-1)}$ in multiplicative notation. Applying $P(z)$ therefore gives

$$
 q^n-1\ \mid\ P(q)(q^j-1).
$$

Here $P(q)\ne0$ since $q\ge 2$ and $[10](q)>[4](q)[3](q)$, for instance by bounding the product by $4q^5$ and the first term below by $q^9$. For $0<j<n$ the gcd of the two field orders is $q^{\gcd(n,j)}-1\le q^{n/2}-1$. Thus the divisibility is impossible for sufficiently large $n$. There are no nontrivial geometric permutations. The argument uses only the existence of a generator, never an algorithm for finding one.

For the scheme assertion, the reduced finite rank locus of Section 7.2 is intrinsically preserved over every base algebra, by invariance of the minors. Its permutations are locally constant, so in a neighborhood of the identity all the label axes are fixed. Their image and row-space intersections then force both other axis systems to be fixed as well. The integral relations of Section 7.4 leave only the two scalar parameters even over rings with nilpotents. This proves Theorem 4.

## 8. Scope and context

The proof works with projective matrices in the original coordinates. It does not assume access to a transporter or the ability to prescribe an arbitrary determinant by a fixed small tensor. The sufficient conditions use spanning projective operator data with controlled matching, the intrinsic construction of Section 5, or the geometric axes of Section 7. No claim is made that arbitrary tensors have those data. In particular a generic rigid cube need not come with any of the exposed label directions used here.

For context on algorithms for diagonal actions see [Bürgisser, Doğan, Makam, Walter and Wigderson](https://arxiv.org/abs/2102.07727). The finite cyclic calculations, the passage from projective conjugation to commuting corrections, and the application to a single orbit of label directions are given explicitly above. For background on the ordinary tensor isomorphism problem see [Grochow and Qiao](https://arxiv.org/abs/1907.00309). The only external tensor-system compiler is used in the optional unordered Turing reduction.
