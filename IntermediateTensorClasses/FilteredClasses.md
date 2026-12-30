# Ordered filtrations and movable summands in determinant comparisons

Over $K=\mathbf F_3$ let $P_j$ denote ordinary three-tensor comparison with determinant one on the first $j$ modes. In each interval from $P_j$ to $P_{j+1}$, $0\le j\le2$, we study one additional sign on a collection of spaces. The collection may include arbitrarily long filtrations, unordered decompositions, unrestricted linear actions and isometries. We give an order theorem for finite mixtures of these conditions and realizations using chains of maps and nilpotent operators.

All forward reductions are deterministic polynomial-time many-one reductions. The converse uses the visible-lift model of [Removing coherent lifts from the order on oriented flags](../TensorDeterminantComparisons/ArbitraryLifts.md). It allows unrelated lifts in polynomially many branches. It does not give lower bounds for unrestricted decision reductions.

## 1. Four kinds of data

Use explicit based vector spaces with arbitrary coupled tensor data of order at most three, allowing duals. A comparison is one invertible map per named space transporting the data. The input length $N$ bounds the number and dimensions of the spaces. Allow unary padding by pinned scalar roles. Write
$$
 \ell=\lceil\log_2(N+2)\rceil,\qquad
 w_a=\ell^a\quad(a=2,3,\ldots),\qquad w_\infty=\infty,\qquad w_\pi=1
$$
with $\pi<2$. Use a finite list of colors. A color has a kind from the following table, an individual index $a$, and a total index $c\ge a$. The index $\pi$ is used only as the individual index of a movable orthogonal color.

| Kind | Blocks | Form condition |
|---|---|---|
| $L$ | Individually named | None |
| $O$ | Individually named | Nonsingular symmetric on each |
| $L_u$ | Unordered direct sum | None |
| $O_u$ | Unordered direct sum | Nonsingular symmetric, blocks mutually orthogonal |

Each block has dimension at most $w_a$, and their total dimension is at most $w_c$. Blocks have positive dimension. Every color may be empty. For the unordered kinds a comparison takes the list of blocks to the corresponding list in any order, subject to all the other data. This can be enforced by the coordinate algebra of the list acting by projections. Test the determinant of the **whole** sum in its given basis, including any block permutation. For the named kinds take the product of the block determinants. The words ordered and named will be used interchangeably.

For a list $\mathcal B$ of colors, require $j$ unrestricted designated determinants to be one, and require **one** further sign, the product for all colors, to be one. Denote the problem by $F_j(\mathcal B)$. Empty products are one. Structural conditions on dimensions, forms and decompositions are checked before comparison. Use a fixed negative pair for malformed input.

An ordered color can equivalently be specified by a flag of arbitrary length, with the bounds and form conditions on its successive quotients. Take the determinant of the filtered space. Indeed name all inclusions and quotient projections, retain any other data on the filtered space, and use bases on the quotients whose lifted concatenation has determinant one in the ambient basis. A change of sign of one available basis vector suffices. All the upper triangular shears are allowed subject to the retained data. Conversely take the direct sum with its partial-sum flag and retain the inclusions of the summands.

The empty list gives $P_j$. A single $L(\infty,\infty)$ gives $P_{j+1}$. Here and below the equivalence with the ordinary three-tensor presentation uses [One three-tensor carrying three arbitrary determinant characters](../DeterminantCharacterReductions/ThreeCharacters.md). The empty colors and the single extra determinant product give the bounds
$$
             P_j\ \le\ F_j(\mathcal B)\ \le\ P_{j+1}.
$$
In statements about visible actions use the named-system versions of the endpoints.

## 2. The order

Say a target color of indices $(A,C)$ accepts a source color of indices $(a,c)$ when the following rules all hold.

1. A linear source requires a linear target. An orthogonal source permits either form condition.
2. $a\le A$ and $c\le C$.
3. If the source is unordered and the target ordered, require also $c\le A$.

