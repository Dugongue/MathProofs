# Quantitative stability of the Lens tractable face

The three Lens coordinates for block rank one bound the distance to block rank one. For colored bipartite homomorphism problems the edit-distance exponent is exactly one third. For the fibrewise homotopy Lens these coordinates have an explicit finite-precision threshold for detecting a Mal'cev operation.

## The observed deficiency

Let $M$ be finite and nonnegative, with positive row masses $\alpha_a$ and column masses $\beta_b$. In a rectangle with rows $a,u$ and columns $b,v$, put $x=M_{ab}$, $y=M_{uv}$, $z=M_{av}$, $w=M_{ub}$. The Lens deficiency is
$$
D(M)=\sum_{a,u,b,v}\alpha_a\alpha_u\beta_b\beta_v\,xzw(xy-zw)^2.
$$
When $M$ is a doubly marked extension kernel, its three observation coordinates are the gluing counts for $3211,2122,1033$, with coefficients $1,-2,1$. The gluing uses four marked values and copies of the same probe. The identity is $xzw(xy-zw)^2=x^3y^2zw-2x^2yz^2w^2+xz^3w^3$. A matrix is block rank one if permuting each side produces disjoint rectangular positive rank-one blocks and zero rows and columns. Deficiency zero says that three positive corners force the fourth to be positive. This makes each nontrivial support component complete bipartite. Inside any such component the same identities express the matrix as a rank-one product using a fixed positive pivot. [Existing tractable-face criterion](https://github.com/Dugongue/MathProofs/blob/main/ProblemClassesOverACommonDomain/TractableRegions.md)

## Weighted repair from three coordinates

Assume the matrix has a positive entry. Let $r,c$ bound below the masses of all nonempty row and column neighborhoods, respectively. Suppose all positive entries lie in $[\lambda,\Lambda]$ with $\lambda>0$. There is a nonnegative block-rank-one matrix $M'$ with
$$
\sum_{a,b}\alpha_a\beta_b|M_{ab}-M'_{ab}|^2
\le\frac{D(M)}{rc}\left(\frac{2\Lambda}{\lambda^6}+\frac{1}{\lambda^5}\right).
\tag{1}
$$
For nonnegative integral $M$, some block-rank-one $M'$ differs from $M$ in entry mass at most $3D(M)/(rc)$. Entry $(a,b)$ has mass $\alpha_a\beta_b$. The construction gives rational output for integral input and binary output for binary input.

The proof transfers the first-neighbor step of the sharp Turán stability argument to Lens rectangles. Draw independent exponential clocks on rows, with rates $\alpha_a$. For a nonzero column $b$, let $l(b)$ be the first row in its support $N(b)$. For each nonzero row $a$, draw a neighboring column $v$ with probability $\beta_v/\beta(N(a))$ and give $a$ the label $l(v)$. Set $M'_{ab}=0$ for different labels and at isolated vertices. If the labels agree at $u$, set
$$
M'_{ab}=M_{av}M_{ub}/M_{uv}.
\tag{2}
$$
The factors split by row and column inside each block. [Sharp-order Turán stability](https://github.com/Dugongue/MathProofs/blob/main/CombinatorialProofTransfers/TuranMomentStability.md) · [Broder on the minwise identity](https://www.cs.princeton.edu/courses/archive/spring05/cos598E/bib/broder98minwise.pdf)

Fix $a,b,v$. The first row in $N(b)\cup N(v)$ is $u$ with probability $\alpha_u/\alpha(N(b)\cup N(v))$. This follows by integrating its exponential density against the survival probabilities of the other clocks. Equal labels occur exactly when $u$ belongs to both neighborhoods. The draw of $v$ and the first-row event have denominators at least $r$ and $c$. Zero columns need no edits.

**Equal labels.** Use the rectangle with $x=M_{uv}$, $z=M_{ub}$, $w=M_{av}$, $y=M_{ab}$. Its deficiency term is $x^3zw(y-zw/x)^2$. Thus a squared error multiplied by $\lambda^5$ costs at most its rectangle term. The correspondence to the chosen rectangle is injective in $(a,b,v,u)$. Summing expected costs gives at most $D(M)/(rc\lambda^5)$. For integral input, any nonzero error instead costs one in Hamming distance and has deficiency term at least one, giving bound $D(M)/(rc)$.

**Unequal labels.** Only an originally positive entry contributes. If $u\in N(b)\setminus N(v)$, take $x=M_{ab}$, $z=M_{av}$, $w=M_{ub}$, $y=0$. The term is $xz^3w^3\ge\lambda^6 M_{ab}$. If $u\in N(v)\setminus N(b)$, interchange $b,v$. Then $M_{ab}$ is $z$, and the same inequality uses $z^3\ge\lambda^2z$. Each missing-corner rectangle is charged at most twice, once for each choice of the deleted edge in its common row. Since $M_{ab}^2\le\Lambda M_{ab}$, this part costs at most $2\Lambda D(M)/(rc\lambda^6)$. For integral input each charged term is at least one, giving Hamming cost at most $2D(M)/(rc)$. Adding the two expectations proves the bounds.

For rational data the construction is deterministic in polynomial time by conditional expectation. Expose the priority order one position at a time while keeping the neighboring-column draws random. If a prefix meets a neighborhood union, its first element there is fixed. Otherwise the first remaining element in that union still has probability proportional to its original rate. The conditional expected costs use the same finite rectangle sums with this first-element formula. Choose the next row without increasing expectation. After fixing the order, choose a least-cost neighboring column separately for each row, and use (2).

## Sharp cube-root stability for the binary face

Normalize both mass lists to total one and take binary $M$. For any $t>0$, iteratively isolate a row or column of nonempty neighborhood mass less than $t$, deleting its remaining entries. Total deletion cost is at most $2t$, charged to the isolated vertices. Every remaining rectangle in the induced submatrix was already present, so its deficiency is at most $D(M)$. Apply the Hamming bound with $r=c=t$ to obtain cost at most $2t+3D(M)/t^2$. Choosing $t=(3D(M))^{1/3}$ for positive deficiency gives
$$
\operatorname{dist}_{\alpha,\beta}(M,\text{binary block rank one})\le 3(3D(M))^{1/3}.
\tag{3}
$$
Zero deficiency needs no repair. Rational data allow comparisons to the chosen threshold by comparing rational cubes. The Hamming argument gives the same estimate for integral $M$ with rational block-rank-one output. For positive entries in $[\lambda,\Lambda]$, (1) instead gives squared-error bound $2\Lambda^2t+(2\Lambda/\lambda^6+1/\lambda^5)D(M)/t^2$.

The exponent in (3) is optimal with uniform masses. Put $k$ disjoint diagonal copies of a four-vertex path with each of its vertices replaced by $s$ twins. Each side has $2ks$ vertices. A rectangle with three ones and one zero must lie in one such block, each of which contributes $s^4$ missing-corner terms. Hence $D(M)=1/(16k^3)$. Every selection of one twin of each vertex is a forbidden rectangle. An edited cell can remove at most $s^2$ of the given rectangles, and filling the missing quadrant per block attains this bound. The normalized edit distance is $1/(4k)$.

For the Lens of side-preserving homomorphisms into graphs with two named sides, $M$ is the single-edge probe kernel. For a union of bicliques with isolated vertices, each nontrivial connected input component chooses its image biclique and maps vertices independently on their prescribed sides. This gives a polynomial-time counting formula. The other phase follows from the fixed bipartite matrix partition-function dichotomy. Thus (3) bounds the edit distance to the entire binary tractable-template class using exactly the three old observations. The deficiency here counts bi-induced four-vertex paths. The result concerns the symmetric forbidden-corner condition in which both row orders and both column orders are allowed. [Bulatov and Grohe, nonnegative matrix dichotomy](https://doi.org/10.1016/j.tcs.2005.09.011) · [Alon, Fischer and Newman, testing bipartite graphs](https://doi.org/10.1137/050627915) · [Alon and Fox on induced paths in general graphs](https://doi.org/10.1017/S0963548314000765)

Equation (3) also gives a one-sided tester from at most $4\lceil81\varepsilon^{-3}\log 3\rceil$ entry queries under uniform sampling, with the same statement for available weighted row and column sampling. Query four entries from each independent ordered pair of rows and columns. A forbidden corner in the chosen orientation has probability $D(M)$, which is at least $\varepsilon^3/81$ when the normalized edit distance is at least $\varepsilon$. A block-rank-one binary matrix has no such corner.
## Balanced regular targets from a fourth moment

Let $A$ be an incidence matrix of a $d$-regular bipartite graph on $n$ vertices per side where $d\ge1$ divides $n$. Use unit masses. Summing $xzw$ gives $nd^3$ and summing $xyzw$ gives $\operatorname{tr}((AA^{\mathsf T})^2)$. Each edge serves as the $x$ corner in $d^2$ triples. A product of four entries counts a pair of common neighbors of an ordered pair of rows. Thus $D(A)=nd^3-\operatorname{tr}((AA^{\mathsf T})^2)$. The distance to the disjoint union of $n/d$ copies of $K_{d,d}$ is at most
$$
75\bigl(nd^3-\operatorname{tr}((AA^{\mathsf T})^2)\bigr)/d^2.
\tag{4}
$$
In particular the maximum fourth moment recognizes that target.

First repair to a union of bicliques using at most $E=3D(A)/d^2$ edits. Let $B$ be the sum of absolute deviations of its row and column degrees from $d$, so $B\le2E$. A $p\times q$ block contributes $B_i=p|q-d|+q|p-d|$. Set aside blocks with $p<d/2$ or $q<d/2$, and isolated vertices. For a set-aside block, $d(p+q)\le4B_i$. This follows from the low degrees on both sides when both sides are small, or by charging the larger side alone when exactly one side is small. Also $pq\le(d/2)(p+q)$. Reallocating such a block costs at most $pq+d(p+q)\le6B_i$. An isolated vertex costs at most $d$, its contribution to $B$.

For each of the remaining $m$ blocks, $d(|p-d|+|q-d|)\le2B_i$. Match as many as possible to the $n/d$ target blocks. For each match keep $\min(p,d)$ rows and $\min(q,d)$ columns there. Pool every other vertex and distribute the pools to fill all target places. For a matched block, at most $B_i$ original edges touch pooled vertices and at most $2B_i$ new edges can be charged to them. For an unmatched remaining block, $pq\le d^2+B_i$ by expanding $pq-d^2$ when one side exceeds $d$. Also $d(p+q)\le2d^2+2B_i$. Thus its cost is at most $3d^2+3B_i$. Summing the vertex-count discrepancies over both sides gives $2d^2|m-n/d|\le4B$, using the bounds on set-aside vertices and on size deviations of the $m$ retained blocks. The number of unmatched remaining blocks is at most $|m-n/d|$. The rounding cost is at most $6B+6B=12B$. The total is at most $25E$, proving (4).

For sharpness take two copies of $K_{d,d}$ with $d\ge2$. Remove one edge from each and insert the two edges that cross their endpoints. Degrees are preserved. A contributing unordered row pair consists of one switched row and one unswitched row. There are $4(d-1)$ such pairs, each contributing $2(d-1)$, since its contribution is $|N(a)\cap N(u)|\,|N(a)\mathbin{\triangle}N(u)|$. Thus $D=8(d-1)^2$. At least one edit is necessary because the graph contains a forbidden rectangle. This proves the necessity of the $d^{-2}$ scale.

## An explicit precision threshold for a fibrewise Mal'cev operation

Let $V\to B_0$ have connected $\pi$-finite fibres, with $\pi_j=0$ for $j\ge D_0$ and finite cell skeleta for the indicated probe. Let $Q_j$ bound above the order of $\pi_j$ in every fibre, and set $Q_j=1$ for $j\ge D_0$. Take the $D_0$-skeleton $X$ of $V\times_{B_0}V\times_{B_0}V$ with the two partial-diagonal marks $S,T$ of the fibrewise face theorem. Give them disjoint copies by attaching separate marking cylinders $S\times I,T\times I$ to $X$ and taking the $D_0$-skeleton again. Call the resulting probe $(W;S,T)$, with $S,T$ the disjoint far ends. The omitted higher cylinder cells have contractible spaces of lift extensions. Thus they leave the derived restriction to the far ends unchanged, and disjoint marks make the three gluing formulas exact.

For a finite relative complex $(U,L)$ over $B_0$, let $m_j(U,L)$ count its relative $j$-cells and set
$$
C(U,L)=\prod_{j\ge0}\prod_{\substack{i\ge1\\i\ \mathrm{odd}}} Q_{i+j}^{m_j(U,L)}.
$$
Put $C_S=C(S,\varnothing)$, $C_T=C(T,\varnothing)$ and $C_W=C(W,S\sqcup T)$. The actual three-coordinate deficiency $\mathcal D$ has the following gap: if there is no fibrewise Mal'cev operation, then
$$
\mathcal D\ge 1/(C_S^2C_T^2C_W^7).
\tag{5}
$$
Any certified upper estimate strictly below this threshold proves existence of the operation. Errors of at most $\eta$ in each of the three original gluing cardinalities give error at most $4\eta$ in $\mathcal D$. If $4\eta$ is less than half the threshold in (5), comparing the observed deficiency to half that threshold decides whether the operation exists. For a point base this gives an explicit precision threshold for an H-space structure. [Fibrewise face theorem](https://github.com/Dugongue/MathProofs/blob/main/ProblemClassesOverACommonDomain/TractableRegions.md) · [Gálvez-Carrillo, Kock and Tonks, homotopy linear algebra](https://arxiv.org/abs/1602.05082)

For the mass estimate, fix boundary lifts and a component of the extension space. Attach the relative cells one at a time. At an extendible restriction the homotopy fibre for a $j$-cell is equivalent to the $j$-fold loop space of the fibre over a point of its disk. This follows by fibre-homotopy trivialization over that disk and the mapping-space restriction to the boundary. For $j=0$ the fibre is the unrestricted point fibre. The long exact sequence shows that the order of each positive $\pi_i$ at a chosen extension grows by at most $Q_{i+j}$ per cell. Therefore the homotopy mass of a component is at least $1/C(U,L)$, from the odd homotopy groups in the denominator. Every nonzero kernel entry is a sum containing such a mass.

The two base component masses in each row and column are bounded below by $1/C_S$ and $1/C_T$. The three projections of the triple product give lifts in the three positive corners of the distinguished rectangle. The fourth corner asks for a lift projecting to $y$ on $(x,x,y)$ and to $x$ on $(x,y,y)$, up to homotopies over $B_0$. A lift on the $D_0$-skeleton extends over the whole product, because every higher cell has zero obstruction and contractible relative lift space. The same restriction equivalence extends the two identities from the skeleta of the diagonals. Without a Mal'cev operation that fourth corner is empty. The $xz^3w^3$ term has three positive factors each bounded below by $1/C_W$, and the outside weights contribute at least $1/(C_S^2C_T^2)$. This gives (5).

Conversely, a Mal'cev operation makes the support rectangular by applying it pointwise to the three lifts in any three-corner configuration. It also makes all nonempty restriction fibres equivalent. Given lifts $f,g$, the pointwise translation $h\mapsto t(h,f,g)$ gives a self-equivalence of the space of lifts and covers the same self-equivalence on the space of marked restrictions. On each connected fibre of $V\to B_0$ the map is homotopic to the identity by taking a path between the two translating values and using $t(x,y,y)\simeq x$. Thus it is a fibrewise equivalence and induces an equivalence on section spaces. The translation carries $f$ to $g$ up to homotopy by $t(x,x,y)\simeq y$, so all nonempty fibres have equal mass. The resulting kernel is block rank one and $\mathcal D=0$.
Inequality (1) also gives a repair of the weighted homotopy observation kernel. Inequality (5) gives the conclusion about the existence of a Mal'cev operation on the fibration itself.
