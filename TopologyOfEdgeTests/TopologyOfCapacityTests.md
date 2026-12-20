# A single edge detected by Shannon capacity under variable auxiliary alphabets

## Two operational tests

For a graph $A$ write $\Theta(A)=\lim_{n\to\infty}\alpha(A^n)^{1/n}$ for its Shannon capacity in multiplicative units. Products and powers are strong, $+$ is disjoint union, $\vee$ complete join, and $E_j$ the independent alphabet of size $j$. Integer coefficients denote disjoint copies.

Fix public auxiliary graphs $W_1,\ldots,W_d$. For a vector $\lambda=(p_1/q,\ldots,p_d/q)$ of positive rationals consider
$$
 C_+(A,\lambda)=q^{-1}\Theta\left(q A+\sum_i p_i W_i\right),\qquad
 C_\times(A,\lambda)=q^{-1}\Theta\left(A\left(E_q+\sum_i p_i W_i\right)\right).
$$
These are ordinary finite-channel tests. They do not depend on the choice of common denominator. We use their unique continuous extensions to positive real vectors, justified below. If $A'$ adds just one specified edge to $A$, put
$$
 U_+=\{\lambda>0:C_+(A,\lambda)>C_+(A',\lambda)\},\qquad
 U_\times=\{\lambda>0:C_\times(A,\lambda)>C_\times(A',\lambda)\}.
$$
These open regions are determined by the capacity values at rational vectors. The statement concerns the real parameter spaces with their usual topology.

**Theorem.** For each $j\ge0$ fix $d=2j+1$. There exist $d$ fixed vertex-transitive auxiliary graphs such that for each nonempty finite simplicial complex $K$ of dimension at most $j$, one can construct $A,A'$ as above with
$$
 U_+\simeq |K|\simeq U_\times .
$$
The two tests use the **same** graph pair and auxiliaries. The number of letters of $A$ is polynomial in the size of $K$ for fixed $j$. Both $A,A'$ are connected of diameter two. They have a common independent alphabet $I$ of size $M$ and in every mixed product of $n\ge1$ copies their codes larger than $M^n-M/2$ are precisely the subsets of $I^n$ of those sizes. In particular both capacities are $M$ and neither admits a gain in any power without the auxiliaries.

Thus it is undecidable whether the region of strict gain in either test is simply connected, even for five fixed auxiliary graphs and under the promise that the region is nonempty and connected. The theorem concerns decision problems on the topology of families of tests. It does not decide the computability of an individual Shannon capacity.

The argument uses a complementary pair of measurements for each parameter. Their logarithms have a joint convex range. We force the two optimization problems to test a full-dimensional part of its lower boundary, and show that passage from an optimal point to the auxiliary multiplicities preserves the desired topology.

## 1. Spectral facts

A spectral point $\phi$ is normalized on $E_1$, additive on disjoint union, multiplicative on strong product, and monotone for maps preserving distinct nonadjacency. We use [Zuiddam's duality theorem](https://arxiv.org/abs/1807.00169),
$$
 \Theta(A)=\min_{\phi\in\mathcal D}\phi(A),
$$
where $\mathcal D$ is the compact space of spectral points. Compactness follows also from $1\le\alpha(H)\le\phi(H)\le|H|$ for nonempty $H$ and closedness of the axioms. In particular the two test scores are minima of the continuous functions
$$
 \phi(A)+\sum_i\lambda_i\phi(W_i),\qquad
 \phi(A)\left(1+\sum_i\lambda_i\phi(W_i)\right),
$$
respectively. This proves the assertions about denominators and extension.

We use two facts of [Vrana](https://arxiv.org/abs/1903.01857) and [Vrana and Zuiddam, §7.1](https://arxiv.org/abs/2611.34664). Spectral points take joins to maxima, and for any finite tuple of vertex-transitive graphs the range of logarithms of their values is convex. Here are short arguments. For a partition of a graph into induced pieces, deleting cross edges gives an upper bound by the sum of their values. Partition $(X\vee Y)^n$ by the number $k$ of $X$ coordinates. The $k$th piece times $X^{n-k}Y^k$ maps to $X^nY^n$ by putting original letters in the corresponding slots of their own types and filling the rest in order from the extra factors. This preserves distinctions, since a distinction in the original words must occur within one type. Thus the price of that piece is at most $\phi(X)^k\phi(Y)^{n-k}$. Sum over $k$ and take roots to prove the maximum rule.

For two spectral points let $w=\phi^t\psi^{1-t}$ pointwise with $0<t<1$. Let $a_n(X)$ be the largest $w$ value of an induced type class in $X^n$, a class of words with prescribed letter counts. Put $a_0=1$. Concatenation gives supermultiplicativity, so $F(X)=\lim_n a_n(X)^{1/n}$ exists. It is monotone because a map takes a type class into a type class. For a transitive graph on $L$ vertices any subset of proportion $p$ has at most $\lceil(1+\log L)/p\rceil$ translates covering the graph, by bounding the expected number missed by uniform independent translates. Thus the subset's induced $w$ value is at least that of the graph divided by this number, by the partition bound on both spectral points. A joint type maps into the product of its marginal types. Conversely the product of two maximizing type classes is transitive under separate position permutations and splits into polynomially many joint types, one of inverse-polynomial proportion. Hence $a_n(XY)$ is between $a_n(X)a_n(Y)$ and this product divided by a polynomial. For sums,
$$
 a_n(X+Y)=\max_k \binom nk a_k(X)a_{n-k}(Y)
$$
by the disjoint choices of the positions. Taking roots gives additivity, using $a_k(X)\ge c_x x^k$ for all $k$ whenever $0<x<F(X)$ and likewise for $Y$, and bounding a largest term by the sum divided by $n+1$. Thus $F$ is spectral, with the empty graph assigned zero. For transitive $X$, the cover argument in $X^n$ itself gives $F(X)=w(X)$. This proves the convexity used here.

## 2. A nearly affine lower boundary

Let $\delta=1/(10000d^2)$. Take distinct large primes $p_0,\ldots,p_d$ and an even integer $r$ with
$$
 \max_i p_i/r<\delta/4,\qquad
 1/\min_i p_i<\delta/4,\qquad r<\min_{i\ne l}p_ip_l.
$$
For example take a prime in each of $d+1$ successive doubling intervals starting at a sufficiently large even integer $P$, and $r=P^2/2$. On the $r$-subsets of $[n]$ put graphs $V_i$ for $1\le i\le d$ with distinct $S,T$ adjacent when $p_i\mid r-|S\cap T|$. Choose $n$ a sufficiently large power of two with $\log_2 n$ divisible by $64d$. Put $L=r\log n$, taking natural logarithms hereafter. The compact convex range $\mathcal C$ of the $2d$ numbers
$$
 x_i=L^{-1}\log\phi(V_i),\qquad y_i=L^{-1}\log\phi(\overline V_i)
$$
lies in $[0,1]^{2d}$ because these graphs are transitive and each has at most $n^r$ vertices. The diagonal code gives
$$
 x_i+y_i\ge L^{-1}\log\binom nr\ge 1-\delta. \tag{1}
$$

There are $d+1$ points in this range as follows. At point 0 all $y_i\le\delta$. At point $l\ge1$, $x_l\le\delta$ and $y_i\le\delta$ for $i\ne l$. Take the fractional Haemers bound in characteristic $p_l$ as the spectral point. The rank computation is the elementary modular intersection method. In characteristic $p_i$ the matrix $1-u^{p_i-1}$, where $u=r-|S\cap T|$, has diagonal one and zeros at distinct nonneighbors of $V_i$. In characteristic $p_l$ with $l\ne i$ the matrix
$$
 \prod_{a=1}^{\lfloor r/p_i\rfloor}\left(1-\frac{u}{ap_i}\right)
$$
has these properties for $\overline V_i$. All denominators are invertible. A degree-$b$ polynomial in $u$ has rank at most $\sum_{a=0}^b\binom na$ by expanding intersections as sums of products of membership indicators and using idempotence. The exponents here are below $\delta r/4$, giving the required estimates for large $n$. The choices can all be made effectively using the integer bounds and clearing rational exponents.

For completeness, the fractional Haemers bound is the infimum of the rank divided by block size $a$ over matrices with identity diagonal blocks and zero blocks at distinct nonneighbors. Pullback proves monotonicity, disjoint sums give block diagonal matrices and their block sizes can be equalized by repetition. Tensoring gives submultiplicativity. Conversely a fitting block matrix on $XY$ has at each fixed $x$ a submatrix of rank at least $q=\lceil a\phi(Y)\rceil$ by definition. Compress each such submatrix by left and right linear maps to $I_q$. Applying the maps simultaneously in block diagonal form gives a matrix fitting $X$ with blocks of size $q$, so the original rank is at least $q\phi(X)$. Thus the normalized bound is multiplicative. See also [Bukh and Cox](https://arxiv.org/abs/1802.00476).

Write $D$ for the projection of $\mathcal C$ onto $x$. Over $D$ define
$$
 h(x)=\min\left\{\sum_i y_i:(x,y)\in\mathcal C\right\}.
$$
It is convex and lower semicontinuous by convexity and compactness. We claim
$$
 Q=\prod_i[1-1/(4d),1-1/(8d)]\subset D,\qquad
 \left|h(x)-\sum_i(1-x_i)\right|\le d\delta\quad(x\in Q). \tag{2}
$$
Indeed the lower bound follows from (1). For the upper bound, the $d+1$ specified points have $u_i=1-x_i$ within $2\delta$ of the respective coordinates of $0,e_1,\ldots,e_d$. Denote those vectors by $u^0,\ldots,u^d$. To realize $u$ in the desired box solve
$$
 w_i=\frac{u_i-u^0_i-\sum_{l\ne i,\ l\ge1} w_l(u^l_i-u^0_i)}{u^i_i-u^0_i}.
$$
The right side is a contraction of $[0,1/d]^d$ into itself by the $2\delta$ bounds. Use these weights and $w_0=1-\sum_{i\ge1}w_i$ in a convex mixture. At each original point $x_i+y_i\le1+\delta$, hence also on this mixture. This proves (2).

Let $Q_0$ be $Q$ trimmed inwards by $1/(32d)$ at both ends of each interval. For $x\in Q_0$ every subgradient of $h$ has components in $[-1.01,-0.99]$. Indeed apply the supporting inequality to $x\pm e_i/(32d)$ and use (2). Subgradients exist on this inner box by convexity and interiority. Also $h(x)\ge1/8-d\delta$ throughout $Q$.


## 3. The graph and its single edit

Use the ordinary coordinates $z_i=e^{Lx_i}=\phi(V_i)$. The image of $Q_0$ is a box with rational endpoints. Embed the given complex linearly inside this box using rational points on an affinely rescaled moment curve in dimension $d=2j+1$. Any at most $d+1$ distinct assigned points are affinely independent by the Vandermonde determinant. Thus any two simplices intersect as prescribed.

Describe each maximal simplex $\tau$ by finitely many integer affine inequalities $\ell_{\tau b}(z)\le0$, including both signs for affine equations and redundant bounds confining it to a smaller interior box. Put
$$
 q(z)=\min_\tau\max(0,\max_b\ell_{\tau b}(z)),\qquad H(z)=1-D_0 q(z)
$$
with $D_0$ a sufficiently large positive integer. The open set $H>0$ lies in the inner box and has the homotopy type of $K$. Indeed the relaxed convex sets $\ell_{\tau b}<1/D_0$ have exactly the original intersection pattern. For any empty intersection the minimum of the maximum violation is strictly positive by compactness using the redundant bounds. Apply the nerve lemma to the relaxed open sets and to the cover by maximal simplices. For the latter one can use the [nerve theorem for finite closed convex covers](https://www.sciencedirect.com/science/article/pii/S0723086923000415). Write
$$
 O=\{x:H(e^{Lx_1},\ldots,e^{Lx_d})>0\}\subset\operatorname{int} Q_0 .
$$

We can write $H(z)=\phi(B)-\phi(C)$ by using sums and joins of $V_i$ and $E_1$. Integer affine functions are differences of sums. Negation swaps the terms, and
$$
 \max(a-b,c-d)=\max(a+d,c+b)-(b+d)
$$
uses the join rule. Add a common singleton to avoid empty terms if needed. Use
$$
 X=(B+E_2)\vee(C+E_2)
$$
and insert the missing edge of the first $E_2$ to obtain $X'$. Then $\phi(X)-\phi(X')=\min(1,\max(0,H(z)))$. Both spectral values depend only on $x$. Write them $b(x),b'(x)$, with the prime here indicating the edited graph. Each is a maximum of finitely many nonzero affine forms in $z$ with nonnegative coefficients, by distribution of sums over maxima. Consequently each logarithm is convex in $x$ and the components of a subgradient of the logarithm divided by $L$ can be chosen in $[0,1]$, using any active form.

For fixed dimension all vertex counts so far are polynomial in the input size. For $m_0$ complex vertices take curve parameters $i/(m_0+1)$ with a fixed rational rescaling. Clearing denominators in the fixed-size linear systems for barycentric coordinates gives coefficients of magnitude polynomial in $m_0$. A bound on all determinants of size $d+1$ of the constraints in variables $(z,y)$ with $y\ge0,\ \ell_{\tau b}(z)\le y$ is also polynomial, by the factorial bound. A positive minimum $y$ for any subfamily is at least the reciprocal of this determinant bound, by a vertex optimum and Cramer's rule. Such an optimum exists by the bounded sublevel sets. Thus $D_0$ can be polynomial, enlarging it by a fixed factor for the box containment. A balanced tree for the binary maxima or minima duplicates expressions at most a constant number of times per level, hence has polynomial total order.

Now put
$$
 B_*=\prod_i\overline V_i,\qquad
 m=100(|X|+1),\quad M=4m e^{L/32},\qquad
 A=E_M\vee(mB_*+X),\quad A'=E_M\vee(mB_*+X').
$$
All multiplicities are integers by construction. At fixed $x$, the smallest possible values of $\phi(A),\phi(A')$ are
$$
 G(x)=\max\{M,m e^{Lh(x)}+b(x)\},\qquad
 G'(x)=\max\{M,m e^{Lh(x)}+b'(x)\}.
$$
The same $y$ minimizing the sum works for both. For $x\in Q$ the second alternative dominates by (2), enlarging $n$ once at the outset if necessary. Outside $O$, $b=b'$. Hence $G>G'$ precisely on $O$. Both $\log G$ and $\log G'$ are convex on $D$, by the log-sum-exp rule or Hölder's inequality. At every $x\in Q_0$ we can select a subgradient $\sigma$ of $L^{-1}\log G'$ with
$$
 -2\le \sigma_i\le-1/2. \tag{3}
$$
Indeed take subgradients for $h$ and $L^{-1}\log b'$ with weights proportional to $m e^{Lh(x)}$ and $b'(x)$. The second weight is at most $1/100$ since $b'(x)\le|X|$. The supporting inequality follows by convexity of the two-variable log-sum-exp function. The bounds now follow from §2.

At point 0 of §2 both outside prices are at most $m e^{Ld\delta}+|X|\le M/2$. This proves the asserted common list property as follows. At any spectral point a partial code allowing blanks obeys
$$
 \sum_w\prod_{i\text{ specified by }w}\phi(Z_i)^{-1}\le1
$$
on alphabets $Z_i$, when distinctions must occur at a position specified in both words. Concatenate $l$ words and group by occupied counts $a_i$ at each type. A class of size $a$, regarded as an edgeless alphabet, times $\prod_i Z_i^{l-a_i}$ maps into $\prod_i Z_i^l$ by filling blanks in order. The map preserves distinctions, so $a\le\prod_i\phi(Z_i)^{a_i}$. Summing over the at most $(l+1)^n$ classes for $n$ types and taking $l$th roots proves the inequality.

In a mixed product fix a pure word in $I^n$, $I=E_M$. Retain codewords agreeing in their pure positions and erase these positions to blanks. All distinctions survive on the outside alphabets. If the pure word is present, no outside word is retained. Otherwise the sum of $M^{-r}$ over retained words with $r\ge1$ outside letters is at most $1/2$ by the partial inequality at point 0. Each such word is retained for exactly $M^r$ missing pure words. Hence the number of outside words is at most half the number of missing pure words, which in turn is at least $M$ if any outside word occurs. This proves the common list claim. Both graphs have diameter two by the complete join and their capacity is exactly $M$.

## 4. The auxiliary variables reach every required optimum

Use the same fixed auxiliary graphs for both tests,
$$
 t=4d,\qquad W_i=V_i^t,\qquad E_i(x)=\exp(tLx_i).
$$
They are vertex transitive. Minimizing first in $y$ gives for the edited channel the two objectives over $D$
$$
 F_+(x,\lambda)=G'(x)+\sum_i\lambda_i E_i(x),\qquad
 F_\times(x,\lambda)=G'(x)\left(1+\sum_i\lambda_i E_i(x)\right).
$$
For the original channel replace $G'$ by $G$. The edited objectives have a unique minimizer $p(\lambda)$ in the $x$ coordinates for each test separately. The additive objective is strictly convex, and the product objective has strictly convex logarithm since the log-sum-exp term includes the constant and every coordinate with positive weight. For instance its directional second derivative is the variance of $0,tLv_1,\ldots,tLv_d$ with all probabilities positive, strictly positive for every direction $v\ne0$. Minima exist and $p$ is continuous. In fact the uneliminated objectives are continuous on the compact range $\mathcal C$ for fixed $\lambda$, jointly continuous in the parameters, and every minimizer projects to the same $x$. Passing to subsequences proves continuity.

Since $G\ge G'$, a strict gain occurs precisely when $p(\lambda)\in O$. If outside $O$, the edited optimum attains both minima. Conversely equality would give a common minimizing $x$ with $G=G'$ by evaluating at an original optimum. We next show that each $x\in Q_0$ is reached. Take (3) and put $s_i=-\sigma_i$. For the additive test choose
$$
 \lambda_i=\frac{G'(x)s_i}{t E_i(x)}.
$$
The supporting vector $LG'(x)\sigma$ of $G'$ cancels the derivative of the sum. For the product test choose
$$
 \lambda_i=\frac{s_i}{(t-\sum_k s_k)E_i(x)}.
$$
The denominator is positive by (3). Here the derivative of the logarithm of the last factor cancels $L\sigma$. Convexity proves both claims. In either case we can choose all these parameters in a common compact rectangular box $P$ inside the positive orthant, since $x\in Q_0$, $G'$ is bounded above and below by positive constants and (3) holds uniformly. This choice need not be continuous.

## 5. Passing to the parameter region

Fix one of the two edited objectives and write it $F$. The map $p:p^{-1}(O)\to O$ is a homotopy equivalence. We give the argument since surjectivity alone would not justify this conclusion.

For each $x\in O$ choose one exact witness $\lambda_x\in P$ as above. Put
$$
 \epsilon(x)=\tfrac13\operatorname{dist}(x,\mathbb R^d\setminus O).
$$
There are neighborhoods $U_x$ of $x$ such that for every $z\in U_x$ and $w\in D$ with $\|w-z\|\ge\epsilon(z)$,
$$
 F(z,\lambda_x)<F(w,\lambda_x). \tag{4}
$$
Otherwise use a sequence $z\to x$, compactness for $w$, lower semicontinuity on $D$ and continuity at the interior point $x$ to contradict uniqueness. Shrink $U_x$ inside $O$. By a locally finite partition of unity subordinate to this cover, take a continuous convex combination $r(z)$ of the corresponding parameters. Both objectives are affine in $\lambda$ at fixed $x$. Thus (4) holds for $r(z)$, and $p(r(z))$ is within $\epsilon(z)$ of $z$. Consequently $r$ takes values in $p^{-1}(O)$ and $p\circ r$ is homotopic to the identity on $O$ by straight segments.

For $\lambda\in p^{-1}(O)$ put $z=p(\lambda)$. Inequality (4) holds at $z$ for both $\lambda$ and $r(z)$, so also for their entire segment. Every parameter on this segment therefore has its minimizing point inside $O$. These segments give a homotopy from the identity to $r\circ p$ within $p^{-1}(O)$. This proves the theorem for both tests.

For the undecidability assertion, [Adian–Rabin triviality](https://www.jstor.org/stable/1969933) gives no algorithm deciding whether a finite group presentation presents the trivial group. Form a connected finite two-dimensional simplicial complex from the presentation by using triangulated generator circles at one vertex, attaching the mapping cylinder of each nonempty relator path and coning off its free end. The circles can be subdivided so every relator edge maps to an edge, and each cylinder strip triangulated by a new center. The fundamental group is the presented group by van Kampen. Thus $j=2$ and the five fixed graphs suffice.


## 6. How many auxiliary parameters are necessary?

Here is a dimension refinement, separating the number of parameters from the size of an explicit realization. For $j\ge1$ let $m(j)$ be the least number of positive real parameters allowing the theorem for all finite complexes of dimension at most $j$, with fixed auxiliary graphs and effective construction, dropping the polynomial order requirement. Write $w(j)$ for the number of ones in the binary expansion of $j$. Then
$$
 2j-w(j)+1\ \le\ m(j)\ \le\ 2j.
$$
In particular **$m(j)=2j$ whenever $j$ is a power of two**. Four fixed auxiliary graphs suffice for the undecidability above. The lower bound holds even for arbitrary open activation regions, without assumptions on the underlying channel construction.

### Upper bound

The only use of $2j+1$ in the realization proof is to embed a representative of the desired homotopy type in a rational box. The [Stallings embedding theorem, with a proof by Dranišnikov and Repovš](https://www.cambridge.org/core/journals/bulletin-of-the-australian-mathematical-society/article/embedding-up-to-homotopy-type-in-euclidean-space/3F82F7BCD77CD94F5C17F90A70BD9766), supplies a polyhedron in $\mathbb R^{2j}$ of that homotopy type. For clarity, the following version of the construction explains effectiveness.

Start in dimension one by replacing each connected graph by a planar bouquet of circles with the same first Betti number. In the induction let the $(j-1)$-skeleton already have a polyhedral model in $\mathbb R^{2j-2}$. Thicken it to a compact polyhedral regular neighborhood $P$ in that space, preserving its homotopy type. Transport the attaching maps of the $j$-cells by the homotopy equivalence and approximate them, in the interior of $P$, by piecewise linear maps $q:S^{j-1}\to P$ in general position. This does not change their homotopy classes. Each $q$ has only finitely many preimages involved in coincidences since two disjoint $(j-1)$-simplices in that general position meet in at most a point, and incident simplices meet only along their common face.

For each attaching map use a separate narrow sector in a new two-dimensional coordinate plane, the sectors disjoint except at zero. In coordinates centered along its sector send a point on the cone at parameter $t\in[0,1]$ from base to tip to
$$
 \big((1-t)q(x)+t v,\ t,\ h(x,t)\big),
$$
where $v$ is fixed. Subdivide the base with all exceptional preimages as vertices. Use also the intermediate layer $t=1/2$ and triangulate the resulting frusta compatibly without new vertices. Choose $h$ zero on the base and tip, with distinct sufficiently small heights at the exceptional middle vertices, and extend linearly. The heights can be bounded by a small constant times $\min(t,1-t)$ throughout. In particular the only pairs that could coincide at a common $0<t<1$ have different heights along their marked rays. This gives the desired embedded cell interior, meeting $P$ only by its attachment. The image of the entire adjunction is a polyhedron by piecewise linearity. Replacing an attaching map by a homotopic map and transporting the base by a homotopy equivalence preserve the homotopy type of cell attachment, for instance by inserting a mapping cylinder.

A finite linear triangulation of the resulting embedded polyhedron may be perturbed to rational coordinates preserving the embedding, by openness of finite simplicial embeddings under vertex perturbation. One effective implementation simply enumerates finite rational linear complexes in the prescribed Euclidean space and certificates of homotopy equivalence to the given complex. Such certificates consist of simplicial maps after subdivisions in both directions and finite chains of contiguous simplicial maps witnessing the composite homotopies on common subdivisions, by simplicial approximation of maps and homotopies. The existence proof guarantees termination. Finally translate and rescale the rational model into the inner box. The remaining argument above works verbatim with $d=2j$. This construction supplies no polynomial bound on the search.

### Lower bound

Use mod-two cohomology and compact supports, denoted $H_c^*$. We recall the short Steenrod-square obstruction. For an open subset $U\subset\mathbb R^m$, let $\int$ denote evaluation of the degree-$m$ component of a compactly supported class on the orientation class. If $\mathrm{Sq}$ denotes the total Steenrod square, then
$$
 \int \mathrm{Sq}(b)=\int b,\qquad b\in H_c^*(U).
$$
Indeed extension by zero to $\mathbb R^m$ commutes with Steenrod operations by naturality for relative cohomology and excision. Compactly supported cohomology of $\mathbb R^m$ is concentrated in degree $m$. The Cartan formula therefore gives
$$
 \int (\mathrm{Sq}^{-1}a)b=\int a\,\mathrm{Sq}(b)
 \qquad(a\in H^*(U),\ b\in H_c^*(U)).
$$
Here the inverse of the total square exists on the graded sum because the positive-degree part raises degree and cohomology is bounded. Also a positive-degree compactly supported class has zero image in ordinary cohomology of $U$, since forgetting supports factors through extension by zero and restriction from $\mathbb R^m$. Consequently the product of two positive-degree compactly supported classes vanishes, using the ordinary image of the first factor.

Write $j=\sum_{\ell=1}^{w(j)}2^{a_\ell}$ and take the finite complex
$$
 K=\prod_{\ell=1}^{w(j)}\mathbb{RP}^{\,2^{a_\ell}}.
$$
Suppose $U\simeq K$. Necessarily $m>j$ since $H^j(K)\ne0$ and a nonempty connected open Euclidean domain has no ordinary cohomology in its top positive degree, by Poincaré duality. For the degree-one generators $x_\ell$, the truncated polynomial cohomology rings and $\mathrm{Sq}(x)=x+x^2$ give
$$
 \mathrm{Sq}^{-1}(x_\ell)=x_\ell+x_\ell^2+x_\ell^4+\cdots+x_\ell^{2^{a_\ell}}.
$$
Thus for $a=\prod_\ell x_\ell$ of degree $w(j)$ the degree-$j$ part of $\mathrm{Sq}^{-1}(a)$ is the nonzero top monomial. By duality it pairs nontrivially with some $b\in H_c^{m-j}(U)$. The integral identity implies $\mathrm{Sq}^{j-w(j)}b\ne0$. By instability the operation index cannot exceed $m-j$. Equality is impossible because the top square on $b$ is $b^2=0$ by the compact-support observation. Thus $m-j>j-w(j)$, proving the bound.

