# Two indistinguishable marks suffice

Take a finite tree with positive integer vertex weights and optional vertex colors. Mark two distinct vertices with the **same** mark. In the spanning-forest polynomial, record for each component its weight sum, color counts if present and number of marks. No vertex names or ordering of the two marks are given.

**Theorem.** This polynomial determines the weighted, colored tree with its unordered marked pair. In particular the [colored forest polynomial](Core.md) suffices if some color occurs exactly twice. The marks can then be read directly from that color count.

The proof computes a product of two rooted polynomials. Disjoint endpoint components give only part of this product. The missing terms count overlaps along the path between the marks. A second application below reads both marks from the ordinary chromatic symmetric function in a class of unmarked trees.

## Reading connected sets from forests

Write $a,b$ for the marked vertices just for the proof. Put $s=1-z$. Give vertex $v$ of weight $w_v$ the monomial

$$
m_v=s\,y^{w_v}t_{\mathrm{color}(v)}u^{\mathbf1_{\{a,b\}}(v)}.
$$

Omit the color factor if there are no colors. The symbols $y,t_i,u,z$ are indeterminates. For a nonempty connected vertex set $A$ put $M(A)=\prod_{v\in A}m_v$ and let $\partial A$ count edges with exactly one end in $A$. We can recover

$$
C_j=\sum_{A\text{ connected with }j\text{ marks}} M(A)z^{\partial A},\qquad j=0,1,2.
$$

Indeed, in each forest choose one component with $j$ marks, counting multiplicity. Give it its recorded monomial **without** the $s$ factors and give each other component the scalar $z/s$. Multiply the result by $s^k$, where $k$ is the number of vertices, the maximum component count. For a fixed chosen set the complementary forest before further cuts has $\partial A$ trees. A tree of order $h$ contributes $(z/s)(1+z/s)^{h-1}=z/s^h$ on summing its subforests. This proves the formula even when the component weight does not give its vertex count.

Use the same procedure choosing **two** components each containing one mark, as an unordered pair counted once. Denote the result by $D$. For disjoint connected sets $A,B$ containing the respective marks, their contribution is $M(A)M(B)z^q$ where $q$ is the number of nonempty complementary trees. If the sets are adjacent $q=\partial A+\partial B-2$. Otherwise one complementary tree touches both sets and $q=\partial A+\partial B-1$. These facts follow by contracting the sets and the complementary components in the original tree.

## Rooted factors

For a rooted tree $E$ let $S_E$ be the connected-set sum containing its root, using boundaries inside $E$. If the child subtrees are $F$, then

$$
S_E=m_{\mathrm{root}}\prod_F(z+S_F).
$$

