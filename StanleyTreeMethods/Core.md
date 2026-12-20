# A marked piece reconstructs an arbitrary central tree

**Theorem.** Let $c\ge1$ be an integer. Take any tree $K$ of order at least two. At each vertex identify the vertex with the root of a copy of a fixed rooted tree $A$, except at one vertex where the tree is $B$. Suppose $A$ and $B$ are nonisomorphic as rooted trees, each has order greater than $c$, and every branch at either root has order at most $c$. Suppose the pieces pass the local identification test below. The ordinary chromatic symmetric function distinguishes the resulting tree from every other tree.

The order of $B$ may equal the order of $A$, or even a multiple of it. The exceptional vertex may lie anywhere. The test concerns the attached rooted trees alone. For example, the conclusion holds for two stars rooted at their centers with different positive numbers of leaves, using $c=1$. An equal-order example of arbitrary branch depth appears below.

We prove a more general extraction theorem for a central tree decorated by several rooted types. The key is to retain **all** numbers of large components. This yields the polynomial counting forests of the central tree by the color counts in each component. One uniquely occurring color then supplies a root. For comparison see [Aliste-Prieto, de Mier and Zamora on the rooted U-polynomial](https://arxiv.org/abs/2002.08186), [multiplicity-isolated cores](https://arxiv.org/abs/2608.18179) and [large-component reconstruction at a centroid](https://itsdavis.com/solved-conjectures/docs/research-results/stanley-tree-subdivisions/centroid-layers/). We give a written proof, including the rooted argument in the colored setting.

## Identifying the pieces

For a tree $T$, let $U_T$ be the sum over all subsets of its edges, with one factor $x_i$ per component of order $i$ in the spanning forest. The ordinary chromatic symmetric function determines $U_T$. Inclusion-exclusion on monochromatic edges gives exactly this expansion in the power-sum basis with sign $(-1)^{n-r}$ for a term with $r$ parts on $n$ vertices. Indeed each component contributes a power sum and the selected edges number $n-r$.

An edge is central if both sides have more than $c$ vertices. In the construction above, and more generally with any list of pieces satisfying the same order and branch restrictions, the central edges are exactly the edges of $K$. Their number is read from the two-part terms. In any rival tree these edges also form a connected tree, since all edges between two of them separate their two large outer sides. Write $k$ for one plus their number. Deleting the central edges gives $k$ pieces rooted at the vertices of the central tree. Every root branch in every piece has order at most $c$ because the opposite side of its attachment edge contains a large outer side of a central edge.

Write $R_P$ for the forest polynomial of a rooted tree $P$ omitting the root component from the monomial. Give $x_i$ weight $i$ and write $[R]_j$ for the weight $j$ layer. For a piece of order $a$ define

$$
H_P=\sum_{j>c}x_j[R_P]_{a-j},\qquad D=a-c-1.
$$

Negative layers are zero. Call variables of index greater than $c$ large. Every large component contains a central vertex. The homogeneous part of ordinary degree $k$ in the large variables is therefore exactly $\prod_v H_{P_v}$. It counts cuts of every central edge with a large root component in every piece. This product is nonzero, so the rival also has every piece of order greater than $c$. Factoring over $F=\mathbb Q(x_1,\ldots,x_c)$ recovers the multiset of linear forms, normalized to coefficient one at their highest variable. Each gives $a$ and $R_P$ through weight $D$.

**Local identification test.** Require that these data distinguish each piece among rooted trees of its order with all root branches of order at most $c$. This is a finite test. The following sufficient bounds avoid enumerating competitors. They may be chosen separately at each occurring branch size $s\ge2$, with $m$ its multiplicity and $h$ its number of distinct rooted types.

$$
D\ge(m+1)s,\qquad D\ge 2h(2s-1),\qquad
\text{or}\qquad m=1\text{ and }D\ge2s-1.
$$

For these bounds alone we use the global split counts as well, so they may be used in place of the finite test throughout the theorem. The proof is in the last section.

## Recovering the colored forest polynomial

Index piece types by colors $i$, with orders $a_i$, counts $m_i$, and polynomials $R_i$. For each nonzero integer vector $0\le\alpha\le m$ define

$$
w_\alpha=\sum_i a_i\alpha_i,\qquad
G_\alpha=\sum_{j\ge1} x_j\left[\prod_i R_i^{\alpha_i}\right]_{w_\alpha-j},
\qquad H_\alpha=\sum_{j>c} x_j\left[\prod_i R_i^{\alpha_i}\right]_{w_\alpha-j}.
$$

Let $C_K$ sum over the edge subsets of $K$, with a variable $z_\alpha$ per component having color counts $\alpha$. Then

$$
U_T=C_K\bigl(z_\alpha=G_\alpha\bigr).
$$

Indeed fixing the central edges retained groups the root components together exactly within each central component. All detached parts are recorded by the product of the $R_i$, and the remaining total weight gives the order of the merged component. The part of $G_\alpha$ of degree one in the large variables is $H_\alpha$, and the rest has degree zero.

**Extraction theorem.** For each $r$ suppose the products $\prod_{\alpha\in M} H_\alpha$ are linearly independent over $\mathbb Q$ as $M$ ranges over multisets of $r$ nonzero vectors summing to $m$. Then $U_T$ determines $C_K$.

In descending order from $r=k$ to one, subtract the known terms of $C_K$ with more than $r$ factors, using the full substitution $G$. The part of large-variable degree $r$ now gives exactly the unknown coefficients of the $r$-factor terms against the displayed products. Independence determines them uniquely. This proof uses the polynomials in all variables when testing independence over the rationals.

A convenient sufficient condition is linear independence of the individual $H_\alpha$ over $F$. They then extend to a basis of linear forms and distinct products are distinct monomials in the resulting coordinates. In particular distinct $w_\alpha$ suffice by the highest variables. This covers repeated types in arbitrary positions, for instance when each successive order exceeds the total order of all copies of preceding types.

### Two types and one exceptional vertex

Let $a=|A|$, $b=|B|$. With one copy of $B$ the highest indices are $ra$ for $r\ge1$ and $b+ra$ for $r\ge0$, restricted by the available counts. A collision requires $b=qa$ for a positive integer $q$. For each collision subtract the form for $(q+r)$ copies of $A$ from the form for one $B$ and $r$ copies of $A$. Its coefficients now come from

$$
R_A^r(R_B-R_A^q).
$$

For $q=1$, distinct recovered forms imply that the first nonzero weight $d$ of the difference is between one and $a-c-1$. For $q>1$ it is between one and $c$. In fact the sum of the coefficients of the single variables in $R_B$ is $b-1$, counting cuts of one edge. All such variables have index at most $c$. For $R_A^q$ this sum is $q(a-1)$, different from $b-1$. In both cases the new leading index $(q+r)a-d$ lies strictly between consecutive multiples of $a$ and exceeds $c$. These indices are distinct and avoid all unchanged leading indices. This proves independence.

### Two types of equal order with arbitrary multiplicities

Suppose $a=b$ and let $d$ be the first weight where $R_A$ and $R_B$ differ. If $\min(m_A,m_B)d<a$, the extraction still works without a singleton. For fixed total count $r$, the allowed numbers of copies of $B$ form an interval $[l,u]$. Replace the products $R_A^{r-i}R_B^i$ by the successive forward differences starting at $l$. The difference of order $j$ is

$$
R_A^{r-l-j}R_B^l(R_B-R_A)^j,\qquad 0\le j\le u-l.
$$

The change is triangular with diagonal one. The corresponding forms have leading indices $ra-jd$ strictly above $(r-1)a$, since $u-l\le\min(m_A,m_B)$. For $r=1$ they also exceed $c$ by distinctness of the recovered forms. For larger $r$ this follows from $a>c$. The disjoint intervals give independence across all $r$.

The [two-mark reconstruction argument](TwoMarks.md) can be applied to the extracted polynomial when a color occurs exactly twice. In the equal-order setting with two copies of $B$, the inequality $2d<a$ suffices for extraction regardless of how many copies of $A$ occur. For example, the equal-order family below has $d=1$.

## Turning a singleton color into a root

When a color occurs exactly once, delete in every monomial of $C_K$ the unique factor containing that color. This gives the rooted colored forest polynomial omitting the component of the marked vertex. The total count vector is known.

For completeness, take any colored rooted tree with known total vector $t$ and root color. Its omitted-component polynomial factors over its child branches as $\prod_B (R_B^{\rm col}+U_B^{\rm col})$, using colored variables and with the two choices corresponding to keeping and cutting the attachment edge. The factor for a child of total vector $v$ is monic linear in $z_v$. All other variables in it have strictly smaller total count, so the factor is irreducible. Its constant term is one. Factoring identifies $v$ and recovers the child's omitted-component polynomial by taking terms with total number of recorded vertices less than $|v|=\sum_i v_i$. The child's root color follows from the unique monomial recording $|v|-1$ vertices as singleton components, obtained by cutting all edges. Its vector of recorded colors subtracted from $v$ gives the root color, including the one-vertex case. Induction recovers the entire colored rooted tree. Replacing each color by its rooted piece proves the opening theorem.

For an equal-order example choose $c\ge3$. At the root of $A$ attach five copies of the path of order $c$ rooted at an end. At the root of $B$ attach five copies of the star of order $c$ rooted at the center. Both have order $1+5c$ and $D=4c$, sufficient by the second bound with $h=1$. Their counts of terminal leaves differ. Any one vertex of any central tree may receive $B$, with every other vertex receiving $A$.

## Proof of the sufficient local bounds

A branch of size $s$ contributes

$$
F_B=R_B+U_B=x_s+V_B,\qquad
U_B=\sum_{j=0}^{s-1}x_{s-j}[R_B]_j.
$$

Here $V_B$ uses only smaller variables, has constant one and weight at most $s$. The part below weight $s$ is $R_B$. As in the colored argument, $R_P=\prod_B F_B$ determines the rooted tree by factorization. Distinct types of size $s$ thus differ in $V_B$ by some layer of weight at most $s-1$.

First exclude hidden branches in rivals. For $2\le j\le c$ the coefficient of $x_j$ alone in a piece's $R_P$ counts cuts of one edge detaching $j$ vertices. Their global total is the number of edge splits $(n-j,j)$. In any original piece using the bounds, each such cut occurs inside a branch of size $s\ge j$, so $D\ge j$. Pieces already identified by the finite test contribute known counts. The visible coefficients and those known counts therefore exhaust the total, leaving no hidden cuts in rival pieces using the bounds. If $D=0$ only leaf branches are possible there, fixed by the order.

Cancel identified factors by formal series division through weight $D$ and process sizes downwards. The largest remaining index gives the largest size $s$, and the coefficient of $x_s$ alone gives $m$. This holds on both sides by the preceding count, with size one immediate. For $s\ge2$ write the remaining product as $P=L\prod_{i=1}^m(x_s+V_i)$ with $L$ independent of $x_s$ and of constant term one.

Let $e_j$ denote the elementary symmetric functions of the $V_i$. Starting with $e_0=1$, the coefficient of $x_s^{m-j}$ gives $L e_j$ through weight $D-(m-j)s$. Under the first bound this reaches $(j+1)s$. Divide by the known $e_j$, of constant term $\binom mj$, and use the next coefficient to get $e_{j+1}$ through its full weight range. Induction and factorization recover the branches. For $m=1$ knowing $L$ through $s-1$ already recovers $R_B$ by dividing the constant coefficient in $x_s$ by $L$. This proves the third bound.

For the second bound the formal logarithm gives

$$
(-1)^{j-1}j[x_s^j]\log P=\sum_i V_i^{-j},\qquad j\ge1,
$$

through weight $D-js$. Hence moments through order $2h$, including the count at order zero, agree with the rival through weight $2h(s-1)$. For the original distinct values $W_1,\ldots,W_h$ put $Q(t)=\prod_a(1-W_a t)$. The sum of $Q(1/V_i)^2$ vanishes on the original list and agrees to this weight on the rival list. A value $V$ outside the list gives $Q(1/V)=V^{-h}\prod_a(V-W_a)$ with first nonzero weight at most $h(s-1)$. First weights add in products, and the first nonzero layer of a sum of squares cannot cancel over the reals. Hence there are no new values. Omitting factor $a$ from $Q$ in the squared test isolates the multiplicity of $W_a$ within the same bound. This completes recovery at each size.

The extraction theorem alone does not identify every colored central tree. With only one color its output is the ordinary forest polynomial of the central tree, so the unrestricted reconstruction question remains open here.