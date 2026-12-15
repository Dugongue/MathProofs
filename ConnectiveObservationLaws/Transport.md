# Shared answers on a graph of observations

An observation variable must receive the same answer wherever it appears. Consider a finite family of observations with answers in a finite-dimensional real normed space $X\ne0$. Each play compares two of them by an affine isometry $T_e x=U_e x+t_e$ with tolerance proportional to $l_e>0$. Thus observations form the vertices of a graph, and a play $e:i\to j$ checks $T_e x_i$ against $x_j$. Include the inverse play at the same length. Allow loops and parallel edges. Work on one finite connected component with at least one edge.

Write $T_w$ for successive transport along a walk and $l_w$ for total length. Compare the optimal simultaneous error and the growth rate
$$
\delta=\min_x\max_{e:i\to j}\frac{\|T_e x_i-x_j\|}{l_e},
\qquad
a=\limsup_{l_w\to\infty}\frac{\|T_w0\|}{l_w}.
$$
The minimum exists by best approximation in a finite-dimensional linear range. One can restrict the rate to closed walks at a chosen vertex. Prepending and appending connecting paths of uniformly bounded length change the numerator by a bounded amount, by isometry. This is a quantitative local-to-global problem for shared answers. The observation space here is real and the constraints are affine isometries. The theorem requires neither polynomial challenge spaces nor a tensor-rank promise.

## 1. The sharp universal constant

Put $K=S_{X^*}$, $Jx(\phi)=\phi(x)$, and give $C(K)$ the supremum norm. Define the projection constant
$$
\lambda(X)=\inf\{\|P\|:P:C(K)\to X\text{ bounded linear},\ PJ=I_X\}.
$$
The embedding $J$ is isometric. Extending coordinate functionals from $JX$ by Hahn–Banach shows $\lambda(X)<\infty$.

**Theorem.** Always
$$
a\le\delta\le \lambda(X)a .
$$
The upper factor is optimal over finite graphs, already for translations with unit lengths. Hence sublinear maximal displacement is equivalent to an exact shared answer.

**Upper bound.** Along a walk, summing transported errors gives $\|T_w0\|\le\delta l_w+2\max_i\|x_i\|$ at a minimizing assignment. For the converse fix $b>a$ and lift each observation to a function
$$
h_i(\phi)=\sup_{w\text{ ending at }i}\big(\phi(T_w0)-b l_w\big).
$$
The empty walk contributes zero. Every sufficiently long walk contributes a negative quantity uniformly in $\phi$. Thus the supremum is a finite maximum and $h_i$ is continuous. Appending an edge and using its inverse for the other inequality gives
$$
\|h_j-h_i\circ U_e^*-Jt_e\|_\infty\le b l_e.
$$
Choose a bounded linear left inverse $P$. The linear isometry group of $X$ is compact since it is closed and bounded in finite dimension. Average $U^{-1}P(f\circ U^*)$ over its normalized Haar measure. The resulting map $Q$ has $QJ=I$, $\|Q\|\le\|P\|$, and $Q(f\circ U^*)=UQ(f)$ by invariance. Applying $Q$ shows $x_i=Qh_i$ has error at most $b\|P\|$. Take infima in $b$ and $P$.

**Converse bound.** Suppose all finite translation graphs satisfy $\delta\le C a$. Fix any finite-dimensional $V\subset C(K)$ containing $JX$. Choose one representative $f_i$ of each coset modulo $JX$, with zero at the base vertex. For each pair $i,j$ and $t\in X$, include the edge with translation $t$ and length
$$
\|f_j-f_i-Jt\|_\infty
$$
when positive. On a closed walk the edge functions telescope to minus the image of the total translation. Its norm is at most the total length. Hence every finite connected subgraph has rate at most one.

There is a simultaneous assignment of error at most $C$ on the entire graph. Fix the base value at zero by translation. Zero-translation edges from the base constrain $x_i$ to the compact balls $\|x_i\|\le C\|f_i\|_\infty$. Every finite list of closed edge constraints can be met by adjoining the corresponding base edges and one nonzero loop at the base. Compactness of the product of the balls proves the assertion.

Define $F(f_i+Jy)=x_i+y$. It is $C$-Lipschitz by the edge $t=y-y'$ for the pair $f_i+Jy,f_j+Jy'$, and $F(f+Jy)=F(f)+y$. Convolution on $V$ with a smooth compactly supported probability density preserves these properties. Differentiation yields a linear $P_V:V\to X$ with norm at most $C$ and $P_VJ=I$. Finally choose $Pf$ in the compact ball of radius $C\|f\|_\infty$ for each $f\in C(K)$, imposing linearity and the left inverse identities as closed conditions. Each finite list is realized by some $P_V$. Product compactness gives one such $P$, proving $\lambda(X)\le C$.

