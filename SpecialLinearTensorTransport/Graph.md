# Joint descent for several two-dimensional factors in tensor isomorphism

Over a fixed finite field, projective relations **between different factors** give a deterministic polynomial-time reduction to ordinary tensor isomorphism (TI) in the cases below. The factors can have different extension degrees, and their common splitting field can have superpolynomial degree. There is also a further test when the remaining projective action is over a large field. It uses simultaneous rank drops that can be invisible on every pair.

This is an informal sufficient result for [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/pdf/2306.03135). The unrestricted problem remains open.

## 1. Comparisons and the graph

Use the setting and algorithms of [Projective correspondences, Sections 1, 2 and 4](Geometry.md). In particular, let $k=\mathbb F_q$, $q=p^e$, and consider

$$
hA(z)=B(fz)g,\qquad f\in f_0\Lambda^\times
$$

for tensors $A,B:V\to\operatorname{Hom}_k(X,Y)$ in chosen bases. Absorb the given isomorphism $f_0$ into $B$ and restore its determinant at the end. The supplied unital algebra $\Lambda\subseteq\operatorname{End}_k(V)$ has semisimple quotient with arbitrary field factors, matrix factors of bounded dimension over $k$, and additional factors

$$
\operatorname{Mat}_2(E_v), \qquad E_v=\mathbb F_{p^{m_v}},\qquad m_v=e d_v.
$$

For each additional factor we use a copy of the natural module in the label space killed by the radical, with other factors acting by zero. Such copies are part of the hypothesis. They can be found where present by matrix units. Write $F_v$ for the matrix of the $v$-th factor of $f$ and $\sigma$ for $p$-power Frobenius. A vertex is an additional factor. Each embedding component $i$ of its natural module gives a two-variable pencil $A_{v,i}(x)$ on which the matrix is $\sigma^{ei}(F_v)$, in the successive Frobenius bases of [Geometry](Geometry.md).

On each pair of components, possibly at different vertices, form the vertical or horizontal stack of their pencils in independent projective directions $x,y$. For different fields use a common field $L$ of degree $\operatorname{lcm}(m_v,m_w)$ over $\mathbb F_p$, with fixed $k$-embeddings on the two sides of that edge. If the same field is used twice at a vertex use the same embedding. The correspondence is the reduced rank-drop locus in $\mathbb P^1\times\mathbb P^1$. Under every comparison, directions transform by the indicated component matrices. All stacks, or any prescribed polynomial list, can be used.

An individual rank drop, or a nonempty correspondence other than the graphs below, gives a nonempty finite set of marks on at least one incident vertex by [Geometry, Section 2](Geometry.md). A mark means a geometric projective line. Convert back from component $i$ by inverse $q^i$-Frobenius. A nonempty correspondence consisting of the single graph

$$
\sigma^b(y)=C\sigma^a(x),\quad C\in\mathrm{PGL}_2(L),\quad \min(a,b)=0
$$

for $x$ at $(v,i)$ and $y$ at $(w,j)$ gives an edge from $w$ to $v$ with semilinear map

$$
S=\sigma^{-(ei+a)}(C^{-1})\sigma^{s},\qquad s=ej+b-ei-a .
$$

Use its inverse on the reverse edge. Self edges and parallel edges are allowed. Write $S_A,S_B$ for the two versions. Comparing graph equations gives, projectively,

$$
S_B F_w=F_v S_A. \tag{1}
$$

Indeed $\sigma^{ej+b}(F_w) C_A=C_B\sigma^{ei+a}(F_v)$. This argument is valid over an algebraic closure. Frobenius exponents on lines there need not be reduced modulo the coefficient field degree.

**Theorem.** The following tests suffice if each connected component meets at least one of them. Here $N$ denotes input length and $c$ is a fixed constant.

