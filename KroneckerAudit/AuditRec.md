# A positive recursion from one common cut in two Young diagrams

Take partitions $\lambda=(n-k,\alpha),\mu,\nu$ of $n>0$. We give a positive reduction of $g_{\lambda,\mu,\nu}$ to ordinary Littlewood–Richardson counts and strictly smaller Kronecker coefficients. The total size of the smaller triples in any term, measuring a triple by its common partition size, is at most $n$.

The reduction requires a shared gap after one row in $\mu,\nu$ and a lower bound on the size of the part above the cut. Even when **no individual row is isolated**, a further subdivision into blocks of two rows gives polynomial witnesses on a family that is $\#\mathrm P$-complete under polynomial-time Turing reductions. The hardness argument uses a recent preprint on binary tables. All three Durfee squares and the gap between maximal and actual first row can grow simultaneously.

This is partial progress on [ProofAtlas 273](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json). For example, three identical square partitions of side at least two admit no cut of the required kind, even after transpositions. The reduction gives no general $\#\mathrm P$ rule. These are written proofs for review. Section 6 separately audits the global tiling and the local binary count.

## 1. The cut and the formula

Use zero padding, put $\omega_j=\min(\mu_j,\nu_j)$, and let

$$
 \delta=|\omega|-\lambda_1 .
$$

If $\delta<0$ the answer is zero. Otherwise choose $1\le i\le\min(\ell(\mu),\ell(\nu))$ strictly less than the larger length. Write $\mu=(A,P)$ and $\nu=(B,Q)$, with $A,B$ consisting of the first $i$ rows and $P,Q$ the rest. Commas here concatenate lists. Define

$$
 H=|A\cap B|-\delta,\qquad L_*=\min(|A|,|B|).
$$

The intersection takes rowwise minima. Assume

$$
 \omega_i\ge\max(\mu_{i+1},\nu_{i+1})+\delta,\qquad
 H\ge\min(\lambda_2,L_*-H). \tag{1}
$$

The first inequality makes a gap in both skew diagrams for every common inner diagram in the proof. The second ensures that a first row constructed in the recursion really is a first row.

Sum over $T\subseteq P\cap Q$ with $|P\cap Q|-|T|\le\delta$, and $U\subseteq A,V\subseteq B$ of the same size $L$. Set

$$
 \begin{aligned}
 h&=\lambda_1-|T|,& m&=L-h,\\
 a&=|A|-L,& b&=|B|-L,\\
 c&=|P|-|T|-b=|Q|-|T|-a .
 \end{aligned}
$$

Skip negative sizes. Thus $k=m+a+b+c$. For a skew diagram $D$ write $[D]$ for its skew Specht module over $\mathbb C$. Form a module on $S_a\times S_b\times S_c$ as follows.

* Use $[A/U]$ on $S_a$ and $[B/V]$ on $S_b$.
* Restrict $[P/T]$ to $S_b\times S_c$ and $[Q/T]$ to $S_a\times S_c$.
* Tensor the four factors, letting each group act on both of its occurrences.

Induce to $S_{a+b+c}$ and write $R_{U,V,T}$ for the Frobenius characteristic. Groups of size zero have the unique trivial data. Use the Hall scalar product in which Schur functions are orthonormal.

**Theorem 1.** Under (1),

$$
 \boxed{\displaystyle
 g_{\lambda,\mu,\nu}=
 \sum_{T,U,V}
 \sum_{\substack{\pi\subseteq\alpha\\|\pi|=m}}
 g_{(h,\pi),U,V}\,
 \langle s_\alpha,s_\pi R_{U,V,T}\rangle .} \tag{2}
$$

Indeed $h\ge H$ and $\pi_1\le\min(\lambda_2,L_*-H)\le H$. In particular $(h,\pi)$ is a partition. The formula uses the whole top block, allowing arbitrary overlaps of its skew rows.

