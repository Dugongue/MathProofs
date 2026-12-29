# Weighted box experiments, bounded heights and the full-edge face

We compare the finite-sample functionals in the anonymous project *gln* to ordinary tensor spectral points. The issue is that the former only test linear functionals whose coefficients have bounded total height. Over the integers, exact linear separation alone need not supply an admissible test.

Fix a commutative integral domain $O$ with fraction field $K$, a finite set of at least two labelled sites, and a ring seminorm $h$ on $O$ with $h(1)\le1$. Use the **trivial** absolute value in the comparisons, independently of the height $h$. Thus the results include $O=\mathbb Z$ with ordinary absolute height. Work with finite sets throughout. All logarithms are natural.

**Results.**

1. Each nondegenerate weighted box functional is a positive power of an ordinary tensor spectral point over $K$. For bounded height, or if some nonzero element has height less than one, the converse holds for every spectral point. This includes all finite fields, and fields with the height given by an absolute value.
2. With arbitrary height, each matrix-space slope functional $Z_\lambda$ of Section 4 and every positive power of it obey the weighted box inequalities. This works after grouping the sites into any three nonempty parts.
3. On three sites, subject to the rectangular asymptotic rank input in Section 6, these are all nondegenerate weighted box functionals giving a fixed identity edge its maximum normalized value. Thus the full-edge face is independent of height even when the box tests are integral.

The second result uses the matrix-space filtration on both sides of a proposed comparison. Its purpose is to produce distinguishing linear tests of only exponential height at tensor powers, despite the possibility of large denominators in arbitrary linear separation.

## 1. Definitions

We spell out the specializations of the following sources at revision 9924a353b78b2920c20fdf585ae0e302d6206451.

* [Weighted images and simulation](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/ForMathlib/AsymptoticSpectrum/Tensor/Image.lean) and [classes](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/ForMathlib/AsymptoticSpectrum/Tensor/Classes.lean).
* [Images in a hull](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/Hull.lean), [approximation](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/AsymptoticRestriction.lean) and [functionals](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/Functional.lean).

A weighted sample has a finite set of outcomes with weights in $O$ and a partition of those outcomes at each site. Replace it by the tensor of total weights on joint tuples of partition labels, filling absent tuples by zero. This replacement preserves every box reading. In an experiment sites may be merged, retaining all labels in each merged group. At each group a local question specifies a subset of its grouped labels. At a joint question read the sum of the weights in the resulting box. The joint questions form any finite list, with arbitrary sharing of each local question among them. Equivalently each group has a partition of the list into its question classes. Extra groups with no sites can impose zero-one masks. The attainable answer vectors $S$ on this list are the images. This formulation follows by taking local projections of a box, since a box in the partition definition contains every pair of question and outcome consistent with those projections. Product samples correspond to grouped tensor products, denoted by $\boxtimes$.

For pairs $(T,x)$ of a tensor and real charge, and a set $\mathcal B$ of such pairs, write $(T,x)\preceq\mathcal B$ if the following holds with some fixed finite subcollection of $\mathcal B$. For each $\varepsilon>0$, for all sufficiently large integers $N$, and for every $0\le k\le N$, each experiment and each answer $S$ of $T^{\boxtimes k}$ admit a list of at most $\exp(\varepsilon N)$ answers $R_j$ in the same experiment. Each comes from a product of $k$ members of the subcollection, with total charge $y_j$. For every vector $\phi$ over $O$ on the question list with $\sum h(\phi_i)\le\exp N$ one requires
$$
 \phi\cdot S\ne0\quad\Longrightarrow\quad
 \phi\cdot R_j\ne0\ \text{for some }j\text{ with } y_j\le kx+\varepsilon N .
 \tag{1}
$$
This is exactly the strict threshold test with trivial absolute value. Take the free threshold parameter to be $-kx-\varepsilon N$ to obtain (1). Conversely this is the largest parameter for which a nonzero left pairing could violate the strict conclusion.

