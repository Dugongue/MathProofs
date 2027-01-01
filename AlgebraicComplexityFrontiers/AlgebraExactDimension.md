# Exact local dimension of the natural matrix multiplication algorithm

Work with the Brent equations in ordered matrix factors, including all rescalings. Write $r=mnp$ and arrange $m\ge n\ge p\ge1$ using cyclic symmetry and transposition. The natural algorithm is the point with factors as on the right in

$$
\sum_{i,j,k} A_{ijk}\otimes B_{ijk}\otimes C_{ijk}
=\sum_{i,j,k} E_{ij}\otimes E_{jk}\otimes E_{ki}.
\tag{1}
$$

**Theorem.** The complex local dimension at this point is

$$
d=r(m+n)+p(p-1).
$$

The real local dimension there is the same. In particular the square answer is $2n^4+n(n-1)$.

For $p\ge2$ and $m\ge3$, the largest local complex analytic components are smooth at this point. There is exactly one for each occurrence of the smallest dimension, given by the basis construction below. For $(2,2,2)$ we determine the dimension without classifying the components.

For background see [Li, Bao and Zhang on local dimensions](https://arxiv.org/abs/2303.09754) and [Li, Zhang and Ke, §§5.5, 6.1 and 6.6](https://arxiv.org/pdf/2310.11686#page=15). In particular the local dimension in format $(2,2,2)$ is $34$, already larger than the reported third entry $32$ of the natural deflation sequence. These statements concern the original equations and the specified point, without a quotient by group actions.

## 1. Tangent coordinates

Use index sets $I,J,K$ of sizes $m,n,p$. An output entry has indices $(i,j'),(j,k'),(k,i')$. Call equality of a primed and unprimed label a match. Varying just $A$ spans precisely the words with $k=k'$, since the other two matrix units determine the summand. Likewise cyclically. Every word with a match gives an independent linear equation, with one separate variable for each match. Each variable occurs in just one such equation.

Eliminate these equations locally by the implicit function theorem. Three matches give two rescalings per term. Two matches give the following free coordinates. For each ordered pair $\alpha=(i,i')$ with $i\ne i'$ let $a_\alpha(j,k)$ be the first variation of $A_{i'jk}(i,j)$, opposite to that of $C_{ijk}(k,i')$. Likewise use $b_\beta(k,i),c_\gamma(i,j)$ for $\beta=(j,j'),\gamma=(k,k')$ cyclically. One match gives no free variation. The resulting smooth ambient germ has dimension

$$
e=2r+r(m+n+p-3)=r(m+n+p-1).
$$

For $p=1$ this proves the dimension statement directly. Henceforth $p\ge2$.

For a word with no matches suppress the fixed ordered pairs. Each table $a$ contributes two differences
$$
H_a=a(j',k')-a(j',k),\qquad V_a=a(j',k)-a(j,k),
$$
and likewise cyclically. The remaining equations start with the cubics
$$
F_{\alpha\beta\gamma}=H_a H_b H_c+V_a V_b V_c.
\tag{2}
$$

Indeed a first variation changes at most one endpoint, so two cannot supply three mismatches. A single higher correction also cannot do so. Three first variations must change all starting or all ending endpoints, giving the product at all primed labels minus the product at all unprimed labels. The other possibility in degree three is a second-order correction in one slot changing two endpoints, together with a first variation in another slot.

For slot $A$ first impose the word $(i,j'),(j,z),(z,i')$. Its unique single-entry change, in $A_{i'jz}$, must have degree-two part $-D(z)$ where
$$
D(z)=a(j',z)b(z,i')+a(j,z)b(z,i)-a(j',z)b(z,i).
$$
The three products come from changing both starting endpoints, both ending endpoints, or the ending endpoint for the first mismatch and the starting endpoint for the second. The remaining choice would change $A$ twice in one term. Thus the correction contributes $-c(i',j)(D(k')-D(k))$ to the cubic. Adding the cyclic versions and the two triple products gives (2) by expansion.

Let $Z$ be the zero set of (2). The tangent cone is contained in $Z$, and its dimension equals the local dimension by the associated graded description of the Hilbert–Samuel polynomial. For estimating codimension in $Z$ discard the rescalings and divide each table space by its constant functions. These are independent free directions. Call the remaining space $E$, and put
$$
h=e-d=p(p-1)(mn-1).
$$

## 2. The lower bound

Choose lines forming a direct sum decomposition of the third space. Use generators $u_k$ near the coordinate vectors normalized at coordinate $k$, with dual basis $u_k^*$. Set
$$
B_{ijk}=v_{ijk}u_k^*,\qquad C_{ijk}=u_k w_{ijk},
$$
where the columns $v_{ijk}$ of length $n$ and rows $w_{ijk}$ of length $m$ vary freely near $e_j,e_i^*$. For each $k$ the products $v_{ijk}\otimes w_{ijk}$ form a basis, so there are unique first factors with
$$
\sum_{i,j} A_{ijk}\otimes v_{ijk}\otimes w_{ijk}
=\sum_{i,j} E_{ij}\otimes e_j\otimes e_i^*.
$$
This gives (1) by $\sum_k u_k u_k^*=I$. Recover the lines from the images of the third factors and then the rows and columns by contraction. These recoveries are regular in the indicated chart. The resulting smooth germ has dimension $d$ and tangent space $L_c$ given by all $c$ tables constant. Indeed the corresponding variations come only from the $u_k$ and are constant, and the dimensions agree. The construction works over both fields. A real semialgebraic germ has dimension at most that of its complexification, so the complex upper bound suffices.

The cyclic versions give $L_a,L_b$ with codimensions $m(m-1)(np-1)$ and $n(n-1)(mp-1)$. Among these three codimensions the minimum is $h$, attained exactly for occurrences of the smallest size. For example the difference between the first and third is $(m-p)(mnp-m-p+1)$.

## 3. A binary restriction lemma

Take two labels from each set. There are six tables modulo constants, two per family, of dimension three each. The eight equations are indexed by the vertices of a cube, with a sign per family specifying which ordered pair to use. A table is used on a face. On its face the four forms are the two horizontal and two vertical edge differences of a square, up to signs. Any three are independent. Each equation uses one of each kind, meeting at a corner. As the other two signs vary we see all four corners, with adjacent vertices of the face giving adjacent corners. A particular zero difference kills one product on an edge of the cube. For example $H_a$ fixes the signs of $\alpha,\beta$ and $V_a$ fixes those of $\alpha,\gamma$. For each cube edge there is exactly one form of each product supported on it, from distinct tables.

**Lemma.** The binary zero set has codimension six. A product of six linear subspaces in it of codimension six must set both tables of one family to zero and leave the others free.

To prove the product assertion, let $z$ count the identically zero differences on a table subspace of codimension $b$, and $u$ count the corners where the two differences are nonzero proportional forms on that subspace. We have
$$
z+u/3\le 4b/3
$$
strictly for $b=1,2$. For $b=0,3$ this is immediate. For $b=1$ either one difference is zero and no remaining corner proportional, or no difference vanishes and at most two corners are proportional. Indeed two adjacent proportional corners would make three independent original forms have span of dimension one after restriction to a hyperplane. For $b=2$ at most two differences are zero, with at most $4,2,1$ surviving corners for $z=0,1,2$ respectively.

Call a vertex active if both products are nonzero as polynomials on the product of subspaces. Every inactive vertex requires two zero incidences, so there are at most $\sum z$ inactive vertices. At an active vertex the two nonzero decomposable products must be proportional factor by factor, so there are at most $\sum u/3$ active vertices. Thus codimension six forces equality throughout. Two tables vanish and the rest are free. Their faces must cover the cube, so they are opposite.

For general components work at a generic point, counting transcendence degrees over $\mathbb C$. Call a vertex active if both products are nonzero there. Specify the zero differences in each table. Their linear cost is $\min(z,3)$ per table, with $z\in\{0,1,2,4\}$. Write $b$ for the total cost. Only $b<6$ needs a further bound. A table with $z=0$ will be called clean.

We count additional independent conditions by eliminating tables in order. At an active vertex the ratio $H/V$ in the eliminated table is determined by the other two. One such ratio costs one dimension on a table with at most one zero, since any three original differences are independent. Two adjacent active vertices cost two on a clean table, since the two ratios use one common form and two further independent forms. These costs add when later constraints avoid previously eliminated tables. Indeed over the field generated by all remaining tables each step imposes that many independent linear equations on its table after the stated zeros.

* If $b=0$, eliminate $a_+$ using two adjacent vertices, then $b_+$ using the two vertices with $a_-$, then $a_-$ using the two with $b_-$. This costs six.
* If there is one zero table, its face is inactive. At $b=3$ the opposite face is active and the two tables of a different family each cost two by adjacent vertices on it. At $b=4$ a single further zero cannot occur, since it hits the opposite face at least once with no zero in the other product there. At $b=5$ at least two vertices of that face stay active, since each further zero covers at most two vertices and an inactive vertex needs two hits. At an active vertex at least one table is clean, giving the needed extra cost.
* Otherwise no table vanishes. The inactive vertices form the same union of edges from zeros of the first product as from zeros of the second. Within each product the edges are distinct. Thus $b=1,3$ are impossible. For $b=2$ exactly one edge is inactive. Its two zero forms are from different families. Each table of the third family has three active vertices, giving a cost of two apiece.
* For $b=4,5$ with no zero table at least four vertices are active, since one product has at most two zero forms. For $b=4$ at least two tables are clean. If either has adjacent active vertices we gain two. Otherwise neither clean face can be disjoint from the active vertices, since that would make the opposite face fully active and every other face contain adjacent active vertices. The active sets of two clean faces cannot coincide either. Opposite faces are disjoint, and for intersecting faces a common active set without adjacent vertices has size at most one, with only two vertices outside both faces. Thus one can eliminate a clean table at an active vertex and the other at a vertex avoiding the first, gaining two.
* For $b=5$ without a zero table, at most two tables have two zero forms. In fact two additional conditions are available. At each active vertex record the set of participating tables with at most one zero. These sets are nonempty and cannot all agree. If they agreed, each sign would be fixed except possibly in a family with both tables having two zeros, allowing at most two active vertices. Use a table from one set absent from another, then a table from the latter set.

This proves the bound in every case. The construction setting one family to zero gives equality.


## 4. From binary restrictions to all sizes at least three

Suppose $p\ge3$. For a choice $R$ of two labels per set, restriction to the six binary tables modulo constants is a surjective linear map on $E$. Write $D_R\subset E^*$ for the range of its dual. We choose a Hermitian metric on $E^*$, orthogonal across tables, and let $P_R$ be the orthogonal projection onto $D_R$.

First consider a single $s$ by $t$ table, $s,t\ge3$. Its dual after discarding constants is the space of arrays of sum zero. Use the decomposition
$$
U_s\otimes L_t,\qquad L_s\otimes U_t,\qquad U_s\otimes U_t,
$$
where $U_s$ is the sum-zero space and $L_s$ the constant line. Independently scale the usual Hermitian metrics on the three summands. For a uniformly chosen two-by-two rectangle the average projection onto its sum-zero arrays is scalar on each summand. Indeed it commutes with all row and column permutations, and extending by zero on constants gives a matrix whose entries depend only on equality of row and column indices. Such matrices are linear combinations of tensor products of identity and all-ones matrices.

We can make the average projection equal to $3/(st-1)$ times the identity. For a fixed rectangle let $u,v$ be the differences of the chosen coordinate vectors in the two index sets, and $x,y$ the corresponding sums. Its dual space has orthogonal basis
$$
u\otimes y,\qquad x\otimes v,\qquad u\otimes v.
$$
Orthogonality holds separately in every summand. Only the first vector contributes to the trace on the first summand, by the fraction of its squared norm there. It has nonzero parts in both the first and third summands since $t>2$. Similarly only the second vector contributes to the second trace. Keeping the third metric fixed, adjust the first two independently to give traces $3(s-1)/(st-1)$ and $3(t-1)/(st-1)$, both strictly between zero and one. The remaining trace then gives the required scalar on the third summand too.

Apply this choice table by table. A given $a$ table occurs with probability $2/(m(m-1))$. Thus $\mathbb E P_R$ acts on it by
$$
\frac{6}{m(m-1)(np-1)},
$$
and similarly on the other families. In particular $\mathbb E P_R\le (6/h)I$.

Let $X$ be any irreducible component of the cubic locus in $E$. At a general smooth point let $W\subset E^*$ be the annihilator of its tangent space. For every $R$ the dimension of $W\cap D_R$ is at least six. Indeed the restricted tangent has dimension at most twelve by taking the smooth locus of the image closure, which lies in the binary locus. All restrictions can be considered simultaneously. With $P_W$ the orthogonal projection this gives
$$
6\le\mathbb E\,\dim(W\cap D_R)
\le\mathbb E\,\operatorname{tr}(P_W P_R)
\le (6/h)\dim W.
\tag{3}
$$
The middle inequality follows by extending an orthonormal basis of the intersection to one of $W$ and summing squared projection lengths. Thus $\operatorname{codim} X\ge h$.

### Equality in the projection bound

If equality holds, $W$ lies entirely in the families attaining the minimum codimension and is invariant under every $P_R$. Indeed equality in the trace comparison means that all basis vectors of $W$ orthogonal to $W\cap D_R$ project to zero.

For a fixed unordered pair in $I$, average $P_R$ multiplied by the indicator that this pair was chosen. If the $a$ family attains the minimum, the eigenspace for eigenvalue $6/h$ is exactly the two $a$ tables for this pair. It contains them by construction. For the converse, the projections omitted from the average have ranges spanning all other tables. For other $a$ pairs this follows by varying the rectangles. For each $b$ or $c$ table, differences in the $I$ direction along all edges except the specified pair suffice, since the remaining graph is connected. Differences along the other direction at any $I$ label are also available, since that label belongs to some allowed pair. These differences span the sum-zero space. Hence any eigenvector with eigenvalue $6/h$ must be orthogonal to every other table by the upper bound on the full average.

By spectral projection, $W$ therefore splits over unordered pairs in all minimum families. The tangent space splits over all unordered pairs as well. Consequently $X$ is the product of the closures of its projections onto the separate pairs. Indeed the projection dimensions add up to $\dim X$ by generic differential rank in characteristic zero, and $X$ is a closed irreducible subset of the irreducible product of that dimension. The generic rank assertion follows also by taking a transcendence basis among the projected coordinates and using independence of their differentials in the function field.

Each equation uses only one orientation of each pair and is trilinear. Replacing every individual ordered table projection by its linear span and taking the full product thus preserves all the equations. The three involved pair projections can already be chosen independently, and one extends by linearity in each ordered table. By maximality $X$ equals this product of linear spaces.

Every binary restriction now gives a product of codimension exactly six by equality in (3). By the lemma it kills both tables of precisely one family and leaves the others free. For a fixed ordered table, rectangles sharing a whole edge must agree about whether the restriction vanishes or is full, since that edge difference cannot be simultaneously zero and free. All rectangles are connected by such steps, changing one row or one column at a time. Thus the decision depends only on the pair indexing that table, and is the same for its two orientations. Every triple of unordered pairs has exactly one vanishing pair. Varying one pair at a time shows the decision is constant within each family. Hence $X$ lies in one of $L_a,L_b,L_c$, and equality of dimensions gives that entire space.

## 5. Two sizes equal to two

Let $m\ge3$ and $n=p=2$. View the two $b$ and two $c$ tables as arrays of $m$ rows indexed by $i$, with two entries each. For $b$ interchange the displayed arguments to do this. Use the four within-row differences per row as coordinates, together with differences between rows at the first column of each table, taken relative to a chosen center row. Keep the $a$ tables modulo constants as before.

On an irreducible component of the cubic locus let $k_i$ be the transcendence degree of the four within-row differences at row $i$. It equals the number that are nonzero generically, since each comes from a different table and the locus admits independent nonzero scalar multiplication on each table. This connected torus preserves every component, and its orbit projects densely onto the nonzero coordinates of that row.

If some $k_i\ge2$, take it as center. For each other row $j$ apply the binary lemma on the pair $i,j$. These restrictions share only the four center coordinates in the indicated parametrization. Each contributes fourteen further coordinates whose transcendence degree over the center field is at most $12-k_i$. The unused $a$ tables may be bounded by their full dimensions. Thus the total codimension is at least
$$
(4-k_i)+(m-1)(2+k_i)\ \ge\ 4m-2=h.
\tag{4}
$$

If every $k_i\le1$, the within-row coordinates alone cost at least $3m$. If they all vanish the cost is $4m$. Otherwise choose a center with a nonzero within-row difference. For each other row use an equation involving this difference. For a $c$ difference choose $i'$ at the center in (2), so the coefficient of $H_a$ is that difference times a between-row $b$ difference. For a $b$ difference choose $i$ at the center and use the coefficient of $V_a$ instead. Over the field of all within-row values this is a nonzero polynomial in the remaining variables for this pair, since $H_a,V_a$ are independent and the between-row difference has a free coordinate with coefficient $\pm1$. These variable sets are disjoint for different other rows. The resulting codimension is at least $3m+(m-1)>h$.

### Equality in (4)

All $k_i\le2$, some center has $k_i=2$ and every binary restriction through that center has dimension twelve. We show each such restriction kills one of the $b,c$ families. On the two rows at least four within-row differences vanish. Let $B$ denote the total linear cost of zeros as in the binary lemma. If $B=6$, equality means the restriction closure fills the product of subspaces defined by its zeros. The product assertion gives the conclusion. If $B>6$ equality is impossible.

Suppose first there is a zero table and $B<6$. It must be a $b$ or $c$ table since otherwise the four within-row zeros cost at least four more. Its two within-row zeros leave two more required, so $B=5$ and there is just one additional within-row zero at each row. Say the zero table is in the $b$ family. On the opposite face, a further $b$ zero kills the second product on two vertices, while a $c$ zero kills the first on one vertex. Two further $b$ zeros cannot cover the first product, two $c$ zeros cannot cover the second, and one of each gives different counts. The case with a zero $c$ table is symmetric.

With no zero table, cost five is excluded by the two extra conditions in the lemma. Cost four requires precisely four within-row zeros. Each $b$ zero fixes the first label $i$ in $\alpha=(i,i')$ and the sign of $\beta$, killing the second product for both $\gamma$ signs. Each $c$ zero fixes $i'$ and the sign of $\gamma$, killing the first for both $\beta$ signs. Thus on each face of fixed $\alpha$ the inactive vertices form both a union of whole rows and a union of whole columns of the sign square. One face is fully inactive and the other fully active. On the active face eliminate one $b$ table at one corner, costing one since it has only one zero. Then eliminate the clean $a$ table of that face using the two adjacent corners with the opposite $b$ sign. The cost is at least seven in total, a contradiction.

This proves the assertion for every restriction through the center. The killed family must agree across them since the two nonzero center differences belong to the other family. Hence the entire killed family is constant on its grids, and dimension gives $X=L_b$ or $L_c$.


## 6. Just one size equal to two

Let $m,n\ge3$ and $p=2$. Stratify the two $c$ tables by equality of entries, with $t_\gamma$ distinct values in table $\gamma$. Use ordinary tables here, retaining their constants. Put
$$
s=\sum_\gamma (t_\gamma-1),\qquad
T=\sum_{\gamma:\ t_\gamma>1} t_\gamma.
$$
Before imposing the cubics the stratum has dimension $d+s$, with rescalings included. Write $D_H$ for the total number of directed unequal pairs within rows of the two $c$ tables, and $D_V$ for the corresponding column count. Then
$$
\frac{D_H}{n-1}+\frac{D_V}{m-1}\ge 2T.
$$
Indeed each nonempty proper class sends at least $n-1$ edges out of itself in any partially occupied row, and at least $m-1$ in any partially occupied column. If one kind is absent, every line of the other kind is partially occupied.

Fix the $c$ values. The codimension of (2) in the remaining coordinates is at least
$$
\frac{3(m-1)}{2m}\frac{D_H}{n-1}.
\tag{5}
$$
For each target $j'$ choose two different sources $j\ne j'$, giving two $\beta$ pairs. Assign them the two distinct orientations $\gamma_\beta$ in $K$, and choose two distinct labels $s_\beta$ in $I$, with a third label $s_*$ common to these two choices. Make such choices separately for each target. Select the following equations before looking at the $c$ values.

* For each chosen $\beta$ take all $\alpha=(s_\beta,i')$ with $i'\ne s_\beta$ and the orientation opposite $\gamma_\beta$.
* For every $i'\ne s_*$ take $\alpha=(s_*,i')$ and one of the two $\beta$ with $s_\beta\ne i'$, using $\gamma_\beta$.

There are $3(m-1)$ choices per target. Retain only those with $H_c\ne0$. Give $b_\beta(k,i)$ weight zero for $i=s_\beta$, one for $i=s_*$ and two otherwise. All unused tables and all $a$ entries have weight zero. The weight at $i'$ exceeds that at $i$ in every retained equation, so its highest weight part is
$$
H_c\, [a_\alpha(j',k')-a_\alpha(j',k)]\, b_\beta(k',i').
$$
The bracketed forms are independent since no pair $(\alpha,j')$ repeats. The last factors are distinct variables since the second rule uses the terminal label reserved by the first. After taking the independent forms as coordinates these products are leading monomials up to scalars for a degree order refined by weight and then a monomial order. They use disjoint pairs of variables. Their ideal has codimension the number retained, and the full initial ideal contains it. Preservation of the Hilbert function under initial ideals gives the same lower bound for the equations.

Average the selection over permutations of the three label sets. Each ordered triple is chosen with probability
$$
\frac{3n(m-1)}{2m(m-1)n(n-1)}.
$$
There are $(m-1)D_H$ triples with $H_c\ne0$, so the expected count retained proves (5). Exchanging $I,J$, transposing the arguments of the three families, exchanging $a,b$ and reversing the ordered pairs interchanges the two products up to sign. This gives the corresponding bound with $n,m,D_V$. Both prefactors are at least one. The mean of the bounds is therefore at least $T$.

For $s>0$ the solutions in this stratum have dimension at most $d+s-T<d$. There are finitely many patterns and the remaining stratum is exactly $L_c$. This settles the last cubic case.

## 7. From the cubics to the analytic components

Restoring all free coordinates, $Z$ has dimension $d$ by the preceding bounds and §2. This proves the formula for (1). For $p\ge2$ and $m\ge3$ every dimension-$d$ component of $Z$ is one of the spaces $L$ constructed in §2 for a smallest size.

Fix such an $L$. Choose coordinates $(x,y)$ on the smooth ambient germ from §1, with $y$ the nonconstant coordinates in the corresponding family to first order, and $x$ along $L$. Subtract the graph of the smooth family of §2 to arrange that this family is exactly $y=0$, leaving linear parts unchanged. All residual equations vanish there and can be written
$$
f(x,y)=M(x,y)y
$$
where the entries of $M$ start in degree two and their quadratic parts form a matrix $M_2(x)$ independent of $y$. Indeed the cubics are linear in $y$, and the higher terms can be factored by integrating their $y$ derivatives along the segment from zero to $y$.

The matrix $M_2$ has generic column rank $h$, since otherwise the cubic locus $M_2(x)y=0$ would have dimension at least $d+1$ by projection onto $x$. A corresponding maximal minor of $M$ has leading part a nonzero polynomial on $L$. Every local irreducible component not contained in the smooth family has $y\ne0$ on a dense open. Hence that minor vanishes on the component and its leading part vanishes on its tangent cone. In particular that cone cannot contain $L$.

An irreducible component of dimension $d$ distinct from all the constructed families would therefore have a tangent cone of dimension $d$ inside $Z$ containing none of its dimension-$d$ components, which is impossible. The families themselves are components by their dimension, and their distinct tangent spaces distinguish them.

