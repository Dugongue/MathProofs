# Sparse rank-two completions with prescribed first differences over finite rings

A partial rectangular matrix specifies entries zero or one. All blanks are independent. Its completion scheme is defined over $\mathbb Z$ by the minors of order three. All patterns below contain a prescribed identity of order two. Each row and column has at most four prescribed entries.

**Theorem 1.** Let $B$ be a finitely presented commutative augmented $\mathbb Z$-algebra with nilpotent augmentation ideal. A pattern as above has completion scheme isomorphic over $\mathbb Z$ to
$$
 \operatorname{Spec}B\times\mathbb G_m^s\times\mathbb A^h.
$$
For a finite list of such algebras one can use common $s,h$, common matrix dimensions, and isomorphic separate graphs of the prescribed zeros and prescribed ones. The zero graph is a forest. The one graph consists of isolated vertices, isolated edges and cycles of lengths six and eight.

In particular there is no exceptional residue characteristic. The key is to realize addition by comparing differences between the charts near zero and near one. These differences are units even in characteristic two.

**Theorem 2.** Fix $d\ge2$ and a finite list of projective schemes $X$ of finite presentation over $\mathbb Z$. There are synchronized patterns as in Theorem 1 such that the following assertions hold.

* Their completion functors agree naturally on local rings with maximal ideal $\mathfrak m$ satisfying $\mathfrak m^d=0$.
* Over every finite chain ring of length $d+1$ and residue field $k$ of size $q$, the number of completions divided by a common positive factor is
$$
 1+(q-1)\#X(k).
$$
* Over the successive quotients of any discrete valuation ring with finite residue field, the full sequence of completion counts and the full sequence of point counts of $X$ determine each other by explicit formulas using the construction parameters.

Thus the first possible distinction may be delayed to arbitrary prescribed order. All characteristics, including mixed characteristic at two, use the same patterns. A scheme and the empty scheme need not actually differ at a residue field on which the former has no point.

## 1. From an anchor to equations

Use a vector at each vertex of a bipartite graph, writing both row and column vectors as columns of height two. The matrix entry is the bracket $[r,c]=r_1c_2-r_2c_1$. Fix the two anchor rows to $e_1,e_2$ and the anchor columns to $e_2,-e_1$. In any completion the entries against the anchor give the vectors uniquely. Each remaining entry is precisely their bracket by expanding the minor bordered by the identity. Conversely a bracket matrix has all order-three minors zero. This works over any commutative ring.

A one edge means bracket one and makes both vectors unimodular. On a zero edge between unimodular vectors the two differ by a unique unit multiple, by completing one to a basis. We use a tree of zero edges of maximum degree three for each direction label. Use distinct leaves for all occurrences, of the required row or column type. Arbitrarily many of each type can be made by subdividing pendant edges of a binary tree. Every non-leaf is supplied with its own new opposite vertex attached by a one. Unused ordinary leaves receive the same treatment. Thus every tree vector will be unimodular, and the extra opposite vector has one free affine coordinate when the tree vector has a specified unit coordinate.

Use the anchor rows as special leaves of the trees for $0,\infty$ respectively. Their anchor zero edges extend those trees to the two anchor columns. All other occurrences of $0,\infty$ use fresh ordinary leaves. The anchor ones are already satisfied. Each other finite label gets a one test against infinity, and the reference label $1$ also gets a one test against zero. Each such test uses two new occurrences. Hence finite labels have representatives
$$
 R_t=(1,\delta t),\qquad R_\infty=e_2,
$$
where $\delta$ is the free unit slope of the reference and $R_0=e_1$. All needed unit coordinates for the private opposite vectors are now available. Apart from the anchors, each tree vector is its representative times a unit scale. These scales are independent before imposing the ones. Each private one leaves the tree scale and one affine parameter free. Each isolated test between leaves fixes one of two scales given the other, subject to invertibility of the representative bracket.

