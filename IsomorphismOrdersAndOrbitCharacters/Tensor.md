# Direct sums, stabilizer estimates and determinant correction for tensors

Fix the tensor order $r\ge3$. Work over an explicitly presented finite field $K=\mathbb F_q$ of characteristic $p$, with $L=\lceil\log_2 q\rceil$. The input gives all coordinates in fixed ordered bases, with positive dimensions. Write $n=\sum_i n_i$ for total dimension and $A(T)$ for the stabilizer in the product of the general linear groups, with no permutations of modes. Write $a(T)=|A(T)|$ and $a_0(T)$ for the order of its subgroup with all determinants one. Comparisons use the same field presentation and ambient dimensions. All unambiguous functions below have exactly one accepting computation on each input in their domain. Fix the encodings of all guessed objects, including ordering, to avoid any choices of padding.

The following conclusions have different hypotheses.

* Computing the actual indecomposable subspaces of a concise tensor is unconditionally in $\mathsf{FUP}$. It is polynomial-time Turing equivalent to squarefree polynomial factorization over the field.
* A sufficiently accurate coarse stabilizer estimate gives a **two-query** reduction for ordinary isomorphism and a **one-query** reduction for fine order estimation. Both reductions use deterministic preprocessing and postprocessing. The estimate need only work on concise indecomposables. With an arbitrary unknown multiplicative bias common to each field and format, two calls suffice for each task.
* Under the estimate hypothesis, polynomially bounded prime-to-$p$ stabilizer orders modulo scalars on the individual indecomposables suffice for **exact** ordinary and special-linear orders and transporters. The $p$-parts and summand multiplicities are unrestricted.
* On the same prime-to-$p$ promise, even without an estimate, a unique polynomially bounded maximum encodes all these exact answers.

## The decomposition and its complexity

The support in mode $i$ is the image of contraction against all other modes. Write $s_i$ for its dimension. Restricting to the supports gives a concise tensor $C$ whose supports are full. Supports transform equivariantly, so ordinary isomorphism reduces to matching support dimensions and testing the cores. A stabilizer preserves each support, with arbitrary upper-right block and arbitrary invertible complementary diagonal block. Consequently

$$
a(T)=a(C)\prod_i q^{s_i(n_i-s_i)}|\mathrm{GL}_{n_i-s_i}(K)|.
$$

Here $|\mathrm{GL}_j(K)|=\prod_{h=0}^{j-1}(q^j-q^h)$, by choosing independent columns. For zero tensors the core is empty and its order is one. A complementary block of positive dimension permits arbitrary adjustment of the determinant in that mode.

