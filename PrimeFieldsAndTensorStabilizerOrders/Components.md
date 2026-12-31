# Comparison on tensors with scalar adjoint algebras and finite geometric stabilizers

## 1. Main statements

All three slots are named. For an ordinary three-tensor, the adjoint algebra on a pair of slots consists of the pairs of endomorphisms whose insertions on the two slots agree, with the opposite multiplication on the second coordinate. Call the pair scalar if these are precisely the simultaneous scalar endomorphisms. Require this on **all three pairs**, even after extension to an algebraic closure. Dimensions below count individual vector coordinates. Polynomial time over finite fields uses the explicit dense bit model with the field given explicitly.

**Theorem 1.** There is a deterministic polynomial-size construction over every field, taking a pair of ordinary three-tensors to a pair of ordinary three-tensors of the same format as each other, with these properties.

1. The new tensors are concise, have all three adjoint algebras scalar and have scalar centroid. In particular they are indecomposable over the algebraic closure. Their three dimensions are **three consecutive integers $D-1,D,D+1$ with $D$ even**, hence pairwise coprime.
2. The original **ordinary** comparison scheme is isomorphic to the new **special-linear** comparison scheme. The new ordinary comparison scheme is the product of the original one with $\mathbb G_m^2$. The maps respect composition, are defined over the ground field and are explicit in both directions.

In particular there is a parsimonious reduction from ordinary to special-linear comparison even with these restrictions. For ordinary comparison to ordinary comparison over $\mathbb F_q$ the count multiplier is $(q-1)^2$.

**Theorem 2.** Over arbitrary finite fields there is also a deterministic polynomial-time reduction from **special-linear** comparison to **special-linear** comparison on concise tensors with all three adjoint algebras scalar and scalar centroid. All three new dimensions are prime to the characteristic. On rational points the new comparison set is in explicit bijection with the original special-linear comparison set times $(k^\times)^2$. This construction does not require pairwise coprime dimensions.

**Theorem 3.** Fix any bound on the characteristic, without bounding the field size. The reductions of Theorems 1 and 2 can additionally require each output to satisfy the following.

* The ordinary stabilizer scheme is a product of the two-dimensional scalar torus with a **constant finite group scheme**. The component group with Frobenius action is the original ordinary rational stabilizer with trivial Frobenius action.
* The special-linear stabilizer scheme is finite étale. In Theorem 1 it is exactly the constant group of original ordinary rational automorphisms. In Theorem 2 its rational order is $(q-1)^2$ times the original special-linear rational order.

In Theorem 3 the comparison conclusions are on rational points of the original problem. The ordinary comparison scheme of the new pair is a disjoint union of split scalar tori indexed by the original ordinary rational comparisons. In particular all ordinary geometric components of the new comparison scheme are defined over the ground field. Geometric special-linear comparisons in Theorem 2 need not all be rational.

Thus a two-sided unambiguous decision procedure on the indicated restricted families would suffice for the respective unrestricted decisions in the stated characteristic ranges. The count transfers use exact factors and preserve zero. We give a further reduction to component orders alone in Sections 8–10.

