# Three estimates for isomorphism without computing the decomposition

We give a direct comparison for objects built from independent components, including rings and representations of varying quivers. A convexity argument handles arbitrary multiplicities. It needs neither a decomposition algorithm nor calibrated absolute orders. With accessible components the amplification is smaller. We then connect the five concrete domains to ordinary tensor isomorphism and give relativized examples showing why the growth rate of the error matters.

Use base-two logarithms and write $a(X)=|\operatorname{Aut}(X)|$. A total FUP procedure runs in polynomial time with exactly one accepting computation on every input in its domain. On a promise only calls satisfying the promise are allowed. A decision bit in total FUP is equivalent to membership in $\mathsf{UP}\cap\mathrm{coUP}$ by guessing a bit and using the corresponding verifier. A polynomial list of adaptive calls to total FUP procedures stays unambiguous by rejecting on unsuccessful subcomputations.

## 1. The comparison

Assume isomorphism classes form a free commutative monoid under a sum $\oplus$, with the empty sum treated separately if absent. Thus isomorphism is exactly equality of finite multiplicity vectors $x=(x_i)$ on the indecomposable types. In particular sum respects isomorphism and is associative and commutative on classes. Assume

$$
a(X)=\prod_i x_i!\,a_i^{x_i},
$$

where $a_i$ is the order for a single component of type $i$. The types need not be explicitly known. Repetition $kX$ and mixed sums must be constructible in time polynomial in the input bit length and $k$. Assume a known polynomial bound $B\ge1$ on the total number of components in the two inputs. Auxiliary parameters such as a fixed common field are preserved.

**Theorem 1.** To compare $X,Y$, form

$$
P=2kX,\qquad Q=2kY,\qquad R=kX\oplus kY.
$$

For their order contrast one has

$$
D_k=\log a(P)+\log a(Q)-2\log a(R)
=\sum_i\log\frac{(2kx_i)!\,(2ky_i)!}{\big((k(x_i+y_i))!\big)^2}.
$$

This is zero on equivalent inputs. On inequivalent inputs,

$$
D_k\ \ge\ \frac{k}{2\ln 2}\sum_{i:x_i+y_i>0}\frac{(x_i-y_i)^2}{x_i+y_i}
\ \ge\ \frac{k}{2B\ln 2}.
$$

Consequently three estimates of the logarithms with respective absolute errors at most $k/(16B)$ suffice. A common arbitrary additive offset is harmless. More generally the three offsets may be different provided their same linear combination vanishes. This includes every additive function of the summands and any unknown function of a common query format.

**Proof.** All the terms involving the $a_i$ cancel. Write $m=k(x_i+y_i)$, $h=k|x_i-y_i|$. For $m>0$ the natural logarithm of the factorial quotient is

$$
\sum_{j=1}^h\ln\frac{m+j}{m-j+1}
\ \ge\ \sum_{j=1}^h\frac{2j-1}{m+j}
\ \ge\ \frac{h^2}{2m}.
$$

Use $\ln t\ge 1-1/t$ and $h\le m$. Cauchy–Schwarz bounds the sum in the theorem below by $\|x-y\|_1^2/B$. The error of the contrast is at most $k/(4B)$. Test whether the observed contrast exceeds $k/(3B)$. The stated margins are strict and tolerate further absolute rounding error less than $k/(32B)$ in the contrast. $\square$

For rational estimates of the orders one can compare the estimated ratio raised to $3B$ with $2^k$ by exact integer arithmetic. A known multiplicative normalization on each query may first be divided out. An unknown normalization common to all three queries cancels automatically. If the oracle gives only a one-sided logarithmic error between zero and $E$, the contrast error is at most $2E$.

**Sharpness for this contrast.** For $x_i=t+1,\ y_i=t$ in one type and the reverse in a second type, $t\ge1$, the contrast is $O(k/t)$. Indeed $\ln(1+u)\le u$ bounds each natural-log contribution by $h^2/(m-h+1)$, with $h=k$ and $m=(2t+1)k$. Thus the dependence on $B$ cannot simply be dropped from this statistic, even at equal sizes.

### Smaller multipliers when components are available

For two single components $S,T$, the contrast is zero if isomorphic and $2\log\binom{2k}{k}\ge2k$ otherwise. Thus error at most $k/8$ on each estimate suffices. Group a polynomial list of components using all pair tests. Equality of multiplicities then decides the original problem. Here components may be supplied by total FUP and the order bounds need hold only on sums of copies of **at most two types**. Where query formats must match, first separate components by invariant format. The three orders concern the same format for every remaining comparison if the format adds under direct sum.

