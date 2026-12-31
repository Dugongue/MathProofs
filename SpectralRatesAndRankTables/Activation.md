# Strong-product amplification at the price of projective packing

## Results

Graphs are nonempty, finite and simple. Write $p$ for projective packing number and $\xi$ for projective rank over the complex numbers. For an invariant $a$ with $\alpha\le a\le p$, define

$$
 R_a(G)=\sup_H\frac{a(G\boxtimes H)}{p(H)} .
$$

Here $\alpha$ is the ordinary independence number and the product is strong. Distinct pairs are adjacent when the entries agree or are adjacent in each coordinate. Examples of $a$ include $\alpha$, the projective quantum independence number $\alpha_q$, and $p$. This uses the auxiliary graph framework of [Li, Definition 4.2](https://hexagonmath.org/pdf/2612.13034v1#page=6) with a different price. For a classical comparison see [On the Ratio of Shannon Numbers of Graphs](https://arxiv.org/abs/2307.06155).

**Theorem A.** For all $G$,

$$
 R_a(G)=\xi(\overline G)
 =\sup_H\lim_{t\to\infty}
 \frac{\alpha_q(t(G\boxtimes H))}{\alpha_q(tH)} .
$$

The notation $tH$ denotes a disjoint union of $t$ copies. In the first and last suprema one may restrict $H$ to independent blowups of $\overline G$, replacing vertices by independent sets and each edge by all cross edges, with deletion of empty parts. Given $0<\delta<1$, a blowup of order at most $\lceil 2|G|^2/\delta\rceil$ attains at least $(1-\delta)\xi(\overline G)$ in either formula, even with ordinary independence in the numerator of the first. Furthermore

$$
 R_a(G\boxtimes J)=R_a(G)R_a(J).
$$

In particular allowing arbitrary block lengths and taking roots in the first formula does not change its value.

**Theorem B.** Assume the simultaneous arithmetic theorem [Ganz, Theorem 1.4](https://hexagonmath.org/pdf/2612.11018v1#page=2). For any two computably enumerable Turing degrees and any integer $k\ge0$, there exist a graph $G$ and an integer $M$ such that

1. Both $G$ and $\overline G$ have diameter two even after any deletion of at most $k$ vertices.
2. For every $i,j\ge0$, $i+j>0$, let $W=G^{\boxtimes i}\boxtimes\overline G^{\boxtimes j}$, dropping a factor at exponent zero. Then
   $$
   \alpha(W)=\alpha_q(W)=\alpha_*(W)=\vartheta(W)=M^{i+j}.
   $$
   Ordinary and fractional Haemers bounds over **every field** also equal this integer. Classical, projective quantum and entanglement-assisted Shannon capacities all attain it in one use.
3. The values $R_a(G)$ and $R_a(\overline G)$ exceed $M$, have the two prescribed degrees respectively, and are algebraically independent Liouville numbers. For every mixed product $W$ the value $R_a(W)$ is exactly the corresponding monomial in these two numbers.

Thus the mixed products have completely explicit unassisted and assisted message counts, yet auxiliary-channel optimization gives exponential gains with independently noncomputable bases. A companion can be priced using a limit of actual quantum message counts by Theorem A. The price is not the usual Shannon capacity of the companion. The theorem makes no assertion of noncomputability for ordinary Shannon capacity.

## 1. Proof of the strong-product formula

A packing is a family of orthogonal projections $P_v$ on a common $\mathbb C^d$, $d>0$, with $P_vP_w=0$ for adjacent vertices. The supremum of $\sum_v\operatorname{rank}P_v/d$ is $p$. For representations with common positive rank $r$, the infimum of $d/r$ is $\xi$. In a quantum independent set the projections in each message row form a projective measurement indexed by the vertices. Products between distinct rows vanish at equal or adjacent outputs. Summing down each column gives a packing, proving $\alpha_q\le p$.

Given a common-rank representation $P_v$ of $\overline G$ with parameters $d,r$ and a packing $Q_{v,x}$ of $G\boxtimes H$ in dimension $b$, form

$$
 Z_x=\sum_v P_v\otimes Q_{v,x}.
$$

These are projections and pack $H$. For two equal or adjacent second coordinates, distinct first coordinates force orthogonality either through $P$ on a nonedge of $G$ or through $Q$ on an edge. Equal first coordinates and adjacent second coordinates give orthogonality through $Q$. Summing ranks gives
$$
 p(G\boxtimes H)\le \xi(\overline G)p(H).
$$

For the reverse direction let $\mathcal P$ be the closure of the vectors $(\operatorname{rank}P_v/d)_v$ of packings of $\overline G$. It is compact and convex by taking direct sums with rational dimension weights. Equalizing ranks by shrinking the ranges to the minimum rank, and using finite-dimensional minimax on compact convex sets, gives
$$
 \frac1{\xi(\overline G)}
 =\max_{x\in\mathcal P}\min_v x_v
 =\min_{y\in\Delta}\max_{x\in\mathcal P} y\cdot x ,
$$
where $\Delta$ is the probability simplex on $V(G)$. The minimum rank is positive for sufficiently good approximants since assigning coordinate lines gives a lower bound $1/|G|$.

Put $N=|G|$. Round a minimizing $y$ to $m_v/L$ with $m_v$ nonnegative integers of sum $L=\lceil 2N^2/\delta\rceil$, each differing from $Ly_v$ by at most one, by distributing the remaining units after taking floors. For the independent blowup $H$ with these multiplicities,
$$
 p(H)=\max_{x\in\mathcal P}\sum_v m_v x_v
 \le L/\xi(\overline G)+N .
$$
Indeed repetitions give one inequality. For the other, replace each part by its largest-rank projection, filling empty parts with zero. All pairs $(v,(v,i))$ for clones $i$ form an independent set of size $L$ in $G\boxtimes H$. Thus
$$
 \frac{\alpha(G\boxtimes H)}{p(H)}
 \ge \frac{\xi(\overline G)}{1+N\xi(\overline G)/L}
 \ge(1-\delta)\xi(\overline G).
$$

For multiplicativity, the complement of a strong product is the disjunctive product of the complements, with adjacency in at least one coordinate. Projective rank multiplies on that product [Cubitt et al., Section D](https://arxiv.org/abs/1310.7120). Indeed tensoring gives the upper bound. In a rank-$r$ representation the span at a fixed first vertex has dimension at least $r$ times the rank parameter of the second graph. These spans are orthogonal for adjacent first vertices. Shrink to the smallest span dimension to obtain the reverse inequality.

## 2. Pricing with finite quantum message counts

We give the argument for $\lim_t \alpha_q(tH)/t=p(H)$ to make the operational assertion independent of any unpublished lemmas. Restriction of packings to copies gives the upper bound. Take a packing of $H$ in dimension $d$, with normalized ranks $p_v$. Fix a positive integer $B$ and $\epsilon>0$. Take $l$ tensor copies. For each vertex $v$, the $l$ projections acting in their own respective slots commute. Their joint projective measurement returns a subset $S$ of successful slots, with normalized rank distribution given by independent Bernoulli trials of parameter $p_v$.

Set $k_v=\max(0,\lfloor l(p_v-\epsilon)\rfloor)$ and $R=\sum_v k_v$. For each $1\le i\le k_v$ group outcomes by the $i$th success, using a residual projection when $|S|<i$. For a common slot $j$, the main projections from the same vertex with distinct $i$ are orthogonal. Those from adjacent vertices are orthogonal as subprojections of the packing projections in slot $j$. The residuals at a vertex are nested, and the largest has normalized rank at most $1/(4l\epsilon^2)$ by the binomial variance bound. Hence the span of all residuals has dimension at most $d^l/B$ for sufficiently large $l$.

Make $B$ batches of this entire family on the same space, conjugating each batch by a unitary so that the respective residual spans are pairwise orthogonal. This is possible by extending orthonormal bases. Use $Bl+R$ copies of $H$. Message $(b,v,i)$ outputs vertex $v$ in copy $(b,j)$ on main outcome $j$ and vertex $v$ in the extra copy indexed by $(v,i)$ on the residual. The extra copy is shared across batches. The two orthogonality checks and separation of residual spans verify all conflicts. Consequently
$$
 \alpha_q((Bl+R)H)\ge BR.
$$
Repeating on disjoint output copies and ignoring a remainder gives $\liminf_t\alpha_q(tH)/t\ge BR/(Bl+R)$. Let $l$ tend to infinity, then $B$ to infinity, then $\epsilon$ to zero, and take the supremum of packing values. This proves the limit and finishes Theorem A by dividing the two limits.


## 3. An integral separation used to hide both ranks

Write $h_F$ for the minimum rank of a matrix over $F$ with diagonal one and zeros at distinct nonadjacent pairs. The fractional bound permits $r$-by-$r$ blocks with diagonal $I_r$ and divides rank by $r$. Both are at least $\alpha$ by restriction to independent sets. Write $\vartheta$ in the independence convention. We use the Lovász formulas
$$
 \vartheta(J)=\max\{\langle\mathbf 1\mathbf 1^T,X\rangle:X\succeq0,\ \operatorname{tr}X=1,\ X_{uv}=0\text{ on edges}\}
$$
and the dual description by unit vectors $x_v$ orthogonal on distinct nonedges and a unit handle $z$ satisfying $|\langle z,x_v\rangle|^2\ge1/\vartheta(J)$. In particular $\vartheta(J)\le\xi(\overline J)$, using the unit Hilbert–Schmidt vectors $P_v/\sqrt r$ and handle $I/\sqrt d$. Tensoring vectors and handles proves submultiplicativity on strong products. Fitting matrices have the same upper bound by tensoring. These formulas and the entanglement-assisted bound $\alpha_*\le\vartheta$ are standard [Lovász](https://doi.org/10.1109/TIT.1979.1055985), [Beigi](https://arxiv.org/abs/1002.2488).

We use the complement $D$ of the Schläfli graph and include a certificate uniform over all fields. In the lattice on $e_0,\ldots,e_6$ with pairing $\operatorname{diag}(1,-1,\ldots,-1)$ take the 27 vectors
$$
 e_i,\qquad 2e_0-\sum_{j\ne i,\ j\ge1}e_j,\qquad e_0-e_i-e_j\quad(i<j),
$$
with indices $i,j$ in $1,\ldots,6$. Distinct vectors have pairing zero or one. Declare the ones adjacent. With adjacency matrix $A$, the Gram matrix is $A-I$, so $I-A$ fits over every field and has rank at most seven. Each of the first two types has five neighbours of the other type and five of the last. A last-type pair has two neighbours of each earlier type and six disjoint pairs. Thus $A$ has an eigenvalue 10 on constants and at least twenty eigenvalues equal to one over the reals. Since $\operatorname{tr}A=0$ and $\operatorname{tr}A^2=270$, the remaining six eigenvalues sum to $-30$ and have squared sum $150$, forcing all six to be $-5$. Therefore $9I+(9/5)A-\mathbf 1\mathbf 1^T\succeq0$, giving $\vartheta(D)\le9$. The feasible matrix $(I+\tfrac12 A_{\overline D})/27$ gives equality.

The five-cycle $C$ has $\vartheta(C)=\sqrt5$ [Lovász] and $h_F(C)\le3$ by partition into three cliques. Also $\xi(C)=5/2$. The upper bound uses the five independent pairs as coordinates, assigning each vertex the two coordinates of pairs containing it. For the lower bound take rank-$r$ subspaces in cyclic order. The first and third lie in the orthogonal complement of the second, so their intersection has dimension at least $3r-d$. The first and fourth have the same bound from the fifth, and these two intersections are orthogonal inside the first. Thus $6r-2d\le r$. As $C$ is self-complementary, $J=D\boxtimes C$ satisfies
$$
 \max\{\vartheta(J),h_F(J)\}\le21<45/2\le\xi(\overline J).
$$

For a graph $X$ with an unknown projective rank, take
$$
 T=\overline{\overline X\boxtimes J^{\boxtimes r}},\qquad
 s=|X|21^r ,
$$
where $r$ is so large that $s<(45/2)^r$. Then $\xi(T)=\xi(X)\xi(\overline J)^r$. We need this multiplier to be rational. To see $\xi(\overline D)=9$ directly, for each triangle of $D$ use one coordinate line shared by the three vertices. Each vertex is in exactly five triangles. In fact every edge is in a unique triangle: an adjacent first and second type $i,j$ complete with the pair $ij$, edges to a pair complete by the other type at its other index, and disjoint pairs complete by the remaining pair. Thus there are 45 triangles and the ratio is nine. This proves $\xi(\overline J)=45/2$.

Write $+$ for disjoint union, $*$ for join and $E_t$ for an edgeless graph. Form
$$
 A=(T+K_s)*E_t,\qquad t\ge |T|+s .
$$
Under disjoint union $\xi$ is the maximum, since ranks can be equalized by repetition and the two ambient spaces embedded into a common space. Under join it adds by orthogonality of the two spans and the reverse construction in orthogonal spaces. Hence
$$
 \xi(A)=1+(45/2)^r\xi(X),\qquad \xi(\overline A)=t .
$$
Moreover $\alpha(A)=\vartheta(A)=h_F(A)=t$ and $\alpha(\overline A)=\vartheta(\overline A)=h_F(\overline A)=s+1$ over all fields. Indeed $A$ partitions into $t$ cliques and contains an independent set of size $t$. Its complement is $(\overline T*E_s)+K_t$. On $\overline T$ both upper bounds are at most $s$ by tensoring, and the join with $E_s$ contains an independent set of size $s$. For $\vartheta$ the join takes the maximum by aligning the two handles. For $h_F$ pad row-column factorizations to the larger rank and use these same coordinates on both sides. Disjoint union adds for $\vartheta$ by orthogonal summands with squared handle weights proportional to their values and the primal formula, and for $h_F$ by block diagonality. This proves the claims. All arguments also give the fractional Haemers equalities.

## 4. Two directions on a single graph

For a graph on indices replace index $v$ by a graph $J_v$ and put in all cross edges for adjacent indices, none otherwise. Consider a split index graph with an independent part $P$ and a clique part $L$. We record two substitution rules.

* Projective rank is the maximum clique weight for weights $\xi(J_v)$. The lower bound follows from joins. For the upper bound choose representations of the modules with ratios arbitrarily close to these weights and equalize their positive ranks by repetition. Give each clique module disjoint coordinate slots equal in number to its chosen dimension. In a space of dimension the maximum clique sum of these dimensions, each independent-part module can take the required number of slots avoiding all its clique neighbours. This suffices as those modules need not avoid one another.
* If each module has $\alpha=\vartheta=h_F$ equal to an integer weight, then so does the substituted graph, with value the maximum independent-set weight $w$. The lower bound follows by independent sets. Allocate slots as above on the complementary split graph, using the integer weights. For $h_F$ put both sides of each fitting factorization in its module's slots in $F^w$. Distinct nonadjacent modules have disjoint slots. For $\vartheta$ use a common auxiliary Euclidean space for the module representations with all handles aligned to one unit vector $z$. Tensor each module vector with the unit normalized indicator of its slots. Use handle $z\otimes\mathbf 1/\sqrt w$. The squared handle overlap for a module of weight $w_v$ is at least $(1/w_v)(w_v/w)=1/w$, and orthogonality on nonedges is preserved.

Choose graphs $X_A,X_B$ by [Ganz, Theorem 1.4](https://hexagonmath.org/pdf/2612.11018v1#page=2) with projective ranks of the two desired degrees in reverse order. These two ranks are algebraically independent Liouville numbers. Put $h=k+1$. Form a module $B$ from $X_B$ by Section 3 with $s_B,t_B\ge h$. Next form $A$ from $X_A$ with $s_A\ge\max(4h,t_B)$. Choose $t_A$ sufficiently large that
$$
 M=t_A+s_B+1+5h,\qquad R=M-s_A-1\ge3h.
$$

Use the Fano plane on the nonzero vectors of $\mathbb F_2^3$, lines given by the nonzero vectors in each two-dimensional subspace. Its seven points form $P$, its seven lines form $L$, and cross adjacency is incidence. At two distinct points put modules $A$ and $\overline B$. At the other five points put $E_h$. At the three lines through the first point put complete graphs of orders at least $h$ summing to $R$. The remaining four lines carry $K_h$. Call the result $G$.

For $\alpha(G)$ the point modules have total weight $M$. Using a line instead discards three incident point weights in exchange for one, so cannot improve it. For $\alpha(\overline G)$ the relevant clique weights in the original index graph are $s_A+1,t_B,1$ at the points and the indicated orders at the lines. A clique containing the first point reaches $s_A+1+R=M$. All lines together have weight $R+4h\le M$. Any other point sees one of the three distinguished lines and two ordinary lines, with total incident weight at most $R$. Its own weight is at most $s_A+1$. This proves both independence assertions with the matching theta and fitting bounds, by the second rule applied in both orientations.

For $\xi(G)$ the same clique calculation works with first weight $\xi(A)>s_A+1$ and other weights unchanged. For $\xi(\overline G)$ the point sum calculation works with second point weight $\xi(B)>s_B+1$. Hence
$$
 R_a(\overline G)=R+1+(45/2)^{r_A}\xi(X_A),\qquad
 R_a(G)=t_A+5h+1+(45/2)^{r_B}\xi(X_B).
$$
Invertible rational affine transformations preserve Turing degrees, algebraic independence of the pair, and the Liouville property. For the last assertion, approximation denominators grow by at most a fixed factor before reduction, so one can start with arbitrarily higher approximation exponents. Both values exceed $M$.

All modules survive deletion of at most $k$ vertices. Two points share a line, two lines have a point outside their union, and every point has both incident and nonincident lines. In the original index graph nonadjacent point-line pairs have a common neighbour among the lines, and in the complement nonadjacent point-line pairs have one among the points. Thus in either orientation two vertices of distinct surviving modules are at distance at most two. Within any module a neighbouring module suffices. Nonadjacent modules remain in both orientations.

Finally independent sets multiply as lower bounds. Upper bounds by theta and fitting rank tensorize as in Section 3, so all mixed products have the asserted equalities, including the fractional bounds by sandwiching. The assisted bound applies at every power and the classical count is attained already at one use. This proves Theorem B.

## Scope and dependencies

Theorem A and the construction taking $X_A,X_B$ to $G$ use finite-dimensional arguments. The existence input for the arithmetic prescription is the cited preprint [Computably enumerable degrees of projective rank and packing on finite graphs](https://hexagonmath.org/2612.11018v1). The comparison with the relative capacity of [Yifeng Li](https://hexagonmath.org/2612.13034v1) concerns the choice of auxiliary price. Neither Li's separation nor an identification of projective packing with ordinary strong-product capacity is assumed. All proofs here are informal.
