# Rigidity of optimal binary cube decompositions

The marker method of [Obozov et al., sections 6–8](https://hexagonmath.org/pdf/2612.02107v1) extracts a basis over an extension field from equality in a lower bound. We give a condition under which equality forces a binary basis and determines **every column** up to a system of linear equations. This connects the slice configurations of [Tomov](https://hexagonmath.org/pdf/2612.06018v1) to arithmetic descent, the rank questions of [Ganz](https://hexagonmath.org/pdf/2612.04006v1) and the extension-field constructions of [Tomar](https://hexagonmath.org/pdf/2612.04554v1) and [his higher-order sequel](https://hexagonmath.org/pdf/2612.04849v1).

Let $M,X$ be binary vector spaces, $d=\dim M>0$. Write $S$ for a symmetric tensor in $(M\oplus X)^{\otimes3}$ which is a sum of binary cubes. Its length is the least number of cubes. Assume all entries with at least two marker slots (slots in $M$) vanish. Let the one-marker slices give an injective map

$$
Q:M^*\longrightarrow \bigwedge^2 X,\qquad r\wedge s=r\otimes s+s\otimes r .
$$

These matrices are alternating. The two-plane of a rank-two matrix is its column space. Let $R$ denote the pure data part on $X$. We assume the projective rank-two locus of the image of $Q$ over an algebraic closure is **finite**. This implies that any two distinct planes in that locus are disjoint except at zero. Otherwise the corresponding wedges have a common factor and every point on their joining line has rank two.

## Theorem 1. Saturation forces affine planes

One has length at least $4d$. Every decomposition of length $4d$ is, up to order, obtained as follows.

* Take a **binary** basis $u_i$ of $M^*$ with $Q(u_i)=r_i\wedge s_i$ of rank two. Let $\eta_i$ be the dual basis of $M$.
* For each $i$ use exactly the four columns $(\eta_i,t_i+\alpha r_i+\beta s_i)$ with $\alpha,\beta\in\mathbb F_2$. Choose translations so the pure data part is $R$.

In particular the rank-two basis condition cannot in general be tested just over an algebraic closure.

**Proof.** By independent slices we may use row reduction on the list of their upper-triangular entries, changing marker basis so that each slice has a private entry. Thus [Obozov et al., Theorem 6.1](https://hexagonmath.org/pdf/2612.02107v1#page=7) gives the lower bound. Suppose equality holds and write the columns as $(m_j,z_j)$. They are nonzero and distinct, since otherwise deletion or cancellation would violate the bound. No marker $m_j$ vanishes, since deleting such a column would preserve the hypotheses.

We explain precisely the ingredients of their equality argument that we use. Work over the algebraic closure of the rational function field in three independent generic data covectors $a,b,c$, over the algebraic closure of the binary field. In the column index space with its ordinary dot product put

$$
Wv=(v(m_j))_j,\quad D_x=\operatorname{diag}(x(z_j)),\quad
A_xv=D_xWv,\quad L=\operatorname{im}W.
$$

The map $W$ is injective by slice independence, $L$ is totally isotropic and $A_xv\in L^\perp$ by the vanishing marker entries (repeat one binary marker for the first orthogonality). Write bars for classes in $H=L^\perp/L$, a nondegenerate space of dimension $2d$. In a binary basis write $v^{[2]}$ for entrywise square. Then

$$
\langle\bar A_xv,\bar A_yv\rangle=Q(v^{[2]})(x,y).
$$

By Lemma 6.3 and sections 8.1–8.3 of the same paper the maps $\bar A_a,\bar A_b$ together give an isomorphism from two copies of the marker dual onto $H$, and in the expression

$$
\bar A_c=\bar A_a T+\bar A_b U
$$

the operators have a common eigenbasis $v_i$, with every $Q(v_i^{[2]})$ of rank two. Indeed the first assertion follows from the isotropic images and the nondegenerate cross pairing of their Lemma 8.1, and the second is their orthogonal eigenbasis argument.

By finiteness the projective lines of the $v_i$ are constant over the algebraic closure of the binary field. Indeed the rank-two locus is cut out by vanishing minors in projective space since the slices are independent and alternating, and squaring is bijective on the constant field. Normalize the representatives there. The eigenvector identity for $c$ now implies

$$
P_i=\{\bar A_x v_i:x\in X^*\}\quad\text{over the extended field}
=\operatorname{span}(\bar A_a v_i,\bar A_b v_i).
$$

Indeed the quotient by the right side is defined without $c$, so the coefficients of its independent indeterminates vanish. Thus the $P_i$ form a direct sum. Their pairings internally are nondegenerate by the rank-two identity. Write $K_i$ for the kernel of $x\mapsto\bar A_xv_i$. It is precisely the annihilator of the column plane of $Q(v_i^{[2]})$. For $i\ne j$ the restriction of $x\mapsto\bar A_xv_j$ to $K_i$ has rank two by disjointness of the column planes.

For $x\in K_i$ write $D_xWv_i=\sum_j f_j(x)Wv_j$ with linear coefficients. For $x,y\in K_i$ commute the two diagonal matrices and pass to $H$. The direct sum gives

$$
f_j(x)\bar A_yv_j=f_j(y)\bar A_xv_j
$$

for each $j$. The rank-two restriction just proved forces $f_j=0$ for $j\ne i$. Thus **every** $D_x$ with $x\in K_i$ acts by a scalar on $Wv_i$. In particular differences of the data vectors on its support lie in the column plane of $Q(v_i^{[2]})$.

First the binary data values on it lie in an affine plane over the extension, so at most four distinct values occur, by invariance of binary matrix rank on extension. They span that plane affinely since the kernel of $x\mapsto \bar A_xv_i$ would otherwise have codimension at most one (constant evaluations vanish in the quotient). Hence the plane is binary. To address possible repeated data values, first note that the binary plane has a unique nonzero binary wedge, so by injectivity and binary row reduction the projective line of $v_i$ is binary. Renormalize all $v_i$ over the binary field.

For this normalization the sum of the data values on each support is zero and the support has even size by the marker vanishings. On an affine binary plane these conditions say the four multiplicities all have the same parity, by equating coefficients along the two directions. All must be odd since the sum of the outer squares is the nonzero slice.

At each data value $z$ collect the columns there into a binary matrix $N_z$ with rows indexed by the $v_i$ and entries $v_i(m_j)$. Two distinct supporting affine planes meet in at most one point. Hence the dot product of any two different rows there vanishes by the *global* orthogonality in $L$. Likewise every cubic moment involving at least two distinct rows vanishes there by the global three-marker condition. The rows belonging to planes through $z$ have norm one and are independent. Summing these lower bounds on the number of columns over $z$ gives exactly $4d$, so each is sharp and those rows form an orthonormal basis. The coordinatewise product of two distinct such rows pairs to zero against every basis row by the cubic moments, hence vanishes. Thus the basis is a permutation basis. This proves that the original marker columns are precisely the dual vectors $\eta_i$ once at each of the four values on their plane.

Conversely summing the four cubes of a block kills the entries with two or more markers and contributes $\eta_i\otimes(r_i\wedge s_i)$ in the specified slot order. The pure data test completes the proof. ∎

## Theorem 2. A single affine obstruction and cancellation at the lower bound

Fix an unordered binary wedge basis as in Theorem 1. Put

$$
R_*=\sum_i\sum_{\alpha,\beta\in\mathbb F_2}
(\alpha r_i+\beta s_i)^{\otimes3},\qquad
\Phi\colon \bigoplus_i X/\langle r_i,s_i\rangle\longrightarrow\bigwedge^3 X,\quad
(t_i)\longmapsto\sum_i r_i\wedge s_i\wedge t_i .
$$

Use the full alternating embedding into tensors, adding all permutations in characteristic two. For this basis the number of unordered optimal decompositions at the lower bound is zero unless $R-R_*\in\operatorname{im}\Phi$, in which case it is $2^{\dim\ker\Phi}$. Moreover for direct sums of such problems, saturation holds exactly when every summand saturates, and the numbers of decompositions at saturation multiply.

**Proof.** Expanding the four cubes of a translated plane leaves the change $r_i\wedge s_i\wedge t_i$, since only terms containing both direction variables survive the sum. Translations give identical blocks exactly modulo the direction plane. Theorem 1 recovers the marker basis from the columns, so different bases are disjoint choices. In a direct sum ranks add on block matrices. Thus every rank-two line belongs to one factor, the locus remains finite, and the bases split. A translation out of its factor contributes in the component with two slots in the originating data space and one in the destination. These terms can cancel only if each outside projection vanishes, by independence of the wedges within the factor. This proves both claims. ∎

### Surface application

For any connected closed simplicial triangulation over the binary field let $X$ have separate vertex and triangle coordinates. For edge $e$ put $a_e$ equal to its endpoint sum and $b_e$ to its incident triangle sum. Take the alternating space spanned by $a_e\wedge b_e$, using independent marker slices spanning it. This is the alternating version of [Tomov's surface flags](https://hexagonmath.org/pdf/2612.06018v1).

If there are $m$ edges the only relation is the all-ones relation. Indeed the vertex-by-triangle block of a combination has zero column at a triangle precisely when the three coefficients agree, and triangle adjacency is connected. Rank two of the alternating matrix is equivalent to rank one of that block. Its nonzero columns then have identical support of size at least two, since each has coordinate sum zero. Two vertices there determine an edge $e$ and all nonzero columns must belong to its incident triangles. The union of these two triangles is a closed disk and its complement is connected. Paths in the complement avoiding vertices and transverse to edges connect the remaining triangle interiors, so their zero columns force all coefficients off $e$ to agree. Every other edge belongs to a remaining triangle. Thus the projective rank-two locus consists exactly of the $m$ edge lines, even after extension.

Consequently the only candidates for length $4(m-1)$ are the bases omitting one edge. In fact **at most one omission works**. On any pure data tensor read its entries with the first two indices equal as a matrix. On $R_*$ this gives the sum of the chosen edge wedges, hence the omitted edge wedge by the sole relation. It vanishes on every translation correction. Thus a single matrix comparison followed by one linear image test gives the exact answer and all optimal decompositions when equality holds. The bound is achieved, for example, by taking the untranslated data tensor for any chosen omission.

## Theorem 3. Recovering the descent obstruction from analytic rank

Let $A=\prod_j\mathbb F_{2^{n_j}}$ be a finite product of finite fields of total binary dimension $d>0$. Use $M^*=A$ and identify $X^*=A\oplus A$. Define

$$
Q(v)((x,y),(x',y'))=\operatorname{Tr}_{A/\mathbb F_2}(v(x y'+x'y)).
$$

Fix binary bases in the two halves, using the primitive idempotent bases when the algebra is split. Write the cross matrix of $Q(1)$ as $(c_{ij})$ and use pure data tensor

$$
R=\sum_{ij}c_{ij}\sum_{\alpha,\beta\in\mathbb F_2}
(\alpha e_i+\beta f_j)^{\otimes3}
$$

with $e_i,f_j$ the corresponding data basis vectors. The resulting signatures have these properties.

1. All their slice spaces of the same total dimension become equivalent after algebraic closure. Binary length equals $4d$ exactly when every $n_j=1$. In that case there is a unique unordered decomposition at this length.
2. For the trilinear one-marker tensor, the analytic ranks over extension degrees $L,2L,\ldots,dL$, where $L>d$ is any prime with $2^L>16(d+1)^2$, determine the entire multiset of the $n_j$ once $d$ is given. In fact an extension of degree $k$ in this list detects exactly $\sum_{n_j\mid k}n_j$ fixed geometric wedge lines by rounding one real number.

**Proof.** The signature is a sum of cubes. Each symmetric term on three distinct basis vectors is the sum of cubes of all subset sums of these vectors by inclusion-exclusion in characteristic two. This covers every one-marker term, and the pure data tensor is already given by cubes.

Over an algebraic closure the algebra splits into $d$ independent coordinates and the trace adds them. Thus the rank-two points are precisely the individual coordinate wedges on mutually complementary planes. Frobenius acts on them with cycle lengths $n_j$, so Theorem 1 requires every length to be one. 

In the split case use the stipulated bases. Then the displayed prescription is exactly the untranslated tensor. The translation map of Theorem 2 is injective because a wedge involving both basis vectors of one plane and a single vector outside it identifies that plane uniquely. This proves uniqueness under this basis convention.

Put $q=2^k$. The analytic rank over $\mathbb F_q$ is $-\log_q P_k$ where $P_k$ is the probability over two independent uniform data covectors that the contraction is zero for every marker. This follows by averaging a nontrivial additive character in the marker variable. By the perfect trace pairing the event is precisely vanishing determinant of the two rows over the extended algebra. A cycle of length $n_j$ becomes $g_j=\gcd(k,n_j)$ cycles of length $a_j=n_j/g_j$ under the $k$th power of Frobenius, giving fields of cardinality $q^{a_j}$. Counting invertible pairs of rows gives

$$
P_k=q^{-d}\prod_j (1+q^{-a_j}-q^{-2a_j})^{g_j}.
$$

There are at most $d$ factors after expanding multiplicities. Each increment over one is between zero and $1/q$. Let $f_k=\sum_{n_j\mid k}n_j$ count the factors with $a_j=1$. The sum of increments differs from $f_k/q$ by at most $d/q^2$. Products involving two or more increments sum to at most $\sum_{h\ge2}(d/q)^h\le 2d^2/q^2$. Consequently $q(q^dP_k-1)$ rounds to $f_k$. For $k=iL$ an integer $n_j\le d$ divides $k$ precisely when it divides $i$. In increasing order of $i$ subtract the contributions of the proper divisors and divide by $i$ to obtain the multiplicity. ∎

### A comparison with deterministic recovery

Every nonzero binary slice in this family defines a bipartite graph by its alternating adjacency matrix, as does every nonzero binary slice of the surface construction. The corresponding graph state in [Grenfell's label-code problem](https://hexagonmath.org/pdf/2612.03109v1) yields exactly two copies per label-code copy, independently of the descent obstruction. Indeed for adjacency matrix $B$ the uniform label state is the normalized sum of $|x,Bx\rangle$. Hadamards on the second registers give uniform amplitudes with signs $(-1)^{y^\top Bx}$. Swapping the two registers on one bipartition class changes the exponent into the sum of the two separate graph-state quadratics. Across a single nonisolated vertex versus the rest the graph state has Schmidt rank two, since the two conditional sign vectors are orthogonal by cancellation at a neighbor. Thus even a successful branch of local linear operations cannot improve the output count, by multiplicativity and monotonicity of Schmidt rank.

## Theorem 4. Integral lifting at the symmetric diagonal threshold

Use the same finite-locus hypothesis as in Theorem 1. Call an integral lift of the signature admissible if the entries with at least two markers vanish **over the integers**. For any prescribed list of $4d$ odd integer coefficients lying in one rational cube class, an admissible lift expressible as the weighted sum of that many integral cubes exists exactly when the binary signature saturates. Moreover every optimal binary decomposition lifts with that prescribed list, keeping the prescribed reductions of all the columns in any order. Fewer integral cubes never suffice, even with arbitrary coefficients. This concerns simultaneous use of one map on three legs and freedom to choose a lift of the target, distinct from the fixed-target restriction problem of [Alasmari](https://hexagonmath.org/pdf/2612.04054v1).

**Proof.** Reduction gives necessity and the lower bound. For sufficiency lift the basis vectors, directions and translations in Theorem 1 to integral vectors. In each plane use the four columns $(\eta,t+\alpha r+\beta s)$ for $\alpha,\beta\in\{0,1\}$. With temporary coefficients $(-1)^{\alpha+\beta}$ all entries involving at least two marker indices cancel because the remaining factor is affine in the two parameters. For prescribed weights $w_j$ choose odd nonzero integers $b_j$ with $w_j b_j^3$ constant. Indeed $w_1/w_j$ has a rational cube root with odd numerator and denominator in lowest terms, so one common odd denominator clears them all. Multiply column $j$ by $(-1)^{\alpha+\beta}b_j$. Cubing incorporates the temporary signs with a common integral scalar and every column has unchanged reduction. The resulting tensor is the required admissible lift. ∎
