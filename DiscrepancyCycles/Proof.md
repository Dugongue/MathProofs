# A sharp degree threshold for discrepancy inequalities on anchored triples

Let $G$ be a finite simple graph. Add one label $D$ called the anchor. Observe the nonempty subsets of
$$
 \{D,i,j\}\quad(ij\in E(G)),\qquad
 \{D,i\}\quad(i\in V(G)),
$$
and always observe $D$. A rank profile records $r(B)=\dim\sum_{i\in B}U_i$ on these sets for a family of subspaces in a common finite-dimensional vector space. We use $D$ also for the anchor subspace. A discrepancy profile replaces subspaces by coordinate blocks and takes the log discrepancies of the restrictions of a single divisor, as specified in Section 4. Block sizes are positive and variable.

**Theorem.** The following assertions concern homogeneous linear inequalities with rational input coefficients.

1. If each edge of $G$ lies in at most one simple cycle, the rank profiles over any infinite field are precisely the projections of the nonnegative **integer** solutions of a polynomial-size homogeneous linear system. The same system over the reals projects to the closed rank cone over **every** field.
2. On these graphs, validity on all rank profiles and validity on all discrepancy profiles in characteristic zero are polynomial-time decidable, even for unbalanced coefficients. The graph can be part of the input.
3. For any prescribed girth bound there is a **fixed bipartite** graph of maximum degree three and at least that girth where both validity problems are co-r.e. complete, already for balanced integer coefficients. The discrepancy claim here uses an algebraically closed field of characteristic zero. If one tests only monomial divisors of weights one and two after arbitrary linear changes, the same hardness and the balanced polynomial-time result hold over any algebraically closed field.

Balance means the coefficient sum over sets containing each given label is zero. The degree bound counts neighbors in $G$, excluding the anchor. Thus maximum degree two always permits the algorithm. The cone of a collection means its closed conical hull.