**Order theorem.** If every source color is accepted by some target color, the source problem reduces to the target problem. The same condition is necessary for a polynomial-size visible lift, even in a polynomial union of branches depending on both inputs. This holds for each fixed $j$.

**Forward proof.** Keep the old tensors and marks. A target without a form restriction may still carry the original form. A named collection can be given an unordered sum by prescribing the inclusions and keeping all names. A movable collection of total index at most $A$ fits as a single ordered block, retaining the decomposition as ordinary data. In the orthogonal case use its orthogonal sum form. In each operation use the concatenated or original frames so that the determinant agrees. Several colors assigned to one target color can be joined with the old grouping retained. Padding the input to a fixed polynomial length absorbs any fixed multiplicative increase in the finite total bounds. These constructions preserve the original actions. $\square$

For example in every gap we have
$$
 L(2,4)\ \le\ L_u(2,4)\ \le\ L(4,4)
$$
with $F_j$ understood. Neither reverse arrow exists in the visible model. Also $L(2,4)$ and $O_u(2,4)$ are incomparable there, and both reduce to $L_u(2,4)$. Allowing arbitrarily many named layers of width $\ell^2$ does not suffice in that model for even one unordered color $L_u(2,3)$. Section 4 treats the borderline example where the number of full-size blocks is only of order $\ell$.

The order extends [Two independent widths for oriented flags over the ternary field, §7](../TensorDeterminantComparisons/FlagWidths.md) on the indicated integer scales. Its unrestricted radical of bounded total dimension is one $L(a,a)$, and its nonsingular colors have kind $O_u$. The new distinction between named and permutable collections also applies when all forms are omitted.

## 3. Ingredients for the converse

In the visible model, each accepted comparison in a branch acts on specified invariant subquotients as a permitted source comparison. Every permitted comparison occurs in at least one branch. There are polynomially many branches of polynomial total size and bounded tensor order. No homomorphic choice of lifts is required. In a self-pair, taking ratios in a nonempty branch gives the corresponding target automorphism group. Its image on the original roles lies in the allowed source group, and the original image of that branch was a coset. We can name all the visible subquotients and target color spaces and, for ordered filtrations, their layers. These marks retain all accepted automorphisms. This allows us to forget the determinant tests temporarily while keeping these names.

We recall the lifting results we need from [Removing coherent lifts, §§1–4](../TensorDeterminantComparisons/ArbitraryLifts.md). All dimensions below are polynomial in $N$, and $m/\log(N+2)\to\infty$.

* A subgroup of polynomial index in $\operatorname{SL}_m(3)$ is the full group. For a group of lifts minimal for surjecting onto any given finite group the kernel is nilpotent. If the quotient is perfect so is the minimal lift group.
* For a lifted $\operatorname{SL}_m(3)$ on an original space, take a minimal group of lifts. Its even diagonal signs extend to individual coordinate negations preserving all the ordinary marks. They act as the indicated negations on a visible natural module and trivially on visible trivial modules. They have determinant one on every self-dual target module, with no dimension cap beyond polynomial size. They act trivially on spaces on which the minimal group acted trivially. These statements use the odd-kernel and self-duality arguments in Sections 1–2 of that reference.
* On a split orthogonal space of dimension $2m$ take hyperbolic pairs $p_i,q_i$ and put $u_i=p_i+q_i$, $v_i=p_i-q_i$. Use the group $G_m$ generated by the copy of $\operatorname{SL}_m(3)$ acting by $g,g^{-\mathsf T}$ on the two halves and its conjugates by even permutations of the $u_i$ alone. It contains the alternating group on the $u_i$ fixing the $v_i$, by the commutator argument in Section 3 of that reference.
* A minimal group lifting $\operatorname{SL}_m(3)$ acts trivially on any permuted direct sum of polynomially many blocks of individual dimension $o(m)$. Indeed its nilpotent kernel is transitive on each orbit of the blocks, since the permutation on kernel orbits factors through the special linear group. A transitive nilpotent normal subgroup precludes an alternating section $A_m$ in that polynomial degree, by [Permutation parity needs exponentially large fixed tensor markers, Lemma 2, permutation estimate](../DeterminantTransportAndParity/PermutationParity.md). A nontrivial perfect image would have a nontrivial quotient modulo the image of the nilpotent kernel and thus such an alternating section, from the permutation matrices in the special linear group. Each block is therefore stable. A nontrivial image on one block would have order at least $3^{m^2-O(1)}$ by simplicity modulo the center, impossible in dimension $o(m)$. This proof needs no forms on the target blocks.