A functional $F$ is nonnegative, multiplicative, takes the scalar unit to one and satisfies
$$
 (T,x)\preceq\mathcal B,\qquad F(Q)\le e^y\ \ ((Q,y)\in\mathcal B)
 \quad\Longrightarrow\quad F(T)\le e^x.
 \tag{2}
$$
Such a function is monotone for inclusion of attainable answers since exact simulation persists under products. Indeed when adjoining a common product factor one can include its local labels in the local questions, simulate simultaneously, and sum against its weights. Thus (2) can be stated on mutual simulation classes or on samples. A functional is called nondegenerate here if $F(\Delta_2)>1$, where $\Delta_d$ is the identity tensor with $d$ diagonal entries equal to one, shared by all sites.

A tensor spectral point means a nonnegative function over $K$ normalized at zero and scalar unit, monotone under arbitrary sitewise linear maps, multiplicative under $\boxtimes$ and additive under direct sums.

## 2. Normalization to a spectral point

First $F(0)=0$. The zero answer requires no terms at positive powers, so (2) bounds it by $e^x$ for arbitrary $x$ using the unit at charge zero. At power zero take the unit itself. We also have
$$
 F(\Delta_d)=d^r,\qquad r=\log F(\Delta_2)/\log 2\ge0
$$
for $d\ge1$, by multiplicativity and monotonicity under selecting diagonal labels. Compare powers of $d$ with consecutive powers of two.

Suppose $T,Q$ have entries in $O$ and $T$ is a sitewise linear image of $Q$ over $K$. For every $x$,
$$
 (T,x)\preceq\{(Q,x)\}.
 \tag{3}
$$
Indeed all entries of the local maps at power $k$, also after any merging, are monomials of degree $O(k)$ in a fixed finite list of field elements. There are polynomially many such formal monomials. Pulling back the experiment's zero-one matrices of local subsets produces matrices each of whose entries is a sum of at most exponentially many monomials. Each integer multiplicity has $O(k+1)$ binary digits. Consequently each pulled back matrix is a linear combination over $K$ of polynomially many zero-one matrices, using one mask per monomial and digit across all questions. This remains valid in positive characteristic by mapping the integer coefficients into the field. There are boundedly many nonempty site groups, and any masks from empty groups can simply be retained. Expanding multilinearly expresses the tested answer $S$ over $K$ as a sum of polynomially many scalar multiples of answers of $Q^{\boxtimes k}$. Hence (1) holds, uniformly for $k\le N$, since the number of terms grows at most polynomially in $N$. This proves (3).

By (2), $F$ is monotone for these maps, including arbitrary nonzero rescaling in either direction. Thus it extends uniquely and multiplicatively to tensors over $K$ by clearing denominators. It is at least one on nonzero tensors by selecting an entry. Rank decompositions give $F(T)\le\operatorname{rank}(T)^r$, since $T$ is a linear image of the diagonal of that size. So when $r=0$ it is the nonzero indicator. That indicator indeed obeys (2), by taking the experiment selecting individual entries and a unit coordinate test in (1), with $k=N$ and $\varepsilon$ arbitrarily small.

Suppose $r>0$. We need the sum inequality
$$
 F(T_1+\cdots+T_m)\le m^r\max_i F(T_i).
 \tag{4}
$$
This is the word-type argument of [the weighted sample sums](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/Sums.lean). Clear a common denominator. Use the finite collection $T_i\boxtimes\Delta_m$ with a common charge $x$ on all terms. To test a power of the sum, expand into words in the $T_i$ and group by letter multiplicities. Within one type, all word tensors are permutations of one fixed word tensor on each site. A shared diagonal label of size $m^k$ is enough to index all words of that type. At each group condition the tested subset on the word, permute positions accordingly, and suppress unused labels. This realizes the type sum by one answer from the collection at power $k$. Summing over the polynomially many types proves the relation with charge $x$ on the sum, giving (4) by (2).

Now put $f=F^{1/r}$. For any $T,Q$, the direct sum $(T\oplus Q)^{\boxtimes k}$ has $k+1$ groups of summands according to the number $i$ of occurrences of $T$. Each group is, up to permutations, the product of $T^{\boxtimes i}$, $Q^{\boxtimes(k-i)}$ and $\Delta_{\binom ki}$. Its value under $f$ is
$$
 \binom ki f(T)^i f(Q)^{k-i}.