To read (2) as a count, record a constituent of each skew module by an LR tableau. For each restriction record its two constituents and an LR tableau. Multiply the two constituents on each of $S_a,S_b,S_c$ by the ordinary Kronecker rule at that smaller size, retaining a constituent and a witness for its multiplicity. Induce these three together with $[\pi]$ using a fixed association, intermediate shapes and LR tableaux, ending at $\alpha$. One further witness accounts for $g_{(h,\pi),U,V}$. This describes the precise smaller tasks. Their sizes are $L,a,b,c$, summing to

$$
 L+a+b+c=n-|T|\le n .
$$

Each is smaller than $n$ because $L\le L_*<n$ and $a+b+c\le k<n$. Iterating on admissible children thus gives at most $n$ positive-size tasks at any depth, and depth at most $n$. A counting algorithm using recursion must fix its choices of cuts and orientations, to avoid counting one coefficient several times.

## 2. Proof of the reduction

We use the Frobenius characteristic, skew Jacobi–Trudi and the LR rule as in Macdonald, *Symmetric Functions and Hall Polynomials*, Chapter I, §§5, 7 and 9. For related approaches using the first row and changes in the inner shapes see [Pak and Panova](https://arxiv.org/abs/1404.0653). The cancellation below applies a first-row expansion a second time on one of four intersections.

For two partitions $X,Y$ of size $N$ put

$$
 W_l(X,Y)=\sum_{\substack{J\subseteq X\cap Y\\|J|=N-l}}
 s_{X/J}*s_{Y/J},
$$

with $*$ the internal product and $W_l=0$ for $l<0$. This is the characteristic of the $S_{N-l}$-invariants of $[X]\otimes[Y]$ restricted to $S_{N-l}\times S_l$. Indeed the first two restricted factors must have the same first constituent, by self-duality and Schur's lemma. For $\theta\vdash m$ with $N-m\ge\theta_1$, first-row expansion and restriction give

$$
 g_{(N-m,\theta),X,Y}
 =\left\langle s_\theta,
    \sum_{j=0}^{m}(-1)^j e_j W_{m-j}(X,Y)
   \right\rangle . \tag{3}
$$

Here $e_j$ is elementary symmetric. Explicitly the expansion is $\sum_j(-1)^j h_{N-m+j}s_{\theta/(1^j)}$ with $h_r$ complete symmetric. Apply Frobenius reciprocity and move the skewing by $(1^j)$ across the scalar product. Taking $\theta=\alpha$ explains vanishing for $\delta<0$.

At $l=k-j$, an inner diagram $J$ for $W_l(\mu,\nu)$ is missing $\delta-j$ boxes of $\omega$. Its row $i$ has length at least $\omega_i-\delta$. By (1) the top and bottom parts of each skew diagram share no columns. Write $J=(K,T)$ across this cut. Then

$$
 s_{\mu/J}=s_{A/K}s_{P/T},\qquad
 s_{\nu/J}=s_{B/K}s_{Q/T}.
$$

These products correspond to induction. In their tensor product the two marked subsets supporting the top pieces have four intersection regions, in the order top/top, top/bottom, bottom/top, bottom/bottom. For each list of region sizes there is just one orbit of pairs of subsets. Its contribution is induced from the product of the four symmetric groups, with each participating module restricted to its regions. This follows by taking the fiber over one pair and letting the symmetric group translate it over the orbit.

Write the region sizes as $l_0,a,b,c$. Restricting the top pieces gives the sums of

$$
 [U/K]\boxtimes[A/U],\qquad
 [V/K]\boxtimes[B/V]
$$

over intermediate shapes with $|U|=|V|=|K|+l_0=L$. This is the skew Schur expansion in two alphabets, obtained by recording the subdiagram occupied by the first alphabet. The other regions are exactly the factors defining $R_{U,V,T}$. Since $|K|=\lambda_1+j-|T|=h+j$, we get $l_0=m-j$.

Conversely, for a tuple in (2), any $K\subseteq U\cap V$ contributing to $W_{m-j}(U,V)$ has size $h+j$. The sum of the deficits of $K$ in $A\cap B$ and $T$ in $P\cap Q$ is $\delta-j$. Thus $K_i\ge\omega_i-\delta$, so $(K,T)$ is a partition and the separated skew shapes just used are valid. This also verifies that no inner diagram is lost when the top summation is completed. Therefore

$$
 W_{k-j}(\mu,\nu)
 =\sum_{T,U,V} W_{m-j}(U,V)\,R_{U,V,T}.
$$

In (3) for $\alpha$, first take the coefficient of $s_\pi$ of degree $m$ in the alternating top factor. Only $\pi\subseteq\alpha$ can contribute by LR containment. For these $\pi$, condition (1) allows (3) on $U,V$ at size $L$, giving precisely $g_{(h,\pi),U,V}$. This proves (2). $\square$

## 3. Polynomial witnesses on many blocks

Fix a constant $C\ge1$. Subdivide the two diagrams at common row indices, into at least two nonempty blocks of at most $C$ rows, with equal row counts in corresponding blocks. Require the first inequality of (1) at every cut and the second at the first cut. For definiteness consider inputs with equal lengths for $\mu,\nu$. One may find a subdivision in polynomial time by trying the possible first cuts and using reachability on the later indices. Use the lexicographically first valid subdivision. The count is in $\#\mathrm P$ for unary inputs, setting the answer to zero on failure of the test.

Apply (2) at the first cut. For each remaining cut the same deficit bound on $T$ makes the successive skew blocks in $P/T,Q/T$ column-disjoint. Thus each is induced from its individual blocks. To make the count explicit, take the following refinement of the four regions in Section 2.

* For the first block on the $\mu$ side use $[A/U]$ of size $a$. On the $\nu$ side use $[B/V]$ of size $b$. For later blocks use the corresponding pieces of $[P/T]$ and $[Q/T]$.
* Record a nonnegative integer matrix of intersection sizes, with row and column sums the respective module sizes, and first entry zero. Each entry describes a pair of blocks acting on common positions. The total size is $a+b+c$.
* For each block choose a skew constituent, then restrict it to the product of groups for its incident entries. Use LR tableaux and intermediate shapes in a fixed order. At each matrix entry take a Kronecker product of the two restrictions there. Finally induce the results together with $[\pi]$ as before.

This is the same orbit argument for ordered decompositions into subsets. The first entry is zero because the common top positions have already been treated separately. More explicitly, after fixing the four coarse regions, decomposing the two bottom groups into ordered blocks refines their intersections. Two such refinements are related by permutations inside the coarse regions exactly when their intersection-size matrices agree. The stabilizer is the product of symmetric groups on all refined cells. There is no extra count of ways to choose the underlying subsets.

Each skew block constituent has at most $C$ parts by the ballot rule, and restriction preserves this bound by containment. Every local Kronecker product and the top coefficient in (2) have two inputs of length at most $C$. Their multiplicities can be computed in polynomial time for fixed $C$. Indeed the remaining shape has length at most $C^2$ for a nonzero coefficient, by the Schur decomposition of the polynomial ring on a tensor product. Count three-way tables on at most $C\times C\times C^2$ cells by enumeration, with entries between zero and $n$. Multiply the weight character by the three Weyl denominators $\prod_{i<j}(1-x_j/x_i)$ and take the required dominant weight. The Schur alternant formula isolates the multiplicity because only the identity permutation of a strictly descending shifted weight is dominant. The numbers of cells and denominator factors are bounded in terms of $C$ alone.

For each such multiplicity choose an integer between one and its computed value. This algorithmic verifier uses signed arithmetic on polynomial-size data. The certificate has polynomially many entries, each of polynomial bit length, using sorted partition lists, tableaux and canonical padding. Every successful choice is counted exactly once. The top block and later blocks need no separation internally.


## 4. Extracting a prescribed tableau count by two interpolations

**Theorem 2.** For $C=2$, exact computation in Section 3 is $\#\mathrm P$-complete under deterministic polynomial-time Turing reductions, using [Panova's Theorem 1.1 on unary table margins](https://hexagonmath.org/pdf/2611.01117v1). Hardness holds using only queries where the first gap test in (1) fails at every odd row and holds at every even internal boundary. In particular the test cannot isolate any single row.

Take lists $u,v$ of positive margins of common total $M>0$, and any $\rho\vdash M$. Let $H_u=\prod_i h_{u_i}$ and similarly for $H_v$. We will recover

$$
 B_\rho(u,v)=\langle s_\rho,H_u*H_v\rangle .
$$

This is the sum of Kostka numbers $K_{\rho,\operatorname{cells}(F)}$ over nonnegative integer matrices $F$ with margins $u,v$, reading cells in any fixed order. Indeed the permutation modules with characteristics $H_u,H_v$ act on words. Orbits of pairs of words are indexed by their joint tables. Inducing from the stabilizer of a pair gives the product of complete functions of the cell counts. Young's rule gives the claim.

### 4.1. Extract the repeated blocks

Let $l=\ell(\rho)$, $r=M+l$, and choose an integer $D\ge r+1$. Put

$$
 k=M+D,\qquad \eta=(D-l,\rho_1+1,\ldots,\rho_l+1).
$$

This is a partition of $k$. Form a list of pairs $(p_j,q_j)$ using $(u_i,0)$ for every row and $(0,v_i)$ for every column. Append $t$ copies of $(0,0)$, varying $t$ from $0$ to $D$.

For list length $s$ set $b_j=(s-j+1)(2k+M)$. Use the following two-row blocks in order,

$$
 \mu^{(j)}=(b_j+p_j,b_j),\qquad
 \nu^{(j)}=(b_j+q_j,b_j).
$$

Concatenate to get $\mu,\nu$ of size $n=2\sum b_j+M$. Take $\lambda=(n-k,\eta)$. We have $\delta=D$ because $|\omega|=2\sum b_j$. The spacing between consecutive bases is $2k+M$, larger than any added margin plus $D$. The first block gives $H=2b_1-D\ge k$, so (1) holds. Inside each pair the common gap is zero.

Let $F_D(t)$ be this Kronecker coefficient. We claim it is polynomial of degree at most $D$ in $t$, and

$$
 \Delta^D F_D(0)=
 \langle s_\eta,(H_u h_1^D)*(H_v h_1^D)\rangle, \tag{4}
$$

where $\Delta$ denotes the forward difference in $t$.

Use (3) at $\theta=\eta$. In $W_{k-j}$ one removes $D-j$ cells from $\omega$ to form the inner diagram. Each pair of inner rows is $(b_i-e,b_i-f)$ with $0\le e\le f$, independently subject to the total removal count. Indeed all bases exceed $D$, and the spacing ensures a partition and disjoint skew columns across blocks. The skew diagrams of a block depend only on $(p_i,q_i,e,f)$ up to translation.

Of the $t$ added blocks, at most $D-j$ have a positive removal. With exactly $z$ such blocks, the sum of contributions is a constant times $\binom tz$, since the active blocks in their induced order have the same choices regardless of position and every inactive added block is empty in both skew diagrams. This proves polynomiality. The $D$th difference keeps only $z=D$, hence $j=0$. Each active added block has one cell removed, necessarily from the lower row, so both skew shapes there are singletons. No original block loses a cell, so the two skew factors over those blocks are $H_u$ and $H_v$. This proves (4).

### 4.2. Remove the added fixed points

Write $\psi_u,\psi_v$ for the permutation characters of $H_u,H_v$. For cycle type $\sigma\vdash M$, use $f(\sigma)$ for its number of fixed points and $z_\sigma=\prod_j j^{m_j}m_j!$ for the centralizer order, with $m_j$ parts of size $j$. Then

$$
 P(D):=\frac{\Delta^D F_D(0)}{D!}
 =\sum_{\sigma\vdash M}\frac{\psi_u(\sigma)\psi_v(\sigma)}{z_\sigma}
 \binom{f(\sigma)+D}{D}\,\chi^\eta(\sigma\cup 1^D). \tag{5}
$$

Indeed in each induced permutation character one assigns $D$ distinguished singleton letters to distinct fixed points. At type $\sigma\cup 1^D$ this gives the factor $(f+D)!/f!$ on each side. The class denominator acquires one such factor and division by $D!$ leaves the displayed binomial.

The right side is polynomial in $D$ of degree at most $M+r$. The binomial has degree $f(\sigma)\le M$. For the irreducible character use the first-row expansion with tail $\zeta=(\rho_1+1,\ldots,\rho_l+1)$ of size $r$. In term $j$ choose an invariant subset of $r-j$ positions for the skew character $\zeta/(1^j)$. Choose a union of the original cycles of $\sigma$, then take the remaining $s'$ positions from the $D$ extra fixed points in $\binom D{s'}$ ways. The other factor is trivial. This gives a polynomial of degree at most $r$ after summing the signed terms.