For a single component $S$, an upper estimate $U$ within factor $2^{k/(4P)}$ on $kS$ gives an upper approximation to $a(S)$ within $1+1/P$ for integer $P\ge1$. Round $(U/k!)^{1/k}$ upwards to the next multiple of $1/(4P)$, by integer powering and binary search. The root is at least $a(S)$ and at most $(1+1/(2P))a(S)$, by convexity of $2^x$ on $[0,1]$. For $m$ components use precision parameter $4mP$ for each and multiply by the correct multiplicity factorials. The resulting relative factor is at most $\exp(1/(4P))<1+1/P$. This step requires calibrated bounds, in contrast to decision. Its running time is polynomial in the input length, $P$ and the chosen multipliers when all order bit lengths are polynomial in the expanded input. A polynomially bounded $P$ can be supplied directly.

## 2. Error rates, integer scales and time

Let $N$ denote structural size, and assume all queries above have size at most $ak$ for a known positive integer $a$. A linear construction usually gives $a=O(n)$ for original structural size $n$, but the appropriate quantity is the actual expansion bound. If $f$ is a nondecreasing upper bound on absolute logarithmic error, it suffices to choose $k$ with

$$
f(ak)\le \eta k.
$$

Use $\eta=1/(16B)$ in Theorem 1 or $\eta=1/8$ for component comparison. For either method an FUP estimator gives a two-sided unambiguous decision when $k$ is polynomial and efficiently chosen. For $f(N)=cN^{1-\varepsilon}$, $0<\varepsilon\le1$, it suffices to take

$$
k=\max\{1,\lceil(ca^{1-\varepsilon}/\eta)^{1/\varepsilon}\rceil\}.
$$

A polynomially bounded prefactor $c$ depending on an unchanged auxiliary parameter, such as a power of the field bit length, is allowed. One can majorize constants and decrease $\varepsilon$ to a positive rational for polynomial-time conclusions. This proves the conditional amplification and the inverse-polynomial approximation assertion without evaluating a real root exactly.

### An inverse valid without regularity of the savings ratio

Write $g(N)=N/f(N)$ for $f>0$. The least sufficient integer multiplier for the displayed error criterion is

$$
k_*=\min\{k\ge1:g(ak)\ge a/\eta\},
$$

with infinity for an empty set. If $g$ is nondecreasing this equals $\lceil g^{-1}(a/\eta)/a\rceil$, where the inverse is the first integer crossing. Nondecreasing $f$ alone is insufficient. For $a=2,\eta=1/2$ take $f(1)=f(2)=f(3)=3/4$ and $f(N)=2$ for $N\ge4$. The first crossing of $4$ is at $3$, yet $k=2$ fails and $k_*=4$.

In general put $H(y)=\min\{N:g(N)\ge y\}$. Then

$$
\left\lceil H(a/\eta)/a\right\rceil\le k_*
\le\left\lfloor H(2a/\eta)/a\right\rfloor
$$

when the latter crossing occurs at $N\ge a$. Indeed round the second crossing **down** to a multiple of $a$ at least $N/2$ and use monotonicity of $f$. The qualification is automatic if $f(1)\ge\eta/2$. Thus even $\liminf f(N)/N=0$ suffices for finite multipliers at every scale, by using arbitrarily late crossings. Conversely bounded $g$ cannot support unbounded $a/\eta$. This is a statement about this error guarantee, not a lower bound against other algorithms. A running-time conclusion also requires a uniform way to select the multipliers, for example an effective majorant or a polynomial-time-in-$k$ test on successive $k$. Mere existence of real-valued bounds entails no such algorithm.

For fixed $\eta>0$ and $a$ growing, the following orders refer to this criterion, with harmless changes at bounded sizes.

| Error $f(N)$ | Multiplier |
| --- | --- |
| $cN^{1-\varepsilon}$ | $\Theta(a^{1/\varepsilon-1})$ |
| $N/2^{c(\log N)^\beta}$, $0<\beta<1$ | $2^{\Theta((\log a)^{1/\beta})}$ |
| $cN/(\log N)^d$, $d>0$ | $2^{\Theta(a^{1/d})}$ |
| $cN/\log\log N$ | $2^{2^{\Theta(a)}}$ |