In particular one can lift the whole of $G_m$ fixing such small blocks pointwise by taking minimal groups for each generating special linear subgroup and multiplying lifts. If every even permutation on the $u_i$ lifts with any desired extra ordinary pins, the [permutation parity theorem](../DeterminantTransportAndParity/PermutationParity.md) then gives a transposition there with those pins, on dropping the determinant tests. Its size condition holds since $m/\log(N+2)\to\infty$. We use the same theorem for a set of orthogonal lines.

## 4. One orbit controls all ordered layers

Let $G$ be either $\operatorname{SL}_m(3)$ or $G_m$. Both are perfect and contain a copy $D$ of $A_m$ whose normal closure is all of $G$. For $G_m$ use the simultaneous permutation of hyperbolic pairs. Its normal closure contains the hyperbolic special linear group by simplicity modulo the center, then all the generating conjugates since the even permutations of the $u_i$ lie in $G_m$.

Consider a minimal group of lifts $H$ with projection
$$
              \rho:H\twoheadrightarrow G^s\rtimes K_0
$$
where $K_0\le A_s$ acts by permuting the factors, possibly trivially. For each $i$ let $H_i$ be the stable derived subgroup of $\rho^{-1}(G_i)$ for the single factor $G_i$. It is perfect and still maps onto $G_i$.

**Lemma.** For a representation of $H$ of dimension $d$ over $\mathbf F_3$, the set of factors $i$ for which $H_i$ acts nontrivially is $K_0$-invariant and has size at most
$$
                  3d/(\lfloor m/2\rfloor-1).
$$

**Proof.** Write $B$ for the kernel of the representation. If $\rho(B)$ contains $D_i$, it contains $G_i$ by normality. Then $\rho^{-1}(G_i)$ acts through the image of $\ker\rho$, a nilpotent group, so $H_i$ acts trivially. For the remaining $t$ indices with $D_i$ not contained in $\rho(B)$, their product meets $\rho(B)$ trivially. Indeed any nontrivial component of an element in the intersection gives by commutation a nontrivial intersection with that simple factor, and then the whole factor. Thus $A_m^t$ is a section of $\operatorname{GL}_d(3)$ via the image of $H$. Its order has two-valuation at least $t(\lfloor m/2\rfloor-1)$ by even combinations of disjoint flips. The two-valuation of $|\operatorname{GL}_d(3)|$ is at most $3d$ by summing $v_2(3^i-1)$ for $1\le i\le d$. This proves the bound, and conjugation in $H$ gives the invariance. $\square$

For an unordered source with $s=\Omega(\log(N+2))$, suppose $K_0$ has polynomial index in $A_s$. Some orbit has size at least $\epsilon s$ for a constant $\epsilon>0$. Indeed if the largest orbit has size $b$, then
$$
          (s/\mathrm e)^s\le s!\le 2[A_s:K_0] b^s,
$$
using the product of the orbit factorials. Consequently on that entire orbit every $H_i$ acts trivially on **every** individually preserved layer of dimension $o(sm)$, provided the little-oh estimate is uniform. Apply the lemma to each layer separately. There is no factor for the number of layers. This works even for $s$ of order $\log N$, where the index can exceed the degree of the permutation action.

## 5. Necessity in the order theorem

Suppose no target color accepts a particular source color $(a,c)$. In particular no target linear color has infinite individual index. Call a target color relevant if its form condition permits this source under rule 1. Thus for a linear source only linear targets are relevant. For an orthogonal source all are relevant.

### A common branch