For nonzero concise $C$ define $R$ to consist of tuples $X$ of endomorphisms for which $X_i C$ is independent of the mode $i$, using the notation $X_i C$ for action in just that mode. This is the usual center construction for multilinear forms, applied on dual spaces. See [Huang, Lu, Ye and Zhang](https://doi.org/10.1016/j.laa.2023.05.012) for related center and decomposition theory. For distinct $i,j,k$ and $X,Y\in R$,

$$
X_iY_i C=X_iY_k C=Y_k X_j C=X_jY_j C,
\qquad X_iY_i C=X_iY_j C=Y_jX_j C.
$$

Thus $R$ is closed under componentwise multiplication, and concision implies $X_jY_j=Y_jX_j$ because annihilating $C$ in one mode kills its entire support. It is a commutative unital algebra. A family of nonzero orthogonal idempotents adding to one gives complementary image spaces in every mode. Acting by the same idempotent in all modes equals acting by it in just one, by transferring the actions to that mode. Summing gives a direct sum decomposition, with each term nonzero and concise on its images. Conversely the projections from a direct sum have precisely these properties.

Compute the fixed subalgebra

$$
E=\ker(x\mapsto x^q-x:R\to R)
$$

by linear algebra and repeated squaring. No radical computation or lifting is needed. All idempotents lie in $E$. Multiplication by each element of $E$ on $E$ is annihilated by $X^q-X$, so these commuting maps are simultaneously diagonalizable over $K$. Indeed, split successively into eigenspaces of multiplication by a basis, each preserved by all the other maps. Each nonzero joint eigenspace is an ideal. Different ideals multiply to zero, and projecting the unit onto each gives its identity. Each ideal is one-dimensional since multiplying its identity by any element of the ideal gives a scalar multiple of that identity. Thus $E\simeq K^m$, where $m=\dim_K E$. Its primitive idempotents are unique as a set, and primitivity agrees in $E$ and $R$.

Guess exactly $m$ sorted, nonzero orthogonal idempotents summing to one. In $K^m$ their supports must be the $m$ singletons. This gives a unique transcript. Fix reduced echelon bases for their image spaces. This proves the unconditional function bound and shows that indecomposability alone is decidable deterministically in polynomial time. For small characteristic use the $p$-fixed algebra over $\mathbb F_p$ instead and enumerate all $p$ eigenvalues at each split, giving deterministic time polynomial in the input size and $p$.

The longer radical argument works too. For $d=\dim_K R$ the radical $J$ equals the nilradical by the Artinian decomposition into local rings, and $J^d=0$ by strict descent of its nonzero powers (Nakayama's lemma). Thus $J$ is the kernel of $x\mapsto x^{q^h}$ for $q^h\ge d$. The polynomial $f(x)=3x^2-2x^3$ satisfies $f(x)-x=(x^2-x)(1-2x)$ and $f(x)^2-f(x)=(x^2-x)^2(4x^2-4x-3)$ over the integers. Hence iterating it $\lceil\log_2 d\rceil$ times lifts any idempotent modulo $J$ in every characteristic. Two idempotent lifts $u,v$ agree since $u(1-v)$ and $v(1-u)$ are nilpotent idempotents.

**Factorization equivalence.** To split $E$ deterministically given a factorization oracle, factor the minimal polynomial of multiplication by each basis element. These polynomials are split and squarefree by the annihilator above. Refine into joint eigenspaces and project the unit. This direction uses the fixed-space principle familiar from [Berlekamp's method](https://doi.org/10.1002/j.1538-7305.1967.tb03174.x).

Conversely, for a monic squarefree polynomial $f$ of degree $d>0$ put $B=K[X]/(f)$ and let $\lambda$ extract the coefficient of $X^{d-1}$ in the standard representative. Form the symmetric multilinear tensor on $B$ given by

$$
(x_1,\ldots,x_r)\longmapsto\lambda(x_1\cdots x_r).
$$

The pairing $\lambda(xy)$ is perfect by testing a nonzero $x$ against $X^{d-1-\deg x}$, so the tensor is concise. Its center acting on arguments consists precisely of simultaneous multiplications by one element of $B$. Indeed, move an action from $x_i=x$ to $x_j=1$, leave a third argument free to test, and deduce $X_i(x)=x X_j(1)$. The projections on arguments are transposes of those on tensor modes. By the Chinese remainder theorem the primitive images are the separate field factors, and the minimal polynomials of multiplication by $X$ restricted to them recover the irreducible factors of $f$. The reduction needs the subspaces in the input coordinates. A list of abstract isomorphism types is a different output.

## Orders and a linear-size indecomposable construction

Every isomorphism conjugates centers and permutes their primitive idempotents. For $C\simeq\bigoplus_j S_j^{\oplus m_j}$ with pairwise nonisomorphic indecomposable types, choose identifications within each type. Block permutations and independent block automorphisms then give exactly

$$
A(C)\simeq\prod_j\left(A(S_j)\wr\mathfrak S_{m_j}\right),
\qquad
a(C^{\oplus k})=\prod_j(km_j)!\,a(S_j)^{km_j}.
$$

Write $\Delta$ for the tuple of determinants. The image $\Delta A(C)$ is generated by the groups $\Delta A(S_j)$ and, for $m_j\ge2$, the tuples $((-1)^{\dim_i S_j})_i$ from block transpositions. Hence $a_0(C)=a(C)/|\Delta A(C)|$. In particular for $k\ge2$ copies of one type the image order is $|\Delta A(S)|$ times either one or two. Always $a_0\le a\le(q-1)^r a_0$.

We give a deterministic construction $C\mapsto D(C)$ for any nonzero concise $C$. It preserves and reflects ordinary isomorphism, produces a concise indecomposable of total dimension $O_r(n)$, and gives a known rational multiplier $a(D(C))/a(C)$. This will remove all decomposition queries from amplification.

Write $h=r-1$ and view the last flattening as an injection into $\bigotimes_{i=1}^h V_i$ with image $S$. Equivalence is exactly equivalence of these subspaces under the first $h$ groups. Each transformation carrying one subspace to the other determines a unique last-mode map, since the flattenings identify the last dual spaces with the subspaces. This also identifies the stabilizers. Set $V_i^+=V_i\oplus K y_i$ and take as new slice space

$$
S^+=S\oplus\sum_{i=1}^h
 Ky_1\otimes\cdots\otimes V_i^+\otimes\cdots\otimes Ky_h .
$$

The sum after $S$ has dimension $1+\sum_i\dim V_i$. Use the original independent slices followed by the distinct new basis monomials in fixed order. In particular the number of new nonzero entries is linear in the total dimension. All supports are full. In any direct sum decomposition the slice space lies in a sum of matching tensor blocks on the first $h$ modes. A nonzero pure tensor in such a sum lies in just one block, since otherwise expansion gives a nonzero mixed component. The tensor $\bigotimes_i y_i$ fixes a block, and varying one factor arbitrarily forces every $V_i^+$ into that same block. This proves indecomposability.

For $h\ge3$, the space of $w$ on all modes except $i$ such that $V_i^+\otimes w\subset S^+$ (in mode order) is the line spanned by $\bigotimes_{j\ne i} y_j$. Testing against $y_i$ allows at most one old factor in $w$, and testing against a nonzero vector of $V_i$ rules out exactly one because $h\ge3$. Thus all added lines are intrinsic, and quotienting by them recovers $S$. Every equivalence of $S$ lifts block diagonally. Conversely no shear from $V_i$ to $Ky_i$ is possible. The image of $S$ would have a component with just $y_i$ and $h-1$ old factors, which must vanish. Invertibility on the other quotients and full support force the shear to vanish. The multiplier is therefore $(q-1)^h$.

For $h=2$, put $F_1=\{x:x\otimes V_2\subset S\}$ and define $F_2$ symmetrically. The full spaces for $S^+$ are exactly $F_i\oplus Ky_i$ by projection back to the old modes. The image $\bar S$ on the two quotient spaces is unchanged. Both $S$ and $S^+$ are full inverse images of $\bar S$, since they contain the respective kernels. This proves reflection and lifting. Put $f_i=\dim F_i$ and $d_i=\dim V_i-f_i$. Over a fixed pair of quotient transformations the freedom is an invertible transformation on each full space and an arbitrary shear into it. The multiplier is

$$
\prod_{i=1}^2 q^{d_i}\frac{|\mathrm{GL}_{f_i+1}(K)|}{|\mathrm{GL}_{f_i}(K)|}.
$$

## Two calls for decision and one for approximation

Suppose a total $\mathsf{FUP}$ function $u$ on the required concise indecomposables of total dimension $m$ satisfies, for fixed $0<\varepsilon<1$ and $c\ge1$,

$$
b(X)\le u(X)\le 2^{m^{1-\varepsilon} L^c} b(X)
$$

where $b=a$ or $b=a_0$. We may even allow either choice on each query without knowing which. Take binary integer outputs, or polynomial-bit positive rationals. For time bounds with longer integer outputs, stop and reject branches exceeding the polynomial bit bound on legitimate answers from the displayed inequality and the order of the ambient group. Constants in exponent bounds may be taken rational, weakening the bound if needed.

For every nonzero concise tensor $X$, even a decomposable one, put

$$
v(X)=(q-1)^r\frac{u(D(X))}{a(D(X))/a(X)}.
$$

The denominator is the known multiplier above and requires no query. This extra application of the construction lets the estimator see only concise indecomposables. If $X$ has total dimension $s$, then $D(X)$ has total dimension at most $2s+r\le3s$. For actual queries $D(X)$ of dimension at most $M$,

$$
a(X)\le v(X)\le 2^E a(X),\qquad E=M^{1-\varepsilon}L^c+rL.
$$

The hypothesis also tolerates two-sided errors by multiplying by a common power of two bounding the downward error, doubling the corresponding logarithmic budget up to rounding.

After the support check and zero cases form $D=D(C)$ and $D'=D(C')$. Write $d$ for their common total dimension. The last dimension of $D$ is $1+\sum_i\dim_i C$, strictly larger than any other dimension. Cyclically rotating the roles of the modes gives $r$ indecomposables $D_i$ of the same order $a(D)$, with pairwise different ordered formats by the location of this largest dimension. Write $D'_i$ for the corresponding rotations of $D'$. A block $D_i$ can match a block $D'_j$ exactly when $i=j$ and $D\simeq D'$.

For a positive integer $k$ set

$$
R_k=\bigoplus_{i=3}^r(D_i^{\oplus k}\oplus(D'_i)^{\oplus k}),
$$

and evaluate $v$ on the two tensors

$$
X=R_k\oplus\bigoplus_{i=1}^2(D_i^{\oplus k}\oplus(D'_i)^{\oplus k}),
\qquad
Y=R_k\oplus D_1^{\oplus 2k}\oplus(D'_2)^{\oplus 2k}.
$$

Both have every dimension $2kd$. Their exact order ratio satisfies

$$
\frac{a(X)}{a(Y)}=
\begin{cases}
1 & D\simeq D',\\
\binom{2k}{k}^{-2}& D\not\simeq D'.
\end{cases}
$$

Indeed, in the first case each rotation occurs with multiplicity $2k$ on both sides. In the second case all individual stabilizer contributions still cancel, but the first two rotations each contribute $(k!)^2/(2k)!$ from the multiplicities. The second value is at most $2^{-2k}$ since $(k+i)/i\ge2$ for $1\le i\le k$. The estimated ratio $v(X)/v(Y)$ differs from the true ratio by a factor between $2^{-E}$ and $2^E$. With $M=6rkd$ take $k$ such that $E\le k/4$. It suffices to take the ceiling of the maximum of $8rL$ and $(8(6rd)^{1-\varepsilon}L^c)^{1/\varepsilon}$. Comparison with $2^{-k}$ separates the cases by integer arithmetic. The two queries are nonadaptive.

For approximation evaluate $v$ only on $D^{\oplus k}$ and take the integer

$$
w=\left\lfloor\left(\frac{v(D^{\oplus k})}{k!}\right)^{1/k}\right\rfloor.
$$

Power comparisons compute this floor exactly. It is at least $a(D)$ by integrality and at most $2^{E/k} a(D)$ using $M=3kd$. For any positive integer precision parameter $P$ choose $k$ with $E/k\le 1/(2P)$ by the same inequalities with $8$ replaced by $4P$. Then $2^{E/k}<1+1/P$ by convexity on $[0,1]$. Divide by the known multiplier and restore the support factors. Flooring the final rational preserves the upper bound on the integer order. The cost is polynomial in $n,L,P$ for fixed parameters, so any prescribed inverse-polynomial relative error is allowed.

A deterministic controller simulates the unambiguous subroutines in sequence, rejecting immediately on a rejecting subpath. The next query and its unique accepting path are forced by the preceding ones. Splitting according to the final decision bit yields $\mathrm{TI}_{\mathrm{fin}}\in\mathsf{UP}\cap\mathsf{coUP}$ for ordinary isomorphism. An ordinary deterministic estimator gives deterministic reductions throughout this section.

**Time measure.** For decision the queried total dimensions are at most $M_*=O_{r,\varepsilon,c}(n^{1/\varepsilon}L^{c/\varepsilon})$. If $t$ measures time in total dimension at given field, the cost is $O(t(M_*,L)+\operatorname{poly}(n,L))$ for a nondecreasing bound. For bit time $t(N)$ the corresponding argument of $t$ is $O_r(M_*^r L)$ with a standard dense encoding. A bound $2^{N^{1/r-\delta}}$ for fixed $0<\delta<1/r$ therefore also suffices, by bounding $N$ by $O_r(m^r L)$ and allowing a constant in $E$. For explicit sparse lists, $k$ copies have list length in bits $O(k\,\operatorname{poly}(n,L)(1+\log k))$, which also permits a $2^{\mathrm{length}^{1-\varepsilon}}$ estimate by taking a larger polynomial $k$. This last conclusion uses explicit or polynomially bounded dimensions for producing full order outputs. Binary dimensions of arbitrary size can make the order itself too long.

Polynomial substitutions and polynomial overhead preserve polynomial time and $2^{o((\log N)^2)}$ directly by the little-oh definition. No regularity identity for the logarithm of an arbitrary time bound is needed.

### Unknown normalization in each format

The decision, approximation and subsequent exact recovery conclusions survive if each field and ordered format has its own arbitrary unknown multiplicative bias on the estimated orders. More precisely, allow the lower and upper bounds on $u$ to be multiplied by the same positive number depending only on the field and format. Keep the polynomial output-length convention. The previous decision test is unchanged since both arguments have the same format, including after the outer construction. To recover the approximation with two calls we give a reference of the correct format.

With the same cyclic rotations as above put

$$
Y=\bigoplus_{i=1}^r D_i^{\oplus k},\qquad
Z=I^{\oplus kd},
$$

where $I$ is the nonzero tensor with every dimension one. Both have all dimensions $kd$, and

$$
a(Y)=(k!)^r a(D)^{rk},\qquad
a(Z)=(kd)!(q-1)^{(r-1)kd}.
$$

With calibrated estimates this also gives a one-call approximation using only the restricted format below. Use $v(Y)$ divided by $(k!)^r$ and take the floored $(rk)$-th root, with $E/(rk)\le1/(2P)$ for $M=3rkd$, as in the single-call proof above.

For unknown bias use $M=3rkd$ and $F=\lceil M^{1-\varepsilon}L^c\rceil+rL$. The format bias cancels in $v(Y)/v(Z)$. Consequently

$$
\left\lfloor\left(
\frac{2^F a(Z)v(Y)}{(k!)^r v(Z)}
\right)^{1/(rk)}\right\rfloor
$$

lies between $a(D)$ and $2^{2F/(rk)}a(D)$. Choose $k$ polynomial in $n,L,P$ with $2F/(rk)\le 1/(2P)$, possible since $F/k=O_r(d^{1-\varepsilon}L^c k^{-\varepsilon}+(1+L)/k)$. Finish as before.

Both tests applied the outer construction to tensors with all dimensions equal. Thus it suffices to control the **spread** of logarithmic errors on concise indecomposables of formats

$$
(s+1,\ldots,s+1,rs+1),
$$

since these are exactly the dimensions of $D(X)$ for inputs $X$ with all dimensions $s$. For example, for order three the estimator may be confined to $(s+1,s+1,3s+1)$. The absolute scales in distinct formats need have no relation.

In particular, existence of such a restricted unambiguous estimate is **equivalent** to existence of unambiguous ordinary order estimates of every inverse-polynomial relative precision on arbitrary tensors. The reverse implication simply uses precision $P=1$ and bias one.

### One comparison bit suffices for decision

For decision alone, one may replace the numerical estimator by a single comparison of two concise indecomposables of the same restricted format. The comparator need only order the stabilizer sizes correctly when their ratio in the larger direction exceeds $2^{m^{1-\varepsilon}L^c}$, where $m$ is their common total dimension. Either ordinary or special-linear orders suffice. No condition on the comparison inside this gap is needed. In particular a two-sided unambiguous promise test on the separated pairs suffices.

Take $k=4l$. Use the pair $X,Y$ of the decision reduction. Build another pair $X_0,Y_0$ by the same construction with $l$ in place of $k$, starting from two definitely inequivalent concise tensors with all dimensions $n+1$. Use the diagonal tensor and the tensor of the coefficient functional on $K[t]/(t^{n+1})$ tested on the product of $r$ arguments, taking the coefficient of $t^n$. The first splits into lines. The second has local center by the same perfect-pairing argument as in the factorization reduction, which did not require squarefreeness until the final Chinese remainder step. The added types have strictly larger total dimension than any original type since the construction on a core of total dimension $n'$ produces dimension $2n'-\dim_r C+r$.

Compare $D(X\oplus Y_0)$ with $D(Y\oplus X_0)$. Both underlying sums are balanced in format. The outer multipliers agree. For $r\ge4$ this follows from their formula, and for $r=3$ a direct sum with at least two nonzero concise blocks has no full rows or columns, because its slice space contains no off-block entries. The two families of blocks cannot mix. Hence the ordinary order ratio is

$$
\binom{2l}{l}^{2}
\quad\text{or}\quad
\binom{2l}{l}^{2}\binom{2k}{k}^{-2},
$$

respectively on positive and negative inputs. The first is at least $2^{k/2}$ and the second at most $2^{-k}$. Switching to special-linear orders changes the ratio by at most $(q-1)^r$ in either direction. Since $m=O_r(kn)$, take $k$ a sufficiently large multiple of four with $m^{1-\varepsilon}L^c+rL<k/2$ as before. This proves the single-comparison claim.

## Exact orders and transporters with small prime-to-characteristic part

For each nonzero indecomposable type $S$ in the concise core, let

$$
Z=\{(\lambda_i I)_i : \prod_i\lambda_i=1\},\qquad
|A(S)|/|Z|=p^\alpha b,\qquad p\nmid b.
$$

Assume $b\le B$ for each such type, where $B\ge1$ is a given polynomial bound in the original input length. Under the preceding estimate hypothesis, on this promise one can compute **both stabilizer orders exactly** and output **an ordinary or special-linear isomorphism, or report absence**, in unambiguous polynomial time. This is a promise result. The estimate hypothesis is still required for the amplified queries. There is no promise on their stabilizers.

First compute the primitive decompositions and match types using the preceding decision procedure. For each representative use $P=2B$ in the approximation. After division by $(q-1)^{r-1}$ the correct $p^\alpha b$ is uniquely determined. Indeed two distinct candidates, after division by their common lower power of $p$, are distinct positive integers, the smaller at most $B$. Their ratio in decreasing order is at least $1+1/B$. Enumerate the polynomially many candidates using the ambient order for an exponent bound. The wreath and support formulas now give exact ordinary orders.

### A unique description of a Sylow subgroup

Write $H=A(S)$. We show how the exact order permits a unique certificate for a Sylow $p$-subgroup together with a transversal, even when the subgroup itself has exponential order.

For any Sylow $p$-subgroup $U\le H$, define in each mode a flag starting at zero by taking at each step the preimage of the fixed space in the quotient by the preceding term. The flag reaches the whole space. Indeed, on each nonzero quotient the number of fixed vectors is congruent modulo $p$ to the total number of vectors by orbit counting. Since zero is fixed, there is a nonzero fixed vector. Use a deterministic adapted basis by extending at each stage with the first independent vectors from the reduced echelon basis of the next term in the original coordinates. Thus $U$ is upper unitriangular in each mode. The flag is computable from any generating list by solving linear equations.

In the product of these unitriangular groups order the strictly upper entries by increasing superdiagonal distance, breaking ties by mode and position. Expand each entry into ordered digits in a fixed $\mathbb F_p$-basis of $K$. The condition that the first $j$ digits vanish defines a subgroup. On the subgroup with the first $j-1$ digits zero the next digit is an additive homomorphism to $\mathbb F_p$. More generally, right multiplication by a matrix first nonzero at digit $j$ leaves all earlier digits unchanged and adds that digit, even if the left operand has earlier entries. This follows from the multiplication formula since cross terms in an entry use strictly smaller distances on the right.

Intersect the successive subgroups with $U$. Exactly $\alpha$ indices drop the order by $p$ and are called pivots. For each pivot choose an element with earlier digits zero and pivot digit one. Right multiply by powers of later pivot elements in increasing order to clear all later pivot digits. This reduced element is unique. Two such elements differ by a right multiplier in $U$ whose first nonzero digit would have to be a pivot, contradicting agreement there. The resulting ordered elements generate $U$ by clearing pivots successively. The same clearing procedure reduces any unitriangular element to the unique element of its right-multiplication orbit under $U$ with all pivot digits zero.

To verify a guess of $\alpha$ ordered reduced generators, check membership in $H$, compute their flag by the fixed-space rule (reject if it stalls), and check the triangular and pivot conditions in its prescribed basis. Require the leading digit in each element to be one, its position strictly increasing down the list, and all other pivot digits of that element zero. The generated subgroup is a $p$-group by triangularity and has at least $p^\alpha$ elements by its distinct pivots, since each pivot forces an index $p$ drop. It is therefore Sylow. For each Sylow subgroup exactly one such list passes. Membership in a verified subgroup is decidable by triangularity and pivot reduction to the identity.

### Removing the choice of Sylow subgroup

We need a deterministic representative for each set $gZU$ of invertible tuples, also for maps between two tensor spaces. Express the source in the adapted basis and the target in its fixed basis. Normalize the first nonzero coordinate of the first column to one in the first $r-1$ modes by scalars, with the last scalar determined by product one. Unitriangular right multiplication preserves those columns. Next reduce each successive column modulo the span of earlier columns using the canonical linear remainder obtained by zeroing the echelon pivot coordinates of that span. The resulting tuple $g_0$ is invariant under right multiplication by the full unitriangular product, since that action adds earlier columns and leaves earlier spans unchanged. The normalized tuple is uniquely $g_0 v$ with $v$ unitriangular. Clear the pivots of $U$ in $v$ as above and return $g_0$ times the remainder, converting back to original coordinates. The output belongs to $gZU$ and depends only on that set.

Guess exactly $b$ sorted distinct elements of $H$, each already reduced under this rule. They represent all cosets since $Z$ is central of order prime to $p$ and $[H:ZU]=b$. All Sylow subgroups are the conjugates $gUg^{-1}$ for these representatives, by Sylow conjugacy and normalization by $ZU$. For each representative guess the conjugate's reduced generator list in its own prescribed basis, apply the same verification and additionally require each listed element to belong to the conjugate by testing its pullback for membership in $U$. Equal orders then force equality. Compare the lists in original coordinates. Require that the guessed list is the lexicographically least. This removes all ambiguity, including when $U$ is trivial.

If a pair of indecomposables is isomorphic, the transporter consists of one translate of $H$ on the right of any fixed isomorphism. Guess the sorted list of its $b$ distinct reduced representatives, checking the tensor equations and reduced form. Cardinality proves completeness and uniqueness. Choose the first. The ordinary decision step handles the empty case. Combining these choices with ordered matching of repeated summands and fixed extensions on complements gives an ordinary transporter for the original tensor pair.

### Determinant image, order and witness

We give the remaining determinant step explicitly since unrestricted scalar orders and arbitrarily many summands prevent simple enumeration of the whole image.

Let $D_0\le(K^\times)^r$ be generated by the determinants of all independent block scalars and of the complementary blocks of positive size. This is the image of a monomial map with integer exponent matrix $M$ having $r$ rows. A block of dimensions $d_1,\ldots,d_r$ contributes columns $d_i e_i-d_r e_r$ for $i<r$ by taking independent scalars and their inverse product. A nonzero complement in mode $i$ contributes $e_i$, using a single diagonal entry. Shears have determinant one.

Compute a Smith form $P M Q$ with unimodular multipliers. Polynomial bit complexity with multipliers follows from [Kannan and Bachem](https://doi.org/10.1137/0208040), padding with zero rows or columns if necessary. Unimodular changes are invertible monomial maps on field units, with negative exponents interpreted by inverses. For each nonzero Smith entry $d$ the transformed image coordinate has size $(q-1)/g$, $g=\gcd(d,q-1)$, and membership is the equation $x^{(q-1)/g}=1$ by cyclicity. Unused output coordinates must be one. This gives $|D_0|$ and a deterministic test for equality modulo $D_0$.

Preimages in $D_0$ are also available unambiguously. The product of the nonzero Smith entries divides any nonzero minor of maximal rank, so each entry is at most $r! n^r$. To solve $z^d=x$ when soluble, compute the monic gcd of $X^d-x$ with $X^q-X$ by modular powering. It is the product of the distinct linear factors for all roots in $K$. Guess the sorted list of roots, verify its linear-factor product against this gcd and take the first root. Set unused input coordinates to one and undo the change of variables. This costs polynomial time for fixed $r$.

In $Q_0=(K^\times)^r/D_0$ the remaining determinant generators are those of the verified coset representatives and the block transpositions. Indeed the Sylow groups have determinant one, and conjugating a block into the chosen coordinates leaves its determinants unchanged. Each representative has image order dividing the corresponding $b$, since the image modulo block scalars has order dividing $p^\alpha b$ and the target has order prime to $p$. Transpositions contribute orders dividing two. Keep explicit stabilizer lifts for these generators, using the computed identifications of equivalent summands.

Let $J\le Q_0$ be the generated subgroup and set $m=\operatorname{lcm}(2,b_1,\ldots,b_s)$ over block types. This integer has polynomial bit length and its prime-power divisors can be obtained by trial division of the individual small numbers. For every maximal prime power $\ell^v\Vert m$ let $c_\ell$ be one modulo $\ell^v$ and zero modulo $m/\ell^v$, computed modulo $m$. The $c_\ell$-th powers of the generators generate the $\ell$-part of $J$ by the Chinese remainder theorem. This part has at most $(\ell^v)^r\le\max(2,B)^r$ elements because $Q_0$ is abelian on at most $r$ generators and its $\ell^v$-torsion has that bound by the finite abelian group theorem. Enumerate the part by closing under multiplication by the projected generators in fixed order, using equality modulo $D_0$ and carrying along stabilizer lifts. This procedure is deterministic and polynomial, even if $m$ itself is large.

The product of the enumerated sizes is $|J|$. For a target $x$ test $x^m\in D_0$ and membership of each $x^{c_\ell}$ modulo $D_0$ in the corresponding list. These tests are sufficient since $\sum_\ell c_\ell\equiv1\bmod m$. Multiply the recorded lifts and correct the residual element of $D_0$ by the scalar construction. Thus

$$
a_0(T)=a(T)/(|D_0|\,|J|)
$$

is exact. For an ordinary transporter $g:T\to T'$, applying the test and lift to $x=(\Delta g)^{-1}$ gives the required right correction by an element of $A(T)$ or proves that none exists. This gives the special-linear transporter or a negative answer. All choices are forced by deterministic rules or unique accepting certificates.

**Scope.** The construction includes indecomposable stabilizers that are arbitrary defining-characteristic $p$-groups modulo scalars, as well as unbounded wreath multiplicities of such blocks. For arbitrary tensors the coarse bound alone gives the ordinary decision and approximation statements above. Indeed the order of a special-linear stabilizer is constant on an ordinary orbit by conjugation. An ordinary transporter and the determinant image together suffice to test determinant one, whereas knowing that image in isolation need not identify the determinant coset of a transporter. No unconditional general isomorphism algorithm follows here.

## An unconditional unique-maximum theorem on the same promise

Drop the estimator entirely. Keep only the bound $B$ on the prime-to-$p$ part modulo scalars of each indecomposable stabilizer. Both ordinary and special-linear isomorphism on this promise have polynomially bounded **one-sided unique-maximum** verifiers. That is, on a negative input there is no valid witness and on a positive input there is exactly one valid witness of highest score. A total version with a unique optimum recovers both exact orders and the transporters or their absence. The maximization statement permits many lower-scoring witnesses. The [counting constructions for polynomially bounded scores](Classes.md) therefore give the corresponding promise versions of $\mathsf{EP}$ and $\mathsf{SPP}$ for both comparisons.

**A lower certificate without a group order.** For each block try any pair $(a,c)$ with $a\ge0$, $p^a\le\prod_i|\mathrm{GL}_{d_i}(K)|$, $1\le c\le B$ and $p\nmid c$. Run the Sylow-list and transversal checks above with these parameters in place of $\alpha,b$, including the conjugate checks and minimization. The checks use only the proposed data. For candidates of smaller order there is no assumption that the proposed list generates a group of order $p^a$ or that the reduction is a coset test. We prove directly that every passing certificate satisfies

$$
p^a c\le |H|/|Z|.
$$

Write $u_1,\ldots,u_a$ for the checked unitriangular elements with increasing pivots. Consider the $p^a$ ordered products

$$
u(e)=u_1^{e_1}\cdots u_a^{e_a},\qquad 0\le e_j<p .
$$

Two different exponent vectors give products differing first at a pivot. Indeed, through the first differing exponent the common prefix is the same, multiplication by the next power adds just the specified digit at that pivot and changes no earlier digit, and later factors do not change it. Thus $u(e')u(e)^{-1}$ also has its first nonzero digit at that pivot. Right multiplication of two unitriangular tuples by a common tuple preserves their first differing digit, by the same formula for entries of a product.

For the $c$ proposed reduced representatives $g_j$, all products

$$
g_j z u(e),\qquad z\in Z
$$

are distinct. Equality forces the same scalars by first-column normalization, then the same canonical column remainders $g_0$. In the remaining unitriangular coordinates the representatives have all pivot digits zero. If the exponents differed, the two representatives would differ by a right multiplier first nonzero at a pivot, impossible. Equal exponents leave identical representatives. All these products belong to $H$, proving the bound without listing them.

In case of equality, $p\nmid c$ implies $a=\alpha$ and $c=b$. Hence the original verification is now valid in full and the certificate is unique. Conversely the full certificate always exists on the promise. Score a table by the rank of $p^a c$ among the polynomially many allowed products in increasing numerical order. This gives a polynomially bounded score with a unique maximum at the exact table.

**Combining blocks.** Guess and verify the unique sorted primitive decompositions and a table for every block. For every ordered pair of blocks of matching dimensions, allow either a dummy of score zero or a list of score one consisting of the proposed number $c$ of distinct sorted, reduced, actual isomorphisms, using the source table. An impossible comparison cannot receive score one. With all tables exact, every possible comparison receives score one in exactly one way at its optimum, by the transversal argument. Add all table and comparison scores. The sum is bounded by the sum of the separate true maxima, and that bound is attained simultaneously and uniquely.

Apply the order and transporter constructions to the resulting data, using the unique root-list certificates when needed. On a malformed or inconsistent candidate the verifier may reject. Bound every enumeration by the polynomial limits proved above, rejecting overflows, and check every claimed positive transporter directly on the original tensor, including its determinants when appropriate. At the unique maximum the data are exact, so this computation has a unique valid continuation with correct outputs. This proves the total assertion. Requiring a checked positive transporter preserves that maximum on positive inputs and eliminates every candidate on negative inputs. This proves the one-sided assertion.

In particular Theorem 3 of [the counting chapter](Classes.md) represents either exact stabilizer order on this promise as a quotient of two positive $\mathsf{TotP}$ functions with a power-of-two denominator. Use the order as weight and one as reference, assigning weight one to any invalid or out-of-range output. Using the isomorphism count plus one instead gives the analogous representation for shifted counts, since a nonempty transporter has the corresponding stabilizer order.

One can also extract an unconditional unambiguous **positive** witness on the narrower promise of an indecomposable pair supplied with the correct source order and $b\le B$. Use the exact table parameters and insist on the full reduced transporter list. For special-linear comparison perform the determinant correction and final check. A negative input admits no such positive certificate. This last assertion gives no unambiguous negative witness by itself.