$$
The maximum of these values is at most $f(T\oplus Q)^k$ by restriction and at least $f(T\oplus Q)^k/(k+1)$ by (4) with zero padding. The sum of the values is $(f(T)+f(Q))^k$. Taking roots proves additivity of $f$ and hence the first direction.

## 3. When every spectral point works

Let $f$ be any tensor spectral point over $K$, and $r>0$. Suppose the hypotheses of (2) hold with $F=f^r$. Take as experiment at power $k$ the list of all coordinate tuples of $T^{\boxtimes k}$, with separate sites and the coordinate at each site as its local question. Selecting singleton labels gives the entire tensor as answer $S$. Every competing answer is a sitewise zero-one linear image of its product tensor.

For bounded height, take $N=Ck$ with a fixed positive integer $C$ large enough that all tests over $O$ on this exponentially sized list have total height at most $e^N$ for large $k$. Alternatively, if a nonzero element has height less than one, multiply any given test by a high enough power of that element. In both cases (1) implies $S$ is in the $K$-span of the answers of charge at most $kx+\varepsilon N$. Otherwise clear denominators in a separating functional and apply the stated height observation.

Every such answer has $f$-value at most $\exp((kx+\varepsilon N)/r)$. A spectral point is subadditive under ordinary sums by folding the legs of a direct sum. Therefore
$$
 f(T)^k\le \exp(\varepsilon N)\exp((kx+\varepsilon N)/r).
$$
Take roots and let $\varepsilon$ decrease to zero. This proves the converse under the stated height assumptions.

## 4. The matrix-space slope functionals

We recall the [matrix-space filtration](../TensorSpectralGeometry/Filtration.md), giving the details relevant to the height estimate. Group sites into three nonempty sets and write a nonzero tensor $T$ over $K$ as a space $\mathcal M$ of matrices $B\to A$ by contracting the third group, dualizing the second group. Work on minimal spaces. Put $\mathcal M U=\sum_{M\in\mathcal M} MU$ for $U\le B$.

Take the largest nonzero subspace $U$ minimizing $\dim\mathcal M U/\dim U$, pair it with $\mathcal M U$, then repeat in the quotient. Write $(a_i,b_i)$ for the successive image and domain dimensions and $s_i=a_i/b_i$. The image dimension is submodular since the image span of an intersection lies in the intersection of the image spans. Subtracting the minimum slope times dimension shows that sums of minimizers minimize, so the largest exists. The slopes are positive and strictly increasing. A smaller or equal quotient slope would contradict minimality or maximality on its preimage. The diagonal quotient spaces of matrices are semistable, meaning their expansion on every subspace is at least their slope times its dimension. In bases adapted to the resulting flags, only blocks with row index at most column index occur.

For $0\le\lambda\le1$ set
$$
 Z_\lambda(T)=\sum_i a_i^\lambda b_i^{1-\lambda},\qquad Z_\lambda(0)=0.
$$
The following facts will also apply to filtrations with weakly increasing slopes and semistable diagonal pieces.
$$
 g_T(s):=\min_{U\le B}\big(\dim\mathcal M U+s\,\operatorname{codim}U\big)
       =\sum_i\min(a_i,sb_i)\qquad(s>0).
 \tag{5}
$$
Indeed if the intersection of $U$ with the domain flag gains $u_i$ dimensions at step $i$, the image flag on $\mathcal M U$ gains at least $s_i u_i$ by projection. Minimize this lower bound using $0\le u_i\le b_i$. A prefix of slopes at most $s$ gives equality. In particular the selected prefix of row blocks and the complementary column blocks cover the matrix support, with total cost (5) when columns cost $s$ each. Always
$$
 g_T(s)\le s^{1-\lambda}Z_\lambda(T).
 \tag{6}
$$