Use self-pairs with only the missing color nonempty, and $j$ further independent spaces of dimension comparable to $2^{n/20}$ for the unrestricted signs. Use only the structural marks. Pad to length $N$ comparable to $2^n$ as $n\to\infty$. The sizes below fit this convention even for dense tables.

For $a\ne\pi$ use $s$ identical blocks of dimension $m$ for a linear source and $2m$ for a split orthogonal source. Take $m$ comparable to $n^a$ for finite $a$ and to $2^{n/20}$ otherwise. For $c=a$ take $s=1$. For finite $c>a$ take $s$ comparable to $n^{c-a}$, and for infinite $c>a$ take $s$ comparable to $2^{n/20}$. Choose small constant factors so the bounds hold. The integer scales ensure $s=\Omega(\log N)$ whenever $c>a$.

On the blocks use the product $G^s$ from Section 4. For an unordered color include also $A_s$ permuting the blocks. On the $j$ large roles use their independent special linear groups. All these actions are permitted. By the coset observation in Section 3, one branch's visible automorphism image contains a subgroup of polynomial index in this full product with block permutations. Indeed one intersecting coset covers at least an inverse polynomial fraction, and taking ratios gives the subgroup. Its intersection with every generating special linear group still has polynomial index, hence contains that group. Thus all $j$ special linear groups and $G^s$ are in the image. For unordered blocks so is a subgroup $K_0$ of polynomial index in $A_s$ acting by the block permutations alone. For ordered blocks use trivial $K_0$. The branch is fixed from now on.

### Losing one sign

Take $H$ as in Section 4 inside this branch, acting trivially on the $j$ other visible roles. For an unordered source with $s>1$, every relevant ordered target color has $A<c$ by rule 3 and $C\ge A$. Each of its layers has dimension $o(sm)$ uniformly under polynomial output growth. Use the large orbit from Section 4. For an ordered source or $s=1$ start with all $s$ indices instead.

For each remaining relevant target color, either $C<c$ or $A<a$ by the failure of acceptance. The direct sum over colors with $C<c$ has dimension $o(sm)$ since the palette is fixed. The lemma excludes only $o(s)$ indices from acting trivially there. Hence we may choose one $i$ for which $H_i$ acts trivially there and also on the previously treated ordered layers. For $s=1$ the number excluded is eventually zero. In the remaining relevant colors all individual blocks are of size $o(m)$.

If the source is linear, take a minimal lift group for $G_i$ inside $H_i$. It acts trivially on all those small blocks by Section 3. The extended individual coordinate negation therefore acts trivially on every linear target piece. On every orthogonal target color the module is self-dual, giving determinant one by Section 3. We have an ordinary target automorphism passing the extra target sign and reversing the source color sign, with all other source determinants unchanged.

If the source is orthogonal, use minimal lift groups inside $H_i$ for the generating special linear subgroups of $G_i$. Together these give lifts of all even permutations on the $u$ coordinates of this block acting trivially on all target color modules. Pin bases of those modules, pin the other visible vector coordinates, and name the span of the $u$ coordinates by inclusion. The permutation parity theorem after forgetting sign tests supplies a transposition on those coordinates. It again reverses the source sign and passes the extra target sign.

### Movable lines