1. A vertex has finite marks as above, or a discrepancy occurs in the loop computation of Section 3.
2. The component has period $r$ from Section 3 with $p^r\le (N+2)^c$. In particular it suffices that $p^{\gcd_v m_v}\le (N+2)^c$ on that component.
3. The simultaneous stack test in Section 4 gives a rank drop.

There is a deterministic polynomial-time Turing reduction computing all joint triples $(\det_k f,\det_k g,\det_k h)$ using ordinary TI over $k$. If the number of connected components is bounded, no TI oracle is required. Tests use the source data only. Incompatible target data rule out comparison whenever the relevant source construction is applied. The reduction uses the earlier [mixed algebra theorem](../TensorDeterminantsBeyondTriangularLabels/Mixed.md) for the final label algebras. When the label restriction covers every genuine comparison of the raw tensor pair, the output is the full determinant set of the pair.

## 2. Local fields suffice for passing marks

Equation (1) transports a mark at $w$ to one at $v$ by applying $S_A$ on the source and $S_B$ on the target. This would be expensive along long paths if the residue degrees kept multiplying.

**Compression lemma.** Given one line $\alpha$ of degree $t\ge3$ over $E$ in a specified residue field $K$, one can compute a rational line $l(\alpha)$ such that

$$
l(F\alpha)=F l(\alpha) \qquad(F\in\mathrm{PGL}_2(E)).
$$

To prove this take $C$ sending $(\infty,0,1)$ to $\alpha$ and its next two $E$-Frobenius conjugates, in order. They are distinct. For $F\alpha$ the matrix is $FC$ projectively. Consequently

$$
D=C^{-1}\operatorname{Mat}_2(E)C\subseteq\operatorname{Mat}_2(K)
$$

is exactly the same subalgebra for both inputs. In fixed coordinates take its reduced row echelon basis over $\mathbb F_p$, then deterministically choose a primitive idempotent by the matrix algebra decomposition of [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18). This algorithm applies to the underlying prime-field matrices in fixed characteristic. The algebra is already a simple matrix algebra, so the inverse image of a diagonal matrix unit is a primitive idempotent. Conjugate back by $C$ and take its image in $E^2$. The resulting rational line has the required equivariance. The algorithm need not make the same choice in different residue-field presentations. Use a single presentation for each matched pair.

Thus we may retain a mark of degree one or two unchanged and compress every other mark. For an edge traversal embed the degree-at-most-two residue field at the tail and the two endpoint fields into a common extension respecting the edge embeddings. A degree at most twice that of $L$ suffices. At the head compress if necessary, then use a fixed model over its field for degrees one and two. Fix all embeddings equally for source and target. Such maps are computable by finite-field factorization in fixed characteristic, by adjoining the roots of defining polynomials over the prescribed base. These choices are valid even if different edges use different composita. Each step is equivariant for the actual matrices by (1). In particular a single chosen mark and its image at a root determine one matched pair at every vertex by a spanning tree. The calculation never needs a compositum over the whole graph.

## 3. Computing the period and detecting discrepancies

Use this procedure on a connected component without initial marks. A loop at $v$ has the form $C\sigma^t$ acting on the projective line, with $C$ defined projectively over $E_v$. Source and target loops satisfy $T_B F_v=F_v T_A$ projectively. Always include $\sigma^{m_v}$, which commutes with $F_v$. Keep a table at $v$ indexed by residues modulo $m_v$, initially only the identity at zero.

Close the tables under products, inverses and the following edge operation. Send a loop $T$ at $w$ along an edge to $S T S^{-1}$ at $v$, using the appropriate tensor on each side. The new coefficient matrix is computed over $L$. The exponent is unchanged. Equation (1) proves the loop condition at the head. The following rules avoid storing coefficients over larger fields.

