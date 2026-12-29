# Two independent widths for oriented flags over the ternary field

Let $K=\mathbf F_3$. Write $P_j$ for comparison of two explicit three-tensors requiring determinant one in the first $j$ modes, so $P_0$ is ordinary TI. We exhibit a product order of candidate problems in **each** interval $P_j\le P_{j+1}$ for $0\le j\le2$. The order is exact under a specified requirement on how automorphisms lift. All the positive comparisons are unconditional deterministic polynomial-time many-one reductions. The negative results do not separate unrestricted decision degrees.

The two parameters measure different pieces of a single possibly degenerate symmetric form. One controls its radical. The other controls individually movable nonsingular summands of its quotient, with no bound on the total size of that quotient. The construction extends the ideas of *Determinant width between the sign tiers of tensor isomorphism* and *Coordinate-permutation and quadratic-form comparisons between ordinary and one-sign tensor isomorphism*.

## 1. Problems

Use explicit systems of linear and bilinear maps, vectors and tensors of order at most three on named based spaces, allowing duals. A comparison is one invertible map per name carrying all data to the target. Up to three specified products of determinants can be retained simultaneously in a single tensor using the construction in *One three-tensor carrying three arbitrary determinant characters*. In particular requiring $j$ specified determinants to equal one in these systems gives degree $P_j$, since three-tensors themselves are among the systems.

Let $N$ denote total input length and $l=\lceil\log_2(N+2)\rceil$. Allow harmless unary padding, equivalently a list of pinned scalar roles. Use widths
$$
 w_c(N)=\lfloor l^c\rfloor\quad (c>1\text{ rational}),\qquad
 w_0=0,\qquad w_\infty=\infty .
$$
We use an additional index $\pi$ strictly between $0$ and all the positive exponents, with $w_\pi=1$.

For an index $a$ other than $\pi$ and any index $b$, define $F_j(a,b)$ as follows.

* Require $j$ designated role determinants to equal one.
* Include a designated symmetric form on a further role $X$ with radical $W$. Supply an unordered orthogonal decomposition of $O=X/W$ into nonzero nonsingular summands. A comparison must preserve the form and carry summands to summands. Require **one further determinant**, on all of $X$, to equal one.
* Impose $\dim W\le w_a(N)$ and the dimension of **each** summand of $O$ at most $w_b(N)$. Allow arbitrary further data on the same roles and on other spaces. A zero space has determinant one and a zero quotient has the empty decomposition.

All bases for determinants are part of the data. A pair outside the structural conditions is rejected. The structural tests use linear algebra. The summand condition can be encoded by the coordinate algebra of the list acting by projections, since an isomorphism permutes its primitive idempotents. The radical, inclusion and quotient can be named by linear maps. In doing so, choose the bases of $W,O$ so their combined frame, lifting a quotient basis after a radical basis, has determinant one in $X$. This is achieved by rescaling one available vector when $X\ne0$. Thus the last determinant is
$$
 \det W\cdot\det O ,
 \tag{1}
$$
where the notation means determinants of the induced comparisons in these frames. In particular the system can equivalently use two independent roles $W,O$, with the extra product condition (1), still permitting arbitrary joint tensor data. In the reverse construction take $X=W\oplus O$, given the zero form on $W$ and the indicated form on $O$, and mark both inclusions.

**Comparison theorem.** There are reductions
$$
 P_j\ \le\ F_j(a,b)\ \le\ F_j(a',b')\ \le\ P_{j+1}
 \qquad(a\le a',\ b\le b').
 \tag{2}
$$
The corner $(0,0)$ gives $P_j$, and any $(\infty,b)$ gives $P_{j+1}$. For finite $a$, including $a=0$, the two indices are independent in the coherent comparison model of Section 3. In that model the arrows between these problems hold exactly for the coordinatewise order, after identifying the top row. In particular $F_j(a,0)$ and $F_j(0,b)$ are incomparable in this model for $1<a<\infty$ and $b\ne0$.

The positive reductions follow by inclusion with padding and by retaining the prescribed characters. To realize the endpoints use $X=0$ or give the further unrestricted determinant role the zero form. Thus the grid also includes the ordinary unrestricted sign tiers. Taking $a=0,b=\infty$ gives the unrestricted nonsingular-form comparison with the preceding $j$ signs, since the whole nonsingular space is allowed as one summand.