These follow by solving $g(ak)\ge a/\eta$. For the third line $d>1$ gives subexponential dependence on $a$, $d=1$ exponential and $d<1$ superexponential. With $B$ polynomial in $a$, the first two complexity regimes persist for Theorem 1. In the third line the exponent becomes $O((aB)^{1/d})$, which explains the advantage of accessible components.

For original bit length $L$, expanded length at most $s(L,k)$ and estimator time $t$, three direct queries cost $\operatorname{poly}(L,k,t(s(L,k)))$ including rational operations. A polynomial number of component comparisons multiplies this by a polynomial in $L$ when the same expansion bound applies. For polynomial-time estimators and explicit polynomial expansions this is polynomial in $L,k$. If an error bound uses bit length instead of structural size and an expansion costs at most $ak^\gamma$ bits, the same substitution for $cN^{1-\varepsilon}$ gives decreasing error per copy only for $\gamma(1-\varepsilon)<1$. A dimension bound cannot simply be substituted for a dense table length.

## 3. The domains and their encodings

**Graphs and hypergraphs.** Disjoint union works for graphs and simple hypergraphs with explicit vertices and nonempty edges. Use connected components of the incidence graph, including isolated vertices. Size can be vertex count. Any isomorphism permutes components and the choices of isomorphisms inside matched components are independent. Thus the factorial formula holds. A single optional empty edge can be compared and removed before starting. Graphs are the two-uniform case. Conversely the incidence graph with its two vertex colors preserves the comparison problem and the automorphism order, since the edges have distinct neighborhoods. Colors are removed for decision by attaching $(n+1)c$ private leaves at each vertex of color number $c\ge1$ in a graph of order $n$, using consecutive joint color numbers. Distinct degree intervals recover the original colors, and the new leaves are recognizable by degree.

**Ordinary tensors.** Work over one explicitly presented finite field $K=\mathbb F_q$ with linear maps in each ordered mode. Use concise tensors of fixed order at least three with size the sum of the dimensions. Direct sum adds the formats coordinatewise. The [decomposition proof](../IsomorphismOrdersAndOrbitCharacters/Tensor.md) gives uniqueness of the embedded summands, their total FUP recovery and the factorial formula. In Theorem 1 only uniqueness and the formula are used. General inputs reduce to their supports after comparison of the format and support dimensions, treating the zero tensor directly. A map on the support extends by arbitrary invertible quotient maps and arbitrary maps from chosen complements into the support. Thus the order multiplier in a mode of dimension $n$ with support dimension $s$ is $q^{s(n-s)}|\mathrm{GL}_{n-s}(q)|$. The corresponding special-linear direct sum would impose coupled determinant constraints and is not asserted to satisfy the factorial formula.

**Unital associative algebras.** Take finite-dimensional unital associative $K$-algebras given by structure constants, with $K$-linear isomorphisms. Use direct product and dimension. Every direct product decomposition gives orthogonal central idempotents summing to one, and conversely such a list gives the product of the ideals $eA$, with respective identities $e$. Splitting until primitive terminates by dimension. If $e$ is primitive and $(f_j)$ another full primitive list, exactly one $ef_j$ is nonzero and it equals both $e$ and $f_j$. This proves uniqueness. Isomorphisms must permute the corresponding ideals, and independent choices extend, proving the factorial formula. The same argument applies to finite unital rings.

Here is the unambiguous extraction in the field case. Compute the center $Z$ by linear equations. In a finite commutative $K$-algebra $Z$, the number of primitive factors is the dimension of the fixed space of $x\mapsto x^q$. Indeed a primitive factor has no idempotents other than zero and one. For a fixed element $x$, the polynomial $t^q-t$ splits with distinct roots in $K$. If the minimal polynomial of $x$ had two or more roots, interpolation would give a nontrivial idempotent in $K[x]$. Thus the fixed elements of the factor are precisely the scalars. Frobenius is $K$-linear and is evaluated on a basis by repeated squaring. Guess a strictly sorted list of exactly the computed length, testing nonzero, orthogonality, idempotence, centrality and sum one. Every such list is the full primitive list, so precisely one guess survives. Form the factors using deterministic echelon bases.