For $0<\lambda<1$ integration gives $Z_\lambda=\lambda(1-\lambda)\int_0^\infty g_T(s)s^{\lambda-2}\,ds$. Hence the value is independent of the filtration and monotone under restriction. Indeed (5) cannot increase on taking subspaces of matrices, mapping their outputs or precomposing on inputs, using the preimage of $U$ in the last case. Unused coordinates have no effect since they can be added or deleted by linear maps. Endpoints are the first two flattening ranks.

Direct sums merge the lists of slopes. Semistability tensorizes, since tensoring a matrix space with an identity preserves the expansion inequality by the equal-slope flag argument, and applying first $\mathcal M\otimes 1$ then $1\otimes\mathcal N$ multiplies the expansion bounds. The final image span is precisely that under $\mathcal M\otimes\mathcal N$. Order the product blocks by product slope. A nonzero block requires weak increase in every index, so this gives another triangular filtration with semistable diagonal pieces. Thus $Z_\lambda$ is additive and multiplicative, hence a spectral point. Grouping the original sites preserves restriction and products. For a direct sum, grouping also preserves it up to unused coordinates.

At power $k$ choose one type of block words contributing at least $Z_\lambda(T)^k/(k+1)^l$ to the sum, where $l$ is the number of blocks of $T$. Restrict both rows and columns to that type. Distinct words of the same type cannot be comparable coordinatewise. The resulting matrix space is block diagonal, with semistable diagonal pieces of the same slope. Even though the third coordinates are shared, the flag argument proves it is semistable on its total dimensions $a,b$. These satisfy
$$
 a^\lambda b^{1-\lambda}\ge Z_\lambda(T)^k/(k+1)^l .
 \tag{7}
$$

## 5. Exponentially bounded tests for arbitrary heights

Fix $\lambda$ and $r>0$. We prove (2) for $F=Z_\lambda^r$ with arbitrary $h$. The tension is that an arbitrary separating linear functional on the tested answers may need larger coefficients than (1) allows.

Assume to the contrary that $Z_\lambda(T)>\exp(x/r)$. Use a finite subcollection witnessing the relation in (2). Choose once and for all adapted bases as in Section 4 for $T$ and for each nonzero tensor in the subcollection. Include maps removing unused coordinates and their sections as needed. All these representations and maps involve only finitely many scalars in $K$.

Use the coordinate experiment of Section 3 at power $k$, and group its output into the chosen three groups, so each competing answer is a grouped linear image of its product tensor. In the answer $S=T^{\boxtimes k}$ take the row and column maps giving (7). Apply the same maps to all competing answers. Write $S'$ and $R'_j$ for the results. We may keep the third leg unchanged throughout. For $S'$ we have a semistable matrix space of dimensions $a,b$.

We explain first what size of test will suffice. We seek a product test on this grouped output consisting of a row covector and a column covector with coordinates in $\{0,1,-1\}$, and a single third coordinate. Pull it back to the original answer list using the two fixed power maps followed by the type selections. After clearing denominators the total height is at most $\exp(Ck)$ for some fixed positive integer $C$, for every such test and type and all large $k$. Indeed each power map has entries given by products of $k$ fixed entries with selections and permutations. Clear denominators in the fixed entries first. Every pulled-back entry is a sum of at most exponentially many products of $O(k)$ terms from a fixed finite subset of $O$. There are only exponentially many entries. Submultiplicativity and the triangle inequality for $h$ give the assertion. Clearing denominators multiplies the entire test by a common nonzero scalar.

Set $N=Ck$. Choose $\varepsilon>0$ small enough that
$$
 \varepsilon C+(x+\varepsilon C)/r<\log Z_\lambda(T).
 \tag{8}
$$
For large $k$ take any purported list of answers satisfying (1). Keep only those of charge at most $kx+\varepsilon N$, discarding zero answers. Their product tensors $W_j$ obey
$$
 Z_\lambda(W_j)\le e^{(kx+\varepsilon N)/r}.
$$