## 2. Transfers and the low end of each scale

**Coisotropic flags.** The same degree results if $X$ is a marked coisotropic subspace of a nonsingular symmetric space $Y$, with the determinant taken on $X$, radical $X^\perp$ and decomposition on $X/X^\perp$. Here one may include arbitrary tensors using $Y$ as well. One direction simply restricts the given form to $X$ and retains all data. Conversely start with $X=W\oplus O$ as a vector space, choosing a complement even if it is not required to be preserved. Use
$$
 Y=W\oplus O\oplus W^*,\qquad
 \langle (x,u,f),(y,v,g)\rangle=f(y)+g(x)+u^t Bv ,
$$
with $B$ the nonsingular quotient form. Any comparison of $X$ has matrix $\left(\begin{smallmatrix}A&S\\0&C\end{smallmatrix}\right)$ with $C^t B'C=B$. It extends to the block upper triangular isometry with that leading block and last column
$$
 \begin{pmatrix}
 -\tfrac12 S B^{-1} S^t A^{-t}\\
 -C B^{-1} S^t A^{-t}\\
 A^{-t}
 \end{pmatrix}.
$$
Pairing the columns verifies the formula, including for arbitrary shears. The flag construction adds no further condition on the originally marked data. Only existence of this lift is claimed here.

**Local algebras.** Another realization uses a commutative unital algebra
$$
 R=K1\oplus X\oplus Kz,\qquad
 uv=\langle u,v\rangle z\quad(u,v\in X),\qquad z(X+Kz)=0
$$
with $z$ marked. The extra determinant is on the full algebra in the indicated frame. Allow arbitrary marked tensors on the quotient $\operatorname{rad}(R)/Kz$ and other roles, with the same two bounds and decomposition there. The radical is $X+Kz$, every algebra comparison induces an isometry on the quotient, and each quotient isometry extends by the identity on $1,z$. The two other one-dimensional factors have determinant one. Thus this version is equivalent, including when the algebra has square-zero radical. It uses the marked quotient and does not assert an equivalence after forgetting its tensor data.

**Logarithmic widths.** Replacing a zero radical bound by $C\log(N+2)$ for fixed $C$ adds no degree. Force all exterior powers of $W$ by the successive wedge maps starting at degree one. The maps are spanning and the total dimension is $2^{\dim W}$. The top line now carries the missing factor in (1). To remove this factor when another sign is present, add a nonsingular one-dimensional summand carrying the top line with its standard form, marking it separately. This works because every nonzero scalar of $K$ squares to one. With no other summands simply pin a nonzero vector on that line. These operations retain any other data on $W$.

Replacing $w_\pi$ by $C\log(N+2)$, allowing at least one, likewise adds no degree. Take as a permutation set the disjoint union of the vector sets of the summands, including a separate zero in each, together with one extra point per even-dimensional summand. The action on all vectors of a fixed block has sign equal to the determinant of its linear map in chosen ordered bases. Indeed transvections have odd order and a coordinate negation swaps $3^{h-1}$ pairs in dimension $h$. These matrices generate the linear group. A transposition of blocks of size $h$ contributes sign $(-1)^{3^h+{\bf1}_{2\mid h}}=(-1)^h$, exactly its determinant contribution. Use contiguous ordered blocks of the same dimension and order the vectors in their own bases identically. Choose the combined frame to agree in determinant with the given quotient frame by changing one basis vector if necessary.

This permutation action is forced by coordinate algebras on the point set and block set, the map recording the containing block, separate colors for extra points and the linear map sending each vector indicator to that actual vector in $O$. The point set has polynomial size. Retain the original form and spaces as ordinary data. For the new designated quotient take the coordinate space on the points with its dot product and its individual axes as summands. Thus it has width one and its determinant equals the old factor. The reverse inclusion follows from the bounds. In particular $\pi$ can be interpreted as the sign of a genuine permutation on a named set, with arbitrary coupled tensor data.

## 3. The comparison model

For the negative direction use the following explicit requirement. On each source object a construction gives a polynomial-size target system of bounded tensor order. Each original role is visible, in its own coordinates, as an invariant subquotient of a target role under the accepted target automorphisms. The induced actions of the accepted automorphisms must be permitted source automorphisms. Conversely the group of permitted source automorphisms must lift by a group homomorphism to accepted target automorphisms with precisely the original actions. We call this the coherent comparison model. The proof also works with invariant subquotients of sums of bounded-length tensor words by adjoining these as roles with the product and evaluation maps.