* For a proposed loop $D\sigma^t$ at $v$, first compare $D$ and $\sigma^{m_v}(D)$ projectively. If they differ, the linear map $\sigma^{m_v}(D)D^{-1}$ is nonidentity projectively. Indeed the Frobenius conjugate loop also satisfies the loop condition. Taking their quotient gives a matrix whose source and target versions are conjugate by $F_v$. Its one or two geometric eigenlines give marks. Otherwise normalize one nonzero entry to one and read the coefficients over $E_v$.
* Reduce $t$ modulo $m_v$. This just composes with powers of the loop $\sigma^{m_v}$. If the table already contains a different matrix at that exponent, the quotient of the two loops again supplies a nonidentity linear map and eigenline marks. Otherwise retain the entry.

Use the same operations in the same order on the two sides. Test equalities projectively. They agree under any genuine comparison because $F_v$ is defined over $E_v$. Order the operations independently of the coefficient values, stopping at the first discrepancy. Eigenlines in the two cases have degree at most two over the edge or vertex field. Use Section 2 afterwards. The number of table insertions is at most $\sum_v m_v$. Repeating a full sweep after each insertion is polynomial. This uses only field operations on locally bounded degrees.

If no discrepancy arises, all integer exponents whose residue occurs at a vertex form an additive subgroup $r_v\mathbb Z$ containing $m_v\mathbb Z$. Transport in both directions shows these groups coincide on the component. Write $r$ for their common positive generator. In particular $r\mid\gcd_v m_v$. For each vertex let $T_v$ denote the entry at $r$ with exponent written as $r$, using $\sigma^{m_v}$ if $r=m_v$. It has the properties

$$
T_v^{m_v/r}=\sigma^{m_v},\qquad S T_w S^{-1}=T_v
$$

as projective semilinear maps on an algebraic closure, by equality of coefficients at the same exponent. For the second identity the comparison is made in the field for that edge.

The invariant projective $E_v$-lines of $T_v$ form a copy of $\mathbb P^1(\mathbb F_{p^r})$. They give polynomially many marks under test 2. We detail an efficient computation of coordinates even if $p^r$ is very large, to use in test 3.

## 4. A test using simultaneous stacks

Put $E_0=\mathbb F_{p^r}$. At a vertex write $T_v=C\sigma^r$ and $l=m_v/r$. In suitable coordinates $T_v$ is projectively $\sigma^r$. For existence, take a semilinear lift on $E_v^2$. Its $l$-th power is scalar, and this scalar lies in $E_0$ by commutation with the lift. Multiply the lift by an element of inverse norm to make its $l$-th power one. Such an element exists by cyclicity. The fixed-vector spanning argument of [Geometry, Section 3](Geometry.md) gives an invariant basis. Only existence of the norm preimage is used here.

To compute coordinates without finding a norm preimage, solve the $\mathbb F_p$-linear system

$$
C\sigma^r(M)C^{-1}=M,\qquad M\in\operatorname{Mat}_2(E_v).
$$

By existence of a fixed basis its solution algebra is conjugate to $\operatorname{Mat}_2(E_0)$. Compute matrix units $u_{ij}$ as in Section 2. For a nonzero vector $b$ in the image of $u_{11}$ use the columns $b,u_{21}b$ as a matrix $D_v$. These give a basis by the matrix-unit identities. In this basis $T_v$ commutes with the standard matrix units, so its coefficient matrix is scalar. Thus $T_v=D_v\sigma^r D_v^{-1}$ projectively. This is a deterministic polynomial computation in the input size without any bound on $p^r$.

Compute $D_{A,v}$ and $D_{B,v}$ separately. In these coordinates every comparison has projective matrix

$$
U_v=D_{B,v}^{-1}F_v D_{A,v}\in\mathrm{PGL}_2(E_0).
$$

Indeed it commutes with $\sigma^r$. Similarly every normalized edge $D_v^{-1} S D_w$ is $C_e\sigma^{s_e}$ with $C_e\in\mathrm{PGL}_2(E_0)$, since it intertwines the two loops. These statements mean that dividing through by a nonzero entry gives coefficients in the fixed field. Identify the copies of $E_0$ along a chosen spanning tree via the edge fields, starting at a root $o$. There is no requirement that these identifications agree along nontree edges.