At $D=0$ in this polynomial only $s'=0$ survives. Since $j\le l$ and $r=M+l$, only $j=l$ is possible, using all original cycles. The skew diagram $\zeta/(1^l)$ is $\rho$ translated one column. Consequently

$$
 P(0)=(-1)^l B_\rho(u,v).
$$

No query with an invalid first row is needed. Interpolate at $D=r+1,\ldots,r+1+M+r$, using (4) at each such value. All query sizes are polynomial in the unary input size. Factorials, finite differences and interpolation require polynomially many bits, since a coefficient of size $n$ is bounded by $(n!)^3$ and the interpolation denominators divide products of polynomially many differences of polynomial-size integers.

### 4.3. Force binary cells

Start with prescribed binary margins $a_i,c_j$ on a $p$ by $p$ board, padding with zero rows or columns if necessary. Test the elementary size and total conditions first. Let $T$ be the common sum. Add a distinguished row and $p$ new columns. Give the enlarged nonnegative matrix margins

$$
 u=(p+p^2,a_1+p,\ldots,a_p+p),\qquad
 v=(\underbrace{2p,\ldots,2p}_{p},c_1+1,\ldots,c_p+1).
$$

Thus $M=2p^2+p+T$. Put $\rho=(p^p,1^{M-p^2})$, using power notation for repeated parts.