For fixed characteristic the finite-component assertion and the two rational lift counts in the version retaining special-linear decisions were already obtained by [How little connected symmetry an unrestricted tensor instance needs](../DisconnectedStabilizersAndTensorComparison/matrix.md). Here we give a different matrix construction. It also yields the consecutive dimensions, removal of all scalar choices on the special-linear side in Theorem 1 and the independent repetitions in Section 9. The construction uses a named diagram as an intermediate step. For earlier reductions from systems of tensors see [Futorny, Grochow and Sergeichuk](https://arxiv.org/abs/1810.09219) and [Grochow and Qiao](https://arxiv.org/abs/2306.16317). The added requirements here include control of both scalar parameters, all three adjoints and the entire scheme of comparisons. We prove those properties directly.

## 2. Diagram and dimensions

A diagram has a distinguished fixed space $V_0=k$ and other named spaces $V_t$ of dimensions $n_t>0$. It carries lists of linear maps and bilinear maps, with coincidences of input and output spaces allowed. Use the identity on $V_0$. Pins are linear maps from $V_0$. A bilinear map with first input $V_0$ is treated as a linear map. Diagram maps below are invertible and respect every named arrow.

Start with the three original spaces and their duals. Insert the three evaluation pairings to $V_0$, so that the maps on the duals are forced inverse transposes. A covariant input tensor is the bilinear map from the first two dual spaces to the third space. Thus the ordinary diagram comparisons are exactly the ordinary tensor comparisons, over any commutative algebra over the field. Further named spaces may be added with their duals and pairings. Also include one auxiliary two-dimensional space with two basis vectors pinned, without a dual. Its comparison is the identity. Denote the paired types by $i,\bar i$, with corresponding actions $g_i,g_i^{-t}$. The term **type** here just means a named space of this diagram.

For each type $t$, including $0$ and the pinned space, take $l_t$ ordered copies, called vertices. Each vertex $v$ has the corresponding vector space $W_v$. In addition use $e_t$ extra copies of type $t$ on the column side only. Write
$$
                Y=\bigoplus_v W_v,\qquad
                X=Y\oplus E,\qquad E=\bigoplus_t V_t^{e_t}.
$$
Their dimensions are $D=\sum_t l_t n_t$ and $M=D+\sum_t e_t n_t$. Use a parameter space $P$ of dimension $P_0$ with one scalar $d_v$ per vertex, one further scalar $z$, and $w_t\ge1$ vector parameters $x_{tj}\in V_t$ for each $t\ne0$. Allow $w_0\ge0$ further independent scalar parameters, also treated as vectors of type $0$. Thus
$$
                     P_0=1+\sum_t l_t+\sum_t w_t n_t .
$$

We give a matrix $Z(u):X\to Y$ linear in $u\in P$. Its coefficients give a tensor in $Y\otimes X^*\otimes P^*$. A comparison will be written
$$
                        L Z(u) R=Z'(T u),                           \tag{1}
$$
so that the three actual covariant maps are $L,R^t,T^{-t}$. A block with column vertex $s$ and row vertex $v$ will be called an arrow $s\to v$ when speaking of its position. Multiple uses of a parameter are required to use the **same** parameter.

## 3. The matrix and its positions

Write $m=\max_t n_t$. All unspecified entries are zero.

1. At each diagonal position $v,v$ place $d_v I$. Within each type place $zI$ at every strictly forward arrow, meaning the row vertex is later than the column vertex. Also place $zI$ at the reverse arrows from last to first and from third to first. For the dual member $\bar i$ of each pair place $zI$ also from penultimate to second.
2. For each extra column copy of type $t$, designate two distinct row vertices of that type and place $zI$ from that extra copy to both. These designated rows are called special. No vertex is used in two such pairs. Choose special rows in the interior with at least one nonspecial vertex between any two of them. Leave at least the first and last three nonspecial.
3. For each $x_{tj}$ place it as a column map from type $0$ to type $t$ at $m+1$ distinct positions. This includes any type $0$ scalar parameters, using backward positions there. For each linear arrow $f$ place $z f$ at a position of the specified types. For each bilinear arrow $f:V_t\times V_s\to V_v$ place the map $f(x_{t1},-)$ from type $s$ to type $v$.

For item 3 assign a fresh pair of nonspecial vertices to every placement with all endpoints disjoint, even between different kinds of placements. If both types agree use a strictly backward arrow between nonconsecutive vertices, disjoint from the reverse arrows of item 1. Keep the first and last three vertices out of these placements. Within each type reserve an interval of $2(m+1)$ ordinary vertices free of all additional placements and away from the endpoints. Write $B_t$ for the number of item 3 placements involving type $t$, counting a placement only once at that type. It is enough to have
$$
              l_t\ge 4e_t+10(m+1)+10 B_t+30                         \tag{2}
$$
at each type. Indeed interleave the special rows with unused vertices in one interval and place the item 3 endpoints two positions apart in another. Keep the first and last three vertices and the reserved interval separate.

Require that the sizes $l_t-2e_t$ of the nonspecial sets distinguish the types, allowing equality only between the two members of a designated dual pair. We will choose dimensions satisfying all these conditions. Positions are assigned by the format alone, even to zero maps. The slice map is injective because the parameters occur separately in the diagonal, the forward arrows and the repeated column maps. The tensor is concise. The diagonal slices span all output directions and kill in common only the extra columns. Those columns are detected injectively by the $z$ slice. This proves all three flattening assertions.

### The exact comparison rule

Let $\gamma=\alpha\beta$ for two nonzero scalars $\alpha,\beta$. Given any diagram comparison $g$, write $g_t$ for its map in each type, including $g_0=1$. Use
$$
\begin{aligned}
 L_v&=\alpha g_t &&\text{on each row vertex of type }t,\\
 R_v&=\beta g_t^{-1} &&\text{on every column copy of type }t
                                  \text{ including the extra ones},\\
 T(d_v)&=\gamma d_v,\quad T(z)=\gamma z,\qquad
                 &x'_{tj}&=\gamma g_t x_{tj}.
\end{aligned}                                                     \tag{3}
$$
In the last line the notation specifies the transformed coordinates. Substitution verifies (1). We will prove that these are **all** comparisons, including over rings with nilpotents.

## 4. Intrinsic recovery of the vertices

First work over an arbitrary field extension. The diagonal subspace of the slice space is the span of its elements of rank at most $m$. In fact if $z\ne0$, take the reserved interval in type $0$ and select alternating column and row indices, starting with a column. The resulting $(m+1)$-square submatrix is triangular with $z$ on the diagonal. If $z=0$ but a vector parameter is nonzero, use its $m+1$ repeated column placements. In their selected rows and columns there are no other contributions, since the source and target vertex lists are disjoint, all the endpoints are exclusive and $z=0$. The rank is at least $m+1$. Conversely each individual diagonal slice has rank at most $m$.

In this diagonal space the coordinate lines are intrinsic. For example the drop from the full row rank $D$ is the union of the hyperplanes $d_v=0$, and the individual axes are intersections of all but one of these hyperplanes. Apply this after passing to the algebraic closure, so that equality of unions implies permutation of the hyperplanes. Consequently (1) induces a permutation of the vertices, carrying each row space to its partner by the images of the diagonal slices. The common kernel $E$ is preserved on the column side, and the induced change on $X/E$ matches the same vertices, by taking intersections of the kernels of the other diagonal slices. In matrix notation the row map and the inverse of the induced column map are block permutations for this same vertex permutation.

The special rows are intrinsic too. If there are extra columns, the images on their common kernel $E$ span a single subspace of $Y$, namely the paired diagonal images of the extra copies from item 2. Its nonzero coordinate projections identify exactly the special rows. Without extra columns this set is empty.

For **nonspecial target rows** the presence of a nonzero off-diagonal block as a function of the parameters is preserved by the vertex permutation. Indeed the possible additional column shear into $E$ has no contribution there. On the nonspecial vertices take the undirected graph joining two distinct vertices if at least one of the two directions occurs. Its maximal cliques of size at least three are exactly the individual nonspecial type sets. They are complete by item 1. Cross-type edges are a matching by item 3, hence cannot be in a triangle. Inside a clique the directed arrows with no reverse all respect the order, and their transitive closure recovers the order. To ensure this, use the placement intervals of Section 3 so that every backward arrow of item 3 is also nonconsecutive **in the nonspecial order**, which holds since its endpoints lie in the separate interval without special rows. The reverse arrows of item 1 have the same nonconsecutiveness. Thus every consecutive forward step survives. The sizes distinguish types except for the possible paired ties. In a tie the reverse arrow from penultimate to second distinguishes the two members. All nonspecial vertices are now identified individually.

For a special vertex, its outgoing arrows to nonspecial rows are exactly the later nonspecial vertices in its own type. This nonempty list determines both the type and its position, by the intervening ordinary vertices. Thus every vertex is identified. In particular the permutation in the common format is the identity. None of these arguments require the specified linear or bilinear maps to be nonzero.


## 5. Determining every comparison and the adjoint algebras

We first justify using the diagonal slices over arbitrary commutative $k$-algebras. Work over a local algebra with maximal ideal $\mathfrak m$. Reduce the comparison modulo $\mathfrak m$. Section 4 shows that in $L$ the off-diagonal blocks vanish modulo $\mathfrak m$. In $R$ every old block row vanishes outside its own diagonal block modulo $\mathfrak m$, including its entries on $E$. The diagonal blocks of both matrices are invertible. Let $\mathfrak a\subseteq\mathfrak m$ be the ideal generated by all those indicated off-diagonal entries.

Write $D_v$ for the individual diagonal slice. In $L D_v R$, every position outside both row $v$ and column $v$ has entries in $\mathfrak a^2$. Since this is a target slice, its parameter $z'$ belongs to $\mathfrak a^2$, by a clean forward position away from $v$. Every transformed vector parameter belongs to $\mathfrak a^2$ by a repeated column placement avoiding $v$ (endpoints are disjoint and there are at least two copies). Consequently every off-diagonal entry of this slice belongs to $\mathfrak a^2$. Reading its blocks in row $v$ and column $v$ and using invertibility of the diagonal blocks yields $\mathfrak a=\mathfrak a^2$. This finitely generated ideal is zero by Nakayama's lemma. Thus over the local algebra we have
$$
               L=\operatorname{diag}(L_v),\qquad
               R=\begin{pmatrix}\operatorname{diag}(R_v)&0\\ H&R_E\end{pmatrix},
                        \qquad L_v R_v=c_v I .
$$
Here $R_E$ and the $c_v$ are invertible. If there are no extra columns omit the lower blocks. This also gives the form over fields.

A nonspecial forward position inside one type forces $z'=\gamma z$ for a single unit $\gamma$, common to all types. In each type all column blocks $R_v$ are equal. In fact all except possibly the last are equal by using the nonspecial last row. The first row sees both the third and last columns by the two reverse arrows. This proves the assertion. As a result all nonspecial row blocks in the same type equal one matrix $L_t$ and the column blocks there are $\gamma L_t^{-1}$.

For an extra column and its two designated rows, (1) on $E$ first forces $R_E$ to be block diagonal on the separate extra copies. Indeed only one extra copy is active at either of those rows. It also forces the two row blocks to agree, say with value $L'$, and the corresponding block of $R_E$ is $\gamma (L')^{-1}$. Take a nonspecial column of the same type strictly between the two special rows. In the earlier row there is no ordinary off-diagonal contribution at that column. Hence the corresponding block of $H$ into this extra copy is zero. In the later row the forward contribution now gives $L'\gamma L_t^{-1}=\gamma I$, so $L'=L_t$. At any old column use the row of this pair different from that column. The ordinary block there is either zero or already gives precisely the required $z'I$ by the known equality. No special row has any item 3 position. Therefore that block of $H$ is zero as well. This proves $H=0$ and identifies all row and column blocks.