Multiplying normalized edge expressions along tree paths gives computable matrices $P_{A,v},P_{B,v}\in\mathrm{PGL}_2(E_0)$ and an integer $a_v$ such that

$$
U_v=P_{B,v}\,\sigma^{a_v}(U_o)\,P_{A,v}^{-1}.
$$

Start with identity matrices and exponent zero at the root. Along an edge to a child replace each $P$ by $C_e\sigma^{s_e}(P)$ with the corresponding side's $C_e$, and add $s_e$ to the exponent, by (1). This computation uses only the small descriptions of the fields.

For each vertex choose $0\le i_v<d_v$ so that

$$
a_v+e i_v\equiv b_v\pmod r,\qquad 0\le b_v<e .
$$

Such an index exists because $r\mid e d_v$ and the achievable residues form the class of $a_v$ modulo $\gcd(e,r)$. In particular the least nonnegative residue in that class is smaller than $e$. Use in component $i_v$ the direction

$$
x_{A,v}(x)=\sigma^{e i_v}(D_{A,v}P_{A,v})\,\sigma^{b_v}(x),\qquad x\in\mathbb P^1,
$$

and similarly on the target. The component matrix carries this direction projectively to $x_{B,v}(U_o x)$ for every geometric $x$. The exponent reduction was applied only to $U_o$, whose coefficients are defined over $E_0$. **No exponent of the geometric variable is reduced by a finite-field identity.**

For a specified list of vertices take the vertical or horizontal stack of these evaluated pencils. Require the compositum of the fields of vertices in this stack to have polynomial degree. All lists of any fixed bounded length qualify. Polynomially many stacks can be tested. Take embeddings into that compositum compatible with the tree identifications of $E_0$ and with $k$. Indeed all identifications of $E_0$ used on the tree agree on its intersection with $k$, so they extend to embeddings of the fields generated with $k$ and then to each $E_v$. Equivalently fix the common copy of $E_0$ with the prescribed embedding on the intersection, then use finite-field factorization over the generated subfield. Vertices on the connecting paths need not be included in the stack.

The rank function of the stack transforms by the same $U_o$. The common $g,h$ act on the two data legs, and each pencil can acquire its own nonzero scalar by changing the representatives of its projective coordinates. These scalars preserve rank because the stacked side has separate slots. The entries have degrees at most $p^{e-1}$ in $x$. A nonzero generic maximal minor has polynomial degree and is homogeneous since each row of a vertical stack, or column of a horizontal stack, has fixed degree. Factor it and test the ranks at all projective roots. A nonempty drop set gives finite marks for $U_o$, carried to marks for $F_o$ by the two $D_o$ matrices. This proves test 3.

## 5. Recovering the determinants

For each component choose one of the finite source sets and its counterpart. All constructions are equivariant, so a genuine comparison induces a bijection between them. Use common representations for paired residue fields and list all relevant points separately. With a selected image of one mark per component, Section 2 gives one matched line on every factor. By [Geometry, Section 4](Geometry.md) imposing these matches on the labels gives a translate of the units of an algebra of the type in the mixed theorem, or the empty set. Compute the simultaneous triples there. Extra matches imposed by tree propagation hold for every genuine comparison with the selected root images. Every triple obtained is from a true comparison. This proves the bounded-component assertion by enumeration.

For unboundedly many components use TI on the root mark sets, with the label-algebra membership and individual point constraints of [Geometry, Section 4](Geometry.md). Complete a base permutation and a generating list of realized source permutations by the point stabilizer chain, also including the identity. For each of these tasks retain the full permutation constraints and add the propagated line matches just described. Each factor now has at least one prescribed match, so the mixed theorem applies. The sets above the source permutations generate the full source determinant image because any other source automorphism differs from a product of lifts by an element above the identity. Translation by any base triple gives the answer. No enumeration of tuples of independent component choices occurs.

