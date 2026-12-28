# How little connected symmetry an unrestricted tensor instance needs

This note uses the rigid bipartite graph idea from [removing three partitions](../TensorOrderAndGroupExtensions/partitions.md). Here all auxiliary lines on the same side must scale together. We also control the three determinants independently, including when the side lengths vanish in the field.

## 1. The reduction

Fix a prime $p$. Allow arbitrary explicit $k=\mathbb F_q$ with $q=p^f$. Let $T$ be a covariant tensor on three named spaces of positive dimensions $n_1,n_2,n_3$. Write
$$
              H=\operatorname{Stab}_{\prod_i\mathrm{GL}_{n_i}(k)}(T)
$$
for the **finite group** of rational stabilizers. Let $\underline H$ denote the constant finite group scheme over $k$.

**Theorem 1.** There is a polynomial-time construction of a single concise three-tensor $\widehat T$ over $k$ with the following properties.

* Ordinary comparison of two inputs is equivalent to ordinary comparison of their outputs. Over $k$, and also as comparison schemes with a constant finite comparison set on the right, the output comparisons are the input **rational** comparisons times two independent nonzero scalars. Composition is componentwise.
* The ordinary stabilizer scheme of the output is
$$
                 \mathbb G_m^2\times\underline H.
$$
The torus is precisely the universal scalar subgroup on three tensor factors whose scalar product is one. The quotient by it has trivial Frobenius action.
* Special-linear comparison of two inputs is equivalent over $k$ to special-linear comparison of the very same outputs. All three output dimensions are prime to $p$. The **special-linear** stabilizer scheme of the output is finite étale. Its geometric points need not all be rational.

Thus in fixed characteristic it suffices for unrestricted ordinary TI in UP to handle tensors with no positive-dimensional symmetry after dividing out the universal scalars, with smooth stabilizer and split component group. Here “split” means that every component is defined over the base field. For unrestricted special-linear comparison it suffices to handle finite étale special-linear stabilizers with this same restriction on the ordinary stabilizer. These are reductions to promised families. No recognition algorithm for the families is needed.

Use the same format on both sides, with a fixed order of all three spaces. Incompatible input dimensions can be rejected directly, or sent to a fixed negative pair by applying the construction to a zero and a nonzero tensor of the same positive format.