A contributing tableau needs $\ell(\rho)$ distinct cell letters in its first column. Hence there can be at most $M-\ell(\rho)=p(p-1)$ occurrences after the first copies. The distinguished row has $2p$ possible letters, so its sum forces all of them to appear and all repeats to occur there. The new columns have $p(p+1)$ possible letters altogether, so their total $2p^2$ likewise forces them all to appear and all repeats to occur there. Therefore each new column gets $p$ from the distinguished row and one from each old row. The old board is binary with the original margins.

Conversely each binary completion gives precisely this enlarged matrix. Its nonzero counts sorted decreasingly are $\rho$, giving Kostka number one by symmetry and $K_{\rho,\rho}=1$. Thus $B_\rho(u,v)$ is the desired binary count. This adapts the repeated-letter construction for directed-edge tableaux. Here the two interpolations allow the rows to remain paired.

For these queries $\lambda$ contains a square of side $p$ because its tail includes $p$ rows of length $p+1$. Both other partitions contain such a square by construction, and $\delta=D\ge M$. This proves Theorem 2. Only the hardness conclusion invokes the unary counting preprint. The interpolation identities are independent of it. The reduction makes multiple queries and uses signed arithmetic, while membership in $\#\mathrm P$ was proved separately in Section 3.


## 5. Checks of the recursion and interpolations