Fritz and Chaves [classify the entropic inequalities on a cycle of pair marginals](https://arxiv.org/abs/1112.4788). Here we must realize each edge simultaneously before and after quotienting by a common subspace, retaining the mixed triple data. The extra compatibility condition comes from a sum of rectangular matrices around the cycle. The hardness argument uses [Chen's Corollary 7 on linear rank inequalities](https://arxiv.org/abs/2612.24918).

## 1. A linear system on a cycle

Take a cycle of length $n\ge3$, oriented cyclically. Write $ij$ for the set of labels $i,j$ in a rank argument. Put
$$
\begin{aligned}
d&=r(D),&
x_i&=r(i)+d-r(Di),&
y_i&=r(Di)-d,\\
p_e&=r(Di)+r(Dj)-d-r(Dij),&
j_e&=r(i)+r(j)-r(ij) &&(e=i\to j).
\end{aligned}
$$
Use an auxiliary variable $x_e$ per edge and set
$$
 s_e=x_i+x_j-x_e,\qquad a_e=x_e+p_e-j_e .
$$
All variables and displayed rank parameters are nonnegative.

For each nonempty cyclic interval $I$ of vertices, including the full set $V$ once, use two multiplicities $m_I^X,m_I^Y$. Require
$$
 \sum_{I\ni i}(m_I^X,m_I^Y)=(x_i,y_i),\qquad
 \sum_{I\supseteq\{i,j\}}(m_I^X,m_I^Y)=(x_e,p_e).
$$
Set $y=m_V^Y$. Introduce $s$ and one $k_e$ per edge. Impose
$$
\begin{aligned}
 s_e&\le s\le d,\qquad s\le\sum_I m_I^X,\\
 a_e&\le\min(p_e,d-s_e),\\
 k_e&\le\min(a_e,y,d-s),\\
 a_e-k_e&\le(p_e-y)+(s-s_e),\\
 k_e&\le\sum_{f\ne e} k_f .
\end{aligned}
\tag{1}
$$
Each minimum abbreviates separate linear inequalities.

For example, suppose $D$ and the $U_i$ are lines, the $U_i$ disjoint from $D$, with all their images equal modulo $D$. Then $s=0$, $p_e=y=1$, and $k_e=a_e=1-j_e$. The last inequality excludes having just one unequal adjacent pair, although the edge data individually allow this.

## 2. Necessity

Split the ambient space as the direct sum of $D$ and a copy of the quotient. Write
$$
 X_i=U_i\cap D,\qquad Y_i=(U_i+D)/D,\qquad
 U_i=\{(x+f_i(u),u)\mid x\in X_i,\ u\in Y_i\}
$$
using linear lifts $f_i$ to $D$. The dimensions of $X_i,Y_i$ are $x_i,y_i$. Set $x_e=\dim(X_i\cap X_j)$, so $s_e=\dim(X_i+X_j)$. Also $p_e=\dim(Y_i\cap Y_j)$ and $j_e=\dim(U_i\cap U_j)$. The map
$$
 R_e\colon Y_i\cap Y_j\longrightarrow D/(X_i+X_j),\qquad
 u\longmapsto f_j(u)-f_i(u)\bmod (X_i+X_j)
$$
has rank $a_e$. Indeed the image of $U_i\cap U_j$ in the quotient by $D$ is its kernel, with fiber dimension $x_e$.

We verify the interval equations by a construction valid for any family $L_i$ on a cycle. Write $L_I=\bigcap_{i\in I}L_i$. Set $W_V=L_V$. For each proper interval $I$, let $W_I$ complement $L_{I^-}+L_{I^+}$ in $L_I$, where $I^-,I^+$ adjoin one vertex on the left and right respectively. They may both be $V$. Expanding downwards in interval length shows that $L_I$ is spanned by $W_J$ for $J\supseteq I$.

For a fixed vertex $i$, this spanning sum for $L_i$ is direct. Index the proper intervals through $i$ by their extents $b,c\ge0$ on either side, with $b+c\le n-2$. Write $g(b,c)=\dim L_I-\dim L_V$ there, extending by zero on the rest of the nonnegative quadrant. Since the intersection of the two extension spaces is the intersection on the union of the two extensions, one has
$$
 \dim W_I=g(b,c)-g(b+1,c)-g(b,c+1)+g(b+1,c+1).
$$
Summing gives $g(0,0)$, as required after adjoining $W_V$. This also proves directness on each edge, whose summands form a subfamily of those at either endpoint. There can be dependencies in the global sum.

Apply the construction to $X$ and $Y$, taking dimensions as multiplicities. Put $S=\sum X_i$ of dimension $s$ and $Y_*=\bigcap Y_i$ of dimension $y$. The global spanning bound gives $s\le\sum m_I^X$. Restrict $R_e$ to $Y_*$ and project to $D/S$, calling the resulting map $C_e$ and its rank $k_e$. The domain restriction loses at most $p_e-y$ in rank and the projection loses at most $s-s_e$. Moreover $\sum_e C_e=0$ by telescoping the differences. This proves all of (1).

## 3. Realization and gluing

Suppose now that we have an integer solution and an infinite field. First use independent summands of dimensions $m_I^X$ to form model spaces at the vertices by summing the summands through each vertex. Map the entire direct sum onto a space $S$ of dimension $s$ by a map injective on each adjacent sum. This is possible since each such sum has dimension $s_e\le s$, and the simultaneous conditions, including surjectivity, are finitely many nonempty open rank conditions on an affine matrix space. Their intersection has a rational point over the infinite field by the nonvanishing of a product of nonzero minors. Embed $S$ in a space $D$ of dimension $d$ and take the resulting images as $X_i$. They have the required individual and adjacent dimensions. Construct $Y_i$ by the same interval sums with multiplicities $m_I^Y$, keeping all summands independent. Then $Y_*$ is exactly the full interval summand.

Choose maps $C_e:Y_*\to D/S$ of ranks $k_e$ summing to zero. For $K=\max k_e=0$ take zero maps. Otherwise assign all $K$ diagonal positions in a common $K$ by $K$ corner to one maximal edge. Assign the remaining edges successive runs of $k_e$ positions in one continuous cyclic traversal, wrapping as needed. These runs together cover every position by (1), and no individual run repeats a position. At each position choose nonzero entries for its assigned edges summing to zero. This is possible for two or more entries over an infinite field, by choosing all but the last with nonzero sum. Set the other entries to zero.

Each $C_e$ extends to an $R_e$ as above of rank $a_e$, in the sense of restriction followed by projection. In bases adapted separately on each edge, the prescribed $(d-s)$ by $y$ corner is a rank $k_e$ identity block padded with zeros. Reserve its pivot rows and columns. The remaining rows have sizes $r_0=d-s-k_e,\ r_1=s-s_e$, the columns $c_0=y-k_e,\ c_1=p_e-y$. The $r_0$ by $c_0$ corner must stay zero. By (1) the number $\ell=a_e-k_e$ of extra pivots needed satisfies
$$
 0\le\ell\le\min(r_0+r_1,c_0+c_1,r_1+c_1).
$$
Put $\max(0,\ell-r_1)$ pivots in the first group of rows using distinct last-group columns, then the rest in the last group of rows using any unused columns. Use distinct rows throughout and zero all remaining unspecified entries.

Lift the $R_e$ arbitrarily to maps $\Delta_e$ into $D$. On $Y_*$ their sum lands in $S$. Using a linear section of $\bigoplus_i X_i\to S$, decompose this sum into maps into the $X_i$. Subtract the $i$-th map on the edge leaving $i$, extending by zero on the other interval summands. This preserves $R_e$ and makes $\sum_e\Delta_e$ zero on $Y_*$. Hence the differences $f_j-f_i=\Delta_e$ can be integrated around the cycle on that summand by successively adding them from an initial zero map. On every proper interval summand the induced graph is a path, so integrate along that path without any consistency requirement. These choices define the $f_i$ by direct sum, since every edge domain is exactly the sum of the corresponding interval summands. Forming $U_i$ as in Section 2 now gives all ranks, including $r(ij)$ by the kernel calculation and $r(Dij)$ by the projected intersection dimension.

A single edge or singleton vertex can be padded to a triangle with zero spaces, setting every new rank equal to the old rank after deleting dummy labels, with empty rank zero. In a graph where no edge belongs to two cycles, the blocks are single edges and cycles, besides isolated vertices. Glue along the block-cut forest. Indeed a new block meets a previously attached connected part in just one articulation vertex $i$. The configurations $(D,U_i)$ on both sides are isomorphic on their spans since their dimensions and intersection dimension agree. Identify these spans in the direct sum of the two ambient spaces by quotienting by the graph of the negative isomorphism. Both ambient spaces inject into the result. Different components need only share $D$. For the empty graph $d\ge0$ suffices.

The resulting linear system has polynomial size since a cycle has quadratically many intervals. Its real projection is rational polyhedral, hence closed, and generated by projections of integer solutions by clearing denominators on rational generators. For a finite field, realize any such solution over its algebraic closure. The finitely many matrix entries are defined over a finite extension and restriction of scalars multiplies every rank by its degree. This proves the cone statement and gives polynomial-time validity by linear programming.

## 4. Transfer to log discrepancies

Work over an algebraically closed field. On affine space with coordinate blocks of sizes $b_i>0$, take the normalized valuation of a prime divisor centered at the origin. For each observed set $B$, restrict to the function field of the corresponding coordinate projection. Denote its log discrepancy by $A(B)$, multiplying by the ramification index to retain the original scale. Write $b(B)=\sum_{i\in B} b_i$.

In characteristic zero the discrepancy cone on a graph as in part 1 of the theorem is exactly the set
$$
 A(B)=\sum_{i\in B}m_i+\sum_{i\in B}r(i)-r(B),\qquad m_i\ge0,
 \tag{2}
$$
where $r$ ranges over the closed rank cone. Here is a proof of the required valuation and realization facts.

Every nonempty restriction has positive values on its coordinates and has residue transcendence degree $b(B)-1$. Indeed the omitted coordinates can increase residue transcendence degree by at most their number, since lifts of algebraically independent residues over the smaller residue field are independent over the smaller function field by dividing a relation by a coefficient of least value and reducing. For the reverse bound, independent residue lifts together with a uniformizer of the restricted ring are algebraically independent by the same least-order argument. Normalize the affine model on these lifts and uniformizer in the finite function field extension. The restricted valuation dominates a discrete valuation ring over the generic point of the uniformizer divisor and hence has that valuation ring. Original coordinates are regular near this generic point, and closing the graph in a compactification gives a model over the coordinate space.

Use a logarithmic differential basis at the full divisor consisting of $dt/t$ for a uniformizer and differentials of residue transcendence basis lifts. Such a basis exists on the smooth locus near the generic point. The coordinate volume has order equal to the log discrepancy in this lattice, since replacing $dt$ by $dt/t$ adds one. For every projection its own logarithmic basis wedge remains primitive upstairs. Indeed its parameter is a unit times $t^e$, with $e$ nonzero in characteristic zero. Thus the corresponding logarithmic differential has coefficient $e$ on $dt/t$ modulo $t$, and the other basis differentials remain independent on the residue field by separability. Consequently the minimum order of the maximal minors of the selected coordinate differential columns is $A(B)$.

Complete the valuation ring as $K[[t]]$ with residue field $K$ by the equicharacteristic coefficient field theorem. Choose $N$ above all Smith orders of the finitely many selected column matrices. The images of the individual blocks modulo $t^N$, taken as $K$-spaces, have rank vector
$$
 r(B)=N b(B)-A(B),
$$
since each Smith entry of order $a$ contributes $N-a$. This rank pattern descends to the original field by algebraic closedness applied to the finite system of minor conditions. The coordinate differentials are integral in the logarithmic lattice, so $A(i)\ge0$. This gives (2) with $m_i=A(i)$, in fact on any graph.

For the converse, a positive integral monomial order has scaled discrepancy the sum of its weights. Divide the weight column by the gcd, complete to a unimodular matrix and use its rows as exponents of a birational monomial substitution with the first variable a parameter and the others units. Equal-weight monomials have distinct remaining exponent vectors, and the determinant on logarithmic volume is a unit. This proves the assertion including the scale. An order with one weight growing and the rest one gives the corresponding modular ray in the limit after rescaling, allowing an extra unit-weight coordinate.

Realize $r$ by spaces $U_i$ and use coordinate linear forms in each block mapping isomorphically to $U_i$, plus one extra form mapped to a new private independent direction per block. In the combined linear map let $H$ be the kernel. In an adapted basis put weight $M+1$ on $H$ and one on a complement, for a positive integer $M$. The order is primitive. On any selection choose a basis beginning with a basis of its intersection with $H$. Its initial forms are algebraically independent since the remaining forms have independent weight-one parts. The restriction is therefore monomial, and
$$
 A(B)=b(B)+M\left(\sum_{i\in B}r(i)-r(B)\right).
$$
Divide by $M$ and pass to the limit to obtain the other summand of (2). The right side of (2) is closed for the graphs in part 1 by polyhedrality, so this proves the formula and the polynomial-time assertion.

On any graph a balanced form evaluated on discrepancies thus tests the negative of that form on ranks, with $M=1$ already sufficient for the converse. For the restricted family of orders with weights one and two this equivalence is characteristic-free. Indeed for any such order quotient the space of linear forms by its high-weight subspace. With $r$ the ranks of the block images, the same adapted-basis argument gives $A(B)=2b(B)-r(B)$.

## 5. Hardness at degree three

We reduce arbitrary rank validity on a fixed number of labels to balanced validity in the claimed graphs. For subspaces $U,V$ use the distance
$$
 \rho(U,V)=2\dim(U+V)-\dim U-\dim V .
$$
It equals the sum of the two codimensions of the intersection. Moving along a chain of inclusions and reverse inclusions costs the sum of dimension changes in absolute value. Any such chain costs at least $\rho$, since replacing one space by an extension of codimension $h$ changes the displayed expression by at most $h$. Passing through $U+V$ attains the bound. Hence this is a metric and adjoining a common summand is nonexpansive, as it can only shorten steps of a chain.

At a vertex $i$ store the space $X_i=U_i\cap D$. Its dimension $x_i$ is a balanced form. On each edge use the balanced forms $p_e,j_e$ of Section 1 and put
$$
 t_e=j_e-p_e,\qquad
 q_e=x_i+x_j-t_e,\qquad
 \delta_e=x_i+x_j-2t_e .
$$
Projection modulo $D$ maps $U_i\cap U_j$ into a space of dimension $p_e$ with kernel $X_i\cap X_j$. Thus $t_e$ underestimates $\dim(X_i\cap X_j)$ by between zero and $p_e$. In particular $q_e$ overestimates $\dim(X_i+X_j)$ by at most $p_e$, and $\delta_e\ge\rho(X_i,X_j)$.

For each nonempty subset $B$ of the source labels introduce a name $W_B$. For $|B|\ge2$ use the equation
$$
 W_B=W_{B\setminus\{b\}}+W_{\{b\}},\qquad b=\max B .
$$
For each equation $W=U+V$ put three query edges in the graph, one for each pair $(U,W),(V,W),(U,V)$, always giving each endpoint a fresh vertex bearing its name. Link the occurrences of each name in a path, using fresh internal vertices of that same name between successive occurrences. Use a single isolated vertex for any otherwise absent name. Choose opposite colors on each query edge first, then choose each connecting path length at least the prescribed girth and at least two, with the parity matching its endpoint colors. This gives a simple bipartite graph of maximum degree at most three. Each cycle must use a whole connecting path since the queries form a matching. With sufficiently many source labels a name has at least three occurrences, giving degree three.

For each name use one occurrence as representative, writing the same letter for its stored subspace. Put
$$
 T=\sum_{\text{queries } e}p_e+\sum_{\text{link edges } e}\delta_e.
$$
Every occurrence stores a space within $T$ of its representative. Consequently the corresponding query estimate $q(U,V)$ differs from $\dim(U+V)$ by at most $3T$, by nonexpansion and the dimension bound on distance. For an equation put
$$
 E=2q(U,W)+2q(V,W)-q(U,V)-3\dim W+15T .
$$
It bounds $\rho(W,U+V)$ from above. Indeed replacing queries by exact sums costs at most $15T$ in total, and
$$
 \dim(U+V+W)\le\dim(U+W)+\dim(V+W)-\dim W .
$$
Hence $P=T+\sum E$ is nonnegative. For every $B$ the distance from $W_B$ to the sum of its singleton representatives is at most $P$. Follow the nested chain deleting the largest label at each step, using nonexpansion and charging each equation at most once.

Given the source inequality $\sum_B c_B r(B)\ge0$, test the single balanced inequality
$$
 \sum_B c_B\dim W_B+\left(\sum_B |c_B|\right)P\ge0 .
$$
If the source is valid, apply it to the singleton representatives and use the distance bound. Conversely, from any source realization take $D$ equal to the entire source ambient space and give each occurrence the actual sum specified by its name. Then $P=0$ and the test recovers the exact source value.

Chen's Corollary 7 gives co-r.e. hardness with sufficiently many fixed source labels over each fixed field. Nonvalidity over an algebraically closed field is enumerable by enumerating dimensions and matrices over the algebraic closure of the prime field, since finite rank conditions descend there. More generally, the fixed-field upper bound for rank validity follows directly from the same corollary. Section 4 now gives the two discrepancy assertions by negating the balanced coefficients. This completes the proof.