Use the named-system versions of the endpoints in this model. All subspace, quotient, form and block marks are expressed as ordinary tensor data, including the coordinate-algebra description of a block list. Acceptance after the ordinary data imposes just the designated signs. The inclusions (2) in these presentations preserve actions coherently. In the top-row identification one can always name the original $X$ and retain all its marks with its single determinant condition. No coherence of a choice of witnesses is required for the unrestricted decision reductions in Sections 1 and 2.

The remainder of the proof treats automorphisms of single inputs. Thus it also excludes models imposing the same conditions on every comparison between distinct inputs as well as on automorphisms.

## 4. Extending a group of even coordinate negations

Let $n/\log(N+2)\to\infty$. Consider
$$
 D^+=\{(\epsilon_1,\ldots,\epsilon_n)\in\{\pm1\}^n:
                       \prod_i\epsilon_i=1\}.
$$
Suppose it acts through coherent lifts preserving all target tensors, and its coordinate permutations by $A_n$ are realized by conjugation. On each target space it acts diagonally in a suitable basis, since the commuting involutions split over $K$. Its characters are subsets of $[n]$ modulo complementation. Use the smaller representative.

**Extension lemma.** Every occurring character on every role has a unique representative of size $o(n)$, uniformly in the roles. Acting by these same subset characters extends the actions to all coordinate negations, preserving the ordinary tensor data.

Indeed the orbit of a smallest support of size $k$ has at least $\tfrac12\binom nk$ members by transitivity on subsets. All must occur in that same role. For $k\le n/2$ this number is at least $2^{k-1}$, hence $k=O(\log(N+2))$. In every tensor of bounded order, a nonzero character component invariant under $D^+$ must have symmetric difference empty or all of $[n]$, counting duals the same way. The second possibility is excluded by the support bound. Thus the full diagonal actions preserve the tensors.

Every subspace invariant under $D^+$ is invariant under the extension, since it splits into intersections with the original character spaces. On any subquotient carrying the natural action of the diagonal signs, the extension gives exactly the individual coordinate negations, since singleton supports are the unique small representatives. On trivial subquotients it remains trivial. Extensions for commuting groups $D^+$ obtained from different factors commute, since the simultaneous eigenspace decompositions refine each other.

We need one stronger conclusion when the even signs come from $\operatorname{SL}_n(3)$.

**Self-duality lemma.** Suppose the action on a polynomial-size target role comes from a representation of $\operatorname{SL}_n(3)$ over $K$ and the role is isomorphic to its dual as a module. The extended individual negations of the lemma have determinant one on this role.

All coordinate permutations required for the extension lemma occur by conjugation in $\operatorname{SL}_n(3)$, adjusting the determinant of a permutation matrix by a diagonal sign. Pass to an algebraically closed coefficient field of characteristic three. Restriction to $D^+$ and taking each of its character spaces are exact. We can therefore compute the extended determinant on the simple composition factors, even if the original module does not split.

By [Steinberg, Representations of algebraic groups, Theorem 7.4](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/02AE5498AF62BCAB6B313C75016E6015/S0027763000011016a.pdf/representations_of_algebraic_groups.pdf), each simple finite-group module comes from a unique simple rational module for algebraic $\operatorname{SL}_n$ of restricted highest weight. Its dual corresponds to the algebraic dual, since negating and reversing the highest-weight coordinates preserves the restricted condition. We can work over a universal algebraically closed field throughout.

Such a rational module extends to algebraic $\operatorname{GL}_n$ by choosing an integral highest weight lifting its $\operatorname{SL}_n$ weight. To recall why, the type A fundamental weights are represented by the exterior powers of the natural module. The tensor product of those powers with multiplicities the fundamental coefficients has the desired highest weight as its top weight. A simple highest-weight factor for $\operatorname{SL}_n$ inherits the $\operatorname{GL}_n$ action since the scalars already act by scalars and together with $\operatorname{SL}_n$ generate $\operatorname{GL}_n$ over this field. Different lifts are obtained by determinant twists. In particular the weight vectors of integers representing the same special-linear weight differ by a constant tuple.

