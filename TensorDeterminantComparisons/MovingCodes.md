# Signed code equivalence from high-rank movable slices

Fix an odd finite field $F$. A marked comparison asks for one isomorphism preserving all colors and satisfying equations over $\mathbf F_2$ in the permutation signs on specified ordered unions of colors. A sign bit is zero for an even permutation in the displayed orders. Marks may overlap. A list of equations may have any polynomial length. The reductions here preserve the **whole set** of attainable bit vectors. They therefore apply also to one mark, or any fixed number of tests.

Write $C$ for marked permutation equivalence of linear codes over $F$, with the coordinate permutation restricted by colors. The slice problem takes a colored list of maps $A_i:X\to Y$, rectangular and possibly singular. It asks for a permutation $\pi$ of the indices and invertible maps $P:X\to X'$, $Q:Y\to Y'$ with
$$
 Q A_i P^{-1}=c_i A'_{\pi i},\qquad c_i\in F^\times .
 \tag{1}
$$
Test the signs of $\pi$ on the marks. We treat both independently variable $c_i$ and the variant with $c_i=1$.

The unrestricted slice problem is equivalent to comparison of colored indexed subspace arrangements with sign tests on the same labels. For the forward direction use the graphs of all scalar multiples of each map tagged by its label line. For the reverse direction take the direct sum of the displayed subspaces as source, with one projection followed by inclusion per subspace. See the arrangement and slice comparison in *Reverse reductions for two marked-permutation comparisons*. Our aim is to reach the smaller code problem for high-rank inputs, avoiding enumeration of the points of a large graph subspace.

## 1. Synchronizing many lists

We record a convention for combining several permutation problems. Suppose a set of indices, possibly of several sorts, has an explicit polynomial-size graph of constraints given by colored relations of bounded arity. Some lists of classes of indices also support linear codes, required to be preserved by the same permutation. For clarity, the coordinates of any such code are distinct indexed objects in the structure. New objects with prescribed projections to old ones may always be added, for example a tuple object with its individual position relations. Then the entire comparison reduces to $C$ with marks on the original indices.

First encode the finite structure as a simple colored graph using record vertices with separately colored position vertices joining them to their entries. Every admissible permutation extends, and every graph isomorphism restricts correctly. Include one independent basis vector $t_j$ for each graph vertex in a tag space. Take these as columns with the indicated colors and also include the columns $t_i+t_j$ for the graph edges in a separate palette. For each code choose any full-row-rank generator matrix with columns $f_j$ and take a fresh summand for its column space. Include the columns
$$
 f_j,\qquad t_j+f_j
$$
in two further separate colors for this code.

Use the row space of the resulting matrix as the output code. Its columns span the entire ambient space. Thus a code comparison is exactly an invertible linear map on column vectors respecting the indexed column lists up to the permitted permutations, by change of row basis. The tag and each new summand are preserved by their spanning columns. The edge columns force graph comparison. The tag component of $t_j+f_j$ forces the correct motion of $j$, so the other component forces the code action on the very same index. Repetitions among the $f_j$ cause no loss. Conversely the specified graph and code actions give a block diagonal comparison. Marks are transported on the $t_j$ columns, in their original order.

Consequently we may use spaces that are subquotients of coordinate permutation spaces. Record the intermediate subspaces as codes. An additional subspace in a quotient is encoded by its full preimage in the numerator. A dual quotient of $F^I$ is represented by an annihilator in the same coordinate space, since permutation matrices preserve the standard pairing. Direct sums use tagged coordinate copies. A moving indexed family of subspaces is represented by their direct sum on the product of the moving index set with the corresponding coordinate lists, including the projections to the factors in the finite structure. This also records graphs of linear maps. All these operations use linear algebra and polynomial size whenever the displayed coordinate lists have polynomial size. They impose no choice of a basis on a hidden moving subspace.

## 2. Short combinations and the main theorem

First replace each movable scalar in (1) by extra labels. Use $J=I\times F^\times$ and the new list $B_{i,t}=t A_i$. Record the projections to $I$ and the named permutations $(i,t)\mapsto(i,ut)$ for each $u\in F^\times$. Then the permitted permutations of $J$ are precisely $(i,t)\mapsto(\pi i,c_i t)$. The required identities on $J$ are ordinary equalities of maps after transport. With no scalar freedom simply put $J=I$ and $B_i=A_i$.

