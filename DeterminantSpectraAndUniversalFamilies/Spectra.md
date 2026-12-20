# Simultaneous determinant sets of tensors over every finite extension

Let $k=\mathbb F_q$, $k_f=\mathbb F_{q^f}$, $D=(k^\times)^3$. A cube is a bilinear map $T:k^N\times k^N\to k^N$. For a list of cubes of one common size, record
$$
 C_{ij}(f)=\{(\det F,\det G,\det H)\in D:
 HT_i(x,y)=T_j(Fx,Gy),\quad F,G,H\in\mathrm{GL}_N(k_f)\}.
$$
The maps may use the extension, but the recorded determinants must belong to the base field. In particular membership of $(1,1,1)$ tests literal special-linear equivalence. Nonemptiness tests existence of a comparison with base-field determinants, a restriction on ordinary equivalence.

**Simultaneous realization theorem.** For any finite nonempty index set, the following are necessary and sufficient conditions on a table of subsets of $D$ indexed by $i,j$ and all $f\ge1$.

1. At each degree, $1\in C_{ii}$, $C_{ji}=C_{ij}^{-1}$ and $C_{j\ell}C_{ij}\subseteq C_{i\ell}$.
2. Each membership set $\{f:g\in C_{ij}(f)\}$ is a finite union of sets of positive multiples, possibly empty.
3. For each prime $p\mid q-1$ there is $a_p\ge0$ such that all $C_{ii}(p^{a_p})$ contain
$$
 S_p=\{(u,v,uv):u,v\in k^\times\text{ of }p\text{-power order}\}.
$$

One can realize the whole table with concise cubes in the special-linear nullcone whose only infinitesimal automorphisms are scalars. Their geometric automorphism groups modulo scalars are finite and solvable of derived length at most three. For these realizations ordinary equivalence over $k_f$ holds exactly when $C_{ij}(f)$ is nonempty. The **full** determinant set over $k_f$ is then
$$
 C_{ij}(f)\cdot\{(u^N,v^N,(uv)^N):u,v\in k_f^\times\}.
$$
In particular if every pair eventually admits determinant one, the realizing list lies in a single geometric special-linear orbit.

For fixed $q$ the side length is polynomial in the number of indices and generators plus the sum of the maximal prime powers in each listed generator and the sum of the $p^{a_p}$ in condition 3. There is no need to construct the compositum of the splitting fields. This inverse theorem does not give an algorithm for extracting the prescribed sets from arbitrary cubes.

## 1. Necessity