A missing child costs one boundary edge. The polynomial $z+S_F$ is irreducible in $y$ over the field of rational functions in the other variables. Indeed over $\mathbb Q(t_i,u)[z]$ its reduction modulo $z$ is a single monomial of full degree in $y$ from the whole tree. Its constant coefficient in $y$ is $z$, since all weights are positive. Eisenstein at $z$ applies. Normalize every such factor by giving it constant term $z$. The power of $y$ in the root monomial and the remaining scalar then recover the root weight, color and marking. Recursing on the factors gives the rooted tree. This uses the connected-set factorization of [Burghart](https://arxiv.org/abs/2302.08394), with weights and the factor $s$ incorporated here.

Let $L$ count vertices on the path between the marks. It equals one plus the number of two-component forests with the marks separated, since those cuts are precisely the path edges. Every connected set containing both marks contains this path. Thus $W=C_2$ is the product of all path vertex monomials and one factor $z+S_F$ for each branch off the path. By the same factorization this recovers those rooted branches as an unordered multiset. It does not yet say where they attach.

From $C_0$ subtract the contributions of sets wholly in those branches. For each branch $F$ subtract its internal connected-set sum over all nonempty connected sets plus $(z-1)S_F$, correcting for the external attachment edge. Call the result $I$. This counts the connected sets meeting the path but missing both endpoints.

## Multiplication without orienting the path

For each path vertex multiply its monomial by the factors of its off-path branches. Write the resulting sequence as $w_1,\ldots,w_L$ starting at $a$. The individual terms need not be known. Let $P$ be the sum of all nonempty proper prefix products and $Q$ the corresponding suffix sum. Then

$$
W=\prod_i w_i,\qquad P+Q=C_1/z.
$$

Indeed each such segment has one exposed path edge. Likewise $I/z^2$ sums the products on all nonempty intervals strictly inside the path. Split the product $PQ$ into three cases.

* With a nonempty gap the two segments contribute their product times $z$ to $D$. The gap, with all its attached branches, forms one complementary tree. Branches off the two segments are accounted for by the factors in their products.
* When adjacent the two segments give $W$ with no extra factor in $D$. There are $L-1$ such splits.
* If they overlap, the intersection is a nonempty interior interval, and determines the two segments uniquely. Their product is $W$ times the product on that interval.

Consequently

$$
PQ=\frac{D-(L-1)W}{z}+(L-1)W+W\frac{I}{z^2}.
$$

The quadratic with sum $P+Q$ and product $PQ$ recovers the unordered pair, allowing equality. The rooted connected-set polynomials at the marks are $W+zP$ and $W+zQ$. Either one reconstructs the tree with its marks by the preceding factorization. This completes the proof.

## Ordinary unmarked trees

Let $T$ have at least two nonleaf vertices, and suppose each nonleaf has a leaf neighbor. Remove the leaves to form its core. Give each core vertex weight one plus its number of leaf neighbors. Suppose among these weights two positions can be chosen so that **any two subsets of the same weight sum contain the same number of chosen positions**. The subsets need not be connected. This is checkable on the weight multiset alone.

**Corollary.** The ordinary chromatic symmetric function of $T$ distinguishes it among all trees. For instance, the core may have arbitrary shape, two of its weights may be congruent to one modulo three and all others divisible by three. The residue reads the number of marks exactly. Thus one can use three leaves at each of two sites and a leaf count of two everywhere else.

To prove this, use the ordinary forest polynomial from power-sum inclusion-exclusion as in [Core](Core.md). The number of leaves is the number of single-edge cuts giving a singleton side, so the core order $k$ is known. Set $x_1=0$. Every leaf edge must be retained. Every surviving component contains at least one core vertex. There is a term with $k$ components since each core vertex has a leaf. Conversely, to attain $k$ components one must cut all core edges, so a rival must also have a leaf at every core vertex. This term recovers exactly the core weight multiset.

The surviving polynomial is now the weighted forest polynomial of the core. In both trees designate the same two weight positions. The subset condition forces equally weighted vertices to have the same marking, so no identification of vertices between trees is needed. Replace each component variable by the corresponding variable carrying its determined mark count. The theorem applies, and reattaching the prescribed leaves recovers the original tree. This argument uses the subset condition only after the weights have been read from ordinary unmarked data. It does not furnish a pair of marks for every tree.

## Two exceptional sites even when subset sums collide

**Theorem.** Use any central tree of order at least three. Put a copy of a rooted piece $A$ at each vertex except for two vertices where the piece is $B$, identifying the roots with the vertices. Assume the two types are distinct, have orders $a,b>c\ge1$, have all root branches of order at most $c$, and meet the [local identification conditions](Core.md). The ordinary chromatic symmetric function determines the resulting unmarked tree. There is no restriction on the ratio of the orders or on the positions of the two exceptional sites.

In particular, attaching any positive number of leaves at every vertex except for two sites with a common different positive number works. Use $c=1$, since the two stars are identified by their orders. As another example, for $c\ge3$ take $A$ to have five branches that are paths of order $c$ rooted at an end and $B$ five branches that are stars of order $c$ rooted at the center. The local moment bound holds and the pieces have equal order.

**Proof.** We apply the product independence test in [Core](Core.md). Over $F=\mathbb Q(x_1,\ldots,x_c)$ write $H_{r,j}$ for the linear form in the large variables corresponding to $r$ copies of $A$ and $j$ copies of $B$. Only nonempty submultisets within the available counts are used. With $w=ra+jb$ the form is

$$
H_{r,j}=\sum_{i>c} x_i [R_A^r R_B^j]_{w-i}.
$$

Its highest index is $w$, with coefficient one. The forms $H_{r,0}$ are independent by their distinct highest indices. Write $V$ for their span.

For **each fixed** $j=1,2$, the forms $H_{r,j}$ are independent modulo $V$. Indeed, if $a$ does not divide $jb$ their highest indices are distinct and avoid multiples of $a$. Otherwise write $jb=qa$. Whenever a leading index coincides with that of an available $H_{r+q,0}$ subtract this latter form. The new coefficients come from

$$
R_A^r(R_B^j-R_A^q).
$$

If $a\ne b$, the sums of the single-variable coefficients of the two powers are $j(b-1)$ and $q(a-1)$, counting individual edge cuts. They differ since $j\ne q$. Every single variable has index at most $c$, so the first nonzero weight $d$ of the difference lies between one and $c$. Here $w\ge 2a$ if $q\ge2$. If $q=1$, necessarily $j=2$ and $w\ge 2b$. Thus in both cases $w-d>c$. If $a=b$, then $q=j$. The distinct recovered forms give a first difference of $R_B,R_A$ at weight $d\le a-c-1$. Raising both to the same positive power preserves this first weight because their constant terms are one and the field has characteristic zero. Again $w-d>c$.

In either case the shifted indices $w-d$ are distinct for fixed $j$, strictly between consecutive multiples of $a$, and avoid the unchanged indices. This proves the claimed independence in the quotient. It does not require the two lists for $j=1$ and $j=2$ to be independent of one another.

Choose a complement to $V$ in the space of large linear forms and grade the polynomial ring by degree in a basis of that complement. A forest product with exactly two exceptional vertices in total has one of two forms.

* If they are separated, there are two factors from the list for $j=1$ and all other factors are from $V$. The parts of degree two in the complement are independent. Indeed the projected list is independent, and together with the ordinary list it extends to a basis. Distinct multisets give distinct monomials in that basis.
* If they are together, there is one factor from the list for $j=2$ and all others are from $V$. These products have degree at most one in the complement. Their degree-one parts are independent by the same argument using the second projected list.

Taking first degree two and then degree one kills all coefficients of any linear relation. The extraction theorem therefore recovers the entire two-color polynomial. It records the exceptional count in every component, so the two-mark theorem recovers the central tree with the exceptional pair. Reattaching the identified pieces completes the proof.