Use the product filtration of each $W_j$ before its maps into $R'_j$. At $s=a/b$ the cover in (5) uses $u_j$ individual rows and $v_j$ individual columns with
$$
 u_j/a+v_j/b=g_{W_j}(a/b)/a
 \le Z_\lambda(W_j)/(a^\lambda b^{1-\lambda}).
$$
The final inequality uses (6). By (7), (8) and the bound $\exp(\varepsilon N)$ on the list size, for some fixed $\gamma>0$,
$$
 \sum_j u_j\le a e^{-\gamma k},\qquad
 \sum_j v_j\le b e^{-\gamma k}.
 \tag{9}
$$
Transport the selected row and column basis vectors through the maps giving $R'_j$. Each $R'_j$ lies in the sum of the corresponding row-supported and column-supported spaces. A row and a column covector annihilating the respective lists of transported vectors therefore annihilate every $R'_j$ together.

**Short annihilators.** The vector entries, after common denominator clearing, are integer combinations of monomials in a fixed finite subset of $O$ of degree $O(k)$ with coefficients of absolute size at most $\exp(O(k))$. This assertion concerns integer representatives and holds in all characteristics. Indeed the bases on all product words are products of the finitely many chosen bases, followed by permutations. The intervening maps of the coordinate experiment have only zero-one entries, even when grouped. Composing these with the maps for the selected type involves sums over only exponentially many coordinates. Neither the subspaces detecting the cover nor any bases depending on the individual competing maps have to be solved for in this estimate.

Pair a binary row covector in $\{0,1\}^a$ with all the transported row vectors. For each individual pairing the same monomial description holds, because $a$ is at most exponential in $k$. There are only polynomially many formal monomials of the stated degree, so there are at most $\exp(\operatorname{poly}(k))$ possible values per pairing. By (9) the combined map on binary covectors takes at most
$$
 \exp\!\big(a\, e^{-\gamma k}\operatorname{poly}(k)\big)
$$
values. Thus one fiber has at least $2^a\exp(-o(a))$ points, with the relative error tending to zero even when $a$ stays bounded. An affine subspace of dimension $d$ contains at most $2^d$ binary points, by projection to $d$ independent coordinate positions. Subtracting a fixed point in that fiber consequently gives short annihilators spanning dimension $a-o(a)$ over $K$. Likewise the short column annihilators span dimension $b-o(b)$.

If all such pairs killed $S'$ on every third coordinate, its matrix space would send a subspace of column dimension $b-o(b)$ into a subspace of row dimension $o(a)$. This contradicts expansion by $a/b$. Hence one pair and one third coordinate distinguish $S'$ from every kept answer. Pulling back and clearing denominators as above gives a test of total height at most $\exp N$ contradicting (1). This proves the arbitrary-height assertion.

## 6. The full-edge face

On three sites let $E_{ij}(d)$ denote a size-$d$ identity matrix between sites $i,j$ with scalar at the remaining site. Every nondegenerate functional satisfies $F(E_{ij}(d))\le d^r$ by Section 2.

Take as additional input the rectangular bound of Alman, Conner, Michałek and Vassilevska Williams, [The sharp universal exponent for asymptotic tensor rank](https://hexagonmath.org/2612.05793v1), in the form used by [the boundary face theorem](../TensorSpectralGeometry/Filtration.md), Theorem 9. That theorem classifies all ordinary spectral points over the field $K$ taking value two on $E_{12}(2)$ as exactly the functions $Z_\lambda$ of Section 4. Applying it to $F^{1/r}$ and using Section 5 gives
$$
 \{F:F(\Delta_2)=F(E_{12}(2))=2^r\}
 =\{ Z_\lambda^r:0\le\lambda\le1\}\qquad(r>0).
$$
The parameter is determined by $F(E_{13}(2))=2^{r\lambda}$.

The rectangular bound is used only for exhaustion of the face. The extension of all its displayed members to bounded-height box comparisons uses the elementary separation argument above. For a field with bounded or shrinkable height, Section 3 describes the entire normalized space without that input. We do not claim that every spectral point gives a box functional for an arbitrary height on a domain. Nontrivial absolute values in the threshold test lead to a different comparison.

These are informal proofs.