For a cycle let the successive row labels be $A_i$, with column label $B_i$ between $A_i,A_{i+1}$. Prescribe ones around the cycle. All occurrences are distinct vertices even when labels agree. Provided the brackets used are units, exactly one scale is free if
$$
 \prod_i\frac{[R_{A_i},R_{B_i}]}{[R_{A_{i+1}},R_{B_i}]}=1,
$$
and the equation is necessary. This follows by propagating the scales from any initial leaf around the cycle. In particular:

* Rows $a,\infty,c$ and columns $b,d,\infty$ impose $a-b=c-d$ with both differences units. The three ratios are $\delta(a-b),1/(\delta(c-d)),1$.
* Rows $a,c,b,1$ and columns $0,\infty,0,\infty$ impose $ab=c$ with $a,b,c$ units. The ratios are $a/c,1,b,1$.

No unspecified entry is an extra parameter. The tree charts, propagation and recovery of coordinates are regular on the stated unit loci.

## 2. Arithmetic without inverting two

Translate the polynomial generators by their augmentations. Every defining relation then has zero constant term and can be written with sums, negatives and products starting from the translated generators and zero. All these values in $B$ belong to the nilpotent ideal. Use a finite label $x$ for each value and a second label $x^+$ linked by the six-cycle equation
$$
 x^+-x=1-0.
$$
Use the existing labels $0,1$ for the zero value and its translate. Addition $z=x+y$ is now precisely
$$
 z^+-x=y^+-0.
$$
For negation use addition with output zero. For $z=xy$ introduce $u=x+y$ and $w=u+z$ by addition and impose
$$
 x^+y^+=w^+
$$
by the eight-cycle. To require a final value $z$ to vanish impose $z^+-0=1-0$.

Each equation follows from its cycle in any solution, so the translated generators give a homomorphism out of $B$. Conversely every such homomorphism determines all additional values uniquely, and every required unit is one or one plus a nilpotent, up to the unit scales and signs. This proves that no open condition remains. The chart description now gives the claimed product functorially. In particular the unit parameters are the slope, the free scales and one initial scale per cycle.

For synchronization first list just the finite labels and the two kinds of cycle equations with their argument slots. Pad with fresh labels forced to zero by $1-x=1-0$ until the numbers of finite labels agree. Pad equations independently by $1-0=1-0$ and $1\cdot1=1$. Every finite label other than the anchor zero and the reference still has exactly one chart test with infinity. For each label position use identical trees in all patterns, large enough to supply every row and column occurrence. Attach a private witness to every unused ordinary leaf. The total numbers of leaves of each type consumed by cycles and chart tests are fixed. Thus the numbers of private witnesses on both sides, the two matrix dimensions and the counts of scale and affine parameters are fixed. The zero graphs agree, including the isolated witnesses. The one graphs agree separately, since the occurrences are disjoint and the anchor contributes two isolated edges. Internal tree degrees are at most three before adding a witness. Ordinary leaves use at most three prescribed entries and an anchor row uses three. This proves Theorem 1.

## 3. The ring counts

Use a common projective ambient space $\mathbb P^{N-1}$ and homogeneous equations $F_j$ of degree exactly $d$ for each $X$. Here is one way to achieve this. Embed by a Veronese of degree at least the degrees of all homogeneous generators for the original embeddings, including any degree-zero generators. The Veronese image is cut out by quadrics. Indeed the monomials of any two factorizations of the same product into blocks of the fixed size can be related by exchanging letters between two blocks, and these binomial exchanges generate the kernel by grouping terms with equal image. Inside it use the linear forms corresponding to all monomial multiples of each original equation up to the chosen Veronese degree. They cut out the given scheme as seen on each chart where a coordinate is invertible. Add linear equations to pad the ambient space, and raise every equation to the desired degree by taking **all monomial multiples** at that degree. Again this preserves the ideal sheaf on each standard chart.

Use Theorem 1 for
$$
 B_X=\mathbb Z[x_1,\ldots,x_N]/((x_1,\ldots,x_N)^{d+1},F_1,\ldots,F_b)