The point-count interval for connected stabilizers cannot be applied by discarding the finite factor. In this construction its order is **exactly** the order sought for the input, even if the input stabilizer had positive dimension. In particular the restriction in this theorem still includes the difficulty of arbitrary graph isomorphism via [Grochow and Qiao](https://arxiv.org/pdf/1907.00309#page=11). This reduction gives no separation of complexity classes.

## 2. A typed multiplication table for rational comparisons

Use a list of named nonzero vector spaces and a list of named bilinear maps $A_i\otimes A_j\to A_l$. Comparisons are tuples of invertible matrices respecting every map. Take a distinguished line $\mathbf 1$ with its ordinary multiplication, so its comparison scalar is one. A linear map is encoded by giving it an extra $\mathbf 1$ input. For any named space we can add a dual space and an evaluation to $\mathbf 1$, forcing exactly the inverse transpose. Tensor products can be added by the universal bilinear map, forcing exactly the tensor product comparison. Successively adding such spaces and the map from $\mathbf 1$ selecting $T$ encodes the original data. These are bijections on comparison functors over commutative $k$-algebras.

For each of the three original spaces $V$ introduce successive named copies $V_j$ with $V_0=V_f=V$, of the same dimension and in fixed coordinates. For $0\le j<f$ form the $p$-fold tensor power of $V_j$ by successive products and add its natural quotient to the symmetric power $\operatorname{Sym}^p(V_j)$. This forces the action on the latter space by surjectivity. Add the linear map
$$
           V_{j+1}\longrightarrow\operatorname{Sym}^p(V_j),
                     \qquad e_a\longmapsto e_a^p
$$
defined on the named basis and extended linearly. Its comparison equation is $g_{j+1}=g_j^{[p]}$, entrywise powering, by the binomial identity in the commutative symmetric algebra. Closing the cycle gives $g_0^{[q]}=g_0$. It is important here to use the symmetric quotient. In the tensor power itself mixed words would survive. Since $X^q-X$ splits with distinct roots precisely in $k$, the comparison scheme is now the constant finite scheme of rational input comparisons. This assertion includes rings with idempotents, on which the comparison may be locally constant.

Give every nonunit type a dual partner by adjoining a fresh dual where needed. Each pair then contributes inverse determinant characters. One may simply adjoin a fresh dual to every previous nonunit type in a final pass. Keep these pairings fixed. The table has polynomial explicit size since $p$ is fixed, $f$ is explicit and no step forms a tensor power of degree $q$.

## 3. Named blocks inside one matrix space

For each type $i$, including $\mathbf 1$, take $l_i\ge1$ left copies and $r_i\ge1$ right copies of its space, called ordinary vertices. The remaining vertices on each side are lines, called anchors. Let $U,V$ be the left and right direct sums. A bipartite graph $\Gamma$ on the vertices will have the following properties.

1. Its minimum degree is two, there are no four-cycles, and it has no nonidentity side-preserving automorphisms.
2. Every ordinary vertex has degree two. No edge joins two ordinary vertices.
3. There are sufficiently many anchor rows and columns far from the ordinary vertices for the positions specified below. Precise choices are given in Section 6.

In $U\otimes V$ include the full edge rectangles
$$
                      E=\bigoplus_{ij\in\Gamma}U_i\otimes V_j .
$$
We add a direct sum $D$ of spaces supported on nonedges. Unless explicitly tied, all positions used below are distinct. All off-diagonal positions declared blank stay outside both the graph and every added support.

**Multiplication spaces.** For each bilinear map $m:A_i\otimes A_j\to A_l$ reserve two fresh left copies of $i$ and two fresh right copies of $j$. On the two corresponding diagonal rectangles insert the same variable $z\in A_i\otimes A_j$. The two cross rectangles are blank. In a fresh left copy of $l$ paired with an anchor column insert $m(z)$ using the anchor basis. These three entries together form one subspace of dimension $\dim A_i\dim A_j$. Use distinct ordinary copies for every reserved occurrence. More copies may be added.

**Identifications.** For each type choose a connected bipartite tree on its left and right copies. For each link from a left copy to a right copy take a fresh anchor column and row. Insert the same vector $v$ in the rectangles (left copy, anchor column) and (anchor row, right copy). Keep the rectangle (anchor row, anchor column) blank. The fourth rectangle, between the two ordinary copies, is always a nonedge and may be used by another space. Extra links duplicating a pair with fresh anchors are permitted. Their equality is redundant, but they change a determinant. All input, output and link cells involving one anchor are disjoint.

**Padding.** In anchor rows and columns use two disjoint equally sized square arrays of size $b$ with the two cross arrays entirely blank. Each selected position in the first array can be paired with its matching position in the second to insert one common independent scalar. This contributes any chosen dimension from zero to $b^2$.

**Synchronization.** On the anchor rows and columns take a connected spanning bipartite graph $B$ of allowed nonedges, disjoint from all earlier cells and blanks. Add the single line spanned by the matrix $z_B$ with entries one on $B$ and zero elsewhere. Require two positions of $B$ in distinct rows and columns with both cross positions blank. This one line will force all anchor scalars on a side to agree.

Write $S_T=E\oplus D$. Use the indicated ordered bases of variables in all summands. The output tensor has flattening
$$
                 L_T:k^{\dim S_T}\longrightarrow U\otimes V
$$
given by that ordered basis of $S_T$. We order its covariant modes as $U,V,(k^{\dim S_T})^*$. Its flattening is injective, even for zero multiplication data, and all vertex spaces occur along edges. Thus it is concise.

## 4. Recovering the blocks and all scheme-valued comparisons

A comparison consists of two invertible maps $P,Q$ carrying $S_T$ onto $S_{T'}$. The third map is forced as the inverse transpose of the induced map on the indicated bases of the slice spaces.

First work over a field. Every decomposable matrix in $S_T$ lies in $E$. A nonzero multiplication variable would give two equal nonzero matrices in its private diagonal rectangles with both cross rectangles zero, hence rank at least two by restriction. A nonzero synchronization scalar or a nonzero padding scalar likewise gives a nonzero two-by-two minor. Finally a nonzero identification vector gives a nonzero minor using corresponding coordinates in its two occurrences. The cross position on anchors is blank, regardless of the entry in the opposite ordinary rectangle. This proves the assertion. Since decomposables span $E$, the edge space is intrinsic.

For $0\ne u\in U$, the space of $v$ with $u\otimes v\in E$ is the sum of vertex spaces in the intersection of the neighborhoods of the nonzero blocks of $u$. The neighborhoods on a given side are incomparable by minimum degree two and the absence of four-cycles. Thus the maximal such spaces are the individual neighborhood sums. Each is attained exactly on the nonzero vectors of its corresponding block. The same argument applies on the right. Incidence of recovered blocks is detected by full inclusion of their tensor product. Rigidity of $\Gamma$ now fixes each block individually.

We check that no infinitesimal mixing was lost. For any edge $(i,j)$, projection of $D$ off row block $i$ and column block $j$ is injective, also after restriction to the nonedge positions. Indeed the two marker rectangles in every summand have different rows and columns and both cross positions are nonedges. To hit both markers with one row and one column would require an edge at one of the two cross positions. Hence at least one complete marker survives. The markers are disjoint from the other summands, including for the synchronization line.

Over any commutative $k$-algebra localize at a maximal ideal. All diagonal blocks of $P,Q$ are invertible by residue-field reduction. Let $I$ be the ideal generated by off-diagonal entries of both matrices, contained in the maximal ideal. For $u\in U_i,v\in V_j$ and an edge $(i,j)$, the product $Pu\otimes Qv$ belongs to the target slice space. Off row $i$ and column $j$ its entries belong to $I^2$. The surviving markers just described force **all** its $D$-variables into $I^2$. Thus every nonedge entry lies in $I^2$. Given any $i'\ne i$, choose $j\in N(i)\setminus N(i')$ and take $v$ with the $j$-component of $Qv$ a basis vector. Looking at $(i',j)$ proves $P_{i'i}\equiv0\bmod I^2$. Interchanging sides proves the same for $Q$. Consequently $I=I^2$ and the finitely generated ideal $I$ is zero by Nakayama's lemma. Localizing at all maximal ideals proves the assertion over the original ring.

For block-preserving maps, $E$ and the nonedge rectangles are independently preserved. The synchronization line forces all products of left and right anchor units along $B$ to agree. Connectivity gives a common left unit $\alpha$ and a common right unit $\beta$. Divide $P,Q$ respectively by these units. The link subspaces now force identical matrices $g_i$ on every copy of a type, on both sides, because the two occurrences of each vector must still agree. Each multiplication space then says precisely
$$
                g_l m(z)=m'((g_i\otimes g_j)z).
$$
Padding imposes no further condition. Conversely any such tuple with any two units preserves all the required spaces. All normalizations and the forced third map commute with composition and base change. This proves the ordinary comparison and stabilizer assertions, with the two scalars acting by $\alpha,\beta,(\alpha\beta)^{-1}$.

## 5. Determinants

Write $D_1=\dim U$, $D_2=\dim V$, $D_3=\dim S_T$. Let $d_i$ denote the determinant of the comparison on original input space $i$ for $i=1,2,3$. Denote the determinants on all table types by $\chi_i$, with opposite exponents on dual partners and $\chi_{\mathbf 1}=1$. An exponent prescribed for an original type is taken on that type even if another table type happens to have an equivalent representation.

The three determinants to set equal to one for special-linear comparison are those of $P,Q$ and of the induced map on $S_T$. Using the last map or its inverse transpose gives the same condition. For the normalized maps they have the following contributions.

* The first two are $\prod_i\chi_i^{l_i}$ and $\prod_i\chi_i^{r_i}$. Make these exactly $d_1,d_2$ by adding copies to the smaller count in each dual pair until the desired signed difference is obtained. Do this independently on the two sides after reserving all multiplication copies. Include at least one copy on each side for every type.
* Each ordinary copy contributes $\chi_i^2$ to the slice determinant, since it has degree two with line neighbors. Each identification link contributes $\chi_i$. A multiplication space with inputs $i,j$ contributes $\chi_i^{\dim A_j}\chi_j^{\dim A_i}$ by the two private occurrences of the **same** input variable. Its output is determined. The synchronization and padding variables give one after normalization.
* Therefore extra links on either member of any dual pair can adjust its net exponent on the slice determinant by any signed integer. Each extra link uses anchors, with no extra ordinary vertex. The graph contribution is unchanged since ordinary degrees stay two. Only polynomially bounded corrections will be needed. This cancels exponents formally at the level of types, without expanding the large field powers of the intermediate determinants.

Choose an integer $s=p^e$ where $e=1+\max(v_p(n_1),v_p(n_2))$. Take $t$ prime to $p$, at least $1000(1+s n_3)$ and polynomially bounded, for instance the first such integer. Use the extra links to make the normalized slice determinant
$$
                            d_1^t d_2^t d_3^{-s}.
$$
Set $a_i=v_p(n_i)$, $b_i=n_i/p^{a_i}$ and $c_i=t b_i+p^{e-a_i}n_3$ for $i=1,2$. All $b_i,c_i$ are prime to $p$. For a sufficiently large polynomially bounded $L$ prime to $p$ take
$$
             D_1=L b_1 c_2,\qquad D_2=L b_2 c_1,\qquad
             D_3=L c_1 c_2 .                                   \tag{2}
$$
Thus $D_3/D_i=t+s n_3/n_i$ for $i=1,2$. Section 6 realizes these dimensions exactly.

Including the two scalars, the conditions are now
$$
       \alpha^{D_1}d_1=1,\qquad \beta^{D_2}d_2=1,\qquad
       (\alpha\beta)^{D_3}d_1^t d_2^t d_3^{-s}=1 .             \tag{3}
$$
A special-linear input comparison gives an output one by taking $\alpha=\beta=1$. Conversely suppose (3) holds over $k$. Let $u_1,u_2\in k^\times$ be the unique solutions of
$$
        u_1^{p^{a_1}}=\alpha^{D_1/b_1},\qquad
        u_2^{p^{a_2}}=\beta^{D_2/b_2}.
$$
These are inverse field Frobenius operations. Then $u_i^{n_i}=d_i^{-1}$ for $i=1,2$. Substitution in the third condition gives
$$
       d_3^s=\alpha^{D_3-tD_1}\beta^{D_3-tD_2}
             =(u_1u_2)^{s n_3}.
$$
Since $s$ is a power of $p$, $d_3=(u_1u_2)^{n_3}$. Multiply the three input maps by $u_1,u_2,(u_1u_2)^{-1}$ respectively. This preserves the tensor comparison and sets all determinants to one. This deduction uses rational output points. A solution only over an extension need not give these scalars over $k$.

Over each geometric point of the constant input comparison scheme, the first two equations of (3) already cut out a finite étale scheme because $p\nmid D_1D_2$. The third equation picks a union of its geometric points, still finite étale. This proves the special-linear assertion including scheme smoothness.

There is even a fixed rational fiber count for the map back to input special-linear comparisons. Given an input special-linear comparison and any $\alpha,\beta\in k^\times$, compute the displayed $u_i$ and reverse the three scalar corrections before taking the ordinary lift with parameters $\alpha,\beta$. The equations then hold, and this is inverse to the correction with the two parameters retained. Thus each special-linear comparison has exactly $(q-1)^2$ rational lifts in this description, as in the ordinary case.

## 6. Realizing the graph and the exact dimensions

We provide sizes to make explicit that the scalar synchronization and determinant adjustments can coexist. Finish all allocations of ordinary vertices, multiplication spaces and links first. Let $C$ be one plus the sum of the following quantities.

* The total dimension of the ordinary vertex spaces on both sides, with repeats.
* The total dimension of the multiplication and link variables, counting each independent variable once.
* The number of anchor occurrences reserved for multiplications and links.

This integer is polynomial in the original size. The multiplicities needed for the two first determinants were determined before adding the extra links, and the required number of extra links is bounded by the sum of the absolute exponent discrepancies. The integer $s$ is at most $p\max(n_1,n_2)$.

Take $L$ in (2) to be the first integer prime to $p$ above $10^6(C+t+1)$. The required total numbers of vertices on each side are
$$
          N_i=D_i-\sum_{\text{ordinary on side }i}(\dim A-1)
                    \qquad(i=1,2).
$$
Let $N=\min(N_1,N_2)$ and $r=|N_1-N_2|$. We have $N\ge10^6(C+t+1)$ and $r<N/100$. Indeed the ratios $D_3/D_i$ are between $t$ and $1.001t$, and the subtracted quantities are at most $C$. Also $\max(D_1,D_2)\le 2N$.

Start with a cycle on $0,\ldots,2N-1$, taking even positions on the side of smaller size and on the left in case of equality, and add the chord $0$ to $5$. Add $r$ new vertices on the larger side, the $j$-th adjacent to $0$ and $12+8(j-1)$ for $1\le j\le r$. All indicated even positions lie before $N/4$. The cycle and chord have no four-cycle. A four-cycle involving a new vertex would require a second common neighbor of $0$ and its even partner, excluded by their positions and the use of distinct partners. The minimum degree is two.

If $r=0$, the two degree-three vertices are fixed by their sides, and the three paths between them have distinct lengths. For $r>0$ the vertex $0$ is the unique vertex of degree above three. Deleting it leaves a path from $1$ to $2N-1$ with one pendant leaf at each partner position. The path endpoints are distinguished from the added leaves because their distance to the nearest degree-three vertex in this remaining graph exceeds one. Hence the path is preserved. Its vertex $5$ is fixed as the unique degree-three neighbor of $0$ in the original graph. It lies off the path midpoint. There is no reversal, and all the leaves are fixed as well. This proves rigidity.

Place all ordinary left vertices in positions between $N/3$ and $N/2$ of the appropriate parity and all ordinary right vertices between $2N/3$ and $5N/6$. For the anchor rows and columns required in multiplication, identification, padding and the two special synchronization positions use separate unused positions in the intervals $[N,5N/4]$ for rows and $[3N/2,7N/4]$ for columns, of the corresponding parities. These intervals have ample capacity even with two padding row groups and two padding column groups of size $b=\lfloor N/25\rfloor$. Every designated row-column intersection among those anchor groups is a nonedge, as are the required incidences with ordinary vertices. The two special synchronization positions use fresh rows and columns, with their two cross positions reserved blank.

Define $B$ to include all anchor-anchor positions except graph edges, reserved link blanks, the entire two-by-two array of padding groups (including unused positions) and the two special synchronization blanks. It contains the two specified synchronization positions. Each anchor has more than half the opposite anchor set as neighbors in $B$. Indeed the opposite set has size at least $N-C$, while at most $r+3+2b+C+2$ positions are excluded per vertex. Any two anchor vertices on the same side have a common neighbor, so $B$ is connected.

Finally before padding, the dimension of the slice space is
$$
      2N+1+2r + 2\sum_{\rm ordinary}(\dim A-1)
        +\sum_{\rm multiplications,\ links}\dim(\text{variable})+1 .
$$
The first part counts edges, the second their excess dimensions, and the last one is the synchronization line. This dimension is less than $4N$. The desired $D_3$ is at least $tN$ and at most $2.002tN<b^2$ by the choice of $N$. Use precisely the difference in matched padding positions in a fixed order. Every choice of support, basis order and blank is independent of the entries of $T$. The construction is polynomial for each fixed $p$. This completes the proof. $\square$

## 7. Consequences for the order problem

For the ordinary outputs the rational stabilizer over the extension of degree $j$ has order
$$
                          (q^j-1)^2 |H|.
$$
The geometric dimension is always two. The entire varying part of the answer survives in the component count at every extension. For the special-linear outputs the rational base order is $(q-1)^2$ times the input special-linear order by the explicit correction and its inverse. Thus computing either base order on the indicated restricted family by a unique transcript would already supply the general order of that kind in the same characteristic.

The point of the construction is the exact location of the outstanding problem. Even restricting the ordinary connected part to its unavoidable central scalars, eliminating all nonsmoothness and making the ordinary component action of Frobenius trivial leaves unrestricted comparison. The construction uses $p$-fold tensor powers and gives no uniform polynomial bound for an unbounded prime encoded in binary.
