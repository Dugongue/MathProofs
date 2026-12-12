# Encoding finite-field transport in cubes with only scalar infinitesimal symmetries

**Informal theorem.** Fix $k=\mathbb F_q$, put $m=q-1$, and use positive dimensions. Represent a three-tensor by a bilinear map $A:X\times Y\to Z$. The three maps of a comparison with $B$ satisfy
$$
 h A(x,y)=B(fx,gy).
$$
Use determinant order $(f,g,h)$. Fix any $3$ by $3$ matrix $C$ of exponents modulo $m$, acting on multiplicative triples by row monomials. There is a deterministic polynomial-time construction of a concise cube $P_A$ of side $N$ divisible by $m$. For two inputs of the same format the following hold.

1. The full rational determinant set of comparisons $P_A\to P_B$ is exactly $C$ applied to the rational determinant set of comparisons $A\to B$. In particular $C=I$ preserves all three simultaneous determinants in a single comparison.
2. Over every extension field $K/k$, comparisons of the cubes are in bijection with the original **$k$-rational** comparisons times two independent nonzero scalars of $K$. The two scalars are just the usual scalar symmetries of a bilinear map. Modulo them the geometric stabilizer is the finite constant group of rational automorphisms of $A$. The infinitesimal stabilizer of the cube consists precisely of the two scalar directions, including in small characteristic.
3. The cubes lie in the special-linear nullcone over the algebraic closure. In particular every positive-degree homogeneous polynomial invariant of the geometric special-linear group vanishes on them.

Consequently over a fixed finite field it suffices to solve special-linear decision on this restricted class for a **many-one** reduction to ordinary TI. Conversely any unrestricted reduction works on this class. The same equivalence holds separately for Turing reductions. Changing the first two tensor modes to their dual conventions inverts their determinants and leaves the identity test unchanged.

## 1. Forcing rationality before packing

Use a list of based vector spaces $U_i$, starting with $X,Y,Z$, and ordered linear maps and bilinear maps between specified spaces. Comparisons $F_i$ must intertwine each map, including the input map $A$ on one side and $B$ on the other. For each original space $U$ add the symmetric powers $S^j U$ for $2\le j\le q$ and the product maps
$$
 U\times S^{j-1}U\longrightarrow S^j U.
$$
Their images span, so the new maps are forced to be $S^j F_U$. Include the **linear** map $U\to S^q U$ sending each basis vector $e_i$ to its monomial $e_i^q$. Intertwining says precisely that each entry $t$ of $F_U$ satisfies $t^q=t$, by the Frobenius identity in the symmetric algebra. This uses symmetric powers as quotients, without any symmetrization denominators. Over every extension the entries must belong to $k$. The derivative of $t^q-t$ is $-1$, so this also kills infinitesimal variations. The construction has polynomial dimension for fixed $q$.

Allow further distinct copies of any original space linked by linear identities. Their maps are forced but the copies let us adjust determinants. Every determinant of a forced space is a known monomial in the three original determinants. For $S^j U$ the exponent is $\binom{\dim U+j-1}{j-1}$, by counting occurrences of one coordinate in all degree-$j$ monomials. Diagonals give the formula, and elementary transvections act unipotently, so it holds on the whole group.

## 2. The block pencil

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

Call the span of a vertex's one or two linear forms its tag space. Distinct tag spaces have zero intersection. Rectangular vertices use independent forms. The forms are chosen in Section 4. Every arrow below is a separate block of $E_A$ from one source column space to one target row space. A constant map $M$ on an arrow is entered as $b(a)M$ for a scalar linear form $b$ independent modulo the sum of the two endpoint tag spaces. When several constant maps share an arrow their forms are jointly independent modulo that sum. Pure variable arrows have no constant map on the same block. Unlisted blocks are zero.

### 2.1 Scalar vertices and tests for the variables

Take two square scalar sources $s_0,s_1$ and one square scalar target $t_0$, with constant identity arrows from the two sources to $t_0$. For each $U_i$ take two square targets $T_i^0,T_i^1$ of its dimension. From $s_j$ to $T_i^j$ enter the column $x_i$, for $j=0,1$. Use distinct independent coordinate tags for all these vertices. In particular the four tags used by the two tests for the same $x_i$ are independent.

### 2.2 Recording the operations