$$
with the origin augmentation. Over any local ring with $\mathfrak m^d=0$ the possible tuples are exactly $\mathfrak m^N$ (a Cartesian power here). Every coordinate must be nilpotent, and the equations vanish on all such tuples. This gives the common functor on these rings with local homomorphisms.

Let $R_\ell$ be a finite chain ring of length $\ell$ with maximal ideal generated by $\pi$, and write $R_j=R_\ell/(\pi^j)$ for $1\le j\le\ell$. All successive layers have size $q$. Let $A_\ell$ be the completion count divided by the smooth factor
$$
 ((q-1)q^{\ell-1})^s q^{h\ell}.
$$
Write $C_j$ for the number of tuples in $R_j^N$ solving just the homogeneous equations and set $C_0=1$. Put
$$
 b_\ell=\lceil\ell/(d+1)\rceil,\qquad j_\ell=\max(0,\ell-db_\ell).
$$
The vanishing of all degree $d+1$ monomials is equivalent to divisibility of all coordinates by $\pi^{b_\ell}$, by considering the pure powers. Write the tuple as $\pi^{b_\ell}z$ with $z$ unique modulo $\pi^{\ell-b_\ell}$. By homogeneity the remaining equations test $z$ modulo $\pi^{j_\ell}$. Thus
$$
 A_\ell=q^{N(\ell-b_\ell-j_\ell)} C_{j_\ell}.
$$
In particular $A_{d+1}=q^{N(d-1)}(1+(q-1)\#X(k))$. Also $A_{(d+1)j}=q^{N(d-1)j}C_j$ for $j\ge1$.

For $j\ge1$ the primitive tuples in the cone give exactly $|R_j^\times|$ lifts of each projective point, since an invertible module is free over a local ring and the unit action is free on such tuples. The remaining tuples are multiples of $\pi$. Dividing them by $\pi$ gives
$$
 C_j=(q-1)q^{j-1}\#X(R_j)+
 q^{N(j-1-u)}C_u,\qquad u=\max(0,j-d).
$$
These identities work along any fixed discrete valuation tower, proving Theorem 2. Even for a single finite chain ring, the same identities relate its count to the lower quotients used in the formulas.

## 4. What two patterns can distinguish

For each separated finite type scheme $Y$ over the integers admitting an immersion into projective space as a locally closed subscheme, take its projective closure $X$ and the reduced closed complement $Z$ of the open image. For every finite field the difference $\#X(k)-\#Z(k)$ is $\#Y(k)$. The corresponding synchronized patterns therefore differ at length $d+1$ by precisely
$$
 ((q-1)q^d)^s q^{h(d+1)+N(d-1)}(q-1)\#Y(k).
$$
Arbitrary finite signed sums of such finite-field counts are realized by the same difference construction, collecting the positive and negative projective terms into two finite disjoint unions. This includes separated finite type schemes by finite stratification into affine pieces. We claim additivity here only for field points. For example a point over a nonreduced ring supported on the boundary need not factor through the reduced boundary.

The full tower has a further consequence for projective schemes. Over a complete discrete valuation ring with finite residue field, the recovered point counts are all positive if and only if the projective scheme has an integral point. Indeed the reduction maps give a finitely branching tree of compatible partial choices, so nonempty levels give an infinite branch. Normalize by a coordinate nonzero modulo $\pi$ throughout the branch and pass to the limit. Conversely reduction is immediate. By projectivity this also detects a point over the fraction field.

## Background

The bracket and scale construction builds on [rank-two geometric universality](../RankTwoGeometricUniversality/PROOF.md). The difference comparisons here avoid the need to require a unit two in the nilpotent construction. For a related use of weighted orders under polynomial evaluation see the anonymous project *gln*, [Witt jets and order](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/ForMathlib/WittJet/Order.lean). Only elementary divisibility in chain rings is used here. The proofs are informal.