Fix a positive integer $b$ and a constant $c>0$. With $L$ the combined explicit input size let
$$
 r=\max(2,\lfloor c\log_{|F|}(L+2)\rfloor).
$$
Take **all** linear combinations $B_\alpha=\sum_j\alpha_j B_j$ of rank at most $r$ with at most $b$ nonzero coefficients. Denote their index set by $S$. Put
$$
 D=\sum_{\alpha\in S}\operatorname{im} B_\alpha\subseteq Y,
 \quad K=\bigcap_{\alpha\in S}\ker B_\alpha\subseteq X,
 \quad V=X/K.
$$
These spaces are computable and transported by every comparison. They may have arbitrarily large dimensions and codimensions.

**Theorem 1.** The signed slice problem reduces to $C$ on the union of the following three domains.

1. Every $B_j$ has image in $D$.
2. Every $B_j$ kills $K$.
3. The span of all $B_j$ has dimension at most one more than the span of the short low-rank combinations $B_\alpha$.

All three domains are individually $C$-hard, as is their intersection. Both versions of the scalar convention are allowed.

The reductions are deterministic and polynomial in $L$ at fixed $b,c,F$. In particular large ranks and even an uncontrolled common high-rank term are permitted. The test on the third domain concerns a span of matrices, not the dimensions of their individual source and target spaces.

### The spaces controlled by small data

Record the indices $S$ by positions in $J$ and coefficients. For example a binary relation for each nonzero value specifies which entries have that value, and the omitted entries are zero. This forces the correct action on all short combinations. For each such combination list **every** vector in its image and in its row space $\operatorname{im}B_\alpha^*\subseteq X^*$, with a tag recording $\alpha$ and its side. Each list has at most $|F|^r$ entries. Denote the combined image and row lists by $I_D,I_W$. Use the two relation codes, meaning the kernels of the surjections
$$
 F^{I_D}\longrightarrow D,\qquad
 F^{I_W}\longrightarrow W=K^\perp\subseteq X^*
$$
sending basis vectors to the listed vectors. Thus every code comparison induces maps $Q_0:D\to D'$ and $H:W\to W'$, hence $P_0=H^{-t}:V\to V'$ using $V=W^*$. Conversely true comparisons permute the lists and induce these maps by restriction and passage to the quotient.

For each $\alpha$ record as a scalar-colored table on its two lists the pairing
$$
 (w,B_\alpha x)\longmapsto w(x).
$$
This is well-defined since $w$ is in the row space. The table forces
$$
 Q_0\bar B_\alpha=\bar B'_{\pi\alpha} P_0,
 \tag{2}
$$
where bars indicate the maps $V\to D$, and $\pi$ now denotes the full motion of labels including induced indices. Indeed the target row space separates the quotient by $\ker B'_{\pi\alpha}$. The table says precisely that for $Q_0 B_\alpha x=B'_{\pi\alpha}x'$ all row evaluations of $x'$ agree with those of any lift of $P_0(x+K)$. This proves (2), including the zero map.

The spaces $D$ and $V$ are now respectively a quotient and a subspace of coordinate spaces, via the relation codes and duality. Thus all linear data on them below can be recorded by Section 1. Check ordinary dimensions and all chosen domain tests at both endpoints. A mismatch precludes comparison.

### The first two domains

On the first domain record the image of the single map
$$
 X\longrightarrow V\oplus D^J,\qquad
 x\longmapsto(x+K,(B_j x)_{j\in J}).
$$
The coordinate copies of $D$ move by the label permutation. Matching this image implies that the two maps agree after one invertible change of $X$, since surjections from equally dimensional spaces onto the same image are equivalent by choosing bases of their kernels and lifting a common basis of the image. This change induces $P_0$ by the first component. Extend $Q_0$ arbitrarily to the whole target space. This gives all the required identities with one choice of maps. Necessity is immediate.