For $a=\pi$ use $s$ identical orthogonal lines, with $s$ comparable to $n^c$ or $2^{n/20}$ according as $c$ is finite or infinite. Here $s/\log N\to\infty$. Use the same branch argument with $A_s$ in place of the block subgroup. By [the small-index lemma](../DeterminantTransportAndParity/PermutationParity.md), Lemma 1, this branch contains lifts of $A_{s'}$ on $s'=s-O(\log N)$ lines. Every ordered target layer has dimension $o(s)$ and every unordered target color has total dimension $o(s)$. A minimal group lifting $A_{s'}$ acts trivially on each such space. Otherwise its image modulo the nilpotent kernel image would contain $A_{s'}$, impossible by the two-valuation estimate, or the image would be perfect and solvable. Pin these target spaces and use permutation parity on the $s'$ lines, pinning the remaining visible vector coordinates. An auxiliary space recording the moving line labels should be left free to follow their permutations.

### The other signs

For each of the $j$ large independent source roles take a minimal lift of its special linear group in this same branch. Every target linear block has polylogarithmic dimension, so Section 3 applies regardless of how many there are. Every orthogonal color is self-dual. Hence we obtain an ordinary target automorphism negating that one visible determinant and leaving the other visible determinants unchanged, while passing the extra target sign.

Discard the temporary pins. We have $j+1$ automorphisms of one ordinary target object, all preserving the common visible subquotient marks. Their $j$ remaining target signs give $j+1$ vectors in $\mathbf F_2^j$. Some nonempty subset sums to zero. The corresponding product in any order passes all tests but negates at least one required source determinant. This contradicts soundness in the branch and proves necessity. $\square$

## 6. Chains of maps with arbitrary orientations

Here is an intrinsic realization of $L(a,c)$. Use a diagram $V$ on a path of any length, with one linear map in either direction on each edge. Choose any subset $S$ of vertices as part of the common format. The contribution to the palette sign is the product of the determinants at these vertices. Additional tensors on all spaces are allowed.

For a nonempty interval $I$ let $E_I$ be one-dimensional at its vertices with identity arrows inside it, zero elsewhere. Write $m_I$ for the number of copies of $E_I$ in the interval decomposition of the diagram alone. Impose
$$
            m_I\le w_a\quad (|S\cap I|\text{ odd}),\qquad
            \sum_{|S\cap I|\text{ odd}} m_I\le w_c .
$$
No restriction is imposed on the other intervals.

**Proposition.** This problem is equivalent to using the ordered linear color $L(a,c)$, preserving the indicated product on the actual comparisons up to a known basis factor. The entire determinant profile at the vertices can also be expressed on the same intrinsic multiplicity spaces.

**Proof.** We include the requisite interval facts. For existence proceed by adding vertices from left to right. At the old last vertex $t$ the intervals reaching it are $[i,t]$. For two distinct starts $i<j$, a nonzero homomorphism on their common tail is possible in exactly one direction, dictated by the edge between $j-1$ and $j$. If that edge points to $j$ the map goes from the shorter to the longer interval, and otherwise it goes the other way. Thus there is a total order, inserting each new start at one end, so that all allowed maps are upper triangular in blocks. All such triangular automorphisms on the last space extend to the diagram, by these homomorphisms and the full groups on the repeated copies. In particular we can choose a basis adapted to this block flag and a given subspace simultaneously, by extending intersection bases one step at a time. For an outgoing new arrow take its kernel as the subspace, and for an incoming arrow take its image. After a basis choice at the new vertex the arrow now extends selected interval copies by one step, with any leftover new dimensions forming singleton intervals. This proves existence.

The multiplicity space is intrinsic. Use the pairing by composition
$$
  \operatorname{Hom}(E_I,V)\times\operatorname{Hom}(V,E_I)
       \longrightarrow\operatorname{End}(E_I)=K
$$
and take $M_I$ to be the first space modulo its left kernel. A composite through $E_J$ with $J\ne I$ is zero. Otherwise $E_I$ would split off $E_J$, which is indecomposable since its endomorphism ring is $K$. Thus in interval coordinates $M_I$ is precisely the multiplicity space of dimension $m_I$. The construction uses linear equations. It also finds interval coordinates if needed. Whenever the pairing has positive rank choose two maps with composite one and split off the interval using the kernel of the retraction. Repeat on the smaller diagram. Existence above guarantees termination in polynomially many linear solves.

At a vertex $v$ there are blocks for intervals containing it. On the distinct such intervals draw an arrow for every homomorphism nonzero at $v$. There is no directed cycle on distinct types, since the composite around it is a nonzero scalar and the first interval would split off the next. Thus every comparison in interval coordinates is block triangular at $v$ in a common order, with diagonal maps the induced $g_I$ on $M_I$. Consequently in these bases
$$
              \det g_v=\prod_{I\ni v}\det g_I,\qquad
              \prod_{v\in S}\det g_v=
                     \prod_{|I\cap S|\text{ odd}}\det g_I .
$$
The second equality uses $K^\times$ of order two. For each vertex multiply by the determinant of the target interval frame divided by that of the source frame to recover the original coordinates. This is the same multiplicity cancellation principle used for algebra actions in [Joint determinant tests for transported matrix algebras](../FieldModuleSelection/MatrixFactors.md), here with a variable number of vertices and no need for a preselected decomposition.

Retain the original diagram and tensors. The maps on $\operatorname{Hom}(E_I,V)$ are forced by the evaluations at the vertices, since the domain diagram is fixed pointwise. Quotient maps force the actions on $M_I$. Use the selected nonzero $M_I$ as the named blocks. A known negative basis factor can be incorporated by negating a basis vector on one side of one such block. If all are zero, add a pinned line with the desired scalar comparison, within the bounds. Mismatched interval multiplicities give a negative pair.

Conversely use a path of prefix sums of the named blocks, with inclusions pointing right. Mark the individual inclusions as ordinary data to retain the exact block comparisons. Take $S$ to consist of the last vertex. Each successive named block gives a different interval reaching that vertex, with its own dimension as multiplicity. The empty collection can use a zero terminal space. This proves the proposition. $\square$

## 7. One nilpotent operator and the orthogonal case

An ordered linear color can equally use a single based space $V$ with a nilpotent operator $N_0$ of unrestricted index. An ordered orthogonal color can use such an operator skew-adjoint for a named nonsingular symmetric form $B$. Take the sign on all of $V$. In either variant use the spaces
$$
    M_t=\frac{\ker N_0^t}
      {\ker N_0^{t-1}+N_0\ker N_0^{t+1}}\qquad (t\ge1).
$$
Impose the individual and total dimension bounds on the **odd** $t$ spaces only. Each variant allows arbitrary further coupled tensor data.

**Proposition.** These variants give exactly $L(a,c)$ and $O(a,c)$ respectively as comparison problems under polynomial reductions. In the second variant one may replace the operator by an arbitrary unipotent isometry.

**Proof.** In a Jordan basis $M_t$ records one generator per chain of length exactly $t$. The determinant of a comparison commuting with the operators in corresponding Jordan coordinates is
$$
        \prod_{t\ge1}(\det g_{M_t})^t
                      =\prod_{t\ {\rm odd}}\det g_{M_t}.
$$
Indeed filter by the kernels of successive powers. On $\ker N_0^i/\ker N_0^{i-1}$ take the decreasing flag given by the images there of $N_0^{t-i}\ker N_0^t$ for $t\ge i$. Its successive pieces are copies of $M_t$ via $N_0^{t-i}$, as seen on a chain. Thus $M_t$ occurs exactly $t$ times. Lifting bases through these flags gives the known endpoint determinant ratios as in Section 6. All kernel, image and quotient maps are ordinary linear marks.

In the skew-adjoint case the formula
$$
                  (x,y)\ \longmapsto\ B(x,N_0^{t-1}y)
                       \qquad(x,y\in\ker N_0^t)
$$
induces a perfect form on $M_t$, symmetric for odd $t$ and alternating for even $t$. Interchanging the arguments gives the sign $(-1)^{t-1}$. A left radical vector has $N_0^{t-1}x$ in $(\ker N_0^t)^\perp=\operatorname{im}N_0^t$. Write $N_0^{t-1}x=N_0^t z$. Then $N_0^{t+1}z=0$ and $x-N_0 z\in\ker N_0^{t-1}$. Conversely these two denominator summands lie in the radical by the same criterion. Thus in the orthogonal variant the nonvanishing sign contributions are carried by named nonsingular symmetric spaces. As in Section 6 absorb any known frame sign, using a pinned nonsingular line if necessary.

In the reverse direction assign distinct odd lengths $t=1,3,5,\ldots$ to the named blocks. Replace a block $X$ by $t$ copies of $X$, indexed from $0$ to $t-1$, with $N_0$ shifting forward and killing the last copy. In the orthogonal case pair copy $i$ with copy $t-1-i$ by $(-1)^i$ times the given form of $X$, and set the remaining pairings to zero. This is symmetric, perfect and makes the shift skew-adjoint. Take the direct sum and mark all copy inclusions from the original blocks as auxiliary data. Every block comparison lifts by repetition, and the determinant is the product requested because the lengths are odd. The growth is polynomial even for arbitrarily many named blocks.

Finally the formulas $U=(1+N_0)(1-N_0)^{-1}$ and $N_0=(U-1)(U+1)^{-1}$ are inverse over $K$ because two is invertible. Taking adjoints shows that they exchange skew-adjoint nilpotents and unipotent isometries. They preserve comparisons and Jordan lengths since $U-1$ is $N_0$ times an invertible commuting operator. This proves the last assertion. $\square$

In particular, a single unipotent isometry with unrestricted Jordan lengths and odd-length multiplicities at most $\ell^2$ realizes $O(2,\infty)$. Replacing all the odd-length bounds by $O(\log N)$ removes the extra sign entirely. Use the top exterior line of each named multiplicity space and combine those lines by binary products, as for [short radicals](../TensorDeterminantComparisons/FlagWidths.md). The same endpoint reduction applies to the odd-occurrence interval spaces of Section 6. The total size of all these exterior algebras is polynomial even when the number of factors is unbounded.

## 8. Arbitrary commuting isometries

Use a nonempty named list of commuting isometries $T_1,\ldots,T_k$ on a nonsingular symmetric space $(V,B)$, with no bound on $k$. Test the determinant on $V$ and retain arbitrary further coupled data. The following rule includes a single arbitrary isometry.

Process the isometries in order. On each surviving part of dimension $n$ with current restriction $T$, split off the generalized $+1$ and $-1$ spaces $\ker(T-1)^n,\ker(T+1)^n$. Continue on each of these and set aside the third part $\operatorname{im}(T^2-1)^n$. At the end each surviving part $Y$ has a sign $\epsilon_i$ per isometry with $U_i=\epsilon_i T_i|_Y$ unipotent. Form
$$
        N_i=(U_i-1)(U_i+1)^{-1},\qquad
        N=\sum_{i=1}^k a_i N_i
$$
with coefficients prescribed identically at both endpoints. One may use $N=N_1$ or supply a polynomial list of choices, taking on each part the first minimizing the maximum odd multiplicity, with empty maximum zero. The choice is transported since the list is fixed and the scores intrinsic. Bound the odd multiplicities of $N$ individually by $w_a$ and their total across all surviving parts by $w_c$. There is no size condition on the discarded parts.

**Proposition.** This comparison gives $O(a,c)$. The extra sign is removable when every such odd multiplicity is logarithmic. If no sign string survives, the determinant has a single known value on all comparisons whenever the comparison set is nonempty.

**Proof.** At each split the spaces are complementary by kernel-image splitting and coprimality. They are pairwise orthogonal since the adjoint of $T$ is $T^{-1}$. For example the adjoint of $(T-1)^n$ is invertible on the other two parts, so those parts are perpendicular to the kernel of $(T-1)^n$. All restrictions of $B$ are nonsingular. Commutation preserves the parts. At most $\dim V$ nonzero parts occur at a time.

On the third part the transported alternating form $B((T-T^{-1})x,y)$ is nonsingular since $T-T^{-1}=T^{-1}(T^2-1)$ is invertible there. In symplectic bases the comparison has determinant one by the Pfaffian change-of-basis identity. Such bases are found by repeatedly splitting off paired vectors. Thus the endpoint bases determine this contribution entirely.

The $N_i$ are commuting nilpotent skew-adjoint operators. Their combination is still skew-adjoint and nilpotent, the latter by expanding a power greater than the sum of their nilpotency indices. Apply Section 7 on the surviving parts, retaining all the original data. Conversely use the single unipotent isometry of Section 7 and the coefficient one. $\square$
