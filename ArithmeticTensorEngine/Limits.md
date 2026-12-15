# What planar tensor functionals can see in the coloring reduction

This note combines the coloring construction of [David Ganz, Complex Tensor Border Rank Is NP-Hard](https://hexagonmath.org/pdf/2612.02001v1) with the functional rules in OpenAI's [Adelic comparison for tensors and Hodge filtrations, Theorem A.1](https://github.com/openai/math/blob/main/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026/paper.pdf) and [Simultaneous adelic comparison and arithmetic tensor geometry, Theorem 1.3](https://github.com/openai/math/blob/main/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/paper.pdf). We prove the version of the reduction used here. The functional estimates assume the indicated rules. These are written mathematical proofs with no claim of priority.

**Results.** For a particular integral presentation, every placement at two sites has zero loss at every finite place. Opposite answers can have identical such data. At three sites the normalized geometric value exceeds the logarithm of the threshold by at most $O(1/m)$ for graphs with $m$ vertices, if it exceeds it at all. The equilateral test never exceeds the threshold. A diagonal extension preserves the exact decision and Hilbert function deficit while making normalized values at every place uniformly close, with precision measured in the original graph size.

## 1. The integral presentation

Let $G$ be a simple graph on $m\ge1$ vertices with $g$ edges. Construct a graph $A$ with $k=2m+1$ parts. Make two copies of the vertex list, with one part per vertex in each copy. Each ordinary part contains three genuine colors and a dummy. A final selector part contains two symbols. Within each copy join all pairs in different parts except equal genuine colors at adjacent vertices of $G$. Join the two copies completely. Selector $b$ is adjacent to every ordinary symbol except the dummies in copy $b$. There are no edges inside parts. A clique of size $k$ is equivalent to a proper 3-coloring of $G$, since the chosen selector forces its copy to use genuine colors. Conversely a coloring extends by using dummies in the other copy.

Let $V$ be the vertex set of $A$. Write

$$
a=|V|=8m+2,\quad E=32m^2-2m-6g,\quad N=a+1,\quad r=E+a-k+1.
$$

Indeed the edge count is $2(16\binom m2-3g)+16m^2+14m$. On indices $\{0\}\cup V$ consider symmetric matrices $M$ with

$$
 M_{00}=c,\qquad M_{0i}=M_{i0}=M_{ii}=u_i,\qquad M_{ij}=M_{ji}=v_{ij}
$$

on edges, with remaining entries zero. Put $q_i=u_i-\sum_{j\sim i}v_{ij}$. Require all part sums of $q$ to equal a common $h$ and set

$$
 c=\sum_{\{i,j\}\text{ edge}}v_{ij}+\frac{k+1}{2}h.
$$

This is integral since $k$ is odd. Equivalently $2kc-(k+1)\sum_i u_i+2\sum_{\{i,j\}\text{ edge}}v_{ij}=0$ under the part-sum condition in characteristic zero.

Choose a reference in each part. Use as slices the $E$ unit edge parameters with $q=0$, the $a-k$ within-part differences of a nonreference coordinate minus its reference in $q$ with $v=0$, and the vector with $q=1$ at every reference and zero elsewhere, $v=0$. Denote the resulting $N\times N\times r$ tensor by $T$. Its three modes are $X,Y,Z$ in that order. These slices form an integral basis. Indeed from a matrix read off all $v$, then $q$, then its nonreference coordinates and a single part sum. These are precisely the slice coefficients. This is an integral left inverse for the column matrix of vectorized slices.

## 2. Why the decision is preserved

The $Z$ flattening gives border rank at least $r$. Each edge slice is the square $zz^{\mathsf t}$ with $z=e_0+e_i+e_j$. For a full clique with indicator $x$, the square of $(1,x)$ also belongs to the matrix space. Its $q$ equals $(2-k)x$, and the scalar equation holds by counting its $\binom k2$ edges. If $G$ is colorable, select each copy in turn and use only dummies in the inactive copy. Varying one inactive vertex at a time gives all ordinary within-part differences of the indicators. After quotienting by these differences, a vector with equal part sums is determined by its two selector coordinates. The original two indicators realize their coordinate basis. Since $2-k\ne0$, the clique squares span the $q$ quotient over the rationals. Edge squares span its kernel. A basis of rank-one matrices therefore exists, proving rational rank $r$.

For the converse take any list of $r$ slices $T_i$ and set $M(t)=\sum_i t_iT_i$. Write $h_T(d)$ for the degree-$d$ dimension of the complex polynomial ring in $t$ modulo all two-by-two minors of $M(t)$. Border rank at most $r$ implies $h_T(d)\ge r$ for each $d\ge1$. In fact, if $M(t)=\sum_{i=1}^r \ell_i(t)a_i b_i^{\mathsf t}$ with independent forms, their dual points kill the minors and evaluate the $\ell_i^d$ to the identity matrix. For $d\ge2$ the desired inequality is closed because the matrix of coefficients of minors times degree-$(d-2)$ monomials must have rank at most $\binom{r+d-1}d-r$. For dependent forms perturb them by adding $\epsilon t_i$ to $\ell_i$, making them independent except for finitely many $\epsilon$. Closure first removes the independence assumption, then handles border rank. Degree one is immediate.

For the constructed slices put $d=m+1$ and assume there is no full clique. Every degree-$d$ class is a linear combination of products of $d$ entries, by the left inverse. A product pairs $2d$ labels. The minor identities and symmetry allow arbitrary re-pairing by swapping partners. Distinct nonadjacent nonzero labels therefore kill a product. Repeated nonzero labels reduce by $M_{ii}=M_{0i}$. The surviving representatives thus depend only on a clique $S$ of distinct nonzero labels, with zeros filling unused positions. Write $P_j(S)$ for such a representative in degree $j$ whenever $|S|\le 2j$.

Since $|S|\le k-1=2d-2$, multiply the scalar equation by $P_{d-1}(S)$. The coefficient on $P_d(S)$ is

$$
2k-(k+1)|S|+2\binom{|S|}2=(|S|-2)(|S|-k).
$$

All remaining terms vanish or have strictly larger support. Descending in size eliminates every support larger than two, then expresses singleton and empty supports in terms of edges. The edge representatives are independent by evaluation at the edge slices. Thus $h_T(d)=E<r$, excluding border rank $r$ over the complex numbers.

## 3. What happens at two sites

All logarithms are natural. For a geometric functional $H$, a wire of dimension $n$ at distance $s$ has value $s\log n$. At a finite place over $p$, the local functional $P$ at scale $\lambda>0$ has the same wire value. Both are additive on products. Integral linear maps acting separately at sites cannot increase either value. The geometric functional permits arbitrary linear maps. The local scalar rule is $P(c)=\lambda\log |c|_p$, with $|p|_p=1/p$.

**All three flattenings have only unit nonzero Smith factors.** For $Z$ this follows from the left inverse. For $X$, the columns of the flattening include, up to signs, $e_0+e_i$ for every $i\in V$ by reading columns of within-part difference slices. Every part has at least two vertices. For an edge $\{i,j\}$ they also include $e_0+e_i+e_j$. Subtract the latter from the sum of the first two corresponding vectors to recover $e_0$, hence every basis vector. Symmetry gives the result for $Y$.

Consequently grouping the three legs into two nonempty sites at distance $s$ gives

$$
H(T)=P(T)=
\begin{cases}
s\log r & Z\ \text{isolated},\\
s\log N & X\ \text{or}\ Y\ \text{isolated}.
\end{cases}
$$

Indeed unimodular Smith operations and their inverses are integral, and zero rows and columns may be discarded and reinserted. At one site both values vanish by extraction of a unit coefficient and the reverse map producing the integral array.

For example, the cycle on six vertices and a four-clique with two isolated vertices have $m=g=6$, $N=51$, $E=1104$, $r=1142$. The first is colorable and the second is not. They agree on these values for every prime, scale and two-site placement. Their squared Frobenius norms agree as well, since in general

$$
F^2=\|T\|_F^2=9E+6(a-k)+3k+((k+1)/2)^2.
$$

This follows by counting entries in each type of slice. No equality of archimedean singular spectra is asserted.

**Dependence on the integral basis.** Doubling the final slice leaves the complex decision unchanged and changes the $Z$ factors to $1,\ldots,1,2$, by the integral splitting above. The other two flattenings still split. For $Z$ isolated at distance $s>0$, the new loss at 2 is exactly $s\log(r/(r-1+2^{-\lambda/s}))$ by the direct sum rule. All odd-prime losses remain zero. This loss can therefore arise entirely from the presentation.

## 4. Three-site estimates

Let $s=|XZ|$, $t=|YZ|$, $u=|XY|$, $W=(s+t+u)/2>0$, and $\beta=u/W\in[0,1]$. At finite places and geometrically, the rule for a direct sum over these sites combines values $b_i$ as $W\log\sum_i\exp(b_i/W)$. The value of an ordinary sum is at most this quantity, since local block addition is integral.

For $Q=H$ or any finite-place $P$,

$$
(s+t)\log(4m)\ \le\ Q(T)\ \le\ (s+t)\log N.
$$

For the lower bound project $X$ onto the first copy and $Y$ onto the second, discarding index zero in both. Keep in $Z$ only the edges between the two copies. The result is $\sum_{i,j}e_i\otimes e_j\otimes e_{ij}$, the product of two independent $4m$-dimensional wires. For the upper bound start with this wire product in dimension $N$ and apply the integral map at $Z$ sending $e_{ij}$ to the vector of entries $T_{ij:}$. Both arguments work at coincident locations, with a zero-length wire treated as a local array.

The slice expansion gives a second upper bound,

$$
\frac{Q(T)}W\le\log\big(E+(a-k)2^\beta+(k+1)^\beta\big)
\le\log(r+a\beta).
$$

Indeed edge slices are simple. A within-part difference is the difference of the squares of $e_0+e_i$ and $e_0+e_j$. The final slice has at most $k+1$ nonzero columns. Each slice with $n$ such simple terms is obtained from a dimension-$n$ wire between $X,Y$ by integral maps and a basis vector at $Z$. The direct sum bound yields the first inequality. Convexity gives $n^\beta\le1+(n-1)\beta$, proving the second.

In particular

$$
\frac{H(T)}W-\log r\le
\min\left\{\frac{a\beta}{r},\ (2-\beta)\log N-\log r\right\}.
$$

Here $r=32m^2+4m+2-6g\ge29m^2$ and $N\le11m$. In an equilateral placement $\beta=2/3$ and $N^{4/3}\le(11m)^{4/3}<25m^2<r$, so the test $H(T)>W\log r$ never fires, including on negative instances. This test is sound for the coloring family because every positive instance has an exact rank-$r$ expansion, costing at most $W\log r$ by the direct sum inequality. There is no need to assume a continuity property for $H$.

## 5. Uniform attenuation by a diagonal extension

Let $T_L=T\oplus D_L$ use $L\ge1$ new labels at each leg, where $D_L=\sum_{i=1}^L e_i\otimes e_i\otimes e_i$. The threshold becomes $r+L$. For every $d\ge1$,

$$
h_{T_L}(d)=h_T(d)+L.
$$

The new slice pencil is block diagonal with the original pencil and $L$ single-variable blocks. The minors add the products of each new variable with every old entry and the pairwise products of distinct new variables. Old entries span all old variables. Thus the degree-$d$ quotient splits into the old piece and the $L$ pure powers, with no additional relations. The coloring decision follows by the rank expansion for positive instances and the unchanged Hilbert deficit for negative ones. This does not require additivity of border rank for arbitrary direct sums.

Use $Q=H$ or a local functional from Theorem A.1 and write $w=W$ geometrically and at finite places, $w=W+\lambda/2$ at infinity. One can work over $\mathbb Q(i)$ for that theorem. Set $C=\max(N^2,F^2)$. For $w>0$,

$$
\log(L+1)\le\frac{Q(T_L)}w
=\log\big(L+\exp(Q(T)/w)\big)\le\log(L+C).
$$

The middle equality follows from the appropriate direct sum rule. Even when sites coincide, the grouped tensor differs from a sitewise direct sum only by empty mixed blocks, which can be deleted and reinserted by coordinate maps. Extracting a unit entry proves $Q(T)\ge0$. The wire bound gives $H(T)\le 2W\log N$ and the same upper bound at finite places. At infinity use $P(T)\le H(T)+\lambda\log F\le (W+\lambda/2)\log C$. These estimates also cover one site at infinity. If $w=0$ the unnormalized values are zero.

There is also an aggregate finite-place bound under the simultaneous comparison theorem. For $W>0$ and every sample in its support,

$$
0\le H(T_L)-P(T_L)\le
\frac{N^2}{L+N^2}\big(H(T)-P(T)\big).
$$

Indeed $P(T)\le H(T)$ and the derivative of $x\mapsto W\log(L+\exp(x/W))$ is at most $N^2/(L+N^2)$ up to $H(T)$. Taking expectations and summing over primes bounds the total by $\lambda N^2\log F/(L+N^2)$. This comparison uses the same sample for both arrays.

For graphs with equal $m,g$, the normalized values on opposite answers are therefore within $(C-1)/(L+1)$ of each other at every placement and scale with $w>0$, by the logarithmic inequality. Since $C=O(m^2)$, choosing $L\ge C m^j$ for fixed positive integer $j$ gives error at most $m^{-j}$ while the dense output size remains polynomial in $m$. Examples of arbitrarily large equal-size pairs follow by adding isolated vertices to both six-vertex graphs.

This last statement concerns additive precision as a function of the original graph size. It does not exclude exact distinctions at three sites. Indeed the direct sum formula itself can be inverted with exact values. Access to the tensor also permits removal of the explicit padding. The result limits what a uniform gap argument on these measurements alone can yield.