On the second domain apply the first argument to the dual maps. Their small image span is $K^\perp$ and every dual map has image there. Passing to inverse transposes gives the desired comparisons. If independent scalars were present they have already been incorporated into the label action.

### The third domain

Also record the relation code $\{a\in F^J\mid \sum_j a_j B_j=0\}$. This forces all linear identities among the displayed maps to hold with the transported coefficients. For every $j$ record $\dim B_j K$ as an index color and the linear relation
$$
 R_j=\{(x+K,B_jx):x\in X,\ B_j x\in D\}\ \subseteq V\oplus D .
 \tag{3}
$$
Use the moving direct sum convention of Section 1. No choice of a preferred index is made by the construction.

Here is the lifting argument for one map $A=B_j$, writing $A'=B'_{\pi j}$. Suppose $P_0,Q_0$ carry (3) to the corresponding primed relation and $\dim AK=\dim A'K'$. Put $U=AK$ and let $V_0$ be the first projection of (3). Intersecting (3) with $0\oplus D$ shows that $Q_0$ matches $U\cap D$ with $U'\cap D'$. Thus extend $Q_0$ to an isomorphism $D+U\to D'+U'$ carrying $U$ onto $U'$. There is an isomorphism $K\to K'$ intertwining $A|_K,A'|_{K'}$ for that extension, by equality of kernel dimensions and surjectivity onto $U,U'$.

Lift a basis of $V_0$ to vectors $x$ whose images $Ax$ lie in $D$. On the other side use (3) to choose corresponding lifts $x'$ with $A'x'=Q_0Ax$ and with quotient classes prescribed by $P_0$. For the rest of a basis of $V$ choose any lifts $x_i$ and corresponding lifts $x'_i$ of their $P_0$ images. The vectors $Ax_i$ are independent modulo $D+U$. Indeed any linear combination mapping into $D+U$ can be adjusted by an element of $K$ to map into $D$, so its class belongs to $V_0$. The same holds on the other side. Consequently we can extend the target map by $Ax_i\mapsto A'x'_i$ and then to an isomorphism $Q:Y\to Y'$. The chosen source lifts together with the map on $K$ define $P:X\to X'$. These maps induce $P_0,Q_0$ and satisfy $QA=A'P$.

If the short combinations span everything, arbitrary lifts of $P_0,Q_0$ work by (2) and the relation code. Otherwise choose **in the proof** one $B_j$ outside their span. Lift using (3) for that index. All short combinations still match by (2), since the lifts have the required subquotient actions. The chosen map and those combinations span the list, with coefficients respected by the relation code. Hence every map matches simultaneously. This proves sufficiency. All added conditions were necessary, proving the forward reduction.

For hardness take a full-row-rank generator matrix of a code and regard each column as a map from a line into the row-index space. With no scalar freedom the common change on the line can be absorbed into the common target map. With independent scalar freedom add a direction $e$ and an extra independent space with basis $t_i$ indexed by the columns. Use three families of lines
$$
 \langle t_i\rangle,\qquad
 \langle e+t_i\rangle,\qquad
 \langle e+t_i+v_i\rangle
$$
and the singleton $\langle e\rangle$, in four different palettes with inherited colors and marks on the first family. To guarantee exact matching even for zero columns, include the lines of **all nonzero** $v_i$ in another palette, with multiplicities. These span the old target summand. The first family and $e$ line force a monomial map and an independent scalar there. The second family equates all these scalars. The third family therefore forces transport of the $v_i$ with the very same permutation and a single common scalar. Conversely a code equivalence gives such a comparison. Each line is specified by one map from a common line. All maps are short combinations themselves, so all three conditions hold. This proves Theorem 1.

## 3. Consequences and examples

Take $b\ge2$. Suppose the graph on original labels joining $i,j$ when
$$
 \operatorname{rank}(A_i-t A_j)\le r
$$
for some $t\ne0$ is connected. For the unscaled version use only $t=1$. Then modulo the span of the short combinations the matrices lie on one common line, by following paths. Thus the third domain includes **connected chains of low-rank changes**, even for rectangular pencils with large individual ranks, long paths, and no distinguished endpoint. Any scalar ambiguity in the edge tests is harmless. It is not necessary to extract consistent ratios on a spanning tree.

