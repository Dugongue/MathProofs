# The cost of homogeneous sign tests in a Grothendieck rounding game

Write $K$ for the real Grothendieck constant and $I=1/K$. For pairs of odd functions of standard Gaussian vectors, bounded by one, form the correlation
$$
 H(t)=\mathbb E f(X)g(tX+\sqrt{1-t^2}Y)=\sum_{j\ {\rm odd}}c_j t^j,
 \qquad L(H)=c_1-\sum_{j>1}|c_j|,
$$
where $X,Y$ are independent. Allow mixtures by averaging the correlations. A test reads the sign of a homogeneous linear form. The output may be any odd function of the signs read.

[Naor and Regev](https://arxiv.org/abs/1205.6415) proved an order $1/d$ approximation with $d$-dimensional Krivine schemes. The coefficient objective belongs to the [Gaussian primal and dual approach](https://arxiv.org/abs/2610.10477). Here we count homogeneous tests and mixture components. We give both a finite game converging to $I$ and a matching order obstruction for a particular construction of strategies.

**Finite game.** For each integer $d\ge 16$, there are two explicit lists in dimension $2d$ with at most $m_d=260d^{3/2}$ tests per side. Set $M=\lceil d\log d\rceil$ with natural logarithm. Use odd sign outputs on these lists and any distribution over output pairs. Define
$$
 A_d=\max\left(c_1-\sum_{1<j\le M}|c_j|\right).
$$
Then
$$
 \boxed{A_d-1/d\le I\le A_d+11/d.}
$$
There exists an optimal strategy in this finite game using at most $1+\lceil M/2\rceil$ pairs. Its **full** score is at least $I-12/d$. Thus $m$ tests per side allow a loss $O(m^{-2/3})$ with $O(m^{2/3}\log m)$ pairs.

**Geometric construction.** Consider the subclass obtained by first assigning unit vectors $V(X),W(Y)$ to sign patterns, each map odd and reading at most $m$ tests. Require the resulting correlation to equal
$$
 I\,\mathbb E\langle V(X),W(tX+\sqrt{1-t^2}Y)\rangle. \tag{1}
$$
Every such correlation can be implemented by a finite mixture of odd sign outputs on those lists. Allow further mixtures, with arbitrary dimensions and lists. For this subclass we prove
$$
 L(H)\le I\left(1-\frac{1}{256m^{2/3}}\right)
$$
for every $m\ge1$. The order of loss is attained by explicit vector assignments. The bound on mixture size for the finite game uses a compression step that can leave this subclass. The lower bound on loss is specific to (1). The general finite game could converge faster. Neither conclusion identifies the exact value of $K$.

## Two facts about rounding

By orthogonal Hermite expansion, $c_j$ is the inner product of the degree-$j$ projections. In particular $\sum |c_j|\le1$ by Cauchy–Schwarz, including for vector-valued functions bounded by one in Euclidean norm, with the scalar product in the expectation. This follows by expanding the two Gaussian exponential generating functions $\exp(\langle u,X\rangle-\|u\|^2/2)$ and its counterpart with parameter $v$ on the other side. Their product has expectation $\exp(t\langle u,v\rangle)$.

For completeness, $L(H)\le I$. When $L=L(H)>0$, solve
$$
 p(z)=\left(Lz-\sum_{j>1}c_j p(z)^j\right)/c_1
$$
as a series with zero constant term. Iteration from zero keeps the sum of absolute coefficients at most one, since $L+\sum_{j>1}|c_j|=c_1$. Each coefficient eventually stabilizes by degree, giving an odd series of norm at most one with $H(p(z))=Lz$. For arbitrary real unit vectors $u_i,v_j$, replace them by the direct sums of their tensor powers weighted by square roots of the absolute coefficients of $p$, placing the signs on the second side. Pad in separate orthogonal directions to obtain unit vectors. Their cross inner products are $p(\langle u_i,v_j\rangle)$. The finitely many new vectors span a finite-dimensional space. Apply independent standard Gaussian rows to them and use the given rounding mixture. The expected product is $L\langle u_i,v_j\rangle$. Testing against every real matrix proves $LK\le1$ by the sign optimum.

Conversely, for any finite lists of unit vectors, the matrix of their cross inner products scaled by $I$ is a convex combination of sign product matrices. Otherwise separation contradicts the defining Grothendieck inequality. To implement (1), choose one representative per antipodal pair of sign patterns on each side, apply this fact to the assigned vectors and extend the sign outputs oddly. Null sets on hyperplanes are immaterial.

## An explicit list and a vector assignment

First work in $d$ dimensions. Let $s=\lceil32\sqrt d\rceil$ and $R=\max_{1\le i\le4}|X_i|$. Read signs of the coordinates and of $X_i\pm X_j$ among the first four to select the maximizing anchor. For each coordinate $i$, each of the four possible anchors $j$, and $1\le l<s$, read the signs of
$$
 (s-l)X_i\pm l X_j .
$$
Omit identically zero forms and resolve deterministic equalities directly. This uses at most $d+12+8d(s-1)\le m_d$ tests. For the auxiliary ratios and integers
$$
 u_i=|X_i|/R,\qquad h_i=\left\lfloor\frac{s u_i}{1+u_i}\right\rfloor
$$
the comparisons determine $h_i$ without needing the value of $u_i$. Define
$$
 Z_i=R\,\operatorname{sgn}(X_i)\frac{h_i}{s-h_i},\qquad V=Z/\|Z\|.
$$
The scale $R$ cancels, and the anchor ensures $Z\ne0$ almost surely. This gives an odd vector assignment on the cells.

The derivative of $w/(1-w)$ is $(1-w)^{-2}$. Rounding $u/(1+u)$ down by at most $1/s$ gives
$$
 \mathbb E|Z_i-X_i|^2\le s^{-2}\mathbb E[R^2(1+u_i)^4]
 \le 8s^{-2}\mathbb E[R^2+X_i^4/R^2]\le 80s^{-2}.
$$
Indeed $\mathbb E R^2\le4$. For anchor coordinates $X_i^4/R^2\le X_i^2$. For the others use independence and $\mathbb E R^{-2}\le4\mathbb E(\chi_4^2)^{-1}=2$, by integration against the four-degree chi-square density.

Let $w$ be the squared norm of the first Hermite projection of $V$. Comparing with the linear map $X/\sqrt d$ gives
$$
 1-w\le\mathbb E\|V-X/\sqrt d\|^2
 \le 2\mathbb E(1-\|X\|/\sqrt d)^2+8\mathbb E\|Z-X\|^2/d
 \le 4/d+640/s^2\le5/d .
$$
The middle inequality uses the triangle inequality through $Z/\sqrt d$, and the last uses $\mathbb E(1-\|X\|^2/d)^2=2/d$. With $W=V$, the vector autocorrelation has nonnegative coefficients summing to one. Formula (1) therefore gives $L=I(2w-1)\ge I(1-10/d)$, proving attainability in order.

## Controlling all discarded degrees in the finite game

Put $r=1-1/d$. Use the list above on the first $d$ coordinates on the left. On the right apply it to $rY_1+\sqrt{1-r^2}Y_2$, writing the right Gaussian input in two $d$-dimensional blocks. Thus each pair produces its original correlation evaluated at $rt$. The tail past $M$ has absolute coefficient sum at most $r^M\le 1/d$ for every mixture. In particular $A_d-1/d\le I$. The geometric mixture just constructed loses at most $1/d$ in full score under this substitution because all penalty terms can only decrease. This gives $A_d\ge I-11/d$.

The game is finite because only the assignments of signs to a finite list of sign patterns vary. Equivalently minimize over $q_1=1$, $|q_j|\le1$ for odd $1<j\le M$, the largest pairing $\sum q_jc_j$ among single pairs. This follows by finite minimax using the vertices of the coefficient box. The entries are finite Gaussian polynomial integrals over polyhedral cells, independent of $I$. They can be approximated to arbitrary precision by truncating the Gaussian tails and using upper and lower box sums, since the cell boundaries are a finite union of hyperplanes. Gaussian polynomial tails tend effectively to zero by integration by parts. Carathéodory's theorem on the $\lceil M/2\rceil$ retained coefficients yields the stated support size.

## Why the geometric construction costs this many tests

Let $V$ be any unit assignment from $m$ tests, and write $AX$ for its first Hermite projection. Let $\lambda_i$ be the decreasing squared singular values of $A$, padded by zeros. Put
$$
 \delta=\mathbb E\|V-AX\|^2=1-\sum_i\lambda_i .
$$
The rank is at most $m$ since directions orthogonal to all normals are independent of the assignment. We need two bounds,
$$
 \sum_i\lambda_i^2\le6\delta,\qquad
 \lambda_n\le 8e^3\delta m^2/n^3\quad(n\ge1). \tag{2}
$$

For the first put $T=\|AX\|$ and $B=(T^2-1)^2$. By the unit norm and Cauchy–Schwarz,
$$
 (\mathbb E B)^2\le \mathbb E(T-1)^2\,\mathbb E[B(T+1)^2]
 \le 2\delta\,\mathbb E[B(T^2+1)].
$$
Write $T^2=1-\delta+U$, so $U$ is distributed as a sum of independent $\lambda_i(G_i^2-1)$ with standard Gaussian $G_i$. Thus $\mathbb E B=\delta^2+2\sum\lambda_i^2$ and
$$
 \mathbb E[B(T^2+1)]=(2-\delta)\mathbb E B+8\sum\lambda_i^3-4\delta\sum\lambda_i^2
 \le 6\mathbb E B .
$$
This proves the first bound.

For the second assume $\lambda_n>0$. Condition on all input coordinates except the first $n$ right singular directions. In the remaining Gaussian $\mathbb R^n$ the assignment takes at most
$$
 \sum_{j=0}^n\binom mj\le(em/n)^n
$$
values off a null set. Indeed the tests cut the slice by affine hyperplanes, and each new hyperplane splits at most the number of regions induced on it by the earlier ones. Induction gives the sum. Weighting its terms by $(n/m)^{j-n}\ge1$ gives the exponential bound.

For any one output vector, the remaining inputs on which $\|AX-V\|\le b$ for that output lie in a ball of radius $b/\sqrt{\lambda_n}$ by projecting onto the first $n$ left singular directions. The standard Gaussian mass of any such ball is at most
$$
 \left(\frac{eb^2}{n\lambda_n}\right)^{n/2}.
$$
Indeed multiply the maximum density by the ball volume, bounding that volume by integrating an unnormalized Gaussian centered at the ball center with coordinate variance $b^2/(n\lambda_n)$ and multiplying by $e^{n/2}$. Take $b^2=n^3\lambda_n/(4e^3m^2)$. A union bound over outputs gives probability at most $2^{-n}$. Averaging over the conditioned coordinates yields $\delta\ge b^2/2$, proving (2).

Finally take $l=\lceil m^{2/3}\rceil$. By Cauchy–Schwarz on the first $l$ terms and integral comparison on the rest,
$$
 1-\delta\le\sqrt{6l\delta}+4e^3\delta m^2/l^2
 \le\sqrt{12m^{2/3}\delta}+4e^3m^{2/3}\delta.
$$
If $m^{2/3}\delta\le1/256$ the right side is below $3/4$ while the left side exceeds $3/4$. Thus the first Hermite energy of each assignment is at most $1-1/(256m^{2/3})$. By Cauchy–Schwarz the degree-one coefficient of (1) is at most $I$ times that bound. Averaging preserves it and subtracting the higher-degree penalty proves the claim.
