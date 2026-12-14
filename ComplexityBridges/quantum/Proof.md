# One-instance hardness of separability by masking unknown fourth moments

## Results

All input density matrices are given explicitly with rational entries. Separability means membership in the convex hull of pure product states, allowing **complex** factors. The reductions below give the following proposed results.

1. Exact bipartite separability is complete for the existential theory of the reals ($\exists\mathbb R$) under polynomial-time many-one reductions.
2. Weak bipartite separability is strongly NP-hard under deterministic polynomial-time **many-one** reductions. For a rational inverse-polynomial radius, the YES case has the entire ball separable, and the NO case has that entire ball disjoint from the separable states. Balls are in the trace-one Hermitian affine space with Frobenius norm.
3. Both statements hold for square local dimensions, real matrices fixed by partial transpose, and even states with both marginals maximally mixed. Consequently they give corresponding statements for entanglement-breaking detection on unital channels with rational Choi matrices. In the channel case take balls in the natural affine space of channels, or of unital channels.

The mapping-reduction question for separable states is posed in [Lee and Watrous, conclusion item 3](https://arxiv.org/pdf/1902.03164#page=18). See also [Gharibian](https://arxiv.org/abs/0810.4507) for strong NP-hardness via Turing reductions. We do not claim a constant or inverse-logarithmic distance promise, or a reduction to *mixed-unitary* detection from the separability argument. All priority claims require a separate literature check.

The exact and weak results use different graph inputs. In both cases a single hidden global witness has to occur in a decomposition. Its unknown two-vertex moments are absorbed separately using product terms that carry no global witness.

## 1. The two graph sources

Let $G$ be a simple graph on $n\ge1$ vertices. In the continuous problem choose unit vectors $v_i\in\mathbb R^3$ with $v_i^t v_j=0$ on every edge. Directions may repeat. In the discrete problem require each vector to be a signed coordinate vector. The latter is precisely 3-COLOR.

For clarity, the continuous source is the **weak** representation problem in [Hsu, propositions 2 and 3](https://hexagonmath.org/pdf/2612.00273v1#page=3). Here are the details of that source reduction to remove any need to assume the preprint's conclusion. Start with [Abrahamsen, Adamaszek and Miltzow, ETR-INV](https://arxiv.org/pdf/1704.06969#page=11), whose variables in $[1/2,2]$ satisfy clauses $x=1$, $x+y=z$, $xy=1$.

A guard $H_k(a,b)$ forbids equal terminal rays and extends every pair of unit terminals with absolute dot product at most $k/(k+2)$. Use a single edge for $k=0$. Otherwise take two triangles $(s_i,t_i,N_i)$, edges $as_i,bt_i$, and $H_{k-1}(N_1,N_2)$. Equal terminal rays force both normals onto that ray, impossible by induction. For extension choose signs with $a^tb=r\ge0$, put $d=1/(k+1)$, and take
$$
 N_\pm = x(a+b)+y(a-b)\pm z(a\times b),\qquad
 x^2=\frac{1+r-(1-r)d}{4(1+r)},\quad
 y^2=\frac{1-r-(1+r)d}{4(1-r)},\quad z^2=\frac{d}{1-r^2}.
$$
The radicands are nonnegative. The vectors have unit length and mutual dot product $1-2d=(k-1)/(k+1)$. Also $(a^tN)(b^tN)=r$, so the projections of $a,b$ onto each normal plane are orthogonal. Choose $s_i,t_i$ in the reversed projected directions, completing an orthonormal pair in case of a zero projection. This verifies the guard.

Use rays both as points and as line normals in the projective plane. A triangle $O,X_\infty,Y_\infty$ gives the coordinate axes in order $e_3,e_1,e_2$. Choose $I$ on the horizontal axis and $J$ on the vertical axis by incidence, guarding each against both endpoints of its axis with $H_{20}$. A diagonal coordinate change sets $I=(1,0)$ and $J=(0,1)$ in the affine chart. Apply the inverse transpose on normals. The shared axes stay fixed projectively. Guards are used only for noncoincidences on reading a witness, so no preservation of their internal triangles under this change is needed. For construction of a witness take the normalized frame from the outset.

Put each scalar point $(x,0)$ on the horizontal axis and guard it against $X_\infty$. For $Y=(y,0)$ intersect $JY$ with the line at infinity to get direction $(y,-1)$. Intersect the vertical through $X=(x,0)$ with the horizontal through $J$. The line from this intersection in that direction hits the horizontal axis at $x+y$. To multiply, first move from $X$ in the direction of $IJ$ to the vertical axis, obtaining $(0,x)$. Use direction $(y,-1)$ to reach $(xy,0)$. Each join or meet uses incidence with a fresh normal or point, imposing incidence on the prescribed output if one is given. These constructions use distinct defining points and distinct intersecting lines for all finite inputs, even at zero. The vertical through $I$ tests equality to one. Build $2$ and $1/2$ by addition, and impose $x=1/2+s^2$, $2=x+t^2$ with extra scalar points and the same arithmetic. This enforces the range in every representation. In the forward direction all scalar magnitudes can be at most two, so the guards extend by $2/\sqrt5<20/22$ and $1/\sqrt2<20/22$ for the frame. Each gadget has constant size. Unit norm and edge tests give the matching existential upper bound.

## 2. Fixing a state before the graph witness is known

Use equal local spaces $\mathbb R^D$ with $D=1+3n$, consisting of one marker and a three-dimensional block per vertex. Write
$$
 P(x,y)=(x\otimes y)(x\otimes y)^t .
$$
For a graph witness form $u=(1,\epsilon_1 Qv_1,\ldots,\epsilon_n Qv_n)$, with independent uniform signs and one common random orthogonal matrix $Q$. Use Haar measure on $O(3)$ in the continuous case, a uniform coordinate permutation in the discrete case. The ideal sum is the mean of $P(u,u)$. Continuous averages are legitimate finite convex combinations by compactness and Carathéodory.

Every nonmarker block occurring an odd number of times among the four indices gives zero. Marker-only, two-marker and single-vertex fourth moments are fixed. With two distinct vertices, put $h=(v_i^t v_j)^2$. In the order $i,i,j,j$ the fourth moment is a tensor
$$
 M(h)=(1-h)M_0+hM_1.
$$
Other orderings just permute indices. For the continuous case take $a$ uniform on the unit sphere, $b$ uniform on its perpendicular unit circle, and represent the rotated pair in distribution by $a$ and $(v_i^t v_j)a+\sqrt{1-h}\,b$. The cross term averages to zero. Thus $M_1=\mathbf E[a^{\otimes4}]$ and $M_0=\mathbf E[a^{\otimes2}\otimes (I-aa^t)]/2$, interpreting matrices as two-index tensors. Explicitly
$$
 (M_1)_{abcd}=\frac{\delta_{ab}\delta_{cd}+\delta_{ac}\delta_{bd}+\delta_{ad}\delta_{bc}}{15}.
$$
Indeed the fourth moment polynomial in a test vector is rotation-invariant, hence proportional to its fourth power of length, and double trace fixes the constant. For the discrete case $M_1$ averages four copies of one coordinate unit, and $M_0$ averages two copies each of an ordered pair of distinct coordinate units. The single-block second moment is $I/3$ in both models. The single-block fourth moment is $M_1$.

Define the rational baseline $B$ by these rules with $h=0$ for **every** distinct pair. This is a formal moment array, with matrix indices grouped as $(x,y),(x',y')$. It need not be a state. Let $D_{ij}$ place $M_1-M_0$ in all six orderings of the two copies of each of $i,j$, and zero elsewhere. For an actual witness the ideal sum is
$$
 B+\sum_{ij\text{ nonedge}} h_{ij}D_{ij}. \tag{1}
$$
In particular $\operatorname{tr}B=(n+1)^2$, and each $D_{ij}$ has trace zero. Every array is fixed by both local partial transposes.

The following forms on a product vector are read as linear forms on the joint vector $x\otimes y$, with block $0$ denoting the marker.
$$
 x_0y_i-x_i y_0,\qquad
 x_i^t y_i-x_0y_0,\qquad x_i^t y_j\quad(ij\text{ an edge}).
 \tag{2}
$$
Use all three components of the first and both orientations of edges. In the discrete case add
$$
 x_{ia}y_{ib}+x_{ib}y_{ia}\qquad(a<b). \tag{3}
$$
The quadratic expectations of the squares of these forms under $B$ vanish. Each square sees at most two vertices, and those local moments come from a genuine pair of orthogonal coordinate vectors with the specified randomization (for (3), only the discrete model). Terms with zero marker on both sides satisfying these tests will be called inactive.

## 3. Exact removal of all unknowns

For each nonedge we construct fixed sums of inactive product projectors $A_{ij}^+,A_{ij}^-$ with nonnegative rational coefficients such that
$$
 D_{ij}=A_{ij}^+-A_{ij}^- .
$$
Work on those two vertex blocks alone and set the markers to zero. Write $x=(a,c)$ and $y=(b,d)$ in block order $i,j$. In the continuous case allowable local matrices $ab^t$ include every such matrix with $a^t b=0$. Their rational span contains all symmetric trace-zero matrices. For a diagonal difference take the mean of the two outer products from
$$
 a=e_p\pm e_q,\quad b=e_p\mp e_q .
$$
For symmetric off-diagonal units sum $e_p e_q^t$ and $e_q e_p^t$ for $p\ne q$. In the discrete case the diagonal construction alone works and its individual terms obey (3).

The array $M_1-M_0$ has zero partial traces in the two symmetric pairs since the second moments coincide. It is therefore a rational sum of tensor products of the indicated local matrices, diagonal in each pair in the discrete case. To put $ab^t\otimes cd^t$ into the block with row label $ii$ and column label $jj$, average $P((a,\epsilon c),(b,\epsilon d))$ over a uniform sign. Subtract the same average with $d$ replaced by $-d$, and divide by two. This keeps the indicated block, its transpose and the two blocks obtained by interchanging the local $y$ indices. The four blocks are exactly the required permutations by partial transpose. All products used are inactive, as the two vertices form a nonedge.

The other two blocks have row and column labels $ij,ij$ and $ji,ji$. Each is separately symmetric in the two left indices and in the two right indices. Each can thus be supplied by signed rational sums of $P((a,0),(0,d))$ or their reversals. Indeed $aa^t$ for coordinate vectors and their pairwise sums span symmetric matrices. These terms are inactive too. Splitting the resulting signed list by sign proves the claim using only constant-size rational calculations per pair.

Form the input
$$
 R=B+\sum_{ij\text{ nonedge}} A_{ij}^+,\qquad L=\operatorname{tr} R .
$$
Its marker diagonal is one, $L\ge(n+1)^2$, and $L=O((n+1)^2)$ with fixed rational denominators. If a witness exists, subtract (1) from $R$. Each remaining summand is
$$
 (1-h_{ij})A_{ij}^++h_{ij}A_{ij}^- ,
$$
so $R/L$ is a separable state. The reduction has never computed any of the $h_{ij}$.

Conversely if $R/L$ is separable there is a real product decomposition. Indeed average any complex product decomposition under the identity, either local partial transpose, and both. Each local factor becomes its real part, a real positive semidefinite matrix, and these can be diagonalized over the reals. The state is fixed by this average. Since all squared tests in (2) and (3) have expectation zero, every product with positive weight passes them all. Some such product has $x_0 y_0\ne0$ by the marker diagonal. For it $x_i/x_0=y_i/y_0$ gives a real unit vector at each vertex and edge orthogonality. In the discrete case the off-diagonal constraints give at most one nonzero coordinate each. Thus we recover the required witness.

## 4. A quantitative return from approximate separability

Use the discrete model only. Let $C$ be the sum of squared Euclidean norms of the coefficient vectors of all scalar tests (2) and (3). This positive integer is $O(n^2)$. Suppose $R/L$ is positive semidefinite and is within Frobenius distance
$$
 \delta_0=\frac{1}{10^6 L C}
$$
of a separable state. The local transpose average is a contraction in that norm, so use a nearby state decomposed into real unit products. Under that decomposition the mean of $m^2=(x_0 y_0)^2$ is at least $1/L-\delta_0\ge1/(2L)$. The mean sum of squared residuals is at most $C\delta_0$ by Cauchy–Schwarz on each squared linear test. Weight by $m^2$ and divide by the mean of $m^2$. Some term with $m\ne0$ has sum of squared residuals divided by $m^2$ at most $2LC\delta_0$. In particular each residual divided by $|m|$ is at most $1/100$.

Set $v_i=x_i/x_0$, $w_i=y_i/y_0$. Then $\|v_i-w_i\|_2\le\sqrt3/100<0.02$ and $|v_i^t w_i-1|\le0.01$. Hence $0.98<\|v_i\|_2<1.02$, since $|\|v_i\|_2^2-1|\le0.01+0.02\|v_i\|_2$. The largest absolute coordinate exceeds $0.55$. For distinct coordinates (3) gives
$$
 2|v_{ia}v_{ib}|\le0.01+2(1.02)(0.01)<0.031 .
$$
Thus each other coordinate has absolute value below $0.03$. Adjacent vertices cannot share the largest coordinate index, for then $|v_i^t w_j|\ge0.55(0.55-0.01)-2(0.03)(0.04)>0.01$. This extracts a proper 3-coloring from one approximate instance.

**Valid input on every branch.** Test positive semidefiniteness exactly in polynomial bit time by rational symmetric elimination. A failed test certifies a NO input by §3. Replace that output by the following fixed real partial-transpose invariant entangled state, embedded on three coordinates on each side. This keeps the reduction within the required domain, including on negative instances.

Use the [Tiles construction of Bennett et al.](https://arxiv.org/abs/quant-ph/9808030). The left vectors in order are
$$
 e_1,\quad e_1-e_2,\quad e_3,\quad e_2-e_3,\quad e_1+e_2+e_3.
$$
The right vectors are respectively entries $2,3,4,1,5$ of that list. Normalize each vector. The products are orthonormal. Write $P$ for their sum of projectors and $Q$ for the projector onto the whole three-by-three block. Use $(Q-P)/4$, a rational state. Every triple of unnormalized local columns has nonzero integer determinant, as can also be checked directly. After normalization its absolute determinant is at least $1/(3\sqrt3)$ and its two largest singular values are at most $\sqrt3$ each. For a local unit vector within the block every triple therefore contains a vector with overlap in absolute value at least $1/27$. At least three of the five attain this bound, so on a product unit vector within the block the expectation of $P$ is at least $27^{-4}$ by intersection of the two good sets. For an arbitrary product unit vector the expectation of $P$ is at least $27^{-4}$ times that of $Q$ by local projection. Consequently $P-27^{-4}Q$ has nonnegative expectation on separable states and expectation $-27^{-4}$ on this output. Its Frobenius norm is at most three. This gives a common NO separation bound
$$
 \delta=\min\{\delta_0,1/(3\cdot27^4)\}
$$
for the discrete problem. For the continuous reduction the fixed state is needed only for its exact entanglement.

## 5. Promises, marginals and channel variants

One can make both marginals maximally mixed without losing the reduction. Given the valid state $\rho$ on $D$ by $D$ with marginals $\rho_A,\rho_B$, double both local spaces. Form a block diagonal matrix in the four tensor blocks of the two direct sums, with blocks
$$
 \rho,\quad (I-\rho_A)\otimes I/D,\quad
 I/D\otimes(I-\rho_B),\quad (I/D)\otimes(I/D)
$$
in that order, and divide by $2D$. Both marginals are $I_{2D}/(2D)$ and local partial-transpose invariance persists. The three added blocks are separable. Local projection onto the original block proves the converse. In the discrete case a nearby separable state at distance $e$ compresses to a subnormalized separable operator $S$ with $\|S-\rho/(2D)\|_F\le e$ and trace error at most $D e$. When $D e<1/(2D)$, normalizing $S$ gives distance at most $2D(1+D)e$ to $\rho$, using $\|S\|_F\le\operatorname{tr}S$. Thus in the doubled format the NO distance is at least $\Delta=\delta/[4D(1+D)]$.

For strong weak membership, put $N=(2D)^2$ and mix the doubled state with $I_N/N$ in proportion $\lambda=\Delta/8$. The NO distance is at least $\Delta-2\lambda$. In the YES case the entire trace-one Hermitian ball of radius $\lambda/(2N)$ is separable, by convexity and the [Gurvits–Barnum separable ball](https://arxiv.org/abs/quant-ph/0204159) around the maximally mixed state. This ball is in the full affine space, even though the centre is fixed by partial transpose. Use the smaller common radius $\lambda/(4N)$. The centre is positive definite in both cases. The same promise works with trace-norm balls, and changing to operator norm loses at most $\sqrt N$ in the radius. Entries, denominators and reciprocal gap are polynomially bounded in $n$ because all unnormalized constants come from fixed finite rational lists. All transformations use polynomial time and a single output instance. The exact continuous reduction omits the final mixing.

The [entanglement-breaking criterion of Horodecki, Shor and Ruskai](https://arxiv.org/abs/quant-ph/0302031) identifies separability of a normalized Choi state with the entanglement-breaking property. The two marginal constraints give a trace-preserving unital channel. The same radius argument applies inside the corresponding affine space for normalized Choi matrices, with the obvious dimension scaling for the unnormalized convention.

Finally, exact separability belongs to $\exists\mathbb R$ by Carathéodory in the trace-one Hermitian affine space, using at most the square of the total Hilbert dimension in pure product states. Norms, nonnegative convex weights and equality of all entries give polynomial equations and inequalities in real and imaginary coordinates. This proves the upper bound also for the channel restriction. The proof does not put weak membership in NP under the convention of arbitrary binary precision promises. The hardness argument uses polynomially bounded reciprocal promises throughout.

[The check script](Check.py) verifies the two local fourth-moment cancellations exactly, the complete local inactive constraints, the guard identities on samples, and the fallback determinants. These are checks on finite calculations, not a substitute for the reductions.

## 6. An implication for quantum states over time

The exposed-face embedding of [Hoogsteder-Riera, Theorems 3.5 and 4.1–4.2](https://arxiv.org/pdf/2610.34972#page=9) turns §5 into $\exists\mathbb R$-completeness of exact membership and strong mapping NP-hardness of inverse-polynomial weak membership for the corresponding cone. The embedding and its stability mechanism are due to that preprint. We verify the needed estimates below. The change in complexity conclusions comes from the source reductions.

Use systems $A,A',R$ each of dimension $d$, where the input separability instance is on $A,R$. Write $S$ for swap on $A,A'$. The cone is generated by the trace-one Hermitian operators
$$
 Y=(\rho\otimes I)\star J,\qquad J=(\mathrm{id}\otimes\mathcal E)(S),
 \qquad U\star V=(UV+VU)/2
$$
for states $\rho$ on $A$ and channels $\mathcal E$ to $A'R$. Here the second copy in $S$ is identified with the input of $\mathcal E$. Use the trace-one base for weak membership. Define the rational linear map $T(\rho\otimes\tau)=((\rho\otimes I)\star S)\otimes\tau$, extended linearly. It preserves trace and tracing out $A'$ recovers the input. It takes separable states into the base by channels $X\mapsto X\otimes\tau$.

For a generator let $K_{ja}$ be Kraus operators of the reduced channel obtained by expanding each full Kraus operator along the basis indexed by $a$ of $R$. Put $W=(dI-S)\otimes I$. Expanding $S=\sum_{p,q}|p\rangle\langle q|\otimes|q\rangle\langle p|$ gives
$$
 e=\operatorname{tr}(WY)=d-\operatorname{Re}\sum_{ja}\operatorname{tr}(K_{ja})\overline{\operatorname{tr}(\rho K_{ja})}.
$$
By Cauchy–Schwarz the first trace list has squared norm at most $d^2$ and the second at most one, since $\sum K_{ja}^*K_{ja}=I$. Thus $e\ge0$. Set $\alpha_{ja}=\operatorname{tr}(K_{ja})/d$. The total squared Frobenius error on replacing the reduced Kraus operators by $\alpha_{ja} I$ is
$$
 b=d-d\sum_{ja}|\alpha_{ja}|^2\le 2e .
$$
Indeed the norm of the first trace list is at least $d-e$ when $e\le d$, and otherwise the bound is automatic.

The replacement gives $X\mapsto X\otimes\tau$ with $\tau=\sum_j\alpha_j\alpha_j^*$ of trace $1-b/d$. The unnormalized Choi matrices differ in Frobenius norm by at most $2\sqrt{db}$. To see this, stack the vectorized full Kraus operators as columns of a matrix $V$ and the replacements as $V'$. Expand $VV^*-V'V'^*$ in two terms, using $\|V\|_F,\|V'\|_F\le\sqrt d$ and $\|V-V'\|_F=\sqrt b$. Partial transpose is a Frobenius isometry and the displayed Jordan multiplication by $\rho\otimes I$ is contractive. Complete $\tau$ to trace one by adding $(b/d)$ times a pure state, at additional cost at most $b$ since $\|S\|_F=d$. Thus $Y$ lies within $3\sqrt{2de}$ of $T$ of a product state. Convexity and Cauchy–Schwarz give the same estimate with a separable state for any $Y$ in the base.

Every $T(\sigma)$ has pairing zero with $W$ by linearity. Exact membership therefore recovers separability by tracing out $A'$. The matching existential upper bound uses Carathéodory, factoring positive input states and positive Choi matrices with the trace-preserving linear constraints. Nonnegative coefficients allow the full cone as well as the base.

If $\|Y-T(\sigma)\|_F\le u\le1$ for a base member, then $e\le 2d^3u$ by the norm of $W$. After tracing out $A'$ the distance of $\sigma$ to separable states is at most $\sqrt d(u+6d^2\sqrt u)\le7d^3\sqrt u$. For a source NO distance at least $\eta\le1$ take $u=(\eta/(14d^3))^2$. Mix $T(\sigma)$ with $I/d^3$ in proportion $\theta=u/(8d)$, moving it at most $u/4$ since $\|T(\sigma)\|_F\le\sqrt d$ by the swap formula. In the YES case the base contains a ball of radius $\theta/(2d^3)$ about the mixed point. Indeed all product states across $A:A'R$ are generators by replacement channels, so the separable ball applies. The same ball is disjoint in the NO case. The affine inputs in this problem are trace-one Hermitian operators, which need not be positive. All parameters remain polynomially bounded. This verifies the additional transfer without using a further oracle reduction.