Even restricting to invertible square lists of commuting unipotent matrices, with a distinguished identity slice and all pair differences of rank at most one, gives $C$-hardness. Given generator columns $v_i$ spanning $U$, use on $U\oplus F e$ the matrices
$$
 I,\qquad I+v_i e^* ,
$$
where $e^*$ is one on $e$ and zero on $U$. All products of two perturbations vanish. The distinguished identity forces $Q$ to be a scalar multiple of $P$. Every other comparison must then be exact conjugation, since the only eigenvalue of each matrix is one. If the column space is nonzero, the span of the images of the perturbations is $U$ and must be preserved. The induced map on the quotient line has some scalar $a$, so $P v_i=a v'_{\pi i}$. This gives a code comparison on dividing the restriction by $a$. Conversely a code comparison extends by the identity on the extra line. In dimension zero all columns vanish and the same conclusion holds. This also proves hardness for the connected-chain domain and for arbitrary pairwise projective diameter at most $r$.

One can allow many independent exceptions to the rank condition on the first domain. For example, if any color class of small-rank slices has images spanning $Y$, every other slice may be arbitrary. It is enough even to have that span generated by the low-rank short combinations. The dual assertion uses trivial intersection of the kernels.

## 4. Arrangements and flags with mixed dimensions

**Theorem 2.** Comparison of colored subspace lists in one space $E$, with permutation marks, reduces to $C$ if every listed subspace has dimension at most $r$ **or** codimension at most $r$, individually. The same holds with flags of arbitrary lengths whose members obey these bounds, or with additional explicit bounded-arity incidence relations on the indices. The class with just lists is $C$-hard.

Indeed choose the small-dimension option whenever possible. Enumerate the points, including zero, of each small subspace and of the annihilator of each remaining subspace. As in Section 2 encode their tags, both linear-relation codes and the scalar table of **all cross evaluations**. In the flag version include each entry as a separate subspace object tied to its flag and position. These comparisons produce isomorphisms
$$
 f:U\to U',\quad h:W\to W',\qquad (hw)(fu)=w(u)
$$
where $U\subseteq E$ and $W\subseteq E^*$ are the spans of the two enumerated lists. Conversely an arrangement comparison induces all the indicated motions.

To extend the two maps simultaneously, write $p:E\to W^*$ for evaluation. It is onto, and $p'f=h^{-t}p$ on $U$. Thus $f$ matches $U\cap\ker p$ and $U'\cap\ker p'$. Extend that restriction to an isomorphism of the full kernels using equality of dimensions. This defines a common map on $U+\ker p$. Extend to $E$ by lifting a basis complementary to $pU$ in $W^*$ and its transported basis under $h^{-t}$. The result induces $h$ on the covectors by inverse transpose, so it matches all the subspaces. Hardness already follows from the line construction in Section 2.

## 5. Interval interpretation

Fix $0\le j<3$ and let $P_j$ be ordinary three-tensor isomorphism with determinant one required on the first $j$ modes. In particular $P_0$ denotes ordinary tensor isomorphism. For **one** marked parity equation, adjoining an independent $P_j$ comparison to any of the $C$-equivalent problems above gives a candidate in
$$
 P_j\ \le_{\rm m}\ P_j\wedge C\ \le_{\rm m}\ P_{j+1}.
$$
The lower arrow uses a trivial positive code input. For the upper arrow, encode coordinate permutations by the multiplication on the split coordinate algebra, marking each color indicator, and include the code as a named subspace by an inclusion. The determinant on a coordinate summand for a marked union is the desired sign, using the supplied orders as its bases. Products of such determinants give sums of bits. An offset can be imposed by a known diagonal change of one target mode. Use the three-character compiler from *One three-tensor carrying three arbitrary determinant characters* on this system and the independent tensor. With $k$ equations the same argument works up to $j+k\le3$. The code and slice equivalences themselves have no bound on the number of equations. They also hold in characteristic two as permutation statements, where permutation determinants no longer encode parity.

These are degree comparisons, with no assertion of strict separation. They strengthen the low-rank slice route by controlling high-rank families through the subquotients of short combinations. They do not handle arbitrary unconstrained slice lists.