For $1\le n\le10$, take all partition triples with $\mu$ lexicographically at least $\nu$ and every proper cut meeting (1) with $\delta\ge0$. All 21,398 coefficient and cut comparisons agreed with the ordinary symmetric-group character sum. Of these, 10,740 used a top block taller than one row, and 1,763 used both a taller block and positive $\delta$.

To reproduce the comparisons, for each term of (2) evaluate the LR and tensor contribution using cycles $p,q,r,s$ of sizes $m,a,b,c$ in the four regions. Sum the following expression over their cycle types and the tuples in (2),

$$
 \frac{g_{(h,\pi),U,V}\,\chi^\pi(p)
 \chi^\alpha(p\cup q\cup r\cup s)\,
 \chi^{A/U}(q)\chi^{B/V}(r)
 \chi^{P/T}(r\cup s)\chi^{Q/T}(q\cup s)}
 {z_p z_q z_r z_s}.
$$

Here union combines lists of cycles. Evaluate characters by rim-hook removal ending at the prescribed inner diagram for a skew character. The comparison value is $\sum_{\sigma\vdash n}\chi^\lambda(\sigma)\chi^\mu(\sigma)\chi^\nu(\sigma)/z_\sigma$.

For $1\le M\le5$ take all unordered pairs of partitions $u,v$ of $M$ and all $\rho\vdash M$. In all 296 cases interpolating (5) recovered $(-1)^l B_\rho(u,v)$ computed at size $M$. At $\rho=(M)$ the 53 resulting counts also agreed with finite constraint counts on the individual matrix cells, each between zero and the smaller incident margin, imposing all row and column sums. The binary specialization was compared with direct binary counting for square sizes one and two.