Composition, identity and inverse give condition 1. Fix a determinant triple. Over the algebraic closure the variety of comparisons with these determinants is either empty or a translate of the algebraic group of determinant-one automorphisms of the source. Work with reduced varieties. Frobenius permutes the finitely many connected components. A point rational over $k_f$ requires a component fixed by the $f$-th Frobenius power $\sigma$. This suffices. For a point $x$ on such a component write $\sigma(x)=xh$ with $h$ in the identity component of the group. By [Lang's theorem](https://ypfmde.github.io/Papers/lang.pdf) on that connected linear algebraic group, $h=y\sigma(y)^{-1}$ for some $y$ there. Hence $xy$ is fixed. The cycle lengths give condition 2.

For the third condition use scalar comparisons $(uI,vI,uvI)$. For $p\mid q-1$ the valuations $v_p(q^{p^a}-1)$ tend to infinity, since each step introduces a factor divisible by $p$ in the geometric sum. Thus for large enough $a$ every $p$-power root of unity in $k$ has an $N$-th root in $k_{p^a}$, by cyclicity.

## 2. A finite equivalence relation at every degree

We first use only conditions 1 and 2. On pairs $(i,a)$ with $a\in D$ define
$$
 (i,a)\sim_f(j,b)\quad\Longleftrightarrow\quad ba^{-1}\in C_{ij}(f).
$$
These are equivalence relations invariant under simultaneous translation in $D$. They coarsen along divisibility. For the least common multiple $M$ of all listed divisibility generators (empty lcm one), they depend only on $\gcd(f,M)$.

For each $x=(i,a)$ make a system $A_x$ of the same format, with comparisons over $k_f$ exactly for $\sim_f$. A system consists of based vector spaces and named linear and bilinear maps. Comparisons are invertible linear maps on all spaces intertwining every named operation. A one-dimensional algebra $k$ with ordinary multiplication has only the identity automorphism, so maps from it can mark vectors.

Use an undirected multigraph on these pairs. For each generator $d$ for membership of $g$ in $C_{ij}$ put an edge of threshold $d$ from $(i,a)$ to $(j,ga)$ for each $a$. Omit loops. At degree $f$ keep edges whose thresholds divide $f$. Connectedness is exactly $\sim_f$, by transitivity in one direction and the existence of a direct edge for any distinct related pair in the other.

The following parity construction is related to [Cai, Fürer and Immerman](https://people.cs.umass.edu/~immerman/pub/opt.pdf). Edge and vertex positions are separately named.

* A bit uses the algebra $k^2$ with its two primitive idempotents indexed by $\mathbb Z/2$. A comparison is a shift by a bit in every characteristic.
* For each edge use a bit. For every maximal prime power $r$ in its threshold attach $k_r\times k^r$ with multiplication and the map from the bit algebra selecting the units of the two factors. Include the linear operator acting by $q$-power Frobenius on $k_r$ and cyclic permutation on $k^r$. Geometrically both actions on idempotents are $r$-cycles. A swap is possible exactly when all these $k_r$ split over $k_f$, i.e. exactly when the edge is kept. Indeed Frobenius descent on the first block is an $r$-cycle whose $f$-th power must fix all idempotents for a swap. Once split, the two named operators match by any conjugacy of their cycles. Threshold one needs no attachments.
* At each vertex start with another bit with its index-zero idempotent marked. Process the incident edges in a fixed order. For each successive addition use a fresh bit and the bilinear map on basis vectors $(e_a,e_b)\mapsto e_{a+b}$ from the preceding accumulator and the edge bit to the fresh bit. This forces exactly the sum of shifts. In system $A_x$ mark the final idempotent at vertex $v$ at index $\delta_{vx}$. At an isolated vertex both marks belong to the same bit.

Thus comparison $A_x\to A_y$ requires the boundary of the swapped edges modulo two to be $\mathbf e_x+\mathbf e_y$. This holds exactly in the same connected component, by summing over components for necessity and using a path for sufficiency (the empty path for $x=y$). Every compatible choice extends over the attached algebras. Geometric automorphisms are finite and have zero tangent space. Indeed each space carries a finite étale multiplication. Derivations kill each primitive idempotent $e$ by differentiating $e^2=e$.

## 3. Turning simultaneous translation into three determinants

In system $i$ include the multiplication of $R=k^D$ and all its translations. On primitive idempotents use $P_g e_a=e_{ga}$. Automorphisms preserving the multiplication and translations are precisely the $P_g$, since a permutation commuting with all translations is determined by the image of the identity.

For each named space position in the systems $A_x$, form the direct sum of that position over $x=(i,a)$, $a\in D$. Include the bilinear action of $R$ by projection onto the blocks and make every operation blockwise, zero across different blocks. A comparison acting by $P_g$ on $R$ must take the $a$-block to the $ga$-block in **every** space. Conversely any collection of comparisons on corresponding blocks works. Consequently shift $g$ occurs exactly when $(i,a)\sim_f(j,ga)$ for every $a$, or equivalently when $g\in C_{ij}(f)$.

For $s=1,2,3$ attach a separate one-dimensional space by a linear injection into $R$ taking its basis vector to
$$
 \sum_{a\in D}a_s^{-1}e_a.
$$
Its action is forced to be $g_s$. These three line determinants are precisely the three monomials required below. The system still has finite geometric automorphisms with zero tangent space since the sum multiplications are étale and the injections fix the remaining actions.

Moreover the group maps to $D$, the kernel maps to the product of all bit shifts, and the remaining kernel embeds in a product of cyclic groups. Indeed each permutation commuting with a full cycle is a rotation. Thus the geometric automorphism group has derived length at most three. Normalized packing preserves composition, so the same bound applies modulo scalars to the cubes.

## 4. Size and scalars

We use the following elementary packing lemma, proved below. For any finite list of systems of the same format as above, with three prescribed integer monomials in the determinants of the space maps, it produces equal-sized concise cubes. Over every extension the cube comparisons are exactly system comparisons with two free scalars. Normalized comparison determinants are the prescribed monomials. Restoring the scalars multiplies them by
$$
 (u^N,v^N,(uv)^N).
$$
The side $N$ can be made divisible by any specified $B_0\ge1$, with size polynomial in $B_0$, the system format and the absolute exponents. The cubes are unstable, and when system automorphisms are geometrically finite with zero tangent space only scalar infinitesimal symmetries remain.

For each $p\mid q-1$ set $b_p=v_p(q^{p^{a_p}}-1)$ and require $B_0=\prod_p p^{b_p}$ to divide $N$. For fixed $q$ this is polynomial in the sum of the $p^{a_p}$, since beyond the first step each further step raises the valuation by exactly one. Indeed for $x\equiv1\bmod p$ the sum $1+x+\cdots+x^{p-1}$ is $p\bmod p^2$ by binomial expansion for odd $p$, and for $p=2$ use $x\equiv1\bmod4$ after the first squaring.

Suppose $u^N,v^N$ belong to $k^\times$. If $p^{a_p}\nmid f$, the $p$-part of $q^f-1$ divides $B_0$, since raising a number congruent to one modulo $p$ to a power prime to $p$ does not change the valuation of its difference from one. Thus $u^N,v^N$ have trivial $p$-part. For all remaining primes condition 3 and divisibility put the scalar contribution in $C_{ii}(f)$. This proves exactness of the base-field intersection by condition 1. All normalized comparisons already have determinants in $D$, so the full determinant formula and ordinary equivalence assertion follow as well.

For example fix $q>2$, $g\in D$ with $g_3\ne g_1g_2$ and an arbitrary finite union $U$ of sets of multiples. Take two indices, the common diagonal equal to the scalar subgroup $S=\{(u,v,uv)\}$ off $U$ and $\langle S,g\rangle$ on $U$. Take $C_{12}=g C_{11}$ and $C_{21}=g^{-1} C_{11}$. The cubes are ordinarily equivalent already over $k$ and become special-linearly equivalent exactly on $U$. With three or more indices the theorem prescribes all compatible cosets at once, including the correlations between coordinates.

## Appendix. Packing with integer determinant control

Here are details of the encoding to make the result independent of any prior tensor construction. Use based spaces $U_i$ of positive dimensions. First include a fixed scalar multiplication space if needed. For each original space include its dual with the evaluation pairing into that fixed space. Its map is the inverse transpose, also for comparisons between different systems. Thus the two determinants cancel exactly. An arbitrary additional copy of either space can be linked by a named identity map to its original. These copies and the dual spaces introduce no extra choices or tangent directions.
## A.1. The block pencil

Use a label space with coordinates $(a,x,z)$ where $a$ is a collection of scalar coordinates, $x=(x_i)$ has one vector in each $U_i$, and $z$ is a final padding vector. For now leave their sizes adjustable. A label determines a linear map from a direct sum of column spaces to a direct sum of row spaces. The comparison rule is $H P_A(v)=P_B(\Phi v)G$, so the determinant order is label, column, row. Both sums are indexed by the same vertices, partitioned into sources and targets. A vertex has its own row and column dimension, which can differ. With sources first the pencil is
$$
 P_A(a,x,z)=
 \begin{pmatrix}
 D_S(a)&0\\
 E_A(a,x,z)&D_T(a)
 \end{pmatrix}.
$$
The $D$ blocks are vertex diagonal. There are three kinds of vertices, with the displayed column and row dimensions.

* A square vertex $(s,s)$ has block $\ell(a) I_s$.
* A tall source $(s,2s)$ has block $\binom{\ell(a)I_s}{u(a)I_s}$.
* A wide target $(2s,s)$ has block $(\ell(a) I_s\ \ u(a) I_s)$.

Call the span of a vertex's one or two linear forms its tag space. Distinct tag spaces have zero intersection. Rectangular vertices use independent forms. The forms are chosen in Section A.3. Every arrow below is a separate block of $E_A$ from one source column space to one target row space. A constant map $M$ on an arrow is entered as $b(a)M$ for a scalar linear form $b$ independent modulo the sum of the two endpoint tag spaces. When several constant maps share an arrow their forms are jointly independent modulo that sum. Pure variable arrows have no constant map on the same block. Unlisted blocks are zero.

### A.1.1 Scalar vertices and tests for the variables

Take two square scalar sources $s_0,s_1$ and one square scalar target $t_0$, with constant identity arrows from the two sources to $t_0$. For each $U_i$ take two square targets $T_i^0,T_i^1$ of its dimension. From $s_j$ to $T_i^j$ enter the column $x_i$, for $j=0,1$. Use distinct independent coordinate tags for all these vertices. In particular the four tags used by the two tests for the same $x_i$ are independent.

### A.1.2 Recording the operations

For each linear map $M:U_j\to U_l$ make a new square source of size $\dim U_j$. Attach a constant identity from it to $T_j^0$ and a constant $M$ to $T_l^1$. For each bilinear map $D:U_i\times U_j\to U_l$ make a separate square source of size $\dim U_j$ with the same identity link and the arrow $D(x_i,-)$ to $T_l^1$. This uses different target vertices even when $j=l$.

An extra square source of size $\dim U_i$ can be tied just to $T_i^0$ by a constant identity. A tall source of size $(\dim U_i,2\dim U_i)$ uses that same identity from its column space. To compensate the excess of rows in a tall source, add $\dim U_i$ wide targets of size $(2,1)$, each connected by a constant identity from $s_0$. The total row and column dimensions are now equal.

## A.2. Determinant bookkeeping

The next sections prove that, after removing two common scalars, the labels $a,z$ stay fixed and the labels $x_i$ transform by $F_i$. Both square targets $T_i^j$ transform by $F_i$, as do all square sources tied to that space. In its row and column blocks a tall source acts by two copies and one copy of $F_i$ respectively. All scalar and auxiliary blocks act trivially. This specifies in advance the following choices.

The label determinant starts at one because of the duals. Use identity-linked copies of the original spaces for positive powers or of their duals for negative powers in the first monomial. Include all the resulting operation arrows before counting the column and row determinants.

For each original space a new square source adds $(1,1)$ to its two exponents, a tall one adds $(1,2)$, and using the dual subtracts the corresponding vector. These vectors form an integral basis. Thus two signed counts per original space correct the current exponents exactly to the second and third monomials. The compensating wide scalar targets contribute nothing. Include one additional tall source for the fixed scalar multiplication space with compensation, guaranteeing strict row excess at the sources. Set $m=B_0$ for the following size choices.

## A.3. Forcing the scalar tags and balancing all dimensions

The vertices so far are called real vertices. Assign them disjoint coordinate tags in $a$, using two coordinates per rectangular vertex. Add unused coordinates so that $r=\dim a$ leaves at least four spare coordinates and $r\ge 8$. Write $p_1,p_2,p_3,\ldots$ for spare coordinate forms. We may increase $r$ by one more for parity below.

Construct a basis $b_1,\ldots,b_r$ of the scalar dual as follows. In the list of all assigned coordinate forms replace each $e$ by $e+p_1$. Follow this list by all spare coordinates, starting with $p_2$, and ending with $p_1$. Use the following $2r$ additional square tags.
$$
 b_i\ (1\le i\le r),\qquad b_i+b_{i+1}\ (1\le i<r),\qquad b_{r-2}+b_r .
$$
In characteristic two a sum of two assigned modified coordinates could cancel $p_1$ and land in a rectangular tag plane. To prevent this, order the assigned coordinates with the first coordinates of all rectangular vertices first, then all square vertices, then the second coordinates of the rectangular vertices. No consecutive assigned coordinates are from the same vertex. Each extra line is consequently disjoint from every real tag space, and they are pairwise distinct by the basis description. Preserving all these lines individually forces a scalar on the scalar dual.

Pair these $2r$ tags into $r$ dummy source-target pairs. Arrange two disjoint cross arrows between different pairs so that their four endpoint tags are four of the basis forms, for example sources of pairs 1 and 3 to targets of pairs 2 and 4. The pairs themselves have square sizes $D_j,D_j+1$ respectively, all $2r$ sizes distinct and larger than every real vertex dimension. Within each pair use the two constant maps
$$
 k^{D_j}\longrightarrow k^{D_j+1},\qquad
 e_i\longmapsto e_i,\quad e_i\longmapsto e_{i+1}.
$$
Tie each dummy target to $s_0$ by one constant nonzero column. An intertwining pair for the two shift inclusions must consist of the same scalar on both spaces. Indeed the two descriptions of the middle columns of the larger matrix say successive columns of the smaller one are shifts, with the top and bottom off-diagonals forced zero. Iteration leaves only the constant diagonal. The additional column fixes this scalar to that of $s_0$.

Let $N_0$ be the common real row and column dimension. The final size is $N=N_0+\sum_j(2D_j+1)$. When $m$ is even, choose $r$ with $N_0+r$ even. Varying one $D_j$ by at most $m$ then suffices to make $N$ divisible by $m$, also for odd $m$. Choose all $D_j$ in a common interval $[D,2D]$ with gaps larger than $2m+2$, leaving room for the adjustment. For example take $D$ larger than $100(m+1)(N_0+r+\sum_i\dim U_i+1)^2$. This ensures
$$
 0\le \dim z=N-r-\sum_i\dim U_i\le D^2.
$$
In each of the two reserved cross arrows insert a fixed linear injection of $z$ into its matrix space, for example by listing entries. Their endpoint tag spans intersect trivially. The label, row and column dimensions are now all $N$. Scalar arrow forms are available by basis extension because each endpoint sum has dimension at most four and at most two forms are needed on a block.

## A.4. Exact comparison, including all possible extra blocks

Let $\Phi,G,H$ be any invertible comparison over an extension field, satisfying
$$
 H P_A(a,x,z)=P_B(\Phi(a,x,z))G .
$$

### A.4.1 The scalar coordinates

Use ranks at generic points over the algebraic closure. The maximum rank is the sum of the source column dimensions and target row dimensions, by the zero top-right block and generic injectivity at sources and surjectivity at targets. Every hyperplane on which rank drops identically is one of the square tags. Indeed away from those hyperplanes, a rectangular block can lose rank only where two independent forms vanish. At the generic point of a square tag hyperplane only that block drops. If it belongs to a source, the entire target diagonal is still surjective so the defect is exactly that source size. If it belongs to a target, injectivity of the entire source diagonal gives exactly that target size as defect.

The dummy hyperplanes are therefore individually preserved, since their defects are unique and exceed every real size. The scalar component of $\Phi$ is consequently $\lambda a$ for a nonzero scalar $\lambda$, with no dependence on $x,z$. Divide $\Phi,H$ by $\lambda$ so this component is $a$. Write the other components at $(a,0,0)$ as $B_i(a),B_z(a)$.

### A.4.2 Vanishing of unwanted blocks and shears

At scalar inputs, the top-right equation is $H_{ST}D_T=D_S G_{ST}$. For each source-target pair the coefficient spaces on the two sides are disjoint. Each side therefore vanishes. The images of the coefficients of a vertex diagonal span its row space, and their kernels have trivial intersection in its column space. This gives $H_{ST}=G_{ST}=0$. The same-side equations now give block diagonality within sources and within targets by the identical disjointness argument. On each square vertex the two diagonal actions coincide. A tall vertex has the row action twice the column action in direct sum, and a wide vertex has the column action twice the row action.

At a variable test arrow the remaining off-diagonal equation at scalar inputs gives a column $B_i(a)$ times an invertible scalar lying in the span of the endpoint forms. The two tests have disjoint endpoint spans, so $B_i=0$. The two padding arrows give the same conclusion for $B_z$ by injectivity of the two encodings and invertibility of the diagonal source actions. Thus there is no shear of scalar coordinates into the other labels.

At every source-target block the constant arrow coefficients can now be compared modulo the endpoint forms. They force the exact intertwining of every constant map. The remaining off-diagonal equations are $H_{TS}D_S=D_T G_{TS}$, hence both blocks vanish by disjointness and the same image and kernel argument. This includes all blocks where no arrow was used.

### A.4.3 All remaining choices

The scalar sources and target have a common action $\theta\ne0$. The dummy actions equal it as well. Divide $G,H$ by $\theta$. Comparing the two tests for $x_i$ on all inputs forces the $i$th output coordinate of $\Phi$ to be precisely $F_i x_i$ with both target actions equal to $F_i$. The padding test forces $z$ unchanged. The identity links and operation arrows now give exactly the equations of the input system. All additional source and target actions are forced as asserted in Section A.2.

Conversely every solution of those equations gives a comparison by taking the blocks just described, and restoring $\lambda,\theta$ multiplies the three maps by $\lambda,\theta,\lambda\theta$. The normalized construction respects composition. The determinants thus gain the factors stated in the lemma.

## A.5. Infinitesimal and geometric assertions

A rank-defect calculation alone would not justify the claim about tangent spaces. Instead work over the dual numbers at the identity. The scalar component of the infinitesimal label change is initially an arbitrary linear vector $\dot a(a,x,z)$. On scalar inputs the top-right block of the differentiated equation is still $\dot H_{ST}D_T=D_S\dot G_{ST}$, giving zero on both sides. For each dummy vertex the diagonal equation now reads
$$
 (\dot H_{jj}-\dot G_{jj})\,\ell_j(a)=\ell_j(\dot a(a,0,0))I .
$$
Thus the scalar-to-scalar infinitesimal map preserves each dummy line on the dual, forcing a scalar. Evaluating the diagonal equation at arbitrary labels shows that $\ell_j(\dot a(0,x,z))=0$ for every dummy tag since the top-right blocks have vanished. The tags span. Remove this common infinitesimal scalar, and the same block equations as in Section A.4 hold over the dual numbers. In particular all remaining operations are intertwined and the zero tangent hypothesis kills the original infinitesimal maps. Only the common scalar of $G,H$ remains.

Concision in the label mode follows from the spanning scalar tags, the variable tests and the padding injections. A common input kernel would vanish on the sources by their diagonal blocks, then on the targets by theirs. The dual argument gives spanning output. Finally, if the total excess of source rows over columns is $e>0$, the subspace of target columns has dimension exceeding the target row space by $e$ and maps into it for every slice. Section A.2 ensures $e>0$.

To see instability directly, let $a_0$ be the total source column dimension and $b_0=a_0+e$ the source row dimension. Assign weights $N-a_0,-a_0$ on source and target columns and $N-b_0,-b_0$ on source and target rows. Both sums are zero with multiplicities. Under $P\mapsto HPG^{-1}$ the diagonal blocks have weight $-e$ and the bottom-left block weight $-N-e$. Negate all weights. Every nonzero entry now has positive weight. Taking the parameter to zero proves the nullcone claim. The label mode is unchanged.