Let $\alpha=L_0$ on the one-dimensional base type, $\beta=\gamma/\alpha$, and $g_t=\alpha^{-1} L_t$. Then $g_0=1$. Reading the diagonal and vector positions gives exactly the transformation of the parameters in (3). Reading a linear map position gives $g_v f=f' g_s$, and the bilinear positions give
$$
                       g_v f(x,y)=f'(g_t x,g_s y).
$$
Thus $g$ is an actual diagram comparison. These formulas are unique and regular on the comparison scheme. For an arbitrary base algebra the identities hold by localization at every maximal ideal. The extracted scalar and matrix inverses exist globally since they exist locally. This proves the claimed scheme isomorphism by (3) and its inverse, with composition respected.

### Pairwise adjoints

We record the three checks because the full centroid alone gives a weaker restriction. Take all endomorphisms over any field extension. Use transpose identifications for the dual slots.

* Suppose $A Z(u)=Z(u)B$ identically. Applying this to $D_v$ forces $A$ block diagonal and $B$ of the displayed lower block form, with its old diagonal blocks equal to those of $A$. No invertibility is assumed. The $z$ positions with nonspecial target rows make all the old blocks identical within each type, since every earlier column is seen by the last row and the first row sees the last column. At a repeated vector position one has $A_t x=x A_0$ for all $x$. Hence all blocks are the same scalar. Conciseness on the column side forces $B$ to be this scalar as well.
* Suppose $A Z(u)=Z(Cu)$. Each $A D_v$ is supported on one column. Therefore the transformed $z$ and all vector parameters vanish on that slice, by the repeated positions. It follows that $A$ is diagonal by vertex with scalar blocks. All row vertices receive a $zI$ from another old vertex, so applying the identity to the pure $z$ slice makes the scalars equal. Injectivity gives the same scalar on $P$.
* Suppose $Z(u)B=Z(Cu)$. Now each $D_v B$ is supported on one row, again forcing vanishing of the other parameters. Thus $B$ has the same lower block form with scalar old diagonal blocks. Every old column has a $zI$ position at a nonspecial row, including the last column by the arrow to the first row. Hence all its scalars agree, say with $\eta$, and $z'=\eta z$. Reading the extra columns gives $B_E=\eta I$. The two special rows of each extra copy force the entire remaining lower left block to vanish, using the row different from the column in question as above. Thus $B,C$ are scalar.