To reduce to unit lengths, enlarge the finitely many positive lengths of a finite example by factors at most $1+\epsilon$ to make them rational. The rate cannot increase and the optimal error drops by a factor of at most $1+\epsilon$. Rescale lengths to integers, dividing both quantities by the same scale. Subdivide each edge into unit edges sharing its translation equally. Summing or interpolating residuals shows that the rescaled optimal error is unchanged. Closed walks reduce by cancellation to whole chains, so the rate is unchanged as well. Let $\epsilon\downarrow0$. Uniformly subdividing once more yields bipartite graphs, so the constant is necessary even with two classes of observations.

## 2. Concrete norms and strictness

For $X=\ell_\infty^d$, evaluation at the coordinate functionals has norm one and is a left inverse. Thus the rate equals the joint repair error.

For Euclidean $X=\mathbb R^d$ with uniform probability $\sigma$ on the sphere,
$$
\lambda(X)=d\int |z_1|\,d\sigma(z).
$$
Indeed $Pf=d\int z f(z)\,d\sigma(z)$ is a left inverse with at most this norm. For the reverse inequality let $P$ be any bounded linear left inverse. For continuous $p:[-1,1]\to[-1,1]$ set $f_z(u)=p(z\cdot u)$. Rotation invariance yields
$$
\int z f_z(u)\,d\sigma(z)=u\int z_1p(z_1)\,d\sigma(z).
$$
Apply $P$ to each coordinate as a function of $u$, interchange the bounded linear map and the continuous integral, and take the trace. One obtains
$$
\|P\|\ge\int z\cdot P f_z\,d\sigma(z)=d\int z_1p(z_1)\,d\sigma(z).
$$
Take $p(t)=t/(|t|+\epsilon)$ and use dominated convergence. This gives $4/\pi$ in dimension two and $3/2$ in dimension three.

For translations let $t_C$ be the signed total of a simple cycle $C$. Then $a=\max_C\|t_C\|/l_C$, with empty maximum zero. Split closed walks into simple cycles and repeat a maximizing cycle. In Euclidean dimension $d>1$, no finite translation example with $a>0$ attains the upper factor. Put $a(z)=\max_C|z\cdot t_C|/l_C$. Replace $b$ by $a(z)$ in the lift. Removing cycles never decreases the reward at $z$, so the lift is a continuous maximum over simple paths. The displayed integral left inverse gives
$$
\delta\le d\max_{\|x\|=1}\int |x\cdot z|a(z)\,d\sigma(z)<\lambda(X)a.
$$
Indeed $a(z)<a$ except at finitely many directions, and the maximum is attained by compactness.

## 3. The exact topological thresholds

Assume Euclidean dimension at least two, with arbitrary prescribed positive lengths.

* For translations, $a=\delta$ for all labels exactly when each edge belongs to at most one simple cycle.
* For affine isometries, $a=\delta$ for all labels exactly when the cycle rank is at most one. Planar rotations and translations suffice to witness the failures.

**Translations.** If cycles are edge disjoint, choose an orientation on each cycle. Replace the labels of its oriented edges by $l_e t_C/l_C$, and labels of bridges by zero. This gives residuals of normalized norm at most $a$ with the original totals on every cycle. Subtracting these residuals leaves zero cycle totals. Integration along paths gives an assignment realizing them.

Otherwise two distinct simple cycles sharing an edge contain three internally disjoint paths with the same endpoints. Take an excursion of one cycle away from the other, between successive visits, together with the two arcs of the other cycle. Orient all three paths from the same start to the same end. On path $j$ put $t_e=l_e u_j$, where $u_1,u_2,u_3$ are planar unit vectors at mutual angles $120^\circ$. Set all remaining labels to zero. For any assignment, the sum over the three paths of the inner products of the residuals with $u_j$ equals their total length. The vertex terms cancel since $\sum u_j=0$. Hence $\delta=1$, attained at zero. Every simple cycle either includes a zero label or traverses two nonparallel paths. Its ratio is strictly below one. Finiteness gives $a<1$.

Equivalently, orient the edges once and give edge chains the norm $\sum l_e|c_e|$. On the cycle subspace the map $c\mapsto\sum c_e t_e$ has norm $a$, by decomposing a real circulation into coherently oriented cycles without cancellation. Follow positive flow to a cycle and subtract its smallest edge flow, repeating until the support is empty. The least norm of a linear extension to all edge chains equals $\delta$, since changes vanishing on cycles are exactly gradients.