For each linear map $M:U_j\to U_l$ make a new square source of size $\dim U_j$. Attach a constant identity from it to $T_j^0$ and a constant $M$ to $T_l^1$. For each bilinear map $D:U_i\times U_j\to U_l$ make a separate square source of size $\dim U_j$ with the same identity link and the arrow $D(x_i,-)$ to $T_l^1$. This uses different target vertices even when $j=l$.

An extra square source of size $\dim U_i$ can be tied just to $T_i^0$ by a constant identity. A tall source of size $(\dim U_i,2\dim U_i)$ uses that same identity from its column space. To compensate the excess of rows in a tall source, add $\dim U_i$ wide targets of size $(2,1)$, each connected by a constant identity from $s_0$. Only original spaces will need these extra square and tall sources. The total row and column dimensions are now equal.

## 3. Determinant bookkeeping

The next sections prove that, after removing two common scalars, the labels $a,z$ stay fixed and the labels $x_i$ transform by $F_i$. Both square targets $T_i^j$ transform by $F_i$, as do all square sources tied to that space. In its row and column blocks a tall source acts by two copies and one copy of $F_i$ respectively. All scalar and auxiliary blocks act trivially. This specifies in advance the following choices.

First set the **label** determinant to the first row of $C$. Include the forced powers from Section 1, then choose between zero and $m-1$ additional identity-linked copies of each original space so that the net exponents agree modulo $m$. Include their arrows before counting the other two determinants.

The current exponents of the **column** and **row** determinants are equal because all vertices so far are square. For each original space, a new square source adds $(1,1)$ and a tall source adds $(1,2)$ to its column and row exponents respectively. The compensating scalar targets add nothing. The two vectors are a unimodular basis, so choose the two counts modulo $m$ to obtain the second and third rows of $C$. Also add $m$ tall copies of the first positive-dimensional original space with their compensating wide scalar targets. This guarantees a strict row excess at the sources without changing any residue. These choices do not add label variables $x_i$.

## 4. Forcing the scalar tags and balancing all dimensions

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

## 5. Exact comparison, including all possible extra blocks

Let $\Phi,G,H$ be any invertible comparison over an extension field, satisfying
$$
 H P_A(a,x,z)=P_B(\Phi(a,x,z))G .
$$

### 5.1 The scalar coordinates

Use ranks at generic points over the algebraic closure. The maximum rank is the sum of the source column dimensions and target row dimensions, by the zero top-right block and generic injectivity at sources and surjectivity at targets. Every hyperplane on which rank drops identically is one of the square tags. Indeed away from those hyperplanes, a rectangular block can lose rank only where two independent forms vanish. At the generic point of a square tag hyperplane only that block drops. If it belongs to a source, the entire target diagonal is still surjective so the defect is exactly that source size. If it belongs to a target, injectivity of the entire source diagonal gives exactly that target size as defect.

The dummy hyperplanes are therefore individually preserved, since their defects are unique and exceed every real size. The scalar component of $\Phi$ is consequently $\lambda a$ for a nonzero scalar $\lambda$, with no dependence on $x,z$. Divide $\Phi,H$ by $\lambda$ so this component is $a$. Write the other components at $(a,0,0)$ as $B_i(a),B_z(a)$.

### 5.2 Vanishing of unwanted blocks and shears

At scalar inputs, the top-right equation is $H_{ST}D_T=D_S G_{ST}$. For each source-target pair the coefficient spaces on the two sides are disjoint. Each side therefore vanishes. The images of the coefficients of a vertex diagonal span its row space, and their kernels have trivial intersection in its column space. This gives $H_{ST}=G_{ST}=0$. The same-side equations now give block diagonality within sources and within targets by the identical disjointness argument. On each square vertex the two diagonal actions coincide. A tall vertex has the row action twice the column action in direct sum, and a wide vertex has the column action twice the row action.

At a variable test arrow the remaining off-diagonal equation at scalar inputs gives a column $B_i(a)$ times an invertible scalar lying in the span of the endpoint forms. The two tests have disjoint endpoint spans, so $B_i=0$. The two padding arrows give the same conclusion for $B_z$ by injectivity of the two encodings and invertibility of the diagonal source actions. Thus there is no shear of scalar coordinates into the other labels.