We claim that after a determinant twist every algebraic torus weight on this module has all but $o(n)$ coordinates **zero**. First every weight has a value repeated $n-o(n)$ times. Its entire permutation orbit occurs, since permutation matrices normalize the torus. If no value occurs more than $n/2$ times, combine classes of equal entries until their size first reaches $n/4$. The union has size at most $3n/4$, so the orbit is exponentially large by considering the possible positions of these classes. If a value occurs more than $n/2$ times, the same binomial bound as before on the exceptional set gives the claim about multiplicity.

The majority value is constant over all weights of the module. An elementary root subgroup maps a weight space into the sum of weight spaces differing only at its two coordinate positions, by conjugation by diagonal matrices. Therefore the sum of all spaces with one specified majority value is invariant under all such subgroups and the torus. Simplicity proves constancy. Subtract this value from all coordinates by a determinant twist.

With this normalization the restriction of each algebraic weight to the full group of diagonal signs has small support. Hence on this factor the extended action from $D^+$ is precisely restriction of the normalized general-linear action. Normalized extensions of dual factors are dual to each other, by uniqueness of the restricted highest weight and the majority normalization. The multiset of composition factors is dual-invariant by hypothesis. On their normalized sum the determinant character of algebraic $\operatorname{GL}_n$ is therefore its own inverse, hence trivial. Indeed the algebraic group is connected and the square roots of one are discrete. Restricting back to the diagonal signs proves the self-duality lemma.

In particular on a designated nonsingular quotient the lemma applies for any invariant nondegenerate bilinear pairing. No bound on the number or dimensions of its summands is needed here.

## 5. A wide orthogonal block and many narrow ones

Use a split nonsingular space of dimension $2m$, with hyperbolic pairs $p_i,q_i$ for $1\le i\le m$, and let $u_i=p_i+q_i$, $v_i=p_i-q_i$. We use even negations of the $m$ vectors $u_i$ alone. They lie in $\operatorname{SO}_{2m}(3)$ and are permuted by even permutations of the $u_i$. Suppose $m/\log(N+2)\to\infty$.

**Block lemma.** If a target role with a nonsingular form is a sum of permutable blocks of dimensions $o(m)$ and the original special orthogonal group acts on that role preserving this structure, all these even negations act trivially there.

First the hyperbolic copy of $\operatorname{SL}_m(3)$ acting by $g$ on the $p_i$ and $g^{-t}$ on the $q_i$ acts trivially on the polynomial-size list of blocks. Here are details for the permutation bound. Use the elementary abelian subgroup of matrices with ones on the diagonal and arbitrary entries in the rest of the first row. On the complex permutation module its nontrivial characters form a single orbit of size $3^{m-1}-1$ under the lower $\operatorname{SL}_{m-1}(3)$. If any occurred they would all occur, which is impossible. Thus the subgroup acts trivially, and so does all of $\operatorname{SL}_m(3)$ because conjugating the elementary transvections gives generators.

On each individual block the same copy acts trivially as well. Any nontrivial homomorphism would have kernel contained in the center by simplicity of $\operatorname{PSL}_m(3)$ and perfectness of $\operatorname{SL}_m(3)$ for $m\ge3$. Its image would have size $3^{m^2-O(1)}$ by counting ordered bases, whereas a space of dimension $o(m)$ admits at most $3^{o(m^2)}$ invertible matrices.

The kernel contains every conjugate by the special orthogonal group. Negating two $p$ coordinates in the hyperbolic copy negates the two corresponding $u$ coordinates and the two corresponding $v$ coordinates. Conjugate by an even permutation of the $u$ coordinates fixing the $v$ coordinates, keeping one of the two $u$ positions and changing the other. Multiplying the two transformations gives a negation of just two $u$ positions. All pairs are obtained when $m$ is large. This proves the lemma.

One more observation handles a short unrestricted target role. Suppose there are $s$ identical source blocks, each with its own even-negation group, independently acting, and that the blocks may be permuted by $A_s$. On a target role of dimension less than $s$ all these even-negation groups act trivially, provided even permutations of $u_i$ act independently within each block and $m\ge5$. Indeed any nonzero simultaneous character has some number $k\ge1$ of nontrivial components. The support can move in $\binom sk$ ways. Within each supported block the nontrivial character has at least two images by even permutations. Thus at least $\binom sk 2^k\ge s$ character spaces would occur.