For an example testing the first interpolation, take $u=v=(1)$, $\rho=(1)$ and $D=4$. Using the first-row expansion and the skew characters within each two-row block gives

$$
 (F_4(0),\ldots,F_4(4))=(133,1137,4377,11815,26013).
$$

Its fourth difference is $600$. In (5) the degree-five symmetric group character of shape $(3,2)$ at the identity is $5$, giving $4!\binom54\cdot5=600$. These finite checks serve as tests of the formulas.

## 6. Audit of two related counting arguments

The following checks concern the mathematical claims in *Three-way tables tiled by triples of tableaux* and *Polynomial witnesses for Kronecker coefficients near a simplex*. The first uses a global cover and the second uses locally verifiable witnesses. Neither requires the new recursion.

### 6.1. Simultaneous choices in the tiling

A root is a multiset of triples with decreasing margins. Each triple of semistandard tableaux of the margin shapes prescribes a place. On each axis, occurrences of letter $i$ receive the multiset of letters in row $i$ of its tableau. The issue is whether the same roots can serve all places at once.

The key distinction is between selecting roots and matching outputs. In the decomposition of $\operatorname{Sym}^n(X\otimes Y\otimes Z)$ under the three general linear groups, take weight equal to the proposed root shape. The projection onto the isotypic component of that shape surjects onto its highest space. The monomials of that weight span the domain. Thus a subset projects to a basis, chosen once per shape. In a Schur module of shape $\theta$ the actions associated with the different semistandard tableaux of one content really are independent on a highest vector. In the column exterior-power model, the coordinate on the listed columns of one tableau is a product of minors, whose leading monomial records its row multisets. The lexicographic order must prioritize the input column of the variable matrix, then the output row. Each minor then has its diagonal as leading term. The leading monomials distinguish tableaux, since every row is sorted. This proves the triangular basis assertion.

At any fixed output content the selected vectors have invertible diagonal blocks and only components of dominating shapes elsewhere. Thus every subset of vectors uses at least its own size in distinct coordinates. Hall matching can be performed independently at every content, since coordinates for different contents never coincide. In the exterior version, some permitted relabelings can cancel. The needed implication is only that a nonzero coefficient yields a legal relabeling. For compatible choices across degrees, earliest monomials of highest vectors give the required projection basis by orthogonality and row reduction. Lex order is additive. Division by the first variable is legitimate exactly when it divides every term, as it does if the earliest monomial contains it.

These arguments support the stated existence and number of roots in a tiling. Merely admitting some tiling containing a particular table does not implement the count across different tilings. Root selection has to refer to a common tiling.

For an independent finite test, order cell-count vectors increasingly. Find candidate first positions by eliminating the adjacent raising equations from right to left modulo $1{,}000{,}003$ and taking the free positions. This gives candidates only. Check directly that their counts agree with the character sums and match every place to a distinct allowed table by augmenting paths. With decreasing margins the tests through size six succeeded in both models. At size six the three-letter cube had 22,263 multiset outputs and 10,116 binary outputs. The box with alphabet sizes $2,3,4$ had 10,529 and 4,146 respectively. The multiset candidates also passed all addition and first-variable deletion tests through that size.