At every source-target block the constant arrow coefficients can now be compared modulo the endpoint forms. They force the exact intertwining of every constant map. The remaining off-diagonal equations are $H_{TS}D_S=D_T G_{TS}$, hence both blocks vanish by disjointness and the same image and kernel argument. This includes all blocks where no arrow was used.

### 5.3 All remaining choices

The scalar sources and target have a common action $\theta\ne0$. The dummy actions equal it as well. Divide $G,H$ by $\theta$. Comparing the two tests for $x_i$ on all inputs forces the $i$th output coordinate of $\Phi$ to be precisely $F_i x_i$ with both target actions equal to $F_i$. The padding test forces $z$ unchanged. The identity links and operation arrows now give exactly the equations of Section 1. All additional source and target actions are forced as asserted in Section 3.

Conversely every solution of those equations gives a comparison by taking the blocks just described, and restoring $\lambda,\theta$ multiplies the three maps by $\lambda,\theta,\lambda\theta$. The normalized construction respects composition. Over $k$ both scalars disappear from the three determinants because $m\mid N$. This proves the simultaneous monomial formula. The construction works on zero input tensors as well as concise ones.

## 6. Infinitesimal and geometric assertions

A rank-defect calculation alone would not justify the claim about tangent spaces. Instead work over the dual numbers at the identity. The scalar component of the infinitesimal label change is initially an arbitrary linear vector $\dot a(a,x,z)$. On scalar inputs the top-right block of the differentiated equation is still $\dot H_{ST}D_T=D_S\dot G_{ST}$, giving zero on both sides. For each dummy vertex the diagonal equation now reads
$$
 (\dot H_{jj}-\dot G_{jj})\,\ell_j(a)=\ell_j(\dot a(a,0,0))I .
$$
Thus the scalar-to-scalar infinitesimal map preserves each dummy line on the dual, forcing a scalar. Evaluating the diagonal equation at arbitrary labels shows that $\ell_j(\dot a(0,x,z))=0$ for every dummy tag since the top-right blocks have vanished. The tags span. Remove this common infinitesimal scalar, and the same block equations as in Section 5 hold over the dual numbers. In particular all remaining operations are intertwined and the Frobenius equations kill the original infinitesimal maps. Only the common scalar of $G,H$ remains.

The two-dimensional scalar torus is present, and by Section 5 the geometric points are exactly its finitely many translates indexed by the original rational automorphisms. The tangent dimension at the identity is two. Thus the local ring at the identity is regular, and translations give smoothness everywhere over the algebraic closure. The normalized representatives form a finite constant subgroup defined over $k$, disjoint from the scalar torus. Multiplication gives the asserted direct product as group schemes, since it identifies each component with its reduced scalar translate.

Concision in the label mode follows from the spanning scalar tags, the variable tests and the padding injections. A common input kernel would vanish on the sources by their diagonal blocks, then on the targets by theirs. The dual argument gives spanning output. Finally, if the total excess of source rows over columns is $e>0$, the subspace of target columns has dimension exceeding the target row space by $e$ and maps into it for every slice. Section 3 ensures $e>0$.

To see instability directly, let $a_0$ be the total source column dimension and $b_0=a_0+e$ the source row dimension. Assign weights $N-a_0,-a_0$ on source and target columns and $N-b_0,-b_0$ on source and target rows. Both sums are zero with multiplicities. Under $P\mapsto HPG^{-1}$ the diagonal blocks have weight $-e$ and the bottom-left block weight $-N-e$. Negate all weights. Every nonzero entry now has positive weight. Taking the parameter to zero proves the nullcone claim. The label mode is unchanged.

## 7. Two consequences

* Use $C=I$ and always add the tall copies from Section 6. Even among concise unstable cubes with only scalar infinitesimal symmetries, the full simultaneous determinant question is sufficient for the original question. The finite group of components can still carry all the input symmetries.
* More generally, whenever some deterministic polynomial-time ordinary TI reduction for these cubes is available, the original problem has one of the same reduction type. In particular it would suffice to test just a single monomial on the first mode with the other two rows of $C$ zero, using a constant number of such tests for a fixed field. Indeed a nonempty determinant set is an affine subgroup of $(\mathbb Z/m)^3$ in logarithmic coordinates. If it misses zero, a cyclic character of the quotient by its direction subgroup separates it from zero, by the structure theorem for finite abelian groups. Test all characters, with emptiness detected by any of them. This last use of several tests is a Turing reduction.
