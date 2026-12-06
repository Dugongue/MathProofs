# Circuit exponents for the tetrahedron tensor

## Results

Over every fixed field, a weighted tetrahedron whose two opposite edges can carry the smaller of their two incident cross-index bundles has an exact division-free arithmetic circuit exponent given by two rectangular matrix multiplications. When the opposite-pair weights are \(0\le a\le b\le c\) and \(c\ge a+b\), the circuit exponent is \(a+b+c+(a+b)^2/(4c)\) for \(c>0\), whereas the separated tensor rank exponent is \(2(b+c)\).

There are strictly positive weighted complete graphs on every \(N=2^r\) vertices for \(r\ge 2\), all with weighted degree four, whose exact circuit and separated rank exponents are \(9/2\) and \(3N/2\), respectively.

For the unit-weight tetrahedron, the circuit exponent is at most \(4-194/100000\). This increases the saving over exponent four by a factor greater than ten relative to Proposition 38 of Wang, Cao, Li and Gao. Zhou's reduction from order-four tensor formats to the tetrahedron then gives \(\gamma_4(F)\le 2-97/100000\), with \(\gamma_4\) normalized as in his paper. [Wang–Cao–Li–Gao, Proposition 38](https://arxiv.org/html/2611.37796v1#S8) · [Zhou, Theorem 6.10 and equation (39)](https://arxiv.org/html/2611.38525v2#S6.SS2)

## Model and rectangular input

A graph edge of weight \(w\) has \(2^{\lfloor mw\rfloor}\) labels at scale \(m\). Give each vertex an independent variable for each tuple of its incident labels. The contraction polynomial sums, over all assignments of edge labels, the product of the resulting vertex variables. Its division-free circuit exponent \(\tau_F\) is the limsup of \(\log_2\max(1,\mathrm{size})/m\) for circuits computing this formal polynomial over \(F\). The separated rank exponent uses tensor rank instead of circuit size.