## 6. Two examples

**Different extension degrees.** Take $a\ge2$, $E=\mathbb F_{q^a}$, $E'=\mathbb F_{q^{a+1}}$, $L=\mathbb F_{q^{a(a+1)}}$. Use labels $E^2\oplus (E')^2$, permitted group $\mathrm{GL}_2(E)\times\mathrm{GL}_2(E')$, and the $k$-bilinear map

$$
((x,y),w)\longmapsto (x^{\mathsf T}w,y^{\mathsf T}w),\qquad w\in L^2,
$$

with output in $L\oplus L$. Over $L$ the input blocks are indexed by pairs of embeddings of the two fields, once each by coprimality. At a component of one vertex its slice has one independent row per incident block on that side. Distinct embedding components of the same vertex have disjoint supports on both legs. Every within-vertex stack of distinct components has constant rank. For a cross pair there is exactly one shared input block. The vertical rank drops precisely when the two directions are equal. The graph connects the two vertices and the period divides $\gcd(ea,e(a+1))=e$, giving at most $q+1$ marks.

This can be realized with no supplied label restriction. Let $V_0=E^2\oplus(E')^2$, duplicate it to $V=V_0\oplus V_0$, and let the data depend on the first copy. Mark the two coordinate spaces, the identity graph and the graph of $\xi=(\xi_1,\xi_2)$, where each $\xi_i$ generates its field over $k$. Their distinct minimal polynomial degrees give $k[\xi]=E\times E'$. For these four subspaces $W_i$ add $i(2a(a+1)+1)$ elementary pencil summands $k\to V/W_i$ acting by $z\mapsto z(v\bmod W_i)$ at label $v$. Each type is recognized by its kernel, and the original input dimension bounds its extra multiplicity by $2a(a+1)$. The ordered-pencil decomposition and the graph argument of [Geometry, Section 5](Geometry.md) recover precisely the label restriction on both copies. The elementary summands have constant individual and stacked contributions on the first copy since the restrictions of the quotient maps there are either zero or injective, with disjoint images of different components in the injective case. Thus the same cross-edge test works for the whole tensor.

**A simultaneous drop missed on pairs.** Use three copies of $E^2$ as labels, with $E=\mathbb F_{q^d}$ and separate $\mathrm{GL}_2(E)$ factors. Write their directions $x_1,x_2,x_3$. For each of the pairs $(1,2),(2,3)$ give a separate input $w_{ij}\in E^2$ and two separate outputs $x_i^{\mathsf T}w_{ij},x_j^{\mathsf T}w_{ij}$. Give an additional input $(u,v)\in E^2\oplus E^2$ and three separate outputs

$$
x_1^{\mathsf T}u,\qquad x_2^{\mathsf T}v,\qquad
(Dx_3)^{\mathsf T}(u+v)
$$

with $D\in\mathrm{GL}_2(k)$ nonscalar. Restrict scalars to $k$. On this additional input any two of the three rows are independent at arbitrary nonzero directions. Different embeddings have disjoint supports throughout. The only pairwise drop graphs on the whole tensor are the two diagonal links at equal embeddings, with reverse links. Their semilinear labels are identities. The period is $ed$ and the fixed field can be superpolynomial in size.

Take the identity coordinates for the trivial loops and use component zero at all three vertices in test 3. On the diagonal $x_1=x_2=x_3=x$ the pair blocks have constant rank. The three additional rows in the vertical stack lose rank precisely when $Dx$ is proportional to $x$. This gives one or two geometric eigenlines and certifies the criterion. Any other common root coordinates just reparametrize the diagonal projectively. This example explains why a large residual field is not itself a reason to discard a component.

The method still requires some finite marks, a small period field or a successful simultaneous rank test. In particular it does not bound the residual projective action for arbitrary pairs with none of these properties.
