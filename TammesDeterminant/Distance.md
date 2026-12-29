# A determinant formula for the Tammes distance at every size

Let $d_N$ denote the largest possible minimum **angular** separation of $N$ points of the unit two-sphere. We give an exact finite root formula for $d_N$ and for one maximizing configuration, in the setting of [Musin, §1.1](https://arxiv.org/html/1604.02776) and [ProofAtlas 473](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json).

The earlier [An algebraic selection formula for spherical packings](../AtlasConstraints/Tammes.md) already gives a singly exponential selection, a common coordinate field of degree at most $3^{3N-4}$, and a slightly sharper reflection bound on the cosine than the corollary below. We use its deformation and planarity method. The change here is to carry every coordinate through a single varying linear form. One univariate root and a finite Taylor expansion recover them all. The score in (1) disposes of extraneous real roots without signature or feasibility tests.

The formula uses determinants with integer polynomial entries, real roots of univariate integer polynomials, arithmetic, square roots and a final inverse sine. It uses no packing oracle, multivariate system solving or limiting operation in its evaluation. Its size is exponential with a large base. It gives no classification up to isometry and is unlikely to be efficient for individual sizes. Algebraicity alone already follows by real quantifier elimination. The point here is a direct expression with explicit degree bounds and a way to dispense with testing which contact drawings are realizable.

**Theorem.** For $N=2$ take $d_2=\pi$. For every $N\ge3$, set
$$
 m=3N-4,\qquad D=3^m,\qquad L=\binom{3m+1}{m}.
$$
Use the finite list $\mathcal V_N$ of real tuples in §1. Its construction uses determinants of order $L$, and the univariate polynomials whose roots enter the list have degree at most $D$. For $P=(p_1,\ldots,p_N)$ put
$$
 s(P)=\min_{i<j}
 \left(\|p_i-p_j\|-\big|\|p_i\|-1\big|-\big|\|p_j\|-1\big|\right).
$$
Then
$$
 \boxed{\displaystyle
 d_N=2\arcsin\left(\frac12\max_{P\in\mathcal V_N}s(P)\right).}
 \tag{1}
$$
Here even the finite maxima and minima can be written using arithmetic and square roots, by $(a+b\pm\sqrt{(a-b)^2})/2$. Radially project any maximizing tuple to the sphere, using an arbitrary unit vector in place of a zero vector, to obtain a best packing. In fact one of the maximizing tuples is already on the sphere with all coordinates in a single real number field of degree at most $D$. For $N\ge4$ the degree of $\cos d_N$ is at most $\lfloor D/4\rfloor$.

## 1. The list in the formula

Use the following coordinate convention throughout.
$$
 p_1=(0,0,1),\qquad p_2=(x_1,0,x_2),\qquad
 p_j=(x_{3j-6},x_{3j-5},x_{3j-4})\quad(3\le j\le N).
$$
Write $x=(x_1,\dots,x_m)$, $z=x_2$ and $c_{ij}=p_i\cdot p_j$. Thus $c_{12}=z$. Let $G$ run over simple planar graphs on $N$ vertices containing the edge $\{1,2\}$, once up to permutations fixing $1,2$ individually. Isolated vertices are allowed. Section 5 gives a direct list with repetitions if preferred.

**Determinant.** For indeterminates $e,q,T$ use
$$
 W_G =
 \sum_{i=2}^N (\|p_i\|^2-1)^2
 +\sum_{\{i,j\}\in E(G)}(c_{ij}-z)^2
 + e z + e^2\sum_{i=1}^m x_i^4,\qquad
 h_q(x)=\sum_{i=1}^m q^{i-1}x_i .
 \tag{2}
$$
In polynomial expressions the squared norms mean sums of squares. Use the monomials $x^\alpha$ of degree at most $2m+1$ for both rows and columns, in the same order. The row at $x^\alpha$ is the coefficient vector in $x$ of the following polynomial.
$$
 \begin{cases}
 (T-h_q(x))x^\alpha,&\text{if every }\alpha_i\le2,\\[2mm]
 (x^\alpha/x_i^3)\,\partial_{x_i}W_G,&
    i=\min\{j\colon\alpha_j\ge3\}\ \text{otherwise}.
 \end{cases}
 \tag{3}
$$
Let $P_G(q,T)$ be the coefficient of the **lowest** power of $e$ having nonzero polynomial coefficient in this determinant.

**Univariate roots and coefficients.** Take every integer $a$ from $0$ to $(m-1)D$, and for $0\le r<D$ put $B=\partial_T^r P_G$. For each simple real root $b$ of $B(a,T)$ set $b_0=b$. For $1\le k<m$ define
$$
 b_k=-\frac{[u^k]\, B\left(a+u,\sum_{j=0}^{k-1}b_j u^j\right)}
                  {\partial_T B(a,b)} .
 \tag{4}
$$
A zero polynomial has no simple roots. Read the coordinates $x_i$ off the identity
$$
 \sum_{i=1}^m x_i q^{i-1}=\sum_{j=0}^{m-1} b_j(q-a)^j .
 \tag{5}
$$
Include the corresponding tuple $P$ in $\mathcal V_N$. This completes the formula. In particular there is no test for whether (5) is an exact root of a bivariate polynomial or whether the indicated graph is a contact graph.

## 2. Why one tuple on the list suffices

Write $c_*=\cos d_N$. By compactness there is a packing with largest pairwise inner product $c_*$. Its points are distinct. For $N\ge3$ their least angular distance is less than $\pi$. Label two nearest points $1,2$, then rotate to our coordinate convention. Thus $z=c_*$ and $c_{ij}\le z$.

Let $t_+=\max\{0,t\}$. Use the auxiliary penalty
$$
 F(x)=\sum_{i=2}^N(\|p_i\|^2-1)^2+
      \sum_{i<j}(c_{ij}-z)_+^2.
$$
This function is continuously differentiable, including at ties. For $0<e\le1$ take a global minimizer $x(e)$ of
$$
 F(x)+e z+e^2\sum_i x_i^4 .
 \tag{6}
$$
This minimizer is used only in the proof. The norm terms dominate $|z|$ at infinity, so minimizers exist and stay uniformly bounded by comparison with the fixed packing. The comparison gives
$$
 F(x(e))+e z(e)\le e c_*+O(e^2).
$$
It follows that $F(x(e))\to0$ and $\limsup z(e)\le c_*$. Every subsequential limit is a unit tuple with all $c_{ij}\le z$ and $c_{12}=z$. By optimality its $z$ must equal $c_*$.

Along a sequence tending to zero, take a limit $x^*$ and a constant graph $G$ consisting of $\{1,2\}$ and the pairs with $c_{ij}>z$ at the minimizers. This is possible since there are finitely many graphs. Every edge is a nearest pair at the limit. Such a graph is planar. Indeed draw the shorter great-circle arcs of length $d_N$. If two arcs with distinct endpoints cross, pick on each the nearer endpoint to the crossing. Their distance is strictly less than $d_N$ by the triangle inequality, with equality possible only for a common great circle and both half lengths. Overlapping collinear arcs already place an endpoint strictly inside another arc, which is impossible. Arcs from a common endpoint cannot meet again before length $\pi$. This proves planarity. Relabeling the vertices after the first two preserves (6), so we may take the listed representative of $G$.

The derivative of the positive-part square vanishes at zero. Consequently the minimizers on the sequence satisfy
$$
 \partial_{x_i}W_G(x(e))=0\qquad (1\le i\le m).
 \tag{7}
$$
No independence of gradients, rigidity of the limiting packing or isolation of critical points is required.

## 3. One determinant retains all the coordinates

We use the pure-power specialization from *Degree-controlled, division-free resultant circuits*. In the classical Macaulay construction rows indexed by divisible monomials are normalized at a system of pure powers, where they become the identity. Here a deformation puts the pure powers at one end of the determinant, while the other end records the packing. No division by an extraneous minor is needed.

Write $A_G$ for the determinant in (3). All rows have degree at most $2m+1$ in $x$ before taking coefficients. There are exactly $D$ rows of the first kind, each having an available diagonal $T$. Each remaining row has a diagonal $4e^2$ as its entire degree-two part in $e$. Hence
$$
 [e^{2(L-D)}T^D] A_G=4^{L-D}.
$$
In particular $P_G$ is well defined. Give $q$ weight one and $T$ weight $m-1$. The weighted degree of $P_G$ is at most $(m-1)D$, since only the first $D$ rows in this division into kinds involve $q,T$, each with weight at most $m-1$.

For (7) specialize $T=h_q(x(e))$. Multiplying the matrix by the column of all monomials evaluated at $x(e)$ gives zero. This column includes $1$. The determinant therefore vanishes identically in $q$ at that substitution. Divide by the lowest power of $e$ present **before substitution**, and pass to the limit along the sequence. Polynomial continuity gives
$$
 P_G(q,h_q(x^*))=0 .
 \tag{8}
$$
In particular a single polynomial identity retains the coordinates together, regardless of collisions between limiting solutions. The same proof holds for any sequence of solutions of (7) with a finite limit.

## 4. Recovery from a single real root

Write $h=h_q(x^*)$ and factor over $\mathbb R[q,T]$ as
$$
 P_G(q,T)=(T-h(q))^j R(q,T),\qquad R(q,h(q))\ne0.
$$
By (8) and monic division, $1\le j\le D$. Weighted degrees add under multiplication. Thus $R(q,h(q))$ has ordinary degree at most $(m-1)(D-j)$. At some listed integer $a$ it is nonzero. For $r=j-1$ the polynomial $B(a,T)$ then has the simple real root $b=h(a)$, since $\partial_T B(a,b)=j!\,R(a,b)$.

Use the finite-order form of [the GLn power-series root argument, theorem `seriesRoot`](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AbcConjecture/NumberFields/HeightInequalities/Towers/TorusInequality/PowerSeriesRoot.lean). Indeed, once lower coefficients are fixed, adding $b_k u^k$ to the trial root changes $B$ modulo $u^{k+1}$ by precisely $\partial_T B(a,b)b_k u^k$. This proves uniqueness and the recursion (4). Since $h(a+u)$ is an exact root of degree at most $m-1$, it is recovered exactly in (5). Hence $x^*$ occurs on the list, and all its entries lie in $\mathbb Q(b)$ of degree at most $D$.

Every other tuple, including one from a spurious determinant factor, has a safe score. If $\widehat p_i$ is any radial projection as specified above, then $\|p_i-\widehat p_i\|=|\|p_i\|-1|$. The triangle inequality gives
$$
 s(P)\le \min_{i<j}\|\widehat p_i-\widehat p_j\|
 \le 2\sin(d_N/2).
$$
At the tuple of $x^*$ both are equalities. This proves (1) and the packing assertion.

**Degree improvement.** For $N\ge4$ an optimal tuple spans $\mathbb R^3$. Indeed a great-circle tuple has least angle at most $2\pi/N$. A regular tetrahedron improves on this for $N=4$, and for $N\ge5$ a regular equatorial $(N-2)$-gon and the two poles improve on it. Reflect all first spatial coordinates and all second spatial coordinates independently. These four operations preserve the coordinate convention, $z$, and (7), and give four distinct limiting tuples by spanning. All therefore give identities (8) for the same $P_G$.

For each embedding of $\mathbb Q(c_*)$ into $\mathbb C$ choose an extension to the coordinate field. The images of the four identities give four different polynomial roots in $\mathbb C(q)$ with the same coefficient of $q$, namely the image of $c_*=x_2^*$. Different embeddings give different such coefficients. As $\deg_T P_G\le D$, the degree assertion follows.

## 5. Size

Here is a list of graphs requiring no planarity decision. Any planar graph can first be enlarged to a connected planar graph by joining components. Choose an embedded spanning tree, root it at a corner, and cut the sphere along the tree. The remaining edges form a noncrossing matching of ordered endpoints on the boundary disk. Conversely take every rooted ordered tree with $N$ vertices, distribute $2j$ ordered endpoints around its $2N-2$ boundary corners for $0\le j\le2N$, insert every noncrossing matching, and glue the boundary back. Keep simple graphs, allow edge deletions and mark an ordered edge for vertices $1,2$. The remaining vertices may be numbered in the tree traversal order. The range of $j$ suffices since a simple planar graph has at most $3N-6$ edges.

The rooted trees number at most $4^{N-1}$ by their parenthesis words. For each $j$ there are at most $2^{6N}$ endpoint distributions by stars and bars, and $4^j$ matchings by parenthesis words. Deletions and markings cost at most $2^{3N}N^2$. Thus one needs only $C^N$ graphs for an absolute constant $C$. This is where the geometry of the limiting contacts enters the size estimate, even for minimizers whose active pairs change with $e$.

For each graph the degrees in $e,q,T$ are at most $2L,(m-1)D,D$. Each determinant entry has sum of absolute coefficients polynomial in $N$. Expanding by permutations therefore bounds the bit lengths of the integer coefficients by $O(L\log(L+2))$. The derivatives and integer specializations add at most $O(mD\log(mD+2))$ bits. There are at most $((m-1)D+1)D^2$ listed tuples per graph. Since $L\le2^{3m+1}$, the determinant sizes, number of listed terms, univariate degrees and coefficient bit lengths are all at most singly exponential in $N$. This is an algebraic root formula. No extraction by radicals alone is claimed.