For \(x\ge y\ge z>0\), define
\[
U(x,y,z)=x+y+\frac{([(x+y)z-xy]_+)^2}{4xyz}
\]
and put \(U(x,y,0)=x+y\). Extend \(U\) symmetrically to all nonnegative triples. We use the all-field identification of \(U\) with the asymptotic rank exponent from the November 24 OpenAI rectangular matrix multiplication result. Vassilevska Williams derives the rectangular lower bound from the spectral argument for the square case. The unit-weight saving only needs the upper curve, available over every field from Amanov, van den Berg and Zuiddam. [Exact formula and references](https://arxiv.org/html/2611.37796v1#S2.SS2) · [Vassilevska Williams, rectangular lower bounds](https://people.csail.mit.edu/virgi/rectangularmultopt.pdf) · [Amanov–van den Berg–Zuiddam, Theorem 1.2](https://arxiv.org/abs/2610.30054)

The same exponent applies to division-free matrix multiplication and its trace polynomial. For the upper bound, choose a fixed block bilinear algorithm approaching the asserted exponent and tensor-power it. Applying the three linear maps of a rank-\(r\) algorithm to the tensor powers costs \(O(k r^k)\) for fixed block dimensions: the input and output lengths of each linear map are at most \(r\) by conciseness, and one may apply the map to one tensor coordinate at a time. The output pairing costs no greater exponent. For the converse, reverse differentiation of \(\operatorname{tr}(ABC)\) with respect to the entries of \(C\) gives \(AB\) with constant-factor charge in circuit size, by Baur–Strassen. Keeping bidegrees \((0,0),(1,0),(0,1),(1,1)\) in the formal circuit for \(AB\) produces at most two new products of linear forms of bidegree \((1,1)\) at each multiplication. All further propagation of those products within bidegree \((1,1)\) is linear. This gives a bilinear algorithm of rank at most twice the differentiated circuit size. The argument uses formal polynomials and works over finite fields as well. [Baur–Strassen application to trace polynomials](https://arxiv.org/html/2611.37796v1#S8)

On a bounded set of dimension exponents, the rectangular upper bound is uniform with arbitrary \(n^\varepsilon\) slack by rounding all three exponents up to a fixed rational mesh, applying the fixed-profile bound at each of the finitely many mesh points and using continuity of \(U\). Constant-factor changes to sizes are absorbed by the same argument.

## Exact formula from a matching

Write the weights of edges \(12,13,24,34,14,23\) as \(a,b,c,d,s,t\). Set
\[
P=U(a+b,c+d,s),\qquad Q=U(a+c,b+d,t).
\]
Always \(\tau_F\le \max(P,Q)\). If \(t\ge \min(a+c,b+d)\), then \(\tau_F\ge P\). If \(s\ge\min(a+b,c+d)\), then \(\tau_F\ge Q\). Thus the formula is exact when both conditions hold, or when the condition for the larger term holds. The test can use any of the three perfect matchings.

For the proof, let \(i,j,k,\ell,p,q\) denote the labels of \(12,13,24,34,14,23\), respectively. The polynomial is
\[
\sum_{i,j,k,\ell,p,q}X_1(i,j,p)X_2(i,k,q)X_3(j,\ell,q)X_4(k,\ell,p).
\]
Contract the \(p\)-edge first in the product \(X_1X_4\) and the \(q\)-edge first in \(X_2X_3\). These are matrix products with exponents \(P,Q\). The resulting arrays both have one index for each of \(i,j,k,\ell\). Their scalar product costs exponent \(a+b+c+d\), which is at most \(P\) and \(Q\) by the output-size lower bound for matrix multiplication.

For the lower bound \(P\), assume first \(t\ge b+d\). Encode each \((j,\ell)\) as a distinct \(q\)-label and substitute the indicator of \(q=(j,\ell)\) for \(X_3\). The injection exists even at finite scale because \(\lfloor mt\rfloor\ge\lfloor mb\rfloor+\lfloor md\rfloor\). The remaining polynomial is the trace for side exponents \((a+b,c+d,s)\). Indeed the entries \(X_2(i,k,(j,\ell))\) form an arbitrary matrix between the fused indices \((i,j)\) and \((k,\ell)\). When \(t\ge a+c\), substitute instead the indicator of \(q=(i,k)\) for \(X_2\); the entries of \(X_3\) give the arbitrary fused matrix. Unused variable entries can be set to zero. Interchange the roles of pairs \(14\) and \(23\) to get the two corresponding specializations for the bound \(Q\).

For the opposite-pair family, take the two cross matchings to have weights \(a,b\) and \(s=t=c\). The condition is \(c\ge a+b\), and \(P=Q=U(a+b,a+b,c)\). Substitution in the rectangular formula gives \(a+b+c+(a+b)^2/(4c)\) for \(c>0\), with the zero-width case also covered. The separated rank exponent is \(2(b+c)\) for every \(0\le a\le b\le c\). Flatten across the cut containing the endpoints of one edge of weight \(a\), which crosses both other matchings. For the upper bound split off the uniform \(aK_4\) resource of rank exponent \(4a\); the \(b-a,c-a\) residual matchings form a bipartite graph, whose rank exponent is their total weight \(2(b+c-2a)\) by the edge expansion and a flattening. Products of resources on the same four vertices correspond to local Kronecker products, up to bounded-factor rounding of side lengths, and tensor rank is submultiplicative. For \((a,b,c)=(1,1,2)\) the rank exponent is \(6\) and the circuit exponent is \(9/2\). [Uniform complete-graph rank, Proposition 2](https://arxiv.org/html/2611.37796v1#S2.SS2)

## Matched pairs and weighted complete graphs of unbounded order

Let \(M\) be a matching in a fixed weighted graph \(G\), and let \(H=G/M\) be its quotient. Sum the weights of edges between the same quotient vertices. For each matched edge \(e=uv\) of weight \(s_e\), write \(a_e,b_e\) for the total weights of edges at \(u,v\) excluding \(e\). Then
\[
\tau_F(G)\le\max\left(\tau_F(H),\max_{e\in M}U(a_e,b_e,s_e)\right).
\]
Moreover, if every \(s_e\ge\min(a_e,b_e)\), then \(\tau_F(H)\le\tau_F(G)\). In particular, the two circuit exponents agree if \(\tau_F(H)\ge U(a_e,b_e,s_e)\) for every matched edge.

For the upper bound, contract the two inputs on each matched edge by a matrix multiplication. Every index on an edge entering the pair stays as an independent output index. Regroup the resulting arrays by the quotient vertices and apply a circuit for \(H\). Combining dimensions by products rather than taking the floor of the summed weight affects each edge dimension by at most a fixed factor. Constant-factor changes in edge dimensions preserve the exponent: an increase by a fixed factor is handled by partitioning that edge's label range into a constant number of blocks, evaluating once for each joint choice of blocks, and adding. A decrease is a restriction.

For the lower bound, designate as the removed endpoint of each matched edge the endpoint with the smaller external bundle. Fix that vertex's input tensor to the indicator that its external label tuple equals the tuple encoded in the matching label. All matching labels that encode no tuple give zero. The surviving endpoint's entries can be prescribed independently as the quotient vertex variables because the encoding is injective. This applies simultaneously to all pairs, including when a crossing edge has two removed endpoints. Both indicator tensors encode the same label for that edge into their respective matching indices. Each assignment of quotient edge labels has exactly one compatible assignment of matching labels. The resulting formal polynomial is the contraction for \(H\), with the bounded rounding differences above. The circuit substitutions use only \(0,1\) and variable projections.

Start with \(G_0=K_4\) having opposite-pair weights \(1,1,2\). To form \(G_{j+1}\), replace each vertex by twins joined by an edge of weight \(2\) and replace each earlier edge of weight \(w\) by all four edges of weight \(w/4\) between its twin pairs. Every weighted degree remains \(4\). The twin edges form a matching with quotient \(G_j\). Each pair has matrix exponent \(U(2,2,2)=9/2\). Since \(\tau_F(G_0)=9/2\), induction gives \(\tau_F(G_j)=9/2\) for all \(j\).

For rank, decompose \(G_0\) into the unit-weight uniform \(K_4\) and two unit-weight copies of \(K_2\) on the heavier opposite edges. The cliques containing any vertex have total weight \(2\). At each step lift each even clique on \(h\) vertices with uniform weight \(w\) to the even clique on its \(2h\) twins with weight \(w/4\). This fills all the crossing edges and contributes \(2/4=1/2\) to each twin edge. Add a clique \(K_2\) of weight \(3/2\) on every twin edge. The cliques containing any vertex again have total weight \(2\). Each lifted clique keeps its rank exponent, since a uniform even \(K_h\) has exponent \(h^2/4\) at unit edge weight. The \(N_j=4\cdot 2^j\) new two-vertex cliques contribute \(3/2\) each. The cut that splits every twin pair simultaneously bisects every clique in the decomposition, certifying the matching lower bound by flattening. At \(G_0\) use the cut that splits both heavier opposite edges. Induction gives
\[
\Gamma_F(G_{j+1})=\Gamma_F(G_j)+\frac32N_j,\qquad
\Gamma_F(G_j)=\frac32N_j.
\]
The ratio of the exact separated rank and circuit exponents is \(N_j/3\), with all edge weights positive. [Zhou, contraction trees and fixed equality routing](https://arxiv.org/html/2611.38525v2#S6.SS1)

## The unit-weight bound

Let
\[
P(Z,R,S)=\sum_{x,y=1}^Z \operatorname{tr}(A_xB_yC_xD_y)
\]
where \(A_x,C_x\) have shape \(R\times S\) and \(B_y,D_y\) have shape \(S\times R\). The tetrahedron of edge dimension \(n\) is \(P(n,n,n)\). Assume \(q\mid Z\) and split one base-\(q\) digit off \(x,y\). For fixed remaining digits, write \(U_{ij}=A_iB_j,\ V_{ij}=C_iD_j\). Then
\[
\sum_{ij}\operatorname{tr}(U_{ij}V_{ij})
=\sum_{ij}\operatorname{tr}(U_{ij}V_{ji})
+\sum_{i<j}\operatorname{tr}((U_{ij}-U_{ji})(V_{ij}-V_{ji})).
\]
For every unordered pair, expanding its difference product cancels the two off-diagonal products in the swapped trace and supplies the two original products. For the first sum stack \(A_i,C_i\) in the row direction and \(B_i,D_i\) in the column direction. This gives one \(P(Z/q,qR,S)\). For each \(i<j\), concatenate \((A_i,-A_j)\) and \((C_i,-C_j)\) horizontally and \((B_j,B_i)\) and \((D_j,D_i)\) vertically. This gives \(\binom q2\) copies of \(P(Z/q,R,2S)\). These operations work over every characteristic. The recurrence is the specialization of Fischer's identity used by Wang, Cao, Li and Gao. [Fischer, Lemma 3.1](https://arxiv.org/html/2611.03880v1) · [Wang–Cao–Li–Gao, Proposition 38](https://arxiv.org/html/2611.37796v1#S8)

Choose \(q=256\), \(n=q^{25m}\), \(d=2m\) and \(\delta=d/\log_q n=2/25\). Unroll for \(d\) levels. At a leaf with \(k\) row-stacking steps, let \(p=k/d\), \(J=\binom{256}2=32640\), and set
\[
u(p)=\min(p,(1-p)/8),\quad v(p)=\max(p,(1-p)/8),\quad
x=2-\delta+\delta u(p),\quad y=1+\delta v(p).
\]
The leaf sizes are \(Z=n/q^d,\ R=nq^k,\ S=n2^{d-k}\). Contracting first along the \(R\)- or \(S\)-edges, whichever is larger, uses two matrix multiplications of profile \((x,x,y)\) followed by an array pairing. Here \(x\ge 48/25>27/25\ge y\) and \(2y\ge x\), so \(U(x,x,y)=2x+(2y-x)^2/(4y)\).

There are \(\binom d k J^{d-k}\) leaves of type \(k\). The binomial expansion of \((1/9+8/9)^d\) gives \(\binom d k\le (9/8)^d8^k\). The inequalities
\[
\log_2(9/8)<17/100,\qquad \log_2 J<2999/200
\]
follow respectively from \(9^{100}<2^{317}\), and from
\[
(256/255)^{200}\ge 1+200/255+\binom{200}2/255^2>2
\]
together with \(J=2^{15}\cdot255/256\). Hence the type exponent is at most
\[
E(p)=2x+\frac{(2y-x)^2}{4y}+
\frac{1}{100}\left(\frac{17}{100}+3p+\frac{2999}{200}(1-p)\right).
\]
Both \(x,y\) are affine on each side of \(p=1/9\). The term \((2y-x)^2/y\) is convex on each side by the convexity of the square perspective for \(y>0\). Thus the maximum of \(E\) occurs at \(0,1/9,1\). The respective values are
\[
\frac{8068133}{2020000},\qquad
\frac{81680323}{20430000},\qquad
\frac{116551}{30000},
\]
all less than \(199903/50000=4-194/100000\).

For the overhead, the total number of entries in all arrays at level \(j\), up to the common factor four, is \(n^3q^j\). Indeed a node with array volume \(ZRS\) gives child volumes in the ratios \(1\) and \(2/q\) with multiplicities \(1,J\), for total ratio \(1+2J/q=q\). Construction of the child arrays, including signs, costs a constant times their entries, so all recursion overhead is \(O(n^{3+\delta})\). There are only \(d+1\) leaf types, and the polynomial factors in \(d=O(\log n)\), uniform rectangular slack, and padding arbitrary \(n\) to the next power of \(q^{25}\) preserve the upper bound.

## Evidence and relation to existing work

The matching formula applies to arbitrary positive real edge weights satisfying the displayed inequalities and to their degenerate width-one boundaries. The unit-weight bound is an upper bound on circuit size, with the published \(27/8\) lower bound still applicable. The accompanying Lean certificate checks the all-ring swap pair, the real square-perspective inequality, and the integer and rational constants with the standard axioms propext, Classical.choice and Quot.sound. The asymptotic and routing proofs are written proofs using the cited all-field rectangular result and standard differentiation. Zhou’s December 2 version supplies the general contraction-tree and routing tools and retains the prior unit tetrahedron bound. [Zhou, December 2 revision](https://arxiv.org/abs/2611.38525v2)