The centroid is therefore scalar. A nontrivial direct sum decomposition of a concise tensor would supply a nonscalar centroid idempotent by projection onto a summand. This proves absolute indecomposability.

## 6. Removing the scalar ambiguity in the special-linear problem

First choose equal vertex multiplicities for each dual pair and set every $w_t=1$ for $t\ne0$. Take just one extra copy, of type $0$. Then $M=D+1$. Because each map on a dual space has inverse determinant and the pinned space has identity map, the three determinants in (3) are
$$
                        \alpha^D,\qquad\beta^{D+1},\qquad
                                 (\alpha\beta)^{-P_0}.              \tag{4}
$$

Choose the paired multiplicities as distinct sufficiently large integers for distinct pairs, respecting (2). Next choose the multiplicity of the pinned two-dimensional space, different from and larger than all of them, so large that $C=D-P_0\ge1$ when computed provisionally with $w_0=0$. This works because each such vertex increases $C$ by one, and $C$ is independent of $l_0$. Now take $w_0=C+1$. These extra parameters affect $B_0$ only, and force $P_0=D-1$. Choose $l_0$ large enough that $l_0-2$ exceeds all the other multiplicities, (2) holds, and $D$ is even. All choices are polynomially bounded. The three dimensions $D-1,D,D+1$ are pairwise coprime.

Equating (4) to one forces $\alpha=\beta=1$ even over commutative rings. Indeed $(\alpha\beta)^{D(D+1)}=(\alpha\beta)^{P_0}=1$ implies $\alpha\beta=1$, and $\alpha$ has both consecutive powers equal to one. Conversely every ordinary diagram comparison works with these two scalars equal to one. This proves Theorem 1, including its exact scheme and counting assertions.


## 7. Retaining all three special-linear tests

We now tune the three characters independently. Write $k=\mathbb F_q$ of characteristic $p$, let $a_1,a_2,a_3$ be the three original dimensions, and put
$$
       a_i=p^{v_i}b_i,\quad p\nmid b_i,\qquad A=\max_i v_i .
$$
Choose positive primes $r_i$ not dividing $p(q-1)$ with
$$
  1.01<\frac{b_2r_2}{b_1r_1}<1.02,\qquad
  0.60<\frac{b_3r_3}{b_1r_1}<0.61 .                              \tag{5}
