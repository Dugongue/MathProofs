# The topology detected by one edge in the asymptotic spectrum of graphs

## Main theorem

A spectral point $\phi$ assigns nonnegative real numbers to finite simple graphs, gives the one-letter graph value one, adds on disjoint union, multiplies on strong product, and is monotone under maps preserving distinct nonadjacency. Write $\mathcal D$ for the set of all such points, with the topology of pointwise convergence. For a nonedge $e$ of a graph $A$ let $A'$ denote the result of adding $e$, and write
$$
 d_e(\phi)=\phi(A)-\phi(A').
$$
Always $0\le d_e\le1$. Indeed $\phi(A')\le\phi(A)$ by monotonicity, and isolating one endpoint instead of inserting the edge gives $\phi(A)\le1+\phi(A-v)\le1+\phi(A')$.

**Theorem.** For any nonempty finite simplicial complex $K$ there is an effectively constructible finite graph $A$ and one specified nonedge $e$ for which both spaces
$$
 \{\phi\in\mathcal D:d_e(\phi)=1\},\qquad
 \{\phi\in\mathcal D:d_e(\phi)>0\}
$$
have the homotopy type of $|K|$. At the same time, there is a common independent alphabet $I$ of size $M$ in $A,A'$ such that in **every** mixed strong product of length $n\ge1$ the codes of size greater than $M^n-M/2$ are exactly the subsets of $I^n$ of those sizes. Both graphs are connected of diameter two and their Shannon capacities are $M$. The endpoints of $e$ have identical open neighborhoods in $A$.

For input complexes of any fixed dimension $j$ the output order is polynomial in the size of the complex. The graphs are built by just disjoint union and join from one-letter graphs and a fixed list of $2j+1$ vertex-transitive graphs. In particular **simple connectivity of either space is undecidable**, even on connected examples of the spaces and with just five fixed vertex-transitive building blocks besides the one-letter graph. This is a statement about the topology of the spectral comparison. It does not assert undecidability of Shannon capacity.

The proof also identifies $\mathcal D$ up to homeomorphism as the Hilbert cube. Each dimension has an explicit coordinate box over which the spectral projection admits a section and contracts continuously along its fibers. These features permit topological statements about a single graph operation.

### Background

[Zuiddam](https://arxiv.org/abs/1807.00169) proved the spectral formula for Shannon capacity and showed that fractional Haemers bounds give spectral points. [Vrana](https://arxiv.org/abs/1903.01857) obtained a convex parametrization and the maximum rule for graph joins. [Vrana and Zuiddam, §7.1](https://arxiv.org/abs/2611.34664) identify the convex model using log coordinates on vertex-transitive graphs and prove contractibility. [Luchnikov, Wittebol and Zuiddam](https://arxiv.org/abs/2512.05357) proved countable universality of the asymptotic cohomomorphism preorder. [Ganz, *Universal inequalities for zero-error codes, Shannon capacity and field bounds*, Theorem 7.1](https://hexagonmath.org/pdf/2612.03090v1) realizes arbitrary simplicial intersection patterns for several open spectral sublevel sets. The issue studied here is the space of points detecting one prescribed edge. We give the coordinate, comparison and packing arguments below.

## 1. Logarithmic coordinates

Let $E_m$ denote the edgeless graph on $m$ letters. Write $+$ for disjoint union, $\vee$ for complete join and juxtaposition for strong product. For every nonempty graph $X$,
$$
 \alpha(X)\le\phi(X)\le |V(X)|
$$
by comparison with edgeless graphs. Consequently $\mathcal D$ is compact metrizable as a closed subspace of a countable product of compact intervals indexed by graph isomorphism classes.

Here are elementary proofs of the convex-coordinate facts used below. An induced partition of the vertices of $X$ into pieces $X_i$ gives $\phi(X)\le\sum_i\phi(X_i)$ by deleting all edges between pieces. The same holds for any cover by induced subgraphs, by shrinking to a partition. In $(X\vee Y)^n$ take the induced class with $k$ positions of type $X$. Its product with $X^{n-k}Y^k$ maps to $X^nY^n$ preserving distinctions. Keep the $X$ and $Y$ letters at their original indices in two separate arrays and fill the blanks in order from the extra factors. A distinction in the original class must be within one type. If two original words coincide then the fillings retain every distinction. Thus the class has price at most $\phi(X)^k\phi(Y)^{n-k}$. Summing over $k$ and taking roots proves
$$
 \phi(X\vee Y)=\max(\phi(X),\phi(Y)). \tag{1}
$$

For vertex-transitive $V$ use the coordinates $\log\phi(V)$. They separate points. Indeed a type class in $X^n$ consists of all words with given letter multiplicities. Its induced graph is vertex transitive by coordinate permutation. There are at most $(n+1)^{|X|}$ classes, so the largest $\phi$ value among them determines $\phi(X)^n$ up to this factor. Taking roots proves the claim.

For clarity we verify convexity as well. Given $\phi,\psi\in\mathcal D$ and $0\le t\le1$ put $w(V)=\phi(V)^t\psi(V)^{1-t}$. Define
$$
 a_n(X)=\max_{U\ \text{a type class in }X^n} w(U),\qquad
 F(X)=\lim_n a_n(X)^{1/n}.
$$
Set $a_0=1$ and $F(\varnothing)=0$. For nonempty graphs the limit exists by concatenation and supermultiplicativity. Monotonicity follows since a letter map sends a type class into a type class. We will use the following covering observation. In a vertex-transitive graph on $L$ vertices a subset of proportion $p>0$ has at most $\lceil(1+\log L)/p\rceil$ translates covering the graph. This follows by independent uniform translates and bounding the expected number missed. Hence its induced graph has $w$ value at least that of the whole graph divided by this number.

For $XY$ each joint type maps into the product of its marginal types, giving $a_n(XY)\le a_n(X)a_n(Y)$. Conversely the product of maximizing marginal classes is transitive and partitions into polynomially many joint types. One has inverse-polynomial proportion, so the covering observation gives the reverse inequality up to a polynomial factor. For a disjoint union a type consists of $\binom nk$ disjoint copies of a product of the two types of lengths $k,n-k$, by choosing the positions. Thus
$$
 a_n(X+Y)=\max_k\binom nk a_k(X)a_{n-k}(Y).
$$
Taking roots gives $F(X)+F(Y)$. For the lower bound in this step use $a_k(X)\ge c_x x^k$ for all $k$ at any $0<x<F(X)$, and likewise for $Y$, then use the largest term of the binomial sum. Finally for a transitive graph $V$, $V^n$ is transitive and one type has inverse-polynomial proportion. The observation gives $F(V)=w(V)$. This proves $F\in\mathcal D$ with the prescribed convex combination of log coordinates.

The coordinate map is a homeomorphism onto its compact convex image by compactness and injectivity. All straight segments used below are in these coordinates.

## 2. Explicit boxes of arbitrary dimension

Fix $d\ge1$. Choose distinct primes $p_0,\ldots,p_d$ greater than $1000d$. For $1\le i\le d$ put $r_i=2p_i$. Choose $n$ an arbitrarily large power of two with $\log_2 n$ divisible by $8d$. Take $V_i$ on the $r_i$-element subsets of $[n]$, with distinct $S,T$ adjacent when $p_i$ divides $r_i-|S\cap T|$. These graphs are vertex transitive. Let $\phi_j$ be the fractional Haemers bound over $\mathbb F_{p_j}$. We use only the established fact that this is a spectral point bounded above by the rank of any fitting matrix over the field, one with diagonal one and zeros at distinct nonneighbors. See [Zuiddam](https://arxiv.org/abs/1807.00169) and [Bukh and Cox](https://arxiv.org/abs/1802.00476).

For completeness, the fractional bound is the infimum of $\operatorname{rank} M/a$ over block matrices with $a$ by $a$ blocks, identity diagonal blocks and zero blocks at distinct nonneighbors. Pulling back along a distinction-preserving map proves monotonicity. Disjoint unions give block diagonal matrices, with equality of the infima by taking direct sums of copies to equalize block sizes. Tensor products give submultiplicativity. Conversely for a matrix on $XY$, at each fixed $x$ its principal submatrix has rank at least $q=\lceil a\phi_j(Y)\rceil$ by definition. Apply a left and a right linear map at that $x$ compressing this submatrix to $I_q$. Doing so simultaneously by block diagonal maps yields a fitting matrix on $X$ with block size $q$, since the entire cross block for two distinct nonneighbors in $X$ was zero. Its rank is at least $q\phi_j(X)$, proving multiplicativity. Normalization is immediate.

In characteristic $p_i$ the matrix $1-(r_i-|S\cap T|)^{p_i-1}$ fits $V_i$. For $j\ne i$ the matrix
$$
 (1-u/p_i)(1-u/(2p_i)),\qquad u=r_i-|S\cap T|,
$$
fits $\overline V_i$ in characteristic $p_j$, since the two nonzero multiples possible are $p_i,2p_i$. A degree-$a$ polynomial in $|S\cap T|$ has rank at most $\sum_{b=0}^a\binom nb$. Indeed expand the sum of products of membership indicators, reducing repeated indicators by idempotence. The resulting matrix is a sum of one rank-one term per possible subset of indices. Also $\phi_j(V_i)\phi_j(\overline V_i)\ge\binom n{r_i}$ by the diagonal code. Thus for all sufficiently large $n$ the normalized coordinates
$$
 u_i(\phi)=1-\frac{\log\phi(V_i)}{r_i\log n}
$$
satisfy
$$
 1/2\le u_i(\phi_i)\le1,\qquad
 0\le u_i(\phi_j)\le1/(100d)\quad (j\ne i). \tag{2}
$$
The exponent bounds for the two upper ranks are $p_i-1$ and 2. All choices can be made effectively by checking the resulting inequalities for the integer rank bounds, raising to integer powers.

The box $1/(8d)\le u_i\le1/(4d)$ lies in the simplex spanned by the $d+1$ displayed points in these coordinates. Indeed put $a_{ij}=u_i(\phi_j)$. For prescribed $u$ solve for coefficients $w_j$ by
$$
 w_i=\frac{u_i-a_{i0}-\sum_{j\ne i,\ j\ge1}w_j(a_{ij}-a_{i0})}
 {a_{ii}-a_{i0}} .
$$
On $[0,1/d]^d$ the right side maps into the same cube and is a contraction in the maximum norm by (2). The unique solution varies continuously, and $w_0=1-\sum_{j\ge1}w_j\ge0$. Taking this mixture in the full log coordinates furnishes a continuous section.

Equivalently, the map $\pi(\phi)=(\phi(V_i))_{i=1}^d$ admits a continuous section $\sigma$ on the integer-endpoint box
$$
 Q=\prod_i [n^{r_i(1-1/(4d))},n^{r_i(1-1/(8d))}].
$$
For **any** subset $D\subseteq Q$, the inverse image $\pi^{-1}(D)$ deformation retracts onto $\sigma(D)$ by the straight segments from $\phi$ to $\sigma(\pi(\phi))$ in the full log coordinates. Each segment stays in its fiber.

In particular the compact convex coordinate image is infinite dimensional. By scaling each coordinate of its countable product by a fixed positive factor, bounding the $i$th rescaled coordinate by $2^{-i}$, it embeds affinely and homeomorphically into Hilbert space. Keller's theorem on infinite-dimensional compact convex subsets of Hilbert space now gives the asserted homeomorphism to the Hilbert cube (O.-H. Keller, *Die Homoiomorphie der kompakten konvexen Mengen im Hilbertschen Raum*, 1931).


## 3. Prescribing the set detected by one edge

Let $j=\dim K$ and take $d=2j+1$. Embed $K$ linearly in the interior of $Q$ by sending its vertices to distinct rational points on an affinely rescaled moment curve $(t,t^2,\ldots,t^d)$ with $0<t<1$. Every at most $d+1$ such points are affinely independent by the Vandermonde determinant. This ensures faithful intersections since two simplices together have at most $2j+2$ vertices.

For each maximal simplex $\tau$ choose an integer affine inequality description $\ell_{\tau k}(x)\le0$, using opposite inequalities for the affine hull. Include redundant coordinate bounds confining it to a smaller rational box strictly inside $Q$. Define
$$
 q_\tau(x)=\max(0,\max_k\ell_{\tau k}(x)),\qquad
 q(x)=\min_\tau q_\tau(x).
$$
Then $q=0$ precisely on the embedded complex. For all sufficiently large integers $D$ the open sets $q_\tau<1/D$ are contained in $Q$ and have exactly the intersection pattern of the simplices. Indeed every originally empty intersection has a positive minimum of the corresponding maximum violation by compactness, using the redundant bounds. There are finitely many subfamilies. Each nonempty intersection of the open sets is convex. Thus the open set $q<1/D$ has the homotopy type of $K$ by the nerve lemma, applied also to the cover of the complex by its maximal subcomplex simplices. One can alternatively obtain the same conclusion for each positive intermediate cutoff by the same argument.

Set $h(x)=1-Dq(x)$. There are finite graphs $B,C$ with
$$
  h(\pi(\phi))=\phi(B)-\phi(C)\qquad(\phi\in\mathcal D). \tag{3}
$$
Indeed integer affine functions are differences of disjoint sums of the coordinate graphs and one-letter graphs. Negation swaps the two sides. Sums add both sides and
$$
 \max(b-c,d-e)=\max(b+e,d+c)-(c+e)
$$
uses (1). Minima follow by negation. Zero summands can be avoided by adding a one-letter graph to both sides of a difference. No product operation is needed.

Form the graph
$$
 X=(B+E_2)\vee(C+E_2)
$$
and take $e$ to be the missing edge of the first $E_2$. Its endpoints have identical open neighborhoods. The inserted edge turns that summand into a clique of value one. Writing $X'$ for the modified graph gives
$$
 \phi(X)-\phi(X')=\min(1,\max(0,h(\pi(\phi)))) . \tag{4}
$$
Hence the full-drop locus is $\pi^{-1}(|K|)$, and the positive-drop locus is $\pi^{-1}(\{q<1/D\})$. The section and fiber retraction prove both assertions about their homotopy types.

### Size and effectiveness

In fixed dimension the preceding construction has polynomial order even with all disjoint copies expanded. To verify this, for $m$ vertices take curve parameters $i/(m+1)$, $1\le i\le m$, and fix the rescaling strictly inside the smaller box. Clearing denominators in each fixed-size barycentric linear system gives integer inequalities of magnitude polynomial in $m$ by determinants. For each subfamily, minimizing its maximum violation amounts to a linear program in $d+1$ variables with constraints $\ell_{\tau k}(x)\le y$ and $y\ge0$. An optimum exists at a vertex because the redundant bounds make sublevel sets bounded. By Cramer's rule a positive optimal $y$ is at least the reciprocal of a bound on the absolute determinants of these constraint matrices. A factorial times the $(d+1)$st power of the largest absolute coefficient, enlarged to at least one, is such a bound for every subfamily. Thus $D$ of polynomial magnitude suffices, enlarging it by a fixed factor for the box containment. Integer coefficients and repetitions cost polynomial order. A balanced tree of binary minima and maxima increases total order by at most a constant factor per level over the sum of leaf orders, hence polynomially. All constituent graphs $V_i$ are fixed when $j$ is fixed.

## 4. Preserving the comparison while fixing every near-optimal list

There is a point $\phi_1$ with $\phi_1(V_1)\le n^{r_1/2}$ by (2), whereas on either locus of interest $\phi(V_1)\ge n^{3r_1/4}$. Take $n$ large enough from the start that the latter lower bound exceeds four times the first upper bound. Write $L=n^{r_1/2}$. Choose a positive integer $m$ large enough that $|X|\le mL$ and set $M=4mL$. Put
$$
 A=E_M\vee(mV_1+X),\qquad A'=E_M\vee(mV_1+X').
$$
The added outer join does not change the pointwise loss. Wherever the two values in (4) differ, both new outside prices are at least $M$. Wherever they agree they still agree. At $\phi_1$ both outside prices are at most $M/2$. The final graphs are connected of diameter two, and the order remains polynomial for fixed $j$.

Here is a direct finite-block proof of the list assertion. Consider a code in a mixed product and write $r(w)$ for the number of outside positions of a word. Fix a pure word $y\in E_M^n$. Keep the codewords agreeing with it at their pure positions and erase those positions to blanks. Every distinction survives in a commonly occupied outside position. For such a partial code on outside graphs of prices $t_i$ at $\phi_1$, one has
$$
 \sum_w\prod_{i\text{ occupied}}t_i^{-1}\le1.
$$
To prove this, concatenate $l$ partial words and group by the occupied counts $a_i$ of each type. To a class multiply in extra factors of the outside graphs to fill all blanks, $l-a_i$ of each type. The map that fills blanks in order preserves distinctions from the product of the edgeless class with the extra factors to the full product. Applying $\phi_1$ bounds the class size by $\prod_i t_i^{a_i}$. Sum over at most $(l+1)^n$ classes and take $l$th roots. Since $t_i\le M/2$, the sum of $M^{-r(w)}$ for retained outside words is at most $1/2$ over each missing pure word and zero over a present pure word. Each outside word survives at exactly $M^{r(w)}$ missing pure words. Thus the number of outside words is at most half the number of missing pure words. If any outside word occurs, at least $M$ pure words are missing, giving loss at least $M/2$ as claimed.

## 5. Undecidability

By the Adian–Rabin theorem, triviality of a finitely presented group is undecidable. See [M. O. Rabin, *Recursive Unsolvability of Group Theoretic Problems*, 1958](https://www.jstor.org/stable/1969933). A presentation effectively gives a connected finite simplicial complex of dimension at most two with that fundamental group. For instance take a bouquet of triangulated generator circles. For each nonempty relator use a distinct polygonal circle mapping along the indicated edge path. Attach its mapping cylinder to the bouquet and cone off the free boundary circle. This imposes the relator by van Kampen. The construction triangulates effectively by cutting each cylinder strip into triangles with a fresh center in each quadrilateral before identification, using edges mapped nondegenerately. Empty relators can be omitted. Applying the construction with $d=5$ now gives the asserted undecidability. The loci are connected and nonempty, so the only question in simple connectivity is triviality of their fundamental groups.


## 6. A filtration encoded by the same edge

A refinement realizes an entire finite filtration. Give each nonempty face $\tau$ of a complex $K$ a rational number $a_\tau\in(0,1]$ nonincreasing under inclusion. Put $K_u=\{\tau:a_\tau\ge u\}$ for $0<u\le1$. There is a single graph and edge, again with the same all-length list guarantee, such that
$$
 \{\phi:d_e(\phi)\ge u\}\simeq |K_u|\qquad(0<u\le1).
$$
These equivalences commute with inclusions up to homotopy, so in particular give isomorphic persistence modules in every homological degree and over any coefficient field.

Use one further spectral coordinate and embed the complex in the box of the first $2j+1$ coordinates as before. Subtract an integer from the last coordinate so that the interval $[0,2]$ for its translated value $y$ lies in the interior of its box. Apply the affine description and the small-neighborhood choice of $D$ to **all** faces. Write $a_\tau=p_\tau/q'_\tau$ with positive integers $p_\tau\le q'_\tau$ and $q'_\tau\ge2$, using $2/2$ for one. Replace the function in (3) by
$$
 h(x,y)=\max_{\tau}
 \min\left(y,\ p_\tau-(q'_\tau-1)y,\ 1-Dq_\tau(x)\right).
$$
The integer arithmetic used in (3) again applies. At level $u>0$, the contribution of one face to $h\ge u$ is the product
$$
 \{x:q_\tau(x)\le (1-u)/D\}
 \times [u,(p_\tau-u)/(q'_\tau-1)] .
$$
This is empty precisely when $a_\tau<u$. All other intervals contain $u$ and lie in $[0,2]$. The convex sets in the first coordinates intersect exactly when their original simplices intersect. The entire superlevel set therefore lies inside the coordinate box, and (4), the outer join and the fiber retraction apply unchanged.

For precision about the maps, send $x\in|K_u|$ first to $(x,u)$ and then through the section. This gives a homotopy equivalence. Indeed the map into the union of the displayed convex sets induces the identity of nerves from the cover by simplices, so the functorial nerve theorem for finite closed convex covers applies. See [Bauer, Kerber, Roll and Rolle, *A unified view on the functorial nerve theorem and its variations*](https://www.sciencedirect.com/science/article/pii/S0723086923000415). For $v\le u$, on the smaller complex interpolate vertically from $(x,u)$ to $(x,v)$ before applying the section. The whole segment stays in the $v$-superlevel since $x$ belongs to an active simplex at $u$. This proves the compatibility. The restrictions to positive thresholds are essential to this description, since at zero the non-strict comparison includes the entire spectrum.