## 6. The two independent obstructions

We finish the negative direction of (2). All input families below have $N$ comparable to $2^L$ for an integer parameter $L\to\infty$, using unary padding. Thus we may use even sizes comparable to $L^c$ for any finite exponent $c>1$, staying below the input bound by a constant factor. For unrestricted sizes take an even integer comparable to $2^{L/10}$. The number of repeated blocks when needed can likewise be taken comparable to $2^{L/10}$. The explicit forms, block lists and spaces fit within the stated length, even with dense coordinates. Every polynomial-size target has logarithm of its length $O(L)$.

In each example take $j$ independent unrestricted spaces of the large unrestricted size, with determinant one required separately and no tensor constraints on them. Include the single additional role described in the particular example. All other data, apart from the required form and block list, can be trivial. On the $j$ spaces the accepted automorphism group contains independent full special linear groups.

Suppose a coherent construction exists. For each unrestricted source space use its even sign group, and for the extra space use one more even sign group as specified below. Section 4 gives commuting extensions to individual coordinate negations preserving all ordinary data. Choose one individual negation per group. On the original roles these extensions give precisely $j+1$ independent sign changes, by the subquotient assertion. We show that all of them pass the additional target test (1) whenever the target has insufficient width in the specified index. On the $j$ unrestricted target signs their effects give a binary matrix with $j$ rows and $j+1$ columns. A nonzero kernel vector yields an accepted target automorphism inducing a forbidden source automorphism.

**Insufficient radical width.** Suppose $a>a'$. Take the extra role to be a totally radical space of dimension comparable to $L^a$, or of the unrestricted size if $a=\infty$. Its accepted group is again the special linear group, and we use even diagonal signs. On the target radical all $j+1$ even sign groups act trivially. Indeed its dimension is smaller than the dimension $n$ of each source space in this example, whereas every nontrivial sign character would have orbit size at least $n$ for $n$ large. For supports of size one this is equality and for larger supports it follows from $\tfrac12\binom n2\ge n$. The individual extensions are therefore trivial on the target radical. On its nonsingular quotient they all have determinant one by the self-duality lemma. This proves the obstruction even with unlimited target block width.

**Insufficient orthogonal block width.** Suppose $b>b'$ and $a'<\infty$. Take the extra role to have zero radical. For $b>\pi$ take $s$ repeated hyperbolic blocks as in Section 5 with $2m$ comparable to $L^b$ or of the unrestricted size when $b=\infty$. The extra group of even negations acts on the $u_i$ of one of these blocks. All independent block special orthogonal groups and all even permutations of blocks are accepted. On the target radical the extra even negations act trivially by the repeated-block observation, since the dimension is polynomial in $L$ and $s$ is exponential in $L$. On its nonsingular quotient they act trivially by the block lemma, since every target block has dimension $o(m)$. The extra individual negation thus passes (1).

For $b=\pi$ we necessarily have $b'=0$. Use $s$ one-dimensional orthogonal blocks with standard form and even diagonal negations across them. The small radical cannot see any nontrivial character by the orbit size bound, and there is no nonsingular quotient in the target. In both cases the original $j$ unrestricted groups pass (1) by the preceding special-linear argument. The kernel argument applies and proves the comparison theorem.

## 7. Simultaneous bounds on width and total dimension

Give the orthogonal summands colors from a fixed finite palette. Comparisons must preserve colors. A color has a parameter pair
$$
 (b,c),\qquad 0<b\le c,\qquad c>\pi .
$$
Each index is $\pi$, a rational greater than one, or $\infty$, subject to these inequalities. In this color impose the individual block bound $w_b$ and impose the **total** dimension bound $w_c$. Empty colors are allowed. Let $\mathcal B$ be the list of pairs and write $F_j(a;\mathcal B)$ for the resulting problem. Retain a single sign condition on the whole flagged space in addition to the $j$ unrestricted signs. The earlier $F_j(a,b)$ for $b>0$ has the single pair $(b,\infty)$.

**Theorem.** The following conditions suffice for an ordinary many-one reduction from $F_j(a;\mathcal B)$ to $F_j(a';\mathcal B')$ and are necessary in the coherent model.