$$
They can be found with polynomial magnitudes in the input bit length. For example try doubling positive $R$, taking $r_1$ between $R$ and $2R$ and then using the displayed intervals. The [prime number theorem](https://www.math.lsu.edu/~mahlburg/teaching/handouts/2014-7230/Selberg-ElemPNT1949.pdf) gives $\gg x/\log x$ primes in each fixed proportional interval $(c_1 x,c_2 x)$ for $0<c_1<c_2$. Here the scales are at least $R/\max a_i$, and at most $2R\max a_i$. There are only $O(1+\log q)$ forbidden primes, so a polynomial bound on $R$ suffices. Take the first admissible prime at each step and double again on failure. Trial division up to these polynomial magnitudes suffices. The proof only needs the asymptotic assertion since the search does not require its threshold.

Set $u_i=r_i p^{A-v_i}$. These are polynomial since $p^A\le\max a_i$, and are coprime to $q-1$. Use the following choices. All imbalance not explicitly specified is zero.

* For the original first space and its dual take $l_1-l_{\bar1}=u_1$. The other paired spaces have equal row multiplicities.
* Add $e_{\bar1}=u_1$ extra columns of the first dual type and $e_{\bar2}=u_2$ of the second dual type. Add more columns of type $0$ as specified below.
* Use $w_0=0$. Give each type other than $0$ one vector parameter, and the third dual type $u_3$ additional vector parameters.

For a sufficiently large polynomially bounded integer $s$ prime to $p$, arrange
$$
                D=s b_1 r_1,\qquad M=s b_2 r_2,\qquad
                       P_0=s b_3 r_3 .                            \tag{6}
$$
To see that the size conditions are consistent, first choose all paired row multiplicities satisfying (2) with the stated differences, independently of $s$. Separate distinct pairs by gaps exceeding $4\sum_i u_i+10$ so the ordinary type sizes after removal of special vertices cannot collide across pairs. Let $D'$ denote the dimension contributed by these paired rows and $P'$ their number of vertices plus $1+\sum_t w_t n_t$, including the vector parameter on the pinned two-dimensional space. Write $l_*$ for its row multiplicity. The remaining equations have the integral solution
$$
\begin{aligned}
        e_0&=M-D-u_1a_1-u_2a_2,\\
        l_*&=D-P_0-D'+P',\\
        l_0&=2P_0-D+D'-2P'.
\end{aligned}
$$
Indeed a pinned vertex contributes two to $D$ and one vertex to $P_0$. By (5), as $s$ increases the ratios to $D$ of $l_*,l_0,e_0$ approach constants respectively in $(0.39,0.40),(0.20,0.22),(0.01,0.02)$. Thus both large types have distinct ordinary sizes exceeding all the others, $e_0\ge0$ and (2) holds including $l_0\ge4e_0+10(m+1)+10 B_0+30$. The inequalities have fixed positive margins after accounting for the previously fixed polynomial quantities. Trying successive positive $s$ prime to $p$ therefore reaches them at polynomial size. All three dimensions in (6) are prime to $p$.

For a diagram comparison write $d_i=\det g_i$ on the original spaces. The three determinants of the output comparison in (3) are precisely
$$
          \alpha^D d_1^{u_1},\qquad
          \beta^M d_2^{u_2},\qquad
          (\alpha\beta)^{-P_0} d_3^{u_3}.                          \tag{7}
$$
Indeed the extra first dual columns cancel the first imbalance in the column action, and the second dual columns give the second positive exponent after inversion. The parameter map is inverse transposed in the tensor, giving the third positive exponent from the extra third dual parameters.

On rational points take $\lambda,\mu$ with
$$
                     \lambda^{p^A}=\alpha^s,\qquad
                     \mu^{p^A}=\beta^s .
$$
These are unique by Frobenius. Because $a_i u_i=p^A b_i r_i$, the three values (7) are the respective $u_i$th powers of the determinants of
$$
               \lambda g_1,\qquad \mu g_2,\qquad
                              (\lambda\mu)^{-1}g_3 .               \tag{8}
$$
All three powering maps are automorphisms of $k^\times$. Thus (7) equals $(1,1,1)$ precisely when (8) is special-linear. The maps (8) still compare the original tensor because their three scalar multipliers have product one. Conversely given a special-linear comparison and arbitrary $\alpha,\beta\in k^\times$, undo (8), take the unique corresponding diagram comparison and use (3). This proves Theorem 2.

The same calculation handles specified nonzero determinant values $\delta_i$ on the original maps. In that case prescribe $\delta_i^{u_i}$ on the corresponding output maps. No finite-field roots of degrees $r_i$ need be extracted.

## 8. Passing to constant finite components

We spell out how to impose the rationality of the original maps by diagram arrows in bounded characteristic. The construction uses the idea of [Frobenius marking over the ternary field](../FrobeniusMarkingAndExactTensorComparison/twenty-frobenius.md). It is applied before the matrix construction. Let $q=p^f$.

For each original space $V$ introduce a cycle of $f$ based copies $V^{(j)}$, $0\le j<f$, of the same dimension, using $V$ as the zeroth copy and taking indices modulo $f$. At each stage introduce the symmetric powers through degree $p$ and the ordinary bilinear multiplications
$$
       V^{(j)}\times\operatorname{Sym}^{i-1}(V^{(j)})
                     \longrightarrow \operatorname{Sym}^i(V^{(j)})
                              \qquad(2\le i\le p).
$$
Use the symmetric algebra, including in characteristic two. Their values span the outputs, so comparisons on these spaces are necessarily the induced symmetric powers, over arbitrary base algebras. Insert a **linear** arrow $V^{(j+1)}\to\operatorname{Sym}^p(V^{(j)})$ sending basis vectors to the corresponding pure $p$th monomials. It forces
$$
                       g_{j+1}=g_j^{[p]}
$$
entrywise, by the Frobenius identity on the symmetric algebra. Conversely these choices give all required comparisons. Include dual spaces and evaluation pairings for all new spaces. Their maps are uniquely determined.

The only additional equations on the original comparison are therefore $g^{[q]}=g$ on each matrix. Over $k$ the polynomial $X^q-X$ is the product of the distinct linear factors $X-a$ with $a\in k$. Consequently the diagram comparison scheme is the **constant finite scheme** indexed by the original ordinary rational comparisons. This holds for nonreduced original stabilizers too. No description of those stabilizers is needed.

At fixed characteristic bound the dimensions $\binom{n+p-1}p$ of the largest new powers are polynomial in the original dimensions. There are only $f\le\log_2 q$ stages. The reduction therefore has polynomial bit size and uses deterministic arithmetic. In fact the same assertion holds on any formats where the symmetric powers through degree $p$ and the stage lists have polynomial total size.

Apply Theorem 1 with these diagram spaces. The ordinary comparison scheme is exactly a product of the constant finite scheme with the two scalar parameters in (3). The special-linear comparison scheme is the constant scheme itself. For Theorem 2 use the same marking and the dimensions (6). Rational comparisons are still computed by (7)–(8) because every choice of original rational maps extends uniquely through the new arrows. For each fixed geometric diagram comparison the first two equations of (7) give finite étale root schemes for $\alpha,\beta$, since $p\nmid DM$. The third equation cuts out a union of geometric points in that reduced finite scheme. This proves Theorem 3.


## 9. Independent repetitions without decomposable outputs

The following strengthening will be useful because taking a direct sum of identical tensors introduces a factorial and, more importantly, leaves the class of absolutely indecomposable tensors.

**Proposition 4.** For a diagram $A$ as in Section 2 and every integer $r\ge1$ there is a single tensor $Z_r(A)$ with the restrictions of Theorem 1 and ordinary stabilizer scheme
$$
                \mathbb G_m^2\times \operatorname{Aut}(A)^r .
$$
The special-linear stabilizer scheme is precisely $\operatorname{Aut}(A)^r$. The three dimensions are $rD_0-1,rD_0,rD_0+1$ for an even $D_0$ depending only on the diagram format, polynomially bounded **independently of $r$**. An ordered list of $r$ diagrams of common format works as well, with the product of their automorphism schemes. Comparisons are componentwise.

**Proof.** Use $r$ copies of the positions in Section 6. Take a single common parameter $z$ for all copies. Every $d_v$ and every vector parameter is separate. Use the one extra column of type $0$ only in the first copy. In each copy make the type $0$ clique large enough that its size and its size minus two are bigger than the sizes of all other types. Between the type $0$ cliques of each two successive copies insert one forward arrow with value $z$, from the earlier copy to the later one. Reserve separate nonspecial interior endpoints for these arrows, disjoint from all other placements, so the cross-clique edges are still a matching. Two more reserved endpoints per copy are sufficient.

Use the provisional $C$ of Section 6 computed on one copy. Put $C+1$ scalar parameters of type $0$ in every copy except the first, where we use $C-1$. Choose the common $l_0$ large enough for all these placements, keeping the row dimension $D_0$ per copy even. The parameter count in each copy **excluding** $z$ is $D_0$, except in the first where it is $D_0-2$. Hence $P_0=rD_0-1$ as asserted.

The recovery proof still applies. In the graph on nonspecial vertices the type $0$ cliques are recognized by their sizes. The directed connections between them are exactly an ordered path. They are therefore fixed individually. Each other type clique is connected to its own type $0$ clique by the repeated column placements and has no edge to any other copy. Within that copy use the sizes, ordering and dual tags as before. Section 5 now gives a common $\gamma$ from the shared parameter. If $\alpha_j$ is the row scalar on the type $0$ vertices of copy $j$, its column scalar is $\gamma/\alpha_j$. The directed connection to copy $j+1$ forces $\alpha_{j+1}=\alpha_j$. No constraints link the other diagram maps. The same equations in the pairwise adjoint checks tie the scalar blocks of adjacent copies. All determinant contributions of the paired types cancel within each copy. Section 6 therefore applies to the total dimensions and gives the special-linear assertion. $\square$

### Prime-field input

Let $k=\mathbb F_{p^f}$ with polynomial-basis generator $\xi$. For ordinary comparison one can first make a diagram over $\mathbb F_p$ with exactly the original rational comparisons as its rational comparisons. For instance take the two dual input spaces and the output space of the bilinear presentation of the tensor, now as prime-field spaces, and keep its bilinear multiplication table by restriction of scalars. Add multiplication by $\xi$ as a linear loop on each. The loops force $k$-linearity. The two input actions give the original two covariant actions by inverse transpose over $k$. Add prime-field duals and the fixed pinned space as in Section 2. This is polynomial in the explicit bit size. We do **not** replace any determinant-one requirement by a prime-field determinant-one requirement on restriction of scalars.

Consequently ordinary comparison over arbitrary finite fields reduces parsimoniously to special-linear comparison on the consecutive formats of Theorem 1 **over prime fields alone**. In bounded characteristic we can use the marking of Section 8 on the prime-field diagram itself, adding the marking arrows to the independently moving spaces before their prime-field duals. This gives a constant finite special-linear comparison scheme whose rational points are exactly the original ordinary comparisons.

## 10. An approximation criterion confined to the consecutive formats

For a tensor $Z$ over $\mathbb F_p$ write $N(Z)$ for the sum of its three dimensions, $C(Z)$ for the number of Frobenius-fixed geometric components of its ordinary stabilizer, and $h(Z)$ for its ordinary rational stabilizer order. Fix $0<\epsilon<1$. The approximation guarantee for a statistic $a$ is a positive rational with
$$
          2^{-N(Z)^{1-\epsilon}}\le \widehat a(Z)/a(Z)
                                      \le 2^{N(Z)^{1-\epsilon}} .  \tag{9}
$$

**Theorem 5.** The following hypotheses are needed only on concise ordinary three-tensors over prime fields of three consecutive dimensions with even middle dimension and scalar adjoint algebras on all pairs. In particular the tensors have no nontrivial direct sums even geometrically.

1. An $\mathsf{FUP}$ approximation (9) to $C$ suffices for ordinary three-tensor comparison over **all** finite fields in $\mathsf{UP}\cap\mathsf{coUP}$. One may equally use the special-linear fixed-component count on these outputs. No maximum-certificate theorem is needed.
2. An $\mathsf{FUP}$ approximation (9) to $h$, or to the special-linear rational stabilizer order, suffices for ordinary comparison by the same argument. With the [full-order records](../TensorUniqueMaxima/FullOrder.md) and [successive determinant argument](../DisconnectedStabilizersAndTensorComparison/counting.md), it also gives both decisions for special-linear comparison and arbitrary simultaneous determinant prescriptions on unrestricted three-tensors, as well as exact comparison counts.
3. For each fixed bound on the input characteristic, the implication in part 2, including the determinant conclusion with its indicated dependencies, holds using just (9) for the **total number of geometric components**, restricted further to ordinary stabilizers that are products of the universal scalar torus with a constant finite group, and special-linear stabilizers that are constant finite groups. On this domain either component count works.

The first part strengthens the direct-sum criterion of [Short lists of possible orders, Section 7](../TensorComparisonBySliceRankAndSymmetry/Alternatives.md) in the restrictions on the approximation inputs. Part 3 has no Frobenius action to recover.

**Proof.** First take a pair of arbitrary inputs and obtain ordinary prime-field tensors $X,Y$ by the diagram construction above and Theorem 1. They are concise with scalar centroid and have the same format. Their ordinary rational comparison is equivalent to the original one. In particular they are each geometrically indecomposable. Form
$$
                       X\oplus Y,\qquad X\oplus X,\qquad Y\oplus Y
$$
using direct sums on all three spaces. These are intermediate data, never queried directly.

For either statistic $a=C$ or $a=h$ one has
$$
         a(X\oplus Y)=a(X)a(Y)(1+\mathbf 1_{X\simeq_k Y}),          \tag{10}
$$
where here the field of $X,Y$ is the prime field. To check this, the centroid of the sum is the product of the scalar centroids. Indeed in the equal-insertion equations, on a mixed choice of summand indices with two equal and one different, any off-diagonal block in the odd slot is forced to vanish by conciseness. Thus the two primitive idempotents are intrinsic and automorphisms preserve or exchange the two summands simultaneously. The subgroup preserving the two is a direct product. The other part is empty or a coset of it, with a rational representative exactly in the case of a rational comparison. These parts are open and closed on geometric points, as the action permutes the two idempotents. A Frobenius-fixed geometric component in the exchanging part would give a rational representative by [Lang's theorem](https://wstein.org/papers/bib/Lang-Algebraic_Groups_Over_Finite_Fields.pdf) on the reduced connected identity subgroup. Conversely a rational representative gives the same component count on both parts. This proves (10) with no smoothness assumption.

For each of the three intermediate tensors $B$ use its diagram from Section 2 with automorphisms exactly the ordinary automorphisms of $B$, then apply Proposition 4. The fixed-component count of either resulting stabilizer is $C(B)^r$. The rational orders are $(p-1)^2 h(B)^r$ and $h(B)^r$ respectively. For part 3 add the Frobenius markings before Proposition 4. Then either total component count is $h(B)^r$. All three query formats agree. Thus the exact ratio of the square of the first answer to the product of the other two is
$$
                         1\quad\text{or}\quad 4^{-r}
$$
according as the original inputs are equivalent or inequivalent. Even a common multiplicative bias across this format would cancel in this test.

Take $r$ large enough that $4(3rD_0)^{1-\epsilon}<r$, possible with a polynomial bound by independence of $D_0$ from $r$. One can use any fixed positive rational smaller than $\epsilon$ in choosing the bound. The approximated ratio is strictly above $2^{-r}$ on equivalence and strictly below it on inequivalence. The comparison uses rational arithmetic with polynomial bit lengths. This proves the two-sided ordinary assertion by running the three unique computations and testing the result or its negation.

For parts 2 and 3 one also gets the original source order $h_0$ within any fixed relative tolerance. Use the prime-field diagram of the source itself, before its first packing, whose prime-field rational automorphisms are precisely the original rational ones. Apply Proposition 4 directly, with the marking for part 3. The statistic after removal of the known scalar factor if present is $h_0^r$. Choose $r$ so that $(3rD_0)^{1-\epsilon}<r/20$. Thus the estimate, after the same factor removal, bounds $h_0$ in an interval of ratio at most $2^{1/10}<2$. Even taking a rational root numerically is unnecessary. For a proposed order $m$ check the corresponding inequalities on $m^r$, choosing $r$ divisible by twenty.

We state precisely the extra inputs for the last step. The full-order result gives records with labels dividing the rational source order, exactly one record at that order, and a unique attached positive comparison certificate at the full order on equivalent inputs. It uses the structural preprint and frame selections identified in [the proof map](../TensorUniqueMaxima/README.md). The interval forces the unique full record since every proper divisor is at most half the order. This gives the exact ordinary source order. The ordinary comparison bit has already been obtained on both outcomes. On an empty comparison set return zero. On a nonempty one, apply the [successive determinant procedure as used in Section 6 of Short lists](../TensorComparisonBySliceRankAndSymmetry/Alternatives.md). It computes the homogeneous kernel order after each character and tests whether the requested value occurs in the current nonempty coset by the corresponding unambiguous certificate. If any test fails the count is zero. Otherwise the final homogeneous order is the exact count by the coset property. These uses of the full-order and character results are separate from the matrix construction and from the first part of the theorem. $\square$

The approximation hypotheses are sufficient conditions. No algorithm for (9) in this generality is assumed in the unconditional reductions of Sections 1–9.


## 11. A prime-field statistic using only geometric dimension and finite components

**Corollary 6.** For all the conclusions of Theorem 5 part 2 it also suffices to have (9) for
$$
                p^{\dim G_Z} C(Z),\qquad
                G_Z=(\operatorname{Stab}_{\rm GL}(Z)_{\rm red})^\circ ,
$$
on the same consecutive prime-field formats with scalar adjoints. There is no need to supply the dimension separately. If the original ordinary source dimension is computable with a unique polynomial transcript, just (9) for $C$ on those prime-field formats suffices, with the same full-order and character dependencies for the determinant conclusions. In particular the latter applies for $p$ larger than the sum of the original dimensions by [Short lists, Theorem 1](../TensorComparisonBySliceRankAndSymmetry/Alternatives.md).

**Proof.** For ordinary comparison use the three calls of Theorem 5. The extra dimension powers cancel because the identity-component dimension of a direct sum in (10) is the sum of the two dimensions, and the ordinary repetition has dimension two plus $r$ times the diagram stabilizer dimension. This needs no dimension algorithm or certificate theorem.

For a source over $k=\mathbb F_q$, $q=p^f$, let $d$ be its ordinary geometric stabilizer dimension and $C_e$ the number of components fixed by the $e$th power of $q$-Frobenius. Extend to $k_e=\mathbb F_{q^e}$ and form the prime-field diagram of Section 9 for this extended tensor. Its geometric stabilizer dimension is $fe\,d$ and the number of geometric components fixed by prime-field Frobenius is exactly $C_e$. Indeed over the algebraic closure, multiplication by a generator of $k_e$ over the prime field has $fe$ distinct eigenvalues, one for each embedding. The loops force preservation of the corresponding blocks. The restricted bilinear map is the product of the conjugate maps because $k_e\otimes_{\mathbb F_p}\bar k$ is the product over the embeddings. This gives a product of the $fe$ conjugate stabilizers, with Frobenius cycling the factors. A fixed tuple of components is determined by one component fixed after that entire cycle, namely by the $q^e$-power Frobenius.

Thus Proposition 4 on this diagram gives
$$
               p^{\dim G_Z} C(Z)=p^2(q^{ed}C_e)^r .
$$
The free factor is $p^2$ rather than $(p-1)^2$ because this is a dimension statistic. With $d$ known one can instead use $C(Z)=C_e^r$. As in Theorem 5 choose $r$ large enough to derive two-sided estimates of $q^{ed}C_e$ within a factor $2^{1/20}$.

For completeness take polynomially bounded prime degrees $e$ with $q^e\ge16 n$, where $n$ is the sum of the original dimensions, and with product exceeding $q^{n^2}$. They exist by the prime number theorem and can be found by trial division. Use [compatible finite fields](../TensorStabilizersByFlagsAndWeights/Selection.md) with unique arithmetic transcripts. The rational order $h_e$ over $k_e$ is $C_e$ times the rational order of the reduced connected identity subgroup by Lang. By the [connected order bounds, Section 6](../TensorComparisonBySliceRankAndSymmetry/Alternatives.md),
$$
              15/16\ \le\ h_e/(q^{ed}C_e)\ \le\ (16/15)^2 .
$$
Consequently the possible interval for $h_e$ has ratio at most $2^{1/10}(16/15)^3<2$. As before, power inequalities suffice and the full-order record gives $h_e$ uniquely. On the rational group over $k_e$ ordinary $q$-Frobenius has orbits of size one or $e$, so $h_e$ is congruent to the original order modulo $e$. The Chinese remainder theorem recovers that order since it is less than $q^{n^2}$. Finish as in Theorem 5. $\square$

In particular the prime-field reductions do not require a field-size bound relative to the tensor dimensions. The unqualified all-characteristic reduction in Corollary 6 still uses a dimension contribution when the dimension is unknown. Neither that corollary nor Theorem 5 proves an unconditional two-sided unambiguous algorithm for unrestricted tensor comparison.