**Finite unital rings.** The succinct presentation used here is an additive product of cyclic groups of explicitly specified orders with structure constants for all generator products. Use size $\lceil\log_2|R|\rceil$ for a nonzero ring. Direct products concatenate lists and use zero mixed products. The number of nonzero factors is at most this size and automorphism orders have polynomial bit length by the choices for generator images. For table input, conversion to this presentation is polynomial. For instance use one additive generator per element and all relations $[u]+[v]=[u+v]$, which give exactly the original additive group because sums reduce to single elements and negatives exist. Use [Kannan and Bachem's polynomial Smith normal form algorithm](https://doi.org/10.1137/0208040), retaining changes of basis to transport multiplication. An estimator promised only on full ring tables cannot in general be queried on the expanded products in polynomial time, since a table of $R^k$ has at least $|R|^k$ entries. In Section 4 we instead transfer the table problem through graphs.

For extraction, guess the sorted prime factorization of the additive order and verify by multiplication and deterministic primality testing. The Chinese remainder projections give additive primary subgroups. These are ideals and products of distinct primary subgroups vanish because the additive orders are coprime. Projecting the identity gives identities on the factors. In a $p$-primary factor $R$ with $p^eR=0$, first extract the primitive central idempotents of $R/pR$ by the field argument. For each one choose any fixed lift and iterate $x\mapsto3x^2-2x^3$. Its difference from $x$ is divisible by $x^2-x$ and its idempotence error is divisible by $(x^2-x)^2$ as polynomial identities. Thus after at most $\lceil\log_2 e\rceil$ iterations it is an idempotent $f$.

Centrality of this lift needs justification. Since the residue is central, $fR(1-f)\subseteq pR$. Multiplying on the two sides by $f,1-f$ shows $fR(1-f)=p fR(1-f)$, hence this corner vanishes. The other corner vanishes too. Two central idempotents lifting the same residue agree, since their cross differences $f(1-f')$ and $f'(1-f)$ are idempotents in a nilpotent ideal. This also proves orthogonality, completeness and primitivity of the lifted list. To present a factor $fR$ use the additive quotient by $(1-f)R$, imposing the images of the additive generators under $1-f$ as extra relations and transporting products by Smith form. Zero rings, if admitted, are handled separately.

**Quivers with allowed relabeling.** A quiver has a finite vertex set, a finite arrow set and ordered source and target maps. Allow loops and parallel arrows. Initially each vertex carries a positive-dimensional vector space over $K$, each arrow a matrix between its endpoint spaces. An isomorphism permutes vertices and arrows respecting incidence and equips each vertex with an invertible linear map intertwining corresponding arrows. Dimensions are charged explicitly, including those of isolated vertices. The operation is disjoint union of represented quivers. Weakly connected components are intrinsic, and the independent choices give exactly the factorial rule. Use vertex count plus total dimension as structural size, or also charge arrow count. The polynomial order bound follows from the two permutation factors and the vertex linear groups with explicitly charged dimensions.

Zero-dimensional vertices may also be allowed. For an input with $m$ arrows replace each zero space by a line, keep all incident maps zero and add $m+1$ zero loops there. Compare the original arrow counts first. The replaced vertices are precisely the vertices with more than $m$ loops. Removing the extra loops restores the original data up to the allowed arrow permutations. At a replaced vertex with $b$ original loops, the order acquires the factor $(q-1)(b+m+1)!/b!$ from the new line and the enlarged set of identical loops. Thus decision and exact counting reduce to the positive-dimensional case. For direct amplification on the original class including zero dimensions, use vertex count plus total dimension and the original weak components.

This choice of operation is essential. For a fixed quiver, adding spaces at corresponding vertices permits mixing repeated copies. Even the one-vertex no-arrow representation of dimension one has $k$-fold automorphism group $\mathrm{GL}_k(q)$ under that addition. It does not satisfy the required wreath-product order law.

## 4. From one restricted estimate to all five decisions

**Theorem 2.** An FUP upper estimate of factor $2^{cN^{1-\varepsilon}}$, with fixed $c>0$ and $\varepsilon>0$, on ordinary stabilizer orders of concise scalar-centroid three-tensors of cubic format over explicit finite fields suffices for two-sided unambiguous decision for all of the following.

1. Graphs and explicit hypergraphs.
2. Ordinary finite-field three-tensors, including rectangular ones.
3. Unital associative finite-dimensional algebras over a common explicit finite field.
4. Finite unital rings given by full operation tables.
5. Represented quivers with the relabelings of Section 3.

Here $N$ can be the sum of the three dimensions. A polynomial factor in the field bit length in the exponent is harmless. The field is kept fixed along each comparison. For the purely combinatorial reductions one fixed finite field suffices. The same conclusions follow if the starting estimate instead uses automorphism orders of unital associative algebras with center $K$, radical of cube zero and semisimple quotient $K^3$, with $N$ the algebra dimension.

**Proof.** The [triangular algebra and multiplication tensor construction](Cubes.md) sends a concise bilinear map $U\times V\to W$ of total dimension $s$ to an algebra with diagonal $K^3$ and upper corners $U,V,W$, of dimension $s+3$. Its automorphism order is $q^s$ times the ordinary tensor stabilizer order. Its multiplication tensor has three sides $s+3$, scalar centroid and a further order multiplier $|A^\times|^2$. These multipliers depend only on field and format. Thus for the three equal-format queries of Theorem 1 the multipliers cancel. This proves item 2 under either hypothesis. Repetitions of a concise tensor and mixed sums remain concise, by independence of the direct summand supports. No decomposition algorithm is needed in this step.

For any unital associative algebra $A$ the ordinary equivalence of multiplication tensors is exactly algebra isomorphism. Indeed an isotopy $h(xy)=f(x)g(y)$ with invertible linear maps from $A$ to $A'$ satisfies $h(x)=f(x)b=a g(x)$ for $a=f(1), b=g(1)$. Both multiplications are bijective, hence $a,b$ are units. Substitution shows that $x\mapsto a^{-1}h(x)b^{-1}$ is a unital isomorphism. Conversely every isomorphism gives such an isotopy. Thus item 3 follows. For graphs and hypergraphs one can use the [explicit graph tensor encoding](../IsomorphismOrdersAndOrbitCharacters/Orbits.md), or the quiver construction below by taking both directed orientations of every graph edge, all vertex dimensions one and all matrices the identity. The quiver then recovers graph incidence. A ring table reduces to a vertex-colored graph by taking one element vertex per element, one operation vertex per ordered pair and operation, and three differently colored incidence vertices connecting that operation vertex to its two inputs and output. The operation color distinguishes addition and multiplication. Each isomorphism extends uniquely since the ordered input pair determines the operation vertex, and each graph isomorphism restricts to a ring isomorphism. This proves item 4 via item 1. This reasoning makes no polynomial-size table assumption for succinctly given rings.

### Represented quivers as arrangements

Let $v,m$ be the vertex and arrow counts and $V=\bigoplus_i V_i$ of dimension $d$. Compare these parameters first, and handle the empty quiver directly. In $W=V\oplus V\oplus V$ use the following multiset of subspaces, with separate occurrences regarded as separate labels.

* Take the three coordinate copies of $V$ and the two diagonal copies on coordinate pairs $(1,2)$ and $(1,3)$. Repeat each of these five distinguished spaces with its own multiplicity, respectively $m+v+1$ through $m+v+5$.
* If $v>1$, take the subspaces $V_i$ in the first coordinate, each once. For $v=1$ the sole vertex space is already known.
* For each arrow $a:i\to j$ with matrix $A_a$ take
  $$
  L_a=\{(x,A_ax,z):x\in V_i,\ z\in V_j\}.
  $$

None of the latter two types equals a distinguished space. Each arrow space has nonzero first and third projections and contains a nonzero vector supported on the third coordinate. The five high multiplicities therefore identify the distinguished spaces individually. Their joint stabilizer in $\mathrm{GL}(W)$ is precisely $\operatorname{diag}(g,g,g)$ because the first three force a block diagonal map and the last two equate its blocks. The vertex spaces recover the vertex permutation. For an arrow space its first and third projections recover **both** endpoints, even for zero matrices. Projecting to the first two coordinates recovers the graph of its matrix. Thus preserving the multiset with an indicated permutation of occurrences is exactly an isomorphism of represented quivers with independent permutations of the five sets of repeated distinguished spaces. This construction handles loops, equal parallel arrows and arbitrary characteristic.

### Arrangements as unital associative algebras

For the resulting list of nonzero spaces $L_i\subset W$, $1\le i\le r$, use orthogonal idempotents indexed by $0,1,\ldots,r,\infty$ with scalar diagonal corners. Use only the off-diagonal corners

$$
A_{0i}=K,\qquad A_{i\infty}=L_i,\qquad A_{0\infty}=W.
$$

Multiply composable off-diagonal elements by scalar multiplication followed by the inclusion $L_i\hookrightarrow W$, and take all other off-diagonal products zero. With the diagonal acting by its endpoint scalars this is associative and unital. The strictly upper part $J$ is the radical since it is nilpotent and the quotient is a product of fields. Its cube vanishes. The center consists of common scalars, since central elements commute with the diagonal idempotents and then with the nonzero corners.

An algebra isomorphism permutes the diagonal idempotents modulo $J$. Any complete ordered lift $(f_j)$ of the target idempotents $(e_j)$ in matching order has the form $u e_j u^{-1}$ for a unique $u\in1+J$. Indeed $u=\sum_j f_j e_j$ is such a unit since $f_j u=u e_j$, and the simultaneous centralizer in $1+J$ is trivial by the absence of diagonal radical corners. After this correction, the nonzero off-diagonal pattern distinguishes $0$ as the source and $\infty$ as the sink, leaving a permutation $\pi$ of the middle positions. The map on $W$ is a linear isomorphism $g$, the map on $A_{0i}$ is multiplication by some $\alpha_i\ne0$, and multiplication forces the map on $L_i$ to be $\alpha_i^{-1}g|_{L_i}$. Hence $g L_i=L'_{\pi(i)}$, and every such arrangement isomorphism extends for each choice of the scalars and each conjugating unit. In particular

$$
|\operatorname{Aut}_K(A)|=
q^{\dim J}(q-1)^r
\left(\prod_{j=1}^5(m+v+j)!\right)
|\operatorname{Aut}(Q,\rho)|.
$$

The dimensions are polynomial in the explicit input because $r=O(v+m+1)$ and $\dim J=r+3d+\sum_i\dim L_i$. Construct subspace bases deterministically. This proves item 5 using item 3, and completes the proof of Theorem 2. $\square$

The theorem transfers **decision** by explicit reductions. It does not give a converse transfer between every pair of domains. In particular the ring-table reduction uses a different encoding from the succinct ring amplification in Section 3.

## 5. Exact counts after decision for four of the domains

**Theorem 3.** Under Theorem 2, automorphism orders and transporter counts are in total FUP for graphs, explicit hypergraphs, ring tables and represented quivers. The quiver conclusion also follows from two-sided unambiguous decision just for the unlabelled quiver problem of Section 3 over the same field.

For graphs use the usual point stabilizer chain. Whether a point can have a particular image with earlier points fixed reduces to colored comparison. The product of the orbit sizes is the order. Hypergraphs and ring tables use the order-preserving **colored** encodings in Section 4. Removal of colors need preserve only the subsequent decision queries. For every action the transporter count is zero on inequivalent inputs and the source order otherwise.

For represented quivers project the automorphisms to permutations of vertices and arrows. Compute the order of this image by the same point stabilizer method, allowing colors on both sorts. To eliminate colors, subdivide every arrow by a new midpoint space equal to its source space. Put the identity on the first half and the old arrow on the second. Distinct midpoint vertices now carry arrow colors. Give original and midpoint vertices disjoint color palettes, encoding color $c$ by $c$ new zero loops. Subdivision leaves no other loops. Thus the marked pieces are recognizable and the identity forces the midpoint map to be the source map. This gives the required decision equivalence, including for original loops.

The kernel is the unit group of the endomorphism algebra $E$ of the fixed labeled representation, given by the linear equations $g_j A_a=A_a g_i$ for $a:i\to j$. Compute a basis and the structure constants by linear algebra. Here is a direct derivation of the unit count, so no oracle for fixed-quiver automorphism orders is required.

### Recovering the radical and counting units

Let $E$ be any finite-dimensional unital algebra over $K$ of characteristic $p$, $J$ its Jacobson radical and $D=\dim_K E$. By the finite-dimensional semisimple structure theorem and Wedderburn's finite division ring theorem,

$$
E/J\cong\prod_i M_{s_i}(K_i)
$$

with $K_i$ finite extensions of $K$. Write $m_i$ for the multiplicity of the $i$th simple module in the left regular module. These are positive and at most $D$, since the regular module surjects onto every simple module. In a basis adapted to a composition series, left multiplication $L_{xy}$ is block triangular. Consequently

$$
\det_K(I+z L_{xy})
=\prod_i \det_K(I+z x_i y_i\mid K_i^{s_i})^{m_i},
$$

where subscripts mean images in the indicated matrix factor. This formula is used only to prove correctness.

Start with $E_0=E$. Given a basis of $E_t$, define $E_{t+1}$ inside it by vanishing of the coefficient of $z^{p^t}$ in the displayed determinant for every $y$ in a basis of $E$. Inductively $E_t$ is the preimage of the factors with $p^t\mid m_i$, meaning the other coordinates vanish. Indeed for $x\in E_t$ the indicated coefficient is

$$
\left(\sum_{i:p^t\mid m_i}
(m_i/p^t)\operatorname{Tr}_{K_i/K}(\operatorname{tr}(x_i y_i))\right)^{p^t}.
$$

This follows by pulling the common Frobenius power outside the product and taking the linear term. Apply inverse Frobenius to the coefficients evaluated on basis pairs to obtain an ordinary linear system. The field trace pairing is nondegenerate since finite fields are separable, and the matrix trace pairing is nondegenerate by matrix units. Varying $y$ hence kills precisely the factors with $p^{t+1}\nmid m_i$. This proves the induction. Stop when $p^t>D$, giving $J$. The whole procedure uses polynomially many operations on explicit matrices, including characteristic polynomials over the given field. No enumeration over field elements is needed.

Extract the primitive central factors of $E/J$ unambiguously as in Section 3. For each, the center dimension gives $e_i=[K_i:K]$ and the factor dimension gives $s_i^2 e_i$. Every unit modulo $J$ lifts to a unit, since $1+J$ consists of units by nilpotence. Thus

$$
|E^\times|=q^{\dim J}
\prod_i\prod_{j=0}^{s_i-1}
(q^{e_i s_i}-q^{e_i j}).
$$

This supplies the kernel order. Multiplying by the permutation image order proves Theorem 3. $\square$

In particular for represented quivers the following are equivalent. One has two-sided unambiguous comparison, one has exact FUP orders, or one has the sublinear power-law upper estimates of Section 2 in FUP on disjoint unions of at most two connected types. The implications use, respectively, Theorem 3, restriction of exact orders, and component comparison. This does not require recovering a preferred basis for every vertex space.

## 6. What relativizes

Two distinct definitions must be separated here. The two-score class $M_2^A$ is the nonemptiness of polynomial-time oracle witness sets with a unique winner at the highest occupied level. Ignoring scores puts it in $\mathsf{NP}^A$ for every oracle $A$. The [relativized hierarchy proof](../GraphAndTensorIsomorphismRecovery/Recovery.md) separates it from FewP in one oracle, not from NP.

A different condition uses a positive $\#\mathsf P^A$ count $h$ and a total $\mathsf{FUP}^A$ value $u$ with $h(x)\in\{u(x),u(x)/2\}$. Membership means the first case. Call this the **two-count condition** here. It does not require that the lower count vanish, or that there be a unique top witness.

### A two-count separation on atoms

**Theorem 4.** For a recursive oracle $A$ the two-count condition with $u$ in FP can hold for a language in neither $\mathsf{NP}^A$ nor $\mathrm{coNP}^A$. It can hold on atoms of a genuine free commutative monoid with a multiplicative upper estimate, with every object count in $\#\mathsf P^A$.

**Proof.** For $n\ge2$ reserve a block of $2^n$ oracle positions addressed by $(n,y)$ with $|y|=n$, with a self-delimiting unary parameter. Set either half or one quarter of the bits to one. On $1^n$ take $h$ to be the number of marks, $u=2^{n-1}$, and membership to mean half. On other inputs use $h=1,u=2$. The count guesses one address within the block.

Enumerate polynomially clocked nondeterministic oracle machines, each once for each polarity. Choose $n$ large and fresh so the clock is less than $2^{n-2}$. Fix all other accessible blocks legally, defaulting to quarter density for unset ones. Start with a setting on which the machine being tested ought to accept, half for a membership machine or quarter for a complement machine. If it rejects, keep that setting. Otherwise preserve one accepting path and change the density to the opposite choice. There are fewer than $2^{n-2}$ constrained positions, so both the number of queried ones and of queried zeroes fit the new quotas. The path still accepts, incorrectly. Freeze all accessible lengths before proceeding. These finite choices may be made in fixed order, giving a recursive oracle. In fact the same argument works against machines clocked by $\lfloor 2^{n-3}\rfloor$ for all sufficiently large $n$, hence against nondeterministic subexponential time in either polarity.

For the monoid take explicit multisets of atomic labels with one label per $n$. Give an atom a cyclic group of order $h(1^n)$, and the multiset with multiplicities $m_n$ the corresponding product of wreath products. Its order and upper estimate are

$$
\prod_n m_n!\,h(1^n)^{m_n},
\qquad \prod_n m_n!\,u(1^n)^{m_n}.
$$

For the count guess a permutation on each set of copies and a marked address independently for every copy. On $k$ copies of **one atom** the estimate is exact or has factor $2^k$. This is a statement about the count and estimate. The monoid's actual isomorphism problem here is simply equality of multisets. $\square$

**Why the atom restriction matters.** A formula $h(kX)=k!h(X)^k$ for every object, together with genuine associative repetition and positive invariant counts, is inconsistent. Applying it to $4X$ gives $24h(X)^4$, while $2(2X)$ gives $8h(X)^4$. Even without associativity, requiring the ratio $u/h$ to be at most two on every base input while both functions have this power law on every input excludes a ratio of two anywhere, by squaring. Legal powers in the multiset model instead use $(km_i)!$ on each type.

For the two-count condition, a one-sided upper estimate for $k$ copies of an atom within any factor **strictly below $2^k$** suffices to recover the answer. Compare it with $k!u(x)^k$. It reaches this threshold in the high case and falls short in the low case. This works even for one supplied polynomially constructible $k$, with the same oracle available throughout. It is an interval separation argument and relativizes. It requires neither a strict submultiplicative inequality between estimates at different powers nor a uniform sublinear exponent. The two allowable intervals touch at factor $2^k$.

For ordinary component orders, the exact power rule $U(kS)=k!U(S)^k$ on each indecomposable $S$ forces $U(S)=a(S)$ if the logarithmic error is $o(k)$ there, by division by $k$. This does not imply exactness on mixtures without a further rule. For instance use the exact order on pure powers and twice the exact order on all mixtures. Theorem 1 itself concerns mixed comparisons and works even if pure powers are already evaluated exactly.

## 7. A time lower bound for mixed comparisons relative to an oracle

**Theorem 5.** Let $g(N)\ge1$ be integer valued with polynomial-time comparisons on unary sizes. Let $r(n)\le n$ be a polynomial-time computable nonnegative integer with $r(n)/\log n\to\infty$. Suppose for a constant $c$ that

$$
n\le N,\quad n<g(N)\quad\Longrightarrow\quad 2^{r(n)}\le (N+1)^c.
$$

Relative to a recursive oracle there is a system of disjoint sums with explicit atomic decompositions, polynomial-time verifiable isomorphisms and an FP upper estimate of factor $2^{N/g(N)}$ exact on all powers of single atoms, for which **nonisomorphism** on two atoms of size $n$ is outside nondeterministic time $2^{o(r(n))}$.

**Proof.** Row $n\ge1$ consists of addresses $(1^n,z)$ with $|z|=r(n)$ and contains at most one mark. There are two presentations $X_n,Y_n$ of size $n$, with only identity automorphisms. Distinct indices are inequivalent. At the same index the cross arrows exist precisely when there is a mark, and are uniquely encoded by its address and direction. They are mutual inverses. Take finite lists, with isomorphisms given by permutations of positions and constituent arrows. Composition acts position by position. These data give actual groups and the factorial order law on equivalence classes. Every arrow can be checked in polynomial time relative to the oracle.

For a list of total size $N$, determine equivalence at all occurring indices $n<g(N)$ by exhaustive row inspection, possible in polynomial time by hypothesis. At each remaining index merge the two types for the estimate. If $x_n,y_n$ count the two presentations, this can only increase the order, by a factor at most $\binom{x_n+y_n}{x_n}\le2^{x_n+y_n}$. The sum of these remaining multiplicities is at most $N/g(N)$. A pure power of an atom incurs no loss.

Enumerate nondeterministic oracle machines with a clock of $\lfloor 2^{r(n)/2}\rfloor$ steps on the pair $(X_n,Y_n)$. At each stage choose a fresh sufficiently large $n$, initially leave its row empty, and fix all other unset rows within reachable query lengths to empty. If the machine rejects, keep row $n$ empty. If it accepts, mark a position in that row missed by one accepting path. The path survives, and in either case the machine errs. Freeze this whole finite range including row $n$ and increase the cutoff at each stage. This defines a recursive oracle, and the enumeration with clock covers every claimed smaller time bound by including machines repeatedly at unbounded sizes. $\square$

For $g(N)=\max(1,\lfloor\log_2 N\rfloor^d)$ take $r(n)=\lfloor n^{1/d}\rfloor$ for fixed positive integer $d$. For $g(N)=2^{\lfloor(\lfloor\log_2 N\rfloor)^{1/d}\rfloor}$ take $r(n)=\min(n,\lfloor\log_2 n\rfloor^d)$ for integer $d\ge2$. These exhibit exponential and quasipolynomial scales predicted by inverting the growth profile. The separation concerns general relativized systems. It gives no lower bound for graphs, tensors or algebras.