1. $a\le a'$.
2. For every $(b,c)\in\mathcal B$, either $c\le a'$ or some $(b',c')\in\mathcal B'$ satisfies $b\le b'$ and $c\le c'$.

For sufficiency keep the original form, decomposition, colors and maps as ordinary data, naming the radical and all quotient projections. Use the space of each color as an entire new radical summand if assigning it to the first option, and otherwise give its orthogonal blocks the selected target color. Use direct sums with marked inclusions to tie all the new spaces to the old ones. The new radical also contains the old radical. These maps on sums are forced and compose under transport. Choose bases for the old pieces so their concatenation in the new order, with lifts to the old space, has determinant one relative to the old frame at both endpoints. Thus the total sign stays unchanged. Merging a fixed number of bounded total dimensions is allowed after polynomial padding since every finite positive total index and every finite positive radical index is greater than one.

The radical obstruction of Section 6 still applies, since the entire nonsingular quotient is self-dual. Suppose instead that a pair $(b,c)$ has no allowed destination. Use just this color. If $b>\pi$, take $s$ identical hyperbolic blocks of dimension $2m$ with
$$
 2m\asymp L^b,\qquad 2ms\asymp L^c
$$
when $c$ is finite. Use $s=1$ for $b=c$, choosing constant factors small enough for the bounds. For finite $b$ and $c=\infty$ use $s$ comparable to $2^{L/10}$, and for $b=c=\infty$ use one block with $m$ comparable to $2^{L/10}$.

The orbit estimate at the end of Section 5 gives the stronger bound $sm$ on the dimension of any role on which the independent even-negation groups act nontrivially. Indeed the nontrivial character of a supported block has at least $m$ images for $m$ large, so the estimate is $\binom sk m^k\ge sm$ whenever $1\le k\le s$. Thus the target radical and every target color of total index less than $c$ see only trivial even negations. Every other color has individual width index less than $b$, so the block lemma applies separately on it. This kills the extra extended sign on every part of the target.

For $b=\pi$ take $s$ orthogonal lines with $s$ comparable to $L^c$ or to $2^{L/10}$ according as $c$ is finite or infinite. Every target color has smaller total index. The even sign characters on the lines have nontrivial orbits of size at least $s$, giving the same conclusion. The remaining $j$ groups and the kernel argument of Section 6 work unchanged. This proves necessity.

### Forgetting the colors

Delete dominated pairs and pairs absorbed by the radical, using the theorem in both directions. The remaining pairs have strictly increasing $b_1,\ldots,b_t$ and strictly decreasing $c_1,\ldots,c_t$. One can replace the colors by intrinsic bounds on the unordered summands of the nonsingular quotient. For nonempty lists require each summand to have dimension at most $w_{b_t}$, and for $1\le i\le t$ require
$$
 \sum_{\dim V>w_{b_{i-1}}}\dim V\ \le\ w_{c_i},\qquad b_0=0,
$$
where the sum is over quotient summands. For an empty list require a zero quotient.

From the intrinsic bounds, assign each block the first index that accommodates it individually. Since comparisons preserve dimensions this assignment is canonical and each color total satisfies its bound. Conversely, from a colored instance keep the original colors as ordinary marks on the block-list algebra. Use the same unordered decomposition for the new bounds. After increasing the input size polynomially, any block above the new $(i-1)$st threshold came from color $i$ or later. The sum of these colors is at most a fixed multiple of the old $i$th total bound when finite, which is within the enlarged bound by padding. Both constructions preserve the actions.

### Orders in the three gaps

Even with $a=0$ take $k$ pairs with strictly increasing first indices and strictly decreasing second indices, all first indices below all second indices. Taking subsets gives the Boolean inclusion order on $2^k$ definitions in the coherent model. Every finite partially ordered set occurs by taking principal lower sets. More generally, separate the first indices into disjoint increasing ranges and the second indices into disjoint decreasing ranges, with all first indices still below all second indices. In each rectangle choose a finite chain by increasing both entries. Choosing at most one pair per rectangle gives products of arbitrarily many finite chains with a bottom choice for omission. These comparisons are valid in all three gaps, with only one determinant on the additional flagged space.

The proof requires a homomorphism lifting the source automorphisms. It leaves open what is possible when different source automorphisms have unrelated lifts, or when the map only has to preserve a yes or no answer.