### 6.2. Local strikes in the binary rule

Let $w$ be decreasing margins of a set of distinct cells. A raise $a$ moves one cell down by one coordinate unit to a vacancy at a specified consecutive pair of levels. Suppose no tables occur at $w+2a$ or at any triple shift $w+a+b+c$, with repetitions allowed. Three issues matter for the correction rule.

* **Longer shifts.** Write $v=w+\sum k_a a$ with nonnegative integral coefficients. If some coefficient is positive then $\langle v,v-w\rangle>0$ by dominance of $w$ and independence of the simple differences. Thus a used label has positive earlier-minus-later level count at $v$. Some cell on that pair can move to the later level. Iterating shows a longer shift cannot escape the triple exclusion. In the Weyl denominator, two adjacent simple shifts cancel with their joint long root, leaving only disjoint level pairs on a common axis and pairs on distinct axes.
* **Shared cells.** At a singly shifted table the repeated-label exclusion ensures that the prescribed return move creates the unique possible raise of that label. At a doubly shifted table the triple exclusion implies closure under every predecessor. On one axis, adjacent hits would require opposite strict comparisons of the same two lines in the preferred order. On two axes the common-source and common-destination tests both replace the latest corner of a unit square by the earliest. In the common-source case an already occupied earliest corner would supply a preferred competing drop on the first axis. In the common-destination case a vacant latest corner would supply one on the second axis. This uses the cyclic order of the two axes.
* **Uniqueness of a strike.** Fix a double candidate and axes cyclically called $x,y$. Write $f_x=(n+3)y-(n+2)z$ and $f_y=(n+3)z-(n+2)x$. Among existing drops in a common square, both directions are available only in the one-cell or three-cell predecessor-closed patterns. Continuing the two drops in either order changes the transverse coordinate of each by the same number $e$, respectively $+1$ or $-1$. For disjoint drops $e=0$. For fixed second drop, the first continued scores are ordered as $f_x/(n+3)-f_y/(n+2)+e$. For fixed first drop, the second scores have the opposite order. Each list of continued original drops remains injective because any changed line stays in its own square and that square originally offered only one drop of the relevant axis. A collision therefore requires a strict column minimum and row maximum at one entry. Two such entries are impossible by comparing the four corners of their rectangle. Newly created drops can only remove possibilities. This proves uniqueness without assuming that a saddle always exists.

It follows that one can pair the first hit at each target with each later hit and strike a distinct double candidate per pair. The remaining count agrees with the Weyl extraction. Fractional infeasibility is sufficient for the integer exclusions. An integer exclusion alone gives no justification for declaring the fractional test successful. Likewise the separation into blocks at infeasible single shifts works on the specified weight space because raising across each such cut has zero target there.

Independent enumeration reproduced the 421 cubic tests and 168 unordered pairs of coincident hits. The following additional runs include some of those same smaller cubes. Allow trailing zeros, enumerate distinct subsets with total coordinate sum at most the box minimum plus the stated allowance, group by ordered margins, and test each nonempty decreasing group satisfying both exclusions. Every shift of interest has smaller coordinate sum. Try every pair of hits, check legality and injectivity of its charge, recompute strikes by reversing both orders, and compare the survivor count with the character sum twisted by sign.

| Box | Sizes | Allowance | Target margins | Tables | Disjoint pairs | Common source | Common destination |
|---|---|---:|---:|---:|---:|---:|---:|
| $3\times3\times4$ | 1–10 | 5 | 1,255 | 4,729 | 511 | 3 | 26 |
| $2\times4\times5$ | 1–11 | 6 | 1,317 | 4,387 | 377 | 2 | 21 |
| $4\times4\times4$ | 1–10 | 5 | 2,264 | 8,735 | 915 | 3 | 30 |

All the comparisons passed. The rectangular boxes and larger cube exercise both types of shared corner. These checks support the restricted local rule, with no inference to unrestricted margins.