**Affine isometries.** First, a criterion for a single instance. Take minimizing residuals $b_e=T_e x_i-x_j$ with $\delta>0$. Form a directed graph on oriented edges attaining the maximum. Allow a transition from $e$ to a consecutive $f$ exactly if $U_f b_e/l_e=b_f/l_f$. Then $a=\delta$ precisely when this graph contains a directed cycle. A repeated cycle gives displacement $\delta l_w$ in the shifted origins since residuals align after transport. Conversely every block longer than the number of active oriented edges loses strictly in the triangle inequality if there is no such cycle. Finiteness gives a uniform strict loss on blocks of one fixed length in steps. Split walks into these blocks and a bounded tail. Shifting origins changes displacements by a bounded amount.

Trees admit exact sections by path transport. For a single cycle of length $L$, write its holonomy as $x\mapsto Ux+t$. Decompose $t=t_0+t_1$ along $\ker(I-U)$ and its orthogonal complement $\operatorname{im}(I-U)$. Choose $x$ with $(I-U)x=t_1$. Then one turn carries $x$ to $x+t_0$, and repeating gives $a\ge\|t_0\|/L$. Distribute the final error $t_0$ proportionally to lengths, pulling each share back by the inverse linear transport of the remaining suffix. Starting from $x$, subtract each share after traversing its edge. This closes the cycle and attains $\delta\le\|t_0\|/L$. Extend along trees exactly.

For cycle rank at least two it suffices to treat graphs with edge-disjoint simple cycles. Choose two cycles and a shortest connecting path, possibly of length zero. Their union $H$ has either two branch vertices of degree three or one of degree four. At each incidence $v,e$ choose a planar unit vector $n_{v,e}$, counting loop ends separately. Choose positive edge weights $h_e$ so $\sum_{e\ni v} h_e n_{v,e}=0$. At degree two choose opposite vectors and equal weights. At two degree-three branch vertices use three directions at $120^\circ$, all weights one. At a degree-four branch vertex use the pair $(\cos\theta,\pm\sin\theta)$ for one cycle and $(-\cos\psi,\pm\sin\psi)$ for the other, with distinct angles in $(0,\pi/2)$. Give the cycles constant respective weights $\cos\psi,\cos\theta$. Thus no two incident vectors at a branch vertex are opposite.

For $e:i\to j$ in $H$, take $U_e$ a rotation carrying $n_{i,e}$ to $-n_{j,e}$, extended by the identity off the plane. Set $t_e=l_e n_{j,e}$, so the inverse has translation $l_e n_{i,e}$. Other edges carry identity transports. For any assignment,
$$
\sum_{e:i\to j\text{ in }H} h_e\langle n_{j,e},T_e x_i-x_j\rangle
=\sum_{e\text{ in }H}h_e l_e ,
$$
counting each edge once. Incidence balance cancels the vertex terms. Hence $\delta=1$ at zero. Alignment through a branch vertex requires opposite incidence vectors, and immediate reversals never align. No aligned cycle exists in $H$, so $a<1$.

## 4. Why separate closed walks do not suffice

Take the Euclidean norm on the quaternions $\mathbb H$ and two loops at one vertex,
$$
x\mapsto u x,\qquad x\mapsto 1+v(x-1),\qquad
u=(1+2i)/\sqrt5,\quad v=(1+2j)/\sqrt5 .
$$
They fix only $0$ and $1$, respectively. Yet each nonempty freely reduced word has a unique fixed point.

Clear denominators from a word of length $m$ in the linear parts. Its numerator is a product of $1\pm2i,1\pm2j$. Reduce integral quaternion coefficients modulo $5$, representing
$$
i\mapsto\begin{pmatrix}2&0\\0&-2\end{pmatrix},\qquad
j\mapsto\begin{pmatrix}0&1\\-1&0\end{pmatrix}.
$$
These matrices satisfy the defining relations. The four numerator letters are rank one. Opposite signs of the same unit give zero product, a repeated letter squares to twice itself, and mixed products are nonzero since a nonzero diagonal entry survives. A product of rank-one matrices is nonzero whenever every adjacent product is nonzero, by writing each as a column times a row. Hence a reduced numerator is nonzero modulo $5$. If its normalized quaternion were $1$, the numerator would equal $5^{m/2}$, impossible for odd $m$ by integrality and for positive even $m$ by reduction. Thus the linear part is multiplication by $q\ne1$, and $(1-q)x=b$ is uniquely solvable. Words reducing to the empty word act as the identity.

Each walk separately admits a closing answer. No one answer closes all walks, so the maximal displacement rate is positive by the theorem. In contrast, on $\ell^2(\mathbb Z)$, let $T x=U x+e_0$ with $Ue_j=e_{j+1}$. For the single loop and its inverse the maximal displacement at zero after at most $n$ steps equals $\sqrt n$, by orthogonality. A fixed vector would be constant on each half-line with a jump of one, impossible in $\ell^2$. The finite-dimensional hypothesis is material.
